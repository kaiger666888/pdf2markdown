Clarification of Sync/Async for APIs Clarification of key format description

 Clarification about key state after Crypto\_KeyElementSet() API.

Minor corrections and editorial

Support to save and restore

the overall key status.

Add function to get and invalidate

 Harmonize and extend crypto config Consistent custom configuration for CryptoAlgorithmFamily and -Mode.

Key element handling in NVM.

Minor corrections and editorial

Cleanup of return code and DET

Clarifcation on Read/Write access

Remove certificate support functions

Default RNG configuration for

 Remove virtual key references Changed Document Status from

CryptoDriver Objects

for key element.

Final to published

 Input and Output be optional for AEAD encrypt and decrypt in update mode

for SHE-Keys

changes.

workspace.

changes

error

1 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**Document Title** Specification of Crypto Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 807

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

2 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

3 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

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

6 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-5-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Crypto Driver.

shall provide an interface to the applications.

This specification specifies the functionality, API and the configuration of the

device, that is only abstracting the features supported by the hardware.

The Crypto Drivers allow defining of different Crypto Driver Objects (i.e. AES accelerator, SW component, etc), which shall be used for concurrent requests in different buffers. For each hardware object a priority-dependent job processing shall

be supported. A crypto software solution (i.e. software-based CDD) can define interfaces identical to the Crypto Drivers for interacting with the upper layers, which

The Crypto Drivers are located in the Microcontroller Abstraction Layer, which is below the Crypto Hardware Abstraction Layer (Crypto Interface [\[4\]\)](#page-8-3) and the upper service layer (Crypto Service Manager [\[5\]\)](#page-8-4). The Crypto Driver is a driver for a specific

7 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Operation An operation of a crypto primitive declares what part of the crypto

'algorithmmode' (e.g. ECB, CBC, ...).

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto

There is only one workspace for each Crypto Driver Object (i.e. only one crypto primitive can be performed at the same time)

is the usage of a default Random Number Generator (see

In the Crypto Driver, the key references a specific key type.

It can also be used to configure the behaviour of the key

realized in a Crypto Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithmfamily' (e.g. AES, MD5, RSA, ...), and a

primitive shall be performed. There are three different operation

START Operation mode indicates a new request of a crypto

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Job A 'Job' is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a reference channel. Crypto Primitive 'Primitive' is an instance of a configured cryptographic algorithm

The key types are typically pre-configured by the vendor of the

The only exception of independency between Crypto Driver Object

Driver are independent of each other.

[SWS\_Crypto\_00225]). Key A Key can be referenced by a job in the Csm.

management functions.

Crypto Driver.

modes:

Key Type A key type consists of references to key elements.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-6-1"></span>SW Software

**2.1 Glossary of Terms**

*Terms: Description:*

Crypto Driver

Object

DET Default Error Tracer

HSM Hardware Security Module

SHE Security Hardware Extension

*Abbreviation / Acronym:*

primitive, and it shall cancel all previous requests of the

are fed completely and the crypto primitive can finalize

same job and primitive.

Priority The priority of a job defines the importance of it. The higher the

Service A 'Service' shall be understood as defined in the TR\_Glossary

the provider of the capability and the potential clients.

expects input data.

the calculations.

argument.

configuration.

UPDATE Operation mode indicates, that the crypto primitive

FINISH Operation mode indicates, that after this part all data

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

document: A service is a type of operation that has a published specification of interface and behavior, involving a contract between

8 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

9 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

[9] Specification of the 3GPP Confidentiality and Integrity Algorithms 128-EEA3 &

[11] ISO/IEC 14888-3:2018 IT Security techniques — Digital signatures with

Document 1: 128-EEA3 and 128-EIA3 Specification, Version 1.7, 30th Dec 2011

<span id="page-8-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-3"></span>[4] AUTOSAR Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface.pdf

[6] AUTOSAR Requirements on Crypto Modules

AUTOSAR\_SRS\_CryptoStack.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

[12] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR\_TR\_Glossary

[8] Glossary

128-EIA3:

<span id="page-8-4"></span>[5] AUTOSAR Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

<span id="page-8-6"></span>[7] AUTOSAR Specification of Secure Hardware Extension AUTOSAR\_TR\_SecureHardwareExtension.pdf

Document 2: ZUC Specification, Version 1.6, 28th June 2011

[10] ISO/IEC 10118-3:2018 Part 3: Dedicated hash-functions (SM3)

appendix — Part 3: Discrete logarithm based mechanisms (SM2)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-5"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-8-5) shall be considered as additional and

<span id="page-9-0"></span>**3.3 Related specification**

[\[3\]](#page-8-5) which is also valid for Crypto Driver

required specification for Crypto Driver.

11 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

The Crypto Driver can be used for all domain applications when security features are

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>n.a.

to be used.

12 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-11-0"></span>**5 Dependencies to other modules**

⌋

⌋

Note:

<span id="page-11-1"></span>the CRYIF.

⌋()

<span id="page-11-2"></span>**5.1 File structure**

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

according to the cryptographic interface specification [\[4\].](#page-8-3)

used, the Crypto Driver shall use services of other MCAL drivers (e.g. SPI).

13 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00407 Each BSW module

SRS\_BSW\_00414 Init functions shall have

SRS\_CryptoStack\_00008 The Crypto Stack shall

SRS\_CryptoStack\_00061 The Crypto Stack shall

SRS\_CryptoStack\_00086 The CSM module shall

SRS\_CryptoStack\_00098 The Crypto Driver shall

SRS\_CryptoStack\_00117 Keys shall not be used

SRS\_CryptoStack\_00118 Key material shall be

SRS\_CryptoStack\_00095 The Crypto Driver

be void

a pointer to a

allow static

jobs

**Requirement Description Satisfied by**

SWS\_Crypto\_91000

SWS\_Crypto\_91000

SWS\_Crypto\_91001

SWS\_Crypto\_00254

SWS\_Crypto\_00251

SWS\_Crypto\_00040

SWS\_Crypto\_91018

SWS\_Crypto\_00013

SWS\_Crypto\_91000, SWS\_Crypto\_91016

SWS\_Crypto\_00184, SWS\_Crypto\_00185, SWS\_Crypto\_00186, SWS\_Crypto\_00187, SWS\_Crypto\_00188, SWS\_Crypto\_00189, SWS\_Crypto\_00190, SWS\_Crypto\_00191, SWS\_Crypto\_00192, SWS\_Crypto\_00193, SWS\_Crypto\_00243, SWS\_Crypto\_00244, SWS\_Crypto\_00245, SWS\_Crypto\_00246, SWS\_Crypto\_00247, SWS\_Crypto\_00251,

SWS\_Crypto\_00242, SWS\_Crypto\_00248, SWS\_Crypto\_00249, SWS\_Crypto\_00250,

SWS\_Crypto\_00248, SWS\_Crypto\_00249, SWS\_Crypto\_00250, SWS\_Crypto\_00251, SWS\_Crypto\_91023, SWS\_Crypto\_91024

SWS\_Crypto\_00243, SWS\_Crypto\_00246, SWS\_Crypto\_91023, SWS\_Crypto\_91024,

Module shall be able to initialize variables and hardware in a separate initialization function

functions implemented by AUTOSAR Basic Software Modules shall

shall provide a function to read out the version information of a dedicated module implementation

configuration structure as single parameter

configuration of keys used for cryptographic

support detection of

distinguish between

module shall strictly separate error and status information

provide access to all cryptographic

algorithms supported by the hardware

if they are empty or

securely stored either

corrupted

invalid keys

error types

in NVM or CSM SWS\_Crypto\_91025, SWS\_Crypto\_91026

SWS\_Crypto\_91026

SWS\_Crypto\_00243

SWS\_Crypto\_00215

SRS\_CryptoStack\_00119 Provide a proof that the

SRS\_CryptoStack\_00120 Cleanup all key

SWS\_BSW\_00050 Check parameters

key has been

operation

functions

programmed correctly

material on shutdown

passed to Initialization

14 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

15 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

The vendor of the Crypto Driver has to provide a pre-configuration for the Crypto Driver which represents the capabilities of the Crypto Driver. The pre-configuration

shall be delivered with the BSWMD-file of the Crypto Driver.

**Figure 7-1: AUTOSAR Layered View with Crypto Driver Module**

The Crypto Driver module is located in the micro controller abstraction layer and is

implements a generic interface for synchronous and asynchronous cryptographic primitives. It also supports key storage, key configuration, and key management for

To provide cryptographic functionalities an ECU needs to integrate one unique Crypto Service Manager module and one Crypto Interface. However, the Crypto Interface can access several Crypto Drivers, each of them is configured according to

A Crypto Driver Object represents an instance of independent crypto hardware "device" (e.g. AES accelerator). There could be a channel for fast AES and CMAC calculations on an HSM for jobs with high priority, which ends on a native AES calculation service in the Crypto Driver. But it is also possible, that a Crypto Driver Object is a piece of software, e.g. for RSA calculations where jobs are able to encrypt, decrypt, sign or verify data. The Crypto Driver Object is the endpoint of a

below the Crypto Interface module and Crypto Service Manager module. It

<span id="page-14-0"></span>**7 Functional specification**

cryptographic services.

crypto channel.

<span id="page-14-1"></span>**7.1 Pre-Configuration**

the underlying Crypto Driver Object.

16 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*CryptoPrimitiveAlgorithmModeCustomRef* as long as all permutations of the

<span id="page-15-0"></span>**7.1.1 CryptoPrimitive configuration**

required by setting secondary family values.

configuration level and at least checked at runtime.

*CryptoPrimitiveAlgorithmFamilyCustom* and

*CryptoPrimitiveAlgorithmModeCustom.*

[**SWS\_Crypto\_00240**] ⌈ The

crypto service primitive.

⌋()

⌋()

from 128..254.

The Crypto Driver contains one or more crypto driver objects that each supports one or more crypto primitive service. Algorithm family and mode provides details on how

"Encrypt" supports the Family "AES" and the mode "CBC". Further refinements are

support the modes CBC or ECB for an AES algorithm. This is sometimes referred as

CryptoPrimitive may configure several family and mode values if it is applicable for a

to operate crypto primitive services. For example, the crypto primitive service

The CryptoPrimitive configuration of a crypto driver object defines the possible options for a crypto primitive service. From the example above, the driver can

the "capabilities" of the driver for a specific crypto primitive service. Thus, a

The job configuration of the CSM contains a reference to a CsmPrimitive. The corresponding Config section of this CsmPrimitive also defines the families and mode, but with multiplicity of 1, to identify uniquely what combination of family and mode shall be used for a job. At least, the associated crypto driver object must contain a CryptoPrimitive that supports the configuration. This shall be ensured on

To support new features for a crypto service which aren't yet modelled in the specification (in the various enumerations of family and mode), custom specific

CryptoPrimitive references to these custom values to indicate what combination of

The CSM job configuration need to reference to these custom configuration items.

[**SWS\_Crypto\_00239**] ⌈ A crypto driver that supports algorithm families and algorithm

[**ECUC\_Crypto\_00036**] and/or [**ECUC\_Crypto\_00037**] shall define custom specific

*CryptoPrimitiveAlgorithmModeCustom/CryptoPrimitiveAlgorithmMod*

*CryptoPrimitiveAlgorithmFamilyCustomId* shall use the reserved range

*CryptoPrimitiveAlgorithmFamily, CryptoPrimitiveAlgorithmMode,* 

algorithm families and modes can be configured in the crypto driver. The

crypto primitive service, (custom-)family and (custom-)mode are possible.

modes beyond the pre-defined ones available in [**ECUC\_Crypto\_00035**],

value algorithm families and algorithm modes through the containers

*eCustomId* and *CryptoPrimitiveAlgorithmFamilyCustom/* 

[**SWS\_Crypto\_00241**] ⌈ A *CryptoPrimitive* shall define one *CryptoPrimitiveService* and can define one or more items for

*CryptoPrimitiveAlgorithmSecondaryFamily, CryptoPrimitiveAlgorithmFamilyCustomRef* and

17 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

- if the element can be read/written with data smaller than the maximum size

- the init value after startup if the element is not already initialized

multiple items can be supported. Otherwise, further *CryptoPrimitive(s)* for this

A crypto primitive service ENCRYPT may support AES and 3DES with mode ECB and CBC in all permutations (AES-CBC, AES-ECB, 3DES-CBC and 3DES-ECB). But a crypto primitive service ENCRYPT, with support of family items for AES and RSA and mode CBC are not valid, because RSA-CBC is not reasonably supported. In this

The capabilities of a Crypto Driver can be divided in the two main topics: key storage

and supported algorithms. The supported algorithms can be pre-configured by creating a new CryptoPrimitive container (e.g. MacGenerate). In this container the vendor can now specify that the Crypto Driver is for example only capable of doing a

The primitive MacGenerate can then be referenced by the Crypto Driver Object to show, that it is capable of doing a CMAC. If no other primitives a pre-configured, the

If all primitives are independent from each other, a vendor would pre-configure one Crypto Driver Object for each primitive. Otherwise, there would be one Crypto Driver

The keys, which are provided by the Crypto Driver can also be pre-configured. A CryptoKey container references a specific CryptoKeyType. The CryptoKeyType provides the information which key elements are contained in a CryptoKey

CryptoPrimitiveAlgorithmFamily = CRYPTO\_ALGOFAM\_AES CryptoPrimitiveAlgorithmMode = CRYPTO\_ALGOMODE\_CMAC

Crypto Driver Object is not able to perform e.g. an AES encryption.

The vendor also pre-configures the key elements to define:

CryptoPrimitiveService must be defined.

<span id="page-16-0"></span>**7.1.2 Cryptographic capabilities**

CRYPTO\_ALGOMODE\_NOT\_SET

**7.1.3 Available Keys**

referencing this CryptoKeyType.

- read/write access

case, a new CryptoPrimitive for RSA shall be defined.

CMAC. In this case, an example configuration would be:

CryptoPrimitiveAlgorithmSecondaryFamily =

CryptoPrimitiveService = MacGenerate

<span id="page-16-1"></span>Object, which would reference all primitives.

- the maximum size of the element

⌋()

Example:

18 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Note that CryptoKeyElement\_KeyExchange\_SharedValue has the id set to 1. When

The init value is the value, which is stored into the key element at the initialization of the crypto driver when the key element is empty. It is e.g. used for the key element with the id CRYPTO\_KE\_<Service>\_ALGORITHM. This way, the key management functions can be configured. To provide e.g. different key exchange algorithms in one Crypto Driver, the vendor can pre-configure the following containers and set the init values of the CRYPTO\_KE\_<Service>\_ALGORITHM key element to a vendor

specific value:

- ID = 11

- ID = 11

- Init value = 0x00 - Size = 1

- Init value = 0x01 - Size = 1

- Read Access = RA\_NONE - Write Access = WA\_NONE

- Read Access = RA\_NONE - Write Access = WA\_NONE

CryptoKeyType\_KeyExchange\_Ed25519

CryptoKeyType\_KeyExchange\_Cipher\_combined

o ID = 1 - CryptoKeyElement\_Cipher\_IV

CryptoKeyType\_KeyExchange\_RSA

CryptoKeyElement\_KeyExchange\_Algorithm\_RSA

CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519

- CryptoKeyElement\_KeyExchange\_Algorithm\_RSA - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

- CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519 - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

- CryptoKeyElement\_KeyExchange\_Algorithm\_Ed25519 - CryptoKeyElement\_KeyExchange\_PartnerPubKey - CryptoKeyElement\_KeyExchange\_OwnPubKey - CryptoKeyElement\_KeyExchange\_Base - CryptoKeyElement\_KeyExchange\_PrivKey - CryptoKeyElement\_KeyExchange\_SharedValue

calling the encrypt service with a key of CryptoKeyType

When a key exchange should be performed with a CryptoKey of type

Ed25519 shall be used as underlying cryptographic primitive.

CryptoKeyType\_KeyExchange\_Ed25519, the Crypto Driver knows with the value stored in the key element CRYPTO\_KE\_KEYEXCHANGE\_ALGORITHM that

If a key should be used in more than one primitive e.g. KeyExchange and AES-Encrypt-CBC, the CryptoKeyType could be extended by needed elements:

19 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CryptoKeyType\_KeyExchange\_Cipher\_combined, the shared value of the key

**[SWS\_Crypto\_00012]** ⌈ In case several Crypto Driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be distinguished such that no two definitions with the same name

The name shall be formatted according to **SWS\_BSW\_00102:** Crypto\_<vi>\_<ai>,

**[SWS\_Crypto\_00013]** ⌈ The Crypto Driver may support all crypto primitives that are

A job, declared in CSM specification [\[5\],](#page-8-4) is an instance of a configured cryptographic

**[SWS\_Crypto\_00014]** ⌈ A Crypto Driver Object shall only support processing one job

**[SWS\_Crypto\_00117]** ⌈ A Crypto Driver with n Crypto Driver Objects shall be able to

Hint: Jobs, that are in the job queue (described in chapter [7.2.3.1\)](#page-22-1), do not count as in

**[SWS\_Crypto\_00224]** ⌈ If a Crypto Driver requires Random Number Generator services for internal use (e.g. Crypto\_KeyExchangeCalcPubVal), it shall configure the first Crypto Driver Object (object number 0) for this purpose. The configuration is

It is also possible to configure and use other Crypto Driver Objects with its own

**[SWS\_Crypto\_00225]** ⌈ If a Crypto Driver Object has no default Random Number Generator but requires Random Number values, it shall use Crypto Driver Object 0 to

done in ECUC\_Crypto\_00044 and ECUC\_Crypto\_00045.

<span id="page-18-0"></span>exchange is automatically used as encryption key.

supported by the underlying hardware object.

The Crypto Driver can have one or more Crypto Driver Objects.

where <vi> is the vendorId and <ai> is the vendorApiInfix.

**7.2 General Behavior**

⌋(SRS\_CryptoStack\_00098)

process n jobs in parallel.

default Random Number Generator.

request the Random Numbers.

are generated.

⌋()

primitive.

at one time.

processing.

⌋()

⌋()

⌋()

⌋()

20 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

It should be noted, that this can lead to a conflict that must be arbitrated within the crypto driver and its objects. Especially, additional delays for a crypto service operation can be expected due to the generation of random number values.

**[SWS\_Crypto\_00226]** ⌈ A Crypto Driver Object shall only call a default random

"START" indicates a new request of a crypto primitive, and it shall cancel all previous

"job is being processed" means that the corresponding crypto driver object is

is one interface Crypto\_ProcessJob() with a service operation parameter (embedded in job structure parameter). This service operation is a flag field, that indicates the operation modes "START", "UPDATE" or "FINISH". It declares explicitly

If the "UPDATE" flag is set, the crypto primitive expects input data. "FINISH" indicates, that after this function call, all data are fed completely and the crypto

The coherent single call approach could improve the performance due to less

This approach is intended to be used with small data input, which demand fast

operations are performed in the order "START", "UPDATE", "FINISH".

without considering the transitions because of errors.

driver object is not active with it (because, e.g., the operation "FINISH" is

outstanding) this does not mean that this job is being processed.

currently and actively processing this job. When a job is not finished but the crypto

To unite a single call function and a streaming approach for the crypto services, there

These operations can be combined to execute multiple operations at once. Then, the

overhead. Instead of calling the explicit API multiple times, only one call is necessary.

The diagram in SWS\_Crypto\_00018 shows the state machine of a job of this design

number generator of its own Crypto Driver.

**7.2.1 Normal Operation**

**[SWS\_Crypto\_00017]** ⌈

requests of the same job.

which operation will be performed.

primitive can finalize the calculations.

<span id="page-19-0"></span>⌋()

⌋()

Note:

Note:

processing.

21 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Error E\_OK

**Idle**

Error **Finish**

Crypto\_Operationmode\_Finish

[error]

E\_OK

[successful finish]

**Update**

Crypto\_Operationmode\_Update

and the job shall switch to "Active" state and process the new one.

**[SWS\_Crypto\_00019]** ⌈ After initialization the crypto driver is in "idle" state.

**[SWS\_Crypto\_00020]** ⌈ If Crypto\_ProcessJob() is called while in "Idle" or "Active" state and with the operation mode "START", the previous request shall be cancelled. That means, that all previously buffered data for this job shall be reset,

[error]

[error]

Crypto\_Operationmode\_Update

**[SWS\_Crypto\_00018]** 

**stm Domain Objects**

Initial

**Activ e**

⌋()

⌋()

⌋()

Note:

**Start**

EntryPoint

Crypto\_Operationmode\_Start

⌈

22 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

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

**[SWS\_Crypto\_00119]** ⌈ If an internal error occurs while processing an asynchronous

be set to "Idle" and all input data and intermediate results shall be discarded.

job, the corresponding job state shall be set to "Idle" and all input data and

Note: The information whether the job shall be processed synchronously or

intermediate results shall be discarded. Further, the callback notification shall be

processed.

⌋()

⌋()

⌋()

<span id="page-21-0"></span>⌋()

Note:

with E\_NOT\_OK.

Driver shall switch to "Idle" state.

called with an appropriate error code.

**7.2.2 Functional Requirements**

asynchronously is part of the Crypto\_JobType.

23 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**7.2.2.1 Synchronous Job Processing**

priority is higher than those of all asynchronous jobs.

computation may be kicked-off by the main function.

notify CRYIF about the completion of the job by calling the

up jobs into a queue to process them one after the other.

The higher the job priority value, the higher the job's priority.

**7.2.2.2 Asynchronous Job Processing**

<span id="page-22-1"></span>**7.2.3.1 Priority-dependent Job Queue**

size of the crypto driver queue is set to 0.

cryptographic operation.

**7.2.3 Design Notes**

management.

context of this function call.

⌋()

job. ⌋()

⌋()

<span id="page-22-0"></span>⌋()

⌋()

⌋()

⌋()

jobs' priority.

**[SWS\_Crypto\_00026]** ⌈ When the synchronous job processing is used, the

corresponding interface functions shall compute the result synchronously within the

**[SWS\_Crypto\_00199]** ⌈ If the Crypto Driver has a queue and if a synchronous job is issued and the priority is greater than the highest priority available in the queue, the Crypto Driver shall disable processing new jobs from the queue until the next call of the main function has finished that follows after completion of the currently processed

Note: Channels may hold jobs of both asynchronous and synchronous processing type. If so, a synchronous job might not be accepted for processing although its job's

**[SWS\_Crypto\_00027]** ⌈ If the asynchronous job processing is used, the interface functions shall only hand over the necessary information to the primitive. The actual

**[SWS\_Crypto\_00028]** ⌈ For each asynchronous request the Crypto Driver shall

The Crypto Driver provides two services: (1) the crypto services itself and (2) key

**[SWS\_Crypto\_00029]** ⌈ Optionally, every Crypto Driver Object shall be able to line

**[SWS\_Crypto\_00179]** ⌈ The Crypto Driver Object shall disable queueing when the

**[SWS\_Crypto\_00030]** ⌈ The queue shall sort the jobs according to the configured

CRYIF\_CallbackNotification function passing on the job information and the result of

24 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00031]** ⌈ If Crypto\_ProcessJob() is called, when the queue is empty and the Crypto Driver Object is not busy the Job shall switch to the state

**[SWS\_Crypto\_00032]** ⌈ If Crypto\_ProcessJob() is called and the queue is full,

It has to be ensured, that the asynchronous jobs are processed fast enough to avoid

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

A Crypto Driver Object can handle different jobs with synchronous and asynchronous

job processing at the same time. However, synchronous job processing and jobqueuing might not be useful. So, if synchronous job processing is chosen, the job queue will not be used, and a job will only be processed, when the Crypto Driver

**[SWS\_Crypto\_00121]** ⌈ If Crypto\_ProcessJob() is called and the Job is in "ACTIVE" state, the Crypto\_ProcessJob()shall check if the requested job matches the current job in the Crypto Driver Object and if yes, bypass it from

This implicates that only jobs with operation mode "START" shall be queued. If a job with operation mode "START" has been finished, the Crypto Driver Object is waiting for input. The callback function indicates the callee that an "UPDATE" or "FINISH"

**[SWS\_Crypto\_00033]** ⌈ If Crypto\_ProcessJob() is called with asynchronous job processing and the queue is not full, but the Crypto Driver Object is busy and if the job has the operation mode "START", the Crypto Driver Object shall put the job into

**[SWS\_Crypto\_00034]** ⌈ If Crypto\_ProcessJob() is called with synchronous job processing and the queue is not full, but the Crypto Driver Object is busy, the Crypto Driver Object shall not queue the job and return CRYPTO\_E\_BUSY. No job shall be

'active' and execute the crypto primitive.

the function shall return with CRYPTO\_E\_BUSY.

that the synchronous job has to wait for a long time.

⌋()

⌋()

Note:

Note:

asynchronous jobs.

Object is not busy.

call shall be performed.

the queue and return E\_OK.

put in any queue.

queueing.

⌋()

⌋()

⌋()

25 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-24-0"></span>**7.2.4 Key Management**

Example:

⌋ ()

⌋ ()

Info:

the same crypto driver object.

A key consists of one or more key elements.

Examples of key elements are the key material itself, an initialization vector, a seed

Each key element has a defined access right for read or write access. The access

CryptoKeyElement. The integer values of these enumerations are chosen in a way, that the assignment of an access right to a key element also deduces further right accesses. The lower the value, the higher the access right. This allows an easy

If a key element has access rights of CRYPTO\_RA\_INTERNAL\_COPY=2, the right

CRYPTO\_RA\_ALLOWED=0, because both rights of the assigned enumeration values are lower and therefore are lower in the ranking of the access rights.

**[SWS\_Crypto\_00219]** ⌈ Access rights shall be taken into account when direct access to key elements are required. This applies for read and write access.

Keys or key elements can be copied using the key copy interface functions. This allows, for example, to store keys in one driver channel that provides secure key storage and to distribute them to other driver implementations that have no such capabilities. However, it is important that access rights to key elements are guarded

**[SWS\_Crypto\_00220]** ⌈ A source key element must have higher or the same rights

An internal copy operation can only be performed if the key elements are located in

**[SWS\_Crypto\_00221]** ⌈ Jobs shall use the assigned key elements without guarding

 If a key element is used for input using the input re-direction, the key element must have access rights CRYPTO\_RA\_INTERNAL\_COPY or lower. If input re-direction is used for CryptoPrimitiveService ENCRYPT/DECRYPT or AEAD\_ENCRYPT/AEAD\_DECRYPT, the access rights must be set to

than the destination key element when key elements are copied using the key

within the copy operation to avoid unintended disclosure of stored keys.

copying interfaces. A source key must have at least the rights CRYPTO\_RA\_INTERNAL\_COPY or lower to get copied.

the key access rights with the following exceptions:

RA\_ENCRYPTED or lower.1)

state for random number generation, or the proof of the SHE standard.

compare of the assigned value to a required right access by numbers.

permission also applies to CRYPTO\_RA\_ENCRYPTED=1 and

[ECUC\_Crypto\_00024] or [ECUC\_Crypto\_00027]) in the configuration of a

right itself is defined by enumerations with an assigned value (see

.

26 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

 If a key element is used for output re-direction, the key element must have access rights CRYPTO\_WA\_INTERNAL\_COPY or lower.

operation shall have access rights of at least CRYPTO\_RA\_INTERNAL\_COPY or lower.

⌋ ()

in plaintext at the end.

algorithms.

⌋()

⌋()

⌋()

that key (element).

have at least the access right of its source key or lower2)

Any key element that is used to generate keys using Key Exchange

 For Key Derivation, the source key shall have access rights of at least CRYPTO\_RA\_INTERNAL\_COPY or lower. The destination key shall

1) Rationale: This is to avoid using a key element as input and (another for) output for encrypt and successively decrypt that key which would allow to extract the secret key

2) This is to avoid to deduce the source key when using weak key derivation

crypto services are defined as in imported types table SWS\_Csm\_01022.

**[SWS\_Crypto\_00038]** ⌈ A key has a state which is either "valid" or "invalid".

use of that key, shall return with CRYPTO\_E\_KEY\_NOT\_VALID.

of the key element needs to be considered as unknown.

**[SWS\_Crypto\_00037]** ⌈ The index of the different key elements from the different

**[SWS\_Crypto\_00039]** ⌈ If a key is in the state "invalid", crypto services which make

Note: In case of error observed during Crypto\_KeyElementSet() API call, the status

If a key (or key element) is currently in use by a crypto service, the state of the key has to be "valid". When the KeyElementSet() is called, the key state is set to "invalid". So, the job which is currently running will probably work with an inconsistent key. It is up to the application to only change key, if currently no primitive works with

Note: The mapping of keys and key elements to SHE hardware functionality is possible without being subject to any restrictions except that read and write access through key management interfaces must be performed in encrypted form due to hardware constrains. To provide an environment for legacy software the single key used by the hardware can be placed in a key element referenced by several keys. Every key has also a unique reference to a key element containing an identifier. The driver implemented according to this specification can hence wrap existing SHE hard- and software and pass the data from the key elements to the existing SHE driver. In this use case one key element could contain a counter that could be read and written by the driver as well as the application. This counter could be used to

27 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

If supported, the extraction of the required key elements, such as private or public

detect if the key was overwritten. The loading of a key into the actual hardware key slot could be done immediately before the key is used, which would result in a combined loading and processing of the key, as well as a separate operation following the writing of a key into a key element. This would result in separate

If a new driver is to be implemented, it would also be possible to configure keys with completely independent key elements. These independent keys can be stored in RAM and passed to the hardware key slot only when required for an operation. The number of keys stored in the driver can be independent of (and much larger than) the number of hardware key slots. This requires, of course, a handling and storing of

Storing keys permanently is done by calling Crypto\_KeySetValid with the

compatible. This way, the same key can be used for different services. The key material therefore shall always have the keyElementId 1.

the same key in a primitive like MacGenerate afterwards.

configuration parameter CryptoKeyElementPersist set. As in most cases writing operation takes some time it is recommended to store key permanently using the

Different key types can have compatible key elements. In this case the keyElementId has the same value. Key elements with the same keyElementId may be regarded as

Example is the generation of a key with the Key Management Interface and usage of

**A key element may not be fully written. In some cases, the size of data to be stored in the key element can vary, e.g. asymmetric key elements. The Crypto Driver shall store the actually written size of data for internal usage and for exporting the element with Crypto\_KeyElementGet(). If the key element shall allow to be not fully read or written can be configured with the parameter CryptoKeyElementAllowPartialAccess in the CryptoKeyElement container.**

The key element with ID 1 is a particular key that provides the cryptographic key for

To support this standard also within AUTOSAR, the following chapter describes key

This allows to provide a given key in such a format to the crypto driver, e.g. from parts of a certificate without the needs for an application to analyse the structure and

By supporting the IETF RFC within the crypto driver, the key material can be

In IETF RFC, keys are described in a specific format to provide a common and

operations for loading and processing the key.

keys in software with all potential drawbacks.

CRYPTO\_KEYSETVALID job interface.

<span id="page-26-0"></span>**7.2.5 Key Formats**

to construct that data.

provided as is.

the related cryptographic primitive.

compact way to transport them between entities.

formats that are supported by AUTOSAR.

key fields, is accomplished in the driver.

28 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

It is unlikely to compose such formats back to the application by the crypto driver. Thus, such a key element might only be temporarily stored and may not persisted in

**[SWS\_Crypto\_00184]**⌈ Asymmetric key material with identification is specified in accordance to RFC5958 in ASN.1 format. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 needs to follow this

\* The optional values for key attributes and the PublicKey are currently not used within the crypto driver and is listed here just for compatibility reason to RFC5958. A driver shall tolerate the provision of this information but doesn't need to evaluate its

-- Content varies based on the type of the key and is specified by its

AlgorithmIdentifier: A value that identifies the format by its object identifier (OID).

**[SWS\_Crypto\_00254]**⌈ Public key material with identification is specified in accordance to RFC5280, section 4.1. The key material with the format specifier CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY needs to follow this format

-- The KeyAlgorithmIdentifier defines which format specifier for KeyMaterial

"composed" format (M1M2M3), e.g. to retrieve that after reset.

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

⌋(SRS\_CryptoStack\_00008)

SubjectPublicKeyInfo ::= SEQUENCE

 { algorithm AlgorithmIdentifier, subjectPublicKey BIT STRING }

The elements have the following meaning:

AlgorithmIdentifier.

shall be applied.

specification:

AlgorithmIdentifier:

attributes\* [0] Attributes OPTIONAL,

[[2: publicKey\* [1] PublicKey OPTIONAL ]],

version Version,

keyMaterial KeyMaterial,

29 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

A value that identifies the format by its object identifier (OID).

**[SWS\_Crypto\_00185]**⌈ For CRYPTO\_KE\_FORMAT\_BIN\_ RSA\_PRIVATEKEY the parameter 'KeyMaterial OCTET STRING' for RSA private keys is defined according

version is the version number, for compatibility with future revisions of this

coefficient is the Chinese Remainder Theorem coefficient (inverse of q) mod p.

The values for prime1, prime2, exponent1, exponent2 and coefficient are optional. If prime1 is not provided, none of the following values in the list shall be provided.

subjectPublicKey:

The public key itself. ⌋(SRS\_CryptoStack\_00008)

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

 RSAPublicKey ::= SEQUENCE { modulus INTEGER, -- n

⌋(SRS\_CryptoStack\_00008)

Note:

 prime1 is the prime factor p of n. prime2 is the prime factor q of n.

coefficient INTEGER -- (inverse of q) mod p }

Version ::= INTEGER { two-prime(0), multi(1) }

 publicExponent is the public exponent e. privateExponent is the private exponent d.

**[SWS\_Crypto\_00186]**⌈ The RSA public key in the format

CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY is provided as follows:

The fields of type RSAPrivateKey have the following meanings:

document. It shall be 0 for this version of the document.

**7.2.5.1 Definition of RSA Key Material**

to IETF RFC8017 and has the following contents:

30 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

publicExponent INTEGER, -- e

modulus is the modulus n.

STRING" is defined as "RSAPublicKey".

definition described above. Thus, a key type of

is required. In other words, when a key has the format

AlgorithmIdentifier must have this value.

**7.2.5.2 Definition of ECC Key Material**

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_ PKCS8 or

⌋(SRS\_CryptoStack\_00008)

publicExponent is the public exponent e.

The fields of type RSAPublicKey have the following meanings:

**[SWS\_Crypto\_00187]**⌈ For the RSA public key in the format

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY the "subjectPublicKey BIT

Considering RFC5280, section 4.1, the SubjectPublicKeyInfo follows directly the

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY matches SubjectPublicKeyInfo and CRYPTO\_KE\_FORMAT\_BIN \_RSA\_PUBLICKEY matches the subjectPublicKey

**[SWS\_Crypto\_00188]**⌈ The algorithm identifier for RSA keys shall have the value 1.2.840.113549.1.1.1. This corresponds to the ASN.1 coded OID value "2A 86 48 86 F7 0D 01 01 01". This OID shall be provided whenever an AlgorithmIdentifier for RSA

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY and is used for RSA, the

Note: In some cases, a NULL value is followed directly to the OID. So, a value that follows directly after this OID in the same sequence is optional and should be

**[SWS\_Crypto\_00189]**⌈ Due to a lack of clear and efficient standard definition for ECC keys, key material for ECC is defined as binary information in the format definition of CRYPTO\_KE\_FORMAT\_BIN\_OCTET. The length of data depends on

**[SWS\_Crypto\_00190]**⌈ Public keys for NIST and Brainpool ECC curves are provided

}

Explanation:

in this definition.

tolerated.

⌋(SRS\_CryptoStack\_00008)

⌋(SRS\_CryptoStack\_00008)

the assigned curve operation. ⌋(SRS\_CryptoStack\_00008)

with their X and Y coordinates:

ECC Public Key = Point X | Point Y.

The points are stored in little endian format.

31 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00255]**⌈ If a crypto key element is used as a secret key of a SHE

Crypto\_KeyElementSet() is used to load the key into the SHE hardware (not

shall be presented in M1M2M3 format as specified in [\[7\].](#page-8-6) The function

directly on a call to this function but rather through key-set-valid operation).

hardware, then the configuration of CryptoKeyFormat/CryptoKeyElementFormat shall be set to CRYPTO\_KE\_FORMAT\_BIN\_SHEKEY. This indicates that the key element

The number of bytes for the key depends on the implementation of the curve.

provided with their X and Y coordinates and an additional scalar:

The points and the scalar are stored in little endian format.

Brainpool curve P(256) = X(32) | Y(32) | SCALAR(32)

**[SWS\_Crypto\_00191]** ⌈ Private keys for NIST and Brainpool ECC curves are

**[SWS\_Crypto\_00192]**⌈ The public key information for ED25519 contains a point on

**[SWS\_Crypto\_00193]**⌈ The private key information for ED25519 contains a random

Examples:

Example:

the curve:

Example:

Example:

NIST curve P(256) public key = X(32) | Y(32) NIST curve P(192) public key = X(24) | Y(24)

ECC Private Key = Point X | Point Y | Scalar.

⌋(SRS\_CryptoStack\_00008)

⌋(SRS\_CryptoStack\_00008)

ED25519 Public Key = Point X

 ED25519 Public Key = X(32). ⌋(SRS\_CryptoStack\_00008)

⌋(SRS\_CryptoStack\_00008)

The point is stored in little endian format.

constant and the point X on the curve: ED25519 Private Key = Seed K | Point X

ED25519 Private Key = Seed K(32) | X(32).

**7.2.5.3 Definition of SHE key material**

The point and the seed are stored in little endian format.

32 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

[**SWS\_Crypto\_00242**] ⌈ The storage of keys resp. their elements shall be initiated only when KEYSETVALID" is started, either by a call to Crypto\_KeySetValid()

**Figure 7-2: NvBlock configuration for key persistence**

The crypto driver only deals with the functional operation to store data to and read data from an NVM block. Any error handling like defects of NVM blocks must be

With Crypto\_KeyElementSet(), the parameter 'keyElementId' shall be set to 1.

The SHE hardware provides M4M5 as the proof of the correct key processing and to confirm the operation. To extract this key information, an additional key element is

Crypto\_KeyElementGet() with key element ID value '2' shall be used, e.g. with

CRYPTO\_KE\_CIPHER\_PROOF. The proof will only be available directly after a successful key-element-set followed by key-set-valid operation, e.g. within an ignition cycle. This means, the proof must not be stored, e.g. in NV-RAM, to provide this

To allow a crypto driver to persist key elements in non-volatile memory, access to NVM is required. For this, the configuration of the crypto driver needs a reference to one or more NVM blocks. Keys with key elements that shall be persisted are to be assigned to these blocks. The elements that are to be persisted will then be written by the driver on validation and values are retrieved during initialization of the driver.

The principal relation to configuration items is shown in [Figure 7-2.](#page-31-1)

needed. To read the proof after the key-set-valid operation, the function

This can be taken from e.g. CRYPTO\_KE\_MAC\_KEY or CRYPTO\_KE\_CIPHER\_KEY (see SWS\_Csm\_01022).

pre-defined macros CRYPTO\_KE\_MAC\_PROOF or

<span id="page-31-0"></span>information later on.⌋()

<span id="page-31-1"></span>**Important note**:

captured and dealt with in the application.

**7.2.6.1 Writing keys to NVM**

**7.2.6 Key Storage in NVM**

33 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

or to Crypto\_ProcessJob() with primitive service CRYPTO\_KEYSETVALID or CRYPTO\_KEYSETINVALID set. Thus, key element storage in NVM shall not be initiated on a call to Crypto\_KeyElementSet() or similar operation. The storage operation shall only take place if the validation was successfully finished and the operation returns E\_OK (either directly by a synchronous call or asynchronously

Especially when key elements of a key have interdependencies to one or more other key element(s) of the same key, writing the key element immediately when it is set has the risk, that the key itself can be inconsistent. In addition, the explicit initiation of the operation with KEYSETVALID allows the crypto driver to check the consistency and interdependency of all elements and storing will be denied if the check fails. Also, updating several elements of a key will result in a single write operation to NVM and not multiple times for each key element, which can reduce the total number of

[**SWS\_Crypto\_00243**] ⌈ On KEYSETVALID operation, writing the data block to NVM will be initiated by a call of the crypto driver to NvM\_SetRamBlockStatus(). This is

If CryptoNvBlock/CryptoNvBlockProcessing is set to IMMEDIATE, the Crypto

NvM\_WriteBlock() immediately afterwards. This will trigger an immediate write of

⌋(SRS\_CryptoStack\_00008, SRS\_CryptoStack\_00118, SRS\_CryptoStack\_00120)

NvMBlockUseSetRamBlockStatus and NvMSelectBlockForReadAll of the NVM to TRUE. The value NvMSelectBlockForWriteAll shall be set to TRUE if

[**SWS\_Crypto\_00244**] ⌈ If a call to an NVM service (NvM\_SetRamBlockStatus() or NvM\_WriteBlock()) returns with E\_NOT\_OK, or when the callback function

[**SWS\_Crypto\_91026**]) indicates with Nvm\_RequestResultType that the block write operation has failed, the runtime error CRYPTO\_E\_RE\_NVM\_ACCESS\_FAILED shall be reported to the DET. In addition, the service call shall be requested again on the next execution of Crypto\_MainFunction(). The number of retries can be limited by the parameter CryptoNvBlock/CryptoNvBlockFailedRetries*.*

CryptoNvBlock/CryptoNvBlockProcessing is set to DEFERRED.

Driver will, besides the call to NvM\_SetRamBlockStatus(), also call

For proper operation it is recommended to set the parameter

Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock> (see

CryptoNvBlockProcessing is set to DEFERRED.

through the callback).

Rationale:

Note:

⌋(SRS\_CryptoStack\_00061)

write operations to NVM.

⌋(SRS\_CryptoStack\_00008)

the typical operation when the configuration

the NV RAM Block to non-volatile memory.

34 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

[**SWS\_Crypto\_00245**] ⌈ If a key is currently updated in NV RAM Block and has not

[**SWS\_Crypto\_00246**] ⌈ For each configured CryptoNvBlock the Crypto driver shall

functions (xxx refers to Init, ReadFrom, WriteTo and Callback) (see chapter Callback notification). The short name of the CryptoNvBlock container replaces the tag

[**SWS\_Crypto\_00012**]. These functions shall be set as callbacks in the respective

[**SWS\_Crypto\_00247**] ⌈ On initialization of the crypto driver, the callback function Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock>() shall be called to

The format of the data within the NvBlock are local to the driver. At least, the driver needs to make sure that key elements and keys can be uniquely assigned within the NV RAM Block. Also, versioning of NV RAM Block data for future updates of the format shall be considered. Data consistency of the block may be considered.

[**SWS\_Crypto\_00248**] ⌈ On initialization, if an NvBlock could be read successfully and the internal consistency check of the NvBlock data was successful, all key elements of the referencing keys to this block shall be set with the value from the NV

On initialization, when reading an NvBlock for keys and the block is available but corrupted (driver internal data consistency check failed), all related keys shall be set

retrieve the previously persisted key elements for the associated Keys.

provide a separate set of Crypto\_<vi>\_<ai>\_NvBlock\_xxx\_<NvBlock>()

yet been written by NVM, then this shall be reflected in the key status with

CRYPTO\_KEYSTATUS\_UPDATE\_IN\_PROGRESS through the

<NvBlock>. The tags <vi> and <ai> are replaced as described in

⌋(SRS\_CryptoStack\_00008, SRS\_CryptoStack\_00118)

⌋(SRS\_CryptoStack\_00061, SRS\_CryptoStack\_00117)

CryptoKeyElementInitValue is set for this key. ⌋(SRS\_CryptoStack\_00061, SRS\_CryptoStack\_00117)

to invalid. The length value of all associated key elements, where CryptoKeyElementPersist is set to TRUE, shall be set to 0 even if

Crypto\_KeyGetStatus() interface.

⌋(SRS\_CryptoStack\_00008)

fields of the NvmBlockDescriptor.

**7.2.6.2 Reading Keys from NVM**

⌋(SRS\_CryptoStack\_00008)

Note:

RAM Block data.

[**SWS\_Crypto\_00249**] ⌈

35 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

This shall prevent an attack where NvBlocks are manipulated to force the driver

[**SWS\_Crypto\_00250**] ⌈ If an NvBlock has no data, respectively the NvBlock is empty, key elements of all referenced keys, where CryptoKeyElementInitValue is set, shall use this configured init value (as if no key storage is configured for the

[**SWS\_Crypto\_00251**] ⌈ After initialization of all key elements at startup (either with default or with persisted data), the crypto driver shall check all keys and its key elements if they are valid (at least one key element has a value). If so, the

⌋(SRS\_CryptoStack\_00008, SRS\_CryptoStack\_00061, SRS\_CryptoStack\_00117)

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API request called before initialization of Crypto Driver. CRYPTO\_E\_UNINIT 0x00

Initialization of Crypto Driver failed CRYPTO\_E\_INIT\_FAILED 0x01

API request called with invalid parameter (out of range). CRYPTO\_E\_PARAM\_

⌋(SRS\_CryptoStack\_00061, SRS\_CryptoStack\_00117)

corresponding key shall be set to VALID state.

<span id="page-34-0"></span>**7.3 Error classification**

may occur in BSW modules.

**7.3.1 Development Errors**

**[SWS\_Crypto\_00040]**⌈

without redirection).

<span id="page-34-1"></span>the respective subsections below.

API request called with invalid parameter (Nullpointer

Rationale:

key).

back to an initial state.

AUTOSAR CP R21-11

*value*

CRYPTO\_E\_PARAM\_

POINTER 0x02

HANDLE 0x04

VALUE 0x05

BUFFER 0x06

36 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00217]**⌈ The crypto Driver shall check if job->cryptoKeyId and, if applicable, job->targetCryptoKeyId are in range, before it executes a job. If the

check fails, the function Crypto\_ProcessJob() shall report CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OK.

API request called with invalid parameter (invalid value). CRYPTO\_E\_PARAM\_

Buffer is too small for operation CRYPTO\_E\_SMALL\_

*Type of error Related error code Error value*

Entropy is too low CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED 0x03

NVM access has failed CRYPTO\_E\_RE\_NVM\_ACCESS\_FAILED 0x04

⌋(SRS\_CryptoStack\_00086)

<span id="page-35-0"></span>**7.3.2 Runtime Errors**

**[SWS\_Crypto\_00194]**⌈

<span id="page-35-1"></span>**7.3.3 Transient Faults**

<span id="page-35-2"></span>There are no transient faults.

**7.3.4 Production Errors**

There are no production errors.

<span id="page-35-4"></span>There are no production errors.

**7.4 Error detection**

<span id="page-35-3"></span>**7.3.5 Extended Production Errors**

⌋()

⌋()

37 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00195]**⌈ If a Crypto Driver API is called and any buffer addressed during the operation is too small, then the operation shall not be performed. If development error detection for the Crypto Driver is enabled, then the API function

shall report CRYPTO\_E\_SMALL\_BUFFER to the DET, else return E\_NOT\_OK.

CRYPTO\_RANDOMGENERATE services, truncated results are allowed (see

For CRYPTO\_HASH, CRYPTO\_MACGENERATE and

**[SWS\_Crypto\_00065]**, **[SWS\_Crypto\_00252]**).

⌋()

Note:

38 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-37-0"></span>**8 API specification**

<span id="page-37-1"></span>**8.1 Imported types** 

**[SWS\_Crypto\_00042]**⌈

Csm

NvM

Std

⌋()

In this chapter all types included from the following modules are listed:

Crypto\_GeneralTypes.h Crypto\_AlgorithmFamilyType

Crypto\_GeneralTypes.h Crypto\_AlgorithmInfoType

Crypto\_GeneralTypes.h Crypto\_AlgorithmModeType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_JobRedirectionInfoType

Crypto\_GeneralTypes.h Crypto\_JobStateType

Crypto\_GeneralTypes.h Crypto\_PrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_ProcessingType

Crypto\_GeneralTypes.h Crypto\_ServiceInfoType

Rte\_Csm\_Type.h Crypto\_KeyStatusType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_NvM\_Type.h NvM\_BlockRequestType

Rte\_NvM\_Type.h NvM\_InitBlockRequestType

Rte\_NvM\_Type.h NvM\_RequestResultType

Rte\_NvM\_Type.h NvM\_BlockIdType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Crypto\_GeneralTypes.h Crypto\_JobType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInputOutputType

*Module Header File Imported Type*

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

39 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CRYPTO\_E\_KEY\_NOT\_AVAILABLE is meant to indicate that required key elements of a key in the context of a specific Crypto Primitive or key management function have been programmed before but at least one of these key elements cannot be accessed at the moment (for instance it is temporarily not accessible, e.g. when

CRYPTO\_E\_KEY\_EMPTY is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to

<span id="page-38-0"></span>**8.2 Type Definitions**

**[SWS\_Crypto\_91018]**⌈

*Range*

*Description* --

*Available* 

Note:

<span id="page-38-1"></span>**8.2.1 Extension to Std\_ReturnType**

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

the key is disabled due to debugger connection).

use a key that has not been initialized".)

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

*via* Crypto\_GeneralTypes.h

⌋(SRS\_CryptoStack\_00095)

40 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

const Crypto\_ConfigType\* configPtr

Furthermore, it should be noted, that the Crypto Stack API uses the key element

*Comment* The content of the configuration data structure is implementation

index definition from the CSM module (see SWS\_Csm\_00122).

<span id="page-39-0"></span>**8.2.2 Crypto\_ConfigType**

*Name* Crypto\_ConfigType

implementation specific

specific.

<span id="page-39-2"></span>This is a list of functions provided for upper layer modules.

)

void Crypto\_Init (

*Parameters (in)* configPtr Pointer to a selected configuration structure

*Description* Configuration data structure of CryIf module

*Type* --

**[SWS\_Crypto\_91016]**⌈

*Kind* Structure

*via* Crypto.h

<span id="page-39-1"></span>⌋(SRS\_BSW\_00414)

**8.3.1 General API**

**8.3.1.1 Crypto\_Init [SWS\_Crypto\_91000]**⌈

*Syntax*

**8.3 Function definitions**

*Service Name* Crypto\_Init

*Service ID [hex]* 0x00

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Elements*

*Available* 

41 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Parameters (in)* versioninfo Pointer to where to store the version information of this module.

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Crypto.h

null pointer value. ⌋ **(SWS\_BSW\_00050)**

to null pointer value.

⌋**()**

⌋()

*Syntax*

**[SWS\_Crypto\_00198]**⌈

*Return value* void --

*Description* Initializes the Crypto Driver.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

implement an appropriate handling if the key's state is invalid.

void Crypto\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

report CRYPTO\_E\_INIT\_FAILED to the DET.

**8.3.1.2 Crypto\_GetVersionInfo**

*Service Name* Crypto\_GetVersionInfo

)

**[SWS\_Crypto\_91001]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* void --

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_Crypto\_00215]** ⌈ The Configuration pointer configPtr shall always have a

The Configuration pointer configPtr is currently not used and shall therefore be set

If during initialization of the Crypto Driver the value of a persistent key could not be loaded, the Crypto Driver shall set the state of the corresponding key to invalid.

Note: After initialization of the Crypto Driver and before the application starts, the application should consider to check the state of the configured keys and to

**[SWS\_Crypto\_00045]** ⌈ If the initialization of the Crypto Driver fails, the Crypto shall

42 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

key element extraction is not allowed

required key element is not available.

*Description* Returns the version information of this module.

**[SWS\_Crypto\_00047]** ⌈ If the parameter versioninfo is a null pointer and if

Crypto\_GetVersionInfo shall report CRYPTO\_E\_PARAM\_POINTER to the DET.

development error detection for the Crypto Driver is enabled, the function

Std\_ReturnType Crypto\_ProcessJob (

*(in)* objectId Holds the identifier of the Crypto Driver Object.

queue is full

is exhausted

has the wrong size

the writing access failed

*(inout)* job Pointer to the configuration of the job. Contains structures with job

E\_OK: Request successful E\_NOT\_OK: Request failed

and primitive relevant information but also pointer to result buffers.

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy or

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key is not valid CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

CRYPTO\_E\_KEY\_READ\_FAIL: The service request failed, because

CRYPTO\_E\_KEY\_WRITE\_FAIL: The service request failed because

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, at least one

CRYPTO\_E\_ENTROPY\_EXHAUSTED: Request failed, the entropy

CRYPTO\_E\_JOB\_CANCELED: The service request failed because

uint32 objectId, Crypto\_JobType\* job

*Available via* Crypto.h

**8.3.2 Job Processing Interface**

*Service Name* Crypto\_ProcessJob

)

*Sync/Async* Depends on configuration

Std\_- Return-Type

**8.3.2.1 Crypto\_ProcessJob**

**[SWS\_Crypto\_91003]**⌈

⌋(SRS\_BSW\_00407)

<span id="page-41-0"></span>⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)* None

*[hex]* 0x03

*Reentrancy* Reentrant

43 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

>service is set to CRYPTO\_HASH or CRYPTO\_MACGENERATE, and the parameter job->jobPrimitiveInputOutput->outputLengthPtr is smaller than the result length of the chosen algorithm, the most significant bits of the result shall be

the synchronous Job has been canceled

source key element

*Available via* Crypto.h

parameter (i.e. the type of crypto service).

⌋()

⌋()

⌋()

⌋()

⌋()

⌋**()**

return E\_NOT\_OK.

return E\_NOT\_OK

*Description* Performs the crypto primitive, that is configured in the job parameter.

This Interface has a different behavior depending on the content of the job

requires a key, a plaintext to be used, and a buffer for the generated MAC.

**[SWS\_Crypto\_00058]** ⌈ If the parameter objectId is out of range and if development error detection for the Crypto Driver is enabled, the function

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00057]** ⌈ If the module is not initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob shall

Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00059]** ⌈ **I**f the parameter job is a null pointer and if development error detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob

>primitiveInfo->service is not supported by the Crypto Driver Object and

Crypto\_ProcessJob shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00202]**⌈ If the parameter job->jobPrimitiveInfo->primitiveInfo->service is set to CRYPTO\_KEYDERIVE, the parameter job->targetCryptoKeyId must be in

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00064]** ⌈ If the parameter job->jobPrimitiveInfo-

range; else the function Crypto\_ProcessJob shall report

CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OK

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00065]** ⌈ If job->jobPrimitiveInfo->primitiveInfo-

Depending on this configuration, other input parameters within the job need to be set, in order to call this function successfully. I.e. the MAC Generate crypto primitive

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

44 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

placed to the available buffer referenced by job->jobPrimitiveInputOutput-

**[SWS\_Crypto\_00252]** ⌈ If job->jobPrimitiveInfo->primitiveInfo- >service is set to CRYPTO\_RANDOMGENERATE and the parameter job-

**[SWS\_Crypto\_00067]** ⌈ If the parameter job->jobPrimitiveInfo-

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

null pointer, the Crypto\_ProcessJob() function shall report

development error detection for the Crypto Driver is enabled, the

Crypto Driver is enabled, and return E\_NOT\_OK.

CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT or

>jobPrimitiveInputOutput->outputLengthPtr is smaller than the result length of the chosen algorithm, arbitrary bits of the result of the algorithm shall be placed to the available buffer referenced by job->jobPrimitiveInputOutput-

>primitiveInfo->algorithm (with its variation in family, keyLength and

detection for the Crypto Driver is enabled, the function Crypto\_ProcessJob shall

**[SWS\_Crypto\_00070]** ⌈ If a pointer to a buffer is required as an argument, but it is a

CRYPTO\_E\_PARAM\_POINTER to the DET if development error detection for the

**[SWS\_Crypto\_00142]** ⌈ If a length information is required for processing a service request, either as variable or pointer, but the indicated length value is zero, and if

Crypto\_ProcessJob() function report CRYPTO\_E\_PARAM\_VALUE to the DET and

[**SWS\_Crypto\_00228**] ⌈ If job->jobPrimitiveInputOutput->mode is set to

CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT the crypto driver shall check if CryptoPrimitive/CryptoPrimitiveSupportContext is set to TRUE. If not, the function

[**SWS\_Crypto\_00229**] ⌈ If job->jobPrimitiveInputOutput->mode is set to CRYPTO\_OPERATIONMODE\_SAVE\_CONTEXT the crypto driver is called, then first the

length of job->outputPtr provided with job->outputLengthPtr shall be

mode) is not supported by the Crypto Driver Object and if development error

Depending of the crypto service configured in job->jobPrimitiveInfo-> primitiveInfo->service, different parameters of job->jobPrimitiveInput are required to be set with valid values. The table in SWS\_Crypto\_00071 specifies which parameters are required or optional for a service in different modes. The following requirements specify the behavior if a required member is a null pointer.

>outputPtr as a truncated output.

>outputPtr as a truncated output.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

return E\_NOT\_OK.

shall return E\_NOT\_OK.

45 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

checked if all context relevant data can be stored. If not, the function shall return

[**SWS\_Crypto\_00230**] ⌈ To save the context the crypto driver object shall store all relevant workspace data of the currently active primitive that was modified by previously processed START and UPDATE operation and shall place them into job->outputPtr (so-called snapshot of context data). The length of the provided data shall be written to the memory where job->outputLengthPtr references to.

The context data shall contain all data that is needed to restore a workspace with this data, so that the crypto primitive can resume the operation at exactly this point. For

workspace shall be provided so that subsequent update and finish operation provides the same MAC as if the job is newly setup, e.g. with a START operation, the context is restored and the same set of data is provided when the context snapshot was

CRYPTO\_OPERATIONMODE\_RESTORE\_CONTEXT when the crypto driver is called, then first job->inputLength shall be checked if the length of the provided context data is

provided, the data from job->inputPtr shall be extracted and copied to the right place

example, if a MAC calculation is currently processed, all internal data of the

[**SWS\_Crypto\_00231**] ⌈ If job->jobPrimitiveInputOutput->mode is set to

large enough for the currently active primitive. If not, the function shall return E\_NOT\_OK and shall leave the current state untouched. If enough data are

in the current workspace. If the workspace has been successfully restored the

The provision of context data to software components can have high security

It is up to the crypto driver (object) to perform a consistency check or to encrypt,

respectively decrypt the context data. But for security reason it is highly

impacts. A thorough security analysis should be made before this feature is activated and used. At least, it bears the risk of leaking key material to a malicious caller of this

The function shall return E\_OK if the operation was successful.

saved. This shall result in the same MAC.

function shall return E\_ OK.

recommended to use encryption.

E\_NOT\_OK.

⌋()

⌋()

⌋()

Note:

function.

Note:

46 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00073]** ⌈ In the following table the content of the different input and

**[SWS\_Crypto\_00072]** ⌈ All crypto services listed in Crypto\_ServiceInfoType

except of CRYPTO\_HASH, and CRYPTO\_RANDOMGENERATE require a key

output buffers of job.jobPrimitiveInputOutputType are specified:

**[SWS\_Crypto\_00071]** ⌈

**Member**

**Service\***

of the inputBuffer.

⌋()

⌋()

instead of the outputBuffer

**S:** member required in Start mode. **U:** member required in Update mode. **F:** member required in Finish mode.

**G:** member optional in Finish mode. **V:** member optional in Update mode.

represented as a key identifier.

inputPtr inputLength

RANDOMGENERATE FC FC

**C**: member required for Context Save/Restore operation

secondaryInputPtr

secondaryInputLength

HASH UGC UGC FC FC SUFC MACGENERATE UGC UGC FC FC SUFC MACVERIFY UGC UGC F F C F SUFC ENCRYPT UGC UGC UFC UFC SUFC DECRYPT UGC UGC UFC UFC SUFC AEADENCRYPT VGC VGC VG VG UFC UFC F F SUFC AEADDECRYPT UGC UGC VG VG F F VFC VFC F SUFC SIGNATUREGENERATE UGC UGC FC FC SUFC SIGNATUREVERIFY UGC UGC F F C C F SUFC

**\*:** Service names are derived from Crypto\_ServiceInfoType (part of job struct) \*\*: In case of input redirection the corresponding key element is used as input instead

\*\*\*: In case of output redirection the corresponding key element is used as output

\*\*\*: Which parameter is optional or not may depend on the actual algorithm implementation and it can also be influenced by the parameter processing order.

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

/ \*\*redirected input

Output\*\*\*

generated Tag

47 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

If no errors are detected by the Crypto Driver, the Crypto Driver processes the crypto

service, configured in job, with the underlying hardware or software solutions.

**[SWS\_Crypto\_00134]** ⌈ If the crypto primitive requires input data, its memory location is referred by the pointer job->jobPrimitiveInput.inputPtr. On calling Crypto\_ProcessJob, the length of this data is stored in job-

**Parameter**

MACVERIFY plaintext MAC to be

AEADENCRYPT plaintext associated

AEADDECRYPT ciphertext associated

SIGNATUREVERIFY plaintext

KEYEXCHANGE CALCPUBVAL

KEYEXCHANGE CALCSECRET

of the inputBuffer.

⌋()

instead of the output buffer

>jobPrimitiveInput.inputLength.

Input\*\* Secondary

HASH plaintext generated

MACGENERATE plaintext generated

ENCRYPT plaintext encrypted

DECRYPT ciphertext decrypted

SIGNATUREGENERATE plaintext generated

RANDOMGENERATE Generated

Partner's Public Value

Input\*\*

verified

Data

Data

signature to be verified

RANDOMSEED Seed KeyId

KEYGENERATE KeyId

KEYDERIVE KeyId

KEYSETVALID KeyId

KEYSETINVALID KeyId

\*\*: In case of input redirection the corresponding key element is used as input instead

\*\*\*: In case of output redirection the corresponding key element is used as output

**\*:** Service names are derived from Crypto\_ServiceInfoType.

Tertiary

Tag to be verified

Input\*\* Output\*\*\* Secondary

hash

MAC

ciphertext

plaintext

encrypted ciphertext

decrypted Plaintext

signature

random

Public

Value KeyId

**Service\***

AUTOSAR CP R21-11

CryIf KeyId Target CryIf KeyId

Target KeyId

KeyId

48 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

This applies analogously to job->jobPrimitiveInput.secondaryInputPtr and job->jobPrimitiveInput.secondaryInputLength respectively job-

job->jobPrimitiveInput.tertiaryInputLength, if they shall be used for the

**[SWS\_Crypto\_00203]** ⌈ If job->jobRedirectionInfoRef is not a NULLPTR and

>redirectionConfig, then the corresponding key element buffer located by job-

jobRedirectionInfoRef->tertiaryInputKeyElementId and its length shall

Any data provided by the input parameter of the function interface shall be ignored.

**[SWS\_Crypto\_00135]** ⌈ If the crypto primitive requires a buffer for the result, its

>jobPrimitiveInput. outputLengthPtr shall contain the size of the

associated buffer. When the request has finished, the actual length of the returned

This applies analogously to job->jobPrimitiveInput.secondaryOutputPtr and job->jobPrimitiveInput.secondaryOutputLengthPtr, if they shall be

If the output is redirected to a key element, the output buffer of the respective key

**[SWS\_Crypto\_00204]** ⌈ If job->jobRedirectionInfoRef is not a NULLPTR and the configuration bit for the outputRedirection and/or secondaryoutputRedirection is set within job-> jobRedirectionInfoRef->redirectionConfig, then the corresponding key element buffer located by job-> jobRedirectionInfoRef- >outputKeyId + job-> jobRedirectionInfoRef->outputKeyElementId and/or job-> jobRedirectionInfoRef->secondaryOutputKeyId + job-> jobRedirectionInfoRef->secondaryOutputKeyElementId shall be used

>jobPrimitiveInput.outputPtr. On calling this function, job-

If the input is redirected to a key element, the input buffer of the respective key

the configuration bit for the inputRedirection, secondaryInputRedirection and/or

tertiaryInputRedirection is set within job-> jobRedirectionInfoRef-

jobRedirectionInfoRef->secondaryInputKeyElementId, and/or

>jobPrimitiveInput.tertiaryinputPtr and

> jobRedirectionInfoRef->inputKeyId+ job->

memory location is referred by the pointer job-

used for the chosen crypto primitive.

element has to be used instead.

jobRedirectionInfoRef->inputKeyElementId, job-> jobRedirectionInfoRef->secondaryInputKeyId+ job->

jobRedirectionInfoRef->tertiaryInputKeyId+ job->

chosen crypto primitive.

element has to be used.

⌋()

be used.

value shall be stored.

⌋()

⌋()

49 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

as output. The length of the respective key element shall be set according to the

corresponding entropy, the function shall return CRYPTO\_E\_ENTROPY\_EXHAUSTED.

**[SWS\_Crypto\_00141]** ⌈ If the random generator service is chosen and the

Std\_ReturnType Crypto\_CancelJob (

*(in)* objectId Holds the identifier of the Crypto Driver Object.

*(inout)* job Pointer to the configuration of the job. Contains structures with job and primitive relevant information.

*Description* This interface removes the provided job from the queue and cancels the

**[SWS\_Crypto\_00123]** ⌈ If development error detection for the Crypto Driver is

CRYPTO\_E\_UNINIT and return E\_NOT\_OK if the module is not yet initialized.

E\_OK: Request successful, job has been removed. E\_NOT\_OK: Request failed, job couldn't be removed.

CRYPTO\_E\_JOB\_CANCELED: The job has been cancelled but is still processed. No results will be returned to the application.

uint32 objectId, Crypto\_JobType\* job

*Reentrancy* Reentrant but not for same Crypto Driver Object

processing of the job if possible.

enabled: The function Crypto\_CancelJob shall raise the error

The function Crypto\_ProcessJob shall additionally report the runtime error

length of the output.

CRYPTO\_E\_RE\_ENTROPY\_EXHAUSTED.

**8.3.3 Job Cancellation Interface**

**8.3.3.1 Crypto\_CancelJob [SWS\_Crypto\_00122]**⌈

*Service Name* Crypto\_CancelJob

)

⌋()

<span id="page-48-0"></span>⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

⌋ ( )

*(out)* None

*Return value* Std\_-

*Available via* Crypto.h

ReturnType

*[hex]* 0x0e

*Sync/Async* Synchronous

50 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

If the actual key element to be modified is directly mapped to flash memory, there could be a bigger delay when calling the key management functions (synchronous

**[SWS\_Crypto\_00124]** ⌈ If development error detection for the Crypto Driver is

**[SWS\_Crypto\_00125]** ⌈ If development error detection for the Crypto Driver is

**[SWS\_Crypto\_00214]** ⌈ If no errors are detected by Crypto Driver and the driver does currently not process this job, the service Crypto\_CancelJob() shall return

**[SWS\_Crypto\_00143]** ⌈ If no errors are detected by Crypto Driver and the driver is able to cancel the job immediately, the service Crypto\_CancelJob() shall remove

Crypto\_CancelJob() is called and immediate cancelation is not possible at least all results and notifications of the job shall be suppressed. The caller can be sure, that there will be no (intermediate) results by callback or synchronous result value.

**[SWS\_Crypto\_00183]** ⌈ If no errors are detected by Crypto Driver and the driver is

SWS\_Crypto\_00183 should not have any effect on the job processing in the Crypto Driver. The processing should be completed as any other regular job. The CSM

the job from the queue and cancel the job in the hardware. If the cancellation is

successful E\_OK shall be returned, otherwise it shall return E\_NOT\_OK.

Especially hardware implementations may not support a cancelation. If

not able to cancel the job (e.g. due to hardware limitations), the service

<span id="page-49-0"></span>guarantees that the result buffer pointer is valid until the job is finished.

Crypto\_CancelJob() shall return CRYPTO\_E\_JOB\_CANCELED.

CRYPTO\_E\_PARAM\_POINTER and return E\_NOT\_OK if the parameter job is a null

CRYPTO\_E\_PARAM\_HANDLE and return E\_NOT\_OK if the parameter objectId is

enabled: The function Crypto\_CancelJob shall raise the error

enabled: The function Crypto\_CancelJob shall raise the error

out or range.

⌋ ( )

pointer. ⌋ ( )

⌋()

⌋()

⌋()

Note:

Note:

operation)

Note:

E\_OK without any processing.

**8.3.4 Key Management Interface**

51 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

keyLength Contains the length of the key element in bytes.

cryptoKeyId Holds the identifier of the key whose key element shall be set.

keyPtr Holds the pointer to the key data which shall be set as key element.

Id Holds the identifier of the key element which shall be set.

**[SWS\_Crypto\_00145]** ⌈ If the underlying crypto hardware does not allow execution

It has to be ensured, that the jobs are processed fast enough to avoid that the key

It is also recommended to use CRYPTO\_OPERATIONMODE\_SINGLECALL for the

**[SWS\_Crypto\_00223]** ⌈ The crypto driver shall only perform this operation if

CryptoKeyElement/CryptoKeyElementWriteAccess is set to

Note: If the key element references a SHE-key, it is recommended to set

Std\_ReturnType Crypto\_KeyElementSet (

CryptoKeyElementWriteAccess to CRYPTO\_WA\_ENCRYPTED. The key itself

of key management functions at the same time as processing a job, the key management functions shall wait while the current job is executed and start the

processing of the key management function afterwards.

management function has to wait for a long time.

CRYPTO\_WA\_ALLOWED or CRYPTO\_WA\_ENCRYPTED.

must be provided as SHE-keys in the format M1M2M3.

uint32 cryptoKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

**8.3.4.1 Key Setting Interface 8.3.4.1.1 Crypto\_KeyElementSet**

**[SWS\_Crypto\_91004]**⌈

*Service Name* Crypto\_KeyElementSet

)

⌋()

Note:

jobs.

⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

keyElement

52 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Parameters* 

*(out)* None

*Return value* Std\_Return-

*Available via* Crypto.h

⌋()

Note:

function.

E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

⌋()

Type

E\_OK: Request successful E\_NOT\_OK: Request failed

access was denied

*Description* Sets the given key element bytes to the key identified by cryptoKeyId.

This service works synchronously. However, it is possible that the underlying key material is resident in the flash memory. Hence it may take some time to execute this

**[SWS\_Crypto\_00075]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementSet shall report CRYPTO\_E\_UNINIT to the DET and return

**[SWS\_Crypto\_00076]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementSet

Crypto\_KeyElementSet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00078]** ⌈ If the parameter keyPtr is a null pointer and if development

Crypto\_KeyElementSet shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00079]** ⌈ If keyLength is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementSet shall report

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00077]** ⌈ If parameter keyElementId is out of range and if development error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key element of the requested key is not available

size does not match size of provided data

53 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Crypto\_KeySetValid() shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00146]** ⌈ If keyLength is smaller than the size of the key element,

and the key element is not configured to allow partial access, the function Crypto\_KeyElementSet shall return CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

Std\_ReturnType Crypto\_KeySetValid (

*Parameters (in)* cryptoKeyId Holds the identifier of the key which shall be set to valid.

busy

*Description* Sets the key state of the key identified by cryptoKeyId to valid.

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00197]**⌈ If parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00196]**⌈ If the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function Crypto\_KeySetValid()

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

uint32 cryptoKeyId

⌋()

*Syntax*

*Parameters* 

⌋()

⌋()

⌋()

return E\_NOT\_OK.

**8.3.4.1.2 Crypto\_KeySetValid**

*Service Name* Crypto\_KeySetValid

)

**[SWS\_Crypto\_91014]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* Crypto.h

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

54 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

If no errors are detected by Crypto Driver, the service Crypto\_KeySetValid()

Std\_ReturnType Crypto\_KeySetInvalid (

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which the status shall be set

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

to invalid.

busy

*Description* Sets invalid for the status of the key identified by cryptoKeyId.

[**SWS\_Crypto\_00236**] ⌈ If the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function Crypto\_KeySetInvalid()

Crypto\_KeySetInvalid() shall report CRYPTO\_E\_PARAM\_HANDLE to the DET.

[**SWS\_Crypto\_00238**] ⌈ If no errors are detected by Crypto Driver, the service Crypto\_KeySetInvalid() sets the status of key cryptoKeyId to invalid.

[**SWS\_Crypto\_00237**] ⌈ If parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

uint32 cryptoKeyId

sets the key cryptoKeyId to "valid".

*Service Name* Crypto\_KeySetInvalid

)

**8.3.4.1.3 Crypto\_KeySetInvalid**

**[SWS\_Crypto\_91020]**⌈

*Service ID [hex]* 0x15

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* Crypto.h

Type

shall report CRYPTO\_E\_UNINIT to the DET.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

⌋()

⌋()

⌋()

55 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

element of the requested key is not available

of data that has been stored shall be stored.

*(out)* resultPtr Holds the pointer of the buffer for the returned key element

E\_OK: Request successful E\_NOT\_OK: Request failed

KeyId Holds the identifier of the key whose key element shall be returned.

Holds the identifier of the key element which shall be returned.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read access

Holds a pointer to a memory location in which the length information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount

**8.3.4.2 Key Extraction Interface 8.3.4.2.1 Crypto\_KeyElementGet**

**[SWS\_Crypto\_91006]**⌈

*Name* Crypto\_KeyElementGet

)

*Sync/Async* Synchronous

crypto

key Element Id

result Length Ptr

Std\_- Return-Type

*Reentrancy* Reentrant

⌋ ()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(in)*

*[hex]* 0x06

**[SWS\_Crypto\_00222]** ⌈ The crypto driver shall only perform this operation if

Note: Reading keys from SHE hardware is not possible, except if it is a SHE RAM-Key. In this case, reading the SHE key will provide M1M2M3. The key element

CryptoKeyElement/CryptoKeyElementReadAccess is set to

Std\_ReturnType Crypto\_KeyElementGet (

CRYPTO\_RA\_ALLOWED or CRYPTO\_RA\_ENCRYPTED.

should be set to CRYPTO\_RA\_ENCRYPTED in this case.

uint32 cryptoKeyId, uint32 keyElementId, uint8\* resultPtr,

uint32\* resultLengthPtr

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

This interface shall be used to get a key element of the key identified by the crypto KeyId and store the key element in the memory location pointed by the result pointer. Note: If the actual key element is directly mapped to flash memory, there could be a

bigger delay when calling this function (synchronous operation).

**[SWS\_Crypto\_00085]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementGet

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

**[SWS\_Crypto\_00087]** ⌈ If the parameter keyElementId is not contained in the respective key type and if development error detection for the Crypto Driver is

**[SWS\_Crypto\_00088]** ⌈ If the parameter resultPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_POINTER the DET and

**[SWS\_Crypto\_00089]** ⌈ If the parameter resultLengthPtr is a null pointer and if

Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00090]** ⌈ If the value, which is pointed by resultLengthPtr is zero

and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_VALUE to the DET and

**[SWS\_Crypto\_00086]** ⌈ **I**f the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

56 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

was denied

*Description*

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*Available via* Crypto.h

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

return E\_NOT\_OK.

source key element

shall report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

enabled, the function Crypto\_KeyElementGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

57 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

[**SWS\_Crypto\_00233**] ⌈ If parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyGetStatus

shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

If no errors are detected by Crypto Driver, the service Crypto\_KeyElementGet() retrieves the value of the key element and store it in the buffer, which is pointed by

**[SWS\_Crypto\_00092]** ⌈ The pointer resultPtr holds the memory location, where

resultLengthPtr shall contain the size of the buffer provided by resultPtr. When the request has finished, the actual length of the returned value shall be

Std\_ReturnType Crypto\_KeyGetStatus (

Crypto\_KeyStatusType\* keyStatusPtr

*Parameters (in)* cryptoKeyId Holds the identifier of the key for which the key state shall be

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

[**SWS\_Crypto\_00232**] ⌈ If the module is not yet initialized and development error detection for the Crypto Driver is enabled, the function Crypto\_KeyGetStatus shall

E\_OK: Request successful E\_NOT\_OK: Request failed

returned.

*Description* Returns the key state of the key identified by cryptoKeyId.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

uint32 cryptoKeyId,

the data of the key element shall be stored. On calling this function,

the resultPtr.

**8.3.4.3 Key Status Interface 8.3.4.3.1 Crypto\_KeyGetStatus**

*Service Name* Crypto\_KeyGetStatus

)

**[SWS\_Crypto\_91019]**⌈

*Service ID [hex]* 0x14

*(inout)* None

*Return value* Std\_Return-

*Available via* Crypto.h

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

stored. ⌋()

*Syntax*

*Parameters* 

⌋()

⌋()

58 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

E\_OK: Request successful E\_NOT\_OK: Request failed

destination for the copy operation.

cryptoKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

Holds the identifier of the key element which shall be the

[**SWS\_Crypto\_00234**] ⌈ If the parameter keyPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyGetStatus

[**SWS\_Crypto\_00235**] ⌈ If no errors are detected by the Crypto Driver, the status of

CRYPTO\_KEYSTATUS\_VALID shall be reported. If the key is currently not valid, the

shall report CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

the key shall be placed into keyStatusPtr. If the key is in valid state, the value

Std\_ReturnType Crypto\_KeyElementCopy (

source element.

for the copy operation.

destination element.

status CRYPTO\_KEYSTATUS\_INVALID shall be reported.

uint32 cryptoKeyId, uint32 keyElementId, uint32 targetCryptoKeyId, uint32 targetKeyElementId

*Reentrancy* Reentrant but not for the same cryptoKeyId

targetCrypto KeyId

targetKey ElementId

**8.3.4.4 Key Copying Interface 8.3.4.4.1 Crypto\_KeyElementCopy**

*Name* Crypto\_KeyElementCopy

)

*Sync/Async* Synchronous

**[SWS\_Crypto\_00148]**⌈

⌋()

⌋()

⌋()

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

*[hex]* 0x0f

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key element of at least one requested key is not

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Copies a key element to another key element in the same crypto driver. Note: If the actual key element is directly mapped to flash memory, there could be a bigger

available

*Description*

E\_NOT\_OK.

return E\_NOT\_OK.

and return E\_NOT\_OK.

and return E\_NOT\_OK.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

*Available via* Crypto.h

extract key element

write key element

source key element

delay when calling this function (synchronous operation)

error detection for the Crypto Driver is enabled, the function

error detection for the Crypto Driver is enabled, the function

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

**[SWS\_Crypto\_00154]** If no errors are detected by the Crypto Driver, the function shall copy the key element referenced by keyElementId in the key referenced by

sizes are not compatible

59 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

60 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

available

E\_OK: Request successful E\_NOT\_OK: Request failed

cryptoKeyId to the key element referenced by targetKeyElementId in the key

Std\_ReturnType Crypto\_KeyElementCopyPartial (

source element.

for the copy operation.

destination element.

start index of the copy operation.

start index of the copy operation.

destination for the copy operation.

cryptoKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

Specifies the number of bytes that shall be copied.

This is the offset of the of the source key element indicating the

This is the offset of the of the target key element indicating the

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key element of at least one requested key is not

Holds the identifier of the key element which shall be the

referenced by targetCryptoKeyId.

**8.3.4.4.2 Crypto\_KeyElementCopyPartial**

*Name* Crypto\_KeyElementCopyPartial

uint32 cryptoKeyId, uint32 keyElementId,

*Reentrancy* Reentrant but not for the same cryptoKeyId

keyElement SourceOffset

keyElement TargetOffset

Length

targetKey ElementId

Id

*Return value* Std\_ReturnType

keyElementCopy

targetCryptoKey

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryptoKeyId, uint32 targetKeyElementId

**[SWS\_Crypto\_91015]**⌈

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

*(in)*

*[hex]* 0x13

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

extract key element

write key element

*Description*

⌋()

⌋()

⌋()

⌋()

⌋()

*Available via* Crypto.h

and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

with this function.

error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00206]** ⌈ If cryptoKeyId, keyElementId ,

error detection for the Crypto Driver is enabled, the function

keyElementSourceOffset + keyElementCopyLength

function Crypto\_KeyElementCopyPartial shall return

Crypto\_KeyElementCopyPartial shall return

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

CRYPTO\_E\_KEY\_SIZE\_MISMATCH.

element sizes are not compatible

uninitialized source key element

bigger delay when calling this function (synchronous operation).

**[SWS\_Crypto\_00205]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementCopyPartial shall report CRYPTO\_E\_UNINIT to the DET

targetKeyElementId or targetCryptoKeyId is out of range and if development

Crypto\_KeyElementCopyPartial shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00208]** ⌈ If the maximum available buffer of the key element specified with targetKeyElementId of the key referenced by targetCryptoKeyId is smaller than keyElementTargetOffset + keyElementCopyLength, the

**[SWS\_Crypto\_00207]** ⌈ If the total length of the key element specified with keyElementId of the key referenced by cryptoKeyId is smaller than

Copies a key element to another key element in the same crypto driver. The key ElementSourceOffset and keyElementCopyLength allows to copy just a part of the source key element into the destination. The offset of the target key is also specified

Note: If the actual key element is directly mapped to flash memory, there could be a

61 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00209]** ⌈ If no errors are detected by the Crypto Driver, the function

referenced by keyElementId of the key referenced by cryptoKeyId with the

Crypto\_KeyElementCopyPartial shall copy a part of the key element

offset of keyElementSourceOffset and with the length specified by

62 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

of the requested keys is not available

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

cryptoKeyId Holds the identifier of the key whose key element shall be the

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, at least one

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

keyElementCopyLength to the key element referenced by

element length remains unchanged.

keyElementCopyLength).

**8.3.4.4.3 Crypto\_KeyCopy [SWS\_Crypto\_00155]**⌈

*Name* Crypto\_KeyCopy

)

*Sync/Async* Synchronous

⌋()

⌋()

⌋()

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

*[hex]* 0x10

targetKeyElementId of the key referenced by targetCryptoKeyId.

**[SWS\_Crypto\_00210]** ⌈ If the current length of the target key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), the key

**[SWS\_Crypto\_00211]** ⌈ If the current length of the target key element is lower than (keyElementTargetOffset + keyElementCopyLength) and the maximum length of the key element is greater or equal than (keyElementTargetOffset + keyElementCopyLength), then the source data shall be copied into the target key

element and the length shall be set to (keyElementTargetOffset +

Std\_ReturnType Crypto\_KeyCopy (

source element.

destination element.

uint32 cryptoKeyId, uint32 targetCryptoKeyId

*Reentrancy* Reentrant but not for the same cryptoKeyId

targetCrypto KeyId

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Copies a key with all its elements to another key in the same crypto driver. Note: If the actual key element is directly mapped to flash memory, there could be a bigger

element sizes are not compatible

uninitialized source key element

delay when calling this function (synchronous operation)

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

**[SWS\_Crypto\_00156]** ⌈ If the Crypto Driver is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00157]** ⌈ If cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00158]** ⌈ If targetCryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyCopy shall

**[SWS\_Crypto\_00159]** If no errors are detected by the Crypto Driver, the function shall copy all key elements in the key referenced by cryptoKeyId to the key the

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

Std\_ReturnType Crypto\_KeyElementIdsGet (

key referenced by targetCryptoKeyId.

**8.3.4.4.4 Crypto\_KeyElementIdsGet**

*Name* Crypto\_KeyElementIdsGet

)

*Sync/Async* Synchronous

uint32 cryptoKeyId,

*Reentrancy* Reentrant but not for the same cryptoKeyId

uint32\* keyElementIdsPtr, uint32\* keyElementIdsLengthPtr

**[SWS\_Crypto\_00160]**⌈

*Description*

⌋()

⌋()

⌋()

⌋()

⌋()

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x11

*Available via* Crypto.h

63 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Parameters* cryptoKey Holds the identifier of the key whose available element ids shall be

Holds a pointer to the memory location in which the number of key elements in the given key is stored. On calling this function, this parameter shall contain the size of the buffer provided by keyElement IdsPtr. When the request has finished, the actual number of key

Contains the pointer to the array where the ids of the key elements

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

64 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Std\_ReturnType Crypto\_RandomSeed (

*(in)* Id exported.

keyElement IdsLength Ptr

keyElement IdsPtr

ReturnType

elements shall be stored.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* Used to retrieve information which key elements are available in a given key.

**[SWS\_Crypto\_00161]** ⌈ If the Crypto Driver is not yet initialized and if development

Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_UNINIT to the DET and

**[SWS\_Crypto\_00162]** ⌈ If cryptoKeyId is out of range and if development error

Crypto\_KeyElementIdsGet shall report CRYPTO\_E\_PARAM\_HANDLE to the DET

If no errors are detected by the Crypto Driver, the function stores all ids of the key elements available in the key identified by cryptoKeyId to an array provided by keyElementIdsPtr. It also stores the number of elements to the value, which is

This function is needed by the CRYIF when a whole key should be copied from one

shall be stored.

error detection for the Crypto Driver is enabled, the function

detection for the Crypto Driver is enabled, the function

Crypto Driver to another Crypto Driver by the CRYIF.

uint32 cryptoKeyId, const uint8\* seedPtr, uint32 seedLength

pointed by keyElementIdsLengthPtr.

**8.3.4.5 Key Generation Interface 8.3.4.5.1 Crypto\_RandomSeed**

*Service Name* Crypto\_RandomSeed

)

**[SWS\_Crypto\_91013]**⌈

*Parameters (inout)*

*Parameters* 

*Return value* Std\_-

*Available via* Crypto.h

return E\_NOT\_OK.

and return E\_NOT\_OK.

*(out)*

⌋()

⌋()

⌋()

Note:

*Syntax*

65 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Crypto.h

return E\_NOT\_OK.

return E\_NOT\_OK.

Type

*(in)*

⌋()

⌋()

⌋()

⌋()

⌋()

*[hex]* 0x0d

*Sync/Async* Synchronous

*Reentrancy* Reentrant, but not for the same cryptoKeyId

generated.

feed the seed.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function generates the internal seed state using the provided entropy source.

**[SWS\_Crypto\_00128]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_RandomSeed shall

**[SWS\_Crypto\_00129]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00130]** ⌈ If the parameter seedPtr is a null pointer and if development error detection for the Crypto Driver is enabled, the function

Crypto\_RandomSeed shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

Crypto\_RandomSeed shall report CRYPTO\_E\_PARAM\_POINTER to the DET and

**[SWS\_Crypto\_00131]** ⌈ If seedLength is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_RandomSeed shall report

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

CRYPTO\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK.

the key identified by cryIfKeyId is "invalid".

Furthermore, this function can be used to update the seed state with new entropy

cryptoKeyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of

66 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

If no errors are detected by Crypto Driver, the service Crypto\_RandomSeed() feeds the given key with a seed state derived from the entropy source. The internal

Std\_ReturnType Crypto\_KeyGenerate (

*Parameters (in)* cryptoKeyId Holds the identifier of the key which is to be updated with the

E\_OK: Request successful E\_NOT\_OK: Request failed

the key identified by cryIfKeyId is "invalid".

source key element

*Description* Generates new key material store it in the key identified by cryptoKeyId.

**[SWS\_Crypto\_00094]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyGenerate shall

**[SWS\_Crypto\_00095]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyGenerate shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of

generated value.

state of the random generator is stored in the key element

uint32 cryptoKeyId

*Reentrancy* Reentrant but not for the same cryptoKeyId

CRYPTO\_KE\_RANDOM\_SEED.

**8.3.4.5.2 Crypto\_KeyGenerate**

*Service Name* Crypto\_KeyGenerate

)

**[SWS\_Crypto\_91007]**⌈

*[hex]* 0x07

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Crypto.h

return E\_NOT\_OK.

Type

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

⌋()

⌋()

67 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00097]** ⌈ If the module is not yet initialized and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyDerive shall

**[SWS\_Crypto\_00165]** ⌈ If no errors are detected by Crypto Driver, the service

cryptoKeyId Holds the identifier of the key which is used for key derivation.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

Id. The number of iterations is given in the key element CRYPTO\_KE\_

the key identified by cryIfKeyId is "invalid".

Derives a new key by using the key elements in the given key identified by the crypto KeyId. The given key contains the key elements for the password, salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKey

Holds the identifier of the key which is used to store the derived

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Crypto\_KeyGenerate() generates the corresponding key.

Std\_ReturnType Crypto\_KeyDerive (

key.

KEYDERIVATION\_ITERATIONS.

report CRYPTO\_E\_UNINIT to the DET and return E\_NOT\_OK.

uint32 cryptoKeyId, uint32 targetCryptoKeyId

*Reentrancy* Reentrant but not for the same cryptoKeyId

targetCryptoKey

**8.3.4.6 Key Derivation Interface**

**8.3.4.6.1 Crypto\_KeyDerive [SWS\_Crypto\_91008]**⌈

*Name* Crypto\_KeyDerive

)

*Sync/Async* Synchronous

Id

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Crypto.h

Type

*(in)*

*[hex]* 0x08

68 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

E\_OK: Request successful E\_NOT\_OK: Request failed

Holds the identifier of the key which shall be used for the key exchange

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be

ValuePtr Contains the pointer to the data where the public value shall be stored.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

**[SWS\_Crypto\_00098]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00166]** ⌈ If no errors are detected by Crypto Driver, the service

and the password therefore are stored as key elements in the key referred by

Std\_ReturnType Crypto\_KeyExchangeCalcPubVal (

E\_NOT\_OK.

E\_NOT\_OK.⌋()

cryptoKeyId.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(out)*

*(in)*

*[hex]* 0x09

**8.3.4.7 Key Exchange Interface**

)

*Sync/Async* Synchronous

cryptoKey

Id

public Value LengthPtr

public

Std\_- Return-Type

**[SWS\_Crypto\_91009]**⌈

**8.3.4.7.1 Crypto\_KeyExchangeCalcPubVal**

*Name* Crypto\_KeyExchangeCalcPubVal

uint32 cryptoKeyId, uint8\* publicValuePtr,

*Reentrancy* Reentrant but not for the same cryptoKeyId

protocol.

stored.

uint32\* publicValueLengthPtr

⌋()

⌋()

Crypto\_KeyDerive shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

**[SWS\_Crypto\_00180]**⌈ If the parameter targetCryptoKeyId is out of range and if

Crypto\_KeyDerive shall report CRYPTO\_E\_PARAM\_HANDLE to the DET and return

Crypto\_KeyDerive() derives a key element with the aid of a salt and a password.

The key derivation service needs a salt and password to derivate a new key. The salt

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of the key

source key element

detection for the Crypto Driver is enabled: The function

*Available via* Crypto.h

and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

the DET and return E\_NOT\_OK.

the DET and return E\_NOT\_OK.

DET and return E\_NOT\_OK.

for the key exchange.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

identified by cryIfKeyId is "invalid".

memory location pointed by the public value pointer.

*Description* Calculates the public value for the key exchange and stores the public key in the

**[SWS\_Crypto\_00103]** ⌈ If the module is not yet initialized and if development error

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_UNINIT to the DET

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00105]** ⌈ If the parameter publicValuePtr is a null pointer and if

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_POINTER to

**[SWS\_Crypto\_00106]** ⌈ If the parameter pubValueLengthPtr is a null pointer and

Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_POINTER to

**[SWS\_Crypto\_00107]** ⌈ If the value, which is pointed by pubValueLengthPtr is zero and if development error detection for the Crypto Driver is enabled, the function Crypto\_KeyExchangeCalcPubVal shall report CRYPTO\_E\_PARAM\_VALUE to the

**[SWS\_Crypto\_00167]** ⌈ If no errors are detected by Crypto Driver, the service

where the data of the public value shall be stored. On calling this function,

development error detection for the Crypto Driver is enabled, the function

if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00104]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

69 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_00109]** ⌈ The pointer publicValuePtr holds the memory location,

Crypto\_KeyExchangeCalcPubVal() calculates the public value of the current job

70 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

publicValueLengthPtr shall contain the size of the buffer provided by

value shall be stored.

**[SWS\_Crypto\_91010]**⌈

)

*Sync/Async* Synchronous

**8.3.4.7.2 Crypto\_KeyExchangeCalcSecret**

*Name* Crypto\_KeyExchangeCalcSecret

uint32 cryptoKeyId,

*Reentrancy* Reentrant but not for the same cryptoKeyId

partnerPublic ValuePtr

partnerPublic

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* Crypto.h

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x0a

publicValuePtr. When the request has finished, the actual length of the returned

Std\_ReturnType Crypto\_KeyExchangeCalcSecret (

exchange protocol.

partner's public value.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

busy

is stored as a key element in the same key.

cryptoKeyId Holds the identifier of the key which shall be used for the key

ValueLength Contains the length of the partner's public value in bytes.

Holds the pointer to the memory location which contains the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

of the key identified by cryIfKeyId is "invalid".

Calculates the shared secret key for the key exchange with the key material of the key identified by the cryptoKeyId and the partner public key. The shared secret key

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

71 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_Init\_<NvBlock> (

NvM\_InitBlockRequestType initBlockRequest

**[SWS\_Crypto\_00111]** ⌈ If the module is not yet initialized and if development error

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_UNINIT to the DET

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_PARAM\_HANDLE to the

**[SWS\_Crypto\_00112]** ⌈ If the parameter cryptoKeyId is out of range and if development error detection for the Crypto Driver is enabled, the function

**[SWS\_Crypto\_00113]** ⌈ If the parameter partnerPublicValuePtr is a null pointer and if development error detection for the Crypto Driver is enabled, the

**[SWS\_Crypto\_00115]** ⌈ If partnerPublicValueLength is zero and if development error detection for the Crypto Driver is enabled, the function

Crypto\_KeyExchangeCalcSecret shall report CRYPTO\_E\_PARAM\_VALUE to the

Crypto\_KeyExchangeCalcSecret() calculated the shared secret key for the key

detection for the Crypto Driver is enabled, the function

function Crypto\_KeyExchangeCalcSecret shall report

If no errors are detected by Crypto, the service

exchange and store it as key element in cryptoKeyId.

CRYPTO\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK.

and return E\_NOT\_OK.

DET and return E\_NOT\_OK

DET and return E\_NOT\_OK.

<span id="page-70-1"></span><span id="page-70-0"></span>**8.4 Callback notification**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Crypto\_91023]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x16

**8.4.1 Crypto\_NvBlock\_Init\_<NvBlock>**

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_Init\_<NvBlock>

*Parameters* initBlockRequest The request type

⌋()

⌋()

⌋()

⌋()

E\_OK: callback function has been processed successfully

any other: callback function has been processed

This function will be called by NVM. The crypto driver has the task to initialize the

The resulting function name shall be set to the container associated with the Nvm BlockDescriptor:{CryptoNvBlock/CryptoNvBlockDescriptorRef}/NvmInitBlock

Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock> (

E\_OK: callback function has been processed successfully any other:

callback function has been processed unsuccessfully

This function is called by NVM to let the crypto driver copy the key data from the mirror of the NVM ram block to an internal RAM buffer of the crypto driver. The resulting function name shall be set to the container associated with the Nvm BlockDescriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} / NvMReadRam

unsuccessfully

72 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*(in)* NvmBuffer The address of the buffer where the data can be read from.

*(in)*

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x17

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

BlockFromNvCallback

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* Crypto\_cfg.h

**[SWS\_Crypto\_91024]**⌈

)

NVRAM block.

Callback}/NvmInitBlockCallbackFnc

⌋(SRS\_CryptoStack\_00117, SRS\_CryptoStack\_00118)

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_ReadFrom\_<NvBlock>

const void\* NvmBuffer

<span id="page-71-0"></span>**8.4.2 Crypto\_NvBlock\_ReadFrom\_<NvBlock>**

73 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock> (

*(out)* NvmBuffer The address of the buffer where the data shall be written to

*Available via* Crypto\_cfg.h

**[SWS\_Crypto\_91025]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x18

*(in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* Crypto\_cfg.h

⌋(SRS\_CryptoStack\_00118)

**[SWS\_Crypto\_91026]**⌈

*Service* 

*Syntax*

Type

BlockToNvCallback

<span id="page-72-1"></span>**8.4.4 Crypto\_NvBlock\_Callback\_<NvBlock>**

*Name* Crypto\_<vi>\_<ai>\_NvBlock\_Callback\_<NvBlock>

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-72-0"></span>⌋(SRS\_CryptoStack\_00117, SRS\_CryptoStack\_00118)

*Service Name* Crypto\_<vi>\_<ai>\_NvBlock\_WriteTo\_<NvBlock>

void\* NvmBuffer

Std\_ReturnType Crypto\_<vi>\_<ai>\_NvBlock\_WriteTo\_<NvBlock> (

E\_OK: callback function has been processed successfully any other:

callback function has been processed unsuccessfully

This function is called by NVM to let the crypto driver copy the internal key element data to a mirror of the NVM ram block shortly before the data are written to NVM. The resulting function name shall be set to the container associated with the Nvm BlockDescriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} / NvMWriteRam

**8.4.3 Crypto\_NvBlock\_WriteTo\_<NvBlock>**

The request type (read, write, ... etc.) of the previous processed

E\_OK: callback function has been processed successfully any other: callback function has been processed unsuccessfully

This function is called from NVM to notify the crypto driver that an asynchronous

The resulting function name shall be set to the container associated with the Nvm BlockDescriptor: {CryptoNvBlock/{CryptoNvBlockDescriptorRef} /NvmSingleBlock

JobResult The request result of the previous processed block job.

74 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Description* If asynchronous job processing is configured and there are job queues, the function

The Crypto\_MainFunction() is necessary for asynchronous job processing. For

synchronous job processing providing the main function is optional.

void Crypto\_MainFunction (

is called cyclically to process queued jobs.

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Block Request

block job

single block request has been finished.

Callback}/NvmSingleBlockCallbackFnc

⌋(SRS\_CryptoStack\_00118, SRS\_CryptoStack\_00119)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* Crypto\_cfg.h

<span id="page-73-0"></span>**8.5 Scheduled functions**

**8.5.1.1 Crypto\_MainFunction**

*Service Name* Crypto\_MainFunction

)

void

**[SWS\_Crypto\_91012]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x0c

Type

*(in)*

*[hex]* 0x19

75 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

BlockStatus NvM.h Service for setting the RAM block status of a permanent RAM block

NvM\_WriteBlock NvM.h Service to copy the data of the RAM block to its corresponding NV

or the status of the explicit synchronization of a NVRAM block.

*Available via* SchM\_Crypto.h

**8.6 Expected Interfaces**

development error notification.

**8.6.2 Mandatory Interfaces**

There are no mandatory interfaces.

**8.6.3 Optional Interfaces**

**[SWS\_Crypto\_91017]**⌈

*API Function Header* 

NvM\_SetRam-

⌋()

<span id="page-74-1"></span>In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_Crypto\_00126]** ⌈ The Crypto Driver shall use an AUTOSAR DET module for

**8.6.1 Interfaces to Standard Software Modules**

*File Description*

Det\_ReportError Det.h Service to report development errors.

block.

<span id="page-74-0"></span>⌋()

<span id="page-74-2"></span>⌋()

**[]**⌈

<span id="page-74-3"></span>⌋()

76 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-75-0"></span>**9 Sequence diagrams**

n/a

77 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-76-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Crypto\_00001 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

CryptoDriverObjects 1 Container for CRYPTO Objects

CryptoKeyElements 0..1 Container for Crypto key elements CryptoKeyTypes 0..1 Container for CRYPTO key types CryptoKeys 0..1 Container for CRYPTO keys

CryptoPrimitives 0..\* Container for CRYPTO primitives

CryptoGeneral 1 Container for common configuration options

CryptoNvStorage 0..1 Container of NV block storage. Contains a collection of all NV

storage blocks used for key storage.

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [8.](#page-37-0)

*Module Description* Configuration of the Crypto (CryptoDriver) module

Crypto.

<span id="page-76-2"></span>start from zero.

**10.1.1 Crypto**

*Included Containers* 

*Module Name Crypto*

*Post-Build Variant Support* false

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-76-1"></span>Chapter 10.2 specifies additionally published information of the module Crypto.

The following chapters summarize all configuration parameters. The detailed

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

CryptoGeneral: EcucParamConfContainerDef

CryptoDriverObjects: EcucParamConfContainerDef

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElements: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyTypes: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+container

*Description* Container for common configuration options

<span id="page-77-0"></span>**10.1.2 CryptoGeneral**

*Parent Container* Crypto

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00002 :** 

*Container Name* CryptoGeneral

+container

+container

+container

+container

+container

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoNvStorage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

78 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

Crypto: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

79 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

True: API Crypto\_GetVersionInfo() is available False: API Crypto\_GetVersionInfo() is not available.

*SWS Item* **ECUC\_Crypto\_00006 :**  *Name* CryptoDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Crypto\_00040 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Crypto\_00038 :**  *Name* CryptoMainFunctionPeriod

*Description* Switches the development error detection and notification on or off. true: detection and notification is enabled. false: detection and notification is disabled

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable availability of the API

Crypto\_GetVersionInfo().

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies the period of main function Crypto\_MainFunction in seconds.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Instance ID of the crypto driver. This ID is used to discern several crypto

drivers in case more than one driver is used in the same ECU.

*Parent Container* CryptoGeneral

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

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00007 :**  *Name* CryptoVersionInfoApi *Parent Container* CryptoGeneral

*Class* 

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* CryptoInstanceId *Parent Container* CryptoGeneral

80 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Multiplicity* 1

*Class* 

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CryptoGeneral

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

the partition it is called in.

*Post-Build Variant* 

*Class* 

⌋()

⌋()

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Crypto\_00042 :**  *Name* CryptoEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maps the Crypto driver to zero or multiple ECUC partitions to make the

independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**[SWS\_Crypto\_00212]** ⌈ The Crypto Driver module shall reject configurations with

**[SWS\_Crypto\_CONSTR\_00001]** ⌈ The Crypto Driver module will operate as an independent instance in each of the partitions, means the called API will only target

*Value Configuration Class Pre-compile time* X All Variants

partition mappings which are not supported by the implementation.

modules API available in this partition. The module will operate as an

*Value Configuration Class Pre-compile time* X All Variants

81 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CryptoDevErrorDetect: EcucBooleanParamDef defaultValue = false

CryptoVersionInfoApi: EcucBooleanParamDef defaultValue = false

CryptoMainFunctionPeriod: EcucFloatParamDef

CryptoInstanceId: EcucIntegerParamDef

CryptoEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

CryptoDriverObject 0..\* Configuration of a CryptoDriverObject

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

<span id="page-80-0"></span>**10.1.3 CryptoDriverObjects**

*Parent Container* Crypto

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00003 :**  *Container Name* CryptoDriverObjects

*Description* Container for CRYPTO Objects

*Container Name Multiplicity Scope / Dependency* 

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

CryptoGeneral: EcucParamConfContainerDef AUTOSAR CP R21-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

82 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Description* Identifier of the Crypto Driver Object. The Crypto Driver Object offers

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

different crypto primitives.

CryptoDriverObjectId: EcucIntegerParamDef

CryptoPrimitiveRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoDefaultRandomPrimitiveRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> CryptoQueueSize: EcucIntegerParamDef

CryptoDriverObjectEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoDefaultRandomKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295

+reference

+reference

+parameter

+parameter

+reference

*Description* Configuration of a CryptoDriverObject

<span id="page-81-0"></span>**10.1.4 CryptoDriverObject**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_Crypto\_00008 :**  *Container Name* CryptoDriverObject *Parent Container* CryptoDriverObjects

*SWS Item* **ECUC\_Crypto\_00009 :** *Name* CryptoDriverObjectId *Parent Container* CryptoDriverObject

*Range* 0 .. 4294967295

+reference

min = 0 max = 4294967295 symbolicNameValue = true

CryptoDriverObjects: EcucParamConfContainerDef

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

AUTOSAR CP R21-11

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+destination

+destination

83 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Description* This is a reference to a primitive that configures a default random number

*Pre-compile time* X All Variants

*Description* Size of the queue in the Crypto Driver. Defines the maximum number of

*Pre-compile time* X All Variants

jobs in the Crypto Driver Object queue. If it is set to 0, queueing is disabled

CryptoDefaultRandomPrimitiveRef. The key contains key elements that

generator. If a crypto driver object needs to perform a crypto primitive that requires a random number generator, but the configuration of this primitive does not provide parameter for a random number generator, then this default random number generator shall be used (i.e. the elements of

are necessary to seed the random number generator. This element shall only be set if the primitive referenced by CryptoDefaultRandomPrimitiveRef requires a seed value.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

in the Crypto Driver Object.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This is a reference to the CryptoKey that is used by the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Crypto\_00019 :**  *Name* CryptoQueueSize *Parent Container* CryptoDriverObject

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Crypto\_00045 :**  *Name* CryptoDefaultRandomKeyRef

*Type* Reference to [ CryptoKey ]

*SWS Item* **ECUC\_Crypto\_00044 :** 

*Parent Container* CryptoDriverObject

*Name* CryptoDefaultRandomPrimitiveRef

*Parent Container* CryptoDriverObject

*Post-Build Variant* 

*Class* 

*Class* 

*Class* 

algorithm family, secondary algorithm family and algorithm mode do not

Example: The crypto driver shall generate a signature based on elliptic curve but the primitive for signature generation lacks information about a

partition referenced is a subset of the ECUC partitions where the Crypto

The CryptoPrimitive is a pre-configured container of the crypto service that

provide this information).

random number generator.

*Value Configuration Class Pre-compile time* X All Variants

driver is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maps a crypto driver object to zero or one ECUC partition. The ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Type* Reference to [ CryptoPrimitive ]

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00018 :**  *Name* CryptoPrimitiveRef *Parent Container* CryptoDriverObject

*Description* Refers to primitive in the CRYPTO.

*Type* Reference to [ CryptoPrimitive ]

shall be used.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00043 :** 

*Type* Reference to [ EcucPartition ]

*Parent Container* CryptoDriverObject

*Name* CryptoDriverObjectEcucPartitionRef

*Multiplicity Configuration* 

*Class* 

84 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

85 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

**[SWS\_Crypto\_CONSTR\_00002]** ⌈ The ECUC partitions referenced by

referenced by CryptoEcucPartitionRef.

<span id="page-84-0"></span>**10.1.5 CryptoKeys**

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Crypto\_00004 :** 

*Description* Container for CRYPTO keys

*Container Name Multiplicity Scope / Dependency*  CryptoKey 1..\* Configuration of a CryptoKey

*Container Name* CryptoKeys *Parent Container* Crypto

⌋()

⌋()

⌋()

CryptoDriverObjectEcucPartitionRef shall be a subset of the ECUC partitions

be configured for an HSM it shall be mapped to 0 or 1 ECUC partitions only.

**[SWS\_Crypto\_CONSTR\_00003]** ⌈ If the CryptoDriverObjectEcucPartitionRef shall

**[SWS\_Crypto\_CONSTR\_00004]** ⌈ If CryptoEcucPartitionRef references one or more ECUC partitions, CryptoDriverObjectEcucPartitionRef shall have a multiplicity of greater than zero and reference one or several of these ECUC partitions as well.

86 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Link time* --

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

CryptoKeyId: EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

CryptoKeyTypeRef: EcucReferenceDef

+reference +destination

CryptoKeyNvBlockRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

min = 0

+parameter

+reference

CryptoKeys: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-85-0"></span>**10.1.6 CryptoKey**

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00011 :** 

*SWS Item* **ECUC\_Crypto\_00012 :** 

*Description* Identifier of the CRYPTO Key

*Name* CryptoKeyId *Parent Container* CryptoKey

*Range* 0 .. 4294967295

*Description* Configuration of a CryptoKey

*Container Name* CryptoKey *Parent Container* CryptoKeys

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

+subContainer

AUTOSAR CP R21-11

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CryptoNvBlock: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

87 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Refers to a pointer in the CRYPTOto a CryptoKeyType. The

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the NV block where the persistent key elements of this key

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

CryptoKeyType provides the information which key elements are contained

*Value Configuration Class Pre-compile time* X All Variants

shall be stored to.

*Value Configuration Class Pre-compile time* X All Variants

in a CryptoKey.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* CryptoKey

*Scope / Dependency* scope: local

*Parent Container* CryptoKey

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-86-0"></span>**10.1.7 CryptoKeyElements**

*Parent Container* Crypto

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Crypto\_00005 :**  *Container Name* CryptoKeyElements

*Description* Container for Crypto key elements

*Container Name Multiplicity Scope / Dependency* 

CryptoKeyElement 1..\* Configuration of a CryptoKeyElement

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00020 :**  *Name* CryptoKeyTypeRef

*Type* Reference to [ CryptoKeyType ]

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00059 :**  *Name* CryptoKeyNvBlockRef

*Type* Reference to [ CryptoNvBlock ]

88 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CryptoKeyElements: EcucParamConfContainerDef

CryptoKeyElementReadAccess: EcucEnumerationParamDef

CryptoKeyElementWriteAccess:

defaultValue = false CryptoKeyElementPersist:

EcucEnumerationParamDef CRYPTO\_WA\_DENIED:

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

CryptoKeyElementAllowPartialAccess: EcucBooleanParamDef

+parameter

+parameter

+parameter

+literal

+literal

+literal

+literal

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PRIVATEKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_PRIVATEKEY\_PKCS8: EcucEnumerationLiteralDef

CryptoKeyElementId: EcucIntegerParamDef

CryptoKeyElementInitValue: EcucStringParamDef defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 4294967295 symbolicNameValue = true

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

CryptoKeyElementFormat: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

AUTOSAR CP R21-11

CryptoKeyElementSize: EcucIntegerParamDef

CRYPTO\_RA\_DENIED: EcucEnumerationLiteralDef

CRYPTO\_RA\_INTERNAL\_COPY: EcucEnumerationLiteralDef

> CRYPTO\_RA\_ALLOWED: EcucEnumerationLiteralDef

CRYPTO\_RA\_ENCRYPTED: EcucEnumerationLiteralDef

EcucBooleanParamDef defaultValue = false

EcucEnumerationLiteralDef

CRYPTO\_WA\_INTERNAL\_COPY: EcucEnumerationLiteralDef

CRYPTO\_WA\_ALLOWED: EcucEnumerationLiteralDef CRYPTO\_WA\_ENCRYPTED: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_PUBLICKEY: EcucEnumerationLiteralDef

CRYPTO\_KE\_FORMAT\_BIN\_OCTET: EcucEnumerationLiteralDef

min = 1 max = 4294967295

89 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

<span id="page-88-0"></span>**10.1.8 CryptoKeyElement**

*Configuration Parameters* 

*Multiplicity* 1

*Class* 

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CryptoKeyElement

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Crypto\_00041 :**  *Name* CryptoKeyElementFormat

*Type* EcucEnumerationParamDef

*Range* CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_- PRIVATEKEY\_PKCS8

PUBLICKEY

PRIVATEKEY

PUBLICKEY

*SWS Item* **ECUC\_Crypto\_00021 :**  *Name* CryptoKeyElementId *Parent Container* CryptoKeyElement

*Description* Identifier of the CRYPTO key element

*SWS Item* **ECUC\_Crypto\_00014 :**  *Container Name* CryptoKeyElement *Parent Container* CryptoKeyElements

*SWS Item* **ECUC\_Crypto\_00025 :** 

*Type* EcucBooleanParamDef

*Parent Container* CryptoKeyElement

*Description* Configuration of a CryptoKeyElement

*Name* CryptoKeyElementAllowPartialAccess

*Description* Enable or disable writing and reading the key element with data smaller

True: enable partial access of the key element False: disable partial access of the key element

*Pre-compile time* X All Variants

*Description* Defines the format for the key element. This is the format used to provide or extract

0x03

0x04

0x05

0x06

than the size of the element.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the key data from the driver.

CRYPTO\_KE\_FORMAT\_BIN\_IDENT\_-

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_-

CRYPTO\_KE\_FORMAT\_BIN\_RSA\_-

CRYPTO\_KE\_FORMAT\_BIN\_OCTET 0x01

CRYPTO\_KE\_FORMAT\_BIN\_SHEKEYS 0x02

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

90 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Description* Define the reading access rights of the key element through external API.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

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

*Value Configuration Class Pre-compile time* X All Variants

(i) for all non-persistent key elements, and

*Pre-compile time* X All Variants

(ii) for those persistent key elements that have never been written.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Multiplicity* 1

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

*SWS Item* **ECUC\_Crypto\_00024 :**  *Name* CryptoKeyElementReadAccess

*SWS Item* **ECUC\_Crypto\_00026 :**  *Name* CryptoKeyElementPersist *Parent Container* CryptoKeyElement

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Class* 

*Class* 

*Range* 0 .. 4294967295

CRYPTO\_RA\_DENIED = key element cannot be read from outside the Crypto

CRYPTO\_RA INTERNAL\_COPY = key element can be copied to another key

CRYPTO\_RA\_ENCRYPTED = key element can be read encrypted. E.g. SHE

dependency: The values for the enumeration types are chosen in a way that its

CRYPTO\_WA\_DENIED = key element can not be written from outside the Crypto

CRYPTO\_WA INTERNAL\_COPY = key element can be filled with another key

CRYPTO\_WA\_ENCRYPTED = key element can be written encrypted. E.g. SHE

CRYPTO\_WA\_ALLOWED = key element can be rwritten as plaintext

CRYPTO\_RA\_ALLOWED = key element can be read as plaintext

Driver

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crypto\_00022 :**  *Name* CryptoKeyElementSize *Parent Container* CryptoKeyElement

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CryptoKeyElement

*SWS Item* **ECUC\_Crypto\_00027 :**  *Name* CryptoKeyElementWriteAccess

Driver

load key.

*Type* EcucEnumerationParamDef

*Post-Build Variant* 

*Class* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  Ram-Key export.

*Range* CRYPTO\_RA\_ALLOWED 0x00

element in the same crypto driver.

CRYPTO\_RA\_DENIED 0x03 CRYPTO\_RA\_ENCRYPTED 0x01 CRYPTO\_RA\_INTERNAL\_COPY 0x02

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maximum Size size of a CRYPTO key element in bytes

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

value can be used to deduce a hierarchical access level.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Define the writing access rights of the key element through external API.

*Value Configuration Class Pre-compile time* X All Variants

element in the same crypto driver.

*Range* CRYPTO\_WA\_ALLOWED 0x00

91 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CRYPTO\_WA\_DENIED 0x03

CryptoKeyElement: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

92 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CRYPTO\_WA\_ENCRYPTED 0x01 CRYPTO\_WA\_INTERNAL\_COPY 0x02

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Crypto\_00017 :** 

*Description* Container for CRYPTO key types

*Container Name Multiplicity Scope / Dependency* 

CryptoKeyType 1..\* Configuration of a CryptoKeyType

*Container Name* CryptoKeyTypes

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

value can be used to deduce a hierarchical access level.

*Pre-compile time* X All Variants

CryptoKeyTypes: EcucParamConfContainerDef

CryptoKeyElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference +destination

*Link time* -- *Post-build time* --

dependency: The values for the enumeration types are chosen in a way that its

*Multiplicity Configuration* 

*Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-91-0"></span>**10.1.9 CryptoKeyTypes**

*Parent Container* Crypto

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CryptoKeyType: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-91-1"></span>**10.1.10 CryptoKeyType**

*SWS Item* **ECUC\_Crypto\_00030 :** 

*Container Name* CryptoKeyType

*Included Containers* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

93 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Parent Container* CryptoKeyTypes

*SWS Item* **ECUC\_Crypto\_00031 :**  *Name* CryptoKeyElementRef *Parent Container* CryptoKeyType

*Configuration Parameters* 

*Multiplicity* 1..\*

*Scope / Dependency* scope: local

<span id="page-92-0"></span>**10.1.11 CryptoPrimitives**

*Parent Container* Crypto

CryptoPrimitiveAlgorithmFamilyCusto

CryptoPrimitiveAlgorithmModeCustom 0..\*

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Crypto\_00032 :** 

*Description* Container for CRYPTO primitives

*Container Name Multiplicity Scope / Dependency* 

CryptoPrimitive 0..\* Configuration of a CryptoPrimitive

0..\*

*Container Name* CryptoPrimitives

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*Class* 

m

*Description* Configuration of a CryptoKeyType

*Type* Reference to [ CryptoKeyElement ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Refers to a pointer in the CRYPTOCrypto Key Element, which holds the

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Container of custom algorithm family values.

Container of custom algorithm family values.

The container name serves as a symbolic name for the identifier of the custom algorithm family type.

The container name serves as a symbolic name for the identifier of the custom algorithm family type.

*Link time* -- *Post-build time* --

data of the crypto key element.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRYPTO\_MACVERIFY: EcucEnumerationLiteralDef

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

CRYPTO\_SIGNATUREVERIFY: EcucEnumerationLiteralDef

CRYPTO\_ENCRYPT: EcucEnumerationLiteralDef

CRYPTO\_AEADENCRYPT: EcucEnumerationLiteralDef

CRYPTO\_HASH: EcucEnumerationLiteralDef

CRYPTO\_RANDOMGENERATE: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

CRYPTO\_SIGNATUREGENERATE: EcucEnumerationLiteralDef

CRYPTO\_KEYEXCHANGECALCSECRET: EcucEnumerationLiteralDef

CRYPTO\_KEYEXCHANGECALCPUBVAL: EcucEnumerationLiteralDef

94 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitiveService: EcucEnumerationParamDef

> CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef

CryptoPrimitiveSupportContext: EcucBooleanParamDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Crypto\_00033 :** 

*Description* Configuration of a CryptoPrimitive

*Container Name* CryptoPrimitive *Parent Container* CryptoPrimitives

<span id="page-93-0"></span>**10.1.12 CryptoPrimitive**

lowerMultiplicity = 1 upperMultiplicity = \*

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

AUTOSAR CP R21-11

CRYPTO\_MACGENERATE: EcucEnumerationLiteralDef

CRYPTO\_DECRYPT: EcucEnumerationLiteralDef

CRYPTO\_KEYSETVALID: EcucEnumerationLiteralDef

CRYPTO\_RANDOMSEED: EcucEnumerationLiteralDef

CRYPTO\_AEADDECRYPT: EcucEnumerationLiteralDef

CRYPTO\_KEYGENERATE:

CRYPTO\_KEYSETINVALID: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef CRYPTO\_KEYDERIVE:

+literal

+literal

+literal

+literal

+literal

+literal

+literal

95 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Determines the algorithm family used for the crypto service

CRYPTO\_ALGOFAM\_PADDING\_-

CRYPTO\_ALGOFAM\_PADDING\_PKCS7 -- CRYPTO\_ALGOFAM\_PBKDF2 -- CRYPTO\_ALGOFAM\_POLY1305 -- CRYPTO\_ALGOFAM\_RIPEMD160 -- CRYPTO\_ALGOFAM\_RNG -- CRYPTO\_ALGOFAM\_RSA -- CRYPTO\_ALGOFAM\_SHA1 -- CRYPTO\_ALGOFAM\_SHA2\_224 -- CRYPTO\_ALGOFAM\_SHA2\_256 -- CRYPTO\_ALGOFAM\_SHA2\_384 -- CRYPTO\_ALGOFAM\_SHA2\_512 -- CRYPTO\_ALGOFAM\_SHA2\_512\_224 -- CRYPTO\_ALGOFAM\_SHA2\_512\_256 -- CRYPTO\_ALGOFAM\_SHA3\_224 -- CRYPTO\_ALGOFAM\_SHA3\_256 -- CRYPTO\_ALGOFAM\_SHA3\_384 -- CRYPTO\_ALGOFAM\_SHA3\_512 -- CRYPTO\_ALGOFAM\_SHAKE128 -- CRYPTO\_ALGOFAM\_SHAKE256 --

--

ONEWITHZEROS

CRYPTO\_ALGOFAM\_AES -- CRYPTO\_ALGOFAM\_BLAKE\_1\_256 -- CRYPTO\_ALGOFAM\_BLAKE\_1\_512 -- CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 -- CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 -- CRYPTO\_ALGOFAM\_BRAINPOOL -- CRYPTO\_ALGOFAM\_CHACHA -- CRYPTO\_ALGOFAM\_CUSTOM -- CRYPTO\_ALGOFAM\_DH -- CRYPTO\_ALGOFAM\_DRBG -- CRYPTO\_ALGOFAM\_ECCANSI -- CRYPTO\_ALGOFAM\_ECCNIST -- CRYPTO\_ALGOFAM\_ECCSEC -- CRYPTO\_ALGOFAM\_ECDH -- CRYPTO\_ALGOFAM\_ECDSA -- CRYPTO\_ALGOFAM\_ED25519 -- CRYPTO\_ALGOFAM\_EEA3 -- CRYPTO\_ALGOFAM\_EIA3 -- CRYPTO\_ALGOFAM\_FIPS186 -- CRYPTO\_ALGOFAM\_HKDF -- CRYPTO\_ALGOFAM\_KDFX963 -- CRYPTO\_ALGOFAM\_NOT\_SET --

*Range* CRYPTO\_ALGOFAM\_3DES --

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*SWS Item* **ECUC\_Crypto\_00035 :**  *Name* CryptoPrimitiveAlgorithmFamily

*Type* EcucEnumerationParamDef

*Parent Container* CryptoPrimitive

*Class* 

96 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

--

--

CRYPTO\_ALGOFAM\_SIPHASH -- CRYPTO\_ALGOFAM\_SM2 -- CRYPTO\_ALGOFAM\_SM3 -- CRYPTO\_ALGOFAM\_X25519 --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Determines the algorithm mode used for the crypto service

CRYPTO\_ALGOMODE\_RSAES\_-

CRYPTO\_ALGOMODE\_RSASSA\_-

CRYPTO\_ALGOMODE\_RSASSA\_PSS -- CRYPTO\_ALGOMODE\_SIPHASH\_2\_4 -- CRYPTO\_ALGOMODE\_SIPHASH\_4\_8 -- CRYPTO\_ALGOMODE\_XTS --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

PKCS1\_v1\_5

PKCS1\_v1\_5

scope: local

CRYPTO\_ALGOMODE\_20ROUNDS -- CRYPTO\_ALGOMODE\_8ROUNDS -- CRYPTO\_ALGOMODE\_CBC -- CRYPTO\_ALGOMODE\_CFB -- CRYPTO\_ALGOMODE\_CMAC -- CRYPTO\_ALGOMODE\_CTR -- CRYPTO\_ALGOMODE\_CTRDRBG -- CRYPTO\_ALGOMODE\_CUSTOM -- CRYPTO\_ALGOMODE\_ECB -- CRYPTO\_ALGOMODE\_GCM -- CRYPTO\_ALGOMODE\_GMAC -- CRYPTO\_ALGOMODE\_HMAC -- CRYPTO\_ALGOMODE\_NOT\_SET -- CRYPTO\_ALGOMODE\_OFB -- CRYPTO\_ALGOMODE\_PXXXR -- CRYPTO\_ALGOMODE\_RSAES\_OAEP --

*Range* CRYPTO\_ALGOMODE\_12ROUNDS --

scope: local

*SWS Item* **ECUC\_Crypto\_00036 :**  *Name* CryptoPrimitiveAlgorithmMode

*Type* EcucEnumerationParamDef

*Parent Container* CryptoPrimitive

*Multiplicity* 1..\*

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  *Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

97 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Crypto\_00037 :** 

*Type* EcucEnumerationParamDef

*Parent Container* CryptoPrimitive

*Multiplicity* 1..\*

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Name* CryptoPrimitiveAlgorithmSecondaryFamily

*Range* CRYPTO\_ALGOFAM\_3DES --

*Description* Determines the algorithm secondary family used for the crypto service

CRYPTO\_ALGOFAM\_AES -- CRYPTO\_ALGOFAM\_BLAKE\_1\_256 -- CRYPTO\_ALGOFAM\_BLAKE\_1\_512 -- CRYPTO\_ALGOFAM\_BLAKE\_2s\_256 -- CRYPTO\_ALGOFAM\_BLAKE\_2s\_512 -- CRYPTO\_ALGOFAM\_BRAINPOOL -- CRYPTO\_ALGOFAM\_CHACHA -- CRYPTO\_ALGOFAM\_CUSTOM -- CRYPTO\_ALGOFAM\_DRBG -- CRYPTO\_ALGOFAM\_ECCANSI -- CRYPTO\_ALGOFAM\_ECCNIST -- CRYPTO\_ALGOFAM\_ECCSEC -- CRYPTO\_ALGOFAM\_ED25519 -- CRYPTO\_ALGOFAM\_FIPS186 -- CRYPTO\_ALGOFAM\_NOT\_SET --

CRYPTO\_ALGOFAM\_PADDING\_-

CRYPTO\_ALGOFAM\_PADDING\_PKCS7 -- CRYPTO\_ALGOFAM\_POLY1305 -- CRYPTO\_ALGOFAM\_RIPEMD160 -- CRYPTO\_ALGOFAM\_RNG -- CRYPTO\_ALGOFAM\_RSA -- CRYPTO\_ALGOFAM\_SHA1 -- CRYPTO\_ALGOFAM\_SHA2\_224 -- CRYPTO\_ALGOFAM\_SHA2\_256 -- CRYPTO\_ALGOFAM\_SHA2\_384 -- CRYPTO\_ALGOFAM\_SHA2\_512 -- CRYPTO\_ALGOFAM\_SHA2\_512\_224 -- CRYPTO\_ALGOFAM\_SHA2\_512\_256 -- CRYPTO\_ALGOFAM\_SHA3\_224 -- CRYPTO\_ALGOFAM\_SHA3\_256 -- CRYPTO\_ALGOFAM\_SHA3\_384 -- CRYPTO\_ALGOFAM\_SHA3\_512 -- CRYPTO\_ALGOFAM\_SHAKE128 -- CRYPTO\_ALGOFAM\_SHAKE256 -- CRYPTO\_ALGOFAM\_SIPHASH -- CRYPTO\_ALGOFAM\_X25519 --

--

ONEWITHZEROS

98 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Description* Reference to a customer specific algorithm family custom container

*Type* Reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*SWS Item* **ECUC\_Crypto\_00034 :**  *Name* CryptoPrimitiveService

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crypto\_00053 :**  *Name* CryptoPrimitiveSupportContext

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Crypto\_00050 :** 

*Parent Container* CryptoPrimitive

*Multiplicity* 0..1

*Default value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CryptoPrimitive

*Multiplicity* 0..\*

*Description* Determines the crypto service used for defining the capabilities

CRYPTO\_AEADENCRYPT 0x05 CRYPTO\_DECRYPT 0x04 CRYPTO\_ENCRYPT 0x03 CRYPTO\_HASH 0x00 CRYPTO\_KEYDERIVE 0x0E CRYPTO\_KEYEXCHANGECALCPUBVAL 0x0F CRYPTO\_KEYEXCHANGECALCSECRET 0x10 CRYPTO\_KEYGENERATE 0x0D CRYPTO\_KEYSETINVALID 0x14 CRYPTO\_KEYSETVALID 0x13 CRYPTO\_MACGENERATE 0x01 CRYPTO\_MACVERIFY 0x02 CRYPTO\_RANDOMGENERATE 0x0B CRYPTO\_RANDOMSEED 0x0C CRYPTO\_SIGNATUREGENERATE 0x07 CRYPTO\_SIGNATUREVERIFY 0x8

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Configures if the crypto primitive supports to store or restore context data

*Pre-compile time* X All Variants

of the workspace. Since this option is vulnerable to security, it shall only

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

set to TRUE if absolutely needed.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* CryptoPrimitiveAlgorithmFamilyCustomRef

*Multiplicity Configuration Pre-compile time* X All Variants

*Range* CRYPTO\_AEADDECRYPT 0x06

*Parent Container* CryptoPrimitive

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

99 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Class Link time* --

*Scope / Dependency* scope: local

*Parent Container* CryptoPrimitive

*Multiplicity* 0..\*

*Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Crypto\_00051 :** 

*SWS Item* **ECUC\_Crypto\_00052 :** 

*Parent Container* CryptoPrimitive

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity Configuration* 

*No Included Containers* 

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to a customer specific algorithm mode custom container

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Scope / Dependency* dependency: This reference is only needed if the driver also supports

*Description* Reference to a customer specific algorithm family custom container

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: This reference is only needed if the driver also supports custom specific features for PrimitiveAlgorithmFamily for the specific

custom specific features for PrimitiveAlgorithmMode for the specific

dependency: This container is only needed if the driver also supports custom specific features for PrimitiveSecondaryAlgorithmFamily for the

*Value Configuration Class Pre-compile time* X All Variants

*Name* CryptoPrimitiveAlgorithmModeCustomRef

CryptoPrimitiveService.

*Type* Reference to [ CryptoPrimitiveAlgorithmModeCustom ]

CryptoPrimitiveService.

*Name* CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef

*Type* Reference to [ CryptoPrimitiveAlgorithmFamilyCustom ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

specific CryptoPrimitiveService.

*Value Configuration Class Pre-compile time* X All Variants

min = 128 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

CryptoPrimitiveAlgorithmModeCustomId: EcucIntegerParamDef

CryptoPrimitiveAlgorithmSecondaryFamilyCustomRef: EcucReferenceDef

+parameter

lowerMultiplicity = 0 upperMultiplicity = \*

> min = 128 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

The container name serves as a symbolic name for the identifier of the

100 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

Container of custom algorithm family values.

custom algorithm family type.

CryptoPrimitiveAlgorithmFamilyCustom: EcucParamConfContainerDef

+destination +destination

lowerMultiplicity = 0 upperMultiplicity = \*

CryptoPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +reference

CryptoPrimitiveAlgorithmFamilyCustomRef: EcucReferenceDef

+reference

CryptoPrimitiveAlgorithmModeCustomRef: EcucReferenceDef

+reference

+destination

<span id="page-99-0"></span>**10.1.13 CryptoPrimitiveAlgorithmFamilyCustom**

*Container Name* CryptoPrimitiveAlgorithmFamilyCustom

*Name* CryptoPrimitiveAlgorithmFamilyCustomId *Parent Container* CryptoPrimitiveAlgorithmFamilyCustom *Description* The custom value of this algorithm family

*SWS Item* **ECUC\_Crypto\_00046 :** 

*SWS Item* **ECUC\_Crypto\_00047 :** 

*Parent Container* CryptoPrimitives

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Range* 128 .. 254

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CryptoPrimitives: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CryptoPrimitiveAlgorithmModeCustom: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R21-11

CryptoPrimitiveAlgorithmFamilyCustomId: EcucIntegerParamDef

101 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Pre-compile time* X All Variants

shall be fixed over updates and lifetime of the driver.

Container of custom algorithm family values.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

is fixed over updates and lifetime of the driver.

custom algorithm family type.

dependency: The CustomIds are used to distinguish the different custom algorithm family. Thus, every designated family shall have a unique ID that

The container name serves as a symbolic name for the identifier of the

dependency: The CustomIds are used to distinguish the different custom algorithm mode. Thus, every designated mode shall have a unique ID that

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-100-0"></span>**10.1.14 CryptoPrimitiveAlgorithmModeCustom**

*Container Name* CryptoPrimitiveAlgorithmModeCustom

*Name* CryptoPrimitiveAlgorithmModeCustomId *Parent Container* CryptoPrimitiveAlgorithmModeCustom *Description* The custom value of this algorithm mode

*SWS Item* **ECUC\_Crypto\_00048 :** 

*SWS Item* **ECUC\_Crypto\_00049 :** 

*Parent Container* CryptoPrimitives

*Multiplicity Configuration* 

*No Included Containers* 

*Description* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*No Included Containers* 

*Range* 128 .. 254

*Scope / Dependency* scope: local

<span id="page-100-1"></span>**10.1.15 CryptoNvStorage**

*SWS Item* **ECUC\_Crypto\_00054 :** 

*Scope / Dependency* scope: local

*Class* 

102 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Container Name* CryptoNvStorage

*Description* Container of NV block storage. Contains a collection of all NV storage

blocks used for key storage.

CryptoNvBlock 1..\* Container to configure key storage in NVM

CryptoNvBlockDescriptorRef: EcucReferenceDef

CryptoNvBlockFailedRetries: EcucIntegerParamDef

requiresSymbolicNameValue = true

CryptoNvBlockProcessing: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

*SWS Item* **ECUC\_Crypto\_00055 :** 

*SWS Item* **ECUC\_Crypto\_00057 :**  *Name* CryptoNvBlockFailedRetries

*Type* EcucIntegerParamDef

*Description* Container to configure key storage in NVM

*Description* Number of retries to request an NVM service operation.

*Container Name* CryptoNvBlock *Parent Container* CryptoNvStorage

*Parent Container* CryptoNvBlock

<span id="page-101-0"></span>**10.1.16 CryptoNvBlock**

*Configuration Parameters* 

*Multiplicity* 0..1

+reference

+parameter

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* Crypto

*Configuration Parameters*

*Included Containers* 

CryptoNvStorage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CryptoNvBlock: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

AUTOSAR CP R21-11

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

+destination

+literal

+literal

*(from Nvm)*

CRYPTO\_NV\_BLOCK\_DEFERRED: EcucEnumerationLiteralDef

CRYPTO\_NV\_BLOCK\_IMMEDIATE: EcucEnumerationLiteralDef

103 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Selects the operation mode when an NV block shall be updated.

CRYPTO\_NV\_BLOCK\_IMMEDIATE 0x02

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* CRYPTO\_NV\_BLOCK\_DEFERRED 0x01

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* CryptoNvBlock

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Crypto\_00058 :**  *Name* CryptoNvBlockProcessing

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crypto\_00056 :**  *Name* CryptoNvBlockDescriptorRef

*Description* Reference to an NvM block descriptor

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* CryptoNvBlock

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Default value* -- *Multiplicity Configuration* 

*Class* 

104 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_KDFX963: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCANSI: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCSEC: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

AUTOSAR CP R21-11

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECDH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM3: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SM2: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_EEA3: EcucEnumerationLiteralDef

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

+literal

CRYPTO\_ALGOFAM\_ECDSA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_HKDF: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_DRBG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

+literal

+literal

+literal

105 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CryptoPrimitiveAlgorithmFamily: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE128: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RIPEMD160: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_512: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

AUTOSAR CP R21-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA1: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_384: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA3\_224: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_EIA3: EcucEnumerationLiteralDef

106 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

CRYPTO\_ALGOFAM\_SHA3\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_X25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_POLY1305: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_PADDING\_ONEWITHZEROS: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_SHA3\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHAKE256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_3DES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_1\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CHACHA: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SIPHASH: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_CUSTOM: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_RSA: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CRYPTO\_ALGOFAM\_ED25519: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BRAINPOOL: EcucEnumerationLiteralDef

> CRYPTO\_ALGOFAM\_RNG: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_ECCNIST: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_BLAKE\_2s\_256: EcucEnumerationLiteralDef

CryptoPrimitiveAlgorithmSecondaryFamily: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = \*

+literal +literal

AUTOSAR CP R21-11

CRYPTO\_ALGOFAM\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_224: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_FIPS186: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOFAM\_PADDING\_PKCS7: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_AES: EcucEnumerationLiteralDef

CRYPTO\_ALGOFAM\_SHA2\_512\_256: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_NOT\_SET: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_ECB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CBC: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_OFB: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_CTR: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_GCM: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_XTS: EcucEnumerationLiteralDef

CRYPTO\_ALGOMODE\_RSAES\_OAEP: EcucEnumerationLiteralDef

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

CRYPTO\_ALGOMODE\_RSAES\_PKCS1\_v1\_5: EcucEnumerationLiteralDef

> CRYPTO\_ALGOMODE\_PXXXR: EcucEnumerationLiteralDef

107 of 107 Document ID 807: AUTOSAR\_SWS\_CryptoDriver

Additional module-specific published parameters are listed below if applicable.

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

CryptoPrimitiveAlgorithmMode: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = \*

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

<span id="page-106-0"></span>**10.2Published Information**