Added definition for asymmetric key

Error fixing and consistency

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

1 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Crypto Service

Manager

formats

concept

(Crypto)

interfaces

obsolete

removed

improvements

improvements Editorial changes

improvements Editorial changes

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 402

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Added definition for asymmetric key

Error fixing and consistency

Error fixing and consistency

Error fixing and consistency

Removed chapter(s) on change

 Services for key update added (Concept 'CSM extension') Services for symmetric key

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

**Document Change History**

formats

improvements Editorial changes

improvements Editorial changes

improvements Editorial changes

documentation

Services for

extension')

Interfaces

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2017-12-08 4.3.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

3 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

10.2.33 [CsmCallback.....................................................................................](#page-231-1) 232 10.3 [Published Information...............................................................................](#page-232-0) 233

6 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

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

7 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

DEM Diagnostic Event Manager

HSM Hardware Security Module

SHE Security Hardware Extension

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-7-1"></span>SW Software

**2.1 Glossary of Terms**

*Terms: Description:*

Crypto Driver

Object

DET Default Error Tracer

*Abbreviation / Acronym:*

Acronyms and abbreviations, which have a local scope and therefore are not

contained in the AUTOSAR glossary [\[13\]](#page-9-1), are listed in this chapter.

AEAD Authenticated Encryption with Associated Data

8 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

The key types are typically pre-configured by the vendor of the

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive,

In the Crypto Driver, the key refers a specific key type.

It can also be used to configure the behaviour oft he key

Job A job is a configured Object with refers to a key and a cryptographic

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object.

Crypto Primitive A crypto primitive is an instance of a configured cryptographic algorithm realized in a Crypto Driver Object. Operation An operation of a crypto primitive declares what part of the crypto

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

Driver are independent of each other.

Key A Key can be referenced by a job in the Csm.

Key Type A key type consists of refers to key elements.

management functions.

Crypto Driver.

primitive.

it shall cancel all previous requests perform necessary initializations and checks if the crypto primitive can be

UPDATE Operation indicates, that the crypto primitive expect input data. An update operation may provide

FINISH Operation indicates, that after this part all data are fed

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation\_mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

completely and the crypto primitive can finalize the calculations. A finish operation may provide final

The job is not processed immediately when calling a corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

The job is processed immediately when calling a corresponding function. When the function returns, a

processed.

results.

argument.

configuration. Processing Indicates the kind of job processing.

> Asynchro nous

Synchron

ous

intermediate results.

Priority The priority of a job defines the importance of it. The higher the

result will be available.

9 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-9-2"></span>[2] Layered Software Architecture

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

[15] Specification of the Crypto Interface AUTOSAR\_SWS\_CryptoInterface.pdf [16] Specification of the Crypto Driver

AUTOSAR\_SRS\_CryptoStack.pdf

[13] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

[11] Specification of C Implementation Rules AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input Documents** 

10 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR\_SWS\_CryptoDriver.pdf

<span id="page-10-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-1"></span>**3.3 Related specification**

**3.2 Related standards and norms**

[17] Specification of Crypto Abstraction Library AUTOSAR\_SWS\_CryptoAbstractionLibrary.pdf

[18] General Specification of Basic Software Modules

[19] IEC 7498-1 The Basic Model, IEC Norm, 1994

General), which is also valid for Crypto Service Manager.

required specification for Crypto Service Manager.

11 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-11-0"></span>**4 Constraints and Assumptions**

Some type definitions of CSM start with the Prefix "CRYPTO\_" which will violate SRS\_BSW\_00305. This will be harmonized in release 4.3.1. Nevertheless due to the

The referenced deliverable AUTOSAR\_SWS\_CryptoAbstractionLibrary is set to

There is no user management in place, which prevents non-authorized access on any of CSM's services. This means, that if any access protection is needed such must be implemented by the application and the served (by CSM) cryptographic

library modules; access protection is not target of the CSM.

constraint [constr\_1050] part 1 the ports are still consider to be compatible.

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-11-3"></span>n.a.

<span id="page-11-2"></span>status "obsolete" in release 4.3.0.

**4.3 Security Implications**

**4.2 Applicability to Car Domains**

12 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other Modules**

⌋(SRS\_CryptoStack\_00082)

⌋(SRS\_CryptoStack\_00082)

service.

<span id="page-12-3"></span>⌋()

⌋()

⌋()

⌋()

<span id="page-12-1"></span>exchange, etc.

**5.1 File Structure**

<span id="page-12-2"></span>5.1.1 **Code File Structure**

5.1.2 **Header File Structure**

⌋(SRS\_BSW\_00345)

⌋(SRS\_BSW\_00346)

Rte\_Csm\_Type.h.

**[SWS\_Csm\_00001]** ⌈The CSM shall be able to access the cryptographic interface (CRYIF), which is implemented according to the cryptographic interface specification.

**[SWS\_Csm\_00506]** ⌈The CSM module shall use the interfaces of the CRYIF with the

The incorporated cryptographic library modules or hardware extensions of the Crypto Driver provide the cryptographic routines, e.g. SHA-1, RSA, AES, Diffie-Hellman key-

underlying Crypto Drivers (CRYPTO) to calculate the result of a cryptographic

**[SWS\_Csm\_00002]** ⌈The code file structure shall not be defined within this specification completely. The CSM module shall consist of the following parts:

**[SWS\_Csm\_00005]** ⌈The header file structure shall contain an application interface header file Csm.h, that provides the function prototypes to access the CSM services.

**[SWS\_Csm\_00003]** ⌈The header file structure shall contain a configuration header

Csm\_Cfg.h, that provides the configuration parameters for the CSM module.

**[SWS\_Csm\_00004]** ⌈The header file structure shall contain a type header

module. This file shall only contain types, that are not already defined in

Csm\_Cbk.h, that provides the callback function prototypes.

**[SWS\_Csm\_00727]** ⌈The header file structure shall contain a callback interface

Csm\_Types.h, that provides the types, particularly configuration types, for the CSM

**[SWS\_Csm\_00006]** ⌈The header file structure shall contain a legacy config header

Csm\_Legacy\_Cfg.h, that provides configurations needed for the legacy API.

13 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00694]** ⌈The underlying CRYIF module shall provide a header file

**[SWS\_Csm\_00008]** ⌈The Figure in SWS\_Csm\_00695 (CSM File Structure) shows

CryIf.h. ⌋()

the include file structure. ⌋(SRS\_BSW\_00348)

**[SWS\_Csm\_00695]** ⌈

⌋(SRS\_BSW\_00348)

14 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00646

SWS\_Csm\_00003

SWS\_Csm\_00727

SWS\_Csm\_00646

SWS\_Csm\_00479

SWS\_Csm\_00705

SWS\_Csm\_00646

SWS\_Csm\_00479

SWS\_Csm\_01012

SWS\_Csm\_00022

SWS\_Csm\_00008, SWS\_Csm\_00695

SWS\_Csm\_00073, SWS\_Csm\_00455, SWS\_Csm\_00457, SWS\_Csm\_00970

SWS\_Csm\_00073, SWS\_Csm\_00455, SWS\_Csm\_00457, SWS\_Csm\_00970

SWS\_Csm\_00951, SWS\_Csm\_00953,

<span id="page-14-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_CryptoStack\_00008 The Crypto Stack shall allow

SRS\_CryptoStack\_00009 The Crypto Stack shall

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00358 The return type of init()

type header file

**Requirement Description Satisfied by**

shall be able to initialize variables and hardware in a separate initialization function

pre-compile configuration

Modules shall provide at least a basic set of module files

and constants shall be placed and organized in a standard

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions

of each AUTOSAR Basic Software Module shall be named according the defined

provide a function to read out the version information of a

pointer to a configuration structure as single parameter

separate main processing functions for read/receive and write/transmit data path

static configuration of keys used for cryptographic jobs

support reentrancy for all

crypto services

than void if possible

are allowed to have

parameters

convention

dedicated module implementation

15 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00984, SWS\_Csm\_00989

SWS\_Csm\_00984, SWS\_Csm\_00989

SWS\_Csm\_00992, SWS\_Csm\_00996

SWS\_Csm\_00001, SWS\_Csm\_00032,

SWS\_Csm\_00959

SWS\_Csm\_00959

SWS\_Csm\_01543

SWS\_Csm\_00982

SWS\_Csm\_00980

SWS\_Csm\_00955

SWS\_Csm\_00955

SWS\_Csm\_00506

SWS\_Csm\_01039

SWS\_Csm\_91004

SRS\_CryptoStack\_00010 The Crypto Stack shall

SRS\_CryptoStack\_00011 The Crypto Stack shall

services

SRS\_CryptoStack\_00019 The Crypto Stack shall identify

driver

symmetric

asymmetric

SRS\_CryptoStack\_00020 The Crypto Stack shall identify

SRS\_CryptoStack\_00021 The Crypto Stack shall identify

SRS\_CryptoStack\_00022 The Crypto Stack shall identify

driver

SRS\_CryptoStack\_00023 The Crypto Stack shall identify

SRS\_CryptoStack\_00024 The Crypto Stack shall identify

SRS\_CryptoStack\_00026 The Crypto Stack shall

SRS\_CryptoStack\_00027 The Crypto Stack shall

SRS\_CryptoStack\_00082 The CSM module specification

selected

SRS\_CryptoStack\_00084 The CSM module shall use

SRS\_CryptoStack\_00086 The CSM module shall

conceal symmetric keys from the users of crypto services

conceal asymmetric private keys from the users of Crypto

random number generation as a cryptographic primitive which can be requested to a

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

16 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00073, SWS\_Csm\_00076, SWS\_Csm\_00077, SWS\_Csm\_00081, SWS\_Csm\_00083, SWS\_Csm\_00802, SWS\_Csm\_00803, SWS\_Csm\_00825, SWS\_Csm\_00827, SWS\_Csm\_00829, SWS\_Csm\_00832, SWS\_Csm\_00833, SWS\_Csm\_00834, SWS\_Csm\_00835, SWS\_Csm\_00837, SWS\_Csm\_00838, SWS\_Csm\_00902, SWS\_Csm\_00903, SWS\_Csm\_00912, SWS\_Csm\_00922, SWS\_Csm\_00923, SWS\_Csm\_00927, SWS\_Csm\_00928, SWS\_Csm\_00930, SWS\_Csm\_00931, SWS\_Csm\_00932, SWS\_Csm\_00933, SWS\_Csm\_00934, SWS\_Csm\_00935, SWS\_Csm\_00936, SWS\_Csm\_00943, SWS\_Csm\_00946, SWS\_Csm\_01042, SWS\_Csm\_01074, SWS\_Csm\_01075, SWS\_Csm\_01077, SWS\_Csm\_01078, SWS\_Csm\_01079, SWS\_Csm\_01080, SWS\_Csm\_01082, SWS\_Csm\_01906, SWS\_Csm\_01910, SWS\_Csm\_01915, SWS\_Csm\_01920, SWS\_Csm\_01921, SWS\_Csm\_01922, SWS\_Csm\_01923, SWS\_Csm\_01924, SWS\_Csm\_01925, SWS\_Csm\_01926, SWS\_Csm\_01927, SWS\_Csm\_01928, SWS\_Csm\_09000, SWS\_Csm\_09260,

SWS\_Csm\_00830

SWS\_Csm\_91003

SWS\_Csm\_91003

SWS\_Csm\_01010

SWS\_Csm\_00956

SWS\_Csm\_00825, SWS\_Csm\_00832, SWS\_Csm\_00833, SWS\_Csm\_00834, SWS\_Csm\_00835, SWS\_Csm\_00837, SWS\_Csm\_00838, SWS\_Csm\_00931, SWS\_Csm\_00932, SWS\_Csm\_00933, SWS\_Csm\_00934, SWS\_Csm\_01042,

SWS\_Csm\_01069, SWS\_Csm\_91001

types SRS\_CryptoStack\_00087 The CSM module shall report

the RTE

SRS\_CryptoStack\_00090 The CSM shall provide an

SRS\_CryptoStack\_00091 The CSM shall provide one

SRS\_CryptoStack\_00095 The Crypto Driver module

SRS\_CryptoStack\_00102 The priority of a user and its

SRS\_CryptoStack\_00103 The Crypto Stack shall

Provide--Port for each

shall strictly separate error and status information

crypto jobs shall be defined by

provide an interface for the derivation of symmetric keys

SRS\_CryptoStack\_00906 - SWS\_Csm\_00947 SRS\_CryptoStack\_01076 - SWS\_Csm\_01083

SRS\_CryptoStack\_00100 Synchronous Job Processing SWS\_Csm\_01049 SRS\_CryptoStack\_00101 Asynchronous Job Processing SWS\_Csm\_01049

static configuration

configuration

detected development errors to the Default Error Tracer

interface to be accessible via

17 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SRS\_CrytptoStack\_00028 - SWS\_Csm\_00966, SWS\_Csm\_00967

SWS\_Csm\_00087, SWS\_Csm\_00691, SWS\_Csm\_00728, SWS\_Csm\_00775, SWS\_Csm\_00776, SWS\_Csm\_00777, SWS\_Csm\_00778, SWS\_Csm\_00779, SWS\_Csm\_0078, SWS\_Csm\_00780, SWS\_Csm\_00781, SWS\_Csm\_00782, SWS\_Csm\_00783, SWS\_Csm\_00784, SWS\_Csm\_00785, SWS\_Csm\_00786, SWS\_Csm\_00787, SWS\_Csm\_00789, SWS\_Csm\_00790, SWS\_Csm\_00791, SWS\_Csm\_00792, SWS\_Csm\_00793, SWS\_Csm\_00794, SWS\_Csm\_00795, SWS\_Csm\_00796, SWS\_Csm\_00797, SWS\_Csm\_00798, SWS\_Csm\_00799, SWS\_Csm\_00800, SWS\_Csm\_00801, SWS\_Csm\_00805, SWS\_Csm\_00812, SWS\_Csm\_00813, SWS\_Csm\_00817, SWS\_Csm\_00821, SWS\_Csm\_00824, SWS\_Csm\_00825, SWS\_Csm\_00840, SWS\_Csm\_00841, SWS\_Csm\_00842, SWS\_Csm\_00843, SWS\_Csm\_00845, SWS\_Csm\_00846, SWS\_Csm\_00847, SWS\_Csm\_00848, SWS\_Csm\_00849, SWS\_Csm\_00850, SWS\_Csm\_00851, SWS\_Csm\_00852, SWS\_Csm\_00853, SWS\_Csm\_00854, SWS\_Csm\_00855, SWS\_Csm\_00856, SWS\_Csm\_00857, SWS\_Csm\_00858, SWS\_Csm\_00859, SWS\_Csm\_00860, SWS\_Csm\_00861, SWS\_Csm\_00862, SWS\_Csm\_00863, SWS\_Csm\_00864, SWS\_Csm\_00865, SWS\_Csm\_00866, SWS\_Csm\_00867, SWS\_Csm\_00868, SWS\_Csm\_00869, SWS\_Csm\_00870, SWS\_Csm\_00871, SWS\_Csm\_00872, SWS\_Csm\_00873, SWS\_Csm\_00874, SWS\_Csm\_00875, SWS\_Csm\_00876, SWS\_Csm\_00877, SWS\_Csm\_00878, SWS\_Csm\_00879, SWS\_Csm\_00880, SWS\_Csm\_00881, SWS\_Csm\_00882, SWS\_Csm\_00883, SWS\_Csm\_00884, SWS\_Csm\_00885, SWS\_Csm\_00886, SWS\_Csm\_00887, SWS\_Csm\_00888, SWS\_Csm\_00889, SWS\_Csm\_00890, SWS\_Csm\_00891, SWS\_Csm\_00892, SWS\_Csm\_00893, SWS\_Csm\_00894, SWS\_Csm\_00895, SWS\_Csm\_00896, SWS\_Csm\_00897, SWS\_Csm\_00898, SWS\_Csm\_00899, SWS\_Csm\_00901, SWS\_Csm\_00902, SWS\_Csm\_00903, SWS\_Csm\_00904, SWS\_Csm\_00905, SWS\_Csm\_00906, SWS\_Csm\_00907, SWS\_Csm\_00908, SWS\_Csm\_00909, SWS\_Csm\_00910,

SRS\_CrytptoStack\_00029 - SWS\_Csm\_00959

SRS\_CrytptoStack\_00031 - SWS\_Csm\_01036 SRS\_Csm\_00046 - SWS\_Csm\_00069

SRS\_CrytptoStack\_00030 - SWS\_Csm\_00998, SWS\_Csm\_00999

SRS\_Csm\_00066 - SWS\_Csm\_00075, SWS\_Csm\_00086,

18 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00911, SWS\_Csm\_00913, SWS\_Csm\_00914, SWS\_Csm\_00915, SWS\_Csm\_00916, SWS\_Csm\_00917, SWS\_Csm\_00918, SWS\_Csm\_00919, SWS\_Csm\_00920, SWS\_Csm\_00921,

SWS\_Csm\_01905

19 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-19-0"></span>**7 Functional specification**

**AUTOSAR Layered View with CSM**

basic software modules.

<span id="page-19-2"></span>**7.2 General Behavior**

over the CRYIF.

<span id="page-19-1"></span>**7.1 Basic Architecture Guidelines**

<span id="page-19-3"></span>**AUTOSAR Layered View [\[2\].](#page-9-2)**

20 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00941]** ⌈A job is an instance of a configurated cryptographic primitive.

The starting point for the description of the design of the CSM module is the

[AUTOSAR Layered View.](#page-19-3) The Service Layer is the highest layer of the Basic Software. Its task is to provide basic services for application and basic software modules, i.e. it offers the most relevant functionalities for application software and

and functionalities of the CSM module in the following sections.

AUTOSAR Layered Software Architecture (see Figure [AUTOSAR Layered View\)](#page-19-3). The description of the CSM module architecture on the basis of the AUTOSAR layered software architecture shall help to understand the specification of interfaces

The architecture of AUTOSAR consists of several layers which can be seen in Figure

CSM is a service that provides cryptography functionality, based on a crypto driver which relies on a software library or on a hardware module. Also, mixed setups with multiple crypto drivers are possible. The CSM accesses the different CryptoDrivers

⌋()

time. ⌋()

jobs.

⌋()

<span id="page-20-0"></span>⌋()

⌋(SRS\_CryptoStack\_00009)

return value CRYPTO\_E\_BUSY.

7.2.1 **Normal Operation**

⌋(SRS\_CryptoStack\_00084)

**[SWS\_Csm\_00024]** ⌈

these states, i.e. in the Crypto Driver.

processing of the jobs via a state machine.

21 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00016]** ⌈ For each job just one instance shall be processed by CSM at a

**[SWS\_Csm\_00022]** ⌈The CSM module shall allow parallel processing of different

Note: "job is being processed" means that the corresponding crypto driver object is currently and actively processing this job. When a job is not finished but the crypto

**[SWS\_Csm\_00019]** ⌈If an asynchronous interface is configured, the CSM module shall provide a main function Csm\_MainFunction() which is called cyclically to control

**[SWS\_Csm\_01039]** ⌈To unite a single call function and the streaming approach for the crypto services, there is the mode parameter, which determines the operation mode. This service operation is a flag field, indicating the operation mode "START", "UPDATE" or "FINISH". It declares explicitly what operation shall be performed. These operation modes can be mixed, and execute multiple operations at once. The diagram in **SWS\_Csm\_00024** shows the state machine of a job of this design.

Note: The actual transaction of the states is made in the layer, which works with

**[SWS\_Csm\_00017]** ⌈If a service of the CSM module is requested and the corresponding job is being processed, the job request shall be rejected with the

driver object is not active with it (because, e.g., the operation "FINISH" is

outstanding), this does not mean that this job is being processed.

E\_OK

[successful finish]

**stm Domain Objects**

Initial

**Activ e**

⌋()

⌋()

⌋()

**Start**

EntryPoint

Crypto\_Operationmode\_Start

22 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

[**SWS\_Csm\_01033]**⌈The CSM crypto services shall support to process multiple

CRYPTO\_OPERATIONMODE\_UPDATE is not set, the Csm\_<Service>() function

Error E\_OK

**Idle**

Error **Finish**

Crypto\_Operationmode\_Finish

[error]

**Update**

Crypto\_Operationmode\_Update

**[SWS\_Csm\_01045]**⌈If the CRYPTO\_OPERATIONMODE\_START and

CYRPTO\_OPERATIONMODE\_FINISH bits are set and the

[error]

[error]

Crypto\_Operationmode\_Update

operation mode inputs with a single call.

shall return with E\_NOT\_OK.

Note: The coherent single call approach could improve the performance due to less overhead. Instead of calling the explicit API multiple times, only one call is necessary.

dedicated Crypto Driver Object is waiting for further input ("Update") until the "Finish"

**[SWS\_Csm\_00929]** ⌈Each job configuration shall be realized as a constant structure

**[SWS\_Csm\_91006]** ⌈Each job primitive configuration shall be realized as a constant

**[SWS\_Csm\_00028]** ⌈It shall be possible to create several configurations for each

**[SWS\_Csm\_00029]** ⌈When creating a primitive configuration, it shall be possible to configure all available and allowed schemes from the underlying Crypto Driver

**[SWS\_Csm\_00032]** ⌈If the asynchronous interface is chosen, each job primitive

This approach is intended to be used with small data input, which demand fast

state has been reached. No other job could be processed on this Crypto Driver

**[SWS\_Csm\_91005]** ⌈Each crypto primitive configuration shall be realized as a

constant structure of type Crypto\_PrimitiveInfoType.

structure of type Crypto\_JobPrimitiveInfoType.

One configuration per job per primitive is possible.

configuration shall contain a callback function.

from the queue until the next call of the main function.

7.2.1.2 **Synchronous Job Processing**

While operating with the streaming approach ("Start", "Update", "Finish") the

instance meanwhile.Functional Requirements

processing.

⌋()

⌋()

⌋()

⌋()

Object. ⌋()

modules.

⌋()

⌋()

7.2.1.1 **Configuration**

cryptographic primitive.

⌋(SRS\_CryptoStack\_00082)

of type Crypto\_JobType.

23 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00037]** ⌈ If a synchronous job is issued and the priority is greater than the highest priority available in the queue, the CSM shall disable processing new jobs

**[SWS\_Csm\_00035]** ⌈When the synchronous interface is used, the interface functions shall immediately compute the result with the help of the underlying Crypto Stack

**[SWS\_Csm\_91007]** ⌈ If a synchronous job is issued and the priority is less than the

By pausing calls to the CSM main function with e.g. critical sections during calling the synchronous jobs, it can be ensured, that synchronous jobs can be processed in a row without having to wait for asynchronous jobs in between if they have a high enough priority. Also consider disabling queueing in the Crypto Driver Object to

synchronous jobs, the priorities of the synchronous jobs have to be smaller than the

**[SWS\_Csm\_00036]** ⌈If the asynchronous interface is used, the interface functions shall only hand over the necessary information to the underlying Crypto Stack

**[SWS\_Csm\_00039]** ⌈The users of the CSM shall be notified when a requested cryptographic service has been processed by calling the callback function from the

The CSM provides two services: (1) the crypto services itself and (2) key

The Csm\_Init() request shall not be responsible to trigger the initialization of the underlying CRYIF. It is assumed, that the underlying CRYIF will be initialized by any

Software components, which are using the CSM module, shall be responsible for checking global error and status information resulting from the CSM module startup.

highest priority available in the queue, the CSM shall return E\_BUSY.

If the loading of asynchronous jobs from the queue shall not be paused by

ensure fast processing of synchronous jobs.

7.2.1.3 **Asynchronous Job Processing**

⌋()

Note:

asynchronous jobs.

job primitive configuration.

7.2.2.1 **CSM module startup**

7.2.2.2 **Crypto Services**

appropriate entity (e.g. EcuMfix, BswM).

**7.2.2.2.1 Usage of the CSM crypto services**

7.2.2 **Design Notes**

management.

modules.

⌋()

<span id="page-23-0"></span>⌋()

⌋()

24 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

[SWS\_Crypto\_00073] of the Crypto Driver specification.

one time, to feed the job's crypto primitive with input data.

functions with the operation mode "start".

computations.

computations.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Note:

**7.2.2.2.2 Queuing**

The size of the queue is configurable.

queue in Crypto Driver, too.

25 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

To optimize the hardware usage of the Crypto Driver Object, there is optionally a

The CSM may have several queues, where the jobs are lining up depending on their priority, to process multiple cryptographic requests. The path from a CSM queue via the CryIf to a Crypto Driver Object is called a *channel*. Each queue of the CSM is mapped to one channel to access the crypto primitives of the Crypto Driver Object.

A Crypto Driver Object represents an instance of an independent crypto "device" (hardware or software, e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where users are able to

encrypt, decrypt, sign or verify data.

Driver Object queue.

processed as next one.

immediately.

derived as follows:

26 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Figure 7.1 AUTOSAR Layered View with channels

Figure 7.1 illustrates an AUTOSAR Layered View with channels. In this example, there is a HSM with two Crypto Driver Objects (HW-AES and HW-RSA), each of them has an own channel. Each channel is connected to a CSM queue and a Crypto

In this case, both Crypto Driver Objects are processing a crypto job (AES-high and RSA) each, while the queue of the Crypto Driver Object contains one more job (AES-

Other scenarios with the same setup (without jobs in process or in queues) can be

If the Crypto Driver Object of the RSA is not busy, the job will be processed

 If the Crypto Driver Object of the RSA is busy, but the queue of the Crypto Driver Object is not full, the job will be listed into that queue in order of its priority. As soon as the Crypto Driver Object is free, the job with the highest

priority from the Crypto Driver Object queue will be executed.

low). If the HW-AES of the HSM finished the AES-high job, AES-low job will be

It will be assumed, that a new job of an application calls RSA.

 If the Crypto Driver Object of the RSA is busy and the queue of the Crypto Driver Object is full, the job will be stored in the CSM queue in order of its

If the Crypto Driver Object of the RSA is busy and the queue of the Crypto

**[SWS\_Csm\_00944]** ⌈The CsmQueues shall sort the jobs according to the configured

**[SWS\_Csm\_00945]** ⌈The Csm\_<Service>() function shall behave as shown in

**[SWS\_Csm\_00940]** ⌈It shall be possible to queue CSM jobs in configured

The higher the job priority value, the higher the job's priority.

Driver Object as well as the CSM queue are full, the CSM rejects the request. If the Crypto Driver Object of the RSA is active, the job is already started in the Crypto Driver and is waiting for either more data to process or the finish

priority.

command.

CsmQueues in the CSM.

diagram SWS\_Csm\_01041.

**[SWS\_Csm\_01041]**⌈

⌋()

⌋()

⌋()

job's priority.

27 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

28 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Synchronous job processing and queuing might not be useful. So, if synchronous job processing is chosen, the queue sizes should be "0". However, it is also possible to

If the job has the state "active" the CSM shall assume, that the mapped cryptographic driver instance is currently processing this job and the caller wants to continue with the operation (e.g. feeding more data using "update"). The plausibility check has to

use channels (including queues) with synchronous and asynchronous jobs.

be performed in the cryptographic driver instance.

The queued jobs can be passed to the CRYIF in the Csm\_MainFunction().

⌋()

7.2.2.3 **Key Management**

from the CSM module:

**[SWS\_Csm\_01022]** ⌈

*Crypto Service: key* 

Signature Key

*element:*

Key

Proof

Seed

Key

Proof

Private

Own

Shared

2 nd Key

⌋()

⌋()

MAC

Random

Cipher/AEAD

Key Exchange

Csm\_<Service>() function, only.

29 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Algorithm CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM 12

**[SWS\_Csm\_00950]** ⌈Services belonging to the key management shall provide the

Examples of key elements are the key material itself, an initialization vector, a seed

configuration. The Crypto Stack API uses the following key element index definition

Material CRYPTO\_KE\_MAC\_KEY <sup>1</sup> <sup>x</sup>

Material CRYPTO\_KE\_SIGNATURE\_KEY <sup>1</sup> <sup>x</sup>

Material CRYPTO\_KE\_CIPHER\_KEY <sup>1</sup> <sup>x</sup>

Base CRYPTO\_KE\_KEYEXCHANGE\_BASE 8 x

Key CRYPTO\_KE\_KEYEXCHANGE\_PRIVKEY <sup>9</sup> <sup>x</sup>

Public Key CRYPTO\_KE\_KEYEXCHANGE\_OWNPUBKEY <sup>10</sup> <sup>x</sup>

Value CYRPTO\_KE\_KEYEXCHANGE\_SHAREDVALUE <sup>1</sup> <sup>x</sup>

(SHE) CRYPTO\_KE\_MAC\_PROOF <sup>2</sup>

State CRYPTO\_KE\_RANDOM\_SEED\_STATE <sup>3</sup>

Algorithm CRYPTO\_KE\_RANDOM\_ALGORITHM 4

Init Vector CRYPTO\_KE\_CIPHER\_IV 5

(SHE) CRYPTO\_KE\_CIPHER\_PROOF <sup>6</sup>

Material CRYPTO\_KE\_CIPHER\_2NDKEY <sup>7</sup>

**[SWS\_Csm\_00954]** ⌈A key consists of one or more key elements.

for random number generation, or the proof of the SHE standard.

Keys, i.e. the corresponding key IDs have symbolic names given by the

*key element Name:*

AUTOSAR CP Release 4.3.1

*key element ID:*

*Mandatory:*

Password CRYPTO\_KE\_KEYDERIVATION\_PASSWORD 1 x

Material CRYPTO\_KE\_KEYGENERATE\_KEY <sup>1</sup> <sup>x</sup>

Salt CRYPTO\_KE\_KEYDERIVATION\_SALT 13

Iterations CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS 14

Algorithm CRYPTO\_KE\_KEYDERIVATION\_ALGORITHM 15

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

Algorithm CRYPTO\_KE\_KEYGENERATE\_ALGORITHM 17

Format CRYPTO\_KE\_CERTIFICATE\_PARSING\_FORMAT 18

Time CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME <sup>19</sup>

Version CRYPTO\_KE\_CERTIFICATE\_VERSION 20

Number CRYPTO\_KE\_CERTIFICATE\_SERIALNUMBER <sup>21</sup>

Algroithm CRYPTO\_KE\_CERTIFICATE\_SIGNATURE\_ALGORITHM <sup>22</sup>

Issuer CRYPTO\_KE\_CERTIFICATE\_ISSUER 23

start CRYPTO\_KE\_CERTIFICATE\_VALIDITY\_NOT\_BEFORE <sup>24</sup>

end CRYPTO\_KE\_CERTIFICATE\_VALIDITY\_NOT\_AFTER <sup>25</sup>

Subject CRYPTO\_KE\_CERTIFICATE\_SUBJECT 26

Extensions CRYPTO\_KE\_CERTIFICATE\_EXTENSIONS 27

Signature CRYPTO\_KE\_CERTIFICATE\_SIGNATURE 28

The key elements indices of **SWS\_Csm\_1022** can be extended by the vendor.

formats supported by a specific crypto driver are part of the pre-configuration

**[SWS\_Csm\_00951]** ⌈For each key element that contains cryptographic key material, the format of the provided key shall be specified in the configuration used for data exchange, e.g. for Csm\_KeyElementGet() or Csm\_KeyElementSet().The key

CRYPTO\_KE\_CERTIFICATE\_SUBJECT\_PUBLIC\_KEY 1

Certificate Parsing Certificate CRYPTO\_KE\_CERTIFICATE\_DATA 0 x

30 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS Combined input/output keys for SHE operation

CRYPTO\_KE\_FORMAT\_BIN\_OCTET Key provided as octet value in binary form<sup>1</sup>

Key Derivation

Key Generate

⌋()

Key

Current

Serial

Signature

Validity

Validity

Subject Public Key

information that comes along with the crypto driver.

**[SWS\_Csm\_00953]** ⌈The following key formats are available:

⌋(SRS\_CryptoStack\_00008)

AUTOSAR CP Release 4.3.1

.

(BER coding) with identification. The data is provided in binary form, not, e.g. as a BASE64

coding) with identification. The data is provided in binary form, not, e.g. as a BASE64 string.

(BER coding). The key material is provided in binary form, not, e.g. as a BASE64 string.

coding). The key material is provided in binary

form, not, e.g. as a BASE64 string.

+ … + x<sup>1</sup> \* 256 + x0. where 0 <= x<sup>i</sup> < 256.

CSM\_E\_PARAM\_POINTER 0x01

CSM\_E\_UNINIT 0x05

(M1+M2+M3) and (M4+M5).

string.

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PRIVATEKEY Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_X509\_V3 TBD CRYPTO\_KE\_FORMAT\_BIN\_CERT\_CVC TBD

+ xxLen–2 \* 256xLen–2

Let the Octet Xi have the integer value xxLen-i for 1 <= i <= xLen. The octet is then

interferences with future extended versions of the Crypto Stack.

<span id="page-30-0"></span>therefore can not be configured like a primitive.

**[SWS\_Csm\_91004]**⌈Development Error Types

x = x xLen–1 \* 256xLen–1

X = X1 X<sup>2</sup> .. XxLen

part of the ASN.1 description. ⌋ (SRS\_CryptoStack\_00008)

**7.3 Error Classification**

<span id="page-30-1"></span>7.3.1 **Development Errors**

API request called with invalid

API request called before initialization

parameter (Nullpointer)

of CSM module

1

⌋()

Note:

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY Public key material in ASN.1 coded form (BER

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY Public key material in ASN.1 coded form (BER

A binary Octet is the integer representation in base 256. A large value can be splitted into his factors:

Rationale: An asymmetric key can either be provided with or without identification. The identification is used to uniquely identify the key itself that is provided, so that the key parser can check if the key material is appropriate or not. Without identification, the key material must correspond to the format that is specified for this key. Following IETF standards, the identification of a key is provided as an object identifier (OID) as

**[SWS\_Csm\_00952]** ⌈Vendor specific keyElementIds should start 1000 to avoid

of the key management functions, because they are independent of jobs and

The key elements CRYPTO\_KE\_[…]\_ALGORITHM are used to configure the behavior

31 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type of error Related error code Value [hex]*

Buffer is too small for operation CSM\_E\_SMALL\_BUFFER 0x03 keyID is out of range CSM\_E\_PARAM\_HANDLE 0x04

Initialization of CSM module failed CSM\_E\_INIT\_FAILED 0x07 Requested service is not initialized CSM\_E\_SERVICE\_NOT\_STARTED 0x09

<span id="page-31-0"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-31-1"></span>There are no runtime errors.

<span id="page-31-2"></span>There are no transient faults.

7.3.4 **Production Errors**

**7.4 Error detection**

⌋(SRS\_CryptoStack\_00087)

when CsmDevErrorDetect is true.

CsmDevErrorDetect is true.

true.

⌋()

⌋()

⌋()

<span id="page-31-3"></span>There are no production errors.

7.3.5 **Extended Production Errors**

<span id="page-31-4"></span>There are no extended production errors.

7.3.2 **Runtime Errors**

7.3.3 **Transient Faults**

32 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_91011]** ⌈If a CSM API with a key handle in its interface is called and the key handle (called keyID) is out of range, the operation shall not be performed and CSM\_E\_PARAM\_HANDLE shall be reported to the DET when CsmDevErrorDetect

**[SWS\_Csm\_00830]** ⌈If the API returns CRYPTO\_E\_SMALL\_BUFFER, additonally

CSM\_E\_SMALL\_BUFFER shall be reported to the Det when CsmDevErrorDetect is

**[SWS\_Csm\_91008]** ⌈ While the CSM is not initialized and any function of the CSM API is called, except of CSM\_Init(), the operation shall not be performed and CSM\_E\_UNINIT shall be reported to the DET when CsmDevErrorDetect is true.

**[SWS\_Csm\_91009]** ⌈If a pointer to null is passed to an API function, the operation shall not be performed and CSM\_E\_PARAM\_POINTER shall be reported to the DET

**[SWS\_Csm\_91010]** ⌈If a CSM API calls a functionality that is not initialized (the

Crypto Interface), the operation shall not be performed and

CSM\_E\_SERVICE\_NOT\_STARTED shall be reported to the DET when

is true. ⌋()

⌋()

33 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_91012]** ⌈If a CSM API is called with a buffer too small to perform the desired operation, the operation shall not be performed and CSM\_E\_SMALL\_BUFFER

shall be reported to the DET when CsmDevErrorDetect is true.

service is still busy

provided buffer is too small to store the

entropy of the random number generator

<span id="page-33-0"></span>**8 API Specification**

<span id="page-33-1"></span>**8.1 Imported types**

shall be imported.

**[SWS\_Csm\_01069]** ⌈

<span id="page-33-2"></span>⌋ (SRS\_CryptoStack\_00095)

<span id="page-33-3"></span>8.2.1 **Crypto\_AlgorithmFamilyType**

*Type:* Enumeration

*Name:* Crypto\_AlgorithmFamilyType

**8.2 Type Definitions**

**[SWS\_Csm\_01047]** ⌈

⌋()

34 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Range:* CRYPTO\_ALGOFAM\_NOT\_SET 0x00Algorithm family is not set

CRYPTO\_ALGOFAM\_SHA1 0x01SHA1 hash CRYPTO\_ALGOFAM\_SHA2\_224 0x02SHA2-224 hash CRYPTO\_ALGOFAM\_SHA2\_256 0x03SHA2-256 hash CRYPTO\_ALGOFAM\_SHA2\_384 0x04SHA2-384 hash CRYPTO\_ALGOFAM\_SHA2\_512 0x05SHA2-512 hash CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06SHA2-512/224 hash

**[SWS\_Csm\_00068]** ⌈Only the standard AUTOSAR types provided by Std\_Types.h

*Range:* CRYPTO\_E\_BUSY 0x02 The service request failed because the

CRYPTO\_E\_SMALL\_BUFFER 0x03 The service request failed because the

CRYPTO\_E\_ENTROPY\_EXHAUSTION 0x04 The service request failed because the

CRYPTO\_E\_QUEUE\_FULL 0x05 The service request failed because the

CRYPTO\_E\_KEY\_READ\_FAIL 0x06 The service request failed because read

CRYPTO\_E\_KEY\_WRITE\_FAIL 0x07 The service request failed because the

CRYPTO\_E\_KEY\_NOT\_AVAILABLE 0x08 The service request failed because the

CRYPTO\_E\_KEY\_NOT\_VALID 0x09 The service request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH 0x0A The service request failed because the

CRYPTO\_E\_COUNTER\_OVERFLOW 0x0B The service request failed because the

CRYPTO\_E\_JOB\_CANCELED 0x0C The service request failed because the

result

is exhausted

queue is full

access was denied

writing access failed

key is not available

key size does not match.

counter is overflowed.

Job has been canceled.

key is invalid.

The Crypto Stack API uses the following extension to Std\_ReturnType:

*Description:* Csm module specific return values for use in Std\_ReturnType.

CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07SHA2-512/256 hash CRYPTO\_ALGOFAM\_SHA3\_224 0x08SHA3-224 hash CRYPTO\_ALGOFAM\_SHA3\_256 0x09SHA3-256 hash CRYPTO\_ALGOFAM\_SHA3\_384 0x0aSHA3-384 hash CRYPTO\_ALGOFAM\_SHA3\_512 0x0bSHA3-512 hash CRYPTO\_ALGOFAM\_SHAKE128 0x0c SHAKE128 hash CRYPTO\_ALGOFAM\_SHAKE256 0x0dSHAKE256 hash CRYPTO\_ALGOFAM\_RIPEMD160 0x0e RIPEMD hash CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0f BLAKE-1-256 hash CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10BLAKE-1-512 hash CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11BLAKE-2s-256 hash CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12BLAKE-2s-512 hash

CRYPTO\_ALGOFAM\_3DES 0x13 3DES cipher CRYPTO\_ALGOFAM\_AES 0x14AES cipher CRYPTO\_ALGOFAM\_CHACHA 0x15 ChaCha cipher CRYPTO\_ALGOFAM\_RSA 0x16 RSA cipher

CRYPTO\_ALGOFAM\_ED25519 0x17ED22518 elliptic curve CRYPTO\_ALGOFAM\_BRAINPOOL 0x18Brainpool elliptic curve CRYPTO\_ALGOFAM\_ECCNIST 0x19 NIST ECC elliptic curves

CRYPTO\_ALGOFAM\_RNG 0x1b Random Number Generator

CRYPTO\_ALGOMODE\_ECB 0x01Blockmode: Electronic Code

CRYPTO\_ALGOMODE\_CFB 0x03Blockmode: Cipher Feedback

CRYPTO\_ALGOMODE\_OFB 0x04Blockmode: Output Feedback

CRYPTO\_ALGOMODE\_CTR 0x05Blockmode: Counter Modex CRYPTO\_ALGOMODE\_GCM 0x06Blockmode: Galois/Counter

CRYPTO\_ALGOMODE\_XTS 0x07XOR-encryption-based

CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 RSA Optimal Asymmetric

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 RSA encryption/decryption with

CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0a RSA Probabilistic Signature

CRYPTO\_ALGOMODE\_CBC 0x02Blockmode: Cipher Block

Book

Mode

Mode

Mode

tweaked-codebook mode with

ciphertext stealing

Encryption Padding

PKCS#1 v1.5 padding

Chaining

CRYPTO\_ALGOFAM\_CUSTOM 0xff Custom algorithm family

CRYPTO\_ALGOFAM\_SECURECOUNTER 0x1aSecure Counter

CRYPTO\_ALGOFAM\_SIPHASH 0x1c SipHash CRYPTO\_ALGOFAM\_ECIES 0x1dECIES Cipher

*Range:* CRYPTO\_ALGOMODE\_NOT\_SET 0x00Algorithm key is not set

*Description:* Enumeration of the algorithm family.

*Name:* Crypto\_AlgorithmModeType

<span id="page-34-0"></span>8.2.2 **Crypto\_AlgorithmModeType**

*Type:* Enumeration

**[SWS\_Csm\_01048]** ⌈

⌋ ()

35 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Scheme

v1.5

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0b RSA signature with PKCS#1

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 Counter-based Deterministic

CRYPTO\_ALGOMODE\_CUSTOM 0xff Custom algorithm mode

CRYPTO\_ALGOMODE\_8ROUNDS 0x0c 8 rounds (e.g. ChaCha8) CRYPTO\_ALGOMODE\_12ROUNDS 0x0d 12 rounds (e.g. ChaCha12) CRYPTO\_ALGOMODE\_20ROUNDS 0x0e 20 rounds (e.g. ChaCha20)

CRYPTO\_ALGOMODE\_HMAC 0x0f Hashed-based MAC CRYPTO\_ALGOMODE\_CMAC 0x10 Cipher-based MAC

CRYPTO\_ALGOMODE\_GMAC 0x11 Galois MAC

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x13Siphash-2-4 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x14Siphash-4-8

**[SWS\_Csm\_00478]** ⌈All functions need not to be reentrant. For behavior in case of a

*Description:* Enumeration of the algorithm mode

**8.3 Function Definitions**

8.3.1 **General Interface**

8.3.1.1 **Csm\_Init**

**[SWS\_Csm\_00646]** ⌈ *Service name:* Csm\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

reentrant call see **SWS\_Csm\_00017**.

*Syntax:* void Csm\_Init(

)

None

*Description:* Initializes the CSM module.

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

void

<span id="page-35-0"></span>⌋ ()

<span id="page-35-1"></span>⌋()

36 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00659]** ⌈If the initialization of the CSM module fails, the CSM shall report CSM\_E\_INIT\_FAILED to the DET when CsmDevErrorDetect is true.

AUTOSAR CP Release 4.3.1

Random Bit Generator

8.3.1.2 **Csm\_GetVersionInfo**

*Service name:* Csm\_GetVersionInfo

)

None

*Description:* Returns the version information of this module.

hash or to find two different messages with the same hash.

uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

computed.

*Syntax:* void Csm\_GetVersionInfo(

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

A cryptographic hash function is a deterministic procedure that takes an arbitrary block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main

Crypto\_OperationModeType mode,

properties of hash functions are that it is infeasible to find a message that has a given

**[SWS\_Csm\_00705]** ⌈

*Service ID[hex]:* 0x3b

*Return value:* None

⌋ (SRS\_BSW\_00407)

8.3.2 **Hash Interface**

8.3.2.1 **Csm\_Hash**

**[SWS\_Csm\_00980]** ⌈

*Service ID[hex]:* 0x5d

*Parameters (in):*

*Parameters (inout):*

*Reentrancy:* Reentrant

*Service name:* Csm\_Hash

*Syntax:* Std\_ReturnType Csm\_Hash(

)

<span id="page-36-0"></span>function Csm\_GetVersionInfo.

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

37 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the hash shall be

resultLengthPtr Holds a pointer to the memory location in which the output length

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall

mode Indicates which operation mode(s) to perfom.

dataLength Contains the number of bytes to be hashed.

be stored.

stored.

Csm\_ConfigIdType cfgId

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

*Description:* This function is deprecated and does nothing.

atp.Status=obsolete

*Syntax:* Std\_ReturnType Csm\_HashUpdate(

Std\_ReturnType E\_OK: request successful

store the result. *Description:* Uses the given data to perform the hash calculation and stores the hash.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* cfgId holds the identifier of the CSM module configuration that has to

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

be used during the hash value computation.

CSM\_E\_BUSY: request failed, service is still busy

*Return value:*

⌋ (SRS\_CryptoStack\_00024)

8.3.2.2 **Csm\_HashStart**

*Service name:* Csm\_HashStart (obsolete)

None

**Tags:**

*Service name:* Csm\_HashUpdate (obsolete)

)

*Reentrancy:* Non Reentrant

)

*Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType Csm\_HashStart(

function Csm\_Hash.

**[SWS\_Csm\_00089]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

function Csm\_HashStart.

**[SWS\_Csm\_00094]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):*

8.3.2.3 **Csm\_HashUpdate**

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* resultPtr Contains the pointer to the data where the hash value shall be

E\_NOT\_OK: request failed

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

38 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

be used during the operation. dataPtr Holds a pointer to the data to be hashed

cfgId Holds the identifier of the CSM module configuration that has to

dataLength Contains the number of bytes to be hashed.

E\_NOT\_OK: request failed

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has

resultLengthPtr holds a pointer to the memory location in which the length

resultPtr holds a pointer to the memory location which will hold the

On calling this function this parameter shall contain the size of

result of the hash value computation. If the result does not fit into the given buffer, and truncation is allowed, the result shall

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small to

When the request has finished, the actual length of the

CSM\_E\_BUSY: request failed, service is still busy

store the result, and truncation was not allowed.

to be used during the operation. TruncationIsAllowed This parameter states whether a truncation of the result is

> TRUE: truncation is allowed. FALSE: truncation is not allowed.

the buffer provided by resultPtr.

returned value shall be stored.

E\_NOT\_OK: request failed

allowed or not.

be truncated.

*Description:* This function is deprecated. Finishes the hash service of the CSM module and

Std\_ReturnType E\_OK: request successful

stores the hash.

atp.Status=obsolete

**Tags:**

function Csm\_HashFinish.

information is stored.

Std\_ReturnType E\_OK: request successful

Csm\_ConfigIdType cfgId,

uint32\* resultLengthPtr, boolean TruncationIsAllowed

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint8\* resultPtr,

*Description:* This function is deprecated. Feeds the hash service with the input data

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

function Csm\_HashUpdate.

8.3.2.4 **Csm\_HashFinish**

**[SWS\_Csm\_00101]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

None

**Tags:**

*Service name:* Csm\_HashFinish (obsolete)

)

*Reentrancy:* Non Reentrant

atp.Status=obsolete

*Syntax:* Std\_ReturnType Csm\_HashFinish(

39 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

8.3.2.5 **Checksum Interface**

**8.3.2.5.1 Csm\_ChecksumStart**

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00335]** ⌈

*Service ID[hex]:* 0x28

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

It shall use the hash service to calculate the checksum.

*Syntax:* Std\_ReturnType Csm\_ChecksumStart(

*Description:* This function is deprecated and does nothing.

atp.Status=obsolete

*Service name:* Csm\_ChecksumUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_ChecksumUpdate(

Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

calculated

Std\_ReturnType E\_OK: request successful

Csm\_ConfigIdType cfgId

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Parameters (in):* cfgId holds the identifier of the CSM module configuration which has to

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

be used during the checksum computation

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

CSM\_E\_BUSY: request failed, service is still busy

dataPtr holds a pointer to the data for which the checksum shall be

be used during the operation.

dataLength contains the length of the input data in bytes

E\_NOT\_OK: request failed

*Service name:* Csm\_ChecksumStart (obsolete)

)

None

**Tags:**

function Csm\_ChecksumStart.

**8.3.2.5.2 Csm\_ChecksumUpdate**

)

None

**Tags:**

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00341]** ⌈

*Service ID[hex]:* 0x29

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

40 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* This function is deprecated. Feeds the checksum service with the input data. It shall use the hash service to calculate the checksum.

atp.Status=obsolete

*Service name:* Csm\_ChecksumFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_ChecksumFinish(

Csm\_ConfigIdType cfgId,

uint32\* resultLengthPtr, boolean TruncationIsAllowed

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

cfgId Holds the identifier of the CSM module configuration that has

resultLengthPtr holds a pointer to the memory location in which the length

On calling this function this parameter shall contain the size of

When the request has finished, the actual length of the

CSM\_E\_BUSY: request failed, service is still busy

store the result, and truncation was not allowed.

result of the checksum calculation. If the result does not fit into the given buffer, and truncation is allowed, the result shall

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small to

to be used during the operation. TruncationIsAllowed This parameter states whether a truncation of the result is

> TRUE: truncation is allowed. FALSE: truncation is not allowed.

the buffer provided by resultPtr.

E\_NOT\_OK: request failed

computed checksum shall be stored

resultPtr holds a pointer to the memory location which will hold the

and stores the hash. It shall use the hash service to calculate the checksum.

allowed or not.

be truncated

*Description:* This function is deprecated. Finishes the checksum service of the CSM module

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value

Std\_ReturnType E\_OK: request successful

information is stored.

uint8\* resultPtr,

function Csm\_ChecksumUpdate.

**8.3.2.5.3 Csm\_ChecksumFinish**

)

**Tags:**

<span id="page-40-0"></span>function Csm\_ChecksumFinish.

8.3.3 **MAC interface**

atp.Status=obsolete

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00348]** ⌈

*Service ID[hex]:* 0x2a

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

⌋ ()

41 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess the secret key) to detect any changes to the message

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the MAC shall be

macLengthPtr Holds a pointer to the memory location in which the output length

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's state is

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by macPtr. When the request has finished, the actual length of the returned MAC shall

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

mode Indicates which operation mode(s) to perfom.

dataLength Contains the number of bytes to be hashed.

*Parameters (out):* macPtr Contains the pointer to the data where the MAC shall be stored.

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

const uint8\* dataPtr, uint32 dataLength, uint8\* macPtr,

uint32\* macLengthPtr

computed.

be stored.

"invalid"

store the result.

memory location pointed to by the MAC pointer.

*Description:* Uses the given data to perform a MAC generation and stores the MAC in the

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Sync/Async:* Sync or Async, dependent on the job configuration

content.

8.3.3.1 **Csm\_MacGenerate**

*Service name:* Csm\_MacGenerate

)

*Syntax:* Std\_ReturnType Csm\_MacGenerate( uint32 jobId,

**[SWS\_Csm\_00982]** ⌈

*Service ID[hex]:* 0x60

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_CryptoStack\_00022)

function Csm\_MacGenerate.

**[SWS\_Csm\_00108]** ⌈

*Service ID[hex]:* 0x06

8.3.3.2 **Csm\_MacGenerateStart**

)

*Service name:* Csm\_MacGenerateStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_MacGenerateStart(

Csm\_ConfigIdType cfgId, const Csm\_SymKeyType\* keyPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

*Reentrancy:* Reentrant

42 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

cfgId Holds the identifier of the CSM module configuration which has to

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

dataPtr holds a pointer to the data for which a MAC shall be computed. dataLength contains the number of bytes for which the MAC shall be

CSM\_E\_BUSY: request failed, service is still busy

be used during the operation.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Feeds the MAC generate service with the input data.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

be used during the MAC computation. keyPtr Holds a pointer to the key necessary for the MAC generation.

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Sets the key for MAC generation.

*Reentrancy:* Non Reentrant

None

**Tags:**

function Csm\_MacGenerateStart.

8.3.3.3 **Csm\_MacGenerateUpdate**

)

None

**Tags:**

function Csm\_MacGenerateUpdate.

8.3.3.4 **Csm\_MacGenerateFinish**

atp.Status=obsolete

*Service name:* Csm\_MacGenerateFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_MacGenerateFinish(

*Reentrancy:* Non Reentrant

atp.Status=obsolete

*Service name:* Csm\_MacGenerateUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_MacGenerateUpdate(

Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

computed.

Std\_ReturnType E\_OK: request successful

*Parameters (in):*

*Parameters (out):* None

**[SWS\_Csm\_00114]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

**[SWS\_Csm\_00121]** ⌈

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (inout):*

*Return value:*

⌋ ()

43 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Csm\_ConfigIdType cfgId,

uint32\* resultLengthPtr, boolean TruncationIsAllowed

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

cfgId Holds the identifier of the CSM module configuration that has

resultLengthPtr holds a pointer to the memory location in which the length

resultPtr holds a pointer to the memory location which will hold the

On calling this function this parameter shall contain the size of

result of the MAC generation. If the result does not fit into the given buffer, and truncation is allowed, the result shall be

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small to

When the request has finished, the actual length of the

CSM\_E\_BUSY: request failed, service is still busy

store the result, and truncation was not allowed.

to be used during the operation. TruncationIsAllowed This parameter states whether a truncation of the result is

> TRUE: truncation is allowed. FALSE: truncation is not allowed.

the buffer provided by resultPtr.

returned MAC shall be stored.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Finishes the MAC generation service and stores the MAC in the memory location pointed by the MAC pointer.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Crypto\_OperationModeType mode,

Crypto\_VerifyResultType\* verifyPtr

allowed or not.

truncated

Std\_ReturnType E\_OK: request successful

information is stored.

uint8\* resultPtr,

)

**Tags:**

function Csm\_MacGenerateFinish.

8.3.3.5 **Csm\_MacVerify**

*Service name:* Csm\_MacVerify

)

**[SWS\_Csm\_01050]** ⌈

*Service ID[hex]:* 0x61

*Reentrancy:* Reentrant

atp.Status=obsolete

*Syntax:* Std\_ReturnType Csm\_MacVerify(

uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, const uint8\* macPtr, const uint32 macLength,

*Parameters (in):* jobId Indicates which operation mode(s) to perfom.

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x08

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

44 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

mode Indicates which operation mode(s) to perfom.

dataPtr Holds a pointer to the data for which the MAC shall be verified. dataLength Contains the number of data bytes for which the MAC shall be

verified.

"invalid"

Csm\_ConfigIdType cfgId, const Csm\_SymKeyType\* keyPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Sets the key for MAC verification.

*Parameters (inout):*

*Return value:*

function Csm\_MacVerify.

**[SWS\_Csm\_00128]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

8.3.3.6 **Csm\_MacVerifyStart**

)

None

**Tags:**

function Csm\_MacVerifyStart.

8.3.3.7 **Csm\_MacVerifyUpdate**

*Service name:* Csm\_MacVerifyUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_MacVerifyUpdate(

Csm\_ConfigIdType cfgId,

**[SWS\_Csm\_00134]** ⌈

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Service name:* Csm\_MacVerifyStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_MacVerifyStart(

⌋ ()

None

macPtr Holds a pointer to the MAC to be verified. macLength Contains the MAC length in BITS to be verified.

*Parameters (out):* verifyPtr Holds a pointer to the memory location, which will hold the result of the MAC verification.

*Description:* Verifies the given MAC by comparing if the MAC is generated with the given data.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's state is

cfgId holds the identifier of the CSM module configuration which has to

CSM\_E\_BUSY: request failed, service is still busy

keyPtr holds a pointer to the key necessary for the MAC verification.

be used during the MAC verification.

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

45 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

cfgId Holds the identifier of the CSM module configuration that has to

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

MacPtr holds a pointer to the memory location which will hold the MAC

CSM\_E\_BUSY: request failed, service is still busy

Note: the computed MAC will be internally truncated to this

be used during the operation.

MacLength holds the length of the MAC to be verified.

*Parameters (out):* resultPtr holds a pointer to the memory location which will hold the result of the MAC verification.

E\_NOT\_OK: request failed

verification result in the memory location pointed by the result pointer.

dataPtr holds a pointer to the data for which a MAC shall be verified. dataLength contains the number of bytes for which the MAC shall be verified.

be used during the operation.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Feeds the MAC verification service with the input

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

)

None

data. **Tags:**

function Csm\_MacVerifyUpdate.

8.3.3.8 **Csm\_MacVerifyFinish**

)

None

**Tags:**

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Service name:* Csm\_MacVerifyFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_MacVerifyFinish(

Csm\_ConfigIdType cfgId, const uint8\* MacPtr, uint32 MacLength,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

to verify.

length.

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Finishes the MAC verification and stores the

Csm\_VerifyResultType\* resultPtr

**[SWS\_Csm\_00141]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (in):*

*Parameters (inout):*

*Return value:*

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

46 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

The cipher interfaces can be used for symmetrical and asymmentrical encryption or decryption. Furthermore, it is also possible to use these interfaces for compression

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

resultLengthPtr Holds a pointer to the memory location in which the output length

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's state is

resultPtr. When the request has finished, the actual length of the

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be encrypted.

returned value shall be stored. *Parameters (out):* resultPtr Contains the pointer to the data where the encrypted data shall

*Description:* Encrypts the given data and store the ciphertext in the memory location pointed by

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

In the case of block ciphers, it shall be possible to pass an dataLength which is not a multiple of the corresponding block size. The underlying Crypto Driver is

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

dataLength Contains the number of bytes to encrypt.

⌋ ()

<span id="page-46-0"></span>function Csm\_MacVerifyFinish.

and decompression, respectively.

*Service name:* Csm\_Encrypt

)

*Syntax:* Std\_ReturnType Csm\_Encrypt(

uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

be stored.

"invalid"

the result pointer.

responsible for handling these input data.

⌋ (SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

store the result.

8.3.4 **Cipher Interface**

8.3.4.1 **Csm\_Encrypt**

**[SWS\_Csm\_00984]** ⌈

*Service ID[hex]:* 0x5e

*Parameters (in):*

*Parameters (inout):*

*Return value:*

function Csm\_Encrypt.

*Reentrancy:* Reentrant

47 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

8.3.4.2 **Csm\_Decrypt**

**[SWS\_Csm\_00989]** ⌈

*Service ID[hex]:* 0x5f

*Parameters (in):*

*Parameters (inout):*

*Return value:*

function Csm\_Decrypt.

block of plaintext.

**[SWS\_Csm\_00168]** ⌈

8.3.4.3 **Symmetrical block interface**

**8.3.4.3.1 Csm\_SymBlockEncryptStart**

*Service name:* Csm\_SymBlockEncryptStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymBlockEncryptStart(

Csm\_ConfigIdType cfgId,

*Reentrancy:* Reentrant

*Service name:* Csm\_Decrypt

)

*Syntax:* Std\_ReturnType Csm\_Decrypt(

uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

"invalid"

store the result. *Description:* Decrypts the given encrypted data and store the decrypted plaintext in the

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

A block cipher is a symmetric key cipher operating on fixed-length blocks, with an unvarying transformation. A block cipher encryption algorithm might take (for example) a 128-bit block of plaintext as input, and output a corresponding 128-bit block of ciphertext. The exact transformation is controlled using a second input — the secret key. Decryption is similar: the decryption algorithm takes, in this example, a 128-bit block of ciphertext together with the secret key, and yields the original 128-bit

memory location pointed by the result pointer.

⌋ (SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

resultLengthPtr Holds a pointer to the memory location in which the output length

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's state is

resultPtr. When the request has finished, the actual length of the

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be decrypted.

returned value shall be stored. *Parameters (out):* resultPtr Contains the pointer to the memory location where the decrypted data shall be stored.

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

dataLength Contains the number of bytes to decrypt.

48 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

const Csm\_SymKeyType\* keyPtr

cfgId holds the identifier of the CSM module configuration which has to

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to be used during the operation. plainTextPtr holds a pointer to the plain text that shall be encrypted.

cipherTextLengthPtr holds a pointer to a memory location in which the length

been encrypted shall be stored.

data and store the ciphertext in the memory location pointed by the ciphertext

E\_NOT\_OK: request failed

of the buffer provided by cipherTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

plainTextLength contains the length of the plain text in bytes

information is stored.

keyPtr holds a pointer to the key which has to be used during the symmetrical block encryption computation.

be used during the symmetrical block encryption computation.

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Sets the key for symmetrical encryption.

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

)

None

**Tags:**

function Csm\_SymBlockEncryptStart.

**8.3.4.3.2 Csm\_SymBlockEncryptUpdate**

)

*Reentrancy:* Non Reentrant

atp.Status=obsolete

*Service name:* Csm\_SymBlockEncryptUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymBlockEncryptUpdate( Csm\_ConfigIdType cfgId, const uint8\* plainTextPtr, uint32 plainTextLength, uint8\* cipherTextPtr,

uint32\* cipherTextLengthPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x10

*Parameters (out):* None

**[SWS\_Csm\_00173]** ⌈

*Service ID[hex]:* 0x11

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

49 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

to store the result *Description:* This function is deprecated. Feeds the symmetrical encrypt service with the input

*Parameters (out):* cipherTextPtr holds a pointer to the memory location which will hold the encrypted text.

Std\_ReturnType E\_OK: request successful

pointer. **Tags:**

function Csm\_SymBlockEncryptUpdate.

**8.3.4.3.3 Csm\_SymBlockEncryptFinish**

)

None

**Tags:**

function Csm\_SymBlockEncryptFinish.

**8.3.4.3.4 Csm\_SymBlockDecryptStart**

)

None

**Tags:**

*Reentrancy:* Non Reentrant

atp.Status=obsolete

*Service name:* Csm\_SymBlockDecryptStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymBlockDecryptStart(

Csm\_ConfigIdType cfgId, const Csm\_SymKeyType\* keyPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

computation

Std\_ReturnType E\_OK: request successful

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00180]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

**[SWS\_Csm\_00187]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (inout):*

*Return value:*

⌋ ()

atp.Status=obsolete

*Service name:* Csm\_SymBlockEncryptFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymBlockEncryptFinish( Csm\_ConfigIdType cfgId

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Finishes the symmetrical encrypt service.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

E\_NOT\_OK: request failed

⌋ () Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

CSM\_E\_BUSY: request failed, service is still busy

cfgId holds the identifier of the constant CSM module configuration

keyPtr holds a pointer to the key which has to be used during the symmetrical block decryption computation

CSM\_E\_BUSY: request failed, service is still busy

which has to be used during the symmetrical block decryption

50 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* This function is deprecated. Sets the key for symmetrical block decryption.

E\_NOT\_OK: request failed

atp.Status=obsolete

*Service name:* Csm\_SymBlockDecryptUpdate (obsolete)

plaintext pointer.

atp.Status=obsolete

*Service name:* Csm\_SymBlockDecryptFinish (obsolete)

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

function Csm\_SymBlockDecryptUpdate.

**8.3.4.3.6 Csm\_SymBlockDecryptFinish**

**[SWS\_Csm\_00199]** ⌈

*Syntax:* Std\_ReturnType Csm\_SymBlockDecryptUpdate( Csm\_ConfigIdType cfgId, const uint8\* cipherTextPtr, uint32 cipherTextLength, uint8\* plainTextPtr,

uint32\* plainTextLengthPtr

decrypted.

cipherTextLength contains the length of the cipher text in bytes.

information is stored.

*Parameters (out):* plainTextPtr holds a pointer to the memory location which will hold the decrypted text.

to store the result *Description:* This function is deprecated. Feeds the symmetrical block decrypt service with the

**[SWS\_Csm\_00700]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

hold the result of the computation. If the provided buffer is too small,

Std\_ReturnType E\_OK: request successful

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

function Csm\_SymBlockDecryptStart.

**8.3.4.3.5 Csm\_SymBlockDecryptUpdate**

)

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00192]** ⌈

*Service ID[hex]:* 0x14

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋ () Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

cfgId Holds the identifier of the CSM module configuration that has to be used during the operation. cipherTextPtr holds a pointer to the constant cipher text that shall be

plainTextLengthPtr holds a pointer to a memory location in which the length

been decrypted shall be stored.

E\_NOT\_OK: request failed

of the buffer provided by plainTextPtr.

input data and store the decrypted plaintext in the memory location pointed by the

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

51 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Syntax:* Std\_ReturnType Csm\_SymBlockDecryptFinish( Csm\_ConfigIdType cfgId

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Finishes the symmetrical block decrypt service

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Symmetric-key algorithms are algorithms that use identical cryptographic keys for both decryption and encryption. The keys, in practice, represent a shared secret

CSM\_E\_BUSY: request failed, service is still busy

cfgId holds the identifier of the CSM module configuration which has to be used during the symmetrical encryption computation.

keyPtr holds a pointer to the key which has to be used during the symmetrical encryption computation

InitVectorPtr holds a pointer to the initialisation vector which has to be used during the symmetrical encryption computation InitVectorLength holds the length of the initialisation vector which has to be used during the symmetrical encryption computation

CSM\_E\_BUSY: request failed, service is still busy

)

None

**Tags:**

function Csm\_SymBlockDecryptFinish.

8.3.4.4 **Symmetrical interface**

between two or more parties.

**[SWS\_Csm\_00206]** ⌈

*Service ID[hex]:* 0x16

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

**8.3.4.4.1 Csm\_SymEncryptStart**

)

None

*Reentrancy:* Non Reentrant

*Service name:* Csm\_SymEncryptStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymEncryptStart(

Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

const Csm\_SymKeyType\* keyPtr, const uint8\* InitVectorPtr, uint32 InitVectorLength

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x15

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

52 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* This function is deprecated. Sets the key and initialization vector for symmetrical

E\_NOT\_OK: request failed

encryption. **Tags:**

function Csm\_SymEncryptStart.

**8.3.4.4.2 Csm\_SymEncryptUpdate**

)

pointer. **Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

function Csm\_SymEncryptUpdate.

**8.3.4.4.3 Csm\_SymEncryptFinish**

atp.Status=obsolete

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00212]** ⌈

*Service ID[hex]:* 0x17

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋ ()

atp.Status=obsolete

*Service name:* Csm\_SymEncryptUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymEncryptUpdate(

Csm\_ConfigIdType cfgId, const uint8\* plainTextPtr, uint32 plainTextLength, uint8\* cipherTextPtr,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint32\* cipherTextLengthPtr

cfgId Holds the identifier of the CSM module configuration that has to be used during the operation. plainTextPtr holds a pointer to the plain text that shall be encrypted.

cipherTextLengthPtr holds a pointer to a memory location in which the length

been encrypted shall be stored.

data and store the ciphertext in the memory location pointed by the ciphertext

E\_NOT\_OK: request failed

of the buffer provided by cipherTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

plainTextLength contains the length of the plain text in bytes

information is stored.

*Parameters (out):* cipherTextPtr holds a pointer to the memory location which will hold the encrypted text.

to store the result *Description:* This function is deprecated. Feeds the symmetrical encrypt service with the input

Std\_ReturnType E\_OK: request successful

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

53 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00665]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

hold the result of the computation. If the provided buffer is too small,

**[SWS\_Csm\_00221]** ⌈

*Service ID[hex]:* 0x18

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

*Service name:* Csm\_SymEncryptFinish (obsolete)

)

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

*Service name:* Csm\_SymDecryptStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymDecryptStart(

Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

const Csm\_SymKeyType\* keyPtr, const uint8\* InitVectorPtr, uint32 InitVectorLength

function Csm\_SymEncryptFinish.

)

*Reentrancy:* Non Reentrant

**8.3.4.4.4 Csm\_SymDecryptStart**

**[SWS\_Csm\_00228]** ⌈

*Service ID[hex]:* 0x19

*Parameters (in):*

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType Csm\_SymEncryptFinish(

Csm\_ConfigIdType cfgId, uint8\* cipherTextPtr,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint32\* cipherTextLengthPtr

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has

information is stored.

*Parameters (out):* cipherTextPtr holds a pointer to the memory location which will hold the encrypted text.

store the result

**[SWS\_Csm\_00666]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Finishes the symmetrical encrypt service.

hold the result of the computation. If the provided buffer is too small,

to be used during the operation.

been encrypted shall be stored.

E\_NOT\_OK: request failed

cipherTextLengthPtr holds a pointer to a memory location in which the length

the buffer provided by cipherTextPtr.

On calling this function this parameter shall contain the size of

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small to

CSM\_E\_BUSY: request failed, service is still busy

54 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

cfgId holds the identifier of the CSM module configuration which has to be used during the symmetrical decryption computation

keyPtr holds a pointer to the key which has to be used during the symmetrical decryption computation

InitVectorPtr holds a pointer to the initialisation vector which has to be used during the symmetrical decryption computation

InitVectorLength holds the length of the initialisation vector which has to be used during the symmetrical decryption computation

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to be used during the operation. cipherTextPtr holds a pointer to the cipher text that shall be decrypted.

plainTextLengthPtr holds a pointer to a memory location in which the length

been decrypted shall be stored.

data and store the decrypted plaintext in the memory location pointed by the

E\_NOT\_OK: request failed

of the buffer provided by plainTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

cipherTextLength contains the length of the cipher text in bytes.

information is stored.

*Parameters (out):* plainTextPtr holds a pointer to the memory location which will hold the decrypted text.

to store the result *Description:* This function is deprecated. Feeds the symmetrical decrypt service with the input

Std\_ReturnType E\_OK: request successful

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

None

decryption. **Tags:**

function Csm\_SymDecryptStart.

**8.3.4.4.5 Csm\_SymDecryptUpdate**

)

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00234]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

atp.Status=obsolete

*Service name:* Csm\_SymDecryptUpdate (obsolete)

plaintext pointer.

atp.Status=obsolete

**Tags:**

*Syntax:* Std\_ReturnType Csm\_SymDecryptUpdate(

Csm\_ConfigIdType cfgId, const uint8\* cipherTextPtr, uint32 cipherTextLength, uint8\* plainTextPtr,

uint32\* plainTextLengthPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Sets the key and initialization vector for symmetrical

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

55 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00667]** ⌈The CSM shall check if the provided buffer is large enough to

hold the result of the computation. If the provided buffer is too small,

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

*Service name:* Csm\_SymDecryptFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymDecryptFinish(

Csm\_ConfigIdType cfgId, uint8\* plainTextPtr,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint32\* plainTextLengthPtr

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has

information is stored.

*Parameters (out):* plainTextPtr holds a pointer to the memory location which will hold the decrypted text.

store the result *Description:* This function is deprecated. Finishes the symmetrical decrypt service.

**[SWS\_Csm\_00668]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Asymmetric-key algorithms are algorithms that use pairs of cryptographic keys (public and private keys) for decryption and encryption. The private key, in practice,

represent a secret while the public key can be made publically available.

Std\_ReturnType E\_OK: request successful

hold the result of the computation. If the provided buffer is too small,

to be used during the operation.

plainTextLengthPtr holds a pointer to a memory location in which the length

the buffer provided by plainTextPtr.

been decrypted shall be stored.

E\_NOT\_OK: request failed

On calling this function this parameter shall contain the size of

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small to

CSM\_E\_BUSY: request failed, service is still busy

function Csm\_SymDecryptUpdate.

**8.3.4.4.6 Csm\_SymDecryptFinish**

)

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

function Csm\_SymDecryptFinish.

8.3.4.5 **Asymmetrical interface**

**8.3.4.5.1 Csm\_AsymEncryptStart**

*Service name:* Csm\_AsymEncryptStart (obsolete)

**[SWS\_Csm\_00250]** ⌈

atp.Status=obsolete

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00243]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

⌋()

56 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Syntax:* Std\_ReturnType Csm\_AsymEncryptStart(

)

None

**Tags:**

function Csm\_AsymEncryptStart.

**8.3.4.5.2 Csm\_AsymEncryptUpdate**

)

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00256]** ⌈

*Service ID[hex]:* 0x1d

*Parameters (in):*

*Parameters (inout):*

*Return value:*

atp.Status=obsolete

*Service name:* Csm\_AsymEncryptUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_AsymEncryptUpdate(

Csm\_ConfigIdType cfgId, const uint8\* plainTextPtr, uint32 plainTextLength, uint8\* cipherTextPtr,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint32\* cipherTextLengthPtr

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x1c

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

computation.

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Sets the key for asymmetrical encryption.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

const Csm\_AsymPublicKeyType\* keyPtr

E\_NOT\_OK: request failed

cfgId holds the identifier of the CSM module configuration which has to

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to be used during the operation. plainTextPtr holds a pointer to the plain text that shall be encrypted.

cipherTextLengthPtr holds a pointer to a memory location in which the length

been encrypted shall be stored.

E\_NOT\_OK: request failed

of the buffer provided by cipherTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

plainTextLength contains the length of the plain text in bytes

information is stored.

keyPtr holds a pointer to the key necessary for the asymmetrical

be used during the asymmetrical encryption computation

57 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

to store the result

*Parameters (out):* cipherTextPtr holds a pointer to the memory location which will hold the encrypted text.

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Feeds the asymmetrical encrypt service with the input

**[SWS\_Csm\_00669]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

hold the result of the computation. If the provided buffer is too small,

pointer. **Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

*Service name:* Csm\_AsymEncryptFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_AsymEncryptFinish(

Csm\_ConfigIdType cfgId, uint8\* cipherTextPtr,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint32\* cipherTextLengthPtr

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that

*Parameters (out):* cipherTextPtr holds a pointer to the memory location which will hold the encrypted text.

to store the result *Description:* This function is deprecated. Finishes the asymmetrical encrypt service and store

Std\_ReturnType E\_OK: request successful

information is stored.

has to be used during the operation.

of the buffer provided by cipherTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

cipherTextLengthPtr holds a pointer to a memory location in which the length

been encrypted shall be stored.

E\_NOT\_OK: request failed

the ciphertext in the memory location pointed by the ciphertext pointer.

function Csm\_AsymEncryptUpdate.

**8.3.4.5.3 Csm\_AsymEncryptFinish**

)

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

**8.3.4.5.4 Csm\_AsymDecryptStart**

**[SWS\_Csm\_00272]** ⌈

atp.Status=obsolete

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00265]** ⌈

*Service ID[hex]:* 0x1e

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋ ()

⌋()

atp.Status=obsolete

data and store the ciphertext in the memory location pointed by the ciphertext

58 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00670]** ⌈The CSM shall check if the provided buffer is large enough to

hold the result of the computation. If the provided buffer is too small,

*Service name:* Csm\_AsymDecryptStart (obsolete)

)

None

**Tags:**

function Csm\_AsymDecryptStart.

**8.3.4.5.5 Csm\_AsymDecryptUpdate**

)

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00278]** ⌈

*Service ID[hex]:* 0x20

*Parameters (in):*

*Parameters (inout):*

*Return value:*

atp.Status=obsolete

*Service name:* Csm\_AsymDecryptUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_AsymDecryptUpdate(

Csm\_ConfigIdType cfgId, const uint8\* cipherTextPtr, uint32 cipherTextLength, uint8\* plainTextPtr,

uint32\* plainTextLengthPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x1f

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Syntax:* Std\_ReturnType Csm\_AsymDecryptStart(

Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

computation.

Std\_ReturnType E\_OK: request successful

the given key with Csm\_KeyElementSet().

const Csm\_AsymPrivateKeyType\* keyPtr

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Sets the key for asymmetrical decryption. It also sets

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

cfgId holds the identifier of the CSM module configuration which has to

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

plainTextLengthPtr holds a pointer to a memory location in which the length

been decrypted shall be stored.

E\_NOT\_OK: request failed

of the buffer provided by plainTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_BUSY: request failed, service is still busy

cipherTextLength contains the length of the encrypted data in bytes.

information is stored.

keyPtr holds a pointer to the key necessary for the asymmetrical

be used during the asymmetrical decryption computation

59 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters (out):* plainTextPtr holds a pointer to the memory location which will hold the decrypted text.

Std\_ReturnType E\_OK: request successful

cipherTextPtr holds a pointer to the encrypted data

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

to store the result *Description:* This function is deprecated. Feeds the asymmetrical decrypt service with the input

**[SWS\_Csm\_00671]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has

information is stored.

*Parameters (out):* plainTextPtr holds a pointer to the memory location which will hold the decrypted text.

to store the result *Description:* This function is deprecated. Finshes the asymmetrical decrypt service amd store

Std\_ReturnType E\_OK: request successful

to be used during the operation.

been decrypted shall be stored.

the decrypted plaintext in the memory location pointed by the plaintext pointer.

E\_NOT\_OK: request failed

plainTextLengthPtr holds a pointer to a memory location in which the length

of the buffer provided by plainTextPtr.

On calling this function this parameter shall contain the size

When the request has finished, the amount of data that has

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small

CSM\_E\_BUSY: request failed, service is still busy

hold the result of the computation. If the provided buffer is too small,

plaintext pointer.

atp.Status=obsolete

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

*Service name:* Csm\_AsymDecryptFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_AsymDecryptFinish(

Csm\_ConfigIdType cfgId, uint8\* plainTextPtr,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

uint32\* plainTextLengthPtr

function Csm\_AsymDecryptUpdate. **8.3.4.5.6 Csm\_AsymDecryptFinish**

)

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

atp.Status=obsolete

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00287]** ⌈

*Service ID[hex]:* 0x21

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋ ()

⌋()

data and stores the encrypted plaintext in the memory location pointed by the

60 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00672]** ⌈The CSM shall check if the provided buffer is large enough to

hold the result of the computation. If the provided buffer is too small,

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

AEAD (also known as Authenticated Encryption) is a block cipher mode of operation

<span id="page-60-0"></span>8.3.5 **Authenticated Encryption with Associated Data (AEAD) Interface**

Crypto\_OperationModeType mode, const uint8\* plaintextPtr, uint32 plaintextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

jobId Holds the identifier of the job using the CSM service.

associatedDataLength Contains the number of bytes of the associated data.

ciphertextLengthPtr Holds a pointer to the memory location in which the output

tagLengthPtr Holds a pointer to the memory location in which the output

ciphertextPtr Contains the pointer to the data where the encrypted data

tagPtr Contains the pointer to the data where the Tag shall be

E\_NOT\_OK: request failed

length in bytes of the ciphertext is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the returned value shall be

length in bytes of the Tag is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the

actual length of the returned value shall be stored.

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is

CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's

mode Indicates which operation mode(s) to perfom. plaintextPtr Contains the pointer to the data to be encrypted.

plaintextLength Contains the number of bytes to encrypt. associatedDataPtr Contains the pointer to the associated data.

stored.

stored.

Std\_ReturnType E\_OK: request successful

full

uint32\* ciphertextLengthPtr,

uint8\* ciphertextPtr,

uint32\* tagLengthPtr

uint8\* tagPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

function Csm\_AsymDecryptFinish.

8.3.5.1 **Csm\_AEADEncrypt**

*Service name:* Csm\_AEADEncrypt

)

**[SWS\_Csm\_01023]** ⌈

*Service ID[hex]:* 0x62

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

*Reentrancy:* Reentrant

which also allows integrity checks (e.g. AES-GCM).

*Syntax:* Std\_ReturnType Csm\_AEADEncrypt( uint32 jobId,

61 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

shall be stored.

state is "invalid" *Description:* Uses the given input data to perform a AEAD encryption and stores the ciphertext

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Crypto\_OperationModeType mode, const uint8\* ciphertextPtr, uint32 ciphertextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

associatedDataLength Contains the length in bytes of the associated data. tagPtr Contains the pointer to the Tag to be verified.

tagLength Contains the length in bytes of the Tag to be verified.

plaintextLengthPtr Holds a pointer to the memory location in which the output

plaintextPtr Contains the pointer to the data where the decrypted data

verifyPtr Contains the pointer to the result of the verification.

E\_NOT\_OK: request failed

the MAC in the memory locations pointed by the ciphertext pointer and Tag

length in bytes of the paintext is stored. On calling this function, this parameter shall contain the size of the buffer provided by plaintextPtr. When the request has finished, the

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is

CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's

actual length of the returned value shall be stored.

mode Indicates which operation mode(s) to perfom. ciphertextPtr Contains the pointer to the data to be decrypted.

ciphertextLength Contains the number of bytes to decrypt. associatedDataPtr Contains the pointer to the associated data.

shall be stored.

Std\_ReturnType E\_OK: request successful

full

uint32\* plaintextLengthPtr,

const uint8\* tagPtr, uint32 tagLength, uint8\* plaintextPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

pointer.

function Csm\_AEADEncrypt.

8.3.5.2 **Csm\_AEADDecrypt**

*Service name:* Csm\_AEADDecrypt

)

pointer.

*Syntax:* Std\_ReturnType Csm\_AEADDecrypt( uint32 jobId,

**[SWS\_Csm\_01026]** ⌈

*Service ID[hex]:* 0x63

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

*Reentrancy:* Reentrant

⌋ ()

and the MAC in the memory locations pointed by the ciphertext pointer and Tag

62 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

state is "invalid" *Description:* Uses the given data to perform an AEAD encryption and stores the ciphertext and

⌋ ()

<span id="page-62-0"></span>function Csm\_AEADDecrypt.

8.3.6 **Signature Interface**

8.3.6.1 **Csm\_SignatureGenerate**

*Service name:* Csm\_SignatureGenerate

)

a valid signature.

**[SWS\_Csm\_00992]** ⌈

*Service ID[hex]:* 0x76

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_CryptoStack\_00023)

*Reentrancy:* Reentrant

63 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* Uses the given data to perform the signature calculation and stores the signature

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

A digital signature is a type of asymmetric cryptography. Digital signatures are

Crypto\_OperationModeType mode,

dataLength Contains the number of bytes to sign.

jobId Holds the identifier of the job using the CSM service. mode Indicates which operation mode(s) to perform. dataPtr Contains the pointer to the data to be signed.

returned value shall be stored.

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

*Parameters (out):* resultPtr Contains the pointer to the data where the signature shall be

stored.

"invalid"

store the result.

in the memory location pointed by the result pointer.

resultLengthPtr Holds a pointer to the memory location in which the output length

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's state is

in bytes of the signature is stored. On calling this function, this parameter shall contain the size of the buffer provided by

resultPtr. When the request has finished, the actual length of the

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with

equivalent to traditional handwritten signatures in many respects.

*Syntax:* Std\_ReturnType Csm\_SignatureGenerate( uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

const Csm\_AsymPrivateKeyType\* keyPtr

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

cfgId holds the identifier of the CSM module configuration which has to

keyPtr holds a pointer to the key necessary for the signature generation.

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

CSM\_E\_BUSY: request failed, service is still busy

be used during the signature generation

function Csm\_SignatureGenerate.

)

None

**Tags:**

function Csm\_SignatureGenerateStart.

)

None

data. **Tags:**

*Reentrancy:* Non Reentrant

8.3.6.3 **Csm\_SignatureGenerateUpdate**

atp.Status=obsolete

*Service name:* Csm\_SignatureGenerateUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_SignatureGenerateUpdate( Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00294]** ⌈

*Service ID[hex]:* 0x22

*Parameters (out):* None

**[SWS\_Csm\_00300]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

8.3.6.2 **Csm\_SignatureGenerateStart**

*Service name:* Csm\_SignatureGenerateStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SignatureGenerateStart( Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Sets the key for signature generation.

64 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Feeds the signature generate service with the input

be used during the operation. dataPtr holds a pointer to the data that shall be signed dataLength contains the length of the data to be signed

atp.Status=obsolete

*Service name:* Csm\_SignatureGenerateFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_SignatureGenerateFinish( Csm\_ConfigIdType cfgId,

uint32\* resultLengthPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

hold the result of the computation. If the provided buffer is too small,

store the result *Description:* This function is deprecated. Finishes the signature generation service and store the signature in the memory location pointed by the result pointer.

**[SWS\_Csm\_00673]** ⌈The CSM shall check if the provided buffer is large enough to

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

uint8\* resultPtr,

function Csm\_SignatureGenerateUpdate.

8.3.6.4 **Csm\_SignatureGenerateFinish**

)

**Tags:**

CRYPTO\_E\_SMALL\_BUFFER shall be returned.

function Csm\_SignatureGenerateFinish.

8.3.6.5 **Csm\_SignatureVerify**

*Service name:* Csm\_SignatureVerify

**[SWS\_Csm\_00996]** ⌈

atp.Status=obsolete

*Syntax:* Std\_ReturnType Csm\_SignatureVerify( uint32 jobId,

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00307]** ⌈

*Service ID[hex]:* 0x24

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

*Parameters (out):* resultPtr holds a pointer to the memory location which will hold the result of the signature generation.

E\_NOT\_OK: request failed

information is stored.

resultLengthPtr holds a pointer to the memory location in which the length

the buffer provided by resultPtr.

computed signature shall be stored

On calling this function this parameter shall contain the size of

CSM\_E\_SMALL\_BUFFER: the provided buffer is too small to

When the request has finished, the actual length of the

CSM\_E\_BUSY: request failed, service is still busy

⌋ ()

65 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Crypto\_OperationModeType mode,

const uint8\* dataPtr,

uint32 dataLength,

*Sync/Async:* Sync or Async, dependend on the job configuration

)

None

data.

⌋ (SRS\_CryptoStack\_00023)

**[SWS\_Csm\_00314]** ⌈

*Service ID[hex]:* 0x25

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

function Csm\_SignatureVerify.

8.3.6.6 **Csm\_SignatureVerifyStart**

)

None

**Tags:**

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Service name:* Csm\_SignatureVerifyStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SignatureVerifyStart(

Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Sets the key for signature verification.

*Service ID[hex]:* 0x64

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Reentrancy:* Reentrant

const uint8\* signaturePtr, uint32 signatureLength,

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

modified in the following way: dataPtr Contains the pointer to the data to be verified.

signaturePtr Holds a pointer to the signature to be verified.

*Parameters (out):* verifyPtr Holds a pointer to the memory location, which will hold the result of the signature verification.

*Description:* Verifies the given MAC by comparing if the signature is generated with the given

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

const Csm\_AsymPublicKeyType\* keyPtr

cfgId holds the identifier of the CSM module configuration which has to be used during the signature computation/verification keyPtr holds a pointer to the key necessary for the signature verification.

CSM\_E\_BUSY: request failed, service is still busy

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

dataLength Contains the number of data bytes.

"invalid"

store the result.

signatureLength Contains the signature length in bytes.

mode The Crypto\_JobInfoType job with the corresponding jobId shall be

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's state is

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

66 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

cfgId Holds the identifier of the CSM module configuration that has to

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

be used during the operation.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Feeds the signature verification service with the input

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Csm\_VerifyResultType\* resultPtr

dataPtr holds a pointer to the signature which shall be verified dataLength contains the length of the signature to verify in bytes

⌋ ()

function Csm\_SignatureVerifyStart.

)

None

data. **Tags:**

function Csm\_SignatureVerifyUpdate.

8.3.6.8 **Csm\_SignatureVerifyFinish**

)

None

*Reentrancy:* Non Reentrant

atp.Status=obsolete

*Service name:* Csm\_SignatureVerifyFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_SignatureVerifyFinish( Csm\_ConfigIdType cfgId, const uint8\* signaturePtr, uint32 signatureLength,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00320]** ⌈

*Service ID[hex]:* 0x26

*Parameters (out):* None

**[SWS\_Csm\_00327]** ⌈

*Service ID[hex]:* 0x27

*Parameters (in):*

*Parameters (inout):*

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

8.3.6.7 **Csm\_SignatureVerifyUpdate**

*Service name:* Csm\_SignatureVerifyUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_SignatureVerifyUpdate( Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

67 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

signature to be verified signatureLength holds the length of the Signature to be verified

be used during the operation. signaturePtr holds a pointer to the memory location which holds the

*Parameters (out):* resultPtr holds a pointer to the memory location which will hold the result of the signature verification.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Finishes the signature verification service and stores the signature in the memory location pointed by the result pointer.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

A secure counter is a counter which should be secured in a special way, e.g. inside

CSM\_E\_BUSY: request failed, service is still busy

Std\_ReturnType E\_OK: request successful

*Return value:*

⌋ ()

**Tags:**

<span id="page-67-0"></span>function Csm\_SignatureVerifyFinish.

8.3.7.1 **Csm\_SecureCounterIncrement**

)

None

*Service name:* Csm\_SecureCounterIncrement

8.3.7 **Secure Counter Interface**

**[SWS\_Csm\_00998]** ⌈

*Service ID[hex]:* 0x65

*Parameters (out):* None

**[SWS\_Csm\_00999]** ⌈

*Service ID[hex]:* 0x66

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_CrytptoStack\_00030)

8.3.7.2 **Csm\_SecureCounterRead**

*Service name:* Csm\_SecureCounterRead

)

*Syntax:* Std\_ReturnType Csm\_SecureCounterRead( uint32 jobId,

uint64\* counterValuePtr

atp.Status=obsolete

an HSM. It is only possible to increment and read the counter.

*Syntax:* Std\_ReturnType Csm\_SecureCounterIncrement(

*Parameters (in):* jobId Holds the identifier of the job using the CSM service.

stepSize Holds the value by which the counter will be incremented.

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

*Description:* Increments the value of the secure counter by the value contained in stepSize.

CRYPTO\_E\_BUSY: request failed, job is still busy

CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_COUNTER\_OVERFLOW: the counter is overflowed

uint32 jobId, uint64 stepSize

68 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters (in):* jobId Holds the identifier of the job using the CSM service.

*Parameters (out):* counterValuePtr Holds a pointer to the memory location which shall hold the value of the secure counter

The random interface provides generation of random numbers. A random number can be generated either by a physical device (true random number generator), or by computational algorithms (pseudo random number generator). The randomness of pseudo random number generators can be increased by an appropriate selection of

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

CRYPTO\_E\_BUSY: request failed, job is still busy

resultLengthPtr Holds a pointer to the memory location in which the result length

actual length of the returned value shall be stored.

CRYPTO\_E\_BUSY: request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full CRYPTO\_E\_ENTROPY\_EXHAUSTION: request failed, entropy

in bytes is stored. On calling this function, this parameter shall contain the number of random bytes, which shall be stored to the buffer provided by resultPtr. When the request has finished, the

CRYPTO\_E\_QUEUE\_FULL: request failed, the queue is full

*Parameters (inout):*

*Return value:*

the seed.

None

<span id="page-68-0"></span>⌋ (SRS\_CrytptoStack\_00030)

8.3.8.1 **Csm\_RandomGenerate**

*Service name:* Csm\_RandomGenerate

)

result pointer.

*Syntax:* Std\_ReturnType Csm\_RandomGenerate( uint32 jobId, uint8\* resultPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

uint32\* resultLengthPtr

*Parameters (in):* jobId Holds the identifier of the job using the CSM service.

*Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the result of the random number generation.

*Description:* Generate a random number and stores it in the memory location pointed by the

To generate a random number, no streaming approach is necessary. The interface Csm\_RandomGenerate can be called arbitrarily often to generate multiple random

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

of random number generator is exhausted.

8.3.8 **Random Interface**

**[SWS\_Csm\_01543]** ⌈

*Service ID[hex]:* 0x72

*Parameters (inout):*

*Return value:*

numbers.

*Reentrancy:* Reentrant

⌋ (SRS\_CryptoStack\_00019)

function Csm\_RandomGenerate.

*Description:* Retrieves the value of a secure counter.

69 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-69-0"></span>8.3.9 **Key Management Interface**

8.3.9.1 **Key Setting Interface**

**8.3.9.1.1 Csm\_KeyElementSet**

*Service name:* Csm\_KeyElementSet

)

None

*Syntax:* Std\_ReturnType Csm\_KeyElementSet( uint32 keyId,

> uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

> > set.

**[SWS\_Csm\_00957]** ⌈

*Service ID[hex]:* 0x78

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Note:

⌋()

operation)

The following interfaces are used for key management. Basically, a key contains of

example, this allows to derive a key element from a password with one keyId, and to

If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous

**[SWS\_Csm\_00974]** ⌈ If a key management function is called, the CSM shall disable

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

element size does not match size of provided data.

keyPtr Holds the pointer to the key element bytes to be processed.

keyElementId Holds the identifier of the key element to be written.

Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

keyLength Contains the number of key element bytes.

access was denied

*Description:* Sets the given key element bytes to the key identified by keyId.

**[SWS\_Csm\_01002]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementSet() shall call CryIf\_KeyElementSet().

the key is not available.

processing new jobs from the queue until the next call of the main function.

one ore more key elements. A key element can be part of multiple keys. For

use this derived key element for encryption with another keyId.

70 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* keyId Holds the identifier of the key for which a new material shall be

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

CRYPTO\_E\_BUSY: Request Failed, Crypro Driver Object is Busy

validated.

Std\_ReturnType E\_OK: request successful

*Description:* Sets the key state of the key identified by keyId to valid.

**[SWS\_Csm\_01003]** ⌈ If no errors are detected by Csm, the service

Csm\_KeySetValid() shall call CryIf\_KeySetValid().

*Syntax:* Std\_ReturnType Csm\_KeyElementGet( uint32 keyId,

uint8\* keyPtr,

uint32 keyElementId,

uint32\* keyLengthPtr

extracted.

shall be stored.

copied to.

function Csm\_KeyElementSet.

*Service name:* Csm\_KeySetValid

)

None

*Syntax:* Std\_ReturnType Csm\_KeySetValid( uint32 keyId

**8.3.9.1.2 Csm\_KeySetValid [SWS\_Csm\_00958]** ⌈

*Service ID[hex]:* 0x67

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

function Csm\_KeySetValid.

**8.3.9.2.1 Csm\_KeyElementGet**

**[SWS\_Csm\_00959]** ⌈

*Service ID[hex]:* 0x68

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

8.3.9.2 **Key Extraction Interface**

*Service name:* Csm\_KeyElementGet

)

71 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters (out):* keyPtr Holds the pointer to the memory location where the key shall be

keyId Holds the identifier of the key from which a key element shall be

keyLengthPtr Holds a pointer to the memory location in which the output buffer

length in bytes is stored. On calling this function, this parameter shall contain the buffer length in bytes of the keyPtr. When the request has finished, the actual size of the written input bytes

keyElementId Holds the identifier of the key element to be extracted.

CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is Busy

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too small to

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: request failed, the

by the keyId and stores the key element in the memory location pointed by the key

Std\_ReturnType E\_OK: request successful

E\_NOT\_OK: request failed

*Description:* Retrieves the key element bytes from a specific key element of the key identified

⌋ (SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CrytptoStack\_00029)

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

The underlying Crypto Driver has to decide if and how the key element bytes are

*Parameters (in):* cfgId hold the identifier of the CSM module configuration which has to be used during the key extraction.

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

CSM\_E\_BUSY: request failed, service is still busy

access was denied

store the result.

**[SWS\_Csm\_01004]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementGet() shall call CryIf\_KeyElementGet().

requested key element is not available

72 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Return value:*

⌋ ( )

extracted.

*Parameters (inout):*

*Return value:*

⌋ ()

**[SWS\_Csm\_00436]** ⌈

*Service ID[hex]:* 0x35

*Parameters (out):* None

**[SWS\_Csm\_00443]** ⌈

pointer.

**8.3.9.2.2 Csm\_AsymPublicKeyExtractStart**

)

None

**Tags:**

*Reentrancy:* Non Reentrant

*Service name:* Csm\_AsymPublicKeyExtractStart (obsolete)

*Description:* This function is deprecated and does nothing.

*Service name:* Csm\_AsymPublicKeyExtractUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_AsymPublicKeyExtractUpdate(

atp.Status=obsolete

function Csm\_AsymPublicKeyExtractStart.

**8.3.9.2.3 Csm\_AsymPublicKeyExtractUpdate**

*Syntax:* Std\_ReturnType Csm\_AsymPublicKeyExtractStart( Csm\_ConfigIdType cfgId

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

function Csm\_KeyElementGet.

Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

cfgId Holds the identifier of the CSM module configuration that has to

which cannot be used directly by the CSM. From this data the key

dataPtr holds a pointer to the data which contains the key in a format

will be extracted in a CSM-conforming format

CSM\_E\_BUSY: request failed, service is still busy

be used during the operation.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Feeds the asymmetrical public key extraction service

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

dataLength holds the length of the data in bytes

Std\_ReturnType E\_OK: request successful

)

None

**Tags:**

with input data.

function Csm\_AsymPublicKeyExtractUpdate.

*Service name:* Csm\_AsymPublicKeyExtractFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_AsymPublicKeyExtractFinish( Csm\_ConfigIdType cfgId,

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

Csm\_AsymPublicKeyType\* keyPtr

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Finishes the asymmetrical public key extraction

keyPtr holds a pointer to a structure where the result (i.e. the asymmetrical public key) is stored in

CSM\_E\_BUSY: request failed, service is still busy

**8.3.9.2.4 Csm\_AsymPublicKeyExtractFinish**

)

service. **Tags:**

atp.Status=obsolete

function Csm\_AsymPublicKeyExtractFinish.

*Reentrancy:* Non Reentrant

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x36

*Parameters (out):* None

**[SWS\_Csm\_00450]** ⌈

*Service ID[hex]:* 0x37

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

73 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

**8.3.9.2.5 Csm\_SymKeyExtractStart**

)

None

**Tags:**

function Csm\_SymKeyExtractStart.

**8.3.9.2.6 Csm\_SymKeyExtractUpdate**

)

None

input data. **Tags:**

atp.Status=obsolete

*Reentrancy:* Non Reentrant

*Reentrancy:* Non Reentrant

*Service name:* Csm\_SymKeyExtractStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymKeyExtractStart(

Csm\_ConfigIdType cfgId

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated and does nothing.

atp.Status=obsolete

*Service name:* Csm\_SymKeyExtractUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymKeyExtractUpdate(

Csm\_ConfigIdType cfgId, const uint8\* dataPtr, uint32 dataLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

*Parameters (in):* cfgId holds the identifier of the CSM module configuration which has to be used during the key extraction

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

which cannot be used directly by the CSM. From this data the key

dataPtr holds a pointer to the data which contains the key in a format

will be extracted in a CSM-conforming format

CSM\_E\_BUSY: request failed, service is still busy

be used during the operation.

dataLength holds the length of the data in bytes

Std\_ReturnType E\_OK: request successful

**[SWS\_Csm\_00418]** ⌈

*Service ID[hex]:* 0x32

*Parameters (out):* None

**[SWS\_Csm\_00425]** ⌈

*Service ID[hex]:* 0x33

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (inout):*

*Return value:*

⌋ ()

74 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Feeds the symmetrical key extraction service with

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

symmetrical key) is stored in.

E\_NOT\_OK: request failed

*Description:* This function is deprecated. Finishes the symmetrical key extraction service.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

keyPtr holds a pointer to a structure where the result (i.e. the

CSM\_E\_BUSY: request failed, service is still busy

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source for the copy operation.

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

function Csm\_SymKeyExtractUpdate.

*Service name:* Csm\_SymKeyExtractFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_SymKeyExtractFinish(

Csm\_ConfigIdType cfgId, Csm\_SymKeyType\* keyPtr

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

**8.3.9.2.7 Csm\_SymKeyExtractFinish**

)

**Tags:**

function Csm\_SymKeyExtractFinish.

*Service name:* Csm\_KeyElementCopy

)

None

8.3.9.3 **Key Copying Interface 8.3.9.3.1 Csm\_KeyElementCopy**

**[SWS\_Csm\_00969]** ⌈

*Service ID[hex]:* 0x71

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

atp.Status=obsolete

*Syntax:* Std\_ReturnType Csm\_KeyElementCopy(

*Reentrancy:* Reentrant, but not for the same keyId

const uint32 keyId,

const uint32 keyElementId, const uint32 targetKeyId,

const uint32 targetKeyElementId

source element.

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00432]** ⌈

*Service ID[hex]:* 0x34

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

75 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

destination element.

CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

Std\_ReturnType E\_OK: Request successful

Busy

*Description:* This function shall copy a key elements from one key to a target key.

**[SWS\_Csm\_01032]** ⌈ If no errors are detected by Csm and the keyId and

Csm\_KeyElementCopy() shall call CryIf\_KeyElementCopy() and pass on the

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

targetKeyId are located in different Crypto Drivers, the service

const uint32 keyId, const uint32 targetKeyId

source element.

Std\_ReturnType E\_OK: Request successful

destination element.

extract key element

write key element.

*Description:* This function shall copy all key elements from the source key to a target key.

E\_NOT\_OK: Request Failed

requested key element is not available

element sizes are not compatible.

E\_NOT\_OK: Request Failed

extract key element

to write key element.

requested key element is not available

element sizes are not compatible.

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

76 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Return value:*

return value.

function Csm\_KeyElementCopy.

*Service name:* Csm\_KeyCopy

*Sync/Async:* Synchronous

)

*Syntax:* Std\_ReturnType Csm\_KeyCopy(

*Reentrancy:* Reentrant, but not for same keyId

None

**8.3.9.3.2 Csm\_KeyCopy**

**[SWS\_Csm\_01034]** ⌈

*Service ID[hex]:* 0x73

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ()

⌋ ( )

**[SWS\_Csm\_01035]** ⌈ If no errors are detected by Csm and the keyId and

shall call CryIf\_KeyCopy()and pass on the return value.

⌋ ( )

function Csm\_KeyCopy.

8.3.9.4 **Key Generation interface**

*Service name:* Csm\_RandomSeed

)

*Syntax:* Std\_ReturnType Csm\_RandomSeed(

*Reentrancy:* Reentrant, but not for same keyId

*Return value:* Std\_ReturnType E\_OK: Request successful

Csm\_RandomSeed() shall call CryIf\_RandomSeed().

driver object.

*Service name:* Csm\_RandomSeedStart (obsolete)

*Syntax:* Std\_ReturnType Csm\_RandomSeedStart(

Csm\_ConfigIdType cfgId

None

uint32 keyId,

const uint8\* seedPtr, uint32 seedLength

generated.

**[SWS\_Csm\_01052]** ⌈ If no errors are detected by Csm, the service

feed the seed.

seedLength Contains the length of the seed in bytes.

E\_NOT\_OK: Request Failed *Description:* This function shall dispatch the random seed function to the configured crypto

**8.3.9.4.1 Csm\_RandomSeed**

**[SWS\_Csm\_01051]** ⌈

*Service ID[hex]:* 0x69

*Parameters (out):* None

function Csm\_RandomSeed.

**[SWS\_Csm\_00149]** ⌈

**8.3.9.4.2 Csm\_RandomSeedStart**

)

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋ ( )

*Sync/Async:* Synchronous

targetKeyId are located in the same Crypto Driver, the service Csm\_KeyCopy()

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

77 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

be used during the seeding of the random number generator.

CSM\_E\_BUSY: request failed, service is still busy

cfgId Holds the identifier of the CSM module configuration that has to

CSM\_E\_BUSY: request failed, service is still busy

seedPtr holds a pointer to the seed for the random number generator.

be used during the operation.

seedLength contains the length of the seed in bytes.

E\_NOT\_OK: request failed

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Non Reentrant

None

**Tags:**

function Csm\_RandomSeedStart.

**8.3.9.4.3 Csm\_RandomSeedUpdate**

)

None

**Tags:**

function Csm\_RandomSeedUpdate.

**8.3.9.4.4 Csm\_RandomSeedFinish**

**[SWS\_Csm\_00163]** ⌈

atp.Status=obsolete

*Service name:* Csm\_RandomSeedFinish (obsolete)

*Syntax:* Std\_ReturnType Csm\_RandomSeedFinish(

Csm\_ConfigIdType cfgId

*Reentrancy:* Non Reentrant

**[SWS\_Csm\_00156]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated and does nothing.

atp.Status=obsolete

*Service name:* Csm\_RandomSeedUpdate (obsolete)

*Syntax:* Std\_ReturnType Csm\_RandomSeedUpdate(

Csm\_ConfigIdType cfgId, const uint8\* seedPtr, uint32 seedLength

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated. Feeds a seed to the random seed service.

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* cfgId holds the identifier of the CSM module configuration which has to

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

78 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

)

None

**Tags:**

function Csm\_RandomSeedFinish.

*Service name:* Csm\_KeyGenerate

)

*Reentrancy:* Reentrant but not for same keyId

None

**8.3.9.4.5 Csm\_KeyGenerate**

**[SWS\_Csm\_00955]** ⌈

*Service ID[hex]:* 0x6a

*Parameters (out):* None

function Csm\_KeyGenerate.

8.3.9.5 **Key Derivation Interface**

passphrase or cryptographic key.

*Parameters (inout):*

⌋ ( )

*Sync/Async:* Synchronous

*Reentrancy:* Non Reentrant

*Sync/Async:* Sync or Async, dependent on configuration (CSM0557\_Conf)

Std\_ReturnType E\_OK: request successful

*Description:* This function is deprecated and does nothing.

atp.Status=obsolete

*Syntax:* Std\_ReturnType Csm\_KeyGenerate( uint32 keyId

*Return value:* Std\_ReturnType E\_OK: Request successful

⌋ (SRS\_CryptoStack\_00026, SRS\_CryptoStack\_00027)

Csm\_KeyGenerate() shall call CryIf\_KeyGenerate().

*Parameters (in):* cfgId Holds the identifier of the CSM module configuration that has to be used during the operation.

E\_NOT\_OK: request failed

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* keyId Holds the identifier of the key for which a new material shall be

E\_NOT\_OK: Request Failed

generated.

*Description:* Generates new key material and store it in the key identified by keyId.

**[SWS\_Csm\_01005]** ⌈ If no errors are detected by Csm, the service

CSM\_E\_BUSY: request failed, service is still busy

*Service ID[hex]:* 0x0e

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

79 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

In cryptography, a key derivation function (or KDF) is a function, which derives one or

more secret keys from a secret value and/or other known information such as a

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Specification of input keys that are protected by hardware means can be achieved by

derivation.

derived key.

Std\_ReturnType E\_OK: Request successful

*Description:* Derives a new key by using the key elements in the given key identified by the

**[SWS\_Csm\_01018]** ⌈ If no errors are detected by Csm, the service Csm\_KeyDerive

**[SWS\_Csm\_01019]** ⌈ If the number of iterations for the key derivation is needed by

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret

keyId Holds the identifier of the key which is used for key

targetKeyId Holds the identifier of the key which is used to store the

E\_NOT\_OK: Request Failed

keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by

E\_BUSY: Request Failed, Crypto Driver Object is Busy

using the Csm\_KeyDeriveKey interface.

*Syntax:* Std\_ReturnType Csm\_KeyDerive(

*Reentrancy:* Reentrant, but not for same keyId

targetCryptoKeyId.

the Crypto Driver, it shall be stored in the key element

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

None

uint32 keyId, uint32 targetKeyId

**8.3.9.5.1 Csm\_KeyDerive [SWS\_Csm\_00956]** ⌈

*Service ID[hex]:* 0x6b

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00103)

function Csm\_KeyDerive.

or their private secrets

**[SWS\_Csm\_00966]** ⌈

8.3.9.6 **Key Exchange Interface**

**8.3.9.6.1 Csm\_KeyExchangeCalcPubVal**

*Service name:* Csm\_KeyExchangeCalcPubVal

*Syntax:* Std\_ReturnType Csm\_KeyExchangeCalcPubVal(

() shall call CryIf\_KeyDerive().

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ( )

⌋ ( )

*Sync/Async:* Synchronous

*Service name:* Csm\_KeyDerive

)

80 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

uint32 keyId,

)

*Reentrancy:* Reentrant, but not for same keyId

Csm\_KeyExchangeCalcPubVal() shall call

CryIf\_KeyExchangeCalcPubVal().

function Csm\_KeyExchangeCalcPubVal.

*Service name:* Csm\_KeyExchangeCalcSecret

*Reentrancy:* Reentrant but not for same keyId

None

**8.3.9.6.2 Csm\_KeyExchangeCalcSecret**

)

**[SWS\_Csm\_00967]** ⌈

*Service ID[hex]:* 0x6d

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Service ID[hex]:* 0x6c

*Parameters (inout):*

*Return value:*

⌋ ( )

*Sync/Async:* Synchronous

⌋ (SRS\_CrytptoStack\_00028)

uint8\* publicValuePtr,

**[SWS\_Csm\_01020]** ⌈ If no errors are detected by Csm, the service

*Syntax:* Std\_ReturnType Csm\_KeyExchangeCalcSecret( uint32 keyId,

*Return value:* Std\_ReturnType E\_OK: Request successful

uint32\* publicValueLengthPtr

*Parameters (in):* keyId Holds the identifier of the key which shall be used for the key exchange protocol.

*Parameters (out):* publicValuePtr Contains the pointer to the data where the public value shall be stored.

state is "invalid"

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

keyId Holds the identifier of the key which shall be used

partnerPublicValueLength Contains the length of the partner's public value in

partnerPublicValuePtr Holds the pointer to the memory location which

for the key exchange protocol.

contains the partner's public value.

small to store the result. *Description:* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

publicValueLengthPtr Holds a pointer to the memory location in which the public

Std\_ReturnType E\_OK: request successfulE\_NOT\_OK: request failed

length of the returned value shall be stored.

value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual

CRYPTO\_E\_KEY\_NOT\_VALID: request failed, the key's

CRYPTO\_E\_SMALL\_BUFFER: the provided buffer is too

81 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

bytes.

E\_BUSY: Request Failed, Crypto Driver Object is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer

E\_NOT\_OK: Request Failed

is too small to store the result

key identified by the keyId and the partner public key. The shared secret key is

Busy

*Description:* Calculates the shared secret key for the key exchange with the key material of the

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

*Parameters (in):* keyId Holds the identifier of the key to be used for the certificate

*Description:* This function shall dispatch the certificate parse function to the CRYIF.

E\_NOT\_OK: Request Failed

parsing.

**[SWS\_Csm\_01037]** ⌈ If no errors are detected by Csm, the service

*Syntax:* Std\_ReturnType Csm\_CertificateVerify( const uint32 keyId,

Csm\_CertificateParse() shall call CryIf\_CertificateParse().

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

stored as a key element in the same key.

**[SWS\_Csm\_01006]** ⌈ If no errors are detected by Csm, the service

*Syntax:* Std\_ReturnType Csm\_CertificateParse( const uint32 keyId

⌋ (SRS\_CrytptoStack\_00028)

8.3.9.7 **Certificate Interface 8.3.9.7.1 Csm\_CertificateParse**

*Service name:* Csm\_CertificateParse

)

*Reentrancy:* Reentrant, but not for same keyId

*Return value:* Std\_ReturnType E\_OK: Request successful

None

**[SWS\_Csm\_01036]** ⌈

*Service ID[hex]:* 0x6e

*Parameters (out):* None

*Parameters (inout):*

⌋ ( )

*Sync/Async:* Synchronous

⌋ (SRS\_CrytptoStack\_00031)

function Csm\_CertificateParse.

*Service name:* Csm\_CertificateVerify

)

**8.3.9.7.2 Csm\_CertificateVerify**

**[SWS\_Csm\_01038]** ⌈

⌋ ( )

Csm\_KeyExchangeCalcSecret() shall call

CryIf\_KeyExchangeCalcSecret().

function Csm\_KeyExchangeCalcSecret.

82 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

const uint32 verifyCryIfKeyId, Crypto\_VerifyResultType\* verifyPtr

keyId Holds the identifier of the key which shall be used to

E\_NOT\_OK: Request Failed

Only certificates stored in the same Crypto Driver can be verified against each other. If the key element CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the verification of the validity period of the certificate indentified by verifyKeyId,

verifyCryIfKeyId Holds the identifier of the key containing the certificate to be

the result of the certificate verification.

validate the certificate.

verified.

*Description:* Verifies the certificate stored in the key referenced by verifyKeyId with the certificate stored in the key referenced by keyId.

*Parameters (out):* verifyPtr Holds a pointer to the memory location which will contain

it shall have the same format as the timestamp in the certificate.

*Service ID[hex]:* 0x74

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋ ( )

*Sync/Async:* Synchronous

None

Note:

function Csm\_CertificateVerify.

<span id="page-82-0"></span>8.3.10 **Job Cancellation Interface**

8.3.10.1 **Csm\_CancelJob**

*Service name:* Csm\_CancelJob

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

*Syntax:* Std\_ReturnType Csm\_CancelJob( uint32 job,

**[SWS\_Csm\_00968]** ⌈

*Service ID[hex]:* 0x6f

*Parameters (out):* None

*Parameters (inout):*

*Reentrancy:* Reentrant but not for the same cryptoKeyId

*Return value:* Std\_ReturnType E\_OK: Request successful

**[SWS\_Csm\_01040]** ⌈ If no errors are detected by Csm, the service

Csm\_CertificateVerify () shall call CryIf\_CertificateVerify().

Crypto\_OperationModeType mode

*Parameters (in):* job Holds the identifier of the job to be canceled

CryIf to try to cancel the job in the Crypto Driver.

*Return value:* Std\_ReturnType E\_OK: request successful

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

83 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* Removes the job in the Csm Queue and calls the job's callback with the result

mode Not used, just for interface compatibility provided.

E\_NOT\_OK: request failed

CRYPTO\_E\_JOB\_CANCELED. It also passes the cancellation command to the

⌋ ()

⌋ ( )

⌋ ( )

CryIf\_CancelJob().

CRYPTO\_E\_JOB\_CANCELED.

<span id="page-83-0"></span>8.3.11 **Callback Notifications**

**[SWS\_Csm\_00970]** ⌈

*Service ID[hex]:* 0x70

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

function Csm\_KeyExchangeCalcPubVal.

8.3.11.1 **Csm\_CallbackNotification**

*Service name:* Csm\_CallbackNotification

)

None

layer (CRYIF).

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360)

*Syntax:* void Csm\_CallbackNotification(

Crypto\_JobType\* job, Csm\_ResultType result

*Parameters (in):* job Holds a pointer to the job, which has finished.

jobPrimitiveInputOutput.mode and the corresponding

**[SWS\_Csm\_01021]** ⌈ If no errors are detected by Csm, the service

Csm\_CancelJob() shall remove the job from the job queue and shall call

**[SWS\_Csm\_01030]** ⌈ If a job is removed from the job queue, the service Csm\_CancelJob()shall call the callback of the job with the return value

Regarding error detection, the requirement **SWS\_Csm\_00489** is applicable to the

84 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

result Contains the result of the cryptographic operation.

*Description:* Notifies the CSM that a job has finished. This function is used by the underlying

**[SWS\_Csm\_01053]** ⌈ If the CRYPTO\_OPERATIONMODE\_UPDATE bit is set in job->

CsmJobPrimitiveCallbackUpdateNotification (**ECUC\_Csm\_00124**) is true,

the Csm\_CallbackNotification shall call the configured callback function.

**[SWS\_Csm\_01044]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode, the Csm\_CallbackNotification shall

call the configured callback function.

)

None

**Tags:**

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360)

)

None

**Tags:**

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360)

**[SWS\_Csm\_00455]** ⌈

*Service ID[hex]:* 0x79

*Parameters (out):* None *Return value:* None

**[SWS\_Csm\_00457]** ⌈

*Service ID[hex]:* 0x75

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

8.3.11.2 **Csm\_<Service>CallbackNotification**

*Service name:* Csm\_<Service>CallbackNotification (obsolete) *Syntax:* void Csm\_<Service>CallbackNotification( Std\_ReturnType Result

in the configuration of the

8.3.11.3 **Csm\_<Service>ServiceFinishNotification**

*Description:* This function is deprecated and does nothing.

atp.Status=obsolete

*Service name:* Csm\_<Service>ServiceFinishNotification (obsolete)

*Syntax:* void Csm\_<Service>ServiceFinishNotification(

atp.Status=obsolete

void

*Parameters (in):* Result Contains the result of the cryptographic operation

*Description:* This function is deprecated. This function shall call the callback function as given

service <Service> with the argument given by "Result".

⌋()

85 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-85-0"></span>8.3.12 **Scheduled functions**

**[SWS\_Csm\_00479]** ⌈

*Service ID[hex]:* 0x01

listed. ⌋()

⌋()

<span id="page-85-3"></span>⌋()

**8.4 Expected Interfaces**

development error notification.

8.5 **Mandatory Interfaces**

8.6 **Optional Interfaces**

**8.7 Service Interface**

<span id="page-85-4"></span>*API function Description*

<span id="page-85-5"></span>*API function Description*

report errors to the DEM.

8.3.12.1 **Csm\_MainFunction**

*Service name:* Csm\_MainFunction

)

*Syntax:* void Csm\_MainFunction( void

<span id="page-85-1"></span>⌋ (SRS\_BSW\_00373, SRS\_BSW\_00432)

<span id="page-85-2"></span>8.4.1 **Interfaces to Standard Software Modules**

86 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

corresponding AUTOSAR service in terms of the SWC template. The interfaces

This chapter is an addition to the specification of the Csm module. Whereas the other

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

*Description:* API to be called cyclically to process the requested jobs. The Csm\_MainFunction shall check the queues for jobs to pass to the underlying CRYIF.

**[SWS\_Csm\_00484]** ⌈In this section, all interfaces required from other modules are

**[SWS\_Csm\_00485]** ⌈The CSM module shall use an AUTOSAR Det module for

**[SWS\_Csm\_00486]** ⌈The CSM module shall use an AUTOSAR Dem module to

described here will be visible on the VFB and are used to generate the RTE between

<span id="page-86-0"></span>application software and the Csm module.

8.7.1.1 **CsmKeyManagement\_{Config}**

Name CsmKeyManagement\_{Key}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Comment Interface to execute the key management functions.

Variation ({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE)

3 CSM\_E\_SMALL\_BUFFER

6 CSM\_E\_KEY\_READ\_FAIL

7 CSM\_E\_KEY\_WRITE\_FAIL

8 CSM\_E\_KEY\_NOT\_AVAILABLE

10 CSM\_E\_KEY\_SIZE\_MISMATCH

Comments This function shall dispatch the certificate parse function to the CRYIF.

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

stored in the key referenced by keyId.

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

8.7.1 **Client-Server-Interfaces**

**[SWS\_Csm\_01905]** ⌈

IsService true

Possible Errors

Operations

CertificateParse

Variation --

CertificateVerify

Note:

Comments

Possible Errors

87 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Verifies the certificate stored in the key referenced by verifyKeyId with the certificate

Only certificates stored in the same Crypto Driver can be verified against each other. If the key element CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the

containing the certificate to be verified

Holds the identifier of the key whose key element shall be the destination

Comment Holds the identifier of the key

Comment Contains the result of the certificate

verification

Type Crypto\_VerifyResultType

verification of the validity period of the certificate indentified by verifyKeyId, it shall have

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

the same format as the timestamp in the certificate

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Comments This function shall copy all key elements from the source key to a target key.

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Comment

Type uint32

Variation --

Direction IN

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

element.

E\_NOT\_OK --

Variation --

verifyKeyId

verifyPtr

Parameters

Possible Errors

KeyCopy

Possible Errors

Variation --

Parameters targetKeyId

88 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The service request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key

Comment Holds the identifier of the key which is used to store the derived key.

> Holds the identifier of the key element which shall be the source for the copy

Holds the identifier of the key whose key element shall be the destination

Holds the identifier of the key element which shall be the destination for the

element.

element with the id 1 of the key identified by targetCryptoKeyId.

E\_OK Operation successful

Comments This function shall copy a key elements from one key to a target key

E\_NOT\_OK --

Derives a new key by using the key elements in the given key. The given key contains the key elements for the password and salt. The derived key is stored in the key

Type uint32

Variation --

Direction IN

Comment

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Comment

operation.

element.

copy operation.

CSM\_E\_KEY\_SIZE\_MISMATCH

KeyDerive

Comments

Possible Errors

KeyElementCopy

Variation --

keyElementId

targetKeyId

Parameters

Variation --

Parameters targetKeyId

89 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

targetKeyElementId Comment

The service request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key

Comment Holds the identifier of the key element

Comment Holds the data to the key element bytes

Comment Contains the number of key element

to be read.

to be written.

bytes.

Type Csm\_KeyDataType\_{Crypto}

Type uint32

Variation --

Direction IN

Variation tbd

Direction OUT

Type uint32

Variation --

Direction OUT

Type uint32

Variation --

Direction IN

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

element.

Comments Retrieves the key element bytes from a specific key element of the key and stores the

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

CSM\_E\_KEY\_SIZE\_MISMATCH

key element in the provided buffer.

keyElementId

keyPtr

keyLength

Possible Errors

KeyElementGet

Variation --

Parameters

90 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Holds the identifier of the key element

Comment Holds the data to the key element bytes

Comment Contains the number of key element

to be processed.

Type Csm\_KeyDataType\_{Crypto}

bytes.

to be written.

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not available.

Type uint32

Variation --

Direction IN

Variation tbd

Direction IN

Type uint32

Variation --

Direction IN

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not

E\_NOT\_OK --

Comments Sets the given key element bytes to the key.

keyElementId

keyPtr

keyLength

91 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Possible Errors

KeyElementSet

Variation --

Parameters

Possible Errors

The service request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key

> Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the

publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

buffer in bytes provided by

Type Csm\_PublicValueDataType\_{Crypto}

Comment Contains the pointer to the data where the public value shall be stored.

> Holds the pointer to the memory location containing the partner's public

available.

element.

Comment

Variation --

Direction OUT

Type uint32

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

key element in the same key.

Parameters partnerPublicValuePtr Comment

Direction OUT

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a

value

Comments Calculates the public value of the current user for the key exchange and stores the

CSM\_E\_KEY\_SIZE\_MISMATCH

public key in the provided buffer

publicValuePtr

publicValueLengthPtr

KeyExchangeCalcPubVal

Variation --

Parameters

Possible Errors

Comments

Variation --

KeyExchangeCalcSecret

92 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Type Csm\_PublicValueDataType\_{Crypto}

Comment Contains the number of bytes of the partner pulic value

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

Comments Generates new key material and store it in the key identified by keyId.

E\_OK Operation successful

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

CSM\_E\_BUSY failed, service is still busy

CSM\_E\_BUSY failed, service is still busy

partnerPublicValueLength

E\_NOT\_OK --

E\_NOT\_OK --

Comments Sets the given key element bytes to the key.

Comments Feeds a key element with a random seed.

E\_NOT\_OK --

Possible Errors

KeyGenerate

Variation --

Possible Errors

KeySetValid

Variation --

Possible Errors

RandomSeed

Variation --

Parameters seedPtr

93 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Holds the data which shall be used for the random seed initialization.

Type Csm\_SeedDataType\_{Crypto}

Comment Contains the length of the seed in

bytes.

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig.SHORT-NAME)}

E\_NOT\_OK --

Comment Interface to execute the hash calculation.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

seedLength

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00946]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Hash

Variation --

Comments Cancels the job.

8.7.1.2 **CsmHash\_{Config}**

Name CsmHash\_{Primitive}

94 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmHash/CsmHashConfig.SHORT-NAME)}

CsmHash/CsmHashConfig.SHORT-NAME)}

Comment Contains the data to be hashed.

Type Csm\_HashDataType\_{Crypto}

Comment Contains the data of the hash.

Type Csm\_HashResultType\_{Crypto}

Variation Crypto = {ecuc(Csm/CsmPrimitives/

Comment Contains the length in bytes of the hash.

hashed.

Direction IN

Type uint32

Variation --

Direction IN

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Variation Crypto = {ecuc(Csm/CsmPrimitives/

Comment Contains the length in bytes of the data to be

Comments Streaming approach of the hash calculation.

dataBuffer

dataLength

resultBuffer

resultLength

⌋ (SRS\_CryptoStack\_00090)

Name CsmHash (obsolete)

**Tags:**

atp.Status=obsolete

8.7.1.3 **CsmHash**

Comment

**[SWS\_Csm\_00775]** ⌈

Variation --

Parameters

Possible Errors

95 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This function is deprecated. Interface to execute the hash calculation.

IsService true

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

This operation is deprecated. Finishes the hash service and stores the hash.

Variation --

Direction OUT

Type uint32

Direction INOUT

Type boolean

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Variation --

Comment Contains the data of the hash.

Comment Contains the length in bytes of the hash.

Comment Indicates if the truncation of the hash is

allowed or not.

Type HashResultBuffer

Variation --

HashFinish (obsolete)

Variation --

**Tags:**

resultBuffer

resultLength

TruncationIsAllowed

E\_NOT\_OK --

atp.Status=obsolete

Possible Errors

Operations

Comments

Parameters

Possible Errors

HashStart (obsolete)

96 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This operation is deprecated. Interface to execute the hash calculation.

This operation is deprecated. Feeds the hash service with the input data.

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Comment Contains the data to be hashed.

Comment Contains the length in bytes of the data to

Type HashDataBuffer

be hashed.

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Comments

Possible Errors

Comments

Parameters

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_09000]** ⌈

IsService true

Variation --

Variation --

HashUpdate (obsolete)

**Tags:**

**Tags:**

dataBuffer

dataLength

8.7.1.4 **CsmMacGenerate\_{Config}**

Name CsmMacGenerate\_{Primitive}

SHORT-NAME)}

Comment Interface to execute the MAC generation.

atp.Status=obsolete

atp.Status=obsolete

E\_NOT\_OK --

97 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig.

Comment Contains the length in bytes of the data from which a MAC shall be generated of.

Crypto = {ecuc(Csm/CsmPrimitives/

Comment Contains the length in bytes of the data from which a MAC shall be generated of.

CsmMacGenerate/CsmMacGenerateConfig.

Type Csm\_MacGenerateDataType\_{Crypto}

SHORT-NAME)}

Comment Contains the data of the MAC.

SHORT-NAME)}

Type Csm\_MacGenerateResultType\_{Crypto}

Crypto = {ecuc(Csm/CsmPrimitives/

CsmMacGenerate/CsmMacGenerateConfig.

98 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Direction OUT

Variation

Possible Errors

Operations

CancelJob

Possible Errors

MacGenerate

Variation --

dataBuffer

dataLength

resultBuffer

Parameters

Variation --

Comments Cancels the job.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

location pointed to by the MAC pointer.

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

Comments Uses the given data to perform a MAC generation and stores the MAC in the memory

Variation

Direction IN

Type uint32

Variation --

Direction IN

Comment Contains the length in bytes of the MAC.

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Interface to execute the MAC generation.

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Name CsmMacGenerate (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

This operation is deprecated. Finishes the MAC generation service and stores the

Comment Contains the data of the MAC.

Type MacGenerateResultBuffer

99 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation --

Direction OUT

resultLength

⌋ (SRS\_CryptoStack\_00090)

8.7.1.5 **CsmMacGenerate**

IsService true

Variation --

MacGenerateFinish (obsolete)

MAC. **Tags:**

atp.Status=obsolete

**[SWS\_Csm\_00776]** ⌈

Possible Errors

Comment

Possible Errors

Operations

Comments

Variation --

Parameters resultBuffer

Comment Contains the length in bytes of the MAC.

Comment Indicates if the truncation of the mac shall be

truncated or not.

Type uint32

Direction INOUT

Type boolean

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Comment Identifier of the key.

Type Csm\_SymKeyType

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

This operationis deprecated. Sets the key for MAC generation.

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Variation --

100 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Parameters dataBuffer Comment Contains the data from which a MAC shall

This operation is deprecated. Feeds the MAC generate service with the input data.

be generated of.

resultLength

TruncationIsAllowed

E\_NOT\_OK --

Possible Errors

Comments

Variation --

Parameters key

MacGenerateUpdate (obsolete)

**Tags:**

atp.Status=obsolete

Possible Errors

Comments

Variation --

MacGenerateStart (obsolete)

**Tags:**

atp.Status=obsolete

Comment Contains the length in bytes of the data from which a MAC shall be generated of.

Type MacGenerateDataBuffer

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig.SHORT-

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Comment Interface to execute the MAC verification.

dataLength

8.7.1.6 **CsmMacVerify\_{Config}**

Name CsmMacVerify\_{Primitive}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00936]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Variation --

Comments Cancels the job.

101 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the length in bytes of the data from which a MAC shall be generated of.

Crypto = {ecuc(Csm/CsmPrimitives/

Comment Contains the length in bytes of the data for whichs MAC shall be verified.

Comment Contains the MAC to be verified.

NAME)}

verified.

Comment Contains the data of the MAC.

Type Crypto\_VerifyResultType

Type Csm\_MacVerifyCompareType\_{Crypto}

Crypto = {ecuc(Csm/CsmPrimitives/

Comment Contains the length in BITS of the MAC to be

CsmMacVerify/CsmMacVerifyConfig.SHORT-

CsmMacVerify/CsmMacVerifyConfig.SHORT-

Type Csm\_MacVerifyDataType\_{Crypto}

NAME)}

MacVerify

Variation --

dataBuffer

dataLength

compareBuffer

compareLength

resultBuffer

Parameters

Possible Errors

102 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Comments Uses the given data to perform a MAC generation and stores the MAC in the memory

Variation

Direction IN

Type uint32

Variation --

Direction IN

Variation

Direction IN

Type uint32

Variation --

Direction IN

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Direction OUT

location pointed to by the MAC pointer.

This function is deprecated. Interface to execute the MAC verification.

This operation is deprecated. Finishes the MAC verification and stores the

Comment Contains the MAC to be verified.

Comment Contains the length in BITS of the MAC to be verified.

Comment Contains the result of the MAC verification.

Type MacVerifyCompareBuffer

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

⌋ (SRS\_CryptoStack\_00090)

Name CsmMacVerify (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

verification result.

atp.Status=obsolete

**Tags:**

MacBuffer

MacLength

resultBuffer

Possible E\_OK Operation successful

1 E\_NOT\_OK

2 CSM\_E\_BUSY

8.7.1.7 **CsmMacVerify**

**[SWS\_Csm\_00777]** ⌈

IsService true

MacVerifyFinish (obsolete)

Variation --

Possible Errors

Operations

Comments

Parameters

Variation --

Comment

103 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Type Csm\_VerifyResultType

Errors E\_NOT\_OK --

**Tags:**

atp.Status=obsolete

E\_NOT\_OK --

atp.Status=obsolete

MacVerifyStart (obsolete)

Comments

Possible Errors

Comments

Parameters

Possible Errors

Variation --

Variation --

Parameters key

MacVerifyUpdate (obsolete)

**Tags:**

dataBuffer

dataLength

E\_NOT\_OK --

CSM\_E\_BUSY failed, service is still busy

This operation is deprecated. Sets the key for MAC verification.

Comment Identifier of the key.

Type Csm\_SymKeyType

This operation is deprecated. Feeds the MAC verification service with the input data.

Comment Contains the data for whichs MAC shall be verified.

Comment Contains the length in bytes of the data for whichs MAC

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

104 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Type MacVerifyDataBuffer

shall be verified.

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00947]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Encrypt

Variation --

Variation --

Parameters

Comments Cancels the job.

8.7.1.8 **CsmEncrypt\_{Config}**

Name CsmEncrypt\_{Primitive}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

result pointer.

dataBuffer

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

Comment Interface to execute the encryption.

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig.SHORT-

105 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Direction IN

Variation

Comments Encrypts the given data and store the ciphertext in the memory location pointed by the

Comment Contains the data to be encrypted.

Type Csm\_EncryptDataType\_{Crypto}

NAME)}

dataLength Comment Contains the length in bytes of the data to be encrypted.

Crypto ={ecuc(Csm/CsmPrimitives/ CsmEncrypt/CsmEncryptConfig.SHORT-

Type uint32

Variation --

Direction IN

Variation

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Comment Contains the data of the cipher.

NAME)}

Type Csm\_EncryptResultType\_{Crypto}

Crypto = {ecuc(Csm/CsmPrimitives/ CsmEncrypt/CsmEncryptConfig.SHORT-

Comment Contains the length in bytes of the cipher.

result

resultLength

⌋ (SRS\_CryptoStack\_00906)

**[SWS\_Csm\_01906]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Comments Cancels the job.

8.7.1.9 **CsmDecrypt\_{Config}**

Name CsmDecrypt\_{Primitive}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

Comment Interface to execute the decryption.

Possible Errors

106 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig.SHORT-

Comment Contains the data to be decrypted.

Type Csm\_DecryptDataType\_{Crypto}

NAME)}

decrypted.

NAME)}

plaintext.

Crypto = {ecuc(Csm/CsmPrimitives/ CsmDecrypt/CsmDecryptConfig.SHORT-

Comment Contains the length in bytes of the data to be

Comment Contains the data of the decrypted plaintext.

Crypto = {ecuc(Csm/CsmPrimitives/ CsmDecrypt/CsmDecryptConfig.SHORT-

Comment Contains the length in bytes of the decrypted

Type Csm\_DecryptResultType\_{Crypto}

Variation --

Variation --

Parameters

Possible Errors

E\_OK Operation successful

Variation

Direction IN

Type uint32

Variation --

Direction IN

Variation

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

E\_NOT\_OK --

Comments Streaming approach of the decryption.

dataBuffer

dataLength

resultBuffer

resultLength

Possible Errors

Decrypt

107 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00780]** ⌈

IsService true

SymBlockEncryptFinish (obsolete)

**Tags:**

SymBlockEncryptStart (obsolete)

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

E\_NOT\_OK --

Variation --

Comment

Possible Errors

Operations

Comments

Possible Errors

Comments

Variation --

Parameters key

Variation --

8.7.1.10 **CsmSymBlockEncrypt**

Name CsmSymBlockEncrypt (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Interface to execute the symmetric block encryption.

This operation is deprecated. Finish the symmetrical block encrypt service.

This operation is deprecated. Sets the key for symmetrical block encryption.

Comment Identifier of the key.

Type Csm\_SymKeyType

108 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation --

Direction IN

This operation is deprecated. Feeds the symmetrical block encrypt service with the input data and stores the ciphertext.

Comment Contains the length in bytes of the data to be

Possible Errors

Comments

Parameters

Possible Errors

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

This operation is deprecated. Feeds the symmetrical block encrypt service with the

Type SymBlockEncryptDataBuffer

encrypted.

Comment Contains the data of the cipher.

Type SymBlockEncryptResultBuffer

Comment Contains the data of the cipher.

Comment

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

input data and stores the ciphertext.

SymBlockEncryptUpdate (obsolete)

**Tags:**

atp.Status=obsolete

plainTextBuffer

plainTextLength

cipherTextBuffer

cipherTextLength

E\_NOT\_OK --

109 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00781]** ⌈

IsService true

SymBlockDecryptFinish (obsolete)

**Tags:**

SymBlockDecryptStart (obsolete)

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

E\_NOT\_OK --

Variation --

Comment

Possible Errors

Operations

Comments

Possible Errors

Comments

Variation --

Parameters key

Variation --

8.7.1.11 **CsmSymBlockDecrypt**

Name CsmSymBlockDecrypt (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Interface to execute the symmetric block decryption.

This operation is deprecated. Finishes the symmetrical block decrypt service.

This operation is deprecated. Sets the key for symmetrical block decryption.

Comment Identifier of the key.

Type Csm\_SymKeyType

110 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation --

Direction IN

Possible Errors

Comments

Parameters

Possible Errors

Variation --

E\_OK Operation successful

input data and store the decrypted plaintext.

CSM\_E\_BUSY failed, service is still busy

This operation is deprecated. Feeds the symmetrical block decrypt service with the

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Comment Contains the data to be decrypted.

Comment Contains the length in bytes of the data to

Comment Contains the data of the encrypted

Comment Contains the length in bytes of the data of the encrypted plaintext.

Type SymBlockDecryptResultBuffer

Type SymBlockDecryptDataBuffer

be encrypted.

plaintext.

E\_NOT\_OK --

SymBlockDecryptUpdate (obsolete)

**Tags:**

atp.Status=obsolete

cipherTextBuffer

cipherTextLength

plainTextBuffer

plainTextLength

111 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00782]** ⌈

Comment

Possible Errors

Operations

Comments

Parameters

Possible Errors

Variation --

8.7.1.12 **CsmSymEncrypt**

IsService true

Variation --

SymEncryptFinish (obsolete)

**Tags:**

atp.Status=obsolete

cipherTextBuffer

cipherTextLength

Name CsmSymEncrypt (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

This operation is deprecated. Finish the symmetrical encrypt service.

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

Comment Contains the data of the cipher.

Comment Contains the length in bytes of the data of

Type SymEncryptResultBuffer

the cipher.

Interface to execute the symmetric encryption.

112 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

113 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation --

Direction IN

plainTextLength Comment Contains the length in bytes of the data to

This operation is deprecated. Sets the key for symmetrical encryption.

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

This operation is deprecated. Feeds the symmetrical encrypt service with the input

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

data and stores the ciphertext.

atp.Status=obsolete

plainTextBuffer

Comment Identifier of the key.

Type Csm\_SymKeyType

Comment Contains the data of the initiation vector.

Comment Contains the length in bytes of the data of

the initiation vector.

Comment Contains the data to be encrypted.

Type SymEncryptDataBuffer

Type SymEncryptInitVectorBuffer

SymEncryptStart (obsolete)

**Tags:**

key

InitVectorBuffer

InitVectorLength

atp.Status=obsolete

Comments

Parameters

Possible Errors

Comments

Parameters

Variation --

SymEncryptUpdate (obsolete)

**Tags:**

Variation --

be encrypted.

Comment Contains the data of the cipher.

Comment Contains the length in bytes of the cipher.

Type SymEncryptResultBuffer

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Interface to execute the symmetric decryption.

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

cipherTextBuffer

cipherTextLength

E\_NOT\_OK --

Name CsmSymDecrypt (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

Possible Errors

Comment

Possible Errors

Operations

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00783]** ⌈

8.7.1.13 **CsmSymDecrypt**

IsService true

Variation --

114 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the data of the encrypted

Comment Contains the length in bytes of the data of the encrypted plaintext.

plaintext.

Type SymDecryptResultBuffer

This operation is deprecated. Finishes the symmetrical decrypt service.

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Comment Identifier of the key.

Type Csm\_SymKeyType

Comment Contains the data of the initiation vector.

Type SymDecryptInitVectorBuffer

This operation is deprecated. Sets the key for symmetrical decryption.

Variation --

Direction IN

Variation --

Direction IN

InitVectorLength Comment Contains the length in bytes of the data of

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

SymDecryptFinish (obsolete)

**Tags:**

atp.Status=obsolete

plainTextBuffer

plainTextLength

Comments

Parameters

Possible Errors

Comments

Parameters

Variation --

SymDecryptStart (obsolete)

**Tags:**

key

InitVectorBuffer

atp.Status=obsolete

Variation --

115 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

the initiation vector.

Comment Contains the data to be decrypted

Comment Contains the length in bytes of the data to

Comment Contains the data of the encrypted

Comment Contains the length in bytes of the data of the encrypted plaintext.

Type SymDecryptDataBuffer

be encrypted.

plaintext.

Type SymDecryptResultBuffer

Type uint32

Variation --

Direction IN

This operation is deprecated. Feeds the symmetrical decrypt service with the input

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

data and store the decrypted plaintext.

Possible Errors

Comments

Parameters

Variation --

SymDecryptUpdate (obsolete)

**Tags:**

atp.Status=obsolete

cipherTextBuffer

cipherTextLength

plainTextBuffer

plainTextLength

Possible E\_OK Operation successful

116 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Errors E\_NOT\_OK --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00784]** ⌈

IsService true

AsymEncryptFinish (obsolete)

**Tags:**

atp.Status=obsolete

cipherTextBuffer

cipherTextLength

Possible E\_OK Operation successful

Comment

Possible Errors

Operations

Comments

Parameters

Variation --

8.7.1.14 **CsmAsymEncrypt**

Name CsmAsymEncrypt (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Variation {ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

3 CSM\_E\_SMALL\_BUFFER

CSM\_E\_BUSY failed, service is still busy

Interface to execute the asymmetric encryption.

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

117 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This operation is deprecated. Finish the asymmetrical encrypt service.

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

Comment Contains the data of the cipher.

Comment Contains the length in bytes of the data of

Type AsymEncryptResultBuffer

the cipher.

Errors E\_NOT\_OK --

AsymEncryptStart (obsolete)

**Tags:**

atp.Status=obsolete

Comments

Variation --

Parameters key

AsymEncryptUpdate (obsolete)

**Tags:**

Possible Errors

Comments

Parameters

Variation --

CSM\_E\_BUSY failed, service is still busy

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

data and stores the ciphertext.

atp.Status=obsolete

plainTextBuffer

plainTextLength

cipherTextBuffer

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Comment Identifier of the key.

Type Csm\_AsymPublicKeyType

Comment Contains the data to be encrypted.

Comment Contains the length in bytes of the data to

Type AsymEncryptDataBuffer

be encrypted.

Comment Contains the data of the cipher.

Type AsymEncryptResultBuffer

This operation is deprecated. Sets the key for asymmetrical encryption.

Variation --

Direction IN

This operation is deprecated. Feeds the asymmetrical encrypt service with the input

Variation --

Direction IN

Type uint32

Variation --

Direction IN

118 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the length in bytes of the data of

the cipher.

Variation --

cipherTextLength

Possible Errors

Comment

Possible Errors

Operations

Comments

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00785]** ⌈

IsService true

AsymDecryptFinish (obsolete)

**Tags:**

atp.Status=obsolete

8.7.1.15 **CsmAsymDecrypt**

Name CsmAsymDecrypt (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Variation {ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

3 CSM\_E\_SMALL\_BUFFER

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Interface to execute the asymmetric decryption.

E\_NOT\_OK --

119 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

plaintext.

Parameters plainTextBuffer Comment Contains the data of the encrypted

This operation is deprecated. Finishes the symmetrical decrypt service.

Comment Contains the length in bytes of the data of the encrypted plaintext.

Type AsymDecryptResultBuffer

Variation --

plainTextLength

Possible Errors

Comments

Variation --

Parameters key

AsymDecryptUpdate (obsolete)

Parameters cipherTextBuffer

**Tags:**

atp.Status=obsolete

Possible Errors

Comments

Variation --

AsymDecryptStart (obsolete)

**Tags:**

atp.Status=obsolete

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

This operation is deprecated. Sets the key for asymmetrical decryption.

Comment --

Variation --

Direction IN

This operation is deprecated. Feeds the symmetrical decrypt service with the input

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

data and store the decrypted plaintext.

Type Csm\_AsymPrivateKeyType

Comment Contains the data to be decrypted.

Type AsymDecryptDataBuffer

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

120 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the length in bytes of the data to

Comment Contains the data of the encrypted

Comment Contains the length in bytes of the data of the encrypted plaintext.

be encrypted.

plaintext.

Type AsymDecryptResultBuffer

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

cipherTextLength

plainTextBuffer

plainTextLength

8.7.1.16 **CsmAEADEncrypt\_{Config}**

Name CsmAEADEncrypt\_{Primitive}

SHORT-NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Comment Interface to execute the AEAD encryption.

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_01910]** ⌈

IsService true

Possible Errors

121 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

Contains the plaintext to be encrypted with

CsmAEADEncrypt/CsmAEADEncryptConfig.

This element Contains the length in bytes of the

Contains the data of the header (that is not part

Type Csm\_AEADEncryptPlaintextType\_{Crypto}

Crypto = {ecuc(Csm/CsmPrimitives/

plaintext to be encrypted with AEAD.

of the encryption but authentication).

Type Csm\_AEADEncryptAssociatedDataType\_{Crypt

Crypto = {ecuc(Csm/CsmPrimitives/

CsmAEADEncrypt/CsmAEADEncryptConfig.

Contains the length in bytes of the data of the

Contains the data of the AEAD cipher.

Type Csm\_AEADEncryptCiphertextType\_{Crypto}

SHORT-NAME)}

Crypto = {ecuc(Csm/CsmPrimitives/

CsmAEADEncrypt/CsmAEADEncryptConfig.

3 CSM\_E\_SMALL\_BUFFER

Commen

Variation

Commen

t

t

Direction IN

Type uint32

Variation --

Direction IN

o}

SHORT-NAME)}

header.

Commen

Variation

Commen

t

t

Direction IN

Type uint32

Variation --

Direction IN

Commen

Variation

AEAD.

SHORT-NAME)}

t

Comments Streaming approach of the AEAD encryption.

plaintextBuffer

plaintextLength

associatedDataBuffer

associatedDataLength

ciphertextBuffer

Operations

AEADEncrypt

Variation --

Parameter

s

122 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Contains the length in bytes of the data of the

Direction OUT

Type uint32

Direction INOUT

Variation --

Commen

Variation

Commen

t

E\_OK Operation successful

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

E\_NOT\_OK --

8.7.1.17 **CsmAEADDecrypt\_{Config}**

CSM\_E\_SMALL\_BUFFE

Direction OUT

Type uint32

Direction INOUT

Variation --

MAC.

AEAD cipher.

Contains the data of the MAC.

Crypto = {ecuc(Csm/CsmPrimitives/

CsmAEADEncrypt/CsmAEADEncryptConfig.

Contains the length in bytes of the data of the

Type Csm\_AEADEncryptMacType\_{Crypto}

the provided buffer is too small to store the result

SHORT-NAME)}

Commen

t

t

ciphertextLengthPtr

macBuffer

macLength

R

Comments Cancels the job.

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01915]** ⌈

Possible Errors

CancelJob

Possible Errors

Variation --

123 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Contains the ciphertext to be decrypted with

CsmAEADDecrypt/CsmAEADDecryptConfig.

Contains the length in bytes of the ciphertext to

Contains the data of the header (that is not part

CsmAEADDecrypt/CsmAEADDecryptConfig.

Contains the length in bytes of the data of the

of the encryption but authentication) .

Type Csm\_AEADDecryptAssociatedDataType\_{Crypt

Crypto = {ecuc(Csm/CsmPrimitives/

Type Csm\_AEADDecryptCiphertextType\_{Crypto}

Crypto = {ecuc(Csm/CsmPrimitives/

Name CsmAEADDecrypt\_{Primitive}

SHORT-NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Comments Streaming approach of the AEAD decryption.

ciphertextBuffer

ciphertextLength

associatedDataBuffer

associatedDataLength Commen

3 CSM\_E\_SMALL\_BUFFER

IsService true

Possible Errors

Operations

AEADDecrypt

Variation --

Parameter

s

Comment Interface to execute the AEAD decryption.

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

Commen

Variation

Commen

t

t

t

Direction IN

Type uint32

Variation --

Direction IN

o}

SHORT-NAME)}

header.

Commen

Variation

Direction IN

AEAD.

SHORT-NAME)}

be decrypted with AEAD.

t

124 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Contains the data of the MAC.

Crypto = {ecuc(Csm/CsmPrimitives/

CsmAEADDecrypt/CsmAEADDecryptConfig.

Contains the length in BITS of the data of the

Contains the data of the decrypted AEAD

CsmAEADDecrypt/CsmAEADDecryptConfig.

Contains the length in bytes of the data of the

Type Csm\_AEADDecryptPlaintextType\_{Crypto}

decrypted AEAD plaintext.

Crypto = {ecuc(Csm/CsmPrimitives/

Type Csm\_AEADDecryptMacType\_{Crypto}

SHORT-NAME)}

MAC.

plaintext.

SHORT-NAME)}

Type uint32

Variation --

Direction IN

Commen

Variation

Commen

t

t

Direction IN

Type uint32

Variation --

Direction IN

Commen

Variation

Commen

t

t

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Direction OUT

Type uint32

Direction INOUT

--

Type Crypto\_VerifyResultType

Variation --

Variation --

Direction OUT

Commen

t

macBuffer

macLength

plaintextBuffer

plaintextLength

verifyPtr

Possible Errors

125 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

the provided buffer is too small to store the result

CSM\_E\_SMALL\_BUFFE

E\_NOT\_OK --

8.7.1.18 **CsmSignatureGenerate\_{Config}**

Name CsmSignatureGenerate\_{Primitive}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

Comments Streaming approach of the signature generation.

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/ CsmSignatureGenerateConfig.SHORT-NAME)}

E\_OK Operation successful

R

Comments Cancels the job.

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00903]** ⌈

Comment --

Possible Errors

Operations

CancelJob

Possible Errors

Variation --

SignatureGenerate

Variation --

Comments Cancels the job.

IsService true

CancelJob

Possible Errors

Variation --

126 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the length in bytes of the data from which the signature shall be generated.

Type Csm\_SignatureGenerateDataType\_{Crypto}

Comment Contains the length in bytes of the data from which the signature shall be generated.

Type Csm\_SignatureGenerateResultType\_{Crypto}

Comment Contains the length in bytes of the signature.

CsmSignatureGenerate/

Crypto = {ecuc(Csm/CsmPrimitives/

CsmSignatureGenerateConfig.SHORT-

CsmSignatureGenerate/

NAME)}

Comment Contains the signature.

NAME)}

Crypto = {ecuc(Csm/CsmPrimitives/

CsmSignatureGenerateConfig.SHORT-

Variation

Direction IN

Type uint32

Variation --

Direction IN

Variation

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Name CsmSignatureGenerate (obsolete)

**Tags:**

atp.Status=obsolete

127 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Interface to execute the signature generation.

Parameters

Possible Errors

Comment

dataBuffer

dataLength

resultBuffer

resultLength

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00786]** ⌈

8.7.1.19 **CsmSignatureGenerate**

IsService true

SignatureGenerateFinish (obsolete)

signature. **Tags:**

resultBuffer

resultLength

SignatureGenerateStart (obsolete)

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

This operation is deprecated. Finishes the signature generation service and stores the

Comment Contains the signature.

Variation --

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Variation --

E\_OK Operation successful

Parameters key Comment Identifier of the key.

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Type SignatureGenerateResultBuffer

Comment Contains the length in bytes of the signature.

Variation --

Possible Errors

Operations

Comments

Parameters

Possible Errors

Comments

Variation --

Variation --

128 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This operation is deprecated. Sets the key for signature generation.

Type Csm\_AsymPrivateKeyType

Variation --

Direction IN

This operation is deprecated. Feeds the signature generate service with the input

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

8.7.1.20 **CsmSignatureVerify\_{Config}**

Comment Interface to execute the signature verification.

Name CsmSignatureVerify\_{Primitive}

Comment Contains the data from which a signature shall be generated of.

Comment Contains the length in bytes of the data from which a signaure shall be generated of.

Type SignatureGenerateDataBuffer

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

SignatureGenerateUpdate (obsolete)

data. **Tags:**

dataBuffer

dataLength

atp.Status=obsolete

Possible Errors

Comments

Parameters

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00943]** ⌈

IsService true

Variation --

129 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the data for whichs signature shall be verified.

Variation Crypto = {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/ CsmSignatureVerifyConfig.SHORT-NAME)}

Comment Contains the length in bytes of the data for whichs

Type Csm\_SignatureVerifyDataType\_{Crypto}

signature shall be verified.

Comment Contains the signature to be verified.

Type Csm\_SignatureVerifyCompareType\_{Crypto}

Variation Crypto = {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/ CsmSignatureVerifyConfig.SHORT-NAME)}

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/ CsmSignatureVerifyConfig.SHORT-NAME)}

0 E\_OK

E\_NOT\_OK --

dataBuffer

dataLength

compareBuffer

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

E\_OK Operation successful

Comments Streaming approach of the signature verification.

Direction IN

Type uint32

Variation --

Direction IN

Direction IN

Possible Errors

Operations

CancelJob

Possible Errors

Variation --

SignatureVerify

Variation --

Parameters

Comments Cancels the job.

130 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

compareLength Comment Contains the length in bytes of the signature to be

verified.

Type Crypto\_VerifyResultType

Interface to execute the signature verification.

Comment Contains the data of the random number.

Type uint32

Variation --

Direction IN

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Direction OUT

resultBuffer

⌋ (SRS\_CryptoStack\_00090)

IsService true

SignatureVerifyFinish (obsolete)

Parameters signatureBuffer

**Tags:**

verification result.

atp.Status=obsolete

Variation --

**[SWS\_Csm\_00787]** ⌈

8.7.1.21 **CsmSignatureVerify**

E\_NOT\_OK --

Name CsmSignatureVerify (obsolete)

**Tags:**

atp.Status=obsolete

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Possible Errors

Comment

Possible Errors

Operations

Comments

Variation --

131 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This operation is deprecated. Finishes the signature verification and stores the

Comment Contains the signature to be verified.

Type SignatureVerifyCompareSignatureBuffer

Comment Contains the length in bytes of the signature to be

Comment Contains the result of the signature verification.

Comment This operation is deprecated. Sets the key for signature

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Direction OUT

verified.

Type Csm\_VerifyResultType

This operation is deprecated. Sets the key for signature verification.

verification.

Type Csm\_AsymPublicKeyType

signatureLength

resultBuffer

SignatureVerifyStart (obsolete)

**Tags:**

E\_NOT\_OK --

atp.Status=obsolete

E\_NOT\_OK --

atp.Status=obsolete

SignatureVerifyUpdate (obsolete)

data. **Tags:**

Possible Errors

Comments

Variation --

Parameters key

Possible Errors

Comments

132 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This operation is deprecated. Feeds the signature verification service with the input

Comment Contains the data for whichs signature shall be verified.

Comment Contains the length in bytes of the data for whichs

signature shall be verified.

Type SignatureVerifyDataBuffer

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmSecureCounter/ CsmSecureCounterConfig.SHORT-NAME)}

Variation --

dataBuffer

dataLength

8.7.1.22 **CsmSecureCounter**

Name CsmSecureCounter\_{Primitive}

0 E\_OK

Comments Increments the secure counter.

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

Comment Interface to return the secure counter.

E\_NOT\_OK --

Parameters

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_09260]** ⌈

IsService true

Possible Errors

Operations

SecureCounterIncrement

Variation --

133 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Parameters stepSize Comment Contains the value by which the counter will

be incremented

Comment Contains the value of the secure counter

Type uint64

Variation --

Direction IN

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

Type uint64

Variation --

Direction OUT

CSM\_E\_SMALL\_BUFFER the provided buffer is too small to store the result

E\_OK Operation successful

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

8.7.1.23 **CsmRandomGenerate\_{Config}**

Comment Interface to execute the random number generation.

Variation Primitive = {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/ CsmRandomGenerateConfig.SHORT-NAME)}

Name CsmRandomGenerate\_{Primitive}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

Possible Errors

SecureCounterRead

Variation --

Possible Errors

Comments Returns the secure counter.

Parameters counterValuePtr

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00902]** ⌈

IsService true

Possible Errors

134 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

4 CSM\_E\_ENTROPY\_EXHAUSTION

Contains the length in bytes of the data of random number.

E\_OK Operation successful

CSM\_E\_BUSY failed, service is still busy

E\_NOT\_OK --

CSM\_E\_ENTROPY\_EXHAUSTI

Comme

Variation

Comme nt

Direction OUT

Type uint32

Direction INOUT

Variation --

is exhausted.

nt Contains the random number

pto}

NAME)}

Type Csm\_RandomGenerateResultType\_{Cry

CsmRandomGenerate/

of random number.

request failed, entropy of random number generator

Crypto = {ecuc(Csm/CsmPrimitives/

CsmRandomGenerateConfig.SHORT-

Contains the length in bytes of the data

Operations

Comment

Parameter

Possible Errors

s

Variation --

resultBuffer

resultLength

ON

**[SWS\_Csm\_00928]** ⌈

⌋ (SRS\_CryptoStack\_00090)

8.7.1.24 **CallbackNotification**

IsService true

Variation --

Name CallbackNotification

Comment Interface for the callback notification.

Possible Errors -- --

s

RandomGenerate

135 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Job is in the state "idle". This state is reached after Csm\_Init() or when the "Finish" state is

Job is in the state "active". There was already some input or there are intermediate results. This state is reached, when the "update" or

Operations

CallbackNotification

Variation --

job

result

⌋ (SRS\_CryptoStack\_00090)

<span id="page-135-0"></span>8.7.2 **Implementation Data Types**

8.7.2.1 **Crypto\_JobStateType**

Name Crypto\_JobStateType

**[SWS\_Csm\_01028]** ⌈

Kind Enumeration

Range

⌋ ()

Variation --

Parameters

Comments Notifies the application with a return value that the job has finished.

Type Crypto\_JobType

Type Csm\_ResultType

Comment Return value that shall be returned to the application

finished.

"start" operation finishes.

Comment --

Variation --

Direction IN

Variation --

Direction IN

CRYPTO\_JOBSTATE\_IDLE 0x00

CRYPTO\_JOBSTATE\_ACTIVE 0x01

Description Enumeration of the current job state.

8.7.2.2 **Crypto\_ServiceInfoType**

**[SWS\_Csm\_01031]** ⌈

136 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Name Crypto\_ServiceInfoType

Description Enumeration of the kind of the service.

8.7.2.3 **Crypto\_OperationModeType**

Name Crypto\_OperationModeType

CRYPTO\_HASH 0x00 Hash Service

CRYPTO\_MACGENERATE 0x01 MacGenerate Service

CRYPTO\_MACVERIFY 0x02 MacVerify Service

CRYPTO\_ENCRYPT 0x03 Encrypt Service

CRYPTO\_DECRYPT 0x04 Decrypt Service

CRYPTO\_AEADENCRYPT 0x05 AEADEncrypt Service

CRYPTO\_AEADDECRYPT 0x06 AEADDecrypt Service

CRYPTO\_SIGNATUREVERIFY 0x08 SignatureVerify Service

CRYPTO\_SIGNATUREGENERATE 0x07 SignatureGenerate Service

CRYPTO\_SECCOUNTERINCREMENT 0x09 SecureCounterIncrement Service

CRYPTO\_SECCOUNTERREAD 0x0A SecureCounterRead Service

CRYPTO\_RANDOMGENERATE 0x0B RandomGenerate Service

Kind Enumeration

Range

Variation --

**[SWS\_Csm\_01029]** ⌈

Kind Enumeration

⌋ ()

Range

137 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_OPERATIONMODE\_FINISH 0x04 Operation Mode is "Finish".

CRYPTO\_OPERATIONMODE\_START 0x01

CRYPTO\_OPERATIONMODE\_UPDATE 0x02

CRYPTO\_OPERATIONMODE\_STREAMSTART 0x03

AUTOSAR CP Release 4.3.1

Operation Mode is "Start". The job's state shall be reset, i.e. previous input data and intermediate results shall be

Operation Mode is "Update".

Operation Mode is "Stream Start". Mixture of "Start" and

The calculations shall be

Used to calculate intermediate results.

"Update". Used for

streaming.

deleted.

finalized.

algorithm

used with that algorithm

used with that algorithm

CRYPTO\_OPERATIONMODE\_SINGLECALL 0x07

Enumeration which operation shall be performed. This enumeration is constructed from a bit mask, where the first bit indicates "Start", the second "Update" and the third

family Crypto\_AlgorithmFamilyType The family of the algorithm

secondaryFamily Crypto\_AlgorithmFamilyType The secondary family of the

keyLength uint32 The key length in bits to be

mode Crypto\_AlgorithmModeType The operation mode to be

CRYPTO\_PROCESSING\_ASYNC 0x00 Asynchronous job processing

CRYPTO\_PROCESSING\_SYNC 0x01 Synchronous job processing

Description Structure which determines the exact algorithm. Note, not every algorithm needs to specify all fields. AUTOSAR shall only allow valid combinations.

Description

⌋ ()

Variation --

**[SWS\_Csm\_01008]** ⌈

Kind Structure

Elements

Variation --

⌋ ()

Range

Variation --

"Finish".

8.7.2.4 **Crypto\_AlgorithmInfoType**

Name Crypto\_AlgorithmInfoType

8.7.2.5 **Crypto\_ProcessingType**

Name Crypto\_ProcessingType

Description Enumeration of the processing type.

⌋ (SRS\_CryptoStack\_00100, SRS\_CryptoStack\_00101)

**[SWS\_Csm\_01049]** ⌈

Kind Enumeration

138 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Operation Mode is "Single Call". Mixture of "Start", "Update" and "Finish".

The result of the verification is "true", i.e. the two compared elements are identical. This return

The result of the verification is "false", i.e. the two compared elements are not identical. This return

bytes.

Pointer to the secondary input data (for MacVerify,

SignatureVerify).

length in bytes.

output data.

Holds a pointer to a

memory location containing the output length in bytes.

memory location containing

input length in bytes.

Pointer to the tertiary input data (for MacVerify, SignatureVerify).

code shall be given as value "0"

code shall be given as value "1".

inputPtr const uint8\* Pointer to the input data.

secondaryInputLength uint32 Contains the secondary

tertiaryInputLength uint32 Contains the tertiary input

outputPtr uint8\* Pointer to the output data.

secondaryOutputPtr uint8\* Pointer to the secondary

secondaryOutputLengthPtr uint32\* Holds a pointer to a

inputLength uint32 Contains the input length in

8.7.2.6 **Crypto\_VerifyResultType**

Name Crypto\_VerifyResultType

CRYPTO\_E\_VER\_OK 0x00

CRYPTO\_E\_VER\_NOT\_OK 0x01

8.7.2.7 **Crypto\_JobPrimitiveInputOutputType**

Name Crypto\_JobPrimitiveInputOutputType

Description Enumeration of the result type of verification operations.

secondaryInputPtr const uint8\*

tertiaryInputPtr const uint8\*

outputLengthPtr uint32\*

**[SWS\_Csm\_01024]** ⌈

Kind Enumeration

Range

⌋ ()

Variation --

**[SWS\_Csm\_01009]** ⌈

Kind Structure

Elements

139 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

input64 uint64 versatile input parameter

output64Ptr uint64\* Output pointer to a memory

verifyPtr Crypto\_VerifyResultType\*

mode Crypto\_OperationModeType

crypto primitive.

8.7.2.8 **Crypto\_JobInfoType**

Name Crypto\_JobInfoType

⌋ (SRS\_CryptoStack\_00102)

**[SWS\_Csm\_01011]** ⌈

Kind Structure

Elements

8.7.2.9 **Crypto\_PrimitiveInfoType**

Name Crypto\_PrimitiveInfoType

jobId const

jobPriority const

uint32

**[SWS\_Csm\_01010]** ⌈

Kind Structure

Elements

Variation --

Variation --

⌋ ()

Description Structure which contains input and output information depending on the job and the

uint32 The family of the algorithm

important).

Description Structure which contains job information (job ID and job priority).

140 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

resultLength const uint32 Contains the result length in bytes.

service const Crypto\_ServiceInfoType Contains the enum of the used service,

algorithm const Contains the information of the used

e.g. Encrypt

AUTOSAR CP Release 4.3.1

the secondary output length in bytes.

location holding a Crypto\_VerifyResultType

Indicator of the

performed

Specifies the importance of the job (the higher, the more

Output pointer to a memory

location holding a uint64.

mode(s)/operation(s) to be

Crypto\_AlgorithmInfoType algorithm

Crypto\_PrimitiveInfoType\*

cryIfKeyId const uint32 Identifier of the CryIf key.

Crypto\_ProcessingType

Description Structure which contains further information, which depends on the job and the crypto

secureCounterId const uint32 Identifier of a secure counter.

Description Structure which contains basic information about the crypto primitive.

8.7.2.10 **Crypto\_JobPrimitiveInfoType**

callbackId const uint32

primitiveInfo const

processingType const

callbackUpdateNotification const boolean

Name Crypto\_JobPrimitiveInfoType

primitive.

⌋ (SRS\_CryptoStack\_00008)

8.7.2.11 **Crypto\_JobType**

**[SWS\_Csm\_01013]** ⌈

Kind Structure

Elements

Name Crypto\_JobType

Variation --

**[SWS\_Csm\_01012]** ⌈

Kind Structure

Elements

Variation --

⌋ ()

141 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId const uint32 Identifier for the job

jobState Crypto\_JobStateType Determines the

AUTOSAR CP Release 4.3.1

Identifier of the callback function, to be called, if the configured service finished.

Pointer to a structure containing further

primitives

configuration of the crypto

Determines the synchronous or asynchronous behavior.

Indicates, whether the callback function shall be called, if the UPDATE operation has finished.

structure.

current job state.

142 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobPrimitiveInputOutput Crypto\_JobPrimitiveInputOutputType

jobPrimitiveInfo const Crypto\_JobPrimitiveInfoType\*

Description Structure which contains further information, which depends on the job and the crypto

Kind Array Element type uint8

sum({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

jobInfo const Crypto\_JobInfoType\*

cryptoKeyId uint32

8.7.2.12 **Csm\_KeyDataType\_{Crypto}**

CryptoKeyElementSize) Elements

Variation Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

Description Array long enough to store keys of all types

8.7.2.13 **Csm\_SeedDataType\_{Crypto}**

Name Csm\_SeedDataType\_{Crypto}

Name Csm\_KeyDataType\_{Crypto}

primitive.

Variation --

**[SWS\_Csm\_00828]** ⌈

**[SWS\_Csm\_00829]** ⌈

⌋ ()

Size

⌋ ()

AUTOSAR CP Release 4.3.1

Structure containing input and output information depending on the job and the crypto primitive.

Pointer to a structure containing further information, which depends on the job and the crypto primitive

Pointer to a structure containing further information, which depends on the job and the crypto primitive

Identifier of the Crypto Driver key. The identifier shall be written by the Crypto

Interface

Kind Array Element type uint8

Kind Array Element type uint8

CryptoKeyElementSize) Elements

8.7.2.14 **Csm\_PublicValueDataType\_{Crypto}**

CryptoKeyElementSize) Elements

Variation Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

Name Csm\_PublicValueDataType\_{Crypto}

⌋ (SRS\_CryptoStack\_00090)

algorithm

⌋ (SRS\_CryptoStack\_00090)

8.7.2.15 **Csm\_ResultType**

**[SWS\_Csm\_91001]** ⌈

Kind Type

Derived

Range

Name Csm\_ResultType

from Std\_ReturnType

async.

**[SWS\_Csm\_00827]** ⌈

Variation Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

sum({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

sum({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

Description Array long enough to store the public value. Array size is depending on the underlying

Description Array long enough to store the entropy. Array size is depending on the underlying RNG

Size

Size

143 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Description Csm module specific return values for use in Std\_ReturnType that could occur on

E\_SMALL\_BUFFER 0x02 The service request failed because the

E\_ENTROPY\_EXHAUSTION 0x03 The service request failed because the entropy

E\_KEY\_READ\_FAIL 0x04 The service request failed because read access was denied.

E\_KEY\_NOT\_AVAILABLE 0x05 The service request failed because the key is not available.

provided buffer is too small to store the result.

of random number generator is exhausted.

E\_KEY\_NOT\_VALID 0x06 The service request failed because key was not valid.

E\_JOB\_CANCELED 0x07 The service request failed because the job was canceled

Identification of a CSM service configuration via a numeric identifier, that is unique

The name of a CSM service configuration, i.e. the name of the container Csm\_<Service>Config, shall serve as a symbolic name for this parameter

Range 0..65535 --

Enumeration of the result type of verification operations.

Variation --

⌋ (SRS\_CryptoStack\_00095)

Name Csm\_ConfigIdType

**[SWS\_Csm\_00691]** ⌈

Kind Type

from uint16

Derived

Description

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00075]** ⌈

Kind Type

from uint8

**Tags:**

Derived

Description

Range

Variation --

8.7.2.16 **Csm\_ConfigIdType**

within a service.

8.7.2.17 **Csm\_VerifyResultType**

Name Csm\_VerifyResultType (obsolete)

atp.Status=obsolete

CSM\_E\_VER\_OK 0

CSM\_E\_VER\_NOT\_OK 1

144 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

the result of the verification is "true", i.e. the two

the result of the verification is "false", i.e. the two

This return code shall be given as value "0"

compared elements are identical.

compared elements are not identical. This return code shall be given as value "1".

the key stored in element 'data'

length uint32 This element contains the length in bytes of

data Csm\_AsymPublicKeyArrayType This element contains the key data or a key handle.

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00076]** ⌈

Kind Structure

Elements

Variation --

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00077]** ⌈

Variation --

**[SWS\_Csm\_01080]** ⌈

Kind Structure

Elements

Variation --

⌋ (SRS\_CryptoStack\_00090)

8.7.2.18 **Csm\_AsymPublicKeyType**

Description Structure for the public asymmetrical key.

8.7.2.19 **Csm\_AsymPublicKeyArrayType**

Kind Array Element type uint8

Size {ecuc(Csm/CsmGeneral/CsmAsymPublicKeyMaxLength)} Elements

Description Array long enough to store an asymmetric public key.

Name Csm\_AsymPublicKeyArrayType

8.7.2.20 **Csm\_AsymPrivateKeyType**

Description Structure for the private asymmetrical key.

Name Csm\_AsymPrivateKeyType

Name Csm\_AsymPublicKeyType

145 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

length uint32 This element contains the length of the key

data Csm\_AsymPrivateKeyArrayType This element contains the key data or a key handle.

stored in element 'data'

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00081]** ⌈

Variation --

**[SWS\_Csm\_01082]** ⌈

Kind Structure

Elements

Variation --

⌋ (SRS\_CryptoStack\_00090)

Name Csm\_SymKeyType

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00083]** ⌈

Variation --

⌋ (SRS\_CryptoStack\_00090)

8.7.2.22 **Csm\_SymKeyType**

Description Structure for the symmetrical key.

8.7.2.23 **Csm\_SymKeyArrayType**

Name Csm\_SymKeyArrayType

8.7.2.21 **Csm\_AsymPrivateKeyArrayType**

Kind Array Element type uint8

Size {ecuc(Csm/CsmGeneral/CsmAsymPrivateKeyMaxLength)} Elements

Description Array long enough to store an asymmetric private key.

Name Csm\_AsymPrivateKeyArrayType

146 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

Size {ecuc(Csm/CsmGeneral/CsmSymKeyMaxLength)} Elements

Description Array long enough to store a symmetric key.

length uint32 This element contains the length in bytes of the key stored in element 'data'

data Csm\_SymKeyArrayType This element contains the key data or a key handle.

8.7.2.24 **Csm\_HashDataType\_{Crypto}**

8.7.2.25 **Csm\_HashResultType\_{Crypto}**

Description Array long enough to store the data of the hash.

Name Csm\_HashResultType\_{Crypto}

Elements

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00856]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00857]** ⌈

Description

8.7.2.26 **Csm\_HashDataBuffer**

Name HashDataBuffer (obsolete)

**Tags:**

8.7.2.27 **Csm\_HashResultBuffer**

Name HashResultBuffer (obsolete)

atp.Status=obsolete

Kind Array Element type uint8

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashResultLength}

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig.SHORT-NAME)}

Kind Array Element type uint8

Buffer for the input data of the hash calculation.

Description Array long enough to store the data which shall be hashed.

Size {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashDataMaxLength}

Variation Crypto={ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig.SHORT-NAME)}

Name Csm\_HashDataType\_{Crypto}

Elements

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00912]** ⌈

**[SWS\_Csm\_01920]** ⌈

147 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig.

Description Array long enough to store the data from which a MAC shall be generated.

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig.

CsmMacGenerateDataMaxLength} Elements

8.7.2.29 **Csm\_MacGenerateResultType\_{Crypto}**

CsmMacGenerateResultLength} Elements

Description Array long enough to store the data of the MAC.

Name Csm\_MacGenerateResultType\_{Crypto}

Buffer for the output data of the hash calculation.

Description

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00935]** ⌈

**Tags:**

atp.Status=obsolete

8.7.2.28 **Csm\_MacGenerateDataType\_{Crypto}**

Name Csm\_MacGenerateDataType\_{Crypto}

SHORT-NAME)}

SHORT-NAME)}

8.7.2.30 **Csm\_MacGenerateDataBuffer**

**Tags:**

Name MacGenerateDataBuffer (obsolete)

Description Buffer for the input data of the MAC generation.

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00864]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00927]** ⌈

148 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

atp.Status=obsolete

8.7.2.31 **Csm\_MacGenerateResultBuffer**

Name MacGenerateResultBuffer (obsolete)

atp.Status=obsolete

8.7.2.32 **Csm\_MacVerifyDataType\_{Crypto}**

**Tags:**

Name Csm\_MacVerifyDataType\_{Crypto}

Kind Array Element type uint8

Kind Array Element type uint8

Description Array long enough to store the data for whichs MAC shall be verified.

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/ CsmMacVerifyCompareLength}/8 Elements

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig.SHORT-

Size {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/

CsmMacVerifyDataMaxLength} Elements

8.7.2.33 **Csm\_MacVerifyCompareType\_{Crypto}**

Description Array long enough to store a MAC to be verified.

Name Csm\_MacVerifyCompareType\_{Crypto}

Buffer for the output result of the MAC generation.

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00865]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00802]** ⌈

NAME)} ⌋ (SRS\_CryptoStack\_00090)

NAME)}

**[SWS\_Csm\_00803]** ⌈

Description

149 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig.SHORT-

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00867]** ⌈

Description

Description

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00866]** ⌈

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_01921]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01922]** ⌈

8.7.2.34 **Csm\_MacVerifyDataBuffer**

Name MacVerifyDataBuffer (obsolete)

atp.Status=obsolete

8.7.2.35 **Csm\_MacVerifyCompareBuffer**

Name MacVerifyCompareBuffer (obsolete)

**Tags:**

8.7.2.36 **Csm\_EncryptDataType\_{Crypto}**

Name Csm\_EncryptDataType\_{Crypto}

atp.Status=obsolete

**Tags:**

Kind Array Element type uint8

Kind Array Element type uint8

Buffer for the signature to be verified.

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/ CsmEncryptDataMaxLength} Elements

Description Array long enough to store the data to be encrypted.

8.7.2.37 **Csm\_EncryptResultType\_{Crypto}**

Buffer for the input data for which the verification shall be verified.

150 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig.SHORT-NAME)}

Name Csm\_EncryptResultType\_{Crypto}

⌋ (SRS\_CryptoStack\_00090)

⌋ (SRS\_CryptoStack\_00090)

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00877]** ⌈

**[SWS\_Csm\_01924]** ⌈

**[SWS\_Csm\_01923]** ⌈

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/ CsmDecryptResultMaxLength} Elements

Description Array long enough to store the data of the decrypted plaintext.

Size {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/ CsmDecryptDataMaxLength} Elements

Description Array long enough to store the data to be decrypted.

8.7.2.39 **Csm\_DecryptResultType\_{Crypto}**

8.7.2.40 **Csm\_SymBlockEncryptDataBuffer**

Name SymBlockEncryptDataBuffer (obsolete)

Name Csm\_DecryptResultType\_{Crypto}

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig.SHORT-NAME)}

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig.SHORT-NAME)}

Size {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/ CsmEncryptResultMaxLength} Elements

Description Array long enough to store the data of the cipher.

8.7.2.38 **Csm\_DecryptDataType\_{Crypto}**

Name Csm\_DecryptDataType\_{Crypto}

151 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

Description Buffer for the input data for symmetrical block encryption.

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig.SHORT-NAME)}

**Tags:**

**Tags:**

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_91002]** ⌈

Description

Description

Description

Variation --

⌋ (SRS\_Csm\_00066)

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00876]** ⌈

⌋ ()

Variation --

**[SWS\_Csm\_00875]** ⌈

atp.Status=obsolete

8.7.2.41 **Csm\_SymBlockEncryptResultBuffer**

Name SymBlockEncryptResultBuffer (obsolete)

atp.Status=obsolete

8.7.2.42 **Csm\_SymBlockDecryptDataBuffer**

Name SymBlockDecryptDataBuffer (obsolete)

atp.Status=obsolete

8.7.2.43 **Csm\_SymBlockDecryptResultBuffer**

Name SymBlockDecryptResultBuffer (obsolete)

atp.Status=obsolete

**Tags:**

**Tags:**

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Buffer for the output result for symmetrical block decryption.

Buffer for the input data for symmetrical block decryption.

Buffer for the output result for symmetrical block encryption.

152 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

8.7.2.44 **Csm\_SymEncryptDataBuffer**

Name SymEncryptDataBuffer (obsolete)

atp.Status=obsolete

8.7.2.45 **Csm\_SymEncryptInitVectorBuffer**

Name SymEncryptInitVectorBuffer (obsolete)

atp.Status=obsolete

**Tags:**

8.7.2.46 **Csm\_SymEncryptResultBuffer**

Name SymEncryptResultBuffer (obsolete)

atp.Status=obsolete

**Tags:**

8.7.2.47 **Csm\_SymDecryptDataBuffer**

Name SymDecryptDataBuffer (obsolete)

**Tags:**

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Buffer for the output result for symmetrical encryption.

Buffer for the input data for symmetrical encryption.

Buffer for the input data for symmetrical encryption.

**[SWS\_Csm\_00881]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00882]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00883]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00878]** ⌈

Description

Description

Description

153 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

Buffer for the input data for symmetrical decryption.

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Buffer for the input data for asymmetrical encryption.

Buffer for the output result for symmetrical decryption.

Buffer for the input initial vector for symmetrical decryption.

Description

Description

Description

Description

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00880]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00842]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00879]** ⌈

**Tags:**

atp.Status=obsolete

8.7.2.48 **Csm\_SymDecryptInitVectorBuffer**

Name SymDecryptInitVectorBuffer (obsolete)

atp.Status=obsolete

8.7.2.49 **Csm\_SymDecryptResultBuffer**

Name SymDecryptResultBuffer (obsolete)

atp.Status=obsolete

**Tags:**

8.7.2.50 **Csm\_AsymEncryptDataBuffer**

Name AsymEncryptDataBuffer (obsolete)

atp.Status=obsolete

**Tags:**

**Tags:**

154 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

8.7.2.51 **Csm\_AsymEncryptResultBuffer**

Name AsymEncryptResultBuffer (obsolete)

atp.Status=obsolete

8.7.2.52 **Csm\_AsymDecryptDataBuffer**

Name AsymDecryptDataBuffer (obsolete)

8.7.2.53 **Csm\_AsymDecryptResultBuffer**

Name AsymDecryptResultBuffer (obsolete)

atp.Status=obsolete

Name Csm\_AEADEncryptPlaintextType\_{Crypto}

8.7.2.54 **Csm\_AEADEncryptPlaintextType\_{Crypto}**

**Tags:**

atp.Status=obsolete

**Tags:**

**Tags:**

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Buffer for the output result for asymmetrical decryption.

Buffer for the input data for asymmetrical decryption.

Buffer for the output result for asymmetrical encryption.

**[SWS\_Csm\_00843]** ⌈

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00840]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00841]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_01925]** ⌈

Description

Description

Description

155 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

Description Array long enough to store the plaintext to be encrypted with AEAD.

8.7.2.55 **Csm\_AEADEncryptAssociatedDataType\_{Crypto}**

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/ CsmAEADEncryptAssociatedDataMaxLength} Elements

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/ CsmAEADEncryptCiphertextMaxLength} Elements

Kind Array Element type uint8

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

Name Csm\_AEADEncryptAssociatedDataType\_{Crypto}

Description Array long enough to store the data of the header.

8.7.2.56 **Csm\_AEADEncryptCiphertextType\_{Crypto}**

Name Csm\_AEADEncryptCiphertextType\_{Crypto}

Description Array long enough to store the data of the cipher.

8.7.2.57 **Csm\_AEADEncryptTagType\_{Crypto}**

Name Csm\_AEADEncryptMacType\_{Crypto}

CsmAEADEncryptPlaintextMaxLength} Elements

SHORT-NAME)}

SHORT-NAME)}

SHORT-NAME)}

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01926]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01927]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01928]** ⌈

156 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/ Elements

Description Array long enough to store the data of the Tag.

Name Csm\_AEADDecryptCiphertextType\_{Crypto}

8.7.2.58 **Csm\_AEADDecryptCiphertextType\_{Crypto}**

Size {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/ CsmAEADDecryptCiphertextMaxLength} Elements

Kind Array Element type uint8

Description Array long enough to store the ciphertext to be decrypted with AEAD.

8.7.2.59 **Csm\_AEADDecryptAssociatedDataType\_{Crypto}**

Kind Array Element type uint8

CsmAEADDecryptAssociatedDataMaxLength} Elements

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

Name Csm\_AEADDecryptAssociatedDataType\_{Crypto}

Description Array long enough to store the data of the header.

8.7.2.60 **Csm\_AEADDecryptTagType\_{Crypto}**

CsmAEADDecryptMacLength}/8 Elements

Description Array long enough to store the data of the Tag.

Name Csm\_AEADDecryptMacType\_{Crypto}

Size {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

SHORT-NAME)}

SHORT-NAME)}

SHORT-NAME)}

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01074]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00923]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00922]** ⌈

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

157 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/

Kind Array Element type uint8

CsmSignatureGenerateDataMaxLength} Elements

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/ CsmSignatureGenerateConfig.SHORT-NAME)}

8.7.2.63 **Csm\_SignatureGenerateResultType\_{Crypto}**

CsmSignatureGenerateResultLength} Elements

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/ CsmSignatureGenerateConfig.SHORT-NAME)}

Description Array long enough to store the signature and its length.

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

Name Csm\_SignatureGenerateResultType\_{Crypto}

Size {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

Description Array long enough to store the data from which the signature shall be generated.

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

CsmAEADDecryptPlaintextMaxLength} Elements

Description Array long enough to store the data of the plaintext.

8.7.2.62 **Csm\_SignatureGenerateDataType\_{Crypto}**

Name Csm\_SignatureGenerateDataType\_{Crypto}

8.7.2.61 **Csm\_AEADDecryptPlaintextType\_{Crypto}**

Name Csm\_AEADDecryptPlaintextType\_{Crypto}

SHORT-NAME)}

SHORT-NAME)}

⌋ (SRS\_CryptoStack\_00090)

⌋ (SRS\_CryptoStack\_01076)

**[SWS\_Csm\_01077]** ⌈

**[SWS\_Csm\_01083]** ⌈

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01075]** ⌈

158 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00871]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00872]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_01078]** ⌈

⌋(SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01079]** ⌈

Description

Description

8.7.2.64 **Csm\_SignatureGenerateDataBuffer**

Name SignatureGenerateDataBuffer (obsolete)

atp.Status=obsolete

8.7.2.65 **Csm\_SignatureGenerateResultBuffer**

Name SignatureGenerateResultBuffer (obsolete)

atp.Status=obsolete

8.7.2.66 **Csm\_SignatureVerifyDataType\_{Crypto}**

Size {ecuc(Csm/CsmSignatureVerify/CsmSignatureVerifyConfig/ CsmSignatureVerifyDataMaxLength} Elements

8.7.2.67 **Csm\_SignatureVerifyCompareType\_{Crypto}**

Name Csm\_SignatureVerifyDataType\_{Crypto}

**Tags:**

**Tags:**

Kind Array Element type uint8

Kind Array Element type uint8

Buffer for the output result of the signature generation.

Kind Array Element type uint8

Variation Crypto= {ecuc(Csm/CsmSignatureVerify/CsmSignatureVerifyConfig.SHORT-NAME)}

Description Array long enough to store the data for whichs signature shall be verified.

Buffer for the input data of the signature generation.

159 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Name Csm\_SignatureVerifyCompareType\_{Crypto}

SHORT-NAME)}

**Tags:**

8.7.2.68 **Csm\_SignatureVerifyDataBuffer**

Name SignatureVerifyDataBuffer (obsolete)

atp.Status=obsolete

**Tags:**

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00874]** ⌈

Description

Description

Variation --

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00873]** ⌈

Variation -- ⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00930]** ⌈

Kind Array Element type uint8

CsmSignatureVerifyCompareLength} Elements

Description Array long enough to store a signature to be verified.

Size {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/

Kind Array Element type uint8

8.7.2.69 **Csm\_SignatureVerifyCompareSignatureBuffer**

Name SignatureVerifyCompareSignatureBuffer (obsolete)

8.7.2.70 **Csm\_RandomGenerateResultType\_{Crypto}**

CsmRandomGenerateResultLength) Elements

atp.Status=obsolete

Name Csm\_RandomGenerateResultType\_{Crypto}

Kind Array Element type uint8

Buffer for the input signature to be verified.

Kind Array Element type uint8

Buffer for the input data, for which the signature shall be verificated.

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig.

160 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Size {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/CsmRandomGenerateConfig/

Description Array long enough to store the data of the random number.

Variation Crypto= {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/ CsmRandomGenerateConfig.SHORT-NAME)}

<span id="page-160-0"></span>⌋ (SRS\_CryptoStack\_00090)

8.7.3.1 **{Config}\_KeyManagement**

Name {Key}\_KeyManagement

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Description Port to execute the hash calculation

Kind ProvidedPort Interface CsmKeyManagement\_{Key}

Type uint32

Value {ecuc(Csm/CsmKeys/CsmKey/CsmKeyId)}

({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE) && ({ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == FALSE) Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

Description Port to execute the key management functions.

Kind ProvidedPort Interface CsmHash\_{Primitive}

Type uint32

CsmHash)} != NULL)

NAME)}

NAME)}

8.7.3 **Ports**

Variation

**[SWS\_Csm\_01042]** ⌈

Port Defined Argument Value(s)

8.7.3.2 **{Primitive}\_Hash**

Name {Job}\_Hash

**[SWS\_Csm\_00931]** ⌈

Port Defined Argument Value(s)

Variation

161 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/

Job = {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig.SHORT-

Primitive = {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig.SHORT-

Type Crypto\_OperationModeType

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Kind ProvidedPort Interface CsmHash

deprecated client-server interfaces.

Kind ProvidedPort Interface CsmMacGenerate\_{Primitive}

Type Crypto\_OperationModeType

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmMacGenerate)} !=

Job = {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig.

Primitive = {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig.

Type Csm\_ConfigIdType

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

This port is deprecated. Used to execute the hash calculation with the

Value {ecuc(Csm/CsmPrimitives/CsmHash/

Name = {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig.SHORT-

CsmHashConfig)}

Name {Name}\_Hash (obsolete)

**Tags:**

NAME)}

atp.Status=obsolete

8.7.3.3 **{Name}\_Hash**

**[SWS\_Csm\_00821]** ⌈

Port Defined Argument

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00932]** ⌈

Port Defined Argument Value(s)

Variation

8.7.3.4 **{Primitive}\_MacGenerate**

Name {Job}\_MacGenerate

NULL)

SHORT-NAME)}

SHORT-NAME)}

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Description Port for a job to generate a MAC

Type uint32

Description

Value(s)

Variation

162 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

8.7.3.5 **{Name}\_MacGenerate**

Name {Name}\_MacGenerate (obsolete)

**Tags:**

atp.Status=obsolete

Kind ProvidedPort Interface CsmMacGenerate

deprecated client-server interfaces.

Type Csm\_ConfigIdType

CsmMacGenerateConfig.SHORT-NAME)}

Kind ProvidedPort Interface CsmMacVerify\_{Primitive}

Type Crypto\_OperationModeType

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmMacVerify)} !=

Job = {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig.SHORT-

Primitive = {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig.

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE Name= {ecuc(Csm/CsmPrimitives/CsmMacGenerate/

This port is deprecated. Used to execute the MAC generation with the

Value {ecuc(Csm/CsmPrimitives/CsmMacGenerate/ CsmMacGenerateConfig)}

**[SWS\_Csm\_00906]** ⌈

Description

Port Defined Argument Value(s)

Variation

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_91003]** ⌈

Port Defined Argument Value(s)

Variation

8.7.3.6 **{Primitive}\_MacVerify**

Name {Job}\_MacVerify

Description Port for a job to verify a MAC

NULL)

NAME)}

8.7.3.7 **{Name}\_MacVerify**

**[SWS\_Csm\_00907]** ⌈

SHORT-NAME)}

Name {Name}\_MacVerify (obsolete)

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Type uint32

163 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind ProvidedPort Interface CsmMacVerify

deprecated client-server interfaces.

Type Csm\_ConfigIdType

**Tags:**

atp.Status=obsolete

SHORT-NAME)}

Description Port for a job to execute the encryption.

NAME)}

8.7.3.9 **{Primitive}\_Decrypt**

Name {Job}\_Decrypt

**[SWS\_Csm\_00825]** ⌈

Port Defined Argument

Type uint32

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Description Port for a job to execute the decryption.

Type uint32

Kind ProvidedPort Interface CsmEncrypt\_{Primitive}

Type Crypto\_OperationModeType

Kind ProvidedPort Interface CsmDecrypt\_{Primitive}

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) &&({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmEncrypt)} != NULL) Job = {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig.SHORT-NAME)} Primitive = {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig.SHORT-

This port is deprecated. Used to execute the MAC verification with the

Value {ecuc(Csm/CsmPrimitives/CsmMacVerify/

Name = {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig.

({ecuc(Csm/CsmGeneral.CsmUseDeprecated)}== TRUE)

CsmMacVerifyConfig)}

Description

Port Defined Argument Value(s)

Variation

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00933]** ⌈

Port Defined Argument Value(s)

Variation

8.7.3.8 **{Primitive}\_Encrypt**

Name {Job}\_Encrypt

164 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Type Crypto\_OperationModeType

Kind ProvidedPort Interface CsmSymBlockEncrypt

the deprecated client-server interfaces.

Type Csm\_ConfigIdType

CsmSymBlockEncryptConfig.SHORT-NAME)})

Kind ProvidedPort Interface CsmSymBlockDecrypt

the deprecated client-server interfaces

Variation {ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

Type Csm\_ConfigIdType

Value {ecuc(Csm/CsmSymBlockEncrypt/

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE Name = {ecuc(Csm/CsmPrimitives/CsmSymBlockEncrypt/

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) &&({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmDecrypt)} != NULL) Job = {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig.SHORT-NAME)} Primitive = {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig.SHORT-

This port is deprecated. Used to execute the symmetric block encryption with

CsmSymBlockEncryptConfig)}

This port is deprecated. Used to execute the symmetric block decryption with

CsmSymBlockDecryptConfig)}

Name = {ecuc(Csm/CsmSymBlockDecrypt/CsmSymBlockDecryptConfig.

Value(s)

Variation

Description

Port Defined Argument Value(s)

Variation

Description

Port Defined Argument Value(s)

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00913]** ⌈

**[SWS\_Csm\_00914]** ⌈

NAME)}

8.7.3.10 **{Name}\_SymBlockEncrypt**

**Tags:**

8.7.3.11 **{Name}\_SymBlockDecrypt**

**Tags:**

Name {Name}\_SymBlockDecrypt (obsolete)

atp.Status=obsolete

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Name {Name}\_SymBlockEncrypt (obsolete)

atp.Status=obsolete

165 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Value {ecuc(Csm/CsmSymBlockDecrypt/

SHORT-NAME)}

Name {Name}\_SymEncrypt (obsolete)

**Tags:**

NAME)}

Name {Name}\_SymDecrypt (obsolete)

**Tags:**

NAME)}

8.7.3.14 **{Name}\_AsymEncrypt**

atp.Status=obsolete

8.7.3.13 **{Name}\_SymDecrypt**

atp.Status=obsolete

Kind ProvidedPort Interface CsmSymEncrypt

the deprecated client-server interfaces.

Kind ProvidedPort Interface CsmSymDecrypt

deprecated client-server interfaces.

Type Csm\_ConfigIdType

Value {ecuc(Csm/CsmSymDecrypt/

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

Type Csm\_ConfigIdType

Value {ecuc(Csm/CsmSymEncrypt/

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

This port is deprecated. Used to execute the symmetric block encryption with

CsmSymEncryptConfig)}

This port is deprecated. Used to execute the symmetric decryption with the

CsmSymDecryptConfig)}

Name = {ecuc(Csm/CsmSymDecrypt/CsmSymDecryptConfig.SHORT-

Name = {ecuc(Csm/CsmSymEncrypt/CsmSymEncryptConfig.SHORT-

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00916]** ⌈

Description

Port Defined Argument Value(s)

Variation

Description

Port Defined Argument Value(s)

Variation

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00889]** ⌈

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00915]** ⌈

8.7.3.12 **{Name}\_SymEncrypt**

166 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Name {Name}\_AsymEncrypt (obsolete)

**Tags:**

NAME)}

Name {Name}\_AsymDecrypt (obsolete)

**Tags:**

NAME)}

8.7.3.16 **{Primitive}\_AEADEncrypt**

Name {Job}\_AEADEncrypt

atp.Status=obsolete

8.7.3.15 **{Name}\_AsymDecrypt**

atp.Status=obsolete

Description

Port Defined Argument Value(s)

Variation

Description

Port Defined Argument Value(s)

Variation

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00832]** ⌈

Port Defined Argument

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00888]** ⌈

Kind ProvidedPort Interface CsmAsymEncrypt

Type Csm\_ConfigIdType

Kind ProvidedPort Interface CsmAsymDecrypt

Type Csm\_ConfigIdType

Value {ecuc(Csm/CsmAsymDecrypt/

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

deprecated client-server interfaces.

Value {ecuc(Csm/CsmAsymEncrypt/

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

deprecated client-server interfaces.

This port is deprecated. Used to execute the asymmetric encryption with the

CsmAsymEncryptConfig)}

Name = {ecuc(Csm/CsmAsymEncrypt/CsmAsymEncryptConfig.SHORT-

This port is deprecated. Used to execute the asymmetric decryption with the

CsmAsymDecryptConfig)}

Name = {ecuc(Csm/CsmAsymDecrypt/CsmAsymDecryptConfig.SHORT-

167 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Kind ProvidedPort Interface CsmAEADEncrypt\_{Primitive}

Description Port for a job to execute the AEAD encryption.

Type uint32

Type Crypto\_OperationModeType

Kind ProvidedPort Interface CsmAEADDecrypt\_{Primitive}

Type Crypto\_OperationModeType

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) &&({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmAEADDecrypt)} !=

Job = {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

Primitive = {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig.

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) &&({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmAEADEncrypt)} !=

Job = {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

Primitive = {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig.

Value(s)

Variation

NULL)

SHORT-NAME)}

SHORT-NAME)}

8.7.3.17 **{Primitive}\_AEADDecrypt**

Name {Job}\_AEADDecrypt

NULL)

SHORT-NAME)}

SHORT-NAME)}

8.7.3.18 **{Primitive}\_SignatureGenerate**

Name {Job}\_SignatureGenerate

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Description Port for a job to execute the signature generation.

Type uint32

**[SWS\_Csm\_00833]** ⌈

Port Defined Argument Value(s)

Variation

**[SWS\_Csm\_00834]** ⌈

Port Defined Argument Value(s)

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Description Port for a job to execute the AEAD decryption

Type uint32

168 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Kind ProvidedPort Interface CsmSignatureGenerate\_{Primitive}

Type Crypto\_OperationModeType

CsmSignatureGenerateConfig.SHORT-NAME)}

CsmSignatureGenerateConfig.SHORT-NAME)}

Kind ProvidedPort Interface CsmSignatureGenerate

Type Csm\_ConfigIdType

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE Name = {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/

CsmSignatureGenerateConfig.SHORT-NAME)}

Kind ProvidedPort Interface CsmSignatureVerify\_{Primitive}

Type Crypto\_OperationModeType

Description Port for a job to execute the signature verification.

Type uint32

deprecated client-server interfaces.

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Name {Name}\_SignatureGenerate (obsolete)

atp.Status=obsolete

Variation

**[SWS\_Csm\_00910]** ⌈

Description

Port Defined Argument Value(s)

Variation

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00835]** ⌈

Port Defined Argument Value(s)

!= NULL)

8.7.3.19 **{Name}\_SignatureGenerate**

**Tags:**

8.7.3.20 **{Primitive}\_SignatureVerify**

Name {Job}\_SignatureVerify

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

Job = {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/

Primitive = {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE)&&({ecuc(Csm/

CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmSignatureGenerate)}

This port is deprecated. Used to execute the signature generation with the

Value {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/ CsmSignatureGenerateConfig)}

169 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmSignatureVerify)} !=

Primitive = {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/

CsmSignatureVerifyConfig.SHORT-NAME)}

Kind ProvidedPort Interface CsmSignatureVerify

Type Csm\_ConfigIdType

Kind ProvidedPort Interface CsmSecureCounter\_{Primitive}

Value {ecuc(Csm/CsmSignatureVerify/

{ecuc(Csm/CsmGeneral.CsmUseDeprecated)} == TRUE

deprecated client-server interfaces.

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Name {Name}\_SignatureVerify (obsolete)

**Tags:**

NAME)}

Description Port to access the secure counter

Type uint32

CsmSecureCounter)} != NULL)

8.7.3.22 **{Primitive}\_SecureCounter**

Name {Job}\_SecureCounter

atp.Status=obsolete

Job = {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig.

This port is deprecated. Used to execute the signature verification with the

CsmSignatureVerifyConfig)}

Name = {ecuc(Csm/CsmSignatureVerify/CsmSignatureVerifyConfig.SHORT-

170 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Job = {ecuc(Csm/CsmPrimitives/CsmSecureCounter/

Primitive = {ecuc(Csm/CsmPrimitives/CsmSecureCounter/

CsmSecureCounterConfig.SHORT-NAME)}

CsmSecureCounterConfig.SHORT-NAME)}

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/

Variation

NULL)

8.7.3.21 **{Name}\_SignatureVerify**

**[SWS\_Csm\_00911]** ⌈

Description

Port Defined Argument Value(s)

Variation

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00837]** ⌈

Port Defined Argument Value(s)

Variation

SHORT-NAME)}

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

Description Port to execute the random numer generation

Type uint32

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

8.7.3.24 **{Primitive}\_CallbackNotification**

Kind ProvidedPort Interface CsmRandomGenerate\_{Primitive}

Value ({ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Job = {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/

Primitive = {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/

CsmRandomGenerateConfig.SHORT-NAME)}

CsmRandomGenerateConfig.SHORT-NAME)}

Kind RequiredPort Interface CallbackNotification

Variation {ecuc(Csm/CsmCallbacks/CsmCallback/CsmCallbackFunc)} != NULL

({ecuc(Csm/CsmJobs/CsmJob.CsmJobUsePort)} == TRUE) && ({ecuc(Csm/ CsmJobs/CsmJob.CsmJobPrimitiveRef -> CsmPrimitives/CsmRandomGenerate)}

Callback = {ecuc(Csm/CsmCallbacks/CsmCallback/CsmCallbackFunc.SHORT-NAME)}

8.7.3.23 **{Primitive}\_RandomGenerate**

Name {Job}\_RandomGenerate

!= NULL)

Name {Callback}\_CallbackNotification

Description Port for the callback notification.

**[SWS\_Csm\_00838]** ⌈

**[SWS\_Csm\_00934]** ⌈

Port Defined Argument Value(s)

Variation

171 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-171-0"></span>**9 Sequence Diagrams**

9.1.1 **Asynchronous Calls**

(invocation of the configured callback function).

:Csm

Application «module»

<Service>()

return()

callback with result

The following sequence diagrams concentrate on the interaction between the CSM

The following diagram (Sequence diagram for asynchronous call) shows a sample sequence of function calls for a request performed asynchronously. The result of the

> «module» :CryIf

asynchronous function can be accessed after an asynchronous notification

<Service>()

return()

callback with result

<span id="page-171-1"></span>module and software components respectively the ECU state manager.

172 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Sequence diagram for asynchronous call with callback

AUTOSAR CP Release 4.3.1

«module» :Crypto

<Service>()

return()

Crypto\_ProcessJob(Std\_ReturnType,

callback with result

uint32, Crypto\_JobType\*)

<Service>()

return with result()

<span id="page-172-0"></span>9.1.2 **Synchronous Calls**

<Service>()

return with result()

:Application

173 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The following diagram (Sequence diagram for synchronous calls) shows a sample sequence of function calls with the scheduler for a request performed synchronously.

<Service>()

return with result()

Sequence diagram for synchronous call

«module» :CryIf

«module» :Csm

AUTOSAR CP Release 4.3.1

«module» :Crypto

<span id="page-173-0"></span>**10 Configuration**

**10.1 How to Read this Chapter**

specification.

*SWS\_BSWGeneral.*

CSM.

174 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

containers. In order to support the specification Chapter 10.1 describes

<span id="page-173-1"></span>Chapter 10.3 specifies published information of the module CSM.

<span id="page-173-2"></span>**10.2Containers and Configuration Parameters**

meanings of the parameters describe Chapters [7](#page-19-0) and Chapter 8.

CsmGeneral : EcucParamConfContainerDef

CsmJobs : EcucParamConfContainerDef

CsmCallbacks : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

CsmQueues : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

CsmPrimitives : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

CsmKeys : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Manager Layout**

+container

+container

+container

+container

+container

+container

Csm :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = 1

175 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**Figure 9-1 Crypto Service** 

CsmDevErrorDetect : EcucBooleanParamDef

defaultValue = false

CsmVersionInfoApi : EcucBooleanParamDef

+parameter

+parameter

+parameter

defaultValue = false

CsmMainFunctionPeriod : EcucFloatParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmSymKeyMaxLength : EcucIntegerParamDef

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 9-2 Crypto Service Manager General Layout**

min = 0 max = INF

min = 1

+parameter

+parameter

+parameter

+parameter

CsmGeneral : EcucParamConfContainerDef

176 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

CsmAsymPublicKeyMaxLength : EcucIntegerParamDef

CsmUseDeprecated : EcucBooleanParamDef

defaultValue = false

CsmAsymPrivateKeyMaxLength : EcucIntegerParamDef

> max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1

min = 1

CsmPrimitives : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmQueue : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmCallback : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmJobs :EcucParamConfContainerDef

CsmJobId : EcucIntegerParamDef

CsmJobPriority : EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

min = 0 max = 4294967295

CsmJobUsePort : EcucBooleanParamDef defaultValue = false

CsmJobPrimitiveRef : EcucReferenceDef

CsmJobPrimitiveCallbackRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobQueueRef : EcucReferenceDef

CsmJobKeyRef : EcucReferenceDef

+parameter

+parameter

+reference

+reference

+parameter

+parameter

+parameter

CsmJobPrimitiveCallbackUpdateNotification : EcucBooleanParamDef

**Figure 9-3 Crypto Service Manager Jobs Layout**

+destination

+destination

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CsmJob : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

177 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmKey : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 9-4 Crypto Service Manager Keys Layout**

+subContainer

CsmKeys : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

178 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

CsmKeyId : EcucIntegerParamDef

max = 4294967295

CryIfKey : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \* *(from CryIf)*

CsmKeyUsePort : EcucBooleanParamDef

+parameter

+parameter

+reference

min = 0

+destination

CsmKeyRef : EcucSymbolicNameReferenceDef

upperMultiplicity = 1 CsmMacGenerate :

+subContainer

+subContainer

upperMultiplicity = 1 CsmAEADDecrypt :

+subContainer

CsmSignatureVerify : upperMultiplicity = 1

+subContainer

upperMultiplicity = 1 CsmRandomGenerate :

+reference

+parameter

+subContainer

CsmHash : EcucParamConfContainerDef

lowerMultiplicity = 0

CsmMacVerify : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecrypt : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 9-5 Crypto Service Manager Primitives Layout**

CsmQueue : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmPrimitives : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

CsmQueues : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

179 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-6 Crypto Service Manager Queues Layout**

AUTOSAR CP Release 4.3.1

EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncrypt : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmAEADEncrypt : EcucParamConfContainerDef

lowerMultiplicity = 0

CsmSignatureGenerate : EcucParamConfContainerDef

lowerMultiplicity = 0

CsmSecureCounter : EcucParamConfContainerDef

lowerMultiplicity = 0

CsmChannelRef : EcucSymbolicNameReferenceDef

CryIfChannel : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from CryIf)*

CsmQueueSize : EcucIntegerParamDef

max = 4294967295

min = 1

+destination

CsmCallbacks :EcucParamConfContainerDef

CsmCallbackFunc : EcucFunctionNameDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallbackId : EcucIntegerParamDef

> max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

*Module Description* Configuration of the Csm (CryptoServiceManager) module.

CsmCallbacks 0..1 Container for callback function configurations CsmGeneral 1 Container for common configuration options. CsmJobs 0..1 Container for configuration of CSM jobs. CsmKeys 0..1 Container for CSM key configurations. CsmPrimitives 0..\* Container for configuration of CsmPrimitives CsmQueues 0..1 Container for CSM queue configurations

**Figure 9-7 Crypto Service Manager Callbacks**

min = 0

+parameter

*SWS Item* **ECUC\_Csm\_00818 :** 

*SWS Item* **ECUC\_Csm\_00002 :** 

*SWS Item* **ECUC\_Csm\_00115 :** 

*Name* CsmAsymPrivateKeyMaxLength

*Container Name* CsmGeneral

*Parent Container* CsmGeneral

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Description* Container for common configuration options.

*Module Name Csm*

*Post-Build Variant Support* false

*Included Containers* 

<span id="page-179-1"></span>10.2.2 **CsmGeneral**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallback : EcucParamConfContainerDef

+subContainer

<span id="page-179-0"></span>10.2.1 **Csm**

lowerMultiplicity = 0 upperMultiplicity = \*

180 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maximum length in bytes of an asymmetric public key for all algorithm

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Description* Maximum length in bytes of an asymmetric key for all algorithm

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Multiplicity* 1

*Multiplicity Configuration* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*SWS Item* **ECUC\_Csm\_00113 :**  *Name* CsmMainFunctionPeriod

*SWS Item* **ECUC\_Csm\_00001 :**  *Name* CsmDevErrorDetect

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00114 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAsymPublicKeyMaxLength

*Multiplicity Configuration* 

*Class* 

*Class* 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

181 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Specifies the period of main function Csm\_MainFunction in seconds.

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Class* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Multiplicity* 1

*Multiplicity Configuration* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00003 :**  *Name* CsmVersionInfoApi *Parent Container* CsmGeneral

*SWS Item* **ECUC\_Csm\_00117 :**  *Name* CsmUseDeprecated

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00116 :**  *Name* CsmSymKeyMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Type* EcucFloatParamDef

182 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Pre-processor switch to enable and disable availability of the API

Csm\_GetVersionInfo().

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maximum length in bytes of a symmetric key for all algorithm

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Description* Decides if the deprecated interfaces shall be used (Backwards

true: use deprecated interfaces. false: use normal interfaces.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

combatibility).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

True: API Csm\_GetVersionInfo() is available. False: API Csm\_GetVersionInfo() is not available.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Container for configuration of CSM job. The container name

serves as a symbolic name for the identifier of a job

*Link time* -- *Post-build time* --

configuration.

*Description* Container for configuration of CSM job. The container name serves as a

*Link time* -- *Post-build time* --

consecutive and gapless.

*Pre-compile time* X All Variants

symbolic name for the identifier of a job configuration.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-182-0"></span>*No Included Containers* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

<span id="page-182-1"></span>10.2.4 **CsmJob**

*Class* 

10.2.3 **CsmJobs**

*Class* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* CsmJobs

CsmJob 1..\*

*Container Name* CsmJob

*Name* CsmJobId *Parent Container* CsmJob

*Range* 0 .. 4294967295

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*SWS Item* **ECUC\_Csm\_00112 :** 

*SWS Item* **ECUC\_Csm\_00118 :** 

*SWS Item* **ECUC\_Csm\_00119 :** 

*Description* Container for configuration of CSM jobs.

*Container Name Multiplicity Scope / Dependency* 

*Type* EcucBooleanParamDef

183 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Identifier of the CSM job. The set of actually configured identifiers shall be

*Pre-compile time* X All Variants

*Description* This parameter indicates, whether the callback function shall be called, if the UPDATE operation has been finished.

*Pre-compile time* X All Variants

The higher the value, the higher the job's priority.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

True: the job needs RTE interfaces False: the job needs no RTE interfaces

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmJobPrimitiveCallbackUpdateNotification

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00120 :**  *Name* CsmJobPriority *Parent Container* CsmJob

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Priority of the job.

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00121 :**  *Name* CsmJobUsePort

*Type* EcucBooleanParamDef

*Description* Does the job need RTE interfaces?

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00124 :** 

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Class* 

184 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the used CsmCallback.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the used CsmPrimitive.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the key which shall be used for the CsmPrimitive. It's possible to use a CsmKey for different jobs

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

The referred CsmCallback is called when the crypto job has been finished.

Different jobs may refer to one CsmPrimitive. The referred CsmPrimitive

provides detailed information on the actual cryptographic routine.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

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

*SWS Item* **ECUC\_Csm\_00125 :** 

*SWS Item* **ECUC\_Csm\_00122 :**  *Name* CsmJobPrimitiveRef

*Type* Reference to [ CsmPrimitives ]

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00123 :** 

*Name* CsmJobPrimitiveCallbackRef

*Type* Reference to [ CsmCallback ]

*SWS Item* **ECUC\_Csm\_00126 :**  *Name* CsmJobKeyRef

*Type* Reference to [ CsmKey ]

185 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

The queue is used if the underlying crypto driver object is busy. The queue

Container for configuration of a CSM key. The container name

serves as a symbolic name for the identifier of a key

refers also to the channel which is used.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configuration.

*Description* Container for configuration of a CSM key. The container name serves as a

*Description* Identifier of the CsmKey. The set of actually configured identifiers shall be

consecutive and gapless.

*Multiplicity Configuration Pre-compile time* X All Variants

symbolic name for the identifier of a key configuration.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Name* CsmJobQueueRef

*Description* This parameter refers to the queue.

*Type* Reference to [ CsmQueue ]

*Parent Container* CsmJob

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

<span id="page-185-1"></span>10.2.6 **CsmKey**

<span id="page-185-0"></span>10.2.5 **CsmKeys**

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00005 :** 

*SWS Item* **ECUC\_Csm\_00014 :** 

*SWS Item* **ECUC\_Csm\_00015 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Container for CSM key configurations.

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmKeys

CsmKey 0..\*

*Container Name* CsmKey

*Name* CsmKeyId *Parent Container* CsmKey

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

186 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Class Link time* --

*Description* Does the key need RTE interfaces?

*Scope / Dependency* scope: local

*Parent Container* CsmKey

*Scope / Dependency* scope: local

*Name* CsmKeyRef *Parent Container* CsmKey

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-186-0"></span>*No Included Containers* 

10.2.7 **CsmPrimitives**

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00006 :**  *Container Name* CsmPrimitives

*SWS Item* **ECUC\_Csm\_00016 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00127 :**  *Name* CsmKeyUsePort

*Type* EcucBooleanParamDef

*Post-build time* --

*Link time* -- *Post-build time* --

True: RTE interfaces used for this key False: No RTE interfaces used for this key

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryIfKey ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Container for configuration of CsmPrimitives

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

*Description* This parameter refers to the used CryIfKey. The underlying CryIfKey refers to a specific CryptoKey in the Crypto Driver.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

187 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmAEADDecrypt 0..1 Configuration of AEAD decryption primitives CsmAEADEncrypt 0..1 Configuration of AEAD encryption primitives

Container for configuration of a CSM queue. The container name serves as a symbolic name for the identifier of a queue

1. queue jobs which cannot be processed since the underlying

CsmDecrypt 0..1 Configurations of Decryption primitives CsmEncrypt 0..1 Configurations of Encryption primitives CsmHash 0..1 Container for Hash Configurations

CsmMacGenerate 0..1 Configurations of MacGenerate primitives CsmMacVerify 0..1 Configurations of MacVerify primitives

<span id="page-187-0"></span>10.2.8 **CsmQueues**

*Configuration Parameters* 

*Included Containers* 

<span id="page-187-1"></span>10.2.9 **CsmQueue**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Description* 

*SWS Item* **ECUC\_Csm\_00007 :** 

*SWS Item* **ECUC\_Csm\_00032 :** 

*SWS Item* **ECUC\_Csm\_00034 :**  *Name* CsmQueueSize *Parent Container* CsmQueue

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Container Name* CsmQueue

*Description* Container for CSM queue configurations

*Container Name Multiplicity Scope / Dependency* 

*Container Name* CsmQueues

CsmQueue 1..\*

CsmRandomGenerate 0..1 Configurations of RandomGenerate primitives CsmSecureCounter 0..1 Configurations of SecureCounter primitives CsmSignatureGenerate 0..1 Configurations of SignatureGenerate primitives CsmSignatureVerify 0..1 Configurations of SignatureVerify primitives

configuration.

A queue has two tasks:

2. refer to channel which shall be used

*Description* Size of the CsmQueue. If jobs cannot be processed by the underlying

If the queue is full, the next job will be rejected.

*Pre-compile time* X All Variants

busy and

A queue has two tasks:

hardware is busy and

2. refer to channel which shall be used

as a symbolic name for the identifier of a queue configuration.

Container for configuration of a CSM queue. The container name serves

1. queue jobs which cannot be processed since the underlying hardware is

hardware since the hardware is busy, the jobs stay in the prioritized queue.

188 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

Container for configuration of a CSM hash. The container name serves as a symbolic name for the identifier of a key

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

configuration.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Refers to the underlying Crypto Interface channel.

*Type* Symbolic name reference to [ CryIfChannel ]

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-188-0"></span>*No Included Containers* 

10.2.10 **CsmHash**

*Configuration Parameters* 

*Included Containers* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* CsmHash

CsmHashConfig 1

<span id="page-188-1"></span>10.2.11 **CsmHashConfig**

*SWS Item* **ECUC\_Csm\_00038 :**  *Name* CsmHashAlgorithmFamily

*Type* EcucEnumerationParamDef

*Parent Container* CsmHashConfig

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00021 :** 

*SWS Item* **ECUC\_Csm\_00036 :**  *Container Name* CsmHashConfig

*Description* Container for Hash Configurations

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00033 :**  *Name* CsmChannelRef *Parent Container* CsmQueue

189 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Description* Container for configuration of a CSM hash. The container name serves as

a symbolic name for the identifier of a key configuration.

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmHashAlgorithmFamily.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00128 :** 

*Type* EcucStringParamDef

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00131 :**  *Name* CsmHashAlgorithmMode

*Type* EcucEnumerationParamDef

*Parent Container* CsmHashConfig

*Multiplicity* 1

*Name* CsmHashAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

190 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This is the second name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmHashAlgorithmSecondaryFamilyCustom

*Default value* CRYPTO\_ALGOMODE\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00132 :** 

*Type* EcucStringParamDef

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00181 :** 

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00129 :** 

*Parent Container* CsmHashConfig

*Parent Container* CsmHashConfig

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* CsmHashAlgorithmSecondaryFamily

*Name* CsmHashAlgorithmModeCustom

*Description* Name of the custom primitive mode.

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

191 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is set as CsmHashAlgorithmSecondaryFamily.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input data length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00040 :**  *Name* CsmHashDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmHashConfig

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00039 :**  *Name* CsmHashProcessing *Parent Container* CsmHashConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00130 :** 

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 0..1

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

*Class* 

*Class*

*Type* EcucStringParamDef

192 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Container for configuration of a CSM mac generation interface.

The container name serves as a symbolic name for the

identifier of a MAC generation interface.

Container for configuration of a CSM mac generation interface. The container name serves as a symbolic name for the identifier of a MAC

*Name* CsmHashResultLength *Parent Container* CsmHashConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

10.2.12 **CsmMacGenerate**

CsmMacGenerateConfig 1

<span id="page-192-1"></span>10.2.13 **CsmMacGenerateConfig**

*SWS Item* **ECUC\_Csm\_00188 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00041 :**  *Container Name* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00022 :**  *Container Name* CsmMacGenerate

*Multiplicity Configuration* 

<span id="page-192-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Class* 

*Description* Size of the output hash length in bytes

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configurations of MacGenerate primitives

generation interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Container Name Multiplicity Scope / Dependency* 

193 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x16 CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

if CRYPTO\_ALGOFAM\_CUSTOM is used as

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CsmMacGenerateAlgorithmFamily

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00133 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00044 :** 

*Type* EcucIntegerParamDef

*Parent Container* CsmMacGenerateConfig *Description* Size of the MAC key in bytes

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family,

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmMacGenerateAlgorithmKeyLength

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

194 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Range* 1 .. 4294967295

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00189 :** 

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00136 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00134 :** 

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmModeCustom

*Name* CsmMacGenerateAlgorithmMode

*Default value* -- *Post-Build Variant Value* false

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

*Class* 

195 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Name* CsmMacGenerateAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmMacGenerateAlgorithmSecondaryFamilyCustom

*Description* This is the second name of the custom algorithm family, if

CRYPTO\_ALGOFAM\_CUSTOM is set as CsmHashAlgorithmSecondaryFamilyCustom.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00135 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00137 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateDataMaxLength

*Description* Max size of the input data length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CsmMacGenerateConfig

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

196 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Csm\_00046 :** 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Name* CsmMacGenerateProcessing *Parent Container* CsmMacGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00138 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00023 :**  *Container Name* CsmMacVerify

*Description* Configurations of MacVerify primitives

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

<span id="page-196-0"></span>*No Included Containers* 

10.2.14 **CsmMacVerify**

CsmMacVerifyConfig 1

*Configuration Parameters* 

*Included Containers* 

*Name* CsmMacGenerateResultLength *Parent Container* CsmMacGenerateConfig

*Description* Size of the output MAC length in bytes

*Range* CSM\_ASYNCHRONOUS --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback.

197 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM MAC verification

the identifier of a MAC generation interface

interface. The container name serves as a symbolic name for

Container for configuration of a CSM MAC verification interface. The container name serves as a symbolic name for the identifier of a MAC

<span id="page-197-0"></span>10.2.15 **CsmMacVerifyConfig**

*SWS Item* **ECUC\_Csm\_00051 :** 

*Parent Container* CsmMacVerifyConfig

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

*SWS Item* **ECUC\_Csm\_00049 :**  *Container Name* CsmMacVerifyConfig

*Name* CsmMacVerifyAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00139 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* --

*Name* CsmMacVerifyAlgorithmFamilyCustom

generation interface

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_AES 0x14

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x07 CRYPTO\_ALGOMODE\_CUSTOM 0xFF

198 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm family used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Value Configuration Class Pre-compile time* X All Variants

*minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00195 :** 

*Parent Container* CsmMacVerifyConfig

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* CsmMacVerifyAlgorithmMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00194 :** 

*Parent Container* CsmMacVerifyConfig

*Multiplicity* 0..1

*Name* CsmMacVerifyAlgorithmModeCustom

*SWS Item* **ECUC\_Csm\_00193 :**

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyAlgorithmKeyLength

*Description* Size of the MAC key in bytes

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Class* 

*Class* 

199 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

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

CRYPTO\_ALGOFAM\_CUSTOM is set as CsmMacVerifyAlgorithmSecondaryFamily

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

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

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00142 :** 

*Name* CsmMacVerifyCompareLength

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Name* CsmMacVerifyAlgorithmSecondaryFamily

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Multiplicity Configuration* 

*Class* 

200 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00054 :**  *Name* CsmMacVerifyProcessing *Parent Container* CsmMacVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*No Included Containers* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00056 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyDataMaxLength

*Multiplicity Configuration* 

*Class* 

*Class* 

*Description* Size of the input MAC length, that shall be verified, in BITS

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Max size of the input data length, for whichs MAC shall be verified, in bytes

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback.

*Value Configuration Class Pre-compile time* X All Variants

201 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

an encryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-201-0"></span>10.2.16 **CsmEncrypt**

*Configuration Parameters* 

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

*SWS Item* **ECUC\_Csm\_00024 :** 

*Description* Configurations of Encryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Container Name* CsmEncrypt

CsmEncryptConfig 1

<span id="page-201-1"></span>10.2.17 **CsmEncryptConfig**

*SWS Item* **ECUC\_Csm\_00182 :**  *Name* CsmEncryptAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00143 :** 

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* --

*Name* CsmEncryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

*Parent Container* CsmEncryptConfig

*SWS Item* **ECUC\_Csm\_00057 :**  *Container Name* CsmEncryptConfig

202 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmEncryptAlgorithmFamily.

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

*maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00060 :**  *Name* CsmEncryptAlgorithmMode

*Type* EcucEnumerationParamDef

*Parent Container* CsmEncryptConfig

*Multiplicity* 1

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Variant Value* false

*SWS Item* **ECUC\_Csm\_00191 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*Class* 

*Class* 

203 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Class Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the custom secondary algorithm family used for the crypto service

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmEncryptAlgorithmSecondaryFamilyCustom

*Pre-compile time* X All Variants

scope: local

*SWS Item* **ECUC\_Csm\_00153 :** 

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

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmSecondaryFamily

*Name* CsmEncryptAlgorithmModeCustom

*Scope / Dependency* 

*Class* 

204 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00061 :**  *Name* CsmEncryptProcessing *Parent Container* CsmEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00147 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Name* CsmEncryptResultMaxLength

*Description* Max size of the output cipher length in bytes

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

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

*Class* 

*SWS Item* **ECUC\_Csm\_00146 :**  *Name* CsmEncryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

205 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00025 :** 

*Description* Configurations of Decryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Container Name* CsmDecrypt

CsmDecryptConfig 1

<span id="page-205-1"></span>10.2.19 **CsmDecryptConfig**

*SWS Item* **ECUC\_Csm\_00066 :**  *Name* CsmDecryptAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* CsmDecryptConfig

*SWS Item* **ECUC\_Csm\_00064 :**  *Container Name* CsmDecryptConfig

<span id="page-205-0"></span>*No Included Containers* 

10.2.18 **CsmDecrypt**

*Configuration Parameters* 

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

*Scope / Dependency*  *Link time* -- *Post-build time* --

an decryption interface.

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

206 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00148 :** 

*Parent Container* CsmDecryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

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

*SWS Item* **ECUC\_Csm\_00067 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*Class* 

*Class* 

*Name* CsmDecryptAlgorithmFamilyCustom

*Description* Name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

used as CsmDecryptAlgorithmFamily.

207 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_XTS 0x06

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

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

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmDecryptAlgorithmSecondaryFamilyCustom

*Pre-compile time* X All Variants

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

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

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptAlgorithmSecondaryFamily

*Name* CsmDecryptAlgorithmModeCustom

208 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Name of the custom secondary algorithm family used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input ciphertext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00069 :**  *Name* CsmDecryptProcessing *Parent Container* CsmDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00155 :** 

*Parent Container* CsmDecryptConfig

*Multiplicity* 0..1

*Name* CsmDecryptResultMaxLength

*Description* Max size of the output plaintext length in bytes

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 0..1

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

*SWS Item* **ECUC\_Csm\_00154 :**  *Name* CsmDecryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Class* 

*Class* 

209 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Pre-compile time* X All Variants

an encryption interface.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configuration of AEAD encryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-209-0"></span>10.2.20 **CsmAEADEncrypt**

CsmAEADEncryptConfig 1

<span id="page-209-1"></span>10.2.21 **CsmAEADEncryptConfig**

*SWS Item* **ECUC\_Csm\_00074 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00072 :**  *Container Name* CsmAEADEncryptConfig

*Name* CsmAEADEncryptAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00026 :**  *Container Name* CsmAEADEncrypt

*Multiplicity Configuration* 

*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

210 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM is used as

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CsmAEADEncryptAlgorithmFamily.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptAlgorithmKeyLength

*Description* Size of the AEAD encryption key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00184 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00076 :** 

*Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

*Name* CsmAEADEncryptAlgorithmMode

*SWS Item* **ECUC\_Csm\_00075 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Parent Container* CsmAEADEncryptConfig

*Name* CsmAEADEncryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

211 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

CRYPTO\_ALGOMODE\_GCM 0x07

*Link time* --

*Class Post-build time* --

*Name* CsmAEADEncryptAlgorithmModeCustom

scope: local

*SWS Item* **ECUC\_Csm\_00187 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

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

*Parent Container* CsmAEADEncryptConfig

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptAssociatedDataMaxLength

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptCiphertextMaxLength

*Description* Max size of the output ciphertext length in bytes

*Description* Max size of the input associated data length in bytes

*Value* 

*Class* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

212 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADEncryptPlaintextMaxLength

*Description* Max size of the input plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00077 :** 

*Name* CsmAEADEncryptProcessing *Parent Container* CsmAEADEncryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00161 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Name* CsmAEADEncryptTagLength *Parent Container* CsmAEADEncryptConfig

*Description* Size of the output Tag length in bytes

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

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

*Class* 

*SWS Item* **ECUC\_Csm\_00158 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADEncryptConfig

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback

213 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used for that encryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the queue used for that encryption primitive.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configuration of AEAD decryption primitives

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-213-0"></span>*No Included Containers* 

*Configuration Parameters* 

CsmAEADDecryptConfig 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

10.2.22 **CsmAEADDecrypt**

*SWS Item* **ECUC\_Csm\_00027 :**  *Container Name* CsmAEADDecrypt

*Class* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00156 :**  *Name* CsmAEADEncryptQueueRef *Parent Container* CsmAEADEncryptConfig

*Type* Reference to [ CsmQueue ]

*SWS Item* **ECUC\_Csm\_00157 :**  *Name* CsmAEADEncryptKeyRef *Parent Container* CsmAEADEncryptConfig

*Type* Reference to [ CsmKey ]

214 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

an decryption interface.

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM is used as

*Pre-compile time* X All Variants

CsmAEADDecryptAlgorithmFamily.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptAlgorithmKeyLength

*Description* Size of the AEAD decryption key in bytes

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-214-0"></span>10.2.23 **CsmAEADDecryptConfig**

*SWS Item* **ECUC\_Csm\_00082 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00185 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00083 :** 

*Parent Container* CsmAEADDecryptConfig

*Parent Container* CsmAEADDecryptConfig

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

*SWS Item* **ECUC\_Csm\_00080 :**  *Container Name* CsmAEADDecryptConfig

*Name* CsmAEADDecryptAlgorithmFamily

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Name* CsmAEADDecryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

215 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_GCM 0x07

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptAssociatedDataMaxLength

*Description* Max size of the input associated data length in bytes

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

*Name* CsmAEADDecryptAlgorithmModeCustom

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00084 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00186 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Csm\_00163 :** 

*Type* EcucIntegerParamDef

*Parent Container* CsmAEADDecryptConfig

*Parent Container* CsmAEADDecryptConfig

*Name* CsmAEADDecryptAlgorithmMode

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

*Class* 

216 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptCiphertextMaxLength

*Description* Max size of the input ciphertext in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmAEADDecryptPlaintextMaxLength

*Description* Size of the output plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Range* 1 .. 4294967295

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00085 :** 

*Name* CsmAEADDecryptProcessing *Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant* false

*SWS Item* **ECUC\_Csm\_00165 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00162 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

217 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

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

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Csm\_00164 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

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

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00086 :**  *Name* CsmAEADDecryptKeyRef *Parent Container* CsmAEADDecryptConfig

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Name* CsmAEADDecryptTagLength *Parent Container* CsmAEADDecryptConfig

*Description* Size of the input Tag length in BITS

*Value Multiplicity Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

218 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for

the identifier of signature generation interface.

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for the identifier of signature

<span id="page-218-0"></span>*No Included Containers* 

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

10.2.24 **CsmSignatureGenerate**

*SWS Item* **ECUC\_Csm\_00028 :**  *Container Name* CsmSignatureGenerate

<span id="page-218-1"></span>10.2.25 **CsmSignatureGenerateConfig**

*Container Name* CsmSignatureGenerateConfig

*Name* CsmSignatureGenerateAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00087 :** 

*Description* Configurations of SignatureGenerate primitives

1

generation interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x15

*Name* CsmSignatureGenerateAlgorithmFamilyCustom

*Container Name Multiplicity Scope / Dependency* 

219 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x16 CRYPTO\_ALGOFAM\_ED25519 0x14 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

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

220 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Post-build time* --

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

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

221 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

service. This is the second name of the custom algorithm family, if

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is set as

CsmSignatureGenerateAlgorithmSecondaryFamily.

*Name* CsmSignatureGenerateAlgorithmSecondaryFamilyCustom

*Multiplicity Configuration Pre-compile time* X All Variants

*Class Link time* --

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00092 :** 

*Name* CsmSignatureGenerateProcessing *Parent Container* CsmSignatureGenerateConfig

*Range* CSM\_ASYNCHRONOUS --

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Csm\_00090 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureGenerateKeyLength *Parent Container* CsmSignatureGenerateConfig

*Description* Size of the signature generate key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Multiplicity Configuration* 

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

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureGenerateDataMaxLength

*Parent Container* CsmSignatureGenerateConfig *Description* Size of the input data length in bytes

222 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for

the identifier of signature verification interface.

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for the identifier of signature

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Csm\_00170 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

10.2.26 **CsmSignatureVerify**

*SWS Item* **ECUC\_Csm\_00029 :**  *Container Name* CsmSignatureVerify

<span id="page-222-1"></span>10.2.27 **CsmSignatureVerifyConfig**

*SWS Item* **ECUC\_Csm\_00094 :**  *Container Name* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyAlgorithmFamily

*Multiplicity Configuration* 

<span id="page-222-0"></span>*No Included Containers* 

*Configuration Parameters* 

CsmSignatureVerifyConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*SWS Item* **ECUC\_Csm\_00096 :** 

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureGenerateResultLength *Parent Container* CsmSignatureGenerateConfig

*Description* Size of the output signature length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configurations of SignatureVerify primitives

verification interface.

the most significant part of the algorithm.

*Container Name Multiplicity Scope / Dependency* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

223 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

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

scope: local

*SWS Item* **ECUC\_Csm\_00171 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00098 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

*Name* CsmSignatureVerifyAlgorithmMode

*Parent Container* CsmSignatureVerifyConfig

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x15

*Name* CsmSignatureVerifyAlgorithmFamilyCustom

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x16 CRYPTO\_ALGOFAM\_ED25519 0x14 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as CsmSignatureVerifyAlgorithmFamily.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

224 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* -- *Value Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0B CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0A

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Name* CsmSignatureVerifyAlgorithmSecondaryFamily

*Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00174 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00172 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyAlgorithmModeCustom

*Class* 

*Class* 

*Scope / Dependency* 

225 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

service. This is the name of the custom algorithm family, if

*Link time* -- *Post-build time* --

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmSignatureVerifyAlgorithmFamily.

*Pre-compile time* X All Variants

*Description* Size of the input data length, for whichs signature shall be verified, in bytes

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureVerifyAlgorithmSecondaryFamilyCustom

*Value* 

*Class* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00173 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00175 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyDataMaxLength

*SWS Item* **ECUC\_Csm\_00176 :**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyCompareLength

*Parent Container* CsmSignatureVerifyConfig

226 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Description* Size of the input data length, for whichs signature shall be verified, in bytes

*Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00099 :** 

*Name* CsmSignatureVerifyProcessing *Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

<span id="page-226-0"></span>scope: local

10.2.28 **CsmSecureCounter**

*SWS Item* **ECUC\_Csm\_00030 :**  *Container Name* CsmSecureCounter

*Description* Configurations of SecureCounter primitives

*Range* CSM\_ASYNCHRONOUS --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*SWS Item* **ECUC\_Csm\_00192 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmSignatureVerifyKeyLength *Parent Container* CsmSignatureVerifyConfig

*Description* Size of the signature verify key in bytes

227 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM counter. The container name serves as a symbolic name for the identifier of a secure

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of

counter configuration.

*Description* Container for configuration of a CSM counter. The container name serves

*Pre-compile time* X All Variants

*Description* This parameter refers to the queue used for that secure counter

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configurations of RandomGenerate primitives

*Container Name Multiplicity Scope / Dependency* 

as a symbolic name for the identifier of a secure counter configuration.

*Container Name Multiplicity Scope / Dependency* 

CsmSecureCounterConfig 1

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-227-1"></span>*No Included Containers* 

*Configuration Parameters* 

CsmRandomGenerateConfig 1

*Included Containers* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

10.2.30 **CsmRandomGenerate**

*SWS Item* **ECUC\_Csm\_00031 :**  *Container Name* CsmRandomGenerate

<span id="page-227-2"></span>10.2.31 **CsmRandomGenerateConfig**

*SWS Item* **ECUC\_Csm\_00103 :** 

*Container Name* CsmRandomGenerateConfig

<span id="page-227-0"></span>10.2.29 **CsmSecureCounterConfig**

*SWS Item* **ECUC\_Csm\_00101 :**  *Container Name* CsmSecureCounterConfig

*SWS Item* **ECUC\_Csm\_00102 :** 

*Name* CsmSecureCounterQueueRef *Parent Container* CsmSecureCounterConfig

*Type* Reference to [ CsmQueue ]

228 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Container for configuration of a CSM random generator. The container

a random generator configuration.

name serves as a symbolic name for the identifier of a random generator

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x16 CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

configuration.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00177 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* --

*Parent Container* CsmRandomGenerateConfig

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00105 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

*Name* CsmRandomGenerateAlgorithmFamily

229 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmRandomAlgorithmFamily

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmRandomGenerateAlgorithmFamilyCustom

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as CsmRandomGenerateAlgorithmFamily.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Name* CsmRandomGenerateAlgorithmModeCustom

*regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00107 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00180 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmMode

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

*Class* 

230 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00178 :** 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00179 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00108 :** 

*Name* CsmRandomGenerateProcessing *Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

*Range* CSM\_ASYNCHRONOUS --

*Parent Container* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmRandomGenerateAlgorithmSecondaryFamilyCustom

*Description* Name of the custom secondary algorithm family used for the crypto

RandomAlgorithmSecondaryFamily.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines how the interface shall be used for that primitive. Synchronous

CSM\_SYNCHRONOUS --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM is set as Csm

*Pre-compile time* X All Variants

service. This is the second name of the custom algorithm family, if

processing returns with the result while asynchronous processing returns without processing the job. The caller will be notified by the corresponding callback

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

231 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Class Post-build time* --

*Name* CsmRandomGenerateResultLength *Parent Container* CsmRandomGenerateConfig

*Description* Size of the random generate key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Container for callback function configurations

*Description* Container for configuration of a callback function

*Container Name Multiplicity Scope / Dependency* 

scope: local

*SWS Item* **ECUC\_Csm\_00106 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

10.2.32 **CsmCallbacks**

*Configuration Parameters* 

10.2.33 **CsmCallback**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00008 :**  *Container Name* CsmCallbacks

*SWS Item* **ECUC\_Csm\_00109 :** 

*SWS Item* **ECUC\_Csm\_00110 :**  *Name* CsmCallbackFunc *Parent Container* CsmCallback

*Container Name* CsmCallback

*Multiplicity Configuration* 

<span id="page-231-0"></span>*No Included Containers* 

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-231-1"></span>CsmCallback 0..\* Container for configuration of a callback function

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

232 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Callback function to be called if an asynchronous operation has finished.

The corresponding job has to be configured to be processed

*Pre-compile time* X All Variants

asynchronously.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Identifier of the callback function. The set of actually configured identifiers

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

shall be consecutive and gapless.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-232-0"></span>**10.3Published Information**

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Csm\_00111 :**  *Name* CsmCallbackId *Parent Container* CsmCallback

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Class* 

*Class* 

*Type* EcucFunctionNameDef

233 of 233 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -