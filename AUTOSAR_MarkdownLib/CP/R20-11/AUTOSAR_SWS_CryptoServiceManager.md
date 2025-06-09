New feature: Save and Restore

New feature: KeyGetStatus and

Updated Algorithm Families

Removing inconsistency in

and interfaces to one line

Callback notification modified

Changed Document Status from

Added definition for asymmetric key

Error fixing and consistency

KeySetInvalid

Support of Multicore

parameter names.

Editorial changes

of elliptic curves

Editorial changes

formats

improvements Editorial changes

Final to published

 Client-Server-Interfaces Csm<Service>\_{Config} corrected CS interfaces removal of references to CryptoAbstractionLibrary

Context for running crypto operation

Bringing return values of all services

added functionality and description

1 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Document Change History**

**Document Title** Specification of Crypto Service

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 402

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

 Introduced crypto job concept Introduced key management

Changed return type from

all API functions

 Removed Cry\_XXX functions from the Csm and introduced two new layers in the crypto stack: Crypto Interface (CryIf) and Crypto Driver

Csm\_ReturnType to Std\_Types in

Added detailed description of RTE

Debugging support marked as

Obsolete configuration elements

Error fixing and consistency

Error fixing and consistency

Error fixing and consistency

Error fixing and consistency

Removed chapter(s) on change

concept

(Crypto)

interfaces

obsolete

removed

improvements

improvements Editorial changes

improvements Editorial changes

improvements Editorial changes

documentation

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

compression/decompression added

generation added (Concept 'CSM

 Service state machine changed to cope with terminated users by releasing of locked resources Production errors restructured

Fixed issues with AUTOSAR Port

Complete Configuration parameters

Add support for secure key storage

Complete API specifications

Integration of support for key

 Introduction of new DET error (checking of the null pointer in

transport services

getversion info).

Initial release

 Services for key update added (Concept 'CSM extension') Services for symmetric key

**Document Change History**

Services for

extension')

Interfaces

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Disclaimer**

in writing from the publisher.

4 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-7-0"></span>**1 Introduction and Functional Overview**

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

8 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-8-1"></span>SW Software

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

management functions.

Crypto Driver.

contained in the AUTOSAR glossary [\[13\]](#page-10-1), are listed in this chapter.

AEAD Authenticated Encryption with Associated Data

9 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

'algorithmmode' (e.g. ECB, CBC, etc).

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

The key types are typically pre-configured by the vendor of the

In the Crypto Driver, the key refers a specific key type.

It can also be used to configure the behaviour oft he key

realized in a Crypto Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, etc.), and a

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

Job A Job is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a reference channel. Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Primitive A primitive is an instance of a configured cryptographic algorithm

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

10 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-10-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of RTE Software

[5] Specification of BSW Scheduler AUTOSAR\_SWS\_Scheduler.pdf

[6] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[7] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[8] Specification of Default Error Tracer

AUTOSAR\_SWS\_DefaultErrorTracer.doc.pdf

[9] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[10] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[12] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[14] Requirements on the Crypto Stack

[15] Specification of the Crypto Interface AUTOSAR\_SWS\_CryptoInterface.pdf

AUTOSAR\_SRS\_CryptoStack.pdf

[13] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

[11] Specification of C Implementation Rules AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-10-1"></span>**3.1 Input Documents** 

11 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

[16] Specification of the Crypto Driver AUTOSAR\_SWS\_CryptoDriver.pdf

<span id="page-11-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-1"></span>**3.3 Related specification**

**3.2 Related standards and norms**

[17] General Specification of Basic Software Modules

[18] IEC 7498-1 The Basic Model, IEC Norm, 1994

General), which is also valid for Crypto Service Manager.

required specification for Crypto Service Manager.

Curves and Curve Generation, 2010

<span id="page-11-2"></span>[19] IETF RFC5639 Elliptic Curve Cryptography (ECC) Brainpool Standard

<span id="page-11-3"></span>[20] IETF RFC6637 Elliptic Curve Cryptography (ECC) in OpenPGP, 2012

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and

12 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-12-0"></span>**4 Constraints and Assumptions**

**4.2 Applicability to Car Domains**

**4.3 Security Implications**

Some type definitions of CSM start with the Prefix "CRYPTO\_" which will violate SRS\_BSW\_00305. This will be harmonized in release 4.3.1. Nevertheless due to the

There is no user management in place, which prevents non-authorized access on any of CSM's services. This means, that if any access protection is needed such must be implemented by the application and the served (by CSM) cryptographic

library modules; access protection is not target of the CSM.

<span id="page-12-2"></span>constraint [constr\_1050] part 1 the ports are still consider to be compatible.

<span id="page-12-1"></span>**4.1 Limitations**

<span id="page-12-3"></span>n.a.

13 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-13-0"></span>**5 Dependencies to other Modules**

⌋(SRS\_CryptoStack\_00082)

⌋(SRS\_CryptoStack\_00082)

service.

exchange, etc.

**[SWS\_Csm\_00001]** ⌈The CSM shall be able to access the cryptographic interface (CRYIF), which is implemented according to the cryptographic interface specification.

**[SWS\_Csm\_00506]** ⌈The CSM module shall use the interfaces of the CRYIF with the

The incorporated cryptographic library modules or hardware extensions of the Crypto Driver provide the cryptographic routines, e.g. SHA-1, RSA, AES, Diffie-Hellman key-

underlying Crypto Drivers (CRYPTO) to calculate the result of a cryptographic

14 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

<span id="page-14-0"></span>**6 Requirements Traceability**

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

15 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

16 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

SRS\_CrytptoStack\_00029 - SWS\_Csm\_00959

Initialization functions

SWS\_BSW\_00216 - SWS\_Csm\_01085

shall strictly separate error and status information

provide an interface for the derivation of symmetric keys

SRS\_CrytptoStack\_00028 - SWS\_Csm\_00966, SWS\_Csm\_00967

SRS\_Csm\_00066 - SWS\_Csm\_00691, SWS\_Csm\_01905

configuration

SWS\_Csm\_00934, SWS\_Csm\_00935, SWS\_Csm\_00936, SWS\_Csm\_00943, SWS\_Csm\_00946, SWS\_Csm\_01042, SWS\_Csm\_01074, SWS\_Csm\_01075, SWS\_Csm\_01077, SWS\_Csm\_01078, SWS\_Csm\_01079, SWS\_Csm\_01906, SWS\_Csm\_01910, SWS\_Csm\_01915, SWS\_Csm\_01920, SWS\_Csm\_01921, SWS\_Csm\_01922, SWS\_Csm\_01923, SWS\_Csm\_01924, SWS\_Csm\_01925, SWS\_Csm\_01926, SWS\_Csm\_01927, SWS\_Csm\_01928, SWS\_Csm\_09000, SWS\_Csm\_91023, SWS\_Csm\_91045, SWS\_Csm\_91046, SWS\_Csm\_91051, SWS\_Csm\_91052, SWS\_Csm\_91053, SWS\_Csm\_91054, SWS\_Csm\_91055, SWS\_Csm\_91056, SWS\_Csm\_91057, SWS\_Csm\_91058, SWS\_Csm\_91059, SWS\_Csm\_91060, SWS\_Csm\_91062,

SWS\_Csm\_00934, SWS\_Csm\_01042, SWS\_Csm\_91023, SWS\_Csm\_91062

SWS\_Csm\_91043, SWS\_Csm\_91044

17 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-2"></span><span id="page-17-1"></span>**7.1 Basic Architecture Guidelines**

of the CSM module in the following sections.

over the CRYIF.

statically assigned to this service.

18 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

synchronous execution and what key shall be used for the operation. It should be

**Figure 7-1 AUTOSAR Layered View with CSM**

The starting point for the description of the design of the CSM module is the

[7-1.](#page-17-2) The Service Layer is the highest layer of the Basic Software. Its task is to provide basic services for application and basic software modules, i.e. it offers the most relevant functionalities for application software and basic software modules. CSM is a service that provides cryptography functionality, based on a crypto driver which relies on a software library or on a hardware module. Also, mixed setups with multiple crypto drivers are possible. The CSM accesses the different CryptoDrivers

The CSM, as a service layer, provides the interface for SW-C or BSW for

cryptographic operations. The main task of the CSM is to schedule and prioritize services and to call the crypto interface (CryIf) for further operation. The CryIf schedules the requests to the crypto driver and its crypto driver object that was

The CSM uses a static configuration of primitives (CsmPrimitives) to define a cryptographic operation. Such a primitive is then assigned to a job configuration

(CsmJob) that determines further attributes like priority, asynchronous or

CSM module architecture on the basis of the AUTOSAR layered software

AUTOSAR Layered Software Architecture (see [Figure 7-1\)](#page-17-2). The description of the

architecture shall help to understand the specification of interfaces and functionalities

The architecture of AUTOSAR consists of several layers which can be seen in [Figure](#page-17-2) 

noted that the key is always located in the crypto driver itself and the CSM uses only

cryptographic operation and the key management. This allows to let an application concentrate on the required cryptographic operation like MAC calculation and verification whereas a key manager provides the keys during a configuration setup. The API of the CSM can roughly be divided into two categories: a direct API (mainly for key management) and a job-based API (mainly for cryptographic operations) (see

the Crypto Driver. These functions can only be called synchronously. The CSM will pass the parameter from the application directly to the function call. The job-based API uses a job structure, the Crypto\_JobType, that contains static and dynamic parameters and references to structures to provide all necessary information to the crypto driver to perform that job (see Fig. x+1). Every service that uses a job will use this structure. All necessary parameter for a service will be packed into the elements of the structure by the CSM and will then call the CryIf and this, in turn, will call the

. The direct API has a direct correspondence of the functions in the CryIf and

The separation of the keys and primitives allows to separate the API for the

a reference to it.

configured Crypto Driver.

crypto driver.

Fig. x) <sup>1</sup>

19 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<sup>1</sup> Historically, there are a few functions with direct synchronous API and a job based API, because the

**Figure 7-2 API call tree for CSM, CryIf and Crypto. Divided into job-based API and Direct API**

configuration. The parameters for crypto service info, crypto algorithm family and mode determine the exact cryptographic algorithm that shall be performed in the

A job can run synchronously or asynchronously depending on the static

need for asynchronous execution was recognized afterwards.

**Crypto\_JobInfoType** - jobId: uint32 - jobPriority: uint32

«enumeration» **Crypto\_OperationModeType** CRYPTO\_OPERATIONMODE\_START CRYPTO\_OPERATIONMODE\_UPDATE CRYPTO\_OPERATIONMODE\_FINISH CRYPTO\_OPERATIONMODE\_SINGLECALL

«enumeration» **Crypto\_AlgorithmFamilyType** «enumeration» **Crypto\_AlgorithmModeType**

20 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

]

**class System**

«enumeration» **Crypto\_JobStateType** CRYPTO\_JOBSTATE\_IDLE CRPTO\_JOBSTATE\_ACTIVE

and/or

itself). ⌋()

⌋()

time. ⌋()

jobs.

<span id="page-19-0"></span>**7.2 General Behavior**

AUTOSAR CP R20-11

**Crypto\_JobPrimitiveInputOutputType** - cryIfKeyId: uint32 - inputLength: uint32 - inputPtr: char \*

- mode: Crypto\_OperationModeType - outputLengthPtr: char \* - outputPtr: char \* - secondaryInputLength: uint32 - secondaryInputPtr: char \* - secondaryOutputLengthPtr: char \* - secondaryOutputPtr: char \* - targetCryIfKeyId: uint32 - tertiaryInputLength: uint32 - tertiaryInputPtr: char \* - verifyPtr: char \*

**Crypto\_PrimitiveInfoType** - algorithm: const Crypto\_AlgorithmInfoType

«enumeration» **Crypto\_ServiceInfoType**

**Crypto\_AlgorithmInfoType** - family: Crypto\_AlgorithmFamilyType - keyLength: uint32 - mode: CryptoAlgorithmModeType - secondaryFamily: Crypto\_AlgorithmFamilyType

- resultLength: uint32 - service: const Crypto\_ServiceInfoType

⌋(SRS\_CryptoStack\_00009)

⌋()

⌋()

<span id="page-20-0"></span>⌋()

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

21 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

E\_OK

[successful finish]

22 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

23 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

<span id="page-23-0"></span>⌋()

24 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

25 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

>cryIfKeyId in the job structure of Crypto\_JobType references to the assigned

**[SWS\_Csm\_01093]** ⌈If the CSM issues either the service CRYPTO\_MACGENERATE,

CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT, CRYPTO\_RANDOMGENERATE,

CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY to the Crypto

⌋()

⌋()

respective crypto driver.

the respective crypto driver.

queue in Crypto Driver, too.

The size of the queue is configurable.

encrypt, decrypt, sign or verify data.

**7.2.2.2.2 Queuing**

26 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Note: The CryIf is responsible to transform this ID to the corresponding key ID of the

**[SWS\_Csm\_01094]** ⌈If one of the primitive services CRYPTO\_KEYSETVALID, CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE,

elements of the structure Csm\_JobType->jobPrimitiveInputOutput-

CRYPTO\_KEYEXCHANGECALCSECRET are to be executed, the CSM shall fill in the

>cryIfKeyId and, if applicable, Csm\_JobType->jobPrimitiveInputOutput-

Note: The CryIf is responsible to transform these IDs to the corresponding key IDs of

The CSM may have several queues, where the jobs are lining up depending on their priority, to process multiple cryptographic requests. The path from a CSM queue via the CryIf to a Crypto Driver Object is called a *channel*. Each queue of the CSM is mapped to one channel to access the crypto primitives of the Crypto Driver Object.

To optimize the hardware usage of the Crypto Driver Object, there is optionally a

A Crypto Driver Object represents an instance of an independent crypto "device" (hardware or software, e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where users are able to

CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL or

>targetCryIfKeyId with the corresponding CryIf key ID.

27 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 7-4 AUTOSAR Layered View with channels**

<span id="page-26-0"></span>[Figure 7-4](#page-26-0) illustrates an AUTOSAR Layered View with channels. In this example, there is a HSM with two Crypto Driver Objects (HW-AES and HW-RSA), each of them has an own channel. Each channel is connected to a CSM queue and a Crypto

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

28 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

29 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

30 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

Init Vector CRYPTO\_KE\_CIPHER\_IV 5

Proof (SHE) CRYPTO\_KE\_CIPHER\_PROOF 6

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

31 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**[SWS\_Csm\_00952]** ⌈Vendor specific keyElementIds should start 1000 to avoid

AUTOSAR CP R20-11

.

Note:

32 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_KEY, EccKey,

Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_CURVETYPE,

**[SWS\_Csm\_91013]** ⌈The input and/or output data of a job can be re-directed to a key element. Which input and output value to which key and its key element is redirected shall be statically configured at compile time and shall not be changed at

The key elements CRYPTO\_KE\_[…]\_ALGORITHM are used to configure the behavior

**[SWS\_Csm\_01092]** ⌈If a cryptographic primitive uses elliptic curve algorithm but the concrete curve parameter cannot sufficiently specified by its algorithm families and its algorithm mode, an additional key element of type CRYPTO\_KE\_xxxxx\_CURVETYPE shall be used to provide the required information. This information is set at runtime through the key element interface. The data of the key element shall be set with its

Example: Definition for an ECC Brainpool 160 P1 key used for signature generation.

of the key management functions, because they are independent of jobs and

therefore can not be configured like a primitive.

object identifier follows the format defined in [\[19\]](#page-11-2) and [\[20\].](#page-11-3)

P2CONST(uint8, AUTOMATIC, MSN\_CONST) EccKey =

algorithm(3) signatureAlgorithm(3) ecSign(2) ecStdCurvesAndGeneration(8) ellipticCurve(1)}

P2CONST(uint8, AUTOMATIC, MSN\_CONST) EccType =

7.2.2.4 **Redirection of Input and/or Output of Crypto Jobs**

; //OID definition of ECC Brainpool 160 P1

// {iso(1) identified-organization(3) teletrust(36)

⌋(SRS\_CryptoStack\_00008)

{ 0x12, 0x23, 0x34, ... } ; // The required key value.

// According to RFC5639:

{ 1, 3, 36, 3, 3, 2, 8, 1, 1 }

EccType, sizeof(EccType) ); Csm\_KeySetValid(MyEccKeyId);

brainpoolP160r1(1)

sizeof(EccKey) );

runtime.

⌋()

**[SWS\_Csm\_91014]** ⌈If an input or output value of a job is re-directed to a key element (CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing) and the corresponding input or output length value is not set to 0, the job shall not be

**[SWS\_Csm\_91015]** ⌈If input or output redirection is not used for a job element (no

jobRedirectionInfoRef shall be set to NULL\_PTR. If redirection is used element

**[SWS\_Csm\_91016]** ⌈The structure Crypto\_JobRedirectionInfoType contains

redirectionConfig is provided that indicates which input and/or output value is

The value of redirectionConfig is a bit coded value that is used to indicate, which of the input and output buffers are redirected. If the least significant bit (Bit #0 or 0x01) of redirectionConfig is set the primary input key and its element is redirected and the value of inputKeyId and inputKeyElementId must indicate the element that is used for input buffer instead of the inputPtr and its length. If Bit #1 is set, the secondaryInputBuffer is redirected to the secondary input key is set and the key and key elements must be set, and Bit #2 is used for the tertiary input

If Bit #4 is set the outputPtr is redirected to the output key element of the output key. Bit #5 indicates the redirection of the secondary output buffer to the secondary key and its key element. If a bit is set to 0 the input or output shall not be redirected

Example: A value of redirectionConfig of "00110001" indicates that the input should be gathered from the inputKeyElement of inputKeyId and that the

outputKeyElement of outputKeyId and secondaryOutputKeyElement of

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

33 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

The job context interface allows to save or restore the context data of the workspace for a specific crypto service from the crypto driver. This allows to store all dynamically created data within a crypto driver so that it can later be restored to continue this

Key element data are not affected. This means, that key elements are not part of the

context data and must be set or read by the key element interface separately if

**[SWS\_Csm\_91069]** ⌈ In addition to the standard error detection described in chapter 7.4, on a call to Csm\_SaveContextJob() or Csm\_RestoreContextJob() the CSM shall check if the related job is currently active. If so, the operation shall continue as specified. Otherwise (the job is in IDLE state), the function shall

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

API request called with invalid parameter (Nullpointer) CSM\_E\_PARAM\_

job to the driver and is waiting for a response. In this case, the function shall

**[SWS\_Csm\_91070]** ⌈ On a call to Csm\_SaveContextJob() or

**[SWS\_Csm\_91071]** ⌈ On a call to Csm\_RestoreContextJob() or

CsmPrimitive CsmHash, CsmEncrypt, CsmEncryptAEAD,

immediately return with E\_NOT\_OK.

immediately return with E\_NOT\_OK.

**7.3 Error Classification**

may occur in BSW modules.

7.3.1 **Development Errors**

**[SWS\_Csm\_91004]**⌈

<span id="page-33-1"></span>the respective subsections below.

⌋()

⌋()

<span id="page-33-0"></span>true. ⌋()

34 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

AUTOSAR CP R20-11

*value*

POINTER 0x01

MODE 0x08

API request called with invalid processing mode CSM\_E\_PROCESSING\_

type of the job CSM\_E\_SERVICE\_TYPE 0x09

*Type of error Related error code Error value*

Queue overrun CSM\_E\_QUEUE\_FULL 0x01

Mismatch between the called API request and the service

<span id="page-34-0"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-34-1"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-34-2"></span>There are no transient faults.

7.3.4 **Production Errors**

**7.4 Error Detection**

⌋()

⌋()

CsmDevErrorDetect is true.

when CsmDevErrorDetect is true.

<span id="page-34-3"></span>There are no production errors.

7.3.5 **Extended Production Errors**

<span id="page-34-4"></span>There are no extended production errors.

7.3.3 **Transient Faults**

7.3.2 **Runtime Errors**

**[SWS\_Csm\_01089]**⌈

35 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91011]** ⌈If a CSM API with a ID handle in its interface is called and the

corresponding input or output data are not re-directed to a key element, the operation shall not be performed and CSM\_E\_PARAM\_POINTER shall be reported to the DET

**[SWS\_Csm\_91008]** ⌈ While the CSM is not initialized and any function of the CSM API is called, except of CSM\_Init() and Csm\_GetVersionInfo(), the operation shall not be performed and CSM\_E\_UNINIT shall be reported to the DET when

**[SWS\_Csm\_91009]** ⌈If a pointer to null is passed to an API function and the

ID handle is out of range, the operation shall not be performed and

CSM\_E\_PARAM\_HANDLE shall be reported to the DET when CsmDevErrorDetect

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

<span id="page-35-0"></span>Note: The indication of a queue overrun is logged as runtime error.

is true. ⌋()

⌋(SRS\_CryptoStack\_00087)

⌋(SRS\_CryptoStack\_00087)

of its <sevice> APIs in different partitions.

is referenced via CsmJobMainFunctionRef.

**7.5 Multicore**

⌋()

⌋()

Note:

36 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-36-0"></span>**8 API Specification**

<span id="page-36-1"></span>**8.1 Imported types**

**8.2 Type Definitions**

**[SWS\_Csm\_91043]**⌈

*Range*

*Description* --

*Available* 

<span id="page-36-3"></span>8.2.1 **Extension to Std\_ReturnType**

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

*via* Crypto\_GeneralTypes.h

<span id="page-36-4"></span>⌋(SRS\_CryptoStack\_00095)

8.2.2 **Csm\_ConfigType**

*Name* Csm\_ConfigType

**[SWS\_Csm\_01085]**⌈

shall be imported.

<span id="page-36-2"></span>⌋()

37 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

*Comment* The content of the configuration data structure is implementation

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

SHA3\_384 0x0a SHA3-384 hash

SHA3\_512 0x0b SHA3-512 hash

*Kind* Structure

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

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

*Type* --

8.2.3 **Crypto\_AlgorithmFamilyType**

*Name* Crypto\_AlgorithmFamilyType

*Elements*

*Available* 

*Range*

*via* Csm.h

<span id="page-37-0"></span>⌋(SWS\_BSW\_00216)

**[SWS\_Csm\_01047]**⌈

*Kind* Enumeration

38 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

PADDING\_PKCS7 0x22 Cipher padding according to PKCS.7

FIPS186 0x21 Random number generator according to FIPS 186.

NIST SP800-90A

ECCSEC 0x1f Elliptic curve according to SECG

39 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Cipher padding mode. Fill/verify data with 0, but first bit after the data is 1. Eg. "DATA" &

0x80 & 0x00...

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

<span id="page-39-0"></span>⌋()

PADDING\_ONEWITHZEROS 0x23

40 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_SET 0x00 Algorithm key is not set

CRYPTO\_ALGOMODE\_ECB 0x01 Blockmode: Electronic Code Book

CRYPTO\_ALGOMODE\_CBC 0x02 Blockmode: Cipher Block Chaining

CRYPTO\_ALGOMODE\_CFB 0x03 Blockmode: Cipher Feedback Mode

Ciphertext Stealing

PKCS#1 v1.5 padding

Random Bit Generator

Padding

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

CRYPTO\_ALGOMODE\_HMAC 0x0f Hashed-based MAC

CRYPTO\_ALGOMODE\_CMAC 0x10 Cipher-based MAC

CRYPTO\_ALGOMODE\_GMAC 0x11 Galois MAC

SIPHASH\_2\_4 0x13 Siphash-2-4

SIPHASH\_4\_8 0x14 Siphash-4-8

CRYPTO\_ALGOMODE\_PXXXR1 0x15 ANSI R1 Curve

CRYPTO\_ALGOMODE\_CUSTOM 0xff Custom algorithm mode

PKCS1\_v1\_5 0x09 RSA encryption/decryption with

CRYPTO\_ALGOMODE\_CTR 0x05 Blockmode: Counter Modex

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSASSA\_

CRYPTO\_ALGOMODE\_RSASSA\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

*Description* Enumeration of the algorithm mode

8.2.5 **Crypto\_InputOutputRedirectionConfigType**

*Name* Crypto\_InputOutputRedirectionConfigType

*via* Crypto\_GeneralTypes.h

*Available* 

**[SWS\_Csm\_91024]**⌈

<span id="page-40-0"></span>⌋()

41 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

cryptoKeyId

*Type* uint32

**[SWS\_Csm\_01013]**⌈

*Range*

*Available* 

*Elements*

<span id="page-41-0"></span>⌋()

42 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Structure containing input and output information depending on the job

*Comment* Pointer to a structure containing further information which depends on

*Comment* Identifier of the Crypto Driver key. The identifier shall be written by the

*Comment* Pointer to a structure containing further information on the usage of keys

*Comment* Target identifier of the Crypto Driver key. The identifier shall be written by

*Comment* Specifies the importance of the job (the higher, the more important).

JOBSTATE\_IDLE 0x00 Job is in the state "idle". This state is reached after Csm\_

Init() or when the "Finish" state is finished.

when the "update" or "start" operation finishes.

Job is in the state "active". There was already some input or there are intermediate results. This state is reached,

*Description* Structure which contains further information, which depends on the job and the crypto

Crypto Interface.

*Type* Crypto\_JobRedirectionInfoType\*

the Crypto Interface.

0x01

as input and output for jobs.

jobRedirectionInfoRef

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

8.2.8 **Crypto\_JobPrimitiveInputOutputType**

**[SWS\_Csm\_01028]**⌈

*Kind* Enumeration

*Available* 

*Range*

*Available* 

**[SWS\_Csm\_01009]**⌈

<span id="page-42-1"></span>⌋()

<span id="page-42-0"></span>⌋()

43 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Name* Crypto\_JobPrimitiveInputOutputType

*Type* const uint8\*

*Comment* Pointer to the input data.

*Comment* Contains the input length in bytes.

requested service.

*Comment* Contains the tertiary input length in bytes.

*Comment* Pointer to the output data.

bytes.

secondaryOutputLengthPtr

*Comment* Pointer to the secondary input data (for MacVerify, SignatureVerify).

*Comment* Contains the secondary input length in bits or bytes, depending on the

*Comment* Pointer to the tertiary input data (for MacVerify, SignatureVerify).

*Comment* Holds a pointer to a memory location containing the output length in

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

44 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Pointer to the secondary output data.

*Comment* Holds a pointer to a memory location containing the secondary output

*Comment* Output pointer to a memory location holding a Crypto\_VerifyResultType

*Comment* Indicator of the mode(s)/operation(s) to be performed

*Comment* Holds the CryIf key id for key operation services.

*Comment* Holds the target CryIf key id for key operation services.

*Description* Structure which contains input and output information depending on the job and the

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

<span id="page-44-0"></span>⌋()

*Type* uint32

length in bytes.

*Type* Crypto\_VerifyResultType\*

*Type* Crypto\_OperationModeType

45 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

configured service is finished.

*Type* const Crypto\_PrimitiveInfoType\*

primitives

*Comment* Internal identifier of the callback function, to be called by Csm, if the

*Comment* Pointer to a structure containing further configuration of the crypto

cryIfKeyId

*Type* uint32

processingType

primitive.

*via* Crypto\_GeneralTypes.h

<span id="page-45-0"></span>⌋(SRS\_CryptoStack\_00008)

*Kind* Enumeration

**[SWS\_Csm\_01031]**⌈

8.2.10 **Crypto\_ServiceInfoType**

*Name* Crypto\_ServiceInfoType

CRYPTO\_

CRYPTO\_

*Available* 

*Range*

*Comment* Identifier of the CryIf key.

*Type* Crypto\_ProcessingType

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

KEYEXCHANGECALCSECRET 0x10 KeyExchangeCalcSecret

Service

Service

CRYPTO\_SIGNATUREGENERATE 0x07 SignatureGenerate Service

46 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_KEYSETVALID 0x13 KeySetValid Service

CRYPTO\_KEYSETINVALID 0x14 KeySetInvalid Service

Bit structure which indicates which buffer shall be redirected to a key element. Values from Crypto\_InputOutputRedirectionConfigType can be

used and combined with unary OR operation.

*Comment* Identifier of the key element which shall be used as input

*Comment* Identifier of the key which shall be used as secondary input

*Comment* Identifier of the key element which shall be used as secondary input

*Comment* Identifier of the key which shall be used as input

*Description* Enumeration of the kind of the service.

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

tertiaryInputKeyElementId

*Comment*

inputKeyId

*Available* 

*Elements*

**[SWS\_Csm\_91026]**⌈

*Kind* Structure

<span id="page-46-0"></span>⌋()

47 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Identifier of the key which shall be used as tertiary input

*Comment* Identifier of the key element which shall be used as tertiary input

*Comment* Identifier of the key which shall be used as output

*Comment* Identifier of the key element which shall be used as output

*Comment* Identifier of the key which shall be used as secondary output

*Comment* Identifier of the key element which shall be used as secondary output

Structure which holds the identifiers of the keys and key elements which shall be used as input and output for a job and a bit structure which indicates which buffers shall be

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

keyLength

family

**[SWS\_Csm\_01008]**⌈

*Kind* Structure

*Description*

*Available* 

*Elements*

<span id="page-47-0"></span>⌋()

outputKeyId

48 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* Crypto\_AlgorithmFamilyType

*Type* Crypto\_AlgorithmFamilyType

*Comment* The secondary family of the algorithm

*Comment* The family of the algorithm

*Type* uint32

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

<span id="page-48-1"></span>⌋(SRS\_CryptoStack\_00100, SRS\_CryptoStack\_00101)

**[SWS\_Csm\_01049]**⌈

*Available* 

*Range*

<span id="page-48-0"></span>⌋()

*Comment* The key length in bits to be used with that algorithm

*Comment* The operation mode to be used with that algorithm

CRYPTO\_PROCESSING\_ASYNC 0x00 Asynchronous job processing

CRYPTO\_PROCESSING\_SYNC 0x01 Synchronous job processing

*Description* Structure which determines the exact algorithm. Note, not every algorithm needs to specify all fields. AUTOSAR shall only allow valid combinations.

*Type* Crypto\_AlgorithmModeType

49 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the information of the used algorithm

*Comment* Contains the enum of the used service, e.g. Encrypt

*Type* const Crypto\_ServiceInfoType

*Type* const Crypto\_AlgorithmInfoType

*Description* Structure which contains basic information about the crypto primitive.

*Available via* Crypto\_GeneralTypes.h

8.2.15 **Csm\_ConfigIdType** 

*Name* Csm\_ConfigIdType

**[SWS\_Csm\_00691]**⌈

*Kind* Type

*from* uint16

*via* Csm.h

<span id="page-49-1"></span>⌋(SRS\_Csm\_00066)

**8.3 Function Definitions**

8.3.1 **General Interface**

8.3.1.1 **Csm\_Init**

*Syntax*

*Service ID* 

*Parameters* 

**[SWS\_Csm\_00646]**⌈

*[hex]* 0x00

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* Csm\_Init

)

reentrant call see **SWS\_Csm\_00017**.

void Csm\_Init (

const Csm\_ConfigType\* configPtr

*(in)* configPtr Pointer to a selected configuration structure

*Derived* 

*Description*

*Available* 

<span id="page-49-2"></span>⌋()

<span id="page-49-0"></span>⌋()

50 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Range* 0..65535 -- --

**[SWS\_Csm\_00478]** ⌈All functions need not to be reentrant. For behavior in case of a

Identification of a CSM service configuration via a numeric identifier, that is unique within a service. The name of a CSM service configuration, i.e. the name of the container Csm\_<Service>Config, shall serve as a symbolic name for this parameter

Initializes the CSM module. In configurations, in which Csm is assigned to more than one partition (i.e. Csm\_MainFunctions are mapped to partitions), Csm may

**[SWS\_Csm\_00186]** ⌈The Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set

**[SWS\_Csm\_00659]** ⌈If the initialization of the CSM module fails, the CSM shall report CSM\_E\_INIT\_FAILED to the DET when CsmDevErrorDetect is true.

Std\_VersionInfoType\* versioninfo

void Csm\_GetVersionInfo (

*Description* Returns the version information of this module.

provide one init function per partition.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

*Parameters* 

*Parameters* 

*Description*

pointer value.

*(inout)* None

*(out)* None

*Return value* None

*Available via* Csm.h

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

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

null pointer value.

⌋()

*Syntax*

51 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-51-0"></span>8.3.2 **Hash Interface**

8.3.2.1 **Csm\_Hash**

**[SWS\_Csm\_00980]**⌈

*Name* Csm\_Hash

)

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

*Available via* Csm.h

*(in)*

*[hex]* 0x5d

*Reentrancy* Reentrant

52 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

A cryptographic hash function is a deterministic procedure that takes an arbitrary block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main

hash or to find two different messages with the same hash.

Std\_ReturnType Csm\_Hash (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

*Sync/Async* Synchronous or Async, depending on the job configuration

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the hash shall be computed.

Holds a pointer to the memory location in which the output length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be stored. If the provided length information is smaller than the total length of the hash result, the resultPtr

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to be hashed.

will contain the truncated hash result.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Uses the given data to perform the hash calculation and stores the hash.

*(out)* resultPtr Contains the pointer to the data where the hash value shall be stored.

Crypto\_OperationModeType mode,

uint32 jobId,

properties of hash functions are that it is infeasible to find a message that has a given

<span id="page-52-0"></span>⌋(SRS\_CryptoStack\_00024)

8.3.3.1 **Csm\_MacGenerate**

*Name* Csm\_MacGenerate

)

data

mac Length Ptr

Std\_- Return-Type

**[SWS\_Csm\_00982]**⌈

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess the secret key) to detect any changes to the message

Std\_ReturnType Csm\_MacGenerate (

*Sync/Async* Synchronous or Async, depending on the job configuration

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the MAC shall be computed.

Holds a pointer to the memory location in which the output length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by macPtr. When the request has finished, the actual

length of the returned MAC shall be stored. If the provided length information is smaller than the total length of the MAC result, the macPtr

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to be hashed.

will contain the truncated MAC result.

*(out)* macPtr Contains the pointer to the data where the MAC shall be stored.

E\_OK: Request successful E\_NOT\_OK: Request failed

const uint8\* dataPtr, uint32 dataLength, uint8\* macPtr,

uint32\* macLengthPtr

Crypto\_OperationModeType mode,

uint32 jobId,

8.3.3 **MAC interface**

content.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(in)*

*[hex]* 0x60

*Reentrancy* Reentrant

53 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

*Description* Uses the given data to perform a MAC generation and stores the MAC in the memory

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

"invalid"

the wrong size

location pointed to by the MAC pointer.

*Available via* Csm.h

⌋(SRS\_CryptoStack\_00022)

*Service Name* Csm\_MacVerify

)

8.3.3.2 **Csm\_MacVerify**

**[SWS\_Csm\_01050]**⌈

*Service ID [hex]* 0x61

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

Type

*Reentrancy* Reentrant

*Syntax*

source key element

Std\_ReturnType Csm\_MacVerify (

const uint8\* dataPtr, uint32 dataLength, const uint8\* macPtr, const uint32 macLength,

*Sync/Async* Synchronous or Async, depending on the job configuration

verified.

Crypto\_OperationModeType mode,

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

dataPtr Holds a pointer to the data for which the MAC shall be verified.

dataLength Contains the number of data bytes for which the MAC shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

mode Indicates which operation mode(s) to perfom.

macPtr Holds a pointer to the MAC to be verified.

macLength Contains the MAC length in BITS to be verified.

*(out)* verifyPtr Holds a pointer to the memory location, which will hold the result of the MAC verification.

> E\_OK: Request successful E\_NOT\_OK: Request failed

uint32 jobId,

54 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

is "invalid"

*Available via* Csm.h

8.3.4 **Cipher Interface**

8.3.4.1 **Csm\_Encrypt**

**[SWS\_Csm\_00984]**⌈

*Name* Csm\_Encrypt

)

data

result LengthPtr

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*(in)*

*[hex]* 0x5e

*Reentrancy* Reentrant

and decompression, respectively.

<span id="page-54-0"></span>⌋()

element has the wrong size

uninitialized source key element

*Description* Verifies the given MAC by comparing if the MAC is generated with the given data.

The cipher interfaces can be used for symmetrical and asymmentrical encryption or decryption. Furthermore, it is also possible to use these interfaces for compression

Std\_ReturnType Csm\_Encrypt (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

*Sync/Async* Synchronous or Async, depending on the job configuration

Crypto\_OperationModeType mode,

uint32 jobId,

55 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Holds a pointer to the memory location in which the output length information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to encrypt.

stored.

dataPtr Contains the pointer to the data to be encrypted.

*(out)* resultPtr Contains the pointer to the data where the encrypted data shall be

*Description* Encrypts the given data and store the ciphertext in the memory location pointed by

In the case of block ciphers, it shall be possible to pass a dataLength which is not

a multiple of the corresponding block size. The underlying Crypto Driver is

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

E\_OK: Request successful E\_NOT\_OK: Request failed

stored.

"invalid"

⌋(SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

Std\_ReturnType Csm\_Decrypt (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

*Sync/Async* Synchronous or Async, depending on the job configuration

Crypto\_OperationModeType mode,

uint32 jobId,

the wrong size

source key element

*Parameters* 

*Return value*

*Available via* Csm.h

8.3.4.2 **Csm\_Decrypt**

**[SWS\_Csm\_00989]**⌈

*Name* Csm\_Decrypt

)

data

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x5f

*Reentrancy* Reentrant

Std\_- Return-Type

the result pointer.

responsible for handling these input data.

56 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to decrypt.

dataPtr Contains the pointer to the data to be decrypted.

Holds a pointer to the memory location in which the output length information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

*(out)* resultPtr Contains the pointer to the memory location where the decrypted data

*Description* Decrypts the given encrypted data and store the decrypted plaintext in the memory

8.3.5 **Authenticated Encryption with Associated Data (AEAD) Interface**

Std\_ReturnType Csm\_AEADEncrypt (

Crypto\_OperationModeType mode, const uint8\* plaintextPtr, uint32 plaintextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

uint32\* ciphertextLengthPtr,

*Sync/Async* Synchronous or Async, depending on the job configuration

uint8\* ciphertextPtr,

uint32\* tagLengthPtr

AEAD (also known as Authenticated Encryption) is a block cipher mode of operation

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

8.3.5.1 **Csm\_AEADEncrypt**

*Name* Csm\_AEADEncrypt

)

**[SWS\_Csm\_01023]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x62

result LengthPtr

Std\_- Return-Type

stored.

"invalid"

the wrong size

location pointed by the result pointer.

<span id="page-56-0"></span>⌋(SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

which also allows integrity checks (e.g. AES-GCM).

uint32 jobId,

uint8\* tagPtr,

source key element

shall be stored.

E\_OK: Request successful E\_NOT\_OK: Request failed

57 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to encrypt.

DataPtr Contains the pointer to the associated data.

returned value shall be stored.

value shall be stored.

E\_OK: Request successful E\_NOT\_OK: Request failed

stored.

"invalid"

has the wrong size

source key element

DataLength Contains the number of bytes of the associated data.

Holds a pointer to the memory location in which the output length in bytes of the ciphertext is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the

Holds a pointer to the memory location in which the output length in bytes of the Tag is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the returned

ciphertextPtr Contains the pointer to the data where the encrypted data shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

Uses the given input data to perform a AEAD encryption and stores the ciphertext and the MAC in the memory locations pointed by the ciphertext pointer and Tag

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

tagPtr Contains the pointer to the data where the Tag shall be stored.

plaintextPtr Contains the pointer to the data to be encrypted.

*Reentrancy* Reentrant

plaintext

associated

associated

ciphertext LengthPtr

tagLengthPtr

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*Available via* Csm.h

**[SWS\_Csm\_01026]**⌈

*Service* 

8.3.5.2 **Csm\_AEADDecrypt**

*Name* Csm\_AEADDecrypt

*Return value* Std\_Return-

Type

pointer.

*(out)*

*(in)*

58 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

59 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value* Std\_Return-

Type

*(out)*

*(in)*

*[hex]* 0x63

*Reentrancy* Reentrant

)

ciphertext

associated

associated

plaintext LengthPtr

Std\_ReturnType Csm\_AEADDecrypt (

Crypto\_OperationModeType mode, const uint8\* ciphertextPtr, uint32 ciphertextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to decrypt.

DataPtr Contains the pointer to the associated data.

tagPtr Contains the pointer to the Tag to be verified.

value shall be stored.

stored.

"invalid"

has the wrong size

source key element

DataLength Contains the length in bytes of the associated data.

tagLength Contains the length in bytes of the Tag to be verified.

verifyPtr Contains the pointer to the result of the verification.

E\_OK: Request successful E\_NOT\_OK: Request failed

Holds a pointer to the memory location in which the output length in

bytes of the paintext is stored. On calling this function, this parameter shall contain the size of the buffer provided by plaintext Ptr. When the request has finished, the actual length of the returned

plaintextPtr Contains the pointer to the data where the decrypted data shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

ciphertextPtr Contains the pointer to the data to be decrypted.

uint32\* plaintextLengthPtr,

*Sync/Async* Synchronous or Async, depending on the job configuration

uint32 jobId,

const uint8\* tagPtr, uint32 tagLength, uint8\* plaintextPtr,

*Description* Uses the given data to perform an AEAD encryption and stores the ciphertext and

A digital signature is a type of asymmetric cryptography. Digital signatures are

Std\_ReturnType Csm\_SignatureGenerate (

Crypto\_OperationModeType mode,

uint32\* signatureLengthPtr

*Sync/Async* Synchronous or Async, depending on the job configuration

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with

equivalent to traditional handwritten signatures in many respects.

*Available via* Csm.h

8.3.6 **Signature Interface**

8.3.6.1 **Csm\_SignatureGenerate**

*Name* Csm\_SignatureGenerate

)

signature LengthPtr

signature

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength, uint8\* signaturePtr,

a valid signature.

**[SWS\_Csm\_00992]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x76

*Reentrancy* Reentrant

<span id="page-59-0"></span>⌋()

the MAC in the memory locations pointed by the ciphertext pointer and Tag pointer.

60 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Ptr Contains the pointer to the data where the signature shall be stored.

jobId Holds the identifier of the job using the CSM service.

Holds a pointer to the memory location in which the output length in bytes of the signature is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

mode Indicates which operation mode(s) to perform.

dataPtr Contains the pointer to the data to be signed.

dataLength Contains the number of bytes to sign.

stored.

61 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*(out)* verifyPtr Holds a pointer to the memory location, which will hold the result of the signature verification.

*Return value*

*Available via* Csm.h

**[SWS\_Csm\_00996]**⌈

*Service ID [hex]* 0x64

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*Reentrancy* Reentrant

*Syntax*

⌋(SRS\_CryptoStack\_00023)

8.3.6.2 **Csm\_SignatureVerify**

*Service Name* Csm\_SignatureVerify

)

signature

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength,

Std\_- Return-Type

E\_OK: Request successful E\_NOT\_OK: Request failed

"invalid"

has the wrong size

source key element

the memory location pointed by the result pointer.

Std\_ReturnType Csm\_SignatureVerify (

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

dataPtr Contains the pointer to the data to be verified.

signaturePtr Holds a pointer to the signature to be verified.

dataLength Contains the number of data bytes.

Length Contains the signature length in bytes.

Crypto\_OperationModeType mode,

const uint8\* signaturePtr, uint32 signatureLength,

*Sync/Async* Synchronous or Async, depending on the job configuration

*Description* Uses the given data to perform the signature calculation and stores the signature in

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

E\_OK: Request successful E\_NOT\_OK: Request failed

element has the wrong size

*Description* Verifies the given MAC by comparing if the signature is generated with the given

The random interface provides generation of random numbers. A random number can be generated either by a physical device (true random number generator), or by computational algorithms (pseudo random number generator). The randomness of pseudo random number generators can be increased by an appropriate selection of

Std\_ReturnType Csm\_RandomGenerate (

uint32\* resultLengthPtr

*Sync/Async* Synchronous or Async, depending on the job configuration

shall be stored.

*(in)* jobId Holds the identifier of the job using the CSM service.

random number generation.

uninitialized source key element

is "invalid"

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

62 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*(out)* resultPtr Holds a pointer to the memory location which will hold the result of the

Holds a pointer to the memory location in which the result length in bytes is stored. On calling this function, this parameter shall contain the number of random bytes, which shall be stored to the buffer provided by resultPtr. When the request has finished, the actual length of the returned value

*Return value* Std\_Return-

*Available via* Csm.h

<span id="page-61-0"></span>⌋(SRS\_CryptoStack\_00023)

8.3.7 **Random Interface**

**[SWS\_Csm\_01543]**⌈

8.3.7.1 **Csm\_RandomGenerate**

*Name* Csm\_RandomGenerate

)

result Length Ptr

uint32 jobId, uint8\* resultPtr,

the seed.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*[hex]* 0x72

*Reentrancy* Reentrant

Type

data.

63 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Return value*

numbers.

<span id="page-62-0"></span>⌋()

Note:

⌋()

operation)

*Syntax*

*Available via* Csm.h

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

random number generator is exhausted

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

*Description* Generate a random number and stores it in the memory location pointed by the result

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_ENTROPY\_EXHAUSTED: Request failed, entropy of

keyId Holds the identifier of the key for which a new material shall be

Ptr Holds the pointer to the key element bytes to be processed.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

element size does not match size of provided data

keyElementId Holds the identifier of the key element to be written.

Length Contains the number of key element bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

access was denied

key is not available

*Description* Sets the given key element bytes to the key identified by keyId.

**[SWS\_Csm\_01002]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementSet() shall call CryIf\_KeyElementSet().

Std\_ReturnType Csm\_KeySetValid (

uint32 keyId

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

**8.3.8.1.2 Csm\_KeySetValid**

*Service ID [hex]* 0x67

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* Csm\_KeySetValid

)

**[SWS\_Csm\_00958]**⌈

⌋()

⌋ ( )

*Syntax*

Type

*[hex]* 0x78

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

keyElement

keyElement

set.

64 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be

E\_OK: Request successful E\_NOT\_OK: Request failed

validated.

busy

*Description* Sets the key state of the key identified by keyId to valid.

**[SWS\_Csm\_01003]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeySetInvalid (

busy

operations until it has been set to valid state again.

*Parameters (in)* keyId Holds the identifier of the key which shall be invalidated.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Sets the key status to invalid. The key cannot be used any longer for cryptographic

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

Csm\_KeySetValid() shall call CryIf\_KeySetValid().

uint32 keyId

*Parameters* 

⌋()

⌋ ( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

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

*Available via* Csm.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Return value* Std\_Return-

Type

65 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91050]** ⌈ If no errors are detected by Csm, the service Csm\_KeySetInvalid() shall call CryIf\_KeySetInvalid().

Std\_ReturnType Csm\_KeyGetStatus (

returned.

*Description* Returns the key state of the key identified by keyId.

**[SWS\_Csm\_91048]** ⌈ If no errors are detected by Csm, the service Csm\_KeyGetStatus() shall call CryIf\_KeyGetStatus().

Std\_ReturnType Csm\_KeyElementGet (

Crypto\_KeyStatusType\* keyStatusPtr

*Parameters (in)* keyId Holds the identifier of the key for which the key state shall be

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

> E\_OK: Request successful E\_NOT\_OK: Request failed

uint32 keyId,

⌋ ( )

*Syntax*

*Parameters* 

⌋()

⌋()

8.3.8.2 **Key Status Interface**

**8.3.8.2.1 Csm\_KeyGetStatus**

*Service Name* Csm\_KeyGetStatus

)

**[SWS\_Csm\_91047]**⌈

*Service ID [hex]* 0x83

*(inout)* None

*Return value* Std\_Return-

8.3.8.3 **Key Extraction Interface**

*Name* Csm\_KeyElementGet

uint32 keyId,

uint32 keyElementId, uint8\* keyElementPtr,

**8.3.8.3.1 Csm\_KeyElementGet**

**[SWS\_Csm\_00959]**⌈

*Service* 

*Syntax*

*Available via* Csm.h

Type

*Sync/Async* Synchronous

*Reentrancy* Reentrant

66 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

uint32\* keyElementLengthPtr

extracted.

be copied to.

was denied

source key element

**[SWS\_Csm\_01004]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementGet() shall call CryIf\_KeyElementGet().

E\_OK: Request successful E\_NOT\_OK: Request failed

key element is not available

⌋(SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CrytptoStack\_00029)

The underlying Crypto Driver has to decide if and how the key element bytes are

keyId Holds the identifier of the key from which a key element shall be

Holds a pointer to the memory location in which the output buffer length in bytes is stored. On calling this function, this parameter shall contain the buffer length in bytes of the keyElementPtr. When the request has finished, the actual size of the written input bytes shall be stored.

Holds the pointer to the memory location where the key element shall

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read access

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Retrieves the key element bytes from a specific key element of the key identified by the keyId and stores the key element in the memory location pointed by the key

ElementId Holds the identifier of the key element to be extracted.

)

*Sync/Async* Synchronous

key

key Element LengthPtr

key

Std\_- Return-Type

pointer.

8.3.8.4 **Key Copying Interface 8.3.8.4.1 Csm\_KeyElementCopy**

*Service Name* Csm\_KeyElementCopy

**[SWS\_Csm\_00969]**⌈

ElementPtr

*Reentrancy* Reentrant

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Description*

⌋ ( )

extracted.

*Available via* Csm.h

*(out)*

*(in)*

*[hex]* 0x68

67 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Std\_ReturnType Csm\_KeyElementCopy (

const uint32 targetKeyElementId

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

*Description* This function shall copy a key elements from one key to a target key.

**[SWS\_Csm\_01032]** ⌈ If no errors are detected by Csm and the keyId and

targetKeyId are located in different Crypto Drivers, the service

requested key element is not available

element sizes are not compatible

uninitialized source key element

busy

Holds the identifier of the key element which shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

const uint32 keyElementId, const uint32 targetKeyId,

const uint32 keyId,

)

*Reentrancy* Reentrant, but not for the same keyId

targetKey ElementId

68 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Csm\_KeyElementCopy() shall call CryIf\_KeyElementCopy() and pass on the

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

⌋()

⌋ ( )

return value.

Type

*[hex]* 0x71

*Sync/Async* Synchronous

**8.3.8.4.2 Csm\_KeyCopy**

*Service Name* Csm\_KeyCopy

)

*Reentrancy* Reentrant, but not for same keyId

Std\_ReturnType Csm\_KeyCopy ( const uint32 keyId, const uint32 targetKeyId

source element.

destination element.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

**[SWS\_Csm\_01035]** ⌈ If no errors are detected by Csm and the keyId and

shall call CryIf\_KeyCopy()and pass on the return value.

requested key element is not available

element sizes are not compatible

uninitialized source key element

*Description* This function shall copy all key elements from the source key to a target key.

targetKeyId are located in the same Crypto Driver, the service Csm\_KeyCopy()

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

**[SWS\_Csm\_01034]**⌈

*Service ID [hex]* 0x73

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

**[SWS\_Csm\_91025]**⌈

⌋()

⌋ ( )

Type

**8.3.8.4.3 Csm\_KeyElementCopyPartial**

*Sync/Async* Synchronous

*Syntax*

69 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x79

*Name* Csm\_KeyElementCopyPartial

)

*Sync/Async* Synchronous

uint32 keyId,

*Reentrancy* Reentrant, but not for the same keyId

keyElementSource

keyElementTarget

keyElementCopy

Offset

Offset

uint32 keyElementId,

uint32 targetKeyId,

uint32 targetKeyElementId

Std\_ReturnType Csm\_KeyElementCopyPartial (

keyId Holds the identifier of the key whose key element shall be the source element for copy operation.

This is the offset of the source key element indicating the start

This is the offset of the destination key element indicating the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

keyElementId Holds the identifier of the key element which shall be the source for the copy operation.

index of the copy operation.

Length Specifies the number of bytes that shall be copied.

E\_OK: Request successful E\_NOT\_OK: Request failed

requested key element is not available

element sizes are not compatible

busy

destination element.

start index of the copy operation.

targetKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength,

70 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

to extract key element

to write key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

uninitialized source key element

**Note:** A Concatenation of partial keys into one key element is possible by calling Csm\_KeyElementCopyPartial() multiple times and adjusting keyElementTargetOffset

**[SWS\_Csm\_91020]** ⌈If the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key element length remains unchanged and the target data is overwritten with the contents of the

**[SWS\_Csm\_91021]** ⌈ If the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), then the source data shall be copied into the target key

(keyElementTargetOffset + keyElementCopyLength) then the copy operation

element and the length shall be set to (keyElementTargetOffset +

shall not be performed and the function shall return with the error code

The key generation interface is used to generate a key into the key element CRYPTO\_KE\_KEYGENERATE\_KEY according to the algorithm defined in the key

If the maximum length of the target key element is lower than

**[SWS\_Csm\_91019]** ⌈ If no errors are detected by Csm shall call CryIf\_KeyElementCopyPartial() and pass on the return value.

Copies a key element to another key element in the same crypto driver. The key ElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the target key is also

*Description*

⌋()

properly.

source data.

keyElementCopyLength).

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

8.3.8.5 **Key Generation interface**

CRYPTO\_KE\_KEYGENERATE\_SEED.

element CRYPTO\_KE\_KEYGENERATE\_ALGORITHM.

**[SWS\_Csm\_91022]** ⌈

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

*Available via* Csm.h

specified with this function.

71 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

The key will be generated from the random value that is located in the key element

The random value can be generated, for example, with the function

a major impact on the quality of the generated key material.

before the key generation is triggered.

adequate key.

generated key.

*Syntax*

**8.3.8.5.1 Csm\_RandomSeed**

*Service Name* Csm\_RandomSeed

)

*Reentrancy* Reentrant, but not for same keyId

**[SWS\_Csm\_01051]**⌈

*Service ID [hex]* 0x69

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

Csm\_RandomGenerate() and must be stored in CRYPTO\_KE\_KEYGENERATE\_SEED

It is important to check the quality of the randomness and its entropy of the seed, which depends on the used hardware, and software of a stack. The randomness has

The key element with the id=CRYPTO\_KE\_KEYGENERATE\_ALGORITHM contains a

As a counter example, the algorithm family type CRYPTO\_ALGOFAM\_SHA2\_256 is

CRYPTO\_ALGOFAM\_RSA or CRYPTO\_ALGOFAM\_ED25519, that allows to generate an

For the key element CRYPTO\_KE\_KEYGENERATE\_KEY the key element configuration item CryptoKeyElement/CryptoKeyElementFormat indicates the format of the

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

type from "Crypto\_AlgorithmFamilyType", e.g. CRYPTO\_ALGOFAM\_AES,

not adequate because it provides no hint what key shall be generated.

Std\_ReturnType Csm\_RandomSeed (

generated.

busy

is "invalid"

to feed the seed.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

const uint8\* seedPtr, uint32 seedLength

uint32 keyId,

72 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

*Available via* Csm.h

**8.3.8.5.2 Csm\_KeyGenerate**

*Service Name* Csm\_KeyGenerate

)

**[SWS\_Csm\_00955]**⌈

*Service ID [hex]* 0x6a

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

Type

⌋(SRS\_CryptoStack\_00026, SRS\_CryptoStack\_00027)

Csm\_KeyGenerate() shall call CryIf\_KeyGenerate().

**[SWS\_Csm\_01005]** ⌈ If no errors are detected by Csm, the service

*Sync/Async* Synchronous

**[SWS\_Csm\_01052]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyGenerate (

generated.

is "invalid"

*Description* Generates new key material and store it in the key identified by keyId.

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Csm\_RandomSeed() shall call CryIf\_RandomSeed().

uint32 keyId

*Reentrancy* Reentrant but not for same keyId

⌋()

⌋ ( )

*Syntax*

*Parameters* 

*Parameters* 

⌋ ( )

73 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

In cryptography, a key derivation function (or KDF) is a function, which derives one or

Specification of input keys that are protected by hardware means can be achieved by

keyId Holds the identifier of the key which is used for key derivation.

targetKeyId Holds the identifier of the key which is used to store the derived

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

more secret keys from a secret value and/or other known information such as a

Std\_ReturnType Csm\_KeyDerive (

key.

uint32 keyId, uint32 targetKeyId

*Reentrancy* Reentrant, but not for same keyId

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

*Description*

*Available via* Csm.h

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

⌋(SRS\_CryptoStack\_00103)**Csm\_KeyGenerate** 

*(in)*

*[hex]* 0x6b

using the Csm\_KeyDeriveKey interface.

74 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

E\_OK: Request successful E\_NOT\_OK: Request failed

element sizes are not compatible

uninitialized source key element

extract key element

write key element

"invalid"

**[SWS\_Csm\_01018]** ⌈ If no errors are detected by Csm, the service Csm\_KeyDerive

**[SWS\_Csm\_01019]** ⌈ If the number of iterations for the key derivation is needed by

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret

Csm\_JobKeyExchangeCalcPubVal() and Csm\_KeyExchangeCalcSecret() / Csm\_JobKeyExchangeCalcSecret() are used to support Diffie-Hellman (DH) key

This allows two partners, Alice and Bob, to generate private and public key material, to exchange public parts so that both parties can generate at the end a common shared secret. This shared secret can further be used, e.g. for symmetric data

The public and private key material can either be based on prime based large number as it is used with RSA or on elliptic curve (so-called elliptic-curve diffie-

The CSM key exchange functions require a key with key elements according to

These values can either be pre-defined and set by Csm\_KeyElementSet()

be generated by Csm\_KeyGenerate() and then copied with

In a first step, Alice will call Csm\_KeyExchangeCalcPubVal() /

shall generate the necessary key material and continue as normal.

shared value that needs to be sent to Alice. Afterwards, Bob can call

data may need to be signed and/or encrypted depending on the protocol).

[SWS\_Csm\_01022], in the line of Crypto Service "Key Exchange". The key elements CRYPTO\_KE\_KEYEXCHANGE\_BASE, CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY and CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY are used to hold the public/private key

followed by Csm\_KeySetValid() or generated. For example, these key values can

Csm\_KeyElementCopy() to the corresponding key elements, followed by a call to

Csm\_JobKeyExchangeCalcPubVal() and send the results to Bob (exchanged

It should be noted, that if KeyExchangeCalcPubVal is called but no valid key

() shall call CryIf\_KeyDerive().

8.3.8.7 **Key Exchange Interface**

or their private secrets

exchange.

hellman).

material.

Csm\_KeySetValid().

the Crypto Driver, it shall be stored in the key element

The functions Csm\_KeyExchangeCalcPubVal() /

operation such as data encryption or MAC generation.

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

⌋ ( )

⌋ ( )

75 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

material exists (key is not valid or essential key elements have length=0), the function

If needed, Bob will put received key material from Alice into the corresponding key elements. He will also call Csm\_KeyExchangeCalcPubVal() to generate his

DH(E) ECDH(E)

Csm\_KeyExchangeCalcSecret() to generate the common secret. This value will

KeyExchangeCalcSecret() and provides the value from Bob in the parameter of the function. The common shared secret will be generated by this function into the

Depending on the algorithm, Bob needs to send key material to Alice to allow her to

The key element CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM specifies the Diffie-Hellman algorithm. The key element value is of type Crypto\_AlgorithmFamily, for

Additional elliptic curve parameter can be specified with the additional key element

CRYPTO\_KE\_KEYEXCHANGE\_BASE Modulo Generator point CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY Local exponent Private key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY Generator Public key

Std\_ReturnType Csm\_KeyExchangeCalcPubVal (

be placed into the key element CRYPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE.

When Alice receives the public value from Bob, it will call

key element CRYPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE.

example CRYPTO\_ALGOFAM\_DH (for modulo based DH) or

generate the common shared secret.

CRYPTO\_KE\_KEYEXCHANGE\_CURVE.

**8.3.8.7.1 Csm\_KeyExchangeCalcPubVal**

)

*Sync/Async* Synchronous

*Name* Csm\_KeyExchangeCalcPubVal

*Reentrancy* Reentrant but not for same keyId

public Value LengthPtr

public

uint32 keyId,

uint8\* publicValuePtr,

protocol.

stored.

uint32\* publicValueLengthPtr

**[SWS\_Csm\_00966]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*[hex]* 0x6c

CRYPTO\_ALGOFAM\_ED25519 (for ECDH(E)).

The other key elements have the following meaning:

76 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*(in)* keyId Holds the identifier of the key which shall be used for the key exchange

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be

ValuePtr Contains the pointer to the data where the public value shall be stored.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

77 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

busy

keyId Holds the identifier of the key which shall be used for the

Length Contains the length of the partner's public value in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

partnerPublicValuePtr Holds the pointer to the memory location which contains the

key exchange protocol.

partner's public value.

*Return value*

⌋ ( )

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x6d

*Available via* Csm.h

**[SWS\_Csm\_00967]**⌈

⌋(SRS\_CrytptoStack\_00028)

Csm\_KeyExchangeCalcPubVal() shall call

CryIf\_KeyExchangeCalcPubVal().

**8.3.8.7.2 Csm\_KeyExchangeCalcSecret**

)

*Sync/Async* Synchronous

*Name* Csm\_KeyExchangeCalcSecret

*Reentrancy* Reentrant but not for same keyId

partnerPublicValue

uint32 keyId,

Std\_- Return-Type

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

source key element

**[SWS\_Csm\_01020]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyExchangeCalcSecret (

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

"invalid"

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

state is "invalid"

The keyId configured in the Job is only used to determine which driver objects needs

Std\_ReturnType Csm\_JobKeySetValid (

validated.

busy

stored as a key element in the same key.

**[SWS\_Csm\_01006]** ⌈ If no errors are detected by Csm, the service

*Description*

<span id="page-77-0"></span>⌋ ( )

*Available via* Csm.h

⌋(SRS\_CrytptoStack\_00028)

8.3.9.1 **Csm\_JobKeySetValid**

*Service Name* Csm\_JobKeySetValid

)

**[SWS\_Csm\_91027]**⌈

*Service ID [hex]* 0x7a

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Parameters (in)*

*Parameters* 

*Reentrancy* Reentrant

*Syntax*

Csm\_KeyExchangeCalcSecret() shall call

8.3.9 **Cryptographic Primitives and Schemes**

to be used for the specific JobKeyPrimitive operation.

uint32 jobId, uint32 keyId

*Sync/Async* Sync or Async, depending on the job configuration

CryIf\_KeyExchangeCalcSecret().

uninitialized source key element

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

78 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

E\_OK: Request successful E\_NOT\_OK: Request failed

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

*Description* Stores the key if necessary and sets the key state of the key identified by keyId

Std\_ReturnType Csm\_JobKeySetInvalid (

jobId Holds the identifier of the job using the CSM service.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Sets the key status to invalid. The key cannot be used any longer for cryptographic

keyId Holds the identifier of the key which shall be invalidated.

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

*Sync/Async* Synchronous or Async, depending on the job configuration

busy

operations until it has been set to valid state again.

Std\_ReturnType Csm\_JobRandomSeed (

to valid.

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

uint32 jobId, uint32 keyId,

const uint8\* seedPtr,

8.3.9.2 **Csm\_JobKeySetInvalid**

*Service Name* Csm\_JobKeySetInvalid

)

uint32 jobId, uint32 keyId

⌋()

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Syntax*

79 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

uint32 seedLength

*Sync/Async* Synchronous or Async, depending on the job configuration

generated.

is "invalid"

to feed the seed.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Provides a new seed for the specified key that is used for an associated random

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Std\_ReturnType Csm\_JobKeyGenerate (

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Sync/Async* Synchronous or Async, depending on the job configuration

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

)

*Service ID [hex]* 0x7b

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Csm.h

8.3.9.4 **Csm\_JobKeyGenerate**

*Service Name* Csm\_JobKeyGenerate

)

**[SWS\_Csm\_91029]**⌈

*Service ID [hex]* 0x7c

*Reentrancy* Reentrant

*Syntax*

⌋()

*Return value* Std\_Return-

Type

number generator.

uint32 jobId, uint32 keyId

*Reentrancy* Reentrant

80 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

generated.

is "invalid"

Std\_ReturnType Csm\_JobKeyDerive (

*Sync/Async* Synchronous or Async, depending on the job configuration

key.

uint32 jobId, uint32 keyId, uint32 targetKeyId

*Description* Generates new key material and stores it in the key identified by keyId.

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

8.3.9.5 **Csm\_JobKeyDerive**

*Name* Csm\_JobKeyDerive

)

**[SWS\_Csm\_91030]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x7d

*Reentrancy* Reentrant

Type

81 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key which is used for key derivation.

targetKeyId Holds the identifier of the key which is used to store the derived

E\_OK: Request successful E\_NOT\_OK: Request failed

element sizes are not compatible

uninitialized source key element

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Std\_ReturnType Csm\_JobKeyExchangeCalcPubVal (

extract key element

write key element

"invalid"

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

82 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key which shall be used for the key exchange

ValuePtr Contains the pointer to the data where the public value shall be stored.

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be

*Return value* Std\_Return-

*Description*

⌋()

*Available via* Csm.h

**[SWS\_Csm\_91031]**⌈

)

public Value LengthPtr

public

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x7e

*Reentrancy* Reentrant

Type

8.3.9.6 **Csm\_JobKeyExchangeCalcPubVal**

*Name* Csm\_JobKeyExchangeCalcPubVal

uint32 jobId, uint32 keyId,

uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

*Sync/Async* Synchronous or Async, depending on the job configuration

protocol.

stored.

83 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Return value*

⌋()

*Available via* Csm.h

**[SWS\_Csm\_91032]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x7f

*Reentrancy* Reentrant

Std\_- Return-Type

8.3.9.7 **Csm\_JobKeyExchangeCalcSecret**

*Name* Csm\_JobKeyExchangeCalcSecret

)

uint32 jobId, uint32 keyId,

partnerPublicValue

*Return value* Std\_ReturnType E\_OK: Request successful

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

"invalid"

CRYPTO\_E\_BUSY: Request failed, service is still busy

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Std\_ReturnType Csm\_JobKeyExchangeCalcSecret (

jobId Holds the identifier of the job using the CSM service.

key exchange protocol.

partner's public value.

keyId Holds the identifier of the key which shall be used for the

Length Contains the length of the partner's public value in bytes.

E\_NOT\_OK: Request failed

partnerPublicValuePtr Holds the pointer to the memory location which contains the

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

*Sync/Async* Synchronous or Async, depending on the job configuration

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Pointer to the buffer, where the length value is located. As input data it provides the maximum length of data available in contextBufferPtr. As output data it provides the actual length of data located in context

Pointer to the buffer in the application where the context data shall be

E\_NOT\_OK: Context data could not be provided; values are not valid.

state is "invalid"

<span id="page-83-0"></span>Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

stored as a key element in the same key.

Std\_ReturnType Csm\_SaveContextJob (

uint32\* contextBufferLengthPtr

*Sync/Async* Synchronous or asynchronous depending on the job configuration

*(in)* jobId Holds the identifier of the job using the CSM service.

stored to.

BufferPtr (or 0 in case of a failure)

E\_OK: Context data successfully provided.

*Description* The Crypto Driver stores the internal context of the respective crypto operation to the

CRYPTO\_E\_BUSY: Request failed, service is still busy

uint8\* contextBufferPtr,

*Description*

⌋()

*Available via* Csm.h

**[SWS\_Csm\_91063]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

*(out)*

*[hex]* 0x86

*Reentrancy* Reentrant

8.3.10 **Context Save and Restore**

8.3.10.1 **Csm\_SaveContextJob**

*Name* Csm\_SaveContextJob

)

context Buffer LengthPtr

context BufferPtr

Std\_- Return-Type

contextBuffer.

uint32 jobId,

uninitialized source key element

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

84 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

⌋()

⌋ ()

CSM shall put contextBufferPtr to

>jobPrimitiveInputOutput->mode to

8.3.10.2 **Csm\_RestoreContextJob**

*Service Name* Csm\_RestoreContextJob

contextBuffer Length

)

uint32 jobId,

**[SWS\_Csm\_91064]**⌈

*[hex]* 0x87

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* Csm.h

*Return value* Std\_ReturnType

*(in)*

85 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91067]** ⌈ If Csm\_SaveContextJob() is called and the job is active,

job.PrimitiveInputOutput.outputLengthPtr, set job-

value from this function call shall be provided back to the application.

Std\_ReturnType Csm\_RestoreContextJob (

*Sync/Async* Synchronous or asynchronous depending on the job configuration

jobId Holds the identifier of the job where context shall be

contextBufferPtr Pointer to the buffer, where the context data are located that

E\_OK: Context data successfully restored. E\_NOT\_OK: Context data could not be restored. CRYPTO\_E\_BUSY: Request failed, service is still busy

The Crypto Driver extracts the context data from the contextBuffer and restores the internal state so that further crypto operation of this crypto service will continue at

Provides the length of context data that are located in context

requested from.

shall be restored.

BufferPtr.

the exact point when the context was taken.

uint8\* contextBufferPtr, uint32 contextBufferLength

job.PrimitiveInputOutput.outputPtr and contextOutputLengthPtr into

CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT and call CryIf\_ProcessJob() with the corresponding ChannelId of this job and a pointer to the job itself. Any return

⌋()

<span id="page-85-0"></span>⌋ ()

86 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**[SWS\_Csm\_91068]** ⌈ If Csm\_RestoreContextJob () is called and the job is

job.PrimitiveInputOutput.inputPtr and contextBufferLength into

CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT and call CryIf\_ProcessJob() with the corresponding ChannelId of this job and a pointer to the job itself. Any

return value from this function call shall be provided back to the application.

Std\_ReturnType Csm\_CancelJob (

Crypto\_OperationModeType mode

job Holds the identifier of the job to be canceled

mode Not used, just for interface compatibility provided.

potentially from crypto driver hardware.

notified via a negative job's closing callback.

E\_NOT\_OK: Request failed

*Description* Cancels the job processing from asynchronous or streaming jobs.

E\_OK: Request successful. Job removed from any queue and

CRYPTO\_E\_JOB\_CANCELED: Immediate cancelation not possible. The cancelation will be done at next suitable processing step and

uint32 job,

active, CSM shall put contextBufferPtr into

>jobPrimitiveInputOutput->mode to

8.3.11 **Job Cancellation Interface**

8.3.11.1 **Csm\_CancelJob**

*Service Name* Csm\_CancelJob

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Csm\_00968]**⌈

*[hex]* 0x6f

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* Csm.h

Std\_- Return-Type

*(in)*

job.PrimitiveInputOutput.inputLength, set job-

**[SWS\_Csm\_01086]** ⌈ If development error detection for the CSM is enabled: The function Csm\_CancelJob() shall raise the error CSM\_E\_PROCESSING\_MODE and

**[SWS\_Csm\_01021]** ⌈ The Csm shall remove the job from its own queue or call

**[SWS\_Csm\_01030]** ⌈ In case the CryIf\_CancelJob() returns E\_OK, the job's

CRYPTO\_E\_JOB\_CANCELED (i.e. the job was not instantly cancled) the CSM shall

Csm\_CallbackNotification(). The result of the job's closing callback shall be

Note: In case the crypto driver does not support an instant cancelation of the job, the application need to wait for the job's closing callback to free the buffers. The crypto

void Csm\_CallbackNotification (

Crypto\_JobType\* job, Crypto\_ResultType result

closing callback CallbackNotification shall be called with a result value of

**[SWS\_Csm\_01087]** ⌈In case the CryIf\_CancelJob() returns

postpone the call of the job's closing callback until the next call of

<span id="page-86-0"></span>driver could potentially still write to the output buffer(s).

return E\_NOT\_OK if the Csm\_CancelJob() is called for a synchronous job.

CryIf\_CancelJob() to cancel a potential job in the driver.⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

CRYPTO\_E\_JOB\_CANCELED.

CRYPTO\_E\_JOB\_CANCELED.

8.3.12 **Callback Notifications**

**[SWS\_Csm\_00970]**⌈

*Service ID [hex]* 0x70

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

8.3.12.1 **Csm\_CallbackNotification**

*Service Name* Csm\_CallbackNotification

)

87 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

job Holds a pointer to the job, which has finished.

result Contains the result of the cryptographic operation.

*Description* Notifies the CSM that a job has finished. This function is used by the underlying

**[SWS\_Csm\_01044]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode, the Csm\_CallbackNotification shall

**[SWS\_Csm\_91017]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode and CsmProcessingMode is set to CRYPTO\_PROCESSING\_ASYNC and CsmJobInterfaceUsePort is set to CRYPTO\_USE\_PORT\_OPTIMIZED, the CSM shall trigger CallbackNotification service.

*Return value* None

*Available via* Csm.h

⌋()

<span id="page-87-0"></span>⌋()

layer (CRYIF).

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

call the configured callback function.

8.3.13 **Scheduled functions**

**[SWS\_Csm\_00479]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

*Available* 

*[hex]* 0x01

8.3.13.1 **Csm\_MainFunction**

*Name* Csm\_MainFunction

)

*via* SchM\_Csm.h

⌋(SRS\_BSW\_00373, SRS\_BSW\_00432)

void

void Csm\_MainFunction (

container in the ECU configuration.

88 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

API to be called cyclically to process the requested jobs. The Csm\_MainFunction shall check the queues for jobs to pass to the underlying CRYIF. Per configured Csm MainFunction instance one Csm\_MainFunction\_<shortName> shall be implemented. Hereby <shortName> is the short name of the CsmMainFunction configuration

<span id="page-88-0"></span>**8.4 Expected Interfaces**

<span id="page-88-2"></span>8.4.2 **Mandatory Interfaces**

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

8.4.3 **Optional Interfaces**

**[SWS\_Csm\_91101]**⌈

<span id="page-88-3"></span>⌋()

Secret

Partial

<span id="page-88-1"></span>8.4.1 **Interfaces to Standard Software Modules**

*File Description*

CryIf.h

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

*API Function Header File Description*

Valid CryIf.h This function shall dispatch the set key valid function to the configured

Job CryIf.h This interface dispatches the received jobs to the configured crypto

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

key element into the destination key element.

CryIf.h This function shall dispatch the key exchange common shared secret calculation function to the configured crypto driver object.

Copies a key element to another key element. The keyElementOffsets and keyElementCopyLength allows to copy just parts of the source

89 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Det\_ReportError Det.h Service to report development errors.

void <Csm\_ApplicationCallbackNotification> (

jobId JobID of the operation that caused the callback

result Contains the result of the cryptographic operation.

CSM notifies the application that a job has finished. The function name is

configurable. The function name itself is derived from "{CsmJob/CsmJobPrimitive

<span id="page-89-0"></span>⌋()

8.4.4 **Configurable interfaces**

)

**[SWS\_Csm\_00971]**⌈

*[hex]* 0x82

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Csm.h

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

CRYPTO\_OPERATIONMODE\_SINGLECALL,

*(in)*

8.4.4.1 **<Csm\_ApplicationCallbackNotification>**

*Service Name* <Csm\_ApplicationCallbackNotification>

uint32 jobId,

Crypto\_ResultType result

CallbackRef}/CsmCallbackFunc".

90 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**[SWS\_Csm\_01090]** ⌈ Csm\_ApplicationCallbackNotification shall be called once at the end when an asynchronous job's call has been finished, i.e. the given operation mode has been completely processed, the job has been aborted due to an

error or the the job has been cancelled. Thus, if a job's call processed multiple

operation modes, i.e. CRYPTO\_OPERATIONMODE\_STREAMSTART or

Csm\_ApplicationCallbackNotification is called only once.

**[SWS\_Csm\_01095]** ⌈ The CSM shall call the application callback function if the

For the service interface the callback service shall be called if the asynchronous

(CsmJob/CsmJobInterfaceUsePort == CRYPTO\_USE\_FNC) &&

(CsmJob/CsmJobInterfaceUsePort != CRYPTO\_USE\_FNC)

(CsmJob/CsmJobPrimitiveCallbackRef != 0)

<span id="page-90-1"></span>application software and the Csm module.

8.5.1 **Client-Server-Interfaces**

**[SWS\_Csm\_01905]**⌈

*IsService* true

*Possible Errors*

6

7

8

8.5.1.1 **CsmKeyManagement\_{Key}**

*Name* CsmKeyManagement\_{Key}

*Comment* Interface to execute the key management functions.

*Variation* ({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE)

1 E\_NOT\_OK Operation failed

CRYPTO\_E\_KEY\_ READ\_FAIL

CRYPTO\_E\_KEY\_ WRITE\_FAIL

CRYPTO\_E\_KEY\_ NOT\_AVAILABLE

0 E\_OK Operation successful

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

denied.

denied.

available.

The service request failed because read access was

The service request failed because write access was

The service request failed because the key is not

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) &&

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) &&

This chapter is an addition to the specification of the Csm module. Whereas the other

corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

following condition is met:

processing is configured:

<span id="page-90-0"></span>**8.5 Service Interface**

⌋()

91 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

9

*Operation* KeyCopy

*Variation* --

*Parameters*

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

*Operation* KeyDerive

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

E\_OK E\_NOT\_OK

targetKeyId

E\_OK E\_NOT\_OK

*Type* uint32

key.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

NOT\_VALID Request failed, the key is not valid.

key element.

*Comment* This function shall copy all key elements from the source key to a target key.

destination element.

*Comment* Holds the identifier of the key whose key element shall be the

Derives a new key by using the key elements in the given key. The given key

key element with the id 1 of the key identified by targetCryptoKeyId.

contains the key elements for the password and salt. The derived key is stored in the

*Comment* Holds the identifier of the key which is used to store the derived

92 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* This function shall copy a key elements from one key to a target key

copy operation.

destination element.

for the copy operation.

*Comment* Holds the identifier of the key element which shall be the source for the

*Comment* Holds the identifier of the key whose key element shall be the

*Comment* Holds the identifier of the key element which shall be the destination

CRYPTO\_E\_KEY\_EMPTY

keyElementId

*Direction* IN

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

CRYPTO\_E\_KEY\_EMPTY

key element of a target key.

E\_OK E\_NOT\_OK

*Operation* KeyElementCopyPartial

targetKeyId

*Type* uint32

*Operation* KeyElementCopy

*Variation* --

*Parameters*

*Possible Errors*

93 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* This function shall copy parts of a a key elements from one key to parts of a target

*Comment* Holds the identifier of the key element which shall be the source for the

*Comment* This is the offset of the source key element indicating the start index of

*Comment* This is the offset of the destination key element indicating the start

*Variation* --

keyElementId

*Direction* IN

*Variation* --

keyElementSourceOffset

keyElementTargetOffset

keyElementCopyLength

*Type* uint32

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

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Type* uint32

copy operation.

the copy operation.

index of the copy operation.

*Comment* Specifies the number of bytes that shall be copied.

*Comment* Holds the identifier of the key whose key element shall be the

*Parameters*

94 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

destination element.

*Comment* Holds the identifier of the key element which shall be the destination

for the copy operation.

*Comment* Retrieves the key element bytes from a specific key element of the key and stores

*Comment* Holds the identifier of the key element to be read.

*Comment* Holds the data to the key element bytes to be written.

*Variation* --

keyElementId

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

keyElementLength

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

keyElement

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

the key element in the provided buffer.

*Type* Csm\_KeyDataType\_{Crypto}

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Operation* KeyElementGet

*Variation* --

*Parameters*

*Possible Errors*

*Possible Errors*

95 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the number of key element bytes.

*Operation* KeyElementSet

*Variation* --

*Parameters*

*Possible Errors*

*Variation* --

*Parameters*

*Comment* Sets the given key element bytes to the key.

*Type* uint32

*Comment* Holds the identifier of the key element to be written.

*Comment* Holds the data to the key element bytes to be processed.

*Comment* Contains the number of key element bytes.

*Type* Csm\_KeyDataType\_{Crypto}

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

keyElementLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

public key in the provided buffer

*Type* Csm\_KeyDataType\_{Crypto}

be stored.

CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

E\_OK E\_NOT\_OK

*Operation* KeyExchangeCalcPubVal

publicValue

*Direction* OUT

*Variation* --

keyElement

keyElementId

96 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the pointer to the memory location where the public value shall

*Comment* Calculates the public value of the current user for the key exchange and stores the

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

*Comment* Holds the pointer to the memory location containing the partner's

*Comment* Contains the number of bytes of the partner pulic value

publicValueLength

*Type* uint32

*Direction* INOUT

*Comment*

E\_OK E\_NOT\_OK

*Operation* KeyExchangeCalcSecret

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

*Variation* --

CRYPTO\_E\_BUSY

partnerPublicValue

*Direction* IN

*Variation* --

partnerPublicValueLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Operation* KeyGenerate

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

stored as a key element in the same key.

*Type* Csm\_KeyDataType\_{Crypto}

public value

97 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Generates new key material and store it in the key identified by keyId.

*Variation* --

*Variation* --

*Possible Errors* E\_OK

*Variation* --

*Variation* --

*Operation* RandomSeed

seed

*Possible Errors*

*Possible Errors*

*Variation* --

*Parameters*

*Operation* KeySetInvalid

*Operation* KeySetValid

*Parameters*

E\_OK E\_NOT\_OK

*Operation* KeyGetStatus

CRYPTO\_E\_BUSY

keyStatusPtr

*Direction* OUT

*Variation* --

E\_OK E\_NOT\_OK

*Comment* Operation to set the status of the key to invalid.

CRYPTO\_E\_BUSY

*Comment* Sets the given key element bytes to the key.

CRYPTO\_E\_BUSY

*Type* Csm\_KeyDataType\_{Crypto}

E\_OK E\_NOT\_OK

E\_NOT\_OK

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Comment* Returns the key state of the key identified by keyId.

*Type* Crypto\_KeyStatusType

*Comment* Holds the status of the key referenced by the port.

*Possible Errors*

98 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

*Comment* Holds the data which shall be used for the random seed initialization.

*Direction* IN

*Variation* --

*Type* uint32

*Comment* Contains the length of the seed in bytes.

*Comment* Synchronous processing interface to execute the hash calculation.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Comment* Streaming approach of the hash calculation.

*Direction* IN

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.2 **CsmHash\_{PrimitiveCfg}**

*Name* CsmHash\_{PrimitiveCfg}

NAME)}

data

*Possible Errors*

⌋(SRS\_Csm\_00066)

**[SWS\_Csm\_00946]**⌈

*IsService* true

*Operation* Hash

*Variation* --

*Parameters*

*Variation*

*Possible Errors*

seedLength

99 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* Csm\_HashDataType\_{Crypto}

*Comment* Contains the data to be hashed.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be hashed.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the hash.

*Type* Csm\_HashResultType\_{Crypto}

*Comment* Contains the data of the hash.

dataLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

*Comment* Synchronous processing interface to execute the MAC generation.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

E\_OK E\_NOT\_OK

8.5.1.3 **CsmMacGenerate\_{PrimitiveCfg}**

*Name* CsmMacGenerate\_{PrimitiveCfg}

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

9

**[SWS\_Csm\_09000]**⌈

*IsService* true

*Possible Errors*

resultLength

result

100 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

source key element.

*Comment* Contains the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

generated of.

*Comment* Contains the data of the MAC.

*Type* Csm\_MacGenerateResultType\_{Crypto}

*Comment* Contains the length in bytes of the MAC.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_MacGenerateDataType\_{Crypto}

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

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

CRYPTO\_E\_KEY\_NOT\_VALID

E\_OK E\_NOT\_OK

macLength

mac

*Operation* MacGenerate

data

*Variation* --

*Parameters*

*Possible Errors*

101 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the MAC verification.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

*Type* Csm\_MacVerifyDataType\_{Crypto}

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Contains the data from which a MAC shall be generated of.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Direction* IN

*Type* uint32

*Direction* IN

dataLength

CRYPTO\_E\_KEY\_EMPTY

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00936]**⌈

*IsService* true

*Possible Errors*

9

*Operation* MacVerify

data

*Variation* --

*Parameters*

8.5.1.4 **CsmMacVerify\_{PrimitiveCfg}**

*Name* CsmMacVerify\_{PrimitiveCfg}

102 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data for whichs MAC shall be

verified.

*Type* Csm\_MacVerifyCompareType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the MAC to be verified.

*Comment* Contains the MAC to be verified.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

*Variation* --

*Direction* IN

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the encryption.

0 E\_OK Operation successful

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_EMPTY

verify

E\_OK E\_NOT\_OK

8.5.1.5 **CsmEncrypt\_{PrimitiveCfg}**

*Name* CsmEncrypt\_{PrimitiveCfg}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00947]**⌈

*IsService* true

*Possible Errors*

macLength

mac

103 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

104 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the cipher.

*Possible Errors*

9

*Operation* Encrypt

*Variation* --

*Parameters*

1 E\_NOT\_OK Operation failed

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

the result pointer.

*Direction* IN

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

resultLength

result

dataLength

data

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Encrypts the given data and store the ciphertext in the memory location pointed by

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be encrypted.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_EncryptDataType\_{Crypto}

*Comment* Contains the data to be encrypted.

*Type* Csm\_EncryptResultType\_{Crypto}

*Comment* Contains the data of the cipher.

105 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* Csm\_DecryptDataType\_{Crypto}

*Comment* Contains the data to be decrypted.

*Possible Errors*

E\_OK E\_NOT\_OK

8.5.1.6 **CsmDecrypt\_{PrimitiveCfg}**

*Name* CsmDecrypt\_{PrimitiveCfg}

⌋(SRS\_CryptoStack\_00906)

**[SWS\_Csm\_01906]**⌈

*IsService* true

*Possible Errors*

9

*Operation* Decrypt

*Variation* --

*Parameters*

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the decryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

data

*Comment* Streaming approach of the decryption.

*Direction* IN

dataLength

*Type* uint32

CRYPTO\_E\_KEY\_EMPTY

*Comment* Contains the length in bytes of the data to be decrypted.

*Type* Csm\_DecryptResultType\_{Crypto}

*Comment* Contains the data of the decrypted plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the decrypted plaintext.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*Direction* IN

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the AEAD encryption.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.7 **CsmAEADEncrypt\_{PrimitiveCfg}**

*Name* CsmAEADEncrypt\_{PrimitiveCfg}

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

9

**[SWS\_Csm\_01910]**⌈

*IsService* true

*Possible Errors*

resultLength

result

106 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

source key element.

*Type* Csm\_AEADEncryptPlaintextType\_{Crypto}

encrypted with AEAD.

authentication).

*Comment* Contains the plaintext to be encrypted with AEAD.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_AEADEncryptAssociatedDataType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the header.

*Comment* This element Contains the length in bytes of the plaintext to be

*Comment* Contains the data of the header (that is not part of the encryption but

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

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

ciphertext

*Type* uint32

*Comment* Streaming approach of the AEAD encryption.

*Operation* AEADEncrypt

*Variation* --

*Parameters*

107 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Comment* Contains the data of the AEAD cipher.

*Type* Csm\_AEADEncryptTagType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the Tag.

*Comment* Contains the data of the Tag.

ciphertextLength

*Type* uint32

*Direction* INOUT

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

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

8.5.1.8 **CsmAEADDecrypt\_{PrimitiveCfg}**

*Name* CsmAEADDecrypt\_{PrimitiveCfg}

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01915]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

tagLength

tag

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the AEAD cipher.

108 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* Csm\_AEADDecryptCiphertextType\_{Crypto}

*Comment* Contains the ciphertext to be decrypted with AEAD.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_AEADDecryptAssociatedDataType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the ciphertext to be decrypted with

*Comment* Contains the data of the header (that is not part of the encryption but

NOT\_VALID Request failed, the key is not valid.

source key element.

9

*Operation* AEADDecrypt

*Variation* --

*Parameters*

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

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

*Type* uint32

AEAD.

authentication) .

*Comment* Streaming approach of the AEAD decryption.

109 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data of the header.

tag

*Direction* IN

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

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

verify

*Possible Errors*

*Type* uint32

*Direction* INOUT

plaintext.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

plaintext

*Type* Csm\_AEADDecryptTagType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* Contains the data of the decrypted AEAD plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the decrypted AEAD

*Type* Csm\_AEADDecryptPlaintextType\_{Crypto}

*Comment* Contains the data of the Tag.

110 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

8.5.1.9 **CsmSignatureGenerate\_{PrimitiveCfg}**

*Name* CsmSignatureGenerate\_{PrimitiveCfg}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the signature generation.

*Comment* Synchronous processing interface to generate a signature.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* Csm\_SignatureGenerateDataType\_{Crypto}

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Contains the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

**[SWS\_Csm\_00903]**⌈

*IsService* true

*Possible Errors*

9

*Operation* SignatureGenerate

data

*Direction* IN

dataLength

*Type* uint32

be generated.

*Direction* IN

*Variation* --

signature

*Variation* --

*Parameters*

111 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* Csm\_SignatureGenerateResultType\_{Crypto}

*Direction* OUT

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

*Possible Errors*

*Comment* Contains the signature.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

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

112 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Variation* --

data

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

*Type* uint32

signature

*Type* Csm\_SignatureVerifyDataType\_{Crypto}

*Comment* Contains the data for whichs signature shall be verified.

*Comment* Contains the length in bytes of the data for whichs signature shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_SignatureVerifyCompareType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the signature to be verified.

*Comment* Contains the signature to be verified.

*Parameters*

*Possible Errors*

113 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

114 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Request failed because the job has been

<span id="page-114-0"></span>8.5.2 **Client-Server-Interfaces (DATA\_REFERENCES)**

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

*Variation* --

dataLength

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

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

*Name* CsmHash

115 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data to be hashed.

*Comment* References the data to be hashed.

resultPtr

*Type* VoidPtr

*Comment* References the data of the hash.

*Comment* Contains the length in bytes of the hash.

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

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

116 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

key element.

*Comment* Cancels the job.

E\_OK E\_NOT\_OK

memory location pointed to by the MAC pointer.

generated of.

*Comment* References the data of the MAC.

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

*Variation* --

dataPtr

*Type* ConstVoidPtr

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

*Type* Csm\_LengthPtr

CRYPTO\_E\_KEY\_NOT\_VALID

macLengthPtr

*Type* VoidPtr

macPtr

dataLength

*Operation* MacGenerate

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

117 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the MAC.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the MAC verification.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

memory location pointed to by the MAC pointer.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Operation* CancelJob

*Variation* --

dataPtr

*Type* ConstVoidPtr

*Possible Errors*

*Variation* --

*Parameters*

*Operation* MacVerify

CRYPTO\_E\_KEY\_EMPTY

⌋(SRS\_CryptoStack\_00090)

*Name* CsmMacVerify

9

8.5.2.3 **CsmMacVerify**

**[SWS\_Csm\_91053]**⌈

*IsService* true

*Possible Errors*

118 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be

*Direction* IN

*Variation* --

*Type* uint32

verified.

*Comment* References the MAC to be verified.

*Comment* Contains the length in BITS of the MAC to be verified.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Type* Csm\_VerifyResultPtr

*Comment* Contains the verification result.

verifyPtr

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.4 **CsmEncrypt**

**[SWS\_Csm\_91054]**⌈

*Possible Errors*

macLength

*Type* ConstVoidPtr

macPtr

dataLength

119 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

*Name* CsmEncrypt

9

*IsService* true

*Possible Errors*

*Comment* Asynchronous processing interface to execute the encryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Encrypts the given data and stores the ciphertext in the memory location pointed by

E\_OK E\_NOT\_OK

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

the result pointer.

*Direction* IN

*Variation* --

*Type* uint32

dataLength

*Type* ConstVoidPtr

dataPtr

*Operation* CancelJob

*Variation* --

*Possible Errors*

*Operation* Encrypt

*Variation* --

*Parameters*

120 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* References the data to be encrypted.

*Comment* Contains the length in bytes of the data to be encrypted.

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

*IsService* true

*Possible Errors*

*Name* CsmDecrypt

9

*Possible Errors*

*Type* Csm\_LengthPtr

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the decryption.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

resultLengthPtr

*Type* VoidPtr

*Comment* References the data of the cipher.

*Comment* Contains the length in bytes of the cipher.

resultPtr

121 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

The service request failed because of uninitialized source

CANCELED Request failed because the job has been canceled.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Decrypts the given data and stores the plaintext in the memory location pointed by

*Comment* References the data to be decrypted.

*Comment* Contains the length in bytes of the data to be decrypted.

E\_OK E\_NOT\_OK

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

the resultBuffer pointer.

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Type* Csm\_LengthPtr

resultLengthPtr

*Type* VoidPtr

resultPtr

dataLength

*Type* ConstVoidPtr

*Operation* CancelJob

*Variation* --

dataPtr

*Possible Errors*

*Operation* Decrypt

*Variation* --

*Parameters*

122 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* References the data of the decrypted plaintext.

*Comment* Contains the length in bytes of the decrypted plaintext.

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the AEAD encryption.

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

plaintextPtr

*Direction* IN

*Comment* Streaming approach of the AEAD encryption.

*Type* ConstVoidPtr

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.6 **CsmAEADEncrypt**

*Name* CsmAEADEncrypt

9

*Operation* AEADEncrypt

*Variation* --

*Parameters*

**[SWS\_Csm\_91056]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

123 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* References the plaintext to be encrypted with AEAD.

*Comment* This element Contains the length in bytes of the plaintext to be

*Comment* References the data of the header (that is not part of the encryption

*Comment* Contains the length in bytes of the data of the header.

*Comment* References the data of the AEAD cipher.

encrypted with AEAD.

but authentication).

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

ciphertextPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Type* VoidPtr

tagPtr

ciphertextLengthPtr

*Type* Csm\_LengthPtr

*Type* VoidPtr

associatedDataPtr

*Type* ConstVoidPtr

*Type* uint32

124 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* References the data of the Tag.

*Comment* Contains the length in bytes of the data of the AEAD cipher.

*Variation* --

tagLengthPtr

*Direction* IN

*Variation* --

*Operation* CancelJob

*Variation* --

⌋(SRS\_CryptoStack\_00090)

8.5.2.7 **CsmAEADDecrypt**

*Name* CsmAEADDecrypt

9

**[SWS\_Csm\_91057]**⌈

*IsService* true

*Possible Errors*

*Comment* Cancels the job.

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

> E\_OK E\_NOT\_OK

*Comment* Asynchronous processing interface to execute the AEAD decryption.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

CRYPTO\_E\_JOB\_CANCELED

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Possible Errors*

*Possible Errors*

*Type* Csm\_LengthPtr

*Comment* Contains the length in bytes of the data of the Tag.

125 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

The service request failed because of uninitialized source

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

ciphertextPtr

*Direction* IN

*Variation* --

ciphertextLength

*Direction* IN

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

tagPtr

associatedDataPtr

*Type* ConstVoidPtr

*Type* uint32

AEAD.

but authentication).

*Comment* References the data of the Tag.

*Comment* Streaming approach of the AEAD decryption.

*Type* ConstVoidPtr

*Operation* AEADDecrypt

*Variation* --

*Parameters*

key element.

*Comment* References the ciphertext to be decrypted with AEAD.

*Comment* Contains the length in bytes of the ciphertext to be decrypted with

*Comment* References the data of the header (that is not part of the encryption

126 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length in bytes of the data of the header.

tagLength

*Type* uint32

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* References the data of the decrypted AEAD plaintext.

*Comment* Contains the length in bytes of the data of the decrypted AEAD

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Operation* CancelJob

*Variation* --

⌋(SRS\_CryptoStack\_00090)

*Comment* Cancels the job.

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

*Possible Errors*

*Possible Errors*

verifyPtr

plaintextLengthPtr

*Type* Csm\_LengthPtr

plaintext.

*Type* Csm\_VerifyResultPtr

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Comment* Contains the verification result.

E\_OK E\_NOT\_OK

*Type* VoidPtr

plaintextPtr

127 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_E\_JOB\_CANCELED

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

8.5.2.8 **CsmSignatureGenerate**

*Name* CsmSignatureGenerate

9

*Comment* Asynchronous processing interface to generate a signature.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Comment* Operation to generate a signature.

*Direction* IN

*Variation* --

dataLength

*Type* ConstVoidPtr

*Operation* CancelJob

*Variation* --

*Operation* SignatureGenerate

dataPtr

*Possible Errors*

*Variation* --

*Parameters*

**[SWS\_Csm\_91058]**⌈

*IsService* true

*Possible Errors*

128 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* References the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall

*Type* uint32

be generated.

*Comment* References the signature.

*Comment* Contains the length in bytes of the signature.

*Comment* Asynchronous processing interface to execute the signature verification.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

resultLengthPtr

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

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

*Type* VoidPtr

resultPtr

129 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data for which signature shall be verified.

*Comment* Contains the length in bytes of the data for which signature shall be

E\_OK E\_NOT\_OK

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Operation* CancelJob

*Comment* Operation to verify a signature.

*Direction* IN

*Variation* --

*Type* uint32

verified.

*Type* ConstVoidPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

compareLength

comparePtr

dataLength

*Type* ConstVoidPtr

dataPtr

*Variation* --

*Operation* SignatureVerify

*Possible Errors*

*Variation* --

*Parameters*

130 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* References the signature to be verified.

*Comment* Contains the length in bytes of the signature to be verified.

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91060]**⌈

*IsService* true

*Possible Errors*

8.5.2.10 **CsmRandomGenerate**

*Name* CsmRandomGenerate

4

*Possible Errors*

*Type* Csm\_VerifyResultPtr

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_ENTROPY\_

EXHAUSTED

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

CRYPTO\_E\_KEY\_EMPTY

*Comment* Contains the verification result.

verifyPtr

131 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Asynchronous processing interface to execute the random number generation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Request failed, entropy of random number

Request failed because the job has been

generator is exhausted.

canceled.

1 E\_NOT\_OK Operation failed

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

*Operation* RandomGenerate

resultBuffer pointer.

*Type* VoidPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

8.5.3 **Client-Server-Interfaces (Key Management)**

E\_OK E\_NOT\_OK

<span id="page-131-0"></span>⌋(SRS\_CryptoStack\_00090)

8.5.3.1 **CsmJobKeySetValid**

*Name* CsmJobKeySetValid

*Comment* Interface to set a key valid.

**[SWS\_Csm\_91035]**⌈

*IsService* true

*Possible Errors*

*Type* Csm\_LengthPtr

CRYPTO\_E\_ENTROPY\_EXHAUSTED

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

resultLengthPtr

resultPtr

E\_OK E\_NOT\_OK

*Comment* References the random number.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Contains the length in bytes of the data of random number.

*Comment* Generates a random number and stores it in the memory location pointed by the

132 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

Request failed because the job has been

canceled.

CRYPTO\_E\_JOB\_CANCELED

*Type* uint32

*Comment* Identifier of the key.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

> E\_OK E\_NOT\_OK

keyId

E\_OK E\_NOT\_OK

*Operation* CancelJob

*Operation* KeySetValid

*Comment* Operation to set a key valid.

*Variation* --

*Variation* --

8.5.3.2 **CsmJobKeySetInvalid**

*Name* CsmJobKeySetInvalid

*Comment* Interface to set the status of the key to invalid.

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Possible Errors*

*Parameters*

*Possible Errors*

**[SWS\_Csm\_91003]**⌈

*IsService* true

*Possible Errors*

⌋()

*Comment* Cancels the job.

133 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

canceled.

Request failed because the job has been

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Operation* CancelJob

*Variation* --

*Operation* KeySetInvalid

*Variation* --

8.5.3.3 **CsmJobRandomSeed**

*Name* CsmJobRandomSeed

9

*Comment* Interface to random seed operation.

**[SWS\_Csm\_91036]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Parameters*

*Possible Errors*

⌋()

*Comment* Cancels the job.

E\_OK E\_NOT\_OK

*Comment* Operation to set the status of the key to invalid.

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

key

E\_OK E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

*Comment* Identifier of the key.

134 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

canceled.

Request failed because the job has been

1 E\_NOT\_OK Operation failed

*Operation* CancelJob

*Variation* --

*Operation* RandomSeed

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

⌋()

*Comment* Cancels the job.

*Comment* Utilize the random seed service.

*Type* uint32

*Comment* Identifier of the key.

*Type* Csm\_DataPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID

E\_OK E\_NOT\_OK

8.5.3.4 **CsmJobKeyGenerate**

**[SWS\_Csm\_91037]**⌈

seedLength

seedPtr

keyId

E\_OK E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

*Comment* Holds the data which shall be used for the random seed initialization.

135 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Contains the length of the seed in bytes.

The service request failed because of uninitialized

*Name* CsmJobKeyGenerate

9

*IsService* true

*Possible Errors*

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

⌋()

*Comment* Interface to execute key generation.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

keyId

E\_OK E\_NOT\_OK

CRYPTO\_E\_BUSY

*Variation* --

*Operation* KeyGenerate

*Comment* Cancels the job.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CRYPTO\_E\_JOB\_CANCELED

CANCELED Request failed because the job has been canceled.

source key element.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Comment* Generates new key material and stores it in the key identified by keyId.

*Comment* Identifier of the key.

136 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

The service request failed because read access was

The service request failed because write access was

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

8.5.3.5 **CsmJobKeyDerive**

*Name* CsmJobKeyDerive

6

7

9

*Comment* Interface to execute key derive.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_ READ\_FAIL

CRYPTO\_E\_KEY\_ WRITE\_FAIL

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Operation* CancelJob

*Variation* --

keyId

*Type* uint32

*Possible Errors*

*Comment*

*Parameters*

*Variation* --

*Operation* KeyDerive

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

denied.

denied.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

Derives a new key by using the key elements in the given key. The given key

contains the key elements for the password and salt. The derived key is stored in the

E\_OK E\_NOT\_OK

1 E\_NOT\_OK Operation failed

**[SWS\_Csm\_91038]**⌈

*IsService* true

*Possible Errors*

137 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

key element with the id 1 of the key identified by targetCryptoKeyId.

*Comment* Holds the identifier of the key which is used to store the derived

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

8.5.3.6 **CsmJobKeyExchangeCalcPubVal**

*Name* CsmJobKeyExchangeCalcPubVal

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

targetKeyId

E\_OK E\_NOT\_OK

*Possible Errors*

**[SWS\_Csm\_91039]**⌈

*IsService* true

9

*Possible Errors*

⌋()

*Comment* Identifier of the key.

key.

*Comment* Interface to execute calculation of the public value for key exchange.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CANCELED Request failed because the job has been canceled.

source key element.

The service request failed because of uninitialized

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Comment* Cancels the job.

138 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Variation* --

*Operation* KeyExchangeCalcPubVal

keyId

*Type* uint32

*Direction* IN

*Variation* --

publicValuePtr

*Direction* IN

*Variation* --

*Direction* IN

*Comment*

E\_OK E\_NOT\_OK

*Variation* --

CRYPTO\_E\_BUSY

8.5.3.7 **CsmJobKeyExchangeCalcSecret**

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

publicValueLengthPtr

*Type* Csm\_LengthPtr

*Type* VoidPtr

public key in the provided buffer.

*Comment* Identifier of the key.

be stored.

E\_OK E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

*Comment* Contains the pointer to the memory location where the public value shall

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

*Comment* Calculates the public value of the current user for the key exchange and stores the

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

**[SWS\_Csm\_91040]**⌈

⌋()

139 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

The service request failed because of uninitialized

*Name* CsmJobKeyExchangeCalcSecret

*IsService* true

9

*Possible Errors*

*Possible Errors*

*Comment*

*Parameters*

*Variation* --

*Comment* Interface to execute calculation of shared secret for key exchange.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CRYPTO\_E\_JOB\_CANCELED

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

CANCELED Request failed because the job has been canceled.

source key element.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

stored as a key element in the same key.

*Comment* Identifier of the key.

*Type* Csm\_KeyDataType\_{Crypto}

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Variation* --

*Operation* KeyExchangeCalcSecret

keyId

*Type* uint32

*Direction* IN

*Variation* --

partnerPublicValuePtr

*Direction* IN

*Comment* Cancels the job.

140 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Holds the pointer to the memory location containing the partner's

*Comment* Contains the number of bytes of the partner public value.

{ecuc(Csm/CsmJobs/CsmJob. CsmJobServiceInterfaceContextUsePort)} ==

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

public value.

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

contextBuffer

*Direction* IN

*Type* VoidPtr

*Comment* Interface to context data operation

CRYPTO\_USE\_PORT

**[SWS\_Csm\_91106]**⌈

*IsService* true

*Variation* --

*Parameters*

*Variation*

*Possible Errors*

*Possible Errors*

<span id="page-140-0"></span>⌋()

141 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Comment* Provides the buffer for the context as [DATA\_REFERENCE].

*Comment* Contains the length in bytes of the context buffer.

*Comment* Provides the buffer for the context as [DATA\_REFERENCE].

*Comment* Contains the length in bytes of the context buffer as [DATA\_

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

8.5.5 **Client-Server-Interface Callbacks**

8.5.5.1 **CallbackNotification**

**[SWS\_Csm\_00928]**⌈

*Type* VoidPtr

E\_OK E\_NOT\_OK

*Operation* SaveContextJob

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

<span id="page-141-0"></span>⌋()

142 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Operation Mode is "Start". The job's state shall

be reset, i.e. previous input data and intermediate results shall be deleted.

0x02 Operation Mode is "Update". Used to calculate

0x03 Operation Mode is "Stream Start". Mixture of "Start" and "Update". Used for streaming.

intermediate results.

shall be finalized.

*Name* CallbackNotification

*IsService* true

*Operation* CallbackNotification

result

*Direction* IN

*Variation* --

OPERATIONMODE\_START 0x01

*Variation* --

*Variation* --

*Possible Errors* --

**[SWS\_Csm\_01029]**⌈

*Range*

*Kind* Enumeration

<span id="page-142-0"></span>⌋(SRS\_CryptoStack\_00090)

8.5.6 **Implementation Data Types**

8.5.6.1 **Crypto\_OperationModeType**

*Name* Crypto\_OperationModeType

CRYPTO\_

CRYPTO\_

UPDATE

CRYPTO\_

CRYPTO\_

OPERATIONMODE\_

OPERATIONMODE\_ STREAMSTART

*Parameters*

*Comment* Interface for the callback notification.

*Possible Errors* -- -- --

*Type* Crypto\_ResultType

*Comment* Notifies the application with a return value that the job has finished.

*Comment* Return value that shall be returned to the application

143 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

OPERATIONMODE\_FINISH 0x04 Operation Mode is "Finish". The calculations

Operation mode is "Save workspace context". Context data shall be provided by the crypto

Operation mode is "Restore workspace context". Application provides the context data that was previously stored and the crypto driver

shall restore the internal workspace.

0x07 Operation Mode is "Single Call". Mixture of "Start", "Update" and "Finish".

driver to the application.

The result of the verification is "true", i.e. the two

The result of the verification is "false", i.e. the two compared elements are not identical. This return code

compared elements are identical. This return code shall be

CRYPTO\_

CRYPTO\_

CONTEXT

CRYPTO\_

"Finish".

8.5.6.2 **Crypto\_VerifyResultType**

*Name* Crypto\_VerifyResultType

CRYPTO\_E\_

CRYPTO\_E\_

8.5.6.3 **Csm\_KeyDataType\_{Crypto}**

*Name* Csm\_KeyDataType\_{Crypto}

VER\_OK 0x00

VER\_NOT\_OK 0x01

*Description* Enumeration of the result type of verification operations.

*via* Rte\_Csm\_Type.h

*Description*

*Available* 

*Range*

*Variation* --

**[SWS\_Csm\_00828]**⌈

*via* Rte\_Csm\_Type.h

*Available* 

⌋()

⌋()

*Variation* --

**[SWS\_Csm\_01024]**⌈

*Kind* Enumeration

OPERATIONMODE\_ SINGLECALL

OPERATIONMODE\_ RESTORE\_CONTEXT

OPERATIONMODE\_SAVE\_

0x08

0x10

Enumeration which operation shall be performed. This enumeration is constructed from a bit mask, where the first bit indicates "Start", the second "Update" and the third

144 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Kind* Array *Element type* uint8

given as value "0"

shall be given as value "1".

max({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

E\_OK 0x00 The service request is successful.

CRYPTO\_E\_BUSY 0x02 The service request failed because the service is still busy

EXHAUSTED 0x04 The service request failed because the entropy of

READ\_FAIL 0x06 The service request failed because read access was denied

WRITE\_FAIL 0x07 The service request failed because the writing access failed

AVAILABLE 0x08 The service request failed because the key is not available

VALID 0x09 The service request failed because the key is invalid.

MISMATCH 0x0A The service request failed because the key size does not match.

CANCELED 0x0C The service request failed because the Job has been canceled.

EMPTY 0x0D The service request failed because of uninitialized source key element.

the random number generator is exhausted

E\_NOT\_OK 0x01 The service request failed.

CryptoKeyElementSize) Elements

*Description* Array long enough to store any key element of the considered key

*Variation* Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Size*

*Available* 

*Range*

*Variation* --

*via* Rte\_Csm\_Type.h

*Available* 

⌋()

*via* Rte\_Csm\_Type.h

8.5.6.4 **Crypto\_ResultType**

*Kind* Enumeration

*Name* Crypto\_ResultType

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

*Description* Return for Std\_ReturnType for Cryptostack.

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

**[SWS\_Csm\_91044]**⌈

145 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

⌋(SRS\_CryptoStack\_00095)

**[SWS\_Csm\_01920]**⌈

*Available* 

*Available* 

8.5.6.5 **Csm\_HashDataType\_{Crypto}**

*Name* Csm\_HashDataType\_{Crypto}

8.5.6.6 **Csm\_HashResultType\_{Crypto}**

*Name* Csm\_HashResultType\_{Crypto}

Elements

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00935]**⌈

Elements

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00912]**⌈

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashResultLength}

*Description* Array long enough to store the data which shall be hashed.

*Variation* Crypto={ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data of the hash.

8.5.6.7 **Csm\_MacGenerateDataType\_{Crypto}**

*Name* Csm\_MacGenerateDataType\_{Crypto}

GenerateDataMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashDataMaxLength}

146 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMac

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data from which a MAC shall be generated.

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00803]**⌈

8.5.6.9 **Csm\_MacVerifyDataType\_{Crypto}**

*Name* Csm\_MacVerifyDataType\_{Crypto}

MaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.10 **Csm\_MacVerifyCompareType\_{Crypto}**

*Name* Csm\_MacVerifyCompareType\_{Crypto}

CompareLength}/8 Elements

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00802]**⌈

8.5.6.8 **Csm\_MacGenerateResultType\_{Crypto}**

*Name* Csm\_MacGenerateResultType\_{Crypto}

GenerateResultLength} Elements

*Description* Array long enough to store the data of the MAC.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data for whichs MAC shall be verified.

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerifyData

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMac

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00927]**⌈

147 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerify

*Kind* Array *Element type* uint8

*Description* Array long enough to store a MAC to be verified.

8.5.6.11 **Csm\_EncryptDataType\_{Crypto}**

*Name* Csm\_EncryptDataType\_{Crypto}

Length} Elements

*Description* Array long enough to store the data to be encrypted.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.12 **Csm\_EncryptResultType\_{Crypto}**

*Name* Csm\_EncryptResultType\_{Crypto}

Length} Elements

8.5.6.13 **Csm\_DecryptDataType\_{Crypto}**

*Name* Csm\_DecryptDataType\_{Crypto}

*Description* Array long enough to store the data of the cipher.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01923]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01922]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01921]**⌈

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptResultMax

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptDataMax

148 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptDataMax

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

AEADEncryptPlaintextMaxLength} Elements

8.5.6.16 **Csm\_AEADEncryptAssociatedDataType\_{Crypto}**

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the plaintext to be encrypted with AEAD.

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

*Description* Array long enough to store the data of the decrypted plaintext.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.15 **Csm\_AEADEncryptPlaintextType\_{Crypto}**

*Name* Csm\_AEADEncryptPlaintextType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptResultMax

Length} Elements

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01928]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01925]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01924]**⌈

*Available* 

*Available* 

*Available* 

*Description* Array long enough to store the data to be decrypted.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.14 **Csm\_DecryptResultType\_{Crypto}**

*Name* Csm\_DecryptResultType\_{Crypto}

Length} Elements

149 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Name* Csm\_AEADEncryptAssociatedDataType\_{Crypto}

*Description* Array long enough to store the data of the header.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.17 **Csm\_AEADEncryptCiphertextType\_{Crypto}**

*Name* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Description* Array long enough to store the data of the cipher.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.18 **Csm\_AEADEncryptTagType\_{Crypto}**

AEADEncryptTagLength)} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store the data of the Tag.

*Name* Csm\_AEADEncryptTagType\_{Crypto}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01926]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01927]**⌈

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

AEADEncryptCiphertextMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

AEADEncryptAssociatedDataMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

150 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

8.5.6.19 **Csm\_AEADDecryptCiphertextType\_{Crypto}**

*Kind* Array *Element type* uint8

*Description* Array long enough to store the ciphertext to be decrypted with AEAD.

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecryptCiphertext

*Name* Csm\_AEADDecryptCiphertextType\_{Crypto}

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_AEADDecryptAssociatedDataType\_{Crypto}

AssociatedDataMaxLength} Elements

*Description* Array long enough to store the data of the header.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.6.21 **Csm\_AEADDecryptTagType\_{Crypto}**

*Description* Array long enough to store the data of the Tag.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_AEADDecryptTagType\_{Crypto}

8.5.6.20 **Csm\_AEADDecryptAssociatedDataType\_{Crypto}**

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

AEADDecryptTagLength)}+7)/8) Elements

*Size* (({ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/Csm

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecrypt

MaxLength} Elements

**[SWS\_Csm\_00922]**⌈

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01074]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00923]**⌈

151 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_01076)

**[SWS\_Csm\_01077]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01083]**⌈

**[SWS\_Csm\_01075]**⌈

*Available*

*Available* 

8.5.6.22 **Csm\_AEADDecryptPlaintextType\_{Crypto}**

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

8.5.6.24 **Csm\_SignatureGenerateResultType\_{Crypto}**

*Name* Csm\_SignatureGenerateResultType\_{Crypto}

*Name* Csm\_SignatureGenerateDataType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/Csm

*Name* Csm\_AEADDecryptPlaintextType\_{Crypto}

152 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

*Kind* Array *Element type* uint8

CsmSignatureGenerateResultLength} Elements

*Description* Array long enough to store the signature and its length.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00930]**⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01079]**⌈

8.5.6.25 **Csm\_SignatureVerifyDataType\_{Crypto}**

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

8.5.6.27 **Csm\_RandomGenerateResultType\_{Crypto}**

RandomGenerateResultLength) Elements

*Name* Csm\_RandomGenerateResultType\_{Crypto}

*Name* Csm\_SignatureVerifyCompareType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/Csm

*Name* Csm\_SignatureVerifyDataType\_{Crypto}

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01078]**⌈

153 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Size* {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/CsmRandomGenerateConfig/Csm

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data of the random number.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Available* 

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

8.5.6.28 **Csm\_LengthPtr**

*Name* Csm\_LengthPtr

*via* Rte\_Csm\_Type.h

8.5.6.29 **Csm\_VerifyResultPtr**

*Name* Csm\_VerifyResultPtr

*Type* Csm\_VerifyResultType\*

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91046]**⌈

*Kind* Pointer

*Variation* --

*Available* 

**[SWS\_Csm\_91045]**⌈

*Kind* Pointer

*Type* uint32\*

*Variation* --

*Available* 

154 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* ImplementationDataType of category DATA\_REFERENCE with the pointer target

Csm\_VerifyResultType to be able to return asynchronously the verify result.

*Description* ImplementationDataType of category DATA\_REFERENCE with the pointer target

uint32 to be able to return asynchronously the length.

The status of the key is invalid (for example after Csm\_KeyElementSet the Csm\_KeySetValid was not

was successfully set by the Csm\_KeySetValid).

8.5.6.30 **Crypto\_KeyStatusType**

*Name* Crypto\_KeyStatusType

CRYPTO\_ KEYSTATUS\_ INVALID

CRYPTO\_

*Description* Enumeration for key status.

*Name* CsmKey\_{Key}

*via* Rte\_Csm\_Type.h

0x00

called).

KEYSTATUS\_VALID 0x01 The status of the key is valid (for example the status

**[SWS\_Csm\_91102]**⌈

*Range*

*Variation* --

*Available* 

<span id="page-154-0"></span>8.5.7 **Ports**

8.5.7.1 **CsmKey\_{Key}**

*Port Defined Argument* 

**[SWS\_Csm\_91023]**⌈

*Name* CsmJob\_{Job}

*Value(s)*

**[SWS\_Csm\_01042]**⌈

⌋()

*Kind* Enumeration

155 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Kind* ProvidedPort *Interface* --

*Kind* ProvidedPort *Interface* CsmKeyManagement\_{Key}

*Value* {ecuc(Csm/CsmKeys/CsmKey/CsmKeyId)}

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Description* Port related to a specific cryptographic key to execute the key management functions synchronously.

*Type* uint32

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

8.5.7.2 **CsmJob\_{Job} (CRYPTO\_USE\_PORT)**

*Variation* {ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations synchronously.

*Type* uint32

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_ PORT) &&({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)} != NULL)

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_ PORT\_OPTIMIZED) &&({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)}

SINGLECALL

*Type* Crypto\_OperationModeType

*Value* CRYPTO\_OPERATIONMODE\_

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->Csm

SINGLECALL

*Type* Crypto\_OperationModeType

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Kind* ProvidedPort *Interface* --

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations asynchronously.

*Type* uint32

Primitives/\*.SHORT-NAME)}

8.5.7.3 **CsmJob\_{Job} (CRYPTO\_USE\_PORT\_OPTIMIZED)**

NAME)}

!= NULL)

8.5.7.4 **CallbackNotification\_{Job}**

**[SWS\_Csm\_00934]**⌈

Primitives/\*.SHORT-NAME)}

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

*Value* CRYPTO\_OPERATIONMODE\_

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->Csm

*Port Defined Argument Value(s)*

*Variation*

**[SWS\_Csm\_91062]**⌈

*Port Defined Argument Value(s)*

*Variation*

*Name* CsmJob\_{Job}

156 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Name* CallbackNotification\_{Job}

8.5.7.5 **CsmContext\_{Job}**

**[SWS\_Csm\_91105]**⌈

*Port Defined Argument* 

⌋(SRS\_CryptoStack\_00090)

*Value(s)*

*Variation*

*Variation*

*Description* Port for the callback notification.

*Name* CsmContext\_{Job}

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

*Description* Port related to context data operation.

*Kind* RequiredPort *Interface* CallbackNotification

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)}==CRYPTO\_PROCESSING\_

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Job={ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

{ecuc(Csm/CsmJobs/CsmJob. CsmJobServiceInterfaceContextUsePort)}

ASYN)&&(CsmJob/CsmJobInterfaceUsePort!=CRYPTO\_USE\_FNC)

*Kind* ProvidedPort *Interface* CsmContextService\_{Job}

*Type* uint32

== CRYPTO\_USE\_PORT

157 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

«module» :Crypto

return()

callback with result

Crypto\_ProcessJob(Std\_ReturnType, uint32, Crypto\_JobType\*\*)

<Service>()

<span id="page-157-0"></span>**9 Sequence Diagrams**

**9.1 Asynchronous Calls**

(invocation of the configured callback function).

:Csm

Application «module»

<Service>()

return()

callback with result

158 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-1 Sequence Diagram for Asynchronous Call with Callback**

callback with result

The following sequence diagrams concentrate on the interaction between the CSM

The following diagram (Sequence diagram for asynchronous call) shows a sample sequence of function calls for a request performed asynchronously. The result of the

> «module» :CryIf

asynchronous function can be accessed after an asynchronous notification

return()

<Service>()

<span id="page-157-1"></span>module and software components respectively the ECU state manager.

return with result()

<Service>()

<span id="page-158-0"></span>**9.2 Synchronous Calls**

return with result()

<Service>()

:Application

159 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-2 Sequence Diagram for Synchronous Call**

return with result()

<Service>()

The following diagram (Sequence diagram for synchronous calls) shows a sample sequence of function calls with the scheduler for a request performed synchronously.

> «module» :CryIf

«module» :Csm

AUTOSAR CP R20-11

«module» :Crypto

<span id="page-159-0"></span>**10 Configuration**

**10.1How to Read this Chapter**

specification.

*SWS\_BSWGeneral.*

CSM.

160 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

containers. In order to support the specification Chapter 10.1 describes

<span id="page-159-1"></span>Chapter 10.3 specifies published information of the module CSM.

<span id="page-159-2"></span>**10.2Containers and Configuration Parameters**

meanings of the parameters describe Chapters 7 and Chapter 8.

CsmGeneral: EcucParamConfContainerDef

+container

+container

+container

+container

+container

+container

+container

CsmJobs: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallbacks: EcucParamConfContainerDef

CsmQueues: EcucParamConfContainerDef

CsmPrimitives: EcucParamConfContainerDef

CsmKeys: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirections: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

Csm: EcucModuleDef

<span id="page-160-0"></span>10.2.1 **Csm**

*SWS Item* **ECUC\_Csm\_00818 :** 

lowerMultiplicity = 0 upperMultiplicity = 1

161 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-3 Crypto Service Manager Layout**

Each element of this container defines one instance of

instantiated, at least one MainFunction instance needs to be

CsmDevErrorDetect: EcucBooleanParamDef defaultValue = false

CsmVersionInfoApi: EcucBooleanParamDef defaultValue = false

For each partition, where the Csm module shall be

*Module Name Csm*

*Post-Build Variant Support* false

CsmMainFunction 0..\*

*Included Containers* 

<span id="page-161-0"></span>10.2.2 **CsmGeneral**

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

CsmGeneral: EcucParamConfContainerDef

*SWS Item* **ECUC\_Csm\_00002 :** 

*SWS Item* **ECUC\_Csm\_00001 :**  *Name* CsmDevErrorDetect

*Parent Container* CsmGeneral

*Description* Container for common configuration options.

*Container Name* CsmGeneral

*Parent Container* Csm

*Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

*Module Description* Configuration of the Csm (CryptoServiceManager) module.

CsmCallbacks 0..1 Container for callback function configurations CsmGeneral 1 Container for common configuration options. CsmInOutRedirections 0..1 Configuration for CSM redirection configurations

Csm\_MainFunction.

+parameter

**Figure 9-4 Crypto Service Manager General Layout**

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

+parameter

configured.

CsmPrimitives 0..\* Container for configuration of CsmPrimitives CsmQueues 0..1 Container for CSM queue configurations

CsmJobs 0..1 Container for configuration of CSM jobs. CsmKeys 0..1 Container for CSM key configurations.

162 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

true: detection and notification is enabled.

*Description* Switches the development error detection and notification on or off.

false: detection and notification is disabled.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable availability of the API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

True: API Csm\_GetVersionInfo() is available. False: API Csm\_GetVersionInfo() is not available.

*Pre-compile time* X All Variants

Csm\_GetVersionInfo().

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Class* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00003 :**  *Name* CsmVersionInfoApi *Parent Container* CsmGeneral

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

163 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

164 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

CsmMainFunctionPeriod: EcucFloatParamDef

CsmMainFunctionPartitionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 9-5 Crypto Service Manager MainFunction Layout**

one MainFunction instance needs to be configured.

*Description* Specifies the period of main function Csm\_MainFunction in seconds.

Each element of this container defines one instance of Csm\_MainFunction. For each partition, where the Csm module shall be instantiated, at least

+reference +destination

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-163-0"></span>10.2.3 **CsmMainFunction**

*Parent Container* Csm

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Configuration Parameters* 

*Description* 

*SWS Item* **ECUC\_Csm\_00279 :**  *Container Name* CsmMainFunction

*SWS Item* **ECUC\_Csm\_00113 :**  *Name* CsmMainFunctionPeriod *Parent Container* CsmMainFunction

*Type* EcucFloatParamDef

+container

AUTOSAR CP R20-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from EcucPartition)*

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00280 :** 

*Parent Container* CsmMainFunction

*Name* CsmMainFunctionPartitionRef

*Type* Reference to [ EcucPartition ]

*Description* Reference to EcucPartition, where the according CsmMainFunction

*Link time* -- *Post-build time* --

instance is assigned to.

*Value Configuration Class Pre-compile time* X All Variants

165 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_USE\_FNC: EcucEnumerationLiteralDef CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

+destination

+literal

CRYPTO\_USE\_PORT\_OPTIMIZED: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CsmJobId: EcucIntegerParamDef

CsmJobPriority: EcucIntegerParamDef

CsmJobInterfaceUsePort: EcucEnumerationParamDef

min = 0 max = 4294967295 symbolicNameValue = true

min = 0 max = 4294967295

CsmJobPrimitiveRef: EcucReferenceDef

+reference

+reference

+reference

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

CsmJobQueueRef: EcucReferenceDef

CsmJobKeyRef: EcucReferenceDef

CsmInOutRedirectionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmProcessingMode: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobServiceInterfaceContextUsePort: EcucEnumerationParamDef defaultValue = CRYPTO\_USE\_FUNC

CsmJobPrimitiveCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

166 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-6 CsmJobs Layout**

AUTOSAR CP R20-11

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+destination

+destination

+literal

+literal

+literal

+literal

CRYPTO\_PROCESSING\_ASYNC: EcucEnumerationLiteralDef

CRYPTO\_PROCESSING\_SYNC: EcucEnumerationLiteralDef

> CRYPTO\_USE\_FUNC: EcucEnumerationLiteralDef

> CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

Container for configuration of CSM job. The container name

serves as a symbolic name for the identifier of a job

<span id="page-166-0"></span>10.2.4 **CsmJobs**

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

<span id="page-166-1"></span>10.2.5 **CsmJob**

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00112 :** 

*SWS Item* **ECUC\_Csm\_00118 :** 

*SWS Item* **ECUC\_Csm\_00119 :** 

*Description* Container for configuration of CSM jobs.

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

configuration.

*Description* Container for configuration of CSM job. The container name serves as a

*Link time* -- *Post-build time* --

consecutive and gapless.

*Pre-compile time* X All Variants

*Description* Identifier of the CSM job. The set of actually configured identifiers shall be

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

symbolic name for the identifier of a job configuration.

*Container Name* CsmJobs *Parent Container* Csm

CsmJob 1..\*

*Container Name* CsmJob *Parent Container* CsmJobs

*Name* CsmJobId *Parent Container* CsmJob

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00275 :**  *Name* CsmJobInterfaceUsePort

*Description* Does the job need RTE interfaces?

*Type* EcucEnumerationParamDef

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmJob

*Multiplicity* 1

167 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Range* CRYPTO\_USE\_FNC Port is not used.

scope: local

*SWS Item* **ECUC\_Csm\_00120 :**  *Name* CsmJobPriority *Parent Container* CsmJob

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Priority of the job.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00327 :** 

*Type* EcucEnumerationParamDef

scope: local

*Default value* CRYPTO\_USE\_FUNC

*SWS Item* **ECUC\_Csm\_00276 :**  *Name* CsmProcessingMode

*Type* EcucEnumerationParamDef

*Range* CRYPTO\_PROCESSING\_ASYNC --

*Parent Container* CsmJob

*Multiplicity* 1

*Name* CsmJobServiceInterfaceContextUsePort

*Multiplicity Configuration* 

*Parent Container* CsmJob

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  *Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency*  CRYPTO\_USE\_PORT Port is used.

*Pre-compile time* X All Variants

CRYPTO\_USE\_PORT\_OPTIMIZED DATA\_REFERENCE is used.

The higher the value, the higher the job's priority.

*Pre-compile time* X All Variants

CRYPTO\_USE\_PORT Port is used for this operation.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Does the job need RTE interfaces for context operations

*Range* CRYPTO\_USE\_FUNC Port is not used.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

168 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Determines how the interface shall be used for that job. Synchronous processing

the job. The caller will be notified by the corresponding callback.

returns with the result while asynchronous processing returns without processing

CRYPTO\_PROCESSING\_SYNC --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the used redirection.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CsmInOutRedirection ]

scope: local

*SWS Item* **ECUC\_Csm\_00263 :**  *Name* CsmInOutRedirectionRef

*Parent Container* CsmJob

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00123 :** 

*Name* CsmJobPrimitiveCallbackRef

*Type* Reference to [ CsmCallback ]

*SWS Item* **ECUC\_Csm\_00126 :**  *Name* CsmJobKeyRef

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This parameter refers to the key which shall be used for the CsmPrimitive. It's possible to use a CsmKey for different jobs

*Pre-compile time* X All Variants

dependency: A dummy key shall be referenced if the CsmPrimitive doesn't

The referred CsmCallback is called when the crypto job has been finished.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

require a key (e.g. for Hash calculation).

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the used CsmCallback.

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

169 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

Different jobs may refer to one CsmPrimitive. The referred CsmPrimitive

The queue is used if the underlying crypto driver object is busy. The queue

provides detailed information on the actual cryptographic routine.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

refers also to the channel which is used.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter refers to the used CsmPrimitive.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*Class* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00125 :**  *Name* CsmJobQueueRef

*Description* This parameter refers to the queue.

*Type* Reference to [ CsmQueue ]

*SWS Item* **ECUC\_Csm\_00122 :**  *Name* CsmJobPrimitiveRef

*Type* Reference to [ CsmPrimitives ]

170 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

min = 0

+destination

+parameter

+reference

+parameter

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 9-7 Crypto Service Manager Keys Layout**

configuration.

+subContainer

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-170-0"></span>10.2.6 **CsmKeys**

*Configuration Parameters* 

*Included Containers* 

<span id="page-170-1"></span>10.2.7 **CsmKey**

*SWS Item* **ECUC\_Csm\_00005 :** 

*SWS Item* **ECUC\_Csm\_00014 :** 

*SWS Item* **ECUC\_Csm\_00015 :** 

*Description* Container for CSM key configurations.

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmKeys *Parent Container* Csm

CsmKey 0..\*

*Container Name* CsmKey *Parent Container* CsmKeys

*Configuration Parameters* 

171 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Container for configuration of a CSM key. The container name serves as a

symbolic name for the identifier of a key configuration.

AUTOSAR CP R20-11

CsmKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

max = 4294967295

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeyUsePort: EcucBooleanParamDef

Container for configuration of a CSM key. The container name

serves as a symbolic name for the identifier of a key

*Description* Identifier of the CsmKey. The set of actually configured identifiers shall be

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

True: RTE interfaces used for this key False: No RTE interfaces used for this key

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryIfKey ]

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This parameter refers to the used CryIfKey. The underlying CryIfKey refers to a specific CryptoKey in the Crypto Driver.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

consecutive and gapless.

*Name* CsmKeyId *Parent Container* CsmKey

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*Parent Container* CsmKey

*Scope / Dependency* scope: local

*Name* CsmKeyRef *Parent Container* CsmKey

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00016 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00127 :**  *Name* CsmKeyUsePort

*Type* EcucBooleanParamDef

*Description* Does the key need RTE interfaces?

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

172 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-172-0"></span>10.2.8 **CsmQueues**

*SWS Item* **ECUC\_Csm\_00007 :** 

*SWS Item* **ECUC\_Csm\_00032 :** 

*Description* Container for CSM queue configurations

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmQueues

*Parent Container* Csm

CsmQueue 1..\*

*Configuration Parameters* 

*Included Containers* 

<span id="page-172-1"></span>10.2.9 **CsmQueue**

173 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

A queue has two tasks:

hardware is busy and

**Figure 9-8 Crypto Service Manager Queues Layout**

AUTOSAR CP R20-11

CsmChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CsmQueueSize: EcucIntegerParamDef min = 1

+parameter

+reference

Container for configuration of a CSM queue.

2. refer to channel which shall be used

1. queue jobs which cannot be processed since the underlying

+reference

max = 4294967295

CsmQueueMainFunctionRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

CsmMainFunction: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

1. queue jobs which cannot be processed since the underlying hardware is

hardware since the hardware is busy, the jobs stay in the prioritized queue.

Container for configuration of a CSM queue.

2. refer to channel which shall be used

*Description* Size of the CsmQueue. If jobs cannot be processed by the underlying

If the queue is full, the next job will be rejected.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to CsmMainFunction, where the according CsmQueue is

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Refers to the underlying Crypto Interface channel.

*Type* Symbolic name reference to [ CryIfChannel ]

*Value Configuration Class Pre-compile time* X All Variants

assigned to.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CsmMainFunction ]

A queue has two tasks:

busy and

*Container Name* CsmQueue *Parent Container* CsmQueues

*SWS Item* **ECUC\_Csm\_00034 :**  *Name* CsmQueueSize *Parent Container* CsmQueue

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmQueue

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00281 :**  *Name* CsmQueueMainFunctionRef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00033 :**  *Name* CsmChannelRef *Parent Container* CsmQueue

*Multiplicity Configuration* 

*Class* 

*Class* 

174 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

175 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

+destination

+destination

+destination

+destination

+destination

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

176 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmSecondaryOutputKeyElementId: EcucIntegerParamDef

CsmInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSecondaryInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmTertiaryInputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmOutputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInputKeyElementId: EcucIntegerParamDef

CsmSecondaryOutputKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSecondaryInputKeyElementId: EcucIntegerParamDef

CsmTertiaryInputKeyElementId: EcucIntegerParamDef

> CsmOutputKeyElementId: EcucIntegerParamDef

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+reference

+parameter

+reference

+reference

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R20-11

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Container for configuration of a CSM redirection.

A redirection let a CSM job use a specific key element as input or/and

A redirection let a CSM job use a specific key element as input

<span id="page-176-0"></span>**Figure 9-9 Crypto Service Manager CsmInOutRedirections Layout**

or/and output.

Container for configuration of a CSM redirection.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

10.2.10 **CsmInOutRedirections**

*Parent Container* Csm

CsmInOutRedirection 1..\*

<span id="page-176-1"></span>10.2.11 **CsmInOutRedirection**

*SWS Item* **ECUC\_Csm\_00264 :**  *Container Name* CsmInOutRedirection *Parent Container* CsmInOutRedirections

*SWS Item* **ECUC\_Csm\_00266 :**  *Name* CsmInputKeyElementId *Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Csm\_00272 :**  *Name* CsmOutputKeyElementId *Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00262 :**  *Container Name* CsmInOutRedirections

*Description* Configuration for CSM redirection configurations

*Container Name Multiplicity Scope / Dependency* 

output.

*Description* Identifier of the key element used as input

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identifier of the key element used as output.

177 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identifier of the key element used as secondary output.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identifier of the key element used as secondary input.

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Csm\_00270 :** 

*Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef

*Name* CsmTertiaryInputKeyElementId

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00274 :** 

*Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Name* CsmSecondaryOutputKeyElementId

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00269 :** 

*Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Name* CsmSecondaryInputKeyElementId

*Post-Build Variant* 

*Class* 

178 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identifier of the key element used as tertiary input.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used as secondary input.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the key used as input.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the key used as output.

*Value Configuration Class Pre-compile time* X All Variants

*Range* 0 .. 4294967295

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_Csm\_00267 :**  *Name* CsmSecondaryInputKeyRef *Parent Container* CsmInOutRedirection

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00271 :**  *Name* CsmOutputKeyRef *Parent Container* CsmInOutRedirection

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00265 :**  *Name* CsmInputKeyRef *Parent Container* CsmInOutRedirection

*Type* Reference to [ CsmKey ]

*Post-Build Variant* 

*Class* 

179 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used as secondary output.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used as tertiary input.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Container for configuration of CsmPrimitives

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-179-0"></span>10.2.12 **CsmPrimitives**

*Parent Container* Csm

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00006 :** 

*Container Name* CsmPrimitives

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00268 :**  *Name* CsmTertiaryInputKeyRef *Parent Container* CsmInOutRedirection

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00273 :** 

*Parent Container* CsmInOutRedirection

*Type* Reference to [ CsmKey ]

*Name* CsmSecondaryOutputKeyRef

*Class* 

180 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Container Name Multiplicity Scope / Dependency* 

CsmJobKeyExchangeCalcPubVa

CsmAEADDecrypt 0..1 Configuration of AEAD decryption primitives CsmAEADEncrypt 0..1 Configuration of AEAD encryption primitives CsmDecrypt 0..1 Configurations of Decryption primitives CsmEncrypt 0..1 Configurations of Encryption primitives CsmHash 0..1 Container for Hash Configurations CsmJobKeyDerive 0..1 Configurations of KeyDerive primitives

CsmJobKeyGenerate 0..1 Configurations of KeyGenerate primitives CsmJobKeySetInvalid 0..1 Configurations of KeySetInvalid primitives CsmJobKeySetValid 0..1 Configurations of KeySetValid primitives CsmJobRandomSeed 0..1 Configurations of RandomSeed primitives CsmMacGenerate 0..1 Configurations of MacGenerate primitives CsmMacVerify 0..1 Configurations of MacVerify primitives

CsmRandomGenerate 0..1 Configurations of RandomGenerate primitives CsmSignatureGenerate 0..1 Configurations of SignatureGenerate primitives CsmSignatureVerify 0..1 Configurations of SignatureVerify primitives

<sup>l</sup>0..1 Configurations of KeyExchangeCalcPubVal primitives CsmJobKeyExchangeCalcSecret 0..1 Configurations of KeyExchangeCalcSecret primitives

181 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

+literal

+literal

+destination

+destination

+destination

+literal

+literal

CsmHash: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmHashConfig: EcucParamConfContainerDef

+subContainer

182 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmHashAlgorithmFamily: EcucEnumerationParamDef

+parameter +literal

CsmHashAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmHashAlgorithmFamilyCustomRef: EcucReferenceDef

CsmHashAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmHashAlgorithmModeCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CsmHashDataMaxLength: EcucIntegerParamDef

CsmHashResultLength: EcucIntegerParamDef

CsmHashAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

**Figure 9-10 CsmHash Layout**

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Csm\_00021 :** 

*Description* Container for Hash Configurations

*Container Name* CsmHash *Parent Container* CsmPrimitives

<span id="page-181-0"></span>10.2.13 **CsmHash**

*Configuration Parameters* 

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM hash. The container name serves as a symbolic name for the identifier of a key

*Included Containers* 

CsmHashConfig 1

<span id="page-182-0"></span>10.2.14 **CsmHashConfig**

*Parent Container* CsmHash

*SWS Item* **ECUC\_Csm\_00038 :**  *Name* CsmHashAlgorithmFamily

*Type* EcucEnumerationParamDef

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Parent Container* CsmHashConfig

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00036 :**  *Container Name* CsmHashConfig

*Container Name Multiplicity Scope / Dependency* 

configuration.

*Description* Container for configuration of a CSM hash. The container name serves as

*Description* Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

> CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SM3 0x29

a symbolic name for the identifier of a key configuration.

183 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Csm\_00131 :**  *Name* CsmHashAlgorithmMode

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOMODE\_NOT\_SET

scope: local

*Name* CsmHashAlgorithmSecondaryFamily

*SWS Item* **ECUC\_Csm\_00181 :** 

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00040 :**  *Name* CsmHashDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmHashConfig

*Description* Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Size of the input data buffer for the synchronous RTE service interface if

this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Parent Container* CsmHashConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

184 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

BSW modules use the length parameter for buffer size calculation.

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the result data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This parameter shall only be present if

CsmHashAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00282 :** 

*Parent Container* CsmHashConfig

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00284 :** 

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Name* CsmHashAlgorithmModeCustomRef

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Name* CsmHashAlgorithmFamilyCustomRef

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00130 :**  *Name* CsmHashResultLength *Parent Container* CsmHashConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

185 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmHashSecondaryAlgorithmFamily is set to

CsmHashAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00283 :** 

*Parent Container* CsmHashConfig

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*Name* CsmHashAlgorithmSecondaryFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

Driver

186 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmMacGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacGenerateConfig: EcucParamConfContainerDef

+subContainer

187 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-11 CsmMacGenerate Layout**

CsmMacGenerateAlgorithmKeyLength: EcucIntegerParamDef

CsmMacGenerateDataMaxLength: EcucIntegerParamDef

CsmMacGenerateAlgorithmMode: EcucEnumerationParamDef

CsmMacGenerateResultLength: EcucIntegerParamDef

CsmMacGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

requiresSymbolicNameValue = true

CsmMacGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmMacGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmMacGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmMacGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Csm\_00022 :**  *Container Name* CsmMacGenerate *Parent Container* CsmPrimitives

<span id="page-186-0"></span>10.2.15 **CsmMacGenerate**

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

min = 1 max = 4294967295

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Configurations of MacGenerate primitives

AUTOSAR CP R20-11

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+literal

+literal

+destination

Container for configuration of a CSM mac generation interface.

The container name serves as a symbolic name for the

identifier of a MAC generation interface.

Container for configuration of a CSM mac generation interface. The container name serves as a symbolic name for the identifier of a MAC

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Configuration Parameters* 

CsmMacGenerateConfig 1

<span id="page-187-0"></span>10.2.16 **CsmMacGenerateConfig**

*Parent Container* CsmMacGenerate

*SWS Item* **ECUC\_Csm\_00188 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmMacGenerateAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00041 :**  *Container Name* CsmMacGenerateConfig

*Container Name Multiplicity Scope / Dependency* 

generation interface.

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_EEA3 0x28 CRYPTO\_ALGOFAM\_EIA3 0x2A CRYPTO\_ALGOFAM\_POLY1305 0x2D CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C CRYPTO\_ALGOFAM\_SM3 0x29

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

188 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Csm\_00044 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00189 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmMacGenerateAlgorithmMode

scope: local

*Name* CsmMacGenerateAlgorithmSecondaryFamily

