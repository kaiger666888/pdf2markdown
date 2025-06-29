1 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

**Document Title** Utilization of Crypto Services

**Document Change History**

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

**Document Identification No** 602

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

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

4 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Introduction** 

understand:

**1.3 Limitations**

<span id="page-3-1"></span>**1.1 Purpose of the Document**

<span id="page-3-2"></span>supported cryptographic functionality.

**1.2 Scope of the Document**

status "obsolete" in release 4.3.0.

Architecture of AUTOSAR crypto stack;

<span id="page-3-3"></span>Integration of crypto hardware and software.

This document describes the intended usage of the AUTOSAR specified

is to introduce the user/integrator to the principle concepts of the AUTOSAR

The scope of this document is to help crypto stack integrators and users to

The AUTOSAR cryptographic library CAL [5] had been introduced for supplying cryptographic functionality directly, bypassing the RTE. Since AUTOSAR 4.3.0, CAL

The referenced deliverable AUTOSAR\_SWS\_CryptoAbstractionLibrary is set to

Integral representation of modules and their relationships;

has become obsolete and therefore it is not covered in this document.

cryptographic functionality starting with AUTOSAR 4.3. The purpose of the document

5 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

A Crypto Driver implements one or more Crypto Driver Objects. The Crypto Driver Object can offer different crypto primitives in hardware or software. The Crypto Driver Objects of one Crypto Driver are independent of each other. There is only one workspace for each Crypto Driver Object (i.e. only

A crypto primitive is an instance of a configured cryptographic algorithm

the IV needed for AES encryption. It can also be used to configure the

Asynchronous The job is not processed immediately when calling a

Synchronous The job is processed immediately when calling a

corresponding function. Usually, the caller is informed via a

corresponding function. When the function returns, a result

callback function when the job has been finished.

one crypto primitive can be performed at the same time).

Job A job is a configured crypto primitive together with a referenced key. Key A key can be referenced by a job or by a key management function in the CSM. In the Crypto Driver, the key refers a specific key type. Key Element Key elements are used to store data. This data can be, e.g., key material or

Key Type A key type consists of references to key elements. The key types are typically pre-configured by the vendor of the Crypto Driver.

will be available.

behavior of the key management functions.

realized in a Crypto Driver Object.

Processing Indicates the kind of job processing.

<span id="page-4-0"></span>**2 Acronyms and Abbreviations**

CAL Crypto Abstraction Library CDD Complex Device Driver

CSM Crypto Service Manager HSM Hardware Security Module

SHE Security Hardware Extension

*Acronym: Description:* BSW Basic Software

CRYIF Crypto Interface CRYPTO Crypto Driver

NvM NVRAM Manager RTE Runtime Environment

**2.1 Glossary of Terms**

*Terminology: Description:*

Crypto Driver

Object

Crypto Primitive

SWC Software Component

6 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Related Documentation**

[1] Specification of Crypto Driver

[2] Specification of Crypto Interface

[4] Layered Software Architecture

None

AUTOSAR\_SWS\_CryptoDriver.pdf

AUTOSAR\_SWS\_CryptoInterface.pdf

AUTOSAR\_SWS\_CryptoServiceManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_CryptoAbstractionLibrary.pdf

[3] Specification of Crypto Service Manager

<span id="page-5-2"></span>[5] Specification of Crypto Abstraction Library

**3.2 Related Standards and Norms**

<span id="page-5-1"></span>**3.1 Input Documents**

7 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

**Figure 1: AUTOSAR layered view of the crypto stack [3]**

(i) On the lowest level, the Microcontroller Abstraction Layer, the Crypto Drivers (CRYPTO) are located. These modules hold the actual implementations of the different cryptographic hardware and software instances, e.g., an external HSM. A

<span id="page-6-0"></span>**4 Crypto Stack Overview**

(CRYPTO).

AUTOSAR stack.

Architecture [4]:

**4.1 Stack Architecture** 

<span id="page-6-1"></span>concept.

Cryptographic services include, e.g., the computation of hashes, the verification of asymmetrical signatures, or the symmetrical encryption of data. In AUTOSAR, these services are supplied by the AUTOSAR crypto stack, namely the Crypto Service Manager (CSM), the underlying Crypto Interface (CRYIF), and Crypto Driver

supported features of the target platform. Software implementations lack the support of e.g. secure key storage and have to rely on memory services provided by the

CSM services use cryptographic algorithms that are implemented using cryptographic software or hardware modules – both are out of scope and not specified by AUTOSAR. The hardware implementations heavily depend on the

The AUTOSAR crypto stack does not provide a security concept. It offers

cryptographic services that can be used to support and realize a certain security

The AUTOSAR crypto stack expands over all layers of the AUTOSAR Layered

8 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

specific characteristic of the crypto stack is that there might be more than one

(iii) The CSM is located on the Service Layer. It provides an abstraction layer, which offers standardized access to cryptographic services for applications via the RTE port mechanism. Other BSW modules and CDD can use C-API calls provided by

(ii) The CRYIF module is suited on the Hardware Abstraction Layer. It provides a generic interface for the CSM to the available Crypto Driver modules and makes

The CSM controls the concurrent access of one or more clients to one or more synchronous/asynchronous cryptographic services. It offers prioritized queues to manage jobs that could not directly be processed by the dedicated CRYPTO. The

Encryption and decryption using symmetrical or asymmetrical algorithms;

The CSM services are generic and the CSM allows different applications to use the same service with different cryptographic algorithms. This is feasible due to the possibility to configure and initialize the services individually. For example, one application might need the hash service to compute a SHA-2 digest and another

The actual cryptographic routines are encapsulated by the CSM. The service client does not need to care about, if the routine is implemented in software or hardware, or which CRYPTO module actually maintains the requested cryptographic routine. The CSM provides an abstraction layer to all cryptographic features available in the

The CRYIF is enclosed by the upper layer CSM and by the lower layer CRYPTO. It receives requests from the CSM and maps them to the appropriate cryptographic operation in the CRYPTO. CRYIF forwards the requests given by CSM to the particular CRYPTO. Callback notifications inform about the outcome in case the

The CRYIF can operate several CRYPTO modules. There could be, for example, one CRYPTO module for an external cryptographic hardware module and one CRYPTO module holding a cryptographic software library. The CRYIF provides a

the access independent of the underlying Crypto Drivers;

functionality provided by the CSM covers the following areas:

Generation and verification of digital signature;

Generation and verification of message authentication codes;

Key management operations, e.g., key setting and generation.

<span id="page-7-0"></span>the CSM to use the cryptographic services.

**4.2 The Crypto Service Manager (CSM)**

Crypto Driver module;

Hash calculation;

Secure counter;

<span id="page-7-1"></span>crypto stack.

Random number generation;

application to compute a SHA-3 digest.

**4.3 The Crypto Interface (CRYIF)**

request was asynchronous.

9 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

generic interface so that the access from the CSM does not need to distinguish

A CRYPTO typically holds the actual cryptographic implementations and supports key storage, key configuration, and key management for cryptographic services. It can have one or more Crypto Driver Objects, with separate workspaces. Each Crypto Driver Object can provide arbitrary many crypto primitives. A crypto primitive is an instance of a configured cryptographic algorithm. One Crypto Driver Object can only

The concept of several CRYPTO modules and several Crypto Driver Objects allows

different and concurrent implementations of the same cryptographic services. Variants of CRYPTO modules with different optimization objectives may exist. For instance, the same hash algorithm might be implemented in two different CRYPTO modules, one by a faster (more expensive) hardware solution and the other by a

The following example describes a possible scenario using several CRYPTO

There are two CRYPTO implementations by two different vendors. One CRYPTO is an abstraction of a hardware solution ("CRYPTO\_HW") and the other CRYPTO is a pure software solution ("CRYPTO\_SW"). CRYPTO\_SW is a cryptographic library that provides hash services as well as a (pseudo) random number generator. To enable processing of both services in parallel, CRYPTO\_SW has two Crypto Driver Objects, one for the hash services ("CDO\_HASH") and one for the random number generator ("CDO\_RNG"). If some cryptographic routines shall not run in parallel, then they

<span id="page-8-0"></span>between the actual CRYPTO implementations.

perform one crypto primitive at the same time.

should be placed into the same Crypto Driver Object.

slower (cheaper) software solution.

modules:

**4.4 The Crypto Driver (CRYPTO)**

10 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

CDO\_HASH is enqueued at the CSM according to its priority. The next execution of Csm\_MainFunction() will process the job with the highest priority from the CSM

Requests to the CSM for cryptographic routines are represented as jobs. A job contains the information which cryptographic routine and which cryptographic key shall be processed. A job does not contain the actual key data itself but references

Since the computation of cryptographic services might be very computationally intensive, job processing shall be considered as synchronous or asynchronous. When synchronous job processing is used, the CSM service will be executed

immediately in the context of the caller. The result of the cryptographic routine will be

Asynchronous jobs are processed later by the dedicated CRYPTO, in the context of a scheduled main function or in hardware. If the particular CRYPTO driver object rejects the job because it is busy, the CSM places the service request at the

respective CSM job queue The CRYPTO notifies CRYIF about the completion of an asynchronous job using a callback function of the CRYIF. And CRYIF forwards the

The CSM may have several queues where asynchronous jobs are processed according to their priority. Each queue of the CSM is mapped to one single Crypto Driver Object, thereby enabling access to the crypto primitives of the selected Crypto Driver Object. After CRYPTO has rejected a CSM service request because it is busy, the particular job is put into the appropriate CSM queue, corresponding to its priority. The queued jobs are passed to the CRYIF during the cyclic Csm\_MainFunction(). The CRYIF will forward the jobs to the particular CRYPTO. Optionally, a Crypto Driver Object may also have a job queue. This might be useful to optimize the

The priority of each job will be defined by its configuration. The higher the priority value, the higher the job's priority. Jobs will be executed corresponding to their

scenario: The CSM receives two asynchronous job requests, one for CDO\_HASH and one for CDO\_RNG. Both Crypto Driver Objects belong to CRYPTO\_SW. The CSM has job queues for both Crypto Driver Objects. As CDO\_HASH has no queue and is already processing another job, CRYPTO\_SW rejects the job and CRYIF

Referring to the example introduced in [4.4,](#page-8-0) the following might be a possible

informs CSM about it. If the appropriate CSM queue is not full, the job for

<span id="page-9-2"></span>the appropriate key. Key management functions are not processed as jobs.

**5.1.1 Synchronous and Asynchronous Mode**

available directly when the function returns.

<span id="page-9-3"></span>results by a callback function of the CSM.

hardware usage of a Crypto Driver Object.

**5.1.2 Queuing and Priorities**

priority.

<span id="page-9-0"></span>**5 Usage Aspects**

<span id="page-9-1"></span>**5.1 Job Concept**

11 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

Cryptographic keys are created referencing a certain key type. Vendors of CRYPTO implementations pre-configure key types appropriate for the usage with the provided cryptographic primitives. The key type consists of one or more references to key elements. For instance, the key element can be the key material required by an AES encryption or a seed for random number generation. The crypto stack uses a key

queue. When the hash job is dequeued it will be removed from the CSM queue, and

The processing of a crypto service embraces the operations *"START"*, *"UPDATE"*,

(CRYPTO\_OPERATIONMODE\_UPDATE) and intermediate results are

*"FINISH"* (CRYPTO\_OPERATIONMODE\_FINISH) indicates that the final

[3], [SWS\_Csm\_00024] gives an overview of the job's state machine, based on the aforesaid operations. The requested operation is given as operation mode parameter

Crypto services can be invoked using a streaming or a single call approach. The streaming approach performs single operations separately on a given data. The streaming approach is available by calling, e.g., *Csm\_MacGenerate()* separately for each operation mode. Using the streaming approach allows, for example, the processing of very huge input data by calling the service function with operation

In order to increase performance of the crypto services, the single call approach combines several job operations into one single function invocation. This reduces the overhead of calling the function several times. The operation modes declare which operation shall be performed and can be combined. The operations are performed in

*Csm\_MacGenerate()* could be called passing an operation mode type that contains all operation modes. The single call approach is especially of benefit when handling small sets of data. In this case, the cryptographic service can be performed in one

The key handling comprises the generation, update, im-/export, exchange, and derivation of cryptographic keys. Cryptographic keys may be stored in cryptographic

the order *"START"*, *"UPDATE"*, *"FINISH"*. In the example above,

a particular job and initializes the cryptographic computations;

Input data can be provided using the *"UPDATE"* mode

cryptographic calculations shall be performed.

*"START"* (CRYPTO\_OPERATIONMODE\_START) notifies about a new start of

<span id="page-10-0"></span>CRYIF hands over the job to CDO\_HASH.

and *"FINISH"*:

to a CSM job.

<span id="page-10-1"></span>pass.

**5.2 Key Handling**

hardware or using NvM.

computed;

mode *"UPDATE"* several times.

**5.1.3 Streaming Approach vs Single Call Approach.**

12 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

element index definition [3]. For example, the crypto service MAC has a mandatory key element "Key Material" with key element id "1". The key elements indices can be

During key configuration the reference to an appropriate key type has to be specified. The particular CRYPTO provides data storage for the key elements contained in the key type, where the actual key data is actually held. A HW CRYPTO implementation will typically use key slots. Whereas a SW CRYPTO will use the NvM for managing

extended by the vendor. A key element can also be part of several key types.

The concept of arbitrarily many CRYPTO modules enables flexibility regarding

available cryptographic features. This requires a registration mechanism that makes the actual cryptographic features in the CRYPTO implementations known to the CRYIF and CSM. Otherwise, it would not be possible to configure and use the actual

This is solved by a pre-configuration provided by the vendor, which represents the capabilities of each CRYPTO module. The pre-configuration is loaded from bottom to top, i.e. starting from CRYPTO over CRYIF to CSM. CRYIF mounts each registered CRYPTO module and integrates the particular cryptographic features into the generic

interface provided to the CSM. The CSM takes over the available cryptographic features of the registered CRYPTO and deduces the particular cryptographic

The configuration of the crypto stack is typically carried out using the top-down

(i) In CSM, the user selects and configures the cryptographic primitives and keys to be used that are provided by CRYIF and CRYPTO. The user further defines jobs

(ii) In CRYIF, the user mainly defines the mapping of the features requested by the

CSM onto the provided features of the registered CRYPTO modules. (iii)In CRYPTO, the user adapts and extends the pre-configuration of the

approach, starting from the CSM over CRYIF to CRYPTO:

the key storage.

<span id="page-11-0"></span>**5.3 Configuration Philosophy**

cryptographic features in the CSM.

<span id="page-11-2"></span>features for configuration by the user.

cryptographic primitives and keys.

**5.3.2 Project Configuration**

and job queues.

<span id="page-11-1"></span>**5.3.1 Registration of Crypto Functionality**

13 of 13 Document ID 602: AUTOSAR\_EXP\_UtilizationOfCryptoServices - AUTOSAR confidential -

In the following, the usage of the crypto stack is outlined using the service "Message

The user creates a job with references to the requested MAC crypto primitive and the

(CRYPTO\_PROCESSING\_ASYNC). If the job is asynchronous, he also defines the

The application, i.e., a runnable of a SWC, communicates with the crypto stack, i.e. the CSM, via RTE ports. For each configured job, the RTE generates a port named

*CsmMacGenerate\_{Primitive}()*. This port has one port defined argument

*CRYPTO\_OPERATIONMODE\_SINGLECALL*. Thus, the SWC may invoke the MAC service by calling *CsmMacGenerate\_{Primitive}* and provides all data required to perform the MAC request in one single call to the CSM. A BSW module or a CDD makes use of the MAC service by directly calling the C-API *Csm\_MacGenerate()*.

Depending on the configuration of the applied job, the processing of the job will be asynchronous or synchronous. In this example, we assume that the job has to be processed synchronously, in the context of the caller. The CSM dispatches the

requested MAC service to CRYIF by calling *CryIf\_ProcessJob()*, passing the job as input parameter. CRYIF transfers the processing of the job to CRYPTO by calling *Crypto\_ProcessJob()* which finally executes the crypto primitive configured in the job parameter. Note, that if different CRYPTO implementations are available, the function naming will differentiate by using vendorId (vi) and vendorApiInfix (ai). Thus, the call would be *Crypto\_<vi>\_<ai>\_ProcessJob()*. Finally, CRYPTO stores

Here, the job to be processed has to be passed as input parameter.

the MAC in the memory space configured in the CSM job.

crypto key to be used. He further configures if the job shall be processed synchronously (CRYPTO\_PROCESSING\_SYNC) or asynchronously

MAC requires a key that at least references a key element "Key Material"

*{Job}\_MacGenerate* with the client/server interface

value *Crypto\_OperationModeType* with value

<span id="page-12-0"></span>**6 Example** 

<span id="page-12-1"></span>Authentication Code" (MAC).

**6.1 Configuration in Modules**

queue which shall handle the job.

<span id="page-12-2"></span>(CRYPTO\_KE\_MAC\_KEY).

**6.2 APIs involved**