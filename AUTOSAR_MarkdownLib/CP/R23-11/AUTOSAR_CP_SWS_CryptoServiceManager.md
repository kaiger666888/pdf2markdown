Add AES Key Wrap support

New Feature: Addition of the

CsmCustom services)

Harmonize definition of

CryptoDrv and Csm

the crypto stack

operations Editorial changes

Editorial changes

CsmCustom service for vendor customized security services. Removal of certificate functionality (moved to KeyM and replaced by

CRYPTO\_ALGOMODE between

 Added key format description in CSM/Crypto Driver for SHE-keys Added Clarification on seeding and generation of random numbers in

 removed superfluous parameter keyId in CsmJobXXX interface

Csm\_KeyCopy() Editorial changes

 Remove inconsistency in parameter types and const type modifier Remove key location check in

1 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Document Change History**

**Document Title** Specification of Crypto Service

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 402

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

New feature: Save and Restore

New feature: KeyGetStatus and

Updated Algorithm Families

Removing inconsistency in

and interfaces to one line

Callback notification modified

Changed Document Status from

Added definition for asymmetric key

Error fixing and consistency

 Introduced crypto job concept Introduced key management

 Removed Cry\_XXX functions from the Csm and introduced two new layers in the crypto stack: Crypto Interface (CryIf) and Crypto Driver

KeySetInvalid

Support of Multicore

parameter names.

Editorial changes

of elliptic curves

Editorial changes

formats

concept

(Crypto)

improvements Editorial changes

Final to published

 Client-Server-Interfaces Csm<Service>\_{Config} corrected CS interfaces removal of references to CryptoAbstractionLibrary

Context for running crypto operation

Bringing return values of all services

added functionality and description

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Csm\_ReturnType to Std\_Types in

Added detailed description of RTE

Debugging support marked as

Obsolete configuration elements

Error fixing and consistency

Error fixing and consistency

Error fixing and consistency

Error fixing and consistency

Removed chapter(s) on change

 Services for key update added (Concept 'CSM extension') Services for symmetric key

compression/decompression added

generation added (Concept 'CSM

 Service state machine changed to cope with terminated users by releasing of locked resources Production errors restructured

Fixed issues with AUTOSAR Port

Changed return type from

all API functions

interfaces

obsolete

removed

improvements

improvements Editorial changes

improvements Editorial changes

improvements Editorial changes

documentation

Services for

extension')

Interfaces

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

3 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Complete Configuration parameters

Add support for secure key storage

Complete API specifications

Integration of support for key

 Introduction of new DET error (checking of the null pointer in

transport services

getversion info).

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

4 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Disclaimer**

in writing from the publisher.

5 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

layers to access these functionalities.

or asynchronous processing of the CSM services.

provides an opportunity for future extensions.

This specification specifies the functionality, API and the configuration of the software

The CSM shall provide synchronous or asynchronous services to enable a unique access to basic cryptographic functionalities for all software modules. The CSM shall provide an abstraction layer, which offers a standardized interface to higher software

The functionality required by a software module can be different to the functionality required by other software modules. For this reason, there shall be the possibility to

software module. This configuration comprises as well the selection of synchronous

configure and initialize the services provided by the CSM individually for each

The construction of the CSM module follows a generic approach. Wherever a detailed specification of structures and interfaces would limit the scope of the usability of the CSM, interfaces and structures are defined in a generic way. This

module Crypto Service Manager (CSM) to satisfy the top-level requirements represented in the CSM Requirements Specification (SRS) [CSM\_SRS].

9 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-9-1"></span>SW Software

**2.1 Glossary of Terms**

*Terms: Description:*

Crypto Driver

Object

DET Default Error Tracer

HSM Hardware Security Module

SHE Security Hardware Extension

*Abbreviation / Acronym:*

Acronyms and abbreviations, which have a local scope and therefore are not

Driver are independent of each other.

Key A Key can be referenced by a job in the Csm.

Key Type A key type consists of refers to key elements.

Crypto Driver.

contained in the AUTOSAR glossary [\[13\]](#page-11-1), are listed in this chapter.

AEAD Authenticated Encryption with Associated Data

10 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

'algorithmmode' (e.g. ECB, CBC, etc).

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

The key types are typically pre-configured by the vendor of the

management functions. Key elements from different keys have

realized in a Crypto Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, etc.), and a

In the Crypto Driver, the key refers a specific key type.

It can also be used to configure the behaviour oft he key

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

different memory area (both NV and RAM area). Job A Job is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a reference channel. Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Primitive A primitive is an instance of a configured cryptographic algorithm

Operation An operation of a crypto primitive declares what part of the crypto

processed.

results.

argument.

configuration. Processing Indicates the kind of job processing.

> Asynchro nous

Synchron

ous

intermediate results.

Priority The priority of a job defines the importance of it. The higher the

result will be available. Service A service shall be understand as defined in the TR\_Glossary

the provider of the capability and the potential clients.

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive,

UPDATE Operation indicates, that the crypto primitive expect input data. An update operation may provide

FINISH Operation indicates, that after this part all data are fed

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation\_mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

completely and the crypto primitive can finalize the calculations. A finish operation may provide final

The job is not processed immediately when calling a corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

The job is processed immediately when calling a corresponding function. When the function returns, a

document: A service is a type of operation that has a published specification of interface and behavior, involving a contract between

it shall cancel all previous requests perform necessary initializations and checks if the crypto primitive can be

11 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-11-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

[4] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE.pdf

[5] Specification of BSW Scheduler AUTOSAR\_SWS\_Scheduler.pdf

[6] Specification of ECU Configuration

[7] Specification of Memory Mapping

[8] Specification of Default Error Tracer

AUTOSAR\_CP\_TPS\_ECUConfiguration.pdf

AUTOSAR\_CP\_SWS\_MemoryMapping.pdf

AUTOSAR\_CP\_SWS\_DefaultErrorTracer.doc.pdf

AUTOSAR\_CP\_SWS\_DiagnosticEventManager.pdf

[9] Specification of Diagnostic Event Manager

[10] Specification of ECU State Manager AUTOSAR\_CP\_SWS\_ECUStateManager.pdf

[12] Specification of Standard Types AUTOSAR\_CP\_SWS\_StandardTypes.pdf

[14] Requirements on the Crypto Stack AUTOSAR\_CP\_SRS\_CryptoStack.pdf

[15] Specification of the Crypto Interface AUTOSAR\_CP\_SWS\_CryptoInterface.pdf

[13] AUTOSAR Glossary

AUTOSAR\_FO\_TR\_Glossary.pdf

[11] Specification of C Implementation Rules AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_CP\_TR\_BSWModuleList.pdf

AUTOSAR\_CP\_SRS\_BSWGeneral.pdf

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-11-1"></span>**3.1 Input Documents** 

12 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-12-4"></span>[16] Specification of the Crypto Driver AUTOSAR\_CP\_SWS\_CryptoDriver.pdf

<span id="page-12-0"></span>AUTOSAR\_CP\_SWS\_BSWGeneral.pdf

**3.2 Related standards and norms**

2002

<span id="page-12-1"></span>**3.3 Related specification**

[17] General Specification of Basic Software Modules

[18] IEC 7498-1 The Basic Model, IEC Norm, 1994

General), which is also valid for Crypto Service Manager.

required specification for Crypto Service Manager.

Curves and Curve Generation, 2010

<span id="page-12-2"></span>[19] IETF RFC5639 Elliptic Curve Cryptography (ECC) Brainpool Standard

<span id="page-12-3"></span>[20] IETF RFC6637 Elliptic Curve Cryptography (ECC) in OpenPGP, 2012

[21] IETF RFC 3394 Advanced Encryption Standard (AES) Key Wrap Algorithm,

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and

13 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-13-0"></span>**4 Constraints and Assumptions**

**4.2 Applicability to Car Domains**

**4.3 Security Implications**

Some type definitions of CSM start with the Prefix "CRYPTO\_" which will violate SRS\_BSW\_00305. This will be harmonized in release 4.3.1. Nevertheless due to the

There is no user management in place, which prevents non-authorized access on any of CSM's services. This means, that if any access protection is needed such must be implemented by the application and the served (by CSM) cryptographic

library modules; access protection is not target of the CSM.

<span id="page-13-2"></span>constraint [constr\_1050] part 1 the ports are still consider to be compatible.

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-13-3"></span>n.a.

14 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-14-0"></span>**5 Dependencies to other Modules**

⌋(SRS\_CryptoStack\_00082)

⌋(SRS\_CryptoStack\_00082)

service.

exchange, etc.

**[SWS\_Csm\_00001]** ⌈The CSM shall be able to access the cryptographic interface (CRYIF), which is implemented according to the cryptographic interface specification.

**[SWS\_Csm\_00506]** ⌈The CSM module shall use the interfaces of the CRYIF with the

The incorporated cryptographic library modules or hardware extensions of the Crypto Driver provide the cryptographic routines, e.g. SHA-1, RSA, AES, Diffie-Hellman key-

underlying Crypto Drivers (CRYPTO) to calculate the result of a cryptographic

15 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

SWS\_Csm\_00970, SWS\_Csm\_00971

SWS\_Csm\_00970, SWS\_Csm\_00971

SWS\_Csm\_00646

SWS\_Csm\_00646

SWS\_Csm\_00479

SWS\_Csm\_00705

SWS\_Csm\_00646

SWS\_Csm\_00479

SWS\_Csm\_00022

SWS\_Csm\_00959

SWS\_Csm\_00959

SWS\_Csm\_01543

SWS\_Csm\_00951, SWS\_Csm\_00953, SWS\_Csm\_01012, SWS\_Csm\_01092

<span id="page-15-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_CryptoStack\_00008 The Crypto Stack shall allow

SRS\_CryptoStack\_00009 The Crypto Stack shall

SRS\_CryptoStack\_00010 The Crypto Stack shall

SRS\_CryptoStack\_00011 The Crypto Stack shall

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00358 The return type of init()

**Requirement Description Satisfied by**

shall be able to initialize variables and hardware in a separate initialization function

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions

of each AUTOSAR Basic Software Module shall be named according the defined

provide a function to read out the version information of a

pointer to a configuration structure as single parameter

separate main processing functions for read/receive and write/transmit data path

static configuration of keys used for cryptographic jobs

support reentrancy for all

conceal symmetric keys from the users of crypto services

conceal asymmetric private keys from the users of Crypto

random number generation as

crypto services

services

SRS\_CryptoStack\_00019 The Crypto Stack shall identify

than void if possible

are allowed to have

parameters

convention

dedicated module implementation

16 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

SWS\_Csm\_00984, SWS\_Csm\_00989

SWS\_Csm\_00984, SWS\_Csm\_00989

SWS\_Csm\_00992, SWS\_Csm\_00996

SWS\_Csm\_00001, SWS\_Csm\_00032,

SWS\_Csm\_01089, SWS\_Csm\_91004

SWS\_Csm\_01088, SWS\_Csm\_01091

SWS\_Csm\_00802, SWS\_Csm\_00803, SWS\_Csm\_00902, SWS\_Csm\_00903, SWS\_Csm\_00912, SWS\_Csm\_00922, SWS\_Csm\_00923, SWS\_Csm\_00927, SWS\_Csm\_00928, SWS\_Csm\_00930,

SWS\_Csm\_00982

SWS\_Csm\_00980

SWS\_Csm\_00955

SWS\_Csm\_00955

SWS\_Csm\_00506

SWS\_Csm\_01039

a cryptographic primitive which can be requested to a

encryption/decryption as a cryptographic primitive which can be requested to a driver

encryption/decryption as a cryptographic primitive which can be requested to a driver

MAC generation/verification as a cryptographic primitive which can be requested to a

asymmetric signature generation/verification as a cryptographic primitive which can be requested to a driver

hash calculation as a

cryptographic primitive which can be requested to a driver

provide an interface for the generation of asymmetric keys

provide an interface for the generation of symmetric keys

shall specify the interface and behavior of the callback function, if the asynchronous job processing mode is

the streaming approach for some selected services

distinguish between error

detected development errors to the Default Error Tracer

interface to be accessible via

driver SRS\_CryptoStack\_00020 The Crypto Stack shall identify

SRS\_CryptoStack\_00021 The Crypto Stack shall identify

SRS\_CryptoStack\_00022 The Crypto Stack shall identify

driver

SRS\_CryptoStack\_00023 The Crypto Stack shall identify

SRS\_CryptoStack\_00024 The Crypto Stack shall identify

SRS\_CryptoStack\_00026 The Crypto Stack shall

SRS\_CryptoStack\_00027 The Crypto Stack shall

SRS\_CryptoStack\_00082 The CSM module specification

selected

types

the RTE

SRS\_CryptoStack\_00087 The CSM module shall report

SRS\_CryptoStack\_00090 The CSM shall provide an

SRS\_CryptoStack\_00084 The CSM module shall use

SRS\_CryptoStack\_00086 The CSM module shall

symmetric

asymmetric

17 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

SWS\_Csm\_91105

SWS\_Csm\_00956

SWS\_Csm\_00186

SRS\_CryptoStack\_00091 The CSM shall provide one

SRS\_CryptoStack\_00095 The Crypto Driver module

SRS\_CryptoStack\_00103 The Crypto Stack shall

SWS\_BSW\_00050 Check parameters passed to

Provide--Port for each

SRS\_CryptoStack\_00100 Synchronous Job Processing SWS\_Csm\_01049 SRS\_CryptoStack\_00101 Asynchronous Job Processing SWS\_Csm\_01049

SRS\_CryptoStack\_00906 - SWS\_Csm\_00947 SRS\_CryptoStack\_01076 - SWS\_Csm\_01083

SRS\_CrytptoStack\_00029 - SWS\_Csm\_00959 SRS\_Csm\_00066 - SWS\_Csm\_01905

Initialization functions

SWS\_BSW\_00216 - SWS\_Csm\_01085

shall strictly separate error and status information

provide an interface for the derivation of symmetric keys

SRS\_CrytptoStack\_00028 - SWS\_Csm\_00966, SWS\_Csm\_00967

configuration

SWS\_Csm\_00934, SWS\_Csm\_00935, SWS\_Csm\_00936, SWS\_Csm\_00943, SWS\_Csm\_00946, SWS\_Csm\_01042, SWS\_Csm\_01074, SWS\_Csm\_01075, SWS\_Csm\_01077, SWS\_Csm\_01078, SWS\_Csm\_01079, SWS\_Csm\_01906, SWS\_Csm\_01910, SWS\_Csm\_01915, SWS\_Csm\_01920, SWS\_Csm\_01921, SWS\_Csm\_01922, SWS\_Csm\_01923, SWS\_Csm\_01924, SWS\_Csm\_01925, SWS\_Csm\_01926, SWS\_Csm\_01927, SWS\_Csm\_01928, SWS\_Csm\_09000, SWS\_Csm\_91023, SWS\_Csm\_91045, SWS\_Csm\_91046, SWS\_Csm\_91051, SWS\_Csm\_91052, SWS\_Csm\_91053, SWS\_Csm\_91054, SWS\_Csm\_91055, SWS\_Csm\_91056, SWS\_Csm\_91057, SWS\_Csm\_91058, SWS\_Csm\_91059, SWS\_Csm\_91060, SWS\_Csm\_91062,

SWS\_Csm\_00934, SWS\_Csm\_01042, SWS\_Csm\_91023, SWS\_Csm\_91062

SWS\_Csm\_91043, SWS\_Csm\_91044

18 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-2"></span><span id="page-18-1"></span>**7.1 Basic Architecture Guidelines**

of the CSM module in the following sections.

over the CRYIF.

statically assigned to this service.

19 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

synchronous execution and what key shall be used for the operation. It should be

**Figure 7-1 AUTOSAR Layered View with CSM**

The starting point for the description of the design of the CSM module is the

[7-1.](#page-18-2) The Service Layer is the highest layer of the Basic Software. Its task is to provide basic services for application and basic software modules, i.e. it offers the most relevant functionalities for application software and basic software modules. CSM is a service that provides cryptography functionality, based on a crypto driver which relies on a software library or on a hardware module. Also, mixed setups with multiple crypto drivers are possible. The CSM accesses the different CryptoDrivers

The CSM, as a service layer, provides the interface for SW-C or BSW for

cryptographic operations. The main task of the CSM is to schedule and prioritize services and to call the crypto interface (CryIf) for further operation. The CryIf schedules the requests to the crypto driver and its crypto driver object that was

The CSM uses a static configuration of primitives (CsmPrimitives) to define a cryptographic operation. Such a primitive is then assigned to a job configuration

(CsmJob) that determines further attributes like priority, asynchronous or

CSM module architecture on the basis of the AUTOSAR layered software

AUTOSAR Layered Software Architecture (see [Figure 7-1\)](#page-18-2). The description of the

architecture shall help to understand the specification of interfaces and functionalities

The architecture of AUTOSAR consists of several layers which can be seen in [Figure](#page-18-2) 

noted that the key is always located in the crypto driver itself and the CSM uses only

cryptographic operation and the key management. This allows to let an application concentrate on the required cryptographic operation like MAC calculation and verification whereas a key manager provides the keys during a configuration setup. The API of the CSM can roughly be divided into two categories: a direct API (mainly for key management) and a job-based API (mainly for cryptographic operations) (see

based API is configured in the job configuration and its associated CsmPrimitive . Job-based API functions will ignore API parameters that have an equivalent in the Crypto\_JobType job structure. The direct API has a direct correspondence of the functions in the CryIf and the Crypto Driver. These functions can only be called

synchronously. The CSM will pass the parameters from the application directly to the

corresponding CryIf function call. The job-based API uses a job structure, the Crypto\_JobType, that contains static and dynamic parameters and references to structures to provide all necessary information to the crypto driver to perform that job (see [Figure 7-3\)](#page-20-1). Every service that uses a job will use this structure. All necessary parameter for a service will be packed into the elements of the structure by the CSM and will then call the CryIf and this, in turn, will call the configured Crypto Driver.

. The Direct API is configured through key elements, whereas the job-

The separation of the keys and primitives allows to separate the API for the

a reference to it.

[Figure 7-2\)](#page-19-0)

crypto driver.

1

20 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<sup>1</sup> Historically, there are a few functions with direct synchronous API and a job based API, because the

<span id="page-19-0"></span>**Figure 7-2 API call tree for CSM, CryIf and Crypto. Divided into job-based API and Direct API**

configuration. The parameters for crypto service info, crypto algorithm family and mode determine the exact cryptographic algorithm that shall be performed in the

A job can run synchronously or asynchronously depending on the static

need for asynchronous execution was recognized afterwards.

**Crypto\_JobInfoType** - jobId: uint32 - jobPriority: uint32

«enumeration» **Crypto\_OperationModeType** CRYPTO\_OPERATIONMODE\_START CRYPTO\_OPERATIONMODE\_UPDATE CRYPTO\_OPERATIONMODE\_FINISH CRYPTO\_OPERATIONMODE\_SINGLECALL

«enumeration» **Crypto\_AlgorithmFamilyType** «enumeration» **Crypto\_AlgorithmModeType**

21 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_00022]** ⌈The CSM module shall allow parallel processing of different

**Figure 7-3 Structure of Crypto\_JobType (Job) and its dependencies**

**Crypto\_JobPrimitiveInfoType**

- primitiveInfo: const Crypto\_PrimitiveInfoType \* - processingType: Crypto\_ProcessingType

- callbackId: uint32 - cryIfKeyId: uint32

**[SWS\_Csm\_00942]** ⌈ If any of the SWS items *Csm[CsmPrimitives]AlgorithmFamily*,

*Csm[CsmPrimitives]Config* is set to CRYPTO\_ALGOFAM\_CUSTOM (0xFF) resp.

defined in the Crypto Driver shall be set to either of the fields "family", "mode" and/or "secondaryFamily" in Crypto\_AlgorithmInfoType (instead of the "CUSTOM" value 0xff

**[SWS\_Csm\_00941]** ⌈A job is an instance of a configurated cryptographic primitive.

**[SWS\_Csm\_00016]** ⌈ For each job just one instance shall be processed by CSM at a

CRYPTO\_ALGOMODE\_CUSTOM (0xFF), then the value of the reference to *CryptoPrimitiveAlgorithmFamilyCustom/CryptoPrimitiveAlgorithmFamilyCustomId*

*CryptoPrimitiveAlgorithmModeCustom/CryptoPrimitiveAlgorithmModeCustomId*

*Csm[CsmPrimitives]AlgorithmMode* and/or

*Csm[CsmPrimitives]SecondaryAlgorithmFamily* in the container

«enumeration» **Crypto\_ProcessingType** CRYPTO\_PROCESSING\_ASNC CRYPTO\_PROCESSING\_SYNC

**Crypto\_JobType**

- cryptoKeyId: uint32 - jobId: uint32

**Crypto\_JobRedirectionInfoType** - inputKeyElementId: uint32 - inputKeyId: uint32 - outputKeyElementId: uint32 - outputKeyId: uint32 - redirectionConfig: uint8 - secondaryInputKeyElementId: uint32 - secondaryInputKeyId: uint32 - secondaryOutputKeyElementId: uint32 - secondaryOutputKeyId: uint32 - tertiaryInputKeyElementId: uint32 - tertiaryInputKeyId: uint32

0..1

- jobInfoType: const Crypto\_JobInfoType \* - jobPrimitiveInfoType: const Crypto\_JobPrimitiveInfoType \* - jobPrimitiveInputOutput: Crypto\_JobPrimitiveInputOutputType - jobRedirectionInfoRef: Crypto\_JobRedirectionInfoType \*

- jobState: Crypto\_JobStateType - targetCryptoKeyId: uint32

<span id="page-20-1"></span>]

**class System**

«enumeration» **Crypto\_JobStateType** CRYPTO\_JOBSTATE\_IDLE CRPTO\_JOBSTATE\_ACTIVE

and/or

itself). ⌋()

⌋()

time. ⌋()

jobs.

<span id="page-20-0"></span>**7.2 General Behavior**

AUTOSAR CP R23-11

**Crypto\_JobPrimitiveInputOutputType** - cryIfKeyId: uint32 - inputLength: uint32 - inputPtr: char \*

- mode: Crypto\_OperationModeType - outputLengthPtr: char \* - outputPtr: char \* - secondaryInputLength: uint32 - secondaryInputPtr: char \* - secondaryOutputLengthPtr: char \* - secondaryOutputPtr: char \* - targetCryIfKeyId: uint32 - tertiaryInputLength: uint32 - tertiaryInputPtr: char \* - verifyPtr: char \*

**Crypto\_PrimitiveInfoType** - algorithm: const Crypto\_AlgorithmInfoType

«enumeration» **Crypto\_ServiceInfoType**

**Crypto\_AlgorithmInfoType** - family: Crypto\_AlgorithmFamilyType - keyLength: uint32 - mode: CryptoAlgorithmModeType - secondaryFamily: Crypto\_AlgorithmFamilyType

- resultLength: uint32 - service: const Crypto\_ServiceInfoType

⌋(SRS\_CryptoStack\_00009)

⌋()

⌋()

<span id="page-21-0"></span>⌋()

**[SWS\_Csm\_00017]** ⌈If a service of the CSM module is requested and the

**[SWS\_Csm\_00018]** ⌈If a service of the CSM module is requested, and the

CSM job needs to be queued and the queue is full, the job request shall be rejected

**[SWS\_Csm\_00019]** ⌈If an asynchronous interface is configured, the CSM module shall provide a main function Csm\_MainFunction() which is called cyclically to control

**[SWS\_Csm\_01039]** ⌈To unite a single call function and the streaming approach for the crypto services, there is the mode parameter, which determines the operation mode. This service operation is a flag field, indicating the operation mode "START", "UPDATE" or "FINISH". It declares explicitly what operation shall be performed. These operation modes can be mixed, and execute multiple operations at once. The diagram in **SWS\_Csm\_00024** shows the state machine of a job of this design.

Note: The actual transaction of the states is made in the layer, which works with

corresponding job is in "ACTIVE" state, the job request shall call

CryIf\_ProcessJob() and pass on the return value.

with the return value CRYPTO\_E\_BUSY.

processing of the jobs via a state machine.

7.2.1 **Normal Operation**

⌋(SRS\_CryptoStack\_00084)

**[SWS\_Csm\_00024]** ⌈

these states, i.e. in the Crypto Driver.

22 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

E\_OK

[successful finish]

23 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

[**SWS\_Csm\_01033]**⌈The CSM crypto services shall support to process multiple

Error E\_OK

**Idle**

Error **Finish**

Crypto\_Operationmode\_Finish

[error]

CRYPTO\_OPERATIONMODE\_UPDATE is not set, the Csm\_<Service>() function

**[SWS\_Csm\_01045]**⌈If the CRYPTO\_OPERATIONMODE\_START and

**Update**

Crypto\_Operationmode\_Update

[error]

[error]

Crypto\_Operationmode\_Update

CRYPTO\_OPERATIONMODE\_FINISH bits are set and the

operation mode inputs with a single call.

shall return with E\_NOT\_OK.

⌋()

**stm Domain Objects**

Initial

**Activ e**

**Start**

EntryPoint

Crypto\_Operationmode\_Start

⌋()

⌋()

Note: The coherent single call approach could improve the performance due to less overhead. Instead of calling the explicit API multiple times, only one call is necessary.

dedicated Crypto Driver Object is waiting for further input ("Update") until the "Finish"

This approach is intended to be used with small data input, which demand fast

state has been reached. No other job could be processed on this Crypto Driver

**[SWS\_Csm\_91005]** ⌈Each crypto primitive configuration shall be realized as a

**[SWS\_Csm\_91006]** ⌈Each job primitive configuration shall be realized as a constant

**[SWS\_Csm\_00028]** ⌈It shall be possible to create several configurations for each

**[SWS\_Csm\_00029]** ⌈When creating a primitive configuration, it shall be possible to configure all available and allowed schemes from the underlying Crypto Driver

**[SWS\_Csm\_00032]** ⌈If the asynchronous interface is chosen, each job primitive

**[SWS\_Csm\_00035]** ⌈When the synchronous interface is used, the interface functions shall immediately compute the result with the help of the underlying Crypto Stack

**[SWS\_Csm\_00037]** ⌈ If a synchronous job is issued and the priority is greater than the highest priority available in the queue, the CSM shall disable processing new jobs from the queue until the next call of the main function has finished that follows after

While operating with the streaming approach ("Start", "Update", "Finish") the

instance meanwhile.Functional Requirements

constant structure of type Crypto\_PrimitiveInfoType.

structure of type Crypto\_JobPrimitiveInfoType.

One configuration per job per primitive is possible.

configuration shall contain a callback function.

7.2.1.2 **Synchronous Job Processing**

completion of the currently processed job.

processing.

⌋()

⌋()

⌋()

Object. ⌋()

modules.

⌋()

⌋()

Note:

7.2.1.1 **Configuration**

cryptographic primitive.

⌋(SRS\_CryptoStack\_00082)

24 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Channels may hold jobs of both asynchronous and synchronous processing type. If

so, a synchronous job might not be accepted for processing although its job's priority

**[SWS\_Csm\_91007]** ⌈ If a synchronous job is issued and the priority is less than the

By pausing calls to the CSM main function with e.g. critical sections during calling the synchronous jobs, it can be ensured, that synchronous jobs can be processed in a row without having to wait for asynchronous jobs in between if they have a high enough priority. Also consider disabling queueing in the Crypto Driver Object to

synchronous jobs, the priorities of the synchronous jobs have to be smaller than the

**[SWS\_Csm\_00036]** ⌈If the asynchronous interface is used, the interface functions shall only hand over the necessary information to the underlying Crypto Stack

**[SWS\_Csm\_00039]** ⌈The users of the CSM shall be notified when a requested cryptographic service has been processed by calling the callback function from the

The CSM provides two services: (1) the crypto services itself and (2) key

As the underlying Crypto Driver can have its own queue, it can not always be ensured that the highest priority job provided by the application is processed next.

highest priority available in the queue, the CSM shall return CRYPTO\_E\_BUSY.

If the loading of asynchronous jobs from the queue shall not be paused by

is higher than those of all asynchronous jobs.

ensure fast processing of synchronous jobs.

7.2.1.3 **Asynchronous Job Processing**

Note:

⌋()

Note:

asynchronous jobs.

job primitive configuration.

7.2.2.1 **CSM module startup**

appropriate entity (e.g. BswM).

7.2.2 **Design Notes**

management.

modules.

⌋()

<span id="page-24-0"></span>⌋()

25 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The Csm\_Init() request shall not be responsible to trigger the initialization of the underlying CRYIF. It is assumed, that the underlying CRYIF will be initialized by any

Software components, which are using the CSM module, shall be responsible for checking global error and status information resulting from the CSM module startup.

7.2.2.2 **Crypto Services**

⌋()

⌋()

⌋()

⌋()

⌋()

Note:

computations.

computations.

operation mode.

key of this job.

**7.2.2.2.1 Usage of the CSM crypto services**

**[SWS\_Csm\_00734]**⌈CSM crypto services shall provide a Csm\_<Service>() API.

**[SWS\_Csm\_00924]**⌈The application shall be able to call Csm\_<Service>() with the operation mode CRYPTO\_OPERATIONMODE\_START to initialize cryptographic

**[SWS\_Csm\_00925]**⌈The application shall be able to call Csm\_<Service>() with the operation mode CRYPTO\_OPERATIONMODE\_UPDATE arbitrary often, but at least

**[SWS\_Csm\_01046]** ⌈The application shall be able to call Csm\_<Service>() with the operation mode CRYPTO\_OPERATIONMODE\_FINISH to finalize cryptographic

**[SWS\_Csm\_01055]** ⌈ Only the service operations HASH, MACGENERATE, MACVERIFY, ENCRYPT, DECRYPT, AEAD\_ENCRYPT, AEAD\_DECRYPT, SIGNATUREGENERATE, SIGNATUREVERIFY shall support the operation mode START, UPDATE and FINISH as specified from the API. For all other service

CRYPTO\_OPERATIONMODE\_SINGLECALL, even if the API does not provide an

Crypto\_JobType, where all the necessary information are stored to process the job. Part of this Crypto\_JobType is a Crypto\_JobPrimitiveInputOutputType, where all the information about the input and output parameters depending of the service are stored. A definition of the mapping from the API parameters of Csm\_<Service>() to

The Csm\_<Service>() will call the CryIf\_ProcessJob() with a pointer to

the parameters of Crypto\_JobPrimitiveInputOutputType, can be found in

CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT,

Interface, it needs to make sure that the element jobPrimitiveInfo-

one time, to feed the job's crypto primitive with input data.

operations, the CSM shall set the operation mode to

[SWS\_Crypto\_00073] of the Crypto Driver specification.

26 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

>cryIfKeyId in the job structure of Crypto\_JobType references to the assigned

**[SWS\_Csm\_01093]** ⌈If the CSM issues either the service CRYPTO\_MACGENERATE,

CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT, CRYPTO\_RANDOMGENERATE,

CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY to the Crypto

⌋()

respective crypto driver.

the respective crypto driver.

queue in Crypto Driver, too.

The size of the queue is configurable.

encrypt, decrypt, sign or verify data.

**7.2.2.2.2 Queuing**

CryIf key ID.

⌋()

27 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Note: The CryIf is responsible to transform this ID to the corresponding key ID of the

**[SWS\_Csm\_01094]** ⌈If one of the primitive services CRYPTO\_KEYSETVALID, CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE,

CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM are to be executed, the

>jobPrimitiveInputOutput->cryIfKeyId and, if applicable, Csm\_JobType- >jobPrimitiveInputOutput->targetCryIfKeyId with the corresponding

Note: The CryIf is responsible to transform these IDs to the corresponding key IDs of

The CSM may have several queues, where the jobs are lining up depending on their priority, to process multiple cryptographic requests. The path from a CSM queue via the CryIf to a Crypto Driver Object is called a *channel*. Each queue of the CSM is mapped to one channel to access the crypto primitives of the Crypto Driver Object.

To optimize the hardware usage of the Crypto Driver Object, there is optionally a

A Crypto Driver Object represents an instance of an independent crypto "device" (hardware or software, e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where users are able to

CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL,

CSM shall fill in the elements of the structure Csm\_JobType-

28 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 7-4 AUTOSAR Layered View with channels**

<span id="page-27-0"></span>[Figure 7-4](#page-27-0) illustrates an AUTOSAR Layered View with channels. In this example, there is a HSM with two Crypto Driver Objects (HW-AES and HW-RSA), each of them has an own channel. Each channel is connected to a CSM queue and a Crypto

In this case, both Crypto Driver Objects are processing a crypto job (AES-high and RSA) each, while the queue of the Crypto Driver Object contains one more job (AES-

Other scenarios with the same setup (without jobs in process or in queues) can be

If the Crypto Driver Object of the RSA is not busy, the job will be processed

 If the Crypto Driver Object of the RSA is busy, but the queue of the Crypto Driver Object is not full, the job will be listed into that queue in order of its priority. As soon as the Crypto Driver Object is free, the job with the highest

 If the Crypto Driver Object of the RSA is busy and the queue of the Crypto Driver Object is full, the job will be stored in the CSM queue in order of its

If the Crypto Driver Object of the RSA is busy and the queue of the Crypto

Driver Object as well as the CSM queue are full, the CSM rejects the request. If the Crypto Driver Object of the RSA is active, the job is already started in the Crypto Driver and is waiting for either more data to process or the finish

priority from the Crypto Driver Object queue will be executed.

low). If the HW-AES of the HSM finished the AES-high job, AES-low job will be

It will be assumed, that a new job of an application calls RSA.

Driver Object queue.

processed as next one.

immediately.

priority.

command.

derived as follows:

29 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_00940]** ⌈It shall be possible to queue CSM jobs in configured

The higher the job priority value, the higher the job's priority.

services operation requests ("First-In-First-Out").

diagram SWS\_Csm\_01041.

**[SWS\_Csm\_00944]** ⌈The CsmQueues shall sort the jobs according to the configured

**[SWS\_Csm\_91072]** ⌈ A service operation shall only be added to the queue if the data consistency of the job structure can be guaranteed. This shall be particularly considered when services with the same jobID are added to the queue (e.g. with subsequent calls to Csm\_SignatureVerify() and Csm\_SaveContextJob()). If

**[SWS\_Csm\_91073]** ⌈ ⌈ If services with the same JobID can be added to the queue, then the order of execution of these services shall correspond to the order if incoming

**[SWS\_Csm\_91074]** ⌈The Csm\_<Service>() function shall behave as shown in

this cannot be guaranteed, the service operation shall return with E\_BUSY.

CsmQueues in the CSM.

⌋()

⌋()

⌋()

⌋()

⌋()

job's priority.

**[SWS\_Csm\_01041]**⌈

⌋()

30 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Synchronous job processing and queuing might not be useful. So, if synchronous job processing is chosen, the queue sizes should be "0". However, it is also possible to

If the job has the state "active" the CSM shall assume, that the mapped cryptographic driver instance is currently processing this job and the caller wants to continue with the operation (e.g. feeding more data using "update"). The plausibility check has to

use channels (including queues) with synchronous and asynchronous jobs.

be performed in the cryptographic driver instance.

The queued jobs can be passed to the CRYIF in the Csm\_MainFunction().

7.2.2.3 **Key Management**

from the CSM module:

**[SWS\_Csm\_01022]** ⌈

⌋()

⌋()

MAC

Signature

Random

Cipher/AEAD

Key Exchange

Key Derivation

2

Csm\_<Service>() function, only.

31 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_00950]** ⌈Services belonging to the key management shall provide the

Examples of key elements are the key material itself, an initialization vector, a seed

configuration. The Crypto Stack API uses the following key element index definition

Key Material CRYPTO\_KE\_MAC\_KEY 1

Proof (SHE) CRYPTO\_KE\_MAC\_PROOF 2

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

Key Material CRYPTO\_KE\_SIGNATURE\_KEY 1

ECC curve type CRYPTO\_KE\_SIGNATURE\_CURVETYPE 29

Seed State CRYPTO\_KE\_RANDOM\_SEED\_STATE 3

Algorithm CRYPTO\_KE\_RANDOM\_ALGORITHM 4

Key Material CRYPTO\_KE\_CIPHER\_KEY 1

Proof (SHE) CRYPTO\_KE\_CIPHER\_PROOF 2

Init Vector CRYPTO\_KE\_CIPHER\_IV 5

nd Key Material CRYPTO\_KE\_CIPHER\_2NDKEY 7

Base CRYPTO\_KE\_KEYEXCHANGE\_BASE 8

Private Key CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY 9

Own Public Key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY 10

Shared Value CRYPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE 1

Algorithm CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM 12

ECC curve type CRYPTO\_KE\_KEYEXCHANGE\_CURVETYPE 29

Password CRYPTO\_KE\_KEYDERIVATION\_PASSWORD 1

Salt CRYPTO\_KE\_KEYDERIVATION\_SALT 13

Iterations CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS 14

**[SWS\_Csm\_00954]** ⌈A key consists of one or more key elements.

for random number generation, or the proof of the SHE standard.

Keys, i.e. the corresponding key IDs have symbolic names given by the

*Crypto Service: key element: key element Name: key element ID:*

operation (M1+M2+M3) and (M4+M5).

BASE64 string.

BASE64 string.

(BER coding) with identification. The data is provided in binary form, not, e.g. as a

(BER coding) with identification. The data is provided in binary form, not, e.g. as a

(BER coding). The key material is provided in binary form, not, e.g. as a BASE64 string.

(BER coding). The key material is provided in binary form, not, e.g. as a BASE64 string.

Algorithm CRYPTO\_KE\_KEYDERIVATION\_ALGORITHM 15

ECC curve type CRYPTO\_KE\_KEYDERIVATION\_CURVETYPE 29

Key Material CRYPTO\_KE\_KEYGENERATE\_KEY 1

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

Algorithm CRYPTO\_KE\_KEYGENERATE\_ALGORITHM 17

ECC curve type CRYPTO\_KE\_KEYGENERATE\_CURVETYPE 29

**[SWS\_Csm\_00951]** ⌈For each key element that contains cryptographic key material, the format of the provided key shall be specified in the configuration used for data exchange, e.g. for Csm\_KeyElementGet() or Csm\_KeyElementSet().The key

CRYPTO\_KE\_FORMAT\_BIN\_OCTET Key provided as octet value in binary form<sup>1</sup>

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY Public key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PRIVATEKEY Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY Public key material in ASN.1 coded form

A binary Octet is the integer representation in base 256. A large value can be splitted into his factors:

Rationale: An asymmetric key can either be provided with or without identification. The identification is used to uniquely identify the key itself that is provided, so that the key parser can check if the key material is appropriate or not. Without identification, the key material must correspond to the format that is specified for this key. Following IETF standards, the identification of a key is provided as an object identifier (OID) as

Let the Octet Xi have the integer value xxLen-i for 1 <= i <= xLen. The octet is then

interferences with future extended versions of the Crypto Stack.

+ xxLen–2 \* 256xLen–2 + … + x<sup>1</sup> \* 256 + x0. where 0 <= x<sup>i</sup> < 256.

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS Combined input/output keys for SHE

The key elements indices of **SWS\_Csm\_1022** can be extended by the vendor.

formats supported by a specific crypto driver are part of the pre-configuration

information that comes along with the crypto driver.

**[SWS\_Csm\_00953]** ⌈The following key formats are available:

⌋(SRS\_CryptoStack\_00008)

x = x xLen–1 \* 256xLen–1

X = X1 X<sup>2</sup> .. XxLen

part of the ASN.1 description. ⌋ (SRS\_CryptoStack\_00008)

⌋()

Key Generate

⌋()

32 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_00952]** ⌈Vendor specific keyElementIds should start 1000 to avoid

AUTOSAR CP R23-11

.

Note:

33 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The key elements CRYPTO\_KE\_[…]\_ALGORITHM are used to configure the behavior

**[SWS\_Csm\_01092]** ⌈If a cryptographic primitive uses elliptic curve algorithm but the concrete curve parameter cannot sufficiently specified by its algorithm families and its algorithm mode, an additional key element of type CRYPTO\_KE\_xxxxx\_CURVETYPE shall be used to provide the required information. This information is set at runtime through the key element interface. The data of the key element shall be set with its

Example: Definition for an ECC Brainpool 160 P1 key used for signature generation.

of the key management functions, because they are independent of jobs and

therefore can not be configured like a primitive.

object identifier follows the format defined in [\[19\]](#page-12-2) and [\[20\].](#page-12-3)

const uint8 \* EccKey = { 0x12, 0x23, 0x34, ... }

algorithm(3) signatureAlgorithm(3) ecSign(2) ecStdCurvesAndGeneration(8) ellipticCurve(1)}

; //OID definition of ECC Brainpool 160 P1

7.2.2.4 **Redirection of Input and/or Output of Crypto Jobs**

// {iso(1) identified-organization(3) teletrust(36)

const uint8 \* EccType = { 1, 3, 36, 3, 3, 2, 8, 1, 1 }

Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_KEY, EccKey,

Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_CURVETYPE,

**[SWS\_Csm\_91013]** ⌈The input and/or output data of a job can be re-directed to a key element. Which input and output value to which key and its key element is redirected shall be statically configured at compile time and shall not be changed at

**[SWS\_Csm\_91014]** ⌈If an input or output value of a job is re-directed to a key element (CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing) and the

⌋(SRS\_CryptoStack\_00008)

; // The required key value.

// According to RFC5639:

brainpoolP160r1(1)

sizeof(EccKey) );

runtime.

⌋()

EccType, sizeof(EccType) ); Csm\_KeySetValid(MyEccKeyId);

corresponding input or output length value is not set to 0, the job shall not be

**[SWS\_Csm\_91015]** ⌈If input or output redirection is not used for a job (no

jobRedirectionInfoRef shall be set to NULL\_PTR. If redirection is used

**[SWS\_Csm\_91016]** ⌈The structure Crypto\_JobRedirectionInfoType contains

redirectionConfig is provided that indicates which input and/or output value is

The value of redirectionConfig is a bit coded value that is used to indicate, which of the input and output buffers are redirected. If the least significant bit (Bit #0 or 0x01) of redirectionConfig is set the primary input key and its element is redirected and the value of inputKeyId and inputKeyElementId must indicate the element that is used for input buffer instead of the inputPtr and its length. If Bit #1 is set, the secondaryInputBuffer is redirected to the secondary input key is set and the key and key elements must be set, and Bit #2 is used for the tertiary input

If Bit #4 is set the outputPtr is redirected to the output key element of the output key. Bit #5 indicates the redirection of the secondary output buffer to the secondary key and its key element. If a bit is set to 0 the input or output shall not be redirected

Example: A value of redirectionConfig of "00110001" indicates that the input should be gathered from the inputKeyElement of inputKeyId and that the

outputKeyElement of outputKeyId and secondaryOutputKeyElement of

The job context interface allows to save or restore the context data of the workspace for a specific crypto service from the crypto driver. This allows to store all dynamically created data within a crypto driver so that it can later be restored to continue this

Key element data are not affected. This means, that key elements are not part of the

context data and must be set or read by the key element interface separately if

output buffer and secondary output buffer shall be redirected to the

operation at the exact point where the context snapshot was taken.

information which key elements shall be used for redirection. A bit field called

CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing),

jobRedirectionInfoRef shall point to a structure of

(CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing) the

processed and E\_NOT\_OK shall be returned.

Crypto\_JobRedirectionInfoType.

key. Bit #3 is reserved for future use.

to the associated Key Element.

secondaryOutputKeyId.

7.2.2.5 **Job context interface**

⌋()

⌋()

⌋()

necessary.

redirected.

34 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91069]** ⌈ In addition to the standard error detection described in chapter 7.4, on a call to Csm\_SaveContextJob() or Csm\_RestoreContextJob() the CSM shall check if the related job is currently active. If so, the operation shall

continue as specified. Otherwise (the job is in IDLE state), the function shall

Csm\_RestoreContextJob() the CSM shall check if the related job is currently actively processing data, means the CSM has scheduled an operation related to this

Csm\_SaveContextJob() the CSM shall check if the job references to either of the

CSM\_E\_SERVICE\_TYPE shall be reported to the DET when CsmDevErrorDetect is

CsmDecryptAEAD, CsmDecrypt, CsmMacGenerate, CsmMacVerify, CsmSignatureGenerate or CsmSignatureVerify. If so, the operation shall

continue as specified. Otherwise, the operation shall not be performed and

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

Csm Configuration ID out of range CSM\_E\_PARAM\_HANDLE 0x04

API request called before initialization of CSM module CSM\_E\_UNINIT 0x05

Initialization of CSM module failed CSM\_E\_INIT\_FAILED 0x07

API request called with invalid processing mode CSM\_E\_PROCESSING\_

Mismatch between the called API request and the service

API request called with invalid parameter (Nullpointer) CSM\_E\_PARAM\_

job to the driver and is waiting for a response. In this case, the function shall

**[SWS\_Csm\_91070]** ⌈ On a call to Csm\_SaveContextJob() or

**[SWS\_Csm\_91071]** ⌈ On a call to Csm\_RestoreContextJob() or

CsmPrimitive CsmHash, CsmEncrypt, CsmEncryptAEAD,

immediately return with E\_NOT\_OK.

immediately return with E\_NOT\_OK.

<span id="page-34-0"></span>**7.3 Error Classification**

may occur in BSW modules.

7.3.1 **Development Errors**

**[SWS\_Csm\_91004]**⌈

<span id="page-34-1"></span>the respective subsections below.

⌋()

⌋()

true. ⌋()

35 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

type of the job CSM\_E\_SERVICE\_TYPE 0x09

AUTOSAR CP R23-11

*value*

POINTER 0x01

MODE 0x08

<span id="page-35-0"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-35-1"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-35-2"></span>There are no transient faults.

7.3.4 **Production Errors**

**7.4 Error Detection**

⌋()

⌋()

is true. ⌋()

CsmDevErrorDetect is true.

when CsmDevErrorDetect is true.

<span id="page-35-3"></span>There are no production errors.

7.3.5 **Extended Production Errors**

<span id="page-35-4"></span>There are no extended production errors.

7.3.3 **Transient Faults**

7.3.2 **Runtime Errors**

**[SWS\_Csm\_01089]**⌈

36 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91008]** ⌈ While the CSM is not initialized and any function of the CSM API is called, except of CSM\_Init() and Csm\_GetVersionInfo(), the operation shall not be performed and CSM\_E\_UNINIT shall be reported to the DET when

corresponding input or output data are not re-directed to a key element, the operation shall not be performed and CSM\_E\_PARAM\_POINTER shall be reported to the DET

**[SWS\_Csm\_91011]** ⌈If a CSM API with a ID handle in its interface is called and the

CSM\_E\_PARAM\_HANDLE shall be reported to the DET when CsmDevErrorDetect

**[SWS\_Csm\_91009]** ⌈If a pointer to null is passed to an API function and the

ID handle is out of range, the operation shall not be performed and

*Type of error Related error code Error value*

Queue overrun CSM\_E\_QUEUE\_FULL 0x01

**[SWS\_Csm\_01091]** ⌈If a CSM API with a job handle (called jobId) in its interface is called and the Crypto\_ServiceInfoType of the job does not match the requested service, the operation shall not be performed and CSM\_E\_SERVICE\_TYPE shall be

**[SWS\_Csm\_01088]** ⌈If a CSM job needs to be queued and the queue is full, the

In case the Crypto-Stack is distributed across several partitions, Csm shall allow calls

**[SWS\_Csm\_91065]** ⌈ CsmQueues shall be handled within the MainFunction, which

**[SWS\_Csm\_91066]** ⌈ The Csm module shall apply appropriate mechanisms to allow

In case the a CsmJob is not processed inside MainFunction context at all (Synchronous interfacing), the MainFunction assignment (via the respective

calls of Csm\_<Service>() API from partitions its CsmJobs are assigned to.

CsmQueue) defines the partition, where the CsmJob is assigned to.

reported to the DET when CsmDevErrorDetect is true.

runtime error CSM\_E\_QUEUE\_FULL shall be reported to the DET.

<span id="page-36-0"></span>Note: The indication of a queue overrun is logged as runtime error.

⌋(SRS\_CryptoStack\_00087)

⌋(SRS\_CryptoStack\_00087)

of its <sevice> APIs in different partitions.

is referenced via CsmQueueMainFunctionRef.

**7.5 Multicore**

⌋()

⌋()

Note:

37 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-37-0"></span>**8 API Specification**

<span id="page-37-1"></span>**8.1 Imported types**

**8.2 Type Definitions**

**[SWS\_Csm\_91043]**⌈

*Range*

*Description* --

*Available* 

<span id="page-37-3"></span>8.2.1 **Extension to Std\_ReturnType**

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

*via* Crypto\_GeneralTypes.h

⌋(SRS\_CryptoStack\_00095)

CRYPTO\_E\_CUSTOM\_

shall be imported.

<span id="page-37-2"></span>⌋()

38 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

ERROR 0x0E Custom processing failed.

**[SWS\_Csm\_00068]** ⌈Only the standard AUTOSAR types provided by Std\_Types.h

CRYPTO\_E\_BUSY 0x02 The service request failed because the service is still busy

EXHAUSTED 0x04 The service request failed because the entropy of

READ\_FAIL 0x06 The service request failed because read access was denied

WRITE\_FAIL 0x07 The service request failed because the writing access failed

AVAILABLE 0x08 The service request failed because at least one

VALID 0x09 The service request failed because the key is invalid.

MISMATCH 0x0A The service request failed because the key size does not match.

CANCELED 0x0C The service request failed because the Job has been canceled.

EMPTY 0x0D The service request failed because of uninitialized source key element.

the random number generator is exhausted

required key element is not available.

<span id="page-38-0"></span>8.2.2 **Csm\_ConfigType**

*Kind* Structure

*Name* Csm\_ConfigType

implementation specific

specific.

*Description* Configuration data structure of Csm module

CRYPTO\_ALGOFAM\_NOT\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

*Comment* The content of the configuration data structure is implementation

*Type* --

8.2.3 **Crypto\_AlgorithmFamilyType**

*Name* Crypto\_AlgorithmFamilyType

**[SWS\_Csm\_01085]**⌈

*Elements*

*Available* 

*Range*

*via* Csm.h

<span id="page-38-1"></span>⌋(SWS\_BSW\_00216)

**[SWS\_Csm\_01047]**⌈

*Kind* Enumeration

39 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

SET 0x00 Algorithm family is not set

CRYPTO\_ALGOFAM\_SHA1 0x01 SHA1 hash

SHA2\_224 0x02 SHA2-224 hash

SHA2\_256 0x03 SHA2-256 hash

SHA2\_384 0x04 SHA2-384 hash

SHA2\_512 0x05 SHA2-512 hash

SHA2\_512\_224 0x06 SHA2-512/224 hash

SHA2\_512\_256 0x07 SHA2-512/256 hash

SHA3\_224 0x08 SHA3-224 hash

SHA3\_256 0x09 SHA3-256 hash

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

SHA3\_384 0x0a SHA3-384 hash

SHA3\_512 0x0b SHA3-512 hash

SHAKE128 0x0c SHAKE128 hash

SHAKE256 0x0d SHAKE256 hash

RIPEMD160 0x0e RIPEMD hash

BLAKE\_1\_256 0x0f BLAKE-1-256 hash

BLAKE\_1\_512 0x10 BLAKE-1-512 hash

BLAKE\_2s\_256 0x11 BLAKE-2s-256 hash

BLAKE\_2s\_512 0x12 BLAKE-2s-512 hash

CRYPTO\_ALGOFAM\_3DES 0x13 3DES cipher

CRYPTO\_ALGOFAM\_AES 0x14 AES cipher

CRYPTO\_ALGOFAM\_RSA 0x16 RSA cipher

SIPHASH 0x1c SipHash

CHACHA 0x15 ChaCha cipher

ED25519 0x17 ED22519 elliptic curve

BRAINPOOL 0x18 Brainpool elliptic curve

ECCNIST 0x19 NIST ECC elliptic curves

CRYPTO\_ALGOFAM\_RNG 0x1b Random Number Generator

ECCANSI 0x1e Elliptic curve according to ANSI X9.62

CRYPTO\_ALGOFAM\_DRBG 0x20 Random number generator according to

FIPS186 0x21 Random number generator according to FIPS 186.

NIST SP800-90A

ECCSEC 0x1f Elliptic curve according to SECG

40 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Cipher padding mode. Fill/verify data with 0, but first bit after the data is 1. Eg. "DATA" &

PADDING\_PKCS7 0x22 Cipher padding according to PKCS.7

PBKDF2 0x24 Password-Based Key Derivation Function 2

KDFX963 0x25 ANSI X9.63 Public Key Cryptography

CRYPTO\_ALGOFAM\_SM3 0x29 Chinese hash algorithm based on [x02]

CRYPTO\_ALGOFAM\_HKDF 0x2B HMAC-based extract-and-expand key

derivation function

CRYPTO\_ALGOFAM\_SM2 0x27 SM2 elliptic curve algorithm

CRYPTO\_ALGOFAM\_EEA3 0x28 Stream cipher based on [x01]

CRYPTO\_ALGOFAM\_EIA3 0x2A Authentication algorithm [x01]

ECDSA 0x2C Elliptic-curve Digital Signatures

X25519 0x2E Elliptic curve X25519 for ECDH

CRYPTO\_ALGOFAM\_ECDH 0x2F Elliptic-curve Diffie Hellman

CUSTOM 0xff Custom algorithm family

POLY1305 0x2D MAC calculation algorithm

CRYPTO\_ALGOFAM\_DH 0x26 Diffie-Hellman

0x80 & 0x00...

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

*Description* Enumeration of the algorithm family.

*via* Crypto\_GeneralTypes.h

8.2.4 **Crypto\_AlgorithmModeType**

*Name* Crypto\_AlgorithmModeType

*Available* 

*Range*

**[SWS\_Csm\_01048]**⌈

*Kind* Enumeration

<span id="page-40-0"></span>⌋()

PADDING\_ONEWITHZEROS 0x23

41 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_SET 0x00 Algorithm key is not set

CRYPTO\_ALGOMODE\_ECB 0x01 Blockmode: Electronic Code Book

Ciphertext Stealing

PKCS#1 v1.5 padding

Random Bit Generator

Padding

CRYPTO\_ALGOMODE\_CBC 0x02 Blockmode: Cipher Block Chaining

CRYPTO\_ALGOMODE\_CFB 0x03 Blockmode: Cipher Feedback Mode

CRYPTO\_ALGOMODE\_OFB 0x04 Blockmode: Output Feedback Mode

CRYPTO\_ALGOMODE\_GCM 0x06 Blockmode: Galois/Counter Mode

CRYPTO\_ALGOMODE\_XTS 0x07 XEX Tweakable Block Cipher with

OAEP 0x08 RSA Optimal Asymmetric Encryption

PSS 0x0a RSA Probabilistic Signature Scheme

PKCS1\_v1\_5 0x0b RSA signature with PKCS#1 v1.5

CRYPTO\_ALGOMODE\_8ROUNDS 0x0c 8 rounds (e.g. ChaCha8)

CRYPTO\_ALGOMODE\_12ROUNDS 0x0d 12 rounds (e.g. ChaCha12)

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e 20 rounds (e.g. ChaCha20)

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 Counter-based Deterministic

AESKEYWRAP 0x16 AES Key Wrap (RFC 3394)

CRYPTO\_ALGOMODE\_CUSTOM 0xff Custom algorithm mode

CRYPTO\_ALGOMODE\_HMAC 0x0f Hashed-based MAC

CRYPTO\_ALGOMODE\_CMAC 0x10 Cipher-based MAC

CRYPTO\_ALGOMODE\_GMAC 0x11 Galois MAC

SIPHASH\_2\_4 0x13 Siphash-2-4

SIPHASH\_4\_8 0x14 Siphash-4-8

CRYPTO\_ALGOMODE\_PXXXR1 0x15 ANSI R1 Curve

PKCS1\_v1\_5 0x09 RSA encryption/decryption with

CRYPTO\_ALGOMODE\_CTR 0x05 Blockmode: Counter Modex

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSASSA\_

CRYPTO\_ALGOMODE\_RSASSA\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

*Description* Enumeration of the algorithm mode

*via* Crypto\_GeneralTypes.h

*Available* 

⌋()

42 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_REDIRECT\_CONFIG\_PRIMARY\_INPUT 0x01 --

CRYPTO\_REDIRECT\_CONFIG\_SECONDARY\_INPUT 0x02 --

CRYPTO\_REDIRECT\_CONFIG\_TERTIARY\_INPUT 0x04 --

CRYPTO\_REDIRECT\_CONFIG\_PRIMARY\_OUTPUT 0x10 --

CRYPTO\_REDIRECT\_CONFIG\_SECONDARY\_OUTPUT 0x20 --

*Description* Defines which of the input/output parameters are re-directed to a key element. The

values can be combined to define a bit field.

*Comment* Identifier for the job structure.

*Comment* Determines the current job state.

*Type* Crypto\_JobPrimitiveInputOutputType

and the crypto primitive.

*Type* const Crypto\_JobPrimitiveInfoType\*

the job and the crypto primitive.

*Type* Crypto\_JobStateType

<span id="page-42-0"></span>8.2.5 **Crypto\_InputOutputRedirectionConfigType**

*Name* Crypto\_InputOutputRedirectionConfigType

**[SWS\_Csm\_91024]**⌈

*Range*

*Available* 

*Elements*

<span id="page-42-1"></span>⌋()

*Kind* Enumeration

*via* Crypto\_GeneralTypes.h

8.2.6 **Crypto\_JobType**

*Kind* Structure

*Name* Crypto\_JobType

jobId

jobState

*Type* uint32

jobPrimitiveInputOutput

jobPrimitiveInfo

**[SWS\_Csm\_01013]**⌈

43 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Structure containing input and output information depending on the job

*Comment* Pointer to a structure containing further information which depends on

jobRedirectionInfoRef

cryptoKeyId

*Type* uint32

targetCryptoKeyId

*Type* uint32

*Type* const uint32

jobPriority

primitive.

*via* Crypto\_GeneralTypes.h

8.2.7 **Crypto\_JobStateType**

*Name* Crypto\_JobStateType

CRYPTO\_

CRYPTO\_ JOBSTATE\_ ACTIVE

*via* Crypto\_GeneralTypes.h

*Description* Enumeration of the current job state.

**[SWS\_Csm\_01028]**⌈

*Kind* Enumeration

*Available* 

*Range*

*Available* 

⌋()

<span id="page-43-0"></span>⌋()

*Type* Crypto\_JobRedirectionInfoType\*

Crypto Interface.

the Crypto Interface.

0x01

as input and output for jobs.

*Comment* Pointer to a structure containing further information on the usage of keys

*Comment* Identifier of the Crypto Driver key. The identifier shall be written by the

*Comment* Target identifier of the Crypto Driver key. The identifier shall be written by

*Comment* Specifies the importance of the job (the higher, the more important).

JOBSTATE\_IDLE 0x00 Job is in the state "idle". This state is reached after Csm\_

Init() or when the "Finish" state is finished.

when the "update" or "start" operation finishes.

Job is in the state "active". There was already some input or there are intermediate results. This state is reached,

*Description* Structure which contains further information, which depends on the job and the crypto

44 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-44-0"></span>8.2.8 **Crypto\_JobPrimitiveInputOutputType**

*Name* Crypto\_JobPrimitiveInputOutputType

*Type* const uint8\*

*Comment* Pointer to the input data.

*Comment* Contains the input length in bytes.

requested service.

*Comment* Contains the tertiary input length in bytes.

*Comment* Pointer to the output data.

bytes.

*Comment* Pointer to the secondary input data (for MacVerify, SignatureVerify).

*Comment* Contains the secondary input length in bits or bytes, depending on the

*Comment* Pointer to the tertiary input data (for MacVerify, SignatureVerify).

**[SWS\_Csm\_01009]**⌈

*Kind* Structure

inputPtr

inputLength

*Type* uint32

secondaryInputPtr

*Type* const uint8\*

secondaryInputLength

*Type* const uint8\*

tertiaryInputLength

*Type* uint32

*Type* uint8\*

outputLengthPtr

*Type* uint32\*

secondaryOutputPtr

*Type* uint8\*

outputPtr

*Type* uint32

tertiaryInputPtr

*Elements*

45 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Holds a pointer to a memory location containing the output length in

*Comment* Pointer to the secondary output data.

length in bytes.

*Type* Crypto\_VerifyResultType\*

*Type* Crypto\_OperationModeType

*Comment* Holds a pointer to a memory location containing the secondary output

*Comment* Output pointer to a memory location holding a Crypto\_VerifyResultType

*Comment* Indicator of the mode(s)/operation(s) to be performed

*Comment* Holds the CryIf key id for key operation services.

*Comment* Holds the target CryIf key id for key operation services.

*Description* Structure which contains input and output information depending on the job and the

secondaryOutputLengthPtr

*Type* uint32\*

verifyPtr

mode

cryIfKeyId

*Type* uint32

targetCryIfKeyId

crypto primitive.

*via* Crypto\_GeneralTypes.h

8.2.9 **Crypto\_JobPrimitiveInfoType**

*Name* Crypto\_JobPrimitiveInfoType

callbackId

primitiveInfo

*Type* uint32

*Available* 

*Elements*

**[SWS\_Csm\_01012]**⌈

*Kind* Structure

<span id="page-45-0"></span>⌋()

*Type* uint32

46 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

configured service is finished.

*Type* const Crypto\_PrimitiveInfoType\*

*Comment* Internal identifier of the callback function, to be called by Csm, if the

*Comment* Pointer to a structure containing further configuration of the crypto

*Comment* Determines the synchronous or asynchronous behavior.

*Description* Structure which contains further information, which depends on the job and the crypto

CRYPTO\_HASH 0x00 Hash Service

CRYPTO\_MACGENERATE 0x01 MacGenerate Service

CRYPTO\_MACVERIFY 0x02 MacVerify Service

CRYPTO\_ENCRYPT 0x03 Encrypt Service

CRYPTO\_DECRYPT 0x04 Decrypt Service

CRYPTO\_AEADENCRYPT 0x05 AEADEncrypt Service

CRYPTO\_AEADDECRYPT 0x06 AEADDecrypt Service

CRYPTO\_SIGNATUREVERIFY 0x08 SignatureVerify Service

CRYPTO\_RANDOMSEED 0x0C RandomSeed Service

CRYPTO\_KEYGENERATE 0x0D KeyGenerate Service

CRYPTO\_KEYDERIVE 0x0E KeyDerive Service

CRYPTO\_RANDOMGENERATE 0x0B RandomGenerate Service

KEYEXCHANGECALCPUBVAL 0x0F KeyExchangeCalcPubVal

Service

CRYPTO\_SIGNATUREGENERATE 0x07 SignatureGenerate Service

primitives

*Comment* Identifier of the CryIf key.

*Type* Crypto\_ProcessingType

cryIfKeyId

*Type* uint32

processingType

primitive.

*via* Crypto\_GeneralTypes.h

<span id="page-46-0"></span>⌋(SRS\_CryptoStack\_00008)

*Kind* Enumeration

**[SWS\_Csm\_01031]**⌈

8.2.10 **Crypto\_ServiceInfoType**

*Name* Crypto\_ServiceInfoType

CRYPTO\_

*Available* 

*Range*

47 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Service

KEYEXCHANGECALCSECRET 0x10 KeyExchangeCalcSecret

CRYPTO\_KEYSETVALID 0x13 KeySetValid Service

CRYPTO\_KEYSETINVALID 0x14 KeySetInvalid Service

Bit structure which indicates which buffer shall be redirected to a key element. Values from Crypto\_InputOutputRedirectionConfigType can be

used and combined with unary OR operation.

*Comment* Identifier of the key element which shall be used as input

*Comment* Identifier of the key which shall be used as secondary input

*Comment* Identifier of the key element which shall be used as secondary input

*Comment* Identifier of the key which shall be used as input

CRYPTO\_CUSTOM\_SERVICE 0x15 Custom service job

CRYPTO\_

*via* Crypto\_GeneralTypes.h

8.2.11 **Crypto\_JobRedirectionInfoType**

*Name* Crypto\_JobRedirectionInfoType

redirectionConfig

*Type* uint8

*Type* uint32

inputKeyElementId

*Type* uint32

secondaryInputKeyId

secondaryInputKeyElementId

*Type* uint32

*Type* uint32

tertiaryInputKeyId

*Type* uint32

*Comment*

inputKeyId

*Available* 

*Elements*

**[SWS\_Csm\_91026]**⌈

*Kind* Structure

<span id="page-47-0"></span>⌋()

*Description* Enumeration of the kind of the service.

48 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Identifier of the key which shall be used as tertiary input

*Comment* Identifier of the key which shall be used as output

*Comment* Identifier of the key element which shall be used as output

*Comment* Identifier of the key which shall be used as secondary output

*Comment* Identifier of the key element which shall be used as secondary output

Structure which holds the identifiers of the keys and key elements which shall be used as input and output for a job and a bit structure which indicates which buffers shall be

*Comment* Identifier of the key element which shall be used as tertiary input

tertiaryInputKeyElementId

*Type* uint32

*Type* uint32

outputKeyElementId

*Type* uint32

secondaryOutputKeyId

secondaryOutputKeyElementId

redirected to those key elements.

*Type* uint32

*Type* uint32

*via* Crypto\_GeneralTypes.h

8.2.12 **Crypto\_AlgorithmInfoType** 

*Name* Crypto\_AlgorithmInfoType

secondaryFamily

family

**[SWS\_Csm\_01008]**⌈

*Kind* Structure

*Description*

*Available* 

*Elements*

<span id="page-48-0"></span>⌋()

outputKeyId

49 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Crypto\_AlgorithmFamilyType

*Type* Crypto\_AlgorithmFamilyType

*Comment* The family of the algorithm

*Comment* The secondary family of the algorithm

*Type* Crypto\_AlgorithmModeType

*Comment* The key length in bits to be used with that algorithm

*Comment* The operation mode to be used with that algorithm

CRYPTO\_PROCESSING\_ASYNC 0x00 Asynchronous job processing

CRYPTO\_PROCESSING\_SYNC 0x01 Synchronous job processing

*Description* Structure which determines the exact algorithm. Note, not every algorithm needs to specify all fields. AUTOSAR shall only allow valid combinations.

keyLength

mode

*via* Crypto\_GeneralTypes.h

8.2.13 **Crypto\_ProcessingType**

*Kind* Enumeration

*Name* Crypto\_ProcessingType

*Available via* Crypto\_GeneralTypes.h

8.2.14 **Crypto\_PrimitiveInfoType**

*Name* Crypto\_PrimitiveInfoType

service

algorithm

**[SWS\_Csm\_01011]**⌈

*Elements*

*Kind* Structure

*Description* Enumeration of the processing type.

<span id="page-49-1"></span>⌋(SRS\_CryptoStack\_00100, SRS\_CryptoStack\_00101)

**[SWS\_Csm\_01049]**⌈

*Available* 

*Range*

<span id="page-49-0"></span>⌋()

*Type* uint32

50 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the enum of the used service, e.g. Encrypt

*Type* const Crypto\_ServiceInfoType

*Type* const Crypto\_AlgorithmInfoType

*Comment* Contains the information of the used algorithm

**[SWS\_Csm\_00478]** ⌈All functions need not to be reentrant. For behavior in case of a

*Description* Structure which contains basic information about the crypto primitive.

*Available via* Crypto\_GeneralTypes.h

**8.3 Function Definitions**

8.3.1 **General Interface**

8.3.1.1 **Csm\_Init**

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

**[SWS\_Csm\_00646]**⌈

*[hex]* 0x00

*(inout)* None

*(out)* None

*Return value* None

*Available via* Csm.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* Csm\_Init

)

reentrant call see **SWS\_Csm\_00017**.

void Csm\_Init (

const Csm\_ConfigType\* configPtr

*(in)* configPtr Pointer to a selected configuration structure

provide one init function per partition.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-50-0"></span>⌋()

<span id="page-50-1"></span>⌋()

51 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Initializes the CSM module. In configurations, in which Csm is assigned to more than one partition (i.e. Csm\_MainFunctions are mapped to partitions), Csm may

**[SWS\_Csm\_00186]** ⌈The Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set

**[SWS\_Csm\_00659]** ⌈If the initialization of the CSM module fails, the CSM shall report CSM\_E\_INIT\_FAILED to the DET when CsmDevErrorDetect is true.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

void Csm\_GetVersionInfo (

*Description* Returns the version information of this module.

hash or to find two different messages with the same hash.

pointer value.

⌋(SWS\_BSW\_00050)

8.3.1.2 **Csm\_GetVersionInfo**

*Service Name* Csm\_GetVersionInfo

)

**[SWS\_Csm\_00705]**⌈

*Service ID [hex]* 0x3b

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Csm.h

<span id="page-51-0"></span>⌋(SRS\_BSW\_00407)

8.3.2 **Hash Interface**

8.3.2.1 **Csm\_Hash**

**[SWS\_Csm\_00980]**⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

null pointer value.

⌋()

*Syntax*

52 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

A cryptographic hash function is a deterministic procedure that takes an arbitrary block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main

properties of hash functions are that it is infeasible to find a message that has a given

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

8.3.3 **MAC interface**

content.

<span id="page-52-0"></span>⌋(SRS\_CryptoStack\_00024)

*(in)*

*[hex]* 0x5d

*Reentrancy* Reentrant

*Name* Csm\_Hash

)

*Sync/Async* Depends on configuration

data

result Length Ptr

Std\_- Return-Type

Std\_ReturnType Csm\_Hash (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the hash shall be computed.

Holds a pointer to the memory location in which the output length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual

information is smaller than the total length of the hash result, the resultPtr

length of the returned value shall be stored. If the provided length

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to be hashed.

will contain the truncated hash result.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Uses the given data to perform the hash calculation and stores the hash.

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess the secret key) to detect any changes to the message

*(out)* resultPtr Contains the pointer to the data where the hash value shall be stored.

uint32 jobId,

53 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

8.3.3.1 **Csm\_MacGenerate**

*Name* Csm\_MacGenerate

)

*Sync/Async* Depends on configuration

data

mac Length Ptr

Std\_- Return-Type

Std\_ReturnType Csm\_MacGenerate (

const uint8\* dataPtr, uint32 dataLength, uint8\* macPtr,

uint32\* macLengthPtr

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the MAC shall be computed.

Holds a pointer to the memory location in which the output length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by macPtr. When the request has finished, the actual

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is "invalid" CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized source

length of the returned MAC shall be stored. If the provided length information is smaller than the total length of the MAC result, the macPtr

CRYPTO\_E\_BUSY: Request failed, service is still busy

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to be hashed.

will contain the truncated MAC result.

*(out)* macPtr Contains the pointer to the data where the MAC shall be stored.

E\_OK: Request successful E\_NOT\_OK: Request failed

the wrong size

location pointed to by the MAC pointer.

key element

uint32 jobId,

**[SWS\_Csm\_00982]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available* 

*via* Csm.h

⌋(SRS\_CryptoStack\_00022)

*(in)*

*[hex]* 0x60

*Reentrancy* Reentrant

54 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Uses the given data to perform a MAC generation and stores the MAC in the memory

8.3.3.2 **Csm\_MacVerify**

*Service Name* Csm\_MacVerify

)

*Sync/Async* Depends on configuration

Std\_ReturnType Csm\_MacVerify (

const uint8\* dataPtr, uint32 dataLength, const uint8\* macPtr, uint32 macLength,

verified.

"invalid"

Crypto\_OperationModeType mode,

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

dataPtr Holds a pointer to the data for which the MAC shall be verified.

dataLength Contains the number of data bytes for which the MAC shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

mode Indicates which operation mode(s) to perfom.

macPtr Holds a pointer to the MAC to be verified.

macLength Contains the MAC length in BITS to be verified.

*(out)* verifyPtr Holds a pointer to the memory location, which will hold the result of

the MAC verification.

E\_OK: Request successful E\_NOT\_OK: Request failed

element has the wrong size

*Description* Verifies the given MAC by comparing if the MAC is generated with the given data.

source key element

uint32 jobId,

**[SWS\_Csm\_01050]**⌈

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

*Available via* Csm.h

⌋()

Type

*[hex]* 0x61

*Reentrancy* Reentrant

55 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-55-0"></span>8.3.4 **Cipher Interface**

8.3.4.1 **Csm\_Encrypt**

**[SWS\_Csm\_00984]**⌈

*Name* Csm\_Encrypt

)

*Sync/Async* Depends on configuration

data

result Length Ptr

Std\_- Return-Type

the result pointer.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(in)*

*[hex]* 0x5e

*Reentrancy* Reentrant

and decompression, respectively.

56 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Encrypts the given data and store the ciphertext in the memory location pointed by

The cipher interfaces can be used for symmetrical and asymmentrical encryption or decryption. Furthermore, it is also possible to use these interfaces for compression

jobId Holds the identifier of the job using the CSM service.

Holds a pointer to the memory location in which the output length

finished, the actual length of the returned value shall be stored.

*(out)* resultPtr Contains the pointer to the data where the encrypted data shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is "invalid" CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized source

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to encrypt.

E\_OK: Request successful E\_NOT\_OK: Request failed

the wrong size

key element

dataPtr Contains the pointer to the data to be encrypted.

Std\_ReturnType Csm\_Encrypt (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

Crypto\_OperationModeType mode,

uint32 jobId,

*Available* 

*via* Csm.h

8.3.4.2 **Csm\_Decrypt**

**[SWS\_Csm\_00989]**⌈

*Name* Csm\_Decrypt

)

*Sync/Async* Depends on configuration

data

result Length Ptr

Std\_- Return-Type

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(in)*

*[hex]* 0x5f

*Reentrancy* Reentrant

⌋(SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

Std\_ReturnType Csm\_Decrypt (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

Crypto\_OperationModeType mode,

uint32 jobId,

responsible for handling these input data.

In the case of block ciphers, it shall be possible to pass a dataLength which is not

a multiple of the corresponding block size. The underlying Crypto Driver is

57 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*(out)* resultPtr Contains the pointer to the memory location where the decrypted data

jobId Holds the identifier of the job using the CSM service.

Holds a pointer to the memory location in which the output length

finished, the actual length of the returned value shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is "invalid" CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized source

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to decrypt.

E\_OK: Request successful E\_NOT\_OK: Request failed

shall be stored.

the wrong size

key element

dataPtr Contains the pointer to the data to be decrypted.

*Description* Decrypts the given encrypted data and store the decrypted plaintext in the memory

8.3.5 **Authenticated Encryption with Associated Data (AEAD) Interface**

Std\_ReturnType Csm\_AEADEncrypt (

Crypto\_OperationModeType mode, const uint8\* plaintextPtr, uint32 plaintextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

uint32\* ciphertextLengthPtr,

uint8\* ciphertextPtr,

uint32\* tagLengthPtr

AEAD (also known as Authenticated Encryption) is a block cipher mode of operation

location pointed by the result pointer.

<span id="page-57-0"></span>⌋(SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

which also allows integrity checks (e.g. AES-GCM).

uint32 jobId,

uint8\* tagPtr,

*Available* 

*via* Csm.h

8.3.5.1 **Csm\_AEADEncrypt**

*Name* Csm\_AEADEncrypt

)

*Sync/Async* Depends on configuration

plaintext

associated

associated

ciphertext LengthPtr

**[SWS\_Csm\_01023]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*(in)*

*[hex]* 0x62

*Reentrancy* Reentrant

58 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

DataLength Contains the number of bytes of the associated data.

Holds a pointer to the memory location in which the output length in bytes of the ciphertext is stored. On calling this function, this parameter

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to encrypt.

DataPtr Contains the pointer to the associated data.

plaintextPtr Contains the pointer to the data to be encrypted.

shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the returned value shall

Holds a pointer to the memory location in which the output length in bytes of the Tag is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the returned value shall be

Contains the pointer to the data where the encrypted data shall be

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

tagPtr Contains the pointer to the data where the Tag shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

Uses the given input data to perform a AEAD encryption and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext pointer and Tag

E\_OK: Request successful E\_NOT\_OK: Request failed

be stored.

stored.

stored.

"invalid"

has the wrong size

source key element

Std\_ReturnType Csm\_AEADDecrypt (

Crypto\_OperationModeType mode, const uint8\* ciphertextPtr, uint32 ciphertextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

Crypto\_VerifyResultType\* verifyPtr

uint32\* plaintextLengthPtr,

uint32 jobId,

const uint8\* tagPtr, uint32 tagLength, uint8\* plaintextPtr,

tagLength Ptr

ciphertext Ptr

Std\_Return-Type

pointer.

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* 

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x63

⌋()

*via* Csm.h

**[SWS\_Csm\_01026]**⌈

8.3.5.2 **Csm\_AEADDecrypt**

*Name* Csm\_AEADDecrypt

)

59 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Sync/Async* Depends on configuration

ciphertext

ciphertext

associated

associated

plaintext LengthPtr

Std\_Return-Type

stored.

stored.

"invalid"

has the wrong size

source key element

*Reentrancy* Reentrant

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*Return value*

*Available* 

<span id="page-59-0"></span>⌋()

*via* Csm.h

8.3.6 **Signature Interface**

*(in)*

60 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

A digital signature is a type of asymmetric cryptography. Digital signatures are

equivalent to traditional handwritten signatures in many respects.

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to decrypt.

DataPtr Contains the pointer to the associated data.

tagPtr Contains the pointer to the Tag to be verified.

DataLength Contains the length in bytes of the associated data.

tagLength Contains the length in bytes of the Tag to be verified.

verifyPtr Contains the pointer to the result of the verification.

*Description* Uses the given data to perform an AEAD encryption and stores the ciphertext and the

MAC in the memory locations pointed by the ciphertext pointer and Tag pointer.

E\_OK: Request successful E\_NOT\_OK: Request failed

plaintextPtr Contains the pointer to the data where the decrypted data shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Holds a pointer to the memory location in which the output length in bytes of the paintext is stored. On calling this function, this parameter shall contain the size of the buffer provided by plaintextPtr. When the request has finished, the actual length of the returned value shall be

Ptr Contains the pointer to the data to be decrypted.

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with

Std\_ReturnType Csm\_SignatureGenerate (

jobId Holds the identifier of the job using the CSM service.

Holds a pointer to the memory location in which the output length in bytes of the signature is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

Ptr Contains the pointer to the data where the signature shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

mode Indicates which operation mode(s) to perform.

dataPtr Contains the pointer to the data to be signed.

Length Contains the number of bytes to sign.

E\_OK: Request successful E\_NOT\_OK: Request failed

stored.

"invalid"

has the wrong size

source key element

the memory location pointed by the result pointer.

Crypto\_OperationModeType mode,

uint32\* signatureLengthPtr

a valid signature.

**[SWS\_Csm\_00992]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*Return value*

*(in)*

*[hex]* 0x76

*Reentrancy* Reentrant

8.3.6.1 **Csm\_SignatureGenerate**

*Name* Csm\_SignatureGenerate

)

*Sync/Async* Depends on configuration

data

signature LengthPtr

signature

Std\_- Return-Type

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength, uint8\* signaturePtr,

61 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Uses the given data to perform the signature calculation and stores the signature in

*Available* 

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

Type

data.

*[hex]* 0x64

*Reentrancy* Reentrant

*via* Csm.h

**[SWS\_Csm\_00996]**⌈

⌋(SRS\_CryptoStack\_00023)

8.3.6.2 **Csm\_SignatureVerify**

*Service Name* Csm\_SignatureVerify

)

*Sync/Async* Depends on configuration

signature

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength,

Std\_ReturnType Csm\_SignatureVerify (

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

dataPtr Contains the pointer to the data to be verified.

signaturePtr Holds a pointer to the signature to be verified.

*(out)* verifyPtr Holds a pointer to the memory location, which will hold the result of the signature verification.

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

E\_OK: Request successful E\_NOT\_OK: Request failed

element has the wrong size

source key element

"invalid"

dataLength Contains the number of data bytes.

Length Contains the signature length in bytes.

Crypto\_OperationModeType mode,

const uint8\* signaturePtr, uint32 signatureLength,

62 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Verifies the given MAC by comparing if the signature is generated with the given

*Available via* Csm.h

<span id="page-62-0"></span>⌋(SRS\_CryptoStack\_00023)

8.3.7 **Random Interface**

the seed.

random numbers.

**[SWS\_Csm\_01543]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*[hex]* 0x72

*Reentrancy* Reentrant

available for generation of random numbers.

uint32 jobId, uint8\* resultPtr,

8.3.7.1 **Csm\_RandomGenerate**

*Name* Csm\_RandomGenerate

*Sync/Async* Depends on configuration

result Length Ptr

)

Note:

63 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*(out)* resultPtr Holds a pointer to the memory location which will hold the result of the

Holds a pointer to the memory location in which the result length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned random number shall be stored. If the provided length information is smaller than the total length of the random number

result, the resultPtr will contain the truncated random number.

The random interface provides generation of random numbers. A random number can be generated either by a physical device (true random number generator), or by computational algorithms (pseudo random number generator). The randomness of pseudo random number generators can be increased by an appropriate selection of

How the random generators are seeded is project specific and out of scope of this specification. If applicable, proper seeding actions shall be done prior to request any

An ECU-centralized generation of entropy is recommended, to seed random number generators. Especially if no true random number generator (TRNG) in hardware is

Std\_ReturnType Csm\_RandomGenerate (

*(in)* jobId Holds the identifier of the job using the CSM service.

random number generation.

uint32\* resultLengthPtr

*Return value*

*Available* 

numbers.

<span id="page-63-0"></span>⌋()

Note:

⌋()

operation)

*Syntax*

*via* Csm.h

⌋(SRS\_CryptoStack\_00019)

Std\_- Return-Type

pointer.

8.3.8 **Key Management Interface**

8.3.8.1 **Key Setting Interface**

**8.3.8.1.1 Csm\_KeyElementSet**

*Service Name* Csm\_KeyElementSet

)

uint32 keyId,

uint32 keyElementId,

**[SWS\_Csm\_00957]**⌈

E\_OK: Request successful E\_NOT\_OK: Request failed

number generator is exhausted

CRYPTO\_E\_BUSY: Request failed, service is still busy

*Description* Generate a random number and stores it in the memory location pointed by the result

To generate a random number, no streaming approach is necessary. The interface Csm\_RandomGenerate can be called arbitrarily often to generate multiple random

**[SWS\_Csm\_01054]** ⌈ The operation mode of the Csm\_RandomGenerate() function

The following interfaces are used for key management. Basically, a key contains of

example, this allows to derive a key element from a password with one keyId, and to

If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous

**[SWS\_Csm\_00974]** ⌈ If a key management function is called, the CSM shall disable

processing new jobs from the queue until the next call of the main function.

Std\_ReturnType Csm\_KeyElementSet (

const uint8\* keyElementPtr, uint32 keyElementLength

one ore more key elements. A key element can be part of multiple keys. For

call shall be set to "CRYPTO\_OPERATIONMODE\_SINGLECALL".

use this derived key element for encryption with another keyId.

CRYPTO\_E\_ENTROPY\_EXHAUSTED: Request failed, entropy of random

64 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

keyId Holds the identifier of the key for which a new material shall be set.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

Id Holds the identifier of the key element to be written.

Length Contains the number of key element bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

access was denied

key is not available

*Description* Sets the given key element bytes to the key identified by keyId.

check the key content status by calling Csm\_KeyGetStatus().

**[SWS\_Csm\_01002]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementSet() shall call CryIf\_KeyElementSet().

Ptr Holds the pointer to the key element bytes to be processed.

size does not match size of provided data

In case of error observed during Csm\_KeyElementSet() API call, the status of the key element needs to be considered as unknown. The application could explicitly

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

**8.3.8.1.2 Csm\_KeySetValid**

*Service Name* Csm\_KeySetValid

)

**[SWS\_Csm\_00958]**⌈

⌋()

Note:

⌋ ( )

*Syntax*

Type

*(in)*

*[hex]* 0x78

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

keyElement

keyElement

keyElement

65 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Std\_ReturnType Csm\_KeySetValid (

uint32 keyId

*Service ID [hex]* 0x67

*(inout)* None

*Parameters (out)* None

*Available via* Csm.h

**8.3.8.1.3 Csm\_KeySetInvalid**

*Service Name* Csm\_KeySetInvalid

)

**[SWS\_Csm\_91075]**⌈

*[hex]* 0x85

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Return value* Std\_Return-

Type

*Parameters* 

⌋()

⌋ ( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

66 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

busy

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

*(in)* keyId Holds the identifier of the key which shall be invalidated.

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

validated.

busy

*Description* Sets the key state of the key identified by keyId to valid.

**[SWS\_Csm\_01003]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeySetInvalid (

Csm\_KeySetValid() shall call CryIf\_KeySetValid().

uint32 keyId

*Description* Sets the key status to invalid. The key cannot be used any longer for cryptographic

operations until it has been set to valid state again.

Std\_ReturnType Csm\_KeyGetStatus (

returned.

*Description* Returns the key state of the key identified by keyId.

**[SWS\_Csm\_91048]** ⌈ If no errors are detected by Csm, the service Csm\_KeyGetStatus() shall call CryIf\_KeyGetStatus().

Crypto\_KeyStatusType\* keyStatusPtr

*Parameters (in)* keyId Holds the identifier of the key for which the key state shall be

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

> E\_OK: Request successful E\_NOT\_OK: Request failed

uint32 keyId,

**[SWS\_Csm\_91050]** ⌈ If no errors are detected by Csm, the service Csm\_KeySetInvalid() shall call CryIf\_KeySetInvalid().

*Available via* Csm.h

8.3.8.2 **Key Status Interface**

**8.3.8.2.1 Csm\_KeyGetStatus**

*Service Name* Csm\_KeyGetStatus

)

**[SWS\_Csm\_91047]**⌈

*Service ID [hex]* 0x83

*(inout)* None

*Return value* Std\_Return-

8.3.8.3 **Key Extraction Interface**

**8.3.8.3.1 Csm\_KeyElementGet**

**[SWS\_Csm\_00959]**⌈

*Available via* Csm.h

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋()

⌋ ( )

*Syntax*

*Parameters* 

⌋()

⌋()

67 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* 

⌋ ( )

extracted.

*via* Csm.h

*(in)*

*[hex]* 0x68

*Name* Csm\_KeyElementGet

)

*Sync/Async* Synchronous

key

key Element LengthPtr

key Element Ptr

Std\_- Return-Type

pointer.

*Reentrancy* Reentrant

uint32 keyId,

uint32 keyElementId, uint8\* keyElementPtr,

extracted.

copied to.

was denied

E\_OK: Request successful E\_NOT\_OK: Request failed

element is not available

source key element

**[SWS\_Csm\_01004]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementGet() shall call CryIf\_KeyElementGet().

Std\_ReturnType Csm\_KeyElementGet (

uint32\* keyElementLengthPtr

keyId Holds the identifier of the key from which a key element shall be

Holds a pointer to the memory location in which the output buffer length in bytes is stored. On calling this function, this parameter shall contain the buffer length in bytes of the keyElementPtr. When the request has finished, the actual size of the written input bytes shall be stored.

Holds the pointer to the memory location where the key element shall be

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read access

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Retrieves the key element bytes from a specific key element of the key identified by the keyId and stores the key element in the memory location pointed by the key

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

ElementId Holds the identifier of the key element to be extracted.

68 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The underlying Crypto Driver has to decide if and how the key element bytes are

⌋(SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CrytptoStack\_00029)

8.3.8.4 **Key Copying Interface 8.3.8.4.1 Csm\_KeyElementCopy**

*Service Name* Csm\_KeyElementCopy

)

uint32 keyId,

*Reentrancy* Reentrant but not for the same keyId

targetKey ElementId

uint32 keyElementId, uint32 targetKeyId,

uint32 targetKeyElementId

Std\_ReturnType Csm\_KeyElementCopy (

source element.

for the copy operation.

destination element.

keyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

targetKeyId Holds the identifier of the key whose key element shall be the

destination for the copy operation.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

source key element

*Description* This function shall copy a key elements from one key to a target key.

sizes are not compatible

requested key element is not available

Holds the identifier of the key element which shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

**[SWS\_Csm\_00969]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

⌋()

Type

*(in)*

*[hex]* 0x71

*Sync/Async* Synchronous

69 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_01032]** ⌈ If no errors are detected by Csm and the keyId and

Csm\_KeyElementCopy() shall call CryIf\_KeyElementCopy() and pass on the

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

targetKeyId are located in different Crypto Drivers, the service

Std\_ReturnType Csm\_KeyCopy (

source element.

destination element.

E\_OK: Request successful E\_NOT\_OK: Request failed

key element is not available

extract key element

write key element

source key element

shall call CryIf\_KeyCopy()and pass on the return value.

sizes are not compatible

*Description* This function shall copy all key elements from the source key to a target key.

uint32 keyId, uint32 targetKeyId

*Reentrancy* Reentrant but not for same keyId

ReturnType

return value.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* Csm.h

⌋()

*(in)*

**8.3.8.4.2 Csm\_KeyCopy**

*Service Name* Csm\_KeyCopy

)

**[SWS\_Csm\_01034]**⌈

*[hex]* 0x73

*Sync/Async* Synchronous

⌋ ( )

70 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_01035]** ⌈ If no errors are detected by Csm, the service Csm\_KeyCopy()

⌋ ( )

configuration.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x79

addressed by configuration.

)

*Sync/Async* Synchronous

**[SWS\_Csm\_91025]**⌈

elements during Csm\_KeyCopy (e.g.

Crypto\_KeyElementGet)

**8.3.8.4.3 Csm\_KeyElementCopyPartial**

*Name* Csm\_KeyElementCopyPartial

uint32 keyId,

*Reentrancy* Reentrant, but not for the same keyId

keyElement SourceOffset

keyElement TargetOffset

keyElement

uint32 keyElementId,

uint32 targetKeyId,

uint32 targetKeyElementId

corresponding source key elements

71 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

destination element.

keyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

This is the offset of the source key element indicating the start

This is the offset of the destination key element indicating the start

source element for copy operation.

for the copy operation.

index of the copy operation.

index of the copy operation.

CopyLength Specifies the number of bytes that shall be copied.

targetKeyId Holds the identifier of the key whose key element shall be the

**Note:** Because there are no checks by Csm and CryIf intended related to key

sizes of target key elements are greater or equal to the sizes of the

different Crypto drivers via Crypto\_KeyElementGet and

inconsistent states of target keys are possible in case of an inappropriate

Those inconsistencies have to be identified during development, and should be

Std\_ReturnType Csm\_KeyElementCopyPartial (

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength,

access rights of source and target key elements are allowing a copy between

Holds the identifier of the key element which shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

destination for the copy operation.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

source key element

sizes are not compatible

**Note:** A Concatenation of partial keys into one key element is possible by calling Csm\_KeyElementCopyPartial() multiple times and adjusting keyElementTargetOffset

**[SWS\_Csm\_91020]** ⌈If the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key element length remains unchanged and the target data is overwritten with the contents of the

**[SWS\_Csm\_91021]** ⌈ If the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), then the source data shall be copied into the target key

element and the length shall be set to (keyElementTargetOffset +

**[SWS\_Csm\_91019]** ⌈ If no errors are detected by Csm shall call CryIf\_KeyElementCopyPartial() and pass on the return value.

requested key element is not available

Copies a key element to another key element in the same crypto driver. The key ElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the target key is also

targetKey ElementId

*Parameters* 

*Parameters* 

*Description*

⌋()

properly.

source data.

keyElementCopyLength).

⌋ ( )

⌋ ( )

⌋ ( )

*Available via* Csm.h

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

specified with this function.

72 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91022]** ⌈

⌋ ( )

adequate key.

generated key.

*Syntax*

**8.3.8.5.1 Csm\_RandomSeed**

*Service Name* Csm\_RandomSeed

)

*Reentrancy* Reentrant, but not for same keyId

**[SWS\_Csm\_01051]**⌈

*Service ID [hex]* 0x69

*Sync/Async* Synchronous

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

8.3.8.5 **Key Generation interface**

CRYPTO\_KE\_KEYGENERATE\_SEED.

before the key generation is triggered.

element CRYPTO\_KE\_KEYGENERATE\_ALGORITHM.

If the maximum length of the target key element is lower than

shall not be performed and the function shall return with the error code

The key generation interface is used to generate a key into the key element CRYPTO\_KE\_KEYGENERATE\_KEY according to the algorithm defined in the key

The random value can be generated, for example, with the function

a major impact on the quality of the generated key material.

The key will be generated from the random value that is located in the key element

Csm\_RandomGenerate() and must be stored in CRYPTO\_KE\_KEYGENERATE\_SEED

It is important to check the quality of the randomness and its entropy of the seed, which depends on the used hardware, and software of a stack. The randomness has

The key element with the id=CRYPTO\_KE\_KEYGENERATE\_ALGORITHM contains a

As a counter example, the algorithm family type CRYPTO\_ALGOFAM\_SHA2\_256 is

CRYPTO\_ALGOFAM\_RSA or CRYPTO\_ALGOFAM\_ED25519, that allows to generate an

For the key element CRYPTO\_KE\_KEYGENERATE\_KEY the key element configuration item CryptoKeyElement/CryptoKeyElementFormat indicates the format of the

type from "Crypto\_AlgorithmFamilyType", e.g. CRYPTO\_ALGOFAM\_AES,

not adequate because it provides no hint what key shall be generated.

Std\_ReturnType Csm\_RandomSeed (

generated.

const uint8\* seedPtr, uint32 seedLength

uint32 keyId,

(keyElementTargetOffset + keyElementCopyLength) then the copy operation

73 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Parameters (in)* keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

feed the seed.

"invalid"

**[SWS\_Csm\_01052]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyGenerate (

generated.

"invalid"

Csm\_RandomSeed() shall call CryIf\_RandomSeed().

uint32 keyId

*Reentrancy* Reentrant but not for same keyId

*Parameters* 

*Parameters* 

⌋()

⌋ ( )

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Csm.h

**8.3.8.5.2 Csm\_KeyGenerate**

*Service Name* Csm\_KeyGenerate

)

**[SWS\_Csm\_00955]**⌈

*Service ID [hex]* 0x6a

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Return value* Std\_Return-

Type

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

74 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

uninitialized source key element

In cryptography, a key derivation function (or KDF) is a function, which derives one or

Specification of input keys that are protected by hardware means can be achieved by

more secret keys from a secret value and/or other known information such as a

*Description* Generates new key material and store it in the key identified by keyId.

⌋(SRS\_CryptoStack\_00026, SRS\_CryptoStack\_00027)

Csm\_KeyGenerate() shall call CryIf\_KeyGenerate().

**[SWS\_Csm\_01005]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyDerive (

uint32 keyId, uint32 targetKeyId

*Reentrancy* Reentrant, but not for same keyId

*Available via* Csm.h

8.3.8.6 **Key Derivation Interface**

passphrase or cryptographic key.

**8.3.8.6.1 Csm\_KeyDerive [SWS\_Csm\_00956]**⌈

*Name* Csm\_KeyDerive

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x6b

using the Csm\_KeyDeriveKey interface.

⌋ ( )

75 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

key element

keyId Holds the identifier of the key which is used for key derivation.

targetKeyId Holds the identifier of the key which is used to store the derived key.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to write

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

"invalid"

⌋(SRS\_CryptoStack\_00103)**Csm\_KeyGenerate** 

the Crypto Driver, it shall be stored in the key element

The functions Csm\_KeyExchangeCalcPubVal() /

operation such as data encryption or MAC generation.

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

() shall call CryIf\_KeyDerive().

8.3.8.7 **Key Exchange Interface**

or their private secrets

exchange.

hellman).

material.

*Description*

⌋ ( )

⌋ ( )

*Available via* Csm.h

sizes are not compatible

**[SWS\_Csm\_01018]** ⌈ If no errors are detected by Csm, the service Csm\_KeyDerive

**[SWS\_Csm\_01019]** ⌈ If the number of iterations for the key derivation is needed by

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret

Csm\_JobKeyExchangeCalcPubVal() and Csm\_KeyExchangeCalcSecret() / Csm\_JobKeyExchangeCalcSecret() are used to support Diffie-Hellman (DH) key

This allows two partners, Alice and Bob, to generate private and public key material, to exchange public parts so that both parties can generate at the end a common shared secret. This shared secret can further be used, e.g. for symmetric data

The public and private key material can either be based on prime based large number as it is used with RSA or on elliptic curve (so-called elliptic-curve diffie-

The CSM key exchange functions require a key with key elements according to

These values can either be pre-defined and set by Csm\_KeyElementSet()

[SWS\_Csm\_01022], in the line of Crypto Service "Key Exchange". The key elements CRYPTO\_KE\_KEYEXCHANGE\_BASE, CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY and CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY are used to hold the public/private key

source key element

76 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

followed by Csm\_KeySetValid() or generated. For example, these key values can

be generated by Csm\_KeyGenerate() and then copied with

In a first step, Alice will call Csm\_KeyExchangeCalcPubVal() /

shall generate the necessary key material and continue as normal.

shared value that needs to be sent to Alice. Afterwards, Bob can call

When Alice receives the public value from Bob, it will call

key element CRYPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE.

example CRYPTO\_ALGOFAM\_DH (for modulo based DH) or

generate the common shared secret.

CRYPTO\_KE\_KEYEXCHANGE\_CURVE.

**8.3.8.7.1 Csm\_KeyExchangeCalcPubVal**

*Name* Csm\_KeyExchangeCalcPubVal

uint32 keyId,

uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

**[SWS\_Csm\_00966]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x6c

CRYPTO\_ALGOFAM\_ED25519 (for ECDH(E)).

The other key elements have the following meaning:

data may need to be signed and/or encrypted depending on the protocol).

Csm\_KeySetValid().

Csm\_KeyElementCopy() to the corresponding key elements, followed by a call to

Csm\_JobKeyExchangeCalcPubVal() and send the results to Bob (exchanged

material exists (key is not valid or essential key elements have length=0), the function

If needed, Bob will put received key material from Alice into the corresponding key elements. He will also call Csm\_KeyExchangeCalcPubVal() to generate his

Csm\_KeyExchangeCalcSecret() to generate the common secret. This value will

KeyExchangeCalcSecret() and provides the value from Bob in the parameter of the function. The common shared secret will be generated by this function into the

Depending on the algorithm, Bob needs to send key material to Alice to allow her to

The key element CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM specifies the Diffie-Hellman algorithm. The key element value is of type Crypto\_AlgorithmFamily, for

Additional elliptic curve parameter can be specified with the additional key element

CRYPTO\_KE\_KEYEXCHANGE\_BASE Modulo Generator point CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY Local exponent Private key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY Generator Public key

Std\_ReturnType Csm\_KeyExchangeCalcPubVal (

DH(E) ECDH(E)

be placed into the key element CRYPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE.

It should be noted, that if KeyExchangeCalcPubVal is called but no valid key

77 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Reentrancy* Reentrant but not for same keyId

public Value LengthPtr

public

Std\_- Return-Type

protocol.

"invalid"

*(in)* keyId Holds the identifier of the key which shall be used for the key exchange

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

**[SWS\_Csm\_01020]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyExchangeCalcSecret (

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has

finished, the actual length of the returned value shall be stored.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

ValuePtr Contains the pointer to the data where the public value shall be stored.

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*Return value*

*Available* 

⌋ ( )

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x6d

*via* Csm.h

**[SWS\_Csm\_00967]**⌈

⌋(SRS\_CrytptoStack\_00028)

Csm\_KeyExchangeCalcPubVal() shall call

CryIf\_KeyExchangeCalcPubVal().

**8.3.8.7.2 Csm\_KeyExchangeCalcSecret**

)

*Sync/Async* Synchronous

*Name* Csm\_KeyExchangeCalcSecret

*Reentrancy* Reentrant but not for same keyId

partnerPublic ValuePtr

uint32 keyId,

78 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

partner's public value.

exchange protocol.

keyId Holds the identifier of the key which shall be used for the key

Holds the pointer to the memory location which contains the

ValueLength Contains the length of the partner's public value in bytes.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

busy

stored as a key element in the same key.

**[SWS\_Csm\_01006]** ⌈ If no errors are detected by Csm, the service

is "invalid"

partnerPublic

*Parameters* 

*Parameters* 

*Description*

<span id="page-78-0"></span>⌋ ( )

*Available via* Csm.h

⌋(SRS\_CrytptoStack\_00028)

8.3.9.1 **Csm\_JobKeySetValid**

**[SWS\_Csm\_91027]**⌈

*Service ID [hex]* 0x7a

*(inout)* None

*Parameters (out)* None

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

Csm\_KeyExchangeCalcSecret() shall call

8.3.9 **Cryptographic Primitives and Schemes**

uint32 jobId

CryIf\_KeyExchangeCalcSecret().

*Service Name* Csm\_JobKeySetValid

)

*Sync/Async* Depends on configuration

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

79 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Std\_ReturnType Csm\_JobKeySetValid (

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Stores the key if necessary and sets the key state of the key identified by keyId

busy

Std\_ReturnType Csm\_JobKeySetInvalid (

*(in)* jobId Holds the identifier of the job using the CSM service.

busy

operations until it has been set to valid state again.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Sets the key status to invalid. The key cannot be used any longer for cryptographic

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

*Return value* Std\_Return-

*Available via* Csm.h

**[SWS\_Csm\_91002]**⌈

*[hex]* 0x84

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Csm.h

**[SWS\_Csm\_91028]**⌈

*Return value* Std\_ReturnType

8.3.9.3 **Csm\_JobRandomSeed**

*Service Name* Csm\_JobRandomSeed

8.3.9.2 **Csm\_JobKeySetInvalid**

*Service Name* Csm\_JobKeySetInvalid

)

*Sync/Async* Depends on configuration

uint32 jobId

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

Type

to valid.

80 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Std\_ReturnType Csm\_JobRandomSeed (

feed the seed.

"invalid"

Std\_ReturnType Csm\_JobKeyGenerate (

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Provides a new seed for the specified key that is used for an associated random

jobId Holds the identifier of the job using the CSM service.

seedPtr Holds a pointer to the memory location which contains the data to

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

uint32 jobId,

)

*Sync/Async* Depends on configuration

*Service ID [hex]* 0x7b

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Syntax*

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Csm.h

**[SWS\_Csm\_91029]**⌈

*Service ID [hex]* 0x7c

*Reentrancy* Reentrant

*(inout)* None

8.3.9.4 **Csm\_JobKeyGenerate**

*Service Name* Csm\_JobKeyGenerate

)

*Sync/Async* Depends on configuration

*Return value* Std\_Return-

Type

number generator.

uint32 jobId

*Reentrancy* Reentrant

const uint8\* seedPtr, uint32 seedLength

81 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Syntax*

*Parameters* 

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

8.3.9.5 **Csm\_JobKeyDerive**

*Name* Csm\_JobKeyDerive

)

*Sync/Async* Depends on configuration

uint32 jobId, uint32 targetKeyId

**[SWS\_Csm\_91030]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x7d

*Reentrancy* Reentrant

⌋()

Type

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

*Description* Generates new key material and stores it in the key identified by keyId.

"invalid"

Std\_ReturnType Csm\_JobKeyDerive (

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

82 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

jobId Holds the identifier of the job using the CSM service.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

sizes are not compatible

source key element

key element

"invalid"

targetKeyId Holds the identifier of the key which is used to store the derived key.

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to write

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

> Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has

finished, the actual length of the returned value shall be stored.

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

ValuePtr Contains the pointer to the data where the public value shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

Std\_ReturnType Csm\_JobKeyExchangeCalcPubVal (

*Description*

⌋()

*Available via* Csm.h

**[SWS\_Csm\_91031]**⌈

)

*Sync/Async* Depends on configuration

public Value LengthPtr

public

Std\_- Return-Type

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*Return value*

*Available* 

⌋()

*via* Csm.h

*[hex]* 0x7e

*Reentrancy* Reentrant

8.3.9.6 **Csm\_JobKeyExchangeCalcPubVal**

*Name* Csm\_JobKeyExchangeCalcPubVal

uint32 jobId,

uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

*(in)* jobId Holds the identifier of the job using the CSM service.

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

"invalid"

83 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

8.3.9.7 **Csm\_JobKeyExchangeCalcSecret**

*Name* Csm\_JobKeyExchangeCalcSecret

uint32 jobId,

Std\_ReturnType Csm\_JobKeyExchangeCalcSecret (

jobId Holds the identifier of the job using the CSM service.

ValueLength Contains the length of the partner's public value in bytes.

partner's public value.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

is "invalid"

stored as a key element in the same key.

Holds the pointer to the memory location which contains the

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

**[SWS\_Csm\_91032]**⌈

)

*Sync/Async* Depends on configuration

partnerPublic ValuePtr

partnerPublic

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

<span id="page-83-0"></span>⌋()

*Available via* Csm.h

**[SWS\_Csm\_91063]**⌈

*Service* 

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

8.3.10 **Context Save and Restore**

8.3.10.1 **Csm\_SaveContextJob**

*Name* Csm\_SaveContextJob

*(in)*

*[hex]* 0x7f

*Reentrancy* Reentrant

84 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Pointer to the buffer, where the length value is located. As input data it provides the maximum length of data available in contextBufferPtr. As output data it provides the actual length of data located in contextBuffer

Pointer to the buffer in the application where the context data shall be

E\_NOT\_OK: Context data could not be provided; values are not valid.

85 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Std\_ReturnType Csm\_RestoreContextJob (

const uint8\* contextBufferPtr,

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

**[SWS\_Csm\_91064]**⌈

*Service* 

*Syntax*

*(out)*

⌋()

⌋ ()

*[hex]* 0x86

*Reentrancy* Reentrant

Std\_ReturnType Csm\_SaveContextJob (

uint32\* contextBufferLengthPtr

*(in)* jobId Holds the identifier of the job using the CSM service.

Ptr (or 0 in case of a failure)

E\_OK: Context data successfully provided.

*Description* The Crypto Driver stores the internal context of the respective crypto operation to the

**[SWS\_Csm\_91067]** ⌈ If Csm\_SaveContextJob() is called and the job is active,

job.PrimitiveInputOutput.outputPtr and contextOutputLengthPtr into

CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT and call CryIf\_ProcessJob() with the corresponding ChannelId of this job and a pointer to the job itself. Any return

CRYPTO\_E\_BUSY: Request failed, service is still busy

stored to.

job.PrimitiveInputOutput.outputLengthPtr, set job-

value from this function call shall be provided back to the application.

uint8\* contextBufferPtr,

uint32 jobId,

)

*Sync/Async* Depends on configuration

context Buffer LengthPtr

context BufferPtr

Std\_- Return-Type

contextBuffer.

CSM shall put contextBufferPtr to

>jobPrimitiveInputOutput->mode to

8.3.10.2 **Csm\_RestoreContextJob**

*Name* Csm\_RestoreContextJob

uint32 jobId,

jobId Holds the identifier of the job where context shall be requested

contextBufferPtr Pointer to the buffer, where the context data are located that

E\_OK: Context data successfully restored. E\_NOT\_OK: Context data could not be restored. CRYPTO\_E\_BUSY: Request failed, service is still busy

The Crypto Driver extracts the context data from the contextBuffer and restores the internal state so that further crypto operation of this crypto service will continue at

Provides the length of context data that are located in context

uint32 contextBufferLength

from.

BufferPtr.

the exact point when the context was taken.

**[SWS\_Csm\_91068]** ⌈ If Csm\_RestoreContextJob () is called and the job is

job.PrimitiveInputOutput.inputPtr and contextBufferLength into

CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT and call CryIf\_ProcessJob() with the corresponding ChannelId of this job and a pointer to the job itself. Any

return value from this function call shall be provided back to the application.

shall be restored.

)

*Sync/Async* Depends on configuration

contextBuffer Length

active, CSM shall put contextBufferPtr into

>jobPrimitiveInputOutput->mode to

8.3.11 **Job Cancellation Interface**

8.3.11.1 **Csm\_CancelJob**

*Name* Csm\_CancelJob

**[SWS\_Csm\_00968]**⌈

*Service* 

job.PrimitiveInputOutput.inputLength, set job-

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

<span id="page-85-0"></span>⌋ ()

*(inout)* None

*(out)* None

*Available via* Csm.h

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x87

*Reentrancy* Reentrant

86 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

⌋ ( )

⌋ ( )

*(inout)* None

*(out)* None

*Available via* Csm.h

CRYPTO\_E\_JOB\_CANCELED.

CRYPTO\_E\_JOB\_CANCELED.

Std\_- Return-Type

*(in)*

*[hex]* 0x6f

Std\_ReturnType Csm\_CancelJob (

Crypto\_OperationModeType mode

job Holds the identifier of the job to be canceled

mode Not used, just for interface compatibility provided.

potentially from crypto driver hardware.

**[SWS\_Csm\_01086]** ⌈ If development error detection for the CSM is enabled: The function Csm\_CancelJob() shall raise the error CSM\_E\_PROCESSING\_MODE and

**[SWS\_Csm\_01021]** ⌈ The Csm shall remove the job from its own queue or call

**[SWS\_Csm\_01030]** ⌈ In case the CryIf\_CancelJob() returns E\_OK, the job's

CRYPTO\_E\_JOB\_CANCELED (i.e. the job was not instantly cancled) the CSM shall

Csm\_CallbackNotification(). The result of the job's closing callback shall be

closing callback CallbackNotification shall be called with a result value of

**[SWS\_Csm\_01087]** ⌈In case the CryIf\_CancelJob() returns

postpone the call of the job's closing callback until the next call of

return E\_NOT\_OK if the Csm\_CancelJob() is called for a synchronous job.

CryIf\_CancelJob() to cancel a potential job in the driver.⌋ ( )

notified via a negative job's closing callback.

E\_NOT\_OK: Request failed

*Description* Cancels the job processing from asynchronous or streaming jobs.

E\_OK: Request successful. Job removed from any queue and

CRYPTO\_E\_JOB\_CANCELED: Immediate cancelation not possible. The cancelation will be done at next suitable processing step and

uint32 job,

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

87 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

⌋ ( )

88 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

inputLength Contains the input length in bytes.

secondaryInputPtr Pointer to the secondary input data.

secondaryInputLength Contains the secondary input length in bytes.

custom Job

inputPtr Pointer to the input data.

targetKeyId Holds the target key id for the custom job

jobId ID of the job which is dispatched for custom processing

mode Indicates which operation mode(s) to perform for the

Note: In case the crypto driver does not support an instant cancelation of the job, the application need to wait for the job's closing callback to free the buffers. The crypto

Security related services that are not supported by the existing CSM service

Std\_ReturnType Csm\_CustomService (

Crypto\_OperationModeType mode,

const uint8\* secondaryInputPtr, uint32 secondaryInputLength, const uint8\* tertiaryInputPtr, uint32 tertiaryInputLength,

uint32\* secondaryOutputLengthPtr, Crypto\_VerifyResultType\* verifyPtr

interfaces can be realized by the custom service. The purpose of this service is not specified and can be customized by a vendor. It is recommended to align the settings

of a particular custom service in a Crypto Driver profile (see SWS Crypto Driver

<span id="page-87-0"></span>driver could potentially still write to the output buffer(s).

uint32 jobId,

uint32 targetKeyId, const uint8\* inputPtr, uint32 inputLength,

uint8\* outputPtr,

uint32\* outputLengthPtr, uint8\* secondaryOutputPtr,

8.3.12 **Custom Service Interface**

*Service Name* Csm\_CustomService

)

*Sync/Async* Depends on configuration

*Reentrancy* Reentrant for different jobId

*Service ID [hex]* 0x13

*Parameters (in)*

8.3.12.1 **Custom Service**

Chapter 7.5.2 . [\[16\]\)](#page-12-4).

**[SWS\_Csm\_91107]**⌈

*Syntax*

tertiaryInputPtr Pointer to the tertiary input data.

outputPtr Pointer to the output data.

secondaryOutput

outputLengthPtr Contains the output length in bytes.

secondaryOutputPtr Pointer to the secondary output data.

verifyPtr Pointer to the verification result

failed.

*Description* Dispatches security related jobs for custom execution in a secure environment

Std\_ReturnType Csm\_CustomSync (

uint32 targetKeyElementId, const uint8\* inputPtr, uint32 inputLength, uint8\* outputPtr,

uint32\* outputLengthPtr, uint8\* secondaryOutputPtr,

uint32\* secondaryOutputLengthPtr

uint32 dispatchId, uint32 keyId,

uint32 keyElementId, uint32 targetKeyId,

LengthPtr Contains the secondary output length in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_CUSTOM\_ERROR: Custom processing

*Parameters* 

*Parameters (out)*

*(inout)* None

*Return value* Std\_ReturnType

*Service Name* Csm\_CustomSync

)

*Available via* Csm.h

**[SWS\_Csm\_91108]**⌈

⌋()

*Syntax*

*Service ID* 

*Parameters (in)*

*[hex]* 0x88

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

tertiaryInputLength Contains the tertiary input length in bytes.

89 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

keyId key Id of the key the certificate is stored

dispatchId unique id to identify the request

keyElementId key element id

targetKeyElementId --

secondaryOutput

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_ReturnType

*Available via* Csm.h

8.3.13 **Callback Notifications**

**[SWS\_Csm\_00970]**⌈

*Service ID [hex]* 0x70

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

8.3.13.1 **Csm\_CallbackNotification**

*Service Name* Csm\_CallbackNotification

)

targetKeyId Holds the target key id

inputPtr Pointer to the input data.

outputPtr Pointer to the output data.

inputLength Contains the input length in bytes.

outputLengthPtr Contains the output length in bytes.

secondaryOutputPtr Pointer to the secondary output data.

LengthPtr Contains the secondary output length in bytes.

service is still busy

*Description* Requests the execution of a function that is specified by the given dispatch id.

**[SWS\_Csm\_91110]** If no errors are detected by Csm, the service

void Csm\_CallbackNotification (

Crypto\_JobType\* job, Crypto\_ResultType result

<span id="page-89-0"></span>Csm\_CustomSync() shall call CryIf\_CustomSync().

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: The service request failed because the

CRYPTO\_E\_CUSTOM\_ERROR: Custom processing failed

90 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

job Holds a pointer to the job, which has finished.

result Contains the result of the cryptographic operation.

*Description* Notifies the CSM that a job has finished. This function is used by the underlying

**[SWS\_Csm\_01044]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode, the Csm\_CallbackNotification shall

**[SWS\_Csm\_91017]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode and CsmProcessingMode is set to CRYPTO\_PROCESSING\_ASYNC and CsmJobInterfaceUsePort is set to CRYPTO\_USE\_PORT\_OPTIMIZED, the CSM shall trigger CallbackNotification service.

*Parameters (in)*

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Csm.h

layer (CRYIF).

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

call the configured callback function.

8.3.14 **Scheduled functions**

**[SWS\_Csm\_00479]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*[hex]* 0x01

8.3.14.1 **Csm\_MainFunction**

*Name* Csm\_MainFunction

)

void

void Csm\_MainFunction (

container in the ECU configuration.

*Parameters* 

⌋()

<span id="page-90-0"></span>⌋()

91 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

API to be called cyclically to process the requested jobs. The Csm\_MainFunction shall check the queues for jobs to pass to the underlying CRYIF. Per configured Csm MainFunction instance one Csm\_MainFunction\_<shortName> shall be implemented. Hereby <shortName> is the short name of the CsmMainFunction configuration

*Available* 

*via* SchM\_Csm.h

**8.4 Expected Interfaces**

<span id="page-91-2"></span>8.4.2 **Mandatory Interfaces**

*API Function Header* 

**[SWS\_Csm\_91100]**⌈

CryIf\_Key-

CryIf\_Key-ElementCopy-

CryIf\_Key-

CryIf\_Key-

CryIf\_Key-ExchangeCalc-

CryIf\_Key-

CryIf\_KeySet-

CryIf\_Process-

CryIf\_Random-

Det\_Report-

Secret

Partial

<span id="page-91-0"></span>⌋(SRS\_BSW\_00373, SRS\_BSW\_00432)

CryIf.h

<span id="page-91-1"></span>8.4.1 **Interfaces to Standard Software Modules**

*File Description*

target key.

CryIf\_CancelJob CryIf.h This interface dispatches the job cancellation function to the configured crypto driver object.

CryIf\_KeyCopy CryIf.h This function shall copy all key elements from the source key to a

ElementCopy CryIf.h This function shall copy a key elements from one key to a target key.

ElementGet CryIf.h This function shall dispatch the get key element function to the configured crypto driver object.

ElementSet CryIf.h This function shall dispatch the set key element function to the configured crypto driver object.

Generate CryIf.h This function shall dispatch the key generate function to the configured crypto driver object.

Seed CryIf.h This function shall dispatch the random seed function to the configured crypto driver object.

this callout shall be called.

crypto driver object.

driver object.

Valid CryIf.h This function shall dispatch the set key valid function to the configured

Job CryIf.h This interface dispatches the received jobs to the configured crypto

key element into the destination key element.

CryIf.h This function shall dispatch the key exchange common shared secret calculation function to the configured crypto driver object.

Copies a key element to another key element. The keyElementOffsets and keyElementCopyLength allows to copy just parts of the source

92 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

<span id="page-92-0"></span>⌋()

<span id="page-92-1"></span>⌋()

8.4.3 **Optional Interfaces**

8.4.4 **Configurable interfaces** 

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*API Function Header File Description*

8.4.4.1 **<Csm\_ApplicationCallbackNotification>**

*Service Name* <Csm\_ApplicationCallbackNotification>

uint32 jobId,

Crypto\_ResultType result

CallbackRef}/CsmCallbackFunc".

Det\_ReportError Det.h Service to report development errors.

void <Csm\_ApplicationCallbackNotification> (

jobId JobID of the operation that caused the callback

result Contains the result of the cryptographic operation.

CSM notifies the application that a job has finished. The function name is

configurable. The function name itself is derived from "{CsmJob/CsmJobPrimitive

**[SWS\_Csm\_91101]**⌈

**[SWS\_Csm\_00971]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* Csm.h

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*(in)*

93 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**[SWS\_Csm\_01090]** ⌈ Csm\_ApplicationCallbackNotification shall be called once at the end when an asynchronous job's call has been finished, i.e. the given operation mode has been completely processed, the job has been aborted due to an

error or the the job has been cancelled. Thus, if a job's call processed multiple

**[SWS\_Csm\_01095]** ⌈ The CSM shall call the application callback function if the

For the service interface the callback service shall be called if the asynchronous

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) &&

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) &&

This chapter is an addition to the specification of the Csm module. Whereas the other

corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

operation modes, i.e. CRYPTO\_OPERATIONMODE\_STREAMSTART or

Csm\_ApplicationCallbackNotification is called only once.

(CsmJob/CsmJobInterfaceUsePort == CRYPTO\_USE\_FNC) &&

(CsmJob/CsmJobInterfaceUsePort != CRYPTO\_USE\_FNC)

CRYPTO\_OPERATIONMODE\_SINGLECALL,

(CsmJob/CsmJobPrimitiveCallbackRef != 0)

<span id="page-93-1"></span>application software and the Csm module.

8.5.1 **Client-Server-Interfaces**

**[SWS\_Csm\_01905]**⌈

*IsService* true

*Possible Errors*

8.5.1.1 **CsmKeyManagement\_{Key}**

*Name* CsmKeyManagement\_{Key}

*Comment* Interface to execute the key management functions.

*Variation* ({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE)

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

following condition is met:

processing is configured:

<span id="page-93-0"></span>**8.5 Service Interface**

⌋()

⌋()

94 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

The service request failed because read access was

The service request failed because write access was

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

The service request failed because the key is not

6

7

8

9

*Operation* KeyCopy

*Variation* --

*Parameters*

*Possible Errors*

*Comment*

*Mapped to* 

*Variation* --

*Operation* KeyDerive

*API* Csm\_KeyDerive

*Mapped to API* Csm\_KeyCopy

CRYPTO\_E\_KEY\_ READ\_FAIL

CRYPTO\_E\_KEY\_ WRITE\_FAIL

CRYPTO\_E\_KEY\_ NOT\_AVAILABLE

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

targetKeyId

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK denied.

denied.

available.

NOT\_VALID Request failed, the key is not valid.

key element.

*Comment* This function shall copy all key elements from the source key to a target key.

destination element.

*Comment* Holds the identifier of the key whose key element shall be the

Derives a new key by using the key elements in the given key. The given key

contains the key elements for the password and salt. The derived key is stored in the

95 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

key element with the id 1 of the key identified by targetCryptoKeyId.

*Comment* Holds the identifier of the key which is used to store the derived

*Comment* Holds the identifier of the key element which shall be the source for the

*Comment* Holds the identifier of the key whose key element shall be the

*Comment* Holds the identifier of the key element which shall be the destination

96 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Parameters*

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

targetKeyId

E\_OK E\_NOT\_OK

*Operation* KeyElementCopy

*API* Csm\_KeyElementCopy

keyElementId

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

targetKeyElementId

*Type* uint32

*Direction* IN

targetKeyId

*Type* uint32

*Type* uint32

key.

*Comment* This function shall copy a key elements from one key to a target key

copy operation.

destination element.

for the copy operation.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* This function shall copy parts of a a key elements from one key to parts of a target

*Comment* Holds the identifier of the key element which shall be the source for the

*Comment* This is the offset of the source key element indicating the start index of

*Comment* This is the offset of the destination key element indicating the start

CRYPTO\_E\_KEY\_EMPTY

key element of a target key.

E\_OK E\_NOT\_OK

*Operation* KeyElementCopyPartial

*API* Csm\_KeyElementCopyPartial

keyElementId

*Direction* IN

*Variation* --

keyElementSourceOffset

keyElementTargetOffset

keyElementCopyLength

*Type* uint32

*Direction* IN

*Type* uint32

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Type* uint32

copy operation.

the copy operation.

index of the copy operation.

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

97 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Specifies the number of bytes that shall be copied.

destination element.

for the copy operation.

*Comment* Holds the identifier of the key whose key element shall be the

*Comment* Holds the identifier of the key element which shall be the destination

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

targetKeyElementId

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

the key element in the provided buffer.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Operation* KeyElementGet

*API* Csm\_KeyElementGet

keyElementId

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

keyElement

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

targetKeyId

98 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Csm\_KeyDataType\_{Crypto}

*Comment* Holds the identifier of the key element to be read.

*Comment* Retrieves the key element bytes from a specific key element of the key and stores

*Comment* Holds the data to the key element bytes to be written.

*Comment* Contains the number of key element bytes.

*Variation* --

keyElementLength

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE

*Comment* Sets the given key element bytes to the key.

keyElementId

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

keyElementLength

*Type* uint32

*Direction* IN

*Variation* --

keyElement

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Operation* KeyElementSet

*Variation* --

*Parameters*

*Mapped to API* Csm\_KeyElementSet

*Possible Errors*

99 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the number of key element bytes.

*Comment* Holds the identifier of the key element to be written.

*Comment* Holds the data to the key element bytes to be processed.

*Type* Csm\_KeyDataType\_{Crypto}

100 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

*Possible Errors*

*Mapped to* 

*Parameters*

*Possible Errors*

*Comment*

*Mapped to* 

*Variation* --

*Variation* --

E\_OK E\_NOT\_OK

*Operation* KeyExchangeCalcPubVal

*API* Csm\_KeyExchangeCalcPubVal

*Direction* OUT

*Variation* --

publicValueLength

*Type* uint32

*Direction* INOUT

*Comment*

E\_OK E\_NOT\_OK

*Operation* KeyExchangeCalcSecret

*API* Csm\_KeyExchangeCalcSecret

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

stored as a key element in the same key.

publicValue

CRYPTO\_E\_BUSY

public key in the provided buffer

*Type* Csm\_KeyDataType\_{Crypto}

be stored.

CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Calculates the public value of the current user for the key exchange and stores the

*Comment* Contains the pointer to the memory location where the public value shall

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

101 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Holds the status of the key referenced by the port.

*Parameters*

*Possible Errors*

partnerPublicValue

*Direction* IN

*Variation* --

partnerPublicValueLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

CRYPTO\_E\_BUSY

keyStatusPtr

*Direction* OUT

*Variation* --

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Comment* Returns the key state of the key identified by keyId.

*Type* Crypto\_KeyStatusType

E\_OK E\_NOT\_OK

*Operation* KeyGenerate

*Variation* --

*Variation* --

*Parameters*

*Possible Errors*

*Mapped to API* Csm\_KeyGenerate

*Operation* KeyGetStatus

*Mapped to API* Csm\_KeyGetStatus

E\_OK E\_NOT\_OK

*Type* Csm\_KeyDataType\_{Crypto}

public value

*Comment* Holds the pointer to the memory location containing the partner's

*Comment* Contains the number of bytes of the partner pulic value

*Comment* Generates new key material and store it in the key identified by keyId.

*Possible Errors* E\_OK

*Variation* --

*Variation* --

*Operation* RandomSeed

*Mapped to API* Csm\_RandomSeed

seed

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

E\_NOT\_OK

seedLength

*Possible Errors*

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors* E\_OK

*Operation* KeySetInvalid

*Operation* KeySetValid

*Mapped to API* Csm\_KeySetValid

*Mapped to API* Csm\_KeySetInvalid

E\_NOT\_OK

E\_OK E\_NOT\_OK

*Comment* Operation to set the status of the key to invalid.

CRYPTO\_E\_BUSY

*Comment* Sets the given key element bytes to the key.

CRYPTO\_E\_BUSY

*Type* Csm\_KeyDataType\_{Crypto}

*Comment* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

*Comment* Holds the data which shall be used for the random seed initialization.

E\_OK E\_NOT\_OK

102 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length of the seed in bytes.

CRYPTO\_E\_BUSY

⌋(SRS\_Csm\_00066)

**[SWS\_Csm\_00946]**⌈

*IsService* true

*Operation* Hash

*Variation* --

*Parameters*

*Mapped to API* Csm\_Hash

data

*Variation*

*Possible Errors*

8.5.1.2 **CsmHash\_{PrimitiveCfg}**

*Name* CsmHash\_{PrimitiveCfg}

NAME)}

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Comment* Synchronous processing interface to execute the hash calculation.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Type* Csm\_HashDataType\_{Crypto}

*Comment* Contains the data to be hashed.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be hashed.

*Comment* Streaming approach of the hash calculation.

*Direction* IN

dataLength

*Type* uint32

*Direction* IN

*Variation* --

result

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

103 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Csm\_HashResultType\_{Crypto}

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

*Comment* Synchronous processing interface to execute the MAC generation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

E\_OK E\_NOT\_OK

8.5.1.3 **CsmMacGenerate\_{PrimitiveCfg}**

*Name* CsmMacGenerate\_{PrimitiveCfg}

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_09000]**⌈

*IsService* true

*Possible Errors*

*Mapped to* 

9

*Operation* MacGenerate

*API* Csm\_MacGenerate

resultLength

*Comment* Contains the data of the hash.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Comment* Contains the length in bytes of the hash.

104 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

*Variation* --

data

*Direction* IN

dataLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.4 **CsmMacVerify\_{PrimitiveCfg}**

*Name* CsmMacVerify\_{PrimitiveCfg}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00936]**⌈

macLength

mac

*Type* Csm\_MacGenerateDataType\_{Crypto}

generated of.

*Comment* Contains the data of the MAC.

*Type* Csm\_MacGenerateResultType\_{Crypto}

*Comment* Contains the length in bytes of the MAC.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Parameters*

*Possible Errors*

105 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Synchronous processing interface to execute the MAC verification.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*IsService* true

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

9

*Operation* MacVerify

*API* Csm\_MacVerify

data

*Direction* IN

*Type* uint32

verified.

*Direction* IN

*Variation* --

*Direction* IN

mac

dataLength

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

*Type* Csm\_MacVerifyDataType\_{Crypto}

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Contains the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

1 E\_NOT\_OK Operation failed

106 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Csm\_MacVerifyCompareType\_{Crypto}

*Comment* Contains the MAC to be verified.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the MAC to be verified.

macLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the encryption.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

CRYPTO\_E\_KEY\_EMPTY

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

verify

E\_OK E\_NOT\_OK

8.5.1.5 **CsmEncrypt\_{PrimitiveCfg}**

*Name* CsmEncrypt\_{PrimitiveCfg}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00947]**⌈

*IsService* true

*Possible Errors*

9

*Possible Errors*

107 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

source key element.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Comment* Encrypts the given data and store the ciphertext in the memory location pointed by

*Type* Csm\_EncryptDataType\_{Crypto}

*Comment* Contains the data to be encrypted.

*Type* Csm\_EncryptResultType\_{Crypto}

*Comment* Contains the data of the cipher.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be encrypted.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the cipher.

*Operation* Encrypt

*API* Csm\_Encrypt

data

*Mapped to* 

*Parameters*

*Possible Errors*

*Variation* --

the result pointer.

*Direction* IN

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00906)

resultLength

result

dataLength

108 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

8.5.1.6 **CsmDecrypt\_{PrimitiveCfg}**

*Name* CsmDecrypt\_{PrimitiveCfg}

*Comment* Synchronous processing interface to execute the decryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* Csm\_DecryptDataType\_{Crypto}

*Comment* Contains the data to be decrypted.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be decrypted.

NOT\_VALID Request failed, the key is not valid.

source key element.

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the decryption.

*Direction* IN

dataLength

*Type* uint32

*Direction* IN

*Variation* --

result

**[SWS\_Csm\_01906]**⌈

*IsService* true

*Possible Errors*

9

*Operation* Decrypt

*Variation* --

*Parameters*

*Mapped to API* Csm\_Decrypt

data

109 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Csm\_DecryptResultType\_{Crypto}

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the AEAD encryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the AEAD encryption.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.7 **CsmAEADEncrypt\_{PrimitiveCfg}**

*Name* CsmAEADEncrypt\_{PrimitiveCfg}

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01910]**⌈

*IsService* true

*Possible Errors*

9

*Operation* AEADEncrypt

resultLength

*Comment* Contains the data of the decrypted plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the decrypted plaintext.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

110 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Mapped to API* Csm\_AEADEncrypt

plaintext

*Direction* IN

plaintextLength

*Direction* IN

*Variation* --

associatedData

*Direction* IN

associatedDataLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

ciphertextLength

*Type* uint32

*Direction* INOUT

ciphertext

*Type* uint32

*Type* Csm\_AEADEncryptPlaintextType\_{Crypto}

encrypted with AEAD.

authentication).

*Comment* Contains the plaintext to be encrypted with AEAD.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_AEADEncryptAssociatedDataType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the header.

*Type* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Comment* Contains the data of the AEAD cipher.

*Comment* This element Contains the length in bytes of the plaintext to be

*Comment* Contains the data of the header (that is not part of the encryption but

*Variation* --

*Parameters*

111 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the AEAD cipher.

*Type* Csm\_AEADEncryptTagType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the Tag.

*Comment* Contains the data of the Tag.

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the AEAD decryption.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

8.5.1.8 **CsmAEADDecrypt\_{PrimitiveCfg}**

*Name* CsmAEADDecrypt\_{PrimitiveCfg}

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01915]**⌈

*IsService* true

*Possible Errors*

9

*Possible Errors*

tagLength

tag

112 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

The service request failed because of uninitialized

source key element.

*Type* Csm\_AEADDecryptCiphertextType\_{Crypto}

*Comment* Contains the ciphertext to be decrypted with AEAD.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_AEADDecryptAssociatedDataType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the header.

*Comment* Contains the length in bytes of the ciphertext to be decrypted with

*Comment* Contains the data of the header (that is not part of the encryption but

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the AEAD decryption.

*Operation* AEADDecrypt

*Variation* --

*Parameters*

*Mapped to API* Csm\_AEADDecrypt

ciphertext

*Direction* IN

ciphertextLength

*Direction* IN

*Variation* --

associatedData

*Direction* IN

associatedDataLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

tag

*Type* uint32

AEAD.

authentication) .

113 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Csm\_AEADDecryptTagType\_{Crypto}

*Comment* Contains the data of the Tag.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* Contains the data of the decrypted AEAD plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the decrypted AEAD

*Type* Csm\_AEADDecryptPlaintextType\_{Crypto}

tagLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

plaintextLength

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

8.5.1.9 **CsmSignatureGenerate\_{PrimitiveCfg}**

*Name* CsmSignatureGenerate\_{PrimitiveCfg}

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to generate a signature.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00903]**⌈

verify

*Possible Errors*

*Type* uint32

*Direction* INOUT

plaintext.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

plaintext

114 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*IsService* true

*Possible Errors*

9

*Operation* SignatureGenerate

*Variation* --

*Parameters*

*Mapped to API* Csm\_SignatureGenerate

data

*Direction* IN

dataLength

*Type* uint32

be generated.

*Comment* Contains the signature.

*Direction* IN

*Variation* --

*Direction* OUT

signature

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the signature generation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* Csm\_SignatureGenerateDataType\_{Crypto}

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Contains the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

1 E\_NOT\_OK Operation failed

115 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_SignatureGenerateResultType\_{Crypto}

signatureLength

*Type* uint32

*Direction* INOUT

CRYPTO\_E\_BUSY

8.5.1.10 **CsmSignatureVerify\_{PrimitiveCfg}**

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Interface to verify a signature.

*Name* CsmSignatureVerify\_{PrimitiveCfg}

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00943]**⌈

*IsService* true

*Possible Errors*

9

*Operation* SignatureVerify

*Variation* --

*Parameters* data

*Mapped to API* Csm\_SignatureVerify

*Possible Errors*

*Comment* Contains the length in bytes of the signature.

*Comment* Synchronous processing interface to execute the signature verification.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

116 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Type* Csm\_SignatureVerifyDataType\_{Crypto}

*Comment* Contains the data for whichs signature shall be verified.

*Comment* Contains the length in bytes of the data for whichs signature shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_SignatureVerifyCompareType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the signature to be verified.

*Comment* Contains the signature to be verified.

*Direction* IN

dataLength

*Type* uint32

verified.

*Direction* IN

*Variation* --

*Direction* IN

signatureLength

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

verify

*Possible Errors*

*Type* uint32

signature

117 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Request failed, entropy of random number

generator is exhausted.

8.5.1.11 **CsmRandomGenerate\_{PrimitiveCfg}**

CRYPTO\_E\_ENTROPY\_

EXHAUSTED

*Comment* Synchronous processing interface to execute the random number generation.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Synchronous processing interface to execute the random number generation.

*Type* Csm\_RandomGenerateResultType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of random number.

*Comment* Contains the random number

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

*Name* CsmRandomGenerate\_{PrimitiveCfg}

NAME)}

4

*Variation* --

*Parameters*

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

*Operation* RandomGenerate

*Mapped to API* Csm\_RandomGenerate

result

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_ENTROPY\_EXHAUSTED

E\_OK E\_NOT\_OK

resultLength

**[SWS\_Csm\_00902]**⌈

*IsService* true

*Variation*

*Possible Errors*

118 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Request failed because the job has been

<span id="page-118-0"></span>8.5.2 **Client-Server-Interfaces (DATA\_REFERENCES)**

*Comment* Asynchronous processing interface to execute the hash calculation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

canceled.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Type* ConstVoidPtr

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

dataLength

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Comment* Utilize the random seed service.

dataPtr

8.5.2.1 **CsmHash**

**[SWS\_Csm\_91051]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Operation* Hash

*Variation* --

*Parameters*

*Mapped to API* Csm\_Hash

*Name* CsmHash

119 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* References the data to be hashed.

*Comment* Contains the length in bytes of the data to be hashed.

*Variation* --

*Direction* IN

*Variation* --

resultLengthPtr

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

8.5.2.2 **CsmMacGenerate**

*Name* CsmMacGenerate

9

**[SWS\_Csm\_91052]**⌈

*IsService* true

*Possible Errors*

*Type* Csm\_LengthPtr

*Comment* Asynchronous processing interface to execute the MAC generation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

*Type* VoidPtr

*Comment* References the data of the hash.

*Comment* Contains the length in bytes of the hash.

resultPtr

120 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The service request failed because of uninitialized source

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Operation* CancelJob

*Variation* --

*Operation* MacGenerate

*API* Csm\_MacGenerate

dataPtr

*Type* ConstVoidPtr

*Direction* IN

*Variation* --

*Type* uint32

generated of.

*Comment* References the data of the MAC.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* Csm\_LengthPtr

macLengthPtr

*Type* VoidPtr

macPtr

dataLength

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

E\_OK E\_NOT\_OK

memory location pointed to by the MAC pointer.

121 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

*Name* CsmMacVerify

9

8.5.2.3 **CsmMacVerify**

**[SWS\_Csm\_91053]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Comment* Contains the length in bytes of the MAC.

*Comment* Asynchronous processing interface to execute the MAC verification.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Operation* CancelJob

*Variation* --

*Possible Errors*

122 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

*Operation* MacVerify

*API* Csm\_MacVerify

dataPtr

*Type* ConstVoidPtr

*Direction* IN

*Variation* --

*Type* uint32

verified.

*Comment* References the MAC to be verified.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* Csm\_VerifyResultPtr

*Comment* Contains the verification result.

verifyPtr

macLength

*Type* ConstVoidPtr

macPtr

dataLength

*Mapped to* 

*Parameters*

*Variation* --

123 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in BITS of the MAC to be verified.

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be

memory location pointed to by the MAC pointer.

124 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Encrypts the given data and stores the ciphertext in the memory location pointed by

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

*Possible Errors*

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.4 **CsmEncrypt**

**[SWS\_Csm\_91054]**⌈

*IsService* true

*Possible Errors*

*Name* CsmEncrypt

9

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the encryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

the result pointer.

*Operation* CancelJob

*Variation* --

*Possible Errors*

*Operation* Encrypt

CRYPTO\_E\_KEY\_EMPTY

*Mapped to API* Csm\_Encrypt

dataPtr

*Type* ConstVoidPtr

*Comment* References the data to be encrypted.

*Comment* References the data of the cipher.

*Comment* Contains the length in bytes of the cipher.

*Comment* Contains the length in bytes of the data to be encrypted.

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.5 **CsmDecrypt**

**[SWS\_Csm\_91055]**⌈

*Name* CsmDecrypt

*Type* Csm\_LengthPtr

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

resultLengthPtr

*Type* VoidPtr

resultPtr

dataLength

*Variation* --

*Parameters*

*Possible Errors*

125 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

*Comment* Asynchronous processing interface to execute the decryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Decrypts the given data and stores the plaintext in the memory location pointed by

E\_OK E\_NOT\_OK

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

the resultBuffer pointer.

*Type* ConstVoidPtr

*Direction* IN

*Variation* --

dataLength

*Operation* CancelJob

*Variation* --

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

*Operation* Decrypt

*API* Csm\_Decrypt

dataPtr

*IsService* true

*Possible Errors*

9

126 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* References the data to be decrypted.

*Comment* Contains the length in bytes of the data to be decrypted.

*Comment* References the data of the decrypted plaintext.

*Comment* Contains the length in bytes of the decrypted plaintext.

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.6 **CsmAEADEncrypt**

*Name* CsmAEADEncrypt

9

**[SWS\_Csm\_91056]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Type* Csm\_LengthPtr

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the AEAD encryption.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_EMPTY

resultLengthPtr

*Type* VoidPtr

resultPtr

127 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

key element.

*Comment* References the plaintext to be encrypted with AEAD.

encrypted with AEAD.

but authentication).

*Comment* This element Contains the length in bytes of the plaintext to be

*Comment* References the data of the header (that is not part of the encryption

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the AEAD encryption.

*Type* ConstVoidPtr

*Operation* AEADEncrypt

*Variation* --

*Parameters*

*Mapped to API* Csm\_AEADEncrypt

plaintextPtr

*Direction* IN

*Variation* --

plaintextLength

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

associatedDataLength

*Type* uint32

*Direction* IN

*Variation* --

associatedDataPtr

*Type* ConstVoidPtr

*Type* uint32

128 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data of the header.

ciphertextPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

tagLengthPtr

*Direction* IN

*Variation* --

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Possible Errors*

*Possible Errors*

*Type* Csm\_LengthPtr

*Type* VoidPtr

*Comment* References the data of the Tag.

tagPtr

ciphertextLengthPtr

*Type* Csm\_LengthPtr

*Type* VoidPtr

*Comment* References the data of the AEAD cipher.

*Comment* Contains the length in bytes of the data of the AEAD cipher.

129 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

*Comment* Contains the length in bytes of the data of the Tag.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

⌋(SRS\_CryptoStack\_00090)

8.5.2.7 **CsmAEADDecrypt**

*Name* CsmAEADDecrypt

9

*Operation* AEADDecrypt

*Variation* --

*Parameters*

*Mapped to API* Csm\_AEADDecrypt

ciphertextPtr

*Direction* IN

*Variation* --

ciphertextLength

*Direction* IN

*Type* uint32

*Comment* Asynchronous processing interface to execute the AEAD decryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the AEAD decryption.

*Type* ConstVoidPtr

**[SWS\_Csm\_91057]**⌈

*IsService* true

*Possible Errors*

130 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* References the ciphertext to be decrypted with AEAD.

*Comment* Contains the length in bytes of the ciphertext to be decrypted with

*Comment* References the data of the header (that is not part of the encryption

*Comment* Contains the length in bytes of the data of the header.

AEAD.

but authentication).

*Comment* References the data of the Tag.

*Variation* --

*Direction* IN

*Variation* --

associatedDataLength

*Type* ConstVoidPtr

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

plaintextLengthPtr

*Type* Csm\_LengthPtr

*Type* VoidPtr

plaintextPtr

tagLength

tagPtr

associatedDataPtr

*Type* ConstVoidPtr

131 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* References the data of the decrypted AEAD plaintext.

*Comment* Contains the length in bytes of the data of the decrypted AEAD

plaintext.

*Type* Csm\_VerifyResultPtr

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Comment* Contains the verification result.

E\_OK E\_NOT\_OK

*Comment* Asynchronous processing interface to generate a signature.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

CRYPTO\_E\_JOB\_CANCELED

*Variation* --

*Direction* IN

*Variation* --

*Operation* CancelJob

*Variation* --

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91058]**⌈

*IsService* true

*Possible Errors*

8.5.2.8 **CsmSignatureGenerate**

*Name* CsmSignatureGenerate

9

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

*Possible Errors*

*Possible Errors*

verifyPtr

132 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall

E\_OK E\_NOT\_OK

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Comment* Operation to generate a signature.

*Direction* IN

*Variation* --

*Type* uint32

be generated.

*Comment* References the signature.

*Direction* IN

*Variation* --

*Direction* IN

*Type* VoidPtr

resultPtr

dataLength

*Type* ConstVoidPtr

*Operation* CancelJob

*Variation* --

*Operation* SignatureGenerate

*Mapped to API* Csm\_SignatureGenerate

dataPtr

*Possible Errors*

*Variation* --

*Parameters*

133 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* --

resultLengthPtr

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Operation* CancelJob

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.9 **CsmSignatureVerify**

*Name* CsmSignatureVerify

9

**[SWS\_Csm\_91059]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Type* Csm\_LengthPtr

*Comment* Contains the length in bytes of the signature.

*Comment* Asynchronous processing interface to execute the signature verification.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

134 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

key element.

*Variation* --

*Operation* SignatureVerify

*Mapped to API* Csm\_SignatureVerify

dataPtr

*Direction* IN

*Variation* --

*Type* uint32

verified.

*Comment* References the signature to be verified.

*Type* ConstVoidPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

compareLength

*Direction* IN

*Variation* --

*Direction* IN

*Type* Csm\_VerifyResultPtr

verifyPtr

*Type* uint32

comparePtr

dataLength

*Type* ConstVoidPtr

*Comment* Operation to verify a signature.

E\_OK E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data for which signature shall be verified.

*Comment* Contains the length in bytes of the data for which signature shall be

*Possible Errors*

*Variation* --

*Parameters*

135 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the signature to be verified.

Request failed, entropy of random number

Request failed because the job has been

generator is exhausted.

canceled.

*Comment* Contains the verification result.

*Comment* Asynchronous processing interface to execute the random number generation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_ENTROPY\_

EXHAUSTED

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Operation* RandomGenerate

*Mapped to API* Csm\_RandomGenerate

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

resultBuffer pointer.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91060]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

8.5.2.10 **CsmRandomGenerate**

*Name* CsmRandomGenerate

4

*Possible Errors*

136 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Generates a random number and stores it in the memory location pointed by the

CRYPTO\_E\_JOB\_CANCELED

*Variation* --

resultPtr

*Type* VoidPtr

*Comment* References the random number.

*Comment* Contains the length in bytes of the data of random number.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.11 **CsmCustom**

*Name* CsmCustom

**[SWS\_Csm\_91109]**⌈

*IsService* true

*Possible Errors*

*Type* Csm\_LengthPtr

CRYPTO\_E\_ENTROPY\_EXHAUSTED

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Comment* Cancels the Job.

*Mapped to API* Csm\_CancelJob

<sup>14</sup> CRYPTO\_E\_CUSTOM\_

ERROR --

*Comment* Asynchronous processing interface to execute custom crypto operation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

canceled.

Request failed because the job has been

1 E\_NOT\_OK Operation failed

resultLengthPtr

*Parameters*

*Possible Errors*

137 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* --

*Variation* --

*Operation* CustomService

*Mapped to API* Csm\_CustomService

E\_OK E\_NOT\_OK

*Comment* Operation to execute custom crypto job.

targetKeyId

inputPtr

*Type* uint32

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* uint32

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

secondaryInputLength

*Type* uint32

*Direction* IN

*Type* ConstVoidPtr

secondaryInputPtr

inputLength

*Type* ConstVoidPtr

CRYPTO\_E\_JOB\_CANCELED

*Possible Errors*

*Parameters*

138 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* uint32

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* uint32\*

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

secondaryOutputLengthPtr

*Direction* IN

*Comment* --

*Type* uint32\*

*Type* VoidPtr

secondaryOutputPtr

outputLengthPtr

*Type* VoidPtr

outputPtr

tertiaryInputLength

*Type* ConstVoidPtr

tertiaryInputPtr

139 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

CRYPTO\_E\_JOB\_CANCELED CRYPTO\_E\_CUSTOM\_ERROR

CRYPTO\_E\_BUSY

*Type* Crypto\_VerifyResultType\*

verifyPtr

E\_OK E\_NOT\_OK

<span id="page-139-0"></span>8.5.3 **Client-Server-Interfaces (Key Management)**

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

canceled.

Request failed because the job has been

1 E\_NOT\_OK Operation failed

*Possible Errors*

8.5.3.1 **CsmJobKeySetValid**

*Name* CsmJobKeySetValid

*Comment* Interface to set a key valid.

**[SWS\_Csm\_91035]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

⌋()

140 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

Request failed because the job has been

*Operation* KeySetValid

*Variation* --

8.5.3.2 **CsmJobKeySetInvalid**

*Name* CsmJobKeySetInvalid

*Possible Errors*

**[SWS\_Csm\_91003]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

⌋()

*Comment* Operation to set a key valid.

E\_OK E\_NOT\_OK

CRYPTO\_E\_BUSY

*Mapped to API* Csm\_JobKeySetValid

*Comment* Interface to set the status of the key to invalid.

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Operation* KeySetInvalid

*Variation* --

*Mapped to API* Csm\_JobKeySetInvalid

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

canceled.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Comment* Operation to set the status of the key to invalid.

141 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Request failed because the job has been

*Possible Errors*

8.5.3.3 **CsmJobRandomSeed**

*Name* CsmJobRandomSeed

9

*Variation* --

*Operation* RandomSeed

*Comment* Interface to random seed operation.

**[SWS\_Csm\_91036]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Variation* --

*Parameters*

⌋()

E\_OK E\_NOT\_OK

CRYPTO\_E\_BUSY

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

E\_OK E\_NOT\_OK

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

*Comment* Utilize the random seed service.

*Mapped to API* Csm\_JobRandomSeed

seedPtr

*Direction* IN

*Type* ConstVoidPtr

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

VALID Request failed, the key is not valid.

canceled.

1 E\_NOT\_OK Operation failed

142 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Holds the data which shall be used for the random seed initialization.

*Variation* --

*Type* uint32

*Comment* Contains the length of the seed in bytes.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CANCELED Request failed because the job has been canceled.

source key element.

The service request failed because of uninitialized

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

8.5.3.4 **CsmJobKeyGenerate**

*Name* CsmJobKeyGenerate

9

*Comment* Interface to execute key generation.

**[SWS\_Csm\_91037]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

⌋()

seedLength

143 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Possible Errors*

*Variation* --

8.5.3.5 **CsmJobKeyDerive**

*Name* CsmJobKeyDerive

6

7

9

*Comment* Interface to execute key derive.

**[SWS\_Csm\_91038]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

⌋()

*Operation* KeyGenerate

*Mapped to API* Csm\_JobKeyGenerate

E\_OK E\_NOT\_OK

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_ READ\_FAIL

CRYPTO\_E\_KEY\_ WRITE\_FAIL

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

denied.

denied.

NOT\_VALID Request failed, the key is not valid.

The service request failed because read access was

The service request failed because write access was

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Comment* Generates new key material and stores it in the key identified by keyId.

CRYPTO\_E\_JOB\_CANCELED

144 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

key element.

*Operation* CancelJob

*Variation* --

*Possible Errors*

*Comment*

*Mapped to* 

*Parameters*

*Possible Errors*

**[SWS\_Csm\_91039]**⌈

*IsService* true

⌋()

*Variation* --

*Operation* KeyDerive

*API* Csm\_JobKeyDerive

targetKeyId

E\_OK E\_NOT\_OK

*Type* uint32

key.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

8.5.3.6 **CsmJobKeyExchangeCalcPubVal**

*Name* CsmJobKeyExchangeCalcPubVal

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

E\_OK E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

Derives a new key by using the key elements in the given key. The given key

key element with the id 1 of the key identified by targetCryptoKeyId.

contains the key elements for the password and salt. The derived key is stored in the

*Comment* Holds the identifier of the key which is used to store the derived

145 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Comment* Interface to execute calculation of the public value for key exchange.

0 E\_OK Operation successful

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

The service request failed because of uninitialized

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Variation* --

*Operation* KeyExchangeCalcPubVal

*API* Csm\_JobKeyExchangeCalcPubVal

*Type* VoidPtr

publicValuePtr

*Direction* IN

*Variation* --

*Direction* IN

*Comment*

*Variation* --

publicValueLengthPtr

*Type* Csm\_LengthPtr

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

public key in the provided buffer.

be stored.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Contains the pointer to the memory location where the public value shall

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

*Comment* Calculates the public value of the current user for the key exchange and stores the

CANCELED Request failed because the job has been canceled.

source key element.

146 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Possible Errors*

9

*Possible Errors*

**[SWS\_Csm\_91040]**⌈

*IsService* true

9

*Possible Errors*

⌋()

E\_OK E\_NOT\_OK

CRYPTO\_E\_BUSY

8.5.3.7 **CsmJobKeyExchangeCalcSecret**

*Name* CsmJobKeyExchangeCalcSecret

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Comment* Interface to execute calculation of shared secret for key exchange.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CRYPTO\_E\_JOB\_CANCELED

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

CANCELED Request failed because the job has been canceled.

source key element.

The service request failed because of uninitialized

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

stored as a key element in the same key.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Variation* --

*Operation* KeyExchangeCalcSecret

*API* Csm\_JobKeyExchangeCalcSecret

*Possible Errors*

*Comment*

*Mapped to* 

*Variation* --

*Comment* Cancels the job.

*Mapped to API* Csm\_CancelJob

147 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

148 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

{ecuc(Csm/CsmJobs/CsmJob. CsmJobServiceInterfaceContextUsePort)} ==

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

*Parameters*

*Possible Errors*

<span id="page-147-0"></span>⌋()

partnerPublicValuePtr

*Direction* IN

*Variation* --

partnerPublicValueLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

8.5.4 **Client-Server-Interface (Context Service)**

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.4.1 **CsmContextService{Job}**

*Name* CsmContextService\_{Job}

*Operation* RestoreContextJob

*Comment* Restore the job context.

*Mapped to API* Csm\_RestoreContextJob

*Comment* Interface to context data operation

CRYPTO\_USE\_PORT

**[SWS\_Csm\_91106]**⌈

*IsService* true

*Variation*

*Possible Errors*

*Type* Csm\_KeyDataType\_{Crypto}

public value.

*Comment* Holds the pointer to the memory location containing the partner's

*Comment* Contains the number of bytes of the partner public value.

*Comment* Provides the buffer for the context as [DATA\_REFERENCE].

*Comment* Contains the length in bytes of the context buffer.

*Comment* Provides the buffer for the context as [DATA\_REFERENCE].

*Comment* Contains the length in bytes of the context buffer as [DATA\_

*Variation* --

contextBuffer

*Direction* IN

*Variation* --

contextBufferLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

*Comment* Save the job context to the provided buffer.

contextBufferPtr

*Direction* IN

*Variation* --

contextBufferLengthPtr

REFERENCE].

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

*Type* VoidPtr

E\_OK E\_NOT\_OK

*Operation* SaveContextJob

*Mapped to API* Csm\_SaveContextJob

*Type* ConstVoidPtr

*Parameters*

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

149 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-149-0"></span>⌋()

8.5.5 **Client-Server-Interface Callbacks**

*Name* CallbackNotification

*Comment* Interface for the callback notification.

*Possible Errors* -- -- --

*Type* Crypto\_ResultType

*Comment* Notifies the application with a return value that the job has finished.

*Comment* Return value that shall be returned to the application

8.5.5.1 **CallbackNotification**

*IsService* true

*Operation* CallbackNotification

*Mapped to API* Csm\_CallbackNotification

result

*Direction* IN

*Variation* --

*Variation* --

**[SWS\_Csm\_00928]**⌈

*Variation* --

*Possible Errors* --

**[SWS\_Csm\_01029]**⌈

*Kind* Type

*from* uint8

*Derived* 

<span id="page-149-1"></span>⌋(SRS\_CryptoStack\_00090)

8.5.6 **Implementation Data Types**

8.5.6.1 **Crypto\_OperationModeType**

*Name* Crypto\_OperationModeType

*Parameters*

150 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Operation Mode is "Start". The job's state shall

be reset, i.e. previous input data and intermediate results shall be deleted.

0x02 Operation Mode is "Update". Used to calculate

0x03 Operation Mode is "Stream Start". Mixture of "Start" and "Update". Used for streaming.

0x07 Operation Mode is "Single Call". Mixture of "Start", "Update" and "Finish".

> Operation mode is "Save workspace context". Context data shall be provided by the crypto

Operation mode is "Restore workspace context". Application provides the context data that was previously stored and the crypto driver

shall restore the internal workspace.

intermediate results.

shall be finalized.

driver to the application.

The result of the verification is "true", i.e. the two

The result of the verification is "false", i.e. the two compared elements are not identical. This return code

compared elements are identical. This return code shall be

OPERATIONMODE\_FINISH 0x04 Operation Mode is "Finish". The calculations

Enumeration which operation shall be performed. This enumeration is constructed from a bit mask, where the first bit indicates "Start", the second "Update" and the third

0x08

0x10

151 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

given as value "0"

shall be given as value "1".

*Range*

*Description*

*Available* 

⌋()

*Variation* --

**[SWS\_Csm\_01024]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

CRYPTO\_

CRYPTO\_

UPDATE

CRYPTO\_

CRYPTO\_

CRYPTO\_

CRYPTO\_

CONTEXT

CRYPTO\_

"Finish".

8.5.6.2 **Crypto\_VerifyResultType**

*Name* Crypto\_VerifyResultType

CRYPTO\_E\_

CRYPTO\_E\_

VER\_OK 0x00

VER\_NOT\_OK 0x01

*Description* Enumeration of the result type of verification operations.

*via* Rte\_Csm\_Type.h

OPERATIONMODE\_

OPERATIONMODE\_ STREAMSTART

OPERATIONMODE\_ SINGLECALL

OPERATIONMODE\_ RESTORE\_CONTEXT

OPERATIONMODE\_SAVE\_

OPERATIONMODE\_START 0x01

*Variation* --

**[SWS\_Csm\_00828]**⌈

*via* Rte\_Csm\_Type.h

8.5.6.3 **Csm\_KeyDataType\_{Crypto}**

*Name* Csm\_KeyDataType\_{Crypto}

CryptoKeyElementSize) Elements

*Kind* Array *Element type* uint8

*Description* Array long enough to store any key element of the considered key

*Variation* Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

max({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

*Available* 

⌋()

*Size*

*Available* 

⌋()

*via* Rte\_Csm\_Type.h

8.5.6.4 **Crypto\_ResultType**

*Name* Crypto\_ResultType

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

**[SWS\_Csm\_91044]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

152 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

E\_OK 0x00 The service request is successful.

CRYPTO\_E\_BUSY 0x02 The service request failed because the service is still busy

EXHAUSTED 0x04 The service request failed because the entropy of

READ\_FAIL 0x06 The service request failed because read access was denied

WRITE\_FAIL 0x07 The service request failed because the writing access failed

AVAILABLE 0x08 The service request failed because the key is not available

the random number generator is exhausted

E\_NOT\_OK 0x01 The service request failed.

VALID 0x09 The service request failed because the key is invalid.

MISMATCH 0x0A The service request failed because the key size does not match.

CANCELED 0x0C The service request failed because the Job has been canceled.

EMPTY 0x0D The service request failed because of uninitialized source key element.

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

*Description* Return for Std\_ReturnType for Cryptostack.

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

*Variation* --

*via* Rte\_Csm\_Type.h

8.5.6.5 **Csm\_HashDataType\_{Crypto}**

*Name* Csm\_HashDataType\_{Crypto}

8.5.6.6 **Csm\_HashResultType\_{Crypto}**

*Name* Csm\_HashResultType\_{Crypto}

Elements

*via* Rte\_Csm\_Type.h

Elements

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00912]**⌈

⌋(SRS\_CryptoStack\_00095)

**[SWS\_Csm\_01920]**⌈

*Available* 

*Available* 

*Available* 

153 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashResultLength}

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data which shall be hashed.

*Variation* Crypto={ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data of the hash.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashDataMaxLength}

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

8.5.6.9 **Csm\_MacVerifyDataType\_{Crypto}**

*Name* Csm\_MacVerifyDataType\_{Crypto}

MaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00802]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00927]**⌈

**[SWS\_Csm\_00935]**⌈

*Available* 

*Available* 

8.5.6.7 **Csm\_MacGenerateDataType\_{Crypto}**

*Name* Csm\_MacGenerateDataType\_{Crypto}

GenerateDataMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.8 **Csm\_MacGenerateResultType\_{Crypto}**

*Name* Csm\_MacGenerateResultType\_{Crypto}

GenerateResultLength} Elements

*Description* Array long enough to store the data of the MAC.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data from which a MAC shall be generated.

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMac

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMac

154 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerifyData

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data for whichs MAC shall be verified.

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01922]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01921]**⌈

8.5.6.10 **Csm\_MacVerifyCompareType\_{Crypto}**

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptDataMax

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerify

*Name* Csm\_MacVerifyCompareType\_{Crypto}

CompareLength}/8 Elements

8.5.6.11 **Csm\_EncryptDataType\_{Crypto}**

*Name* Csm\_EncryptDataType\_{Crypto}

Length} Elements

*Description* Array long enough to store the data to be encrypted.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.12 **Csm\_EncryptResultType\_{Crypto}**

*Name* Csm\_EncryptResultType\_{Crypto}

Length} Elements

*Description* Array long enough to store a MAC to be verified.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00803]**⌈

155 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptResultMax

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data of the cipher.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data of the decrypted plaintext.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.15 **Csm\_AEADEncryptPlaintextType\_{Crypto}**

*Name* Csm\_AEADEncryptPlaintextType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptResultMax

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptDataMax

8.5.6.13 **Csm\_DecryptDataType\_{Crypto}**

*Name* Csm\_DecryptDataType\_{Crypto}

Length} Elements

*Description* Array long enough to store the data to be decrypted.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.14 **Csm\_DecryptResultType\_{Crypto}**

*Name* Csm\_DecryptResultType\_{Crypto}

Length} Elements

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01925]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01924]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01923]**⌈

156 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

AEADEncryptPlaintextMaxLength} Elements

8.5.6.16 **Csm\_AEADEncryptAssociatedDataType\_{Crypto}**

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

AEADEncryptCiphertextMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

AEADEncryptAssociatedDataMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_AEADEncryptAssociatedDataType\_{Crypto}

*Description* Array long enough to store the data of the header.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.17 **Csm\_AEADEncryptCiphertextType\_{Crypto}**

*Name* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Description* Array long enough to store the data of the cipher.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.18 **Csm\_AEADEncryptTagType\_{Crypto}**

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01926]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01927]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01928]**⌈

*Description* Array long enough to store the plaintext to be encrypted with AEAD.

157 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Name* Csm\_AEADEncryptTagType\_{Crypto}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00923]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00922]**⌈

AEADEncryptTagLength)} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.19 **Csm\_AEADDecryptCiphertextType\_{Crypto}**

*Name* Csm\_AEADDecryptCiphertextType\_{Crypto}

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_AEADDecryptAssociatedDataType\_{Crypto}

AssociatedDataMaxLength} Elements

*Description* Array long enough to store the data of the header.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.20 **Csm\_AEADDecryptAssociatedDataType\_{Crypto}**

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecrypt

MaxLength} Elements

*Description* Array long enough to store the data of the Tag.

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the ciphertext to be decrypted with AEAD.

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecryptCiphertext

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

158 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

8.5.6.21 **Csm\_AEADDecryptTagType\_{Crypto}**

*Description* Array long enough to store the data of the Tag.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.22 **Csm\_AEADDecryptPlaintextType\_{Crypto}**

*Name* Csm\_AEADDecryptPlaintextType\_{Crypto}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

CsmSignatureGenerateDataMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

*Description* Array long enough to store the data from which the signature shall be generated.

AEADDecryptPlaintextMaxLength} Elements

*Description* Array long enough to store the data of the plaintext.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.23 **Csm\_SignatureGenerateDataType\_{Crypto}**

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_SignatureGenerateDataType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/Csm

AEADDecryptTagLength)}+7)/8) Elements

*Size* (({ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/Csm

*Name* Csm\_AEADDecryptTagType\_{Crypto}

**[SWS\_Csm\_01074]**⌈

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01083]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01075]**⌈

159 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

⌋(SRS\_CryptoStack\_01076)

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01079]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01078]**⌈

**[SWS\_Csm\_01077]**⌈

*Available* 

*Available* 

8.5.6.24 **Csm\_SignatureGenerateResultType\_{Crypto}**

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data for whichs signature shall be verified.

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/Csm

SignatureVerifyDataMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.26 **Csm\_SignatureVerifyCompareType\_{Crypto}**

SignatureVerifyCompareLength} Elements

*Description* Array long enough to store a signature to be verified.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_SignatureVerifyCompareType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/Csm

CsmSignatureGenerateResultLength} Elements

*Description* Array long enough to store the signature and its length.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.25 **Csm\_SignatureVerifyDataType\_{Crypto}**

*Name* Csm\_SignatureVerifyDataType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

*Name* Csm\_SignatureGenerateResultType\_{Crypto}

160 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

8.5.6.28 **Csm\_LengthPtr**

*Name* Csm\_LengthPtr

*via* Rte\_Csm\_Type.h

8.5.6.29 **Csm\_VerifyResultPtr**

*Name* Csm\_VerifyResultPtr

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91046]**⌈

*Kind* Pointer

**[SWS\_Csm\_91045]**⌈

*Kind* Pointer

*Type* uint32\*

*Variation* --

*Available* 

8.5.6.27 **Csm\_RandomGenerateResultType\_{Crypto}**

RandomGenerateResultLength) Elements

*Description* Array long enough to store the data of the random number.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/CsmRandomGenerateConfig/Csm

*Name* Csm\_RandomGenerateResultType\_{Crypto}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00930]**⌈

161 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Description* ImplementationDataType of category DATA\_REFERENCE with the pointer target

uint32 to be able to return asynchronously the length.

The status of the key is invalid (for example after Csm\_KeyElementSet the Csm\_KeySetValid was not

was successfully set by the Csm\_KeySetValid).

Indicates that the NV RAM Block that is assigned to this key are currently being updated. The update operation is in progress and has not yet been

*Type* Crypto\_VerifyResultType\*

8.5.6.30 **Crypto\_KeyStatusType**

*Name* Crypto\_KeyStatusType

CRYPTO\_

CRYPTO\_

CRYPTO\_ KEYSTATUS\_ UPDATE\_IN\_ PROGRESS

*Description* Enumeration for key status.

*Name* CsmKey\_{Key}

*via* Rte\_Csm\_Type.h

KEYSTATUS\_INVALID 0x00

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91102]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

*Available* 

8.5.7 **Ports**

8.5.7.1 **CsmKey\_{Key}**

**[SWS\_Csm\_01042]**⌈

<span id="page-161-0"></span>⌋()

*Variation* --

*Available* 

*Description* ImplementationDataType of category DATA\_REFERENCE with the pointer target

Crypto\_VerifyResultType to be able to return asynchronously the verify result.

called).

0x02

KEYSTATUS\_VALID 0x01 The status of the key is valid (for example the status

completed by NVM.

162 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

*Kind* ProvidedPort *Interface* CsmKeyManagement\_{Key}

*Description* Port related to a specific cryptographic key to execute the key management functions synchronously.

CsmHash\_{PrimitiveCfg}, CsmMacGenerate\_{Primitive-Cfg}, CsmMacVerify\_{PrimitiveCfg}, CsmEncrypt\_{- PrimitiveCfg}, CsmDecrypt\_{PrimitiveCfg}, CsmAEAD-Encrypt\_{PrimitiveCfg}, CsmAEADDecrypt\_{PrimitiveCfg}, CsmSignatureGenerate\_{PrimitiveCfg}, CsmSignature-Verify\_{PrimitiveCfg}, CsmRandomGenerate\_{PrimitiveCfg}

CsmCustom, CsmJobKeySetInvalid, CsmHash, CsmMac-Generate, CsmMacVerify, CsmEncrypt, CsmDecrypt, Csm-AEADEncrypt, CsmAEADDecrypt, CsmSignatureGenerate, CsmSignatureVerify, CsmRandomGenerate, CsmJobKey-Derive, CsmJobKeyExchangeCalcPubVal, CsmJobKey-ExchangeCalcSecret, CsmJobKeyGenerate, CsmJobKey-

*Port Defined Argument* 

**[SWS\_Csm\_91023]**⌈

*Name* CsmJob\_{Job}

*Kind* Provided

*Port Defined Argument Value(s)*

*Variation*

**[SWS\_Csm\_91062]**⌈

*Name* CsmJob\_{Job}

*Kind* Provided

*Type* uint32

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

8.5.7.2 **CsmJob\_{Job} (CRYPTO\_USE\_PORT)**

Port *Interface*

calculations synchronously.

Primitives/\*.SHORT-NAME)}

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Port *Interface*

8.5.7.3 **CsmJob\_{Job} (CRYPTO\_USE\_PORT\_OPTIMIZED)**

NAME)}

*Type* uint32

*Variation* {ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE

*Value* {ecuc(Csm/CsmKeys/CsmKey/CsmKeyId)}

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

*Value* CRYPTO\_OPERATIONMODE\_SINGLECALL

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_ PORT) && ({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)} != NULL)

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->Csm

*Type* Crypto\_OperationModeType

*Value(s)*

163 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

SetValid, CsmJobRandomSeed

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

*Value* CRYPTO\_OPERATIONMODE\_SINGLECALL

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Kind* RequiredPort *Interface* CallbackNotification

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_ PORT\_OPTIMIZED) && ({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)} !=

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)}==CRYPTO\_PROCESSING\_

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

{ecuc(Csm/CsmJobs/CsmJob. CsmJobServiceInterfaceContextUsePort)}

ASYN)&&(CsmJob/CsmJobInterfaceUsePort!=CRYPTO\_USE\_FNC)

*Kind* ProvidedPort *Interface* CsmContextService\_{Job}

*Type* uint32

== CRYPTO\_USE\_PORT

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->Csm

*Type* Crypto\_OperationModeType

calculations asynchronously.

Primitives/\*.SHORT-NAME)}

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

*Description* Port related to context data operation.

*Type* uint32

NULL)

8.5.7.4 **CallbackNotification\_{Job}**

*Name* CallbackNotification\_{Job}

*Description* Port for the callback notification.

*Name* CsmContext\_{Job}

**[SWS\_Csm\_00934]**⌈

8.5.7.5 **CsmContext\_{Job}**

**[SWS\_Csm\_91105]**⌈

*Port Defined Argument* 

⌋(SRS\_CryptoStack\_00090)

*Value(s)*

*Variation*

*Variation*

*Port Defined Argument Value(s)*

*Variation*

164 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Job={ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

165 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

«module» :Crypto

return()

callback with result

Crypto\_ProcessJob(Std\_ReturnType, uint32, Crypto\_JobType\*\*)

<Service>()

<span id="page-165-0"></span>**9 Sequence Diagrams**

**9.1 Asynchronous Calls**

(invocation of the configured callback function).

:Csm

Application «module»

<Service>()

return()

callback with result

166 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 9-1 Sequence Diagram for Asynchronous Call with Callback**

The following sequence diagrams concentrate on the interaction between the CSM

The following diagram (Sequence diagram for asynchronous call) shows a sample sequence of function calls for a request performed asynchronously. The result of the

> «module» :CryIf

asynchronous function can be accessed after an asynchronous notification

return()

<Service>()

callback with result

<span id="page-165-1"></span>module and software components respectively the ECU state manager.

return with result()

<Service>()

<span id="page-166-0"></span>**9.2 Synchronous Calls**

return with result()

<Service>()

:Application

167 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

The following diagram (Sequence diagram for synchronous calls) shows a sample sequence of function calls with the scheduler for a request performed synchronously.

return with result()

**Figure 9-2 Sequence Diagram for Synchronous Call**

<Service>()

«module» :CryIf

«module» :Csm

AUTOSAR CP R23-11

«module» :Crypto

<span id="page-167-0"></span>**10 Configuration**

**10.1How to Read this Chapter**

specification.

*SWS\_BSWGeneral.*

CSM.

168 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

containers. In order to support the specification Chapter 10.1 describes

<span id="page-167-1"></span>Chapter 10.3 specifies published information of the module CSM.

<span id="page-167-2"></span>**10.2Containers and Configuration Parameters**

meanings of the parameters describe Chapters 7 and Chapter 8.

CsmGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**Figure 10-1 Crypto Service Manager Layout**

**Description** Configuration of the Csm (CryptoServiceManager) module.

**SWS Item** [ECUC\_Csm\_00818]

**Supported Config Variants** VARIANT-PRE-COMPILE

**Module Name** Csm

**Post-Build Variant Support** false

**Included Containers**

+container

+container

+container

+container

+container

+container

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-168-0"></span>10.2.1 **Csm**

169 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Each element of this container defines one instance of Csm\_Main Function. For each partition, where the Csm module shall be instantiated, at least one MainFunction instance needs to be

> CsmDevErrorDetect: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

> CsmVersionInfoApi: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Container** 

CsmInOut-

CsmMain-

Function 0..\*

<span id="page-169-0"></span>10.2.2 **CsmGeneral**

**Name Multiplicity Scope / Dependency**

CsmCallbacks 0..1 Container for callback function configurations

CsmGeneral 1 Container for common configuration options.

CsmJobs 0..1 Container for configuration of CSM jobs.

CsmKeys 0..1 Container for CSM key configurations.

configured.

CsmPrimitives 0..\* Container for configuration of CsmPrimitives

+parameter

+parameter

**Figure 10-2 Crypto Service Manager General Layout**

CsmQueues 0..1 Container for CSM queue configurations

CsmGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item** [ECUC\_Csm\_00002]

**Container Name** CsmGeneral

**Parent Container** Csm

**Multiplicity Configuration Class**

Redirections 0..1 Configuration for CSM redirection configurations

170 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Container for common configuration options.

Switches the development error detection and notification on or

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Pre-processor switch to enable and disable availability of the API Csm\_Get VersionInfo(). True: API Csm\_GetVersionInfo() is available. False: API Csm\_

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Configuration Parameters**

**Description**

**Class**

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Post-Build Variant** 

**SWS Item** [ECUC\_Csm\_00001]

**Parameter Name** CsmDevErrorDetect

**Type** EcucBooleanParamDef

off.

**Parent Container** CsmGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00003]

**Parameter Name** CsmVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** CsmGeneral

**Multiplicity Configuration** 

**Value Configuration Class**

171 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

GetVersionInfo() is not available.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Multiplicity Configuration** 

**Configuration** 

**Dependency** scope: local

**No Included Containers**

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-171-0"></span>10.2.3 **CsmMainFunction**

**Container** 

**SWS Item** [ECUC\_Csm\_00279]

**Name** CsmMainFunction

+container

**Class**

**Value** 

**Class**

**Scope /** 

172 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmMainFunctionPeriod: EcucFloatParamDef

CsmMainFunctionPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10-3 Crypto Service Manager MainFunction Layout**

+reference +destination

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

AUTOSAR CP R23-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from EcucPartition)*

Each element of this container defines one instance of Csm\_MainFunction. For each partition, where the Csm module shall be instantiated, at least one MainFunction

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Specifies the period of main function Csm\_MainFunction in

seconds.

**Parent** 

**Description**

**Container** Csm

**Configuration Parameters**

instance needs to be configured.

**SWS Item** [ECUC\_Csm\_00113]

**Parent Container** CsmMainFunction

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00280]

**Parent Container** CsmMainFunction

**Parameter Name** CsmMainFunctionPartitionRef

**Type** Reference to EcucPartition

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Class**

**Range** ]0 .. INF[

**Parameter Name** CsmMainFunctionPeriod

173 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Description** Reference to EcucPartition, where the according CsmMainFunction

instance is assigned to.

**Link time** --

**Post-build time** --

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: local

**Class**

174 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CsmJobId: EcucIntegerParamDef

CsmJobPriority: EcucIntegerParamDef

CsmJobInterfaceUsePort: EcucEnumerationParamDef lowerMultiplicity = 1

upperMultiplicity = 1 CRYPTO\_USE\_FNC:

+destination

+destination

+destination

+literal

+literal

+literal

min = 0 max = 4294967295 symbolicNameValue = true

min = 0 max = 4294967295

CsmJobPrimitiveRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobQueueRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+reference

+parameter

+parameter

+reference

+reference

+reference

+parameter

+parameter

+parameter

CsmInOutRedirectionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmProcessingMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobServiceInterfaceContextUsePort: EcucEnumerationParamDef defaultValue = CRYPTO\_USE\_FNC

CsmJobPrimitiveCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucEnumerationLiteralDef CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

CRYPTO\_USE\_PORT\_OPTIMIZED: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+literal

+literal

+literal

+literal

175 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-4 CsmJobs Layout**

AUTOSAR CP R23-11

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CRYPTO\_PROCESSING\_ASYNC: EcucEnumerationLiteralDef

CRYPTO\_PROCESSING\_SYNC: EcucEnumerationLiteralDef

> CRYPTO\_USE\_FNC: EcucEnumerationLiteralDef

> CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

<span id="page-175-0"></span>10.2.4 **CsmJobs**

**SWS Item** [ECUC\_Csm\_00112]

**Description** Container for configuration of CSM jobs.

CsmJob 1..\* Container for configuration of CSM job. The container name serves as

**Description** Container for configuration of CSM job. The container name serves as a symbolic name for the identifier of a job configuration.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

a symbolic name for the identifier of a job configuration.

**Container Name** CsmJobs

**Parent Container** Csm

**Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Csm\_00118]

**SWS Item** [ECUC\_Csm\_00119]

**Parameter Name** CsmJobId

**Parent Container** CsmJob

**Container Name** CsmJob

**Parent Container** CsmJobs

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Container** 

<span id="page-175-1"></span>10.2.5 **CsmJob**

**Multiplicity** 

**Configuration Class**

**Configuration Parameters**

176 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

be consecutive and gapless.

**Description** Identifier of the CSM job. The set of actually configured identifiers shall

**Multiplicity** 1

**Default value** --

**Multiplicity** 

**Class**

**Range**

**Configuration Class**

**Value Configuration** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** CsmJob

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** CsmJob

**SWS Item** [ECUC\_Csm\_00120]

**Parameter Name** CsmJobPriority

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00275]

**Parameter Name** CsmJobInterfaceUsePort

**Type** EcucEnumerationParamDef

**Description** Does the job need RTE interfaces?

**Range** 0 .. 4294967295

177 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_USE\_FNC Port is not used.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

CRYPTO\_USE\_PORT\_OPTIMIZED DATA\_REFERENCE is used.

CRYPTO\_USE\_PORT Port is used.

**Description** Priority of the job. The higher the value, the higher the job's

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_USE\_FNC Port is not used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_USE\_PORT Port is used for this operation.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

priority.

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Range**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** CsmJob

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00327]

**Type** EcucEnumerationParamDef

**Default value** CRYPTO\_USE\_FNC

**Scope / Dependency** scope: local

**Parameter Name** CsmJobServiceInterfaceContextUsePort

**Description** Does the job need RTE interfaces for context operations

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

178 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Determines how the interface shall be used for that job. Synchronous processing returns with the result while asynchronous processing returns without processing

the job. The caller will be notified by the corresponding callback.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_PROCESSING\_ASYNC --

CRYPTO\_PROCESSING\_SYNC --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the used redirection.

**Type** Reference to CsmInOutRedirection

**SWS Item** [ECUC\_Csm\_00263]

**Parent Container** CsmJob

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmInOutRedirectionRef

**SWS Item** [ECUC\_Csm\_00276]

**Parameter Name** CsmProcessingMode

**Type** EcucEnumerationParamDef

**Parent Container** CsmJob

**Description**

**Range**

**Value** 

**Class**

**Scope /** 

**Post-Build** 

**Configuration** 

**Multiplicity** 1

**Variant Value** false

**Dependency** scope: local

179 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**SWS Item** [ECUC\_Csm\_00126]

**Type** Reference to CsmKey

**Parameter Name** CsmJobKeyRef

**Parent Container** CsmJob

**Multiplicity** 1

**Value** false

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 

**Class**

180 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the key which shall be used for the CsmPrimitive. It's possible to use a CsmKey for different jobs

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the used CsmCallback. The referred Csm

Callback is called when the crypto job has been finished.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

doesn't require a key (e.g. for Hash calculation).

scope: local

**SWS Item** [ECUC\_Csm\_00123]

**Parent Container** CsmJob

**Multiplicity** 0..1

**Value** false

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Parameter Name** CsmJobPrimitiveCallbackRef

**Type** Reference to CsmCallback

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: A dummy key shall be referenced if the CsmPrimitive

This parameter refers to the used CsmPrimitive. Different jobs may refer to one CsmPrimitive. The referred CsmPrimitive provides detailed information

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This parameter refers to the queue. The queue is used if the underlying crypto driver object is busy. The queue refers also to the channel which is

on the actual cryptographic routine.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00122]

**Parameter Name** CsmJobPrimitiveRef

**Type** Reference to CsmPrimitives

**Parent Container** CsmJob

**Multiplicity** 1

**Post-Build Variant Value** false

**Description**

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 

**Configuration** 

**Dependency** scope: local

**Parent Container** CsmJob

**Multiplicity** 1

**Value** false

**Post-Build Variant** 

**Configuration Class**

**SWS Item** [ECUC\_Csm\_00125]

used.

**Type** Reference to CsmQueue

**Parameter Name** CsmJobQueueRef

181 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**SWS Item** [ECUC\_Csm\_00005]

**Name Multiplicity Scope / Dependency**

**Description** Container for CSM key configurations.

**Container Name** CsmKeys

**Parent Container** Csm

**Configuration Parameters**

**Included Containers**

**Container** 

**Value Configuration** 

**No Included Containers**

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-181-0"></span>10.2.6 **CsmKeys**

**Scope / Dependency** scope: local

**Class**

182 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-5 Crypto Service Manager Keys Layout**

AUTOSAR CP R23-11

CsmKeyRef: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeyUsePort: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+parameter

max = 4294967295

min = 0

+destination

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

CsmKey 0..\* Container for configuration of a CSM key. The container name serves

**Description** Container for configuration of a CSM key. The container name serves as a symbolic name for the identifier of a key configuration.

**Description** Identifier of the CsmKey. The set of actually configured identifiers shall

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

be consecutive and gapless.

<span id="page-182-0"></span>10.2.7 **CsmKey**

**Container** 

**Parent** 

**SWS Item** [ECUC\_Csm\_00014]

**SWS Item** [ECUC\_Csm\_00015]

**Parameter Name** CsmKeyId

**Parent Container** CsmKey

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** --

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00127]

**Parameter Name** CsmKeyUsePort

**Name** CsmKey

**Container** CsmKeys

**Configuration Parameters**

as a symbolic name for the identifier of a key configuration.

183 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** CsmKey

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmKeyRef

**Parent Container** CsmKey

**Multiplicity** 1

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_Csm\_00016]

**Type** Symbolic name reference to CryIfKey

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

184 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Does the key need RTE interfaces? True: RTE interfaces used for this key False: No RTE interfaces used for this key

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the used CryIfKey. The underlying CryIfKey

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

refers to a specific CryptoKey in the Crypto Driver.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+reference

+parameter

+reference

185 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-6 Crypto Service Manager Queues Layout**

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-184-0"></span>10.2.8 **CsmQueues**

**SWS Item** [ECUC\_Csm\_00007]

**Description** Container for CSM queue configurations

**Container Name** CsmQueues

**Name Multiplicity Scope / Dependency**

**Parent Container** Csm

**Configuration Parameters**

**Included Containers**

**Container** 

AUTOSAR CP R23-11

CsmChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CsmQueueSize: EcucIntegerParamDef min = 1

max = 4294967295

CsmQueueMainFunctionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

Container for configuration of a CSM queue. A queue has two tasks: 1. queue jobs which cannot be processed since the underlying hardware is

busy and 2. refer to channel which shall be used

Container for configuration of a CSM queue. A queue has two tasks: 1. queue jobs which cannot be processed since the underlying hardware is busy and 2. refer to

Size of the CsmQueue. If jobs cannot be processed by the underlying hardware since the hardware is busy, the jobs stay in the prioritized queue. If

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the queue is full, the next job will be rejected.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CsmQueue 1..\*

<span id="page-185-0"></span>10.2.9 **CsmQueue**

**Container** 

**Description**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Parent** 

**SWS Item** [ECUC\_Csm\_00032]

channel which shall be used

**Name** CsmQueue

**Container** CsmQueues

**Configuration Parameters**

**SWS Item** [ECUC\_Csm\_00034]

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Dependency** scope: local

**Parameter Name** CsmQueueSize

**Parent Container** CsmQueue

186 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_Csm\_00033]

**Description** Refers to the underlying Crypto Interface channel.

**Type** Symbolic name reference to CryIfChannel

**Parameter Name** CsmChannelRef

**Parent Container** CsmQueue

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmQueueMainFunctionRef

**Type** Reference to CsmMainFunction

assigned to.

**SWS Item** [ECUC\_Csm\_00281]

**Parent Container** CsmQueue

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration** 

**No Included Containers**

**Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

187 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to CsmMainFunction, where the according CsmQueue is

**Link time** --

**Post-build time** --

+destination

+destination

+destination

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

188 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSecondaryInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

+reference +destination

CsmTertiaryInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmOutputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSecondaryOutputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInputKeyElementId: EcucIntegerParamDef

CsmSecondaryInputKeyElementId: EcucIntegerParamDef

CsmTertiaryInputKeyElementId: EcucIntegerParamDef

CsmOutputKeyElementId: EcucIntegerParamDef

CsmSecondaryOutputKeyElementId: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+reference

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-188-0"></span>**Figure 10-7 Crypto Service Manager CsmInOutRedirections Layout**

Redirection 1..\* Container for configuration of a CSM redirection. A redirection let a

**Description** Container for configuration of a CSM redirection. A redirection let a CSM job use a

specific key element as input or/and output.

**SWS Item** [ECUC\_Csm\_00266]

**Parameter Name** CsmInputKeyElementId

**Parent Container** CsmInOutRedirection

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** --

CSM job use a specific key element as input or/and output.

10.2.10 **CsmInOutRedirections**

**Parent Container** Csm

**Configuration Parameters**

**Included Containers**

**Container** 

CsmInOut-

**Container** 

**Parent** 

**SWS Item** [ECUC\_Csm\_00262]

**Container Name** CsmInOutRedirections

**Name Multiplicity Scope / Dependency**

<span id="page-188-1"></span>10.2.11 **CsmInOutRedirection**

**SWS Item** [ECUC\_Csm\_00264]

**Name** CsmInOutRedirection

**Container** CsmInOutRedirections

**Configuration Parameters**

**Description** Configuration for CSM redirection configurations

189 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Identifier of the key element used as input

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00269]

**Parent Container** CsmInOutRedirection

**Parameter Name** CsmSecondaryInputKeyElementId

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00272]

**Parent Container** CsmInOutRedirection

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** CsmOutputKeyElementId

**Description** Identifier of the key element used as output.

**Multiplicity Configuration Class**

**Value Configuration Class**

190 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Identifier of the key element used as secondary input.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00274]

**Parent Container** CsmInOutRedirection

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** CsmSecondaryOutputKeyElementId

**Description** Identifier of the key element used as secondary output.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

191 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_Csm\_00270]

**Parent Container** CsmInOutRedirection

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00265]

**Parent Container** CsmInOutRedirection

**Type** Reference to CsmKey

**Description** This parameter refers to the key used as input.

**Parameter Name** CsmInputKeyRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmTertiaryInputKeyElementId

**Description** Identifier of the key element used as tertiary input.

192 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00267]

**Parent Container** CsmInOutRedirection

**Type** Reference to CsmKey

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CsmSecondaryInputKeyRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00271]

**Parent Container** CsmInOutRedirection

**Type** Reference to CsmKey

**Description** This parameter refers to the key used as output.

**Parameter Name** CsmOutputKeyRef

193 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** This parameter refers to the key used as secondary input.

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the key used as secondary output.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00268]

**Parent Container** CsmInOutRedirection

**Type** Reference to CsmKey

**Parameter Name** CsmTertiaryInputKeyRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00273]

**Parent Container** CsmInOutRedirection

**Type** Reference to CsmKey

**Parameter Name** CsmSecondaryOutputKeyRef

194 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** This parameter refers to the key used as tertiary input.

**Post-build time** --

**Scope / Dependency** scope: local

**No Included Containers**

195 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

upperMultiplicity = 1 CsmMacGenerate:

+subContainer

+subContainer

upperMultiplicity = 1 CsmAEADEncrypt:

CsmAEADDecrypt: upperMultiplicity = 1

upperMultiplicity = 1 CsmSignatureGenerate:

+subContainer

+subContainer

+subContainer

+subContainer

CsmSignatureVerify: upperMultiplicity = 1

upperMultiplicity = 1 CsmJobKeyDerive:

upperMultiplicity = 1 CsmJobKeyGenerate:

+subContainer

+subContainer

upperMultiplicity = 1 CsmJobKeyExchangeCalcSecret:

CsmHash: EcucParamConfContainerDef lowerMultiplicity = 0

CsmMacVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecrypt: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmRandomGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeed: EcucParamConfContainerDef lowerMultiplicity = 0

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

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

196 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-8 CsmPrimitives Layout**

AUTOSAR CP R23-11

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncrypt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

CsmJobKeySetValid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetInvalid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0

CsmJobKeyExchangeCalcPubVal: EcucParamConfContainerDef lowerMultiplicity = 0

10.2.12 **CsmPrimitives**

<span id="page-196-0"></span>**SWS Item** [ECUC\_Csm\_00006]

**Description** Container for configuration of CsmPrimitives

**Container Name Multiplicity Scope / Dependency**

CsmAEADDecrypt 0..1 Configuration of AEAD decryption primitives

CsmAEADEncrypt 0..1 Configuration of AEAD encryption primitives

CsmDecrypt 0..1 Configurations of Decryption primitives

CsmEncrypt 0..1 Configurations of Encryption primitives

CsmJobKeyDerive 0..1 Configurations of KeyDerive primitives

CsmJobKeyGenerate 0..1 Configurations of KeyGenerate primitives

CsmJobKeySetInvalid 0..1 Configurations of KeySetInvalid primitives

CsmJobKeySetValid 0..1 Configurations of KeySetValid primitives

CsmJobRandomSeed 0..1 Configurations of RandomSeed primitives

CsmMacGenerate 0..1 Configurations of MacGenerate primitives

CsmRandomGenerate 0..1 Configurations of RandomGenerate primitives

CsmSignatureGenerate 0..1 Configurations of SignatureGenerate primitives

CsmSignatureVerify 0..1 Configurations of SignatureVerify primitives

CsmMacVerify 0..1 Configurations of MacVerify primitives

CsmHash 0..1 Container for Hash Configurations

CsmCustom 0..1 Container for configuration of a CSM custom crypto primitive.

PubVal 0..1 Configurations of KeyExchangeCalcPubVal primitives

Secret 0..1 Configurations of KeyExchangeCalcSecret primitives

**Container Name** CsmPrimitives

**Parent Container** Csm

**Configuration Parameters**

CsmJobKeyExchangeCalc-

CsmJobKeyExchangeCalc-

**Included Containers**

197 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmHash: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmHashConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

198 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmHashAlgorithmFamily: EcucEnumerationParamDef

CsmHashAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmHashAlgorithmFamilyCustomRef: EcucReferenceDef

CsmHashAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmHashAlgorithmModeCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmHashDataMaxLength: EcucIntegerParamDef

CsmHashResultLength: EcucIntegerParamDef

CsmHashAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

**Figure 10-9 CsmHash Layout**

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**SWS Item** [ECUC\_Csm\_00021]

**Container Name** CsmHash

**Parent Container** CsmPrimitives

<span id="page-197-0"></span>10.2.13 **CsmHash**

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+literal

+literal

+destination

+destination

+literal

+literal

+literal

lowerMultiplicity = 0 upperMultiplicity = \*

Container for configuration of a CSM hash. The container name serves

as a symbolic name for the identifier of a key configuration.

**Description** Container for Hash Configurations

**Name Multiplicity Scope / Dependency**

**Configuration Parameters**

<span id="page-198-0"></span>10.2.14 **CsmHashConfig**

**Name** CsmHashConfig

**Container** CsmHash

**Configuration Parameters**

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00036]

**SWS Item** [ECUC\_Csm\_00038]

**Parent Container** CsmHashConfig

**Parameter Name** CsmHashAlgorithmFamily

**Type** EcucEnumerationParamDef

**Included Containers**

**Container** 

CsmHash-Config <sup>1</sup>

**Container** 

**Parent** 

**Range**

199 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Container for configuration of a CSM hash. The container name serves as a symbolic name for the identifier of a key configuration.

**Description** Determines the algorithm family used for the crypto service. This

parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

CRYPTO\_ALGOFAM\_SM3 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00131]

**Parent Container** CsmHashConfig

**Parameter Name** CsmHashAlgorithmMode

**Type** EcucEnumerationParamDef

**Default value** CRYPTO\_ALGOMODE\_NOT\_SET

**Multiplicity** 

**Class**

**Range**

**Value** false

200 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00181]

**Parent Container** CsmHashConfig

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00040]

**Parent Container** CsmHashConfig

**Description**

**Parameter Name** CsmHashDataMaxLength

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parameter Name** CsmHashAlgorithmSecondaryFamily

**Type** EcucEnumerationParamDef

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Description** Determines the algorithm family used for the crypto service

**Multiplicity Configuration Class**

**Value Configuration Class**

201 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Configuration** 

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_Csm\_00130]

**Parent Container** CsmHashConfig

**Parameter Name** CsmHashResultLength

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

202 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

scope: local

**Parameter Name** CsmHashAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmHashAlgorithmModeCustomRef

scope: local

**SWS Item** [ECUC\_Csm\_00284]

**Parent Container** CsmHashConfig

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**SWS Item** [ECUC\_Csm\_00282]

**Parent Container** CsmHashConfig

**Multiplicity** 0..1

configured as CRYPTO\_USE\_PORT.

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmHashAlgorithm

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmHashAlgorithm

203 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**SWS Item** [ECUC\_Csm\_00283]

Driver

scope: local

**Parent Container** CsmHashConfig

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Parameter Name** CsmHashAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

dependency: This reference shall only be present if CsmHashSecondary

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

204 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmMacGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

205 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-10 CsmMacGenerate Layout**

CsmMacGenerateAlgorithmKeyLength: EcucIntegerParamDef

CsmMacGenerateAlgorithmMode: EcucEnumerationParamDef

CsmMacGenerateDataMaxLength: EcucIntegerParamDef

CsmMacGenerateResultLength: EcucIntegerParamDef

CsmMacGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmMacGenerateAlgorithmFamily: EcucEnumerationParamDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmMacGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmMacGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmMacGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

min = 1 max = 4294967295

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-204-0"></span>+parameter

**SWS Item** [ECUC\_Csm\_00022]

10.2.15 **CsmMacGenerate**

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

requiresSymbolicNameValue = true

AUTOSAR CP R23-11

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

Container for configuration of a CSM mac generation interface. The container name serves as a symbolic name for the identifier of a

**Container Name** CsmMacGenerate

**Name Multiplicity Scope / Dependency**

<span id="page-205-0"></span>10.2.16 **CsmMacGenerateConfig**

**SWS Item** [ECUC\_Csm\_00041]

**Container** CsmMacGenerate

**Configuration Parameters**

**Multiplicity** 1

**Name** CsmMacGenerateConfig

**SWS Item** [ECUC\_Csm\_00188]

**Parent Container** CsmMacGenerateConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmMacGenerateAlgorithmFamily

**Description** Configurations of MacGenerate primitives

MAC generation interface.

**Description** Container for configuration of a CSM mac generation interface. The container name serves as a symbolic name for the identifier of a MAC generation interface.

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

**Parent Container** CsmPrimitives

**Configuration Parameters**

**Included Containers**

GenerateConfig <sup>1</sup>

**Container** 

CsmMac-

**Container** 

**Parent** 

**Range**

206 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_EEA3 --

CRYPTO\_ALGOFAM\_EIA3 --

CRYPTO\_ALGOFAM\_POLY1305 --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_RNG --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

CRYPTO\_ALGOFAM\_SIPHASH --

CRYPTO\_ALGOFAM\_SM3 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Value** false

207 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOMODE\_CMAC --

CRYPTO\_ALGOMODE\_CTRDRBG --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GMAC --

CRYPTO\_ALGOMODE\_HMAC --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 --

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Range**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00189]

**Parent Container** CsmMacGenerateConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmMacGenerateAlgorithmMode

**SWS Item** [ECUC\_Csm\_00044]

**Parent Container** CsmMacGenerateConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Description** Size of the MAC key in bytes

**Parameter Name** CsmMacGenerateAlgorithmKeyLength

208 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00134]

**Parent Container** CsmMacGenerateConfig

**Type** EcucEnumerationParamDef

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Parameter Name** CsmMacGenerateAlgorithmSecondaryFamily

service

**Description** Determines the secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00137]

**Parent Container** CsmMacGenerateConfig

**Parameter Name** CsmMacGenerateDataMaxLength

**Multiplicity Configuration** 

**Value Configuration Class**

**Range**

**Class**

209 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Configuration** 

**Type** EcucIntegerParamDef

scope: local

**Parameter Name** CsmMacGenerateResultLength

**SWS Item** [ECUC\_Csm\_00138]

**Parent Container** CsmMacGenerateConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

210 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmMacGenerate

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmMacGenerateAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmMacGenerateAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00286]

**Parent Container** CsmMacGenerateConfig

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

scope: local

**SWS Item** [ECUC\_Csm\_00285]

**Parent Container** CsmMacGenerateConfig

**Multiplicity** 0..1

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Configuration** 

211 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmMacGenerate

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmMacGenerate SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

scope: local

**Parameter Name** CsmMacGenerateAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_Csm\_00287]

**Parent Container** CsmMacGenerateConfig

Driver

scope: local

212 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmMacVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

213 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-11 CsmMacVerify Layout**

CsmMacVerifyAlgorithmFamily: EcucEnumerationParamDef

CsmMacVerifyAlgorithmFamilyCustomRef: EcucReferenceDef

CsmMacVerifyAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

CsmMacVerifyDataMaxLength: EcucIntegerParamDef

CsmMacVerifyCompareLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmKeyLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmMode: EcucEnumerationParamDef

CsmMacVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmMacVerifyAlgorithmModeCustomRef: EcucReferenceDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+parameter

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

Container for configuration of a CSM MAC verification interface. The container name serves as a symbolic name for the identifier of a MAC

10.2.17 **CsmMacVerify**

**Configuration Parameters**

**Included Containers**

**Container** 

CsmMac-

**Container** 

**Parent** 

**Range**

VerifyConfig <sup>1</sup>

<span id="page-213-0"></span>**SWS Item** [ECUC\_Csm\_00023]

**Description** Configurations of MacVerify primitives

generation interface

**Container Name** CsmMacVerify

**Parent Container** CsmPrimitives

**Name Multiplicity Scope / Dependency**

<span id="page-213-1"></span>10.2.18 **CsmMacVerifyConfig**

**SWS Item** [ECUC\_Csm\_00049]

**Name** CsmMacVerifyConfig

**SWS Item** [ECUC\_Csm\_00051]

**Parent Container** CsmMacVerifyConfig

**Parameter Name** CsmMacVerifyAlgorithmFamily

**Type** EcucEnumerationParamDef

**Container** CsmMacVerify

**Configuration Parameters**

**Multiplicity** 1

214 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

**Description** Container for configuration of a CSM MAC verification interface. The container

name serves as a symbolic name for the identifier of a MAC generation interface

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_EEA3 --

CRYPTO\_ALGOFAM\_EIA3 --

CRYPTO\_ALGOFAM\_POLY1305 --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_RNG --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

CRYPTO\_ALGOFAM\_SIPHASH --

CRYPTO\_ALGOFAM\_SM3 --

CRYPTO\_ALGOMODE\_CUSTOM --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Value** false

215 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOMODE\_CMAC --

CRYPTO\_ALGOMODE\_CTRDRBG --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GMAC --

CRYPTO\_ALGOMODE\_HMAC --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00193]

**Parent Container** CsmMacVerifyConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00195]

**Parent Container** CsmMacVerifyConfig

**Multiplicity** 1

**Range**

**Parameter Name** CsmMacVerifyAlgorithmMode

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Size of the MAC key in bytes

**Parameter Name** CsmMacVerifyAlgorithmKeyLength

**Class**

216 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 --

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmMacVerifyCompareLength

**SWS Item** [ECUC\_Csm\_00142]

**Multiplicity Configuration** 

**Value Configuration Class**

**Range**

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00140]

**Parent Container** CsmMacVerifyConfig

**Type** EcucEnumerationParamDef

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Parameter Name** CsmMacVerifyAlgorithmSecondaryFamily

service

**Description** Determines the secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

217 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Size of the input MAC buffer in BITS for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Parent Container** CsmMacVerifyConfig

**Type** EcucIntegerParamDef

scope: local

**Parameter Name** CsmMacVerifyDataMaxLength

**SWS Item** [ECUC\_Csm\_00056]

**Parent Container** CsmMacVerifyConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Configuration** 

218 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmMacVerify

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmMacVerifyAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmMacVerifyAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00289]

**Parent Container** CsmMacVerifyConfig

scope: local

**SWS Item** [ECUC\_Csm\_00288]

**Parent Container** CsmMacVerifyConfig

**Multiplicity** 0..1

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Configuration** 

219 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** --

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmMacVerify SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: This reference shall only be present if CsmMacVerify AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

scope: local

**Parameter Name** CsmMacVerifyAlgorithmSecondaryFamilyCustomRef

**SWS Item** [ECUC\_Csm\_00290]

**Parent Container** CsmMacVerifyConfig

Driver

scope: local

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

220 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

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

CsmEncryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmEncryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmEncryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmEncryptAlgorithmMode: EcucEnumerationParamDef

requiresSymbolicNameValue = true

CsmEncryptAlgorithmModeCustomRef: EcucReferenceDef

CsmEncryptAlgorithmKeyLength: EcucIntegerParamDef

CsmEncryptDataMaxLength: EcucIntegerParamDef

CsmEncryptResultMaxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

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

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

221 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-12 CsmEncrypt Layout**

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

CsmEncryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

10.2.19 **CsmEncrypt**

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

+literal

+literal

+literal

**SWS Item** [ECUC\_Csm\_00024]

**Container Name** CsmEncrypt

**Parent Container** CsmPrimitives

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

+literal +literal

222 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal +literal

+literal +literal

+literal +literal

<span id="page-221-0"></span>**Figure 10-13 CsmEncryptAlgorithmSecondaryFamily Layout**

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an

**Description** Configurations of Encryption primitives

encryption interface.

**Description** Container for configuration of a CSM encryption interface. The container name

serves as a symbolic name for the identifier of an encryption interface.

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_EEA3 --

CRYPTO\_ALGOFAM\_RSA --

**Name Multiplicity Scope / Dependency**

**Configuration Parameters**

<span id="page-222-0"></span>10.2.20 **CsmEncryptConfig**

**SWS Item** [ECUC\_Csm\_00057]

**Name** CsmEncryptConfig

**SWS Item** [ECUC\_Csm\_00182]

**Parent Container** CsmEncryptConfig

**Parameter Name** CsmEncryptAlgorithmFamily

**Type** EcucEnumerationParamDef

**Container** CsmEncrypt

**Configuration Parameters**

**Multiplicity** 1

**Included Containers**

**Container** 

CsmEncrypt-Config <sup>1</sup>

**Container** 

**Parent** 

**Range**

223 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00191]

**Parent Container** CsmEncryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmEncryptAlgorithmMode

**SWS Item** [ECUC\_Csm\_00060]

**Parent Container** CsmEncryptConfig

**Multiplicity** 1

**Parameter Name** CsmEncryptAlgorithmKeyLength

**Description** Size of the encryption key in bytes

**Multiplicity** 

**Class**

**Value** false

224 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_12ROUNDS --

CRYPTO\_ALGOMODE\_20ROUNDS --

CRYPTO\_ALGOMODE\_8ROUNDS --

CRYPTO\_ALGOMODE\_AESKEYWRAP --

CRYPTO\_ALGOMODE\_CBC --

CRYPTO\_ALGOMODE\_CFB --

CRYPTO\_ALGOMODE\_CTR --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_ECB --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_OFB --

CRYPTO\_ALGOMODE\_RSAES\_OAEP --

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 --

CRYPTO\_ALGOMODE\_XTS --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucEnumerationParamDef

**Range**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00144]

**Parent Container** CsmEncryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmEncryptAlgorithmSecondaryFamily

**Multiplicity Configuration Class**

**Value Configuration Class**

225 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Range** CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

**Description** Determines the algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

226 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmEncryptDataMaxLength

**SWS Item** [ECUC\_Csm\_00146]

**Multiplicity Configuration Class**

**Value Configuration Class**

Size of the input plaintext buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT."

**Parent Container** CsmEncryptConfig

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_Csm\_00147]

**Parent Container** CsmEncryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parameter Name** CsmEncryptResultMaxLength

**Range** 1 .. 4294967295

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Configuration** 

227 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmEncryptAlgorithm

configured as CRYPTO\_USE\_PORT.

scope: local

**Parameter Name** CsmEncryptAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmEncryptAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00292]

**Parent Container** CsmEncryptConfig

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**SWS Item** [ECUC\_Csm\_00291]

**Parent Container** CsmEncryptConfig

**Multiplicity** 0..1

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Configuration** 

228 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmEncryptAlgorithm

**Post-build time** --

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmEncrypt SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Parameter Name** CsmEncryptAlgorithmSecondaryFamilyCustomRef

**SWS Item** [ECUC\_Csm\_00293]

**Parent Container** CsmEncryptConfig

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

Driver

scope: local

**Scope / Dependency**

229 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

+destination

+literal

+literal

+literal

+destination

+destination

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

230 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-14 CsmDecrypt Layout**

CsmDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmDecryptDataMaxLength: EcucIntegerParamDef

CsmDecryptResultMaxLength: EcucIntegerParamDef

requiresSymbolicNameValue = true

CsmDecryptAlgorithmModeCustomRef: EcucReferenceDef

CsmDecryptAlgorithmFamilyCustomRef: EcucReferenceDef

+literal

+literal

+literal

CsmDecryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

> CsmDecryptAlgorithmMode: EcucEnumerationParamDef

min = 1 max = 4294967295

+parameter

+parameter

+parameter

+reference

+reference

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmDecryptAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

See diagram CsmDecryptAlgorithmM

ode

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

CsmDecryptConfig: EcucParamConfContainerDef

CsmDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

231 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-15 CsmDecryptAlgorithmSecondaryFamily Layout**

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

CsmDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmDecryptAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

232 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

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

CRYPTO\_ALGOMODE\_AESKEYWRAP: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

*(from CryptoDrv)* CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef

*(from CryptoDrv)* CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef

*(from CryptoDrv)*

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef

*(from CryptoDrv)* CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

*(from CryptoDrv)*

<span id="page-232-0"></span>**Figure 10-16 CsmDecryptAlgorithmMode Layout**

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an

10.2.21 **CsmDecrypt**

**Configuration Parameters**

<span id="page-232-1"></span>10.2.22 **CsmDecryptConfig**

**SWS Item** [ECUC\_Csm\_00064]

**Name** CsmDecryptConfig

**SWS Item** [ECUC\_Csm\_00066]

**Parent Container** CsmDecryptConfig

**Parameter Name** CsmDecryptAlgorithmFamily

**Type** EcucEnumerationParamDef

**Container** CsmDecrypt

**Configuration Parameters**

**Multiplicity** 1

**Included Containers**

**Container** 

CsmDecrypt-Config <sup>1</sup>

**Container** 

**Parent** 

**SWS Item** [ECUC\_Csm\_00025]

**Description** Configurations of Decryption primitives

decryption interface.

**Container Name** CsmDecrypt

**Parent Container** CsmPrimitives

**Name Multiplicity Scope / Dependency**

233 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Range** CRYPTO\_ALGOFAM\_3DES --

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

**Description** Container for configuration of a CSM decryption interface. The container name

serves as a symbolic name for the identifier of an decryption interface.

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_EEA3 --

CRYPTO\_ALGOFAM\_RSA --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00067]

**Parent Container** CsmDecryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmDecryptAlgorithmKeyLength

**Description** Size of the encryption key in bytes

**Multiplicity** 

**Class**

**Value** false

234 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**SWS Item** [ECUC\_Csm\_00068]

**Parent Container** CsmDecryptConfig

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00149]

**Parent Container** CsmDecryptConfig

**Parameter Name** CsmDecryptAlgorithmSecondaryFamily

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parameter Name** CsmDecryptAlgorithmMode

**Type** EcucEnumerationParamDef

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_12ROUNDS --

CRYPTO\_ALGOMODE\_20ROUNDS --

CRYPTO\_ALGOMODE\_8ROUNDS --

CRYPTO\_ALGOMODE\_AESKEYWRAP --

CRYPTO\_ALGOMODE\_CBC --

CRYPTO\_ALGOMODE\_CFB --

CRYPTO\_ALGOMODE\_CTR --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_ECB --

CRYPTO\_ALGOMODE\_OFB --

CRYPTO\_ALGOMODE\_RSAES\_OAEP --

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 --

CRYPTO\_ALGOMODE\_XTS --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

235 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

service

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Range**

236 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Post-build time** --

Size of the input ciphertext buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00154]

**Parent Container** CsmDecryptConfig

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_Csm\_00155]

**Parent Container** CsmDecryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parameter Name** CsmDecryptResultMaxLength

**Range** 1 .. 4294967295

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Configuration** 

**Parameter Name** CsmDecryptDataMaxLength

237 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Family is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmDecryptAlgorithm

configured as CRYPTO\_USE\_PORT.

scope: local

**Parameter Name** CsmDecryptAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmDecryptAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00295]

**Parent Container** CsmDecryptConfig

**Multiplicity** 0..1

**SWS Item** [ECUC\_Csm\_00294]

**Parent Container** CsmDecryptConfig

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Configuration** 

238 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmDecryptAlgorithm

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Mode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

dependency: This reference shall only be present if CsmDecryptSecondary

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Parameter Name** CsmDecryptAlgorithmSecondaryFamilyCustomRef

**SWS Item** [ECUC\_Csm\_00296]

**Parent Container** CsmDecryptConfig

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

Driver

scope: local

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

239 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

240 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-17 CsmAEADEncrypt Layout**

CsmAEADEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef

> CsmAEADEncryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADEncryptKeyRef: EcucReferenceDef

CsmAEADEncryptPlaintextMaxLength: EcucIntegerParamDef

CsmAEADEncryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADEncryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmAEADEncryptAlgorithmModeCustomRef: EcucReferenceDef

CsmAEADEncryptAlgorithmKeyLength: EcucIntegerParamDef

EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

min = 1 max = 4294967295

upperMultiplicity = 1 CsmAEADEncryptQueueRef:

+reference

+parameter

+parameter

CsmAEADEncryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CsmAEADEncrypt: EcucParamConfContainerDef lowerMultiplicity = 0

AUTOSAR CP R23-11

EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef

CsmAEADEncryptCiphertextMaxLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

See diagram CsmAEADEncryptAlgorithmMode

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

See diagram CsmAEADEncryptAlgorithmFamily

+destination

+literal

+destination

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_POLY1305:

CsmAEADEncryptTagLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

**Figure 10-18 CsmAEADEncryptAlgorithmFamily Layout**

+literal

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CsmAEADEncryptConfig: EcucParamConfContainerDef

CsmAEADEncryptAlgorithmFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

241 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

<span id="page-241-0"></span>**Figure 10-19 CsmAEADEncryptAlgorithmMode Layout**

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

*(from CryptoDrv)* CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CsmAEADEncryptConfig: EcucParamConfContainerDef

CsmAEADEncryptAlgorithmMode: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

10.2.23 **CsmAEADEncrypt**

**Configuration Parameters**

**Included Containers**

EncryptConfig <sup>1</sup>

**Container** 

CsmAEAD-

**SWS Item** [ECUC\_Csm\_00026]

**Name Multiplicity Scope / Dependency**

**Description** Configuration of AEAD encryption primitives

**Container Name** CsmAEADEncrypt

**Parent Container** CsmPrimitives

242 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

encryption interface.

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an

10.2.24 **CsmAEADEncryptConfig**

<span id="page-242-0"></span>**SWS Item** [ECUC\_Csm\_00072]

**Container** CsmAEADEncrypt

**Configuration Parameters**

**Multiplicity** 1

**Name** CsmAEADEncryptConfig

**SWS Item** [ECUC\_Csm\_00074]

**Parent Container** CsmAEADEncryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmAEADEncryptAlgorithmFamily

**Container** 

**Parent** 

**Range**

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00075]

**Multiplicity** 

**Class**

**Value** false

243 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmAEADEncryptAlgorithmKeyLength

**Description** Container for configuration of a CSM encryption interface. The container name

serves as a symbolic name for the identifier of an encryption interface.

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_EEA3 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOMODE\_12ROUNDS --

CRYPTO\_ALGOMODE\_20ROUNDS --

CRYPTO\_ALGOMODE\_8ROUNDS --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GCM --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parent Container** CsmAEADEncryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00076]

**Parent Container** CsmAEADEncryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmAEADEncryptAlgorithmMode

**Description** Size of the AEAD encryption key in bytes

244 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

**Description** Determines the algorithm mode used for the crypto service

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_POLY1305 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Size of the input associated data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmAEADEncryptAssociatedDataMaxLength

**SWS Item** [ECUC\_Csm\_00159]

**Parent Container** CsmAEADEncryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range**

**SWS Item** [ECUC\_Csm\_00278]

**Parent Container** CsmAEADEncryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmAEADEncryptAlgorithmSecondaryFamily

**Description** Defines the secondary family used for the crypto service

245 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the output ciphertext buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

scope: local

**Parameter Name** CsmAEADEncryptCiphertextMaxLength

**SWS Item** [ECUC\_Csm\_00160]

**Parent Container** CsmAEADEncryptConfig

**Type** EcucIntegerParamDef

scope: local

**Parameter Name** CsmAEADEncryptPlaintextMaxLength

**SWS Item** [ECUC\_Csm\_00158]

**Parent Container** CsmAEADEncryptConfig

**Range** 1 .. 4294967295

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Configuration** 

246 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Size of the input plaintext buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the output tag length buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Configuration** 

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_Csm\_00161]

**Parameter Name** CsmAEADEncryptTagLength

**Parent Container** CsmAEADEncryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

247 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADEncrypt

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmAEADEncryptAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmAEADEncryptAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00298]

**Parent Container** CsmAEADEncryptConfig

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

scope: local

**SWS Item** [ECUC\_Csm\_00297]

**Parent Container** CsmAEADEncryptConfig

**Multiplicity** 0..1

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Configuration** 

248 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmAEADEncrypt

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADEncrypt SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

scope: local

**Parameter Name** CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the key used for that encryption

primitive.

**SWS Item** [ECUC\_Csm\_00299]

**Parent Container** CsmAEADEncryptConfig

Driver

scope: local

**SWS Item** [ECUC\_Csm\_00157]

**Parameter Name** CsmAEADEncryptKeyRef

**Parent Container** CsmAEADEncryptConfig

**Type** Reference to CsmKey

249 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration** 

**Value Configuration Class**

**No Included Containers**

**Class**

**SWS Item** [ECUC\_Csm\_00156]

**Parameter Name** CsmAEADEncryptQueueRef

**Description** This parameter refers to the queue used for that encryption

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

primitive.

**Parent Container** CsmAEADEncryptConfig

**Type** Reference to CsmQueue

250 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

251 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-20 CsmAEADDecrypt Layout**

CsmAEADDecryptQueueRef: EcucReferenceDef

CsmAEADDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADDecryptKeyRef: EcucReferenceDef

CsmAEADDecryptCiphertextMaxLength: EcucIntegerParamDef

> CsmAEADDecryptTagLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmAEADDecryptAlgorithmModeCustomRef: EcucReferenceDef

CsmAEADDecryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

min = 1 max = 4294967295

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmAEADDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R23-11

CsmQueue: EcucParamConfContainerDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef

CsmAEADDecryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADDecryptPlaintextMaxLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

CsmAEADDecryptAlgorithmMode

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

See diagram

+literal

+literal

+destination

+literal

+literal

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+destination

+destination

+destination

lowerMultiplicity = 1 upperMultiplicity = \*

See diagram CsmAEADDecryptAlgorithmFamily

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

**Figure 10-21 CsmAEADEncryptAlgorithmFamily Layout**

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

*(from CryptoDrv)*

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CsmAEADDecryptConfig: EcucParamConfContainerDef

CsmAEADDecryptAlgorithmFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

252 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

<span id="page-252-0"></span>**Figure 10-22 CsmAEADEncryptAlgorithmMode Layout**

+literal

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CsmAEADDecryptConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmAEADDecryptAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

10.2.25 **CsmAEADDecrypt**

**Configuration Parameters**

**Included Containers**

DecryptConfig <sup>1</sup>

**Container** 

CsmAEAD-

**SWS Item** [ECUC\_Csm\_00027]

**Name Multiplicity Scope / Dependency**

**Description** Configuration of AEAD decryption primitives

**Container Name** CsmAEADDecrypt

**Parent Container** CsmPrimitives

+parameter

253 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

decryption interface.

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an

254 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Container for configuration of a CSM decryption interface. The container name

serves as a symbolic name for the identifier of an decryption interface.

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_EEA3 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-253-0"></span>10.2.26 **CsmAEADDecryptConfig**

**SWS Item** [ECUC\_Csm\_00080]

**Container** CsmAEADDecrypt

**Configuration Parameters**

**Multiplicity** 1

**Name** CsmAEADDecryptConfig

**SWS Item** [ECUC\_Csm\_00082]

**Parent Container** CsmAEADDecryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmAEADDecryptAlgorithmFamily

**Container** 

**Parent** 

**Range**

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 

**Class**

**Value** false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOMODE\_12ROUNDS --

CRYPTO\_ALGOMODE\_20ROUNDS --

CRYPTO\_ALGOMODE\_8ROUNDS --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GCM --

**Link time** --

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_Csm\_00083]

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00084]

**Parent Container** CsmAEADDecryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmAEADDecryptAlgorithmMode

**Parent Container** CsmAEADDecryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parameter Name** CsmAEADDecryptAlgorithmKeyLength

**Description** Size of the AEAD decryption key in bytes

255 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_POLY1305 --

**Link time** --

**Post-build time** --

Size of the input associated data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** CsmAEADDecryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**SWS Item** [ECUC\_Csm\_00163]

**Range**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00277]

**Parent Container** CsmAEADDecryptConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmAEADDecryptAssociatedDataMaxLength

**Parameter Name** CsmAEADDecryptAlgorithmSecondaryFamily

**Description** Defines the secondary family used for the crypto service

256 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

scope: local

**Parameter Name** CsmAEADDecryptCiphertextMaxLength

**SWS Item** [ECUC\_Csm\_00162]

**Parent Container** CsmAEADDecryptConfig

**Type** EcucIntegerParamDef

scope: local

**Parameter Name** CsmAEADDecryptPlaintextMaxLength

**SWS Item** [ECUC\_Csm\_00165]

**Parent Container** CsmAEADDecryptConfig

**Range** 1 .. 4294967295

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the input ciphertext buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT

**Multiplicity Configuration** 

**Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

257 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Size of the output plaintext buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the input tag buffer in BITS for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation."

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Configuration** 

**Type** EcucIntegerParamDef

scope: local

**SWS Item** [ECUC\_Csm\_00164]

**Parameter Name** CsmAEADDecryptTagLength

**Parent Container** CsmAEADDecryptConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

258 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADDecrypt

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmAEADDecryptAlgorithmFamilyCustomRef

scope: local

**Parameter Name** CsmAEADDecryptAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00301]

**Parent Container** CsmAEADDecryptConfig

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

scope: local

**SWS Item** [ECUC\_Csm\_00300]

**Multiplicity** 0..1

**Parent Container** CsmAEADDecryptConfig

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Configuration** 

259 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmAEADDecrypt

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmAEADDecrypt SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

scope: local

**Parameter Name** CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter refers to the key used for that decryption

primitive.

**SWS Item** [ECUC\_Csm\_00302]

**Parent Container** CsmAEADDecryptConfig

Driver

scope: local

**SWS Item** [ECUC\_Csm\_00086]

**Parameter Name** CsmAEADDecryptKeyRef

**Parent Container** CsmAEADDecryptConfig

**Type** Reference to CsmKey

260 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration** 

**Value Configuration Class**

**No Included Containers**

**Class**

**SWS Item** [ECUC\_Csm\_00081]

**Parameter Name** CsmAEADDecryptQueueRef

**Description** This parameter refers to the queue used for that decryption

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

primitive.

**Parent Container** CsmAEADDecryptConfig

**Type** Reference to CsmQueue

261 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmSignatureGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSignatureGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

262 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-23 CsmSignatureGenerate Layout**

CsmSignatureGenerateAlgorithmMode: EcucEnumerationParamDef

requiresSymbolicNameValue = true

CsmSignatureGenerateDataMaxLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CsmSignatureGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmSignatureGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmSignatureGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmSignatureGenerateAlgorithmModeCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmSignatureGenerateAlgorithmFamily: EcucEnumerationParamDef

See diagram CsmSignatureGenerateAlgorithmFamily

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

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

min = 1 max = 4294967295

+destination

+destination

+parameter

+destination

+literal

+literal

+literal

+literal

+literal

+parameter

+literal

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CsmSignatureGenerateAlgorithmFamily: EcucEnumerationParamDef

10.2.27 **CsmSignatureGenerate**

**Parent Container** CsmPrimitives

**Configuration Parameters**

**SWS Item** [ECUC\_Csm\_00028]

**Container Name** CsmSignatureGenerate

CsmSignatureGenerateConfig: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

<span id="page-262-0"></span>**Figure 10-24 CsmSignatureGenerateAlgorithmFamily Layout**

CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

*(from CryptoDrv)*

*(from CryptoDrv)*

263 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Configurations of SignatureGenerate primitives

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for the

identifier of signature generation interface.

**Description** Container for configuration of a CSM signature generation interface. The container

**Description** Determines the algorithm family used for the crypto service. This

name serves as a symbolic name for the identifier of signature generation interface.

parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_BRAINPOOL --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_ECCNIST --

CRYPTO\_ALGOFAM\_ECDSA --

CRYPTO\_ALGOFAM\_ED25519 --

CRYPTO\_ALGOFAM\_RSA --

CRYPTO\_ALGOFAM\_SM2 --

**Pre-compile time** X All Variants

**Included Containers**

CsmSignature-GenerateConfig <sup>1</sup>

**Container** 

**Parent** 

**Range**

**Post-Build Variant** 

**Value** false

**Container Name Multiplicity Scope / Dependency**

<span id="page-263-0"></span>10.2.28 **CsmSignatureGenerateConfig**

**Name** CsmSignatureGenerateConfig

**SWS Item** [ECUC\_Csm\_00089]

**Parameter Name** CsmSignatureGenerateAlgorithmFamily

**Parent Container** CsmSignatureGenerateConfig

**Type** EcucEnumerationParamDef

**SWS Item** [ECUC\_Csm\_00087]

**Container** CsmSignatureGenerate

**Configuration Parameters**

**Multiplicity** 1

264 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Determines the algorithm mode used for the crypto service

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_RSASSA\_PSS --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X

**Link time** --

**Post-build time** --

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_ v1\_5 --

**Multiplicity** 

**Class**

**Range**

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00183]

**Parent Container** CsmSignatureGenerateConfig

**Multiplicity Configuration** 

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00091]

**Parameter Name** CsmSignatureGenerateAlgorithmMode

**Parent Container** CsmSignatureGenerateConfig

**Type** EcucEnumerationParamDef

265 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

**Parameter Name** CsmSignatureGenerateAlgorithmSecondaryFamily

AUTOSAR CP R23-11

All Variants

All Variants

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Range**

**Type** EcucEnumerationParamDef

266 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Pre-compile time** X All Variants

**Link time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmSignatureGenerateKeyLength

**Description** Size of the signature generate key in bytes

**Parent Container** CsmSignatureGenerateConfig

**SWS Item** [ECUC\_Csm\_00169]

**Type** EcucIntegerParamDef

scope: local

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Post-Build Variant Value** false

**SWS Item** [ECUC\_Csm\_00090]

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Parameter Name** CsmSignatureGenerateDataMaxLength

**Parent Container** CsmSignatureGenerateConfig

267 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** --

**Link time** --

**Post-build time** --

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmSignatureGenerateAlgorithmFamilyCustomRef

**Pre-compile time** X All Variants

**Value Configuration Class**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** CsmSignatureGenerateResultLength

**Parent Container** CsmSignatureGenerateConfig

**SWS Item** [ECUC\_Csm\_00170]

**Type** EcucIntegerParamDef

scope: local

**Parent Container** CsmSignatureGenerateConfig

**SWS Item** [ECUC\_Csm\_00303]

**Multiplicity** 0..1

**Range** 1 .. 4294967295

268 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

dependency: This reference shall only be present if CsmSignatureGenerate

dependency: This reference shall only be present if CsmSignatureGenerate

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmSignatureGenerateAlgorithmSecondaryFamilyCustomRef

scope: local

**Parameter Name** CsmSignatureGenerateAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00304]

**Parent Container** CsmSignatureGenerateConfig

scope: local

**SWS Item** [ECUC\_Csm\_00305]

**Parent Container** CsmSignatureGenerateConfig

Driver

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

269 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmSignatureGenerate SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

270 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+destination

+destination

+destination

+literal

+literal

+literal

+literal

271 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-25 CsmSignatureVerify Layout**

CsmSignatureVerifyAlgorithmFamily: EcucEnumerationParamDef

See diagram CsmSignatureVerifyAlgorithmFamily

CsmSignatureVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmSignatureVerifyAlgorithmFamilyCustomRef: EcucReferenceDef

CsmSignatureVerifyAlgorithmModeCustomRef: EcucReferenceDef

CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmSignatureVerifyAlgorithmMode: EcucEnumerationParamDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmSignatureVerifyDataMaxLength: EcucIntegerParamDef

CsmSignatureVerifyKeyLength: EcucIntegerParamDef

CsmSignatureVerifyCompareLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

CsmSignatureVerifyConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CsmSignatureVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef

+literal

+literal

+literal

<span id="page-271-0"></span>**Figure 10-26 CsmSignatureVerifyAlgorithmFamily Layout**

+literal

+literal

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CsmSignatureVerifyConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CsmSignatureVerifyAlgorithmFamily: EcucEnumerationParamDef

10.2.29 **CsmSignatureVerify**

**Configuration Parameters**

**Included Containers**

**Container** 

CsmSignature-VerifyConfig <sup>1</sup>

**SWS Item** [ECUC\_Csm\_00029]

**Container Name** CsmSignatureVerify

**Name Multiplicity Scope / Dependency**

**Description** Configurations of SignatureVerify primitives

**Parent Container** CsmPrimitives

272 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

signature verification interface.

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for the identifier of

273 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Container for configuration of a CSM signature verification interface. The container

**Description** Determines the algorithm family used for the crypto service. This

name serves as a symbolic name for the identifier of signature verification interface.

parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_BRAINPOOL --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_ECCNIST --

CRYPTO\_ALGOFAM\_ECDSA --

CRYPTO\_ALGOFAM\_ED25519 --

CRYPTO\_ALGOFAM\_RSA --

CRYPTO\_ALGOFAM\_SM2 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-272-0"></span>10.2.30 **CsmSignatureVerifyConfig**

**Name** CsmSignatureVerifyConfig

**SWS Item** [ECUC\_Csm\_00096]

**Parent Container** CsmSignatureVerifyConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmSignatureVerifyAlgorithmFamily

**SWS Item** [ECUC\_Csm\_00094]

**Container** CsmSignatureVerify

**Configuration Parameters**

**Multiplicity** 1

**Container** 

**Parent** 

**Range**

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00172]

**Parent Container** CsmSignatureVerifyConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmSignatureVerifyAlgorithmSecondaryFamily

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Range**

**Range**

**Class**

**SWS Item** [ECUC\_Csm\_00098]

**Parent Container** CsmSignatureVerifyConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmSignatureVerifyAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_RSASSA\_PSS --

**Pre-compile time** X

**Link time** --

**Post-build time** --

**Pre-compile time** X

**Link time** --

**Post-build time** --

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_ v1\_5 --

274 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm family used for the crypto service. This

parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

AUTOSAR CP R23-11

All Variants

All Variants

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Size of the input signature buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00176]

**Parent Container** CsmSignatureVerifyConfig

**Parameter Name** CsmSignatureVerifyCompareLength

**Multiplicity** 

**Class**

**Description**

**Value** false

275 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Configuration** 

**Configuration** 

**Type** EcucIntegerParamDef

scope: local

**Parameter Name** CsmSignatureVerifyDataMaxLength

**SWS Item** [ECUC\_Csm\_00175]

**Parent Container** CsmSignatureVerifyConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Range** 1 .. 4294967295

276 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CsmSignatureVerifyAlgorithmFamilyCustomRef

**SWS Item** [ECUC\_Csm\_00306]

**Parent Container** CsmSignatureVerifyConfig

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmSignatureVerifyKeyLength

**Description** Size of the signature verify key in bytes

**Parent Container** CsmSignatureVerifyConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**SWS Item** [ECUC\_Csm\_00192]

277 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmSignatureVerify

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmSignatureVerify

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

scope: local

scope: local

**SWS Item** [ECUC\_Csm\_00308]

**Parent Container** CsmSignatureVerifyConfig

Driver

**Parameter Name** CsmSignatureVerifyAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef

**SWS Item** [ECUC\_Csm\_00307]

**Parent Container** CsmSignatureVerifyConfig

278 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if CsmSignatureVerify SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**No Included Containers**

279 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmRandomGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmRandomGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmRandomGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

280 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-27 CsmRandomGenerate Layout**

CsmRandomGenerateResultLength: EcucIntegerParamDef

CsmRandomGenerateAlgorithmMode: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmRandomGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+reference

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

See diagram

+destination

+literal

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

CsmRandomgenerateAlgorithmMode.

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

*(from CryptoDrv)*

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

*(from CryptoDrv)*

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

*(from CryptoDrv)*

CsmRandomGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmRandomGenerateAlgorithmMode: EcucEnumerationParamDef

10.2.31 **CsmRandomGenerate**

**SWS Item** [ECUC\_Csm\_00031]

**Container Name** CsmRandomGenerate

**Parent Container** CsmPrimitives

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

281 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Configurations of RandomGenerate primitives

<span id="page-280-0"></span>**Figure 10-28 CsmRandomGenerateAlgorithmMode Layout**

+literal

+literal

+literal

+literal

+literal

+literal

+literal

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of a

random generator configuration.

**Description** Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of a random generator configuration.

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

<span id="page-281-0"></span>10.2.32 **CsmRandomGenerateConfig**

**Name** CsmRandomGenerateConfig

**SWS Item** [ECUC\_Csm\_00105]

**Parameter Name** CsmRandomGenerateAlgorithmFamily

**Parent Container** CsmRandomGenerateConfig

**Type** EcucEnumerationParamDef

**SWS Item** [ECUC\_Csm\_00103]

**Container** CsmRandomGenerate

**Configuration Parameters**

**Multiplicity** 1

**Included Containers**

CsmRandom-GenerateConfig <sup>1</sup>

**Container** 

**Parent** 

**Range**

282 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_EEA3 --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_RNG --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

CRYPTO\_ALGOFAM\_SM3 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00107]

**Parameter Name** CsmRandomGenerateAlgorithmMode

**Parent Container** CsmRandomGenerateConfig

**Multiplicity** 

**Class**

**Value** false

283 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_CTRDRBG --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GMAC --

CRYPTO\_ALGOMODE\_HMAC --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 --

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item** [ECUC\_Csm\_00178]

**Parent Container** CsmRandomGenerateConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmRandomGenerateAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

284 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** --

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

configured as CRYPTO\_USE\_PORT.

**Parameter Name** CsmRandomGenerateAlgorithmFamilyCustomRef

**Scope / Dependency** scope: local

**Parent Container** CsmRandomGenerateConfig

**Parameter Name** CsmRandomGenerateResultLength

scope: local

**Parent Container** CsmRandomGenerateConfig

**SWS Item** [ECUC\_Csm\_00309]

**Multiplicity** 0..1

**SWS Item** [ECUC\_Csm\_00106]

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Description**

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 

**Configuration Class**

**Configuration** 

285 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmRandomGenerate

dependency: This reference shall only be present if CsmRandomGenerate

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmRandomGenerateAlgorithmSecondaryFamilyCustomRef

scope: local

**Parameter Name** CsmRandomGenerateAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00310]

**Parent Container** CsmRandomGenerateConfig

scope: local

**SWS Item** [ECUC\_Csm\_00311]

**Parent Container** CsmRandomGenerateConfig

Driver

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Configuration Class**

**Class**

286 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: This reference shall only be present if CsmRandomGenerate SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

scope: local

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Class**

287 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCustomConfig: EcucParamConfContainerDef

+subContainer

288 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-29 CsmCustom Layout**

CsmCustomAlgorithmFamily: EcucEnumerationParamDef

CsmCustomAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmCustomAlgorithmFamilyCustomRef: EcucReferenceDef

CsmCustomAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmCustomAlgorithmMode: EcucEnumerationParamDef

CsmCustomAlgorithmModeCustomRef: EcucReferenceDef

> CsmCustomInputMaxLength: EcucIntegerParamDef

CsmCustomSecondaryOutputMaxLength: EcucIntegerParamDef

CsmCustomTertiaryInputMaxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+parameter

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R23-11

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

EcucEnumerationLiteralDef

*(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CsmCustomSecondaryInputMaxLength: EcucIntegerParamDef

> CsmCustomOutputMaxLength: EcucIntegerParamDef

CsmCustomTargetKeyMaxLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

upperMultiplicity = 1 CRYPTO\_ALGOMODE\_NOT\_SET:

+literal

+literal

+literal

+literal

+destination

+destination

+destination

+literal

+literal

Container for custom primitive configuration configuration

10.2.33 **CsmCustom**

**Configuration Parameters**

**Included Containers**

Config <sup>1</sup>

<span id="page-288-1"></span>10.2.34 **CsmCustomConfig**

**Parent Container** CsmCustom

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Value** false

**Range**

**SWS Item** [ECUC\_Csm\_00343]

**SWS Item** [ECUC\_Csm\_00344]

**Parent Container** CsmCustomConfig

**Parameter Name** CsmCustomAlgorithmFamily

**Type** EcucEnumerationParamDef

**Container Name** CsmCustomConfig

CsmCustom-

<span id="page-288-0"></span>**SWS Item** [ECUC\_Csm\_00342]

**Container Name Multiplicity Scope / Dependency**

**Description** Container for configuration of a CSM custom crypto primitive.

parameters

**Description** Container for custom primitive configuration configuration parameters

**Description** Determines the algorithm family used for the crypto service. This

parameter defines the most significant part of the algorithm.

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Container Name** CsmCustom

**Parent Container** CsmPrimitives

289 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Determines the algorithm mode used for the crypto service

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00348]

**Parent Container** CsmCustomConfig

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Parameter Name** CsmCustomAlgorithmSecondaryFamily

**SWS Item** [ECUC\_Csm\_00346]

**Parent Container** CsmCustomConfig

**Parameter Name** CsmCustomAlgorithmMode

**Type** EcucEnumerationParamDef

**Class**

**Range**

**Range**

290 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Description** Determines the algorithm mode used for the crypto service

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Value Configuration Class**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00353]

**Parent Container** CsmCustomConfig

**Parameter Name** CsmCustomOutputMaxLength

**Scope / Dependency** scope: local

**Parameter Name** CsmCustomInputMaxLength

**SWS Item** [ECUC\_Csm\_00350]

**Parent Container** CsmCustomConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

291 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

modules use the length parameter for buffer size calculation.

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00351]

**Parent Container** CsmCustomConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parameter Name** CsmCustomSecondaryInputMaxLength

292 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

Size of the result data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmCustomTargetKeyMaxLength

**SWS Item** [ECUC\_Csm\_00355]

**Parent Container** CsmCustomConfig

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Description** Size of the Key in bytes

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**SWS Item** [ECUC\_Csm\_00354]

**Parent Container** CsmCustomConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Multiplicity Configuration Class**

**Parameter Name** CsmCustomSecondaryOutputMaxLength

293 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Size of the input data buffer for the synchronous RTE service interface if this primitive is referenced by a Csm job. It may also be possible that other BSW

modules use the length parameter for buffer size calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

294 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Description** Reference to a customer specific algorithm family custom

**Type** Reference to CryptoPrimitiveAlgorithmFamilyCustom

**Value Configuration Class**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00345]

**Parent Container** CsmCustomConfig

**Parameter Name** CsmCustomAlgorithmFamilyCustomRef

container

**Scope / Dependency** scope: local

**Parameter Name** CsmCustomTertiaryInputMaxLength

**SWS Item** [ECUC\_Csm\_00352]

**Parent Container** CsmCustomConfig

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00347]

**Parent Container** CsmCustomConfig

**Multiplicity** 1

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration** 

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00349]

**Parent Container** CsmCustomConfig

**Class**

**Parameter Name** CsmCustomAlgorithmModeCustomRef

container

**Description** Reference to a customer specific algorithm mode custom

**Type** Reference to CryptoPrimitiveAlgorithmModeCustom

**Parameter Name** CsmCustomAlgorithmSecondaryFamilyCustomRef

Crypto Driver

**Type** Reference to CryptoPrimitiveAlgorithmFamilyCustom

**Class**

295 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Value Configuration Class Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm family container in the

**Link time** --

**Post-build time** --

**Scope / Dependency** scope: local

**No Included Containers**

296 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+destination

+destination

+destination

+literal

+literal

CsmJobKeySetValidAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeySetValidAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

**SWS Item** [ECUC\_Csm\_00196]

**Container Name** CsmJobKeySetValid

**Parent Container** CsmPrimitives

10.2.35 **CsmJobKeySetValid**

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Configurations of KeySetValid primitives

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

> CsmJobKeySetValidAlgorithmMode: EcucEnumerationParamDef

CsmJobKeySetValidAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeySetValidAlgorithmModeCustomRef: EcucReferenceDef

<span id="page-296-0"></span>**Figure 10-30 CsmJobKeySetValid Layout**

297 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeySetValid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetValidConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM key set valid operation. The container name serves as a symbolic name for the identifier of a

**Configuration Parameters**

**Name Multiplicity Scope / Dependency**

<span id="page-297-0"></span>10.2.36 **CsmJobKeySetValidConfig**

**Name** CsmJobKeySetValidConfig

**SWS Item** [ECUC\_Csm\_00328]

**Parent Container** CsmJobKeySetValidConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeySetValidAlgorithmFamily

**SWS Item** [ECUC\_Csm\_00204]

**Container** CsmJobKeySetValid

**Configuration Parameters**

**Multiplicity** 1

key configuration.

**Description** Container for configuration of a CSM key set valid operation. The container name serves as a symbolic name for the identifier of a key configuration.

**Description** Determines the algorithm family used for the crypto service. This

parameter defines the most significant part of the algorithm.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Included Containers**

**Container** 

**Container** 

**Parent** 

**Range**

**Class**

**Multiplicity** 

**Configuration Class**

**Value Configuration** 

CsmJobKeySet-ValidConfig <sup>1</sup>

298 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00340]

**Parent Container** CsmJobKeySetValidConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeySetValidAlgorithmSecondaryFamily

service.

**Description** Determines the secondary algorithm family used for the crypto

**Range**

**Range**

**Class**

**SWS Item** [ECUC\_Csm\_00329]

**Parent Container** CsmJobKeySetValidConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeySetValidAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service.

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

299 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-build time** --

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00330]

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Parent Container** CsmJobKeySetValidConfig

scope: local

scope: local

**Parameter Name** CsmJobKeySetValidAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00331]

**Parent Container** CsmJobKeySetValidConfig

**Parameter Name** CsmJobKeySetValidAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

dependency: This reference shall only be present if CsmJobKeySetValid

dependency: This reference shall only be present if CsmJobKeySetValid

300 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**SWS Item** [ECUC\_Csm\_00332]

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Parent Container** CsmJobKeySetValidConfig

Driver

scope: local

**Parameter Name** CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeySetValid SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

301 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

302 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

EcucEnumerationLiteralDef *(from CryptoDrv)*

> CsmJobKeySetInvalidAlgorithmMode: EcucEnumerationParamDef

CsmJobKeySetInvalidAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeySetInvalidAlgorithmModeCustomRef: EcucReferenceDef

<span id="page-301-0"></span>**Figure 10-31 CsmJobKeySetInvalid Layout**

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+literal

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

**SWS Item** [ECUC\_Csm\_00333]

**Container Name** CsmJobKeySetInvalid

**Parent Container** CsmPrimitives

10.2.37 **CsmJobKeySetInvalid**

**Configuration Parameters**

lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Configurations of KeySetInvalid primitives

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmJobKeySetInvalid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetInvalidConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

CRYPTO\_ALGOFAM\_CUSTOM:

+destination

+destination

+destination

+literal

+literal

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

CsmJobKeySetInvalidAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeySetInvalidAlgorithmSecondaryFamily: EcucEnumerationParamDef

+literal +literal

AUTOSAR CP R23-11

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM key set invalid

**Included Containers**

CsmJobKeySetInvalid-Config <sup>1</sup>

**Configuration Parameters**

**Multiplicity** 1

**Range**

**Class**

**Multiplicity** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00336]

**Parameter Name** CsmJobKeySetInvalidAlgorithmMode

**Container Name Multiplicity Scope / Dependency**

<span id="page-302-0"></span>10.2.38 **CsmJobKeySetInvalidConfig**

**Container Name** CsmJobKeySetInvalidConfig

**SWS Item** [ECUC\_Csm\_00334]

**Parent Container** CsmJobKeySetInvalid

**SWS Item** [ECUC\_Csm\_00335]

**Parent Container** CsmJobKeySetInvalidConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeySetInvalidAlgorithmFamily

operation.

**Description** Container for configuration of a CSM key set invalid operation.

**Description** Determines the algorithm family used for the crypto service. This

parameter defines the most significant part of the algorithm.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

303 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parent Container** CsmJobKeySetInvalidConfig

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00337]

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00341]

**Parent Container** CsmJobKeySetInvalidConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeySetInvalidAlgorithmSecondaryFamily

service.

**Description** Determines the secondary algorithm family used for the crypto

**Range**

**Range**

**Class**

**Description** Determines the algorithm mode used for the crypto service.

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

304 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmJobKeySetInvalidAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

dependency: This reference shall only be present if CsmJobKeySetInvalid

dependency: This reference shall only be present if CsmJobKeySetInvalid

**Parent Container** CsmJobKeySetInvalidConfig

scope: local

**Parameter Name** CsmJobKeySetInvalidAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00339]

**Parent Container** CsmJobKeySetInvalidConfig

scope: local

**SWS Item** [ECUC\_Csm\_00338]

**Parent Container** CsmJobKeySetInvalidConfig

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

305 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeySetInvalid AlgorithmSecondaryFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Driver

scope: local

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

306 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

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

307 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-32 CsmJobRandomSeed Layout**

CsmJobRandomSeedAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobRandomSeedAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobRandomSeedAlgorithmModeCustomRef: EcucReferenceDef

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmJobRandomSeedAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

requiresSymbolicNameValue = true

CsmJobRandomSeed: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeedAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobRandomSeedConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef *(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CsmJobRandomSeedConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobRandomSeedAlgorithmFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

308 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-33 CsmJobRandomSeedAlgorithmFamily Layout**

+literal +literal

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

> CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

> CRYPTO\_ALGOFAM\_SM3: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

CsmJobRandomSeedConfig: EcucParamConfContainerDef

CsmJobRandomSeedAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

> CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

309 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-34 CsmJobRandomSeedAlgorithmSecondaryFamily Layout**

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

Container for configuration of a CSM Ramdom Seed operation. The container name serves as a symbolic name for the identifier of a

10.2.39 **CsmJobRandomSeed**

**Configuration Parameters**

**Included Containers**

**Container** 

CsmJob-RandomSeed-

**Container** 

**Parent** 

**Range**

Config

<span id="page-309-0"></span>**SWS Item** [ECUC\_Csm\_00197]

**Container Name** CsmJobRandomSeed

**Name Multiplicity Scope / Dependency**

<span id="page-309-1"></span>1

**SWS Item** [ECUC\_Csm\_00261]

**Container** CsmJobRandomSeed

**Multiplicity** 1

**Configuration Parameters**

10.2.40 **CsmJobRandomSeedConfig**

**Name** CsmJobRandomSeedConfig

**SWS Item** [ECUC\_Csm\_00206]

**Parent Container** CsmJobRandomSeedConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobRandomSeedAlgorithmFamily

**Description** Configurations of RandomSeed primitives

random seed configuration.

**Description** Container for configuration of a CSM random seed operation. The container name

serves as a symbolic name for the identifier of a random seed configuration.

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

**Parent Container** CsmPrimitives

310 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_DRBG --

CRYPTO\_ALGOFAM\_EEA3 --

CRYPTO\_ALGOFAM\_FIPS186 --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_RNG --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

CRYPTO\_ALGOFAM\_SM3 --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

311 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00210]

**Parent Container** CsmJobRandomSeedConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobRandomSeedAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

**Value Configuration Class**

**Range**

**Range**

**SWS Item** [ECUC\_Csm\_00208]

**Parameter Name** CsmJobRandomSeedAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_CMAC --

CRYPTO\_ALGOMODE\_CTRDRBG --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GMAC --

CRYPTO\_ALGOMODE\_HMAC --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 --

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_3DES --

CRYPTO\_ALGOFAM\_AES --

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

**Pre-compile time** X All Variants

**Parent Container** CsmJobRandomSeedConfig

**Type** EcucEnumerationParamDef

312 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CHACHA --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00312]

**Parent Container** CsmJobRandomSeedConfig

**Parameter Name** CsmJobRandomSeedAlgorithmFamilyCustomRef

**Value Configuration Class**

**Multiplicity** 0..1

313 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

dependency: This parameter shall only be present if CsmJobRandomSeed

dependency: This reference shall only be present if CsmJobRandomSeed

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobRandomSeedAlgorithmSecondaryFamilyCustomRef

scope: local

**Parameter Name** CsmJobRandomSeedAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00313]

**Parent Container** CsmJobRandomSeedConfig

scope: local

**SWS Item** [ECUC\_Csm\_00314]

**Parent Container** CsmJobRandomSeedConfig

Driver

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

314 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Description** Reference to a customer specific algorithm family container in the Crypto

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmJobRandomSeed SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

315 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeyDerive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyDeriveAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyDeriveAlgorithmMode: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyDeriveConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

316 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-35 CsmJobKeyDerive Layout**

CsmJobKeyDeriveAlgorithmFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeyDeriveAlgorithmModeCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+parameter

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

+literal

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_HKDF: EcucEnumerationLiteralDef *(from CryptoDrv)*

CsmJobKeyDeriveConfig: EcucParamConfContainerDef

CsmJobKeyDeriveAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

**SWS Item** [ECUC\_Csm\_00198]

**Container Name** CsmJobKeyDerive

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef *(from CryptoDrv)*

10.2.41 **CsmJobKeyDerive**

317 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-316-0"></span>**Figure 10-36 CsmJobKeyDeriveAlgorithmSecondaryFamily Layout**

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

Container for configuration of a CSM key derive operation. The container name serves as a symbolic name for the identifier of a key

**Parent Container** CsmPrimitives

**Name Multiplicity Scope / Dependency**

<span id="page-317-0"></span>10.2.42 **CsmJobKeyDeriveConfig**

**SWS Item** [ECUC\_Csm\_00213]

**Container** CsmJobKeyDerive

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant** 

**Value** false

**Range**

**Name** CsmJobKeyDeriveConfig

**SWS Item** [ECUC\_Csm\_00215]

**Parent Container** CsmJobKeyDeriveConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeyDeriveAlgorithmFamily

**Configuration Parameters**

**Included Containers**

**Container** 

CsmJobKey-DeriveConfig <sup>1</sup>

**Container** 

**Parent** 

**Description** Configurations of KeyDerive primitives

derive configuration.

**Description** Container for configuration of a CSM key derive operation. The container name

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_HKDF --

CRYPTO\_ALGOFAM\_KDFX963 --

CRYPTO\_ALGOFAM\_PBKDF2 --

serves as a symbolic name for the identifier of a key derive configuration.

318 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CMAC --

CRYPTO\_ALGOMODE\_CTRDRBG --

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_GMAC --

CRYPTO\_ALGOMODE\_HMAC --

CRYPTO\_ALGOMODE\_NOT\_SET --

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 --

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Determines the algorithm mode used for the crypto service

**Value Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00218]

**Parent Container** CsmJobKeyDeriveConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeyDeriveAlgorithmSecondaryFamily

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00216]

**Parent Container** CsmJobKeyDeriveConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeyDeriveAlgorithmMode

**Class**

**Scope /** 

**Range**

319 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 --

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_RIPEMD160 --

CRYPTO\_ALGOFAM\_SHA1 --

CRYPTO\_ALGOFAM\_SHA2\_224 --

CRYPTO\_ALGOFAM\_SHA2\_256 --

CRYPTO\_ALGOFAM\_SHA2\_384 --

CRYPTO\_ALGOFAM\_SHA2\_512 --

CRYPTO\_ALGOFAM\_SHA2\_512\_224 --

CRYPTO\_ALGOFAM\_SHA2\_512\_256 --

CRYPTO\_ALGOFAM\_SHA3\_224 --

CRYPTO\_ALGOFAM\_SHA3\_256 --

CRYPTO\_ALGOFAM\_SHA3\_384 --

CRYPTO\_ALGOFAM\_SHA3\_512 --

CRYPTO\_ALGOFAM\_SHAKE128 --

CRYPTO\_ALGOFAM\_SHAKE256 --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Parameter Name** CsmJobKeyDeriveAlgorithmFamilyCustomRef

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00315]

**Parent Container** CsmJobKeyDeriveConfig

**Value Configuration Class**

320 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Reference to a customer specific algorithm family custom container

**Range**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Multiplicity** 0..1

321 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef

**Scope / Dependency** dependency: This reference shall only be present if CsmJobKeyDerive

scope: local

**Parameter Name** CsmJobKeyDeriveAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00316]

**SWS Item** [ECUC\_Csm\_00317]

**Parent Container** CsmJobKeyDeriveConfig

Driver

**Parent Container** CsmJobKeyDeriveConfig

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

dependency: This reference shall only be present if CsmJobKeyDerive

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyDerive SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

322 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

CsmJobKeyGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyGenerateAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

CsmJobKeyGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

10.2.43 **CsmJobKeyGenerate**

**SWS Item** [ECUC\_Csm\_00199]

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyGenerateConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

323 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-322-0"></span>**Figure 10-37 CsmJobKeyGenerate Layout**

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

*(from CryptoDrv)* CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

*(from CryptoDrv)*

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

Container for configuration of a CSM key generate operation. The container name serves as a symbolic name for the identifier of a

**Container Name** CsmJobKeyGenerate

**Name Multiplicity Scope / Dependency**

<span id="page-323-0"></span>10.2.44 **CsmJobKeyGenerateConfig**

**Name** CsmJobKeyGenerateConfig

**SWS Item** [ECUC\_Csm\_00222]

**Parent Container** CsmJobKeyGenerateConfig

**Type** EcucEnumerationParamDef

**Parameter Name** CsmJobKeyGenerateAlgorithmFamily

**SWS Item** [ECUC\_Csm\_00220]

**Container** CsmJobKeyGenerate

**Configuration Parameters**

**Multiplicity** 1

**Range**

**Description** Configurations of KeyGenerate primitives

key generate configuration.

**Description** Container for configuration of a CSM key generate operation. The container name

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_ECCANSI --

CRYPTO\_ALGOFAM\_ECCNIST --

CRYPTO\_ALGOFAM\_ECCSEC --

serves as a symbolic name for the identifier of a key generate configuration.

**Parent Container** CsmPrimitives

**Configuration Parameters**

**Included Containers**

**Container** 

CsmJobKey-GenerateConfig <sup>1</sup>

**Container** 

**Parent** 

324 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_ECDH --

CRYPTO\_ALGOFAM\_ED25519 --

CRYPTO\_ALGOFAM\_X25519 --

**Link time** --

**Post-build time** --

**Description** Determines the algorithm mode used for the crypto service

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Range**

**Value** false

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00225]

**Parent Container** CsmJobKeyGenerateConfig

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item** [ECUC\_Csm\_00223]

**Parameter Name** CsmJobKeyGenerateAlgorithmMode

**Parent Container** CsmJobKeyGenerateConfig

**Type** EcucEnumerationParamDef

**Default value** CRYPTO\_ALGOMODE\_NOT\_SET

325 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Description** Determines the algorithm family used for the crypto service.

**Parameter Name** CsmJobKeyGenerateAlgorithmSecondaryFamily

**Range** CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_NOT\_SET --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Default value** CRYPTO\_ALGOFAM\_NOT\_SET

**Parameter Name** CsmJobKeyGenerateAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

AlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerate

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00318]

**Parent Container** CsmJobKeyGenerateConfig

scope: local

**Parameter Name** CsmJobKeyGenerateAlgorithmModeCustomRef

**SWS Item** [ECUC\_Csm\_00319]

**Parent Container** CsmJobKeyGenerateConfig

**Value Configuration Class**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Configuration Class**

326 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

AlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerate SecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

dependency: This reference shall only be present if CsmJobKeyGenerate

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyGenerateAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_Csm\_00320]

**Parent Container** CsmJobKeyGenerateConfig

Driver

scope: local

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**No Included Containers**

**Class**

327 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

CsmJobKeyExchangeCalcPubValAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

CsmJobKeyExchangeCalcPubVal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcPubValConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

328 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeyExchangeCalcPubValAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcPubValAlgorithmModeCustomRef: EcucReferenceDef

**Figure 10-38 CsmJobKeyExchangeCalcPubVal Layout**

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)* CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM JobKeyExchangeCalcPub Val. The container name serves as a symbolic name for the

identifier of a key configuration.

**Description** Container for configuration of a CSM JobKeyExchangeCalcPubVal. The container name serves as a symbolic name for the identifier of a key configuration.

10.2.45 **CsmJobKeyExchangeCalcPubVal**

**Container Name** CsmJobKeyExchangeCalcPubVal

**Container Name Multiplicity Scope / Dependency**

<span id="page-328-1"></span>10.2.46 **CsmJobKeyExchangeCalcPubValConfig**

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmFamily

**Parent Container** CsmJobKeyExchangeCalcPubValConfig

**Name** CsmJobKeyExchangeCalcPubValConfig

**Container** CsmJobKeyExchangeCalcPubVal

**SWS Item** [ECUC\_Csm\_00227]

**Type** EcucEnumerationParamDef

1

**SWS Item** [ECUC\_Csm\_00226]

**Configuration Parameters**

**Multiplicity** 1

**Range**

**Description** Configurations of KeyExchangeCalcPubVal primitives

<span id="page-328-0"></span>**SWS Item** [ECUC\_Csm\_00200]

**Parent Container** CsmPrimitives

**Configuration Parameters**

**Included Containers**

CsmJobKey-ExchangeCalcPub-

ValConfig

**Container** 

**Parent** 

329 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_DH --

CRYPTO\_ALGOFAM\_ECDH --

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_RSA --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

**Parent Container** CsmJobKeyExchangeCalcPubValConfig

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_ECCANSI --

CRYPTO\_ALGOFAM\_ECCNIST --

CRYPTO\_ALGOFAM\_ECCSEC --

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Range**

**Range**

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00231]

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00229]

**Type** EcucEnumerationParamDef

330 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

**Parent Container** CsmJobKeyExchangeCalcPubValConfig

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_X25519 --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyExchange CalcPubValAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Parent Container** CsmJobKeyExchangeCalcPubValConfig

scope: local

**Parent Container** CsmJobKeyExchangeCalcPubValConfig

**SWS Item** [ECUC\_Csm\_00322]

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00321]

**Value Configuration Class**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Scope / Dependency**

**Configuration Class**

**Value Configuration** 

**Multiplicity** 0..1

**Multiplicity** 

**Configuration Class**

331 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if CsmJobKeyExchange CalcPubValAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyExchange CalcPubValSecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Parent Container** CsmJobKeyExchangeCalcPubValConfig

Driver

scope: local

CUSTOM.

**SWS Item** [ECUC\_Csm\_00323]

**Value Configuration** 

**Multiplicity** 0..1

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**No Included Containers**

**Class**

**Scope / Dependency**

332 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CsmJobKeyExchangeCalcSecretAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

CsmJobKeyExchangeCalcSecret: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcSecretConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

333 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-39 CsmJobKeyExchangeCalcSecret Layout**

CsmJobKeyExchangeCalcSecretAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmJobKeyExchangeCalcSecretAlgorithmModeCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

AUTOSAR CP R23-11

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

*(from CryptoDrv)* CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)*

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

+literal

+literal

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef *(from CryptoDrv)*

Container for configuration of a CSM JobKeyExchangeCalc Secret. The container name serves as a symbolic name for the identifier of a JobKeyExchangeCalcSecret configuration.

Container for configuration of a CSM JobKeyExchangeCalcSecret. The container name serves as a symbolic name for the identifier of a JobKeyExchangeCalcSecret

10.2.47 **CsmJobKeyExchangeCalcSecret**

**Container Name** CsmJobKeyExchangeCalcSecret

**Container Name Multiplicity Scope / Dependency**

10.2.48 **CsmJobKeyExchangeCalcSecretConfig**

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmFamily

**Parent Container** CsmJobKeyExchangeCalcSecretConfig

**Name** CsmJobKeyExchangeCalcSecretConfig

**Container** CsmJobKeyExchangeCalcSecret

configuration.

**SWS Item** [ECUC\_Csm\_00235]

**Type** EcucEnumerationParamDef

**Description** Configurations of KeyExchangeCalcSecret primitives

<span id="page-333-0"></span>**SWS Item** [ECUC\_Csm\_00201]

**Parent Container** CsmPrimitives

<span id="page-333-1"></span>1

**SWS Item** [ECUC\_Csm\_00234]

**Configuration Parameters**

**Included Containers**

CsmJobKey-ExchangeCalc-SecretConfig

**Container** 

**Description**

**Configuration Parameters**

**Multiplicity** 1

**Range**

**Parent** 

334 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_DH --

**Description** Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_ECDH --

CRYPTO\_ALGOFAM\_RSA --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmMode

**Description** Determines the algorithm mode used for the crypto service

**Parent Container** CsmJobKeyExchangeCalcSecretConfig

**Pre-compile time** X All Variants

CRYPTO\_ALGOMODE\_CUSTOM --

CRYPTO\_ALGOMODE\_NOT\_SET --

**Link time** --

**Post-build time** --

CRYPTO\_ALGOFAM\_CUSTOM --

CRYPTO\_ALGOFAM\_ECCANSI --

CRYPTO\_ALGOFAM\_ECCNIST --

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Range**

**Range**

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00239]

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Multiplicity** 1

**SWS Item** [ECUC\_Csm\_00237]

**Type** EcucEnumerationParamDef

335 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily

**Description** Determines the algorithm family used for the crypto service.

**Parent Container** CsmJobKeyExchangeCalcSecretConfig

CRYPTO\_ALGOFAM\_ECCSEC --

CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_X25519 --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustomRef

**Description** Reference to a customer specific algorithm family custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmModeCustomRef

**Description** Reference to a customer specific algorithm mode custom container

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmModeCustom

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyExchange CalcSecretAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Csm\_00324]

**Parent Container** CsmJobKeyExchangeCalcSecretConfig

scope: local

**Parent Container** CsmJobKeyExchangeCalcSecretConfig

**SWS Item** [ECUC\_Csm\_00325]

**Value Configuration Class**

**Multiplicity** 0..1

**Multiplicity** 

**Class**

**Scope / Dependency**

**Configuration Class**

**Value Configuration** 

**Multiplicity** 0..1

**Multiplicity** 

**Configuration Class**

336 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustomRef

**Description** Reference to a customer specific algorithm family container in the Crypto

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyExchange CalcSecretSecondaryAlgorithmFamily is set to CRYPTO\_ALGOFAM\_

**Type** Symbolic name reference to CryptoPrimitiveAlgorithmFamilyCustom

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**Parent Container** CsmJobKeyExchangeCalcSecretConfig

Driver

scope: local

CUSTOM.

**SWS Item** [ECUC\_Csm\_00326]

**Pre-compile time** X All Variants

dependency: This reference shall only be present if CsmJobKeyExchange CalcSecretAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

**Value Configuration** 

**Multiplicity** 0..1

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**No Included Containers**

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Class**

**Scope / Dependency**

337 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Figure 10-40 CsmCallbacks Layout**

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

AUTOSAR CP R23-11

CsmCallbackFunc: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

10.2.49 **CsmCallbacks**

<span id="page-337-0"></span>**SWS Item** [ECUC\_Csm\_00008]

**Description** Container for callback function configurations

<span id="page-337-1"></span>CsmCallback 0..\* Container for configuration of a callback function

**Description** Container for configuration of a callback function

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Callback function to be called if an asynchronous operation has finished.

The corresponding job has to be configured to be processed

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Csm\_00109]

asynchronously.

**Container Name** CsmCallback

**Parent Container** CsmCallbacks

**Container Name** CsmCallbacks

**Parent Container** Csm

**Configuration Parameters**

10.2.50 **CsmCallback**

**Multiplicity Configuration Class**

**SWS Item** [ECUC\_Csm\_00110]

**Type** EcucFunctionNameDef

**Parameter Name** CsmCallbackFunc

**Parent Container** CsmCallback

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Description**

**Included Containers**

338 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-338-0"></span>**10.3Published Information**

**Multiplicity** 

**Class**

**Value** false

339 of 339 Document ID 402: AUTOSAR\_CP\_SWS\_CryptoServiceManager