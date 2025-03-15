Client-Server-Interfaces Csm<Service>\_{Config} corrected CS interfaces removal of references to CryptoAbstractionLibrary

formats

concept

(Crypto)

interfaces

obsolete

improvements

improvements Editorial changes

Added definition for asymmetric key

Error fixing and consistency

 Introduced crypto job concept Introduced key management

Changed return type from

all API functions

 Removed Cry\_XXX functions from the Csm and introduced two new layers in the crypto stack: Crypto Interface (CryIf) and Crypto Driver

Csm\_ReturnType to Std\_Types in

Added detailed description of RTE

Debugging support marked as

Error fixing and consistency

1 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Crypto Service

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 402

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Obsolete configuration elements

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

removed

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

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

3 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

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

7 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-7-1"></span>SW Software

**2.1 Glossary of Terms**

*Terms: Description:*

Crypto Driver

Object

DET Default Error Tracer

HSM Hardware Security Module

SHE Security Hardware Extension

*Abbreviation / Acronym:*

Acronyms and abbreviations, which have a local scope and therefore are not

contained in the AUTOSAR glossary [\[13\]](#page-9-1), are listed in this chapter.

AEAD Authenticated Encryption with Associated Data

8 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

The key types are typically pre-configured by the vendor of the

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive,

it shall cancel all previous requests perform necessary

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

initializations and checks if the crypto primitive can be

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

9 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

[15] Specification of the Crypto Interface AUTOSAR\_SWS\_CryptoInterface.pdf

AUTOSAR\_SRS\_CryptoStack.pdf

[13] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

[11] Specification of C Implementation Rules AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input Documents** 

10 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

[16] Specification of the Crypto Driver AUTOSAR\_SWS\_CryptoDriver.pdf

**3.2 Related standards and norms**

<span id="page-10-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

**3.3 Related specification**

[17] General Specification of Basic Software Modules

<span id="page-10-1"></span>[18] IEC 7498-1 The Basic Model, IEC Norm, 1994

General), which is also valid for Crypto Service Manager.

required specification for Crypto Service Manager.

11 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-11-0"></span>**4 Constraints and Assumptions**

**4.2 Applicability to Car Domains**

**4.3 Security Implications**

Some type definitions of CSM start with the Prefix "CRYPTO\_" which will violate SRS\_BSW\_00305. This will be harmonized in release 4.3.1. Nevertheless due to the

There is no user management in place, which prevents non-authorized access on any of CSM's services. This means, that if any access protection is needed such must be implemented by the application and the served (by CSM) cryptographic

library modules; access protection is not target of the CSM.

<span id="page-11-2"></span>constraint [constr\_1050] part 1 the ports are still consider to be compatible.

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-11-3"></span>n.a.

12 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other Modules**

⌋(SRS\_CryptoStack\_00082)

⌋(SRS\_CryptoStack\_00082)

service.

⌋()

<span id="page-12-1"></span>exchange, etc.

**5.1 File Structure**

<span id="page-12-2"></span>5.1.1 **Code File Structure**

**[SWS\_Csm\_00001]** ⌈The CSM shall be able to access the cryptographic interface (CRYIF), which is implemented according to the cryptographic interface specification.

**[SWS\_Csm\_00506]** ⌈The CSM module shall use the interfaces of the CRYIF with the

The incorporated cryptographic library modules or hardware extensions of the Crypto Driver provide the cryptographic routines, e.g. SHA-1, RSA, AES, Diffie-Hellman key-

underlying Crypto Drivers (CRYPTO) to calculate the result of a cryptographic

**[SWS\_Csm\_00002]** ⌈The code file structure shall not be defined within this specification completely. The CSM module shall consist of the following parts:

13 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00073, SWS\_Csm\_00970,

SWS\_Csm\_00073, SWS\_Csm\_00970,

SWS\_Csm\_00951, SWS\_Csm\_00953,

SWS\_Csm\_00646

SWS\_Csm\_00646

SWS\_Csm\_00971

SWS\_Csm\_00971

SWS\_Csm\_00479

SWS\_Csm\_00705

SWS\_Csm\_00646

SWS\_Csm\_00479

SWS\_Csm\_01012

SWS\_Csm\_00022

SWS\_Csm\_00959

SWS\_Csm\_00959

SWS\_Csm\_01543

<span id="page-13-0"></span>**6 Requirements Traceability**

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

14 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00984, SWS\_Csm\_00989

SWS\_Csm\_00984, SWS\_Csm\_00989

SWS\_Csm\_00992, SWS\_Csm\_00996

SWS\_Csm\_00001, SWS\_Csm\_00032,

SWS\_Csm\_01089, SWS\_Csm\_91004

SWS\_Csm\_01088, SWS\_Csm\_91012

SWS\_Csm\_00073, SWS\_Csm\_00802, SWS\_Csm\_00803, SWS\_Csm\_00902, SWS\_Csm\_00903, SWS\_Csm\_00912, SWS\_Csm\_00922, SWS\_Csm\_00923, SWS\_Csm\_00927, SWS\_Csm\_00928,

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

15 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

SWS\_Csm\_00930, SWS\_Csm\_00934, SWS\_Csm\_00935, SWS\_Csm\_00936, SWS\_Csm\_00943, SWS\_Csm\_00946, SWS\_Csm\_01042, SWS\_Csm\_01074, SWS\_Csm\_01075, SWS\_Csm\_01077, SWS\_Csm\_01078, SWS\_Csm\_01079, SWS\_Csm\_01906, SWS\_Csm\_01910, SWS\_Csm\_01915, SWS\_Csm\_01920, SWS\_Csm\_01921, SWS\_Csm\_01922, SWS\_Csm\_01923, SWS\_Csm\_01924, SWS\_Csm\_01925, SWS\_Csm\_01926, SWS\_Csm\_01927, SWS\_Csm\_01928, SWS\_Csm\_09000, SWS\_Csm\_91023, SWS\_Csm\_91051, SWS\_Csm\_91052, SWS\_Csm\_91053, SWS\_Csm\_91054, SWS\_Csm\_91055, SWS\_Csm\_91056, SWS\_Csm\_91057, SWS\_Csm\_91058, SWS\_Csm\_91059, SWS\_Csm\_91060, SWS\_Csm\_91061, SWS\_Csm\_91062

SWS\_Csm\_00934, SWS\_Csm\_01042, SWS\_Csm\_91023, SWS\_Csm\_91062

SWS\_Csm\_01069, SWS\_Csm\_91001

SWS\_Csm\_01010

SWS\_Csm\_00956

SWS\_Csm\_01905

SWS\_Csm\_00186

16 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

SRS\_Csm\_00066 - SWS\_Csm\_00691, SWS\_Csm\_00728,

SRS\_CryptoStack\_00906 - SWS\_Csm\_00947 SRS\_CryptoStack\_01076 - SWS\_Csm\_01083

SRS\_CrytptoStack\_00029 - SWS\_Csm\_00959 SRS\_CrytptoStack\_00031 - SWS\_Csm\_01036

Initialization functions

SWS\_BSW\_00216 - SWS\_Csm\_01085

configuration

<span id="page-16-0"></span>**7 Functional specification**

**AUTOSAR Layered View with CSM**

basic software modules.

<span id="page-16-2"></span>**7.2 General Behavior**

over the CRYIF.

<span id="page-16-1"></span>**7.1 Basic Architecture Guidelines**

<span id="page-16-3"></span>**AUTOSAR Layered View [\[2\].](#page-9-2)**

17 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00941]** ⌈A job is an instance of a configurated cryptographic primitive.

The starting point for the description of the design of the CSM module is the

[AUTOSAR Layered View.](#page-16-3) The Service Layer is the highest layer of the Basic Software. Its task is to provide basic services for application and basic software modules, i.e. it offers the most relevant functionalities for application software and

and functionalities of the CSM module in the following sections.

AUTOSAR Layered Software Architecture (see Figure [AUTOSAR Layered View\)](#page-16-3). The description of the CSM module architecture on the basis of the AUTOSAR layered software architecture shall help to understand the specification of interfaces

The architecture of AUTOSAR consists of several layers which can be seen in Figure

CSM is a service that provides cryptography functionality, based on a crypto driver which relies on a software library or on a hardware module. Also, mixed setups with multiple crypto drivers are possible. The CSM accesses the different CryptoDrivers

⌋()

time. ⌋()

jobs.

⌋()

<span id="page-17-0"></span>⌋()

⌋(SRS\_CryptoStack\_00009)

return value CRYPTO\_E\_BUSY.

7.2.1 **Normal Operation**

⌋(SRS\_CryptoStack\_00084)

**[SWS\_Csm\_00024]** ⌈

these states, i.e. in the Crypto Driver.

processing of the jobs via a state machine.

18 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

19 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

constant structure of type .

20 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Channels may hold jobs of both asynchronous and synchronous processing type. If

so, a synchronous job might not be accepted for processing although its job's priority

**[SWS\_Csm\_91007]** ⌈ If a synchronous job is issued and the priority is less than the

By pausing calls to the CSM main function with e.g. critical sections during calling the synchronous jobs, it can be ensured, that synchronous jobs can be processed in a row without having to wait for asynchronous jobs in between if they have a high enough priority. Also consider disabling queueing in the Crypto Driver Object to

synchronous jobs, the priorities of the synchronous jobs have to be smaller than the

**[SWS\_Csm\_00036]** ⌈If the asynchronous interface is used, the interface functions shall only hand over the necessary information to the underlying Crypto Stack

**[SWS\_Csm\_00039]** ⌈The users of the CSM shall be notified when a requested cryptographic service has been processed by calling the callback function from the

The CSM provides two services: (1) the crypto services itself and (2) key

As the underlying Crypto Driver can have its own queue, it can not always be ensured that the highest priority job provided by the application is processed next.

highest priority available in the queue, the CSM shall return E\_BUSY.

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

<span id="page-20-0"></span>⌋()

21 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

[SWS\_Crypto\_00073] of the Crypto Driver specification.

one time, to feed the job's crypto primitive with input data.

22 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**7.2.2.2.2 Queuing**

The size of the queue is configurable.

encrypt, decrypt, sign or verify data.

queue in Crypto Driver, too.

Driver Object queue.

processed as next one.

derived as follows:

23 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Figure 7.1 AUTOSAR Layered View with channels

Figure 7.1 illustrates an AUTOSAR Layered View with channels. In this example, there is a HSM with two Crypto Driver Objects (HW-AES and HW-RSA), each of them has an own channel. Each channel is connected to a CSM queue and a Crypto

In this case, both Crypto Driver Objects are processing a crypto job (AES-high and RSA) each, while the queue of the Crypto Driver Object contains one more job (AES-

Other scenarios with the same setup (without jobs in process or in queues) can be

low). If the HW-AES of the HSM finished the AES-high job, AES-low job will be

It will be assumed, that a new job of an application calls RSA.

The CSM may have several queues, where the jobs are lining up depending on their priority, to process multiple cryptographic requests. The path from a CSM queue via the CryIf to a Crypto Driver Object is called a *channel*. Each queue of the CSM is mapped to one channel to access the crypto primitives of the Crypto Driver Object.

To optimize the hardware usage of the Crypto Driver Object, there is optionally a

A Crypto Driver Object represents an instance of an independent crypto "device" (hardware or software, e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where users are able to

If the Crypto Driver Object of the RSA is not busy, the job will be processed

 If the Crypto Driver Object of the RSA is busy, but the queue of the Crypto Driver Object is not full, the job will be listed into that queue in order of its priority. As soon as the Crypto Driver Object is free, the job with the highest

 If the Crypto Driver Object of the RSA is busy and the queue of the Crypto Driver Object is full, the job will be stored in the CSM queue in order of its

If the Crypto Driver Object of the RSA is busy and the queue of the Crypto

**[SWS\_Csm\_00944]** ⌈The CsmQueues shall sort the jobs according to the configured

**[SWS\_Csm\_00945]** ⌈The Csm\_<Service>() function shall behave as shown in

Driver Object as well as the CSM queue are full, the CSM rejects the request. If the Crypto Driver Object of the RSA is active, the job is already started in the Crypto Driver and is waiting for either more data to process or the finish

priority from the Crypto Driver Object queue will be executed.

**[SWS\_Csm\_00940]** ⌈It shall be possible to queue CSM jobs in configured

The higher the job priority value, the higher the job's priority.

immediately.

priority.

command.

CsmQueues in the CSM.

diagram SWS\_Csm\_01041.

⌋()

⌋()

⌋()

job's priority.

24 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_01041]**⌈

⌋()

25 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Synchronous job processing and queuing might not be useful. So, if synchronous job processing is chosen, the queue sizes should be "0". However, it is also possible to

If the job has the state "active" the CSM shall assume, that the mapped cryptographic driver instance is currently processing this job and the caller wants to continue with the operation (e.g. feeding more data using "update"). The plausibility check has to

use channels (including queues) with synchronous and asynchronous jobs.

be performed in the cryptographic driver instance.

The queued jobs can be passed to the CRYIF in the Csm\_MainFunction().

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

26 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

Seed CRYPTO\_KE\_KEYGENERATE\_SEED 16

State CRYPTO\_KE\_RANDOM\_SEED\_STATE <sup>3</sup>

Algorithm CRYPTO\_KE\_RANDOM\_ALGORITHM 4

Init Vector CRYPTO\_KE\_CIPHER\_IV 5

(SHE) CRYPTO\_KE\_CIPHER\_PROOF <sup>6</sup>

Material CRYPTO\_KE\_CIPHER\_2NDKEY <sup>7</sup>

**[SWS\_Csm\_00954]** ⌈A key consists of one or more key elements.

for random number generation, or the proof of the SHE standard.

Keys, i.e. the corresponding key IDs have symbolic names given by the

*key element Name:*

AUTOSAR CP Release 4.4.0

*key element ID:*

*Mandatory:*

Algorithm CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM 12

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

Password CRYPTO\_KE\_KEYDERIVATION\_PASSWORD 1 x

Material CRYPTO\_KE\_KEYGENERATE\_KEY <sup>1</sup> <sup>x</sup>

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

27 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

(BER coding) with identification. The data is provided in binary form, not, e.g. as a BASE64

coding) with identification. The data is provided in binary form, not, e.g. as a BASE64 string.

(BER coding). The key material is provided in binary form, not, e.g. as a BASE64 string.

coding). The key material is provided in binary

form, not, e.g. as a BASE64 string.

+ … + x<sup>1</sup> \* 256 + x0. where 0 <= x<sup>i</sup> < 256.

(M1+M2+M3) and (M4+M5).

string.

CRYPTO\_KE\_FORMAT\_BIN\_OCTET Key provided as octet value in binary form<sup>1</sup>

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PRIVATEKEY Private key material in ASN.1 coded form

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_X509\_V3 TBD CRYPTO\_KE\_FORMAT\_BIN\_CERT\_CVC TBD

+ xxLen–2 \* 256xLen–2

Let the Octet Xi have the integer value xxLen-i for 1 <= i <= xLen. The octet is then

interferences with future extended versions of the Crypto Stack.

7.2.2.4 **Redirection of Input and/or Output of Crypto Jobs**

therefore can not be configured like a primitive.

processed and E\_NOT\_OK shall be returned.

x = x xLen–1 \* 256xLen–1

X = X1 X<sup>2</sup> .. XxLen

part of the ASN.1 description. ⌋ (SRS\_CryptoStack\_00008)

⌋()

Note:

runtime.

⌋()

⌋()

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS Combined input/output keys for SHE operation

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY Public key material in ASN.1 coded form (BER

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY Public key material in ASN.1 coded form (BER

A binary Octet is the integer representation in base 256. A large value can be splitted into his factors:

Rationale: An asymmetric key can either be provided with or without identification. The identification is used to uniquely identify the key itself that is provided, so that the key parser can check if the key material is appropriate or not. Without identification, the key material must correspond to the format that is specified for this key. Following IETF standards, the identification of a key is provided as an object identifier (OID) as

**[SWS\_Csm\_00952]** ⌈Vendor specific keyElementIds should start 1000 to avoid

of the key management functions, because they are independent of jobs and

The key elements CRYPTO\_KE\_[…]\_ALGORITHM are used to configure the behavior

**[SWS\_Csm\_91013]** ⌈The input and/or output data of a job can be re-directed to a key element. Which input and output value to which key and its key element is redirected shall be statically configured at compile time and shall not be changed at

**[SWS\_Csm\_91014]** ⌈If an input or output value of a job is re-directed to a key element (CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing) and the corresponding input or output length value is not set to 0, the job shall not be

28 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

.

**[SWS\_Csm\_91015]**⌈If input or output redirection is not used for a job element (no CsmInOutRedirectionRef ECUC\_Csm\_00262 is existing), jobRedirectionInfoRef shall

ECUC\_Csm\_00262 is existing) the jobRedirectionInfoRef shall point to a structure of

The value of redirectionConfig is a bit coded value that is used to indicate, which of the input and output buffers are redirected. If the least significant bit (Bit #0 or 0x01) of redirectionConfig is set the primary input key and its element is redirected and the value of inputKeyId and inputKeyElementId must indicate the element that is used for

secondaryInputBuffer is redirected to the secondary input key is set and the key and

If Bit #4 is set the outputPtr is redirected to the output key element of the output key. Bit #5 indicates the redirection of the secondary output buffer to the secondary key and its key element. If a bit is set to 0 the input or output shall not be redirected to the

Example: A value of redirectionConfig of "00110001" indicates that the input should be gathered from the inputKeyElement of inputKeyId and that the output buffer and secondary output buffer shall be redirected to the outputKeyElement of outputKeyId

*Type of error Related error code Value [hex]*

Buffer is too small for operation CSM\_E\_SMALL\_BUFFER 0x03 keyID is out of range CSM\_E\_PARAM\_HANDLE 0x04

Initialization of CSM module failed CSM\_E\_INIT\_FAILED 0x07

CSM\_E\_PARAM\_POINTER 0x01

CSM\_E\_UNINIT 0x05

CSM\_E\_PROCESSING\_MODE 0x08

key elements must be set, and Bit #2 is used for the tertiary input key. Bit #3 is

be set to NULL\_PTR. If redirection is used element (CsmInOutRedirectionRef

**[SWS\_Csm\_91016]** The structure Crypto\_JobRedirectionInfoType contains information which key elements shall be used for redirection. A bit field called redirectionConfig is provided that indicates which input and/or output value is

input buffer instead of the inputPtr and its length. If Bit #1 is set, the

and secondaryOutputKeyElement of secondaryOutputKeyId.

Crypto\_JobRedirectionInfoType.

⌋()

⌋()

redirected.

reserved for future use.

associated Key Element.

<span id="page-28-0"></span>**7.3 Error Classification**

<span id="page-28-1"></span>7.3.1 **Development Errors**

API request called with invalid

API request called with invalid

⌋(SRS\_CryptoStack\_00086)

API request called before initialization

parameter (Nullpointer)

of CSM module

processing mode

**[SWS\_Csm\_91004]**⌈Development Error Types

29 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-29-0"></span>7.3.2 **Runtime Errors**

<span id="page-29-1"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-29-2"></span>There are no transient faults.

7.3.4 **Production Errors**

**7.4 Error detection**

⌋()

⌋()

is true. ⌋()

CsmDevErrorDetect is true.

⌋(SRS\_CryptoStack\_00087)

when CsmDevErrorDetect is true.

<span id="page-29-3"></span>There are no production errors.

7.3.5 **Extended Production Errors**

<span id="page-29-4"></span>There are no extended production errors.

7.3.3 **Transient Faults**

**[SWS\_Csm\_01089]**⌈Runtime Error Types

*Type of error Related error code Value [hex]*

**[SWS\_Csm\_91008]** ⌈ While the CSM is not initialized and any function of the CSM API is called, except of CSM\_Init() and Csm\_GetVersionInfo(), the operation shall not be performed and CSM\_E\_UNINIT shall be reported to the DET when

corresponding input or output data are not re-directed to a key element, the operation shall not be performed and CSM\_E\_PARAM\_POINTER shall be reported to the DET

**[SWS\_Csm\_91011]** ⌈If a CSM API with a key handle in its interface is called and the key handle (called keyID) is out of range, the operation shall not be performed and CSM\_E\_PARAM\_HANDLE shall be reported to the DET when CsmDevErrorDetect

**[SWS\_Csm\_91012]** ⌈If a CSM API is called with a buffer too small to perform the desired operation, the operation shall not be performed and CSM\_E\_SMALL\_BUFFER

shall be reported to the DET when CsmDevErrorDetect is true.

**[SWS\_Csm\_91009]** ⌈If a pointer to null is passed to an API function and the

Queue overrun CSM\_E\_QUEUE\_FULL 0x01

30 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_01088]** ⌈If a CSM job needs to be queued and the queue is full, the

runtime error CSM\_E\_QUEUE\_FULL shall be reported to the DET.

Note: The indication of an queue overrun is logged as runtime error.

⌋(SRS\_CryptoStack\_00087)

31 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

service is still busy

provided buffer is too small to store the

entropy of the random number generator

<span id="page-31-0"></span>**8 API Specification**

StandardTypes.h shall be imported.

**[SWS\_Csm\_00068]** ⌈Only the standard AUTOSAR types provided by

The Crypto Stack API uses the following extension to Std\_ReturnType:

*Description:* Csm module specific return values for use in Std\_ReturnType.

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

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed because of

The content of the configuration data structure is

result

is exhausted

queue is full

access was denied

writing access failed

key is not available

key size does not match.

counter is overflowed.

Job has been canceled.

uninitialized source key element.

key is invalid.

<span id="page-31-1"></span>**8.1 Imported types**

**[SWS\_Csm\_01069]** ⌈

*Available via:* Csm.h

<span id="page-31-2"></span>⌋ (SRS\_CryptoStack\_00095)

**8.2 Type Definitions**

<span id="page-31-3"></span>8.2.1 **Csm\_ConfigType**

*Name:* Csm\_ConfigType *Type:* Structure

*Range:* implementation

specific

*Description:* Configuration data structure of Csm module

**[SWS\_Csm\_01085]** ⌈

*Available via:* Csm.h

⌋()

32 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

implementation specific.

<span id="page-32-0"></span>⌋ (SWS\_BSW\_00216)

**[SWS\_Csm\_01047]** ⌈

8.2.2 **Crypto\_AlgorithmFamilyType**

*Type:* Enumeration

*Name:* Crypto\_AlgorithmFamilyType

*Range:* CRYPTO\_ALGOFAM\_NOT\_SET 0x00Algorithm family is not set

CRYPTO\_ALGOFAM\_SHA1 0x01SHA1 hash CRYPTO\_ALGOFAM\_SHA2\_224 0x02SHA2-224 hash CRYPTO\_ALGOFAM\_SHA2\_256 0x03SHA2-256 hash CRYPTO\_ALGOFAM\_SHA2\_384 0x04SHA2-384 hash CRYPTO\_ALGOFAM\_SHA2\_512 0x05SHA2-512 hash CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06SHA2-512/224 hash CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07SHA2-512/256 hash CRYPTO\_ALGOFAM\_SHA3\_224 0x08SHA3-224 hash CRYPTO\_ALGOFAM\_SHA3\_256 0x09SHA3-256 hash CRYPTO\_ALGOFAM\_SHA3\_384 0x0aSHA3-384 hash CRYPTO\_ALGOFAM\_SHA3\_512 0x0bSHA3-512 hash CRYPTO\_ALGOFAM\_SHAKE128 0x0c SHAKE128 hash CRYPTO\_ALGOFAM\_SHAKE256 0x0dSHAKE256 hash CRYPTO\_ALGOFAM\_RIPEMD160 0x0e RIPEMD hash CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0f BLAKE-1-256 hash CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10BLAKE-1-512 hash CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11BLAKE-2s-256 hash CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12BLAKE-2s-512 hash

CRYPTO\_ALGOFAM\_3DES 0x13 3DES cipher CRYPTO\_ALGOFAM\_AES 0x14AES cipher CRYPTO\_ALGOFAM\_CHACHA 0x15 ChaCha cipher CRYPTO\_ALGOFAM\_RSA 0x16 RSA cipher

CRYPTO\_ALGOFAM\_SIPHASH 0x1c SipHash CRYPTO\_ALGOFAM\_ECIES 0x1dECIES Cipher

CRYPTO\_ALGOFAM\_ED25519 0x17ED22518 elliptic curve CRYPTO\_ALGOFAM\_BRAINPOOL 0x18Brainpool elliptic curve CRYPTO\_ALGOFAM\_ECCNIST 0x19 NIST ECC elliptic curves CRYPTO\_ALGOFAM\_RNG 0x1b Random Number Generator

CRYPTO\_ALGOFAM\_ECCANSI 0x1eElliptic curve according to

CRYPTO\_ALGOFAM\_ECCSEC 0x1f Elliptic curve according to

CRYPTO\_ALGOFAM\_DRBG 0x20 Random number generator

CRYPTO\_ALGOFAM\_FIPS186 0x21 Random number generator

CRYPTO\_ALGOFAM\_PADDING\_PKCS7 0x22 Cipher padding according

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS 0x23 Cipher padding mode.

ANSI X9.62

according to NIST SP800-

according to FIPS 186.

Fill/verify data with 0, but first bit after the data is 1. Eg. "DATA" & 0x80 &

SECG

90A

to PKCS.7

0x00...

33 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_PBKDF2 0x24Password-Based Key

CRYPTO\_ALGOFAM\_KDFX963 0x25ANSI X9.63 Public Key

CRYPTO\_ALGOFAM\_CUSTOM 0xff Custom algorithm family

CRYPTO\_ALGOMODE\_ECB 0x01Blockmode: Electronic Code

CRYPTO\_ALGOMODE\_CFB 0x03Blockmode: Cipher Feedback

CRYPTO\_ALGOMODE\_OFB 0x04Blockmode: Output Feedback

CRYPTO\_ALGOMODE\_CTR 0x05Blockmode: Counter Modex CRYPTO\_ALGOMODE\_GCM 0x06Blockmode: Galois/Counter

CRYPTO\_ALGOMODE\_XTS 0x07XOR-encryption-based

CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 RSA Optimal Asymmetric

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 RSA encryption/decryption with

CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0a RSA Probabilistic Signature

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0b RSA signature with PKCS#1

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 Counter-based Deterministic

CRYPTO\_ALGOMODE\_CUSTOM 0xff Custom algorithm mode

CRYPTO\_ALGOMODE\_8ROUNDS 0x0c 8 rounds (e.g. ChaCha8) CRYPTO\_ALGOMODE\_12ROUNDS 0x0d 12 rounds (e.g. ChaCha12) CRYPTO\_ALGOMODE\_20ROUNDS 0x0e 20 rounds (e.g. ChaCha20)

CRYPTO\_ALGOMODE\_HMAC 0x0f Hashed-based MAC CRYPTO\_ALGOMODE\_CMAC 0x10 Cipher-based MAC

CRYPTO\_ALGOMODE\_GMAC 0x11 Galois MAC

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x13Siphash-2-4 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x14Siphash-4-8 CRYPTO\_ALGOMODE\_PXXXR1 0x15ANSI R1 Curve

CRYPTO\_ALGOMODE\_CBC 0x02Blockmode: Cipher Block

Book

Mode

Mode

Mode

Scheme

v1.5

tweaked-codebook mode with

ciphertext stealing

Encryption Padding

PKCS#1 v1.5 padding

Random Bit Generator

Chaining

CRYPTO\_ALGOFAM\_DH 0x26 Diffie-Hellman

*Range:* CRYPTO\_ALGOMODE\_NOT\_SET 0x00Algorithm key is not set

*Description:* Enumeration of the algorithm family.

*Name:* Crypto\_AlgorithmModeType

*Description:* Enumeration of the algorithm mode

*Available via:* Csm.h

⌋ ()

*Available via:* Csm.h

**[SWS\_Csm\_01048]** ⌈

8.2.3 **Crypto\_AlgorithmModeType**

*Type:* Enumeration

<span id="page-33-0"></span>⌋ ()

34 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Derivation Function 2

Cryptography

<span id="page-34-0"></span>8.2.4 **Crypto\_InputOutputRedirectionConfigType**

*Name:* Crypto\_InputOutputRedirectionConfigType

*Range:* CRYPTO\_REDIRECT\_CONFIG\_PRIMARY\_INPUT 0x01 --

element. The values can be combined to define a bit field.

*Description:* Defines which of the input/output parameters are re-directed to a key

*Element:* uint32 jobId Identifier

Crypto\_JobStateType jobState Determines

Crypto\_JobPrimitiveInputOutputType jobPrimitiveInputOutputStructure

const Crypto\_JobPrimitiveInfoType\* jobPrimitiveInfo Pointer to a

const Crypto\_JobInfoType\* jobInfo Pointer to a

CRYPTO\_REDIRECT\_CONFIG\_SECONDARY\_INPUT 0x02 -- CRYPTO\_REDIRECT\_CONFIG\_TERTIARY\_INPUT 0x04 -- CRYPTO\_REDIRECT\_CONFIG\_PRIMARY\_OUTPUT 0x10 -- CRYPTO\_REDIRECT\_CONFIG\_SECONDARY\_OUTPUT 0x20 --

**[SWS\_Csm\_91024]** ⌈

*Type:* Enumeration

*Available via:* Csm.h

8.2.5 **Crypto\_JobStateType**

*Name:* Crypto\_JobType *Type:* Structure

**[SWS\_Csm\_01013]** ⌈

<span id="page-34-1"></span>⌋ ()

35 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

for the job structure.

the current job state.

containing input and output information depending on the job and the crypto primitive.

structure containing further information which depends on the job and the crypto primitive.

structure containing further information which depends on the job and the

after Csm\_Init() or when the "Finish" state is

some input or there are intermediate results. This state is reached, when the "update" or "start"

in bytes.

input data (for MacVerify, SignatureVerify).

input data (for MacVerify, SignatureVerify).

input length in bytes.

Crypto\_JobRedirectionInfoType\* jobRedirectionInfoRef Pointer to a

*Description:* Structure which contains further information, which depends on the job and the crypto

*Range:* CRYPTO\_JOBSTATE\_IDLE 0x00 Job is in the state "idle". This state is reached

finished. CRYPTO\_JOBSTATE\_ACTIVE 0x01 Job is in the state "active". There was already

operation finishes.

primitive.

<none>

8.2.6 **Crypto\_JobStateType**

*Type:* Enumeration

*Name:* Crypto\_JobStateType

*Description:* Enumeration of the current job state.

8.2.7 **Crypto\_JobPrimitiveInputOutputType**

*Name:* Crypto\_JobPrimitiveInputOutputType

**[SWS\_Csm\_01028]** ⌈

*Available via:* Csm.h

**[SWS\_Csm\_01009]** ⌈

*Type:* Structure

*Available via:*

<span id="page-35-0"></span>⌋ ()

<span id="page-35-1"></span>⌋ ()

36 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Element:* const uint8\* inputPtr Pointer to the input data.

uint32 inputLength Contains the input length

const uint8\* secondaryInputPtr Pointer to the secondary

uint32 secondaryInputLength Contains the secondary

const uint8\* tertiaryInputPtr Pointer to the tertiary

uint32 tertiaryInputLength Contains the tertiary

AUTOSAR CP Release 4.4.0

crypto primitive.

structure containing further information on the usage of keys as input and output for jobs.

uint8\* outputPtr Pointer to the output

uint32\* outputLengthPtr Holds a pointer to a

uint32\* secondaryOutputLengthPtr Holds a pointer to a

uint64\* output64Ptr Output pointer to a

Crypto\_OperationModeType mode Indicator of the

*Description:*Structure which contains input and output information depending on the job and the crypto

*Element:* const uint32 jobId The family of the algorithm

*Description:* Structure which contains job information (job ID and job priority).

primitive.

Csm.h

8.2.8 **Crypto\_JobInfoType**

*Type:* Structure

*Available via:* <none> ⌋ (SRS\_CryptoStack\_00102)

**[SWS\_Csm\_01012]** ⌈

*Type:* Structure

*Name:* Crypto\_JobInfoType

<span id="page-36-1"></span>8.2.9 **Crypto\_JobPrimitiveInfoType**

*Name:* Crypto\_JobPrimitiveInfoType

**[SWS\_Csm\_01010]** ⌈

*Available via:*

<span id="page-36-0"></span>⌋ ()

uint8\* secondaryOutputPtr Pointer to the secondary

uint64 input64 versatile input parameter Crypto\_VerifyResultType\* verifyPtr Output pointer to a

uint32 cryIfKeyId Holds the CryIf key id for

const uint32 jobPriority Specifies the importance of the job (the

higher, the more important).

uint32 targetCryIfKeyId Holds the target CryIf

37 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Element:* uint32 callbackId Identifier of

AUTOSAR CP Release 4.4.0

data.

a

a uint64.

services.

be performed

input length in bytes.

memory location containing the output length in bytes.

memory location

containing the secondary output length in bytes.

memory location holding

Crypto\_VerifyResultType

memory location holding

mode(s)/operation(s) to

key operation services.

key id for key operation

the callback

output data.

primitiveInfo Pointer to a

uint32 cryIfKeyId Identifier of

Crypto\_ProcessingType processingType Determines

boolean callbackUpdateNotification Indicates,

*Description:* Structure which contains further information, which depends on the job and the

CRYPTO\_MACGENERATE 0x01 MacGenerate Service CRYPTO\_MACVERIFY 0x02 MacVerify Service CRYPTO\_ENCRYPT 0x03 Encrypt Service CRYPTO\_DECRYPT 0x04 Decrypt Service CRYPTO\_AEADENCRYPT 0x05 AEADEncrypt Service CRYPTO\_AEADDECRYPT 0x06 AEADDecrypt Service CRYPTO\_SIGNATUREGENERATE 0x07 SignatureGenerate Service CRYPTO\_SIGNATUREVERIFY 0x08 SignatureVerify Service CRYPTO\_RANDOMGENERATE 0x0B RandomGenerate Service CRYPTO\_RANDOMSEED 0x0C RandomSeed Service CRYPTO\_KEYGENERATE 0x0D KeyGenerate Service CRYPTO\_KEYDERIVE 0x0E KeyDerive Service

38 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_KEYEXCHANGECALCPUBVAL 0x0F KeyExchangeCalcPubVal Service CRYPTO\_KEYEXCHANGECALCSECRET 0x10 KeyExchangeCalcSecret Service

CRYPTO\_CERTIFICATEPARSE 0x11 CertificiateParse Service

const

crypto primitive.

*Name:* Crypto\_ServiceInfoType

*Range:* CRYPTO\_HASH 0x00 Hash Service

*Available via:* Csm.h

**[SWS\_Csm\_01031]** ⌈

<span id="page-37-0"></span>⌋ (SRS\_CryptoStack\_00008)

8.2.10 **Crypto\_ServiceInfoType**

*Type:* Enumeration

Crypto\_PrimitiveInfoType\*

AUTOSAR CP Release 4.4.0

function, to be called, if

structure containing further configuration of the crypto primitives

the CryIf key.

synchronous

asynchronous behavior.

whether the callback function shall be called, if the UPDATE operation has finished.

the

or

the configured service finished.

shall be redirected to a key element.

Crypto\_InputOutputRedirectionConfigType can be used and combined with unary OR

Values from

operation.

used as input

tertiary input

used as output

secondary output

used as secondary output

algorithm

output

secondary input

used as secondary input

used as tertiary input

input

uint32 inputKeyId Identifier of the key which shall be used as

uint32 inputKeyElementId Identifier of the key element which shall be

uint32 secondaryInputKeyId Identifier of the key which shall be used as

uint32 secondaryInputKeyElementId Identifier of the key element which shall be

uint32 tertiaryInputKeyId Identifier of the key which shall be used as

uint32 tertiaryInputKeyElementId Identifier of the key element which shall be

uint32 outputKeyId Identifier of the key which shall be used as

uint32 outputKeyElementId Identifier of the key element which shall be

uint32 secondaryOutputKeyId Identifier of the key which shall be used as

uint32 secondaryOutputKeyElementId Identifier of the key element which shall be

*Description:*Structure which holds the identifiers of the keys and key elements which shall be used as input and output for a job and a bit structure which indicates which buffers shall be

CRYPTO\_CERTIFICATEVERIFY 0x12 CertificateVerify Service CRYPTO\_KEYSETVALID 0x13 KeySetValid Service

*Element:* uint8 redirectionConfig Bit structure which indicates which buffer

*Description:* Enumeration of the kind of the service.

8.2.11 **Crypto\_JobRedirectionInfoType**

*Name:* Crypto\_JobRedirectionInfoType

redirected to those key elements.

*Available via:* Csm.h

**[SWS\_Csm\_91026]** ⌈

*Type:* Structure

*Available via:*

<span id="page-38-1"></span>⌋ ()

--

**[SWS\_Csm\_01008]** ⌈

*Type:* Structure

8.2.12 **Crypto\_AlgorithmInfoType** 

*Name:* Crypto\_AlgorithmInfoType

<span id="page-38-0"></span>⌋ ()

39 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Element:* Crypto\_AlgorithmFamilyType family The family of the algorithm

Crypto\_AlgorithmFamilyType secondaryFamilyThe secondary family of the

uint32 keyLength The key length in bits to be

service Contains the enum of the used service, e.g. Encrypt

algorithm

algorithm Contains the information of the used

Crypto\_AlgorithmModeType mode The operation mode to be

*Description:* Structure which determines the exact algorithm. Note, not every algorithm needs to specify all fields. AUTOSAR shall only allow valid combinations.

CRYPTO\_PROCESSING\_SYNC 0x01 Synchronous job processing

*Element:* const uint32 resultLength Contains the result length in bytes.

*Range:* CRYPTO\_PROCESSING\_ASYNC 0x00 Asynchronous job processing

*Description:* Structure which contains basic information about the crypto primitive.

*Range:* 0..65535 -- --

*Available via:* Csm.h

**[SWS\_Csm\_01049]** ⌈

*Available via:* Csm.h

**[SWS\_Csm\_01011]** ⌈

*Available via:* Csm.h

**[SWS\_Csm\_00691]** ⌈

8.2.15 **Csm\_ConfigIdType** 

*Type:* uint16

*Available via:* Csm.h ⌋ (SRS\_Csm\_00066)

<span id="page-39-2"></span>⌋ ()

*Type:* Structure

8.2.13 **Crypto\_ProcessingType**

*Type:* Enumeration

8.2.14 **Crypto\_PrimitiveInfoType**

const

const

*Name:* Csm\_ConfigIdType

within a service.

*Name:* Crypto\_PrimitiveInfoType

*Name:* Crypto\_ProcessingType

*Description:* Enumeration of the processing type.

<span id="page-39-1"></span>⌋ (SRS\_CryptoStack\_00100, SRS\_CryptoStack\_00101)

Crypto\_ServiceInfoType

Crypto\_AlgorithmInfoType

<span id="page-39-0"></span>⌋ ()

40 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* Identification of a CSM service configuration via a numeric identifier, that is unique

The name of a CSM service configuration, i.e. the name of the container Csm\_<Service>Config, shall serve as a symbolic name for this parameter

AUTOSAR CP Release 4.4.0

used with that algorithm

used with that algorithm

<span id="page-40-0"></span>**8.3 Function Definitions**

8.3.1 **General Interface**

8.3.1.1 **Csm\_Init**

**[SWS\_Csm\_00646]** ⌈ *Service name:* Csm\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Available via:* Csm.h

⌋(SWS\_BSW\_00050)

8.3.1.2 **Csm\_GetVersionInfo**

*Service name:* Csm\_GetVersionInfo

)

None

*Syntax:* void Csm\_GetVersionInfo(

**[SWS\_Csm\_00705]** ⌈

*Service ID[hex]:* 0x3b

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

null pointer value.

⌋()

*Parameters (inout):*

pointer value.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-40-1"></span>⌋()

reentrant call see **SWS\_Csm\_00017**.

*Syntax:* void Csm\_Init(

)

None

*Description:* Initializes the CSM module.

41 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00478]** ⌈All functions need not to be reentrant. For behavior in case of a

const Csm\_ConfigType\* configPtr

**[SWS\_Csm\_00186]** ⌈The Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set

**[SWS\_Csm\_00659]** ⌈If the initialization of the CSM module fails, the CSM shall report CSM\_E\_INIT\_FAILED to the DET when CsmDevErrorDetect is true.

Std\_VersionInfoType\* versioninfo

*Parameters (in):* configPtr Pointer to a selected configuration structure

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

A cryptographic hash function is a deterministic procedure that takes an arbitrary block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the hash shall be

resultLengthPtr Holds a pointer to the memory location in which the output length

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

mode Indicates which operation mode(s) to perfom.

dataLength Contains the number of bytes to be hashed.

*Parameters (out):* resultPtr Contains the pointer to the data where the hash value shall be

E\_NOT\_OK: Request failed

properties of hash functions are that it is infeasible to find a message that has a given

*Description:* Returns the version information of this module.

hash or to find two different messages with the same hash.

uint32 jobId,

*Sync/Async:* Sync or Async, depending on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

computed.

be stored.

Std\_ReturnType E\_OK: Request successful

to store the result *Description:* Uses the given data to perform the hash calculation and stores the hash.

stored.

*Return value:* None

*Available via:* Csm.h

<span id="page-41-0"></span>⌋ (SRS\_BSW\_00407)

8.3.2 **Hash Interface**

8.3.2.1 **Csm\_Hash**

**[SWS\_Csm\_00980]** ⌈

*Service ID[hex]:* 0x5d

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

⌋ (SRS\_CryptoStack\_00024)

*Reentrancy:* Reentrant

*Service name:* Csm\_Hash

*Syntax:* Std\_ReturnType Csm\_Hash(

)

42 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-42-0"></span>8.3.3 **MAC interface**

8.3.3.1 **Csm\_MacGenerate**

*Service name:* Csm\_MacGenerate

)

*Syntax:* Std\_ReturnType Csm\_MacGenerate( uint32 jobId,

**[SWS\_Csm\_00982]** ⌈

*Service ID[hex]:* 0x60

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

8.3.3.2 **Csm\_MacVerify**

**[SWS\_Csm\_01050]** ⌈

⌋ (SRS\_CryptoStack\_00022)

*Reentrancy:* Reentrant

content.

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess the secret key) to detect any changes to the message

Crypto\_OperationModeType mode,

jobId Holds the identifier of the job using the CSM service.

dataPtr Contains the pointer to the data for which the MAC shall be

macLengthPtr Holds a pointer to the memory location in which the output length

in bytes is stored. On calling this function, this parameter shall contain the size of the buffer provided by macPtr. When the request has finished, the actual length of the returned MAC shall

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_SMALL\_BUFFER:The provided buffer is too small to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

mode Indicates which operation mode(s) to perfom.

dataLength Contains the number of bytes to be hashed.

*Parameters (out):* macPtr Contains the pointer to the data where the MAC shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

*Description:* Uses the given data to perform a MAC generation and stores the MAC in the

uninitialized source key element

const uint8\* dataPtr, uint32 dataLength, uint8\* macPtr,

uint32\* macLengthPtr

computed.

be stored.

Std\_ReturnType E\_OK: Request successful

"invalid"

store the result

memory location pointed to by the MAC pointer.

*Sync/Async:* Sync or Async, dependent on the job configuration

43 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Service name:* Csm\_MacVerify

)

None

*Service ID[hex]:* 0x61

*Parameters (in):*

*Parameters (inout):*

*Return value:*

<span id="page-43-0"></span>⌋ ()

*Available via:* Csm.h

8.3.4 **Cipher Interface**

8.3.4.1 **Csm\_Encrypt**

**[SWS\_Csm\_00984]** ⌈

and decompression, respectively.

*Service name:* Csm\_Encrypt

*Syntax:* Std\_ReturnType Csm\_Encrypt(

uint32 jobId,

const uint8\* dataPtr, uint32 dataLength,

*Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType Csm\_MacVerify(

uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, const uint8\* macPtr, const uint32 macLength,

verified.

Std\_ReturnType E\_OK: Request successful

"invalid"

to store the result

Crypto\_OperationModeType mode,

Crypto\_VerifyResultType\* verifyPtr

jobId Indicates which operation mode(s) to perfom. mode Indicates which operation mode(s) to perfom.

macPtr Holds a pointer to the MAC to be verified. macLength Contains the MAC length in BITS to be verified.

*Parameters (out):* verifyPtr Holds a pointer to the memory location, which will hold the result of the MAC verification.

E\_NOT\_OK: Request failed

element has the wrong size

The cipher interfaces can be used for symmetrical and asymmentrical encryption or decryption. Furthermore, it is also possible to use these interfaces for compression

uninitialized source key element *Description:* Verifies the given MAC by comparing if the MAC is generated with the given data.

dataPtr Holds a pointer to the data for which the MAC shall be verified. dataLength Contains the number of data bytes for which the MAC shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

44 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Crypto\_OperationModeType mode,

uint8\* resultPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

)

*Service ID[hex]:* 0x5e

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

8.3.4.2 **Csm\_Decrypt**

**[SWS\_Csm\_00989]** ⌈

*Service ID[hex]:* 0x5f

*Parameters (in):*

*Reentrancy:* Reentrant

*Service name:* Csm\_Decrypt

)

*Reentrancy:* Reentrant

uint32\* resultLengthPtr

be stored.

Std\_ReturnType E\_OK: Request successful

"invalid"

the result pointer.

responsible for handling these input data.

*Syntax:* Std\_ReturnType Csm\_Decrypt(

uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

⌋ (SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

to store the result

jobId Holds the identifier of the job using the CSM service.

resultLengthPtr Holds a pointer to the memory location in which the output length

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

resultPtr. When the request has finished, the actual length of the

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be encrypted.

returned value shall be stored. *Parameters (out):* resultPtr Contains the pointer to the data where the encrypted data shall

E\_NOT\_OK: Request failed

element has the wrong size

In the case of block ciphers, it shall be possible to pass a dataLength which is not

a multiple of the corresponding block size. The underlying Crypto Driver is

Crypto\_OperationModeType mode,

uninitialized source key element *Description:* Encrypts the given data and store the ciphertext in the memory location pointed by

dataLength Contains the number of bytes to encrypt.

45 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

mode Indicates which operation mode(s) to perfom. dataPtr Contains the pointer to the data to be decrypted.

jobId Holds the identifier of the job using the CSM service.

dataLength Contains the number of bytes to decrypt.

Std\_ReturnType E\_OK: Request successful

"invalid"

to store the result

*Description:* Decrypts the given encrypted data and store the decrypted plaintext in the

memory location pointed by the result pointer.

8.3.5 **Authenticated Encryption with Associated Data (AEAD) Interface**

Crypto\_OperationModeType mode, const uint8\* plaintextPtr, uint32 plaintextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

uint32\* ciphertextLengthPtr,

uint8\* ciphertextPtr,

uint32\* tagLengthPtr

uint8\* tagPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

AEAD (also known as Authenticated Encryption) is a block cipher mode of operation

<span id="page-45-0"></span>⌋ (SRS\_CryptoStack\_00020, SRS\_CryptoStack\_00021)

which also allows integrity checks (e.g. AES-GCM).

*Syntax:* Std\_ReturnType Csm\_AEADEncrypt( uint32 jobId,

returned value shall be stored. *Parameters (out):* resultPtr Contains the pointer to the memory location where the decrypted data shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

uninitialized source key element

resultLengthPtr Holds a pointer to the memory location in which the output length

information is stored in bytes. On calling this function, this parameter shall contain the size of the buffer provided by

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

resultPtr. When the request has finished, the actual length of the

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

8.3.5.1 **Csm\_AEADEncrypt**

*Service name:* Csm\_AEADEncrypt

)

**[SWS\_Csm\_01023]** ⌈

*Service ID[hex]:* 0x62

*Parameters (in):*

*Reentrancy:* Reentrant

46 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters* ciphertextLengthPtr Holds a pointer to the memory location in which the output

jobId Holds the identifier of the job using the CSM service.

associatedDataLength Contains the number of bytes of the associated data.

mode Indicates which operation mode(s) to perfom. plaintextPtr Contains the pointer to the data to be encrypted.

plaintextLength Contains the number of bytes to encrypt. associatedDataPtr Contains the pointer to the associated data.

function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the actual length of the returned value shall be

length in bytes of the Tag is stored. On calling this function, this parameter shall contain the size of the buffer in bytes provided by resultPtr. When the request has finished, the

actual length of the returned value shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

tagLengthPtr Holds a pointer to the memory location in which the output

ciphertextPtr Contains the pointer to the data where the encrypted data

tagPtr Contains the pointer to the data where the Tag shall be

E\_NOT\_OK: Request failed

key element has the wrong size

uninitialized source key element

and the MAC in the memory locations pointed by the ciphertext pointer and Tag

small to store the result

state is "invalid"

*Description:* Uses the given input data to perform a AEAD encryption and stores the ciphertext

Crypto\_OperationModeType mode, const uint8\* ciphertextPtr, uint32 ciphertextLength,

const uint8\* associatedDataPtr, uint32 associatedDataLength,

Crypto\_VerifyResultType\* verifyPtr

uint32\* plaintextLengthPtr,

const uint8\* tagPtr, uint32 tagLength, uint8\* plaintextPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

*(inout):* length in bytes of the ciphertext is stored. On calling this

shall be stored.

stored.

stored.

Std\_ReturnType E\_OK: Request successful

*Parameters (out):*

*Return value:*

⌋ ()

pointer.

*Available via:* Csm.h

**[SWS\_Csm\_01026]** ⌈

*Service ID[hex]:* 0x63

*Parameters (in):*

*Reentrancy:* Reentrant

8.3.5.2 **Csm\_AEADDecrypt**

*Service name:* Csm\_AEADDecrypt

)

*Syntax:* Std\_ReturnType Csm\_AEADDecrypt( uint32 jobId,

47 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId Holds the identifier of the job using the CSM service.

mode Indicates which operation mode(s) to perfom. ciphertextPtr Contains the pointer to the data to be decrypted.

ciphertextLength Contains the number of bytes to decrypt. associatedDataPtr Contains the pointer to the associated data.

associatedDataLength Contains the length in bytes of the associated data. tagPtr Contains the pointer to the Tag to be verified.

tagLength Contains the length in bytes of the Tag to be verified.

plaintextLengthPtr Holds a pointer to the memory location in which the output

plaintextPtr Contains the pointer to the data where the decrypted data

verifyPtr Contains the pointer to the result of the verification.

E\_NOT\_OK: Request failed

key element has the wrong size

uninitialized source key element

the MAC in the memory locations pointed by the ciphertext pointer and Tag

small to store the result

shall be stored.

state is "invalid"

*Description:* Uses the given data to perform an AEAD encryption and stores the ciphertext and

A digital signature is a type of asymmetric cryptography. Digital signatures are

Crypto\_OperationModeType mode,

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with

equivalent to traditional handwritten signatures in many respects.

*Syntax:* Std\_ReturnType Csm\_SignatureGenerate( uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

const uint8\* dataPtr, uint32 dataLength, uint8\* resultPtr,

uint32\* resultLengthPtr

*Parameters (in):* jobId Holds the identifier of the job using the CSM service.

Std\_ReturnType E\_OK: Request successful

length in bytes of the paintext is stored. On calling this function, this parameter shall contain the size of the buffer provided by plaintextPtr. When the request has finished, the

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

actual length of the returned value shall be stored.

*Parameters (inout):*

*Parameters (out):*

*Return value:*

<span id="page-47-0"></span>⌋ ()

pointer.

*Available via:* Csm.h

8.3.6 **Signature Interface**

8.3.6.1 **Csm\_SignatureGenerate**

*Service name:* Csm\_SignatureGenerate

)

a valid signature.

**[SWS\_Csm\_00992]** ⌈

*Service ID[hex]:* 0x76

*Reentrancy:* Reentrant

48 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

mode Indicates which operation mode(s) to perform. dataPtr Contains the pointer to the data to be signed.

returned value shall be stored.

E\_NOT\_OK: Request failed

element has the wrong size

uninitialized source key element *Description:* Uses the given data to perform the signature calculation and stores the signature

*Parameters (out):* resultPtr Contains the pointer to the data where the signature shall be

stored.

Std\_ReturnType E\_OK: Request successful

"invalid"

to store the result

in the memory location pointed by the result pointer.

Crypto\_OperationModeType mode,

Crypto\_VerifyResultType\* verifyPtr

jobId Holds the identifier of the job using the CSM service.

modified in the following way: dataPtr Contains the pointer to the data to be verified.

signaturePtr Holds a pointer to the signature to be verified.

*Parameters (out):* verifyPtr Holds a pointer to the memory location, which will hold the result of the signature verification.

E\_NOT\_OK: Request failed

dataLength Contains the number of data bytes.

Std\_ReturnType E\_OK: Request successful

signatureLength Contains the signature length in bytes.

mode The Crypto\_JobInfoType job with the corresponding jobId shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy

const uint8\* signaturePtr, uint32 signatureLength,

const uint8\* dataPtr, uint32 dataLength,

resultLengthPtr Holds a pointer to the memory location in which the output length

in bytes of the signature is stored. On calling this function, this parameter shall contain the size of the buffer provided by

CRYPTO\_E\_BUSY: Request failed, service is still busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

resultPtr. When the request has finished, the actual length of the

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

dataLength Contains the number of bytes to sign.

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

**[SWS\_Csm\_00996]** ⌈

*Service ID[hex]:* 0x64

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Reentrancy:* Reentrant

⌋ (SRS\_CryptoStack\_00023)

8.3.6.2 **Csm\_SignatureVerify**

*Service name:* Csm\_SignatureVerify

)

None

*Syntax:* Std\_ReturnType Csm\_SignatureVerify( uint32 jobId,

*Sync/Async:* Sync or Async, dependend on the job configuration

49 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

to store the result

to store the result

element has the wrong size

The random interface provides generation of random numbers. A random number can be generated either by a physical device (true random number generator), or by computational algorithms (pseudo random number generator). The randomness of pseudo random number generators can be increased by an appropriate selection of

uninitialized source key element *Description:* Verifies the given MAC by comparing if the signature is generated with the given

"invalid"

data.

*Available via:* Csm.h

8.3.7 **Random Interface**

**[SWS\_Csm\_01543]** ⌈

*Service ID[hex]:* 0x72

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

⌋ (SRS\_CryptoStack\_00019)

*Reentrancy:* Reentrant

the seed.

<span id="page-49-0"></span>⌋ (SRS\_CryptoStack\_00023)

8.3.7.1 **Csm\_RandomGenerate**

*Service name:* Csm\_RandomGenerate

)

result pointer.

*Syntax:* Std\_ReturnType Csm\_RandomGenerate( uint32 jobId, uint8\* resultPtr,

*Sync/Async:* Sync or Async, dependend on the job configuration

uint32\* resultLengthPtr

*Parameters (in):* jobId Holds the identifier of the job using the CSM service.

Std\_ReturnType E\_OK: Request successful

resultLengthPtr Holds a pointer to the memory location in which the result length

actual length of the returned value shall be stored.

CRYPTO\_E\_BUSY: Request failed, service is still busy

of random number generator is exhausted

CRYPTO\_E\_ENTROPY\_EXHAUSTION: Request failed, entropy

in bytes is stored. On calling this function, this parameter shall contain the number of random bytes, which shall be stored to the buffer provided by resultPtr. When the request has finished, the

50 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the result of the random number generation.

E\_NOT\_OK: Request failed

*Description:* Generate a random number and stores it in the memory location pointed by the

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

numbers.

8.3.8 **Key Management Interface**

8.3.8.1 **Key Setting Interface**

**8.3.8.1.1 Csm\_KeyElementSet**

*Service name:* Csm\_KeyElementSet

)

None

*Syntax:* Std\_ReturnType Csm\_KeyElementSet( uint32 keyId,

> uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

> > set.

Std\_ReturnType E\_OK: Request successful

**[SWS\_Csm\_00957]** ⌈

*Service ID[hex]:* 0x78

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-50-0"></span>⌋()

Note:

⌋()

operation)

51 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

access was denied

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because

keyPtr Holds the pointer to the key element bytes to be processed.

keyElementId Holds the identifier of the key element to be written.

keyLength Contains the number of key element bytes.

E\_NOT\_OK: Request failed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy

element size does not match size of provided data

the key is not available

*Parameters (in):* keyId Holds the identifier of the key for which a new material shall be

E\_NOT\_OK: Request failed

validated.

Std\_ReturnType E\_OK: Request successful

*Description:* Sets the key state of the key identified by keyId to valid.

**[SWS\_Csm\_01003]** ⌈ If no errors are detected by Csm, the service

uint32 keyElementId,

uint32\* keyLengthPtr

extracted.

Csm\_KeySetValid() shall call CryIf\_KeySetValid().

*Syntax:* Std\_ReturnType Csm\_KeyElementGet( uint32 keyId,

uint8\* keyPtr,

*Description:* Sets the given key element bytes to the key identified by keyId.

**[SWS\_Csm\_01002]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementSet() shall call CryIf\_KeyElementSet().

*Available via:* Csm.h

**8.3.8.1.2 Csm\_KeySetValid [SWS\_Csm\_00958]** ⌈

*Service ID[hex]:* 0x67

*Parameters (out):* None

*Available via:* Csm.h

8.3.8.2 **Key Extraction Interface**

*Service name:* Csm\_KeyElementGet

)

**8.3.8.2.1 Csm\_KeyElementGet**

**[SWS\_Csm\_00959]** ⌈

*Service ID[hex]:* 0x68

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* Csm\_KeySetValid

)

None

*Syntax:* Std\_ReturnType Csm\_KeySetValid( uint32 keyId

⌋ ()

⌋ ( )

52 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

keyId Holds the identifier of the key from which a key element shall be

keyElementId Holds the identifier of the key element to be extracted.

keyLengthPtr Holds a pointer to the memory location in which the output buffer

shall be stored.

access was denied

to store the result

copied to.

Std\_ReturnType E\_OK: Request successful

*Parameters (out):* keyPtr Holds the pointer to the memory location where the key shall be

E\_NOT\_OK: Request failed

requested key element is not available

uninitialized source key element *Description:* Retrieves the key element bytes from a specific key element of the key identified

⌋ (SRS\_CryptoStack\_00010, SRS\_CryptoStack\_00011, SRS\_CrytptoStack\_00029)

The underlying Crypto Driver has to decide if and how the key element bytes are

**[SWS\_Csm\_01004]** ⌈ If no errors are detected by Csm, the service Csm\_KeyElementGet() shall call CryIf\_KeyElementGet().

length in bytes is stored. On calling this function, this parameter shall contain the buffer length in bytes of the keyPtr. When the request has finished, the actual size of the written input bytes

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

by the keyId and stores the key element in the memory location pointed by the key

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source for the copy operation.

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

*Parameters (inout):*

*Return value:*

⌋ ( )

extracted.

pointer.

*Available via:* Csm.h

8.3.8.3 **Key Copying Interface 8.3.8.3.1 Csm\_KeyElementCopy**

*Service name:* Csm\_KeyElementCopy

)

None

*Syntax:* Std\_ReturnType Csm\_KeyElementCopy(

*Reentrancy:* Reentrant, but not for the same keyId

const uint32 keyId,

const uint32 keyElementId, const uint32 targetKeyId,

const uint32 targetKeyElementId

source element.

**[SWS\_Csm\_00969]** ⌈

*Service ID[hex]:* 0x71

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

53 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

destination element.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Std\_ReturnType E\_OK: Request successful

busy

*Description:* This function shall copy a key elements from one key to a target key.

**[SWS\_Csm\_01032]** ⌈ If no errors are detected by Csm and the keyId and

Csm\_KeyElementCopy() shall call CryIf\_KeyElementCopy() and pass on the

targetKeyId are located in different Crypto Drivers, the service

const uint32 keyId, const uint32 targetKeyId

source element.

Std\_ReturnType E\_OK: Request successful

destination element.

extract key element

write key element

E\_NOT\_OK: Request failed

requested key element is not available

element sizes are not compatible

uninitialized source key element

E\_NOT\_OK: Request failed

extract key element

to write key element

requested key element is not available

element sizes are not compatible

uninitialized source key element

keyId Holds the identifier of the key whose key element shall be the

targetKeyId Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

54 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* This function shall copy all key elements from the source key to a target key.

*Return value:*

⌋ ()

⌋ ( )

return value.

*Available via:* Csm.h

**8.3.8.3.2 Csm\_KeyCopy**

*Service name:* Csm\_KeyCopy

*Sync/Async:* Synchronous

)

*Syntax:* Std\_ReturnType Csm\_KeyCopy(

*Reentrancy:* Reentrant, but not for same keyId

None

**[SWS\_Csm\_01034]** ⌈

*Service ID[hex]:* 0x73

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Available via:* Csm.h

**[SWS\_Csm\_91025]** ⌈

*Service ID[hex]:* 0x79

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

*Sync/Async:* Synchronous

**8.3.8.3.3 Csm\_KeyElementCopyPartial**

)

None

*Reentrancy:* Reentrant, but not for the same keyId

*Service name:* Csm\_KeyElementCopyPartial

**[SWS\_Csm\_01035]** ⌈ If no errors are detected by Csm and the keyId and

shall call CryIf\_KeyCopy()and pass on the return value.

*Syntax:* Std\_ReturnType Csm\_KeyElementCopyPartial( uint32 keyId,

uint32 keyElementId,

uint32 targetKeyId,

uint32 targetKeyElementId

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength,

keyId Holds the identifier of the key whose key element shall

keyElementId Holds the identifier of the key element which shall be

keyElementSourceOffset This is the offset of the source key element indicating

keyElementTargetOffset This is the offset of the destination key element

keyElementCopyLength Specifies the number of bytes that shall be copied. targetKeyId Holds the identifier of the key whose key element shall be the destination element. targetKeyElementId Holds the identifier of the key element which shall be

E\_NOT\_OK: Request failed

allowed to extract key element

allowed to write key element

key element sizes are not compatible

uninitialized source key element

keyElementSourceOffset and keyElementCopyLength allows to copy just a part of

Object is busy

the source for the copy operation.

the start index of the copy operation.

the destination for the copy operation.

be the source element for copy operation.

indicating the start index of the copy operation.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver

the requested key element is not available

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed,

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed,

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

targetKeyId are located in the same Crypto Driver, the service Csm\_KeyCopy()

⌋ ()

⌋ ( )

55 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* Copies a key element to another key element in the same crypto driver. The

Std\_ReturnType E\_OK: Request successful

the source key element into the destination. The offset into the target key is also

**Note:** A Concatenation of partial keys into one key element is possible by calling Csm\_KeyElementCopyPartial() multiple times and adjusting keyElementTargetOffset

**[SWS\_Csm\_91020]** ⌈If the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key element length remains unchanged and the target data is overwritten with the contents of the

**[SWS\_Csm\_91021]** ⌈ If the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), then the source data shall be copied into the target key

(keyElementTargetOffset + keyElementCopyLength) then the copy operation

element and the length shall be set to (keyElementTargetOffset +

shall not be performed and the function shall return with the error code

If the maximum length of the target key element is lower than

specified with this function.

**[SWS\_Csm\_91019]** ⌈ If no errors are detected by Csm shall call CryIf\_KeyElementCopyPartial() and pass on the return value.

*Available via:* Csm.h

⌋ ()

⌋ ( )

⌋ ( )

⌋ ( )

⌋ ( )

properly.

source data.

keyElementCopyLength).

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

8.3.8.4 **Key Generation interface**

*Service name:* Csm\_RandomSeed

)

*Syntax:* Std\_ReturnType Csm\_RandomSeed(

*Reentrancy:* Reentrant, but not for same keyId

uint32 keyId,

const uint8\* seedPtr, uint32 seedLength

generated.

**8.3.8.4.1 Csm\_RandomSeed**

**[SWS\_Csm\_01051]** ⌈

*Service ID[hex]:* 0x69

*Parameters (in):*

*Sync/Async:* Synchronous

**[SWS\_Csm\_91022]** ⌈

56 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

feed the seed.

Std\_ReturnType E\_OK: Request successful

"invalid"

**[SWS\_Csm\_01052]** ⌈ If no errors are detected by Csm, the service

Csm\_RandomSeed() shall call CryIf\_RandomSeed().

*Syntax:* Std\_ReturnType Csm\_KeyGenerate( uint32 keyId

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

*Parameters (out):* None

*Available via:* Csm.h

**8.3.8.4.2 Csm\_KeyGenerate**

*Service name:* Csm\_KeyGenerate

)

*Reentrancy:* Reentrant but not for same keyId

None

**[SWS\_Csm\_00955]** ⌈

*Service ID[hex]:* 0x6a

*Parameters (out):* None

*Available via:* Csm.h

*Parameters (inout):*

*Return value:*

⌋ ( )

*Sync/Async:* Synchronous

None

seedLength Contains the length of the seed in bytes.

E\_NOT\_OK: Request failed

*Description:* Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

*Parameters (in):* keyId Holds the identifier of the key for which a new material shall be

E\_NOT\_OK: Request failed

uninitialized source key element

generated.

Std\_ReturnType E\_OK: Request successful

"invalid"

**[SWS\_Csm\_01005]** ⌈ If no errors are detected by Csm, the service

⌋ (SRS\_CryptoStack\_00026, SRS\_CryptoStack\_00027)

Csm\_KeyGenerate() shall call CryIf\_KeyGenerate().

*Description:* Generates new key material and store it in the key identified by keyId.

57 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

In cryptography, a key derivation function (or KDF) is a function, which derives one or

Specification of input keys that are protected by hardware means can be achieved by

keyId Holds the identifier of the key which is used for key derivation. targetKeyId Holds the identifier of the key which is used to store the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

more secret keys from a secret value and/or other known information such as a

derived key.

E\_NOT\_OK: Request failed

element sizes are not compatible

uninitialized source key element

keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by

extract key element

to write key element

state is "invalid"

*Description:* Derives a new key by using the key elements in the given key identified by the

**[SWS\_Csm\_01018]** ⌈ If no errors are detected by Csm, the service Csm\_KeyDerive

**[SWS\_Csm\_01019]** ⌈ If the number of iterations for the key derivation is needed by

Std\_ReturnType E\_OK: Request successful

busy

8.3.8.5 **Key Derivation Interface**

passphrase or cryptographic key.

*Service name:* Csm\_KeyDerive

)

**8.3.8.5.1 Csm\_KeyDerive [SWS\_Csm\_00956]** ⌈

*Service ID[hex]:* 0x6b

*Parameters (out):* None

*Available via:* Csm.h

() shall call CryIf\_KeyDerive().

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ( )

⌋ ( )

*Sync/Async:* Synchronous

using the Csm\_KeyDeriveKey interface.

*Syntax:* Std\_ReturnType Csm\_KeyDerive(

*Reentrancy:* Reentrant, but not for same keyId

targetCryptoKeyId.

⌋ (SRS\_CryptoStack\_00103) **Csm\_KeyGenerate** 

the Crypto Driver, it shall be stored in the key element

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

None

uint32 keyId, uint32 targetKeyId

58 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret

8.3.8.6 **Key Exchange Interface**

**8.3.8.6.1 Csm\_KeyExchangeCalcPubVal**

)

*Service name:* Csm\_KeyExchangeCalcPubVal

*Reentrancy:* Reentrant, but not for same keyId

*Syntax:* Std\_ReturnType Csm\_KeyExchangeCalcPubVal( uint32 keyId,

uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

*Parameters (in):* keyId Holds the identifier of the key which shall be used for the key exchange protocol.

*Parameters (out):* publicValuePtr Contains the pointer to the data where the public value shall be stored.

E\_NOT\_OK: Request failed

uninitialized source key element

small to store the result

state is "invalid"

*Description:* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

Std\_ReturnType E\_OK: Request successful

busy

**[SWS\_Csm\_01020]** ⌈ If no errors are detected by Csm, the service

*Syntax:* Std\_ReturnType Csm\_KeyExchangeCalcSecret( uint32 keyId,

publicValueLengthPtr Holds a pointer to the memory location in which the public

length of the returned value shall be stored.

value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

or their private secrets

**[SWS\_Csm\_00966]** ⌈

*Service ID[hex]:* 0x6c

*Parameters (inout):*

*Return value:*

⌋ ( )

*Available via:* Csm.h

**[SWS\_Csm\_00967]** ⌈

⌋ (SRS\_CrytptoStack\_00028)

Csm\_KeyExchangeCalcPubVal() shall call

CryIf\_KeyExchangeCalcPubVal().

**8.3.8.6.2 Csm\_KeyExchangeCalcSecret**

)

*Service name:* Csm\_KeyExchangeCalcSecret

*Sync/Async:* Synchronous

59 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

CRYPTO\_E\_BUSY: Request failed, Crypto Driver

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the

CRYPTO\_E\_KEY\_EMPTY: Request failed because

keyId Holds the identifier of the key which shall be used for the key exchange protocol.

contains the partner's public value.

partnerPublicValuePtr Holds the pointer to the memory location which

Object is busy

bytes.

Std\_ReturnType E\_OK: Request successful

*Description:* Calculates the shared secret key for the key exchange with the key material of the

stored as a key element in the same key.

**[SWS\_Csm\_01006]** ⌈ If no errors are detected by Csm, the service

*Syntax:* Std\_ReturnType Csm\_CertificateParse( const uint32 keyId

partnerPublicValueLength Contains the length of the partner's public value in

E\_NOT\_OK: Request failed

is too small to store the result

of uninitialized source key element

key's state is "invalid"

key identified by the keyId and the partner public key. The shared secret key is

*Service ID[hex]:* 0x6d

*Parameters (out):* None

*Available via:* Csm.h

⌋ (SRS\_CrytptoStack\_00028)

8.3.8.7 **Certificate Interface 8.3.8.7.1 Csm\_CertificateParse**

**[SWS\_Csm\_01036]** ⌈

*Service ID[hex]:* 0x6e

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

Csm\_KeyExchangeCalcSecret() shall call

CryIf\_KeyExchangeCalcSecret().

*Service name:* Csm\_CertificateParse

)

*Reentrancy:* Reentrant, but not for same keyId

None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ( )

*Sync/Async:* Synchronous

*Reentrancy:* Reentrant but not for same keyId

None

60 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

uninitialized source key element

E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

*Parameters (in):* keyId Holds the identifier of the key to be used for the certificate

parsing.

Std\_ReturnType E\_OK: Request successful

"invalid"

*Description:* This function shall dispatch the certificate parse function to the CRYIF.

**[SWS\_Csm\_01037]** ⌈ If no errors are detected by Csm, the service

*Syntax:* Std\_ReturnType Csm\_CertificateVerify( const uint32 keyId,

*Reentrancy:* Reentrant but not for the same cryptoKeyId

Csm\_CertificateParse() shall call CryIf\_CertificateParse().

const uint32 verifyCryptoKeyId, Crypto\_VerifyResultType\* verifyPtr

the certificate.

*Parameters (out):* verifyPtr Holds a pointer to the memory location which will contain the

state is "invalid"

it shall have the same format as the timestamp in the certificate.

*Description:* Verifies the certificate stored in the key referenced by verifyKeyId with the certificate stored in the key referenced by keyId.

**[SWS\_Csm\_01040]** ⌈ If no errors are detected by Csm, the service

Csm\_CertificateVerify () shall call CryIf\_CertificateVerify().

verified.

Std\_ReturnType E\_OK: Request successful

busy

keyId Holds the identifier of the key which shall be used to validate

verifyCryptoKeyId Holds the identifier of the key containing the certificate to be

result of the certificate verification.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

E\_NOT\_OK: Request failed

uninitialized source key element

Only certificates stored in the same Crypto Driver can be verified against each other. If the key element CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the verification of the validity period of the certificate indentified by verifyKeyId,

*Available via:* Csm.h

⌋ ( )

⌋ (SRS\_CrytptoStack\_00031)

**8.3.8.7.2 Csm\_CertificateVerify**

*Service name:* Csm\_CertificateVerify

)

None

Note:

8.3.9 **Cryptographic Primitives and Schemes**

to be used for the specific JobKeyPrimitive operation.

*Available via:* Csm.h

**[SWS\_Csm\_01038]** ⌈

*Service ID[hex]:* 0x74

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

<span id="page-60-0"></span>⌋ ( )

*Sync/Async:* Synchronous

61 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The keyId configured in the Job is only used to determine which driver objects needs

8.3.9.1 **Csm\_JobKeySetValid**

*Service name:* Csm\_JobKeySetValid

)

None

valid.

8.3.9.2 **Csm\_JobRandomSeed**

*Service name:* Csm\_JobRandomSeed

)

None

driver object.

*Syntax:* Std\_ReturnType Csm\_JobRandomSeed( uint32 jobId, uint32 keyId,

*Sync/Async:* Sync or Async, depending on the job configuration

const uint8\* seedPtr, uint32 seedLength

generated.

Std\_ReturnType E\_OK: Request successful

"invalid"

feed the seed.

seedLength Contains the length of the seed in bytes.

E\_NOT\_OK: Request failed

*Syntax:* Std\_ReturnType Csm\_JobKeySetValid( uint32 jobId, uint32 keyId

*Sync/Async:* Sync or Async, depending on the job configuration

validated.

Std\_ReturnType E\_OK: Request successful

jobId Holds the identifier of the job using the CSM service.

E\_NOT\_OK: Request failed

*Description:* Stores the key if necessary and sets the key state of the key identified by keyId to

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy

**[SWS\_Csm\_91027]** ⌈

*Service ID[hex]:* 0x7a

*Parameters (out):* None

*Available via:* Csm.h

**[SWS\_Csm\_91028]** ⌈

*Service ID[hex]:* 0x7b

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Reentrant

62 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description:* This function shall dispatch the random seed function to the configured crypto

*Available via:* Csm.h

**[SWS\_Csm\_91029]** ⌈

*Service ID[hex]:* 0x7c

*Parameters (out):* None

*Available via:* Csm.h

8.3.9.4 **Csm\_JobKeyDerive**

*Service name:* Csm\_JobKeyDerive

)

None

*Syntax:* Std\_ReturnType Csm\_JobKeyDerive( uint32 jobId, uint32 keyId, uint32 targetKeyId

*Sync/Async:* Sync or Async, depending on the job configuration

key.

**[SWS\_Csm\_91030]** ⌈

*Service ID[hex]:* 0x7d

*Parameters (in):*

*Parameters (inout):*

*Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Reentrant

8.3.9.3 **Csm\_JobKeyGenerate**

*Service name:* Csm\_JobKeyGenerate

)

None

*Syntax:* Std\_ReturnType Csm\_JobKeyGenerate( uint32 jobId, uint32 keyId

*Sync/Async:* Sync or Async, depending on the job configuration

generated.

Std\_ReturnType E\_OK: Request successful

"invalid"

*Description:* Generates new key material and stores it in the key identified by keyId.

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

⌋ ()

63 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

jobId Holds the identifier of the job using the CSM service.

keyId Holds the identifier of the key which is used for key derivation. targetKeyId Holds the identifier of the key which is used to store the derived

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

jobId Holds the identifier of the job using the CSM service.

E\_NOT\_OK: Request failed

uninitialized source key element

keyId Holds the identifier of the key for which a new material shall be

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

*Parameters (out):* None

*Available via:* Csm.h

**[SWS\_Csm\_91031]** ⌈

*Service ID[hex]:* 0x7e

*Parameters (in):*

*Parameters (out):*

*Return value:*

*Parameters (inout):*

*Reentrancy:* Reentrant

Std\_ReturnType E\_OK: Request successful

E\_NOT\_OK: Request failed

element sizes are not compatible

uninitialized source key element

keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by

jobId Holds the identifier of the job using the CSM service.

exchange protocol.

be stored.

Std\_ReturnType E\_OK: Request successful

full

keyId Holds the identifier of the key which shall be used for the key

publicValuePtr Contains the pointer to the data where the public value shall

publicValueLengthPtr Holds a pointer to the memory location in which the public

E\_NOT\_OK: Request failed

small to store the result

length of the returned value shall be stored.

value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's

extract key element

write key element

*Description:* Derives a new key by using the key elements in the given key identified by the

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

is "invalid"

targetCryptoKeyId.

8.3.9.5 **Csm\_JobKeyExchangeCalcPubVal**

*Service name:* Csm\_JobKeyExchangeCalcPubVal

)

None

*Syntax:* Std\_ReturnType Csm\_JobKeyExchangeCalcPubVal(

uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

uint32 jobId, uint32 keyId,

*Sync/Async:* Sync or Async, depending on the job configuration

CRYPTO\_E\_BUSY: Request failed, service is still busy CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

*Return value:*

⌋ ()

64 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

state is "invalid"

*Description:* Calculates the public value of the current user for the key exchange and stores the public key in the memory location pointed by the public value pointer.

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

bytes.

Std\_ReturnType E\_OK: Request successful

jobId Holds the identifier of the job using the CSM service. keyId Holds the identifier of the key which shall be used for the key exchange protocol. partnerPublicValuePtr Holds the pointer to the memory location which

partnerPublicValueLength Contains the length of the partner's public value in

E\_NOT\_OK: Request failed

too small to store the result

failed, the key's state is "invalid"

uninitialized source key element

key identified by the keyId and the partner public key. The shared secret key is

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: Request

contains the partner's public value.

*Available via:* Csm.h

**[SWS\_Csm\_91032]** ⌈

*Service ID[hex]:* 0x7f

*Parameters (out):* None

*Available via:* Csm.h

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Reentrant

8.3.9.6 **Csm\_JobKeyExchangeCalcSecret**

*Service name:* Csm\_JobKeyExchangeCalcSecret

)

None

*Syntax:* Std\_ReturnType Csm\_JobKeyExchangeCalcSecret(

uint32 jobId, uint32 keyId,

*Sync/Async:* Sync or Async, depending on the job configuration

⌋ ()

uninitialized source key element

65 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

*Description:* Calculates the shared secret key for the key exchange with the key material of the

stored as a key element in the same key.

8.3.9.7 **Csm\_JobCertificateParse**

*Service name:* Csm\_JobCertificateParse

)

None

*Syntax:* Std\_ReturnType Csm\_JobCertificateParse( uint32 jobId, uint32 keyId

*Sync/Async:* Sync or Async, depending on the job configuration

parsing.

Std\_ReturnType E\_OK: Request successful

"invalid"

*Syntax:* Std\_ReturnType Csm\_JobCertificateVerify( const uint32 jobId, const uint32 keyId,

*Sync/Async:* Sync or Async, depending on the job configuration

*Return value:* Std\_ReturnType E\_OK: Request successful

const uint32 verifyKeyId,

*Description:* This function shall dispatch the certificate parse function to the CRYIF.

Note: The provided key Id(s) shall be transformed from CsmKeyId´s to CryIfKeyId's.

Crypto\_VerifyResultType\* verifyPtr

the certificate.

verified.

jobId Holds the identifier of the job using the CSM service.

result of the certificate verification.

keyId Holds the identifier of the key which shall be used to validate

verifyKeyId Holds the identifier of the key containing the certificate to be

jobId Holds the identifier of the job using the CSM service. keyId Holds the identifier of the key to be used for the certificate

E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state is

E\_NOT\_OK: Request failed

uninitialized source key element

**[SWS\_Csm\_91033]** ⌈

*Service ID[hex]:* 0x80

*Parameters (out):* None

*Available via:* Csm.h

**[SWS\_Csm\_91034]** ⌈

*Service ID[hex]:* 0x81

*Parameters (in):*

*Parameters (inout):*

*Reentrancy:* Reentrant

8.3.9.8 **Csm\_JobCertificateVerify**

*Service name:* Csm\_JobCertificateVerify

)

None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Reentrant

66 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK: Request failed

*Parameters (out):* verifyPtr Holds a pointer to the memory location which will contain the

E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

is "invalid"

Note:

8.3.10 **Job Cancellation Interface**

8.3.10.1 **Csm\_CancelJob**

*Service name:* Csm\_CancelJob

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

*Syntax:* Std\_ReturnType Csm\_CancelJob( uint32 job,

**[SWS\_Csm\_00968]** ⌈

*Service ID[hex]:* 0x6f

*Parameters (out):* None

*Available via:* Csm.h

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

*Available via:* Csm.h

⌋ ()

*Description:* Verifies the certificate stored in the key referenced by verifyKeyId with the certificate stored in the key referenced by keyId.

uninitialized source key element

it shall have the same format as the timestamp in the certificate.

<span id="page-66-0"></span>Note: The provided key Id(s) shall be transformed from CsmKeyId's to CryIfKeyId's.

Crypto\_OperationModeType mode

mode Not used, just for interface compatibility provided.

E\_NOT\_OK: Request failed

Std\_ReturnType E\_OK: Request successful. Job removed from any queue and potentially from crypto driver hardware.

step and notified via a negative finish callback.

CRYPTO\_E\_JOB\_CANCELED: Immediate cancelation not possible. The cancelation will be done at next suitable processing

*Parameters (in):* job Holds the identifier of the job to be canceled

*Description:* Cancels the job processing from asynchronous or streaming jobs.

return E\_NOT\_OK if the Csm\_CancelJob() is called for a synchronous job.

Only certificates stored in the same Crypto Driver can be verified against each other. If the key element CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the verification of the validity period of the certificate indentified by verifyKeyId,

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key's state

67 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_01086]** ⌈ If development error detection for the CSM is enabled: The function Csm\_CancelJob() shall raise the error CSM\_E\_PROCESSING\_MODE and

**[SWS\_Csm\_01021]** ⌈ The Csm shall call CryIf\_CancelJob()to cancel a potential

**[SWS\_Csm\_01030]** ⌈ In case the CryIf\_CancelJob() returns E\_OK, the job

CRYPTO\_E\_JOB\_CANCELED (i.e. the job was not instantly cancled) the CSM shall

Csm\_CallbackNotification(). The result of the job finish callback shall be

Note: In case the crypto driver does not support an instant cancelation of the job, the application need to wait for the job finish callback to free the buffers. The crypto

finish callback CallbackNotification shall be called with a result value of

**[SWS\_Csm\_01087]** ⌈In case the CryIf\_CancelJob() returns

postpone the call of the job finish callback until the next call of

<span id="page-67-0"></span>driver could potentially still write to the output buffer(s).

*Syntax:* void Csm\_CallbackNotification(

Crypto\_JobType\* job, Csm\_ResultType result

*Parameters (in):* job Holds a pointer to the job, which has finished.

CRYPTO\_PROCESSING\_ASYNC)}

Further the CSM shall remove the job from its own queue.

job in the driver.

E\_JOB\_CANCELED.

E\_JOB\_CANCELED.

8.3.11 **Callback Notifications**

**[SWS\_Csm\_00970]** ⌈

*Service ID[hex]:* 0x70

*Parameters (out):* None *Return value:* None

*Available via:* Csm.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

8.3.11.1 **Csm\_CallbackNotification**

*Service name:* Csm\_CallbackNotification

)

None

layer (CRYIF).

Variation:

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360)

⌋ ( )

⌋ ( )

⌋ ( )

68 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

result Contains the result of the cryptographic operation.

*Description:* Notifies the CSM that a job has finished. This function is used by the underlying

{ecuc(Csm/CsmJob/CsmJobUsePort == false)} && {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef- >CsmPrimitives/{Primitive}Config/{Primitive}Processing ==

**[SWS\_Csm\_01053]** ⌈ If the CRYPTO\_OPERATIONMODE\_UPDATE bit is set in job->

CsmJobPrimitiveCallbackUpdateNotification (**ECUC\_Csm\_00124**) is true,

the Csm\_CallbackNotification shall call the configured callback function.

**[SWS\_Csm\_01044]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode, the Csm\_CallbackNotification shall

**[SWS\_Csm\_91017]**⌈If the CRYPTO\_OPERATIONMODE\_FINISH bit is set in job- >jobPrimitiveInputOutput.mode and CsmProcessingMode is set to CRYPTO\_PROCESSING\_ASYNC and CsmJobInterfaceUsePort is set to CRYPTO\_USE\_PORT\_OPTIMIZED, the CSM shall trigger CallbackNotification service.

jobPrimitiveInputOutput.mode and the corresponding

call the configured callback function.

8.3.12 **Scheduled functions**

**[SWS\_Csm\_00479]** ⌈

*Service ID[hex]:* 0x01

*Available via:* SchM\_Csm.h

**8.4 Expected Interfaces**

development error notification.

8.3.12.1 **Csm\_MainFunction**

*Service name:* Csm\_MainFunction

)

*Syntax:* void Csm\_MainFunction( void

<span id="page-68-1"></span>⌋ (SRS\_BSW\_00373, SRS\_BSW\_00432)

<span id="page-68-2"></span>8.4.1 **Interfaces to Standard Software Modules**

⌋()

⌋()

<span id="page-68-0"></span>⌋()

listed. ⌋()

⌋()

69 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**[SWS\_Csm\_00484]** ⌈In this section, all interfaces required from other modules are

**[SWS\_Csm\_00485]** ⌈The CSM module shall use an AUTOSAR Det module for

*Description:* API to be called cyclically to process the requested jobs. The Csm\_MainFunction shall check the queues for jobs to pass to the underlying CRYIF.

<span id="page-69-0"></span>8.4.2 **Mandatory Interfaces**

CryIf\_KeyExchangeCalcSecret

8.4.3 **Optional Interfaces**

**[SWS\_Csm\_00971]** ⌈

*Service ID[hex]:* 0x80

*Parameters (out):* None *Return value:* None

*Available via:* Csm.h

**8.5 Service Interface**

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

8.4.4 **Configurable interfaces** 

)

None

configurable.

<span id="page-69-3"></span>⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360)

8.4.4.1 **Csm\_ApplicationCallbackNotification**

*Service name:* Csm\_ApplicationCallbackNotification

<span id="page-69-2"></span>*API function Header File Description*

*Syntax:* void Csm\_ApplicationCallbackNotification( const uint32 jobID, Csm\_ResultType result

*Parameters (in):* jobID JobID of the operation that caused the callback

<span id="page-69-1"></span>CryIf\_CertificateParse CryIf\_CertificateVerify

CryIf\_ProcessJob CryIf\_CancelJob CryIf\_KeyElementSet CryIf\_KeySetValid CryIf\_KeyElementGet CryIf\_KeyElementCopy

CryIf\_KeyCopy CryIf\_RandomSeed CryIf\_KeyGenerate

*API function Description*

70 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

corresponding AUTOSAR service in terms of the SWC template. The interfaces

This chapter is an addition to the specification of the Csm module. Whereas the other

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

result Contains the result of the cryptographic operation.

*Description:* CSM notifies the application that a job has finished. The function name is

described here will be visible on the VFB and are used to generate the RTE between

<span id="page-70-0"></span>application software and the Csm module.

8.5.1 **Client-Server-Interfaces**

**[SWS\_Csm\_01905]** ⌈

IsService true

Possible Errors

Operations

CertificateParse

Variation --

CertificateVerify

Possible Errors

8.5.1.1 **CsmKeyManagement\_{Key}**

Name CsmKeyManagement\_{Key}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Comment Interface to execute the key management functions.

Variation ({ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE)

3 CSM\_E\_SMALL\_BUFFER

6 CSM\_E\_KEY\_READ\_FAIL

7 CSM\_E\_KEY\_WRITE\_FAIL

13 CSM\_E\_KEY\_EMPTY

8 CSM\_E\_KEY\_NOT\_AVAILABLE

10 CSM\_E\_KEY\_SIZE\_MISMATCH

Comments This function shall dispatch the certificate parse function to the CRYIF.

E\_OK Operation successful

E\_NOT\_OK Operation failed

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

71 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Comment Holds the identifier of the key

Comment Contains the result of the certificate

verification

Type Crypto\_VerifyResultType

containing the certificate to be verified

Holds the identifier of the key whose key element shall be the destination

Verifies the certificate stored in the key referenced by verifyKeyId with the certificate

Only certificates stored in the same Crypto Driver can be verified against each other. If the key element CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the verification of the validity period of the certificate indentified by verifyKeyId, it shall have

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Comment

Type uint32

Variation --

Direction IN

element.

stored in the key referenced by keyId.

the same format as the timestamp in the certificate

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

Comments This function shall copy all key elements from the source key to a target key.

E\_OK Operation successful

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

72 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

Comments

Variation --

Parameters

Possible Errors

KeyCopy

Possible Errors

Variation --

Parameters targetKeyId

Note:

verifyKeyId

verifyPtr

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Comment Holds the identifier of the key which is used to store the derived key.

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not available.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Derives a new key by using the key elements in the given key. The given key contains the key elements for the password and salt. The derived key is stored in the key

Type uint32

Variation --

Direction IN

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

element with the id 1 of the key identified by targetCryptoKeyId.

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMATCH

CSM\_E\_KEY\_SIZE\_MISMATCH

KeyDerive

Comments

Possible Errors

KeyElementCopy

Variation --

Parameters targetKeyId

73 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comments This function shall copy a key elements from one key to a target key

Comment

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not available.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMATCH

element of a target key.

Comment

Comment

operation.

element.

copy operation.

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Variation --

keyElementId

targetKeyId

targetKeyElementId

Parameters

Possible Errors

KeyElementCopyPartial

74 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comments This function shall copy parts of a a key elements from one key to parts of a target key

AUTOSAR CP Release 4.4.0

Holds the identifier of the key element which shall be the source for the copy

Holds the identifier of the key whose key element shall be the destination

Holds the identifier of the key element which shall be the destination for the

Comment

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Comment

Comment

Comment

Comment

operation.

copy operation.

copy operation.

be copied.

element.

copy operation.

Comment Specifies the number of bytes that shall

Holds the identifier of the key whose key element shall be the destination

Holds the identifier of the key element which shall be the destination for the

Variation --

keyElementId

keyElementSourceOffset

keyElementTargetOffset

keyElementCopyLength

targetKeyId

targetKeyElementId

Parameters

75 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Holds the identifier of the key element which shall be the source for the copy

This is the offset of the source key element indicating the start index of the

This is the offset of the destination key element indicating the start index of the

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Comment Holds the identifier of the key element

Comment Holds the data to the key element bytes

Comment Contains the number of key element

to be read.

to be written.

bytes.

Type Csm\_KeyDataType\_{Crypto}

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not available.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

Comments Retrieves the key element bytes from a specific key element of the key and stores the

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMATCH

key element in the provided buffer.

keyElementId

keyPtr

keyLength

76 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_OK Operation successful

E\_NOT\_OK Operation failed

Possible Errors

KeyElementGet

Variation --

Parameters

Possible Errors

Comment Holds the identifier of the key element

Comment Holds the data to the key element bytes

Comment Contains the number of key element

to be processed.

Type Csm\_KeyDataType\_{Crypto}

bytes.

to be written.

CSM\_E\_BUSY Request failed, service is still busy.

KeyElementSet

Variation --

Parameters

Possible Errors

Comments Sets the given key element bytes to the key.

keyElementId

keyPtr

keyLength

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_READ\_FAIL The service request failed because read access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not available.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write access was denied.

CSM\_E\_KEY\_NOT\_AVAILABLE The service request failed because the key is not available.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed because the key element is not

77 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

E\_OK Operation successful

E\_NOT\_OK Operation failed

partially accessible and the provided key element length is too short or too long for that key element.

KeyExchangeCalcPubVal

Variation --

Parameters

Possible Errors

Comments

Variation --

KeyExchangeCalcSecret

78 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comments Calculates the public value of the current user for the key exchange and stores the

Comment

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a

value

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

Type Csm\_DataPtr

public key in the provided buffer

publicValuePtr

publicValueLengthPtr

key element in the same key.

Parameters partnerPublicValuePtr Comment

AUTOSAR CP Release 4.4.0

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this parameter shall contain the size of the

publicValuePtr. When the request has finished, the actual length of the returned value shall be stored.

buffer in bytes provided by

Comment Contains the pointer to the data where the public value shall be stored.

> Holds the pointer to the memory location containing the partner's public

Comment Contains the number of bytes of the partner pulic value

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

Direction IN

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Operation successful

Comments Generates new key material and store it in the key identified by keyId.

E\_OK Operation successful

E\_OK Operation successful

E\_NOT\_OK Operation failed

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

Comments Sets the given key element bytes to the key.

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

partnerPublicValueLength

Possible Errors

KeyGenerate

Variation --

Possible Errors

KeySetValid

Variation --

Possible Errors

RandomSeed

79 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

Comment Holds the data which shall be used for the random seed initialization.

Comment Contains the length of the seed in

Type Csm\_DataPtr

bytes.

Variation --

Direction IN

Type uint32

Variation --

Direction IN

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

Comments Feeds the key element CRYPTO\_KE\_RANDOM\_SEED with a random seed.

E\_OK Operation successful

Comment Synchronous processing interface to execute the hash calculation.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

Variation --

seedPtr

seedLength

8.5.1.2 **CsmHash\_{PrimitiveCfg}**

Name CsmHash\_{PrimitiveCfg}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Comments Streaming approach of the hash calculation.

3 CSM\_E\_SMALL\_BUFFER

Parameters

Possible Errors

⌋ (SRS\_Csm\_00066)

**[SWS\_Csm\_00946]** ⌈

IsService true

Variation

Possible Errors

Operations

Hash

80 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the data to be hashed.

Type Csm\_HashDataType\_{Crypto}

be hashed.

Comment Contains the data of the hash.

Type Csm\_HashResultType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the hash.

Direction IN

Type uint32

Variation --

Direction IN

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

Variation --

CSM\_E\_BUSY Request failed, service is still busy.

E\_OK Operation successful

Comment Synchronous processing interface to execute the MAC generation.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

E\_NOT\_OK Operation failed

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the data to

Variation --

dataBuffer

dataLength

resultBuffer

resultLength

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_09000]** ⌈

IsService true

8.5.1.3 **CsmMacGenerate\_{PrimitiveCfg}**

Name CsmMacGenerate\_{PrimitiveCfg}

Parameters

Possible Errors

81 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

Contains the data from which a MAC

Contains the length in bytes of the data from which a MAC shall be generated

Contains the data of the MAC.

Type Csm\_MacGenerateResultType\_{Crypto

Contains the length in bytes of the

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

shall be generated of.

Type Csm\_MacGenerateDataType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

location pointed to by the MAC pointer.

10 CSM\_E\_KEY\_SIZE\_MISMATCH

Comments Uses the given data to perform a MAC generation and stores the MAC in the memory

t

Commen

Direction IN

Type uint32

Variation --

Direction IN

Commen

of.

}

MAC.

Direction OUT

Commen

t

t

Possible Errors

Operations

MacGenerate

Variation --

dataBuffer

dataLength

resultBuffer

Parameter

s

82 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

t

resultLength Commen

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Type uint32

Direction INOUT

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

E\_OK Operation successful

Comment Synchronous processing interface to execute the MAC verification.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMATC

Possible Errors

H

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00936]** ⌈

IsService true

Variation

Possible Errors

Operations

MacVerify

8.5.1.4 **CsmMacVerify\_{PrimitiveCfg}**

Name CsmMacVerify\_{PrimitiveCfg}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

83 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comments Uses the given data to perform a MAC generation and stores the MAC in the memory

Comment Contains the data from which a MAC shall be generated of.

Type Csm\_MacVerifyDataType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the data for whichs MAC shall be verified.

Comment Contains the MAC to be verified.

Type Csm\_MacVerifyCompareType\_{Crypto}

Comment Contains the length in BITS of the MAC

to be verified.

Comment Contains the verification result.

partially accessible and the provided key element

Type Crypto\_VerifyResultType

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Direction IN

Type uint32

Variation --

Direction IN

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed because the key element is not

location pointed to by the MAC pointer.

Variation --

dataBuffer

dataLength

compareBuffer

compareLength

resultBuffer

Parameters

Possible Errors

84 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_OK Operation successful

E\_NOT\_OK Operation failed

length is too short or too long for that key element.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00947]** ⌈

IsService true

Variation

Possible Errors

Operations

Encrypt

Variation --

Parameters

8.5.1.5 **CsmEncrypt\_{PrimitiveCfg}**

Name CsmEncrypt\_{PrimitiveCfg}

NAME)}

result pointer.

dataBuffer

dataLength

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

Comment Synchronous processing interface to execute the encryption.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

85 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Direction IN

Type uint32

Comments Encrypts the given data and store the ciphertext in the memory location pointed by the

Comment Contains the data to be encrypted.

Type Csm\_EncryptDataType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the data to be encrypted.

Comment Contains the data of the cipher.

Type Csm\_EncryptResultType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

cipher.

Variation --

Direction IN

Direction OUT

Type uint32

Direction INOUT

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_NOT\_OK Operation failed

Comment Synchronous processing interface to execute the decryption.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CSM\_E\_KEY\_SIZE\_MISMATCH

result

resultLength

⌋ (SRS\_CryptoStack\_00906)

**[SWS\_Csm\_01906]** ⌈

IsService true

Variation

Possible Errors

8.5.1.6 **CsmDecrypt\_{PrimitiveCfg}**

Name CsmDecrypt\_{PrimitiveCfg}

NAME)}

0 E\_OK

1 E\_NOT\_OK

Possible Errors

86 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the data to be decrypted.

Type Csm\_DecryptDataType\_{Crypto}

Direction IN

Type uint32

Variation --

Direction IN

Direction OUT

Type uint32

Direction INOUT

Variation --

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the data to be decrypted.

Comment Contains the data of the decrypted

Type Csm\_DecryptResultType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives. SHORT-NAME}

Comment Contains the length in bytes of the decrypted plaintext.

plaintext.

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

Comments Streaming approach of the decryption.

dataBuffer

dataLength

resultBuffer

resultLength

Operations

Decrypt

Variation --

Parameters

Possible Errors

10 CSM\_E\_KEY\_SIZE\_MISMATCH

87 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_OK Operation successful

E\_NOT\_OK Operation failed

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

Comment Synchronous processing interface to execute the AEAD encryption.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CSM\_E\_KEY\_SIZE\_MISMATCH

8.5.1.7 **CsmAEADEncrypt\_{PrimitiveCfg}**

Name CsmAEADEncrypt\_{PrimitiveCfg}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

Streaming approach of the AEAD encryption.

10 CSM\_E\_KEY\_SIZE\_MISMATCH

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01910]** ⌈

IsService true

Variation

Possible Errors

Operations

Comment

Parameter

plaintextBuffer

s

s

AEADEncrypt

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

88 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comme nt

AEAD.

Contains the plaintext to be encrypted with

Type Csm\_AEADEncryptPlaintextType\_{Crypto}

Variatio Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

This element Contains the length in bytes of the plaintext to be encrypted with AEAD.

Contains the data of the header (that is not part of the encryption but authentication).

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in bytes of the data of

Type Csm\_AEADEncryptAssociatedDataType\_{Cr

n NAME}

Type uint32

IN

--

IN

ypto}

NAME}

the header.

nt Contains the data of the AEAD cipher.

Type Csm\_AEADEncryptCiphertextType\_{Crypto}

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in bytes of the data of

IN

--

IN

NAME}

OUT

the AEAD cipher.

Directio n

Comme nt

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Type uint32

--

INOUT

Type uint32

plaintextLength

associatedDataBuffer

associatedDataLength

ciphertextBuffer

ciphertextLengthPtr

89 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in bytes of the data of

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

nt Contains the data of the Tag.

NAME}

OUT

the Tag.

Type Csm\_AEADEncryptTagType\_{Crypto}

Comme

Variatio n

Directio n

Comme nt

Variatio n

Directio n

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

Comment Synchronous processing interface to execute the AEAD decryption.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

E\_OK Operation successful

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMAT

8.5.1.8 **CsmAEADDecrypt\_{PrimitiveCfg}**

Name CsmAEADDecrypt\_{PrimitiveCfg}

0 E\_OK

1 E\_NOT\_OK

NAME)}

Type uint32

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

--

INOUT

90 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

tagBuffer

tagLength

Possible Errors

CH

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01915]** ⌈

IsService true

Variation

Possible Errors

Contains the ciphertext to be decrypted with

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in bytes of the ciphertext

Contains the data of the header (that is not part of the encryption but authentication) .

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in bytes of the data of

Type Csm\_AEADDecryptAssociatedDataType\_{Cr

Type Csm\_AEADDecryptCiphertextType\_{Crypto}

to be decrypted with AEAD.

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

Streaming approach of the AEAD decryption.

Comme nt

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme nt

Type uint32

AEAD.

NAME}

IN

--

IN

ypto}

NAME}

the header.

IN

Operations

Comment

Parameter

s

s

AEADDecrypt

Variation --

ciphertextBuffer

ciphertextLength

associatedDataBuffer

associatedDataLength

10 CSM\_E\_KEY\_SIZE\_MISMATCH

91 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variatio --

Type uint32

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in BITS of the data of the

Contains the data of the decrypted AEAD

Crypto = {ecuc/Csm/CsmPrimitives.SHORT-

Contains the length in bytes of the data of

Type Csm\_AEADDecryptPlaintextType\_{Crypto}

the decrypted AEAD plaintext.

n

tagBuffer

tagLength

plaintextBuffer

plaintextLength

resultBuffer

Directio n

Comme

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme nt

Variatio n

Directio n

Comme

Variatio n

Directio n

Possible E\_OK Operation successful

Type uint32

--

--

OUT

INOUT

nt Contains the verification result.

Type Crypto\_VerifyResultType

IN

NAME}

IN

Tag.

--

IN

plaintext.

NAME}

OUT

Type uint32

nt Contains the data of the Tag.

Type Csm\_AEADDecryptTagType\_{Crypto}

92 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

Errors E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMAT

8.5.1.9 **CsmSignatureGenerate\_{PrimitiveCfg}**

Name CsmSignatureGenerate\_{PrimitiveCfg}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

Comments Streaming approach of the signature generation.

10 CSM\_E\_KEY\_SIZE\_MISMATCH

Comment Synchronous processing interface to generate a signature.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

CH

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00903]** ⌈

IsService true

Variation

Possible Errors

Operations

SignatureGenerate

dataBuffer

Variation --

Parameter

s

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

93 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

o}

Commen

Contains the data from which the signature

shall be generated.

Type Csm\_SignatureGenerateDataType\_{Crypt

t

Contains the length in bytes of the data from which the signature shall be

Variation Crypto = {ecuc/Csm/CsmPrimitives.

Contains the signature.

Variation Crypto = {ecuc/Csm/CsmPrimitives.

SHORT-NAME}

signature.

Type Csm\_SignatureGenerateResultType\_{Cryp

Contains the length in bytes of the

Request failed because the key element is not partially accessible and the provided key element length is too

short or too long for that key element.

SHORT-NAME}

generated.

Direction IN

Type uint32

Variation --

Direction IN

Direction OUT

Type uint32

Direction INOUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Variation --

Commen

t

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_OK Operation successful

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMAT

8.5.1.10 **CsmSignatureVerify\_{PrimitiveCfg}**

Name CsmSignatureVerify\_{PrimitiveCfg}

to}

Commen

t

Commen

t

dataLength

resultBuffer

resultLength

Possible Errors

CH

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00943]** ⌈

94 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Contains the data for whichs signature

Contains the length in bytes of the data for

whichs signature shall be verified.

Contains the signature to be verified.

Type Csm\_SignatureVerifyCompareType\_{Cryp

Variation Crypto = {ecuc/Csm/CsmPrimitives.

SHORT-NAME}

Type Csm\_SignatureVerifyDataType\_{Crypto}

Variation Crypto = {ecuc/Csm/CsmPrimitives.

shall be verified.

SHORT-NAME}

Comment Synchronous processing interface to execute the signature verification.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

IsService true

NAME)}

Comments Interface to verify a signature.

dataBuffer

dataLength

compareBuffer

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

Variation

Possible Errors

Operations

SignatureVerify

Variation --

Parameter

s

95 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Direction IN

Commen

Direction IN

Type uint32

Variation --

Direction IN

to}

Commen

Commen

t

t

t

Contains the length in bytes of the

Contains the verification result.

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for that key element.

Type Crypto\_VerifyResultType

signature to be verified.

Commen

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

Commen

t

t

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

Comment Synchronous processing interface to execute the random number generation.

Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

4 CSM\_E\_ENTROPY\_EXHAUSTION

E\_OK Operation successful

E\_NOT\_OK Operation failed

CSM\_E\_KEY\_SIZE\_MISMATC

8.5.1.11 **CsmRandomGenerate\_{PrimitiveCfg}**

Name CsmRandomGenerate\_{PrimitiveCfg}

NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

96 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

compareLength

resultBuffer

Possible Errors

H

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00902]** ⌈

IsService true

Variation

Possible Errors

nt Contains the random number

SHORT-NAME}

of random number.

pto}

Direction OUT

Type uint32

Direction INOUT

Variation --

is exhausted.

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

E\_NOT\_OK Operation failed

CSM\_E\_ENTROPY\_EXHAUSTI

<span id="page-96-0"></span>8.5.2 **Client-Server-Interfaces (DATA\_REFERENCES)**

Comme nt

Type Csm\_RandomGenerateResultType\_{Cry

Request failed, entropy of random number generator

Contains the length in bytes of the data

Variation Crypto = {ecuc/Csm/CsmPrimitives.

Synchronous processing interface to execute the random number generation.

Comme

Operations

Comment

Parameter

Possible Errors

s

Variation --

resultBuffer

resultLength

ON

8.5.2.1 **CsmHash**

**[SWS\_Csm\_91051]** ⌈

IsService true

Possible Errors

Name CsmHash

⌋ (SRS\_CryptoStack\_00090)

s

RandomGenerate

97 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Asynchronous processing interface to execute the hash calculation.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

CSM\_E\_JOB\_CANCELED

Comments Utilize the random seed service.

dataBuffer

dataLength

resultBuffer

resultLength

Operations

CancelJob

Possible Errors

Hash

Variation --

Parameters

Variation --

Comments Cancels the job.

3 CSM\_E\_SMALL\_BUFFER

12 CSM\_E\_JOB\_CANCELED

E\_OK Request successful, job has been removed; or job is

E\_NOT\_OK Request failed, job couldn't be removed.

notification.

currently not actively processed.

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Type Csm\_DataPtr

The job has been marked to be aborted at the next opportunity. It will be further processed until the job finish

Comment References the data to be hashed.

Comment Contains the length in bytes of the data to

be hashed.

Comment References the data of the hash.

Comment Contains the length in bytes of the hash.

98 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Variation --

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

Comment Asynchronous processing interface to execute the MAC generation.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

CSM\_E\_JOB\_CANCELED

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

Possible Errors

⌋ (SRS\_CryptoStack\_00090)

8.5.2.2 **CsmMacGenerate**

Name CsmMacGenerate

**[SWS\_Csm\_91052]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Variation --

Comments Cancels the job.

Direction INOUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

99 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK Request failed, job couldn't be removed.

E\_OK Request successful, job has been removed; or job

finish notification.

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

Comment References the data from which a MAC shall be generated of.

generated of.

Comment References the data of the MAC.

Comment Contains the length in bytes of the

Contains the length in bytes of the data from which a MAC shall be

Type Csm\_DataPtr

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

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Type Csm\_DataPtr

MAC.

Comment

100 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_OK Operation successful

E\_NOT\_OK --

Comments Uses the given data to perform a MAC generation and stores the MAC in the memory

location pointed to by the MAC pointer.

MacGenerate

Variation --

dataBuffer

dataLength

resultBuffer

resultLength

Parameters

Possible Errors

⌋ (SRS\_CryptoStack\_00090)

Name CsmMacVerify

Comment Asynchronous processing interface to execute the MAC verification.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

CSM\_E\_JOB\_CANCELED

location pointed to by the MAC pointer.

1 E\_NOT\_OK

2 CSM\_E\_BUSY

8.5.2.3 **CsmMacVerify**

**[SWS\_Csm\_91053]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

MacVerify

Variation --

Variation --

Comments Cancels the job.

101 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Parameters dataBuffer Comment References the data from which a

Comments Uses the given data to perform a MAC generation and stores the MAC in the memory

E\_OK Request successful, job has been removed; or job

finish notification.

E\_NOT\_OK Request failed, job couldn't be removed.

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

MAC shall be generated of.

Comment Contains the length in bytes of the

Comment References the MAC to be verified.

Comment Contains the length in BITS of the MAC to be verified.

Comment Contains the verification result.

Type Crypto\_VerifyResultType

data for whichs MAC shall be verified.

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Operation successful

E\_NOT\_OK --

Direction OUT

Type Csm\_DataPtr

dataLength

compareBuffer

compareLength

resultBuffer

⌋ (SRS\_CryptoStack\_00090)

Possible Errors

102 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

8.5.2.4 **CsmEncrypt**

**[SWS\_Csm\_91054]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Encrypt

Variation --

Parameters dataBuffer

Variation --

Comments Cancels the job.

CSM\_E\_JOB\_CANCELED

the result pointer.

Name CsmEncrypt

Comment Asynchronous processing interface to execute the encryption.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

103 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comments Encrypts the given data and stores the ciphertext in the memory location pointed by

E\_OK Request successful, job has been removed; or job

finish notification.

E\_NOT\_OK Request failed, job couldn't be removed.

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

Comment References the data to be encrypted.

Type Csm\_DataPtr

Variation --

Comment Contains the length in bytes of the data to be encrypted.

Comment References the data of the cipher.

Comment Contains the length in bytes of the

cipher.

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_NOT\_OK --

Type Csm\_DataPtr

dataLength

result

resultLength

⌋ (SRS\_CryptoStack\_00090)

Name CsmDecrypt

8.5.2.5 **CsmDecrypt**

**[SWS\_Csm\_91055]** ⌈

IsService true

Possible Errors

Possible Errors

104 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Asynchronous processing interface to execute the decryption.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

Operations

CancelJob

Possible Errors

Decrypt

Variation --

Parameters

Variation --

Comments Cancels the job.

CSM\_E\_JOB\_CANCELED

resultBuffer pointer.

dataBuffer

dataLength

10 CSM\_E\_KEY\_SIZE\_MISMATCH

E\_OK Request successful, job has been removed; or job

finish notification.

E\_NOT\_OK Request failed, job couldn't be removed.

Comments Decrypts the given data and stores the plaintext in the memory location pointed by the

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

Comment References the data to be decrypted.

Comment Contains the length in bytes of the data to be decrypted.

decrypted plaintext.

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

Direction IN

105 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

resultBuffer Comment References the data of the

Comment Contains the length in bytes of the decrypted plaintext.

Type Csm\_DataPtr

Variation --

resultLength

⌋ (SRS\_CryptoStack\_00090)

8.5.2.6 **CsmAEADEncrypt**

Name CsmAEADEncrypt

**[SWS\_Csm\_91056]** ⌈

IsService true

Possible Errors

Possible Errors

Direction OUT

Type uint32

Direction INOUT

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

Comment Asynchronous processing interface to execute the AEAD encryption.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

E\_NOT\_OK --

106 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment References the plaintext to be encrypted with AEAD.

with AEAD.

authentication).

Comment Contains the length in bytes of the data of the header.

Comment References the data of the AEAD

Comment Contains the length in bytes of the data of the AEAD cipher.

cipher.

Type Csm\_DataPtr

Type Csm\_DataPtr

This element Contains the length in bytes of the plaintext to be encrypted

References the data of the header (that is not part of the encryption but

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

Type uint32

Variation --

Comment

Comment

Operations

AEADEncrypt

Variation --

Parameters

Comments Streaming approach of the AEAD encryption.

plaintextBuffer

plaintextLength

associatedDataBuffer

associatedDataLength

ciphertextBuffer

ciphertextLengthPtr

107 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment References the data of the Tag.

Comment Contains the length in bytes of the data of the Tag.

Direction INOUT

Variation --

Direction OUT

Type uint32

Direction INOUT

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Request successful, job has been removed; or job

finish notification.

E\_NOT\_OK Request failed, job couldn't be removed.

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_NOT\_OK --

Type Csm\_DataPtr

tagBuffer

tagLength

Possible Errors

CancelJob

Possible Errors

Variation --

Comments Cancels the job.

⌋ (SRS\_CryptoStack\_00090)

8.5.2.7 **CsmAEADDecrypt**

Name CsmAEADDecrypt

**[SWS\_Csm\_91057]** ⌈

CSM\_E\_JOB\_CANCELED

108 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment References the ciphertext to be decrypted with AEAD.

Comment Contains the length in bytes of the

authentication).

Type Csm\_DataPtr

ciphertext to be decrypted with AEAD.

References the data of the header (that is not part of the encryption but

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction IN

associatedDataLength Comment Contains the length in bytes of the

Comment

Comment Asynchronous processing interface to execute the AEAD decryption.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

Comments Streaming approach of the AEAD decryption.

ciphertextBuffer

ciphertextLength

associatedDataBuffer

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

IsService true

Possible Errors

Operations

AEADDecrypt

Variation --

Parameters

109 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

data of the header.

Comment References the data of the Tag.

Comment Contains the length in BITS of the data

Comment References the data of the decrypted

Comment Contains the length in bytes of the

Comment Contains the verification result.

Type Crypto\_VerifyResultType

data of the decrypted AEAD plaintext.

AEAD plaintext.

Type uint32

Variation --

Direction IN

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

Variation --

Direction OUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

Type Csm\_DataPtr

Type Csm\_DataPtr

of the Tag.

tagBuffer

tagLength

plaintextBuffer

plaintextLength

resultBuffer

Possible Errors

110 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_OK Operation successful

E\_NOT\_OK --

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Request successful, job has been removed; or job

finish notification.

E\_NOT\_OK Request failed, job couldn't be removed.

Comment Asynchronous processing interface to generate a signature.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

CancelJob

Possible Errors

Variation --

Comments Cancels the job.

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91058]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Comments Cancels the job.

8.5.2.8 **CsmSignatureGenerate**

Name CsmSignatureGenerate

CSM\_E\_JOB\_CANCELED

111 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

Comment References the data from which the signature shall be generated.

> Contains the length in bytes of the data from which the signature shall be

E\_OK Request successful, job has been removed; or job

finish notification.

Type Csm\_DataPtr

generated.

Comment References the signature.

signature.

Comment Contains the length in bytes of the

Type Csm\_DataPtr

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

Comment

E\_NOT\_OK Request failed, job couldn't be removed.

is currently not actively processed.

Variation --

SignatureGenerate

Variation --

Parameters

Possible Errors

CSM\_E\_JOB\_CANCELED

Comments Operation to generate a signature.

dataBuffer

dataLength

resultBuffer

resultLength

Possible Errors

112 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

E\_OK Operation successful

E\_NOT\_OK --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

Comment Asynchronous processing interface to execute the signature verification.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

9 CSM\_E\_KEY\_NOT\_VALID

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

0 E\_OK

CSM\_E\_JOB\_CANCELED

1 E\_NOT\_OK

2 CSM\_E\_BUSY

⌋ (SRS\_CryptoStack\_00090)

8.5.2.9 **CsmSignatureVerify**

Name CsmSignatureVerify

**[SWS\_Csm\_91059]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Variation --

Comments Cancels the job.

113 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_NOT\_OK Request failed, job couldn't be removed.

E\_OK Request successful, job has been removed; or job

finish notification.

is currently not actively processed.

The job has been marked to be aborted at the next opportunity. It will be further processed until the job

Comment References the data for which

Type Csm\_DataPtr

verified.

verified.

Type Csm\_DataPtr

Comment References the signature to be

Comment Contains the length in bytes of the signature to be verified.

Comment Contains the verification result.

Type Crypto\_VerifyResultType

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

Direction OUT

Comment

signature shall be verified.

Contains the length in bytes of the data for which signature shall be

SignatureVerify

Variation --

Parameters

Possible Errors

Comments Operation to verify a signature.

dataBuffer

dataLength

compareBuffer

compareLength

resultBuffer

114 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_KEY\_NOT\_VALID Request failed, the key is not valid.

E\_OK Operation successful

E\_NOT\_OK --

CSM\_E\_KEY\_SIZE\_MISMATCH Request failed, a key element has the wrong size.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Comment Asynchronous processing interface to execute the random number generation.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

12 CSM\_E\_JOB\_CANCELED

4 CSM\_E\_ENTROPY\_EXHAUSTION

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_91060]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Variation --

RandomGenerate

Variation --

Comments Cancels the job.

8.5.2.10 **CsmRandomGenerate**

Name CsmRandomGenerate

0 E\_OK

1 E\_NOT\_OK

CSM\_E\_JOB\_CANCELED

resultBuffer pointer.

2 CSM\_E\_BUSY

115 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Parameters resultBuffer Comment References the random number.

Comments Generates a random number and stores it in the memory location pointed by the

E\_OK Request successful, job has been removed; or

E\_NOT\_OK Request failed, job couldn't be removed.

job is currently not actively processed.

until the job finish notification.

The job has been marked to be aborted at the next opportunity. It will be further processed

Comment Contains the length in bytes of the data of random number.

Type Csm\_DataPtr

Variation --

resultLength

⌋ (SRS\_CryptoStack\_00090)

8.5.3.1 **CsmJobKeySetValid**

Name CsmJobKeySetValid

Comments Cancels the job.

Variation --

Comment Interface to set a key valid.

**[SWS\_Csm\_91035]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Direction OUT

Type uint32

Direction INOUT

generator is exhausted.

Variation --

E\_OK Operation successful

CSM\_E\_BUSY Request failed, service is still busy.

CSM\_E\_ENTROPY\_EXHAUSTION Request failed, entropy of random number

E\_NOT\_OK --

<span id="page-115-0"></span>8.5.3 **Client-Server-Interfaces (Key Management)**

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

12 CSM\_E\_JOB\_CANCELED

116 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Identifier of the key.

Type uint32

Variation --

Direction IN

E\_OK Operation successful

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

CSM\_E\_JOB\_CANCELED Failed, service is still busy

E\_NOT\_OK Operation failed

117 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Possible Errors

KeySetValid

Variation --

Parameters key

8.5.3.2 **CsmJobRandomSeed**

Name CsmJobRandomSeed

Comment Interface to random seed operation.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

12 CSM\_E\_JOB\_CANCELED

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

**[SWS\_Csm\_91036]** ⌈

IsService true

Comments Cancels the job.

Possible Errors

Operations

CancelJob

Variation --

Possible Errors

⌋ ()

Comments Operation to set a key valid.

Possible Errors

RandomSeed

Variation --

Parameters

Possible Errors

⌋ ()

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

Comment Identifier of the key.

Comment Holds the data which shall be used for the random seed initialization.

Comment Contains the length of the seed in bytes.

Type uint32

Variation --

Direction IN

Variation --

Direction IN

Type uint32

Variation --

Direction IN

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

Type Csm\_DataPtr

E\_NOT\_OK Operation failed

Comments Utilize the random seed service.

key

seedPtr

seedLength

8.5.3.3 **CsmJobKeyGenerate**

Name CsmJobKeyGenerate

Comment Interface to execute key generation.

**[SWS\_Csm\_91037]** ⌈

IsService true

118 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

119 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Possible Errors

Operations

CancelJob

Possible Errors

KeyGenerate

Variation --

Parameters key

8.5.3.4 **CsmJobKeyDerive**

Name CsmJobKeyDerive

**[SWS\_Csm\_91038]** ⌈

Possible Errors

⌋ ()

Variation --

Comments Cancels the job.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

Comments Generates new key material and stores it in the key identified by keyId.

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

Comment Identifier of the key.

Type uint32

Variation --

Direction IN

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_NOT\_OK Operation failed

Comment Interface to execute key derive.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

6 CSM\_E\_KEY\_READ\_FAIL

7 CSM\_E\_KEY\_WRITE\_FAIL

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

10 CSM\_E\_KEY\_SIZE\_MISMATCH

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

element with the id 1 of the key identified by targetCryptoKeyId.

Derives a new key by using the key elements in the given key. The given key contains the key elements for the password and salt. The derived key is stored in the key

Comment Identifier of the key.

derived key.

Holds the identifier of the key which is used to store the

Type uint32

Variation --

Direction IN

Type uint32

Comment

E\_NOT\_OK Operation failed

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

KeyDerive

Comments

Parameters

Variation --

key

targetKeyId

Variation --

Comments Cancels the job.

120 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Request failed because the key element is not partially accessible and the provided key element length is too short or too long for

uninitialized source key element.

Variation --

Direction IN

access was denied.

access was denied.

that key element.

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

CSM\_E\_KEY\_READ\_FAIL The service request failed because read

CSM\_E\_KEY\_WRITE\_FAIL The service request failed because write

CSM\_E\_KEY\_EMPTY The service request failed because of

E\_NOT\_OK Operation failed

Comment Interface to execute calculation of the public value for key exchange.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

CSM\_E\_KEY\_SIZE\_MISMATCH

8.5.3.5 **CsmJobKeyExchangeCalcPubVal**

Name CsmJobKeyExchangeCalcPubVal

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Possible Errors

⌋ ()

**[SWS\_Csm\_91039]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Variation --

Comments Cancels the job.

121 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Holds a pointer to the memory location in which the public value length in bytes is stored. On calling this function, this

the returned value shall be stored.

Comment Contains the pointer to the data where the public value shall be stored.

parameter shall contain the size of the buffer in bytes provided by publicValuePtr. When the request has finished, the actual length of

Possible Errors

KeyExchangeCalcPubVal

key

publicValuePtr

publicValueLengthPtr

Variation --

Parameters

Possible Errors

⌋ ()

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

Comments Calculates the public value of the current user for the key exchange and stores the

Type uint32

Variation --

Direction IN

Comment

Variation --

Direction OUT

Type uint32

Variation --

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

Direction OUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source

Type Csm\_DataPtr

Comment Identifier of the key.

E\_NOT\_OK Operation failed

public key in the provided buffer.

122 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

key element.

8.5.3.6 **CsmJobKeyExchangeCalcSecret**

Name CsmJobKeyExchangeCalcSecret

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

Comment Interface to execute calculation of shared secret for key exchange.

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

3 CSM\_E\_SMALL\_BUFFER

12 CSM\_E\_JOB\_CANCELED

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

Calculates the shared secret key for the key exchange with the key material of the key identified by the keyId and the partner public key. The shared secret key is stored as a

Type uint32

Variation --

Direction IN

Comment Identifier of the key.

value.

Holds the pointer to the memory location containing the partner's public

E\_NOT\_OK Operation failed

key element in the same key.

partnerPublicValuePtr Comment

13 CSM\_E\_KEY\_EMPTY

**[SWS\_Csm\_91040]** ⌈

IsService true

Possible Errors

Operations

CancelJob

Possible Errors

Comments

Parameters

Variation --

Variation --

Comments Cancels the job.

KeyExchangeCalcSecret

key

123 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Contains the number of bytes of the partner public value.

Type Csm\_DataPtr

Variation --

Direction IN

Type uint32

Variation --

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

Direction OUT

CSM\_E\_SMALL\_BUFFER The provided buffer is too small to store the result.

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

partnerPublicValueLength

8.5.3.7 **CsmJobCertificateParse**

Name CsmJobCertificateParse

Comment Interface to execute certificate parsing.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

**[SWS\_Csm\_91041]** ⌈

IsService true

Comments Cancels the job.

Possible Errors

Operations

CancelJob

Variation --

Possible Errors

⌋ ()

124 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Comment Identifier of the key.

Type uint32

Variation --

Direction IN

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

Comments This function shall dispatch the certificate parse function to the CRYIF.

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

Possible Errors

CertificateParse

Variation --

Parameters key

8.5.3.8 **CsmJobCertificateVerify**

Name CsmJobCertificateVerify

Comment Interface to execute certificate verification.

0 E\_OK

1 E\_NOT\_OK

2 CSM\_E\_BUSY

12 CSM\_E\_JOB\_CANCELED

13 CSM\_E\_KEY\_EMPTY

Variation Primitive = {ecuc(Csm/CsmPrimitives.SHORT-NAME)}

**[SWS\_Csm\_91042]** ⌈

IsService true

Possible Errors

Operations

Possible Errors

⌋ ()

125 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CancelJob

Possible Errors

Variation --

CertificateVerify

Comments

Variation --

Parameters

Possible Errors

Comments Cancels the job.

Note:

key

verifyKeyId

verifyPtr

E\_OK Operation successful

CSM\_E\_JOB\_CANCELED Failed, service is still busy

Verifies the certificate stored in the key referenced by verifyKeyId with the certificate

Only certificates stored in the same Crypto Driver can be verified against each other. If the key element CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used for the verification of the validity period of the certificate identified by verifyKeyId, it shall have

Type uint32

Variation --

Direction IN

Type uint32

Variation --

Direction IN

Variation --

Direction OUT

CSM\_E\_KEY\_EMPTY The service request failed because of uninitialized source key element.

Comment Identifier of the key.

Comment Holds the identifier of the key

Comment Contains the result of the certificate

verification.

Type Crypto\_VerifyResultType

containing the certificate to be verified.

E\_NOT\_OK Operation failed

the same format as the timestamp in the certificate.

stored in the key referenced by keyId.

126 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

E\_OK Operation successful

CSM\_E\_BUSY Failed, service is still busy

E\_NOT\_OK Operation failed

⌋ ()

Operations

CallbackNotification

Variation --

Parameters result

**[SWS\_Csm\_01029]** ⌈

Kind Enumeration

Range

<span id="page-126-0"></span>⌋ (SRS\_CryptoStack\_00090)

8.5.4 **Implementation Data Types**

8.5.4.1 **Crypto\_OperationModeType**

Name Crypto\_OperationModeType

8.5.3.9 **CallbackNotification**

IsService true

Variation --

Name CallbackNotification

Comment Interface for the callback notification.

Possible Errors -- --

Comments Notifies the application with a return value that the job has finished.

Type Csm\_ResultType

CRYPTO\_OPERATIONMODE\_START 0x01

CRYPTO\_OPERATIONMODE\_UPDATE 0x02

Variation --

Direction IN

Comment Return value that shall be returned to the application

**[SWS\_Csm\_00928]** ⌈

127 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

Operation Mode is "Start". The job's state shall be reset, i.e. previous input data and intermediate results

Operation Mode is "Update".

shall be deleted.

Used to calculate intermediate results.

streaming.

finalized.

The result of the verification is "true", i.e. the two compared elements are identical. This return

The result of the verification is "false", i.e. the two compared elements are not identical. This

return code shall be given as value "1".

code shall be given as value "0"

CRYPTO\_OPERATIONMODE\_STREAMSTART 0x03

CRYPTO\_OPERATIONMODE\_FINISH 0x04

CRYPTO\_OPERATIONMODE\_SINGLECALL 0x07

Enumeration which operation shall be performed. This enumeration is constructed from a bit mask, where the first bit indicates "Start", the second "Update" and the third

Description

Available

⌋ ()

Range

Variation --

via <none>

**[SWS\_Csm\_00828]** ⌈

Available

⌋ ()

Variation --

"Finish".

8.5.4.2 **Crypto\_VerifyResultType**

Name Crypto\_VerifyResultType

8.5.4.3 **Csm\_KeyDataType\_{Crypto}**

Name Csm\_KeyDataType\_{Crypto}

CRYPTO\_E\_VER\_OK 0x00

CRYPTO\_E\_VER\_NOT\_OK 0x01

Description Enumeration of the result type of verification operations.

via Rte\_Csm\_Type.h

**[SWS\_Csm\_01024]** ⌈

Kind Enumeration

128 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Kind Array Element type uint8

AUTOSAR CP Release 4.4.0

Operation Mode is "Stream Start". Mixture of "Start" and

Operation Mode is "Finish". The calculations shall be

Operation Mode is "Single Call". Mixture of "Start", "Update" and "Finish".

"Update". Used for

provided buffer is too small to store the result.

of random number generator is exhausted.

uninitialized source key element.

max({ecuc(Csm/CsmKeys/CsmKey/CsmKeyRef->CryIfKey/CryIfKeyRef->CryptoKey/ CryptoKeyTypeRef->CryptoKeyType/CryptoKeyElementRef->CryptoKeyElement/

CryptoKeyElementSize) Elements

Variation Crypto = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

Description Array long enough to store keys of all types

Size

Available

⌋ ()

via Rte\_Csm\_Type.h

8.5.4.4 **Csm\_ResultType**

Name Csm\_ResultType

from Std\_ReturnType

async.

**[SWS\_Csm\_91001]** ⌈

Kind Type

Derived

Range

Variation --

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00095)

Available

129 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Description Csm module specific return values for use in Std\_ReturnType that could occur on

E\_NOT\_OK 0x01 The service request failed.

E\_OK 0x00 The service request is successful.

E\_SMALL\_BUFFER 0x02 The service request failed because the

E\_ENTROPY\_EXHAUSTION 0x03 The service request failed because the entropy

E\_KEY\_READ\_FAIL 0x04 The service request failed because read access was denied.

E\_KEY\_NOT\_AVAILABLE 0x05 The service request failed because the key is not available.

E\_KEY\_NOT\_VALID 0x06 The service request failed because key was not valid.

E\_JOB\_CANCELED 0x07 The service request failed because the job was canceled

E\_KEY\_EMPTY 0x08 The service request failed because of

8.5.4.5 **Csm\_HashDataType\_{Crypto}**

Name Csm\_HashDataType\_{Crypto}

Elements

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00912]** ⌈

8.5.4.6 **Csm\_HashResultType\_{Crypto}**

Name Csm\_HashResultType\_{Crypto}

Elements

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00935]** ⌈

via Rte\_Csm\_Type.h

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/

Description Array long enough to store the data from which a MAC shall be generated.

CsmMacGenerateDataMaxLength} Elements

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Size {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashResultLength}

Description Array long enough to store the data which shall be hashed.

Variation Crypto={ecuc/Csm/CsmPrimitives.SHORT-NAME}

Description Array long enough to store the data of the hash.

8.5.4.7 **Csm\_MacGenerateDataType\_{Crypto}**

Name Csm\_MacGenerateDataType\_{Crypto}

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Size {ecuc(Csm/CsmPrimitives/CsmHash/CsmHashConfig/CsmHashDataMaxLength}

**[SWS\_Csm\_01920]** ⌈

Available

Available

Available

130 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00927]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00802]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00803]** ⌈

Available

Available

8.5.4.8 **Csm\_MacGenerateResultType\_{Crypto}**

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmMacGenerate/CsmMacGenerateConfig/

Kind Array Element type uint8

Description Array long enough to store the data for whichs MAC shall be verified.

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/ CsmMacVerifyCompareLength}/8 Elements

Size {ecuc(Csm/CsmPrimitives/CsmMacVerify/CsmMacVerifyConfig/ CsmMacVerifyDataMaxLength} Elements

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.10 **Csm\_MacVerifyCompareType\_{Crypto}**

Description Array long enough to store a MAC to be verified.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Name Csm\_MacVerifyCompareType\_{Crypto}

CsmMacGenerateResultLength} Elements

Description Array long enough to store the data of the MAC.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Name Csm\_MacGenerateResultType\_{Crypto}

8.5.4.9 **Csm\_MacVerifyDataType\_{Crypto}**

Name Csm\_MacVerifyDataType\_{Crypto}

131 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Available

Available

Available

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01921]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01922]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01923]** ⌈

8.5.4.11 **Csm\_EncryptDataType\_{Crypto}**

Kind Array Element type uint8

Kind Array Element type uint8

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/ CsmDecryptDataMaxLength} Elements

Size {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/ CsmEncryptResultMaxLength} Elements

Description Array long enough to store the data of the cipher.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.13 **Csm\_DecryptDataType\_{Crypto}**

Name Csm\_DecryptDataType\_{Crypto}

Size {ecuc(Csm/CsmPrimitives/CsmEncrypt/CsmEncryptConfig/ CsmEncryptDataMaxLength} Elements

Description Array long enough to store the data to be encrypted.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.12 **Csm\_EncryptResultType\_{Crypto}**

Name Csm\_EncryptResultType\_{Crypto}

Name Csm\_EncryptDataType\_{Crypto}

132 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Description Array long enough to store the data to be decrypted.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.14 **Csm\_DecryptResultType\_{Crypto}**

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmDecrypt/CsmDecryptConfig/ CsmDecryptResultMaxLength} Elements

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.15 **Csm\_AEADEncryptPlaintextType\_{Crypto}**

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Name Csm\_AEADEncryptAssociatedDataType\_{Crypto}

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/ CsmAEADEncryptPlaintextMaxLength} Elements

Description Array long enough to store the plaintext to be encrypted with AEAD.

8.5.4.16 **Csm\_AEADEncryptAssociatedDataType\_{Crypto}**

Kind Array Element type uint8

Name Csm\_AEADEncryptPlaintextType\_{Crypto}

Description Array long enough to store the data of the decrypted plaintext.

Name Csm\_DecryptResultType\_{Crypto}

Available

Available

Available

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01924]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01925]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01928]** ⌈

133 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/ CsmAEADEncryptAssociatedDataMaxLength} Elements

Description Array long enough to store the data of the header.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.17 **Csm\_AEADEncryptCiphertextType\_{Crypto}**

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/ CsmAEADEncryptCiphertextMaxLength} Elements

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADEncrypt/CsmAEADEncryptConfig/

Name Csm\_AEADEncryptCiphertextType\_{Crypto}

Description Array long enough to store the data of the cipher.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.18 **Csm\_AEADEncryptTagType\_{Crypto}**

CsmAEADEncryptTagLength)} Elements

8.5.4.19 **Csm\_AEADDecryptCiphertextType\_{Crypto}**

Description Array long enough to store the data of the Tag.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Name Csm\_AEADEncryptTagType\_{Crypto}

Available

Available

Available

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01927]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01926]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00922]** ⌈

134 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Name Csm\_AEADDecryptCiphertextType\_{Crypto}

Size {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Name Csm\_AEADDecryptAssociatedDataType\_{Crypto}

Description Array long enough to store the data of the header.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.21 **Csm\_AEADDecryptTagType\_{Crypto}**

Description Array long enough to store the data of the Tag.

Variation Crypto = {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Name Csm\_AEADDecryptTagType\_{Crypto}

Size {ecuc(Csm/CsmAEADDecrypt/CsmAEADDecryptConfig/

Available

Available

Available

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00923]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01074]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

Kind Array Element type uint8

Description Array long enough to store the ciphertext to be decrypted with AEAD.

CsmAEADDecryptCiphertextMaxLength} Elements

8.5.4.20 **Csm\_AEADDecryptAssociatedDataType\_{Crypto}**

Kind Array Element type uint8

CsmAEADDecryptAssociatedDataMaxLength} Elements

Kind Array Element type uint8

CsmAEADDecryptTagLength)}+7)/8) Elements

Size (({ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/

135 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

8.5.4.22 **Csm\_AEADDecryptPlaintextType\_{Crypto}**

Description Array long enough to store the data of the plaintext.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.23 **Csm\_SignatureGenerateDataType\_{Crypto}**

Kind Array Element type uint8

CsmSignatureGenerateDataMaxLength} Elements

Size {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

Description Array long enough to store the data from which the signature shall be generated.

Name Csm\_SignatureGenerateDataType\_{Crypto}

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.24 **Csm\_SignatureGenerateResultType\_{Crypto}**

Kind Array Element type uint8

CsmSignatureGenerateResultLength} Elements

Description Array long enough to store the signature and its length.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Size {ecuc(Csm/CsmPrimitives/CsmSignatureGenerate/CsmSignatureGenerateConfig/

Name Csm\_SignatureGenerateResultType\_{Crypto}

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmAEADDecrypt/CsmAEADDecryptConfig/ CsmAEADDecryptPlaintextMaxLength} Elements

Name Csm\_AEADDecryptPlaintextType\_{Crypto}

**[SWS\_Csm\_01075]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01083]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_01076)

**[SWS\_Csm\_01077]** ⌈

via Rte\_Csm\_Type.h

Available

Available

Available

136 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01078]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_01079]** ⌈

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

**[SWS\_Csm\_00930]** ⌈

Available

Available

8.5.4.25 **Csm\_SignatureVerifyDataType\_{Crypto}**

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

8.5.4.26 **Csm\_SignatureVerifyCompareType\_{Crypto}**

CsmSignatureVerifyCompareLength} Elements

Description Array long enough to store a signature to be verified.

8.5.4.27 **Csm\_RandomGenerateResultType\_{Crypto}**

Kind Array Element type uint8

CsmRandomGenerateResultLength) Elements

Description Array long enough to store the data of the random number.

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Size {ecuc(Csm/CsmPrimitives/CsmRandomGenerate/CsmRandomGenerateConfig/

Name Csm\_RandomGenerateResultType\_{Crypto}

Variation Crypto= {ecuc/Csm/CsmPrimitives.SHORT-NAME}

Kind Array Element type uint8

Size {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/

Name Csm\_SignatureVerifyCompareType\_{Crypto}

Kind Array Element type uint8

CsmSignatureVerifyDataMaxLength} Elements

Size {ecuc(Csm/CsmPrimitives/CsmSignatureVerify/CsmSignatureVerifyConfig/

Description Array long enough to store the data for whichs signature shall be verified.

Name Csm\_SignatureVerifyDataType\_{Crypto}

137 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Available

<span id="page-137-0"></span>8.5.5 **Ports**

Port Defined Argument Value(s)

via Rte\_Csm\_Type.h

⌋ (SRS\_CryptoStack\_00090)

8.5.5.1 **CsmKey\_{Key}**

Name CsmKey\_{Key}

Kind ProvidedPort Interface CsmKeyManagement\_{Key}

functions synchronously.

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

calculations synchronously.

Type uint32

!= NULL)

NAME)}

SHORT-NAME)}

8.5.5.2 **CsmJob\_{Job} (CRYPTO\_USE\_PORT)**

Type uint32

Variation {ecuc(Csm/CsmKeys/CsmKey.CsmKeyUsePort)} == TRUE

Kind ProvidedPort Interface {Primitive}\_{PrimitiveCfg}

Type Crypto\_OperationModeType

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

Description Port related to a specific cryptographic key to execute the key management

Key = {ecuc(Csm/CsmKeys/CsmKey.SHORT-NAME)}

Description Port related to a specific cryptographic job to execute the assigned cryptographic

Value {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

CRYPTO\_USE\_PORT) &&({ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef)}

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->CsmPrimitives/\*.

PrimitiveCfg = {ecuc(Csm/CsmPrimitives/{Primitive}/{Primitive}Config.SHORT-

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} ==

Value {ecuc(Csm/CsmKeys/CsmKey/CsmKeyId)}

**[SWS\_Csm\_01042]** ⌈

**[SWS\_Csm\_91023]** ⌈

Port Defined Argument Value(s)

Variation

Name CsmJob\_{Job}

138 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

calculations asynchronously.

Type uint32

CsmJobPrimitiveRef)} != NULL)

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

SHORT-NAME)}

8.5.5.4 **{Callback}\_CallbackNotification**

Name {Job}\_CallbackNotification

Description Port for the callback notification.

CRYPTO\_PROCESSING\_ASYNC)

⌋ (SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

**[SWS\_Csm\_00934]** ⌈

**[SWS\_Csm\_91062]** ⌈

Port Defined Argument Value(s)

Variation

Variation

Name CsmJob\_{Job}

8.5.5.3 **CsmJob\_{Job} (CRYPTO\_USE\_PORT\_OPTIMIZED)**

Kind ProvidedPort Interface {Primitive}

Description Port related to a specific cryptographic job to execute the assigned cryptographic

Type Crypto\_OperationModeType

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

Kind RequiredPort Interface CallbackNotification

({ecuc(Csm/CsmJobs/CsmJob.CsmProcessingMode)} ==

Job = {ecuc(Csm/CsmJobs/CsmJob.SHORT-NAME)}

({ecuc(Csm/CsmJobs/CsmJob.CsmJobInterfaceUsePort)} ==

Value {ecuc(Csm/CsmJobs/CsmJob.CsmJobId)}

Value CRYPTO\_OPERATIONMODE\_SINGLECALL

CRYPTO\_USE\_PORT\_OPTIMIZED) &&({ecuc(Csm/CsmJobs/CsmJob.

Primitive = {ecuc(Csm/CsmJobs/CsmJob.CsmJobPrimitiveRef->CsmPrimitives/\*.

139 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

<span id="page-139-0"></span>**9 Sequence Diagrams**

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

return()

<Service>()

callback with result

<span id="page-139-1"></span>module and software components respectively the ECU state manager.

140 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Sequence diagram for asynchronous call with callback

AUTOSAR CP Release 4.4.0

«module» :Crypto

return()

callback with result

Crypto\_ProcessJob(Std\_ReturnType, uint32, Crypto\_JobType\*\*)

<Service>()

return with result()

<Service>()

<span id="page-140-0"></span>9.1.2 **Synchronous Calls**

return with result()

<Service>()

:Application

141 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The following diagram (Sequence diagram for synchronous calls) shows a sample sequence of function calls with the scheduler for a request performed synchronously.

return with result()

Sequence diagram for synchronous call

<Service>()

«module» :CryIf

«module» :Csm

AUTOSAR CP Release 4.4.0

«module» :Crypto

<span id="page-141-0"></span>**10 Configuration**

**10.1 How to Read this Chapter**

specification.

*SWS\_BSWGeneral.*

CSM.

142 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

containers. In order to support the specification Chapter 10.1 describes

<span id="page-141-1"></span>Chapter 10.3 specifies published information of the module CSM.

<span id="page-141-2"></span>**10.2Containers and Configuration Parameters**

meanings of the parameters describe Chapters [7](#page-16-0) and Chapter 8.

CsmGeneral: EcucParamConfContainerDef

+container

+container

+container

+container

+container

+container

+container

CsmJobs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallbacks: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Csm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

143 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Manager Layout**

AUTOSAR CP Release 4.4.0

**Figure 9-1 Crypto Service** 

CsmDevErrorDetect: EcucBooleanParamDef defaultValue = false

CsmVersionInfoApi: EcucBooleanParamDef defaultValue = false

CsmMainFunctionPeriod: EcucFloatParamDef

> min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 9-2 Crypto Service Manager General Layout**

+parameter

+parameter

+parameter

CsmGeneral: EcucParamConfContainerDef

144 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

CsmAsymPublicKeyMaxLength: EcucIntegerParamDef

CsmUseDeprecated: EcucBooleanParamDef defaultValue = false

CsmAsymPrivateKeyMaxLength: EcucIntegerParamDef

> max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1

+parameter

+parameter

+parameter

min = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+literal

+destination

CRYPTO\_USE\_FNC: EcucEnumerationLiteralDef CRYPTO\_USE\_PORT: EcucEnumerationLiteralDef

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmInOutRedirections: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

+literal

+literal

CRYPTO\_PROCESSING\_ASYNC: EcucEnumerationLiteralDef

CRYPTO\_PROCESSING\_SYNC: EcucEnumerationLiteralDef

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CRYPTO\_USE\_PORT\_OPTIMIZED: EcucEnumerationLiteralDef

CsmJobs: EcucParamConfContainerDef

CsmJobId: EcucIntegerParamDef

CsmJobInterfaceUsePort: EcucEnumerationParamDef

min = 0 max = 4294967295 symbolicNameValue = true CsmJobPriority: EcucIntegerParamDef

min = 0 max = 4294967295

CsmJobPrimitiveRef: EcucReferenceDef

+reference +destination

CsmJobPrimitiveCallbackRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

CsmJobQueueRef: EcucReferenceDef

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

CsmJobKeyRef: EcucReferenceDef

CsmInOutRedirectionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmProcessingMode: EcucEnumerationParamDef

CsmJobPrimitiveCallbackUpdateNotification: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

145 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-3 Crypto Service Manager Jobs Layout**

min = 0

+destination

+parameter

+reference

+parameter

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 9-4 Crypto Service Manager Keys Layout**

+subContainer

CsmKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

146 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

CsmKeyId: EcucIntegerParamDef symbolicNameValue = true

max = 4294967295

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmKeyUsePort: EcucBooleanParamDef

CsmKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

upperMultiplicity = 1 CsmMacGenerate:

+subContainer

+subContainer

upperMultiplicity = 1 CsmAEADEncrypt:

+subContainer

CsmAEADDecrypt: upperMultiplicity = 1

upperMultiplicity = 1 CsmSignatureGenerate:

+subContainer

upperMultiplicity = 1 CsmSignatureVerify:

upperMultiplicity = 1 CsmJobKeySetValid:

+subContainer

CsmJobRandomSeed: upperMultiplicity = 1

upperMultiplicity = 1 CsmJobKeyDerive:

+subContainer

CsmJobKeyGenerate: upperMultiplicity = 1

upperMultiplicity = 1 CsmJobKeyExchangeCalcSecret:

+subContainer

upperMultiplicity = 1 CsmJobKeyExchangeCalcPubVal:

upperMultiplicity = 1 CsmJobCertificateParse:

+subContainer

CsmHash: EcucParamConfContainerDef lowerMultiplicity = 0

CsmMacVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmDecrypt: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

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

CsmRandomGenerate: EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

CsmJobCertificateVerify: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

147 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

**Figure 9-5 Crypto Service Manager Primitives Layout**

AUTOSAR CP Release 4.4.0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmEncrypt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

CsmQueue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 9-6 Crypto Service Manager Queues Layout**

CsmCallbacks: EcucParamConfContainerDef

CsmCallbackFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallbackId: EcucIntegerParamDef

> max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

*Module Description* Configuration of the Csm (CryptoServiceManager) module.

CsmCallbacks 0..1 Container for callback function configurations CsmGeneral 1 Container for common configuration options. CsmInOutRedirections 0..1 Configuration for CSM redirection configurations

CsmJobs 0..1 Container for configuration of CSM jobs.

**Figure 9-7 Crypto Service Manager Callbacks**

min = 0

+subContainer

+parameter

+parameter

*SWS Item* **ECUC\_Csm\_00818 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name Csm*

*Post-Build Variant Support* false

*Included Containers* 

CsmQueues: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

CsmCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-147-0"></span>10.2.1 **Csm**

148 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

CsmChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CsmQueueSize: EcucIntegerParamDef min = 1

+parameter

+reference

max = 4294967295

CsmKeys 0..1 Container for CSM key configurations. CsmPrimitives 0..\* Container for configuration of CsmPrimitives CsmQueues 0..1 Container for CSM queue configurations

*Description* Container for common configuration options.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maximum length in bytes of an asymmetric public key for all algorithm

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Description* Maximum length in bytes of an asymmetric key for all algorithm

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

<span id="page-148-0"></span>10.2.2 **CsmGeneral**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00002 :** 

*SWS Item* **ECUC\_Csm\_00115 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAsymPrivateKeyMaxLength

*Container Name* CsmGeneral

*Parent Container* CsmGeneral

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*SWS Item* **ECUC\_Csm\_00001 :**  *Name* CsmDevErrorDetect

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00114 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmAsymPublicKeyMaxLength

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

149 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Switches the development error detection and notification on or off.

*Pre-compile time* X All Variants

 true: detection and notification is enabled. false: detection and notification is disabled.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function Csm\_MainFunction in seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Decides if the deprecated interfaces shall be used (Backwards

true: use deprecated interfaces. false: use normal interfaces.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

combatibility).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Multiplicity Configuration* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* CsmGeneral

*Multiplicity* 1

*Multiplicity Configuration* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00003 :** 

*SWS Item* **ECUC\_Csm\_00117 :**  *Name* CsmUseDeprecated

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Csm\_00113 :**  *Name* CsmMainFunctionPeriod

*Type* EcucFloatParamDef

*Type* EcucBooleanParamDef

150 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Name* CsmVersionInfoApi *Parent Container* CsmGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-150-0"></span>*No Included Containers* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

<span id="page-150-1"></span>10.2.4 **CsmJob**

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

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_Csm\_00112 :** 

*SWS Item* **ECUC\_Csm\_00118 :** 

*SWS Item* **ECUC\_Csm\_00119 :** 

*Description* Container for configuration of CSM jobs.

*Container Name Multiplicity Scope / Dependency* 

*Description* Pre-processor switch to enable and disable availability of the API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

True: API Csm\_GetVersionInfo() is available. False: API Csm\_GetVersionInfo() is not available.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Container for configuration of CSM job. The container name

serves as a symbolic name for the identifier of a job

*Link time* -- *Post-build time* --

configuration.

Csm\_GetVersionInfo().

*Value Configuration Class Pre-compile time* X All Variants

151 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Identifier of the CSM job. The set of actually configured identifiers shall be

*Description* Container for configuration of CSM job. The container name serves as a

*Link time* -- *Post-build time* --

consecutive and gapless.

*Pre-compile time* X All Variants

symbolic name for the identifier of a job configuration.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* CRYPTO\_USE\_FNC Port is not used.

*Link time* -- *Post-build time* --

*Name* CsmJobPrimitiveCallbackUpdateNotification

*Value Configuration Class Pre-compile time* X All Variants

CRYPTO\_USE\_PORT Port is used.

*Pre-compile time* X All Variants

*Description* This parameter indicates, whether the callback function shall be called, if the UPDATE operation has been finished.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_USE\_PORT\_OPTIMIZED DATA\_REFERENCE is used.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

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

*Class* 

*Scope / Dependency* 

*Class* 

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00275 :**  *Name* CsmJobInterfaceUsePort

*Description* Does the job need RTE interfaces?

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00124 :** 

*Type* EcucBooleanParamDef

*Parent Container* CsmJob

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00120 :**  *Name* CsmJobPriority *Parent Container* CsmJob

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Priority of the job.

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* --

152 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

The higher the value, the higher the job's priority.

*Pre-compile time* X All Variants

*Description* Determines how the interface shall be used for that job. Synchronous processing

the job. The caller will be notified by the corresponding callback.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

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

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00276 :**  *Name* CsmProcessingMode

*Type* EcucEnumerationParamDef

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

*SWS Item* **ECUC\_Csm\_00126 :**  *Name* CsmJobKeyRef

*Type* Reference to [ CsmKey ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity Configuration* 

*Parent Container* CsmJob

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Class* 

153 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the key which shall be used for the CsmPrimitive. It's possible to use a CsmKey for different jobs

*Pre-compile time* X All Variants

The referred CsmCallback is called when the crypto job has been finished.

Different jobs may refer to one CsmPrimitive. The referred CsmPrimitive

The queue is used if the underlying crypto driver object is busy. The queue

provides detailed information on the actual cryptographic routine.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

refers also to the channel which is used.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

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

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00125 :**  *Name* CsmJobQueueRef

*Description* This parameter refers to the queue.

*Type* Reference to [ CsmQueue ]

*SWS Item* **ECUC\_Csm\_00122 :**  *Name* CsmJobPrimitiveRef

*Type* Reference to [ CsmPrimitives ]

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Csm\_00123 :** 

*Name* CsmJobPrimitiveCallbackRef

*Type* Reference to [ CsmCallback ]

*Description* This parameter refers to the used CsmCallback.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the used CsmPrimitive.

*Value Configuration Class Pre-compile time* X All Variants

154 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM key. The container name

serves as a symbolic name for the identifier of a key

155 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

True: RTE interfaces used for this key False: No RTE interfaces used for this key

<span id="page-154-0"></span>10.2.5 **CsmKeys**

*Configuration Parameters* 

*Included Containers* 

<span id="page-154-1"></span>10.2.6 **CsmKey**

*SWS Item* **ECUC\_Csm\_00005 :** 

*SWS Item* **ECUC\_Csm\_00014 :** 

*SWS Item* **ECUC\_Csm\_00015 :** 

*Description* Container for CSM key configurations.

*Container Name Multiplicity Scope / Dependency* 

configuration.

*Description* Container for configuration of a CSM key. The container name serves as a

*Description* Identifier of the CsmKey. The set of actually configured identifiers shall be

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration Pre-compile time* X All Variants

consecutive and gapless.

symbolic name for the identifier of a key configuration.

*Container Name* CsmKeys

CsmKey 0..\*

*Container Name* CsmKey

*Name* CsmKeyId *Parent Container* CsmKey

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*Parent Container* CsmKey

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00127 :**  *Name* CsmKeyUsePort

*Type* EcucBooleanParamDef

*Description* Does the key need RTE interfaces?

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class Link time* --

*Scope / Dependency* scope: local

*Name* CsmKeyRef *Parent Container* CsmKey

*Multiplicity* 1

*Multiplicity Configuration* 

<span id="page-155-0"></span>*No Included Containers* 

10.2.7 **CsmPrimitives**

*Configuration Parameters* 

CsmJobKeyExchangeCalcPubVa

*Included Containers* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00006 :**  *Container Name* CsmPrimitives

*SWS Item* **ECUC\_Csm\_00016 :** 

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CsmAEADDecrypt 0..1 Configuration of AEAD decryption primitives CsmAEADEncrypt 0..1 Configuration of AEAD encryption primitives CsmDecrypt 0..1 Configurations of Decryption primitives CsmEncrypt 0..1 Configurations of Encryption primitives CsmHash 0..1 Container for Hash Configurations

CsmJobCertificateParse 0..1 Configurations of CertificateParse primitives CsmJobCertificateVerify 0..1 Configurations of CertificateVerify primitves CsmJobKeyDerive 0..1 Configurations of KeyDerive primitives

CsmJobKeyGenerate 0..1 Configurations of KeyGenerate primitives CsmJobKeySetValid 0..1 Configurations of KeySetValid primitives CsmJobRandomSeed 0..1 Configurations of RandomSeed primitives CsmMacGenerate 0..1 Configurations of MacGenerate primitives CsmMacVerify 0..1 Configurations of MacVerify primitives

CsmRandomGenerate 0..1 Configurations of RandomGenerate primitives CsmSignatureGenerate 0..1 Configurations of SignatureGenerate primitives CsmSignatureVerify 0..1 Configurations of SignatureVerify primitives

<sup>l</sup>0..1 Configurations of KeyExchangeCalcPubVal primitives CsmJobKeyExchangeCalcSecret 0..1 Configurations of KeyExchangeCalcSecret primitives

*Description* This parameter refers to the used CryIfKey. The underlying CryIfKey refers to a specific CryptoKey in the Crypto Driver.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CryIfKey ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Container for configuration of CsmPrimitives

*Container Name Multiplicity Scope / Dependency* 

156 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM queue.

1. queue jobs which cannot be processed since the underlying hardware is

hardware since the hardware is busy, the jobs stay in the prioritized queue.

2. refer to channel which shall be used

1. queue jobs which cannot be processed since the underlying

A queue has two tasks:

hardware is busy and

Container for configuration of a CSM queue.

2. refer to channel which shall be used

*Description* Size of the CsmQueue. If jobs cannot be processed by the underlying

If the queue is full, the next job will be rejected.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Refers to the underlying Crypto Interface channel.

*Type* Symbolic name reference to [ CryIfChannel ]

A queue has two tasks:

busy and

<span id="page-156-0"></span>10.2.8 **CsmQueues**

*Configuration Parameters* 

*Included Containers* 

<span id="page-156-1"></span>10.2.9 **CsmQueue**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00033 :**  *Name* CsmChannelRef *Parent Container* CsmQueue

*Multiplicity Configuration* 

*Class* 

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

157 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

Container for configuration of a CSM redirection.

A redirection let a CSM job use a specific key element as input or/and

A redirection let a CSM job use a specific key element as input

*Post-build time* --

*Link time* -- *Post-build time* --

or/and output.

Container for configuration of a CSM redirection.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configuration for CSM redirection configurations

*Container Name Multiplicity Scope / Dependency* 

output.

*Description* Identifier of the key element used as input

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

10.2.10 **CsmInOutRedirections**

*SWS Item* **ECUC\_Csm\_00262 :**  *Container Name* CsmInOutRedirections

<span id="page-157-0"></span>*No Included Containers* 

*Configuration Parameters* 

CsmInOutRedirection 1..\*

<span id="page-157-1"></span>10.2.11 **CsmInOutRedirection**

*SWS Item* **ECUC\_Csm\_00264 :**  *Container Name* CsmInOutRedirection

*SWS Item* **ECUC\_Csm\_00266 :**  *Name* CsmInputKeyElementId *Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00272 :**  *Name* CsmOutputKeyElementId

*Post-Build Variant* 

*Class* 

158 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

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

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00270 :** 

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

*Description* Identifier of the key element used as output.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identifier of the key element used as secondary input.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Identifier of the key element used as secondary output.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

159 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmTertiaryInputKeyElementId

*Description* Identifier of the key element used as tertiary input.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the key used as input.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter refers to the key used as output.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* CsmInOutRedirection

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 0..1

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

*SWS Item* **ECUC\_Csm\_00267 :**  *Name* CsmSecondaryInputKeyRef *Parent Container* CsmInOutRedirection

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

160 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter refers to the key used as secondary input.

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* CsmHash

*SWS Item* **ECUC\_Csm\_00021 :** 

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-160-0"></span>10.2.12 **CsmHash**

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

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* Reference to [ CsmKey ]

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

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

161 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM hash. The container name serves as a symbolic name for the identifier of a key

*Description* Container for Hash Configurations

*Container Name Multiplicity Scope / Dependency* 

configuration.

*Description* Container for configuration of a CSM hash. The container name serves as

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

a symbolic name for the identifier of a key configuration.

*Configuration Parameters* 

CsmHashConfig 1

<span id="page-161-0"></span>10.2.13 **CsmHashConfig**

*SWS Item* **ECUC\_Csm\_00038 :**  *Name* CsmHashAlgorithmFamily

*Type* EcucEnumerationParamDef

scope: local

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

*Included Containers* 

162 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

*SWS Item* **ECUC\_Csm\_00128 :** 

*Type* EcucStringParamDef

*Parent Container* CsmHashConfig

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

*Name* CsmHashAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CUSTOM 0xFF

163 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-build time* --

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

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmHashAlgorithmSecondaryFamilyCustom

*Scope / Dependency* scope: local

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

*SWS Item* **ECUC\_Csm\_00040 :**  *Name* CsmHashDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmHashConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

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

164 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

Container for configuration of a CSM mac generation interface.

The container name serves as a symbolic name for the

identifier of a MAC generation interface.

Container for configuration of a CSM mac generation interface. The container name serves as a symbolic name for the identifier of a MAC

*Value Configuration Class Pre-compile time* X All Variants

*Description* Size of the output hash length in bytes

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

10.2.14 **CsmMacGenerate**

CsmMacGenerateConfig 1

<span id="page-164-1"></span>10.2.15 **CsmMacGenerateConfig**

*SWS Item* **ECUC\_Csm\_00188 :** 

*Parent Container* CsmMacGenerateConfig

*SWS Item* **ECUC\_Csm\_00041 :**  *Container Name* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamily

*SWS Item* **ECUC\_Csm\_00022 :**  *Container Name* CsmMacGenerate

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

<span id="page-164-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Class* 

*SWS Item* **ECUC\_Csm\_00130 :**  *Name* CsmHashResultLength *Parent Container* CsmHashConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configurations of MacGenerate primitives

generation interface.

the most significant part of the algorithm.

*Container Name Multiplicity Scope / Dependency* 

165 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Type* EcucEnumerationParamDef

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00133 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family,

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

if CRYPTO\_ALGOFAM\_CUSTOM is used as

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CsmMacGenerateAlgorithmFamily

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

166 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*SWS Item* **ECUC\_Csm\_00044 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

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

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateAlgorithmModeCustom

*Name* CsmMacGenerateAlgorithmMode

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

*Parent Container* CsmMacGenerateConfig *Description* Size of the MAC key in bytes

*Name* CsmMacGenerateAlgorithmKeyLength

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

167 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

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

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Name* CsmMacGenerateAlgorithmSecondaryFamily

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00134 :** 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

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

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Csm\_00137 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmMacGenerateConfig

*Name* CsmMacGenerateDataMaxLength

*Description* Max size of the input data length in bytes

*Parent Container* CsmMacGenerateConfig

168 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Container for configuration of a CSM MAC verification

the identifier of a MAC generation interface

Container for configuration of a CSM MAC verification interface. The container name serves as a symbolic name for the identifier of a MAC

interface. The container name serves as a symbolic name for

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

<span id="page-168-0"></span>*No Included Containers* 

10.2.16 **CsmMacVerify**

CsmMacVerifyConfig 1

<span id="page-168-1"></span>10.2.17 **CsmMacVerifyConfig**

*SWS Item* **ECUC\_Csm\_00051 :** 

*Parent Container* CsmMacVerifyConfig

*SWS Item* **ECUC\_Csm\_00049 :**  *Container Name* CsmMacVerifyConfig

*Name* CsmMacVerifyAlgorithmFamily

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00023 :**  *Container Name* CsmMacVerify

*Description* Configurations of MacVerify primitives

*Container Name Multiplicity Scope / Dependency* 

generation interface

*SWS Item* **ECUC\_Csm\_00138 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacGenerateResultLength *Parent Container* CsmMacGenerateConfig

*Description* Size of the output MAC length in bytes

*Class* 

*Class* 

169 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C CRYPTO\_ALGOMODE\_CUSTOM 0xFF

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Csm\_00139 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Name* CsmMacVerifyAlgorithmFamilyCustom

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

170 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm family used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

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

*Class* 

*Scope / Dependency* 

*Name* CsmMacVerifyAlgorithmMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00194 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Multiplicity Configuration* 

*Name* CsmMacVerifyAlgorithmModeCustom

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Csm\_00193 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyAlgorithmKeyLength

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

*Description* Size of the MAC key in bytes

171 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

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

*Description* Size of the input MAC length, that shall be verified, in BITS

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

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

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00142 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyCompareLength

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

*Name* CsmMacVerifyAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

172 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Max size of the input data length, for whichs MAC shall be verified, in bytes

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00024 :** 

*Description* Configurations of Encryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

*Container Name* CsmEncrypt

CsmEncryptConfig 1

<span id="page-172-1"></span>10.2.19 **CsmEncryptConfig**

*SWS Item* **ECUC\_Csm\_00182 :**  *Name* CsmEncryptAlgorithmFamily

*Parent Container* CsmEncryptConfig

*SWS Item* **ECUC\_Csm\_00057 :**  *Container Name* CsmEncryptConfig

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-172-0"></span>10.2.18 **CsmEncrypt**

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Class* 

*SWS Item* **ECUC\_Csm\_00056 :** 

*Parent Container* CsmMacVerifyConfig

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmMacVerifyDataMaxLength

173 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

an encryption interface.

the most significant part of the algorithm.

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_RSA 0x16

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmEncryptAlgorithmFamily.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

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

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00143 :** 

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00191 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmKeyLength

*Description* Size of the encryption key in bytes

*Name* CsmEncryptAlgorithmFamilyCustom

*Description* This is the name of the custom algorithm family, if

*Value Configuration Class Pre-compile time* X All Variants

174 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00060 :**  *Name* CsmEncryptAlgorithmMode

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00153 :** 

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00144 :** 

*Type* EcucEnumerationParamDef

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptAlgorithmSecondaryFamily

*Name* CsmEncryptAlgorithmModeCustom

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0d

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_XTS 0x06

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service

*Parent Container* CsmEncryptConfig

*Multiplicity* 1

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

175 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Name* CsmEncryptAlgorithmSecondaryFamilyCustom

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the output cipher length in bytes

*Default value* CRYPTO\_ALGOFAM\_NOT\_SET

scope: local

*SWS Item* **ECUC\_Csm\_00190 :** 

*Parent Container* CsmEncryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*SWS Item* **ECUC\_Csm\_00147 :** 

*Type* EcucIntegerParamDef

*Parent Container* CsmEncryptConfig

*Name* CsmEncryptResultMaxLength

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Csm\_00146 :**  *Name* CsmEncryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmEncryptConfig

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency*  CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Name of the custom secondary algorithm family used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

176 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

*Pre-compile time* X All Variants

an decryption interface.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* 1 .. 4294967295

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00025 :** 

*Description* Configurations of Decryption primitives

*Container Name Multiplicity Scope / Dependency* 

interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Container Name* CsmDecrypt

CsmDecryptConfig 1

<span id="page-176-1"></span>10.2.21 **CsmDecryptConfig**

*SWS Item* **ECUC\_Csm\_00066 :**  *Name* CsmDecryptAlgorithmFamily

*Type* EcucEnumerationParamDef

*Parent Container* CsmDecryptConfig

*SWS Item* **ECUC\_Csm\_00064 :**  *Container Name* CsmDecryptConfig

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

<span id="page-176-0"></span>*No Included Containers* 

10.2.20 **CsmDecrypt**

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

177 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_RSA 0x16

*Class Post-build time* --

*Name* CsmDecryptAlgorithmFamilyCustom

scope: local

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

*Pre-compile time* X All Variants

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

*Link time* -- *Post-build time* --

*Value* 

*Class* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

178 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_20ROUNDS 0x0e CRYPTO\_ALGOMODE\_8ROUNDS 0x0c CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CTR 0x05

CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_XTS 0x06

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the secondary algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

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

*Parent Container* CsmDecryptConfig

*Name* CsmDecryptAlgorithmSecondaryFamily

*Name* CsmDecryptAlgorithmModeCustom

179 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_Csm\_00150 :** 

*Parent Container* CsmDecryptConfig

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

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

*SWS Item* **ECUC\_Csm\_00154 :**  *Name* CsmDecryptDataMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmDecryptConfig

*Class* 

*Class* 

*Class* 

*Name* CsmDecryptAlgorithmSecondaryFamilyCustom

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the input ciphertext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Max size of the output plaintext length in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the custom secondary algorithm family used for the crypto service

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

180 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM encryption interface. The container name serves as a symbolic name for the identifier of an encryption

181 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_CUSTOM is used as

CsmAEADEncryptAlgorithmFamily.

<span id="page-180-0"></span>10.2.22 **CsmAEADEncrypt**

CsmAEADEncryptConfig 1

<span id="page-180-1"></span>10.2.23 **CsmAEADEncryptConfig**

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

*SWS Item* **ECUC\_Csm\_00026 :**  *Container Name* CsmAEADEncrypt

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

182 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

183 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

184 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of

Container for configuration of a CSM decryption interface. The container name serves as a symbolic name for the identifier of an decryption

<span id="page-184-0"></span>*No Included Containers* 

*Configuration Parameters* 

CsmAEADDecryptConfig 1

<span id="page-184-1"></span>10.2.25 **CsmAEADDecryptConfig**

*SWS Item* **ECUC\_Csm\_00082 :** 

*Parent Container* CsmAEADDecryptConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00185 :** 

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

10.2.24 **CsmAEADDecrypt**

*SWS Item* **ECUC\_Csm\_00027 :**  *Container Name* CsmAEADDecrypt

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

185 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CsmAEADDecryptAlgorithmFamily.

CRYPTO\_ALGOFAM\_CUSTOM is used as

*Multiplicity* 0..1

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

*Multiplicity* 0..1

*Parent Container* CsmAEADDecryptConfig

*Name* CsmAEADDecryptAlgorithmMode

*SWS Item* **ECUC\_Csm\_00083 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmAEADDecryptConfig

*Class* 

*Class* 

*Type* EcucStringParamDef

186 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

*Type* EcucStringParamDef

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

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

187 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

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

*Value Configuration Class Pre-compile time* X All Variants

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Post-Build Variant Value* false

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

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Class* 

188 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for

the identifier of signature generation interface.

Container for configuration of a CSM signature generation interface. The container name serves as a symbolic name for the identifier of signature

*Scope / Dependency* scope: local

10.2.26 **CsmSignatureGenerate**

*SWS Item* **ECUC\_Csm\_00028 :**  *Container Name* CsmSignatureGenerate

<span id="page-188-1"></span>10.2.27 **CsmSignatureGenerateConfig**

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

<span id="page-188-0"></span>*No Included Containers* 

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

*Included Containers* 

g

*Description* 

189 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x16 CRYPTO\_ALGOFAM\_ED25519 0x14 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* CsmSignatureGenerateConfig

*Type* EcucStringParamDef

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

*Description* Name of the custom algorithm family used for the crypto service.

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

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

190 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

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

191 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

service. This is the second name of the custom algorithm family, if

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is set as

CsmSignatureGenerateAlgorithmSecondaryFamily.

*Name* CsmSignatureGenerateAlgorithmSecondaryFamilyCustom

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmSignatureGenerateDataMaxLength

*Parent Container* CsmSignatureGenerateConfig *Description* Size of the input data length in bytes

*Multiplicity Configuration* 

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

*SWS Item* **ECUC\_Csm\_00169 :**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Class* 

*Class* 

*Class* 

*Class* 

192 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for

the identifier of signature verification interface.

Container for configuration of a CSM signature verification interface. The container name serves as a symbolic name for the identifier of signature

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

10.2.28 **CsmSignatureVerify**

*SWS Item* **ECUC\_Csm\_00029 :**  *Container Name* CsmSignatureVerify

<span id="page-192-1"></span>10.2.29 **CsmSignatureVerifyConfig**

*SWS Item* **ECUC\_Csm\_00094 :**  *Container Name* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyAlgorithmFamily

*Description* Configurations of SignatureVerify primitives

verification interface.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BRAINPOOL 0x15

*Container Name Multiplicity Scope / Dependency* 

<span id="page-192-0"></span>*No Included Containers* 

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

*SWS Item* **ECUC\_Csm\_00096 :** 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00171 :** 

193 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x16 CRYPTO\_ALGOFAM\_ED25519 0x14 CRYPTO\_ALGOFAM\_RSA 0x13

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmSignatureVerifyAlgorithmFamilyCustom

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as CsmSignatureVerifyAlgorithmFamily.

*Pre-compile time* X All Variants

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

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucStringParamDef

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

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyAlgorithmModeCustom

*Name* CsmSignatureVerifyAlgorithmMode

*Class* 

194 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F

*Name* CsmSignatureVerifyAlgorithmSecondaryFamily

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00172 :** 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* CsmSignatureVerifyConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Csm\_00173 :** 

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Parent Container* CsmSignatureVerifyConfig

*Link time* -- *Post-build time* --

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

195 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

service. This is the name of the custom algorithm family, if

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom secondary algorithm family used for the crypto

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmSignatureVerifyAlgorithmFamily.

*Name* CsmSignatureVerifyAlgorithmSecondaryFamilyCustom

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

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

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Csm\_00176 :**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyCompareLength

*Multiplicity Configuration* 

*Multiplicity* 1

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

*SWS Item* **ECUC\_Csm\_00175 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CsmSignatureVerifyConfig

*Name* CsmSignatureVerifyDataMaxLength

bytes.

*Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Class* 

196 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of

a random generator configuration.

Container for configuration of a CSM random generator. The container name serves as a symbolic name for the identifier of a random generator

*Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Configurations of RandomGenerate primitives

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

<span id="page-196-0"></span>10.2.30 **CsmRandomGenerate**

*SWS Item* **ECUC\_Csm\_00031 :**  *Container Name* CsmRandomGenerate

<span id="page-196-1"></span>10.2.31 **CsmRandomGenerateConfig**

*SWS Item* **ECUC\_Csm\_00103 :** 

*Container Name* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmFamily

configuration.

the most significant part of the algorithm.

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*No Included Containers* 

*Configuration Parameters* 

CsmRandomGenerateConfig 1

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Csm\_00105 :** 

*Parent Container* CsmRandomGenerateConfig

*Type* EcucEnumerationParamDef

197 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Determines the algorithm family used for the crypto service. This parameter defines

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03

CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHA3\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHA3\_SHAKE256 0x0D

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm family used for the crypto service. This is the name of the custom algorithm family, if

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_CUSTOM is used as CsmRandomAlgorithmFamily

*Name* CsmRandomGenerateAlgorithmFamilyCustom

*Value Configuration Class Pre-compile time* X All Variants

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_CMAC 0x10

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

198 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0f CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x17 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x18

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of the custom algorithm mode used for the crypto service. This is the name of the custom algorithm family, if CRYPTO\_ALGOFAM\_CUSTOM is used as CsmRandomGenerateAlgorithmFamily.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_ALGOFAM\_NOT\_SET 0x00

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Name* CsmRandomGenerateAlgorithmSecondaryFamilyCustom

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* CsmRandomGenerateAlgorithmSecondaryFamily

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_CUSTOM 0xFF

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

scope: local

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

*Parent Container* CsmRandomGenerateConfig

*Parent Container* CsmRandomGenerateConfig

*Name* CsmRandomGenerateAlgorithmModeCustom

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

199 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Description* Name of the custom secondary algorithm family used for the crypto

service. This is the second name of the custom algorithm family, if

CRYPTO\_ALGOFAM\_CUSTOM is set as Csm

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

RandomAlgorithmSecondaryFamily.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

<span id="page-199-0"></span>*No Included Containers* 

*Configuration Parameters* 

CsmJobKeySetValidConfig 1

*Included Containers* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

10.2.32 **CsmJobKeySetValid**

*SWS Item* **ECUC\_Csm\_00196 :**  *Container Name* CsmJobKeySetValid

*Description* Configurations of KeySetValid primitives

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Csm\_00106 :** 

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CsmRandomGenerateResultLength *Parent Container* CsmRandomGenerateConfig

*Description* Size of the random generate key in bytes

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

*Class* 

*Type* EcucStringParamDef

200 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

identifier of a key configuration.

Container for configuration of a CSM key set valid operation. The container name serves as a symbolic name for the

Container for configuration of a CSM key set valid operation. The container name serves as a symbolic name for the

identifier of a key configuration.

<span id="page-200-0"></span>10.2.33 **CsmJobKeySetValid**

*Configuration Parameters* 

CsmJobKeySetValidConfig 1

<span id="page-200-1"></span>10.2.34 **CsmCallbacks**

*Configuration Parameters* 

10.2.35 **CsmCallback**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Class* 

*Class* 

*Included Containers* 

*Included Containers* 

*SWS Item* **ECUC\_Csm\_00196 :**  *Container Name* CsmJobKeySetValid

*SWS Item* **ECUC\_Csm\_00008 :**  *Container Name* CsmCallbacks

*SWS Item* **ECUC\_Csm\_00109 :** 

*SWS Item* **ECUC\_Csm\_00110 :**  *Name* CsmCallbackFunc *Parent Container* CsmCallback

*Type* EcucFunctionNameDef

*Container Name* CsmCallback

*Description* Configurations of KeySetValid primitives

*Description* Container for callback function configurations

*Description* Container for configuration of a callback function

asynchronously.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-200-2"></span>CsmCallback 0..\* Container for configuration of a callback function

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Callback function to be called if an asynchronous operation has finished.

The corresponding job has to be configured to be processed

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

201 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Pre-compile time* X All Variants

*Post-build time* --

shall be consecutive and gapless.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identifier of the callback function. The set of actually configured identifiers

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-201-0"></span>**10.3Published Information**

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Csm\_00111 :**  *Name* CsmCallbackId *Parent Container* CsmCallback

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

202 of 202 Document ID 402: AUTOSAR\_SWS\_CryptoServiceManager - AUTOSAR confidential -