*SWS Item* **ECUC\_Csm\_00134 :** 

*Parent Container* CsmMacGenerateConfig

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* CsmMacGenerateConfig *Description* Size of the MAC key in bytes

*Name* CsmMacGenerateAlgorithmKeyLength

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

189 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Size of the input data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the result data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

this primitive is referenced by a Csm job. It may also be possible that other

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

BSW modules use the length parameter for buffer size calculation.

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00137 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00138 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacGenerateResultLength *Parent Container* CsmMacGenerateConfig

*Multiplicity Configuration* 

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateDataMaxLength

*Range* CRYPTO\_ALGOFAM\_NOT\_SET 0x00

190 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmMacGenerateAlgorithmSecondaryFamilyCustomRef

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmMacGenerateAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This parameter shall only be present if CsmMacGenerateSecondaryAlgorithmFamily is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmMacGenerateAlgorithmFamily is set to

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00287 :** 

*Parent Container* CsmMacGenerateConfig

Driver

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00286 :** 

*Parent Container* CsmMacGenerateConfig

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00285 :** 

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmMacGenerateAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

191 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*No Included Containers* 

CsmMacVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyConfig: EcucParamConfContainerDef

+subContainer

192 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-12 CsmMacVerify Layout**

CsmMacVerifyAlgorithmFamily: EcucEnumerationParamDef

CsmMacVerifyAlgorithmFamilyCustomRef: EcucReferenceDef

CsmMacVerifyAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyDataMaxLength: EcucIntegerParamDef

CsmMacVerifyCompareLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmKeyLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmMode: EcucEnumerationParamDef

CsmMacVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

requiresSymbolicNameValue = true

CsmMacVerifyAlgorithmModeCustomRef: EcucReferenceDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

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

min = 1 max = 4294967295 AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+destination

+destination

+destination

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

Container for configuration of a CSM MAC verification

the identifier of a MAC generation interface

Container for configuration of a CSM MAC verification interface. The container name serves as a symbolic name for the identifier of a MAC

interface. The container name serves as a symbolic name for

193 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Determines the algorithm family used for the crypto service. This parameter defines

<span id="page-192-0"></span>10.2.17 **CsmMacVerify**

*Configuration Parameters* 

CsmMacVerifyConfig 1

<span id="page-192-1"></span>10.2.18 **CsmMacVerifyConfig**

*Parent Container* CsmMacVerify

*SWS Item* **ECUC\_Csm\_00051 :** 

*Parent Container* CsmMacVerifyConfig

*Name* CsmMacVerifyAlgorithmFamily

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00049 :**  *Container Name* CsmMacVerifyConfig

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00023 :**  *Container Name* CsmMacVerify *Parent Container* CsmPrimitives

*Description* Configurations of MacVerify primitives

*Container Name Multiplicity Scope / Dependency* 

generation interface

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_EEA3 0x28 CRYPTO\_ALGOFAM\_EIA3 0x2A CRYPTO\_ALGOFAM\_POLY1305 0x2D CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C CRYPTO\_ALGOFAM\_SM3 0x29 CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Csm\_00193 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00195 :** 

*Parent Container* CsmMacVerifyConfig

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Name* CsmMacVerifyAlgorithmMode

*Type* EcucEnumerationParamDef

*Name* CsmMacVerifyAlgorithmKeyLength

*Description* Size of the MAC key in bytes

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

194 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency*  scope: local

*Name* CsmMacVerifyAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Size of the input MAC buffer in BITS for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

*SWS Item* **ECUC\_Csm\_00140 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00142 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00056 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyDataMaxLength

*Multiplicity Configuration* 

*Name* CsmMacVerifyCompareLength

calculation.

*Value Configuration Class Pre-compile time* X All Variants

195 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Size of the input data buffer for the synchronous RTE service interface if

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

CsmMacVerifyAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

CsmMacVerifyAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmMacVerifyAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmMacVerifyAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmMacVerifyAlgorithmSecondaryFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00290 :** 

*Parent Container* CsmMacVerifyConfig

Driver

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00289 :** 

*Parent Container* CsmMacVerifyConfig

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00288 :** 

*Parent Container* CsmMacVerifyConfig

*Class* 

*Class* 

*Class* 

*Class* 

196 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmMacVerifySecondaryAlgorithmFamily is set to

CRYPTO\_ALGOFAM\_CUSTOM.

*Scope / Dependency* scope: local

*No Included Containers* 

197 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CsmEncryptConfig: EcucParamConfContainerDef

+parameter

+parameter

CsmEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmEncryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmEncryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

> CsmEncryptAlgorithmMode: EcucEnumerationParamDef

requiresSymbolicNameValue = true

CsmEncryptAlgorithmModeCustomRef: EcucReferenceDef

CsmEncryptAlgorithmKeyLength: EcucIntegerParamDef

CsmEncryptDataMaxLength: EcucIntegerParamDef

CsmEncryptResultMaxLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+parameter

+reference

+reference

198 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-13 CsmEncrypt Layout**

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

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

CsmEncryptConfig: EcucParamConfContainerDef

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

10.2.19 **CsmEncrypt**

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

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

*SWS Item* **ECUC\_Csm\_00024 :** 

*Description* Configurations of Encryption primitives

*Container Name* CsmEncrypt *Parent Container* CsmPrimitives

+literal

+literal

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

199 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-198-0"></span>**Figure 9-14 CsmEncryptAlgorithmSecondaryFamily Layout**

AUTOSAR CP R20-11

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

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

an encryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_EEA3 0x28 CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Configuration Parameters* 

CsmEncryptConfig 1

<span id="page-199-0"></span>10.2.20 **CsmEncryptConfig**

*Parent Container* CsmEncrypt

*SWS Item* **ECUC\_Csm\_00182 :**  *Name* CsmEncryptAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmEncryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*SWS Item* **ECUC\_Csm\_00191 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmEncryptConfig

*SWS Item* **ECUC\_Csm\_00057 :**  *Container Name* CsmEncryptConfig

*Container Name MultiplicityScope / Dependency* 

interface.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

200 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* --

*Pre-compile time* X All Variants

0x09

*Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08

CRYPTO\_ALGOMODE\_XTS 0x06

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_RSAES\_-

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00060 :**  *Name* CsmEncryptAlgorithmMode

*Type* EcucEnumerationParamDef

PKCS1\_v1\_5

scope: local

*Name* CsmEncryptAlgorithmSecondaryFamily

*SWS Item* **ECUC\_Csm\_00144 :** 

*Type* EcucEnumerationParamDef

*Parent Container* CsmEncryptConfig

*Parent Container* CsmEncryptConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

201 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Size of the input plaintext buffer for the synchronous RTE service interface

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT."

*Description* Size of the result data buffer for the synchronous RTE service interface if

*Value Configuration Class Pre-compile time* X All Variants

if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size calculation.

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00146 :**  *Name* CsmEncryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00147 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptResultMaxLength

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

202 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

*Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Pre-compile time* X All Variants

dependency: This parameter shall only be present if CsmEncryptSecondaryAlgorithmFamily is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This parameter shall only be present if

CsmEncryptAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

CsmEncryptAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00293 :** 

*Parent Container* CsmEncryptConfig

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00292 :** 

*Parent Container* CsmEncryptConfig

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00291 :** 

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmEncryptAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmEncryptAlgorithmSecondaryFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

Driver

203 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

+destination

+destination

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

+literal

+literal

+literal

204 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-15 CsmDecrypt Layout**

CsmDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmDecryptDataMaxLength: EcucIntegerParamDef

CsmDecryptResultMaxLength: EcucIntegerParamDef

requiresSymbolicNameValue = true

CsmDecryptAlgorithmModeCustomRef: EcucReferenceDef

CsmDecryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmDecryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

> CsmDecryptAlgorithmMode: EcucEnumerationParamDef

min = 1 max = 4294967295

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecryptConfig: EcucParamConfContainerDef CsmDecryptAlgorithmFamily: EcucEnumerationParamDef

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

See diagram CsmDecryptAlgorithmM

ode

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CsmDecryptConfig: EcucParamConfContainerDef

CsmDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

+parameter

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

*SWS Item* **ECUC\_Csm\_00025 :** 

*Description* Configurations of Decryption primitives

*Container Name* CsmDecrypt *Parent Container* CsmPrimitives

+literal

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef *(from CryptoDrv)*

10.2.21 **CsmDecrypt**

*Configuration Parameters* 

205 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-204-0"></span>**Figure 9-16 CsmDecryptAlgorithmSecondaryFamily Layout**

AUTOSAR CP R20-11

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

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef *(from CryptoDrv)*

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

an decryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines the most significant part of the algorithm.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_EEA3 0x28 CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

CsmDecryptConfig 1

<span id="page-205-0"></span>10.2.22 **CsmDecryptConfig**

*Parent Container* CsmDecrypt

*SWS Item* **ECUC\_Csm\_00066 :**  *Name* CsmDecryptAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmDecryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*SWS Item* **ECUC\_Csm\_00067 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmDecryptConfig

*SWS Item* **ECUC\_Csm\_00064 :**  *Container Name* CsmDecryptConfig

*Container Name MultiplicityScope / Dependency* 

interface.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

206 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

0x09

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service See diagram CsmDecryptAlgorithmMode

CRYPTO\_ALGOMODE\_RSAES\_-

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00068 :**  *Name* CsmDecryptAlgorithmMode

*Type* EcucEnumerationParamDef

PKCS1\_v1\_5

scope: local

*Name* CsmDecryptAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*SWS Item* **ECUC\_Csm\_00149 :** 

*Type* EcucEnumerationParamDef

*Parent Container* CsmDecryptConfig

*Parent Container* CsmDecryptConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  *Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08

CRYPTO\_ALGOMODE\_XTS 0x06

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

207 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Size of the input ciphertext buffer for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the result data buffer for the synchronous RTE service interface if

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

BSW modules use the length parameter for buffer size calculation.

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00154 :**  *Name* CsmDecryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CsmDecryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00155 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptResultMaxLength

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

208 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

*Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmDecryptSecondaryAlgorithmFamily is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmDecryptAlgorithmFamily is set to CRYPTO\_ALGOFAM\_CUSTOM.

CsmDecryptAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00296 :** 

Driver

*Parent Container* CsmDecryptConfig

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00295 :** 

*Parent Container* CsmDecryptConfig

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00294 :** 

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmDecryptAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmDecryptAlgorithmSecondaryFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

209 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

210 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmAEADEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

> CsmAEADEncryptAlgorithmMode: EcucEnumerationParamDef

+reference +destination

CsmAEADEncryptPlaintextMaxLength: EcucIntegerParamDef

CsmAEADEncryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADEncryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmAEADEncryptAlgorithmModeCustomRef: EcucReferenceDef

+reference +destination

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmAEADEncryptKeyRef: EcucReferenceDef CsmKey: EcucParamConfContainerDef

+parameter

CsmAEADEncryptAlgorithmKeyLength: EcucIntegerParamDef

CsmAEADEncryptQueueRef: EcucReferenceDef

min = 1 max = 4294967295

+reference

+parameter

+parameter

+parameter

+parameter

CsmAEADEncryptConfig: EcucParamConfContainerDef

+subContainer

CsmAEADEncrypt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

See diagram CsmAEADEncryptAlgorithmMode

CsmAEADEncryptCiphertextMaxLength: EcucIntegerParamDef

> CsmAEADEncryptTagLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+parameter

+destination

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

See diagram CsmAEADEncryptAlgorithmFamily

+destination

+literal

+literal

+literal

+literal

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

**Figure 9-17 CsmAEADEncrypt Layout**

an encryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

<span id="page-210-0"></span>10.2.23 **CsmAEADEncrypt**

*Configuration Parameters* 

CsmAEADEncryptConfig 1

<span id="page-210-1"></span>10.2.24 **CsmAEADEncryptConfig**

*Parent Container* CsmAEADEncrypt

*SWS Item* **ECUC\_Csm\_00074 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00075 :** 

*Name* CsmAEADEncryptAlgorithmKeyLength

*Name* CsmAEADEncryptAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00072 :**  *Container Name* CsmAEADEncryptConfig

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00026 :**  *Container Name* CsmAEADEncrypt *Parent Container* CsmPrimitives

*Description* Configuration of AEAD encryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

the most significant part of the algorithm.

See diagram CsmAEADEncryptAlgorithmFamily

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_EEA3 0x28

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

211 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Parent Container* CsmAEADEncryptConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00076 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmAEADEncryptAlgorithmSecondaryFamily

*Description* Defines the secondary family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*SWS Item* **ECUC\_Csm\_00278 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmAEADEncryptAlgorithmMode

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Description* Size of the AEAD encryption key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

See diagram CsmAEADEncryptAlgorithmMode

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GCM 0x07

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_POLY1305 0x2D

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

212 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00159 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00158 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00160 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Multiplicity Configuration* 

*Class* 

*Parent Container* CsmAEADEncryptConfig

*Name* CsmAEADEncryptAssociatedDataMaxLength

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptCiphertextMaxLength

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptPlaintextMaxLength

calculation.

*Description* Size of the input associated data buffer for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the output ciphertext buffer for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the input plaintext length buffer for the synchronous RTE service

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

213 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the output tag length buffer for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ] *Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmAEADEncryptAlgorithmFamily is set to

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Csm\_00298 :** 

*Parent Container* CsmAEADEncryptConfig

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00297 :** 

*Parent Container* CsmAEADEncryptConfig

*Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00161 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAEADEncryptTagLength *Parent Container* CsmAEADEncryptConfig

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptAlgorithmModeCustomRef

*Class* 

214 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00157 :**  *Name* CsmAEADEncryptKeyRef *Parent Container* CsmAEADEncryptConfig

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00156 :**  *Name* CsmAEADEncryptQueueRef *Parent Container* CsmAEADEncryptConfig

*Type* Reference to [ CsmQueue ]

*SWS Item* **ECUC\_Csm\_00299 :** 

*Parent Container* CsmAEADEncryptConfig

Driver

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmAEADEncryptAlgorithmSecondaryFamilyCustomRef

dependency: This reference shall only be present if

CsmAEADEncryptAlgorithmMode is set to CRYPTO\_ALGOMODE\_CUSTOM.

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* This parameter refers to the key used for that encryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the queue used for that encryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmAEADEncryptSecondaryAlgorithmFamily is set to

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

*Class* 

*Class* 

*Class* 

215 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*No Included Containers* 

CsmAEADDecryptConfig: EcucParamConfContainerDef

216 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmAEADDecryptQueueRef: EcucReferenceDef

CsmAEADDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADDecryptKeyRef: EcucReferenceDef

CsmAEADDecryptCiphertextMaxLength: EcucIntegerParamDef

> CsmAEADDecryptTagLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmFamilyCustomRef: EcucReferenceDef

CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

> CsmAEADDecryptAlgorithmModeCustomRef: EcucReferenceDef

+reference +destination

min = 1 max = 4294967295

+parameter

+reference

+parameter

+parameter

+reference

+parameter

+parameter

+reference

+reference

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmAEADDecryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 AUTOSAR CP R20-11

CsmQueue: EcucParamConfContainerDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef

CsmAEADDecryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADDecryptPlaintextMaxLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

CsmAEADDecryptAlgorithmMode

See diagram CsmAEADDecryptAlgorithmFamily

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

See diagram

+destination

+parameter

+parameter

+literal

+destination

+literal

+literal

+literal

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

**Figure 9-18 CsmAEADDecrypt Layout**

an decryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

<span id="page-216-0"></span>10.2.25 **CsmAEADDecrypt**

*Configuration Parameters* 

CsmAEADDecryptConfig 1

<span id="page-216-1"></span>10.2.26 **CsmAEADDecryptConfig**

*Parent Container* CsmAEADDecrypt

*SWS Item* **ECUC\_Csm\_00082 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00083 :** 

*Name* CsmAEADDecryptAlgorithmKeyLength

*Name* CsmAEADDecryptAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00080 :**  *Container Name* CsmAEADDecryptConfig

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00027 :**  *Container Name* CsmAEADDecrypt *Parent Container* CsmPrimitives

*Description* Configuration of AEAD decryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

the most significant part of the algorithm.

See diagram CsmAEADDecryptAlgorithmFamily

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_EEA3 0x28

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

217 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Parent Container* CsmAEADDecryptConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00084 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmAEADDecryptAlgorithmSecondaryFamily

*Description* Defines the secondary family used for the crypto service

*Name* CsmAEADDecryptAssociatedDataMaxLength

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*SWS Item* **ECUC\_Csm\_00277 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00163 :** 

*Parent Container* CsmAEADDecryptConfig

*Name* CsmAEADDecryptAlgorithmMode

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Scope / Dependency* 

*Class* 

*Description* Size of the AEAD decryption key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

See diagram CsmAEADDecryptAlgorithmMode

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GCM 0x07

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_POLY1305 0x2D

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

218 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Description* Size of the input associated data buffer for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the input ciphertext buffer for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT

*Description* Size of the output plaintext length buffer for the synchronous RTE service

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptCiphertextMaxLength

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptPlaintextMaxLength

calculation.

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00165 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00162 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Multiplicity Configuration* 

*Class* 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

219 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00301 :** 

*Parent Container* CsmAEADDecryptConfig

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00300 :** 

*Parent Container* CsmAEADDecryptConfig

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00164 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAEADDecryptTagLength *Parent Container* CsmAEADDecryptConfig

calculation."

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the input tag buffer in BITS for the synchronous RTE service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmAEADDecryptAlgorithmFamily is set to

220 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* -- *Post-build time* --

dependency: This reference shall only be present if

CsmAEADDecryptAlgorithmMode is set to

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* This parameter refers to the key used for that decryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the queue used for that decryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmAEADDecryptSecondaryAlgorithmFamily is set to

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmAEADDecryptAlgorithmSecondaryFamilyCustomRef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00086 :**  *Name* CsmAEADDecryptKeyRef *Parent Container* CsmAEADDecryptConfig

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00081 :**  *Name* CsmAEADDecryptQueueRef *Parent Container* CsmAEADDecryptConfig

*Type* Reference to [ CsmQueue ]

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00302 :** 

*Parent Container* CsmAEADDecryptConfig

Driver

221 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

222 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-221-0"></span>**Figure 9-19 CsmSignatureGenerate Layout**

CsmSignatureGenerateAlgorithmMode: EcucEnumerationParamDef

requiresSymbolicNameValue = true

CsmSignatureGenerateDataMaxLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

+reference

+parameter

+parameter

+parameter

10.2.27 **CsmSignatureGenerate**

*SWS Item* **ECUC\_Csm\_00028 :** 

CsmSignatureGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmSignatureGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmSignatureGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmSignatureGenerateAlgorithmModeCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CsmSignatureGenerateAlgorithmFamily: EcucEnumerationParamDef

See diagram CsmSignatureGenerateAlgorithmFamily

CsmSignatureGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmSignatureGenerateConfig: EcucParamConfContainerDef

+subContainer

AUTOSAR CP R20-11

CsmSignatureGenerateKeyLength: EcucIntegerParamDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

> min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

CsmSignatureGenerateResultLength: EcucIntegerParamDef

min = 1 max = 4294967295

+parameter

+destination

+destination

+literal

+literal

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for

the identifier of signature generation interface.

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for the identifier of signature

*Container Name* CsmSignatureGenerate

<span id="page-222-0"></span>10.2.28 **CsmSignatureGenerateConfig**

*Container Name* CsmSignatureGenerateConfig

*Name* CsmSignatureGenerateAlgorithmFamily

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x18

*SWS Item* **ECUC\_Csm\_00087 :** 

*Parent Container* CsmSignatureGenerate

*Description* Configurations of SignatureGenerate primitives

1

generation interface.

the most significant part of the algorithm.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

See diagram CsmSignatureGenerateAlgorithmFamily

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECDSA 0x2C CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_RSA 0x16 CRYPTO\_ALGOFAM\_SM2 0x27

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmSignatureGenerateConfi

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00089 :** 

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmSignatureGenerateAlgorithmMode

*SWS Item* **ECUC\_Csm\_00091 :** 

*Included Containers* 

g

*Description* 

223 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

0x0b

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmSignatureGenerateAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Description* Determines the algorithm mode used for the crypto service

PKCS1\_v1\_5

scope: local

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00169 :** 

*Name* CsmSignatureGenerateDataMaxLength

*SWS Item* **ECUC\_Csm\_00183 :** 

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  CRYPTO\_ALGOMODE\_RSASSA\_-

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0a

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

224 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

this primitive is referenced by a Csm job. It may also be possible that other

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

BSW modules use the length parameter for buffer size calculation.

BSW modules use the length parameter for buffer size calculation.

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00170 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureGenerateResultLength *Parent Container* CsmSignatureGenerateConfig

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00090 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureGenerateKeyLength *Parent Container* CsmSignatureGenerateConfig

*Description* Size of the signature generate key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Description* Size of the input data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Size of the result data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Value Configuration Class Pre-compile time* X All Variants

225 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

configured as CRYPTO\_USE\_PORT.

*SWS Item* **ECUC\_Csm\_00303 :** 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00305 :** 

*Parent Container* CsmSignatureGenerateConfig

Driver

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00304 :** 

*Parent Container* CsmSignatureGenerateConfig

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Parent Container* CsmSignatureGenerateConfig

*Name* CsmSignatureGenerateAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureGenerateAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmSignatureGenerateAlgorithmSecondaryFamilyCustomRef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmSignatureGenerateSecondaryAlgorithmFamily is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmSignatureGenerateAlgorithmMode is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmSignatureGenerateAlgorithmFamily is set to

226 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

227 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-20 CsmSignatureVerify Layout**

CsmSignatureVerifyAlgorithmFamily: EcucEnumerationParamDef

See diagram CsmSignatureVerifyAlgorithmFamily

CsmSignatureVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmSignatureVerifyAlgorithmFamilyCustomRef: EcucReferenceDef

CsmSignatureVerifyAlgorithmModeCustomRef: EcucReferenceDef

CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

CsmSignatureVerifyAlgorithmMode: EcucEnumerationParamDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmSignatureVerifyDataMaxLength: EcucIntegerParamDef

CsmSignatureVerifyKeyLength: EcucIntegerParamDef

CsmSignatureVerifyCompareLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

CsmSignatureVerifyConfig: EcucParamConfContainerDef

+subContainer

CsmSignatureVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

+destination

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for

the identifier of signature verification interface.

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for the identifier of signature

<span id="page-227-0"></span>10.2.29 **CsmSignatureVerify**

*Configuration Parameters* 

CsmSignatureVerifyConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00029 :**  *Container Name* CsmSignatureVerify *Parent Container* CsmPrimitives

<span id="page-227-1"></span>10.2.30 **CsmSignatureVerifyConfig**

*SWS Item* **ECUC\_Csm\_00094 :**  *Container Name* CsmSignatureVerifyConfig

*Parent Container* CsmSignatureVerify

*Name* CsmSignatureVerifyAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00096 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmSignatureVerifyAlgorithmMode

*SWS Item* **ECUC\_Csm\_00098 :** 

*Parent Container* CsmSignatureVerifyConfig

*Description* Configurations of SignatureVerify primitives

verification interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x18

See diagram CsmSignatureVerifyAlgorithmFamily

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECDSA 0x2C CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_RSA 0x16 CRYPTO\_ALGOFAM\_SM2 0x27

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Container Name Multiplicity Scope / Dependency* 

228 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

0x0B

*Description* Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_RSASSA\_-

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0A

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

PKCS1\_v1\_5

scope: local

*Name* CsmSignatureVerifyAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*SWS Item* **ECUC\_Csm\_00172 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

229 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Csm\_00176 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00192 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureVerifyKeyLength *Parent Container* CsmSignatureVerifyConfig

