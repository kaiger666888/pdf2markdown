Rollout of 'Runtime Errors'

Initial Release

minor corrections, clarifications and

editorial changes; For details please refer to the ChangeDocumentation

1 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**Document Title** Specification of Crypto Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Identification No** 807

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

5 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Crypto Driver.

shall provide an interface to the applications.

This specification specifies the functionality, API and the configuration of the

device, that is only abstracting the features supported by the hardware.

The Crypto Drivers allow defining of different Crypto Driver Objects (i.e. AES accelerator, SW component, etc), which shall be used for concurrent requests in different buffers. For each hardware object a priority-dependent job processing shall

be supported. A crypto software solution (i.e. software-based CDD) can define interfaces identical to the Crypto Drivers for interacting with the upper layers, which

The Crypto Drivers are located in the Microcontroller Abstraction Layer, which is below the Crypto Hardware Abstraction Layer (Crypto Interface [\[4\]\)](#page-7-4) and the upper service layer (Crypto Service Manager [\[5\]\)](#page-7-5). The Crypto Driver is a driver for a specific

6 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

same job and primitive.

expects input data.

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

In the Crypto Driver, the key references a specific key type.

It can also be used to configure the behaviour of the key

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Job A job is an instance of a job's configured cryptographic primitive. Crypto Primitive A crypto primitive is an instance of a configured cryptographic algorithm realized in a Crypto Driver Object. Operation An operation of a crypto primitive declares what part of the crypto

The key types are typically pre-configured by the vendor of the

primitive shall be performed. There are three different operation

START Operation mode indicates a new request of a crypto

UPDATE Operation mode indicates, that the crypto primitive

FINISH Operation mode indicates, that after this part all data

primitive, and it shall cancel all previous requests of the

are fed completely and the crypto primitive can finalize

Driver are independent of each other.

Key A Key can be referenced by a job in the Csm.

management functions.

Crypto Driver.

modes:

Key Type A key type consists of references to key elements.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-5-1"></span>SW Software

**2.1 Glossary of Terms**

*Terms: Description:*

Crypto Driver

Object

DET Default Error Tracer

HSM Hardware Security Module

SHE Security Hardware Extension

*Abbreviation / Acronym:*

7 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

the calculations.

Priority The priority of a job defines the importance of it. The higher the

argument.

configuration.

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

8 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-7-6) shall be considered as additional and

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-7-4"></span>[4] AUTOSAR Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface.pdf

[6] AUTOSAR Requirements on Crypto Modules

AUTOSAR\_SRS\_CryptoStack.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

<span id="page-7-3"></span>[8] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR\_TR\_Glossary

**3.3 Related specification**

[\[3\]](#page-7-6) which is also valid for Crypto Driver

required specification for Crypto Driver.

[7] Glossary

<span id="page-7-5"></span>[5] AUTOSAR Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-6"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents** 

9 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The Crypto Driver can be used for all domain applications when security features are

<span id="page-8-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-8-1"></span>**4.1 Limitations**

<span id="page-8-2"></span>n.a.

to be used.

10 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00009]** ⌈ The Figure in SWS\_Crypto\_00010 (Crypto File Structure)

shows the include file structure, which shall be as follows:

<span id="page-9-0"></span>**5 Dependencies to other modules**

⌋

⌋

Note:

<span id="page-9-1"></span>the CRYIF.

<span id="page-9-3"></span>⌋()

⌋()

Driver.

<span id="page-9-2"></span>**5.1 File structure**

**5.1.1 Code File Structure**

**5.1.2 Header File Structure**

Crypto primitives.

⌋(SRS\_BSW\_00345)

and a code file Crypto\_KeyManagement.c.

module.

**[SWS\_Crypto\_00003]** ⌈ If an off-chip crypto hardware module (e.g. external HSM) is

Hint: If the Crypto Driver uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the Crypto Driver

**[SWS\_Crypto\_00116]** ⌈The Crypto Driver shall be able to store key material in a

The Crypto Drivers are called by the Crypto Interface (CRYIF), which is implemented

calculate results with their cryptographic primitives. The results shall be forwarded to

The Crypto Drivers access the underlying hardware and software objects, to

The code file structure is not defined within this specification completely.

**[SWS\_Crypto\_00005]** ⌈ The code file structure shall contain a source file Crypto.c

**[SWS\_Crypto\_00007]** ⌈ The header file structure shall contain an application interface header file Crypto.h, that provides the function prototypes to access the

**[SWS\_Crypto\_00008]** ⌈ The header file structure shall contain a configuration header Crypto\_Cfg.h, that provides the configuration parameters for the Crypto

non-volatile way if supported by the dedicated crypto hardware..

according to the cryptographic interface specification [\[4\].](#page-7-4)

used, the Crypto Driver shall use services of other MCAL drivers (e.g. SPI).

11 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**Figure 5.1: Crypto file dependencies**

Crypto.h shall include Csm\_Types.h and Crypto\_Cfg.h.

Crypto\_KeyManagement.c shall include Crypto.h, CryIf\_Cbk.h and

Crypto.c shall include Crypto.h and CryIf\_Cbk.h.

Crypto\_KeyManagement.h.

⌋(SRS\_BSW\_00348)

⌋(SRS\_BSW\_00348)

**[SWS\_Crypto\_00010]** ⌈

12 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00345 BSW Modules shall support

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_CryptoStack\_00008 The Crypto Stack shall

SRS\_CryptoStack\_00086 The CSM module shall

SRS\_CryptoStack\_00098 The Crypto Driver shall

function

**Requirement Description Satisfied by**

SWS\_Crypto\_91000

SWS\_Crypto\_00008

SWS\_Crypto\_91000

SWS\_Crypto\_91001

SWS\_Crypto\_91000

SWS\_Crypto\_00040

SWS\_Crypto\_00013

SWS\_Crypto\_00009, SWS\_Crypto\_00010

SWS\_Crypto\_00184, SWS\_Crypto\_00185, SWS\_Crypto\_00186, SWS\_Crypto\_00187, SWS\_Crypto\_00188, SWS\_Crypto\_00189, SWS\_Crypto\_00190, SWS\_Crypto\_00191, SWS\_Crypto\_00192, SWS\_Crypto\_00193

shall be able to initialize variables and hardware in a separate initialization

pre-compile configuration

types and constants shall be placed and organized in a standard type header file

functions implemented by AUTOSAR Basic Software Modules shall be void

provide a function to read out the version information of a dedicated module

pointer to a configuration structure as single

allow static configuration of keys used for cryptographic

distinguish between error

provide access to all cryptographic algorithms supported by the hardware

implementation

parameter

jobs

types

13 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The vendor of the Crypto Driver has to provide a pre-configuration for the Crypto Driver which represents the capabilities of the Crypto Driver. The pre-configuration

shall be delivered with the BSWMD-file of the Crypto Driver.

**Figure 7.1: AUTOSAR Layered View with Crypto Driver Module**

The Crypto Driver module is located in the micro controller abstraction layer and is

implements a generic interface for synchronous and asynchronous cryptographic primitives. It also supports key storage, key configuration, and key management for

To provide cryptographic functionalities an ECU needs to integrate one unique Crypto Service Manager module and one Crypto Interface. However, the Crypto Interface can access several Crypto Drivers, each of them is configured according to

A Crypto Driver Object represents an instance of independent crypto hardware "device" (e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where jobs are able to encrypt, decrypt, sign or verify data. The Crypto Driver Object is the endpoint of a

below the Crypto Interface module and Crypto Service Manager module. It

<span id="page-12-0"></span>**7 Functional specification**

cryptographic services.

crypto channel.

<span id="page-12-1"></span>**7.1 Pre-Configuration**

the underlying Crypto Driver Object.

14 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The capabilities of a Crypto Driver can be divided in the two main topics: key storage

and supported algorithms. The supported algorithms can be pre-configured by creating a new CryptoPrimitive container (e.g. MacGenerate). In this container the vendor can now specify that the Crypto Driver is for example only capable of doing a

The primitive MacGenerate can then be referenced by the Crypto Driver Object to show, that it is capable of doing a CMAC. If no other primitives a pre-configured, the

If all primitives are independent from each other, a vendor would pre-configure one Crypto Driver Object for each primitive. Otherwise, there would be one Crypto Driver

The keys, which are provided by the Crypto Driver can also be pre-configured. A CryptoKey container references a specific CryptoKeyType. The CryptoKeyType provides the information which key elements are contained in a CryptoKey

- if the element can be read/written with data smaller than the maximum size

The init value is the value, which is stored into the key element at the initialization of the crypto driver when the key element is empty. It is e.g. used for the key element with the id CRYPTO\_KE\_<Service>\_ALGORITHM. This way, the key management functions can be configured. To provide e.g. different key exchange algorithms in one Crypto Driver, the vendor can pre-configure the following containers and set the init values of the CRYPTO\_KE\_<Service>\_ALGORITHM key element to a vendor

CryptoPrimitiveAlgorithmFamily = CRYPTO\_ALGOFAM\_AES CryptoPrimitiveAlgorithmMode = CRYPTO\_ALGOMODE\_CMAC

Crypto Driver Object is not able to perform e.g. an AES encryption.

The vendor also pre-configures the key elements to define:

CMAC. In this case, an example configuration would be:

CryptoPrimitiveAlgorithmSecondaryFamily =

CryptoPrimitiveService = MacGenerate

<span id="page-13-1"></span>Object, which would reference all primitives.

- the maximum size of the element

- if the element is a virtual element

CryptoKeyElement\_KeyExchange\_Algorithm\_RSA

<span id="page-13-0"></span>**7.1.1 Cryptographic capabilities**

CRYPTO\_ALGOMODE\_NOT\_SET

**7.1.2 Available Keys**

referencing this CryptoKeyType.

- the init value after reset

- read/write access

specific value:

- ID = 11

- Init value = 0x00 - Size = 1

- Read Access = RA\_NONE - Write Access = WA\_NONE

15 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00012]** ⌈ In case several Crypto Driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be distinguished such that no two definitions with the same name

CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

- CryptoKeyElement\_KeyExchange\_Algorithm\_RSA - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

- CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519 - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

- CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519 - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

calling the encrypt service with a key of CryptoKeyType

The Crypto Driver can have one or more Crypto Driver Objects.

<span id="page-14-0"></span>exchange is automatically used as encryption key.

When a key exchange should be performed with a CryptoKey of type

Ed25519 shall be used as underlying cryptographic primitive.

CryptoKeyType\_KeyExchange\_Ed25519, the Crypto Driver knows with the value stored in the key element CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM that

If a key should be used in more than one primitive e.g. KeyExchange and AES-Encrypt-CBC, the CryptoKeyType could be extended by needed elements:

Note that CryptoKeyElement\_KeyExchange\_SharedValue has the id set to 1. When

CryptoKeyType\_KeyExchange\_Cipher\_combined, the shared value of the key

- ID = 11

- Init value = 0x01 - Size = 1

- Read Access = RA\_NONE - Write Access = WA\_NONE

CryptoKeyType\_KeyExchange\_Ed25519

CryptoKeyType\_KeyExchange\_Cipher\_combined

o ID = 1 - CryptoKeyElement\_Cipher\_IV

**7.2 General Behavior**

are generated.

CryptoKeyType\_KeyExchange\_RSA

16 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

These operations can be combined to execute multiple operations at once. Then, the

The name shall be formatted according to **SWS\_BSW\_00102:** Crypto\_<vi>\_<ai>,

**[SWS\_Crypto\_00013]** ⌈ The Crypto Driver may support all crypto primitives that are

A job, declared in CSM specification [\[5\],](#page-7-5) is an instance of a configured cryptographic

**[SWS\_Crypto\_00014]** ⌈ A Crypto Driver Object shall only support processing one job

**[SWS\_Crypto\_00117]** ⌈ A Crypto Driver with n Crypto Driver Objects shall be able to

Hint: Jobs, that are in the job queue (described in chapter [7.2.3.1\)](#page-18-2), do not count as in

"START" indicates a new request of a crypto primitive, and it shall cancel all previous

"job is being processed" means that the corresponding crypto driver object is

is one interface Crypto\_ProcessJob() with a service operation parameter (embedded in job structure parameter). This service operation is a flag field, that indicates the operation modes "START", "UPDATE" or "FINISH". It declares explicitly

If the "UPDATE" flag is set, the crypto primitive expects input data. "FINISH" indicates, that after this function call, all data are fed completely and the crypto

operations are performed in the order "START", "UPDATE", "FINISH".

driver object is not active with it (because, e.g., the operation "FINISH" is

outstanding) this does not mean that this job is being processed.

currently and actively processing this job. When a job is not finished but the crypto

To unite a single call function and a streaming approach for the crypto services, there

where <vi> is the vendorId and <ai> is the vendorApiInfix.

supported by the underlying hardware object.

⌋(SRS\_CryptoStack\_00098)

process n jobs in parallel.

<span id="page-15-0"></span>**7.2.1 Normal Operation**

**[SWS\_Crypto\_00017]** ⌈

requests of the same job.

which operation will be performed.

primitive can finalize the calculations.

⌋()

primitive.

at one time.

processing.

⌋()

⌋()

⌋()

Note:

Note:

17 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The coherent single call approach could improve the performance due to less

This approach is intended to be used with small data input, which demand fast

Error E\_OK

**Idle**

Error **Finish**

Crypto\_Operationmode\_Finish

[error]

E\_OK

[successful finish]

**Update**

Crypto\_Operationmode\_Update

[error]

[error]

Crypto\_Operationmode\_Update

without considering the transitions because of errors.

processing.

⌈

**[SWS\_Crypto\_00018]** 

**stm Domain Objects**

Initial

**Activ e**

⌋()

**Start**

EntryPoint

Crypto\_Operationmode\_Start

overhead. Instead of calling the explicit API multiple times, only one call is necessary.

The diagram in SWS\_Crypto\_00018 shows the state machine of a job of this design

18 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00119]** ⌈ If an internal error occurs while processing an asynchronous

**[SWS\_Crypto\_00019]** ⌈ After initialization the crypto driver is in "idle" state.

and the job shall switch to "Active" state and process the new one.

**[SWS\_Crypto\_00020]** ⌈ If Crypto\_ProcessJob() is called while in "Idle" or "Active" state and with the operation mode "START", the previous request shall be cancelled. That means, that all previously buffered data for this job shall be reset,

Resetting a job using "START" is only possible when the job is not actively being

**[SWS\_Crypto\_00118]** ⌈ If Crypto\_ProcessJob() is called while the job is in state "Idle" and the "START" flag in the operation mode is not set, the function shall return

If Crypto\_ProcessJob() is called while in "Active" state and with the operation mode "UPDATE", the crypto primitive is fed with input data. In terms of streaming of arbitrary amounts of user data multiple calls with operation mode "UPDATE" is used,

to feed more input data to the previously ones. In the "Update" state, there are

has been reached. No other job could be processed meanwhile.

OR) of the 3 modes "START", "UPDATE" and "FINISH".

usually also calculations of intermediate results of cryptographic primitives. Actually, in some cases (e.g. AES Encryption in CBC mode) there is also the generation of output data. While operating with the streaming approach ("Start", "Update", "Finish") the Crypto Driver Object is waiting for further input ("Update") until the "Finish" state

**[SWS\_Crypto\_00023]** ⌈ If Crypto\_ProcessJob() is called while in "Active" state and with the operation mode "FINISH", the cryptographic calculations shall be finalized. Additional data (i.e. the MAC to be tested on a MAC verification service) shall be available at this point to process this job successfully. The results of the calculations shall be stored in the output buffers. At end of the processing the Crypto

To process a crypto service with a single call with Crypto\_ProcessJob() the operation mode "CRYPTO\_OPERATIONMODE\_SINGLECALL" is a disjunction (bitwise

**[SWS\_Crypto\_00025]** ⌈ If a internal error occurs, the corresponding job state shall

be set to "Idle" and all input data and intermediate results shall be discarded.

job, the corresponding job state shall be set to "Idle" and all input data and

⌋()

⌋()

⌋()

⌋()

⌋()

Note:

Note:

processed.

with E\_NOT\_OK.

Driver shall switch to "Idle" state.

19 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

intermediate results shall be discarded. Further, the callback notification shall be

Note: The information whether the job shall be processed synchronously or

**[SWS\_Crypto\_00026]** ⌈ When the synchronous job processing is used, the

corresponding interface functions shall compute the result synchronously within the

**[SWS\_Crypto\_00027]** ⌈ If the asynchronous job processing is used, the interface functions shall only hand over the necessary information to the primitive. The actual

**[SWS\_Crypto\_00028]** ⌈ For each asynchronous request the Crypto Driver shall

CRYIF\_CallbackNotification function passing on the job information and the result of

The Crypto Driver provides two services: (1) the crypto services itself and (2) key

**[SWS\_Crypto\_00029]** ⌈ Optionally, every Crypto Driver Object shall be able to line

**[SWS\_Crypto\_00179]** ⌈ The Crypto Driver Object shall disable queueing when the

**[SWS\_Crypto\_00030]** ⌈ The queue shall sort the jobs according to the configured

called with an appropriate error code.

**7.2.2 Functional Requirements**

context of this function call.

cryptographic operation.

**7.2.3 Design Notes**

management.

asynchronously is part of the Crypto\_JobType.

**7.2.2.1 Synchronous Job Processing**

**7.2.2.2 Asynchronous Job Processing**

<span id="page-18-2"></span>**7.2.3.1 Priority-dependent Job Queue**

size of the crypto driver queue is set to 0.

computation may be kicked-off by the main function.

notify CRYIF about the completion of the job by calling the

up jobs into a queue to process them one after the other.

The higher the job priority value, the higher the job's priority.

<span id="page-18-0"></span>⌋()

⌋()

⌋()

<span id="page-18-1"></span>⌋()

⌋()

⌋()

⌋()

jobs' priority.

20 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00031]** ⌈ If Crypto\_ProcessJob() is called, when the queue is empty and the Crypto Driver Object is not busy the Job shall switch to the state

**[SWS\_Crypto\_00032]** ⌈ If Crypto\_ProcessJob() is called and the queue is full,

It has to be ensured, that the asynchronous jobs are processed fast enough to avoid

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

A Crypto Driver Object can handle different jobs with synchronous and asynchronous job processing at the same time. However, synchronous job processing and jobqueuing might not be useful. So, if synchronous job processing is chosen, the job queue will not be used, and a job will only be processed, when the Crypto Driver

**[SWS\_Crypto\_00121]** ⌈ If Crypto\_ProcessJob() is called and the Job is in "ACTIVE" state, the Crypto\_ProcessJob()shall check if the requested job matches the current job in the Crypto Driver Object and if yes, bypass it from

This implicates that only jobs with operation mode "START" shall be queued. If a job with operation mode "START" has been finished, the Crypto Driver Object is waiting for input. The callback function indicates the callee that an "UPDATE" or "FINISH"

**[SWS\_Crypto\_00033]** ⌈ If Crypto\_ProcessJob() is called with asynchronous job processing and the queue is not full, but the Crypto Driver Object is busy and if the job has the operation mode "START", the Crypto Driver Object shall put the job into

**[SWS\_Crypto\_00034]** ⌈ If Crypto\_ProcessJob() is called with synchronous job processing and the queue is not full, but the Crypto Driver Object is busy, the Crypto Driver Object shall not queue the job and return CRYPTO\_E\_BUSY. No job shall be

'active' and execute the crypto primitive.

the function shall return with CRYPTO\_E\_QUEUE\_FULL.

that the synchronous job has to wait for a long time.

⌋()

⌋()

Note:

Note:

asynchronous jobs.

Object is not busy.

call shall be performed.

put in any queue.

**7.2.4 Key Management**

the queue and return CRYPTO\_E\_OK.

A key consists of one or more key elements.

queueing.

⌋()

⌋()

<span id="page-19-0"></span>⌋()

21 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Different key types can have compatible key elements. In this case the keyElementId has the same value. Key elements with the same keyElementId may be regarded as

Examples of key elements are the key material itself, an initialization vector, a seed

**[SWS\_Crypto\_00037]** ⌈ The index of the different key elements from the different

**[SWS\_Crypto\_00039]** ⌈ If a key is in the state "invalid", crypto services which make

If a key (or key element) is currently in use by a crypto service, the state of the key has to be "valid". When the KeyElementSet() is called, the key state is set to "invalid". So, the job which is currently running will probably work with an inconsistent key. It is up to the application to only change key, if currently no primitive works with

Note: The mapping of keys and key elements to SHE hardware functionality is possible without being subject to any restrictions. To provide an environment for legacy software the single key used by the hardware can be placed in a key element referenced by several keys. Every key has also a unique reference to a key element containing an identifier. The driver implemented according to this specification can

hence wrap existing SHE hard- and software and pass the data from the key

in separate operations for loading and processing the key.

keys in software with all potential drawbacks.

which is stored in another element.

elements to the existing SHE driver. In this use case one key element could contain a counter that could be read and written by the driver as well as the application. This counter could be used to detect if the key was overwritten. The loading of a key into the actual hardware key slot could be done immediately before the key is used, which would result in a combined loading and processing of the key, as well as a separate operation following the writing of a key into a key element. This would result

If a new driver is to be implemented, it would also be possible to configure keys with completely independent key elements. These independent keys can be stored in RAM and passed to the hardware key slot only when required for an operation. The number of keys stored in the driver can be independent of (and much larger than) the number of hardware key slots. This requires, of course, a handling and storing of

A key element can be configured as virtual. This way it behaves like a pointer to data

Example is the certificate. The certificate data is stored in one element. Elements like

the issuer, public key of the certificate and signature only reference to the data somewhere in the main element with an offset without allocating own memory.

compatible. This way, the same key can be used for different services.

state for random number generation, or the proof of the SHE standard.

crypto services are defined as in imported types table SWS\_Csm\_01022.

**[SWS\_Crypto\_00038]** ⌈ A key has a state which is either "valid" or "invalid".

use of that key, shall return with CRYPTO\_E\_KEY\_NOT\_VALID.

⌋()

⌋()

⌋()

that key (element).

22 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

-- Content varies based on the type of the key and is specified by its

AlgorithmIdentifier: A value that identifies the format by its object identifier (OID).

-- The KeyAlgorithmIdentifier defines which format specifier for KeyMaterial

The key material therefore shall always have the keyElementId 1.

the same key in a primitive like MacGenerate afterwards.

**fully read or written can be configured with the parameter** 

<span id="page-21-0"></span>**7.2.5 Key Formats**

format specification:

...,

 ... }

contents.

OneAsymmetricKey ::= SEQUENCE {

KeyAlgorithm KeyAlgorithmIdentifier,

The elements have the following meaning:

Version ::= INTEGER { v1(0), v2(1) } (v1, ..., v2)

{ PrivateKeyAlgorithms } }

KeyAlgorithmIdentifier ::= AlgorithmIdentifier { PUBLIC-KEY,

KeyMaterial ::= OCTET STRING

⌋ (SRS\_CryptoStack\_00008)

AlgorithmIdentifier.

shall be applied.

attributes\* [0] Attributes OPTIONAL,

[[2: publicKey\* [1] PublicKey OPTIONAL ]],

version Version,

keyMaterial KeyMaterial,

Example is the generation of a key with the Key Management Interface and usage of

**A key element may not be fully written. In some cases, the size of data to be stored in the key element can vary, e.g. certificates. The Crypto Driver shall store the actually written size of data for internal usage and for exporting the element with Crypto\_KeyElementGet(). If the key element shall allow to be not** 

**CryptoKeyElementAllowPartialAccess in the CryptoKeyElement container.**

**[SWS\_Crypto\_00184]**⌈ Asymmetric key material with identification is specified in accordance to RFC5958 in ASN.1 format. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 needs to follow this

\* The optional values for key attributes and the PublicKey are currently not used within the crypto driver and is listed here just for compatibility reason to RFC5958. A driver shall tolerate the provision of this information but doesn't need to evaluate its

23 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**7.2.5.1 Definition of RSA Key Material**

to RFC3447 and has the following contents:

KeyMaterial ::= RSAPrivateKey

modulus INTEGER, -- n

 prime1 INTEGER, -- p prime2 INTEGER, -- q

version Version,

RSAPrivateKey ::= SEQUENCE {

 publicExponent INTEGER, -- e privateExponent INTEGER, -- d

 exponent1 INTEGER, -- d mod (p-1) exponent2 INTEGER, -- d mod (q-1)

modulus is the modulus n.

 exponent1 is d mod (p-1). exponent2 is d mod (q-1).

Otherwise, the key shall be rejected.

RSAPublicKey ::= BIT\_STRING {

publicExponent INTEGER, -- e

modulus is the modulus n.

publicExponent is the public exponent e.

modulus INTEGER, -- n

⌋ (SRS\_CryptoStack\_00008)

Note:

}

 prime1 is the prime factor p of n. prime2 is the prime factor q of n.

coefficient INTEGER -- (inverse of q) mod p }

Version ::= INTEGER { two-prime(0), multi(1) }

 publicExponent is the public exponent e. privateExponent is the private exponent d.

**[SWS\_Crypto\_00186]**⌈ The RSA public key in the format

The fields of type RSAPublicKey have the following meanings:

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY is provided as follows:

The fields of type RSAPrivateKey have the following meanings:

document. It shall be 0 for this version of the document.

**[SWS\_Crypto\_00185]**⌈ For CRYPTO\_KE\_FORMAT\_BIN\_ RSA\_PRIVATEKEY the parameter 'KeyMaterial OCTET STRING' for RSA private keys is defined according

version is the version number, for compatibility with future revisions of this

coefficient is the Chinese Remainder Theorem coefficient q-1 mod p.

The values for prime1, prime2, exponent1, exponent2 and coefficient are optional. If prime1 is not provided, none of the following values in the list shall be provided.

24 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

⌋ (SRS\_CryptoStack\_00008)

PublicKeyInfo ::= SEQUENCE {

publicKey ::= RSAPublicKey

⌋ (SRS\_CryptoStack\_00008)

⌋ (SRS\_CryptoStack\_00008)

the assigned curve operation. ⌋ (SRS\_CryptoStack\_00008)

}

Explanation:

in this definition.

tolerated.

Examples:

KeyAlgorithmIdentifier ::= AlgorithmIdentifier,

definition described above. Thus, a key type of

is required. In other words, when a key has the format

AlgorithmIdentifier must have this value.

**7.2.5.2 Definition of ECC Key Material**

provided with their X and Y coordinates:

The points are stored in little endian format.

NIST curve P(256) public key = X(32) | Y(32) NIST curve P(192) public key = X(24) | Y(24)

ECC Public Key = Point X | Point Y.

⌋ (SRS\_CryptoStack\_00008)

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 or

**[SWS\_Crypto\_00187]**⌈ The RSA public key in the format

CRYPTO\_KE\_FORMAT\_BIN \_IDENT\_RSA\_PUBLICKEY is provided as follows:

Considering RFC5280, section 4.1, the SubjectPublicKeyInfo follows directly the

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY matches SubjectPublicKeyInfo and CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY matches the subjectPublicKey

**[SWS\_Crypto\_00188]**⌈ The algorithm identifier for RSA keys shall have the value 1.2.840.113549.1.1.1. This corresponds to the ASN.1 coded OID value "2A 86 48 86 F7 0D 01 01 01". This OID shall be provided whenever an AlgorithmIdentifier for RSA

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY and is used for RSA, the

Note: In some cases, a NULL value is followed directly to the OID. So, a value that follows directly after this OID in the same sequence is optional and should be

**[SWS\_Crypto\_00189]**⌈ Due to a lack of clear and efficient standard definition for ECC keys, key material for ECC is defined as binary information in the format definition of CRYPTO\_KE\_FORMAT\_BIN\_OCTET. The length of data depends on

**[SWS\_Crypto\_00190]** ⌈ Public keys for NIST and Brainpool ECC curves are

The number of bytes for the key depends on the implementation of the curve.

25 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_E\_UNINIT 0x00

CRYPTO\_E\_INIT\_FAILED 0x01

CRYPTO\_E\_PARAM\_POINTER 0x02

CRYPTO\_E\_PARAM\_HANDLE 0x04

**[SWS\_Crypto\_00191]**⌈ Private keys for NIST and Brainpool ECC curves are

**[SWS\_Crypto\_00192]**⌈ The public key information for ED25519 contains a point on

**[SWS\_Crypto\_00193]**⌈ The private key information for ED25519 contains a random

provided with their X and Y coordinates and an additional scalar:

The points and the scalar are stored in little endian format.

Brainpool curve P(256) = X(32) | Y(32) | SCALAR(32)

ECC Private Key = Point X | Point Y | Scalar.

The point is stored in little endian format.

constant and the point X on the curve: ED25519 Private Key = Seed K | Point X

ED25519 Private Key = Seed K(32) | X(32).

**[SWS\_Crypto\_00040]** Development Error Types⌈

*Type of error Related error code Value [hex]*

The point and the seed are stored in little endian format.

⌋ (SRS\_CryptoStack\_00008)

ED25519 Public Key = Point X

 ED25519 Public Key = X(32). ⌋ (SRS\_CryptoStack\_00008)

<span id="page-24-0"></span>⌋ (SRS\_CryptoStack\_00008)

<span id="page-24-1"></span>**7.3 Error classification**

**7.3.1 Development Errors**

API request called before initialization of Crypto

Initialization of Crypto

API request called with

API request called with invalid parameter (out of

invalid parameter (Nullpointer).

Example:

the curve:

Example:

Example:

Driver.

Driver failed

CRYPTO\_E\_PARAM\_VALUE 0x05

CRYPTO\_E\_RE\_SMALL\_BUFFER 0x00

CRYPTO\_E\_RE\_KEY\_NOT\_AVAILABLE 0x01

*Type of error Related error code Value [hex]*

Key cannot be read CRYPTO\_E\_RE\_KEY\_READ\_FAIL 0x02 Entropy is too low CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED 0x03

26 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

range).

value).

operation

available

<span id="page-25-1"></span>⌋ ()

API request called with invalid parameter (invalid

**7.3.2 Runtime Errors**

Buffer is too small for

Requested key is not

**7.3.3 Transient Faults**

<span id="page-25-2"></span>There are no transient faults.

**7.3.4 Production Errors**

There are no production errors.

There are no production errors.

<span id="page-25-3"></span>**7.3.5 Extended Production Errors**

<span id="page-25-0"></span>⌋(SRS\_CryptoStack\_00086)

**[SWS\_Crypto\_00194]** Runtime Error Types⌈

the service is still busy.

generator is exhausted.

store the result.

the queue is full.

read access failed.

write access failed.

invalid.

the key is not available.

for that key element.

the counter overflowed.

the Job has been canceled.

least one needed key element is

the key element is not partially accessible and the provided key element length is too short or too long

the provided buffer is too small to

the entropy of the random number

27 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description:* Crypto Stack specific return values for use in Std\_ReturnType.

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_Crypto\_00042]** Imported Types

Crypto\_JobType

Crypto\_VerifyResultType

Std\_VersionInfoType

*Module Imported Type* Csm Crypto\_JobInfoType

Std\_Types Std\_ReturnType

**[SWS\_Crypto\_00043]** ⌈

⌋()

⌋()

In this chapter all types included from the following files are listed:

The Crypto Stack API uses the following extension to Std\_ReturnType:

*Range:* CRYPTO\_E\_BUSY 2 The service request failed because

CRYPTO\_E\_SMALL\_BUFFER 3 The service request failed because

CRYPTO\_E\_ENTROPY\_EXHAUSTION 4 The service request failed because

CRYPTO\_E\_QUEUE\_FULL 5 The service request failed because

CRYPTO\_E\_KEY\_READ\_FAIL 6 The service request failed because

CRYPTO\_E\_KEY\_WRITE\_FAIL 7 The service request failed because

CRYPTO\_E\_KEY\_NOT\_AVAILABLE 8 The service request failed because

CRYPTO\_E\_KEY\_SIZE\_MISMATCH 10 The service request failed because

CRYPTO\_E\_COUNTER\_OVERFLOW 11 The service request failed because

CRYPTO\_E\_JOB\_CANCELED 12 The service request failed because

CRYPTO\_E\_KEY\_NOT\_VALID 9 The service request failed because at

28 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00045]** ⌈ If the initialization of the Crypto Driver fails, the Crypto shall

Std\_VersionInfoType\* versioninfo

*Parameters (in):* versioninfo Pointer to where to store the version information of this module.

The Crypto Stack API uses the key element index definition from the CSM module.

**[SWS\_Crypto\_00195]**⌈ If a Crypto API is called with a buffer too small to perform the desires operation CRYPTO\_E\_RE\_SMALL\_BUFFER shall be reported to the

Type definitions

**8.2.1 General API**

**8.2.1.1 Crypto\_Init [SWS\_Crypto\_91000]** ⌈ *Service name:* Crypto\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None

*Parameters (inout):*

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.2 Function definitions**

This is a list of functions provided for upper layer modules.

DET and the operation shall not be performed.

*Syntax:* void Crypto\_Init(

)

None

*Description:* Initializes the Crypto Driver.

**8.2.1.2 Crypto\_GetVersionInfo**

*Service name:* Crypto\_GetVersionInfo

)

None

**[SWS\_Crypto\_91001]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Return value:* void --

report CRYPTO\_E\_INIT\_FAILED to the DET.

*Syntax:* void Crypto\_GetVersionInfo(

void

*Return value:* void --

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-27-0"></span>N/A.

<span id="page-27-1"></span>⌋ ()

29 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Depending on this configuration, other input parameters within the job need to be set, in order to call this function successfully. I.e. the MAC Generate crypto primitive

*Description:* Returns the version information of this module.

*Syntax:* Std\_ReturnType Crypto\_ProcessJob(

*Sync/Async:* Sync or Async, depends on the job configuration

uint32 objectId, Crypto\_JobType\* job

*Parameters (in):* objectId Holds the identifier of the Crypto Driver Object.

buffers.

valid

Std\_ReturnType E\_OK: Request successful

E\_NOT\_OK: Request Failed

element has the wrong size.

entropy is exhausted

to store the result

overflowed.

*Description:* Performs the crypto primitive, that is configured in the job parameter.

This Interface has a different behavior depending on the content of the job

requires a key, a plaintext to be used, and a buffer for the generated MAC.

job Pointer to the configuration of the job. Contains structures with

job and primitive relevant information but also pointer to result

CRYPTO\_E\_BUSY: Request Failed, Crypro Driver Object is Busy CRYPTO\_E\_KEY\_NOT\_VALID, Request failed, the key is not

CRYPTO\_E\_KEY\_SIZE\_MISMATCH, Request failed, a key

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_ENTROPY\_EXHAUSTION: Request failed, the

CRYPTO\_E\_COUNTER\_OVERFLOW: The counter is

because the synchronous Job has been canceled.

CRYPTO\_E\_JOB\_CANCELED: The service request failed

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

**[SWS\_Crypto\_00047]** ⌈ If the parameter versioninfo is a null pointer and if

Crypto\_GetVersionInfo shall report CRYPTO\_E\_PARAM\_POINTER to the DET.

development error detection for the Crypto Driver is enabled, the function

⌋ (SRS\_BSW\_00407)

**8.2.2 Job Processing Interface**

*Service name:* Crypto\_ProcessJob

)

parameter (i.e. the type of crypto service).

**8.2.2.1 Crypto\_ProcessJob**

**[SWS\_Crypto\_91003]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Reentrant

<span id="page-28-0"></span>⌋()

30 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Crypto\_ProcessJob() function shall report CRYPTO\_E\_PARAM\_POINTER. If the

**[SWS\_Crypto\_00057]** ⌈ If the module is not initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob shall

Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00059]** ⌈ **I**f the parameter job is a null pointer and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob

>primitiveInfo->service is not supported by the Crypto Driver Object and

Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

If the configured result length of the job is smaller than the result length of the chosen algorithm, the most significant bits of the result shall be truncated to the configured

If the parameter job->jobPrimitiveInfo->primitiveInfo->algorithm (with its variation in family, keyLength and mode) is not supported by the Crypto Driver Object and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

Depending of the crypto service configured in job->jobPrimitiveInfo->

If a pointer is required as an argument, but it is a null pointer, the

primitiveInfo->service, different parameters of job->jobPrimitiveInput are required to be set with valid values. The table in SWS\_Crypto\_00071 specifies which parameters are required or optional for a service in different modes. The following requirements specify the behavior if a required member is a null pointer.

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00064]** ⌈ If the parameter job->jobPrimitiveInfo-

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00065]** ⌈ If job->jobPrimitiveInfo->primitiveInfo- >service is set to CRYPTO\_HASH or CRYPTO\_MACGENERATE, the parameter job->jobPrimitiveInfo->primitiveInfo->resultLength is required.

**[SWS\_Crypto\_00058]** ⌈ If the parameter objectId is out of range and if development error detection for the Crypto Driver is enabled, the function

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

return E\_NOT\_OK.

return E\_NOT\_OK

result length.

**[SWS\_Crypto\_00067]** ⌈

and return E\_NOT\_OK.

**[SWS\_Crypto\_00070]** ⌈

31 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00073]** ⌈ In the following table the content of the different input and

output buffers of job.jobPrimitiveInputOutputType are specified:

value, which is pointed by a length pointer, is zero, and if development error detection for the Crypto Driver is enabled, the Crypto\_ProcessJob() function

If a length pointer is required as an argument, but the value, which is pointed by the length pointer is zero, and if development error detection for the Crypto Driver is enabled, the Crypto\_ProcessJob() function report CRYPTO\_E\_PARAM\_VALUE to

report CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

inputPtr

RANDOMGENERATE F F

except of CRYPTO\_HASH, CRYPTO\_SECCOUNTERINCREMENT,

inputLength

secondaryInputPtr

SECCOUNTERREAD F

**\*:** Service names are derived from Crypto\_ServiceInfoType (part of job struct)

**[SWS\_Crypto\_00072]** ⌈ All crypto services listed in Crypto\_ServiceInfoType

CRYPTO\_SECCOUNTERREAD and CRYPTO\_RANDOMGENERATE require a key

secondaryInputLength

HASH UG UG F F SUF MACGENERATE UG UG F F SUF MACVERIFY UG UG F F F SUF ENCRYPT UG UG UF UF SUF DECRYPT UG UG UF UF SUF AEADENCRYPT UG UG F F UF UF F F SUF AEADDECRYPT UG UG F F F F UF UF F SUF SIGNATUREGENERATE UG UG F F SUF SIGNATUREVERIFY UG UG F F F SUF

tertiaryInputPtr

tertiaryInputLength

outputPtr

outputLengthPtr

secondaryOutputPtr

secondaryOutputLengthPtr

verifyPtr

output64Ptr

mode

⌋()

⌋()

**[SWS\_Crypto\_00142]** ⌈

**[SWS\_Crypto\_00071]** ⌈ **Member**

**Service\***

SECCOUNTERINCREMENT

⌋()

⌋()

**S:** member required in Start mode. **U:** member required in Update mode. **F:** member required in Finish mode. **G:** member optional in Finish mode.

represented as a key identifier.

the DET and return E\_NOT\_OK.

> Input 64

Step size

> Value of counter

Output 64 Ptr

Output

generated Tag

32 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**Parameter**

**Service\*** Input Secondary

MACVERIFY plaintext MAC to be

AEADENCRYPT plaintext associated

AEADDECRYPT ciphertext associated

SIGNATUREVERIFY plaintext signature to

>jobPrimitiveInput.inputLength.

>jobPrimitiveInput.tertiaryinputPtr and

SECURECOUNTER-INCREMENT

⌋()

⌋()

SECURECOUNTERREAD

chosen crypto primitive.

**[SWS\_Crypto\_00135]** ⌈

value shall be stored.

Input

verified

Data

Data

be verified

If no errors are detected by the Crypto Driver, the Crypto Driver processes the crypto

This applies analogously to job->jobPrimitiveInput.secondaryInputPtr and job->jobPrimitiveInput.secondaryInputLength respectively job-

job->jobPrimitiveInput.tertiaryInputLength, if they shall be used for the

If the crypto primitive requires a buffer for the result, its memory location is referred by the pointer job->jobPrimitiveInput.outputPtr. On calling this function, job->jobPrimitiveInput. outputLengthPtr shall contain the size of the associated buffer. When the request has finished, the actual length of the returned

service, configured in job, with the underlying hardware or software solutions.

**[SWS\_Crypto\_00134]** ⌈ If the crypto primitive requires input data, its memory location is referred by the pointer job->jobPrimitiveInput.inputPtr. On calling Crypto\_ProcessJob, the length of this data is stored in job-

HASH plaintext generated

MACGENERATE plaintext generated

ENCRYPT plaintext encrypted

DECRYPT ciphertext decrypted

SIGNATUREGENERATE plaintext generated

RANDOMGENERATE Generated

**\*:** Service names are derived from Crypto\_ServiceInfoType.

Tertiary

Tag to be verified

Input Output Secondary

hash

MAC

ciphertext

plaintext

encrypted ciphertext

decrypted Plaintext

signature

random

33 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description:* This interface removes the provided job from the queue and cancels the

job Pointer to the configuration of the job. Contains structures with

E\_NOT\_OK: Request Failed, job couldn't be removed.

CRYPTO\_E\_JOB\_CANCELED: The job has been cancelled but is still processed. No results will be returned to the application.

job and primitive relevant information.

Std\_ReturnType E\_OK: Request successful, job has been removed.

This applies analogously to job->jobPrimitiveInput.secondaryOutputPtr and job->jobPrimitiveInput.secondaryOutputLengthPtr, if they shall be

**[SWS\_Crypto\_00136]** ⌈ If the buffer job->jobPrimitiveInput.outputPtr or job->jobPrimitiveInput.secondaryOutputPtr is too small to store the

result of the request, CRYPTO\_E\_SMALL\_BUFFER shall be returned and the function

**[SWS\_Crypto\_00137]** ⌈ If the increment secure counter service is chosen and the corresponding counter is overflowed and development error detection for the Crypto

shall additionally report the runtime error CRYPTO\_E\_RE\_SMALL\_BUFFER.

**[SWS\_Crypto\_00141]** ⌈ If the random generator service is chosen and the

The function Crypto\_ProcessJob shall additionally report the runtime error

corresponding entropy, the function shall return CRYPTO\_E\_ENTROPY\_EXHAUSTED.

Driver is enabled, the function Crypto\_ProcessJob shall report

CRYPTO\_E\_PARAM\_HANDLE to the DET and return

*Syntax:* Std\_ReturnType Crypto\_CancelJob(

uint32 objectId,

*Reentrancy:* Reentrant, but not for same Crypto Driver Object

processing of the job if possible.

Crypto\_JobInfoType\* job

*Parameters (in):* objectId Holds the identifier of the Crypto Driver Object.

used for the chosen crypto primitive.

CRYPTO\_E\_COUNTER\_OVERFLOW.

CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED.

**8.2.3 Job Cancellation Interface**

*Service name:* Crypto\_CancelJob

)

**8.2.3.1 Crypto\_CancelJob [SWS\_Crypto\_00122]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous

⌋()

⌋()

⌋()

<span id="page-32-0"></span>⌋()

34 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Note: If the actual key element to be modified is directly mapped to flash memory,

there could be a bigger delay when calling the key management functions

**[SWS\_Crypto\_00123]** ⌈ If development error detection for the Crypto Driver is

CRYPTO\_E\_UNINIT and return E\_NOT\_OK if the module is not yet initialized.

**[SWS\_Crypto\_00124]** ⌈ If development error detection for the Crypto Driver is

**[SWS\_Crypto\_00125]** ⌈ If development error detection for the Crypto Driver is

**[SWS\_Crypto\_00143]** ⌈ If no errors are detected by Crypto Driver, the service Crypto\_CancelJob() shall remove the job from the queue. If the job is currently

Especially hardware implementations may not support a cancelation. If

**[SWS\_Crypto\_00144]** ⌈ If a job is canceled, it shall return

CRYPTO\_E\_JOB\_CANCELED as return value.

**8.2.4 Key Management Interface**

(synchronous operation)

CRYPTO\_E\_PARAM\_POINTER and return E\_NOT\_OK if the parameter job is a null

**[SWS\_Crypto\_00181]** ⌈ If cancellation of the currently processed is not possible due to limitations, the result of the job shall be discarded and the callback notification

Crypto\_CancelJob() is called and immediate cancelation is not possible at least all results and notifications of the job shall be suppressed. The caller can be sure, that

asynchronous job or as the return value of the function Crypto\_ProcessJob(), in

**[SWS\_Crypto\_00183]** ⌈ If cancellation of the currently processed is not possible

there will be no (intermediate) results by callback or synchronous result value.

CRYPTO\_E\_JOB\_CANCELED either with the callback, when the job is an

immediately due to limitations, Crypto\_CancelJob() shall return with

CRYPTO\_E\_PARAM\_HANDLE and return E\_NOT\_OK if the parameter objectId is

enabled: The function Crypto\_CancelJob shall raise the error

enabled: The function Crypto\_CancelJob shall raise the error

enabled: The function Crypto\_CancelJob shall raise the error

⌋ ( )

⌋ ( )

pointer. ⌋ ( )

⌋()

⌋()

⌋()

<span id="page-33-0"></span>⌋()

Note:

processed it shall be cancelled.

shall be suppressed.

case the job is synchronous.

out or range.

35 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00145]** ⌈ If the underlying crypto hardware does not allow execution

It has to be ensured, that the jobs are processed fast enough to avoid that the key

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

cryptoKeyId Holds the identifier of the key whose key element shall be set. keyElementId Holds the identifier of the key element which shall be set. keyPtr Holds the pointer to the key data which shall be set as key

> CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

element size does not match size of provided data.

keyLength Contains the length of the key element in bytes.

E\_NOT\_OK: Request Failed

access was denied

*Description:* Sets the given key element bytes to the key identified by cryptoKeyId.

the key is not available.

Note: This service works synchronously. However, it is possible that the underlying key material is resident in the flash memory. Hence it may take some time to execute

**[SWS\_Crypto\_00075]** ⌈ If the Crypto Driver is not yet initialized and if development

error detection for the Crypto Driver is enabled, the function

of key management functions at the same time as processing a job, the key management functions shall wait while the current job is executed and start the

processing of the key management function afterwards.

*Syntax:* Std\_ReturnType Crypto\_KeyElementSet(

uint32 cryptoKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

element.

Std\_ReturnType E\_OK: Request successful

management function has to wait for a long time.

**8.2.4.1 Key Setting Interface 8.2.4.1.1 Crypto\_KeyElementSet**

*Service name:* Crypto\_KeyElementSet

)

None

**[SWS\_Crypto\_91004]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

this function.

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋()

Note:

jobs.

36 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

E\_NOT\_OK: Request Failed

CRYPTO\_E\_BUSY: Request Failed, Crypro Driver Object is Busy

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be set to valid.

Std\_ReturnType E\_OK: Request successful

*Description:* Sets the key state of the key identified by cryptoKeyId to valid.

Crypto\_KeyElementSet shall report CRYPTO\_E\_UNINIT to the DET and return

**[SWS\_Crypto\_00076]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementSet

Crypto\_KeyElementSet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00078]** ⌈ If the parameter keyPtr is a null pointer and if development

Crypto\_KeyElementSet shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00079]** ⌈ If keyLength is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementSet shall report

**[SWS\_Crypto\_00146]** ⌈ If keyLength is smaller than the size of the key element,

and the key element is not configured to allow partial access, the function Crypto\_KeyElementSet shall return CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00077]** ⌈ If parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

**8.2.4.1.2 Crypto\_KeyValidSet (obsolete)**

)

None

*Service name:* Crypto\_KeyValidSet (obsolete)

*Syntax:* Std\_ReturnType Crypto\_KeyValidSet(

uint32 cryptoKeyId

**[SWS\_Crypto\_91005]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

37 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**Tags:**

⌋ ()

⌋()

⌋()

E\_NOT\_OK.

return E\_NOT\_OK.

**8.2.4.1.3 Crypto\_KeySetValid**

*Service name:* Crypto\_KeySetValid

)

None

**[SWS\_Crypto\_91014]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

⌋ ()

⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

atp.Status=obsolete

**[SWS\_Crypto\_00082] {OBSOLETE}** ⌈ If the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyValidSet shall report CRYPTO\_E\_UNINIT to the DET and return

**[SWS\_Crypto\_00083] {OBSOLETE}** ⌈ If parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyValidSet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

(Obsolete) If no errors are detected by Crypto Driver, the service Crypto\_KeyValidSet() sets the key cryptoKeyId to "valid".

uint32 cryptoKeyId

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be set to valid.

E\_NOT\_OK: Request Failed

**[SWS\_Crypto\_00196]**⌈ If the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function Crypto\_KeySetValid shall

Crypto\_KeySetValid shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00197]**⌈ If parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

CRYPTO\_E\_BUSY: Request Failed, Crypro Driver Object is Busy

Std\_ReturnType E\_OK: Request successful

*Description:* Sets the key state of the key identified by cryptoKeyId to valid.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

*Syntax:* Std\_ReturnType Crypto\_KeySetValid(

38 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_E\_KEY\_READ\_FAIL, the function shall additionally report the runtime error

If no errors are detected by Crypto Driver, the service Crypto\_KeySetValid()

sets the key cryptoKeyId to "valid".

*Service name:* Crypto\_KeyElementGet

)

*Syntax:* Std\_ReturnType Crypto\_KeyElementGet(

uint32 cryptoKeyId, uint32 keyElementId, uint8\* resultPtr,

uint32\* resultLengthPtr

returned.

cryptoKeyId Holds the identifier of the key whose key element shall be

resultLengthPtr Holds a pointer to a memory location in which the length

data that has been stored shall be stored.

requested key element is not available

cryptoKeyId and store the key element in the memory location pointed by the

If the actual key element is directly mapped to flash memory, there could be a

*Parameters (out):* resultPtr Holds the pointer of the buffer for the returned key element

access was denied

to store the result *Description:* This interface shall be used to get a key element of the key identified by the

**[SWS\_Crypto\_00140]** ⌈ If the function Crypto\_KeyElementGet returns

**[SWS\_Crypto\_00139]** ⌈ If the function Crypto\_KeyElementGet returns

result pointer.

error CRYPTO\_E\_RE\_KEY\_NOT\_AVAILABLE.

CRYPTO\_E\_RE\_KEY\_READ\_FAIL.

Note:

E\_NOT\_OK: Request Failed

bigger delay when calling this function (synchronous operation).

CRYPTO\_E\_KEY\_NOT\_AVAILABLE, the function shall additionally report the runtime

Std\_ReturnType E\_OK: Request successful

keyElementId Holds the identifier of the key element which shall be returned.

information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is Busy

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

**8.2.4.2 Key Extraction Interface 8.2.4.2.1 Crypto\_KeyElementGet**

**[SWS\_Crypto\_91006]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

39 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00085]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementGet

**[SWS\_Crypto\_00086]** ⌈ **I**f the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00087]** ⌈ **I**f the parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00088]** ⌈ If the parameter resultPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_POINTER the DET and

**[SWS\_Crypto\_00089]** ⌈ If the parameter resultLengthPtr is a null pointer and if

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00090]** ⌈ If the value, which is pointed by resultLengthPtr is zero

If no errors are detected by Crypto Driver, the service Crypto\_KeyElementGet() retrieves the value of the key element and store it in the buffer, which is pointed by

**[SWS\_Crypto\_00092]** ⌈ The pointer resultPtr holds the memory location, where

resultLengthPtr shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

the data of the key element shall be stored. On calling this function,

and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_VALUE to the DET and

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

stored. ⌋()

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

the resultPtr.

40 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

bigger delay when calling this function (synchronous operation)

**[SWS\_Crypto\_00093] {OBSOLETE}** ⌈ If the buffer resultPtr is too small to store

resultLengthPtr is smaller than the size of the key element, and the key element is not configured to allow partial access, the function Crypto\_KeyElementGet shall

cryptoKeyId Holds the identifier of the key whose key element shall be

keyElementId Holds the identifier of the key element which shall be the source for the copy operation. targetCryptoKeyId Holds the identifier of the key whose key element shall be

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

requested key element is not available

element sizes are not compatible.

If the actual key element is directly mapped to flash memory, there could be a

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

the source element.

the destination element.

E\_NOT\_OK: Request Failed

to extract key element

to write key element.

Std\_ReturnType E\_OK: Request successful

*Description:* Copies a key element to another key element in the same crypto driver.

the result of the request, CRYPTO\_E\_SMALL\_BUFFER shall be returned and if development error detection is enabled, CRYPTO\_E\_SMALL\_BUFFER shall be

**[SWS\_Crypto\_00147] {OBSOLETE}** ⌈ If the value, which is pointed by

reported to the DET.

return CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

*Service name:* Crypto\_KeyElementCopy

)

None

Note:

*Syntax:* Std\_ReturnType Crypto\_KeyElementCopy( uint32 cryptoKeyId, uint32 keyElementId, uint32 targetCryptoKeyId, uint32 targetKeyElementId

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

**8.2.4.3 Key Copying Interface 8.2.4.3.1 Crypto\_KeyElementCopy**

**[SWS\_Crypto\_00148]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Parameters (out):* None

*Sync/Async:* Synchronous

⌋()

⌋()

41 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

destination element.

source element.

cryptoKeyId Holds the identifier of the key whose key element shall be the

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

**[SWS\_Crypto\_00149]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementCopy shall report CRYPTO\_E\_UNINIT to the DET and return

**[SWS\_Crypto\_00150]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementCopy

**[SWS\_Crypto\_00151]** ⌈ If targetCryptoKeyId is out of range and if development

Crypto\_KeyElementCopy shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00152]** ⌈ If parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyElementCopy shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00153]** ⌈ If parameter targetKeyElementId is out of range and if

Crypto\_KeyElementCopy shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00154]** If no errors are detected by the Crypto Driver, the function shall copy the key element referenced by keyElementId in the key referenced by cryptoKeyId to the key element referenced by targetKeyElementId in the key

error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

E\_NOT\_OK.

return E\_NOT\_OK.

and return E\_NOT\_OK.

and return E\_NOT\_OK.

**8.2.4.3.2 Crypto\_KeyCopy [SWS\_Crypto\_00155]** ⌈

*Service ID[hex]:* 0x10

*Parameters* None

*Parameters (in):*

*Sync/Async:* Synchronous

*Service name:* Crypto\_KeyCopy

)

referenced by targetCryptoKeyId.

*Syntax:* Std\_ReturnType Crypto\_KeyCopy(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32 cryptoKeyId, uint32 targetCryptoKeyId

⌋()

⌋()

⌋()

⌋()

⌋()

42 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Parameters (in):* cryptoKeyId Holds the identifier of the key whose available element

ids shall be exported.

*(inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Parameters (out):* None

Note:

key referenced by targetCryptoKeyId.

**8.2.4.3.3 Crypto\_KeyElementIdsGet**

)

*Service name:* Crypto\_KeyElementIdsGet

**[SWS\_Crypto\_00160]** ⌈

*Service ID[hex]:* 0x11

*Sync/Async:* Synchronous

Std\_ReturnType E\_OK: Request successful

E\_NOT\_OK: Request Failed

extract key element

to write key element.

bigger delay when calling this function (synchronous operation)

**[SWS\_Crypto\_00156]** ⌈ If the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00157]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00158]** ⌈ If targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00159]** If no errors are detected by the Crypto Driver, the function shall copy all key elements in the key referenced by cryptoKeyId to the key the

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

*Syntax:* Std\_ReturnType Crypto\_KeyElementIdsGet( uint32 cryptoKeyId,

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32\* keyElementIdsPtr, uint32\* keyElementIdsLengthPtr

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

*Description:* Copies a key with all its elements to another key in the same crypto driver.

requested key element is not available

element sizes are not compatible.

If the actual key element is directly mapped to flash memory, there could be a

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

number of key elements in the given key is stored. On calling this function, this parameter shall contain the size of the buffer provided by keyElementIdsPtr. When the request has finished, the actual number of key elements

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is

keyElementIdsLengthPtr Holds a pointer to the memory location in which the

elements shall be stored.

E\_NOT\_OK: Request Failed

too small to store the result

shall be stored.

*Parameters (out):* keyElementIdsPtr Contains the pointer to the array where the ids of the key

Std\_ReturnType E\_OK: Request successful

*Description:* Used to retrieve information which key elements are available in a given key.

**[SWS\_Crypto\_00161]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00162]** ⌈ If cryptoKeyId is out of range and if development error

Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

keyElementIdsLengthPtr is smaller than the number of key elements in the key and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00164] {OBSOLETE}** ⌈ If the buffer keyElementIdsPtr is too small to store the result of the request, CRYPTO\_E\_SMALL\_BUFFER shall be returned and

if development error detection is enabled, CRYPTO\_E\_SMALL\_BUFFER shall be

If no errors are detected by the Crypto Driver, the function stores all ids of the key elements available in the key identified by cryptoKeyId to an array provided by keyElementIdsPtr. It also stores the number of elements to the value, which is

**[SWS\_Crypto\_00163] {OBSOLETE}** ⌈ If the value, which is pointed by

error detection for the Crypto Driver is enabled, the function

detection for the Crypto Driver is enabled, the function

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

and return E\_NOT\_OK.

and return E\_NOT\_OK.

reported to the DET.

pointed by keyElementIdsLengthPtr.

one Crypto Driver to another Crypto Driver by the CRYIF.

⌋ ()

⌋()

⌋()

⌋()

⌋()

None

43 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Note: This function is needed by the CRYIF when a whole key should be copied from

44 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**8.2.4.4 Key Generation Interface 8.2.4.4.1 Crypto\_RandomSeed**

*Service name:* Crypto\_RandomSeed

)

None

*Syntax:* Std\_ReturnType Crypto\_RandomSeed(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

*Return value:* Std\_ReturnType E\_OK: Request successful

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

uint32 cryptoKeyId, const uint8\* seedPtr, uint32 seedLength

generated.

data to feed the seed. seedLength Contains the length of the seed in bytes.

E\_NOT\_OK: Request Failed

*Description:* This function generates the internal seed state using the provided entropy source.

**[SWS\_Crypto\_00128]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_RandomSeed shall

**[SWS\_Crypto\_00129]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00130]** ⌈ If the parameter seedPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

Crypto\_RandomSeed shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

Crypto\_RandomSeed shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00131]** ⌈ If seedLength is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_RandomSeed shall report

If no errors are detected by Crypto Driver, the service Crypto\_RandomSeed() feeds the given key with a seed state derived from the entropy source. The internal

cryptoKeyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the

Furthermore, this function can be used to update the seed state with new entropy

**[SWS\_Crypto\_91013]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

return E\_NOT\_OK.

return E\_NOT\_OK.

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Sync/Async:* Synchronous

45 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Parameters (in):* cryptoKeyId Holds the identifier of the key which is used for key

state of the random generator is stored in the key element

*Syntax:* Std\_ReturnType Crypto\_KeyGenerate(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32 cryptoKeyId

*Parameters (in):* cryptoKeyId Holds the identifier of the key which is to be updated with the generated value.

E\_NOT\_OK: Request Failed

E\_BUSY: Request Failed, Crypto Driver Object is Busy

Std\_ReturnType E\_OK: Request successful

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

Crypto\_KeyGenerate() generates the corresponding key.

*Syntax:* Std\_ReturnType Crypto\_KeyDerive(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32 cryptoKeyId, uint32 targetCryptoKeyId

*Description:* Generates new key material store it in the key identified by cryptoKeyId.

**[SWS\_Crypto\_00095]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyGenerate shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00165]** ⌈ If no errors are detected by Crypto Driver, the service

**[SWS\_Crypto\_00094]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyGenerate shall

CRYPTO\_KE\_RANDOM\_SEED.

**8.2.4.4.2 Crypto\_KeyGenerate**

*Sync/Async:* Synchronous

*Service name:* Crypto\_KeyGenerate

)

None

**[SWS\_Crypto\_91007]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

**8.2.4.5 Key Derivation Interface**

*Service name:* Crypto\_KeyDerive

)

**8.2.4.5.1 Crypto\_KeyDerive [SWS\_Crypto\_91008]** ⌈

*Service ID[hex]:* 0x08

*Sync/Async:* Synchronous

⌋ ()

⌋()

⌋()

⌋()

derivation.

Std\_ReturnType E\_OK: Request successful

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

**[SWS\_Crypto\_00098]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00166]** ⌈ If no errors are detected by Crypto Driver, the service

and the password therefore are stored as key elements in the key referred by

*Syntax:* Std\_ReturnType Crypto\_KeyExchangeCalcPubVal( uint32 cryptoKeyId, uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

Crypto\_KeyDerive shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

**[SWS\_Crypto\_00180]**⌈ If the parameter targetCryptoKeyId is out of range and

Crypto\_KeyDerive shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

Crypto\_KeyDerive() derives a key element with the aid of a salt and a password.

The key derivation service needs a salt and password to derivate a new key. The salt

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00097]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyDerive shall

Busy *Description:* Derives a new key by using the key elements in the given key identified by the

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

E\_NOT\_OK.

E\_NOT\_OK.⌋ ()

cryptoKeyId.

**8.2.4.6 Key Exchange Interface**

)

**[SWS\_Crypto\_91009]** ⌈

*Service ID[hex]:* 0x09

*Sync/Async:* Synchronous

**8.2.4.6.1 Crypto\_KeyExchangeCalcPubVal**

*Service name:* Crypto\_KeyExchangeCalcPubVal

*Parameters (out):* None

None

targetCryptoKeyId Holds the identifier of the key which is used to store the derived key.

E\_NOT\_OK: Request Failed

cryptoKeyId. The given key contains the key elements for the password, salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId. The number of iterations is given in the key element

E\_BUSY: Request Failed, Crypto Driver Object is

46 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

47 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

detection for the Crypto Driver is enabled: The function

*Parameters (inout):*

*Return value:*

and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

the DET and return E\_NOT\_OK.

the DET and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

⌋ ()

⌋()

⌋()

⌋()

⌋()

⌋()

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be used for the key exchange protocol.

*Parameters (out):* publicValuePtr Contains the pointer to the data where the public value shall be stored.

E\_NOT\_OK: Request Failed

small to store the result

*Description:* Calculates the public value for the key exchange and stores the public key in the

**[SWS\_Crypto\_00103]** ⌈ If the module is not yet initialized and if development error

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_UNINIT to the DET

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00105]** ⌈ If the parameter publicValuePtr is a null pointer and if

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_POINTER to

**[SWS\_Crypto\_00106]** ⌈ If the parameter pubValueLengthPtr is a null pointer and

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_POINTER to

**[SWS\_Crypto\_00107]** ⌈ If the value, which is pointed by pubValueLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_VALUE to the

development error detection for the Crypto Driver is enabled, the function

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00104]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

memory location pointed by the public value pointer.

Std\_ReturnType E\_OK: Request successful

publicValueLengthPtr Holds a pointer to the memory location in which the public

length of the returned value shall be stored.

value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

48 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00111]** ⌈ If the module is not yet initialized and if development error

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_UNINIT to the DET

**[SWS\_Crypto\_00167]** ⌈ If no errors are detected by Crypto Driver, the service

where the data of the public value shall be stored. On calling this function, publicValueLengthPtr shall contain the size of the buffer provided by

for the key exchange.

value shall be stored.

**[SWS\_Crypto\_91010]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

and return E\_NOT\_OK.

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

*Sync/Async:* Synchronous

**8.2.4.6.2 Crypto\_KeyExchangeCalcSecret**

)

None

*Service name:* Crypto\_KeyExchangeCalcSecret

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

detection for the Crypto Driver is enabled, the function

⌋()

⌋()

⌋()

Crypto\_KeyExchangeCalcPubVal() calculates the public value of the current job

**[SWS\_Crypto\_00109]** ⌈ The pointer publicValuePtr holds the memory location,

publicValuePtr. When the request has finished, the actual length of the returned

**[SWS\_Crypto\_00110]** ⌈ If the buffer publicValuePtr is too small to store the result of the request, CRYPTO\_E\_SMALL\_BUFFER shall be returned and the function

> const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

cryptoKeyId Holds the identifier of the key which shall be used

partnerPublicValueLength Contains the length of the partner's public value in

partnerPublicValuePtr Holds the pointer to the memory location which

bytes.

Busy

*Description:* Calculates the shared secret key for the key exchange with the key material of the

key is stored as a key element in the same key.

Std\_ReturnType E\_OK: Request successful

for the key exchange protocol.

E\_NOT\_OK: Request Failed

is too small to store the result

key identified by the cryptoKeyId and the partner public key. The shared secret

E\_BUSY: Request Failed, Crypto Driver Object is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer

contains the partner's public value.

shall additionally report the runtime error CRYPTO\_E\_RE\_SMALL\_BUFFER.

*Syntax:* Std\_ReturnType Crypto\_KeyExchangeCalcSecret( uint32 cryptoKeyId,

49 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00168]** ⌈ If the module is not yet initialized and if development error

Crypto\_CertificateParse shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00112]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00113]** ⌈ If the parameter partnerPublicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the

**[SWS\_Crypto\_00115]** ⌈ If partnerPublicValueLength is zero and if development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_PARAM\_VALUE to the

Crypto\_KeyExchangeCalcSecret() calculated the shared secret key for the key

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be parsed.

Std\_ReturnType E\_OK: Request successful

CRYPTO\_KE\_CERT\_PARSEDPUBLICKEY and

CRYPTO\_KE\_CERT\_SIGNATURE.

detection for the Crypto Driver is enabled, the function

Busy *Description:* Parses the certificate data stored in the key element CRYPTO\_KE\_CERT\_DATA and fills the key elements CRYPTO\_KE\_CERT\_SIGNEDDATA,

E\_NOT\_OK: Request Failed

E\_BUSY: Request Failed, Crypto Driver Object is

function Crypto\_KeyExchangeCalcSecret shall report

If no errors are detected by Crypto, the service

exchange and store it as key element in cryptoKeyId.

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

*Syntax:* Std\_ReturnType Crypto\_CertificateParse( uint32 cryptoKeyId

CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

DET and return E\_NOT\_OK

DET and return E\_NOT\_OK.

**8.2.4.7 Certificate Interface 8.2.4.7.1 Crypto\_CertificateParse**

*Service name:* Crypto\_CertificateParse

)

None

**[SWS\_Crypto\_91011]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

⌋ ()

*Sync/Async:* Synchronous

⌋()

⌋()

⌋()

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_PARAM\_HANDLE to the

50 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00169]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00170]** ⌈ If no errors are detected by Crypto Driver, the service Crypto\_CertificateParse() parses the certificate which is stored in the

CRYPTO\_KE\_CERT\_SIGNEDDATA, CRYPTO\_KE\_CERT\_PARSEDPUBLICKEY and

Note: These key elements may be virtual and point with an offset to the certificate data, which is stored in the key element CRYPTO\_KE\_CERT\_DATA, in order to save

certificate data element and fills at least the key elements

CRYPTO\_KE\_CERT\_SIGNATURE with the corresponding data.

memory. The offset can not be read or written by the CRYIF.

*Syntax:* Std\_ReturnType Crypto\_CertificateVerify( uint32 cryptoKeyId,

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

detection for the Crypto Driver is enabled, the function

uint32 verifyCryptoKeyId,

Crypto\_VerifyResultType\* verifyPtr

the certificate. verifyCryptoKeyId Holds the identifier of the key contain

Std\_ReturnType E\_OK: Request successful

*Parameters (out):* verifyPtr Holds a pointer to the memory location which will contain the

*Description:* Verifies the certificate stored in the key referenced by cryptoValidateKeyId with the

certificate stored in the key referenced by cryptoKeyId.

**[SWS\_Crypto\_00172]** ⌈ If the module is not yet initialized and if development error

Crypto\_CertificateVerify shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00173]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

cryptoKeyId Holds the identifier of the key which shall be used to validate

E\_BUSY: Request Failed, Crypto Driver Object is Busy

result of the certificate verification.

E\_NOT\_OK: Request Failed

Crypto\_CertificateParse shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

⌋()

⌋()

⌋()

and return E\_NOT\_OK.

**8.2.4.7.2 Crypto\_CertificateVerify**

*Service name:* Crypto\_CertificateVerify

)

None

**[SWS\_Crypto\_00171]** ⌈

*Service ID[hex]:* 0x12

*Parameters (in):*

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

⌋ ()

⌋()

*Sync/Async:* Synchronous

51 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Crypto\_CertificateVerify shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00174]** ⌈ If the parameter verifyCryptoKeyId is out of range and

Crypto\_CertificateVerify shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00175]** ⌈ If the parameter verifyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

Crypto\_CertificateVerify shall report CRYPTO\_E\_PARAM\_POINTER to the

CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used during verification and the format of this timestamp does not match with the format of the timestamp of the

**[SWS\_Crypto\_00177]** ⌈ If no errors are detected by Crypto Driver, the service

CRYPTO\_KE\_CERT\_PARSEDPUBLICKEY of the key referenced by cryptoKeyId to

CRYPTO\_KE\_CERT\_SIGNEDDATA and the signature contained in the key element

**[SWS\_Crypto\_00178]** ⌈ If certificate identified by verifyCryptoKeyId is verified successfully, the key identified by validateCryptoKeyId shall be set to valid.

Note: The Function may also do further certificate validation by checking if the current time is in the validity period of the certificate and if the issuer of the key referenced by validateCryptoKeyId is the same as the subject in the key

CRYPTO\_KE\_CERT\_SIGNATURE shall be available in the key referenced by

certificate, the function Crypto\_CertificateVerify shall report

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

do a signature verification. The data contained in the key element

Crypto\_CertificateVerify() uses the key element

and return E\_NOT\_OK.

and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

verifyCryptoKeyId.

referenced by cryptoKeyId.

**[SWS\_Crypto\_00176]** ⌈ If the key element

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

52 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The Crypto\_MainFunction() is necessary for asynchronous job processing. For

*Description:* If asynchronous job processing is configured and there are job queues, the function is called cyclically to process queued jobs.

**[SWS\_Crypto\_00126]** ⌈ The Crypto Driver shall use an AUTOSAR DET module for

synchronous job processing providing the main function is optional.

<span id="page-51-2"></span>In this section, all interfaces required from other modules are listed.

<span id="page-51-0"></span>**8.3 Scheduled functions**

**8.3.1.1 Crypto\_MainFunction**

*Service name:* Crypto\_MainFunction

)

**8.4 Expected Interfaces**

development error notification.

**8.4.2 Mandatory Interfaces**

<span id="page-51-4"></span>**8.4.3 Optional Interfaces**

*API function Description*

*Syntax:* void Crypto\_MainFunction( void

**8.4.1 Interfaces to Standard Software Modules**

**[SWS\_Crypto\_91012]** ⌈

*Service ID[hex]:* 0x0c

<span id="page-51-1"></span>⌋ ()

<span id="page-51-3"></span>⌋()

53 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-52-0"></span>**9 Sequence diagrams**

n/a

54 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoPrimitives : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Crypto :EcucModuleDef

+container +container +container +container

CryptoKeys : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElements : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-53-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Crypto\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name Crypto*

*Post-Build Variant Support* false

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-12-0) and Chapter [8.](#page-26-0)

*Module Description* Configuration of the Crypto (CryptoDriver) module

CryptoDriverObjects 1 Container for CRYPTO Objects

CryptoKeyElements 0..1 Container for Crypto key elements CryptoKeyTypes 0..1 Container for CRYPTO key types CryptoKeys 0..1 Container for CRYPTO keys CryptoPrimitives 0..\* Container for CRYPTO primitives

> CryptoDriverObjects : EcucParamConfContainerDef

+container +container

CryptoKeyTypes : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoGeneral 1 Container for common configuration options

Crypto.

<span id="page-53-2"></span>start from zero.

**10.1.1 Crypto**

*Included Containers* 

lowerMultiplicity = 0 upperMultiplicity = \*

CryptoGeneral : EcucParamConfContainerDef

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-53-1"></span>Chapter 10.2 specifies additionally published information of the module Crypto.

The following chapters summarize all configuration parameters. The detailed

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

55 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Specifies the period of main function Crypto\_MainFunction in seconds.

<span id="page-54-0"></span>**10.1.2 CryptoGeneral**

*Post-Build Variant* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00002 :** 

*SWS Item* **ECUC\_Crypto\_00006 :**  *Name* CryptoDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Crypto\_00040 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Crypto\_00038 :**  *Name* CryptoMainFunctionPeriod

*Name* CryptoInstanceId *Parent Container* CryptoGeneral

*Parent Container* CryptoGeneral

*Scope / Dependency* scope: local

*Description* Container for common configuration options

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Instance ID of the crypto driver. This ID is used to discern several crypto

drivers in case more than one driver is used in the same ECU.

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off. true: detection and notification is enabled. false: detection and notification is disabled

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CryptoGeneral

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CryptoGeneral

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Multiplicity Configuration* 

*Class* 

*Range* ]0 .. INF[

56 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable availability of the API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

True: API Crypto\_GetVersionInfo() is available

*Pre-compile time* X All Variants

False: API Cryptosm\_GetVersionInfo() is not available.

CryptoDevErrorDetect : EcucBooleanParamDef

CryptoVersionInfoApi : EcucBooleanParamDef

CryptoMainFunctionPeriod : EcucFloatParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

CryptoInstanceId : EcucIntegerParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

Crypto\_GetVersionInfo().

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*No Included Containers* 

CryptoGeneral : EcucParamConfContainerDef

<span id="page-55-0"></span>**10.1.3 CryptoDriverObjects**

*SWS Item* **ECUC\_Crypto\_00003 :**  *Container Name* CryptoDriverObjects

*Scope / Dependency* scope: local

*Class* 

*SWS Item* **ECUC\_Crypto\_00007 :**  *Name* CryptoVersionInfoApi *Parent Container* CryptoGeneral

*Type* EcucBooleanParamDef

> CryptoDriverObjectId : EcucIntegerParamDef

CryptoPrimitiveRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoPrimitive : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoQueueSize : EcucIntegerParamDef

> min = 0 max = 4294967295

min = 1 max = 4294967295 symbolicNameValue = true

+destination

+reference

+parameter

+parameter

57 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description* Identifier of the Crypto Driver Object. The Crypto Driver Object offers

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

different crypto primitives.

*Description* Container for CRYPTO Objects

*Container Name Multiplicity Scope / Dependency* 

+subContainer

*Pre-compile time* X All Variants

CryptoDriverObject : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Link time* -- *Post-build time* --

CryptoDriverObject 0..\* Configuration of a CryptoDriverObject

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

CryptoDriverObjects : EcucParamConfContainerDef

<span id="page-56-0"></span>**10.1.4 CryptoDriverObject**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*SWS Item* **ECUC\_Crypto\_00008 :**  *Container Name* CryptoDriverObject

*SWS Item* **ECUC\_Crypto\_00009 :**  *Name* CryptoDriverObjectId *Parent Container* CryptoDriverObject

*Range* 1 .. 4294967295

*Description* Configuration of a CryptoDriverObject

58 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* Size of the queue in the Crypto Driver. Defines the maximum number of

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

jobs in the Crypto Driver Object queue. If it is set to 0, queueing is disabled

The CryptoPrimitive is a pre-configured container of the crypto service that

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

in the Crypto Driver Object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00019 :**  *Name* CryptoQueueSize *Parent Container* CryptoDriverObject

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Crypto\_00018 :**  *Name* CryptoPrimitiveRef *Parent Container* CryptoDriverObject

*Description* Refers to primitive in the CRYPTO.

*Type* Reference to [ CryptoPrimitive ]

shall be used.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

> CryptoKeyId : EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

CryptoKeyTypeRef : EcucReferenceDef

CryptoKeyDeriveIterations : EcucIntegerParamDef

CryptoKeyType : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

max = 4294967295

min = 1

min = 1

+destination

+reference

+parameter

59 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description* Holds the number of iterations to be performed by the key derivation

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-58-0"></span>**10.1.5 CryptoKeys**

*Configuration Parameters* 

CryptoKeys : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-58-1"></span>**10.1.6 CryptoKey**

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00011 :** 

*SWS Item* **ECUC\_Crypto\_00015 :**  *Name* CryptoKeyDeriveIterations

primitive

*Description* Configuration of a CryptoKey

*Container Name* CryptoKey

*Parent Container* CryptoKey

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*SWS Item* **ECUC\_Crypto\_00004 :** 

*Description* Container for CRYPTO keys

*Container Name Multiplicity Scope / Dependency*  CryptoKey 1..\* Configuration of a CryptoKey

> CryptoKey : EcucParamConfContainerDef

+parameter +subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

*Container Name* CryptoKeys

60 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Refers to a pointer in the CRYPTOto a CryptoKeyType. The

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

in a CryptoKey.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CryptoKeyType provides the information which key elements are contained

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CryptoKeyId *Parent Container* CryptoKey

*Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CryptoKey

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00020 :**  *Name* CryptoKeyTypeRef

*Type* Reference to [ CryptoKeyType ]

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00012 :** 

*Description* Identifier of the CRYPTO Key

*Post-Build Variant* 

*Class* 

61 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-60-0"></span>**10.1.7 CryptoKeyElements**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Crypto\_00005 :**  *Container Name* CryptoKeyElements

*Description* Container for Crypto key elements

*Container Name Multiplicity Scope / Dependency* 

CryptoKeyElement 1..\* Configuration of a CryptoKeyElement

> CRYPTO\_RA\_DENIED : EcucEnumerationLiteralDef

CRYPTO\_RA\_INTERNAL\_COPY :EcucEnumerationLiteralDef

CRYPTO\_RA\_ALLOWED : EcucEnumerationLiteralDef

CRYPTO\_RA\_ENCRYPTED : EcucEnumerationLiteralDef

CRYPTO\_WA\_DENIED : EcucEnumerationLiteralDef

CRYPTO\_WA\_INTERNAL\_COPY :EcucEnumerationLiteralDef

CRYPTO\_WA\_ALLOWED : EcucEnumerationLiteralDef

CRYPTO\_WA\_ENCRYPTED : EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_OCTET : EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_CVC : EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PUBLICKEY :EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY : EcucEnumerationLiteralDef

CryptoKeyElementPersist : EcucBooleanParamDef

+literal

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CryptoKeyElementSize : EcucIntegerParamDef

+literal

+literal

+literal

+literal

min = 1 max = 4294967295

+parameter

62 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoKeyElements :EcucParamConfContainerDef

CryptoKeyElementId : EcucIntegerParamDef

CryptoKeyElementInitValue : EcucStringParamDef

CryptoKeyElementAllowPartialAccess : EcucBooleanParamDef

CryptoKeyElementVirtualTargetRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElementWriteAccess :EcucEnumerationParamDef

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS : EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_X509\_V3 : EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY : EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8 : EcucEnumerationLiteralDef

CryptoKeyElementReadAccess :EcucEnumerationParamDef

min = 1 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

+parameter

+literal

+literal

+literal

+literal

+reference +destination

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CryptoKeyElement : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoKeyElementFormat : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

63 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-62-0"></span>**10.1.8 CryptoKeyElement**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00041 :**  *Name* CryptoKeyElementFormat

*Type* EcucEnumerationParamDef

key data from the driver.

*SWS Item* **ECUC\_Crypto\_00021 :**  *Name* CryptoKeyElementId *Parent Container* CryptoKeyElement

*Description* Identifier of the CRYPTO key element

*Container* CryptoKeyElement

*Class* 

*Parent* 

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Crypto\_00014 :**  *Container Name* CryptoKeyElement

*SWS Item* **ECUC\_Crypto\_00025 :** 

*Type* EcucBooleanParamDef

*Parent Container* CryptoKeyElement

*Description* Configuration of a CryptoKeyElement

*Name* CryptoKeyElementAllowPartialAccess

*Description* Enable or disable writing and reading the key element with data smaller

True: enable partial access of the key element False: disable partial access of the key element

*Pre-compile time* X All Variants

*Description* Defines the format for the key element. This is the format used to provide or extract the

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_X509\_V3 0x07 CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8 0x03 CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY 0x04 CRYPTO\_KE\_FORMAT\_BIN\_OCTET 0x01 CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY 0x05 CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PUBLICKEY 0x06 CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS 0x02

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

than the size of the element.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* CRYPTO\_KE\_FORMAT\_BIN\_CERT\_CVC 0x08

*Value Configuration Class Pre-compile time* X All Variants

64 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_RA\_DENIED = key element cannot be read from outside the Crypto

CRYPTO\_RA INTERNAL\_COPY = key element can be copied to another key

*Pre-compile time* X All Variants

*Description* Value which will be used to fill the element during initialisation, when the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

element is not already initialized.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable or disable persisting of the key element in non-volatile storage. True: enable persisting of the key element. False: disable persisting of the key element.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Define the reading access rights of the key element.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* 1 .. 4294967295

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CryptoKeyElement

*SWS Item* **ECUC\_Crypto\_00024 :** 

Driver

*Name* CryptoKeyElementReadAccess

*SWS Item* **ECUC\_Crypto\_00026 :**  *Name* CryptoKeyElementPersist *Parent Container* CryptoKeyElement

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Crypto\_00023 :**  *Name* CryptoKeyElementInitValue

*Parent Container* CryptoKeyElement

*Type* EcucStringParamDef

*Post-Build Variant* 

*Class* 

*Class* 

*Class* 

65 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_WA\_DENIED 0x01 CRYPTO\_WA\_ENCRYPTED 0x04 CRYPTO\_WA\_INTERNAL\_COPY 0x02

*Multiplicity Pre-compile time* X All Variants

element in the same crypto driver.

*Range* CRYPTO\_RA\_ALLOWED 0x03

Key export.

scope: local

*SWS Item* **ECUC\_Crypto\_00022 :**  *Name* CryptoKeyElementSize *Parent Container* CryptoKeyElement

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CryptoKeyElement

*SWS Item* **ECUC\_Crypto\_00027 :**  *Name* CryptoKeyElementWriteAccess

Driver

load key.

*Type* EcucEnumerationParamDef

*Post-Build Variant* 

*Multiplicity* 1

*Class* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  CRYPTO\_RA\_ALLOWED = key element can be read as plaintext

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_WA\_DENIED = key element can not be written from outside the Crypto

CRYPTO\_WA INTERNAL\_COPY = key element can be filled with another key

CRYPTO\_WA\_ENCRYPTED = key element can be written encrypted. E.g. SHE

CRYPTO\_WA\_ALLOWED = key element can be rwritten as plaintext

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Define the writing access rights of the key element

element in the same crypto driver.

*Range* CRYPTO\_WA\_ALLOWED 0x03

CRYPTO\_RA\_DENIED 0x01 CRYPTO\_RA\_ENCRYPTED 0x04 CRYPTO\_RA\_INTERNAL\_COPY 0x02

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maximum Size size of a CRYPTO key element in bytes

CRYPTO\_RA\_ENCRYPTED = key element can be read encrypted. E.g. SHE Ram-

66 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Refers to a key element which will contain the actual data. If the Reference

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

is configured, the key element will be a virtual key element.

*Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_Crypto\_00028 :** 

*Parent Container* CryptoKeyElement

*Multiplicity* 0..1

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00017 :** 

*Description* Container for CRYPTO key types

*Container Name Multiplicity Scope / Dependency* 

CryptoKeyType 1..\* Configuration of a CryptoKeyType

*Container Name* CryptoKeyTypes

*No Included Containers* 

<span id="page-65-0"></span>**10.1.9 CryptoKeyTypes**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Name* CryptoKeyElementVirtualTargetRef

*Type* Reference to [ CryptoKeyElement ]

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

> CryptoKeyElement : EcucParamConfContainerDef

> > lowerMultiplicity = 1 upperMultiplicity = \*

67 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CryptoKeyTypes :EcucParamConfContainerDef

CryptoKeyElementRef : EcucReferenceDef

> lowerMultiplicity = 1 upperMultiplicity = \*

*Description* Refers to a pointer in the CRYPTOCrypto Key Element, which holds the

*Pre-compile time* X All Variants

data of the crypto key element.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CryptoKeyType : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

*Configuration Parameters* 

*Multiplicity* 1..\*

*Scope / Dependency* scope: local

<span id="page-66-1"></span>**10.1.11 CryptoPrimitives**

*SWS Item* **ECUC\_Crypto\_00032 :** 

*Description* Container for CRYPTO primitives

*Container Name Multiplicity Scope / Dependency* 

CryptoPrimitive 0..\* Configuration of a CryptoPrimitive

*Container Name* CryptoPrimitives

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Class* 

*Class* 

<span id="page-66-0"></span>**10.1.10 CryptoKeyType**

*SWS Item* **ECUC\_Crypto\_00030 :** 

*SWS Item* **ECUC\_Crypto\_00031 :**  *Name* CryptoKeyElementRef *Parent Container* CryptoKeyType

*Description* Configuration of a CryptoKeyType

*Type* Reference to [ CryptoKeyElement ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CryptoKeyType

EcucEnumerationLiteralDef

SIGNATURE\_GENERATE : EcucEnumerationLiteralDef

DECRYPT : EcucEnumerationLiteralDef

AEAD\_DECRYPT :

RANDOM : EcucEnumerationLiteralDef

EcucEnumerationLiteralDef HASH :

68 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_AES 0x14

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

CryptoPrimitives :EcucParamConfContainerDef

MAC\_VERIFY :

SIGNATURE\_VERIFY : EcucEnumerationLiteralDef

ENCRYPT : EcucEnumerationLiteralDef

AEAD\_ENCRYPT : EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

EcucEnumerationLiteralDef MAC\_GENERATE :

+literal

+literal

+literal

+literal

+literal

CryptoPrimitiveService : EcucEnumerationParamDef

CryptoPrimitiveAlgorithmFamily : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CryptoPrimitiveAlgorithmMode : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

*SWS Item* **ECUC\_Crypto\_00033 :** 

*Description* Configuration of a CryptoPrimitive

*Container Name* CryptoPrimitive

*SWS Item* **ECUC\_Crypto\_00035 :** 

*Name* CryptoPrimitiveAlgorithmFamily

*Type* EcucEnumerationParamDef

<span id="page-67-0"></span>**10.1.12 CryptoPrimitive**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Parent Container* CryptoPrimitive

*Class* 

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

CryptoPrimitiveAlgorithmSecondaryFamily : EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CryptoPrimitive : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

69 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_20ROUNDS 0x0E CRYPTO\_ALGOMODE\_8ROUNDS 0x0C CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CMAC 0x10 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0D

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_BRAINPOOL 0x18 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_RSA 0x16 CRYPTO\_ALGOFAM\_SECURECOUNTER 0x1A CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

scope: local

*SWS Item* **ECUC\_Crypto\_00036 :**  *Name* CryptoPrimitiveAlgorithmMode

*Type* EcucEnumerationParamDef

*Parent Container* CryptoPrimitive

70 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_GCM 0x06 CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0F CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0B CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0A CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x13 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x14 CRYPTO\_ALGOMODE\_XTS 0x07

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm secondary family used for the crypto service

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_BRAINPOOL 0x18 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_RSA 0x16 CRYPTO\_ALGOFAM\_SECURECOUNTER 0x1A CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

scope: local

*Name* CryptoPrimitiveAlgorithmSecondaryFamily

*SWS Item* **ECUC\_Crypto\_00037 :** 

*Type* EcucEnumerationParamDef

*Parent Container* CryptoPrimitive

71 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the crypto service used for defining the capabilities

AEAD\_ENCRYPT 0x7 DECRYPT 0x6 ENCRYPT 0x5 HASH 0x9 MAC\_GENERATE 0x2 MAC\_VERIFY 0x1 RANDOM 0xA SIGNATURE\_GENERATE 0x4 SIGNATURE\_VERIFY 0x3

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Range* AEAD\_DECRYPT 0x8

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* false

scope: local

*SWS Item* **ECUC\_Crypto\_00034 :**  *Name* CryptoPrimitiveService

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* CryptoPrimitive

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*No Included Containers* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

> CRYPTO\_ALGOFAM\_SHA1 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256 :EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 : EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_3DES : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_NOT\_SET : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224 : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_384 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128 :EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 : EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_AES : EcucEnumerationLiteralDef

+literal

72 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoPrimitiveAlgorithmFamily : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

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

CRYPTO\_ALGOFAM\_CHACHA : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECIES : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL : EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_SECURECOUNTER :EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_RNG : EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_NOT\_SET : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA2\_224 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_384 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128 :EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA1 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512 : EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_SHA2\_512\_256 : EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 : EcucEnumerationLiteralDef

73 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

EcucEnumerationLiteralDef CRYPTO\_ALGOFAM\_AES :

CRYPTO\_ALGOFAM\_SHA3\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512 : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHAKE256 :EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECIES : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519 : EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_ECCNIST : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SECURECOUNTER :EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_RNG : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 : EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES :

CryptoPrimitiveAlgorithmSecondaryFamily : EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOMODE\_NOT\_SET : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_ECB : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CBC : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CFB : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_OFB : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GCM : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_XTS : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOMODE\_RSAES\_OAEP : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 : EcucEnumerationLiteralDef

74 of 74 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

CryptoPrimitiveAlgorithmMode : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+literal +literal

CRYPTO\_ALGOMODE\_RSASSA\_PSS : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 : EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_8ROUNDS : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_12ROUNDS : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_20ROUNDS : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_HMAC : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CMAC : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GMAC : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTRDRBG : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CUSTOM : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 : EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 : EcucEnumerationLiteralDef

<span id="page-73-0"></span>**10.2Published Information**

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