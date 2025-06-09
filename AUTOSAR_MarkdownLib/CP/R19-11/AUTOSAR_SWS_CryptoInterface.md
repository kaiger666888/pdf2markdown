1 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**Document Title** Specification of Crypto

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 806

Interface

**Document Change History**

Minor changes

functions.

Initial Release

in crypto driver.

in asynchronous mode

Clarify key ID handling

Final to published

Remove secure counter

Remove certificate handling

 Cleanup of DET and return errors Changed Document Status from

Align return values of interface

Support source and destination

buffers for crypto operations located

Support key management operation

minor corrections, clarifications and

editorial changes; For details please refer to the ChangeDocumentation

2 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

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

5 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

Interface.

AUTOSAR Basic Software Module Crypto Interface (CRYIF).

This specification specifies the functionality, API and the configuration of the

The Crypto Interface module is located between the low level Crypto solutions (Crypto Driver [\[4\]](#page-7-4) and SW-based CDD) and the upper service layer (Crypto Service Manager [\[5\]\)](#page-7-5). It represents the interface to the services of the Crypto Driver(s) for the

The Crypto Interface module provides a unique interface to manage different Crypto HW and SW solutions like HSM, SHE or SW-based CDD. Thus multiple underlying internal and external Crypto HW as well as SW solutions can be utilized by the

Crypto Service Manager module based on a mapping scheme maintained by Crypto

upper service layer. A AUTOSAR Layered View can be found in [Figure 7.1.](#page-12-3)

6 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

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

operations.

Crypto Driver.

algorithm.

Key A Key can be referenced by a job in the Csm.

management functions.

Key Type A key type consists of references to key elements.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

*Abbreviation / Acronym:*

The glossary below includes acronyms and abbreviations relevant to the Crypto

A Crypto Driver Object is an instance of a crypto module (hardware or software), which is able to perform one or more different crypto

In the Crypto Driver, the key references a specific key type.

It can also be used to configure the behavior of the key

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object. Job A 'Job' is a configured 'CsmJob'. Among others, it refers to a key, a cryptographic primitive and a reference channel. Crypto Primitive A crypto primitive is an instance of a configured cryptographic

Operation An operation of a crypto primitive declares what part of the crypto

input data.

calculations.

The key types are typically pre-configured by the vendor of the

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive, and it shall cancel all previous requests. UPDATE Operation indicates, that the crypto primitive expect

FINISH Operation indicates, that after this part all data are fed

It is also possible to perform more than one operation at once by

completely and the crypto primitive can finalize the

Interface module that are not included in the AUTOSAR glossary [\[7\].](#page-7-6)

concatenating the corresponding bits of the operation mode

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

7 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

8 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-7-7) shall be considered as additional and

<span id="page-7-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-7-4"></span>[4] AUTOSAR Specification of Crypto Driver AUTOSAR\_SWS\_CryptoDriver.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-7-5"></span>[5] AUTOSAR Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

[6] AUTOSAR Requirements on Crypto Modules

AUTOSAR\_SRS\_CryptoStack.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

[\[3\],](#page-7-7) which is also valid for Crypto Interface.

required specification for Crypto Interface.

<span id="page-7-3"></span>[8] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR\_TR\_Glossary

**3.3 Related specification**

<span id="page-7-6"></span>[7] Glossary

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-7-7"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents** 

9 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

in the Crypto Driver specification [\[4\].](#page-7-4)

**4.2 Applicability to car domains**

<span id="page-8-2"></span>the same interface above.

are to be used.

The Crypto Interface is specifically designed to operate with one or multiple underlying Crypto Drivers. Several Crypto Driver modules covering different HW processing units or cores are represented by just one generic interface as specified

Any software based Crypto Driver shall be implemented as a CDD represented by

The Crypto Interface can be used for all domain applications when security features

<span id="page-8-1"></span>**4.1 Limitations**

10 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

returned back to the CSM by the CRYIF.

**5.1.1 Code file structure**

that contains the entire CRYIF code.

Crypto Drivers.

<span id="page-9-2"></span>**5.1 File structure**

specification completely.

⌋()

<span id="page-9-1"></span>⌋()

⌋()

⌋()

**[SWS\_CryIf\_00001]** ⌈The Crypto Interface (CRYIF) shall be able to be called by the Crypto Service Manager (CSM), and forward its service requests to the underlying

**[SWS\_CryIf\_00002]** ⌈The CRYIF shall be able to access the underlying Crypto Drivers to calculate results with their cryptographic services. These results shall be

**[SWS\_CryIf\_00003]** ⌈ The code file structure shall not be defined within this

**[SWS\_CryIf\_00004]** ⌈ The code file structure shall contain one source file CryIf.c,

11 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements traceability**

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

SWS\_CryIf\_00014, SWS\_CryIf\_00016, SWS\_CryIf\_00017, SWS\_CryIf\_00027, SWS\_CryIf\_00028, SWS\_CryIf\_00029, SWS\_CryIf\_00049, SWS\_CryIf\_00050, SWS\_CryIf\_00052, SWS\_CryIf\_00053, SWS\_CryIf\_00056, SWS\_CryIf\_00057, SWS\_CryIf\_00059, SWS\_CryIf\_00060, SWS\_CryIf\_00062, SWS\_CryIf\_00063, SWS\_CryIf\_00064, SWS\_CryIf\_00068, SWS\_CryIf\_00069, SWS\_CryIf\_00070, SWS\_CryIf\_00071, SWS\_CryIf\_00073, SWS\_CryIf\_00074, SWS\_CryIf\_00076, SWS\_CryIf\_00077, SWS\_CryIf\_00082, SWS\_CryIf\_00083, SWS\_CryIf\_00084, SWS\_CryIf\_00085, SWS\_CryIf\_00086, SWS\_CryIf\_00090, SWS\_CryIf\_00091, SWS\_CryIf\_00092, SWS\_CryIf\_00094, SWS\_CryIf\_00107, SWS\_CryIf\_00108, SWS\_CryIf\_00110, SWS\_CryIf\_00111, SWS\_CryIf\_00112, SWS\_CryIf\_00113, SWS\_CryIf\_00115, SWS\_CryIf\_00116,

Module shall be able to initialize variables and hardware in a separate initialization function

functions implemented by AUTOSAR Basic Software Modules shall

Software Modules callback functions shall avoid return types other than void if possible

Software Modules callback functions are allowed to have parameters

provide a function to read out the version information of a dedicated module implementation

configuration structure as single parameter

shall report detected development errors to the Default Error Tracer

a pointer to a

SWS\_CryIf\_00117, SWS\_CryIf\_00118, SWS\_CryIf\_00119, SWS\_CryIf\_00121, SWS\_CryIf\_00122, SWS\_CryIf\_00129, SWS\_CryIf\_00130, SWS\_CryIf\_00131,

SWS\_CryIf\_00139

SWS\_CryIf\_00009

SWS\_CryIf\_91019

SRS\_CryptoStack\_00086 The CSM module shall

SWS\_BSW\_00050 Check parameters

distinguish between

passed to Initialization

SWS\_BSW\_00216 - SWS\_CryIf\_91118

error types

functions

12 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

13 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CRYIF\_E\_UNINIT 0x00

CRYIF\_E\_INIT\_FAILED 0x01

CRYIF\_E\_PARAM\_POINTER 0x02

**Figure 7.1: AUTOSAR Layered View with Crypto-Interface**

<span id="page-12-0"></span>**7 Functional specification**

realized in hardware or software.

<span id="page-12-3"></span><span id="page-12-2"></span><span id="page-12-1"></span>**7.1 Error classification**

API request called before initialisation of CRYIF

Initialisation of CRYIF

API request called with invalid parameter (null

module.

module failed.

**7.1.1 Development Errors**

**[SWS\_CryIf\_00009]** Development Error Types⌈

*Type of error Related error code Value [hex]*

process multiple crypto tasks at the same time.

The Crypto Interface is located between the Crypto Service Manager and the underlying crypto drivers and is the unique interface to access cryptographic

the crypto drivers and provides a unique interface to manage different crypto hardware and software solutions. The Abstraction Layer encapsulates different

implementation is independent from the underlying Crypto Drivers which can be

Also it ensures the concurrent access to crypto services to enable the possibility to

mechanisms of hardware and software access, so the Crypto Interface

operations for all upper layers (BSW). The Crypto Interface is also the only user of

CRYIF\_E\_PARAM\_HANDLE 0x03

CRYIF\_E\_PARAM\_VALUE 0x04

CRYIF\_E\_KEY\_SIZE\_MISMATCH 0x05

14 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

This chapter describes general error detection that applies to more than one specific

CRYPTO\_KEYEXCHANGECALCPUBVAL or CRYPTO\_KEYEXCHANGECALCSECRET, the parameters job->jobPrimitiveInputOutput->cryIfKeyId and, if applicable, job->jobPrimitiveInputOutput->targetCryIfKeyId shall be checked if it

If keys are out of range it shall report CRYPTO\_E\_PARAM\_HANDLE to DET in

**[SWS\_CryIf\_00141]** ⌈ If the parameter job->jobPrimitiveInfo- >primitiveInfo->service is either set to CRYPTO\_KEYSETVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE,

pointer).

range).

value).

API request called with invalid parameter (out of

API request called with invalid parameter (invalid

Source key element size does not match the target

<span id="page-13-0"></span>⌋ (SRS\_CryptoStack\_00086)

**7.1.2 Runtime Errors**

**7.1.3 Transient Faults**

**7.1.4 Production Errors**

<span id="page-13-3"></span>**7.1.5 Extended Production Errors**

development mode, otherwise return E\_NOT\_OK.

<span id="page-13-4"></span>There are no extended production errors.

There are no production errors.

**7.2 Error detection**

functions.

is in valid range.

⌋()

<span id="page-13-2"></span>There are no transient faults.

<span id="page-13-1"></span>There are no runtime errors.

key elements size.

15 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**[SWS\_CryIf\_00143]** ⌈ If a job is called and the parameter job-

development mode, otherwise return E\_NOT\_OK.

⌋()

>jobPrimitiveInfo->primitiveInfo->service is either set to CRYPTO\_MACGENERATE, CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT, CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT,

CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY, the parameter job->jobPrimitiveInfo->cryIfKeyId shall be checked if it is in valid range.

If keys are out of range it shall report CRYPTO\_E\_PARAM\_HANDLE to DET in

16 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

In addition to the imported types listed in SWS\_CryIf\_00011, the following type is

<span id="page-15-0"></span>**8 API specification**

<span id="page-15-1"></span>**8.1 Imported types** 

**[]**⌈

Csm

Std

⌋()⌋()

**[SWS\_CryIf\_00011]** ⌈Imported Types

In this chapter, all types included from the following files are listed:

Crypto\_GeneralTypes.h Crypto\_AlgorithmFamilyType

Crypto\_GeneralTypes.h Crypto\_AlgorithmInfoType

Crypto\_GeneralTypes.h Crypto\_AlgorithmModeType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_JobRedirectionInfoType

Crypto\_GeneralTypes.h Crypto\_JobPrimitiveInputOutputType

Crypto\_GeneralTypes.h Crypto\_JobInfoType

Crypto\_GeneralTypes.h Crypto\_JobStateType

Crypto\_GeneralTypes.h Crypto\_PrimitiveInfoType

Crypto\_GeneralTypes.h Crypto\_ProcessingType

Crypto\_GeneralTypes.h Crypto\_ServiceInfoType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Rte\_Csm\_Type.h Crypto\_ResultType

Std\_Types.h Std\_ReturnType

also required and need to be imported by the Crypto Interface:

**Module Header File Imported Type** Csm Crypto\_GeneralTypes.h Crypto\_ReturnType

Std\_Types.h Std\_VersionInfoType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Crypto\_GeneralTypes.h Crypto\_JobType

*Module Header File Imported Type*

17 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Comment* The content of the configuration data structure is implementation

The Crypto Stack API uses this type as an extension to Std\_ReturnType to return additional error codes within the crypto stack (see also SWS\_Csm\_91043 for

CRYPTO\_E\_KEY\_NOT\_AVAILABLE is meant to indicate that the key has been programmed before but cannot be accessed at the moment (for instance it is temporarily not accessible, e.g. when the key is disabled due to debugger

CRYPTO\_E\_KEY\_EMPTY is meant to indicate that the referred key content has not been written so far and has no default value (For example, in SHE 1.1, the error code ERC\_KEY\_EMPTY would be returned then, "if the application attempts to

Furthermore, it should be noted, that the Crypto Stack API uses the key element

<span id="page-16-0"></span>index definition from the CSM module (see SWS\_Csm\_00122).

connection or parameters are wrong).

use a key that has not been initialized".)

implementation specific

specific.

This is a list of functions provided for upper layer modules.

*Description* Configuration data structure of CryIf module

*Type* --

**8.2 Type Definitions**

*Name* CryIf\_ConfigType

**[SWS\_CryIf\_91118]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* CryIf.h

⌋(SWS\_BSW\_00216)

<span id="page-16-1"></span>There are no type definitions.

**8.3 Function definitions**

reference).

Note:

18 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

<span id="page-17-0"></span>**8.3.1 General API**

*Service Name* CryIf\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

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

*Reentrancy* Non Reentrant

void CryIf\_Init (

*Parameters (in)* configPtr Pointer to a selected configuration structure

**[SWS\_CryIf\_91019]** ⌈ The Configuration pointer configPtr shall always have a null

The Configuration pointer configPtr is currently not used and shall therefore be set

**[SWS\_CryIf\_00014]** ⌈ If the initialization of the CRYIF module fails, the CRYIF shall

**[SWS\_CryIf\_00015]** ⌈ The service CryIf\_Init() shall initialize the global variables

)

*Description* Initializes the CRYIF module.

report CRYIF\_E\_INIT\_FAILED to the DET.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

and data structures of the CRYIF including flags and buffers.

void CryIf\_GetVersionInfo (

const CryIf\_ConfigType\* configPtr

**8.3.1.1 CryIf\_Init [SWS\_CryIf\_91000]**⌈

*Syntax*

19 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Parameters (in)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_CryIf\_00016]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00017]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter versioninfo is a null

To unite a single call function and a streaming approach for the crypto services, there is one interface CryIf\_ProcessJob(). Its Crypto\_JobType job parameter

performed. These operation modes can be mixed, and execute multiple operations at

>jobPrimitiveInputOutput.mode), which can be set as "START", "UPDATE", "FINISH" or combination of them. It declares explicitly what operation shall be

To process a crypto service with a single call with Crypto\_ProcessJob() the operation mode is a disjunction of the 3 modes "START|UPDATE|FINISH".

Std\_ReturnType CryIf\_ProcessJob (

uint32 channelId, Crypto\_JobType\* job

enabled: The function CryIf\_GetVersionInfo shall report CRYIF\_E\_UNINIT to

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

<span id="page-18-0"></span>⌋ (SRS\_CryptoStack\_00034)

**8.3.2.1 CryIf\_ProcessJob**

**[SWS\_CryIf\_91003]**⌈

*Service Name* CryIf\_ProcessJob

)

⌋(SRS\_BSW\_00407)

pointer.

once.

*Syntax*

*Return value* void --

the DET if the module is not yet initialized.

**8.3.2 Job Processing Interface**

*Description* Returns the version information of this module.

enabled: The function CryIf\_GetVersionInfo shall report

contains a Crypto\_OperationModeType flag field (job-

20 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Service ID* 

*Parameters* 

*Parameters* 

*(out)* None

*Return value* Std\_Return-

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋()

Type

E\_NOT\_OK if the module is not yet initialized.

*[hex]* 0x03

*Reentrancy* Reentrant

*Sync/Async* Synchronous or Asynchronous depending on the configuration

*(inout)* job Pointer to the configuration of the job. Contains structures with user and primitive relevant information.

> CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is busy CRYPTO\_E\_KEY\_NOT\_VALID: Request failed, the key is not valid CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, a key

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_KEY\_READ\_FAIL: The service request failed,

CRYPTO\_E\_KEY\_WRITE\_FAIL: The service request failed

CRYPTO\_E\_JOB\_CANCELED: The service request failed

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: The service request failed

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

because key element extraction is not allowed

because the synchronous Job has been canceled

E\_OK: Request successful E\_NOT\_OK: Request failed

element has the wrong size

because the writing access failed

because the key is not available

*Description* This interface dispatches the received jobs to the configured crypto driver object.

**[SWS\_CryIf\_00027]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00028]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_PARAM\_HANDLE to the DET

**[SWS\_CryIf\_00029]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_PARAM\_POINTER to the DET

and return E\_NOT\_OK if the parameter channelId is out or range.

and return E\_NOT\_OK if the parameter job is a null pointer.

CRYPTO\_E\_ENTROPY\_EXHAUSTED

source key element

*Parameters (in)* channelId Holds the identifier of the crypto channel.

21 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CRYPTO\_SIGNATUREGENERATE or CRYPTO\_SIGNATUREVERIFY, the parameter job->jobPrimitiveInfo->cryIfKeyId have to be checked if it is in a valid

**[SWS\_CryIf\_00044]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

**[SWS\_CryIf\_00133]** ⌈ If the parameter job->jobPrimitiveInfo- >primitiveInfo->service is either set to CRYPTO\_KEYSETVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE,

**[SWS\_CryIf\_00134]** ⌈ If the parameter job->jobPrimitiveInfo- >primitiveInfo->service is either set to CRYPTO\_KEYSETVALID, CRYPTO\_RANDOMSEED, CRYPTO\_KEYGENERATE, CRYPTO\_KEYDERIVE,

shall report CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OK.

**[SWS\_CryIf\_00135]** ⌈ If the parameter job->jobPrimitiveInfo-

CRYPTO\_E\_PARAM\_HANDLE to DET and return E\_NOT\_OK.

CRYPTO\_AEADENCRYPT, CRYPTO\_AEADDECRYPT,

If a job is called and the parameter job->jobPrimitiveInfo-

CRYPTO\_MACVERIFY, CRYPTO\_ENCRYPT, CRYPTO\_DECRYPT,

>primitiveInfo->service is either set to CRYPTO\_MACGENERATE,

⌋()

⌋()

range.

⌋()

⌋()

⌋()

range.

**[SWS\_CryIf\_00142]** ⌈

respective values of the crypto driver.

>jobPrimitiveInputOutput->targetCryIfKeyId..

**8.3.2.2 Dispatch Key IDs**

CryIf\_ProcessJob() shall call Crypto\_<vi>\_<ai>\_ProcessJob() for the

**[SWS\_CryIf\_00136]** ⌈ ⌈ If job processing redirection is used for a job, the crypto

interface need to adapt the incoming crypto interface key references and key element references to the corresponding key references and key element references of the

CRYPTO\_KEYEXCHANGECALCPUBVAL or CRYPTO\_KEYEXCHANGECALCSECRET, the parameters job->jobPrimitiveInputOutput->cryIfKeyId and, if applicable, job- >jobPrimitiveInputOutput->targetCryIfKeyId have to be checked if it is in a valid

CRYPTO\_KEYEXCHANGECALCPUBVAL or CRYPTO\_KEYEXCHANGECALCSECRET, the parameter job->cryIfKeyId must be in range; else the function CryIf\_ProcessJob

>primitiveInfo->service is set to CRYPTO\_KEYDERIVE, the parameter job- >cryIfTargetKeyId must be in range; else the function CryIf\_ProcessJob shall report

If so, CryIf shall set job->cryptoKeyId with the key ID of the crypto driver that corresponds to job->jobPrimitiveInputOutput->cryIfKeyId, and, if applicable, job- >targetCryptoKeyId with the key ID of the crypto driver that corresponds to job-

22 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

If so, CryIf shall set job->cryptoKeyId with the key ID of the crypto driver that

corresponds to job->jobPrimitiveInfo->cryIfKeyId.

Std\_ReturnType CryIf\_CancelJob (

*Parameters (in)* channelId Holds the identifier of the crypto channel.

*(inout)* job Pointer to the configuration of the job. Contains structures with

CRYPTO\_E\_JOB\_CANCELED

*Description* This interface dispatches the job cancellation function to the configured crypto

**[SWS\_CryIf\_00129]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00130]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_PARAM\_HANDLE to the DET

and return E\_NOT\_OK if the parameter channelId is out or range.

user and primitive relevant information.

E\_OK: Request successful, job has been removed E\_NOT\_OK: Request failed, job couldn't be removed

uint32 channelId, Crypto\_JobType\* job

**8.3.3 Job Cancellation Interface**

**8.3.3.1 CryIf\_CancelJob [SWS\_CryIf\_91014]**⌈

*Service ID [hex]* 0x0e

*(out)* None

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*Return value* Std\_Return-

Type

driver object.

E\_NOT\_OK if the module is not yet initialized.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* CryIf\_CancelJob

)

<span id="page-21-0"></span>⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

23 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

size does not match size of provided data

cryIfKeyId Holds the identifier of the key whose key element shall be set.

Id Holds the identifier of the key element which shall be set.

keyPtr Holds the pointer to the key data which shall be set as key

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key element

keyLength Contains the length of the key element in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

access was denied

key is not available

**[SWS\_CryIf\_00131]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_PARAM\_POINTER to the DET

CryIf\_CancelJob() shall call Crypto\_<vi>\_<ai>\_CancelJob() for the driver

and return E\_NOT\_OK if the parameter job is a null pointer.

**[SWS\_CryIf\_00132]** ⌈ If no errors are detected by CRYIF, the service

Std\_ReturnType CryIf\_KeyElementSet (

uint32 cryIfKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

element.

configuration mapped to the service and pass on the return value.

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.1 Key Setting Interface 8.3.4.1.1 CryIf\_KeyElementSet**

*Service Name* CryIf\_KeyElementSet

)

**[SWS\_CryIf\_91004]**⌈

*[hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

keyElement

**8.3.4 Key Management Interface**

<span id="page-22-0"></span>⌋()

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

24 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Parameters (in)* cryIfKeyId Holds the identifier of the key whose key elements shall be set

*Description* This function shall dispatch the set key element function to the configured crypto

**[SWS\_CryIf\_00049]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyElementSet shall report CRYIF\_E\_UNINIT to

**[SWS\_CryIf\_00050]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00052]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00053]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementSet shall report CRYIF\_E\_PARAM\_VALUE to the DET

CryIf\_KeyElementSet() shall call Crypto\_<vi>\_<ai>\_KeyElementSet() for

**[SWS\_CryIf\_00055]** ⌈ If no errors are detected by CRYIF, the service

the driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeySetValid (

to valid.

uint32 cryIfKeyId

the DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_KeyElementSet shall report

enabled: The function CryIf\_KeyElementSet shall report

and return E\_NOT\_OK if keyLength is zero.

driver object.

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

keyPtr is a null pointer. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.1.2 CryIf\_KeySetValid**

*Service Name* CryIf\_KeySetValid

)

**[SWS\_CryIf\_91005]**⌈

*Service ID [hex]* 0x05

*Parameters* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

⌋()

⌋ ()

*Syntax*

25 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

Id Holds the identifier of the key whose key element shall be returned.

*(inout)*

⌋()

⌋ ()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x06

*Parameters (out)* None

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.2 Key Extraction Interface 8.3.4.2.1 CryIf\_KeyElementGet**

*Name* CryIf\_KeyElementGet

)

*Sync/Async* Synchronous

cryIfKey

*Reentrancy* Reentrant

**[SWS\_CryIf\_91006]**⌈

*Return value* Std\_Return-

Type

driver object.

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function shall dispatch the set key valid function to the configured crypto

**[SWS\_CryIf\_00056]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00057]** ⌈ If development error detection for the CRYIF module is

to the DET and return E\_NOT\_OK if the parameter cryIfKeyId is out of range.

**[SWS\_CryIf\_00058]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeyElementGet (

uint32 cryIfKeyId, uint32 keyElementId, uint8\* resultPtr,

uint32\* resultLengthPtr

DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_KeySetValid shall report CRYIF\_E\_UNINIT to the

enabled: The function CryIf\_KeySetValid shall report CRYIF\_E\_PARAM\_HANDLE

CryIf\_KeySetValid() shall call Crypto\_<vi>\_<ai>\_KeySetValid() for the

busy

CRYPTO\_E\_BUSY: Request failed, Crypro Driver Object is

Holds the identifier of the key element which shall be returned.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the requested key

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read access

CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

of data that has been stored shall be stored.

*Description* This function shall dispatch the get key element function to the configured crypto

**[SWS\_CryIf\_00059]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyElementGet shall report CRYIF\_E\_UNINIT to

**[SWS\_CryIf\_00060]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00062]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00063]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

*(out)* resultPtr Holds the pointer of the buffer for the returned key element

E\_OK: Request successful E\_NOT\_OK: Request failed

element is not available

source key element

the DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

was denied

Holds a pointer to a memory location in which the length information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount

26 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

key Element Id

result Length Ptr

Std\_- Return-Type

driver object.

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

resultPtr is a null pointer. ⌋ (SRS\_CryptoStack\_00034)

resultLengthPtr is a null pointer.

⌋()

27 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

extract key element

requested key element is not available

E\_OK: Request successful E\_NOT\_OK: Request failed

busy

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.3 Key Copying Interface 8.3.4.3.1 CryIf\_KeyElementCopy**

*Service Name* CryIf\_KeyElementCopy

)

**[SWS\_CryIf\_91015]**⌈

*Service ID [hex]* 0x0f

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

⌋ ( )

*Syntax*

pointed by resultLengthPtr, is zero.

**[SWS\_CryIf\_00064]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00065]** ⌈ If no errors are detected by CRYIF, the service

the driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeyElementCopy (

source element.

for the copy operation.

destination element.

destination for the copy operation.

uint32 cryIfKeyId, uint32 keyElementId, uint32 targetCryIfKeyId, uint32 targetKeyElementId

*Reentrancy* Reentrant, but not for the same cryIfKeyId

targetCryIfKey

targetKey ElementId

Id

CRYIF\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK if the value, which is

CryIf\_KeyElementGet() shall call Crypto\_<vi>\_<ai>\_KeyElementGet() for

cryIfKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the source

Holds the identifier of the key whose key element shall be the

Holds the identifier of the key element which shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

enabled: The function CryIf\_KeyElementGet shall report

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

write key element

*Description* This function shall copy a key elements from one key to a target key.

return E\_NOT\_OK if the module is not yet initialized.

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_00115]** ⌈

⌋ (SRS\_CryptoStack\_00034)

⌋()

⌋ ( )

element sizes are not compatible

uninitialized source key element

**[SWS\_CryIf\_00110]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_UNINIT to the DET and

**[SWS\_CryIf\_00111]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_PARAM\_HANDLE to the

**[SWS\_CryIf\_00112]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter targetCryIfKeyId is out or range.

**[SWS\_CryIf\_00113]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyElementCopy() shall call Crypto\_<vi>\_<ai>\_KeyElementCopy()

**[SWS\_CryIf\_00114]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

If development error detection for the CRYIF is enabled: If requested key element of cryIfKeyId is available in targetCryIfKeyId, and if the source element size does not match the target key elements size, CryIf\_KeyElementCopy() shall report

CryIf\_KeyElementCopy() shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet() and setting the target key

for the driver configuration mapped to the service and pass on the return value.

DET and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

targetCryIfKeyId are located in the same Crypto Driver, the service

targetCryIfKeyId are located in different Crypto Drivers, the service

element via Crypto\_<vi>\_<ai>\_KeyElementSet().

CRYIF\_E\_KEY\_SIZE\_MISMATCH to the DET.

**8.3.4.3.2 CryIf\_KeyElementCopyPartial**

28 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

29 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

to extract key element