*Description* Size of the signature verify key in bytes

*Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00175 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyDataMaxLength

*Multiplicity Configuration* 

*Class* 

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyCompareLength

calculation.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Size of the input signature buffer for the synchronous RTE service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Size of the input data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

interface if this primitive is referenced by a Csm job. It may also be possible that other BSW modules use the length parameter for buffer size

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

this primitive is referenced by a Csm job. It may also be possible that other

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

BSW modules use the length parameter for buffer size calculation.

230 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureVerifyAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureVerifyAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00308 :** 

*Parent Container* CsmSignatureVerifyConfig

Driver

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00307 :** 

*Parent Container* CsmSignatureVerifyConfig

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00306 :** 

*Parent Container* CsmSignatureVerifyConfig

*Link time* -- *Post-build time* --

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmSignatureVerifyAlgorithmSecondaryFamilyCustomRef

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmSignatureVerifyAlgorithmMode is set to

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmSignatureVerifySecondaryAlgorithmFamily is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmSignatureVerifyAlgorithmFamily is set to

231 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*No Included Containers* 

CsmRandomGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmRandomGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CsmRandomGenerateConfig: EcucParamConfContainerDef

+subContainer

232 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-21 CsmRandomGenerate Layout**

CsmRandomGenerateResultLength: EcucIntegerParamDef

CsmRandomGenerateAlgorithmMode: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmModeCustomRef: EcucReferenceDef

CsmRandomGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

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

+literal

+literal

+literal

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of

a random generator configuration.

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of a random generator

<span id="page-232-0"></span>10.2.31 **CsmRandomGenerate**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmRandomGenerateConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00031 :**  *Container Name* CsmRandomGenerate

<span id="page-232-1"></span>10.2.32 **CsmRandomGenerateConfig**

*SWS Item* **ECUC\_Csm\_00103 :** 

*Parent Container* CsmRandomGenerate

*SWS Item* **ECUC\_Csm\_00105 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

*Container Name* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmFamily

configuration.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_EEA3 0x28 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B

*Description* Configurations of RandomGenerate primitives

*Container Name Multiplicity Scope / Dependency* 

233 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SM3 0x29

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

scope: local

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmRandomGenerateAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the algorithm family used for the crypto service

*SWS Item* **ECUC\_Csm\_00178 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmRandomGenerateAlgorithmMode

*SWS Item* **ECUC\_Csm\_00107 :** 

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

234 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* 

*Class* 

*Class* 

*Class* 

scope: local

*SWS Item* **ECUC\_Csm\_00106 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00310 :** 

*Parent Container* CsmRandomGenerateConfig

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00309 :** 

*Parent Container* CsmRandomGenerateConfig

*Multiplicity Configuration* 

*Name* CsmRandomGenerateResultLength *Parent Container* CsmRandomGenerateConfig

*Description* Size of the result data buffer for the synchronous RTE service interface if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configured as CRYPTO\_USE\_PORT.

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmRandomGenerateAlgorithmFamily is set to

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmRandomGenerateAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmRandomGenerateAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

this primitive is referenced by a Csm job. It may also be possible that other

dependency: This parameter is only relevant if CsmJobInterfaceUsePort is

BSW modules use the length parameter for buffer size calculation

235 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

dependency: This reference shall only be present if

CsmRandomGenerateAlgorithmMode is set to

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmRandomGenerateSecondaryAlgorithmFamily is set to

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmRandomGenerateAlgorithmSecondaryFamilyCustomRef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00311 :** 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*Parent Container* CsmRandomGenerateConfig

Driver

236 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+literal

+literal

+destination

+destination

+destination

CsmJobKeySetValidAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeySetValidAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+reference

+reference

10.2.33 **CsmJobKeySetValid**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00196 :**  *Container Name* CsmJobKeySetValid *Parent Container* CsmPrimitives

*Description* Configurations of KeySetValid primitives

*Container Name Multiplicity Scope / Dependency* 

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

> CsmJobKeySetValidAlgorithmMode: EcucEnumerationParamDef

CsmJobKeySetValidAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeySetValidAlgorithmModeCustomRef: EcucReferenceDef

<span id="page-236-0"></span>**Figure 9-22 CsmJobKeySetValid Layout**

CsmJobKeySetValid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetValidConfig: EcucParamConfContainerDef

+subContainer

237 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

AUTOSAR CP R20-11

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM key set valid operation. The container name serves as a symbolic name for the

name serves as a symbolic name for the identifier of a key configuration.

identifier of a key configuration.

*Description* Container for configuration of a CSM key set valid operation. The container

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service.

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the secondary algorithm family used for the crypto service.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmJobKeySetValidAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

CsmJobKeySetValidConfig 1

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

<span id="page-237-0"></span>10.2.34 **CsmJobKeySetValidConfig**

*SWS Item* **ECUC\_Csm\_00204 :**  *Container Name* CsmJobKeySetValidConfig

*Parent Container* CsmJobKeySetValid

*Name* CsmJobKeySetValidAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00328 :** 

*Parent Container* CsmJobKeySetValidConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobKeySetValidAlgorithmMode

*SWS Item* **ECUC\_Csm\_00329 :** 

*Parent Container* CsmJobKeySetValidConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00340 :** 

*Parent Container* CsmJobKeySetValidConfig

238 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00330 :** 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00332 :** 

*Parent Container* CsmJobKeySetValidConfig

Driver

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00331 :** 

*Parent Container* CsmJobKeySetValidConfig

*Multiplicity Configuration* 

*Parent Container* CsmJobKeySetValidConfig

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmJobKeySetValidAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobKeySetValidAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmJobKeySetValidAlgorithmSecondaryFamilyCustomRef

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeySetValidAlgorithmMode is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeySetValidAlgorithmFamily is set to

239 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

+literal

+literal

+destination

+destination

+literal

+literal

+destination

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*No Included Containers* 

CsmJobKeySetInvalid: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeySetInvalidConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

> CsmJobKeySetInvalidAlgorithmMode: EcucEnumerationParamDef

CsmJobKeySetInvalidAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeySetInvalidAlgorithmModeCustomRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+literal

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+literal

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

dependency: This reference shall only be present if CsmJobKeySetValidSecondaryAlgorithmFamily is set to

CsmJobKeySetInvalidAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeySetInvalidAlgorithmSecondaryFamily: EcucEnumerationParamDef

240 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-23 CsmJobKeySetInvalid Layout**

AUTOSAR CP R20-11

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

<span id="page-240-0"></span>10.2.35 **CsmJobKeySetInvalid**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00333 :**  *Container Name* CsmJobKeySetInvalid

<span id="page-240-1"></span>10.2.36 **CsmJobKeySetInvalidConfig**

*SWS Item* **ECUC\_Csm\_00334 :** 

*Parent Container* CsmJobKeySetInvalid

*SWS Item* **ECUC\_Csm\_00335 :** 

*Parent Container* CsmJobKeySetInvalidConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobKeySetInvalidAlgorithmMode

*SWS Item* **ECUC\_Csm\_00336 :** 

*Parent Container* CsmJobKeySetInvalidConfig

*Type* EcucEnumerationParamDef

*Container Name* CsmJobKeySetInvalidConfig

*Name* CsmJobKeySetInvalidAlgorithmFamily

*Description* Configurations of KeySetInvalid primitives

CsmJobKeySetInvalidConfig 1 Container for configuration of a CSM key set invalid operation.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Container for configuration of a CSM key set invalid operation.

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service.

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Container Name Multiplicity Scope / Dependency* 

241 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency*  scope: local

*Name* CsmJobKeySetInvalidAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the secondary algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmJobKeySetInvalidAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobKeySetInvalidAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmJobKeySetInvalidAlgorithmSecondaryFamilyCustomRef

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeySetInvalidAlgorithmMode is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeySetInvalidAlgorithmFamily is set to

*SWS Item* **ECUC\_Csm\_00341 :** 

*Parent Container* CsmJobKeySetInvalidConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00337 :** 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00338 :** 

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00339 :** 

*Parent Container* CsmJobKeySetInvalidConfig

*Multiplicity Configuration* 

*Parent Container* CsmJobKeySetInvalidConfig

242 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Parent Container* CsmJobKeySetInvalidConfig

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

Driver

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeySetInvalidAlgorithmSecondaryFamily is set to

243 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmJobRandomSeed: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeedAlgorithmMode: EcucEnumerationParamDef

CsmJobRandomSeedConfig: EcucParamConfContainerDef

+subContainer

244 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-243-0"></span>**Figure 9-24 CsmJobRandomSeed Layout**

CsmJobRandomSeedAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobRandomSeedAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobRandomSeedAlgorithmModeCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

10.2.37 **CsmJobRandomSeed**

*SWS Item* **ECUC\_Csm\_00197 :** 

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmJobRandomSeedAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

requiresSymbolicNameValue = true

AUTOSAR CP R20-11

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

+literal

+literal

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

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM Ramdom Seed

the identifier of a random seed configuration.

Container for configuration of a CSM random seed operation. The container name serves as a symbolic name for the identifier of a random

operation. The container name serves as a symbolic name for

*Container Name* CsmJobRandomSeed

<span id="page-244-0"></span>10.2.38 **CsmJobRandomSeedConfig**

*SWS Item* **ECUC\_Csm\_00261 :** 

*Parent Container* CsmJobRandomSeed

*SWS Item* **ECUC\_Csm\_00206 :** 

*Parent Container* CsmJobRandomSeedConfig

*Type* EcucEnumerationParamDef

*Container Name* CsmJobRandomSeedConfig

*Name* CsmJobRandomSeedAlgorithmFamily

seed configuration.

*Description* Determines the algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_DRBG 0x20 CRYPTO\_ALGOFAM\_EEA3 0x28 CRYPTO\_ALGOFAM\_FIPS186 0x21 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Description* Configurations of RandomSeed primitives

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmJobRandomSeedConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

245 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_SM3 0x29

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06

*Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

scope: local

*Name* CsmJobRandomSeedAlgorithmMode

*SWS Item* **ECUC\_Csm\_00208 :** 

*Parent Container* CsmJobRandomSeedConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobRandomSeedAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Description* Determines the algorithm family used for the crypto service.

*SWS Item* **ECUC\_Csm\_00210 :** 

*Parent Container* CsmJobRandomSeedConfig

*Type* EcucEnumerationParamDef

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

246 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Link time* -- *Post-build time* --

*Name* CsmJobRandomSeedAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobRandomSeedAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmJobRandomSeedAlgorithmSecondaryFamilyCustomRef

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

dependency: This parameter shall only be present if CsmJobRandomSeedAlgorithmMode is set to

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobRandomSeedAlgorithmFamily is set to

*Post-Build Variant Value* false

scope: local

*SWS Item* **ECUC\_Csm\_00312 :** 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Csm\_00314 :** 

*Parent Container* CsmJobRandomSeedConfig

Driver

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00313 :** 

*Parent Container* CsmJobRandomSeedConfig

*Multiplicity Configuration* 

*Parent Container* CsmJobRandomSeedConfig

*Configuration* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

247 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Description* Reference to a customer specific algorithm family container in the Crypto

*Pre-compile time* X All Variants

dependency: This parameter shall only be present if CsmJobRandomSeedSecondaryAlgorithmFamily is set to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*No Included Containers* 

*Scope / Dependency* scope: local

*Class* 

248 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+literal

+literal

+literal

+literal

+literal

+destination

+destination

CsmJobKeyDerive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyDeriveAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyDeriveAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyDeriveConfig: EcucParamConfContainerDef

+subContainer

+parameter

249 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-25 CsmJobKeyDerive Layout**

CsmJobKeyDeriveAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeyDeriveAlgorithmModeCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

AUTOSAR CP R20-11

CRYPTO\_ALGOMODE\_CMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_HKDF: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM key derive operation. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM key derive operation. The container

name serves as a symbolic name for the identifier of a key derive

a key derive configuration.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

<span id="page-249-0"></span>10.2.39 **CsmJobKeyDerive**

*Configuration Parameters* 

CsmJobKeyDeriveConfig 1

<span id="page-249-1"></span>10.2.40 **CsmJobKeyDeriveConfig**

*Parent Container* CsmJobKeyDerive

*SWS Item* **ECUC\_Csm\_00215 :** 

*Parent Container* CsmJobKeyDeriveConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobKeyDeriveAlgorithmMode

*SWS Item* **ECUC\_Csm\_00216 :** 

*Parent Container* CsmJobKeyDeriveConfig

*Type* EcucEnumerationParamDef

*Name* CsmJobKeyDeriveAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00213 :**  *Container Name* CsmJobKeyDeriveConfig

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00198 :**  *Container Name* CsmJobKeyDerive *Parent Container* CsmPrimitives

*Description* Configurations of KeyDerive primitives

*Container Name Multiplicity Scope / Dependency* 

configuration.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_HKDF 0x2B CRYPTO\_ALGOFAM\_KDFX963 0x25 CRYPTO\_ALGOFAM\_PBKDF2 0x24

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

250 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11

CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

scope: local

*Name* CsmJobKeyDeriveAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Description* Determines the algorithm family used for the crypto service.

*SWS Item* **ECUC\_Csm\_00218 :** 

*Parent Container* CsmJobKeyDeriveConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00315 :** 

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Parent Container* CsmJobKeyDeriveConfig

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

251 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Name* CsmJobKeyDeriveAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobKeyDeriveAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* dependency: This reference shall only be present if

*Name* CsmJobKeyDeriveAlgorithmSecondaryFamilyCustomRef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity Configuration* 

*Class* 

*Class*

*SWS Item* **ECUC\_Csm\_00316 :** 

*SWS Item* **ECUC\_Csm\_00317 :** 

*Parent Container* CsmJobKeyDeriveConfig

Driver

*Parent Container* CsmJobKeyDeriveConfig

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

CsmJobKeyDeriveAlgorithmMode is set to

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeyDeriveSecondaryAlgorithmFamily is set to

dependency: This reference shall only be present if

CsmJobKeyDeriveAlgorithmFamily is set to

252 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+destination

+destination

+literal

+destination

+literal

+literal

+literal

+literal

+literal

+literal

CsmJobKeyGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyGenerateConfig: EcucParamConfContainerDef

+subContainer

253 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-26 CsmJobKeyGenerate Layout**

CsmJobKeyGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyGenerateAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

CsmJobKeyGenerateAlgorithmModeCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

CsmJobKeyGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmJobKeyGenerateAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET AUTOSAR CP R20-11

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)*

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)* CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef *(from CryptoDrv)*

Container for configuration of a CSM key generate operation. The container name serves as a symbolic name for the

identifier of a key generate configuration.

Container for configuration of a CSM key generate operation. The container name serves as a symbolic name for the identifier of a key

<span id="page-253-0"></span>10.2.41 **CsmJobKeyGenerate**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmJobKeyGenerateConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00199 :**  *Container Name* CsmJobKeyGenerate

<span id="page-253-1"></span>10.2.42 **CsmJobKeyGenerateConfig**

*SWS Item* **ECUC\_Csm\_00220 :**  *Container Name* CsmJobKeyGenerateConfig

*Parent Container* CsmJobKeyGenerate

*Name* CsmJobKeyGenerateAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00222 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobKeyGenerateAlgorithmMode

*SWS Item* **ECUC\_Csm\_00223 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Type* EcucEnumerationParamDef

*Description* Configurations of KeyGenerate primitives

generate configuration.

the most significant part of the algorithm.

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECCSEC 0x1f CRYPTO\_ALGOFAM\_ECDH 0x2F CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_X25519 0x2E

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOFAM\_ECCANSI 0x1e

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

254 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Name* CsmJobKeyGenerateAlgorithmFamilyCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobKeyGenerateAlgorithmModeCustomRef

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* --

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerateAlgorithmFamily is set to

*Pre-compile time* X All Variants

*Default value* CRYPTO\_ALGOMODE\_NOT\_SET

scope: local

*Name* CsmJobKeyGenerateAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the algorithm family used for the crypto service.

*SWS Item* **ECUC\_Csm\_00225 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00318 :** 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00319 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Multiplicity Configuration* 

*Parent Container* CsmJobKeyGenerateConfig

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

255 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerateSecondaryAlgorithmFamily is set to

*Name* CsmJobKeyGenerateAlgorithmSecondaryFamilyCustomRef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Value Configuration Class Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeyGenerateAlgorithmMode is set to

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Csm\_00320 :** 

*Parent Container* CsmJobKeyGenerateConfig

Driver

256 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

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

+literal

+literal

+literal

CsmJobKeyExchangeCalcPubValAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubVal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcPubValConfig: EcucParamConfContainerDef

+subContainer

257 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-27 CsmJobKeyExchangeCalcPubVal Layout**

CsmJobKeyExchangeCalcPubValAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustomRef: EcucReferenceDef

+reference +destination

CsmJobKeyExchangeCalcPubValAlgorithmModeCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef *(from CryptoDrv)*

*(from CryptoDrv)* CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

Container for configuration of a CSM

JobKeyExchangeCalcPubVal. The container name serves as a symbolic name for the identifier of a key

<span id="page-257-0"></span>10.2.43 **CsmJobKeyExchangeCalcPubVal**

*Container Name* CsmJobKeyExchangeCalcPubVal

*Description* Configurations of KeyExchangeCalcPubVal primitives

1

configuration.

Container for configuration of a CSM JobKeyExchangeCalcPubVal. The container name serves as a symbolic name for the identifier of a key

*Container Name Multiplicity Scope / Dependency* 

<span id="page-257-1"></span>10.2.44 **CsmJobKeyExchangeCalcPubValConfig**

*Container Name* CsmJobKeyExchangeCalcPubValConfig

configuration.

*Name* CsmJobKeyExchangeCalcPubValAlgorithmFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmJobKeyExchangeCalcPubValAlgorithmMode

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Description* Determines the algorithm mode used for the crypto service

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_DH 0x26 CRYPTO\_ALGOFAM\_ECDH 0x2F CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Parent Container* CsmJobKeyExchangeCalcPubVal

*SWS Item* **ECUC\_Csm\_00226 :** 

*SWS Item* **ECUC\_Csm\_00200 :** 

*Parent Container* CsmPrimitives

CsmJobKeyExchangeCalcPubValConfi

*Configuration Parameters* 

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00227 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00229 :** 

*Type* EcucEnumerationParamDef

258 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_ECCANSI 0x1e CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECCSEC 0x1f CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_X25519 0x2E

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustomRef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Name* CsmJobKeyExchangeCalcPubValAlgorithmModeCustomRef

*Link time* -- *Post-build time* --

*Link time* --

*Description* Reference to a customer specific algorithm mode custom container

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

*Description* Reference to a customer specific algorithm family custom container

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmJobKeyExchangeCalcPubValAlgorithmFamily is set to

*Pre-compile time* X All Variants

*Name* CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00322 :** 

*Multiplicity Configuration* 

scope: local

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*SWS Item* **ECUC\_Csm\_00231 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00321 :** 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

259 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustomRef

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmJobKeyExchangeCalcPubValSecondaryAlgorithmFamily is set to

dependency: This parameter shall only be present if CsmJobKeyExchangeCalcPubValAlgorithmMode is set to

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Csm\_00323 :** 

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Value Configuration Class Pre-compile time* X All Variants

Driver

260 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CsmJobKeyExchangeCalcSecretAlgorithmFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecret: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcSecretConfig: EcucParamConfContainerDef

+parameter

+parameter

+subContainer

261 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

**Figure 9-28 CsmJobKeyExchangeCalcSecret Layout**

CsmJobKeyExchangeCalcSecretAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcSecretAlgorithmModeCustomRef: EcucReferenceDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

AUTOSAR CP R20-11

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

*(from CryptoDrv)* CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef *(from CryptoDrv)* CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef *(from CryptoDrv)*

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from CryptoDrv)*

CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+literal

+literal

+literal

+literal

+destination

*(from CryptoDrv)*

Container for configuration of a CSM

Container for configuration of a CSM JobKeyExchangeCalcSecret. The container name serves as a symbolic name for the identifier of a

JobKeyExchangeCalcSecret. The container name serves as a symbolic name for the identifier of a JobKeyExchangeCalcSecret configuration.

<span id="page-261-0"></span>10.2.45 **CsmJobKeyExchangeCalcSecret**

*Container Name* CsmJobKeyExchangeCalcSecret

*Description* Configurations of KeyExchangeCalcSecret primitives

1

JobKeyExchangeCalcSecret configuration.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-261-1"></span>10.2.46 **CsmJobKeyExchangeCalcSecretConfig**

*Container Name* CsmJobKeyExchangeCalcSecretConfig

*Name* CsmJobKeyExchangeCalcSecretAlgorithmFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmJobKeyExchangeCalcSecretAlgorithmMode

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Description* Determines the algorithm mode used for the crypto service

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_DH 0x26 CRYPTO\_ALGOFAM\_ECDH 0x2F CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Parent Container* CsmJobKeyExchangeCalcSecret

*SWS Item* **ECUC\_Csm\_00234 :** 

*SWS Item* **ECUC\_Csm\_00201 :** 

*Parent Container* CsmPrimitives

CsmJobKeyExchangeCalcSecretConfi

*Configuration Parameters* 

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00235 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00237 :** 

*Type* EcucEnumerationParamDef

262 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_ECCANSI 0x1e CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECCSEC 0x1f CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_X25519 0x2E

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustomRef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Description* Reference to a customer specific algorithm mode custom container

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmModeCustom ]

*Pre-compile time* X All Variants

*Name* CsmJobKeyExchangeCalcSecretAlgorithmModeCustomRef

*Link time* -- *Post-build time* --

*Link time* --

*Description* Reference to a customer specific algorithm family custom container

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Pre-compile time* X All Variants

dependency: This reference shall only be present if CsmJobKeyExchangeCalcSecretAlgorithmFamily is set to

*Pre-compile time* X All Variants

*Name* CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00325 :** 

*Multiplicity Configuration* 

scope: local

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*SWS Item* **ECUC\_Csm\_00239 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00324 :** 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

263 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

*Post-build time* --

CRYPTO\_ALGOMODE\_CUSTOM.

*Name* CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustomRef

*Description* Reference to a customer specific algorithm family container in the Crypto

*Type* Symbolic name reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM.

*Pre-compile time* X All Variants

dependency: This reference shall only be present if

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 9-29 CsmCallbacks Layout**

+subContainer +parameter

CsmJobKeyExchangeCalcSecretSecondaryAlgorithmFamily is set to

dependency: This reference shall only be present if CsmJobKeyExchangeCalcSecretAlgorithmMode is set to

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-263-0"></span>10.2.47 **CsmCallbacks**

*Parent Container* Csm

<span id="page-263-1"></span>10.2.48 **CsmCallback**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00008 :**  *Container Name* CsmCallbacks

*SWS Item* **ECUC\_Csm\_00109 :** 

*Container Name* CsmCallback *Parent Container* CsmCallbacks

*Description* Container for callback function configurations

*Container Name Multiplicity Scope / Dependency* 

*Class* 

*SWS Item* **ECUC\_Csm\_00326 :** 

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Value Configuration Class Pre-compile time* X All Variants

Driver

264 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager

CsmCallback 0..\* Container for configuration of a callback function

AUTOSAR CP R20-11

CsmCallbackFunc: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

*Description* Container for configuration of a callback function

asynchronously.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Callback function to be called if an asynchronous operation has finished.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

The corresponding job has to be configured to be processed

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Scope / Dependency* scope: local

<span id="page-264-0"></span>**10.3Published Information**

*SWS Item* **ECUC\_Csm\_00110 :**  *Name* CsmCallbackFunc *Parent Container* CsmCallback

*Type* EcucFunctionNameDef

*Class* 

*Class* 

265 of 265 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager