Changed pubValueLengthPtr into

CRYPTO\_E\_QUEUE\_FULL from

Added CRYPTO\_CUSTOM service

CRYPTO\_E\_PARAM\_HANDLE to

CryIf\_RandomSeed() are always

 Improve structure of error handling Improve flexibility of crypto stack for

 Clarifications on requirements, API and configuration parameters Add functionality for key status

CRYIF\_E\_PARAM\_HANDLE Removed return values after

publicValueLengthPtr

SWS\_CryIf\_91003

reporting Det errors

synchronous

multi core

Minor changes

Clarify key ID handling

Final to published

Remove certificate handling

 Cleanup of DET and return errors Changed Document Status from

CryIf\_KeyGenerate() and

Removed

Updated

Minor changes

1 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Document Title** Specification of Crypto

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11 AUTOSAR

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 806

Interface

**Document Change History**

Remove secure counter

functions.

in crypto driver.

Initial Release

in asynchronous mode

Align return values of interface

Support source and destination

buffers for crypto operations located

Support key management operation

minor corrections, clarifications and

editorial changes; For details please refer to the ChangeDocumentation

2 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

3 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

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

6 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-5-0"></span>**1 Introduction and functional overview**

Interface.

AUTOSAR Basic Software Module Crypto Interface (CRYIF).

This specification specifies the functionality, API and the configuration of the

The Crypto Interface module is located between the low level Crypto solutions (Crypto Driver [\[4\]](#page-8-4) and SW-based CDD) and the upper service layer (Crypto Service Manager [\[5\]\)](#page-8-5). It represents the interface to the services of the Crypto Driver(s) for the

upper service layer. An AUTOSAR Layered View can be found in [Figure 7.1.](#page-13-2)

The Crypto Interface module provides a unique interface to manage different Crypto HW and SW solutions like HSM, SHE or SW-based CDD. Thus, multiple underlying internal and external Crypto HW as well as SW solutions can be utilized by the

Crypto Service Manager module based on a mapping scheme maintained by Crypto

7 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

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

operations.

Crypto Driver.

algorithm.

Key A Key can be referenced by a job in the Csm.

Key Type A key type consists of references to key elements.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

different memory area (both NV and RAM area). Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Job A 'Job' is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a reference channel. Crypto Primitive A crypto primitive is an instance of a configured cryptographic

Operation An operation of a crypto primitive declares what part of the crypto

input data.

calculations.

*Abbreviation / Acronym:*

The glossary below includes acronyms and abbreviations relevant to the Crypto

A Crypto Driver Object is an instance of a crypto module (hardware or software), which is able to perform one or more different crypto

In the Crypto Driver, the key references a specific key type.

It can also be used to configure the behavior of the key

The key types are typically pre-configured by the vendor of the

management functions. Key elements from different keys have

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive, and it shall cancel all previous requests. UPDATE Operation indicates, that the crypto primitive expect

FINISH Operation indicates, that after this part all data are fed

completely and the crypto primitive can finalize the

Interface module that are not included in the AUTOSAR glossary [\[7\].](#page-8-6)

It is also possible to perform more than one operation at once by concatenating the corresponding bits of the operation mode

realized in a Crypto Driver Object. Among others it refers to a functionality provided by the CSM to the application, the concrete underlining 'algorithm family' (e.g. AES, MD5, RSA, ...), and a

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

> The job is not processed immediately when calling a corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

The job is processed immediately when calling a corresponding function. When the function returns, a

document: A service is a type of operation that has a published specification of interface and behavior, involving a contract between

Primitive A 'Primitive' is an instance of a configured cryptographic algorithm

Priority The priority of a job defines the importance of it. The higher the

result will be available. Service A 'Service' shall be understood as defined in the TR\_Glossary

the provider of the capability and the potential clients.

'algorithmmode' (e.g. ECB, CBC, ...).

argument.

configuration. Processing Indicates the kind of job processing.

> Asynchro nous

Synchron

ous

8 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

9 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-8-7) shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_CP\_SRS\_BSWGeneral.pdf

AUTOSAR\_CP\_SWS\_BSWGeneral.pdf

<span id="page-8-5"></span>[5] AUTOSAR Specification of Crypto Service Manager AUTOSAR\_CP\_SWS\_CryptoServiceManager.pdf

[6] AUTOSAR Requirements on Crypto Modules AUTOSAR\_CP\_SRS\_CryptoStack.pdf

AUTOSAR\_FO\_TR\_Glossary

**3.3 Related specification**

<span id="page-8-2"></span>**3.2 Related standards and norms**

[\[3\],](#page-8-7) which is also valid for Crypto Interface.

required specification for Crypto Interface.

<span id="page-8-3"></span>[8] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-8-4"></span>[4] AUTOSAR Specification of Crypto Driver AUTOSAR\_CP\_SWS\_CryptoDriver.pdf

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-7"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

<span id="page-8-6"></span>[7] Glossary

10 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-9-0"></span>**4 Constraints and assumptions**

in the Crypto Driver specification [\[4\].](#page-8-4)

**4.2 Applicability to car domains**

<span id="page-9-2"></span>the same interface above.

are to be used.

The Crypto Interface is specifically designed to operate with one or multiple underlying Crypto Drivers. Several Crypto Driver modules covering different HW processing units or cores are represented by just one generic interface as specified

Any software based Crypto Driver shall be implemented as a CDD represented by

The Crypto Interface can be used for all domain applications when security features

<span id="page-9-1"></span>**4.1 Limitations**

11 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-10-0"></span>**5 Dependencies to other modules**

returned back to the CSM by the CRYIF.

Crypto Drivers.

<span id="page-10-2"></span>**5.1 File structure**

**5.1.1 Code file structure**

specification completely.

that contains the entire CRYIF code.

⌋()

<span id="page-10-1"></span>⌋()

⌋()

⌋()

**[SWS\_CryIf\_00001]** ⌈The Crypto Interface (CRYIF) shall be able to be called by the Crypto Service Manager (CSM), and forward its service requests to the underlying

**[SWS\_CryIf\_00002]** ⌈The CRYIF shall be able to access the underlying Crypto Drivers to calculate results with their cryptographic services. These results shall be

**[SWS\_CryIf\_00003]** ⌈ The code file structure shall not be defined within this

**[SWS\_CryIf\_00004]** ⌈ The code file structure shall contain one source file CryIf.c,

12 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00360 AUTOSAR Basic

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have

SRS\_CryptoStack\_00034 The Crypto Interface

be void

**Requirement Description Satisfied by**

SWS\_CryIf\_91000

SWS\_CryIf\_91000

SWS\_CryIf\_91013

SWS\_CryIf\_91013

SWS\_CryIf\_91001

SWS\_CryIf\_91000

SWS\_CryIf\_00014, SWS\_CryIf\_00017, SWS\_CryIf\_00027, SWS\_CryIf\_00028, SWS\_CryIf\_00029, SWS\_CryIf\_00049, SWS\_CryIf\_00050, SWS\_CryIf\_00052, SWS\_CryIf\_00053, SWS\_CryIf\_00056, SWS\_CryIf\_00057, SWS\_CryIf\_00059, SWS\_CryIf\_00060, SWS\_CryIf\_00062, SWS\_CryIf\_00063, SWS\_CryIf\_00064, SWS\_CryIf\_00068, SWS\_CryIf\_00069, SWS\_CryIf\_00070, SWS\_CryIf\_00071, SWS\_CryIf\_00073, SWS\_CryIf\_00074, SWS\_CryIf\_00076, SWS\_CryIf\_00077, SWS\_CryIf\_00082, SWS\_CryIf\_00083, SWS\_CryIf\_00084, SWS\_CryIf\_00085, SWS\_CryIf\_00086, SWS\_CryIf\_00090, SWS\_CryIf\_00091, SWS\_CryIf\_00092, SWS\_CryIf\_00094, SWS\_CryIf\_00107, SWS\_CryIf\_00108, SWS\_CryIf\_00110, SWS\_CryIf\_00111, SWS\_CryIf\_00112, SWS\_CryIf\_00113, SWS\_CryIf\_00115, SWS\_CryIf\_00116, SWS\_CryIf\_00117,

Module shall be able to initialize variables and hardware in a separate initialization function

functions implemented by AUTOSAR Basic Software Modules shall

Software Modules callback functions shall avoid return types other than void if possible

Software Modules callback functions are allowed to have parameters

provide a function to read out the version information of a dedicated module implementation

configuration structure as single parameter

shall report detected development errors to the Default Error Tracer

a pointer to a

SWS\_CryIf\_00118, SWS\_CryIf\_00119, SWS\_CryIf\_00121, SWS\_CryIf\_00122, SWS\_CryIf\_00129, SWS\_CryIf\_00130, SWS\_CryIf\_00131, SWS\_CryIf\_00139

SWS\_CryIf\_00009

SWS\_CryIf\_91020

SWS\_CryIf\_91019

SRS\_CryptoStack\_00086 The CSM module shall

SRS\_CryptoStack\_00095 The Crypto Driver

SWS\_BSW\_00050 Check parameters

distinguish between

module shall strictly separate error and status information

passed to Initialization

error types

functions

13 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

14 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Figure 7.1: AUTOSAR Layered View with Crypto-Interface**

In a setup with a distributed CSM and Crypto drivers assigned to different partitions, the CryIf APIs will be used in different partitions. Nevertheless, CryIf shall stay a pure

[**SWS\_CryIf\_00144**] ⌈ *The CryIf module shall apply appropriate mechanisms to allow* 

forwarding component and not care about execution contexts anyway, means it

[**SWS\_CryIf\_00145**] ⌈ *The CryIf module shall forward a call in the context of the* 

simply forwards a request in the context of the original caller.

<span id="page-13-0"></span>**7 Functional specification**

realized in hardware or software.

<span id="page-13-2"></span><span id="page-13-1"></span>**7.1 Multicore**

⌋()

⌋()

*original caller.*

*calls of its APIs from any partition.*

process multiple crypto tasks at the same time.

The Crypto Interface is located between the Crypto Service Manager and the underlying crypto drivers and is the unique interface to access cryptographic

the crypto drivers and provides a unique interface to manage different crypto hardware and software solutions. The Abstraction Layer encapsulates different

implementation is independent from the underlying Crypto Drivers which can be

Also it ensures the concurrent access to crypto services to enable the possibility to

mechanisms of hardware and software access, so the Crypto Interface

operations for all upper layers (BSW). The Crypto Interface is also the only user of

15 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-14-0"></span>**7.2 Error classification**

may occur in BSW modules.

**7.2.1 Development Errors**

**[SWS\_CryIf\_00009]**⌈

elements size.

<span id="page-14-2"></span>⌋(SRS\_CryptoStack\_00086)

<span id="page-14-3"></span>There are no runtime errors.

<span id="page-14-4"></span>There are no transient faults.

**7.2.4 Production Errors**

There are no production errors.

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-14-1"></span>the respective subsections below.

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API request called before initialisation of CRYIF module. CRYIF\_E\_UNINIT 0x00

Initialisation of CRYIF module failed. CRYIF\_E\_INIT\_FAILED 0x01

API request called with invalid parameter (out of range). CRYIF\_E\_PARAM\_HANDLE 0x03

API request called with invalid parameter (invalid value). CRYIF\_E\_PARAM\_VALUE 0x04

API request called with invalid parameter (null pointer). CRYIF\_E\_PARAM\_

Source key element size does not match the target key

AUTOSAR CP R23-11

*value*

POINTER 0x02

MISMATCH 0x05

CRYIF\_E\_KEY\_SIZE\_

16 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

This chapter describes general error detection that applies to more than one specific

CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE,

CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM, the parameters job-

>jobPrimitiveInputOutput->targetCryIfKeyId shall be checked if it is in

**[SWS\_CryIf\_00141]** ⌈ If the parameter job->jobPrimitiveInfo- >primitiveInfo->service is either set to CRYPTO\_KEYSETVALID,

>jobPrimitiveInputOutput->cryIfKeyId and, if applicable, job-

If keys are out of range it shall report CRYIF\_E\_PARAM\_HANDLE to DET in

CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL,

**[SWS\_CryIf\_00143]** ⌈ If a job is called and the parameter job-

CRYPTO\_RANDOMGENERATE, CRYPTO\_SIGNATUREGENERATE,

>jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_MACGENERATE, CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT, CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT,

CRYPTO\_SIGNATUREVERIFY or CRYPTO\_CUSTOM, the parameter job- >jobPrimitiveInfo->cryIfKeyId shall be checked if it is in valid range. If keys are out of range it shall report CRYIF\_E\_PARAM\_HANDLE to DET in

development mode, otherwise return E\_NOT\_OK.

development mode, otherwise return E\_NOT\_OK.

<span id="page-15-0"></span>**7.2.5 Extended Production Errors**

**7.3 Error detection**

functions.

valid range.

⌋()

⌋()

<span id="page-15-1"></span>There are no extended production errors.

17 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

It should be noted, that the Crypto Stack API uses the key element index definition

<span id="page-16-0"></span>**8 API specification**

<span id="page-16-1"></span>**8.1 Imported types** 

**[SWS\_CryIf\_91023]**⌈

Csm

Std

⌋()

In this chapter, all types included from the following files are listed:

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

Rte\_Csm\_Type.h Crypto\_ResultType

Std\_Types.h Std\_ReturnType

from the CSM module (see SWS\_Csm\_00122).

Std\_Types.h Std\_VersionInfoType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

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

ERROR 0x0E Custom processing failed.

CRYPTO\_E\_KEY\_NOT\_AVAILABLE is meant to indicate that the key has been programmed before but cannot be accessed at the moment (for instance it is temporarily not accessible, e.g. when the key is disabled due to debugger

CRYPTO\_E\_KEY\_EMPTY is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to

the random number generator is exhausted

required key element is not available.

18 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-17-0"></span>**8.2 Type Definitions**

**[SWS\_CryIf\_91020]**⌈

*Range*

*Description* --

*Available* 

Note:

<span id="page-17-1"></span>**8.2.1 Extension to Std\_ReturnType**

CRYPTO\_E\_ENTROPY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_NOT\_

CRYPTO\_E\_KEY\_SIZE\_

CRYPTO\_E\_JOB\_

CRYPTO\_E\_KEY\_

connection or parameters are wrong).

use a key that has not been initialized".)

*via* Crypto\_GeneralTypes.h

⌋(SRS\_CryptoStack\_00095)

CRYPTO\_E\_CUSTOM\_

19 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

const CryIf\_ConfigType\* configPtr

*Comment* The content of the configuration data structure is implementation

<span id="page-18-0"></span>**8.2.2 CryIf\_ConfigType**

*Name* CryIf\_ConfigType

implementation specific

specific.

<span id="page-18-2"></span>This is a list of functions provided for upper layer modules.

)

void CryIf\_Init (

*Parameters (in)* configPtr Pointer to a selected configuration structure

*Description* Configuration data structure of CryIf module

*Type* --

**[SWS\_CryIf\_91118]**⌈

*Kind* Structure

*Elements*

*Available* 

<span id="page-18-1"></span>⌋()

*via* CryIf.h

**8.3.1 General API**

**8.3.1.1 CryIf\_Init [SWS\_CryIf\_91000]**⌈

*Syntax*

**8.3 Function definitions**

*Service Name* CryIf\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

20 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**[SWS\_CryIf\_00017]** ⌈ If development error detection for the CRYIF module is

*Description* Initializes the CRYIF module.

report CRYIF\_E\_INIT\_FAILED to the DET.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

and data structures of the CRYIF including flags and buffers.

*Description* Returns the version information of this module.

enabled: The function CryIf\_GetVersionInfo shall report

void CryIf\_GetVersionInfo (

**[SWS\_CryIf\_91019]** ⌈ The Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set

**[SWS\_CryIf\_00014]** ⌈ If the initialization of the CRYIF module fails, the CRYIF shall

**[SWS\_CryIf\_00015]** ⌈ The service CryIf\_Init() shall initialize the global variables

Std\_VersionInfoType\* versioninfo

*Parameters (in)* versioninfo Pointer to where to store the version information of this module.

*Available via* CryIf.h

pointer value.

⌋ ( )

*Syntax*

⌋ (SWS\_BSW\_00050)

to null pointer value.

⌋ (SRS\_CryptoStack\_00034)

**8.3.1.2 CryIf\_GetVersionInfo**

*Service Name* CryIf\_GetVersionInfo

)

**[SWS\_CryIf\_91001]**⌈

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CryIf.h

⌋(SRS\_BSW\_00407)

*Return value* void --

21 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

because the key is not available

key element extraction is not allowed

*(inout)* job Pointer to the configuration of the job. Contains structures with user and primitive relevant information.

> CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key is not valid CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key element

> CRYPTO\_E\_KEY\_READ\_FAIL: The service request failed, because

CRYPTO\_E\_KEY\_WRITE\_FAIL: The service request failed because

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: The service request failed

E\_OK: Request successful E\_NOT\_OK: Request failed

has the wrong size

the writing access failed

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter versioninfo is a null

To unite a single call function and a streaming approach for the crypto services, there is one interface CryIf\_ProcessJob(). Its Crypto\_JobType job parameter

performed. These operation modes can be mixed, and execute multiple operations at

>jobPrimitiveInputOutput.mode), which can be set as "START", "UPDATE", "FINISH" or combination of them. It declares explicitly what operation shall be

To process a crypto service with a single call with Crypto\_ProcessJob() the operation mode is a disjunction of the 3 modes "START|UPDATE|FINISH".

Std\_ReturnType CryIf\_ProcessJob (

uint32 channelId, Crypto\_JobType\* job

*(in)* channelId Holds the identifier of the crypto channel.

contains a Crypto\_OperationModeType flag field (job-

pointer.

once.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)* None

<span id="page-20-0"></span>⌋ (SRS\_CryptoStack\_00034)

**8.3.2.1 CryIf\_ProcessJob**

**[SWS\_CryIf\_91003]**⌈

*[hex]* 0x03

*Reentrancy* Reentrant

*Service Name* CryIf\_ProcessJob

)

*Sync/Async* Depends on configuration

Std\_- Return-Type

**8.3.2 Job Processing Interface**

CRYPTO\_E\_JOB\_CANCELED: The service request failed because

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_CUSTOM\_ERROR: Remote processing failed

the synchronous Job has been canceled

CRYPTO\_E\_ENTROPY\_EXHAUSTED

*Description* This interface dispatches the received jobs to the configured crypto driver object.

**[SWS\_CryIf\_00027]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_UNINIT to the DET if the

**[SWS\_CryIf\_00028]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_PARAM\_HANDLE to the DET if

**[SWS\_CryIf\_00029]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_PARAM\_POINTER to the DET

CryIf\_ProcessJob() shall call Crypto\_<vi>\_<ai>\_ProcessJob() for the

**[SWS\_CryIf\_00136]** ⌈ If job processing redirection is used for a job, the crypto

interface need to adapt the incoming crypto interface key references and key element references to the corresponding key references and key element references of the

**[SWS\_CryIf\_00044]** ⌈ If no errors are detected by CRYIF, the service

**[SWS\_CryIf\_00133]** ⌈ If the parameter job->jobPrimitiveInfo- >primitiveInfo->service is either set to CRYPTO\_KEYSETVALID,

CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL,

>targetCryIfKeyId have to be checked if it is in a valid range.

driver configuration mapped to the service and pass on the return value.

source key element

*Available via* CryIf.h

module is not yet initialized. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

the parameter channelId is out or range.

if the parameter job is a null pointer.

respective values of the crypto driver.

**8.3.2.2 Dispatch Key IDs**

⌋()

⌋()

⌋()

22 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE,

CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM, the parameters job- >jobPrimitiveInputOutput->cryIfKeyId and, if applicable, job->jobPrimitiveInputOutput-

23 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

If so, CryIf shall set job->cryptoKeyId with the key ID of the crypto driver that corresponds to job->jobPrimitiveInputOutput->cryIfKeyId, and, if applicable, job- >targetCryptoKeyId with the key ID of the crypto driver that corresponds to job-

CRYPTO\_KEYSETINVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE,

CRYPTO\_KEYEXCHANGECALCSECRET or CRYPTO\_CUSTOM, the parameter job- >cryIfKeyId must be in range; else the function CryIf\_ProcessJob shall report

>primitiveInfo->service is set to CRYPTO\_KEYDERIVE, the parameter job- >cryIfTargetKeyId must be in range; else the function CryIf\_ProcessJob shall report

CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT, CRYPTO\_RANDOMGENERATE, CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY, the parameter job->jobPrimitiveInfo->cryIfKeyId have to be checked if it is in a valid

If so, CryIf shall set job->cryptoKeyId with the key ID of the crypto driver that

**[SWS\_CryIf\_00134]** ⌈ If the parameter job->jobPrimitiveInfo- >primitiveInfo->service is either set to CRYPTO\_KEYSETVALID,

**[SWS\_CryIf\_00135]** ⌈ If the parameter job->jobPrimitiveInfo-

If a job is called and the parameter job->jobPrimitiveInfo-

corresponds to job->jobPrimitiveInfo->cryIfKeyId.

CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT,

Std\_ReturnType CryIf\_CancelJob (

uint32 channelId, Crypto\_JobType\* job

>primitiveInfo->service is either set to CRYPTO\_MACGENERATE,

CRYPTO\_KEYDERIVE, CRYPTO\_KEYEXCHANGECALCPUBVAL,

>jobPrimitiveInputOutput->targetCryIfKeyId..

CRYIF\_E\_PARAM\_HANDLE to DET.

CRYIF\_E\_PARAM\_HANDLE to DET.

<span id="page-22-0"></span>**8.3.3 Job Cancellation Interface**

**8.3.3.1 CryIf\_CancelJob [SWS\_CryIf\_91014]**⌈

*Service Name* CryIf\_CancelJob

)

**[SWS\_CryIf\_00142]** ⌈

⌋()

⌋()

⌋()

range.

*Syntax*

*Service ID* 

*[hex]* 0x0e

*Sync/Async* Synchronous

⌋()

24 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

*Reentrancy* Reentrant

*(in)* channelId Holds the identifier of the crypto channel.

*(inout)* job Pointer to the configuration of the job. Contains structures with user and primitive relevant information.

CRYPTO\_E\_JOB\_CANCELED

*Description* This interface dispatches the job cancellation function to the configured crypto

**[SWS\_CryIf\_00129]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_UNINIT to the DET if the

**[SWS\_CryIf\_00130]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_PARAM\_HANDLE to the DET if

**[SWS\_CryIf\_00131]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_PARAM\_POINTER to the DET if

CryIf\_CancelJob() shall call Crypto\_<vi>\_<ai>\_CancelJob() for the driver

**[SWS\_CryIf\_00132]** ⌈ If no errors are detected by CRYIF, the service

Std\_ReturnType CryIf\_KeyElementSet (

uint32 cryIfKeyId, uint32 keyElementId,

configuration mapped to the service and pass on the return value.

E\_OK: Request successful, job has been removed E\_NOT\_OK: Request failed, job couldn't be removed

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

<span id="page-23-0"></span>⌋()

*Syntax*

*(out)* None

*Available via* CryIf.h

module is not yet initialized. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*Return value* Std\_Return-

Type

driver object.

the parameter channelId is out or range.

the parameter job is a null pointer.

**8.3.4 Key Management Interface**

*Service Name* CryIf\_KeyElementSet

**8.3.4.1 Key Setting Interface 8.3.4.1.1 CryIf\_KeyElementSet**

**[SWS\_CryIf\_91004]**⌈

25 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter keyPtr is a null pointer.

const uint8\* keyPtr, uint32 keyLength

cryIfKeyId Holds the identifier of the key whose key element shall be set.

keyPtr Holds the pointer to the key data which shall be set as key element.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

ElementId Holds the identifier of the key element which shall be set.

size does not match size of provided data

*Description* This function shall dispatch the set key element function to the configured crypto

**[SWS\_CryIf\_00049]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyElementSet shall report CRYIF\_E\_UNINIT to

**[SWS\_CryIf\_00050]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET if the parameter cryIfKeyId is out of

**[SWS\_CryIf\_00052]** ⌈ If development error detection for the CRYIF module is

enabled: The function CryIf\_KeyElementSet shall report

enabled: The function CryIf\_KeyElementSet shall report

keyLength Contains the length of the key element in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

access was denied

key is not available

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

range.

*(inout)* None

*(out)* None

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*(in)*

*[hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

key

Std\_- Return-Type

driver object.

the DET if the module is not yet initialized.

26 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

enabled: The function CryIf\_KeySetValid shall report CRYIF\_E\_PARAM\_HANDLE

**[SWS\_CryIf\_00053]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementSet shall report CRYIF\_E\_PARAM\_VALUE to the DET

CryIf\_KeyElementSet() shall call Crypto\_<vi>\_<ai>\_KeyElementSet() for

*Parameters (in)* cryIfKeyId Holds the identifier of the key whose key elements shall be set

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function shall dispatch the set key valid function to the configured crypto

**[SWS\_CryIf\_00056]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00057]** ⌈ If development error detection for the CRYIF module is

to the DET if the parameter cryIfKeyId is out of range.

enabled: The function CryIf\_KeySetValid shall report CRYIF\_E\_UNINIT to the

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

**[SWS\_CryIf\_00055]** ⌈ If no errors are detected by CRYIF, the service

the driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeySetValid (

to valid.

busy

uint32 cryIfKeyId

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.1.2 CryIf\_KeySetValid**

*Service Name* CryIf\_KeySetValid

)

**[SWS\_CryIf\_91005]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Available via* CryIf.h

*Return value* Std\_Return-

Type

DET if the module is not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

driver object.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

if keyLength is zero.

⌋ ()

*Syntax*

*Parameters* 

⌋()

27 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

CryIf\_KeySetInvalid() shall call Crypto\_<vi>\_<ai>\_KeySetInvalid() for

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.1.3 CryIf\_KeySetInvalid**

*Service Name* CryIf\_KeySetInvalid

)

**[SWS\_CryIf\_91021]**⌈

*Service ID [hex]* 0x14

*(inout)* None

*Parameters (out)* None

*Available via* CryIf.h

the module is not yet initialized.

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋ ()

*Syntax*

*Parameters* 

⌋()

⌋()

⌋()

**[SWS\_CryIf\_00058]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeySetInvalid (

*Parameters (in)* cryIfKeyId Holds the identifier of the key for which the status shall be set

E\_OK: Request successful E\_NOT\_OK: Request failed

[**SWS\_CryIf\_00150**] ⌈ If development error detection for the CryIf module is enabled, the function CryIf\_KeySetInvalid() shall report the error CRYIF\_E\_UNINIT if

[**SWS\_CryIf\_00151**] ⌈ If development error detection for the CryIf module is enabled,

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

to invalid.

busy

*Description* Sets invalid for the status of the key identified by cryIfKeyId.

the function CryIf\_KeySetInvalid() shall report the error

CRYIF\_E\_PARAM\_HANDLE if the parameter *cryIfKeyId* is out of range.

[**SWS\_CryIf\_00152**] ⌈ If no errors are detected by CryIf, the service

the driver configuration mapped to the service and pass on the return value.

uint32 cryIfKeyId

CryIf\_KeySetValid() shall call Crypto\_<vi>\_<ai>\_KeySetValid() for the

28 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

⌋()

*Syntax*

*Parameters* 

⌋()

⌋()

⌋()

⌋()

**8.3.4.2 Key Status Interface 8.3.4.2.1 CryIf\_KeyGetStatus**

*Service Name* CryIf\_KeyGetStatus

)

Std\_ReturnType CryIf\_KeyGetStatus (

Crypto\_KeyStatusType\* keyStatusPtr

*Parameters (in)* cryIfKeyId Holds the identifier of the key for which the key state shall be

*Parameters (out)* keyStatusPtr Contains the pointer to the data where the status of the key shall be stored.

> E\_OK: Request successful E\_NOT\_OK: Request failed

[**SWS\_CryIf\_00146**] ⌈ If development error detection for the CryIf module is enabled, the function CryIf\_KeyGetStatus() shall report CRYIF\_E\_UNINIT to the DET if

[**SWS\_CryIf\_00147**] ⌈ If development error detection for the CryIf module is enabled, the function CryIf\_KeyGetStatus() shall report CRYIF\_E\_PARAM\_HANDLE to the

[**SWS\_CryIf\_00148**] ⌈ If development error detection for the CryIf module is enabled, the function CryIf\_KeyGetStatus() shall report CRYIF\_E\_PARAM\_POINTER to

returned.

*Description* Returns the key state of the key identified by cryIfKeyId.

uint32 cryIfKeyId,

**[SWS\_CryIf\_91012]**⌈

*Service ID [hex]* 0x13

*(inout)* None

*Return value* Std\_Return-

the module is not yet initialized.

DET if the parameter *cryIfKeyId* is out of range.

the DET if the parameter *keyStatusPtr* is a null pointer.

*Available via* CryIf.h

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

29 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

*Description* This function shall dispatch the get key element function to the configured crypto

[**SWS\_CryIf\_00149**] ⌈ If no errors are detected by CryIf, the service

Std\_ReturnType CryIf\_KeyElementGet (

uint32 cryIfKeyId, uint32 keyElementId, uint8\* resultPtr,

uint32\* resultLengthPtr

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available* 

*via* CryIf.h

*(in)*

*[hex]* 0x06

**8.3.4.3 Key Extraction Interface 8.3.4.3.1 CryIf\_KeyElementGet**

*Name* CryIf\_KeyElementGet

)

*Sync/Async* Synchronous

cryIfKey

key Element Id

result Length Ptr

Std\_- Return-Type

driver object.

*Reentrancy* Reentrant

**[SWS\_CryIf\_91006]**⌈

CryIf\_KeyGetStatus() shall call Crypto\_<vi>\_<ai>\_KeyGetStatus() for

Id Holds the identifier of the key whose key element shall be returned.

data that has been stored shall be stored.

*(out)* resultPtr Holds the pointer of the buffer for the returned key element

E\_OK: Request successful E\_NOT\_OK: Request failed

element is not available

denied

key element

Holds the identifier of the key element which shall be returned.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read access was

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized source

Holds a pointer to a memory location in which the length information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

the driver configuration mapped to the service and pass on the return value

30 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**[SWS\_CryIf\_00059]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyElementGet shall report CRYIF\_E\_UNINIT to

**[SWS\_CryIf\_00060]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET if the parameter cryIfKeyId is out of

**[SWS\_CryIf\_00062]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter resultPtr is a null

**[SWS\_CryIf\_00063]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00064]** ⌈ If development error detection for the CRYIF module is

CryIf\_KeyElementGet() shall call Crypto\_<vi>\_<ai>\_KeyElementGet() for

CRYIF\_E\_PARAM\_VALUE to the DET if the value, which is pointed by

**[SWS\_CryIf\_00065]** ⌈ If no errors are detected by CRYIF, the service

the driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeyElementCopy (

uint32 cryIfKeyId, uint32 keyElementId, uint32 targetCryIfKeyId, uint32 targetKeyElementId

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter resultLengthPtr is a

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

the DET if the module is not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

resultLengthPtr, is zero. ⌋ (SRS\_CryptoStack\_00034)

**8.3.4.4 Key Copying Interface 8.3.4.4.1 CryIf\_KeyElementCopy**

*Service Name* CryIf\_KeyElementCopy

)

**[SWS\_CryIf\_91015]**⌈

*Service ID* 0x0f

⌋()

range.

pointer.

null pointer.

⌋ ( )

*Syntax*

31 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CryIf.h

module is not yet initialized. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

DET if the parameter cryIfKeyId is out or range.

⌋()

Type

*(in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant, but not for the same cryIfKeyId

targetCryIf KeyId

targetKey ElementId source element.

for the copy operation.

destination element.

destination for the copy operation.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

source key element

*Description* This function shall copy a key elements from one key to a target key.

sizes are not compatible

**[SWS\_CryIf\_00110]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_UNINIT to the DET if the

**[SWS\_CryIf\_00111]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_PARAM\_HANDLE to the

requested key element is not available

cryIfKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

Holds the identifier of the key element which shall be the

32 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

source element.

for the copy operation.

cryIfKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

**[SWS\_CryIf\_00112]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_PARAM\_HANDLE to the

**[SWS\_CryIf\_00113]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyElementCopy() shall call Crypto\_<vi>\_<ai>\_KeyElementCopy()

**[SWS\_CryIf\_00114]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

If development error detection for the CRYIF is enabled: If requested key element of cryIfKeyId is available in targetCryIfKeyId, and if the source element size does not match the target key elements size, CryIf\_KeyElementCopy() shall report

Std\_ReturnType CryIf\_KeyElementCopyPartial (

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryIfKeyId, uint32 targetKeyElementId

CryIf\_KeyElementCopy() shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet() and setting the target key

for the driver configuration mapped to the service and pass on the return value.

targetCryIfKeyId are located in the same Crypto Driver, the service

targetCryIfKeyId are located in different Crypto Drivers, the service

DET if the parameter targetCryIfKeyId is out or range.

element via Crypto\_<vi>\_<ai>\_KeyElementSet().

CRYIF\_E\_KEY\_SIZE\_MISMATCH to the DET.

**8.3.4.4.2 CryIf\_KeyElementCopyPartial**

*Name* CryIf\_KeyElementCopyPartial

uint32 cryIfKeyId, uint32 keyElementId,

*Reentrancy* Reentrant but not for the same cryIfKeyId

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_00115]** ⌈

**[SWS\_CryIf\_91018]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x12

⌋ (SRS\_CryptoStack\_00034)

)

*Sync/Async* Synchronous

⌋ ( )

This is the offset of the source key element indicating the start

This is the offset of the target key element indicating the start

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

Holds the identifier of the key element which shall be the

index of the copy operation.

index of the copy operation.

destination element.

CopyLength Specifies the number of bytes that shall be copied.

destination for the copy operation.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

requested key element is not available

element sizes are not compatible

uninitialized source key element

**[SWS\_CryIf\_00137]** ⌈ If the Crypto Interface is not yet initialized and if development

**[SWS\_CryIf\_00138]** ⌈ If cryIfKeyId or targetCryIfKeyId is out of range and if

CryIf\_KeyElementCopyPartial shall report CRYIF\_E\_PARAM\_HANDLE to the

CryIf\_KeyElementCopyPartial shall report CRYIF\_E\_UNINIT to the DET.

development error detection for the Crypto Interface is enabled, the function

Copies a key element to another key element. The keyElementOffsets and key ElementCopyLength allows to copy just parts of the source key element into the

33 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

keyElement SourceOffset

keyElement TargetOffset

keyElement

targetCryIfKey

targetKey ElementId

Id

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

DET. ⌋()

*Available via* CryIf.h

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

destination key element.

error detection for the Crypto Interface is enabled, the function

34 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

cryIfKeyId Holds the identifier of the key whose key element shall be the

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

**[SWS\_CryIf\_00139]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

Crypto\_<vi>\_<ai>\_KeyElementCopyPartial() for the driver configuration

**[SWS\_CryIf\_00140]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyElementCopyPartial() shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet(), copy the

targetCryIfKeyId are located in the same Crypto Driver, the service

targetCryIfKeyId are located in different Crypto Drivers, the service

partial data to its destination and setting the target key element via

Std\_ReturnType CryIf\_KeyCopy (

source element.

destination element.

E\_OK: Request successful E\_NOT\_OK: Request failed

key element is not available

extract key element

write key element

sizes are not compatible

uint32 cryIfKeyId, uint32 targetCryIfKeyId

*Reentrancy* Reentrant but not for the same cryIfKeyId

targetCryIf KeyId

ReturnType

CryIf\_KeyElementCopyPartial() shall call

Crypto\_<vi>\_<ai>\_KeyElementSet().

⌋(SRS\_CryptoStack\_00034)

**8.3.4.4.3 CryIf\_KeyCopy [SWS\_CryIf\_91016]**⌈

*Service Name* CryIf\_KeyCopy

)

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*(in)*

*[hex]* 0x10

*Sync/Async* Synchronous

mapped to the service and pass on the return value.

35 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

source key element

*Available via* CryIf.h

not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_00121]** ⌈

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.5.1 CryIf\_RandomSeed**

**[SWS\_CryIf\_91007]**⌈

**8.3.4.5 Key Generation Interface**

parameter cryIfKeyId is out or range.

parameter targetCryIfKeyId is out or range.

⌋()

⌋ ( )

*Description* This function shall copy all key elements from the source key to a target key.

**[SWS\_CryIf\_00116]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_UNINIT to the DET if the module is

**[SWS\_CryIf\_00117]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET if the

**[SWS\_CryIf\_00118]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET if the

**[SWS\_CryIf\_00119]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyCopy() shall call Crypto\_<vi>\_<ai>\_KeyCopy() for the driver

**[SWS\_CryIf\_00120]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and targetCryIfKeyId are located in different Crypto Drivers, the service CryIf\_KeyCopy() shall transfer the key elements of the source key to the target key. First, a list of key elements from cryIfKeyId and targetCryIfKeyId shall be read using the function Crypto\_<vi>\_<ai\_\_KeyElementdsIdGet(). All key elements from this list that are identical to each other shall be copied by reading each key element of cryIfKeyId with Crypto\_<vi>\_<ai>\_KeyElementGet() and setting the target key element of

If development error detection for the CRYIF is enabled: For all key elements of cryIfKeyId that are available in targetCryIfKeyId, if the source element size

does not match the target key elements size, CryIf\_KeyCopy() shall report

targetCryIfKeyId are located in the same Crypto Driver, the service

configuration mapped to the service and pass on the return value.

targetCryIfKeyId via Crypto\_<vi>\_<ai>\_KeyElementSet().

CRYIF\_E\_KEY\_SIZE\_MISMATCH to the DET.

36 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

*Service Name* CryIf\_RandomSeed

)

Std\_ReturnType CryIf\_RandomSeed (

generated.

feed the seed.

seedLength Contains the length of the seed in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function shall dispatch the random seed function to the configured crypto

**[SWS\_CryIf\_00068]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_UNINIT to the DET if the

**[SWS\_CryIf\_00069]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_HANDLE to the DET if

**[SWS\_CryIf\_00070]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_POINTER to the DET if

key identified by cryptoKeyId is "invalid".

cryIfKeyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of the

uint32 cryIfKeyId, const uint8\* seedPtr, uint32 seedLength

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* CryIf.h

module is not yet initialized. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

ReturnType

driver object.

the parameter cryIfKeyId is out or range.

the parameter seedPtr is a null pointer.

*(in)*

⌋()

*[hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

37 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**[SWS\_CryIf\_00071]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_VALUE to the DET if

CryIf\_RandomSeed() shall call Crypto\_<vi>\_<ai>\_RandomSeed() for the

**[SWS\_CryIf\_00072]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeyGenerate (

*(in)* cryIfKeyId Holds the identifier of the key which is to be updated with the

E\_OK: Request successful E\_NOT\_OK: Request failed

key identified by cryptoKeyId is "invalid".

*Description* This function shall dispatch the key generate function to the configured crypto

**[SWS\_CryIf\_00073]** ⌈ If development error detection for the CRYIF module is

enabled: The function CryIf\_KeyGenerate shall report CRYIF\_E\_UNINIT to the

source key element

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of the

generated value.

uint32 cryIfKeyId

seedLength is zero.

⌋ ( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.5.2 CryIf\_KeyGenerate**

*Service Name* CryIf\_KeyGenerate

)

**[SWS\_CryIf\_91008]**⌈

*[hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* CryIf.h

⌋()

ReturnType

driver object.

DET if the module is not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

38 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

key identified by cryptoKeyId is "invalid".

*Description* This function shall dispatch the key derive function to the configured crypto driver

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

CRYPTO\_E\_BUSY.

**[SWS\_CryIf\_00074]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00075]** ⌈ If no errors are detected by CRYIF, the service

Std\_ReturnType CryIf\_KeyDerive (

uint32 cryIfKeyId, uint32 targetCryIfKeyId

driver configuration mapped to the service and pass on the return value.

to the DET if the parameter cryIfKeyId is out or range.

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.6 Key Derivation Interface**

**8.3.4.6.1 CryIf\_KeyDerive [SWS\_CryIf\_91009]**⌈

*Service Name* CryIf\_KeyDerive

)

targetCryIf

ReturnType

object.

⌋ ( )

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* CryIf.h

*(in)*

⌋()

*[hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Reentrant

enabled: The function CryIf\_KeyGenerate shall report CRYIF\_E\_PARAM\_HANDLE

CryIf\_KeyGenerate() shall call Crypto\_<vi>\_<ai>\_KeyGenerate() for the

cryIfKeyId Holds the identifier of the key which is used for key derivation.

KeyId Holds the identifier of the key which is used to store the derived key.

CRYPTO\_E\_BUSY: Crypto Driver Object has returned

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of the

39 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Holds the identifier of the key which shall be used for the key exchange

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has

finished, the actual length of the returned value shall be stored.

ValuePtr Contains the pointer to the data where the public value shall be stored.

**[SWS\_CryIf\_00076]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_UNINIT to the

**[SWS\_CryIf\_00077]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00122]** ⌈ If development error detection for the CRYIF module is

to the DET if the parameter cryIfKeyId is out or range.

to the DET if the parameter targetCryIfKeyId is out or range.

configuration mapped to the service and pass on the return value.

**[SWS\_CryIf\_00081]** ⌈ If no errors are detected by CRYIF, the service

enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_PARAM\_HANDLE

enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_PARAM\_HANDLE

CryIf\_KeyDerive() shall call Crypto\_<vi>\_<ai>\_KeyDerive() for the driver

The key derivation service needs a salt and password to derivate a new key. The salt

and the password therefore are stored as key elements in the key referred by

Std\_ReturnType CryIf\_KeyExchangeCalcPubVal (

DET if the module is not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.7 Key Exchange Interface**

)

*Sync/Async* Synchronous

cryIfKey Id

public Value LengthPtr

public

*Reentrancy* Reentrant

**8.3.4.7.1 CryIf\_KeyExchangeCalcPubVal**

*Name* CryIf\_KeyExchangeCalcPubVal

uint32 cryIfKeyId, uint8\* publicValuePtr,

protocol.

uint32\* publicValueLengthPtr

⌋ ( )

cryIfKeyId.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x0a

**[SWS\_CryIf\_91010]**⌈

40 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Crypto\_<vi>\_<ai>\_KeyExchangeCalcPubVal() for the driver configuration

*Return value*

*Description*

*Available* 

⌋()

range.

pointer.

⌋ ( )

is a null pointer.

*via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

publicValueLengthPtr, is zero.

CryIf\_KeyExchangeCalcPubVal() shall call

mapped to the service and pass on the return value.

Std\_- Return-Type

E\_OK: Request successful E\_NOT\_OK: Request failed

identified by cryptoKeyId is "invalid".

**[SWS\_CryIf\_00082]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00083]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET if the parameter cryIfKeyId is out of

**[SWS\_CryIf\_00084]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00085]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00086]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter publicValuePtr is a null

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter publicValueLengthPtr

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report CRYIF\_E\_PARAM\_VALUE to the DET if the value, which is pointed by

**[SWS\_CryIf\_00087]** ⌈ If no errors are detected by CRYIF, the service

CRYIF\_E\_UNINIT to the DET if the module is not yet initialized.

source key element

configured crypto driver object.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

This function shall dispatch the key exchange public value calculation function to the

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of the key

41 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**8.3.4.7.2 CryIf\_KeyExchangeCalcSecret**

)

*Service Name* CryIf\_KeyExchangeCalcSecret

partnerPublic ValuePtr

partnerPublic

uint32 cryIfKeyId,

Std\_ReturnType CryIf\_KeyExchangeCalcSecret (

cryIfKeyId Holds the identifier of the key which shall be used for the key

ValueLength Contains the length of the partner's public value in bytes.

Holds the pointer to the memory location which contains the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key state of

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

exchange protocol.

partner's public value.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function shall dispatch the key exchange common shared secret calculation

**[SWS\_CryIf\_00090]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00091]** ⌈ If development error detection for the CRYIF module is

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

CRYIF\_E\_UNINIT to the DET if the module is not yet initialized.

function to the configured crypto driver object.

uninitialized source key element

the key identified by cryIfKeyId is "invalid".

**[SWS\_CryIf\_91011]**⌈

*[hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋()

Type

*(in)*

42 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

keyId key Id of the key the certificate is stored

CRYIF\_E\_PARAM\_HANDLE to the DET if the parameter cryIfKeyId is out of

**[SWS\_CryIf\_00092]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00094]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_VALUE to the DET if partnerPublicValueLength is zero.

Crypto\_<vi>\_<ai>\_KeyExchangeCalcSecret() for the driver configuration

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

**[SWS\_CryIf\_00095]** ⌈ If no errors are detected by CRYIF, the service

Std\_ReturnType CryIf\_CustomSync (

uint32 targetKeyElementId, const uint8\* inputPtr, uint32 inputLength, uint8\* outputPtr,

uint32\* outputLengthPtr, uint8\* secondaryOutputPtr,

keyElementId key element id

targetKeyId Holds the target key id

uint32\* secondaryOutputLengthPtr

dispatchId unique id to identify the request

uint32 dispatchId, uint32 keyId,

uint32 keyElementId, uint32 targetKeyId,

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter

partnerPublicValuePtr is a null pointer.

CryIf\_KeyExchangeCalcSecret() shall call

mapped to the service and pass on the return value.

range.

<span id="page-41-0"></span>⌋ ( )

*Syntax*

*Service ID* 

*Parameters (in)*

*[hex]* 0x15

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.5 Custom Service Interface**

*Service Name* CryIf\_CustomSync

)

**[SWS\_CryIf\_91022]**⌈

43 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

void CryIf\_CallbackNotification (

Crypto\_JobType\* job, Crypto\_ResultType result

targetKeyElementId --

secondaryOutput

*Parameters* 

*Parameters* 

*(out)*

⌋()

<span id="page-42-0"></span>⌋ ( )

*Syntax*

*(inout)* None

*Return value* Std\_ReturnType

**8.4 Call-back notifications**

**8.4.1 CryIf\_CallbackNotification**

)

*Service Name* CryIf\_CallbackNotification

**[SWS\_CryIf\_91013]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-42-1"></span>This is a list of functions provided for other modules.

*Available via* CryIf.h

inputPtr Pointer to the input data.

outputPtr Pointer to the output data.

inputLength Contains the input length in bytes.

outputLengthPtr Contains the output length in bytes.

secondaryOutputPtr Pointer to the secondary output data.

LengthPtr Contains the secondary output length in bytes.

service is still busy

*Description* Requests the execution of a function that is specified by the given dispatch id.

**[SWS\_CryIf\_91002]** ⌈ If no errors are detected by CRYIF, the service CryIf\_ CustomSync) shall call Crypto\_ CustomSync() for the driver configuration mapped to the service and pass on the return value.

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY: The service request failed because the

CRYPTO\_E\_CUSTOM\_ERROR: Custom processing failed

job Points to the completed job's information structure. It contains a callback

ID to identify which job is finished.

result Contains the result of the cryptographic operation.

*Description* Notifies the CRYIF about the completion of the request with the result of the

**[SWS\_CryIf\_00107]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00108]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter job is a null pointer.

CryIf\_CallbackNotification() shall call Csm\_CallbackNotification()

enabled: The function CryIf\_CallbackNotification shall report CRYIF\_E\_UNINIT to the DET if the module is not yet initialized.

enabled: The function CryIf\_CallbackNotification shall report

**[SWS\_CryIf\_00109]** ⌈ If no errors are detected by CRYIF, the service

*File Description*

cryptographic operation.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

44 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

Notification Csm.h Notifies the CSM that a job has finished. This function is used by the underlying layer (CRYIF).

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

This chapter defines all interfaces, which are required to fulfill the core functionality of

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* void --

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.5 Expected Interfaces**

<span id="page-43-1"></span>**8.5.1 Mandatory Interfaces**

*API Function Header* 

the CryIf module. **[SWS\_CryIf\_91100]**⌈

Csm\_Callback-

Det\_Report-

and pass on the result.

<span id="page-43-0"></span>⌋ ( )

45 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-44-0"></span>⌋()

⌋()

**8.5.2 Optional Interfaces**

**[SWS\_CryIf\_91101]**⌈

functionality of the CryIf module.

*API Function Header File Description*

This chapter defines all interfaces, which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

46 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-45-0"></span>**9 Sequence diagrams**

N/A.

47 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

<span id="page-46-0"></span>**10 Configuration specification**

**10.1Containers and configuration parameters**

**SWS Item** [ECUC\_CryIf\_00001]

**Container Name Multiplicity Scope / Dependency**

**Module Name** CryIf

**Post-Build Variant Support** false

meanings of the parameters describe Chapters [7](#page-13-0) and Chapter [8.](#page-16-0)

For details refer to the chapter 10.1.2 "Variants" in *SWS\_BSWGeneral.*

**Description** Configuration of the Crypto Interface.

CryIfChannel 0..\* Container for incorporation of CryIfChannel.

CryIfGeneral 1 Container for incorporation of CryIfGeneral.

CryIfKey 0..\* Container for incorporation of CryIfKey.

CRYIF.

<span id="page-46-2"></span>start from zero.

**10.1.1 Variants**

<span id="page-46-3"></span>**10.1.2 CryIf**

**Included Containers**

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-46-1"></span>Chapter 10.2 specifies additionally published information of the module CRYIF.

The following chapters summarize all configuration parameters. The detailed

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

48 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Description** Switches the development error detection and notification on or off. true:

detection and notification is enabled. false: detection and notification is disabled.

CryIf: EcucModuleDef

CryIfGeneral: EcucParamConfContainerDef

+container

**Description** Container for incorporation of CryIfGeneral.

+container +container

lowerMultiplicity = 0 upperMultiplicity = 1

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-47-0"></span>**10.1.3 CryIfGeneral**

**SWS Item** [ECUC\_CryIf\_00009]

**Container Name** CryIfGeneral

**Parent Container** CryIf

**SWS Item** [ECUC\_CryIf\_00010]

**Name** CryIfDevErrorDetect

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_CryIf\_00011]

**Name** CryIfVersionInfoApi

**Container** CryIfGeneral

**Multiplicity** 1

**Default value** false

**Dependency** scope: local

**Configuration Parameters**

**Parameter** 

**Parent** 

**Scope /** 

**Parameter** 

Pre-processor switch to enable and disable availability of the API CryIf\_Get VersionInfo(). True: API CryIf\_GetVersionInfo() is available False: API CryIf\_Get

> EcucBooleanParamDef defaultValue = false

> CryIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

49 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Description** Identifier of the crypto channel. Specifies to which crypto channel the

CSM queue is connected to.

**Parent** 

**Description**

**Scope /** 

**Multiplicity** 1

**Default value** false

**No Included Containers**

CryIfGeneral:

<span id="page-48-0"></span>**10.1.4 CryIfChannel**

**SWS Item** [ECUC\_CryIf\_00002]

**Container Name** CryIfChannel

**SWS Item** [ECUC\_CryIf\_00004]

**Parameter Name** CryIfChannelId

**Parent Container** CryIfChannel

**Parent Container** CryIf

**Configuration Parameters**

**Dependency** scope: local

**Container** CryIfGeneral

**Type** EcucBooleanParamDef

VersionInfo() is not available.

EcucParamConfContainerDef CryIfDevErrorDetect:

+parameter

**Description** Container for incorporation of CryIfChannel.

+parameter

50 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

CryIfDriverObjectRef: EcucReferenceDef requiresSymbolicNameValue = true

CryIfChannelId: EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

min = 0

+parameter

+reference

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** This parameter refers to a Crypto Driver Object. Specifies to which Crypto Driver Object the crypto channel is connected to

**Type** Symbolic name reference to CryptoDriverObject

**Multiplicity** 1

**Default value** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Parent Container** CryIfChannel

**Multiplicity** 1

**Multiplicity** false

**Value** false

**No Included Containers**

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Post-Build Variant** 

**SWS Item** [ECUC\_CryIf\_00005]

**Parameter Name** CryIfDriverObjectRef

**Post-Build Variant** 

**Post-Build Variant** 

**Range** 0 .. 4294967295

AUTOSAR CP R23-11

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

51 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

**Description** This parameter refers to the crypto driver key. Specifies to which crypto driver

key the CryIf key is mapped to.

**Type** Symbolic name reference to CryptoKey

<span id="page-50-0"></span>**10.1.5 CryIfKey**

**Configuration Parameters**

**SWS Item** [ECUC\_CryIf\_00003]

**Description** Container for incorporation of CryIfKey.

mapped to.

**Description** Identifier of the CryIf key. Specifies to which CryIf key the CSM key is

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Container Name** CryIfKey

**SWS Item** [ECUC\_CryIf\_00007]

**Parent Container** CryIf

**Parameter Name** CryIfKeyId

**Parent Container** CryIfKey

**Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Parameter Name** CryIfKeyRef

**Parent Container** CryIfKey

**Multiplicity** 1

**Value** false

**No Included Containers**

**Dependency** scope: local

**Post-Build Variant** 

**Scope /** 

**SWS Item** [ECUC\_CryIf\_00008]

**Post-Build Variant** 

52 of 52 Document ID 806: AUTOSAR\_CP\_SWS\_CryptoInterface

CryIfKeyId: EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

CryIfKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

+reference +destination

min = 0

+parameter

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-51-0"></span>**10.2 Published Information**

AUTOSAR CP R23-11

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*