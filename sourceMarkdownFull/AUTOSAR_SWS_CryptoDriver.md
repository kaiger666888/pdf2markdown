1 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**Document Title** Specification of Crypto Driver

**Document Change History**

Remove secure counter

functions.

Initial Release

in crypto driver.

in asynchronous mode

Rollout of 'Runtime Errors'

Align return values of interface

Support source and destination

buffers for crypto operations located

Support key management operation

minor corrections, clarifications and

editorial changes; For details please refer to the ChangeDocumentation

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 807

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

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

5 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Crypto Driver.

shall provide an interface to the applications.

This specification specifies the functionality, API and the configuration of the

device, that is only abstracting the features supported by the hardware.

The Crypto Drivers allow defining of different Crypto Driver Objects (i.e. AES accelerator, SW component, etc), which shall be used for concurrent requests in different buffers. For each hardware object a priority-dependent job processing shall

be supported. A crypto software solution (i.e. software-based CDD) can define interfaces identical to the Crypto Drivers for interacting with the upper layers, which

The Crypto Drivers are located in the Microcontroller Abstraction Layer, which is below the Crypto Hardware Abstraction Layer (Crypto Interface [\[4\]\)](#page-7-4) and the upper service layer (Crypto Service Manager [\[5\]\)](#page-7-5). The Crypto Driver is a driver for a specific

6 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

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

7 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

the calculations.

Priority The priority of a job defines the importance of it. The higher the

argument.

configuration.

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

8 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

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

9 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The Crypto Driver can be used for all domain applications when security features are

<span id="page-8-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-8-1"></span>**4.1 Limitations**

<span id="page-8-2"></span>n.a.

to be used.

10 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

⌋

⌋

Note:

<span id="page-9-1"></span>the CRYIF.

⌋()

<span id="page-9-2"></span>**5.1 File structure**

**5.1.1 Code File Structure**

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

non-volatile way if supported by the dedicated crypto hardware.

according to the cryptographic interface specification [\[4\].](#page-7-4)

used, the Crypto Driver shall use services of other MCAL drivers (e.g. SPI).

11 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_CryptoStack\_00008 The Crypto Stack shall

SRS\_CryptoStack\_00086 The CSM module shall

SRS\_CryptoStack\_00098 The Crypto Driver shall

SWS\_BSW\_00050 Check parameters passed

function

**Requirement Description Satisfied by**

SWS\_Crypto\_91000

SWS\_Crypto\_91000

SWS\_Crypto\_91001

SWS\_Crypto\_91000

SWS\_Crypto\_00040

SWS\_Crypto\_00013

SWS\_Crypto\_00215

SWS\_Crypto\_00184, SWS\_Crypto\_00185, SWS\_Crypto\_00186, SWS\_Crypto\_00187, SWS\_Crypto\_00188, SWS\_Crypto\_00189, SWS\_Crypto\_00190, SWS\_Crypto\_00191, SWS\_Crypto\_00192, SWS\_Crypto\_00193

shall be able to initialize variables and hardware in a separate initialization

functions implemented by AUTOSAR Basic Software Modules shall be void

provide a function to read out the version information of a dedicated module

pointer to a configuration structure as single

allow static configuration of keys used for cryptographic

distinguish between error

provide access to all cryptographic algorithms supported by the hardware

to Initialization functions

SWS\_BSW\_00216 - SWS\_Crypto\_91016

implementation

parameter

jobs

types

12 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The vendor of the Crypto Driver has to provide a pre-configuration for the Crypto Driver which represents the capabilities of the Crypto Driver. The pre-configuration

shall be delivered with the BSWMD-file of the Crypto Driver.

**Figure 7.1: AUTOSAR Layered View with Crypto Driver Module**

The Crypto Driver module is located in the micro controller abstraction layer and is

implements a generic interface for synchronous and asynchronous cryptographic primitives. It also supports key storage, key configuration, and key management for

To provide cryptographic functionalities an ECU needs to integrate one unique Crypto Service Manager module and one Crypto Interface. However, the Crypto Interface can access several Crypto Drivers, each of them is configured according to

A Crypto Driver Object represents an instance of independent crypto hardware "device" (e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where jobs are able to encrypt, decrypt, sign or verify data. The Crypto Driver Object is the endpoint of a

below the Crypto Interface module and Crypto Service Manager module. It

<span id="page-11-0"></span>**7 Functional specification**

cryptographic services.

crypto channel.

<span id="page-11-1"></span>**7.1 Pre-Configuration**

the underlying Crypto Driver Object.

13 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

The capabilities of a Crypto Driver can be divided in the two main topics: key storage

and supported algorithms. The supported algorithms can be pre-configured by creating a new CryptoPrimitive container (e.g. MacGenerate). In this container the vendor can now specify that the Crypto Driver is for example only capable of doing a

The primitive MacGenerate can then be referenced by the Crypto Driver Object to show, that it is capable of doing a CMAC. If no other primitives a pre-configured, the

If all primitives are independent from each other, a vendor would pre-configure one Crypto Driver Object for each primitive. Otherwise, there would be one Crypto Driver

The keys, which are provided by the Crypto Driver can also be pre-configured. A CryptoKey container references a specific CryptoKeyType. The CryptoKeyType provides the information which key elements are contained in a CryptoKey

- if the element can be read/written with data smaller than the maximum size

The init value is the value, which is stored into the key element at the initialization of the crypto driver when the key element is empty. It is e.g. used for the key element with the id CRYPTO\_KE\_<Service>\_ALGORITHM. This way, the key management functions can be configured. To provide e.g. different key exchange algorithms in one Crypto Driver, the vendor can pre-configure the following containers and set the init values of the CRYPTO\_KE\_<Service>\_ALGORITHM key element to a vendor

- the init value after startup if the element is not already initialized

CryptoPrimitiveAlgorithmFamily = CRYPTO\_ALGOFAM\_AES CryptoPrimitiveAlgorithmMode = CRYPTO\_ALGOMODE\_CMAC

Crypto Driver Object is not able to perform e.g. an AES encryption.

The vendor also pre-configures the key elements to define:

CMAC. In this case, an example configuration would be:

CryptoPrimitiveAlgorithmSecondaryFamily =

CryptoPrimitiveService = MacGenerate

<span id="page-12-1"></span>Object, which would reference all primitives.

- the maximum size of the element

- if the element is a virtual element

CryptoKeyElement\_KeyExchange\_Algorithm\_RSA

<span id="page-12-0"></span>**7.1.1 Cryptographic capabilities**

CRYPTO\_ALGOMODE\_NOT\_SET

**7.1.2 Available Keys**

referencing this CryptoKeyType.

- read/write access

specific value:

- ID = 11

- Init value = 0x00 - Size = 1

- Read Access = RA\_NONE - Write Access = WA\_NONE

14 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00012]** ⌈ In case several Crypto Driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be distinguished such that no two definitions with the same name

CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

- CryptoKeyElement\_KeyExchange\_Algorithm\_RSA - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

- CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519 - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

- CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519 - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

calling the encrypt service with a key of CryptoKeyType

The Crypto Driver can have one or more Crypto Driver Objects.

<span id="page-13-0"></span>exchange is automatically used as encryption key.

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

15 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

These operations can be combined to execute multiple operations at once. Then, the

The name shall be formatted according to **SWS\_BSW\_00102:** Crypto\_<vi>\_<ai>,

**[SWS\_Crypto\_00013]** ⌈ The Crypto Driver may support all crypto primitives that are

A job, declared in CSM specification [\[5\],](#page-7-5) is an instance of a configured cryptographic

**[SWS\_Crypto\_00014]** ⌈ A Crypto Driver Object shall only support processing one job

**[SWS\_Crypto\_00117]** ⌈ A Crypto Driver with n Crypto Driver Objects shall be able to

Hint: Jobs, that are in the job queue (described in chapter [7.2.3.1\)](#page-17-2), do not count as in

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

<span id="page-14-0"></span>**7.2.1 Normal Operation**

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

16 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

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

17 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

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

**[SWS\_Crypto\_00025]** ⌈ If an internal error occurs, the corresponding job state shall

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

18 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00029]** ⌈ Optionally, every Crypto Driver Object shall be able to line

intermediate results shall be discarded. Further, the callback notification shall be

Note: The information whether the job shall be processed synchronously or

**[SWS\_Crypto\_00026]** ⌈ When the synchronous job processing is used, the

corresponding interface functions shall compute the result synchronously within the

**[SWS\_Crypto\_00199]** ⌈ If the Crypto Driver has a queue and if a synchronous job is issued and the priority is greater than the highest priority available in the queue, the Crypto Driver shall disable processing new jobs from the queue until the next call of the main function has finished that follows after completion of the currently processed

Note: Channels may hold jobs of both asynchronous and synchronous processing type. If so, a synchronous job might not be accepted for processing although its job's

**[SWS\_Crypto\_00027]** ⌈ If the asynchronous job processing is used, the interface functions shall only hand over the necessary information to the primitive. The actual

**[SWS\_Crypto\_00028]** ⌈ For each asynchronous request the Crypto Driver shall

The Crypto Driver provides two services: (1) the crypto services itself and (2) key

CRYIF\_CallbackNotification function passing on the job information and the result of

called with an appropriate error code.

**7.2.2 Functional Requirements**

context of this function call.

asynchronously is part of the Crypto\_JobType.

priority is higher than those of all asynchronous jobs.

computation may be kicked-off by the main function.

notify CRYIF about the completion of the job by calling the

up jobs into a queue to process them one after the other.

**7.2.2.2 Asynchronous Job Processing**

<span id="page-17-2"></span>**7.2.3.1 Priority-dependent Job Queue**

cryptographic operation.

**7.2.3 Design Notes**

management.

**7.2.2.1 Synchronous Job Processing**

<span id="page-17-0"></span>⌋()

⌋()

job. ⌋()

⌋()

<span id="page-17-1"></span>⌋()

⌋()

19 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00179]** ⌈ The Crypto Driver Object shall disable queueing when the

**[SWS\_Crypto\_00030]** ⌈ The queue shall sort the jobs according to the configured

**[SWS\_Crypto\_00031]** ⌈ If Crypto\_ProcessJob() is called, when the queue is empty and the Crypto Driver Object is not busy the Job shall switch to the state

**[SWS\_Crypto\_00032]** ⌈ If Crypto\_ProcessJob() is called and the queue is full,

It has to be ensured, that the asynchronous jobs are processed fast enough to avoid

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

A Crypto Driver Object can handle different jobs with synchronous and asynchronous

job processing at the same time. However, synchronous job processing and jobqueuing might not be useful. So, if synchronous job processing is chosen, the job queue will not be used, and a job will only be processed, when the Crypto Driver

**[SWS\_Crypto\_00121]** ⌈ If Crypto\_ProcessJob() is called and the Job is in "ACTIVE" state, the Crypto\_ProcessJob()shall check if the requested job matches the current job in the Crypto Driver Object and if yes, bypass it from

This implicates that only jobs with operation mode "START" shall be queued. If a job with operation mode "START" has been finished, the Crypto Driver Object is waiting for input. The callback function indicates the callee that an "UPDATE" or "FINISH"

**[SWS\_Crypto\_00033]** ⌈ If Crypto\_ProcessJob() is called with asynchronous job processing and the queue is not full, but the Crypto Driver Object is busy and if the job has the operation mode "START", the Crypto Driver Object shall put the job into

size of the crypto driver queue is set to 0.

'active' and execute the crypto primitive.

The higher the job priority value, the higher the job's priority.

the function shall return with CRYPTO\_E\_QUEUE\_FULL.

that the synchronous job has to wait for a long time.

⌋()

⌋()

⌋()

⌋()

Note:

Note:

asynchronous jobs.

Object is not busy.

call shall be performed.

the queue and return CRYPTO\_E\_OK.

queueing.

⌋()

⌋()

jobs' priority.

20 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

If a new driver is to be implemented, it would also be possible to configure keys with completely independent key elements. These independent keys can be stored in RAM and passed to the hardware key slot only when required for an operation. The number of keys stored in the driver can be independent of (and much larger than) the number of hardware key slots. This requires, of course, a handling and storing of

**[SWS\_Crypto\_00034]** ⌈ If Crypto\_ProcessJob() is called with synchronous job processing and the queue is not full, but the Crypto Driver Object is busy, the Crypto Driver Object shall not queue the job and return CRYPTO\_E\_BUSY. No job shall be

Examples of key elements are the key material itself, an initialization vector, a seed

**[SWS\_Crypto\_00037]** ⌈ The index of the different key elements from the different

**[SWS\_Crypto\_00039]** ⌈ If a key is in the state "invalid", crypto services which make

If a key (or key element) is currently in use by a crypto service, the state of the key has to be "valid". When the KeyElementSet() is called, the key state is set to "invalid". So, the job which is currently running will probably work with an inconsistent key. It is up to the application to only change key, if currently no primitive works with

Note: The mapping of keys and key elements to SHE hardware functionality is possible without being subject to any restrictions. To provide an environment for legacy software the single key used by the hardware can be placed in a key element referenced by several keys. Every key has also a unique reference to a key element containing an identifier. The driver implemented according to this specification can

hence wrap existing SHE hard- and software and pass the data from the key

in separate operations for loading and processing the key.

keys in software with all potential drawbacks.

elements to the existing SHE driver. In this use case one key element could contain a counter that could be read and written by the driver as well as the application. This counter could be used to detect if the key was overwritten. The loading of a key into the actual hardware key slot could be done immediately before the key is used, which would result in a combined loading and processing of the key, as well as a separate operation following the writing of a key into a key element. This would result

state for random number generation, or the proof of the SHE standard.

crypto services are defined as in imported types table SWS\_Csm\_01022.

**[SWS\_Crypto\_00038]** ⌈ A key has a state which is either "valid" or "invalid".

use of that key, shall return with CRYPTO\_E\_KEY\_NOT\_VALID.

put in any queue.

**7.2.4 Key Management**

A key consists of one or more key elements.

<span id="page-19-0"></span>⌋()

⌋()

⌋()

⌋()

that key (element).

21 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

\* The optional values for key attributes and the PublicKey are currently not used within the crypto driver and is listed here just for compatibility reason to RFC5958. A driver shall tolerate the provision of this information but doesn't need to evaluate its

Storing keys permanently is done by calling Crypto\_KeySetValid with the

CRYPTO\_KEYSETVALID job interface.

which is stored in another element.

<span id="page-20-0"></span>**7.2.5 Key Formats**

format specification:

...,

 ... }

contents.

OneAsymmetricKey ::= SEQUENCE {

KeyAlgorithm KeyAlgorithmIdentifier,

The elements have the following meaning:

attributes\* [0] Attributes OPTIONAL,

[[2: publicKey\* [1] PublicKey OPTIONAL ]],

version Version,

keyMaterial KeyMaterial,

configuration parameter CryptoKeyElementPersist set. As in most cases writing operation takes some time it is recommended to store key permanently using the

A key element can be configured as virtual. This way it behaves like a pointer to data

Example is the certificate. The certificate data is stored in one element. Elements like

Different key types can have compatible key elements. In this case the keyElementId has the same value. Key elements with the same keyElementId may be regarded as

Example is the generation of a key with the Key Management Interface and usage of

**A key element may not be fully written. In some cases, the size of data to be stored in the key element can vary, e.g. certificates. The Crypto Driver shall store the actually written size of data for internal usage and for exporting the element with Crypto\_KeyElementGet(). If the key element shall allow to be not** 

**CryptoKeyElementAllowPartialAccess in the CryptoKeyElement container.**

**[SWS\_Crypto\_00184]**⌈ Asymmetric key material with identification is specified in accordance to RFC5958 in ASN.1 format. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 needs to follow this

the issuer, public key of the certificate and signature only reference to the data somewhere in the main element with an offset without allocating own memory.

compatible. This way, the same key can be used for different services. The key material therefore shall always have the keyElementId 1.

the same key in a primitive like MacGenerate afterwards.

**fully read or written can be configured with the parameter** 

22 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

coefficient is the Chinese Remainder Theorem coefficient q-1 mod p.

version is the version number, for compatibility with future revisions of this

Version ::= INTEGER { v1(0), v2(1) } (v1, ..., v2)

{ PrivateKeyAlgorithms } }

-- Content varies based on the type of the key and is specified by its

AlgorithmIdentifier: A value that identifies the format by its object identifier (OID).

-- The KeyAlgorithmIdentifier defines which format specifier for KeyMaterial

**[SWS\_Crypto\_00185]**⌈ For CRYPTO\_KE\_FORMAT\_BIN\_ RSA\_PRIVATEKEY the parameter 'KeyMaterial OCTET STRING' for RSA private keys is defined according

KeyAlgorithmIdentifier ::= AlgorithmIdentifier { PUBLIC-KEY,

KeyMaterial ::= OCTET STRING

⌋ (SRS\_CryptoStack\_00008)

KeyMaterial ::= RSAPrivateKey

modulus INTEGER, -- n

 prime1 INTEGER, -- p prime2 INTEGER, -- q

version Version,

RSAPrivateKey ::= SEQUENCE {

 publicExponent INTEGER, -- e privateExponent INTEGER, -- d

 exponent1 INTEGER, -- d mod (p-1) exponent2 INTEGER, -- d mod (q-1)

modulus is the modulus n.

 exponent1 is d mod (p-1). exponent2 is d mod (q-1).

⌋ (SRS\_CryptoStack\_00008)

Note:

 prime1 is the prime factor p of n. prime2 is the prime factor q of n.

coefficient INTEGER -- (inverse of q) mod p }

Version ::= INTEGER { two-prime(0), multi(1) }

 publicExponent is the public exponent e. privateExponent is the private exponent d.

The fields of type RSAPrivateKey have the following meanings:

document. It shall be 0 for this version of the document.

**7.2.5.1 Definition of RSA Key Material**

to RFC3447 and has the following contents:

AlgorithmIdentifier.

shall be applied.

23 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00189]**⌈ Due to a lack of clear and efficient standard definition for ECC keys, key material for ECC is defined as binary information in the format

The values for prime1, prime2, exponent1, exponent2 and coefficient are optional. If prime1 is not provided, none of the following values in the list shall be provided.

Otherwise, the key shall be rejected.

RSAPublicKey ::= BIT\_STRING {

publicExponent INTEGER, -- e

modulus is the modulus n.

⌋ (SRS\_CryptoStack\_00008)

PublicKeyInfo ::= SEQUENCE {

publicKey ::= RSAPublicKey

⌋ (SRS\_CryptoStack\_00008)

⌋ (SRS\_CryptoStack\_00008)

publicExponent is the public exponent e.

KeyAlgorithmIdentifier ::= AlgorithmIdentifier,

definition described above. Thus, a key type of

is required. In other words, when a key has the format

AlgorithmIdentifier must have this value.

**7.2.5.2 Definition of ECC Key Material**

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 or

**[SWS\_Crypto\_00187]**⌈ The RSA public key in the format

modulus INTEGER, -- n

}

}

Explanation:

in this definition.

tolerated.

**[SWS\_Crypto\_00186]**⌈ The RSA public key in the format

The fields of type RSAPublicKey have the following meanings:

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY is provided as follows:

CRYPTO\_KE\_FORMAT\_BIN \_IDENT\_RSA\_PUBLICKEY is provided as follows:

Considering RFC5280, section 4.1, the SubjectPublicKeyInfo follows directly the

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY matches SubjectPublicKeyInfo and CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY matches the subjectPublicKey

**[SWS\_Crypto\_00188]**⌈ The algorithm identifier for RSA keys shall have the value 1.2.840.113549.1.1.1. This corresponds to the ASN.1 coded OID value "2A 86 48 86 F7 0D 01 01 01". This OID shall be provided whenever an AlgorithmIdentifier for RSA

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY and is used for RSA, the

Note: In some cases, a NULL value is followed directly to the OID. So, a value that follows directly after this OID in the same sequence is optional and should be

24 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

definition of CRYPTO\_KE\_FORMAT\_BIN\_OCTET. The length of data depends on

**[SWS\_Crypto\_00190]** ⌈ Public keys for NIST and Brainpool ECC curves are

**[SWS\_Crypto\_00191]**⌈ Private keys for NIST and Brainpool ECC curves are

**[SWS\_Crypto\_00192]**⌈ The public key information for ED25519 contains a point on

**[SWS\_Crypto\_00193]**⌈ The private key information for ED25519 contains a random

The number of bytes for the key depends on the implementation of the curve.

provided with their X and Y coordinates and an additional scalar:

The points and the scalar are stored in little endian format.

Brainpool curve P(256) = X(32) | Y(32) | SCALAR(32)

the assigned curve operation. ⌋ (SRS\_CryptoStack\_00008)

provided with their X and Y coordinates:

The points are stored in little endian format.

NIST curve P(256) public key = X(32) | Y(32) NIST curve P(192) public key = X(24) | Y(24)

ECC Private Key = Point X | Point Y | Scalar.

The point is stored in little endian format.

constant and the point X on the curve: ED25519 Private Key = Seed K | Point X

ED25519 Private Key = Seed K(32) | X(32).

The point and the seed are stored in little endian format.

ECC Public Key = Point X | Point Y.

⌋ (SRS\_CryptoStack\_00008)

⌋ (SRS\_CryptoStack\_00008)

ED25519 Public Key = Point X

 ED25519 Public Key = X(32). ⌋ (SRS\_CryptoStack\_00008)

⌋ (SRS\_CryptoStack\_00008)

Examples:

Example:

the curve:

Example:

Example:

25 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-24-0"></span>**7.3 Error classification**

<span id="page-24-1"></span>**7.3.1 Development Errors**

API request called before initialization of Crypto

Initialization of Crypto

API request called with

API request called with invalid parameter (out of

API request called with invalid parameter (invalid

**7.3.2 Runtime Errors**

Buffer is too small for

Requested key is not

**7.3.3 Transient Faults**

<span id="page-24-4"></span>There are no transient faults.

**7.3.4 Production Errors**

There are no production errors.

<span id="page-24-2"></span>⌋(SRS\_CryptoStack\_00086)

**[SWS\_Crypto\_00194]** Runtime Error Types⌈

invalid parameter (Nullpointer without

Driver.

Driver failed

redirection).

range).

value).

operation

available

<span id="page-24-3"></span>⌋ ()

**[SWS\_Crypto\_00040]** Development Error Types⌈

*Type of error Related error code Value [hex]*

CRYPTO\_E\_UNINIT 0x00

CRYPTO\_E\_INIT\_FAILED 0x01

CRYPTO\_E\_PARAM\_POINTER 0x02

CRYPTO\_E\_PARAM\_HANDLE 0x04

CRYPTO\_E\_PARAM\_VALUE 0x05

CRYPTO\_E\_RE\_SMALL\_BUFFER 0x00

CRYPTO\_E\_RE\_KEY\_NOT\_AVAILABLE 0x01

*Type of error Related error code Value [hex]*

Key cannot be read CRYPTO\_E\_RE\_KEY\_READ\_FAIL 0x02 Entropy is too low CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED 0x03

26 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-25-0"></span>**7.3.5 Extended Production Errors**

There are no production errors.

27 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_E\_KEY\_NOT\_AVAILABLE is meant to indicate that the key has been programmed before but cannot be accessed at the moment (for instance it is

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_Crypto\_00043]** ⌈

*Description:* --

⌋ ()

Note:

*Available via:* CryIf.h

⌋()

**[SWS\_Crypto\_00042]** Imported Types

In this chapter all types included from the following modules are listed:

The Crypto Stack API uses the following extension to Std\_ReturnType:

<none> Crypto\_JobType

<none> Crypto\_VerifyResultType

*Range:* CRYPTO\_E\_BUSY 0x02 The service request failed because the

CRYPTO\_E\_SMALL\_BUFFER 0x03 The service request failed because the

CRYPTO\_E\_ENTROPY\_EXHAUSTION 0x04 The service request failed because the

CRYPTO\_E\_QUEUE\_FULL 0x05 The service request failed because the

CRYPTO\_E\_KEY\_READ\_FAIL 0x06 The service request failed, because key

CRYPTO\_E\_KEY\_WRITE\_FAIL 0x07 The service request failed because the

CRYPTO\_E\_KEY\_NOT\_AVAILABLE 0x08 The service request failed because the

CRYPTO\_E\_KEY\_NOT\_VALID 0x09 The service request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH 0x0A The service request failed because the

CRYPTO\_E\_JOB\_CANCELED 0x0C The service request failed because the

CRYPTO\_E\_KEY\_EMPTY 0x0D The service request failed because of

result

is exhausted

queue is full

writing access failed

key is not available

key size does not match.

Job has been canceled.

uninitialized source key element.

key is invalid.

service is still busy

provided buffer is too small to store the

entropy of the random number generator

element extraction is not allowed

StandardTypes.h Std\_VersionInfoType

*Module Header File Imported Type* Csm <none> Crypto\_JobInfoType

Std\_Types StandardTypes.h Std\_ReturnType

28 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

const Crypto\_ConfigType\* configPtr

*Parameters (in):* configPtr Pointer to a selected configuration structure

temporarily not accessible, e.g. when the key is disabled due to debugger

CRYPTO\_E\_KEY\_EMPTY is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to

The Crypto Stack API uses the key element index definition from the CSM module.

implementation specific.

**[SWS\_Crypto\_00195]**⌈ If a Crypto API is called with a buffer too small to perform the desires operation CRYPTO\_E\_RE\_SMALL\_BUFFER shall be reported to the

The content of the configuration data structure is

connection or parameters are wrong).

use a key that has not been initialized".)

Type definitions

**8.2 Type Definitions**

**[SWS\_Crypto\_91016]** ⌈

*Type:* Structure

*Available via:* Crypto.h ⌋ (SWS\_BSW\_00216)

<span id="page-27-1"></span>**8.3 Function definitions**

*Name:* Crypto\_ConfigType

specific

DET and the operation shall not be performed.

*Syntax:* void Crypto\_Init(

)

None

*Description:* Configuration data structure of CryIf module

This is a list of functions provided for upper layer modules.

*Range:* implementation

<span id="page-27-0"></span>N/A.

<span id="page-27-2"></span>⌋ ()

**8.3.1 General API**

**8.3.1.1 Crypto\_Init [SWS\_Crypto\_91000]** ⌈ *Service name:* Crypto\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Return value:* void --

29 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description:* Initializes the Crypto Driver.

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

implement an appropriate handling if the key's state is invalid.

report CRYPTO\_E\_INIT\_FAILED to the DET.

*Syntax:* void Crypto\_GetVersionInfo(

*Description:* Returns the version information of this module.

**8.3.1.2 Crypto\_GetVersionInfo**

*Service name:* Crypto\_GetVersionInfo

)

None

**[SWS\_Crypto\_91001]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

⌋ (SRS\_BSW\_00407)

*Parameters (inout):*

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Return value:* void --

*Available via:* Crypto.h

**[SWS\_Crypto\_00215]** ⌈ The Configuration pointer configPtr shall always have a

The Configuration pointer configPtr is currently not used and shall therefore be set

If during initialization of the Crypto Driver the value of a persistent key could not be loaded, the Crypto Driver shall set the state of the corresponding key to invalid.

Note: After initialization of the Crypto Driver and before the application starts, the application should consider to check the state of the configured keys and to

**[SWS\_Crypto\_00045]** ⌈ If the initialization of the Crypto Driver fails, the Crypto shall

Std\_VersionInfoType\* versioninfo

*Parameters (in):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Crypto\_00047]** ⌈ If the parameter versioninfo is a null pointer and if

Crypto\_GetVersionInfo shall report CRYPTO\_E\_PARAM\_POINTER to the DET.

development error detection for the Crypto Driver is enabled, the function

*Available via:* Crypto.h

null pointer value. ⌋ **(SWS\_BSW\_00050)**

to null pointer value.

⌋**()**

⌋()

**[SWS\_Crypto\_00198]**⌈

30 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-29-0"></span>**8.3.2 Job Processing Interface**

*Service name:* Crypto\_ProcessJob

)

*Syntax:* Std\_ReturnType Crypto\_ProcessJob(

*Sync/Async:* Sync or Async, depends on the job configuration

uint32 objectId, Crypto\_JobType\* job

*Parameters (in):* objectId Holds the identifier of the Crypto Driver Object.

buffers.

valid

Std\_ReturnType E\_OK: Request successful

E\_NOT\_OK: Request failed

element has the wrong size

because the writing access failed

because the key is not available

uninitialized source key element

entropy is exhausted

to store the result

*Description:* Performs the crypto primitive, that is configured in the job parameter.

This Interface has a different behavior depending on the content of the job

requires a key, a plaintext to be used, and a buffer for the generated MAC.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00057]** ⌈ If the module is not initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob shall

Depending on this configuration, other input parameters within the job need to be set, in order to call this function successfully. I.e. the MAC Generate crypto primitive

job Pointer to the configuration of the job. Contains structures with

because key element extraction is not allowed

job and primitive relevant information but also pointer to result

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key is not

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_READ\_FAIL: The service request failed,

CRYPTO\_E\_KEY\_WRITE\_FAIL: The service request failed

CRYPTO\_E\_ENTROPY\_EXHAUSTION: Request failed, the

CRYPTO\_E\_JOB\_CANCELED: The service request failed

because the synchronous Job has been canceled CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: The service request failed

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

**8.3.2.1 Crypto\_ProcessJob**

**[SWS\_Crypto\_91003]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

*Available via:* Crypto.h

parameter (i.e. the type of crypto service).

*Reentrancy:* Reentrant

31 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

If the parameter job->jobPrimitiveInfo->primitiveInfo->algorithm (with its variation in family, keyLength and mode) is not supported by the Crypto Driver Object and if development error detection for the Crypto Driver is enabled, the

If the configured result length of the job is smaller than the result length of the chosen algorithm, the most significant bits of the result shall be truncated to the configured

**[SWS\_Crypto\_00058]** ⌈ If the parameter objectId is out of range and if development error detection for the Crypto Driver is enabled, the function

return E\_NOT\_OK.

return E\_NOT\_OK

**[SWS\_Crypto\_00201]**⌈

CRYPTO\_KEYSETVALID,

DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00202]**⌈

CRYPTO\_KEYEXCHANGECALCPUBVAL,

⌋()

⌋()

⌋()

⌋**()**

⌋**()**

⌋()

result length.

**[SWS\_Crypto\_00067]** ⌈

Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00059]** ⌈ **I**f the parameter job is a null pointer and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob

>primitiveInfo->service is not supported by the Crypto Driver Object and

Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE,

CRYPTO\_KEYEXCHANGECALCSECRET, CRYPTO\_CERTIFICATEPARSE or CRYPTO\_CERTIFICATEVERIFY, the parameter job->cryptoKeyId must be in range; else the function Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to

CRYPTO\_KEYDERIVE or CRYPTO\_CERTIFICATEVERIFY, the parameter job- >cryptoTargetKeyId must be in range; else the function Crypto\_ProcessJob shall

**[SWS\_Crypto\_00065]** ⌈ If job->jobPrimitiveInfo->primitiveInfo- >service is set to CRYPTO\_HASH or CRYPTO\_MACGENERATE, the parameter job->jobPrimitiveInfo->primitiveInfo->resultLength is required.

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00064]** ⌈ If the parameter job->jobPrimitiveInfo-

If the parameter job->jobPrimitiveInfo->primitiveInfo->service is set to

If the parameter job->jobPrimitiveInfo->primitiveInfo->service is set to

report CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OK

if development error detection for the Crypto Driver is enabled, the function

32 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

function Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

Depending of the crypto service configured in job->jobPrimitiveInfo-> primitiveInfo->service, different parameters of job->jobPrimitiveInput are required to be set with valid values. The table in SWS\_Crypto\_00071 specifies which parameters are required or optional for a service in different modes. The following requirements specify the behavior if a required member is a null pointer.

If a pointer to a buffer is required as an argument, but it is a null pointer, the

Crypto\_ProcessJob() function shall report CRYPTO\_E\_PARAM\_POINTER to the DET if development error detection for the Crypto Driver is enabled, and return

If a length pointer is required as an argument, but the value, which is pointed by the length pointer is zero, and if development error detection for the Crypto Driver is enabled, the Crypto\_ProcessJob() function report CRYPTO\_E\_PARAM\_VALUE to

and return E\_NOT\_OK.

**[SWS\_Crypto\_00070]** ⌈

**[SWS\_Crypto\_00142]** ⌈

**[SWS\_Crypto\_00071]** ⌈

**Member**

**Service\***

inputPtr /

inputLength

secondaryInputPtr

HASH UG UG F F SUF MACGENERATE UG UG F F SUF MACVERIFY UG UG F F F SUF ENCRYPT UG UG UF UF SUF DECRYPT UG UG UF UF SUF AEADENCRYPT UG UG F F UF UF F F SUF AEADDECRYPT UG UG F F F F UF UF F SUF SIGNATUREGENERATE UG UG F F SUF SIGNATUREVERIFY UG UG F F F SUF

secondaryInputLength

tertiaryInputPtr

/ \*\*redirected input

tertiaryInputLength

outputPtr outputLengthPtr

secondaryOutputPtr/ \*\*\*redirected output

secondaryOutputLengthPtr

verifyPtr

mode

/ \*\*\*redirected output

/ \*\*redirected input

\*\*redirected input

the DET and return E\_NOT\_OK.

E\_NOT\_OK.

⌋()

⌋()

⌋()

33 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

RANDOMGENERATE F F

of the inputBuffer.

⌋()

⌋()

**Service\***

instead of the outputBuffer

**S:** member required in Start mode. **U:** member required in Update mode. **F:** member required in Finish mode. **G:** member optional in Finish mode.

represented as a key identifier.

**Parameter**

HASH plaintext

SIGNATUREVERIFY plaintext

KEYEXCHANGE Partner's

KEYEXCHANGE CALCPUBVAL

MACVERIFY plaintext MAC to be

AEADENCRYPT plaintext associated

AEADDECRYPT ciphertext associated

**\*:** Service names are derived from Crypto\_ServiceInfoType (part of job struct) \*\*: In case of input redirection the corresponding key element is used as input instead

\*\*\*: In case of output redirection the corresponding key element is used as output

**[SWS\_Crypto\_00072]** ⌈ All crypto services listed in Crypto\_ServiceInfoType

**[SWS\_Crypto\_00073]** ⌈ In the following table the content of the different input and

Tertiary

Tag to be verified

Input\*\* Output\*\*\* Secondary

generated hash

MAC

ciphertext

plaintext

encrypted ciphertext

decrypted Plaintext

signature

random

Value KeyId

Output\*\*\*

generated Tag

CryIf KeyId Target CryIf KeyId

Target KeyId

Target KeyId

except of CRYPTO\_HASH, and CRYPTO\_RANDOMGENERATE require a key

output buffers of job.jobPrimitiveInputOutputType are specified:

Input\*\*

verified

Data

Data

signature to be verified

RANDOMSEED Seed KeyId

KEYGENERATE KeyId

KEYDERIVE KeyId

Public

Input\*\* Secondary

MACGENERATE plaintext generated

ENCRYPT plaintext encrypted

DECRYPT ciphertext decrypted

SIGNATUREGENERATE plaintext generated

RANDOMGENERATE Generated

Verify

Ptr KeyId

KeyId

Target KeyId

34 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CALCSECRET Public

CERTIFICATE-

CERTIFICATE-VERIFY

of the inputBuffer.

⌋()

⌋()

be used.

instead of the output buffer

chosen crypto primitive.

element has to be used.

>jobPrimitiveInput.inputLength.

>jobPrimitiveInput.tertiaryinputPtr and

> jobRedirectionInfoRef->inputKeyId+ job->

jobRedirectionInfoRef->inputKeyElementId, job-> jobRedirectionInfoRef->secondaryInputKeyId+ job->

jobRedirectionInfoRef->tertiaryInputKeyId+ job->

element data is always processed first, followed by the input data.

Value

PARSE KeyId

KEYSETVALID KeyId

\*\*: In case of input redirection the corresponding key element is used as input instead

If no errors are detected by the Crypto Driver, the Crypto Driver processes the crypto

This applies analogously to job->jobPrimitiveInput.secondaryInputPtr and job->jobPrimitiveInput.secondaryInputLength respectively job-

job->jobPrimitiveInput.tertiaryInputLength, if they shall be used for the

**[SWS\_Crypto\_00203]** ⌈ If job->jobRedirectionInfoRef is not a NULLPTR and

>redirectionConfig, then the corresponding key element buffer located by job-

jobRedirectionInfoRef->tertiaryInputKeyElementId and its length shall

If in addition input data is provided together with valid re-direction information and the crypto operation allows a data operation on both input data and key element data (e.g. for hash or MAC operation), then both data shall be processed. The key

If the input is redirected to a key element, the input buffer of the respective key

the configuration bit for the inputRedirection, secondaryInputRedirection and/or

tertiaryInputRedirection is set within job-> jobRedirectionInfoRef-

jobRedirectionInfoRef->secondaryInputKeyElementId, and/or

service, configured in job, with the underlying hardware or software solutions.

**[SWS\_Crypto\_00134]** ⌈ If the crypto primitive requires input data, its memory location is referred by the pointer job->jobPrimitiveInput.inputPtr. On calling Crypto\_ProcessJob, the length of this data is stored in job-

\*\*\*: In case of output redirection the corresponding key element is used as output

**\*:** Service names are derived from Crypto\_ServiceInfoType.

Verify Ptr

35 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

corresponding entropy, the function shall return CRYPTO\_E\_ENTROPY\_EXHAUSTED.

**[SWS\_Crypto\_00141]** ⌈ If the random generator service is chosen and the

The function Crypto\_ProcessJob shall additionally report the runtime error

Rationale: Some key generation operations require to combine a continuous key secret with additional data in a hash or MAC operation. The result of the operation is used as a secret key. The intention of this requirement is to leave all data in the

If the crypto primitive requires a buffer for the result, its memory location is referred by the pointer job->jobPrimitiveInput.outputPtr. On calling this function, job->jobPrimitiveInput. outputLengthPtr shall contain the size of the associated buffer. When the request has finished, the actual length of the returned

This applies analogously to job->jobPrimitiveInput.secondaryOutputPtr and job->jobPrimitiveInput.secondaryOutputLengthPtr, if they shall be

If the output is redirected to a key element, the output buffer of the respective key

**[SWS\_Crypto\_00136]** ⌈ If the buffer job->jobPrimitiveInput.outputPtr or job->jobPrimitiveInput.secondaryOutputPtr is too small, or in case of input/output re-direction the corresponding key element buffer is too small, to store the result of the request, CRYPTO\_E\_SMALL\_BUFFER shall be returned and the function shall additionally report the runtime error CRYPTO\_E\_RE\_SMALL\_BUFFER.

**[SWS\_Crypto\_00204]** ⌈ If job->jobRedirectionInfoRef is not a NULLPTR and the configuration bit for the outputRedirection and/or secondaryoutputRedirection is set within job-> jobRedirectionInfoRef->redirectionConfig, then the corresponding key element buffer located by job-> jobRedirectionInfoRef- >outputKeyId + job-> jobRedirectionInfoRef->outputKeyElementId and/or job-> jobRedirectionInfoRef->secondaryOutputKeyId + job-> jobRedirectionInfoRef->secondaryOutputKeyElementId shall be used as output. The length of the respective key element shall be set according to the

⌋()

⌋()

⌋()

⌋()

⌋()

crypto driver respectively in the HSM.

used for the chosen crypto primitive.

element has to be used instead.

**[SWS\_Crypto\_00135]** ⌈

value shall be stored.

length of the output.

CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED.

36 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00143]** ⌈ If no errors are detected by Crypto Driver and the driver is able to cancel the job immediately, the service Crypto\_CancelJob() shall remove

the job from the queue and cancel the job in the hardware. If the cancellation is

successful E\_OK shall be returned, otherwise it shall return E\_NOT\_OK.

<span id="page-35-0"></span>**8.3.3 Job Cancellation Interface**

*Service name:* Crypto\_CancelJob

)

*Syntax:* Std\_ReturnType Crypto\_CancelJob(

uint32 objectId,

*Reentrancy:* Reentrant, but not for same Crypto Driver Object

processing of the job if possible.

enabled: The function Crypto\_CancelJob shall raise the error

enabled: The function Crypto\_CancelJob shall raise the error

enabled: The function Crypto\_CancelJob shall raise the error

Crypto\_JobInfoType\* job

*Parameters (in):* objectId Holds the identifier of the Crypto Driver Object.

*Description:* This interface removes the provided job from the queue and cancels the

**[SWS\_Crypto\_00123]** ⌈ If development error detection for the Crypto Driver is

CRYPTO\_E\_UNINIT and return E\_NOT\_OK if the module is not yet initialized.

**[SWS\_Crypto\_00124]** ⌈ If development error detection for the Crypto Driver is

**[SWS\_Crypto\_00125]** ⌈ If development error detection for the Crypto Driver is

**[SWS\_Crypto\_00214]** ⌈ If no errors are detected by Crypto Driver and the driver does currently not process this job, the service Crypto\_CancelJob() shall return

CRYPTO\_E\_PARAM\_POINTER and return E\_NOT\_OK if the parameter job is a null

CRYPTO\_E\_PARAM\_HANDLE and return E\_NOT\_OK if the parameter objectId is

job Pointer to the configuration of the job. Contains structures with

E\_NOT\_OK: Request failed, job couldn't be removed.

CRYPTO\_E\_JOB\_CANCELED: The job has been cancelled but is still processed. No results will be returned to the application.

job and primitive relevant information.

Std\_ReturnType E\_OK: Request successful, job has been removed.

**8.3.3.1 Crypto\_CancelJob [SWS\_Crypto\_00122]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (out):* None

*Available via:* Crypto.h

E\_OK without any processing.

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

⌋ ( )

pointer. ⌋ ( )

⌋()

out or range.

*Sync/Async:* Synchronous

37 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Especially hardware implementations may not support a cancelation. If

not able to cancel the job (e.g. due to hardware limitations), the service

guarantees that the result buffer pointer is valid until the job is finished.

Crypto\_CancelJob() shall return CRYPTO\_E\_JOB\_CANCELED.

Crypto\_CancelJob() is called and immediate cancelation is not possible at least all results and notifications of the job shall be suppressed. The caller can be sure, that there will be no (intermediate) results by callback or synchronous result value.

**[SWS\_Crypto\_00183]** ⌈ If no errors are detected by Crypto Driver and the driver is

SWS\_Crypto\_00183 should not have any effect on the job processing in the Crypto Driver. The processing should be completed as any other regular job. The CSM

Note: If the actual key element to be modified is directly mapped to flash memory,

**[SWS\_Crypto\_00145]** ⌈ If the underlying crypto hardware does not allow execution

It has to be ensured, that the jobs are processed fast enough to avoid that the key

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

there could be a bigger delay when calling the key management functions

of key management functions at the same time as processing a job, the key management functions shall wait while the current job is executed and start the

processing of the key management function afterwards.

*Syntax:* Std\_ReturnType Crypto\_KeyElementSet(

uint32 cryptoKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

management function has to wait for a long time.

⌋()

⌋()

⌋()

Note:

jobs.

Note:

<span id="page-36-0"></span>**8.3.4 Key Management Interface**

(synchronous operation)

**8.3.4.1 Key Setting Interface 8.3.4.1.1 Crypto\_KeyElementSet**

*Service name:* Crypto\_KeyElementSet

)

**[SWS\_Crypto\_91004]** ⌈

*Service ID[hex]:* 0x04

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Note:

cryptoKeyId Holds the identifier of the key whose key element shall be set. keyElementId Holds the identifier of the key element which shall be set. keyPtr Holds the pointer to the key data which shall be set as key

> CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

element size does not match size of provided data

keyLength Contains the length of the key element in bytes.

E\_NOT\_OK: Request failed

access was denied

*Description:* Sets the given key element bytes to the key identified by cryptoKeyId.

the key is not available

Note: This service works synchronously. However, it is possible that the underlying key material is resident in the flash memory. Hence it may take some time to execute

**[SWS\_Crypto\_00075]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementSet shall report CRYPTO\_E\_UNINIT to the DET and return

**[SWS\_Crypto\_00076]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementSet

Crypto\_KeyElementSet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00078]** ⌈ If the parameter keyPtr is a null pointer and if development

Crypto\_KeyElementSet shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00077]** ⌈ If parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

element.

Std\_ReturnType E\_OK: Request successful

38 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00079]** ⌈ If keyLength is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementSet shall report

*Parameters (in):*

*Parameters (out):* None

*Available via:* Crypto.h

None

*Parameters (inout):*

*Return value:*

this function.

E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

⌋ ()

39 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00146]** ⌈ If keyLength is smaller than the size of the key element,

and the key element is not configured to allow partial access, the function Crypto\_KeyElementSet shall return CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

⌋()

⌋()

**8.3.4.1.2 Crypto\_KeySetValid**

*Service name:* Crypto\_KeySetValid

)

None

*Syntax:* Std\_ReturnType Crypto\_KeySetValid(

uint32 cryptoKeyId

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be set to valid.

E\_NOT\_OK: Request failed

**[SWS\_Crypto\_00196]**⌈ If the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function Crypto\_KeySetValid shall

Crypto\_KeySetValid shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

If no errors are detected by Crypto Driver, the service Crypto\_KeySetValid()

**[SWS\_Crypto\_00197]**⌈ If parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy

Std\_ReturnType E\_OK: Request successful

*Description:* Sets the key state of the key identified by cryptoKeyId to valid.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

*Syntax:* Std\_ReturnType Crypto\_KeyElementGet(

uint32 cryptoKeyId, uint32 keyElementId, uint8\* resultPtr,

**[SWS\_Crypto\_91014]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Available via:* Crypto.h

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

sets the key cryptoKeyId to "valid".

*Service name:* Crypto\_KeyElementGet

**8.3.4.2 Key Extraction Interface 8.3.4.2.1 Crypto\_KeyElementGet**

**[SWS\_Crypto\_91006]** ⌈

⌋ ()

⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

40 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00086]** ⌈ **I**f the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

uint32\* resultLengthPtr

returned.

cryptoKeyId Holds the identifier of the key whose key element shall be

resultLengthPtr Holds a pointer to a memory location in which the length

data that has been stored shall be stored.

requested key element is not available

cryptoKeyId and store the key element in the memory location pointed by the

If the actual key element is directly mapped to flash memory, there could be a

uninitialized source key element

bigger delay when calling this function (synchronous operation).

CRYPTO\_E\_KEY\_NOT\_AVAILABLE, the function shall additionally report the runtime

CRYPTO\_E\_KEY\_READ\_FAIL, the function shall additionally report the runtime error

**[SWS\_Crypto\_00085]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementGet

*Parameters (out):* resultPtr Holds the pointer of the buffer for the returned key element

access was denied

to store the result

**[SWS\_Crypto\_00140]** ⌈ If the function Crypto\_KeyElementGet returns

**[SWS\_Crypto\_00139]** ⌈ If the function Crypto\_KeyElementGet returns

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

result pointer.

error CRYPTO\_E\_RE\_KEY\_NOT\_AVAILABLE.

CRYPTO\_E\_RE\_KEY\_READ\_FAIL.

Note:

*Available via:* Crypto.h

*Description:* This interface shall be used to get a key element of the key identified by the

E\_NOT\_OK: Request failed

Std\_ReturnType E\_OK: Request successful

keyElementId Holds the identifier of the key element which shall be returned.

information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

)

*Service ID[hex]:* 0x06

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

41 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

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

*Syntax:* Std\_ReturnType Crypto\_KeyElementCopy( uint32 cryptoKeyId, uint32 keyElementId, uint32 targetCryptoKeyId,

and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_VALUE to the DET and

**[SWS\_Crypto\_00087]** ⌈ **I**f the parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00088]** ⌈ If the parameter resultPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

development error detection for the Crypto Driver is enabled, the function

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

the resultPtr.

**8.3.4.3 Key Copying Interface 8.3.4.3.1 Crypto\_KeyElementCopy**

*Service name:* Crypto\_KeyElementCopy

**[SWS\_Crypto\_00148]** ⌈

⌋()

⌋()

⌋()

⌋()

⌋()

stored. ⌋()

42 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

uint32 targetKeyElementId

Std\_ReturnType E\_OK: Request successful

*Description:* Copies a key element to another key element in the same crypto driver.

cryptoKeyId Holds the identifier of the key whose key element shall be

keyElementId Holds the identifier of the key element which shall be the source for the copy operation. targetCryptoKeyId Holds the identifier of the key whose key element shall be

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

requested key element is not available

element sizes are not compatible

uninitialized source key element

If the actual key element is directly mapped to flash memory, there could be a

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

the source element.

the destination element.

E\_NOT\_OK: Request failed

to extract key element

to write key element

bigger delay when calling this function (synchronous operation)

**[SWS\_Crypto\_00149]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementCopy shall report CRYPTO\_E\_UNINIT to the DET and return

**[SWS\_Crypto\_00150]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementCopy

**[SWS\_Crypto\_00151]** ⌈ If targetCryptoKeyId is out of range and if development

Crypto\_KeyElementCopy shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

)

None

Note:

*Available via:* Crypto.h

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

*Service ID[hex]:* 0x0f

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

E\_NOT\_OK.

return E\_NOT\_OK.

*Parameters (out):* None

*Sync/Async:* Synchronous

43 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Std\_ReturnType E\_OK: Request successful

**[SWS\_Crypto\_00152]** ⌈ If parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

development error detection for the Crypto Driver is enabled, the function

*Syntax:* Std\_ReturnType Crypto\_KeyElementCopyPartial( uint32 cryptoKeyId, uint32 keyElementId,

> uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryptoKeyId, uint32 targetKeyElementId

cryptoKeyId Holds the identifier of the key whose key element shall be the source element. keyElementId Holds the identifier of the key element which shall be

keyElementSourceOffset This is the offset of the of the source key element

keyElementTargetOffset This is the offset of the of the target key element

keyElementCopyLength Specifies the number of bytes that shall be copied. targetCryptoKeyId Holds the identifier of the key whose key element shall be the destination element. targetKeyElementId Holds the identifier of the key element which shall be

E\_NOT\_OK: Request failed

the source for the copy operation.

the destination for the copy operation.

the requested key element is not available

indicating the start index of the copy operation.

indicating the start index of the copy operation.

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed,

and return E\_NOT\_OK.

and return E\_NOT\_OK.

**[SWS\_Crypto\_91015]** ⌈

*Service ID[hex]:* 0x13

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (out):* None

*Sync/Async:* Synchronous

referenced by targetCryptoKeyId.

**8.3.4.3.2 Crypto\_KeyElementCopyPartial**

)

None

*Service name:* Crypto\_KeyElementCopyPartial

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

⌋()

⌋()

Crypto\_KeyElementCopy shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00153]** ⌈ If parameter targetKeyElementId is out of range and if

Crypto\_KeyElementCopy shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00154]** If no errors are detected by the Crypto Driver, the function shall copy the key element referenced by keyElementId in the key referenced by cryptoKeyId to the key element referenced by targetKeyElementId in the key

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed,

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

allowed to extract key element

allowed to write key element

key element sizes are not compatible

uninitialized source key element

keyElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset of the target key is also

If the actual key element is directly mapped to flash memory, there could be a

*Description:* Copies a key element to another key element in the same crypto driver. The

bigger delay when calling this function (synchronous operation).

**[SWS\_Crypto\_00205]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementCopyPartial shall report CRYPTO\_E\_UNINIT to the DET

targetKeyElementId or targetCryptoKeyId is out of range and if development

Crypto\_KeyElementCopyPartial shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00208]** ⌈ If the maximum available buffer of the key element specified with targetKeyElementId of the key referenced by targetCryptoKeyId is smaller than keyElementTargetOffset + keyElementCopyLength, the

**[SWS\_Crypto\_00207]** ⌈ If the total length of the key element specified with keyElementId of the key referenced by cryptoKeyId is smaller than

specified with this function.

error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00206]** ⌈ If cryptoKeyId, keyElementId ,

error detection for the Crypto Driver is enabled, the function

keyElementSourceOffset + keyElementCopyLength

function Crypto\_KeyElementCopyPartial shall return

Crypto\_KeyElementCopyPartial shall return

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

Note:

*Available via:* Crypto.h

and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

⌋ ()

⌋()

⌋()

⌋()

⌋()

44 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00209]** ⌈ If no errors are detected by the Crypto Driver, the function

referenced by keyElementId of the key referenced by cryptoKeyId with the

Crypto\_KeyElementCopyPartial shall copy a part of the key element

offset of keyElementSourceOffset and with the length specified by

45 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

bigger delay when calling this function (synchronous operation)

keyElementCopyLength to the key element referenced by

element length remains unchanged.

keyElementCopyLength).

**8.3.4.3.3 Crypto\_KeyCopy [SWS\_Crypto\_00155]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous

*Service name:* Crypto\_KeyCopy

)

None

Note:

*Available via:* Crypto.h

*Syntax:* Std\_ReturnType Crypto\_KeyCopy(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

⌋()

⌋()

⌋()

targetKeyElementId of the key referenced by targetCryptoKeyId.

**[SWS\_Crypto\_00210]** ⌈ If the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key

**[SWS\_Crypto\_00211]** ⌈ If the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), then the source data shall be copied into the target key

source element.

Std\_ReturnType E\_OK: Request successful

destination element.

extract key element

to write key element

*Description:* Copies a key with all its elements to another key in the same crypto driver.

E\_NOT\_OK: Request failed

cryptoKeyId Holds the identifier of the key whose key element shall be the

targetCryptoKeyId Holds the identifier of the key whose key element shall be the

requested key element is not available

element sizes are not compatible

uninitialized source key element

If the actual key element is directly mapped to flash memory, there could be a

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

element and the length shall be set to (keyElementTargetOffset +

uint32 cryptoKeyId, uint32 targetCryptoKeyId

46 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description:* Used to retrieve information which key elements are available in a given key.

**[SWS\_Crypto\_00156]** ⌈ If the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00157]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00158]** ⌈ If targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00159]** If no errors are detected by the Crypto Driver, the function shall copy all key elements in the key referenced by cryptoKeyId to the key the

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

*Syntax:* Std\_ReturnType Crypto\_KeyElementIdsGet( uint32 cryptoKeyId,

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32\* keyElementIdsPtr, uint32\* keyElementIdsLengthPtr

cryptoKeyId Holds the identifier of the key whose available element

number of key elements in the given key is stored. On calling this function, this parameter shall contain the size of the buffer provided by keyElementIdsPtr. When the request has finished, the actual number of key elements

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is

ids shall be exported. keyElementIdsLengthPtr Holds a pointer to the memory location in which the

shall be stored.

elements shall be stored.

E\_NOT\_OK: Request failed

too small to store the result

*Parameters (out):* keyElementIdsPtr Contains the pointer to the array where the ids of the key

Std\_ReturnType E\_OK: Request successful

key referenced by targetCryptoKeyId.

**8.3.4.3.4 Crypto\_KeyElementIdsGet**

)

None

*Service name:* Crypto\_KeyElementIdsGet

**[SWS\_Crypto\_00160]** ⌈

*Service ID[hex]:* 0x11

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Available via:* Crypto.h

*Sync/Async:* Synchronous

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

47 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00128]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_RandomSeed shall

**[SWS\_Crypto\_00161]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00162]** ⌈ If cryptoKeyId is out of range and if development error

Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

If no errors are detected by the Crypto Driver, the function stores all ids of the key elements available in the key identified by cryptoKeyId to an array provided by keyElementIdsPtr. It also stores the number of elements to the value, which is

Note: This function is needed by the CRYIF when a whole key should be copied from

generated.

data to feed the seed. seedLength Contains the length of the seed in bytes.

E\_NOT\_OK: Request failed

*Description:* This function generates the internal seed state using the provided entropy source.

cryptoKeyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the

Furthermore, this function can be used to update the seed state with new entropy

error detection for the Crypto Driver is enabled, the function

detection for the Crypto Driver is enabled, the function

one Crypto Driver to another Crypto Driver by the CRYIF.

*Syntax:* Std\_ReturnType Crypto\_RandomSeed(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

*Return value:* Std\_ReturnType E\_OK: Request successful

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

uint32 cryptoKeyId, const uint8\* seedPtr, uint32 seedLength

pointed by keyElementIdsLengthPtr.

**8.3.4.4 Key Generation Interface 8.3.4.4.1 Crypto\_RandomSeed**

*Service name:* Crypto\_RandomSeed

)

None

**[SWS\_Crypto\_91013]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

*Available via:* Crypto.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋()

*Sync/Async:* Synchronous

return E\_NOT\_OK.

and return E\_NOT\_OK.

⌋()

⌋()

48 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00094]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyGenerate shall

**[SWS\_Crypto\_00129]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00130]** ⌈ If the parameter seedPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

state of the random generator is stored in the key element

*Syntax:* Std\_ReturnType Crypto\_KeyGenerate(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32 cryptoKeyId

return E\_NOT\_OK.

return E\_NOT\_OK.

CRYPTO\_KE\_RANDOM\_SEED.

**8.3.4.4.2 Crypto\_KeyGenerate**

*Sync/Async:* Synchronous

*Service name:* Crypto\_KeyGenerate

)

None

**[SWS\_Crypto\_91007]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Available via:* Crypto.h

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

⌋()

Crypto\_RandomSeed shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

Crypto\_RandomSeed shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00131]** ⌈ If seedLength is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_RandomSeed shall report

If no errors are detected by Crypto Driver, the service Crypto\_RandomSeed() feeds the given key with a seed state derived from the entropy source. The internal

*Parameters (in):* cryptoKeyId Holds the identifier of the key which is to be updated with the generated value.

E\_NOT\_OK: Request failed

uninitialized source key element

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Std\_ReturnType E\_OK: Request successful

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

*Description:* Generates new key material store it in the key identified by cryptoKeyId.

49 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Crypto\_KeyDerive shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

**[SWS\_Crypto\_00095]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

return E\_NOT\_OK.

**8.3.4.5 Key Derivation Interface**

*Service name:* Crypto\_KeyDerive

)

None

**8.3.4.5.1 Crypto\_KeyDerive [SWS\_Crypto\_91008]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

*Available via:* Crypto.h

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

E\_NOT\_OK.

*Sync/Async:* Synchronous

⌋()

⌋()

Crypto\_KeyGenerate shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00165]** ⌈ If no errors are detected by Crypto Driver, the service

cryptoKeyId Holds the identifier of the key which is used for key

E\_NOT\_OK: Request failed

uninitialized source key element

cryptoKeyId. The given key contains the key elements for the password, salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId. The number of iterations is given in the key element

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of

targetCryptoKeyId Holds the identifier of the key which is used to store the

derivation.

derived key.

*Description:* Derives a new key by using the key elements in the given key identified by the

**[SWS\_Crypto\_00097]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyDerive shall

**[SWS\_Crypto\_00098]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

Std\_ReturnType E\_OK: Request successful

CRYPTO\_KE\_KEYDERIVATION\_ITERATIONS.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

Crypto\_KeyGenerate() generates the corresponding key.

*Syntax:* Std\_ReturnType Crypto\_KeyDerive(

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

uint32 cryptoKeyId, uint32 targetCryptoKeyId

50 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00180]**⌈ If the parameter targetCryptoKeyId is out of range and

Crypto\_KeyDerive shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

Crypto\_KeyDerive() derives a key element with the aid of a salt and a password.

The key derivation service needs a salt and password to derivate a new key. The salt

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00166]** ⌈ If no errors are detected by Crypto Driver, the service

and the password therefore are stored as key elements in the key referred by

*Syntax:* Std\_ReturnType Crypto\_KeyExchangeCalcPubVal( uint32 cryptoKeyId, uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be used for the key exchange protocol.

*Parameters (out):* publicValuePtr Contains the pointer to the data where the public value shall be stored.

E\_NOT\_OK: Request failed

uninitialized source key element

small to store the result

*Description:* Calculates the public value for the key exchange and stores the public key in the

**[SWS\_Crypto\_00103]** ⌈ If the module is not yet initialized and if development error

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_UNINIT to the DET

memory location pointed by the public value pointer.

Std\_ReturnType E\_OK: Request successful

publicValueLengthPtr Holds a pointer to the memory location in which the public

length of the returned value shall be stored.

value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

⌋()

⌋()

E\_NOT\_OK.⌋ ()

cryptoKeyId.

**8.3.4.6 Key Exchange Interface**

)

**[SWS\_Crypto\_91009]** ⌈

*Service ID[hex]:* 0x09

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

*Available via:* Crypto.h

and return E\_NOT\_OK.

*Sync/Async:* Synchronous

**8.3.4.6.1 Crypto\_KeyExchangeCalcPubVal**

*Service name:* Crypto\_KeyExchangeCalcPubVal

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

detection for the Crypto Driver is enabled: The function

51 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

**[SWS\_Crypto\_00104]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

DET and return E\_NOT\_OK.

the DET and return E\_NOT\_OK.

the DET and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

for the key exchange.

value shall be stored.

**[SWS\_Crypto\_91010]** ⌈

**8.3.4.6.2 Crypto\_KeyExchangeCalcSecret**

*Service name:* Crypto\_KeyExchangeCalcSecret

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00105]** ⌈ If the parameter publicValuePtr is a null pointer and if

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_POINTER to

**[SWS\_Crypto\_00106]** ⌈ If the parameter pubValueLengthPtr is a null pointer and

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_POINTER to

**[SWS\_Crypto\_00107]** ⌈ If the value, which is pointed by pubValueLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_VALUE to the

**[SWS\_Crypto\_00167]** ⌈ If no errors are detected by Crypto Driver, the service

where the data of the public value shall be stored. On calling this function, publicValueLengthPtr shall contain the size of the buffer provided by

Crypto\_KeyExchangeCalcPubVal() calculates the public value of the current job

**[SWS\_Crypto\_00109]** ⌈ The pointer publicValuePtr holds the memory location,

publicValuePtr. When the request has finished, the actual length of the returned

**[SWS\_Crypto\_00110]** ⌈ If the buffer publicValuePtr is too small to store the result of the request, CRYPTO\_E\_SMALL\_BUFFER shall be returned and the function

shall additionally report the runtime error CRYPTO\_E\_RE\_SMALL\_BUFFER.

*Syntax:* Std\_ReturnType Crypto\_KeyExchangeCalcSecret( uint32 cryptoKeyId,

development error detection for the Crypto Driver is enabled, the function

if development error detection for the Crypto Driver is enabled, the function

cryptoKeyId Holds the identifier of the key which shall be used

partnerPublicValueLength Contains the length of the partner's public value in

partnerPublicValuePtr Holds the pointer to the memory location which

bytes.

busy

*Description:* Calculates the shared secret key for the key exchange with the key material of the

**[SWS\_Crypto\_00111]** ⌈ If the module is not yet initialized and if development error

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_UNINIT to the DET

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00112]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00113]** ⌈ If the parameter partnerPublicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the

**[SWS\_Crypto\_00115]** ⌈ If partnerPublicValueLength is zero and if development error detection for the Crypto Driver is enabled, the function

key is stored as a key element in the same key.

Std\_ReturnType E\_OK: Request successful

for the key exchange protocol.

E\_NOT\_OK: Request failed

is too small to store the result

key identified by the cryptoKeyId and the partner public key. The shared secret

of uninitialized source key element

E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer

CRYPTO\_E\_KEY\_EMPTY: Request failed because

contains the partner's public value.

52 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_PARAM\_VALUE to the

)

None

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

detection for the Crypto Driver is enabled, the function

function Crypto\_KeyExchangeCalcSecret shall report

CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Available via:* Crypto.h

and return E\_NOT\_OK.

DET and return E\_NOT\_OK

DET and return E\_NOT\_OK.

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Sync/Async:* Synchronous

53 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

If no errors are detected by Crypto, the service

**8.3.4.7 Certificate Interface 8.3.4.7.1 Crypto\_CertificateParse**

*Service name:* Crypto\_CertificateParse

)

None

**[SWS\_Crypto\_91011]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Available via:* Crypto.h

return E\_NOT\_OK.

and return E\_NOT\_OK.

*Parameters (inout):*

*Return value:*

⌋ ()

⌋()

⌋()

⌋()

*Sync/Async:* Synchronous

exchange and store it as key element in cryptoKeyId.

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

*Syntax:* Std\_ReturnType Crypto\_CertificateParse( uint32 cryptoKeyId

Crypto\_KeyExchangeCalcSecret() calculated the shared secret key for the key

*Parameters (in):* cryptoKeyId Holds the identifier of the key which shall be parsed.

Std\_ReturnType E\_OK: Request successful

CRYPTO\_KE\_CERT\_PARSEDPUBLICKEY and

CRYPTO\_KE\_CERT\_SIGNATURE.

detection for the Crypto Driver is enabled, the function

certificate data element and fills at least the key elements

CRYPTO\_KE\_CERT\_SIGNATURE with the corresponding data.

memory. The offset can not be read or written by the CRYIF.

E\_NOT\_OK: Request failed

*Description:* Parses the certificate data stored in the key element CRYPTO\_KE\_CERT\_DATA and fills the key elements CRYPTO\_KE\_CERT\_SIGNEDDATA,

**[SWS\_Crypto\_00168]** ⌈ If the module is not yet initialized and if development error

Crypto\_CertificateParse shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00169]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00170]** ⌈ If no errors are detected by Crypto Driver, the service Crypto\_CertificateParse() parses the certificate which is stored in the

CRYPTO\_KE\_CERT\_SIGNEDDATA, CRYPTO\_KE\_CERT\_PARSEDPUBLICKEY and

Note: These key elements may be virtual and point with an offset to the certificate data, which is stored in the key element CRYPTO\_KE\_CERT\_DATA, in order to save

Crypto\_CertificateParse shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

uninitialized source key element

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of

54 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Crypto\_CertificateVerify shall report CRYPTO\_E\_PARAM\_POINTER to the

**8.3.4.7.2 Crypto\_CertificateVerify**

*Service name:* Crypto\_CertificateVerify

)

None

*Syntax:* Std\_ReturnType Crypto\_CertificateVerify( uint32 cryptoKeyId,

*Reentrancy:* Reentrant, but not for the same cryptoKeyId

detection for the Crypto Driver is enabled, the function

uint32 verifyCryptoKeyId,

Crypto\_VerifyResultType\* verifyPtr

the certificate. verifyCryptoKeyId Holds the identifier of the key contain

Std\_ReturnType E\_OK: Request successful

*Parameters (out):* verifyPtr Holds a pointer to the memory location which will contain the

cryptoKeyId Holds the identifier of the key which shall be used to validate

E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of

result of the certificate verification.

E\_NOT\_OK: Request failed

*Description:* Verifies the certificate stored in the key referenced by cryptoValidateKeyId with the

certificate stored in the key referenced by cryptoKeyId.

**[SWS\_Crypto\_00172]** ⌈ If the module is not yet initialized and if development error

Crypto\_CertificateVerify shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00173]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

Crypto\_CertificateVerify shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

**[SWS\_Crypto\_00174]** ⌈ If the parameter verifyCryptoKeyId is out of range and

Crypto\_CertificateVerify shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00175]** ⌈ If the parameter verifyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

uninitialized source key element

**[SWS\_Crypto\_00171]** ⌈

*Service ID[hex]:* 0x12

*Parameters (in):*

*Parameters (inout):*

*Return value:*

return E\_NOT\_OK.

and return E\_NOT\_OK.

and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

⌋ ()

⌋()

⌋()

⌋()

⌋()

*Sync/Async:* Synchronous

*Available via:* Crypto.h

55 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00176]** ⌈ If the key element

⌋()

⌋()

⌋()

verifyCryptoKeyId.

<span id="page-54-0"></span>referenced by cryptoKeyId.

**8.4 Scheduled functions**

**8.4.1.1 Crypto\_MainFunction**

*Service name:* Crypto\_MainFunction

)

*Available via:* SchM\_Crypto.h

**8.5 Expected Interfaces**

*Syntax:* void Crypto\_MainFunction( void

**[SWS\_Crypto\_91012]** ⌈

*Service ID[hex]:* 0x0c

<span id="page-54-1"></span>⌋ ()

CRYPTO\_KE\_CERTIFICATE\_CURRENT\_TIME is used during verification and the format of this timestamp does not match with the format of the timestamp of the

**[SWS\_Crypto\_00177]** ⌈ If no errors are detected by Crypto Driver, the service

CRYPTO\_KE\_CERT\_PARSEDPUBLICKEY of the key referenced by cryptoKeyId to

CRYPTO\_KE\_CERT\_SIGNEDDATA and the signature contained in the key element

**[SWS\_Crypto\_00178]** ⌈ If certificate identified by verifyCryptoKeyId is verified successfully, the key identified by validateCryptoKeyId shall be set to valid.

The Crypto\_MainFunction() is necessary for asynchronous job processing. For

*Description:* If asynchronous job processing is configured and there are job queues, the function is called cyclically to process queued jobs.

synchronous job processing providing the main function is optional.

In this section, all interfaces required from other modules are listed.

Note: The Function may also do further certificate validation by checking if the current time is in the validity period of the certificate and if the issuer of the key referenced by validateCryptoKeyId is the same as the subject in the key

CRYPTO\_KE\_CERT\_SIGNATURE shall be available in the key referenced by

certificate, the function Crypto\_CertificateVerify shall report

CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

do a signature verification. The data contained in the key element

Crypto\_CertificateVerify() uses the key element

56 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-55-0"></span>**8.5.1 Interfaces to Standard Software Modules**

development error notification.

**8.5.2 Mandatory Interfaces**

<span id="page-55-2"></span>**8.5.3 Optional Interfaces**

<span id="page-55-1"></span>⌋()

**[SWS\_Crypto\_00126]** ⌈ The Crypto Driver shall use an AUTOSAR DET module for

*API function Header File Description*

57 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

<span id="page-56-0"></span>**9 Sequence diagrams**

n/a

58 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

Crypto: EcucModuleDef

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElements: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-57-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Crypto\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name Crypto*

*Post-Build Variant Support* false

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-11-0) and Chapter [8.](#page-26-0)

*Module Description* Configuration of the Crypto (CryptoDriver) module

CryptoDriverObjects 1 Container for CRYPTO Objects

CryptoKeyElements 0..1 Container for Crypto key elements CryptoKeyTypes 0..1 Container for CRYPTO key types CryptoKeys 0..1 Container for CRYPTO keys CryptoPrimitives 0..\* Container for CRYPTO primitives

> CryptoDriverObjects: EcucParamConfContainerDef

+container +container +container

CryptoKeyTypes: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

CryptoGeneral 1 Container for common configuration options

Crypto.

<span id="page-57-2"></span>start from zero.

**10.1.1 Crypto**

*Included Containers* 

lowerMultiplicity = 0 upperMultiplicity = \*

CryptoGeneral: EcucParamConfContainerDef

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-57-1"></span>Chapter 10.2 specifies additionally published information of the module Crypto.

The following chapters summarize all configuration parameters. The detailed

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

59 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Specifies the period of main function Crypto\_MainFunction in seconds.

<span id="page-58-0"></span>**10.1.2 CryptoGeneral**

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

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CryptoGeneral

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Multiplicity Configuration* 

*Class* 

*Range* ]0 .. INF[

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

60 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

**[SWS\_Crypto\_00212] Draft** ⌈ The Crypto Driver module shall reject configurations

**[SWS\_Crypto\_CONSTR\_00001] Draft** ⌈ The Crypto Driver module will operate as an independent instance in each of the partitions, means the called API will only

with partition mappings which are not supported by the implementation.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable availability of the API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maps the Crypto driver to zero or multiple ECUC partitions to make the

independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

modules API available in this partition. The module will operate as an

*Value Configuration Class Pre-compile time* X All Variants

True: API Crypto\_GetVersionInfo() is available

*Pre-compile time* X All Variants

False: API Cryptosm\_GetVersionInfo() is not available.

Crypto\_GetVersionInfo().

*Scope / Dependency* scope: local

*Multiplicity* 1

*Class* 

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CryptoGeneral

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

target the partition it is called in.

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

⌋()

⌋()

*SWS Item* **ECUC\_Crypto\_00007 :**  *Name* CryptoVersionInfoApi *Parent Container* CryptoGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Crypto\_00042 :**  *Name* CryptoEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

61 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoDevErrorDetect: EcucBooleanParamDef defaultValue = false

CryptoVersionInfoApi: EcucBooleanParamDef defaultValue = false

CryptoMainFunctionPeriod: EcucFloatParamDef

CryptoInstanceId: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

CryptoEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CryptoDriverObject 0..\* Configuration of a CryptoDriverObject

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

CryptoGeneral: EcucParamConfContainerDef

<span id="page-60-0"></span>**10.1.3 CryptoDriverObjects**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00003 :**  *Container Name* CryptoDriverObjects

*Description* Container for CRYPTO Objects

*Container Name Multiplicity Scope / Dependency* 

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

62 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description* Identifier of the Crypto Driver Object. The Crypto Driver Object offers

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

different crypto primitives.

CryptoDriverObjectId: EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

CryptoPrimitiveRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoQueueSize: EcucIntegerParamDef min = 0

max = 4294967295

CryptoDriverObjectEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0

+destination

+reference

+parameter

+reference

+parameter

CryptoDriverObjects: EcucParamConfContainerDef

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-61-0"></span>**10.1.4 CryptoDriverObject**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_Crypto\_00008 :**  *Container Name* CryptoDriverObject

*SWS Item* **ECUC\_Crypto\_00009 :**  *Name* CryptoDriverObjectId *Parent Container* CryptoDriverObject

*Range* 0 .. 4294967295

*Description* Configuration of a CryptoDriverObject

+subContainer

63 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* Size of the queue in the Crypto Driver. Defines the maximum number of

*Pre-compile time* X All Variants

*Description* Maps a crypto driver object to zero or multiple ECUC partitions. The ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

jobs in the Crypto Driver Object queue. If it is set to 0, queueing is disabled

partition referenced is a subset of the ECUC partitions where the Crypto

The CryptoPrimitive is a pre-configured container of the crypto service that

Note: CryptoDriverObjects such as a HSM shall be mapped to one

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

in the Crypto Driver Object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

driver is mapped to.

partition only. **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 1..\*

*SWS Item* **ECUC\_Crypto\_00018 :**  *Name* CryptoPrimitiveRef *Parent Container* CryptoDriverObject

*Description* Refers to primitive in the CRYPTO.

shall be used.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00019 :**  *Name* CryptoQueueSize *Parent Container* CryptoDriverObject

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Crypto\_00043 :** 

*Type* Reference to [ EcucPartition ]

*Parent Container* CryptoDriverObject

*Name* CryptoDriverObjectEcucPartitionRef

*Class* 

*Class* 

64 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Type* Reference to [ CryptoPrimitive ]

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**[SWS\_Crypto\_CONSTR\_00002] Draft** ⌈ The ECUC partitions referenced by CryptoDriverObjectEcucPartitionRef shall be a subset of the ECUC partitions

**[SWS\_Crypto\_CONSTR\_00003] Draft** ⌈ If the CryptoDriverObjectEcucPartitionRef shall be configured for an HSM it shall be mapped to 0 or 1 ECUC partitions only.

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

⌋()

⌋()

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

referenced by CryptoEcucPartitionRef.

*SWS Item* **ECUC\_Crypto\_00004 :** 

*Description* Container for CRYPTO keys

*Container Name Multiplicity Scope / Dependency*  CryptoKey 1..\* Configuration of a CryptoKey

*Container Name* CryptoKeys

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-63-0"></span>**10.1.5 CryptoKeys**

*Configuration Parameters* 

*Included Containers* 

min = 0

+destination

+parameter

+reference

CryptoKeyId: EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

CryptoKeyTypeRef: EcucReferenceDef

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

65 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

+subContainer

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-64-0"></span>**10.1.6 CryptoKey**

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00011 :** 

*SWS Item* **ECUC\_Crypto\_00012 :** 

*Description* Identifier of the CRYPTO Key

*Description* Configuration of a CryptoKey

*Container Name* CryptoKey

*Name* CryptoKeyId *Parent Container* CryptoKey

*Range* 0 .. 4294967295

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CryptoKey

*SWS Item* **ECUC\_Crypto\_00020 :**  *Name* CryptoKeyTypeRef

*Post-Build Variant* 

*Class* 

CryptoKeyType provides the information which key elements are contained

66 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Description* Refers to a pointer in the CRYPTOto a CryptoKeyType. The

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

in a CryptoKey.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ CryptoKeyType ]

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-65-0"></span>**10.1.7 CryptoKeyElements**

*Configuration Parameters* 

*Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00005 :**  *Container Name* CryptoKeyElements

*Description* Container for Crypto key elements

*Container Name Multiplicity Scope / Dependency* 

CryptoKeyElement 1..\* Configuration of a CryptoKeyElement

*Post-Build Variant* 

*Class* 

> CRYPTO\_RA\_DENIED: EcucEnumerationLiteralDef

CRYPTO\_RA\_INTERNAL\_COPY: EcucEnumerationLiteralDef

CRYPTO\_RA\_ALLOWED: EcucEnumerationLiteralDef

CRYPTO\_RA\_ENCRYPTED: EcucEnumerationLiteralDef

CRYPTO\_WA\_DENIED: EcucEnumerationLiteralDef

CRYPTO\_WA\_INTERNAL\_COPY: EcucEnumerationLiteralDef

CRYPTO\_WA\_ALLOWED: EcucEnumerationLiteralDef

CRYPTO\_WA\_ENCRYPTED: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_OCTET: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_CVC: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY: EcucEnumerationLiteralDef

EcucBooleanParamDef defaultValue = false

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CryptoKeyElementSize: EcucIntegerParamDef

+literal

+literal

+literal

+literal

min = 1 max = 4294967295

+parameter

defaultValue = false CryptoKeyElementPersist:

+parameter

67 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoKeyElements: EcucParamConfContainerDef

CryptoKeyElementId: EcucIntegerParamDef

CryptoKeyElementInitValue: EcucStringParamDef defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElementAllowPartialAccess: EcucBooleanParamDef

CryptoKeyElementVirtualTargetRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CryptoKeyElementWriteAccess: EcucEnumerationParamDef

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_CERT\_X509\_V3: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8: EcucEnumerationLiteralDef

CryptoKeyElementReadAccess: EcucEnumerationParamDef

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CryptoKeyElementFormat: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

+destination

+parameter

+reference

+parameter

+parameter

68 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-67-0"></span>**10.1.8 CryptoKeyElement**

*Configuration Parameters* 

*Multiplicity* 1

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

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00041 :**  *Name* CryptoKeyElementFormat

*Type* EcucEnumerationParamDef

key data from the driver.

*SWS Item* **ECUC\_Crypto\_00021 :**  *Name* CryptoKeyElementId *Parent Container* CryptoKeyElement

*Description* Identifier of the CRYPTO key element

*Container* CryptoKeyElement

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

69 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_RA\_DENIED = key element cannot be read from outside the Crypto

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Value which will be used to fill the key element during startup

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable or disable persisting of the key element in non-volatile storage. True: enable persisting of the key element. False: disable persisting of the key element.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Define the reading access rights of the key element.

*Value Configuration Class Pre-compile time* X All Variants

(i) for all non-persistent key elements, and

*Pre-compile time* X All Variants

(ii) for those persistent key elements that have never been written.

*Value Configuration Class Pre-compile time* X All Variants

*Range* 0 .. 4294967295

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Multiplicity Configuration* 

*SWS Item* **ECUC\_Crypto\_00023 :**  *Name* CryptoKeyElementInitValue

*Parent Container* CryptoKeyElement

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CryptoKeyElement

*SWS Item* **ECUC\_Crypto\_00024 :** 

Driver

*Name* CryptoKeyElementReadAccess

*SWS Item* **ECUC\_Crypto\_00026 :**  *Name* CryptoKeyElementPersist *Parent Container* CryptoKeyElement

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Class* 

*Class* 

CRYPTO\_RA INTERNAL\_COPY = key element can be copied to another key

CRYPTO\_RA\_ENCRYPTED = key element can be read encrypted. E.g. SHE Ram-

CRYPTO\_RA\_ALLOWED = key element can be read as plaintext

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

*Scope / Dependency* 

70 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_WA\_DENIED 0x01 CRYPTO\_WA\_ENCRYPTED 0x04 CRYPTO\_WA\_INTERNAL\_COPY 0x02

71 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Refers to a key element which will contain the actual data. If the Reference

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

is configured, the key element will be a virtual key element.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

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

<span id="page-70-0"></span>**10.1.9 CryptoKeyTypes**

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

> CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

72 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CryptoKeyTypes: EcucParamConfContainerDef

CryptoKeyElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference +destination

*Description* Refers to a pointer in the CRYPTOCrypto Key Element, which holds the

*Pre-compile time* X All Variants

data of the crypto key element.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-71-0"></span>**10.1.10 CryptoKeyType**

*Configuration Parameters* 

*Multiplicity* 1..\*

*Scope / Dependency* scope: local

<span id="page-71-1"></span>**10.1.11 CryptoPrimitives**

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

*SWS Item* **ECUC\_Crypto\_00030 :** 

*SWS Item* **ECUC\_Crypto\_00031 :**  *Name* CryptoKeyElementRef *Parent Container* CryptoKeyType

*Description* Configuration of a CryptoKeyType

*Type* Reference to [ CryptoKeyElement ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CryptoKeyType

EcucEnumerationLiteralDef

SIGNATURE\_GENERATE: EcucEnumerationLiteralDef

DECRYPT: EcucEnumerationLiteralDef

AEAD\_DECRYPT:

RANDOM: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef HASH:

+literal

+literal

+literal

73 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_AES 0x14

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Determines the algorithm family used for the crypto service

*Range* CRYPTO\_ALGOFAM\_3DES 0x13

CryptoPrimitives: EcucParamConfContainerDef

MAC\_VERIFY:

SIGNATURE\_VERIFY: EcucEnumerationLiteralDef

ENCRYPT: EcucEnumerationLiteralDef

AEAD\_ENCRYPT: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

EcucEnumerationLiteralDef MAC\_GENERATE:

+literal

+literal

CryptoPrimitiveService: EcucEnumerationParamDef

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Crypto\_00033 :** 

*Description* Configuration of a CryptoPrimitive

*Container Name* CryptoPrimitive

*SWS Item* **ECUC\_Crypto\_00035 :** 

*Name* CryptoPrimitiveAlgorithmFamily

*Type* EcucEnumerationParamDef

<span id="page-72-0"></span>**10.1.12 CryptoPrimitive**

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Parent Container* CryptoPrimitive

*Class* 

lowerMultiplicity = 1 upperMultiplicity = 1

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

74 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_20ROUNDS 0x0E

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service

*Range* CRYPTO\_ALGOMODE\_12ROUNDS 0x0D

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

CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_BRAINPOOL 0x18 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_DH 0x26 CRYPTO\_ALGOFAM\_DRBG 0x20 CRYPTO\_ALGOFAM\_ECCANSI 0x1e CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECCSEC 0x1f CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_FIPS186 0x21 CRYPTO\_ALGOFAM\_KDFX963 0x25 CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS 0x23 CRYPTO\_ALGOFAM\_PADDING\_PKCS7 0x22 CRYPTO\_ALGOFAM\_PBKDF2 0x24 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_RSA 0x16 CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C

75 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOMODE\_8ROUNDS 0x0C CRYPTO\_ALGOMODE\_CBC 0x02 CRYPTO\_ALGOMODE\_CFB 0x03 CRYPTO\_ALGOMODE\_CMAC 0x10 CRYPTO\_ALGOMODE\_CTR 0x05 CRYPTO\_ALGOMODE\_CTRDRBG 0x12 CRYPTO\_ALGOMODE\_CUSTOM 0xFF CRYPTO\_ALGOMODE\_ECB 0x01 CRYPTO\_ALGOMODE\_GCM 0x06 CRYPTO\_ALGOMODE\_GMAC 0x11 CRYPTO\_ALGOMODE\_HMAC 0x0F CRYPTO\_ALGOMODE\_NOT\_SET 0x00 CRYPTO\_ALGOMODE\_OFB 0x04 CRYPTO\_ALGOMODE\_PXXXR 0x09 CRYPTO\_ALGOMODE\_RSAES\_OAEP 0x08 CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5 0x09 CRYPTO\_ALGOMODE\_RSASSA\_PKCS1\_v1\_5 0x0B CRYPTO\_ALGOMODE\_RSASSA\_PSS 0x0A CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 0x13 CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 0x14 CRYPTO\_ALGOMODE\_XTS 0x07

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm secondary family used for the crypto service

CRYPTO\_ALGOFAM\_AES 0x14 CRYPTO\_ALGOFAM\_BLAKE\_1\_256 0x0F CRYPTO\_ALGOFAM\_BLAKE\_1\_512 0x10 CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 0x11 CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 0x12 CRYPTO\_ALGOFAM\_BRAINPOOL 0x18 CRYPTO\_ALGOFAM\_CHACHA 0x15 CRYPTO\_ALGOFAM\_CUSTOM 0xFF CRYPTO\_ALGOFAM\_DRBG 0x20 CRYPTO\_ALGOFAM\_ECCANSI 0x1e CRYPTO\_ALGOFAM\_ECCNIST 0x19 CRYPTO\_ALGOFAM\_ECCSEC 0x1f CRYPTO\_ALGOFAM\_ECIES 0x1D CRYPTO\_ALGOFAM\_ED25519 0x17 CRYPTO\_ALGOFAM\_FIPS186 0x21 CRYPTO\_ALGOFAM\_NOT\_SET 0x00 CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS 0x23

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

76 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CRYPTO\_ALGOFAM\_PADDING\_PKCS7 0x22 CRYPTO\_ALGOFAM\_RIPEMD160 0x0E CRYPTO\_ALGOFAM\_RNG 0x1B CRYPTO\_ALGOFAM\_RSA 0x16 CRYPTO\_ALGOFAM\_SHA1 0x01 CRYPTO\_ALGOFAM\_SHA2\_224 0x02 CRYPTO\_ALGOFAM\_SHA2\_256 0x03 CRYPTO\_ALGOFAM\_SHA2\_384 0x04 CRYPTO\_ALGOFAM\_SHA2\_512 0x05 CRYPTO\_ALGOFAM\_SHA2\_512\_224 0x06 CRYPTO\_ALGOFAM\_SHA2\_512\_256 0x07 CRYPTO\_ALGOFAM\_SHA3\_224 0x08 CRYPTO\_ALGOFAM\_SHA3\_256 0x09 CRYPTO\_ALGOFAM\_SHA3\_384 0x0A CRYPTO\_ALGOFAM\_SHA3\_512 0x0B CRYPTO\_ALGOFAM\_SHAKE128 0x0C CRYPTO\_ALGOFAM\_SHAKE256 0x0D CRYPTO\_ALGOFAM\_SIPHASH 0x1C

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the crypto service used for defining the capabilities

AEAD\_ENCRYPT 0x7 DECRYPT 0x6 ENCRYPT 0x5 HASH 0x9 MAC\_GENERATE 0x2 MAC\_VERIFY 0x1 RANDOM 0xA SIGNATURE\_GENERATE 0x4 SIGNATURE\_VERIFY 0x3

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* AEAD\_DECRYPT 0x8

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

77 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

> CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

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

+literal

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef

78 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECIES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PBKDF2: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef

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

+literal

+literal

+literal

+literal

+literal

+literal

+literal

79 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

> CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

80 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECIES: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

+literal +literal

+literal +literal

lowerMultiplicity = 1 upperMultiplicity = 1

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_PXXXR: EcucEnumerationLiteralDef

81 of 81 Document ID 807: AUTOSAR\_SWS\_CryptoDriver - AUTOSAR confidential -

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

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

CRYPTO\_ALGOMODE\_SIPHASH\_2\_4: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_SIPHASH\_4\_8: EcucEnumerationLiteralDef

<span id="page-80-0"></span>**10.2Published Information**