to write key element

**[SWS\_CryIf\_91018]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x12

*Sync/Async* Synchronous

*Service Name* CryIf\_KeyElementCopyPartial

)

uint32 cryIfKeyId, uint32 keyElementId,

*Reentrancy* Reentrant but not for the same cryIfKeyId

keyElementSource

keyElementTarget

keyElementCopy

targetKeyElement

Offset

Offset

Id

*Return value* Std\_ReturnType

Std\_ReturnType CryIf\_KeyElementCopyPartial (

source element.

cryIfKeyId Holds the identifier of the key whose key element shall be the

This is the offset of the source key element indicating the start

This is the offset of the target key element indicating the start

Holds the identifier of the key element which shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

keyElementId Holds the identifier of the key element which shall be the source for the copy operation.

index of the copy operation.

index of the copy operation.

Length Specifies the number of bytes that shall be copied.

destination element.

targetCryIfKeyId Holds the identifier of the key whose key element shall be the

destination for the copy operation.

E\_OK: Request successful E\_NOT\_OK: Request failed

requested key element is not available

element sizes are not compatible

busy

uint32 keyElementSourceOffset, uint32 keyElementTargetOffset, uint32 keyElementCopyLength, uint32 targetCryIfKeyId, uint32 targetKeyElementId

uninitialized source key element

**[SWS\_CryIf\_00137]** ⌈ If the Crypto Interface is not yet initialized and if development

CryIf\_KeyElementCopyPartial shall report CRYIF\_E\_UNINIT to the DET and

**[SWS\_CryIf\_00138]** ⌈ If cryIfKeyId, keyElementId, targetKeyElementId or targetCryIfKeyId is out of range and if development error detection for the Crypto Interface is enabled, the function CryIf\_KeyElementCopyPartial shall

**[SWS\_CryIf\_00139]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

Crypto\_<vi>\_<ai>\_KeyElementCopyPartial() for the driver configuration

**[SWS\_CryIf\_00140]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyElementCopyPartial() shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet(), copy the

Copies a key element to another key element. The keyElementOffsets and key ElementCopyLength allows to copy just parts of the source key element into the

*Description*

⌋()

⌋()

⌋()

⌋()

*Syntax*

*Available via* CryIf.h

return E\_NOT\_OK.

destination key element.

CryIf\_KeyElementCopyPartial() shall call

Crypto\_<vi>\_<ai>\_KeyElementSet().

⌋(SRS\_CryptoStack\_00034)

**8.3.4.3.3 CryIf\_KeyCopy [SWS\_CryIf\_91016]**⌈

*Service ID [hex]* 0x10

*Service Name* CryIf\_KeyCopy

)

mapped to the service and pass on the return value.

error detection for the Crypto Interface is enabled, the function

report CRYPTO\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK.

targetCryIfKeyId are located in the same Crypto Driver, the service

targetCryIfKeyId are located in different Crypto Drivers, the service

partial data to its destination and setting the target key element via

Std\_ReturnType CryIf\_KeyCopy (

uint32 cryIfKeyId, uint32 targetCryIfKeyId

30 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

cryIfKeyId Holds the identifier of the key whose key element shall be the

Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

31 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**[SWS\_CryIf\_00119]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyCopy() shall call Crypto\_<vi>\_<ai>\_KeyCopy() for the driver

*Sync/Async* Synchronous

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋()

Type

E\_NOT\_OK if the module is not yet initialized.

*Reentrancy* Reentrant but not for the same cryIfKeyId

targetCryIf KeyId

source element.

destination element.

E\_OK: Request successful E\_NOT\_OK: Request failed

extract key element

write key element

requested key element is not available

element sizes are not compatible

uninitialized source key element

*Description* This function shall copy all key elements from the source key to a target key.

**[SWS\_CryIf\_00116]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00117]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET and

**[SWS\_CryIf\_00118]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET and

return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

return E\_NOT\_OK if the parameter targetCryIfKeyId is out or range.

targetCryIfKeyId are located in the same Crypto Driver, the service

configuration mapped to the service and pass on the return value.

32 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

E\_OK: Request successful E\_NOT\_OK: Request failed

*Description* This function shall dispatch the random seed function to the configured crypto

cryIfKeyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_00121]** ⌈

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.4.1 CryIf\_RandomSeed**

**[SWS\_CryIf\_91007]**⌈

*Service ID [hex]* 0x07

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* CryIf.h

*Return value* Std\_Return-

Type

driver object.

*Reentrancy* Reentrant

*Syntax*

**8.3.4.4 Key Generation Interface**

*Service Name* CryIf\_RandomSeed

)

⌋ ( )

**[SWS\_CryIf\_00120]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and targetCryIfKeyId are located in different Crypto Drivers, the service CryIf\_KeyCopy() shall transfer the key elements of the source key to the target key. First, a list of key elements from cryIfKeyId and targetCryIfKeyId shall be read using the function Crypto\_<vi>\_<ai\_\_KeyElementdsIdGet(). All key elements from this list that are identical to each other shall be copied by reading each key element of cryIfKeyId with Crypto\_<vi>\_<ai>\_KeyElementGet() and setting the target key element of

If development error detection for the CRYIF is enabled: For all key elements of cryIfKeyId that are available in targetCryIfKeyId, if the source element size

does not match the target key elements size, CryIf\_KeyCopy() shall report

Std\_ReturnType CryIf\_RandomSeed (

generated.

to feed the seed.

seedLength Contains the length of the seed in bytes.

uint32 cryIfKeyId, const uint8\* seedPtr, uint32 seedLength

*Sync/Async* Sync or Async, depends on the configuration

targetCryIfKeyId via Crypto\_<vi>\_<ai>\_KeyElementSet().

CRYIF\_E\_KEY\_SIZE\_MISMATCH to the DET.

33 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

E\_OK: Request successful E\_NOT\_OK: Request failed

*Parameters (in)* cryIfKeyId Holds the identifier of the key which is to be updated with the

generated value.

**[SWS\_CryIf\_00068]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00069]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_HANDLE to the DET

**[SWS\_CryIf\_00070]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_POINTER to the DET

**[SWS\_CryIf\_00071]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_VALUE to the DET and

CryIf\_RandomSeed() shall call Crypto\_<vi>\_<ai>\_RandomSeed() for the

and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

and return E\_NOT\_OK if the parameter seedPtr is a null pointer.

**[SWS\_CryIf\_00072]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeyGenerate (

*Sync/Async* Synchronous or Asynchronous depending on the configuration

uint32 cryIfKeyId

E\_NOT\_OK if the module is not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.4.2 CryIf\_KeyGenerate**

*Service Name* CryIf\_KeyGenerate

)

**[SWS\_CryIf\_91008]**⌈

*Service ID [hex]* 0x08

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

return E\_NOT\_OK if seedLength is zero.

⌋()

⌋ ( )

*Syntax*

*Parameters* 

*Parameters* 

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

uninitialized source key element

*Description* This function shall dispatch the key generate function to the configured crypto

**[SWS\_CryIf\_00073]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00074]** ⌈ If development error detection for the CRYIF module is

to the DET and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

**[SWS\_CryIf\_00075]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

Std\_ReturnType CryIf\_KeyDerive (

uint32 cryIfKeyId, uint32 targetCryIfKeyId

key.

DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_KeyGenerate shall report CRYIF\_E\_UNINIT to the

enabled: The function CryIf\_KeyGenerate shall report CRYIF\_E\_PARAM\_HANDLE

CryIf\_KeyGenerate() shall call Crypto\_<vi>\_<ai>\_KeyGenerate() for the

driver object.

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.5 Key Derivation Interface**

*Service Name* CryIf\_KeyDerive

)

targetCryIf KeyId

**8.3.4.5.1 CryIf\_KeyDerive [SWS\_CryIf\_91009]**⌈

*Service ID [hex]* 0x09

*(inout)* None

*(out)* None

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋()

⌋ ( )

*Syntax*

34 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

cryIfKeyId Holds the identifier of the key which is used for key derivation.

Holds the identifier of the key which is used to store the derived

35 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Return value* Std\_Return-

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.6 Key Exchange Interface**

)

**8.3.4.6.1 CryIf\_KeyExchangeCalcPubVal**

*Name* CryIf\_KeyExchangeCalcPubVal

uint32 cryIfKeyId, uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

⌋()

range.

⌋ ( )

cryIfKeyId.

*Service* 

*Syntax*

**[SWS\_CryIf\_91010]**⌈

*Service ID* 0x0a

Type

object.

E\_OK: Request successful E\_NOT\_OK: Request failed

CRYPTO\_E\_BUSY.

**[SWS\_CryIf\_00076]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_UNINIT to the

**[SWS\_CryIf\_00077]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00122]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00081]** ⌈ If no errors are detected by CRYIF, the service

configuration mapped to the service and pass on the return value.

enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter targetCryIfKeyId is out or

CryIf\_KeyDerive() shall call Crypto\_<vi>\_<ai>\_KeyDerive() for the driver

The key derivation service needs a salt and password to derivate a new key. The salt

and the password therefore are stored as key elements in the key referred by

Std\_ReturnType CryIf\_KeyExchangeCalcPubVal (

DET and return E\_NOT\_OK if the module is not yet initialized.

uninitialized source key element

*Description* This function shall dispatch the key derive function to the configured crypto driver

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

CRYPTO\_E\_BUSY: Crypto Driver Object has returned

36 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*(in)* cryIfKeyId Holds the identifier of the key which shall be used for the key exchange

*Description* This function shall dispatch the key exchange public value calculation function to the

**[SWS\_CryIf\_00082]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_UNINIT to the DET and return E\_NOT\_OK if the module is not yet

**[SWS\_CryIf\_00083]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00084]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00085]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

Holds a pointer to the memory location in which the public value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual length of the returned value shall be

ValuePtr Contains the pointer to the data where the public value shall be stored.

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_EMPTY: Request failed because of uninitialized

protocol.

stored.

configured crypto driver object.

E\_OK: Request successful E\_NOT\_OK: Request failed

source key element

*[hex]*

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

publicValuePtr is a null pointer.

pubValueLengthPtr is a null pointer.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*(out)*

⌋()

initialized.

*Sync/Async* Synchronous

public Value LengthPtr

public

Std\_- Return-Type

*Reentrancy* Reentrant

37 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Description* This function shall dispatch the key exchange common shared secret calculation

busy

function to the configured crypto driver object.

**[SWS\_CryIf\_00086]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK if the value, which is

Crypto\_<vi>\_<ai>\_KeyExchangeCalcPubVal() for the driver configuration

Std\_ReturnType CryIf\_KeyExchangeCalcSecret (

cryIfKeyId Holds the identifier of the key which shall be used for the

Length Contains the length of the partner's public value in bytes.

E\_OK: Request successful E\_NOT\_OK: Request failed

uninitialized source key element

Holds the pointer to the memory location which contains the

CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_EMPTY: Request failed because of

key exchange protocol.

partner's public value.

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

**[SWS\_CryIf\_00087]** ⌈ If no errors are detected by CRYIF, the service

pointed by pubValueLengthPtr, is zero.

**8.3.4.6.2 CryIf\_KeyExchangeCalcSecret**

)

Ptr

*Service Name* CryIf\_KeyExchangeCalcSecret

partnerPublicValue

partnerPublicValue

CryIf\_KeyExchangeCalcPubVal() shall call

mapped to the service and pass on the return value.

uint32 cryIfKeyId,

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_91011]**⌈

*[hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋ ( )

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* CryIf.h

*Return value* Std\_ReturnType

38 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

void CryIf\_CallbackNotification (

Crypto\_JobType\* job, Crypto\_ResultType result

**[SWS\_CryIf\_00090]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_UNINIT to the DET and return E\_NOT\_OK if the module is not yet

**[SWS\_CryIf\_00091]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00092]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00094]** ⌈ If development error detection for the CRYIF module is

Crypto\_<vi>\_<ai>\_KeyExchangeCalcSecret() for the driver configuration

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

**[SWS\_CryIf\_00095]** ⌈ If no errors are detected by CRYIF, the service

CRYIF\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK if

⌋()

initialized.

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

<span id="page-37-0"></span>⌋ ( )

partnerPubValueLength is zero.

**8.4 Call-back notifications**

**[SWS\_CryIf\_91013]**⌈

*Syntax*

partnerPublicValuePtr is a null pointer.

CryIf\_KeyExchangeCalcSecret() shall call

mapped to the service and pass on the return value.

<span id="page-37-1"></span>This is a list of functions provided for other modules.

**8.4.1 CryIf\_CallbackNotification**

*Service Name* CryIf\_CallbackNotification

)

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

cryptographic operation.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

39 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

This chapter defines all interfaces, which are required to fulfill the core functionality of

*Service ID [hex]* 0x0d

*(inout)* None

*(out)* None

*Return value* void --

*Available via* CryIf.h

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

<span id="page-38-1"></span>**8.5 Expected Interfaces**

**8.5.1 Mandatory Interfaces**

*File Description*

and pass on the result.

the CryIf module. **[SWS\_CryIf\_91100]**⌈

*API Function Header* 

<span id="page-38-0"></span>⌋ ( )

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Notifies the CSM that a job has finished. This function is used by the underlying layer (CRYIF). The function name itself is derived from "{CsmJob/CsmJobPrimitiveCallbackRef}/CsmCallbackFunc".

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

this callout shall be called.

This chapter defines all interfaces, which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

40 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

Csm\_Callback-

Det\_Report-

<span id="page-39-0"></span>⌋()

⌋()

Notification Csm.h

**8.5.2 Optional Interfaces**

*API Function Header File Description*

functionality of the CryIf module.

**[SWS\_CryIf\_91101]**⌈

41 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-40-0"></span>**9 Sequence diagrams**

N/A.

42 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-41-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_CryIf\_00001 :** 

*Module Description* Configuration of the Crypto Interface.

*Container Name Multiplicity Scope / Dependency* 

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-12-0) and Chapter [8.](#page-15-0)

<span id="page-41-3"></span>For details refer to the chapter 10.1.2 "Variants" in *SWS\_BSWGeneral.*

CryIfChannel 0..\* Container for incorporation of CryIfChannel. CryIfGeneral 1 Container for incorporation of CryIfGeneral. CryIfKey 0..\* Container for incorporation of CryIfKey.

CryIf: EcucModuleDef

CryIfGeneral: EcucParamConfContainerDef

+container

+container +container

CRYIF.

<span id="page-41-2"></span>start from zero.

**10.1.1 Variants**

**10.1.2 CryIf**

*Included Containers* 

lowerMultiplicity = 0 upperMultiplicity = 1

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Module Name CryIf*

*Post-Build Variant Support* false

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-41-1"></span>Chapter 10.2 specifies additionally published information of the module CRYIF.

The following chapters summarize all configuration parameters. The detailed

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

EcucBooleanParamDef

CryIfVersionInfoApi: EcucBooleanParamDef

defaultValue = false

defaultValue = false

43 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-42-0"></span>**10.1.3 CryIfGeneral**

*Parent Container* CryIf

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false

*Scope / Dependency* scope: local

CryIfGeneral:

*Default value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CryIf\_00009 :** 

*SWS Item* **ECUC\_CryIf\_00010 :**  *Name* CryIfDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CryIf\_00011 :**  *Name* CryIfVersionInfoApi *Parent Container* CryIfGeneral

*Type* EcucBooleanParamDef

*Description* Container for incorporation of CryIfGeneral.

*Description* Switches the development error detection and notification on or off. true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Pre-processor switch to enable and disable availability of the API

True: API CryIf\_GetVersionInfo() is available False: API CryIf\_GetVersionInfo() is not available.

EcucParamConfContainerDef CryIfDevErrorDetect:

+parameter

+parameter

CryIf\_GetVersionInfo().

*Container Name* CryIfGeneral

*Parent Container* CryIfGeneral

Specifies to which crypto channel the CSM queue is connected to.

Specifies to which Crypto Driver Object the crypto channel is connected to

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

44 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CryIfDriverObjectRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

CryIfChannelId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true

<span id="page-43-0"></span>**10.1.4 CryIfChannel**

*Parent Container* CryIf

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Post-Build Variant* 

*No Included Containers* 

CryIfChannel: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-43-1"></span>**10.1.5 CryIfKey**

*Container Name* CryIfKey *Parent Container* CryIf

*SWS Item* **ECUC\_CryIf\_00003 :** 

*Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Post-Build Variant* 

*SWS Item* **ECUC\_CryIf\_00002 :** 

*SWS Item* **ECUC\_CryIf\_00004 :** 

*Description* Identifier of the crypto channel.

*Description* Container for incorporation of CryIfChannel.

*Description* This parameter refers to a Crypto Driver Object.

*Type* Symbolic name reference to [ CryptoDriverObject ]

+parameter

*Container Name* CryIfChannel

*Name* CryIfChannelId *Parent Container* CryIfChannel

*Range* 0 .. 4294967295

*SWS Item* **ECUC\_CryIf\_00005 :**  *Name* CryIfDriverObjectRef

*Parent Container* CryIfChannel

AUTOSAR CP R19-11

CryptoDriverObject: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

45 of 45 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Description* Container for incorporation of CryIfKey.

Specifies to which CryIf key the CSM key is mapped to.

Specifies to which crypto driver key the CryIf key is mapped to.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

CryIfKeyId: EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

CryIfKeyRef: EcucReferenceDef requiresSymbolicNameValue = true

min = 0

*SWS Item* **ECUC\_CryIf\_00007 :** 

*Description* Identifier of the CryIf key.

*Name* CryIfKeyId *Parent Container* CryIfKey

*Range* 0 .. 4294967295

*Name* CryIfKeyRef *Parent Container* CryIfKey

*SWS Item* **ECUC\_CryIf\_00008 :** 

*Description* This parameter refers to the crypto driver key.

*Type* Symbolic name reference to [ CryptoKey ]

+parameter

+reference

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

CryIfKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Post-Build Variant Value* false *Scope / Dependency* scope: local

<span id="page-44-0"></span>**10.2 Published Information**

AUTOSAR CP R19-11

CryptoKey: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination