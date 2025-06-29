minor corrections, clarifications and

Initial Release

editorial changes; For details please refer to the ChangeDocumentation

1 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**Document Title** Specification of Crypto

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Identification No** 806

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Interface

**Document Change History**

2 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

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

5 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

Interface.

AUTOSAR Basic Software Module Crypto Interface (CRYIF).

This specification specifies the functionality, API and the configuration of the

The Crypto Interface module is located between the low level Crypto solutions (Crypto Driver [\[4\]](#page-7-4) and SW-based CDD) and the upper service layer (Crypto Service Manager [\[5\]\)](#page-7-5). It represents the interface to the services of the Crypto Driver(s) for the

The Crypto Interface module provides a unique interface to manage different Crypto HW and SW solutions like HSM, SHE or SW-based CDD. Thus multiple underlying internal and external Crypto HW as well as SW solutions can be utilized by the

Crypto Service Manager module based on a mapping scheme maintained by Crypto

upper service layer. A AUTOSAR Layered View can be found in [Figure 7.1.](#page-13-3)

6 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

*Description:*

CDD Complex Device Driver CSM Crypto Service Manager

DEM Diagnostic Event Manager

HSM Hardware Security Module

SHE Security Hardware Extension

operations.

Crypto Driver.

algorithm.

Key A Key can be referenced by a job in the Csm.

management functions.

Key Type A key type consists of references to key elements.

Key Element Key elements are used to store data. This data can be e.g. key material or the IV needed for AES encryption.

Job A job is an instance of a configured cryptographic primitive. Crypto Primitive A crypto primitive is an instance of a configured cryptographic

input data.

calculations.

CRYIF Crypto Interface CRYPTO Crypto Driver

HW Hardware

<span id="page-5-1"></span>SW Software

**2.1 Glossary of Terms**

*Terms: Description:*

Crypto Driver

Object

DET Default Error Tracer

*Abbreviation / Acronym:*

The glossary below includes acronyms and abbreviations relevant to the Crypto

A Crypto Driver Object is an instance of a crypto module (hardware or software), which is able to perform one or more different crypto

In the Crypto Driver, the key references a specific key type.

It can also be used to configure the behaviour oft he key

Channel A channel is the path from a Crypto Service Manager queue via the Crypto Interface to a specific Crypto Driver Object.

Operation An operation of a crypto primitive declares what part of the crypto

The key types are typically pre-configured by the vendor of the

primitive shall be performed. There are three different operations: START Operation indicates a new request of a crypto primitive, and it shall cancel all previous requests. UPDATE Operation indicates, that the crypto primitive expect

FINISH Operation indicates, that after this part all data are fed

It is also possible to perform more than one operation at once by

completely and the crypto primitive can finalize the

Interface module that are not included in the AUTOSAR glossary [\[7\].](#page-7-6)

concatenating the corresponding bits of the operation mode

priority (as well in value), the more immediate the job will be executed. The priority of a cryptographic job is part of the

> The job is not processed immediately when calling a corresponding function. Usually, the caller is informed via a callback function when the job has been finished.

The job is processed immediately when calling a corresponding function. When the function returns, a

Priority The priority of a job defines the importance of it. The higher the

result will be available.

argument.

configuration. Processing Indicates the kind of job processing.

> Asynchro nous

Synchron

ous

7 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

8 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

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

9 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

in the Crypto Driver specification [\[4\].](#page-7-4)

**4.2 Applicability to car domains**

<span id="page-8-2"></span>the same interface above.

are to be used.

The Crypto Interface is specifically designed to operate with one or multiple underlying Crypto Drivers. Several Crypto Driver modules covering different HW processing units or cores are represented by just one generic interface as specified

Any software based Crypto Driver shall be implemented as a CDD represented by

The Crypto Interface can be used for all domain applications when security features

<span id="page-8-1"></span>**4.1 Limitations**

10 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

returned back to the CSM by the CRYIF.

**5.1.1 Code file structure**

that contains the entire CRYIF code.

**5.1.2 Header file structure** 

Crypto Drivers.

<span id="page-9-2"></span>**5.1 File structure**

specification completely.

underlying crypto drivers. ⌋(SRS\_BSW\_00346)

⌋(SRS\_BSW\_00345)

⌋(SRS\_BSW\_00348)

structure, which shall be as follows:

CryIf\_Cbk.h shall include CryIf.h.

CryIf.h shall include Csm\_Types.h and CryIf\_Cfg.h. CryIf.c shall include CryIf.h, Crypto.h and Csm\_Cbk.h.

⌋()

<span id="page-9-1"></span>⌋()

⌋()

<span id="page-9-3"></span>⌋()

services.

⌋()

**[SWS\_CryIf\_00001]** ⌈The Crypto Interface (CRYIF) shall be able to be called by the Crypto Service Manager (CSM), and forward its service requests to the underlying

**[SWS\_CryIf\_00002]** ⌈The CRYIF shall be able to access the underlying Crypto Drivers to calculate results with their cryptographic services. These results shall be

**[SWS\_CryIf\_00003]** ⌈ The code file structure shall not be defined within this

**[SWS\_CryIf\_00004]** ⌈ The code file structure shall contain one source file CryIf.c,

**[SWS\_CryIf\_00005]** ⌈The header file structure shall contain an application interface header file CryIf.h, which provides the function prototypes to access the CRYIF

**[SWS\_CryIf\_00006]** ⌈The header file structure shall contain a callback interface CryIf\_Cbk.h, which provides the callback function prototype to be used by the

**[SWS\_CryIf\_00007]** ⌈ The header file structure shall contain a configuration header

**[SWS\_CryIf\_00008]** ⌈The Figure (CRYIF file dependencies) shows the include file

CryIf\_Cfg.h, that provides the configuration parameters for the CRYIF.

11 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**Figure 5.1: CRYIF file dependencies**

12 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00345 BSW Modules shall

SRS\_BSW\_00346 All AUTOSAR Basic

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00360 AUTOSAR Basic

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have

SRS\_CryptoStack\_00034 The Crypto Interface

**Requirement Description Satisfied by**

SWS\_CryIf\_91000

SWS\_CryIf\_00007

SWS\_CryIf\_00006

SWS\_CryIf\_00008

SWS\_CryIf\_91000

SWS\_CryIf\_91013

SWS\_CryIf\_91013

SWS\_CryIf\_91001

SWS\_CryIf\_91000

SWS\_CryIf\_00014, SWS\_CryIf\_00016, SWS\_CryIf\_00017, SWS\_CryIf\_00027, SWS\_CryIf\_00028, SWS\_CryIf\_00029, SWS\_CryIf\_00049, SWS\_CryIf\_00050, SWS\_CryIf\_00052, SWS\_CryIf\_00053, SWS\_CryIf\_00056, SWS\_CryIf\_00057, SWS\_CryIf\_00059, SWS\_CryIf\_00060, SWS\_CryIf\_00062, SWS\_CryIf\_00063,

Module shall be able to initialize variables and hardware in a separate initialization function

support pre-compile

Software Modules shall provide at least a basic set of module files

types and constants shall be placed and organized in a standard

functions implemented by AUTOSAR Basic Software Modules shall

Software Modules callback functions shall avoid return types other than void if possible

Software Modules callback functions are allowed to have parameters

provide a function to read out the version information of a dedicated module implementation

configuration structure as single parameter

shall report detected development errors to the Default Error Tracer

a pointer to a

type header file

be void

configuration

SWS\_CryIf\_00064, SWS\_CryIf\_00068, SWS\_CryIf\_00069, SWS\_CryIf\_00070, SWS\_CryIf\_00071, SWS\_CryIf\_00073, SWS\_CryIf\_00074, SWS\_CryIf\_00076, SWS\_CryIf\_00077, SWS\_CryIf\_00082, SWS\_CryIf\_00083, SWS\_CryIf\_00084, SWS\_CryIf\_00085, SWS\_CryIf\_00086, SWS\_CryIf\_00090, SWS\_CryIf\_00091, SWS\_CryIf\_00092, SWS\_CryIf\_00093, SWS\_CryIf\_00094, SWS\_CryIf\_00098, SWS\_CryIf\_00099, SWS\_CryIf\_00104, SWS\_CryIf\_00107, SWS\_CryIf\_00108, SWS\_CryIf\_00110, SWS\_CryIf\_00111, SWS\_CryIf\_00112, SWS\_CryIf\_00113, SWS\_CryIf\_00115, SWS\_CryIf\_00116, SWS\_CryIf\_00117, SWS\_CryIf\_00118, SWS\_CryIf\_00119, SWS\_CryIf\_00121, SWS\_CryIf\_00122, SWS\_CryIf\_00123, SWS\_CryIf\_00124, SWS\_CryIf\_00125, SWS\_CryIf\_00126, SWS\_CryIf\_00127, SWS\_CryIf\_00129, SWS\_CryIf\_00130,

SWS\_CryIf\_00131

SWS\_CryIf\_00009

SRS\_CryptoStack\_00086 The CSM module shall

distinguish between

error types

13 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

14 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CRYIF\_E\_UNINIT 0x00

CRYIF\_E\_INIT\_FAILED 0x01

CRYIF\_E\_PARAM\_POINTER 0x02

**Figure 7.1: AUTOSAR Layered View with Crypto-Interface**

<span id="page-13-0"></span>**7 Functional specification**

realized in hardware or software.

<span id="page-13-3"></span><span id="page-13-2"></span><span id="page-13-1"></span>**7.1 Error classification**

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

15 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

pointer).

range).

value).

API request called with invalid parameter (out of

API request called with invalid parameter (invalid

Source key element size does not match the target

<span id="page-14-0"></span>⌋ (SRS\_CryptoStack\_00086)

**7.1.2 Runtime Errors**

**7.1.3 Transient Faults**

**7.1.4 Production Errors**

<span id="page-14-3"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

There are no production errors.

<span id="page-14-2"></span>There are no transient faults.

<span id="page-14-1"></span>There are no runtime errors.

key elements size.

16 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-15-2"></span>The Crypto Stack API uses the key element index definition from the CSM module.

<span id="page-15-0"></span>**8 API specification**

<span id="page-15-1"></span>**8.1 Imported types** 

**[SWS\_CryIf\_00011]** ⌈Imported Types

*Module Imported Type* Csm Crypto\_JobType

Std\_Types Std\_ReturnType

**[SWS\_CryIf\_00012]** ⌈

*Description:* --

**8.2 Type Definitions**

There are no type definitions.

⌋ ()

⌋()

In this chapter, all types included from the following files are listed:

The Crypto Stack API uses the following extension to Std\_ReturnType:

*Range:* CRYPTO\_E\_BUSY 0x02 The service request failed because the

CRYPTO\_E\_SMALL\_BUFFER 0x03 The service request failed because the

CRYPTO\_E\_ENTROPY\_EXHAUSTION 0x04 The service request failed because the

CRYPTO\_E\_QUEUE\_FULL 0x05 The service request failed because the

CRYPTO\_E\_KEY\_READ\_FAIL 0x06 The service request failed, because key

CRYPTO\_E\_KEY\_WRITE\_FAIL 0x07 The service request failed because the

CRYPTO\_E\_KEY\_NOT\_AVAILABLE 0x08 The service request failed because the

CRYPTO\_E\_KEY\_NOT\_VALID 0x09 The service request failed because the

CRYPTO\_E\_KEY\_SIZE\_MISMATCH 0x0A The service request failed because the

CRYPTO\_E\_COUNTER\_OVERFLOW 0x0B The service request failed because the

CRYPTO\_E\_JOB\_CANCELED 0x0C The service request failed because the

result

is exhausted

queue is full

writing access failed

key is not available

key size does not match.

counter is overflowed.

Job has been canceled.

key is invalid.

service is still busy

provided buffer is too small to store the

entropy of the random number generator

element extraction is not allowed

Crypto\_VerifyResultType

Csm\_ResultType

Std\_VersionInfoType

17 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-16-0"></span>**8.3 Function definitions**

**8.3.1 General API**

*Syntax:* void CryIf\_Init(

)

None

*Description:* Initializes the CRYIF module.

report CRYIF\_E\_INIT\_FAILED to the DET.

void

**8.3.1.1 CryIf\_Init [SWS\_CryIf\_91000]** ⌈ *Service name:* CryIf\_Init

*Service ID[hex]:* 0x00

*Parameters (in):* None

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00034)

**8.3.1.2 CryIf\_GetVersionInfo**

*Service name:* CryIf\_GetVersionInfo

)

None

*Syntax:* void CryIf\_GetVersionInfo(

**[SWS\_CryIf\_91001]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

⌋ (SRS\_BSW\_00407)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Return value:* void --

*Parameters (inout):*

⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-16-1"></span>This is a list of functions provided for upper layer modules.

*Return value:* void --

**[SWS\_CryIf\_00014]** ⌈ If the initialization of the CRYIF module fails, the CRYIF shall

**[SWS\_CryIf\_00015]** ⌈ The service CryIf\_Init() shall initialize the global variables

Std\_VersionInfoType\* versioninfo

*Parameters (in):* versioninfo Pointer to where to store the version information of this module.

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

and data structures of the CRYIF including flags and buffers.

*Description:* Returns the version information of this module.

18 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Description:* This interface dispatches the received jobs to the configured crypto driver object.

to store the result

E\_NOT\_OK: Request Failed

element has the wrong size.

job Pointer to the configuration of the job. Contains structures with user and primitive relevant information.

> CRYPTO\_E\_BUSY: Request Failed, Crypro Driver Object is Busy CRYPTO\_E\_KEY\_NOT\_VALID, Request failed, the key is not

CRYPTO\_E\_KEY\_SIZE\_MISMATCH, Request failed, a key

CRYPTO\_E\_QUEUE\_FULL: Request failed, the queue is full CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

CRYPTO\_E\_JOB\_CANCELED: The service request failed

because the synchronous Job has been canceled.

**[SWS\_CryIf\_00016]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00017]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter versioninfo is a null

To unite a single call function and a streaming approach for the crypto services, there is one interface CryIf\_ProcessJob(). Its Crypto\_JobType job parameter

performed. These operation modes can be mixed, and execute multiple operations at

>jobPrimitiveInputOutput.mode), which can be set as "START", "UPDATE", "FINISH" or combination of them. It declares explicitly what operation shall be

To process a crypto service with a single call with Crypto\_ProcessJob() the operation mode is a disjunction of the 3 modes "START|UPDATE|FINISH".

enabled: The function CryIf\_GetVersionInfo shall report

contains a Crypto\_OperationModeType flag field (job-

*Syntax:* Std\_ReturnType CryIf\_ProcessJob(

*Sync/Async:* Sync or Async, depends on the configuration

uint32 channelId, Crypto\_JobType\* job

*Parameters (in):* channelId Holds the identifier of the crypto channel.

Std\_ReturnType E\_OK: Request successful

valid

the DET if the module is not yet initialized.

**8.3.2 Job Processing Interface**

⌋ (SRS\_CryptoStack\_00034)

<span id="page-17-0"></span>⌋ (SRS\_CryptoStack\_00034)

**8.3.2.1 CryIf\_ProcessJob**

**[SWS\_CryIf\_91003]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Reentrancy:* Reentrant

*Service name:* CryIf\_ProcessJob

)

pointer.

once.

enabled: The function CryIf\_GetVersionInfo shall report CRYIF\_E\_UNINIT to

19 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

job Pointer to the configuration of the job. Contains structures with user and primitive relevant information.

E\_NOT\_OK: Request Failed, job couldn't be removed

**[SWS\_CryIf\_00027]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00028]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_PARAM\_HANDLE to the DET

**[SWS\_CryIf\_00029]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_ProcessJob shall report CRYIF\_E\_PARAM\_POINTER to the DET

CryIf\_ProcessJob() shall call Crypto\_<vi>\_<ai>\_ProcessJob() for the

and return E\_NOT\_OK if the parameter channelId is out or range.

and return E\_NOT\_OK if the parameter job is a null pointer.

**[SWS\_CryIf\_00044]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

E\_NOT\_OK if the module is not yet initialized.

**8.3.3 Job Cancellation Interface**

*Syntax:* Std\_ReturnType CryIf\_CancelJob(

driver object.

E\_NOT\_OK if the module is not yet initialized.

uint32 channelId, Crypto\_JobType\* job

*Parameters (in):* channelId Holds the identifier of the crypto channel.

*Return value:* Std\_ReturnType E\_OK: Request successful, job has been removed

*Description:* This interface dispatches the job cancellation function to the configured crypto

**[SWS\_CryIf\_00129]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_UNINIT to the DET and return

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.3.1 CryIf\_CancelJob [SWS\_CryIf\_91014]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00034)

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* CryIf\_CancelJob

)

⌋ ()

<span id="page-18-0"></span>⌋()

20 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**[SWS\_CryIf\_00130]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_PARAM\_HANDLE to the DET

**[SWS\_CryIf\_00131]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_CancelJob shall report CRYIF\_E\_PARAM\_POINTER to the DET

CryIf\_CancelJob() shall call Crypto\_<vi>\_<ai>\_CancelJob() for the driver

cryIfKeyId Holds the identifier of the key whose key element shall be set. keyElementId Holds the identifier of the key element which shall be set. keyPtr Holds the pointer to the key data which shall be set as key

> CRYPTO\_E\_BUSY: Request failed, Crypto Driver Object is busy CRYPTO\_E\_KEY\_WRITE\_FAIL:Request failed because write

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed because

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

element size does not match size of provided data.

keyLength Contains the length of the key element in bytes.

E\_NOT\_OK: Request failed

access was denied

the key is not available.

*Description:* This function shall dispatch the set key element function to the configured crypto

and return E\_NOT\_OK if the parameter channelId is out or range.

and return E\_NOT\_OK if the parameter job is a null pointer.

**[SWS\_CryIf\_00132]** ⌈ If no errors are detected by CRYIF, the service

configuration mapped to the service and pass on the return value.

*Syntax:* Std\_ReturnType CryIf\_KeyElementSet(

uint32 cryIfKeyId, uint32 keyElementId, const uint8\* keyPtr, uint32 keyLength

element.

Std\_ReturnType E\_OK: Request successful

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.1 Key Setting Interface 8.3.4.1.1 CryIf\_KeyElementSet**

*Service name:* CryIf\_KeyElementSet

)

None

driver object.

**[SWS\_CryIf\_91004]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.4 Key Management Interface**

<span id="page-19-0"></span>⌋()

21 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**[SWS\_CryIf\_00049]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyElementSet shall report CRYIF\_E\_UNINIT to

**[SWS\_CryIf\_00050]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00052]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00055]** ⌈ If no errors are detected by CRYIF, the service

the driver configuration mapped to the service and pass on the return value.

**[SWS\_CryIf\_00053]** ⌈ If development error detection for the Crypto Driver is enabled: The function CryIf\_KeyElementSet shall report CRYIF\_E\_PARAM\_VALUE to the

CryIf\_KeyElementSet() shall call Crypto\_<vi>\_<ai>\_KeyElementSet() for

*Parameters (in):* cryIfKeyId Holds the identifier of the key whose key elements shall be set to

E\_NOT\_OK: Request Failed

*Description:* This function shall dispatch the set key valid function to the configured crypto

CRYPTO\_E\_BUSY: Request Failed, Crypro Driver Object is

the DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_KeyElementSet shall report

enabled: The function CryIf\_KeyElementSet shall report

DET and return E\_NOT\_OK if keyLength is zero.

*Syntax:* Std\_ReturnType CryIf\_KeySetValid(

uint32 cryIfKeyId

valid.

Std\_ReturnType E\_OK: Request successful

Busy

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

keyPtr is a null pointer. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.1.2 CryIf\_KeySetValid [SWS\_CryIf\_91005]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* CryIf\_KeySetValid

)

None

driver object.

⌋ ()

22 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Description:* This function shall dispatch the get key element function to the configured crypto

**[SWS\_CryIf\_00056]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00057]** ⌈ If development error detection for the CRYIF module is

to the DET and return E\_NOT\_OK if the parameter cryIfKeyId is out of range.

**[SWS\_CryIf\_00058]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

DET and return E\_NOT\_OK if the module is not yet initialized.

*Syntax:* Std\_ReturnType CryIf\_KeyElementGet(

uint32 cryIfKeyId, uint32 keyElementId, uint8\* resultPtr,

uint32\* resultLengthPtr

returned.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.2 Key Extraction Interface 8.3.4.2.1 CryIf\_KeyElementGet**

*Service name:* CryIf\_KeyElementGet

)

driver object.

**[SWS\_CryIf\_91006]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

enabled: The function CryIf\_KeySetValid shall report CRYIF\_E\_UNINIT to the

enabled: The function CryIf\_KeySetValid shall report CRYIF\_E\_PARAM\_HANDLE

CryIf\_KeySetValid() shall call Crypto\_<vi>\_<ai>\_KeySetValid() for the

cryIfKeyId Holds the identifier of the key whose key element shall be

resultLengthPtr Holds a pointer to a memory location in which the length

data that has been stored shall be stored.

requested key element is not available

*Parameters (out):* resultPtr Holds the pointer of the buffer for the returned key element

access was denied

to store the result

E\_NOT\_OK: Request Failed

Std\_ReturnType E\_OK: Request successful

keyElementId Holds the identifier of the key element which shall be returned.

information is stored. On calling this function this parameter shall contain the size of the buffer provided by resultPtr. If the key element is configured to allow partial access, this parameter contains the amount of data which should be read from the key element. The size may not be equal to the size of the provided buffer anymore. When the request has finished, the amount of

CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is Busy

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed because read

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too small

23 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

source element.

cryIfKeyId Holds the identifier of the key whose key element shall be the

keyElementId Holds the identifier of the key element which shall be the

**[SWS\_CryIf\_00059]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyElementGet shall report CRYIF\_E\_UNINIT to

**[SWS\_CryIf\_00060]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00062]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00063]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00064]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00065]** ⌈ If no errors are detected by CRYIF, the service

the driver configuration mapped to the service and pass on the return value.

CRYIF\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK if the value, which is

CryIf\_KeyElementGet() shall call Crypto\_<vi>\_<ai>\_KeyElementGet() for

the DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

enabled: The function CryIf\_KeyElementGet shall report

*Syntax:* Std\_ReturnType CryIf\_KeyElementCopy( uint32 cryIfKeyId, uint32 keyElementId, uint32 targetCryIfKeyId, uint32 targetKeyElementId

*Reentrancy:* Reentrant, but not for the same cryIfKeyId

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

resultPtr is a null pointer. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.3 Key Copying Interface 8.3.4.3.1 CryIf\_KeyElementCopy**

*Service name:* CryIf\_KeyElementCopy

)

**[SWS\_CryIf\_91015]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (in):*

*Sync/Async:* Synchronous

⌋ ( )

resultLengthPtr is a null pointer.

pointed by resultLengthPtr, is zero.

source for the copy operation.

E\_NOT\_OK: Request Failed

destination element.

extract key element

to write key element.

**[SWS\_CryIf\_00110]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_UNINIT to the DET and

**[SWS\_CryIf\_00111]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_PARAM\_HANDLE to the

**[SWS\_CryIf\_00112]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyElementCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter targetCryIfKeyId is out or range.

**[SWS\_CryIf\_00113]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyElementCopy() shall call Crypto\_<vi>\_<ai>\_KeyElementCopy()

**[SWS\_CryIf\_00114]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyElementCopy() shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet() and setting the target key

for the driver configuration mapped to the service and pass on the return value.

DET and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

targetCryIfKeyId are located in the same Crypto Driver, the service

targetCryIfKeyId are located in different Crypto Drivers, the service

element via Crypto\_<vi>\_<ai>\_KeyElementSet().

Std\_ReturnType E\_OK: Request successful

Busy

*Description:* This function shall copy a key elements from one key to a target key.

*Parameters (inout):*

*Return value:*

⌋ ()

⌋ ( )

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_00115]** ⌈

None

return E\_NOT\_OK if the module is not yet initialized.

targetCryIfKeyId Holds the identifier of the key whose key element shall be the

CRYPTO\_E\_BUSY: Request Failed, Crypto Driver Object is

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

targetKeyElementId Holds the identifier of the key element which shall be the destination for the copy operation.

requested key element is not available

element sizes are not compatible.

24 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

25 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

If a key element of cryIfKeyId is not available in targetCryIfKeyId, the key

CryIf\_KeyElementCopy()shall report CRYIF\_E\_KEY\_SIZE\_MISMATCH to the

cryIfKeyId Holds the identifier of the key whose key element shall be the

targetCryIfKeyId Holds the identifier of the key whose key element shall be the

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_KEY\_NOT\_AVAILABLE: Request failed, the

CRYPTO\_E\_KEY\_READ\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_WRITE\_FAIL: Request failed, not allowed to

CRYPTO\_E\_KEY\_SIZE\_MISMATCH: Request failed, key

element shall not be copied and no error code shall be returned.

uint32 cryIfKeyId, uint32 targetCryIfKeyId

source element.

Std\_ReturnType E\_OK: Request successful

destination element.

extract key element

write key element.

*Description:* This function shall copy all key elements from the source key to a target key.

**[SWS\_CryIf\_00116]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00117]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET and

**[SWS\_CryIf\_00118]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_KeyCopy shall report CRYIF\_E\_PARAM\_HANDLE to the DET and

return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

return E\_NOT\_OK if the parameter targetCryIfKeyId is out or range.

E\_NOT\_OK: Request Failed

requested key element is not available

element sizes are not compatible.

DET and return E\_NOT\_OK. ⌋ (SRS\_CryptoStack\_00034)

*Service name:* CryIf\_KeyCopy

*Sync/Async:* Synchronous

)

None

E\_NOT\_OK if the module is not yet initialized.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*Syntax:* Std\_ReturnType CryIf\_KeyCopy(

*Reentrancy:* Reentrant, but not for the same cryIfKeyId

**8.3.4.3.2 CryIf\_KeyCopy [SWS\_CryIf\_91016]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

If the source element size does not match the target key elements size,

26 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**[SWS\_CryIf\_00068]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_UNINIT to the DET and return

**[SWS\_CryIf\_00119]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyCopy() shall call Crypto\_<vi>\_<ai>\_KeyElementCopy() for the

**[SWS\_CryIf\_00120]** ⌈ If no errors are detected by CRYIF and the cryIfKeyId and

CryIf\_KeyCopy() shall copy the provided key element by getting the element with Crypto\_<vi>\_<ai>\_KeyElementGet() and setting the target key element via

If a key element of cryIfKeyId is not available in targetCryIfKeyId, the key

CryIf\_KeyCopy()shall report CRYIF\_E\_KEY\_SIZE\_MISMATCH to the DET and

cryIfKeyId Holds the identifier of the key for which a new seed shall be

seedPtr Holds a pointer to the memory location which contains the data to

targetCryIfKeyId are located in the same Crypto Driver, the service

driver configuration mapped to the service and pass on the return value.

targetCryIfKeyId are located in different Crypto Drivers, the service

element shall not be copied and no error code shall be returned.

*Syntax:* Std\_ReturnType CryIf\_RandomSeed(

*Sync/Async:* Sync or Async, depends on the configuration

*Return value:* Std\_ReturnType E\_OK: Request successful

driver object.

E\_NOT\_OK if the module is not yet initialized.

uint32 cryIfKeyId, const uint8\* seedPtr, uint32 seedLength

generated.

feed the seed.

seedLength Contains the length of the seed in bytes.

E\_NOT\_OK: Request Failed *Description:* This function shall dispatch the random seed function to the configured crypto

If the source element size does not match the target key elements size,

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_00121]** ⌈

return E\_NOT\_OK.

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.4.1 CryIf\_RandomSeed**

**[SWS\_CryIf\_91007]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00034)

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Reentrancy:* Reentrant

**8.3.4.4 Key Generation Interface**

*Service name:* CryIf\_RandomSeed

)

None

⌋ ( )

Crypto\_<vi>\_<ai>\_KeyElementSet().

27 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

enabled: The function CryIf\_KeyGenerate shall report CRYIF\_E\_PARAM\_HANDLE

**[SWS\_CryIf\_00069]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_HANDLE to the DET

**[SWS\_CryIf\_00070]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_POINTER to the DET

**[SWS\_CryIf\_00071]** ⌈ If development error detection for the CRYIF is enabled: The function CryIf\_RandomSeed shall report CRYIF\_E\_PARAM\_VALUE to the DET and

CryIf\_RandomSeed() shall call Crypto\_<vi>\_<ai>\_RandomSeed() for the

*Parameters (in):* cryIfKeyId Holds the identifier of the key which is to be updated with the generated value.

E\_NOT\_OK: Request Failed

*Description:* This function shall dispatch the key generate function to the configured crypto

enabled: The function CryIf\_KeyGenerate shall report CRYIF\_E\_UNINIT to the

**[SWS\_CryIf\_00073]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00074]** ⌈ If development error detection for the CRYIF module is

to the DET and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

DET and return E\_NOT\_OK if the module is not yet initialized.

E\_BUSY: Request Failed, Crypto Driver Object is Busy

Std\_ReturnType E\_OK: Request successful

and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

and return E\_NOT\_OK if the parameter seedPtr is a null pointer.

**[SWS\_CryIf\_00072]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.4.2 CryIf\_KeyGenerate**

*Service name:* CryIf\_KeyGenerate

)

None

driver object.

*Syntax:* Std\_ReturnType CryIf\_KeyGenerate(

*Sync/Async:* Sync or Async, depends on the configuration

uint32 cryIfKeyId

**[SWS\_CryIf\_91008]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*Parameters (inout):*

*Return value:*

⌋ ()

*Reentrancy:* Reentrant

⌋ ( )

return E\_NOT\_OK if seedLength is zero.

28 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CryIf\_KeyDerive() shall call Crypto\_<vi>\_<ai>\_KeyDerive() for the driver

**[SWS\_CryIf\_00075]** ⌈ If no errors are detected by CRYIF, the service

driver configuration mapped to the service and pass on the return value.

⌋ ( )

**8.3.4.5 Key Derivation Interface**

*Service name:* CryIf\_KeyDerive

)

None

object.

*Syntax:* Std\_ReturnType CryIf\_KeyDerive(

*Return value:* Std\_ReturnType E\_OK: Request successful

DET and return E\_NOT\_OK if the module is not yet initialized.

uint32 cryIfKeyId, uint32 targetCryIfKeyId

key.

**8.3.4.5.1 CryIf\_KeyDerive [SWS\_CryIf\_91009]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

*Parameters (in):*

*Parameters (inout):*

⌋ ()

range.

⌋ ( )

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

CryIf\_KeyGenerate() shall call Crypto\_<vi>\_<ai>\_KeyGenerate() for the

cryIfKeyId Holds the identifier of the key which is used for key derivation. targetCryIfKeyId Holds the identifier of the key which is used to store the derived

E\_NOT\_OK: Request Failed *Description:* This function shall dispatch the key derive function to the configured crypto driver

**[SWS\_CryIf\_00076]** ⌈ If development error detection for the CRYIF module is enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_UNINIT to the

**[SWS\_CryIf\_00077]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00122]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00081]** ⌈ If no errors are detected by CRYIF, the service

configuration mapped to the service and pass on the return value.

enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter cryIfKeyId is out or range.

enabled: The function CryIf\_KeyDerive shall report CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter targetCryIfKeyId is out or

29 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

The key derivation service needs a salt and password to derivate a new key. The salt

and the password therefore are stored as key elements in the key referred by

uint32\* publicValueLengthPtr

*Parameters (in):* cryIfKeyId Holds the identifier of the key which shall be used for the key exchange protocol.

*Parameters (out):* publicValuePtr Contains the pointer to the data where the public value shall be stored.

E\_NOT\_OK: Request Failed

small to store the result *Description:* This function shall dispatch the key exchange public value calculation function to

Std\_ReturnType E\_OK: Request successful

**[SWS\_CryIf\_00082]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_UNINIT to the DET and return E\_NOT\_OK if the module is not yet

**[SWS\_CryIf\_00083]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00084]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

the configured crypto driver object.

publicValueLengthPtr Holds a pointer to the memory location in which the public

length of the returned value shall be stored.

value length information is stored. On calling this function, this parameter shall contain the size of the buffer provided by publicValuePtr. When the request has finished, the actual

E\_BUSY: Request Failed, Crypto Driver Object is Busy CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is too

*Syntax:* Std\_ReturnType CryIf\_KeyExchangeCalcPubVal( uint32 cryIfKeyId, uint8\* publicValuePtr,

cryIfKeyId.

**[SWS\_CryIf\_91010]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (inout):*

*Return value:*

⌋ ()

initialized.

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

publicValuePtr is a null pointer.

⌋ (SRS\_CryptoStack\_00034)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.4.6 Key Exchange Interface**

**8.3.4.6.1 CryIf\_KeyExchangeCalcPubVal**

)

*Service name:* CryIf\_KeyExchangeCalcPubVal

30 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

**[SWS\_CryIf\_00085]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00086]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK if the value, which is

Crypto\_<vi>\_<ai>\_KeyExchangeCalcPubVal() for the driver configuration

const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

bytes.

Busy

*Description:* This function shall dispatch the key exchange common shared secret calculation

function to the configured crypto driver object.

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

**[SWS\_CryIf\_00090]** ⌈ If development error detection for the CRYIF module is

Std\_ReturnType E\_OK: Request successful

cryIfKeyId Holds the identifier of the key which shall be used for the key exchange protocol.

contains the partner's public value.

partnerPublicValuePtr Holds the pointer to the memory location which

partnerPublicValueLength Contains the length of the partner's public value in

E\_NOT\_OK: Request Failed

too small to store the result

E\_BUSY: Request Failed, Crypto Driver Object is

CRYPTO\_E\_SMALL\_BUFFER: The provided buffer is

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

enabled: The function CryIf\_KeyExchangeCalcPubVal shall report

**[SWS\_CryIf\_00087]** ⌈ If no errors are detected by CRYIF, the service

*Syntax:* Std\_ReturnType CryIf\_KeyExchangeCalcSecret( uint32 cryIfKeyId,

pubValueLengthPtr is a null pointer.

pointed by pubValueLengthPtr, is zero.

**8.3.4.6.2 CryIf\_KeyExchangeCalcSecret**

)

None

*Service name:* CryIf\_KeyExchangeCalcSecret

CryIf\_KeyExchangeCalcPubVal() shall call

mapped to the service and pass on the return value.

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_91011]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ( )

31 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

E\_NOT\_OK: Request Failed

*Parameters (in):* cryIfKeyId Holds the identifier of the key which shall be parsed.

CRYIF\_E\_UNINIT to the DET and return E\_NOT\_OK if the module is not yet

**[SWS\_CryIf\_00091]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00092]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00093]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00094]** ⌈ If development error detection for the CRYIF module is

Crypto\_<vi>\_<ai>\_KeyExchangeCalcSecret() for the driver configuration

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

enabled: The function CryIf\_KeyExchangeCalcSecret shall report

**[SWS\_CryIf\_00095]** ⌈ If no errors are detected by CRYIF, the service

CRYIF\_E\_PARAM\_VALUE to the DET and return E\_NOT\_OK if

*Syntax:* Std\_ReturnType CryIf\_CertificateParse( uint32 cryIfKeyId

*Return value:* Std\_ReturnType E\_OK: Request successful

initialized.

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.7 Certificate Interface 8.3.4.7.1 CryIf\_CertificateParse**

*Service name:* CryIf\_CertificateParse

)

None

**[SWS\_CryIf\_91012]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ( )

partnerPubValueLength is zero.

partnerPublicValuePtr is a null pointer.

partnerPubValueLengthPtr is a null pointer.

CryIf\_KeyExchangeCalcSecret() shall call

mapped to the service and pass on the return value.

E\_BUSY: Request Failed, Crypto Driver Object is Busy

*Description:* This function shall dispatch the certificate parse function to the configured crypto

**[SWS\_CryIf\_00098]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00099]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

Crypto\_<vi>\_<ai>\_CertificateParse() for the driver configuration mapped

Crypto\_VerifyResultType\* verifyPtr

*Parameters (out):* verifyPtr Holds a pointer to the memory location which will contain the

result of the certificate verification.

E\_NOT\_OK: Request Failed *Description:* Verifies the certificate stored in the key referenced by verifyCryIfKeyId with the certificate stored in the key referenced by cryIfKeyId.

cryIfKeyId Holds the identifier of the key which shall be used to validate the

verifyCryIfKeyId Holds the identifier of the key containing the certificate to be

to the DET and return E\_NOT\_OK if the module is not yet initialized.

enabled: The function CryIf\_CertificateParse shall report

**[SWS\_CryIf\_00104]** ⌈ If no errors are detected by CRYIF, the service

*Syntax:* Std\_ReturnType CryIf\_CertificateVerify( uint32 cryIfKeyId,

*Reentrancy:* Reentrant, but not for the same cryIfKeyId

*Return value:* Std\_ReturnType E\_OK: Request successful

uint32 verifyCryIfKeyId,

certificate.

verified.

enabled: The function CryIf\_CertificateParse shall report CRYIF\_E\_UNINIT

driver object.

⌋ (SRS\_CryptoStack\_00034)

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

**[SWS\_CryIf\_91017]** ⌈

*Service ID[hex]:* 0x11

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

⌋ (SRS\_CryptoStack\_00034)

**8.3.4.7.2 CryIf\_CertificateVerify**

*Service name:* CryIf\_CertificateVerify

)

None

CryIf\_CertificateParse() shall call

to the service and pass on the return value.

⌋ ()

32 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

enabled: The function CryIf\_CertificateVerify shall report CRYIF\_E\_UNINIT

**[SWS\_CryIf\_00123]** ⌈ If development error detection for the CRYIF module is

to the DET and return E\_NOT\_OK if the module is not yet initialized.

33 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

*Parameters (in):* job Points to the completed job's information structure. It contains a callbackID

**[SWS\_CryIf\_00124]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00125]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the parameter

**[SWS\_CryIf\_00126]** ⌈ If development error detection for the CRYIF module is

validateCryIfKeyId and cryIfKeyId are not located in the same Crypto

**[SWS\_CryIf\_00127]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET and return E\_NOT\_OK if the parameter

Crypto\_<vi>\_<ai>\_CertificateVerify() for the driver configuration mapped

This is a list of functions provided for other modules. The function prototypes of the

const Crypto\_JobType\* job, Std\_ReturnType result

to identify which job is finished.

CRYIF\_E\_PARAM\_HANDLE to the DET and return E\_NOT\_OK if the keys identified by

enabled: The function CryIf\_CertificateVerify shall report

enabled: The function CryIf\_CertificateVerify shall report

enabled: The function CryIf\_CertificateVerify shall report

enabled: The function CryIf\_CertificateVerify shall report

**[SWS\_CryIf\_00128]** ⌈ If no errors are detected by CRYIF, the service

cryIfKeyId is out of range. ⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

verifyPtr is a null pointer. ⌋ (SRS\_CryptoStack\_00034)

CryIf\_CertificateVerify() shall call

to the service and pass on the return value.

**8.4.1 CryIf\_CallbackNotification**

*Service name:* CryIf\_CallbackNotification

)

<span id="page-32-1"></span>callback functions shall be provided in the file CryIf\_Cbk.h

*Syntax:* void CryIf\_CallbackNotification(

**8.4 Call-back notifications**

**[SWS\_CryIf\_91013]** ⌈

*Service ID[hex]:* 0x0d

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Driver.

<span id="page-32-0"></span>⌋ ( )

validateCryIfKeyId is out of range.

34 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

result Contains the result of the cryptographic operation.

*Description:* Notifies the CRYIF about the completion of the request with the result of the

**[SWS\_CryIf\_00107]** ⌈ If development error detection for the CRYIF module is

**[SWS\_CryIf\_00108]** ⌈ If development error detection for the CRYIF module is

CRYIF\_E\_PARAM\_POINTER to the DET if the parameter job is a null pointer.

CryIf\_CallbackNotification() shall call Csm\_CallbackNotification()

This chapter defines all interfaces, which are required to fulfill the core functionality of

Csm\_CallbackNotification Notifies the CSM that a job has finished. This function is used by the

underlying layer (CRYIF).

This chapter defines all interfaces, which are required to fulfill an optional

enabled: The function CryIf\_CallbackNotification shall report CRYIF\_E\_UNINIT to the DET if the module is not yet initialized.

enabled: The function CryIf\_CallbackNotification shall report

**[SWS\_CryIf\_00109]** ⌈ If no errors are detected by CRYIF, the service

*Parameters (inout):*

*Parameters (out):* None *Return value:* void --

⌋ (SRS\_CryptoStack\_00034)

⌋ (SRS\_CryptoStack\_00034)

<span id="page-33-1"></span>**8.5 Expected Interfaces**

**8.5.1 Mandatory Interfaces**

*API function Description*

<span id="page-33-2"></span>**8.5.2 Optional Interfaces**

*API function Description*

functionality of the CryIf module.

and pass on the result.

the CryIf module.

<span id="page-33-0"></span>⌋ ( )

None

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360)

cryptographic operation.

35 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-34-0"></span>**9 Sequence diagrams**

N/A.

36 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CryIfKey : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-35-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_CryIf\_00001 :** 

*Module Description* Configuration of the Crypto Interface.

*Container Name Multiplicity Scope / Dependency* 

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-13-0) and Chapter [8.](#page-15-0)

<span id="page-35-3"></span>For details refer to the chapter 10.1.2 "Variants" in *SWS\_BSWGeneral.*

CryIfChannel 0..\* Container for incorporation of CryIfChannel. CryIfGeneral 1 Container for incorporation of CryIfGeneral. CryIfKey 0..\* Container for incorporation of CryIfKey.

CryIf :EcucModuleDef

CryIfGeneral : EcucParamConfContainerDef

+container

+container +container

CRYIF.

<span id="page-35-2"></span>start from zero.

**10.1.1 Variants**

**10.1.2 CryIf**

*Included Containers* 

lowerMultiplicity = 0 upperMultiplicity = 1

CryIfChannel : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

*Module Name CryIf*

*Post-Build Variant Support* false

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-35-1"></span>Chapter 10.2 specifies additionally published information of the module CRYIF.

The following chapters summarize all configuration parameters. The detailed

Note: The Ids in the configuration containers shall be consecutive, gapless and shall

EcucBooleanParamDef

CryIfVersionInfoApi : EcucBooleanParamDef

37 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

<span id="page-36-0"></span>**10.1.3 CryIfGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Default value* --

*No Included Containers* 

*Scope / Dependency* scope: local

CryIfGeneral :

*SWS Item* **ECUC\_CryIf\_00009 :** 

*SWS Item* **ECUC\_CryIf\_00010 :**  *Name* CryIfDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CryIf\_00011 :**  *Name* CryIfVersionInfoApi *Parent Container* CryIfGeneral

*Type* EcucBooleanParamDef

*Description* Container for incorporation of CryIfGeneral.

*Description* Switches the development error detection and notification on or off. true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Pre-processor switch to enable and disable availability of the API

True: API CryIf\_GetVersionInfo() is available False: API CryIf\_GetVersionInfo() is not available.

EcucParamConfContainerDef CryIfDevErrorDetect :

+parameter

+parameter

CryIf\_GetVersionInfo().

*Container Name* CryIfGeneral

*Parent Container* CryIfGeneral

*Scope / Dependency* scope: local

> CryptoDriverObject : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from CryptoDrv)*

Specifies to which crypto channel the CSM queue is connected to.

Specifies to which Crypto Driver Object the crypto channel is connected to

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

38 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

CryIfDriverObjectRef : EcucSymbolicNameReferenceDef

+reference +destination

CryIfChannelId : EcucIntegerParamDef

min = 1 max = 4294967295 symbolicNameValue = true

<span id="page-37-0"></span>**10.1.4 CryIfChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Multiplicity* 1

*Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Post-Build Variant* 

*No Included Containers* 

CryIfChannel : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-37-1"></span>**10.1.5 CryIfKey**

*Configuration Parameters* 

*Container Name* CryIfKey

*SWS Item* **ECUC\_CryIf\_00003 :** 

*Description* Container for incorporation of CryIfKey.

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

*Range* 1 .. 4294967295

*SWS Item* **ECUC\_CryIf\_00005 :**  *Name* CryIfDriverObjectRef

*Parent Container* CryIfChannel

> CryptoKey : EcucParamConfContainerDef

> > lowerMultiplicity = 1 upperMultiplicity = \* *(from CryptoDrv)*

39 of 39 Document ID 806: AUTOSAR\_SWS\_CryptoInterface - AUTOSAR confidential -

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

*SWS Item* **ECUC\_CryIf\_00007 :** 

*Description* Identifier of the CryIf key.

Specifies to which CryIf key the CSM key is mapped to.

Specifies to which crypto driver key the CryIf key is mapped to.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

CryIfKeyId : EcucIntegerParamDef

max = 4294967295 symbolicNameValue = true

CryIfKeyRef : EcucSymbolicNameReferenceDef

+destination +reference

min = 1

*Name* CryIfKeyId *Parent Container* CryIfKey

*Range* 1 .. 4294967295

*Name* CryIfKeyRef *Parent Container* CryIfKey

*SWS Item* **ECUC\_CryIf\_00008 :** 

*Description* This parameter refers to the crypto driver key.

*Type* Symbolic name reference to [ CryptoKey ]

+parameter

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

CryIfKey : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-38-0"></span>**10.2 Published Information**

*Post-Build Variant Value* false *Scope / Dependency* scope: local