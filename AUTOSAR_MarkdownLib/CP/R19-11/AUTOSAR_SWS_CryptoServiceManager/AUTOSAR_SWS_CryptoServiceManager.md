Bringing return values of all services

added functionality and description

and interfaces to one line

Callback notification modified

Changed Document Status from

Added definition for asymmetric key

Error fixing and consistency

 Introduced crypto job concept Introduced key management

 Removed Cry\_XXX functions from the Csm and introduced two new layers in the crypto stack: Crypto Interface (CryIf) and Crypto Driver

of elliptic curves

Editorial changes

formats

concept

(Crypto)

improvements Editorial changes

Final to published

 Client-Server-Interfaces Csm<Service>\_{Config} corrected CS interfaces removal of references to CryptoAbstractionLibrary

1 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Crypto Service

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 402

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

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

2 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

3 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

4 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

10.2.17 CsmMacVerifyConfig [........................................................................](#page-176-0) 177 10.2.18 [CsmEncrypt.......................................................................................](#page-180-0) 181 10.2.19 CsmEncryptConfig [............................................................................](#page-181-0) 182 10.2.20 CsmDecrypt [......................................................................................](#page-186-0) 187 10.2.21 [CsmDecryptConfig............................................................................](#page-186-1) 187 10.2.22 [CsmAEADEncrypt.............................................................................](#page-191-0) 192 10.2.23 CsmAEADEncryptConfig [..................................................................](#page-191-1) 192 10.2.24 [CsmAEADDecrypt.............................................................................](#page-196-0) 197 10.2.25 CsmAEADDecryptConfig [..................................................................](#page-196-1) 197 10.2.26 CsmSignatureGenerate [....................................................................](#page-202-0) 203 10.2.27 CsmSignatureGenerateConfig [..........................................................](#page-202-1) 203 10.2.28 CsmSignatureVerify [..........................................................................](#page-208-0) 209 10.2.29 [CsmSignatureVerifyConfig................................................................](#page-208-1) 209 10.2.30 CsmRandomGenerate [......................................................................](#page-214-0) 215 10.2.31 [CsmRandomGenerateConfig............................................................](#page-214-1) 215 10.2.32 CsmJobKeySetValid [.........................................................................](#page-217-0) 218 10.2.33 CsmJobKeySetValidConfig [...............................................................](#page-217-1) 218 10.2.34 CsmJobRandomSeed [.......................................................................](#page-220-0) 221 10.2.35 [CsmJobRandomSeedConfig.............................................................](#page-220-1) 221 10.2.36 CsmJobKeyDerive [............................................................................](#page-223-0) 224 10.2.37 CsmJobKeyDeriveConfig [..................................................................](#page-224-0) 225 10.2.38 [CsmJobKeyGenerate........................................................................](#page-226-0) 227 10.2.39 [CsmJobKeyGenerateConfig..............................................................](#page-227-0) 228 10.2.40 [CsmJobKeyExchangeCalcPubVal](#page-229-0) .................................................... 230 10.2.41 [CsmJobKeyExchangeCalcPubValConfig..........................................](#page-230-0) 231 10.2.42 CsmJobKeyExchangeCalcSecret [.....................................................](#page-233-0) 234 10.2.43 [CsmJobKeyExchangeCalcSecretConfig](#page-234-0) ........................................... 235 10.2.44 CsmCallbacks [...................................................................................](#page-236-0) 237 10.2.45 [CsmCallback.....................................................................................](#page-236-1) 237 10.3 [Published Information...............................................................................](#page-237-0) 238

7 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

8 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

contained in the AUTOSAR glossary [\[13\]](#page-10-1), are listed in this chapter.

AEAD Authenticated Encryption with Associated Data

9 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Operation An operation of a crypto primitive declares what part of the crypto

'algorithmmode' (e.g. ECB, CBC, etc).

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

The key types are typically pre-configured by the vendor of the

In the Crypto Driver, the key refers a specific key type.

It can also be used to configure the behaviour oft he key

realized in a Crypto Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, etc.), and a

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

Job A Job is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a reference channel. Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Primitive A primitive is an instance of a configured cryptographic algorithm

Driver are independent of each other.

Key A Key can be referenced by a job in the Csm.

Key Type A key type consists of refers to key elements.

management functions.

Crypto Driver.

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive,

UPDATE Operation indicates, that the crypto primitive expect input data. An update operation may provide

FINISH Operation indicates, that after this part all data are fed

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation\_mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

completely and the crypto primitive can finalize the calculations. A finish operation may provide final

The job is not processed immediately when calling a corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

The job is processed immediately when calling a corresponding function. When the function returns, a

document: A service is a type of operation that has a published specification of interface and behavior, involving a contract between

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

it shall cancel all previous requests perform necessary initializations and checks if the crypto primitive can be

10 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

11 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

[16] Specification of the Crypto Driver AUTOSAR\_SWS\_CryptoDriver.pdf

**3.2 Related standards and norms**

<span id="page-11-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-1"></span>**3.3 Related specification**

[17] General Specification of Basic Software Modules

[18] IEC 7498-1 The Basic Model, IEC Norm, 1994

General), which is also valid for Crypto Service Manager.

required specification for Crypto Service Manager.

Curves and Curve Generation, 2010

<span id="page-11-2"></span>[19] IETF RFC5639 Elliptic Curve Cryptography (ECC) Brainpool Standard

<span id="page-11-3"></span>[20] IETF RFC6637 Elliptic Curve Cryptography (ECC) in OpenPGP, 2012

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and

12 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-12-0"></span>**4 Constraints and Assumptions**

**4.2 Applicability to Car Domains**

**4.3 Security Implications**

Some type definitions of CSM start with the Prefix "CRYPTO\_" which will violate SRS\_BSW\_00305. This will be harmonized in release 4.3.1. Nevertheless due to the

There is no user management in place, which prevents non-authorized access on any of CSM's services. This means, that if any access protection is needed such must be implemented by the application and the served (by CSM) cryptographic

library modules; access protection is not target of the CSM.

<span id="page-12-2"></span>constraint [constr\_1050] part 1 the ports are still consider to be compatible.

<span id="page-12-1"></span>**4.1 Limitations**

<span id="page-12-3"></span>n.a.

13 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-13-0"></span>**5 Dependencies to other Modules**

⌋(SRS\_CryptoStack\_00082)

⌋(SRS\_CryptoStack\_00082)

service.

⌋()

<span id="page-13-1"></span>exchange, etc.

**5.1 File Structure**

<span id="page-13-2"></span>5.1.1 **Code File Structure**

**[SWS\_Csm\_00001]** ⌈The CSM shall be able to access the cryptographic interface (CRYIF), which is implemented according to the cryptographic interface specification.

**[SWS\_Csm\_00506]** ⌈The CSM module shall use the interfaces of the CRYIF with the

The incorporated cryptographic library modules or hardware extensions of the Crypto Driver provide the cryptographic routines, e.g. SHA-1, RSA, AES, Diffie-Hellman key-

underlying Crypto Drivers (CRYPTO) to calculate the result of a cryptographic

**[SWS\_Csm\_00002]** ⌈The code file structure shall not be defined within this specification completely. The CSM module shall consist of the following parts:

14 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

15 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

16 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00934, SWS\_Csm\_00935, SWS\_Csm\_00936, SWS\_Csm\_00943, SWS\_Csm\_00946, SWS\_Csm\_01042, SWS\_Csm\_01074, SWS\_Csm\_01075, SWS\_Csm\_01077, SWS\_Csm\_01078, SWS\_Csm\_01079, SWS\_Csm\_01906, SWS\_Csm\_01910, SWS\_Csm\_01915, SWS\_Csm\_01920, SWS\_Csm\_01921, SWS\_Csm\_01922, SWS\_Csm\_01923, SWS\_Csm\_01924, SWS\_Csm\_01925, SWS\_Csm\_01926, SWS\_Csm\_01927, SWS\_Csm\_01928, SWS\_Csm\_09000, SWS\_Csm\_91023, SWS\_Csm\_91051, SWS\_Csm\_91052, SWS\_Csm\_91053, SWS\_Csm\_91054, SWS\_Csm\_91055, SWS\_Csm\_91056, SWS\_Csm\_91057, SWS\_Csm\_91058, SWS\_Csm\_91059, SWS\_Csm\_91060, SWS\_Csm\_91061,

SWS\_Csm\_00934, SWS\_Csm\_01042, SWS\_Csm\_91023, SWS\_Csm\_91062

SWS\_Csm\_91001, SWS\_Csm\_91043,

SWS\_Csm\_91062

SWS\_Csm\_91044

SWS\_Csm\_01010

SWS\_Csm\_00956

SWS\_Csm\_00186

SRS\_CryptoStack\_00091 The CSM shall provide one

SRS\_CryptoStack\_00095 The Crypto Driver module

SRS\_CryptoStack\_00102 The priority of a user and its

SWS\_BSW\_00050 Check parameters passed to

SRS\_CryptoStack\_00103 The Crypto Stack shall

Provide--Port for each

SRS\_CryptoStack\_00100 Synchronous Job Processing SWS\_Csm\_01049 SRS\_CryptoStack\_00101 Asynchronous Job Processing SWS\_Csm\_01049

static configuration

shall strictly separate error and status information

crypto jobs shall be defined by

provide an interface for the derivation of symmetric keys

SRS\_CrytptoStack\_00028 - SWS\_Csm\_00966, SWS\_Csm\_00967

SRS\_Csm\_00066 - SWS\_Csm\_00691, SWS\_Csm\_01905

SRS\_CryptoStack\_00906 - SWS\_Csm\_00947 SRS\_CryptoStack\_01076 - SWS\_Csm\_01083

SRS\_CrytptoStack\_00029 - SWS\_Csm\_00959

Initialization functions

SWS\_BSW\_00216 - SWS\_Csm\_01085

configuration

17 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-3"></span><span id="page-17-1"></span>**7.1 Basic Architecture Guidelines**

of the CSM module in the following sections.

<span id="page-17-2"></span>over the CRYIF.

⌋()

time.

**7.2 General Behavior**

18 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00016]** ⌈ For each job just one instance shall be processed by CSM at a

**[SWS\_Csm\_00941]** ⌈A job is an instance of a configurated cryptographic primitive.

**Figure 7-1 AUTOSAR Layered View with CSM**

The starting point for the description of the design of the CSM module is the

[7-1.](#page-17-3) The Service Layer is the highest layer of the Basic Software. Its task is to provide basic services for application and basic software modules, i.e. it offers the most relevant functionalities for application software and basic software modules. CSM is a service that provides cryptography functionality, based on a crypto driver which relies on a software library or on a hardware module. Also, mixed setups with multiple crypto drivers are possible. The CSM accesses the different CryptoDrivers

CSM module architecture on the basis of the AUTOSAR layered software

AUTOSAR Layered Software Architecture (see [Figure 7-1\)](#page-17-3). The description of the

architecture shall help to understand the specification of interfaces and functionalities

The architecture of AUTOSAR consists of several layers which can be seen in [Figure](#page-17-3) 

⌋()

jobs.

⌋()

⌋()

<span id="page-18-0"></span>⌋()

⌋(SRS\_CryptoStack\_00009)

19 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00022]** ⌈The CSM module shall allow parallel processing of different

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

E\_OK

[successful finish]

20 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

CYRPTO\_OPERATIONMODE\_FINISH bits are set and the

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

21 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

<span id="page-21-0"></span>⌋()

22 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The Csm\_Init() request shall not be responsible to trigger the initialization of the underlying CRYIF. It is assumed, that the underlying CRYIF will be initialized by any

Software components, which are using the CSM module, shall be responsible for checking global error and status information resulting from the CSM module startup.

7.2.2.2 **Crypto Services**

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Note:

computations.

computations.

**7.2.2.2.1 Usage of the CSM crypto services**

functions with the operation mode "start".

**[SWS\_Csm\_00734]**⌈CSM crypto services shall provide a Csm\_<Service>() API.

**[SWS\_Csm\_00924]**⌈The application shall be able to call Csm\_<Service>() with the operation mode CRYPTO\_OPERATIONMODE\_START to initialize cryptographic

**[SWS\_Csm\_00925]**⌈The application shall be able to call Csm\_<Service>() with the operation mode CRYPTO\_OPERATIONMODE\_UPDATE arbitrary often, but at least

**[SWS\_Csm\_01046]**⌈The application shall be able to call Csm\_<Service>() with the operation mode CRYPTO\_OPERATIONMODE\_FINISH to finalize cryptographic

**[SWS\_Csm\_00937]** ⌈The deprecated Csm\_<Service>Start() functions shall be

**[SWS\_Csm\_00938]** ⌈The deprecated Csm\_<Service>Update() functions shall be

**[SWS\_Csm\_00939]** ⌈The deprecated Csm\_<Service>Finish() functions shall be

Crypto\_JobType, where all the necessary information are stored to process the job. Part of this Crypto\_JobType is a Crypto\_JobPrimitiveInputOutputType, where all the information about the input and output parameters depending of the service are stored. A definition of the mapping from the API parameters of Csm\_<Service>() to

mapped to the Csm\_KeyElementSet() function and the Csm\_<Service>()

mapped to the Csm\_<Service>() functions with the operation mode "update".

mapped to the Csm\_<Service>() functions with the operation mode "finish".

The Csm\_<Service>() will call the CryIf\_ProcessJob() with a pointer to

the parameters of Crypto\_JobPrimitiveInputOutputType, can be found in

CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT,

[SWS\_Crypto\_00073] of the Crypto Driver specification.

one time, to feed the job's crypto primitive with input data.

23 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_01093]** ⌈If the CSM issues either the service CRYPTO\_MACGENERATE,

CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT,

key of this job.

CryIf key ID.

⌋()

respective crypto driver.

the respective crypto driver.

queue in Crypto Driver, too.

The size of the queue is configurable.

encrypt, decrypt, sign or verify data.

**7.2.2.2.2 Queuing**

⌋()

CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY to the Crypto

>cryIfKeyId in the job structure of Crypto\_JobType references to the assigned

Note: The CryIf is responsible to transform this ID to the corresponding key ID of the

CRYPTO\_KEYEXCHANGECALCPUBVAL or CRYPTO\_KEYEXCHANGECALCSECRET are to be executed, the CSM shall fill in the elements of the structure Csm\_JobType- >jobPrimitiveInputOutput->cryIfKeyId and, if applicable, Csm\_JobType- >jobPrimitiveInputOutput->targetCryIfKeyId with the corresponding

Note: The CryIf is responsible to transform these IDs to the corresponding key IDs of

The CSM may have several queues, where the jobs are lining up depending on their priority, to process multiple cryptographic requests. The path from a CSM queue via the CryIf to a Crypto Driver Object is called a *channel*. Each queue of the CSM is mapped to one channel to access the crypto primitives of the Crypto Driver Object.

To optimize the hardware usage of the Crypto Driver Object, there is optionally a

A Crypto Driver Object represents an instance of an independent crypto "device" (hardware or software, e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where users are able to

**[SWS\_Csm\_01094]** ⌈If one of the primitive services CRYPTO\_KEYSETVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE,

Interface, it need to make sure that the element jobPrimitiveInfo-

24 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

25 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 7-2 AUTOSAR Layered View with channels**

<span id="page-24-0"></span>[Figure 7-2](#page-24-0) illustrates an AUTOSAR Layered View with channels. In this example, there is a HSM with two Crypto Driver Objects (HW-AES and HW-RSA), each of them has an own channel. Each channel is connected to a CSM queue and a Crypto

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

26 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00940]** ⌈It shall be possible to queue CSM jobs in configured

The higher the job priority value, the higher the job's priority.

**[SWS\_Csm\_00944]** ⌈The CsmQueues shall sort the jobs according to the configured

**[SWS\_Csm\_00945]** ⌈The Csm\_<Service>() function shall behave as shown in

CsmQueues in the CSM.

diagram SWS\_Csm\_01041.

**[SWS\_Csm\_01041]**⌈

⌋()

⌋()

⌋()

⌋()

job's priority.

Synchronous job processing and queuing might not be useful. So, if synchronous job processing is chosen, the queue sizes should be "0". However, it is also possible to

If the job has the state "active" the CSM shall assume, that the mapped cryptographic driver instance is currently processing this job and the caller wants to continue with the operation (e.g. feeding more data using "update"). The plausibility check has to

**[SWS\_Csm\_00950]** ⌈Services belonging to the key management shall provide the

Examples of key elements are the key material itself, an initialization vector, a seed

configuration. The Crypto Stack API uses the following key element index definition

Material CRYPTO\_KE\_MAC\_KEY <sup>1</sup> <sup>x</sup>

Material CRYPTO\_KE\_SIGNATURE\_KEY <sup>1</sup> <sup>x</sup>

Material CRYPTO\_KE\_CIPHER\_KEY <sup>1</sup> <sup>x</sup>

(SHE) CRYPTO\_KE\_MAC\_PROOF <sup>2</sup>

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

curve type CRYPTO\_KE\_SIGNATURE\_CURVETYPE <sup>29</sup>

Seed State CRYPTO\_KE\_RANDOM\_SEED\_STATE 3

Algorithm CRYPTO\_KE\_RANDOM\_ALGORITHM 4

**[SWS\_Csm\_00954]** ⌈A key consists of one or more key elements.

for random number generation, or the proof of the SHE standard.

*key element Name:*

Keys, i.e. the corresponding key IDs have symbolic names given by the

use channels (including queues) with synchronous and asynchronous jobs.

be performed in the cryptographic driver instance.

7.2.2.3 **Key Management**

from the CSM module:

**[SWS\_Csm\_01022]** ⌈

*element:*

Key

Proof

Key

ECC

*Crypto Service: key* 

⌋()

⌋()

MAC

Signature

Random

Cipher/AEAD Key

Csm\_<Service>() function, only.

The queued jobs can be passed to the CRYIF in the Csm\_MainFunction().

27 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP R19-11

*key element ID:*

*Mandatory:*

Init Vector CRYPTO\_KE\_CIPHER\_IV 5

(SHE) CRYPTO\_KE\_CIPHER\_PROOF <sup>6</sup>

Material CRYPTO\_KE\_CIPHER\_2NDKEY <sup>7</sup>

Base CRYPTO\_KE\_KEYEXCHANGE\_BASE 8 x

Key CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY <sup>9</sup> <sup>x</sup>

Public Key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY <sup>10</sup> <sup>x</sup>

Value CYRPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE <sup>1</sup> <sup>x</sup>

Password CRYPTO\_KE\_KEYDERIVATION\_PASSWORD 1 x

Material CRYPTO\_KE\_KEYGENERATE\_KEY <sup>1</sup> <sup>x</sup>

Algorithm CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM 12

curve type CRYPTO\_KE\_KEYEXCHANGE\_CURVETYPE <sup>29</sup>

Salt CRYPTO\_KE\_KEYDERIVATION\_SALT 13

Iterations CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS 14

Algorithm CRYPTO\_KE\_KEYDERIVATION\_ALGORITHM 15

curve type CRYPTO\_KE\_KEYDERIVATION\_CURVETYPE <sup>29</sup>

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

Algorithm CRYPTO\_KE\_KEYGENERATE\_ALGORITHM 17

curve type CRYPTO\_KE\_KEYGENERATE\_CURVETYPE <sup>29</sup>

The key elements indices of **SWS\_Csm\_1022** can be extended by the vendor.

formats supported by a specific crypto driver are part of the pre-configuration

**[SWS\_Csm\_00951]** ⌈For each key element that contains cryptographic key material, the format of the provided key shall be specified in the configuration used for data exchange, e.g. for Csm\_KeyElementGet() or Csm\_KeyElementSet().The key

Proof

Private

Own

Shared

ECC

ECC

Key

ECC

⌋(SRS\_CryptoStack\_00008)

information that comes along with the crypto driver.

**[SWS\_Csm\_00953]** ⌈The following key formats are available:

2 nd Key

Key Exchange

Key Derivation

Key Generate

⌋()

28 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_KE\_FORMAT\_BIN\_OCTET Key provided as octet value in binary form<sup>1</sup>

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS Combined input/output keys for SHE

AUTOSAR CP R19-11

.

operation (M1+M2+M3) and (M4+M5).

(BER coding) with identification. The data is provided in binary form, not, e.g. as a

(BER coding) with identification. The data is provided in binary form, not, e.g. as a

(BER coding). The key material is provided in binary form, not, e.g. as a BASE64 string.

(BER coding). The key material is provided in binary form, not, e.g. as a BASE64 string.

BASE64 string.

BASE64 string.

+ … + x<sup>1</sup> \* 256 + x0. where 0 <= x<sup>i</sup> < 256.

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY Public key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PRIVATEKEY Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY Public key material in ASN.1 coded form

+ xxLen–2 \* 256xLen–2

Let the Octet Xi have the integer value xxLen-i for 1 <= i <= xLen. The octet is then

interferences with future extended versions of the Crypto Stack.

therefore can not be configured like a primitive.

x = x xLen–1 \* 256xLen–1

X = X1 X<sup>2</sup> .. XxLen

part of the ASN.1 description. ⌋ (SRS\_CryptoStack\_00008)

⌋()

Note:

[\[20\].](#page-11-3)

⌋(SRS\_CryptoStack\_00008)

A binary Octet is the integer representation in base 256. A large value can be splitted into his factors:

Rationale: An asymmetric key can either be provided with or without identification. The identification is used to uniquely identify the key itself that is provided, so that the key parser can check if the key material is appropriate or not. Without identification, the key material must correspond to the format that is specified for this key. Following IETF standards, the identification of a key is provided as an object identifier (OID) as

**[SWS\_Csm\_00952]** ⌈Vendor specific keyElementIds should start 1000 to avoid

of the key management functions, because they are independent of jobs and

The key elements CRYPTO\_KE\_[…]\_ALGORITHM are used to configure the behavior

**[SWS\_Csm\_01092]** ⌈If a cryptographic primitive uses elliptic curve algorithm but the concrete curve parameter cannot sufficiently specified by its algorithm families and its algorithm mode, an additional key element of type CRYPTO\_KE\_xxxxx\_CURVETYPE shall be used to provide the required information. This information is set at runtime through the key element interface. The data of the key element shall be set with its object identifier follows the format defined in [\[19\]](#page-11-2) and

29 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Example: Definition for an ECC Brainpool 160 P1 key used for signature generation.

P2CONST(uint8, AUTOMATIC, MSN\_CONST) EccKey =

{ 0x12, 0x23, 0x34, ... } ; // The required key value.

// According to RFC5639:

{ 1, 3, 36, 3, 3, 2, 8, 1, 1 }

EccType, sizeof(EccType) ); Csm\_KeySetValid(MyEccKeyId);

processed and E\_NOT\_OK shall be returned.

Crypto\_JobRedirectionInfoType.

brainpoolP160r1(1)

sizeof(EccKey) );

runtime.

⌋()

⌋()

⌋()

redirected.

// {iso(1) identified-organization(3) teletrust(36)

Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_KEY, EccKey,

Csm\_KeyElementSet(MyEccKeyId, CRYPTO\_KE\_SIGNATURE\_CURVETYPE,

**[SWS\_Csm\_91013]** ⌈The input and/or output data of a job can be re-directed to a key element. Which input and output value to which key and its key element is redirected shall be statically configured at compile time and shall not be changed at

**[SWS\_Csm\_91014]** ⌈If an input or output value of a job is re-directed to a key element (CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing) and the corresponding input or output length value is not set to 0, the job shall not be

**[SWS\_Csm\_91015]**⌈If input or output redirection is not used for a job element (no CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing), jobRedirectionInfoRef shall

ECUC\_Csm\_00262 is existing) the jobRedirectionInfoRef shall point to a structure of

be set to NULL\_PTR. If redirection is used element (CsmInOutRedirectionRef

**[SWS\_Csm\_91016]** The structure Crypto\_JobRedirectionInfoType contains information which key elements shall be used for redirection. A bit field called redirectionConfig is provided that indicates which input and/or output value is

input buffer instead of the inputPtr and its length. If Bit #1 is set, the

algorithm(3) signatureAlgorithm(3) ecSign(2) ecStdCurvesAndGeneration(8) ellipticCurve(1)}

P2CONST(uint8, AUTOMATIC, MSN\_CONST) EccType =

7.2.2.4 **Redirection of Input and/or Output of Crypto Jobs**

; //OID definition of ECC Brainpool 160 P1

30 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

secondaryInputBuffer is redirected to the secondary input key is set and the key and

The value of redirectionConfig is a bit coded value that is used to indicate, which of the input and output buffers are redirected. If the least significant bit (Bit #0 or 0x01) of redirectionConfig is set the primary input key and its element is redirected and the value of inputKeyId and inputKeyElementId must indicate the element that is used for

key elements must be set, and Bit #2 is used for the tertiary input key. Bit #3 is

If Bit #4 is set the outputPtr is redirected to the output key element of the output key. Bit #5 indicates the redirection of the secondary output buffer to the secondary key and its key element. If a bit is set to 0 the input or output shall not be redirected to the

Example: A value of redirectionConfig of "00110001" indicates that the input should be gathered from the inputKeyElement of inputKeyId and that the output buffer and secondary output buffer shall be redirected to the outputKeyElement of outputKeyId

*Type of error Related error code Value [hex]*

Csm Configuration ID out of range CSM\_E\_PARAM\_HANDLE 0x04

Initialization of CSM module failed CSM\_E\_INIT\_FAILED 0x07

CSM\_E\_PARAM\_POINTER 0x01

CSM\_E\_UNINIT 0x05

CSM\_E\_PROCESSING\_MODE 0x08

CSM\_E\_SERVICE\_TYPE 0x09

and secondaryOutputKeyElement of secondaryOutputKeyId.

reserved for future use.

associated Key Element.

**7.3 Error Classification**

<span id="page-30-1"></span>7.3.1 **Development Errors**

API request called with invalid

API request called with invalid

<span id="page-30-2"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-30-3"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-30-4"></span>There are no transient faults.

7.3.4 **Production Errors**

There are no production errors.

7.3.3 **Transient Faults**

7.3.2 **Runtime Errors**

Mismatch between the called API request and the service type of the job

**[SWS\_Csm\_01089]**⌈Runtime Error Types

API request called before initialization

parameter (Nullpointer)

of CSM module

processing mode

**[SWS\_Csm\_91004]**⌈Development Error Types

<span id="page-30-0"></span>⌋()

31 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type of error Related error code Value [hex]*

Queue overrun CSM\_E\_QUEUE\_FULL 0x01

<span id="page-31-0"></span>7.3.5 **Extended Production Errors**

**7.4 Error detection**

⌋()

⌋()

is true. ⌋()

CsmDevErrorDetect is true.

⌋(SRS\_CryptoStack\_00087)

⌋(SRS\_CryptoStack\_00087)

when CsmDevErrorDetect is true.

<span id="page-31-1"></span>There are no extended production errors.

**[SWS\_Csm\_91008]** ⌈ While the CSM is not initialized and any function of the CSM API is called, except of CSM\_Init() and Csm\_GetVersionInfo(), the operation shall not be performed and CSM\_E\_UNINIT shall be reported to the DET when

corresponding input or output data are not re-directed to a key element, the operation shall not be performed and CSM\_E\_PARAM\_POINTER shall be reported to the DET

**[SWS\_Csm\_91011]** ⌈If a CSM API with a ID handle in its interface is called and the

CSM\_E\_PARAM\_HANDLE shall be reported to the DET when CsmDevErrorDetect

**[SWS\_Csm\_01091]** ⌈If a CSM API with a job handle (called jobId) in its interface is called and the Crypto\_ServiceInfoType of the job does not match the requested service, the operation shall not be performed and CSM\_E\_SERVICE\_TYPE shall be

**[SWS\_Csm\_01088]** ⌈If a CSM job needs to be queued and the queue is full, the

**[SWS\_Csm\_91009]** ⌈If a pointer to null is passed to an API function and the

ID handle is out of range, the operation shall not be performed and

reported to the DET when CsmDevErrorDetect is true.

runtime error CSM\_E\_QUEUE\_FULL shall be reported to the DET.

Note: The indication of a queue overrun is logged as runtime error.

32 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-32-0"></span>**8 API Specification**

<span id="page-32-1"></span>**8.1 Imported types**

**8.2 Type Definitions**

**[SWS\_Csm\_91043]**⌈

<span id="page-32-3"></span>8.2.1 **Extension to Std\_ReturnType**

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

*Description* Overlaid return value of Std\_ReturnType for Cryptostack.

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

*via* Crypto\_GeneralTypes.h

<span id="page-32-4"></span>⌋(SRS\_CryptoStack\_00095)

8.2.2 **Csm\_ConfigType**

*Name* Csm\_ConfigType

**[SWS\_Csm\_01085]**⌈

shall be imported.

<span id="page-32-2"></span>⌋()

*Range*

*Available* 

33 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00068]** ⌈Only the standard AUTOSAR types provided by Std\_Types.h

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

<span id="page-33-0"></span>⌋(SWS\_BSW\_00216)

**[SWS\_Csm\_01047]**⌈

*Kind* Enumeration

34 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

ED25519 0x17 ED22518 elliptic curve

BRAINPOOL 0x18 Brainpool elliptic curve

ECCNIST 0x19 NIST ECC elliptic curves

CRYPTO\_ALGOFAM\_RNG 0x1b Random Number Generator

ECCANSI 0x1e Elliptic curve according to ANSI X9.62

CRYPTO\_ALGOFAM\_DRBG 0x20 Random number generator according to NIST SP800-90A

FIPS186 0x21 Random number generator according to FIPS 186.

PADDING\_ONEWITHZEROS 0x23 Cipher padding mode. Fill/verify data with 0,

but first bit after the data is 1. Eg. "DATA" &

ECCSEC 0x1f Elliptic curve according to SECG

35 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

PADDING\_PKCS7 0x22 Cipher padding according to PKCS.7

0x80 & 0x00...

PBKDF2 0x24 Password-Based Key Derivation Function 2

KDFX963 0x25 ANSI X9.63 Public Key Cryptography

CRYPTO\_ALGOFAM\_DH 0x26 Diffie-Hellman

CUSTOM 0xff Custom algorithm family

CRYPTO\_ALGOMODE\_NOT\_SET 0x00 Algorithm key is not set

CRYPTO\_ALGOMODE\_ECB 0x01 Blockmode: Electronic Code Book

CRYPTO\_ALGOMODE\_CBC 0x02 Blockmode: Cipher Block Chaining

CRYPTO\_ALGOMODE\_CFB 0x03 Blockmode: Cipher Feedback Mode

CRYPTO\_ALGOMODE\_OFB 0x04 Blockmode: Output Feedback Mode

CRYPTO\_ALGOMODE\_GCM 0x06 Blockmode: Galois/Counter Mode

CRYPTO\_ALGOMODE\_XTS 0x07 XOR-encryption-based tweaked-

PKCS1\_v1\_5 0x09 RSA encryption/decryption with

OAEP 0x08 RSA Optimal Asymmetric Encryption

PSS 0x0a RSA Probabilistic Signature Scheme

PKCS1\_v1\_5 0x0b RSA signature with PKCS#1 v1.5

Padding

PKCS#1 v1.5 padding

codebook mode with ciphertext stealing

CRYPTO\_ALGOMODE\_CTR 0x05 Blockmode: Counter Modex

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

CRYPTO\_ALGOFAM\_

*Description* Enumeration of the algorithm family.

*via* Crypto\_GeneralTypes.h

8.2.4 **Crypto\_AlgorithmModeType**

*Name* Crypto\_AlgorithmModeType

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSAES\_

CRYPTO\_ALGOMODE\_RSASSA\_

CRYPTO\_ALGOMODE\_RSASSA\_

**[SWS\_Csm\_01048]**⌈

*Kind* Enumeration

*Available* 

<span id="page-35-0"></span>⌋()

*Range*

36 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_8ROUNDS 0x0c 8 rounds (e.g. ChaCha8)

ALGOMODE\_12ROUNDS 0x0d 12 rounds (e.g. ChaCha12)

ALGOMODE\_20ROUNDS 0x0e 20 rounds (e.g. ChaCha20)

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 Counter-based Deterministic Random

CRYPTO\_REDIRECT\_CONFIG\_PRIMARY\_INPUT 0x01 --

CRYPTO\_REDIRECT\_CONFIG\_SECONDARY\_INPUT 0x02 --

CRYPTO\_REDIRECT\_CONFIG\_TERTIARY\_INPUT 0x04 --

CRYPTO\_REDIRECT\_CONFIG\_PRIMARY\_OUTPUT 0x10 --

CRYPTO\_REDIRECT\_CONFIG\_SECONDARY\_OUTPUT 0x20 --

Bit Generator

CRYPTO\_ALGOMODE\_HMAC 0x0f Hashed-based MAC

CRYPTO\_ALGOMODE\_CMAC 0x10 Cipher-based MAC

CRYPTO\_ALGOMODE\_GMAC 0x11 Galois MAC

SIPHASH\_2\_4 0x13 Siphash-2-4

SIPHASH\_4\_8 0x14 Siphash-4-8

CRYPTO\_ALGOMODE\_PXXXR1 0x15 ANSI R1 Curve

CRYPTO\_ALGOMODE\_CUSTOM 0xff Custom algorithm mode

CRYPTO\_

CRYPTO\_

CRYPTO\_ALGOMODE\_

CRYPTO\_ALGOMODE\_

*Description* Enumeration of the algorithm mode

8.2.5 **Crypto\_InputOutputRedirectionConfigType**

*Name* Crypto\_InputOutputRedirectionConfigType

*via* Crypto\_GeneralTypes.h

*Available* 

**[SWS\_Csm\_91024]**⌈

*Kind* Enumeration

*via* Crypto\_GeneralTypes.h

<span id="page-36-0"></span>⌋()

*Range*

*Available* 

⌋()

37 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Defines which of the input/output parameters are re-directed to a key element. The

values can be combined to define a bit field.

<span id="page-37-0"></span>8.2.6 **Crypto\_JobType**

*Name* Crypto\_JobType

jobId

jobState

*Type* uint32

jobPrimitiveInputOutput

jobPrimitiveInfo

jobInfo

cryptoKeyId

*Type* uint32

jobRedirectionInfoRef

targetCryptoKeyId

*Type* uint32

*Comment* Identifier for the job structure.

*Comment* Determines the current job state.

*Type* Crypto\_JobPrimitiveInputOutputType

and the crypto primitive.

*Type* const Crypto\_JobPrimitiveInfoType\*

*Type* const Crypto\_JobInfoType\*

Crypto Interface.

*Type* Crypto\_JobRedirectionInfoType\*

the Crypto Interface.

as input and output for jobs.

the job and the crypto primitive.

the job and the crypto primitive.

*Comment* Structure containing input and output information depending on the job

*Comment* Pointer to a structure containing further information which depends on

*Comment* Pointer to a structure containing further information which depends on

*Comment* Identifier of the Crypto Driver key. The identifier shall be written by the

*Comment* Pointer to a structure containing further information on the usage of keys

*Comment* Target identifier of the Crypto Driver key. The identifier shall be written by

*Type* Crypto\_JobStateType

**[SWS\_Csm\_01013]**⌈

*Kind* Structure

*Elements*

38 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Structure which contains further information, which depends on the job and the crypto

JOBSTATE\_IDLE 0x00 Job is in the state "idle". This state is reached after Csm\_

Init() or when the "Finish" state is finished.

when the "update" or "start" operation finishes.

Job is in the state "active". There was already some input or there are intermediate results. This state is reached,

primitive.

*via* Crypto\_GeneralTypes.h

8.2.7 **Crypto\_JobStateType**

*Name* Crypto\_JobStateType

CRYPTO\_

CRYPTO\_ JOBSTATE\_ ACTIVE

*via* Crypto\_GeneralTypes.h

inputPtr

inputLength

*Type* uint32

secondaryInputPtr

*Type* const uint8\*

secondaryInputLength

*Description* Enumeration of the current job state.

8.2.8 **Crypto\_JobPrimitiveInputOutputType**

*Name* Crypto\_JobPrimitiveInputOutputType

*Type* const uint8\*

*Comment* Pointer to the input data.

*Comment* Contains the input length in bytes.

0x01

**[SWS\_Csm\_01028]**⌈

*Kind* Enumeration

*Available* 

<span id="page-38-0"></span>⌋()

*Range*

*Available* 

*Elements*

**[SWS\_Csm\_01009]**⌈

*Kind* Structure

<span id="page-38-1"></span>⌋()

39 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Pointer to the secondary input data (for MacVerify, SignatureVerify).

*Comment* Contains the secondary input length in bits or bytes, depending on the

*Comment* Pointer to the tertiary input data (for MacVerify, SignatureVerify).

*Comment* Holds a pointer to a memory location containing the output length in

*Comment* Holds a pointer to a memory location containing the secondary output

*Comment* Output pointer to a memory location holding a Crypto\_VerifyResultType

*Type* uint32

tertiaryInputPtr

*Type* const uint8\*

tertiaryInputLength

*Type* uint32

*Type* uint8\*

outputLengthPtr

*Type* uint32\*

secondaryOutputPtr

*Type* uint8\*

*Type* uint32\*

*Type* uint64

input64

verifyPtr

output64Ptr

*Type* uint64\*

outputPtr

requested service.

*Comment* Contains the tertiary input length in bytes.

*Comment* Pointer to the secondary output data.

length in bytes.

*Comment* versatile input parameter

*Type* Crypto\_VerifyResultType\*

*Comment* Pointer to the output data.

bytes.

secondaryOutputLengthPtr

40 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Output pointer to a memory location holding a uint64.

mode

cryIfKeyId

*Type* uint32

targetCryIfKeyId

crypto primitive.

*via* Crypto\_GeneralTypes.h

8.2.9 **Crypto\_JobInfoType**

*Name* Crypto\_JobInfoType

jobId

jobPriority

*Available via* Crypto\_GeneralTypes.h

8.2.10 **Crypto\_JobPrimitiveInfoType**

*Name* Crypto\_JobPrimitiveInfoType

<span id="page-40-1"></span>⌋(SRS\_CryptoStack\_00102)

**[SWS\_Csm\_01012]**⌈

*Type* const uint32

*Type* const uint32

*Comment* The family of the algorithm

*Description* Structure which contains job information (job ID and job priority).

**[SWS\_Csm\_01010]**⌈

*Kind* Structure

*Available* 

*Elements*

<span id="page-40-0"></span>⌋()

*Type* uint32

*Type* Crypto\_OperationModeType

*Comment* Indicator of the mode(s)/operation(s) to be performed

*Comment* Holds the CryIf key id for key operation services.

*Comment* Holds the target CryIf key id for key operation services.

*Description* Structure which contains input and output information depending on the job and the

41 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Specifies the importance of the job (the higher, the more important).

*Comment* Internal identifier of the callback function, to be called by Csm, if the

*Comment* Pointer to a structure containing further configuration of the crypto

*Comment* Determines the synchronous or asynchronous behavior.

*Description* Structure which contains further information, which depends on the job and the crypto

configured service is finished.

*Type* const Crypto\_PrimitiveInfoType\*

primitives

*Comment* Identifier of the CryIf key.

*Type* Crypto\_ProcessingType

*Kind* Structure

callbackId

primitiveInfo

cryIfKeyId

*Type* uint32

processingType

primitive.

*via* Crypto\_GeneralTypes.h

8.2.11 **Crypto\_ServiceInfoType**

*Name* Crypto\_ServiceInfoType

<span id="page-41-0"></span>⌋(SRS\_CryptoStack\_00008)

**[SWS\_Csm\_01031]**⌈

*Kind* Enumeration

*Type* uint32

*Elements*

*Available* 

*Range*

42 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_HASH 0x00 Hash Service

CRYPTO\_MACGENERATE 0x01 MacGenerate Service

CRYPTO\_MACVERIFY 0x02 MacVerify Service

CRYPTO\_ENCRYPT 0x03 Encrypt Service

CRYPTO\_DECRYPT 0x04 Decrypt Service

CRYPTO\_AEADENCRYPT 0x05 AEADEncrypt Service

CRYPTO\_AEADDECRYPT 0x06 AEADDecrypt Service

CRYPTO\_SIGNATUREGENERATE 0x07 SignatureGenerate Service

Service

Service

CRYPTO\_SIGNATUREVERIFY 0x08 SignatureVerify Service

CRYPTO\_RANDOMSEED 0x0C RandomSeed Service

CRYPTO\_KEYGENERATE 0x0D KeyGenerate Service

CRYPTO\_KEYDERIVE 0x0E KeyDerive Service

CRYPTO\_

CRYPTO\_

*via* Crypto\_GeneralTypes.h

8.2.12 **Crypto\_JobRedirectionInfoType**

*Name* Crypto\_JobRedirectionInfoType

redirectionConfig

*Type* uint8

*Type* uint32

inputKeyElementId

*Type* uint32

secondaryInputKeyId

*Type* uint32

*Comment*

inputKeyId

*Available* 

*Elements*

**[SWS\_Csm\_91026]**⌈

*Kind* Structure

<span id="page-42-0"></span>⌋()

*Description* Enumeration of the kind of the service.

CRYPTO\_RANDOMGENERATE 0x0B RandomGenerate Service

KEYEXCHANGECALCPUBVAL 0x0F KeyExchangeCalcPubVal

KEYEXCHANGECALCSECRET 0x10 KeyExchangeCalcSecret

Bit structure which indicates which buffer shall be redirected to a key element. Values from Crypto\_InputOutputRedirectionConfigType can be

CRYPTO\_KEYSETVALID 0x13 KeySetValid Service

43 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Identifier of the key which shall be used as secondary input

*Comment* Identifier of the key element which shall be used as input

used and combined with unary OR operation.

*Comment* Identifier of the key which shall be used as input

*Comment* Identifier of the key element which shall be used as secondary input

*Comment* Identifier of the key which shall be used as tertiary input

*Comment* Identifier of the key which shall be used as output

*Comment* Identifier of the key element which shall be used as output

*Comment* Identifier of the key which shall be used as secondary output

*Comment* Identifier of the key element which shall be used as secondary output

Structure which holds the identifiers of the keys and key elements which shall be used as input and output for a job and a bit structure which indicates which buffers shall be

*Comment* Identifier of the key element which shall be used as tertiary input

secondaryInputKeyElementId

*Type* uint32

tertiaryInputKeyId

*Type* uint32

*Type* uint32

*Type* uint32

outputKeyElementId

*Type* uint32

*Type* uint32

*Type* uint32

*via* Crypto\_GeneralTypes.h

8.2.13 **Crypto\_AlgorithmInfoType** 

*Name* Crypto\_AlgorithmInfoType

**[SWS\_Csm\_01008]**⌈

*Kind* Structure

*Description*

*Available* 

<span id="page-43-0"></span>⌋()

secondaryOutputKeyId

secondaryOutputKeyElementId

redirected to those key elements.

outputKeyId

tertiaryInputKeyElementId

44 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

45 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Elements*

*Available* 

<span id="page-44-0"></span>⌋()

*Range*

family

secondaryFamily

*Type* uint32

keyLength

mode

*via* Crypto\_GeneralTypes.h

8.2.14 **Crypto\_ProcessingType**

*Name* Crypto\_ProcessingType

*Available via* Crypto\_GeneralTypes.h

8.2.15 **Crypto\_PrimitiveInfoType**

*Name* Crypto\_PrimitiveInfoType

**[SWS\_Csm\_01011]**⌈

*Kind* Structure

*Description* Enumeration of the processing type.

<span id="page-44-1"></span>⌋(SRS\_CryptoStack\_00100, SRS\_CryptoStack\_00101)

**[SWS\_Csm\_01049]**⌈

*Kind* Enumeration

*Type* Crypto\_AlgorithmFamilyType

*Type* Crypto\_AlgorithmFamilyType

*Type* Crypto\_AlgorithmModeType

*Comment* The secondary family of the algorithm

*Comment* The key length in bits to be used with that algorithm

*Comment* The operation mode to be used with that algorithm

CRYPTO\_PROCESSING\_ASYNC 0x00 Asynchronous job processing

CRYPTO\_PROCESSING\_SYNC 0x01 Synchronous job processing

*Description* Structure which determines the exact algorithm. Note, not every algorithm needs to specify all fields. AUTOSAR shall only allow valid combinations.

*Comment* The family of the algorithm

46 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00478]** ⌈All functions need not to be reentrant. For behavior in case of a

*Elements*

<span id="page-45-0"></span>⌋()

resultLength

service

algorithm

*Available via* Crypto\_GeneralTypes.h

8.2.16 **Csm\_ConfigIdType** 

*Name* Csm\_ConfigIdType

**[SWS\_Csm\_00691]**⌈

*Kind* Type

*from* uint16

*via* Csm.h

<span id="page-45-1"></span>⌋(SRS\_Csm\_00066)

**8.3 Function Definitions**

reentrant call see **SWS\_Csm\_00017**.

*Derived* 

*Description*

*Available* 

⌋()

*Type* const uint32

*Comment* Contains the result length in bytes.

*Comment* Contains the enum of the used service, e.g. Encrypt

*Comment* Contains the information of the used algorithm

*Type* const Crypto\_ServiceInfoType

*Type* const Crypto\_AlgorithmInfoType

*Description* Structure which contains basic information about the crypto primitive.

*Range* 0..65535 -- --

Identification of a CSM service configuration via a numeric identifier, that is unique within a service. The name of a CSM service configuration, i.e. the name of the container Csm\_<Service>Config, shall serve as a symbolic name for this parameter

<span id="page-46-0"></span>8.3.1 **General Interface**

8.3.1.1 **Csm\_Init**

*Syntax*

**[SWS\_Csm\_00646]**⌈

*Service Name* Csm\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Csm.h

8.3.1.2 **Csm\_GetVersionInfo**

*Service Name* Csm\_GetVersionInfo

)

**[SWS\_Csm\_00705]**⌈

*Service ID [hex]* 0x3b

*Sync/Async* Synchronous

pointer value.

⌋(SWS\_BSW\_00050)

null pointer value.

⌋()

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void Csm\_Init (

*Parameters (in)* configPtr Pointer to a selected configuration structure

**[SWS\_Csm\_00186]** ⌈The Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set

**[SWS\_Csm\_00659]** ⌈If the initialization of the CSM module fails, the CSM shall report CSM\_E\_INIT\_FAILED to the DET when CsmDevErrorDetect is true.

Std\_VersionInfoType\* versioninfo

void Csm\_GetVersionInfo (

)

*Description* Initializes the CSM module.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

const Csm\_ConfigType\* configPtr

47 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Csm.h

<span id="page-47-0"></span>⌋(SRS\_BSW\_00407)

8.3.2 **Hash Interface**

8.3.2.1 **Csm\_Hash**

**[SWS\_Csm\_00980]**⌈

*Name* Csm\_Hash

)

data

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x5d

*Reentrancy* Reentrant

48 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

dataPtr Contains the pointer to the data for which the hash shall be computed.

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to be hashed.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

A cryptographic hash function is a deterministic procedure that takes an arbitrary

properties of hash functions are that it is infeasible to find a message that has a given

block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main

*Description* Returns the version information of this module.

hash or to find two different messages with the same hash.

Std\_ReturnType Csm\_Hash (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

*Sync/Async* Asynchronous or Async, depending on the job configuration

Crypto\_OperationModeType mode,

uint32 jobId,

Holds a pointer to the memory location in which the output length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished,

the actual length of the returned value shall be stored.

*(out)* resultPtr Contains the pointer to the data where the hash value shall be stored.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Uses the given data to perform the hash calculation and stores the hash.

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess the secret key) to detect any changes to the message

Std\_ReturnType Csm\_MacGenerate (

*Sync/Async* Asynchronous or Async, dependent on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* macPtr,

uint32\* macLengthPtr

Crypto\_OperationModeType mode,

uint32 jobId,

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

8.3.3 **MAC interface**

content.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x60

*Reentrancy* Reentrant

<span id="page-48-0"></span>⌋(SRS\_CryptoStack\_00024)

8.3.3.1 **Csm\_MacGenerate**

*Name* Csm\_MacGenerate

)

**[SWS\_Csm\_00982]**⌈

result LengthPtr

Std\_- Return-Type

49 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

dataPtr Contains the pointer to the data for which the MAC shall be computed.

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom.

Holds a pointer to the memory location in which the output length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by macPtr. When the request has finished,

the actual length of the returned MAC shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

data

mac LengthPtr

Std\_- Return-Type

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

⌋(SRS\_CryptoStack\_00022)

*Service Name* Csm\_MacVerify

)

8.3.3.2 **Csm\_MacVerify**

**[SWS\_Csm\_01050]**⌈

*Service ID [hex]* 0x61

*Parameters (in)*

*Reentrancy* Reentrant

*Syntax*

Length Contains the number of bytes to be hashed.

*(out)* macPtr Contains the pointer to the data where the MAC shall be stored.

*Description* Uses the given data to perform a MAC generation and stores the MAC in the

E\_OK: Request successful E\_NOT\_OK: Request failed

"invalid"

has the wrong size

source key element

memory location pointed to by the MAC pointer.

Std\_ReturnType Csm\_MacVerify (

*Sync/Async* Asynchronous or Async, dependend on the job configuration

verified.

const uint8\* dataPtr, uint32 dataLength, const uint8\* macPtr, const uint32 macLength,

Crypto\_OperationModeType mode,

Crypto\_VerifyResultType\* verifyPtr

uint32 jobId,

50 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId Indicates which operation mode(s) to perfom.

mode Indicates which operation mode(s) to perfom.

dataPtr Holds a pointer to the data for which the MAC shall be verified.

dataLength Contains the number of data bytes for which the MAC shall be

macPtr Holds a pointer to the MAC to be verified.

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

*Available via* Csm.h

8.3.4 **Cipher Interface**

8.3.4.1 **Csm\_Encrypt**

**[SWS\_Csm\_00984]**⌈

*Name* Csm\_Encrypt

)

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x5e

*Reentrancy* Reentrant

and decompression, respectively.

<span id="page-50-0"></span>⌋()

Type

macLength Contains the MAC length in BITS to be verified.

*(out)* verifyPtr Holds a pointer to the memory location, which will hold the result of the MAC verification.

> E\_OK: Request successful E\_NOT\_OK: Request failed

> element has the wrong size

uninitialized source key element

*Description* Verifies the given MAC by comparing if the MAC is generated with the given data.

The cipher interfaces can be used for symmetrical and asymmentrical encryption or decryption. Furthermore, it is also possible to use these interfaces for compression

Std\_ReturnType Csm\_Encrypt (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

Crypto\_OperationModeType mode,

*Sync/Async* Asynchronous or Async, dependend on the job configuration

*Parameters* jobId Holds the identifier of the job using the CSM service.

uint32 jobId,

is "invalid"

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

51 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*(in)* mode Indicates which operation mode(s) to perfom.

stored.

stored.

"invalid"

⌋(SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

Std\_ReturnType Csm\_Decrypt (

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

Crypto\_OperationModeType mode,

*Sync/Async* Asynchronous or Async, dependend on the job configuration

uint32 jobId,

the wrong size

source key element

data

result LengthPtr

Std\_- Return-Type

the result pointer.

responsible for handling these input data.

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

8.3.4.2 **Csm\_Decrypt**

**[SWS\_Csm\_00989]**⌈

*Name* Csm\_Decrypt

)

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x5f

dataPtr Contains the pointer to the data to be encrypted.

*(out)* resultPtr Contains the pointer to the data where the encrypted data shall be

*Description* Encrypts the given data and store the ciphertext in the memory location pointed by

In the case of block ciphers, it shall be possible to pass a dataLength which is not

a multiple of the corresponding block size. The underlying Crypto Driver is

Holds a pointer to the memory location in which the output length information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

Length Contains the number of bytes to encrypt.

E\_OK: Request successful E\_NOT\_OK: Request failed

52 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Reentrancy* Reentrant

data

result LengthPtr

Std\_- Return-Type

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

8.3.5.1 **Csm\_AEADEncrypt**

*Name* Csm\_AEADEncrypt

**[SWS\_Csm\_01023]**⌈

*Service* 

*Syntax*

*(in)*

53 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId Holds the identifier of the job using the CSM service.

*(out)* resultPtr Contains the pointer to the memory location where the decrypted data

*Description* Decrypts the given encrypted data and store the decrypted plaintext in the memory

AEAD (also known as Authenticated Encryption) is a block cipher mode of operation

8.3.5 **Authenticated Encryption with Associated Data (AEAD) Interface**

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

Holds a pointer to the memory location in which the output length information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

mode Indicates which operation mode(s) to perfom.

Length Contains the number of bytes to decrypt.

E\_OK: Request successful E\_NOT\_OK: Request failed

stored.

"invalid"

the wrong size

location pointed by the result pointer.

<span id="page-52-0"></span>⌋(SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

which also allows integrity checks (e.g. AES-GCM).

uint32 jobId,

Std\_ReturnType Csm\_AEADEncrypt (

Crypto\_OperationModeType mode, const uint8\* plaintextPtr, uint32 plaintextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

uint8\* ciphertextPtr,

source key element

shall be stored.

dataPtr Contains the pointer to the data to be decrypted.

uint32\* ciphertextLengthPtr,

*Sync/Async* Asynchronous or Async, dependend on the job configuration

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

uint8\* tagPtr,

)

plaintext

associated

associated

ciphertext LengthPtr

tagLengthPtr

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*Available via* Csm.h

*Return value* Std\_Return-

Type

pointer.

*(out)*

*(in)*

*[hex]* 0x62

*Reentrancy* Reentrant

uint32\* tagLengthPtr

54 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x63

*Reentrancy* Reentrant

8.3.5.2 **Csm\_AEADDecrypt**

*Name* Csm\_AEADDecrypt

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

DataLength Contains the length in bytes of the associated data.

tagLength Contains the length in bytes of the Tag to be verified.

Holds a pointer to the memory location in which the output length in

bytes of the paintext is stored. On calling this function, this parameter shall contain the size of the buffer provided by plaintext Ptr. When the request has finished, the actual length of the returned

plaintextPtr Contains the pointer to the data where the decrypted data shall be

ciphertextPtr Contains the pointer to the data to be decrypted.

uint32\* plaintextLengthPtr,

*Sync/Async* Asynchronous or Async, dependend on the job configuration

uint32 jobId,

const uint8\* tagPtr, uint32 tagLength, uint8\* plaintextPtr,

**[SWS\_Csm\_01026]**⌈

55 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

verifyPtr Contains the pointer to the result of the verification.

56 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perform.

dataPtr Contains the pointer to the data to be signed.

*Return value* Std\_Return-

*Available via* Csm.h

a valid signature.

**[SWS\_Csm\_00992]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x76

*Reentrancy* Reentrant

8.3.6 **Signature Interface**

8.3.6.1 **Csm\_SignatureGenerate**

*Name* Csm\_SignatureGenerate

)

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

<span id="page-55-0"></span>⌋()

Type

E\_OK: Request successful E\_NOT\_OK: Request failed

"invalid"

has the wrong size

source key element

*Description* Uses the given data to perform an AEAD encryption and stores the ciphertext and

A digital signature is a type of asymmetric cryptography. Digital signatures are

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with

equivalent to traditional handwritten signatures in many respects.

Std\_ReturnType Csm\_SignatureGenerate (

Crypto\_OperationModeType mode,

*Sync/Async* Asynchronous or Async, dependend on the job configuration

CRYPTO\_E\_BUSY: Request failed, service is still busy

the MAC in the memory locations pointed by the ciphertext pointer and Tag pointer.

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Holds a pointer to the memory location in which the output length in bytes of the signature is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

data

result Length Ptr

Std\_- Return-Type

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

**[SWS\_Csm\_00996]**⌈

*Service ID [hex]* 0x64

*Parameters (in)*

*Reentrancy* Reentrant

*Syntax*

⌋(SRS\_CryptoStack\_00023)

8.3.6.2 **Csm\_SignatureVerify**

*Service Name* Csm\_SignatureVerify

)

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength,

Length Contains the number of bytes to sign.

E\_OK: Request successful E\_NOT\_OK: Request failed

*(out)* resultPtr Contains the pointer to the data where the signature shall be stored.

*Description* Uses the given data to perform the signature calculation and stores the signature in

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element has

stored.

"invalid"

the wrong size

source key element

the memory location pointed by the result pointer.

Std\_ReturnType Csm\_SignatureVerify (

Crypto\_VerifyResultType\* verifyPtr

Crypto\_OperationModeType mode,

const uint8\* signaturePtr, uint32 signatureLength,

*Sync/Async* Asynchronous or Async, dependend on the job configuration

57 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

dataLength Contains the number of data bytes.

dataPtr Contains the pointer to the data to be verified.

jobId Holds the identifier of the job using the CSM service.

be modified in the following way:

mode The Crypto\_JobInfoType job with the corresponding jobId shall

signaturePtr Holds a pointer to the signature to be verified.

*(out)* verifyPtr Holds a pointer to the memory location, which will hold the result of the signature verification.

> E\_OK: Request successful E\_NOT\_OK: Request failed

> element has the wrong size

*Description* Verifies the given MAC by comparing if the signature is generated with the given

The random interface provides generation of random numbers. A random number can be generated either by a physical device (true random number generator), or by computational algorithms (pseudo random number generator). The randomness of pseudo random number generators can be increased by an appropriate selection of

Std\_ReturnType Csm\_RandomGenerate (

*Sync/Async* Asynchronous or Async, dependend on the job configuration

*Parameters* jobId Holds the identifier of the job using the CSM service.

uint32\* resultLengthPtr

uninitialized source key element

"invalid"

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

Length Contains the signature length in bytes.

signature

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

*Available via* Csm.h

<span id="page-57-0"></span>⌋(SRS\_CryptoStack\_00023)

8.3.7 **Random Interface**

**[SWS\_Csm\_01543]**⌈

the seed.

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x72

*Reentrancy* Reentrant

Type

data.

8.3.7.1 **Csm\_RandomGenerate**

*Name* Csm\_RandomGenerate

)

uint32 jobId, uint8\* resultPtr,

58 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Holds a pointer to the memory location in which the result length in bytes is stored. On calling this function, this parameter shall contain the number of random bytes, which shall be stored to the buffer provided by resultPtr. When the request has finished, the actual length of the returned value

*(in)*

*Parameters (inout)*

*Parameters* 

*Return value*

numbers.

<span id="page-58-0"></span>⌋()

Note:

⌋()

operation)

*Available via* Csm.h

⌋(SRS\_CryptoStack\_00019)

result Length Ptr

Std\_- Return-Type

pointer.

8.3.8 **Key Management Interface**

8.3.8.1 **Key Setting Interface**

**8.3.8.1.1 Csm\_KeyElementSet**

**[SWS\_Csm\_00957]**⌈

shall be stored.

*(out)* resultPtr Holds a pointer to the memory location which will hold the result of the

random number generator is exhausted

*Description* Generate a random number and stores it in the memory location pointed by the result

To generate a random number, no streaming approach is necessary. The interface Csm\_RandomGenerate can be called arbitrarily often to generate multiple random

**[SWS\_Csm\_01054]** ⌈ The operation mode of the Csm\_RandomGenerate() function

The following interfaces are used for key management. Basically, a key contains of

example, this allows to derive a key element from a password with one keyId, and to

If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous

**[SWS\_Csm\_00974]** ⌈ If a key management function is called, the CSM shall disable

processing new jobs from the queue until the next call of the main function.

one ore more key elements. A key element can be part of multiple keys. For

call shall be set to "CRYPTO\_OPERATIONMODE\_SINGLECALL".

use this derived key element for encryption with another keyId.

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_ENTROPY\_EXHAUSTED: Request failed, entropy of

random number generation.

E\_OK: Request successful E\_NOT\_OK: Request failed

59 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Service Name* Csm\_KeyElementSet

)

uint32 keyId,

uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

Std\_ReturnType Csm\_KeyElementSet (

keyId Holds the identifier of the key for which a new material shall be set.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

Id Holds the identifier of the key element to be written.

keyLength Contains the number of key element bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

access was denied

key is not available

*Description* Sets the given key element bytes to the key identified by keyId.

**[SWS\_Csm\_01002]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementSet() shall call CryIf\_KeyElementSet().

Std\_ReturnType Csm\_KeySetValid (

uint32 keyId

keyPtr Holds the pointer to the key element bytes to be processed.

size does not match size of provided data

*Syntax*

*Service ID* 

*Parameters (in)*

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

⌋ ( )

*Syntax*

Type

*[hex]* 0x78

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

keyElement

60 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Service ID [hex]* 0x67

*(inout)* None

*Parameters (out)* None

*Available via* Csm.h

8.3.8.2 **Key Extraction Interface**

**8.3.8.2.1 Csm\_KeyElementGet**

*Name* Csm\_KeyElementGet

)

*Sync/Async* Synchronous

key

*Reentrancy* Reentrant

uint32 keyId,

uint8\* keyPtr,

uint32 keyElementId,

uint32\* keyLengthPtr

extracted.

**[SWS\_Csm\_00959]**⌈

*Return value* Std\_Return-

Type

*Parameters* 

⌋()

⌋ ( )

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x68

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

61 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters* key Holds a pointer to the memory location in which the output buffer length

ElementId Holds the identifier of the key element to be extracted.

keyId Holds the identifier of the key from which a key element shall be

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

validated.

busy

*Description* Sets the key state of the key identified by keyId to valid.

**[SWS\_Csm\_01003]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyElementGet (

Csm\_KeySetValid() shall call CryIf\_KeySetValid().

*(inout)* LengthPtr in bytes is stored. On calling this function, this parameter shall contain

*(out)* keyPtr Holds the pointer to the memory location where the key shall be copied

⌋(SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CrytptoStack\_00029)

The underlying Crypto Driver has to decide if and how the key element bytes are

Std\_ReturnType Csm\_KeyElementCopy (

const uint32 targetKeyElementId

const uint32 keyElementId, const uint32 targetKeyId,

const uint32 keyId,

E\_OK: Request successful E\_NOT\_OK: Request failed

element is not available

source key element

**[SWS\_Csm\_01004]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementGet() shall call CryIf\_KeyElementGet().

was denied

to.

*Parameters* 

*Return value*

*Description*

⌋ ( )

extracted.

*Syntax*

*Service ID* 

*Parameters (in)*

*Available via* Csm.h

Std\_- Return-Type

pointer.

8.3.8.3 **Key Copying Interface 8.3.8.3.1 Csm\_KeyElementCopy**

*Service Name* Csm\_KeyElementCopy

)

*Reentrancy* Reentrant, but not for the same keyId

**[SWS\_Csm\_00969]**⌈

*[hex]* 0x71

*Sync/Async* Synchronous

the actual size of the written input bytes shall be stored.

the buffer length in bytes of the keyPtr. When the request has finished,

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read access

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Retrieves the key element bytes from a specific key element of the key identified by the keyId and stores the key element in the memory location pointed by the key

62 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

source element.

keyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

for the copy operation.

destination element.

targetKey ElementId

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

**8.3.8.3.2 Csm\_KeyCopy**

*Service Name* Csm\_KeyCopy

)

*Reentrancy* Reentrant, but not for same keyId

**[SWS\_Csm\_01034]**⌈

*Service ID [hex]* 0x73

*Sync/Async* Synchronous

⌋()

⌋ ( )

*Syntax*

return value.

Type

targetKeyId Holds the identifier of the key whose key element shall be the

destination for the copy operation.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

*Description* This function shall copy a key elements from one key to a target key.

**[SWS\_Csm\_01032]** ⌈ If no errors are detected by Csm and the keyId and

Csm\_KeyElementCopy() shall call CryIf\_KeyElementCopy() and pass on the

targetKeyId are located in different Crypto Drivers, the service

Std\_ReturnType Csm\_KeyCopy ( const uint32 keyId, const uint32 targetKeyId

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

63 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

source element.

destination element.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

**[SWS\_Csm\_01035]** ⌈ If no errors are detected by Csm and the keyId and

Std\_ReturnType Csm\_KeyElementCopyPartial (

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength,

shall call CryIf\_KeyCopy()and pass on the return value.

targetKeyId are located in the same Crypto Driver, the service Csm\_KeyCopy()

requested key element is not available

element sizes are not compatible

uninitialized source key element

*Description* This function shall copy all key elements from the source key to a target key.

64 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x79

Type

**8.3.8.3.3 Csm\_KeyElementCopyPartial**

*Name* Csm\_KeyElementCopyPartial

)

*Sync/Async* Synchronous

uint32 keyId,

uint32 keyElementId,

uint32 targetKeyId,

uint32 targetKeyElementId

This is the offset of the source key element indicating the start

This is the offset of the destination key element indicating the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

keyId Holds the identifier of the key whose key element shall be the source element for copy operation.

keyElementId Holds the identifier of the key element which shall be the source for the copy operation.

index of the copy operation.

Length Specifies the number of bytes that shall be copied.

E\_OK: Request successful E\_NOT\_OK: Request failed

to extract key element

to write key element

requested key element is not available

element sizes are not compatible

uninitialized source key element

Copies a key element to another key element in the same crypto driver. The key ElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset into the target key is also

busy

specified with this function.

destination element.

start index of the copy operation.

targetKeyId Holds the identifier of the key whose key element shall be the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

*Reentrancy* Reentrant, but not for the same keyId

keyElementSource

keyElementTarget

keyElementCopy

Offset

Offset

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

properly.

*Available via* Csm.h

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

65 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Note:** A Concatenation of partial keys into one key element is possible by calling Csm\_KeyElementCopyPartial() multiple times and adjusting keyElementTargetOffset

**[SWS\_Csm\_91019]** ⌈ If no errors are detected by Csm shall call CryIf\_KeyElementCopyPartial() and pass on the return value.

**[SWS\_Csm\_91020]** ⌈If the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key element length remains unchanged and the target data is overwritten with the contents of the

**[SWS\_Csm\_91021]** ⌈ If the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), then the source data shall be copied into the target key

(keyElementTargetOffset + keyElementCopyLength) then the copy operation

element and the length shall be set to (keyElementTargetOffset +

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

type from "Crypto\_AlgorithmFamilyType", e.g. CRYPTO\_ALGOFAM\_AES,

not adequate because it provides no hint what key shall be generated.

If the maximum length of the target key element is lower than

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

adequate key.

generated key.

source data.

keyElementCopyLength).

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

8.3.8.4 **Key Generation interface**

CRYPTO\_KE\_KEYGENERATE\_SEED.

before the key generation is triggered.

element CRYPTO\_KE\_KEYGENERATE\_ALGORITHM.

**[SWS\_Csm\_91022]** ⌈

66 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

For the key element CRYPTO\_KE\_KEYGENERATE\_KEY the key element configuration item CryptoKeyElement/CryptoKeyElementFormat indicates the format of the

**8.3.8.4.1 Csm\_RandomSeed**

*Service Name* Csm\_RandomSeed

)

*Reentrancy* Reentrant, but not for same keyId

Std\_ReturnType Csm\_RandomSeed (

generated.

busy

**[SWS\_Csm\_01052]** ⌈ If no errors are detected by Csm, the service

Std\_ReturnType Csm\_KeyGenerate (

Csm\_RandomSeed() shall call CryIf\_RandomSeed().

uint32 keyId

is "invalid"

to feed the seed.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

const uint8\* seedPtr, uint32 seedLength

uint32 keyId,

**[SWS\_Csm\_01051]**⌈

*Service ID [hex]* 0x69

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Csm.h

**8.3.8.4.2 Csm\_KeyGenerate**

*Service Name* Csm\_KeyGenerate

)

**[SWS\_Csm\_00955]**⌈

*Service ID [hex]* 0x6a

⌋()

⌋ ( )

*Syntax*

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

67 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

*Sync/Async* Synchronous

*Parameters* 

*Parameters* 

⌋ ( )

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x6b

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Csm.h

Type

8.3.8.5 **Key Derivation Interface**

passphrase or cryptographic key.

**8.3.8.5.1 Csm\_KeyDerive [SWS\_Csm\_00956]**⌈

*Name* Csm\_KeyDerive

)

*Sync/Async* Synchronous

using the Csm\_KeyDeriveKey interface.

*Reentrancy* Reentrant but not for same keyId

*Parameters (in)* keyId Holds the identifier of the key for which a new material shall be

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

In cryptography, a key derivation function (or KDF) is a function, which derives one or

Specification of input keys that are protected by hardware means can be achieved by

more secret keys from a secret value and/or other known information such as a

generated.

is "invalid"

**[SWS\_Csm\_01005]** ⌈ If no errors are detected by Csm, the service

⌋(SRS\_CryptoStack\_00026, SRS\_CryptoStack\_00027)

Csm\_KeyGenerate() shall call CryIf\_KeyGenerate().

Std\_ReturnType Csm\_KeyDerive (

uint32 keyId, uint32 targetKeyId

*Reentrancy* Reentrant, but not for same keyId

*Description* Generates new key material and store it in the key identified by keyId.

68 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

keyId Holds the identifier of the key which is used for key derivation.

targetKeyId Holds the identifier of the key which is used to store the derived

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

E\_OK: Request successful E\_NOT\_OK: Request failed

element sizes are not compatible

uninitialized source key element

**[SWS\_Csm\_01018]** ⌈ If no errors are detected by Csm, the service Csm\_KeyDerive

**[SWS\_Csm\_01019]** ⌈ If the number of iterations for the key derivation is needed by

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret

extract key element

write key element

"invalid"

key.

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋ ( )

⌋ ( )

*Available via* Csm.h

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

⌋(SRS\_CryptoStack\_00103)**Csm\_KeyGenerate** 

the Crypto Driver, it shall be stored in the key element

The functions Csm\_KeyExchangeCalcPubVal() /

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

() shall call CryIf\_KeyDerive().

8.3.8.6 **Key Exchange Interface**

or their private secrets

exchange.

*(in)*

69 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Csm\_JobKeyExchangeCalcPubVal() and Csm\_KeyExchangeCalcSecret() / Csm\_JobKeyExchangeCalcSecret() are used to support Diffie-Hellman (DH) key

This allows two partners, Alice and Bob, to generate private and public key material, to exchange public parts so that both parties can generate at the end a common shared secret. This shared secret can further be used, e.g. for symmetric data

The public and private key material can either be based on prime based large number as it is used with RSA or on elliptic curve (so-called elliptic-curve diffie-

The CSM key exchange functions require a key with key elements according to

These values can either be pre-defined and set by Csm\_KeyElementSet()

be generated by Csm\_KeyGenerate() and then copied with

In a first step, Alice will call Csm\_KeyExchangeCalcPubVal() /

shall generate the necessary key material and continue as normal.

shared value that needs to be sent to Alice. Afterwards, Bob can call

When Alice receives the public value from Bob, it will call

key element CYRPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE.

example CRYPTO\_ALGOFAM\_DH (for modulo based DH) or

generate the common shared secret.

CRYPTO\_KE\_KEYEXCHANGE\_CURVE.

CRYPTO\_ALGOFAM\_ED25519 (for ECDH(E)).

The other key elements have the following meaning:

data may need to be signed and/or encrypted depending on the protocol).

[SWS\_Csm\_01022], in the line of Crypto Service "Key Exchange". The key elements CRYPTO\_KE\_KEYEXCHANGE\_BASE, CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY and CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY are used to hold the public/private key

followed by Csm\_KeySetValid() or generated. For example, these key values can

Csm\_KeyElementCopy() to the corresponding key elements, followed by a call to

Csm\_JobKeyExchangeCalcPubVal() and send the results to Bob (exchanged

material exists (key is not valid or essential key elements have length=0), the function

If needed, Bob will put received key material from Alice into the corresponding key elements. He will also call Csm\_KeyExchangeCalcPubVal() to generate his

Csm\_KeyExchangeCalcSecret() to generate the common secret. This value will

KeyExchangeCalcSecret() and provides the value from Bob in the parameter of the function. The common shared secret will be generated by this function into the

Depending on the algorithm, Bob needs to send key material to Alice to allow her to

The key element CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM specifies the Diffie-Hellman algorithm. The key element value is of type Crypto\_AlgorithmFamily, for

Additional elliptic curve parameter can be specified with the additional key element

be placed into the key element CYRPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE.

It should be noted, that if KeyExchangeCalcPubVal is called but no valid key

operation such as data encryption or MAC generation.

hellman).

material.

Csm\_KeySetValid().

70 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_KE\_KEYEXCHANGE\_BASE Modulo Generator point CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY Local exponent Private key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY Generator Public key

DH(E) ECDH(E)

**8.3.8.6.1 Csm\_KeyExchangeCalcPubVal**

*Name* Csm\_KeyExchangeCalcPubVal

*Reentrancy* Reentrant but not for same keyId

public Value LengthPtr

public

Std\_- Return-Type

uint32 keyId,

uint8\* publicValuePtr,

protocol.

stored.

"invalid"

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

**[SWS\_Csm\_01020]** ⌈ If no errors are detected by Csm, the service

uint32\* publicValueLengthPtr

Std\_ReturnType Csm\_KeyExchangeCalcPubVal (

*(in)* keyId Holds the identifier of the key which shall be used for the key exchange

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be

ValuePtr Contains the pointer to the data where the public value shall be stored.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

**[SWS\_Csm\_00966]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* Csm.h

**[SWS\_Csm\_00967]**⌈

⌋(SRS\_CrytptoStack\_00028)

Csm\_KeyExchangeCalcPubVal() shall call

CryIf\_KeyExchangeCalcPubVal().

**8.3.8.6.2 Csm\_KeyExchangeCalcSecret**

*Name* Csm\_KeyExchangeCalcSecret

*(out)*

⌋ ( )

*Service* 

*[hex]* 0x6c

71 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Std\_ReturnType Csm\_KeyExchangeCalcSecret (

keyId Holds the identifier of the key which shall be used for the

Length Contains the length of the partner's public value in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

busy

stored as a key element in the same key.

**[SWS\_Csm\_01006]** ⌈ If no errors are detected by Csm, the service

state is "invalid"

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

partnerPublicValuePtr Holds the pointer to the memory location which contains the

key exchange protocol.

partner's public value.

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

uint32 keyId,

*Reentrancy* Reentrant but not for same keyId

partnerPublicValue

)

*Sync/Async* Synchronous

72 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The keyId configured in the Job is only used to determine which driver objects needs

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

<span id="page-71-0"></span>⌋ ( )

*Available via* Csm.h

⌋(SRS\_CrytptoStack\_00028)

Csm\_KeyExchangeCalcSecret() shall call

8.3.9 **Cryptographic Primitives and Schemes**

to be used for the specific JobKeyPrimitive operation.

CryIf\_KeyExchangeCalcSecret().

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x6d

8.3.9.1 **Csm\_JobKeySetValid**

*Service Name* Csm\_JobKeySetValid

)

uint32 jobId, uint32 keyId

*Sync/Async* Sync or Async, depending on the job configuration

Std\_ReturnType Csm\_JobKeySetValid (

validated.

busy

Std\_ReturnType Csm\_JobRandomSeed (

jobId Holds the identifier of the job using the CSM service.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Stores the key if necessary and sets the key state of the key identified by keyId

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

**[SWS\_Csm\_91027]**⌈

*Service ID [hex]* 0x7a

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Csm.h

**[SWS\_Csm\_91028]**⌈

*Service ID [hex]* 0x7b

*Reentrancy* Reentrant

8.3.9.2 **Csm\_JobRandomSeed**

*Service Name* Csm\_JobRandomSeed

)

uint32 jobId, uint32 keyId,

const uint8\* seedPtr, uint32 seedLength

*Sync/Async* Asynchronous or Async, depending on the job configuration

*Parameters (in)* jobId Holds the identifier of the job using the CSM service.

*Return value* Std\_Return-

Type

to valid.

*Syntax*

73 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

generated.

is "invalid"

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Csm.h

**[SWS\_Csm\_91029]**⌈

*Service ID [hex]* 0x7c

*Parameters (in)*

*Parameters* 

*Parameters* 

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

8.3.9.3 **Csm\_JobKeyGenerate**

*Service Name* Csm\_JobKeyGenerate

)

uint32 jobId, uint32 keyId

⌋()

*Syntax*

*Return value* Std\_Return-

Type

driver object.

to feed the seed.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function shall dispatch the random seed function to the configured crypto

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Std\_ReturnType Csm\_JobKeyGenerate (

*Sync/Async* Asynchronous or Async, depending on the job configuration

generated.

74 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_OK: Request successful E\_NOT\_OK: Request failed

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

is "invalid"

Std\_ReturnType Csm\_JobKeyDerive (

*Sync/Async* Asynchronous or Async, depending on the job configuration

key.

uint32 jobId, uint32 keyId, uint32 targetKeyId

*Available via* Csm.h

8.3.9.4 **Csm\_JobKeyDerive**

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

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x7d

*Reentrancy* Reentrant

⌋()

*Description* Generates new key material and stores it in the key identified by keyId.

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key which is used for key derivation.

targetKeyId Holds the identifier of the key which is used to store the derived

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

uninitialized source key element

75 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

element sizes are not compatible

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

"invalid"

uninitialized source key element

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Std\_ReturnType Csm\_JobKeyExchangeCalcPubVal (

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key which shall be used for the key exchange

ValuePtr Contains the pointer to the data where the public value shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

*Description*

⌋()

*Available via* Csm.h

**[SWS\_Csm\_91031]**⌈

)

public Value LengthPtr

public

Std\_- Return-Type

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(out)*

*(in)*

*[hex]* 0x7e

*Reentrancy* Reentrant

8.3.9.5 **Csm\_JobKeyExchangeCalcPubVal**

*Name* Csm\_JobKeyExchangeCalcPubVal

uint32 jobId, uint32 keyId,

uint8\* publicValuePtr,

protocol.

stored.

"invalid"

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

uint32\* publicValueLengthPtr

*Sync/Async* Asynchronous or Async, depending on the job configuration

76 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

*Available via* Csm.h

**[SWS\_Csm\_91032]**⌈

)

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

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x7f

*Reentrancy* Reentrant

8.3.9.6 **Csm\_JobKeyExchangeCalcSecret**

*Name* Csm\_JobKeyExchangeCalcSecret

uint32 jobId, uint32 keyId,

partnerPublicValue

⌋()

77 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

state is "invalid"

stored as a key element in the same key.

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Std\_ReturnType Csm\_JobKeyExchangeCalcSecret (

jobId Holds the identifier of the job using the CSM service.

key exchange protocol.

partner's public value.

keyId Holds the identifier of the key which shall be used for the

Length Contains the length of the partner's public value in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

partnerPublicValuePtr Holds the pointer to the memory location which contains the

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

*Sync/Async* Asynchronous or Async, depending on the job configuration

⌋()

8.3.10 **Job Cancellation Interface**

8.3.10.1 **Csm\_CancelJob**

*Service Name* Csm\_CancelJob

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Csm\_00968]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

⌋ ( )

*(inout)* None

*(out)* None

*Available via* Csm.h

Std\_- Return-Type

*(in)*

*[hex]* 0x6f

78 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_01086]** ⌈ If development error detection for the CSM is enabled: The function Csm\_CancelJob() shall raise the error CSM\_E\_PROCESSING\_MODE and

return E\_NOT\_OK if the Csm\_CancelJob() is called for a synchronous job.

<span id="page-77-0"></span>Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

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

**[SWS\_Csm\_01021]** ⌈ The Csm shall remove the job from its own queue or call

**[SWS\_Csm\_01030]** ⌈ In case the CryIf\_CancelJob() returns E\_OK, the job's

CRYPTO\_E\_JOB\_CANCELED (i.e. the job was not instantly cancled) the CSM shall

Csm\_CallbackNotification(). The result of the job's closing callback shall be

Note: In case the crypto driver does not support an instant cancelation of the job, the application need to wait for the job's closing callback to free the buffers. The crypto

closing callback CallbackNotification shall be called with a result value of

**[SWS\_Csm\_01087]** ⌈In case the CryIf\_CancelJob() returns

postpone the call of the job's closing callback until the next call of

void Csm\_CallbackNotification (

Crypto\_JobType\* job, Crypto\_ResultType result

CallbackRef}/CsmCallbackFunc".

<span id="page-78-0"></span>driver could potentially still write to the output buffer(s).

CryIf\_CancelJob() to cancel a potential job in the driver.⌋ ( )

CRYPTO\_E\_JOB\_CANCELED.

CRYPTO\_E\_JOB\_CANCELED.

8.3.11 **Callback Notifications**

**[SWS\_Csm\_00970]**⌈

*[hex]* 0x70

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*(in)*

8.3.11.1 **Csm\_CallbackNotification**

*Service Name* Csm\_CallbackNotification

)

⌋ ( )

⌋ ( )

79 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Notifies the CSM that a job has finished. This function is used by the underlying layer (CRYIF). The function name itself is derived from "{CsmJob/CsmJobPrimitive

job Holds a pointer to the job, which has finished.

result Contains the result of the cryptographic operation.

*Available via* Csm.h

⌋()

<span id="page-79-0"></span>⌋()

*Syntax*

*Service ID* 

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

call the configured callback function.

8.3.12 **Scheduled functions**

**[SWS\_Csm\_00479]**⌈

*[hex]* 0x01

8.3.12.1 **Csm\_MainFunction**

*Service Name* Csm\_MainFunction

)

*Available via* SchM\_Csm.h

**8.4 Expected Interfaces**

<span id="page-79-3"></span>8.4.2 **Mandatory Interfaces**

*API Function Header Description*

**[SWS\_Csm\_91100]**⌈

void

<span id="page-79-1"></span>⌋(SRS\_BSW\_00373, SRS\_BSW\_00432)

<span id="page-79-2"></span>8.4.1 **Interfaces to Standard Software Modules**

void Csm\_MainFunction (

**[SWS\_Csm\_01044]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode, the Csm\_CallbackNotification shall

**[SWS\_Csm\_91017]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode and CsmProcessingMode is set to CRYPTO\_PROCESSING\_ASYNC and CsmJobInterfaceUsePort is set to CRYPTO\_USE\_PORT\_OPTIMIZED, the CSM shall trigger CallbackNotification service.

80 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* API to be called cyclically to process the requested jobs. The Csm\_MainFunction shall check the queues for jobs to pass to the underlying CRYIF.

*File*

CryIf.h

CryIf\_Key-

CryIf\_Key-ElementCopy-

CryIf\_Key-

CryIf\_Key-

CryIf\_Key-ExchangeCalc-

CryIf\_Key-

CryIf\_KeySet-

CryIf\_Process-

CryIf\_Random-

8.4.3 **Optional Interfaces**

*API Function Header File Description*

**[SWS\_Csm\_91101]**⌈

Det\_Report-

<span id="page-80-0"></span>⌋()

⌋()

Secret

Partial

CryIf\_CancelJob CryIf.h This interface dispatches the job cancellation function to the configured crypto driver object.

target key.

CryIf\_KeyCopy CryIf.h This function shall copy all key elements from the source key to a

ElementCopy CryIf.h This function shall copy a key elements from one key to a target key.

ElementGet CryIf.h This function shall dispatch the get key element function to the configured crypto driver object.

ElementSet CryIf.h This function shall dispatch the set key element function to the configured crypto driver object.

Generate CryIf.h This function shall dispatch the key generate function to the configured crypto driver object.

Seed CryIf.h This function shall dispatch the random seed function to the configured crypto driver object.

this callout shall be called.

Det\_ReportError Det.h Service to report development errors.

crypto driver object.

driver object.

Valid CryIf.h This function shall dispatch the set key valid function to the configured

Job CryIf.h This interface dispatches the received jobs to the configured crypto

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

key element into the destination key element.

CryIf.h This function shall dispatch the key exchange common shared secret calculation function to the configured crypto driver object.

Copies a key element to another key element. The keyElementOffsets and keyElementCopyLength allows to copy just parts of the source

81 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-81-0"></span>8.4.4 **Configurable interfaces** 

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

following condition is met:

*(in)*

8.4.4.1 **<Csm\_ApplicationCallbackNotification>**

*Service Name* <Csm\_ApplicationCallbackNotification>

void <Csm\_ApplicationCallbackNotification> (

job JobID of the operation that caused the callback

result Contains the result of the cryptographic operation.

CSM notifies the application that a job has finished. The function name is

**[SWS\_Csm\_01090]** ⌈ Csm\_ApplicationCallbackNotification shall be called once at the end when an asynchronous job's call has been finished, i.e. the given operation mode has been completely processed, the job has been aborted due to an

error or the the job has been cancelled. Thus, if a job's call processed multiple

**[SWS\_Csm\_01095]** ⌈ The CSM shall call the application callback function if the

operation modes, i.e. CRYPTO\_OPERATIONMODE\_STREAMSTART or

Csm\_ApplicationCallbackNotification is called only once.

(CsmJob/CsmJobInterfaceUsePort == CRYPTO\_USE\_FNC) &&

configurable. The function name itself is derived from "{CsmJob/CsmJobPrimitive

const Crypto\_JobType\* job, Crypto\_ResultType result

CallbackRef}/CsmCallbackFunc".

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

CRYPTO\_OPERATIONMODE\_SINGLECALL,

(CsmJob/CsmJobPrimitiveCallbackRef != 0)

82 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) &&

For the service interface the callback service shall be called if the asynchronous

(CsmJob/CsmJobInterfaceUsePort != CRYPTO\_USE\_FNC)

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} == CRYPTO\_PROCESSING\_ASYN) &&

This chapter is an addition to the specification of the Csm module. Whereas the other

corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

processing is configured:

<span id="page-82-0"></span>**8.5 Service Interface**

<span id="page-82-1"></span>application software and the Csm module.

8.5.1 **Client-Server-Interfaces**

**[SWS\_Csm\_01905]**⌈

*IsService* true

6

7

8

9

*Possible Errors*

8.5.1.1 **CsmKeyManagement\_{Key}**

*Name* CsmKeyManagement\_{Key}

*Comment* Interface to execute the key management functions.

*Variation* ({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE)

1 E\_NOT\_OK Operation failed

CRYPTO\_E\_KEY\_ READ\_FAIL

CRYPTO\_E\_KEY\_ WRITE\_FAIL

CRYPTO\_E\_KEY\_ NOT\_AVAILABLE

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

0 E\_OK Operation successful

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

denied.

denied.

available.

NOT\_VALID Request failed, the key is not valid.

The service request failed because read access was

The service request failed because write access was

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

13 CRYPTO\_E\_KEY\_ The service request failed because of uninitialized source

The service request failed because the key is not

⌋()

83 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

EMPTY key element.

destination element.

*Comment* This function shall copy all key elements from the source key to a target key.

*Comment* Holds the identifier of the key whose key element shall be the

Derives a new key by using the key elements in the given key. The given key

key element with the id 1 of the key identified by targetCryptoKeyId.

contains the key elements for the password and salt. The derived key is stored in the

*Comment* Holds the identifier of the key which is used to store the derived

*Operation* KeyCopy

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

*Operation* KeyElementCopy

*Type* uint32

key.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

*Parameters*

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

*Operation* KeyDerive

84 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* This function shall copy a key elements from one key to a target key

copy operation.

destination element.

for the copy operation.

*Comment* Holds the identifier of the key element which shall be the source for the

*Comment* Holds the identifier of the key whose key element shall be the

*Comment* Holds the identifier of the key element which shall be the destination

*Variation* --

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

keyElementId

*Direction* IN

*Type* uint32

targetKeyId

*Type* uint32

*Parameters*

*Possible Errors*

*Variation* --

*Parameters*

85 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Holds the identifier of the key element which shall be the source for the

*Comment* This function shall copy parts of a a key elements from one key to parts of a target

*Comment* This is the offset of the source key element indicating the start index of

*Comment* This is the offset of the destination key element indicating the start

copy operation.

the copy operation.

index of the copy operation.

*Comment* Specifies the number of bytes that shall be copied.

destination element.

for the copy operation.

*Comment* Holds the identifier of the key whose key element shall be the

*Comment* Holds the identifier of the key element which shall be the destination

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

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

*Possible Errors*

targetKeyId

*Type* uint32

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

86 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE CRYPTO\_E\_KEY\_SIZE\_MISMATCH

the key element in the provided buffer.

*Type* Csm\_KeyDataType\_{Crypto}

*Comment* Retrieves the key element bytes from a specific key element of the key and stores

*Comment* Holds the identifier of the key element to be read.

*Comment* Holds the data to the key element bytes to be written.

*Comment* Contains the number of key element bytes.

CRYPTO\_E\_KEY\_EMPTY

*Operation* KeyElementGet

keyElementId

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_NOT\_AVAILABLE

*Comment* Sets the given key element bytes to the key.

CRYPTO\_E\_KEY\_EMPTY

keyLength

E\_OK E\_NOT\_OK

*Operation* KeyElementSet

*Parameters* keyElementId

*Variation* --

keyPtr

*Variation* --

*Parameters*

*Possible Errors*

87 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* uint32

*Comment* Holds the identifier of the key element to be written.

*Comment* Holds the data to the key element bytes to be processed.

*Comment* Contains the number of key element bytes.

*Comment* Calculates the public value of the current user for the key exchange and stores the

*Type* Csm\_KeyDataType\_{Crypto}

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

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

publicValuePtr

*Direction* OUT

*Variation* --

publicValueLengthPtr

*Type* uint32

*Direction* INOUT

*Possible Errors*

*Variation* --

*Parameters*

keyLength

keyPtr

88 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the pointer to the memory location where the public value shall

*Comment* Holds a pointer to the memory location in which the public value length in

bytes is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is

*Comment* Holds the pointer to the memory location containing the partner's

*Comment* Contains the number of bytes of the partner pulic value

*Variation* --

CRYPTO\_E\_BUSY

partnerPublicValuePtr

*Direction* IN

*Variation* --

partnerPublicValueLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

*Operation* KeyGenerate

*Variation* --

*Possible Errors*

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

stored as a key element in the same key.

*Type* Csm\_KeyDataType\_{Crypto}

public value

E\_OK E\_NOT\_OK

*Operation* KeyExchangeCalcSecret

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

89 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Generates new key material and store it in the key identified by keyId.

*Operation* KeySetValid

*Variation* --

*Operation* RandomSeed

seedPtr

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.2 **CsmHash\_{PrimitiveCfg}**

*Name* CsmHash\_{PrimitiveCfg}

NAME)}

seedLength

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

⌋(SRS\_Csm\_00066)

**[SWS\_Csm\_00946]**⌈

*IsService* true

*Variation*

*Comment* Sets the given key element bytes to the key.

CRYPTO\_E\_BUSY

*Type* Csm\_KeyDataType\_{Crypto}

*Comment* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

*Comment* Contains the length of the seed in bytes.

*Comment* Holds the data which shall be used for the random seed initialization.

E\_OK E\_NOT\_OK

90 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

*Comment* Synchronous processing interface to execute the hash calculation.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

1 E\_NOT\_OK Operation failed

*Type* Csm\_HashDataType\_{Crypto}

*Comment* Contains the data to be hashed.

*Type* Csm\_HashResultType\_{Crypto}

*Comment* Contains the data of the hash.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be hashed.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Streaming approach of the hash calculation.

dataBuffer

dataLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

E\_OK E\_NOT\_OK

resultBuffer

resultLength

*Direction* IN

*Possible Errors*

*Operation* Hash

*Variation* --

*Parameters*

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

91 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the length in bytes of the hash.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

8.5.1.3 **CsmMacGenerate\_{PrimitiveCfg}**

*Name* CsmMacGenerate\_{PrimitiveCfg}

*Comment* Synchronous processing interface to execute the MAC generation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

generated of.

*Type* Csm\_MacGenerateDataType\_{Crypto}

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Contains the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

dataBuffer

dataLength

*Type* uint32

*Direction* IN

*Variation* --

resultBuffer

*Direction* IN

**[SWS\_Csm\_09000]**⌈

*IsService* true

*Possible Errors*

9

*Operation* MacGenerate

*Variation* --

*Parameters*

92 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* Csm\_MacGenerateResultType\_{Crypto}

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

8.5.1.4 **CsmMacVerify\_{PrimitiveCfg}**

*Name* CsmMacVerify\_{PrimitiveCfg}

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the MAC verification.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00936]**⌈

*IsService* true

*Possible Errors*

9

*Operation* MacVerify

*Possible Errors*

resultLength

*Comment* Contains the data of the MAC.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the MAC.

93 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Variation* --

dataBuffer

dataLength

*Direction* IN

*Type* uint32

verified.

*Type* Csm\_MacVerifyCompareType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the MAC to be verified.

*Comment* Contains the MAC to be verified.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

*Direction* IN

*Variation* --

*Direction* IN

compareLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

resultBuffer

compareBuffer

*Type* Csm\_MacVerifyDataType\_{Crypto}

*Comment* Contains the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Parameters*

*Possible Errors*

94 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

8.5.1.5 **CsmEncrypt\_{PrimitiveCfg}**

*Name* CsmEncrypt\_{PrimitiveCfg}

*Comment* Synchronous processing interface to execute the encryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Encrypts the given data and store the ciphertext in the memory location pointed by

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be encrypted.

*Type* Csm\_EncryptDataType\_{Crypto}

*Comment* Contains the data to be encrypted.

*Type* Csm\_EncryptResultType\_{Crypto}

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

the result pointer.

*Direction* IN

*Type* uint32

*Direction* IN

*Variation* --

result

dataBuffer

dataLength

**[SWS\_Csm\_00947]**⌈

*IsService* true

*Possible Errors*

9

*Operation* Encrypt

*Variation* --

*Parameters*

95 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to execute the decryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the decryption.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.6 **CsmDecrypt\_{PrimitiveCfg}**

*Name* CsmDecrypt\_{PrimitiveCfg}

⌋(SRS\_CryptoStack\_00906)

**[SWS\_Csm\_01906]**⌈

*IsService* true

*Possible Errors*

9

*Operation* Decrypt

*Possible Errors*

resultLength

*Comment* Contains the data of the cipher.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the cipher.

96 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Variation* --

dataBuffer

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

*Comment* Synchronous processing interface to execute the AEAD encryption.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.1.7 **CsmAEADEncrypt\_{PrimitiveCfg}**

*Name* CsmAEADEncrypt\_{PrimitiveCfg}

resultBuffer

resultLength

*Direction* IN

*Type* Csm\_DecryptDataType\_{Crypto}

*Comment* Contains the data to be decrypted.

*Type* Csm\_DecryptResultType\_{Crypto}

*Comment* Contains the data of the decrypted plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the decrypted plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data to be decrypted.

*Parameters*

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01910]**⌈

97 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*IsService* true

*Possible Errors*

9

*Operation* AEADEncrypt

*Variation* --

*Parameters*

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

plaintextBuffer

*Direction* IN

plaintextLength

*Direction* IN

*Variation* --

*Direction* IN

associatedDataBuffer

associatedDataLength

*Type* uint32

*Comment* Streaming approach of the AEAD encryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* Csm\_AEADEncryptPlaintextType\_{Crypto}

encrypted with AEAD.

authentication).

*Comment* Contains the plaintext to be encrypted with AEAD.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* This element Contains the length in bytes of the plaintext to be

*Comment* Contains the data of the header (that is not part of the encryption but

NOT\_VALID Request failed, the key is not valid.

source key element.

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

98 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_AEADEncryptAssociatedDataType\_{Crypto}

*Type* uint32

*Comment* Contains the length in bytes of the data of the header.

*Type* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the AEAD cipher.

*Comment* Contains the data of the AEAD cipher.

*Type* Csm\_AEADEncryptTagType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the Tag.

*Comment* Contains the data of the Tag.

*Direction* IN

*Variation* --

ciphertextBuffer

*Direction* OUT

ciphertextLengthPtr

*Type* uint32

*Direction* INOUT

*Variation* --

*Direction* OUT

*Type* uint32

*Direction* INOUT

CRYPTO\_E\_BUSY

8.5.1.8 **CsmAEADDecrypt\_{PrimitiveCfg}**

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01915]**⌈

*Possible Errors*

tagBuffer

tagLength

99 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

*Name* CsmAEADDecrypt\_{PrimitiveCfg}

*IsService* true

*Possible Errors*

9

*Operation* AEADDecrypt

*Variation* --

*Parameters*

*Comment* Synchronous processing interface to execute the AEAD decryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Type* Csm\_AEADDecryptCiphertextType\_{Crypto}

*Comment* Contains the ciphertext to be decrypted with AEAD.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the ciphertext to be decrypted with

*Comment* Contains the data of the header (that is not part of the encryption but

NOT\_VALID Request failed, the key is not valid.

source key element.

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

ciphertextBuffer

*Direction* IN

ciphertextLength

*Direction* IN

*Variation* --

*Direction* IN

associatedDataBuffer

*Type* uint32

AEAD.

authentication) .

*Comment* Streaming approach of the AEAD decryption.

100 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* Csm\_AEADDecryptAssociatedDataType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the header.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* Contains the data of the decrypted AEAD plaintext.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the data of the decrypted AEAD

*Type* Csm\_AEADDecryptPlaintextType\_{Crypto}

*Type* Csm\_AEADDecryptTagType\_{Crypto}

*Comment* Contains the data of the Tag.

associatedDataLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

tagBuffer

tagLength

*Type* uint32

*Direction* IN

*Variation* --

plaintextBuffer

*Direction* OUT

plaintextLength

*Variation* --

*Direction* OUT

resultBuffer

*Type* uint32

*Direction* INOUT

plaintext.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

101 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Synchronous processing interface to generate a signature.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

source key element.

*Comment* Contains the data from which the signature shall be generated.

1 E\_NOT\_OK Operation failed

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

CRYPTO\_E\_KEY\_EMPTY

8.5.1.9 **CsmSignatureGenerate\_{PrimitiveCfg}**

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Streaming approach of the signature generation.

*Name* CsmSignatureGenerate\_{PrimitiveCfg}

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00903]**⌈

*IsService* true

*Possible Errors*

9

*Operation* SignatureGenerate

dataBuffer

*Direction* IN

dataLength

*Variation* --

*Parameters*

*Possible Errors*

102 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_SignatureGenerateDataType\_{Crypto}

*Comment* Contains the length in bytes of the data from which the signature shall

*Type* uint32

be generated.

*Comment* Contains the signature.

*Type* Csm\_SignatureGenerateResultType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the signature.

*Comment* Synchronous processing interface to execute the signature verification.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Direction* IN

*Variation* --

*Direction* OUT

resultBuffer

resultLength

*Type* uint32

*Direction* INOUT

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_EMPTY

8.5.1.10 **CsmSignatureVerify\_{PrimitiveCfg}**

*Name* CsmSignatureVerify\_{PrimitiveCfg}

*Variation* --

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00943]**⌈

*IsService* true

9

*Possible Errors*

*Possible Errors*

103 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-NAME)}

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized

short or too long for that key element.

source key element.

*Type* Csm\_SignatureVerifyDataType\_{Crypto}

*Comment* Contains the data for whichs signature shall be verified.

*Comment* Contains the length in bytes of the data for whichs signature shall be

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Type* Csm\_SignatureVerifyCompareType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the length in bytes of the signature to be verified.

*Comment* Contains the signature to be verified.

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Interface to verify a signature.

dataBuffer

*Direction* IN

dataLength

*Type* uint32

verified.

*Direction* IN

*Variation* --

compareBuffer

*Direction* IN

compareLength

*Direction* IN

*Variation* --

*Direction* OUT

*Type* Crypto\_VerifyResultType

resultBuffer

*Type* uint32

*Operation* SignatureVerify

*Variation* --

*Parameters*

104 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed, entropy of random number

generator is exhausted.

*Comment* Contains the verification result.

*Comment* Synchronous processing interface to execute the random number generation.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

*Comment* Synchronous processing interface to execute the random number generation.

*Type* Csm\_RandomGenerateResultType\_{Crypto}

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Comment* Contains the random number

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

8.5.1.11 **CsmRandomGenerate\_{PrimitiveCfg}**

CRYPTO\_E\_ENTROPY\_

EXHAUSTED

resultBuffer

resultLength

*Direction* OUT

*Type* uint32

*Direction* INOUT

*Name* CsmRandomGenerate\_{PrimitiveCfg}

NAME)}

4

*Variation* --

*Parameters*

*Operation* RandomGenerate

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00902]**⌈

*IsService* true

*Variation*

*Possible Errors*

*Possible Errors*

105 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the job has been

*Comment* Contains the length in bytes of the data of random number.

*Variation* --

CRYPTO\_E\_BUSY

8.5.2 **Client-Server-Interfaces (DATA\_REFERENCES)**

CRYPTO\_E\_ENTROPY\_EXHAUSTED

*Comment* Asynchronous processing interface to execute the hash calculation.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

canceled.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Comment* Cancels the job.

*Comment* Utilize the random seed service.

dataBuffer

*Direction* IN

*Type* Csm\_DataPtr

E\_OK E\_NOT\_OK

*Possible Errors*

8.5.2.1 **CsmHash**

**[SWS\_Csm\_91051]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Operation* Hash

*Variation* --

*Parameters*

*Name* CsmHash

<span id="page-105-0"></span>⌋(SRS\_CryptoStack\_00090)

106 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* References the data to be hashed.

*Comment* References the data of the hash.

*Comment* Contains the length in bytes of the hash.

*Comment* Contains the length in bytes of the data to be hashed.

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

*Comment* Asynchronous processing interface to execute the MAC generation.

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

E\_OK E\_NOT\_OK

*Possible Errors*

⌋(SRS\_CryptoStack\_00090)

8.5.2.2 **CsmMacGenerate**

*Name* CsmMacGenerate

9

**[SWS\_Csm\_91052]**⌈

*IsService* true

*Possible Errors*

resultLength

*Type* Csm\_DataPtr

resultBuffer

dataLength

107 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

NOT\_VALID Request failed, the key is not valid.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data from which a MAC shall be

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

E\_OK E\_NOT\_OK

memory location pointed to by the MAC pointer.

generated of.

*Comment* References the data of the MAC.

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Operation* CancelJob

*Variation* --

dataBuffer

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

*Type* Csm\_DataPtr

resultBuffer

dataLength

*Type* Csm\_DataPtr

*Operation* MacGenerate

*Possible Errors*

*Variation* --

*Parameters*

108 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

resultLength

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.3 **CsmMacVerify**

*Name* CsmMacVerify

9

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

*Operation* CancelJob

*Variation* --

*Possible Errors* E\_OK

109 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data from which a MAC shall be generated of.

*Comment* Contains the length in bytes of the data for whichs MAC shall be

*Comment* Uses the given data to perform a MAC generation and stores the MAC in the

memory location pointed to by the MAC pointer.

*Operation* MacVerify

dataBuffer

*Direction* IN

*Variation* --

*Type* uint32

verified.

*Comment* References the MAC to be verified.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

compareLength

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

resultBuffer

*Type* Csm\_DataPtr

compareBuffer

dataLength

*Type* Csm\_DataPtr

*Variation* --

*Parameters*

110 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the length in BITS of the MAC to be verified.

111 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Encrypts the given data and stores the ciphertext in the memory location pointed by

CRYPTO\_E\_JOB\_CANCELED

*Possible Errors*

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

9

8.5.2.4 **CsmEncrypt**

**[SWS\_Csm\_91054]**⌈ *Name* CsmEncrypt

*IsService* true

*Possible Errors*

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the encryption.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

E\_OK E\_NOT\_OK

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

the result pointer.

*Operation* CancelJob

*Variation* --

*Possible Errors*

*Operation* Encrypt

*Variation* --

CRYPTO\_E\_KEY\_EMPTY

112 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters*

*Possible Errors*

dataBuffer

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the decryption.

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.5 **CsmDecrypt**

**[SWS\_Csm\_91055]**⌈ *Name* CsmDecrypt

*IsService* true

resultLength

*Type* Csm\_DataPtr

result

dataLength

*Type* Csm\_DataPtr

*Comment* References the data to be encrypted.

*Comment* References the data of the cipher.

*Comment* Contains the length in bytes of the cipher.

*Comment* Contains the length in bytes of the data to be encrypted.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

the resultBuffer pointer.

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

dataLength

*Type* Csm\_DataPtr

dataBuffer

*Operation* CancelJob

*Variation* --

*Possible Errors*

*Operation* Decrypt

*Variation* --

*Parameters*

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Decrypts the given data and stores the plaintext in the memory location pointed by

*Comment* References the data to be decrypted.

E\_OK E\_NOT\_OK

1 E\_NOT\_OK Operation failed

*Possible Errors*

9

113 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the length in bytes of the data to be decrypted.

resultBuffer

*Type* Csm\_DataPtr

*Comment* References the data of the decrypted plaintext.

*Comment* Contains the length in bytes of the decrypted plaintext.

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Comment* Asynchronous processing interface to execute the AEAD encryption.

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

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.6 **CsmAEADEncrypt**

*Name* CsmAEADEncrypt

9

**[SWS\_Csm\_91056]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

resultLength

114 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

key element.

*Operation* AEADEncrypt

*Variation* --

*Parameters*

*Comment* Streaming approach of the AEAD encryption.

*Type* Csm\_DataPtr

*Comment* References the plaintext to be encrypted with AEAD.

encrypted with AEAD.

but authentication).

*Comment* This element Contains the length in bytes of the plaintext to be

*Comment* References the data of the header (that is not part of the encryption

plaintextBuffer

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

ciphertextBuffer

*Direction* OUT

*Variation* --

ciphertextLengthPtr

*Type* Csm\_DataPtr

associatedDataBuffer

*Type* Csm\_DataPtr

*Type* uint32

115 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* References the data of the AEAD cipher.

*Comment* Contains the length in bytes of the data of the header.

*Type* uint32

*Direction* INOUT

*Type* Csm\_DataPtr

*Comment* References the data of the Tag.

*Comment* Contains the length in bytes of the data of the Tag.

*Variation* --

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

> E\_OK E\_NOT\_OK

*Comment* Asynchronous processing interface to execute the AEAD decryption.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

*Operation* CancelJob

*Variation* --

⌋(SRS\_CryptoStack\_00090)

8.5.2.7 **CsmAEADDecrypt**

*Name* CsmAEADDecrypt

**[SWS\_Csm\_91057]**⌈

*IsService* true

*Comment* Cancels the job.

E\_OK E\_NOT\_OK

*Possible Errors*

*Possible Errors*

tagLength

tagBuffer

*Comment* Contains the length in bytes of the data of the AEAD cipher.

116 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_JOB\_CANCELED

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

117 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Possible Errors*

9

*Operation* AEADDecrypt

*Variation* --

*Parameters*

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

*Comment* References the ciphertext to be decrypted with AEAD.

*Comment* Contains the length in bytes of the ciphertext to be decrypted with

*Comment* References the data of the header (that is not part of the encryption

1 E\_NOT\_OK Operation failed

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

ciphertextBuffer

*Direction* IN

*Variation* --

ciphertextLength

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

associatedDataLength

*Type* uint32

associatedDataBuffer

*Type* Csm\_DataPtr

but authentication).

*Type* uint32

AEAD.

*Comment* Streaming approach of the AEAD decryption.

*Type* Csm\_DataPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

plaintextBuffer

*Direction* OUT

*Variation* --

plaintextLength

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID

E\_OK E\_NOT\_OK

*Possible Errors*

resultBuffer

*Type* uint32

*Direction* INOUT

plaintext.

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

*Type* Csm\_DataPtr

tagLength

*Type* Csm\_DataPtr

*Comment* References the data of the Tag.

tagBuffer

*Comment* Contains the length in bytes of the data of the header.

*Comment* Contains the length in BITS of the data of the Tag.

*Comment* References the data of the decrypted AEAD plaintext.

*Comment* Contains the length in bytes of the data of the decrypted AEAD

118 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_KEY\_SIZE\_MISMATCH

E\_OK E\_NOT\_OK

*Comment* Asynchronous processing interface to generate a signature.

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

*Operation* CancelJob

*Variation* --

*Possible Errors*

CRYPTO\_E\_JOB\_CANCELED

CRYPTO\_E\_KEY\_EMPTY

*Operation* CancelJob

*Variation* --

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91058]**⌈

*IsService* true

*Possible Errors*

8.5.2.8 **CsmSignatureGenerate**

*Name* CsmSignatureGenerate

9

*Possible Errors*

*Comment* Cancels the job.

119 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_JOB\_CANCELED

E\_OK E\_NOT\_OK

*Operation* SignatureGenerate

*Variation* --

*Parameters*

*Possible Errors*

*Comment* Operation to generate a signature.

*Type* Csm\_DataPtr

*Comment* References the data from which the signature shall be generated.

*Comment* Contains the length in bytes of the data from which the signature shall

dataBuffer

*Direction* IN

*Variation* --

*Type* uint32

be generated.

*Comment* References the signature.

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

resultLength

*Type* uint32

*Direction* INOUT

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

*Variation* --

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

8.5.2.9 **CsmSignatureVerify**

**[SWS\_Csm\_91059]**⌈

*Type* Csm\_DataPtr

resultBuffer

dataLength

120 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the length in bytes of the signature.

Request failed because the key element is not partially accessible and the provided key element length is too

The service request failed because of uninitialized source

short or too long for that key element.

CANCELED Request failed because the job has been canceled.

*Name* CsmSignatureVerify

9

*IsService* true

*Possible Errors*

*Comment* Asynchronous processing interface to execute the signature verification.

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

NOT\_VALID Request failed, the key is not valid.

key element.

CRYPTO\_E\_JOB\_CANCELED

*Comment* References the data for which signature shall be verified.

E\_OK E\_NOT\_OK

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Comment* Cancels the job.

*Operation* CancelJob

*Comment* Operation to verify a signature.

dataBuffer

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

dataLength

*Type* Csm\_DataPtr

*Variation* --

*Operation* SignatureVerify

*Possible Errors*

*Variation* --

*Parameters*

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

121 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the length in bytes of the data for which signature shall be

verified.

*Comment* References the signature to be verified.

*Comment* Contains the length in bytes of the signature to be verified.

*Type* Csm\_DataPtr

*Variation* --

compareBuffer

*Direction* IN

*Variation* --

compareLength

*Direction* IN

*Variation* --

*Direction* OUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

*Possible* 0 E\_OK Operation successful

CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.2.10 **CsmRandomGenerate**

*Name* CsmRandomGenerate

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91060]**⌈

*IsService* true

*Possible Errors*

*Type* Crypto\_VerifyResultType

*Comment* Contains the verification result.

resultBuffer

*Type* uint32

122 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Asynchronous processing interface to execute the random number generation.

Request failed, entropy of random number

Request failed because the job has been

generator is exhausted.

canceled.

*Errors* 1 E\_NOT\_OK Operation failed

CRYPTO\_E\_ENTROPY\_

E\_OK E\_NOT\_OK

*Comment* References the random number.

EXHAUSTED

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Variation* --

*Operation* RandomGenerate

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

*Comment* Cancels the job.

resultBuffer pointer.

*Direction* OUT

*Variation* --

*Type* uint32

*Direction* INOUT

*Variation* --

CRYPTO\_E\_BUSY

CRYPTO\_E\_ENTROPY\_EXHAUSTED

E\_OK E\_NOT\_OK

⌋(SRS\_CryptoStack\_00090)

resultLength

*Type* Csm\_DataPtr

resultBuffer

4

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Generates a random number and stores it in the memory location pointed by the

123 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the length in bytes of the data of random number.

Request failed because the job has been

<span id="page-123-0"></span>8.5.3 **Client-Server-Interfaces (Key Management)**

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Operation* KeySetValid

*Comment* Operation to set a key valid.

*Variation* --

*Variation* --

*Comment* Cancels the job.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

*Type* uint32

*Comment* Identifier of the key.

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

canceled.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

key

E\_OK E\_NOT\_OK

8.5.3.1 **CsmJobKeySetValid**

*Name* CsmJobKeySetValid

*Comment* Interface to set a key valid.

**[SWS\_Csm\_91035]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Parameters*

*Possible Errors*

⌋()

124 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the job has been

8.5.3.2 **CsmJobRandomSeed**

*Name* CsmJobRandomSeed

9

*Variation* --

*Operation* RandomSeed

*Comment* Interface to random seed operation.

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

E\_OK E\_NOT\_OK

<sup>12</sup> CRYPTO\_E\_JOB\_ CANCELED

*Operation* CancelJob

*Comment* Cancels the job.

*Comment* Utilize the random seed service.

*Type* uint32

*Comment* Identifier of the key.

*Type* Csm\_DataPtr

*Direction* IN

*Variation* --

*Direction* IN

*Variation* --

seedPtr

key

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

CRYPTO\_E\_JOB\_CANCELED

VALID Request failed, the key is not valid.

canceled.

1 E\_NOT\_OK Operation failed

**[SWS\_Csm\_91036]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Variation* --

*Parameters*

125 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Holds the data which shall be used for the random seed initialization.

seedLength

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

*Operation* KeyGenerate

*Comment* Cancels the job.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CANCELED Request failed because the job has been canceled.

source key element.

The service request failed because of uninitialized

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

E\_OK E\_NOT\_OK

8.5.3.3 **CsmJobKeyGenerate**

*Name* CsmJobKeyGenerate

9

*Comment* Interface to execute key generation.

**[SWS\_Csm\_91037]**⌈

*IsService* true

*Possible Errors*

*Possible Errors*

*Possible Errors*

⌋()

126 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Generates new key material and stores it in the key identified by keyId.

CRYPTO\_E\_JOB\_CANCELED

*Variation* --

key

E\_OK E\_NOT\_OK

CRYPTO\_E\_BUSY

*Type* uint32

*Comment* Identifier of the key.

*Direction* IN

*Variation* --

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_ READ\_FAIL

CRYPTO\_E\_KEY\_ WRITE\_FAIL

CRYPTO\_E\_KEY\_

<sup>10</sup> CRYPTO\_E\_KEY\_ SIZE\_MISMATCH

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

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

*Parameters*

*Possible Errors*

8.5.3.4 **CsmJobKeyDerive**

*Name* CsmJobKeyDerive

6

7

9

*Comment* Interface to execute key derive.

**[SWS\_Csm\_91038]**⌈

*IsService* true

*Possible Errors*

⌋()

127 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

key element.

*Comment* Cancels the job.

*Type* uint32

*Comment* Identifier of the key.

key.

*Direction* IN

*Variation* --

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

8.5.3.5 **CsmJobKeyExchangeCalcPubVal**

*Name* CsmJobKeyExchangeCalcPubVal

CRYPTO\_E\_KEY\_READ\_FAIL CRYPTO\_E\_KEY\_WRITE\_FAIL CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_SIZE\_MISMATCH

CRYPTO\_E\_KEY\_EMPTY

targetKeyId

E\_OK E\_NOT\_OK E\_OK E\_NOT\_OK

CRYPTO\_E\_JOB\_CANCELED

Derives a new key by using the key elements in the given key. The given key

key element with the id 1 of the key identified by targetCryptoKeyId.

contains the key elements for the password and salt. The derived key is stored in the

*Comment* Holds the identifier of the key which is used to store the derived

*Variation* --

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

**[SWS\_Csm\_91039]**⌈

*IsService* true

⌋()

*Variation* --

*Operation* KeyDerive

key

128 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Interface to execute calculation of the public value for key exchange.

The service request failed because of uninitialized

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Variation* --

*Operation* KeyExchangeCalcPubVal

key

*Type* uint32

*Direction* IN

*Variation* --

publicValuePtr

*Direction* OUT

*Variation* --

publicValueLengthPtr

*Type* uint32

*Comment* Cancels the job.

public key in the provided buffer.

*Comment* Identifier of the key.

*Type* Csm\_KeyDataType\_{Crypto}

be stored.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CRYPTO\_E\_JOB\_CANCELED

*Comment* Calculates the public value of the current user for the key exchange and stores the

CANCELED Request failed because the job has been canceled.

source key element.

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Possible Errors*

*Possible Errors*

*Variation* --

*Parameters*

9

129 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Contains the pointer to the memory location where the public value shall

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

*Direction* INOUT

*Comment*

E\_OK E\_NOT\_OK

*Possible Errors*

**[SWS\_Csm\_91040]**⌈

*IsService* true

9

*Possible Errors*

*Possible Errors*

⌋()

*Variation* --

CRYPTO\_E\_BUSY

8.5.3.6 **CsmJobKeyExchangeCalcSecret**

*Name* CsmJobKeyExchangeCalcSecret

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

*Comment* Interface to execute calculation of shared secret for key exchange.

0 E\_OK Operation successful

2 CRYPTO\_E\_BUSY Request failed, service is still busy.

VALID Request failed, the key is not valid.

CANCELED Request failed because the job has been canceled.

source key element.

The service request failed because of uninitialized

1 E\_NOT\_OK Operation failed

E\_OK E\_NOT\_OK

*Variation* Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CRYPTO\_E\_KEY\_NOT\_

<sup>12</sup> CRYPTO\_E\_JOB\_

<sup>13</sup> CRYPTO\_E\_KEY\_ EMPTY

*Operation* CancelJob

*Variation* --

*Operation* KeyExchangeCalcSecret

*Comment* Cancels the job.

130 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Comment* Calculates the shared secret key for the key exchange with the key material of the

CRYPTO\_E\_JOB\_CANCELED

key identified by the keyId and the partner public key. The shared secret key is

*Comment* Holds the pointer to the memory location containing the partner's

*Comment* Contains the number of bytes of the partner public value.

stored as a key element in the same key.

*Comment* Identifier of the key.

*Type* Csm\_KeyDataType\_{Crypto}

public value.

*Variation* --

key

*Type* uint32

*Direction* IN

*Variation* --

partnerPublicValuePtr

*Direction* IN

*Variation* --

partnerPublicValueLength

*Type* uint32

*Direction* IN

*Variation* --

CRYPTO\_E\_BUSY

*Name* CallbackNotification

*Comment* Interface for the callback notification.

*Possible Errors* -- -- --

CRYPTO\_E\_KEY\_NOT\_VALID CRYPTO\_E\_KEY\_EMPTY

E\_OK E\_NOT\_OK

8.5.3.7 **CallbackNotification**

*IsService* true

*Variation* --

**[SWS\_Csm\_00928]**⌈

*Parameters*

*Possible Errors*

⌋()

131 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Operation Mode is "Start". The job's state shall

be reset, i.e. previous input data and intermediate results shall be deleted.

0x02 Operation Mode is "Update". Used to calculate

0x03 Operation Mode is "Stream Start". Mixture of "Start" and "Update". Used for streaming.

0x07 Operation Mode is "Single Call". Mixture of "Start", "Update" and "Finish".

intermediate results.

shall be finalized.

OPERATIONMODE\_FINISH 0x04 Operation Mode is "Finish". The calculations

Enumeration which operation shall be performed. This enumeration is constructed from a bit mask, where the first bit indicates "Start", the second "Update" and the third

*Operation* CallbackNotification

result

*Direction* IN

*Variation* --

OPERATIONMODE\_START 0x01

*Variation* --

*Possible Errors* --

**[SWS\_Csm\_01029]**⌈

*Range*

*Description*

*Available* 

*Variation* --

*Kind* Enumeration

<span id="page-131-0"></span>⌋(SRS\_CryptoStack\_00090)

8.5.4 **Implementation Data Types**

8.5.4.1 **Crypto\_OperationModeType**

*Name* Crypto\_OperationModeType

CRYPTO\_

CRYPTO\_

UPDATE

CRYPTO\_

CRYPTO\_

CRYPTO\_

"Finish".

*via* Rte\_Csm\_Type.h

SINGLECALL

OPERATIONMODE\_

OPERATIONMODE\_ STREAMSTART

OPERATIONMODE\_

*Parameters*

*Comment* Notifies the application with a return value that the job has finished.

*Comment* Return value that shall be returned to the application

*Type* Crypto\_ResultType

132 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The result of the verification is "true", i.e. the two

The result of the verification is "false", i.e. the two compared elements are not identical. This return code

given as value "0"

shall be given as value "1".

compared elements are identical. This return code shall be

⌋()

*Range*

*Variation* --

*via* Rte\_Csm\_Type.h

*Name* Csm\_DataPtr

*Kind* Const Pointer

*Type* const uint8\*

*Available via* Rte\_Csm\_Type.h

8.5.4.4 **Csm\_KeyDataType\_{Crypto}**

*Name* Csm\_KeyDataType\_{Crypto}

*Variation* --

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00828]**⌈

*Size*

8.5.4.3 **Csm\_DataPtr**

**[SWS\_Csm\_91061]**⌈

*Available* 

⌋()

8.5.4.2 **Crypto\_VerifyResultType**

*Name* Crypto\_VerifyResultType

CRYPTO\_E\_

CRYPTO\_E\_

VER\_OK 0x00

VER\_NOT\_OK 0x01

*Description* Enumeration of the result type of verification operations.

*Description* Byte-pointer to the input or output data.

CryptoKeyElementSize) Elements

**[SWS\_Csm\_01024]**⌈

*Kind* Enumeration

133 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

max({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

*Kind* Array *Element type* uint8

*Description* Array long enough to store any key element of the considered key

E\_OK 0x00 The service request is successful.

denied.

EXHAUSTED 0x03 The service request failed because the entropy of

AVAILABLE 0x05 The service request failed because the key is not available.

E\_JOB\_CANCELED 0x07 The service request failed because the job was canceled

E\_KEY\_EMPTY 0x08 The service request failed because of uninitialized source key element.

Csm module specific return values for use in Std\_ReturnType that could occur on

E\_KEY\_READ\_FAIL 0x04 The service request failed because read access was

E\_KEY\_NOT\_VALID 0x06 The service request failed because key was not valid.

random number generator is exhausted.

E\_NOT\_OK 0x01 The service request failed.

*Variation* Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Available* 

⌋()

*via* Rte\_Csm\_Type.h

8.5.4.5 **Csm\_ResultType**

*from* Std\_ReturnType

*Kind* Type

*Derived* 

*Range*

*Description*

*Available* 

**[SWS\_Csm\_91001]**{OBSOLETE} ⌈ *Name* Csm\_ResultType (obsolete)

E\_ENTROPY\_

E\_KEY\_NOT\_

async.

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00095)

8.5.4.6 **Crypto\_ResultType**

*Name* Crypto\_ResultType

**[SWS\_Csm\_91044]**⌈

*Kind* Enumeration

**Tags:**atp.Status=obsolete

134 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

the random number generator is exhausted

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

E\_NOT\_OK 0x01 The service request failed.

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

*Description* Return for Std\_ReturnType for Cryptostack.

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

8.5.4.7 **Csm\_HashDataType\_{Crypto}**

*Name* Csm\_HashDataType\_{Crypto}

Elements

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

135 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data which shall be hashed.

*Variation* Crypto={ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashDataMaxLength}

*Range*

*Variation* --

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00095)

**[SWS\_Csm\_01920]**⌈

*Available* 

*Available* 

8.5.4.8 **Csm\_HashResultType\_{Crypto}**

*Name* Csm\_HashResultType\_{Crypto}

*Description* Array long enough to store the data of the hash.

8.5.4.9 **Csm\_MacGenerateDataType\_{Crypto}**

*Name* Csm\_MacGenerateDataType\_{Crypto}

GenerateDataMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.10 **Csm\_MacGenerateResultType\_{Crypto}**

GenerateResultLength} Elements

*Description* Array long enough to store the data of the MAC.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_MacGenerateResultType\_{Crypto}

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Elements

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

**[SWS\_Csm\_00927]**⌈

**[SWS\_Csm\_00935]**⌈

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data from which a MAC shall be generated.

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMac

*Size* {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/CsmMac

*Size* {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashResultLength}

**[SWS\_Csm\_00912]**⌈

*Available* 

*Available* 

*Available* 

136 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01921]**⌈

**[SWS\_Csm\_00803]**⌈

**[SWS\_Csm\_00802]**⌈

*Available* 

*Available* 

8.5.4.11 **Csm\_MacVerifyDataType\_{Crypto}**

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data for whichs MAC shall be verified.

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerify

*Size* {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/CsmMacVerifyData

*Name* Csm\_MacVerifyDataType\_{Crypto}

MaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.12 **Csm\_MacVerifyCompareType\_{Crypto}**

*Name* Csm\_MacVerifyCompareType\_{Crypto}

CompareLength}/8 Elements

8.5.4.13 **Csm\_EncryptDataType\_{Crypto}**

*Name* Csm\_EncryptDataType\_{Crypto}

Length} Elements

*Description* Array long enough to store the data to be encrypted.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Description* Array long enough to store a MAC to be verified.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

137 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptDataMax

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01924]**⌈

**[SWS\_Csm\_01923]**⌈

**[SWS\_Csm\_01922]**⌈

8.5.4.14 **Csm\_EncryptResultType\_{Crypto}**

*Description* Array long enough to store the data of the cipher.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.15 **Csm\_DecryptDataType\_{Crypto}**

*Name* Csm\_DecryptDataType\_{Crypto}

Length} Elements

*Description* Array long enough to store the data to be decrypted.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.16 **Csm\_DecryptResultType\_{Crypto}**

*Name* Csm\_DecryptResultType\_{Crypto}

Length} Elements

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptDataMax

*Size* {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/CsmEncryptResultMax

*Name* Csm\_EncryptResultType\_{Crypto}

Length} Elements

138 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Size* {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/CsmDecryptResultMax

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data of the decrypted plaintext.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.17 **Csm\_AEADEncryptPlaintextType\_{Crypto}**

AEADEncryptPlaintextMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_AEADEncryptAssociatedDataType\_{Crypto}

*Description* Array long enough to store the data of the header.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.19 **Csm\_AEADEncryptCiphertextType\_{Crypto}**

*Name* Csm\_AEADEncryptCiphertextType\_{Crypto}

*Description* Array long enough to store the plaintext to be encrypted with AEAD.

8.5.4.18 **Csm\_AEADEncryptAssociatedDataType\_{Crypto}**

*Kind* Array *Element type* uint8

AEADEncryptAssociatedDataMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

*Name* Csm\_AEADEncryptPlaintextType\_{Crypto}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01927]**⌈

**[SWS\_Csm\_01928]**⌈

**[SWS\_Csm\_01925]**⌈

139 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the ciphertext to be decrypted with AEAD.

8.5.4.22 **Csm\_AEADDecryptAssociatedDataType\_{Crypto}**

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecryptCiphertext

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/Csm

AEADEncryptCiphertextMaxLength} Elements

*Description* Array long enough to store the data of the cipher.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.20 **Csm\_AEADEncryptTagType\_{Crypto}**

AEADEncryptTagLength)} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.21 **Csm\_AEADDecryptCiphertextType\_{Crypto}**

*Name* Csm\_AEADDecryptCiphertextType\_{Crypto}

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

MaxLength} Elements

*Description* Array long enough to store the data of the Tag.

*Name* Csm\_AEADEncryptTagType\_{Crypto}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00923]**⌈

**[SWS\_Csm\_00922]**⌈

**[SWS\_Csm\_01926]**⌈

140 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Name* Csm\_AEADDecryptAssociatedDataType\_{Crypto}

AssociatedDataMaxLength} Elements

*Description* Array long enough to store the data of the header.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.23 **Csm\_AEADDecryptTagType\_{Crypto}**

*Description* Array long enough to store the data of the Tag.

*Variation* Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.24 **Csm\_AEADDecryptPlaintextType\_{Crypto}**

AEADDecryptPlaintextMaxLength} Elements

*Description* Array long enough to store the data of the plaintext.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_AEADDecryptPlaintextType\_{Crypto}

*Name* Csm\_AEADDecryptTagType\_{Crypto}

*Available* 

*Available* 

*Available* 

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01075]**⌈

**[SWS\_Csm\_01074]**⌈

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/Csm

AEADDecryptTagLength)}+7)/8) Elements

*Size* (({ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/Csm

*Size* {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/CsmAEADDecrypt

141 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

8.5.4.25 **Csm\_SignatureGenerateDataType\_{Crypto}**

*Kind* Array *Element type* uint8

CsmSignatureGenerateDataMaxLength} Elements

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

*Description* Array long enough to store the data from which the signature shall be generated.

*Name* Csm\_SignatureGenerateDataType\_{Crypto}

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.26 **Csm\_SignatureGenerateResultType\_{Crypto}**

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Description* Array long enough to store the data for whichs signature shall be verified.

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/Csm

CsmSignatureGenerateResultLength} Elements

*Description* Array long enough to store the signature and its length.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.27 **Csm\_SignatureVerifyDataType\_{Crypto}**

SignatureVerifyDataMaxLength} Elements

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_SignatureVerifyDataType\_{Crypto}

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

*Name* Csm\_SignatureGenerateResultType\_{Crypto}

**[SWS\_Csm\_01083]**⌈

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_01076)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

**[SWS\_Csm\_01078]**⌈

**[SWS\_Csm\_01077]**⌈

*Available* 

*Available* 

*Available* 

142 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

⌋(SRS\_CryptoStack\_00090)

*via* Rte\_Csm\_Type.h

<span id="page-142-0"></span>⌋(SRS\_CryptoStack\_00090)

8.5.5.1 **CsmKey\_{Key}**

*Name* CsmKey\_{Key}

**[SWS\_Csm\_01042]**⌈

**[SWS\_Csm\_00930]**⌈

**[SWS\_Csm\_01079]**⌈

*Available* 

*Available* 

8.5.5 **Ports**

8.5.4.28 **Csm\_SignatureVerifyCompareType\_{Crypto}**

SignatureVerifyCompareLength} Elements

*Description* Array long enough to store a signature to be verified.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.29 **Csm\_RandomGenerateResultType\_{Crypto}**

RandomGenerateResultLength) Elements

*Description* Array long enough to store the data of the random number.

*Variation* Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

*Name* Csm\_RandomGenerateResultType\_{Crypto}

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/CsmRandomGenerateConfig/Csm

*Size* {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/Csm

*Name* Csm\_SignatureVerifyCompareType\_{Crypto}

143 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Kind* ProvidedPort *Interface* CsmKeyManagement\_{Key}

*Description* Port related to a specific cryptographic key to execute the key management functions synchronously.

*Port Defined Argument* 

**[SWS\_Csm\_91023]**⌈

*Port Defined Argument Value(s)*

*Variation*

**[SWS\_Csm\_91062]**⌈

*Port Defined Argument Value(s)*

*Name* CsmJob\_{Job}

*Name* CsmJob\_{Job}

*Type* uint32

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

8.5.5.2 **CsmJob\_{Job} (CRYPTO\_USE\_PORT)**

*Variation* {ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE

*Kind* ProvidedPort *Interface* --

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

Primitives/\*.SHORT-NAME)}

8.5.5.3 **CsmJob\_{Job} (CRYPTO\_USE\_PORT\_OPTIMIZED)**

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

NAME)}

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations synchronously.

*Type* uint32

*Value* {ecuc(Csm/CsmKeys/CsmKey/CsmKeyId)}

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_ PORT) &&({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)} != NULL)

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

*Value* {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

SINGLECALL

*Type* Crypto\_OperationModeType

*Value* CRYPTO\_OPERATIONMODE\_

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->Csm

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

*Value(s)*

144 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* Crypto\_OperationModeType

*Kind* ProvidedPort *Interface* --

*Description* Port related to a specific cryptographic job to execute the assigned cryptographic calculations asynchronously.

*Type* uint32

*Value* CRYPTO\_OPERATIONMODE\_

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->Csm

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)}==CRYPTO\_PROCESSING\_

ASYN)&&(CsmJob/CsmJobInterfaceUsePort!=CRYPTO\_USE\_FNC)

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

*Variation*

*Variation*

!= NULL)

8.5.5.4 **CallbackNotification\_{Job}**

*Name* CallbackNotification\_{Job}

*Description* Port for the callback notification.

**[SWS\_Csm\_00934]**⌈

Primitives/\*.SHORT-NAME)}

*Kind* RequiredPort *Interface* CallbackNotification

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} == CRYPTO\_USE\_ PORT\_OPTIMIZED) &&({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)}

145 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

«module» :Crypto

return()

callback with result

Crypto\_ProcessJob(Std\_ReturnType, uint32, Crypto\_JobType\*\*)

<Service>()

<span id="page-145-0"></span>**9 Sequence Diagrams**

**9.1 Asynchronous Calls**

(invocation of the configured callback function).

:Csm

Application «module»

<Service>()

return()

callback with result

146 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-1 Sequence Diagram for Asynchronous Call with Callback**

The following sequence diagrams concentrate on the interaction between the CSM

The following diagram (Sequence diagram for asynchronous call) shows a sample sequence of function calls for a request performed asynchronously. The result of the

> «module» :CryIf

asynchronous function can be accessed after an asynchronous notification

return()

<Service>()

callback with result

<span id="page-145-1"></span>module and software components respectively the ECU state manager.

return with result()

<Service>()

<span id="page-146-0"></span>**9.2 Synchronous Calls**

return with result()

<Service>()

:Application

147 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The following diagram (Sequence diagram for synchronous calls) shows a sample sequence of function calls with the scheduler for a request performed synchronously.

return with result()

**Figure 9-2 Sequence Diagram for Synchronous Call**

<Service>()

«module» :CryIf

«module» :Csm

AUTOSAR CP R19-11

«module» :Crypto

<span id="page-147-0"></span>**10 Configuration**

*SWS\_BSWGeneral.*

**10.1How to Read this Chapter**

specification.

CSM.

148 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

containers. In order to support the specification Chapter 10.1 describes

<span id="page-147-1"></span>Chapter 10.3 specifies published information of the module CSM.

<span id="page-147-2"></span>**10.2Containers and Configuration Parameters**

meanings of the parameters describe Chapters 7 and Chapter 8.

CsmGeneral: EcucParamConfContainerDef

+container

+container

+container

+container

+container

+container

+container

**Figure 9-3 Crypto Service Manager Layout**

*Module Description* Configuration of the Csm (CryptoServiceManager) module.

CsmCallbacks 0..1 Container for callback function configurations CsmGeneral 1 Container for common configuration options. CsmInOutRedirections 0..1 Configuration for CSM redirection configurations

CsmJobs 0..1 Container for configuration of CSM jobs. CsmKeys 0..1 Container for CSM key configurations. CsmPrimitives 0..\* Container for configuration of CsmPrimitives

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-148-0"></span>10.2.1 **Csm**

*SWS Item* **ECUC\_Csm\_00818 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name Csm*

*Post-Build Variant Support* false

*Included Containers* 

149 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmDevErrorDetect: EcucBooleanParamDef defaultValue = false

CsmVersionInfoApi: EcucBooleanParamDef defaultValue = false

CsmMainFunctionPeriod: EcucFloatParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

CsmQueues 0..1 Container for CSM queue configurations

+parameter

+parameter

+parameter

**Figure 9-4 Crypto Service Manager General Layout**

*Pre-compile time* X All Variants

 true: detection and notification is enabled. false: detection and notification is disabled.

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

CsmGeneral: EcucParamConfContainerDef

<span id="page-149-0"></span>10.2.2 **CsmGeneral**

*SWS Item* **ECUC\_Csm\_00002 :** 

*SWS Item* **ECUC\_Csm\_00001 :**  *Name* CsmDevErrorDetect

*Type* EcucBooleanParamDef

*Parent Container* CsmGeneral

*Description* Container for common configuration options.

*Container Name* CsmGeneral

*Parent Container* Csm

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Default value* false *Post-Build Variant Value* false

*Class* 

*Class* 

150 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function Csm\_MainFunction in seconds.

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

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00003 :**  *Name* CsmVersionInfoApi *Parent Container* CsmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Csm\_00113 :**  *Name* CsmMainFunctionPeriod

*Type* EcucFloatParamDef

151 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+literal

+destination

+destination

CRYPTO\_USE\_FNC: EcucEnumerationLiteralDef CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

> CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_USE\_PORT\_OPTIMIZED: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+destination

+destination

+destination

CRYPTO\_PROCESSING\_ASYNC: EcucEnumerationLiteralDef

CRYPTO\_PROCESSING\_SYNC: EcucEnumerationLiteralDef

CsmJobs: EcucParamConfContainerDef

CsmJobId: EcucIntegerParamDef

CsmJobInterfaceUsePort: EcucEnumerationParamDef

min = 0 max = 4294967295 symbolicNameValue = true CsmJobPriority: EcucIntegerParamDef

min = 0 max = 4294967295

CsmJobPrimitiveRef: EcucReferenceDef

+reference

+reference

+parameter

+parameter

+parameter

+reference

+reference

+parameter

*Description* Container for configuration of CSM jobs.

*SWS Item* **ECUC\_Csm\_00112 :** 

*Container Name* CsmJobs *Parent Container* Csm

+reference

CsmJobPrimitiveCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobQueueRef: EcucReferenceDef

CsmJobKeyRef: EcucReferenceDef

CsmInOutRedirectionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmProcessingMode: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

<span id="page-151-0"></span>10.2.3 **CsmJobs**

*Class* 

*Multiplicity Configuration* 

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

152 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

**Figure 9-5 CsmJobs Layout**

Container for configuration of CSM job. The container name

serves as a symbolic name for the identifier of a job

*Post-build time* --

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

*Range* CRYPTO\_USE\_FNC Port is not used.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

symbolic name for the identifier of a job configuration.

*Container Name Multiplicity Scope / Dependency* 

*Configuration Parameters* 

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

*Variant Value* false

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*SWS Item* **ECUC\_Csm\_00118 :** 

*SWS Item* **ECUC\_Csm\_00119 :** 

*Included Containers* 

<span id="page-152-0"></span>10.2.4 **CsmJob**

*Class* 

*Class* 

153 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

CRYPTO\_USE\_PORT Port is used.

CRYPTO\_USE\_PORT\_OPTIMIZED DATA\_REFERENCE is used.

The higher the value, the higher the job's priority.

*Pre-compile time* X All Variants

*Description* Determines how the interface shall be used for that job. Synchronous processing

the job. The caller will be notified by the corresponding callback.

*Pre-compile time* X All Variants

returns with the result while asynchronous processing returns without processing

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_PROCESSING\_SYNC --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_PROCESSING\_ASYNC --

*Description* This parameter refers to the used redirection.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CsmInOutRedirections ]

*Scope / Dependency* 

*Class* 

scope: local

*SWS Item* **ECUC\_Csm\_00120 :**  *Name* CsmJobPriority

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Priority of the job.

*Parent Container* CsmJob

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00276 :**  *Name* CsmProcessingMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00263 :**  *Name* CsmInOutRedirectionRef

*Parent Container* CsmJob

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmJob

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

154 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Csm\_00126 :**  *Name* CsmJobKeyRef

*Type* Reference to [ CsmKey ]

*Description* This parameter refers to the key which shall be used for the CsmPrimitive. It's possible to use a CsmKey for different jobs

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

The referred CsmCallback is called when the crypto job has been finished.

Different jobs may refer to one CsmPrimitive. The referred CsmPrimitive

The queue is used if the underlying crypto driver object is busy. The queue

provides detailed information on the actual cryptographic routine.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the used CsmCallback.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the used CsmPrimitive.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00125 :**  *Name* CsmJobQueueRef

*Description* This parameter refers to the queue.

*SWS Item* **ECUC\_Csm\_00122 :**  *Name* CsmJobPrimitiveRef

*Type* Reference to [ CsmPrimitives ]

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00123 :** 

*Name* CsmJobPrimitiveCallbackRef

*Type* Reference to [ CsmCallback ]

155 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

refers also to the channel which is used.

*Type* Reference to [ CsmQueue ]

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Value Configuration Class Pre-compile time* X All Variants

+subContainer

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-155-0"></span>10.2.5 **CsmKeys**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00005 :** 

*Description* Container for CSM key configurations.

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmKeys *Parent Container* Csm

CsmKey 0..\*

*Class* 

156 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

configuration.

**Figure 9-6 Crypto Service Manager Keys Layout**

AUTOSAR CP R19-11

CsmKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

max = 4294967295

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeyUsePort: EcucBooleanParamDef

Container for configuration of a CSM key. The container name

serves as a symbolic name for the identifier of a key

min = 0

+destination

+parameter

+reference

+parameter

157 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* This parameter refers to the used CryIfKey. The underlying CryIfKey refers to a specific CryptoKey in the Crypto Driver.

*Description* Container for configuration of a CSM key. The container name serves as a

*Description* Identifier of the CsmKey. The set of actually configured identifiers shall be

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

True: RTE interfaces used for this key False: No RTE interfaces used for this key

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryIfKey ]

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

consecutive and gapless.

symbolic name for the identifier of a key configuration.

<span id="page-156-0"></span>10.2.6 **CsmKey**

*SWS Item* **ECUC\_Csm\_00014 :** 

*SWS Item* **ECUC\_Csm\_00015 :** 

*Container Name* CsmKey *Parent Container* CsmKeys

*Name* CsmKeyId *Parent Container* CsmKey

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*Parent Container* CsmKey

*Scope / Dependency* scope: local

*Name* CsmKeyRef *Parent Container* CsmKey

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00016 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00127 :**  *Name* CsmKeyUsePort

*Type* EcucBooleanParamDef

*Description* Does the key need RTE interfaces?

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 9-7 Crypto Service Manager Queues Layout**

*Value Configuration Class Pre-compile time* X All Variants

+subContainer

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-157-0"></span>10.2.7 **CsmQueues**

*SWS Item* **ECUC\_Csm\_00007 :** 

*SWS Item* **ECUC\_Csm\_00032 :** 

*Container Name* CsmQueue *Parent Container* CsmQueues

*Description* Container for CSM queue configurations

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmQueues

*Parent Container* Csm

CsmQueue 1..\*

*Configuration Parameters* 

*Included Containers* 

<span id="page-157-1"></span>10.2.8 **CsmQueue**

*Class* 

158 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

A queue has two tasks:

hardware is busy and

AUTOSAR CP R19-11

CsmChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

CsmQueueSize: EcucIntegerParamDef min = 1

+parameter

Container for configuration of a CSM queue.

2. refer to channel which shall be used

1. queue jobs which cannot be processed since the underlying

+reference

max = 4294967295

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

*Value Configuration Class Pre-compile time* X All Variants

*Description* Refers to the underlying Crypto Interface channel.

*Type* Symbolic name reference to [ CryIfChannel ]

*Value Configuration Class Pre-compile time* X All Variants

A queue has two tasks:

busy and

*SWS Item* **ECUC\_Csm\_00034 :**  *Name* CsmQueueSize *Parent Container* CsmQueue

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00033 :**  *Name* CsmChannelRef *Parent Container* CsmQueue

*Multiplicity Configuration* 

*Class* 

*Class* 

159 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

+destination

+destination

+destination

+destination

+destination

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

160 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R19-11

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Container for configuration of a CSM redirection.

A redirection let a CSM job use a specific key element as input or/and

A redirection let a CSM job use a specific key element as input

**Figure 9-8 Crypto Service Manager CsmInOutRedirections Layout**

or/and output.

Container for configuration of a CSM redirection.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-160-0"></span>10.2.9 **CsmInOutRedirections**

*Parent Container* Csm

CsmInOutRedirection 1..\*

<span id="page-160-1"></span>10.2.10 **CsmInOutRedirection**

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

161 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

162 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

163 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

<span id="page-163-0"></span>10.2.11 **CsmPrimitives**

*Parent Container* Csm

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00006 :**  *Container Name* CsmPrimitives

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

164 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Container Name Multiplicity Scope / Dependency* 

CsmJobKeyExchangeCalcPubVa

CsmAEADDecrypt 0..1 Configuration of AEAD decryption primitives CsmAEADEncrypt 0..1 Configuration of AEAD encryption primitives CsmDecrypt 0..1 Configurations of Decryption primitives CsmEncrypt 0..1 Configurations of Encryption primitives CsmHash 0..1 Container for Hash Configurations CsmJobKeyDerive 0..1 Configurations of KeyDerive primitives

CsmJobKeyGenerate 0..1 Configurations of KeyGenerate primitives CsmJobKeySetValid 0..1 Configurations of KeySetValid primitives CsmJobRandomSeed 0..1 Configurations of RandomSeed primitives CsmMacGenerate 0..1 Configurations of MacGenerate primitives CsmMacVerify 0..1 Configurations of MacVerify primitives

CsmRandomGenerate 0..1 Configurations of RandomGenerate primitives CsmSignatureGenerate 0..1 Configurations of SignatureGenerate primitives CsmSignatureVerify 0..1 Configurations of SignatureVerify primitives

<sup>l</sup>0..1 Configurations of KeyExchangeCalcPubVal primitives CsmJobKeyExchangeCalcSecret 0..1 Configurations of KeyExchangeCalcSecret primitives

165 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmHash: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CsmHashConfig:

EcucParamConfContainerDef CsmHashAlgorithmFamily:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Csm\_00021 :** 

*Description* Container for Hash Configurations

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmHash *Parent Container* CsmPrimitives

<span id="page-165-0"></span>10.2.12 **CsmHash**

*Configuration Parameters* 

*Included Containers* 

+parameter

EcucEnumerationParamDef

CsmHashAlgorithmFamilyCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> CsmHashAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmHashAlgorithmSecondaryFamilyCustom: EcucStringParamDef

CsmHashAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

> CsmHashAlgorithmModeCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

CsmHashDataMaxLength: EcucIntegerParamDef min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CsmHashResultLength: EcucIntegerParamDef min = 1 max = 4294967295

lowerMultiplicity = 0 upperMultiplicity = 1

166 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-9 CsmHash Layout**

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM hash. The container name serves as a symbolic name for the identifier of a key

configuration.

*Description* Container for configuration of a CSM hash. The container name serves as

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

a symbolic name for the identifier of a key configuration.

CsmHashConfig 1

<span id="page-166-0"></span>10.2.13 **CsmHashConfig**

*Parent Container* CsmHash

*SWS Item* **ECUC\_Csm\_00038 :**  *Name* CsmHashAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00128 :** 

*Name* CsmHashAlgorithmFamilyCustom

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

167 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmHashAlgorithmFamily.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Parent Container* CsmHashConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00131 :**  *Name* CsmHashAlgorithmMode

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOMODE\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00132 :** 

*Type* EcucStringParamDef

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* CsmHashAlgorithmModeCustom

*Description* Name of the custom primitive mode.

*Parent Container* CsmHashConfig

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

*Description* This is the name of the custom algorithm family, if

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

168 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00181 :** 

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00129 :** 

*Type* EcucStringParamDef

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00040 :**  *Name* CsmHashDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmHashConfig

*Parent Container* CsmHashConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Class*

*Scope / Dependency* 

*Name* CsmHashAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This is the second name of the custom algorithm family, if

CRYPTO\_ALGOFAM\_CUSTOM is set as CsmHashAlgorithmSecondaryFamily.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input data length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmHashAlgorithmSecondaryFamilyCustom

169 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Csm\_00130 :**  *Name* CsmHashResultLength *Parent Container* CsmHashConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Description* Size of the output hash length in bytes

170 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

+literal

+literal

CsmMacGenerate: EcucParamConfContainerDef

CsmMacGenerateAlgorithmFamilyCustom: EcucStringParamDef

CsmMacGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmMacGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmMacGenerateAlgorithmSecondaryFamilyCustom: EcucStringParamDef

> CsmMacGenerateAlgorithmModeCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacGenerateAlgorithmKeyLength: EcucIntegerParamDef

CsmMacGenerateAlgorithmMode: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

*Description* Configurations of MacGenerate primitives

<span id="page-170-0"></span>10.2.14 **CsmMacGenerate**

*Configuration Parameters* 

*SWS Item* **ECUC\_Csm\_00022 :**  *Container Name* CsmMacGenerate *Parent Container* CsmPrimitives

min = 1 max = 4294967295

CsmMacGenerateDataMaxLength: EcucIntegerParamDef

CsmMacGenerateResultLength: EcucIntegerParamDef

**Figure 9-10 CsmMacGenerate Layout**

min = 1 max = 4294967295

lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacGenerateConfig: EcucParamConfContainerDef

+subContainer

171 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM mac generation interface.

The container name serves as a symbolic name for the

identifier of a MAC generation interface.

Container for configuration of a CSM mac generation interface. The container name serves as a symbolic name for the identifier of a MAC

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

CsmMacGenerateConfig 1

<span id="page-171-0"></span>10.2.15 **CsmMacGenerateConfig**

*Parent Container* CsmMacGenerate

*SWS Item* **ECUC\_Csm\_00188 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00041 :**  *Container Name* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamily

*Container Name Multiplicity Scope / Dependency* 

generation interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C

172 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CsmMacGenerateAlgorithmFamily

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

if CRYPTO\_ALGOFAM\_CUSTOM is used as

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00133 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00189 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmMacGenerateAlgorithmMode

*SWS Item* **ECUC\_Csm\_00044 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmMacGenerateConfig *Description* Size of the MAC key in bytes

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family,

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmMacGenerateAlgorithmKeyLength

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

173 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmMacGenerateAlgorithmSecondaryFamilyCustom

*Description* This is the second name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Name* CsmMacGenerateAlgorithmSecondaryFamily

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00136 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00134 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00135 :** 

*Parent Container* CsmMacGenerateConfig

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmModeCustom

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

174 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is set as

CsmHashAlgorithmSecondaryFamilyCustom.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00138 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacGenerateResultLength *Parent Container* CsmMacGenerateConfig

*Description* Size of the output MAC length in bytes

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00137 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateDataMaxLength

*Description* Max size of the input data length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

*Class* 

*Class* 

*Type* EcucStringParamDef

175 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmMacVerify: EcucParamConfContainerDef

CsmMacVerifyAlgorithmFamily: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyAlgorithmFamilyCustom: EcucStringParamDef

CsmMacVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmMacVerifyAlgorithmSecondaryFamilyCustom: EcucStringParamDef

CsmMacVerifyDataMaxLength: EcucIntegerParamDef

CsmMacVerifyCompareLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmKeyLength: EcucIntegerParamDef

CsmMacVerifyAlgorithmModeCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyAlgorithmMode: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Csm\_00023 :**  *Container Name* CsmMacVerify *Parent Container* CsmPrimitives

*Description* Configurations of MacVerify primitives

<span id="page-175-0"></span>10.2.16 **CsmMacVerify**

*Configuration Parameters* 

+parameter

min = 1 max = 4294967295

min = 1 max = 4294967295

lowerMultiplicity = 0 upperMultiplicity = 1

CsmMacVerifyConfig: EcucParamConfContainerDef

+subContainer

176 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-11 CsmMacVerify Layout**

Container for configuration of a CSM MAC verification

the identifier of a MAC generation interface

Container for configuration of a CSM MAC verification interface. The container name serves as a symbolic name for the identifier of a MAC

interface. The container name serves as a symbolic name for

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

CsmMacVerifyConfig 1

<span id="page-176-0"></span>10.2.17 **CsmMacVerifyConfig**

*Parent Container* CsmMacVerify

*SWS Item* **ECUC\_Csm\_00051 :** 

*Parent Container* CsmMacVerifyConfig

*Name* CsmMacVerifyAlgorithmFamily

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00049 :**  *Container Name* CsmMacVerifyConfig

*Container Name Multiplicity Scope / Dependency* 

generation interface

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C CRYPTO\_ALGOMODE\_CUSTOM 0xFF

177 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm family used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00139 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00195 :** 

*Parent Container* CsmMacVerifyConfig

*Multiplicity* 1

*Name* CsmMacVerifyAlgorithmMode

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00193 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyAlgorithmKeyLength

*Description* Size of the MAC key in bytes

*Name* CsmMacVerifyAlgorithmFamilyCustom

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

178 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Multiplicity Pre-compile time* X All Variants

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_NOT\_SET 0x0f

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmMacVerifyAlgorithmSecondaryFamilyCustom

*Description* This is the second the name of the custom algorithm, if

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00194 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00140 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00141 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* --

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* CsmMacVerifyAlgorithmSecondaryFamily

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Multiplicity Configuration* 

*Name* CsmMacVerifyAlgorithmModeCustom

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

179 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is set as CsmMacVerifyAlgorithmSecondaryFamily

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Max size of the input data length, for whichs MAC shall be verified, in bytes

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Size of the input MAC length, that shall be verified, in BITS

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00056 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyDataMaxLength

*SWS Item* **ECUC\_Csm\_00142 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyCompareLength

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

180 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

+literal

+literal

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+parameter

+literal

+literal

CsmEncryptAlgorithmModeCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncryptConfig: EcucParamConfContainerDef

CsmEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmEncryptAlgorithmFamilyCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmEncryptAlgorithmMode: EcucEnumerationParamDef

CsmEncryptAlgorithmKeyLength: EcucIntegerParamDef

CsmEncryptDataMaxLength: EcucIntegerParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncryptAlgorithmSecondaryFamilyCustom: EcucStringParamDef

CsmEncryptResultMaxLength: EcucIntegerParamDef

> min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

*SWS Item* **ECUC\_Csm\_00024 :** 

*Description* Configurations of Encryption primitives

*Container Name* CsmEncrypt *Parent Container* CsmPrimitives

<span id="page-180-0"></span>10.2.18 **CsmEncrypt**

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

181 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-12 CsmEncrypt Layout**

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmEncryptAlgorithmFamily.

an encryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Configuration Parameters* 

CsmEncryptConfig 1

<span id="page-181-0"></span>10.2.19 **CsmEncryptConfig**

*Parent Container* CsmEncrypt

*SWS Item* **ECUC\_Csm\_00182 :**  *Name* CsmEncryptAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00143 :** 

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Name* CsmEncryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

*Parent Container* CsmEncryptConfig

*SWS Item* **ECUC\_Csm\_00057 :**  *Container Name* CsmEncryptConfig

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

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

*Scope / Dependency* 

182 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_XTS 0x06

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00060 :**  *Name* CsmEncryptAlgorithmMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00153 :** 

*Parent Container* CsmEncryptConfig

*Multiplicity* 1

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

*SWS Item* **ECUC\_Csm\_00191 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*Class* 

*Class* 

183 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmEncryptAlgorithmModeCustom

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the custom secondary algorithm family used for the crypto service

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmEncryptAlgorithmSecondaryFamilyCustom

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00144 :** 

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00190 :** 

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmSecondaryFamily

*Class* 

184 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*SWS Item* **ECUC\_Csm\_00146 :**  *Name* CsmEncryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Description* Max size of the input plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the output cipher length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* CsmEncryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00147 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptResultMaxLength

*Multiplicity Configuration* 

*Class* 

*Class* 

185 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

+literal

+literal

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

+literal

+literal

+parameter

+literal

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmDecryptAlgorithmFamilyCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CsmDecryptAlgorithmModeCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

+parameter

+literal

+literal

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_12ROUNDS: EcucEnumerationLiteralDef

+literal

CRYPTO\_ALGOMODE\_20ROUNDS: EcucEnumerationLiteralDef

+literal

+literal

186 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-13 CsmDecrypt Layout**

+literal

+literal

+literal

+literal

+literal

+literal

CsmDecryptConfig: EcucParamConfContainerDef

+subContainer

CsmDecrypt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> CsmDecryptAlgorithmFamily: EcucEnumerationParamDef

CsmDecryptResultMaxLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecryptDataMaxLength: EcucIntegerParamDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecryptAlgorithmKeyLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecryptAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmDecryptAlgorithmSecondaryFamilyCustom: EcucStringParamDef

min = 1 max = 4294967295 CsmDecryptAlgorithmMode: EcucEnumerationParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_8ROUNDS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

an decryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-186-0"></span>10.2.20 **CsmDecrypt**

*Configuration Parameters* 

CsmDecryptConfig 1

<span id="page-186-1"></span>10.2.21 **CsmDecryptConfig**

*Parent Container* CsmDecrypt

*SWS Item* **ECUC\_Csm\_00066 :**  *Name* CsmDecryptAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00148 :** 

*Parent Container* CsmDecryptConfig

*Multiplicity* 0..1

*Name* CsmDecryptAlgorithmFamilyCustom

*Parent Container* CsmDecryptConfig

*SWS Item* **ECUC\_Csm\_00064 :**  *Container Name* CsmDecryptConfig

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

*SWS Item* **ECUC\_Csm\_00025 :** 

*Description* Configurations of Decryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Container Name* CsmDecrypt *Parent Container* CsmPrimitives

187 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

used as CsmDecryptAlgorithmFamily.

*Description* Name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is

*Type* EcucStringParamDef

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00068 :**  *Name* CsmDecryptAlgorithmMode

*Type* EcucEnumerationParamDef

*Parent Container* CsmDecryptConfig

*Multiplicity* 1

*Post-Build* 

*Multiplicity Configuration* 

*Class* 

*Variant Value* false

*SWS Item* **ECUC\_Csm\_00067 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*Class* 

*Class* 

188 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* -- *Value Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_XTS 0x06

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the custom secondary algorithm family used for the crypto service

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmDecryptAlgorithmSecondaryFamilyCustom

*Multiplicity Configuration Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00152 :** 

*Parent Container* CsmDecryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00149 :** 

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00150 :** 

*Parent Container* CsmDecryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptAlgorithmSecondaryFamily

*Name* CsmDecryptAlgorithmModeCustom

*Class* 

*Class* 

*Scope / Dependency* 

189 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Class Link time* --

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00155 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptResultMaxLength

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00154 :**  *Name* CsmDecryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input ciphertext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the output plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

190 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+destination

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

+destination

+literal

+literal

191 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-14 CsmAEADEncrypt Layout**

CsmAEADEncryptConfig: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

> CsmAEADEncryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADEncryptQueueRef: EcucReferenceDef

+reference

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

CsmAEADEncrypt: EcucParamConfContainerDef

CsmAEADEncryptAlgorithmKeyLength: EcucIntegerParamDef

CsmAEADEncryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADEncryptKeyRef: EcucReferenceDef

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

CsmAEADEncryptPlaintextMaxLength: EcucIntegerParamDef

CsmAEADEncryptAssociatedDataMaxLength: EcucIntegerParamDef

CsmAEADEncryptAlgorithmFamilyCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 AUTOSAR CP R19-11

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

> CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmAEADEncryptCiphertextMaxLength: EcucIntegerParamDef

> CsmAEADEncryptTagLength: EcucIntegerParamDef

CsmAEADEncryptAlgorithmModeCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295

+parameter

+parameter

+parameter

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

<span id="page-191-0"></span>10.2.22 **CsmAEADEncrypt**

*Configuration Parameters* 

CsmAEADEncryptConfig 1

<span id="page-191-1"></span>10.2.23 **CsmAEADEncryptConfig**

*Parent Container* CsmAEADEncrypt

*SWS Item* **ECUC\_Csm\_00074 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00184 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Parent Container* CsmAEADEncryptConfig

*SWS Item* **ECUC\_Csm\_00072 :**  *Container Name* CsmAEADEncryptConfig

*Name* CsmAEADEncryptAlgorithmFamily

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

an encryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Name* CsmAEADEncryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

192 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is used as

CsmAEADEncryptAlgorithmFamily.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_GCM 0x07

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptAlgorithmKeyLength

*Description* Size of the AEAD encryption key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmAEADEncryptAlgorithmModeCustom

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00076 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00187 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* --

*Parent Container* CsmAEADEncryptConfig

*Name* CsmAEADEncryptAlgorithmMode

*SWS Item* **ECUC\_Csm\_00075 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Class* 

*Class* 

193 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptAssociatedDataMaxLength

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptCiphertextMaxLength

*Description* Max size of the output ciphertext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptPlaintextMaxLength

*Description* Max size of the input plaintext length in bytes

*Description* Max size of the input associated data length in bytes

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00158 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00160 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00159 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Class* 

*Class* 

*Class* 

194 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used for that encryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the queue used for that encryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00156 :**  *Name* CsmAEADEncryptQueueRef *Parent Container* CsmAEADEncryptConfig

*Type* Reference to [ CsmQueue ]

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00157 :**  *Name* CsmAEADEncryptKeyRef *Parent Container* CsmAEADEncryptConfig

*Type* Reference to [ CsmKey ]

*SWS Item* **ECUC\_Csm\_00161 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAEADEncryptTagLength *Parent Container* CsmAEADEncryptConfig

*Description* Size of the output Tag length in bytes

*Class* 

*Class* 

*Class* 

*Class* 

195 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmAEADDecryptAssociatedDataMaxLength: EcucIntegerParamDef

EcucIntegerParamDef

CsmAEADDecryptAlgorithmFamilyCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

+destination

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

> min = 1 max = 4294967295 lowerMultiplicity = 0

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

CsmAEADDecryptTagLength: upperMultiplicity = 1

+parameter

+parameter

max = 4294967295 CsmAEADDecryptPlaintextMaxLength:

+parameter

*No Included Containers* 

CsmAEADDecryptConfig: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

> CsmAEADDecryptQueueRef: EcucReferenceDef

CsmAEADDecrypt: EcucParamConfContainerDef

CsmAEADDecryptAlgorithmFamily: EcucEnumerationParamDef

CsmAEADDecryptAlgorithmKeyLength: EcucIntegerParamDef

CsmAEADDecryptAlgorithmMode: EcucEnumerationParamDef

CsmAEADDecryptKeyRef: EcucReferenceDef

> min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

min = 1

CsmAEADDecryptCiphertextMaxLength: EcucIntegerParamDef

+reference +destination

EcucIntegerParamDef

CsmAEADDecryptAlgorithmModeCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295

196 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-15 CsmAEADDecrypt Layout**

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

<span id="page-196-0"></span>10.2.24 **CsmAEADDecrypt**

*Configuration Parameters* 

CsmAEADDecryptConfig 1

<span id="page-196-1"></span>10.2.25 **CsmAEADDecryptConfig**

*Parent Container* CsmAEADDecrypt

*SWS Item* **ECUC\_Csm\_00082 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00185 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Parent Container* CsmAEADDecryptConfig

*SWS Item* **ECUC\_Csm\_00080 :**  *Container Name* CsmAEADDecryptConfig

*Name* CsmAEADDecryptAlgorithmFamily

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

an decryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Name* CsmAEADDecryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

197 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is used as

CsmAEADDecryptAlgorithmFamily.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_GCM 0x07

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptAlgorithmKeyLength

*Description* Size of the AEAD decryption key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmAEADDecryptAlgorithmModeCustom

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00084 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00186 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* --

*Parent Container* CsmAEADDecryptConfig

*Name* CsmAEADDecryptAlgorithmMode

*SWS Item* **ECUC\_Csm\_00083 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Class* 

*Class* 

198 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptAssociatedDataMaxLength

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptCiphertextMaxLength

*Description* Max size of the input ciphertext in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptPlaintextMaxLength

*Description* Size of the output plaintext length in bytes

*Description* Max size of the input associated data length in bytes

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00165 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00162 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00163 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Class* 

*Class* 

*Class* 

199 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used for that decryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the queue used for that decryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00081 :**  *Name* CsmAEADDecryptQueueRef *Parent Container* CsmAEADDecryptConfig

*Type* Reference to [ CsmQueue ]

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00086 :**  *Name* CsmAEADDecryptKeyRef *Parent Container* CsmAEADDecryptConfig

*Type* Reference to [ CsmKey ]

*SWS Item* **ECUC\_Csm\_00164 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAEADDecryptTagLength *Parent Container* CsmAEADDecryptConfig

*Description* Size of the input Tag length in BITS

*Class* 

*Class* 

*Class* 

*Class* 

200 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*No Included Containers* 

201 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

+literal

+literal

+literal

+literal

+literal

+parameter

CsmSignatureGenerate: EcucParamConfContainerDef

CsmSignatureGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmSignatureGenerateAlgorithmMode: EcucEnumerationParamDef

CsmSignatureGenerateAlgorithmModeCustom: EcucStringParamDef

CsmSignatureGenerateDataMaxLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

CsmSignatureGenerateAlgorithmFamilyCustom: EcucStringParamDef

CsmSignatureGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

CsmSignatureGenerateAlgorithmSecondaryFamilyCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CsmSignatureGenerateConfig: EcucParamConfContainerDef

+subContainer

202 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-16 CsmSignatureGenerate Layout**

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

CsmSignatureGenerateKeyLength: EcucIntegerParamDef

> min = 1 max = 4294967295

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

> min = 1 max = 4294967295

+literal

+parameter

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

CsmSignatureGenerateResultLength: EcucIntegerParamDef

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for

the identifier of signature generation interface.

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for the identifier of signature

203 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x16 CRYPTO\_ALGOFAM\_ED25519 0x14 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-202-0"></span>10.2.26 **CsmSignatureGenerate**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmSignatureGenerateConfi

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00089 :** 

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00166 :** 

*Parent Container* CsmSignatureGenerateConfig

*Included Containers* 

g

*Description* 

*SWS Item* **ECUC\_Csm\_00028 :**  *Container Name* CsmSignatureGenerate

<span id="page-202-1"></span>10.2.27 **CsmSignatureGenerateConfig**

*Container Name* CsmSignatureGenerateConfig

*Name* CsmSignatureGenerateAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00087 :** 

*Parent Container* CsmSignatureGenerate

*Description* Configurations of SignatureGenerate primitives

1

generation interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x15

*Name* CsmSignatureGenerateAlgorithmFamilyCustom

*Container Name Multiplicity Scope / Dependency* 

*Description* Name of the custom algorithm family used for the crypto service.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00091 :**

*Name* CsmSignatureGenerateAlgorithmMode

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00168 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmSignatureGenerateConfig

*Class* 

*Type* EcucStringParamDef

This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as CsmSignatureGenerateAlgorithmFamily.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmSignatureGenerateAlgorithmModeCustom

*Value Configuration Class Pre-compile time* X All Variants

CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0b CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0a

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

204 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Post-build time* --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Name* CsmSignatureGenerateAlgorithmSecondaryFamily

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00183 :** 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00167 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Parent Container* CsmSignatureGenerateConfig

205 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

service. This is the second name of the custom algorithm family, if

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmSignatureGenerateAlgorithmSecondaryFamilyCustom

*Multiplicity Configuration Pre-compile time* X All Variants

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is set as

CsmSignatureGenerateAlgorithmSecondaryFamily.

*Class Link time* --

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00170 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureGenerateResultLength *Parent Container* CsmSignatureGenerateConfig

*Description* Size of the output signature length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00090 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureGenerateKeyLength *Parent Container* CsmSignatureGenerateConfig

*Description* Size of the signature generate key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity Configuration* 

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00169 :**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureGenerateDataMaxLength

*Parent Container* CsmSignatureGenerateConfig *Description* Size of the input data length in bytes

206 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* --

*Post-build time* --

*Scope / Dependency* scope: local

*No Included Containers* 

207 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+parameter

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

> min = 1 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

CsmSignatureVerifyKeyLength: EcucIntegerParamDef

CRYPTO\_ALGOMODE\_RSASSA\_PSS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

208 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-17 CsmSignatureVerify Layout**

CsmSignatureVerifyConfig: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

> CsmSignatureVerifyAlgorithmFamily: EcucEnumerationParamDef

CsmSignatureVerifyAlgorithmFamilyCustom: EcucStringParamDef

CsmSignatureVerifyAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmSignatureVerifyAlgorithmSecondaryFamilyCustom: EcucStringParamDef

> CsmSignatureVerifyAlgorithmModeCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 4294967295

CsmSignatureVerifyDataMaxLength: EcucIntegerParamDef

CsmSignatureVerifyCompareLength: EcucIntegerParamDef

CsmSignatureVerify: EcucParamConfContainerDef

CsmSignatureVerifyAlgorithmMode: EcucEnumerationParamDef

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for

the identifier of signature verification interface.

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for the identifier of signature

<span id="page-208-0"></span>10.2.28 **CsmSignatureVerify**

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

<span id="page-208-1"></span>10.2.29 **CsmSignatureVerifyConfig**

*SWS Item* **ECUC\_Csm\_00094 :**  *Container Name* CsmSignatureVerifyConfig

*Parent Container* CsmSignatureVerify

*Name* CsmSignatureVerifyAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00096 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00171 :** 

*Parent Container* CsmSignatureVerifyConfig

*Description* Configurations of SignatureVerify primitives

verification interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x15

*Name* CsmSignatureVerifyAlgorithmFamilyCustom

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x16 CRYPTO\_ALGOFAM\_ED25519 0x14 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

209 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as

CsmSignatureVerifyAlgorithmFamily.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0B CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0A

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00098 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00174 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyAlgorithmModeCustom

*Name* CsmSignatureVerifyAlgorithmMode

*Class* 

*Type* EcucStringParamDef

210 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00172 :** 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00173 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyAlgorithmSecondaryFamily

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmSignatureVerifyAlgorithmFamily.

service. This is the name of the custom algorithm family, if

*Name* CsmSignatureVerifyAlgorithmSecondaryFamilyCustom

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

211 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Number of the least significant bytes of the signature, for which the verification shall be calculated.

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Description* Max size of the input data, for which the signature shall be verified, in

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00192 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureVerifyKeyLength *Parent Container* CsmSignatureVerifyConfig

*Description* Size of the signature verify key in bytes

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00175 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyDataMaxLength

bytes.

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00176 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyCompareLength

212 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*No Included Containers* 

213 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmRandomGenerate: EcucParamConfContainerDef

CsmRandomGenerateAlgorithmFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmFamilyCustom: EcucStringParamDef

CsmRandomGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmRandomGenerateAlgorithmSecondaryFamilyCustom: EcucStringParamDef

CsmRandomGenerateAlgorithmModeCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CsmRandomGenerateConfig: EcucParamConfContainerDef

214 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-18 CsmRandomGenerate Layout**

CsmRandomGenerateResultLength: EcucIntegerParamDef

CsmRandomGenerateAlgorithmMode:

EcucEnumerationParamDef CRYPTO\_ALGOMODE\_CTRDRBG:

+literal

+literal

+literal

EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

min = 1 max = 4294967295

+parameter

+parameter

+parameter

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of

a random generator configuration.

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of a random generator

<span id="page-214-0"></span>10.2.30 **CsmRandomGenerate**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmRandomGenerateConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00105 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00031 :**  *Container Name* CsmRandomGenerate

<span id="page-214-1"></span>10.2.31 **CsmRandomGenerateConfig**

*SWS Item* **ECUC\_Csm\_00103 :** 

*Parent Container* CsmRandomGenerate

*Container Name* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmFamily

configuration.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Description* Configurations of RandomGenerate primitives

*Container Name Multiplicity Scope / Dependency* 

215 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C

CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmRandomGenerateAlgorithmFamilyCustom

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmRandomAlgorithmFamily

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00177 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Scope /* scope: local

*Class* 

*Value* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00107 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmRandomGenerateAlgorithmMode

*Parent Container* CsmRandomGenerateConfig

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

216 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Dependency* 

*SWS Item* **ECUC\_Csm\_00180 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00178 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00179 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Parent Container* CsmRandomGenerateConfig

*Class* 

*Parent Container* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmModeCustom

*Description* Name of the custom algorithm mode used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as CsmRandomGenerateAlgorithmFamily.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmRandomGenerateAlgorithmSecondaryFamilyCustom

*Description* Name of the custom secondary algorithm family used for the crypto

RandomAlgorithmSecondaryFamily.

CRYPTO\_ALGOFAM\_CUSTOM is set as Csm

service. This is the second name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmRandomGenerateAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

217 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

<span id="page-217-0"></span>10.2.32 **CsmJobKeySetValid**

*SWS Item* **ECUC\_Csm\_00196 :**  *Container Name* CsmJobKeySetValid *Parent Container* CsmPrimitives

<span id="page-217-1"></span>10.2.33 **CsmJobKeySetValidConfig**

*SWS Item* **ECUC\_Csm\_00204 :**  *Container Name* CsmJobKeySetValidConfig

*Parent Container* CsmJobKeySetValid

*Description* Configurations of KeySetValid primitives

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00106 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmRandomGenerateResultLength *Parent Container* CsmRandomGenerateConfig

*Description* Size of the random generate key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

CsmJobKeySetValidConfig 1

*Included Containers* 

*Class* 

*Class* 

218 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Container for configuration of a CSM key set valid operation. The container

identifier of a key configuration.

Container for configuration of a CSM key set valid operation. The container name serves as a symbolic name for the

name serves as a symbolic name for the identifier of a key configuration.

*No Included Containers* 

219 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CsmJobRandomSeed: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeedConfig:

+subContainer

EcucParamConfContainerDef CsmRandomSeedAlgorithmFamily:

+parameter

EcucEnumerationParamDef

CsmJobRandomSeedAlgorithmFamilyCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 CsmJobRandomSeedAlgorithmMode:

+parameter

+parameter

+parameter

+parameter

+parameter

CsmJobRandomSeedAlgorithmModeCustom: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobRandomSeedAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobRandomSeedAlgorithmSecondaryFamilyCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

220 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

EcucEnumerationParamDef CRYPTO\_ALGOMODE\_CMAC:

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

Container for configuration of a CSM Ramdom Seed

the identifier of a random seed configuration.

Container for configuration of a CSM random seed operation. The container name serves as a symbolic name for the identifier of a random

operation. The container name serves as a symbolic name for

**Figure 9-19 CsmJobRandomSeed Layout**

<span id="page-220-0"></span>10.2.34 **CsmJobRandomSeed**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmJobRandomSeedConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00208 :** 

*Parent Container* CsmJobRandomSeedConfig

*Name* CsmJobRandomSeedAlgorithmMode

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Csm\_00197 :**  *Container Name* CsmJobRandomSeed

<span id="page-220-1"></span>10.2.35 **CsmJobRandomSeedConfig**

*SWS Item* **ECUC\_Csm\_00261 :** 

*Parent Container* CsmJobRandomSeed

*SWS Item* **ECUC\_Csm\_00207 :** 

*Type* EcucStringParamDef

*Parent Container* CsmJobRandomSeedConfig

*Container Name* CsmJobRandomSeedConfig

seed configuration.

*Name* CsmJobRandomSeedAlgorithmFamilyCustom

*Description* Configurations of RandomSeed primitives

*Container Name Multiplicity Scope / Dependency* 

221 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used.

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Name* CsmJobRandomSeedAlgorithmModeCustom

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmJobRandomSeedAlgorithmSecondaryFamily

*Pre-compile time* X All Variants

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00209 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00210 :** 

*Parent Container* CsmJobRandomSeedConfig

*Type* EcucEnumerationParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope /* scope: local

*Configuration* 

*Value* 

*Class* 

*Class* 

*Parent Container* CsmJobRandomSeedConfig

222 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_NOT\_SET 0x0f

*Link time* -- *Post-build time* --

*Dependency* 

*SWS Item* **ECUC\_Csm\_00211 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00206 :** 

*Name* CsmRandomSeedAlgorithmFamily *Parent Container* CsmJobRandomSeedConfig

*Type* EcucEnumerationParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant* false

*Class* 

*Parent Container* CsmJobRandomSeedConfig

*Name* CsmJobRandomSeedAlgorithmSecondaryFamilyCustom

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is used.

*Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

service. This is the second name of the custom algorithm family, if

223 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

EcucEnumerationParamDef CRYPTO\_ALGOFAM\_HKDF:

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

EcucEnumerationParamDef CRYPTO\_ALGOMODE\_CMAC:

EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

+literal

+literal

*Link time* -- *Post-build time* --

*Value Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*No Included Containers* 

CsmJobKeyDerive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyDeriveConfig: EcucParamConfContainerDef

+subContainer

scope: local

+parameter

CsmJobKeyDeriveAlgorithmFamiliy:

CsmJobKeyDeriveAlgorithmMode:

CsmJobKeyDeriveAlgorithmModeCustom: EcucStringParamDef

CsmJobKeyDeriveAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

*SWS Item* **ECUC\_Csm\_00198 :** 

<span id="page-223-0"></span>10.2.36 **CsmJobKeyDerive**

+parameter

224 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-20 CsmJobKeyDerive Layout**

AUTOSAR CP R19-11

CRYPTO\_ALGOMODE\_CTRDRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

Container for configuration of a CSM key derive operation. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM key derive operation. The container

name serves as a symbolic name for the identifier of a key derive

a key derive configuration.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Container Name* CsmJobKeyDerive *Parent Container* CsmPrimitives

<span id="page-224-0"></span>10.2.37 **CsmJobKeyDeriveConfig**

*Parent Container* CsmJobKeyDerive

*SWS Item* **ECUC\_Csm\_00215 :** 

*Parent Container* CsmJobKeyDeriveConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobKeyDeriveAlgorithmMode

*SWS Item* **ECUC\_Csm\_00216 :** 

*Parent Container* CsmJobKeyDeriveConfig

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00213 :**  *Container Name* CsmJobKeyDeriveConfig

*Name* CsmJobKeyDeriveAlgorithmFamiliy

*Configuration Parameters* 

CsmJobKeyDeriveConfig 1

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

*Description* Configurations of KeyDerive primitives

*Container Name Multiplicity Scope / Dependency* 

configuration.

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_HKDF -- CRYPTO\_ALGOFAM\_KDFX963 0x25 CRYPTO\_ALGOFAM\_PBKDF2 0x24

*Link time* -- *Post-build time* --

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

225 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmJobKeyDeriveAlgorithmSecondaryFamily

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

scope: local

*SWS Item* **ECUC\_Csm\_00217 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00218 :** 

*Parent Container* CsmJobKeyDeriveConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Parent Container* CsmJobKeyDeriveConfig

*Name* CsmJobKeyDeriveAlgorithmModeCustom

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

226 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

Container for configuration of a CSM key generate operation. The container name serves as a symbolic name for the

identifier of a key generate configuration.

+literal

CsmJobKeyGenerate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyGenerateConfig:

+subContainer

EcucParamConfContainerDef CsmJobKeyGenerateAlgorithmFamiliy:

+parameter

+parameter

+parameter

+parameter

<span id="page-226-0"></span>10.2.38 **CsmJobKeyGenerate**

*Parent Container* CsmPrimitives

*Configuration Parameters* 

CsmJobKeyGenerateConfig 1

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00199 :**  *Container Name* CsmJobKeyGenerate

*Description* Configurations of KeyGenerate primitives

*Container Name Multiplicity Scope / Dependency* 

EcucEnumerationParamDef

CsmJobKeyGenerateAlgorithmMode: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOMODE\_NOT\_SET

CsmJobKeyGenerateAlgorithmModeCustom: EcucStringParamDef

CsmJobKeyGenerateAlgorithmSecondaryFamily: EcucEnumerationParamDef defaultValue = CRYPTO\_ALGOFAM\_NOT\_SET

**Figure 9-21 CsmJobKeyGenerate Layout**

lowerMultiplicity = 0 upperMultiplicity = 1

227 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP R19-11

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

Container for configuration of a CSM key generate operation. The container name serves as a symbolic name for the identifier of a key

<span id="page-227-0"></span>10.2.39 **CsmJobKeyGenerateConfig**

*SWS Item* **ECUC\_Csm\_00220 :**  *Container Name* CsmJobKeyGenerateConfig

*Parent Container* CsmJobKeyGenerate

*Name* CsmJobKeyGenerateAlgorithmFamiliy

*SWS Item* **ECUC\_Csm\_00222 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*Name* CsmJobKeyGenerateAlgorithmMode

*Default value* CRYPTO\_ALGOMODE\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00224 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Parent Container* CsmJobKeyGenerateConfig

*SWS Item* **ECUC\_Csm\_00223 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Type* EcucEnumerationParamDef

generate configuration.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmJobKeyGenerateAlgorithmModeCustom

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service.

*Pre-compile time* X All Variants

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

228 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmJobKeyGenerateAlgorithmSecondaryFamily

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00225 :** 

*Parent Container* CsmJobKeyGenerateConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*Class* 

229 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmJobKeyExchangeCalcPubVal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcPubValConfig: EcucParamConfContainerDef

+subContainer

230 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

configuration.

1

CsmJobKeyExchangeCalcPubValAlgorithmFamiliy: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustom: EcucStringParamDef

CsmJobKeyExchangeCalcPubValAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmModeCustom: EcucStringParamDef

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustom: EcucStringParamDef

**Figure 9-22 CsmJobKeyExchangeCalcPubVal Layout**

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-229-0"></span>10.2.40 **CsmJobKeyExchangeCalcPubVal**

*Container Name* CsmJobKeyExchangeCalcPubVal

*SWS Item* **ECUC\_Csm\_00200 :** 

*Parent Container* CsmPrimitives

CsmJobKeyExchangeCalcPubValConfi

*Configuration Parameters*

*Included Containers* 

g

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Configurations of KeyExchangeCalcPubVal primitives

*Container Name Multiplicity Scope / Dependency* 

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

Container for configuration of a CSM

JobKeyExchangeCalcPubVal. The container name serves as a symbolic name for the identifier of a key

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef

Container for configuration of a CSM JobKeyExchangeCalcPubVal. The container name serves as a symbolic name for the identifier of a key

<span id="page-230-0"></span>10.2.41 **CsmJobKeyExchangeCalcPubValConfig**

*Container Name* CsmJobKeyExchangeCalcPubValConfig

configuration.

*Name* CsmJobKeyExchangeCalcPubValAlgorithmFamiliy

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

This is the name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Name* CsmJobKeyExchangeCalcPubValAlgorithmMode

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

CRYPTO\_ALGOFAM\_DH 0x26 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcPubValAlgorithmFamilyCustom

*Description* Name of the custom algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_CUSTOM is used.

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Parent Container* CsmJobKeyExchangeCalcPubVal

*SWS Item* **ECUC\_Csm\_00226 :** 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00227 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00228 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00229 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Class* 

231 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00260 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00231 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00232 :** 

*Type* EcucStringParamDef

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcPubValAlgorithmModeCustom

*Parent Container* CsmJobKeyExchangeCalcPubValConfig *Description* Name of the custom primitive mode.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamilyCustom

*Description* This is the second name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobKeyExchangeCalcPubValAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Parent Container* CsmJobKeyExchangeCalcPubValConfig

232 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is used .

*maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

233 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

CsmJobKeyExchangeCalcSecret: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobKeyExchangeCalcSecretConfig: EcucParamConfContainerDef

+subContainer

234 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM

JobKeyExchangeCalcSecret. The container name serves as a symbolic name for the identifier of a

1

CsmJobKeyExchangeCalcSecretAlgorithmFamiliy: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustom: EcucStringParamDef

+parameter +literal

CsmJobKeyExchangeCalcSecretAlgorithmMode: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmModeCustom: EcucStringParamDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily: EcucEnumerationParamDef

CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustom: EcucStringParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

<span id="page-233-0"></span>10.2.42 **CsmJobKeyExchangeCalcSecret**

*Container Name* CsmJobKeyExchangeCalcSecret

*Description* Configurations of KeyExchangeCalcSecret primitives

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00201 :** 

*Parent Container* CsmPrimitives

CsmJobKeyExchangeCalcSecretConfi

*Configuration Parameters*

*Included Containers* 

g

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 9-23 CsmJobKeyExchangeCalcSecret Layout**

AUTOSAR CP R19-11

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

+literal

+literal

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef

JobKeyExchangeCalcSecret configuration.

Container for configuration of a CSM JobKeyExchangeCalcSecret. The container name serves as a symbolic name for the identifier of a

JobKeyExchangeCalcSecret configuration.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

This is the name of the custom algorithm family, if

CRYPTO\_ALGOFAM\_DH 0x26 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcSecretAlgorithmFamilyCustom

*Description* Name of the custom algorithm family used for the crypto service.

CRYPTO\_ALGOFAM\_CUSTOM is used.

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

<span id="page-234-0"></span>10.2.43 **CsmJobKeyExchangeCalcSecretConfig**

*Container Name* CsmJobKeyExchangeCalcSecretConfig

*Name* CsmJobKeyExchangeCalcSecretAlgorithmFamiliy

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Parent Container* CsmJobKeyExchangeCalcSecret

*SWS Item* **ECUC\_Csm\_00234 :** 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00235 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00236 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

235 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00237 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00238 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00239 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00240 :** 

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* CsmJobKeyExchangeCalcSecretAlgorithmMode

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Name* CsmJobKeyExchangeCalcSecretAlgorithmModeCustom

*Parent Container* CsmJobKeyExchangeCalcSecretConfig *Description* Name of the custom primitive mode.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service.

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Parent Container* CsmJobKeyExchangeCalcSecretConfig

236 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Name* CsmJobKeyExchangeCalcSecretAlgorithmSecondaryFamilyCustom

*Description* This is the second name of the custom algorithm family, if

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-236-0"></span>10.2.44 **CsmCallbacks**

*Parent Container* Csm

<span id="page-236-1"></span>10.2.45 **CsmCallback**

*Multiplicity Configuration* 

*Class* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00008 :**  *Container Name* CsmCallbacks

*SWS Item* **ECUC\_Csm\_00109 :** 

*Container Name* CsmCallback *Parent Container* CsmCallbacks

*Description* Container for callback function configurations

*Description* Container for configuration of a callback function

CsmCallback 0..\* Container for configuration of a callback function

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Type* EcucStringParamDef

CRYPTO\_ALGOFAM\_CUSTOM is used.

*Pre-compile time* X All Variants

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 9-24 CsmCallbacks Layout**

+subContainer +parameter

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

237 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

AUTOSAR CP R19-11

CsmCallbackFunc: EcucFunctionNameDef lowerMultiplicity = 1 upperMultiplicity = 1

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

*Scope / Dependency* scope: local

<span id="page-237-0"></span>**10.3Published Information**

*Class* 

*SWS Item* **ECUC\_Csm\_00110 :**  *Name* CsmCallbackFunc *Parent Container* CsmCallback

*Type* EcucFunctionNameDef

*Description* Callback function to be called if an asynchronous operation has finished.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

asynchronously.

*Value Configuration Class Pre-compile time* X All Variants

The corresponding job has to be configured to be processed

238 of 238 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -