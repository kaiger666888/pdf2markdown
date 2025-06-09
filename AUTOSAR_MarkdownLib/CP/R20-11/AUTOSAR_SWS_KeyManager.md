Editorial changes, improve error

 Detail order of certificate verification Align functions, parameters and

Signing request reference for CSR

Create general error detection in

Changed Document Status from

return values for C-API and service

Add security events for IdsM

section

interfaces

Editorial changes.

Final to published.

chapter 7.4.

Initial release

1 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**Document Title** Specification of Key Manager

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 907

2 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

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

5 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-4-0"></span>**1 Introduction and functional overview**

submodule and the certificate submodule.

the application.

to verify its contents.

<span id="page-4-1"></span>**1.1 Important note**

The AUTOSAR KeyM module consists of two sub modules, the crypto key

The certificate submodule provides an API and configuration to operate on

certificates. It allows to define certificate slots and associate them in a hierarchy as it is used in a PKI. Certificates can be permanently stored like a Root or intermediate certificate(s) so that they can be used to verify a given certificate against a certificate chain. Furthermore, the certificate submodule allows to access certificate elements or

This specification provides skeletons of an API for a Vehicle Key and Certificate Management system. Not all functionalities have been completely specified. This may allow some freedom of interpretation and implementation details. Even though the interfaces have been designed in a generic and flexible way it might be the case

that they can change in upcoming AUTOSAR releases.

The crypto key submodule provides an API and configuration items to introduce or update pre-defined cryptographic key material. It acts as a key client to interpret the provided data from a key server and to create respective key materials. These keys are provided to the crypto service manager. After successful installation of the key material, the application is able to utilize the crypto operations. This allows OEMs to introduce key materials in production or maintenance phase to ECUs separate from

6 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

OID Object Identifier. A byte array that identifies a certificate element or group

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

PKI Public Key Infrastructure CSR Certificate Signing Request CSM Crypto Service Manager CRL Certificate Revocation List

CA Certificate Authority

KeyM Key Manager

*Description:*

or list of certificate elements.

*Abbreviation / Acronym:*

7 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

[8] IETF 5280 Internet X.509 Public Key Infrastructure Certificate and Certificate

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-6-4) shall be considered as additional and

<span id="page-6-3"></span>[9] SHE – Secure Hardware Extension, Functional Specification, V1.1

required specification for the Key and Certificate Management module.

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[5] AUTOSAR Requirements on Crypto Stack AUTOSAR\_SRS\_CryptoStack.pdf

<span id="page-6-2"></span>**3.2 Related standards and norms**

Revocation List (CRL) Profile

**3.3 Related specification**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] AUTOSAR Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

[6] AUTOSAR Requirements on Intrusion Detection System

AUTOSAR\_RS\_IntrusionDetectionSystem.pdf

[7] IEC 7498-1 The Basic Model, IEC Norm, 1994

[\[3\]](#page-6-4) which is also valid for the Key Management module.

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-6-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-6-1"></span>**3.1 Input documents** 

8 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-7-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

The Key Management module shall be used with a Crypto Service Manager and its

<span id="page-7-2"></span>Only a single KeyElement (with ID = 1) per CsmKey is currently supported.

This specification has no limitations to specific car domains.

<span id="page-7-1"></span>**4.1 Limitations**

underlying modules.

9 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-8-0"></span>**5 Dependencies to other modules**

**5.1 Dependencies to Crypto Service Manager**

elements and to verify signatures of certificates, namely:

<span id="page-8-2"></span>**5.2 Dependencies to Non Volatile Memory**

<span id="page-8-3"></span>**5.3 Dependencies to Synchronized Time Base**

The time for certificate validation period is provided by the STBM.

<span id="page-8-1"></span>KeyM module.

Key Setting Interface

Key Extraction Interface

Key Copying Interface

Key Generation Interface

Key Derivation Interface

Key Exchange Interface

requires interfaces to NVM.

Signature Interface

This chapter lists the relations to other modules that are used by the AUTOSAR

The KeyM module depends on cryptographic algorithms and functions provided by the Csm module. The KeyM module requires API functions to retrieve and set key

The KeyM can be configured to store key material in non volatile memory. This

SWS\_KeyM\_00173

SWS\_KeyM\_00043

SWS\_KeyM\_00043

SWS\_KeyM\_00049

SWS\_KeyM\_00043

SWS\_KeyM\_00001, SWS\_KeyM\_00002

SWS\_KeyM\_00001, SWS\_KeyM\_00002

SWS\_KeyM\_00160, SWS\_KeyM\_00161, SWS\_KeyM\_00162, SWS\_KeyM\_00163, SWS\_KeyM\_00164

SWS\_KeyM\_00160, SWS\_KeyM\_00161, SWS\_KeyM\_00162, SWS\_KeyM\_00163, SWS\_KeyM\_00164

SWS\_KeyM\_00158

10 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-9-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by**

RS\_Ids\_00810 Basic SW security events SWS\_KeyM\_00171,

able to initialize variables and hardware in a separate initialization

implemented by AUTOSAR Basic Software Modules shall be void

function to read out the version information of a dedicated module

a configuration structure as single

scalability for the cryptographic

to be accessible via the RTE

Initialization functions

SWS\_BSW\_00216 - SWS\_KeyM\_00157

shall support only pre-compile time

Provide--Port for each configuration

SRS\_BSW\_00101 The Basic Software Module shall be

function

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00407 Each BSW module shall provide a

SRS\_BSW\_00414 Init functions shall have a pointer to

parameter

features

configuration

SRS\_CryptoStack\_00090 The CSM shall provide an interface

SRS\_CryptoStack\_00091 The CSM shall provide one

SWS\_BSW\_00050 Check parameters passed to

SRS\_CryptoStack\_00013 The modules of the crypto stack

SRS\_CryptoStack\_00007 The Crypto Stack shall provide

implementation

11 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

The crypto key submodule is used to initialize, update and maintain cryptographic key material for an ECU. One use case is the provision of keys for the secured on-

The Key Management module can roughly be divided into two parts: the crypto key sub module and the certificate sub module. The crypto key sub module is mainly

generation or provides key material directly. These keys are assigned to crypto keys of the CSM and stored in dedicated NVM blocks or can be stored as keys of the respective crypto driver. The certificate sub module allows to configure certificates of a chain, providing interfaces to store and verify them. The public key contained in a certificate can further be assigned to CSM keys so that they can be used by crypto

used to interact with a key provisioning entity (key master) that initiates the

[SWS\_KeyM\_00001] ⌈ The crypto key sub module of the Key Manager shall be

[SWS\_KeyM\_00002] ⌈ The support of the certificate sub module within the Key Manager shall be completely disabled if *KeyMCertificateManagerEnabled* is set to FALSE. No function shall be available and no resources shall be allocated in this

⌋(SRS\_CryptoStack\_00013, SRS\_CryptoStack\_00007)

⌋(SRS\_CryptoStack\_00013, SRS\_CryptoStack\_00007)

case that is associated to certificate operations.

<span id="page-10-1"></span>**7.1 Crypto key submodule**

completely disabled if *KeyMCryptoKeyManagerEnabled* is set to FALSE. No function shall be available, and no resources shall be allocated in this case that is not needed

<span id="page-10-0"></span>**7 Functional specification**

**Figure 7-1: AUTOSAR layered view with KEYM**

jobs.

for other operation.

12 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

board communication that need to be distributed to the involved ECUs. These keys should be provided to CSM keys which are assigned to crypto jobs that are used for authentication of Secured I-PDUs. It is therefore crucial from a modelling aspect to assign the keys provided by the key master to the CSM keys and jobs used for the respective Secured-I PDUs. This is an overall task in a vehicle and affects several ECUs in the same way. It is one purpose of the crypto key submodule to support this

The key master can either be located directly in the vehicle to coordinate the key generation internally, e.g. as a particular ECU. It is also possible to use a backend system in the cloud that generates the key material and provides the necessary data

communication, directly or indirectly, between the key master and the crypto key sub

[SWS\_KeyM\_00003] ⌈ The crypto key submodule can be configured to perform crypto

KeyM\_Prepare() or KeyM\_Update() are only accepted during an open session.

[SWS\_KeyM\_00004] ⌈ A session is started by a call to KeyM\_Start(). Afterwards key operations can be performed until the session is closed with a call to the function

[SWS\_KeyM\_00005] ⌈ By default, the KeyM\_Start() function will not consider any input data or length information and will not provide any output data nor will the

[SWS\_KeyM\_00006] ⌈ Optionally, a key handler can be called if the configuration

KeyM\_Start() function will call in turn the KeyM\_KH\_Start() function with the same parameter of KeyM\_Start(). The return value of KeyM\_KH\_Start() will be

The KeyM\_KH\_Start() function can perform OEM specific checks like signature

verification of any input data to prove the authenticity for a key management

option *KeyMCryptoKeyHandlerStartFinalizeEnabled* is set to TRUE. The

key operation in a session like manner. In this way, key operation such as

in a secure way to the ECUs. Usually diagnostic commands are used for the

operation.

module.

⌋()

⌋()

⌋()

⌋()

Rationale:

operation.

<span id="page-11-0"></span>**7.1.1 General behavior**

KeyM\_Finalize().

output data length be changed.

used as the return value of KeyM\_Start().

13 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

The intention is to call KeyM\_Prepare() once at the beginning after the key update session has been initiated. The calling diagnostic service can provide specific data to the key handler which is needed to perform the following key update operation. For example, it could be used to extract crypto driver specific information needed by the key master which is extracted from the (SHE-)hardware and provided in the output buffer back again. Or it can initiate an OEM specific key negotiation process with results that are later on necessary for the key update process. Another possibility would be, that a (encrypted) common key is provided by the key master during preparation. The specific key handler is able to (decrypt and) store the key in the CSM. This results in a common key that is assigned to a CSM key and can further be

Note: The definition of *KeyMCryptoKeyHandlerStartFinalizeEnabled* has only effect if

KeyM\_Start() and KeyM\_Finalize() are not provided by the Key Management

[SWS\_KeyM\_00008] ⌈ A session is closed by a call to KeyM\_Finalize(). During the

call, all keys that were updated within the session will be set to valid by calling Csm\_KeySetValid(). After the function has been completed its operation, no

[SWS\_KeyM\_00009] ⌈ The function KeyM\_Finalize() will return E\_OK if all keys

successfully, the function shall return E\_NOT\_OK. Nevertheless, all keys shall be validated that have been updated and the operation shall not be aborted if one key

KeyM\_Prepare() is provided. This function has currently no functional behavior. If the configuration option is set to FALSE, the functional interface is not provided.

have been validated successfully. If at least one key could not be validated

*KeyMCryptoKeyPrepareFunctionEnabled* is set to TRUE the function

*KeyMCryptoKeyHandlerPrepareEnabled* is set to TRUE, then a call to

KeyM\_Prepare() will in turn passed on to KeyM\_KH\_Prepare() and the

*KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to FALSE, the function

module. A key update operation can then be performed at any time.

*KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to TRUE.

[SWS\_KeyM\_00007] ⌈ If the configuration option

further key update operations will be accepted.

[SWS\_KeyM\_00010] ⌈ If the configuration option

[SWS\_KeyM\_00011] ⌈ If the configuration option

used to derive other keys from it.

arguments and return value will be passed accordingly.

⌋()

⌋()

⌋()

⌋()

⌋()

Rationale:

validation has failed.

14 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

[SWS\_KeyM\_00017] ⌈ If a key ID was identified and *KeyMCryptoKeyGenerationType* is configured as KEYM\_DERIVE\_KEY, the function Csm\_KeyDerive() will be called to

derive a new key (referenced by *KeyMCryptoKeyCsmKeyTargetRef*) out of the common key (referenced by *KeyMCryptoKeyCsmKeySourceDeriveRef*). An internal marker will be set for this key that the contents have been altered and need to be

[SWS\_KeyM\_00012] ⌈ A key update is triggered by a call to KeyM\_Update(), typically

*KeyMCryptoKeyHandlerUpdateEnabled* is set to FALSE and keyNameLength is greater than 0, the crypto key submodule will search for the key name configured in KeyMCryptoKey/*KeyMCryptoKeyName*. If the key name is not found, the function will

*KeyMCryptoKeyHandlerUpdateEnabled* is set to FALSE and keyNameLength is 0, the crypto key submodule will interpret the input data as M1M2M3 values of a SHE key. The key\_ID is extracted from M1 by extracting bit 121..124 of the input data and will search for the corresponding value in KeyMCryptoKeyCryptoProps to identify the *KeyMCryptoKeyId* and the associated CsmKeyRef. If found, the function will trigger

Note: In this case, the CsmKey should be configured as a SHE key. The format should be of algorithm type SHE and the *KeyMCryptoKeyGenerationType* should be

[SWS\_KeyM\_00015] ⌈ When KeyM\_Update() is called and a KeyMCryptoKeyId is found either by the internal search algorithm or through the provision of the key handler KeyM\_KH\_Update(), the key generation shall be performed as configured in *KeyMCryptoKeyGenerationType*. If no associated key was found the KeyM\_Update()

[SWS\_KeyM\_00016] ⌈ If a key ID was identified and *KeyMCryptoKeyGenerationType* is configured as KEYM\_STORED\_KEY, the function Csm\_KeyElementSet() will be called with the reference to *KeyMCryptoKeyCsmKeyTargetRef* and key element id '1'. An internal marker will be set for this key that the contents have been altered and

return E\_NOT\_OK. If found, the function will trigger the key update operation.

initiated by a diagnostic service.

the keyupdate operation.

set to KEYM\_STORED\_KEY.

function shall return E\_NOT\_OK.

need to be finalized.

[SWS\_KeyM\_00013] ⌈ If KeyM\_Update() is called and

[SWS\_KeyM\_00014] ⌈ If KeyM\_Update() is called and

⌋()

⌋()

⌋()

⌋()

⌋()

finalized.

15 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

The required cryptographic operations such as verification of a certificate signature are still performed by associated crypto jobs that are defined in the Crypto Service Manager. Also, the secure storage of certificates can be located in key storage locations of the CSM, e.g. to allow to store the root certificate within the HSM.

[SWS\_KeyM\_00018] ⌈ If the *KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to FALSE, the function Csm\_KeySetValid() shall be called immediately after a

One obvious option is to call the KeyM\_Update() function several times, i.e. once per key that shall be updated. The key master will trigger the function call from outside and will provide the key material with every service function. Another possibility is to provide a container with one single call to e.g. KeyM\_Prepare() which in turn calls KeyM\_KH\_Prepare(). This allows to provide the container in an

OEM specific format. The key handler will scan the container and has to call KeyM\_Update() several times for each key available in the container.

*KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to TRUE, the crypto key

operation has to be concluded with a call to KeyM\_Finalize(). This function will trigger a call to Csm\_KeySetValid() for all keys that have an internal marker set to finalize the key update operation. The key update session is closed after this function call and all internal markers are cleared, regardless if the function call was successful

[SWS\_KeyM\_00020] ⌈ If the configuration item *KeyMCryptoKeyVerifyFunctionEnabled*

KeyM\_Verify(). This function can be triggered by the key master and is used to run a crypto job referenced by *KeyMCryptoKeyCsmVerifyJobRef*. KeyM\_Verify()

The certificate submodule functions of KeyM allow BSW modules and SWCs to perform operations with certificates more efficiently and on a central point within the AUTOSAR software architecture. Examples for such operations are the verification of

a complete certificate chain or retrieving elements from a certificate that was

is set to TRUE, the crypto key submodule shall provide the function

can be called at any time and is not bound to an active crypto key session.

⌋()

⌋()

or not.

⌋()

⌋()

successful key derive or store operation.

[SWS\_KeyM\_00019] ⌈ If the configuration item

<span id="page-14-0"></span>**7.2 Certificate Submodule**

provided and verified at runtime.

There are several options on how to operate key updates:

16 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

[SWS\_KeyM\_00022] ⌈ During initialization, the certificate submodule will retrieve the permanently stored certificates, will prepare them for parsing and make them

Root and intermediate certificates, if required, can be provided in the production phase of the ECU or the vehicle. These certificates will be permanently stored in a specified place. If a certificate is now presented to the ECU, this certificate can be stored in a temporary place to request the verification. The certificate submodule will

check for existing certificates in the associated chain and will start to parse the contents, verify them against pre-configured conditions and will then check the

The certificate submodule allows to define and configure certificates so that they can

determined values. There is further support to read specific elements of a certificate and the contained public key can be associated to a CsmKey to use them with

One important part of the specification is therefore the configuration to define the parts of a certificate for flexible and comprehensive verification and for information extraction. The certificates can be associated to *KeyMCryptoKey* container. This

be stored at production time and further be used for several purposes. The configuration allows to define certificates of a certificate chain in a hierarchical structure with root, intermediate and target certificates used in a PKI system. The stored certificates will be checked at startup according to the configured hierarchy.

The configuration allows also to check if specific certificate elements have

allows a permanent storage of certificates in either NVM or CSM.

<span id="page-15-0"></span>**7.2.1 General behavior**

configured CSM crypto jobs.

**Figure 7-2: Exemplary PKI certificate chain**

<span id="page-15-1"></span>**7.2.2 Initialization**

signatures against all available certificates in its chain.

17 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

available on demand, e.g. for certificate element extraction or verification against

Since parsing and verification of certificates can take a significant amount of time it is recommended to perform this operation for stored certificates in the background task

Optionally, instead of parsing the certificate on every startup, the certificate submodule can parse the certificate once and store the parsed information in a dedicated NVM block. The advantage to store parsing results in NVM would lead to

[SWS\_KeyM\_00023] ⌈ If the parsing operation was successful, the certificate

submodule extracts the public key from the certificate and stores it in the provided

**[SWS\_KeyM\_00024]** ⌈ At least one certificate shall be defined as the Root certificate

A root certificate has the characteristics, that the signature is verified with the public key stored in the same certificate (self-signed certificate). It is the top certificate in the

[Figure 7-3](#page-17-0) shows a configuration of three *KeyMCertificate* containers in a hierarchal way. It illustrates the configuration of the CSM job and key and the references from the *KeyMCertificate*. This shows, which CSM job and key are referenced by the

of a PKI. The *KeyMCertUpperHierarchicalCertRef* of the corresponding

other certificates.

after startup.

⌋()

⌋()

Rationale:

hierarchy.

faster startup of the system.

key reference of the CSM or in NVM.

<span id="page-16-0"></span>**7.2.3 Certificate configuration**

*KeyMCertificate* container is referencing to itself.

containers and which job is used for signature verification.

⌋()

18 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**RFC 5280 KeyM Configuration of KeyMCertificateElement/**

CertificateSerialNumber

*KeyMCertificateElementOfStructure*

<span id="page-17-0"></span>**Figure 7-3: Exemplary configuration of a certificate chain in a hierarchy with references to CSM** 

[SWS\_KeyM\_00025] ⌈ A certificate is stored for verification with the call of the function KeyM\_SetCertificate(). The certificate will be placed in the preconfigured

Such a certificate is typically placed in RAM and is not intended to be used for

permanent storage. KeyM\_SetCertificate() is just used for the verification of a presented certificate. It is not intended to be used for permanent storage like for example the Root certificate. For operation to store a certificate permanently, the

Certificates can be represented in different formats. The configuration foresees three

certificates can be categorized into basic elements of the structure. This is configured

different formats, the X.509, CVC and CRL. Key elements that are assigned to

*KeyMCertificateElementOfStructure* to the naming convention of the respective

with *KeyMCertificateElement/KeyMCertificateElementOfStructure*.

The following tables give correspondences of the enum values of

Version CertificateVersionNumber

storage class of the *KeyMCertificate/KeyMCertificateStorage*.

function KeyM\_ServiceCertificate() shall be used.

**jobs and keys.**

⌋()

Note:

specifications.

Certificate Serial

Number

X.509

CertificateSignatureAlgorithmID

CertificateValidityPeriodNotBefore

Subject Public Key CertificateSubjectPublicKeyInfo\_SubjectPublicKey

**configuration of** *KeyMCertificateElement/KeyMCertificateElementOfStructure* **in** 

CertificateVersionNumber

CertificateSignatureAlgorithmID

CertificateSubjectAuthorization

CertificateValidityPeriodNotBefore

CertificateValidityPeriodNotAfter

*KeyMCertificateElement/KeyMCertificateElementOfStructure* **in [ECUC\_KeyM\_00038].**

CertificateIssuerName

CertificateSubjectName

CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm

**KeyM Configuration of KeyMCertificateElement/**

CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm

CertificateSubjectPublicKeyInfo\_SubjectPublicKey

*KeyMCertificateElementOfStructure*

19 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**Table 7-2: Corresponding items of CVC elements as defined in BSI - Technical Guideline TR-**

The element *RevokedCertificates* in **[ECUC\_KeyM\_00038]** is used to indicate that this element is the list of revoked certificates in the certificate revocation list (CRL).

Signature Algorithm

Validity Not Before

Subject Public Key

**[ECUC\_KeyM\_00038].**

**BSI - Technical Guideline TR-03110**

Certificate Profile

Certificate Authority

Signature Algorithm

Public Key Domain

Certificate Holder

Certificate Holder Authorization Template

Certificate Effective

Certificate Expiration

Certificate Extensions CertificateExtension

**03110 with element item configuration of** 

Public Key Object

Identifier

Reference

Identifier

Identifier

Parameters

Reference

Date

Date

Issuer Name CertificateIssuerName

Subject Name CertificateSubjectName

Extensions CertificateExtension

Validity Not After Time CertificateValidityPeriodNotAfter

**Table 7-1: Corresponding items of X.509 elements from RFC5280 with element item**

Identifier

Algorithm

Time

CVC

20 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

[SWS\_KeyM\_00026] ⌈ The parsing process of a certificate shall be started as soon as

KeyM\_ServiceCertificate(). When parsing is in progress, the certificate status shall change to the transient status KEYM\_CERTIFICATE\_NOT\_PARSED until the

the certificate has been stored with either KeyM\_SetCertificate() or

"KEYM\_CERTIFICATE\_NOT\_AVAILABLE" is entered after initialization of KeyM. This status can also be entered by a call to KeyM\_SetCertificate() with a length value of 0 in certDataLength within the KeyM\_CertDataType structure to reset a

<span id="page-19-0"></span>**7.2.4 Operation mode**

⌋()

⌋()

[SWS\_KeyM\_00021] ⌈ If the configuration item

requested by KeyM\_CertGetStatus().

to TRUE, the certificate submodule shall provide the function

Every certificate that can be addressed by its symbolic name *KeyMCertificate/KeyMCertificateId* provides a status as defined in

certificates that are permanently stored in the system.

<span id="page-19-1"></span>**Figure 7-4: Certificate status and possible state transitions.**

certificate and its status (see also **[SWS\_KeyM\_00141]**).

[**SWS\_KeyM\_00167**] ⌈ The certificate status

parsing process is completed.

*KeyMServiceCertificateFunctionEnabled* and *KeyMCertificateManagerEnabled* is set

KeyM\_ServiceCertificate(). This function can be triggered by the key master and is used to provide certificate related information to the certificate submodule. Several certificate related operations can be performed like introduction or update of

KeyM\_CertificateStatusType. Each status will be entered by a defined state transition that is outlined in [Figure 7-4.](#page-19-1) The current status of a certificate can be

21 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

The parsing process can also be already triggered on initialization of KeyM, as

[SWS\_KeyM\_00027] ⌈ [ If the certificate parse operation detects violations to basic encoding rules on the *KeyMCertFormatType* such as ASN.1 or TLV (Tag-Length-Values) or if basic elements for that *KeyMCertFormatType* are missing, the certificate status KEYM\_CERTIFICATE\_INVALID\_FORMAT shall be set and reported to the application if required by configured callback. No further operation like parsing and validating shall be performed on this certificate until the status has been reset.

[**SWS\_KeyM\_00168**] ⌈ If the certificate is in a well-formatted ASN.1 structure but basic elements as outlined in KeyMCertificateElementOfStructure for the specified format type (*KeyMCertFormatType*) are missing, the certificate status

performed on this certificate until the status has been reset.

KEYM\_E\_CERTIFICATE\_INVALID\_TYPE shall be set and reported to the application if required by the configured callback. No further operation like validating shall be

[**SWS\_KeyM\_00169**] ⌈ If the parsing operation has been completed without failure,

KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED and reported to the application if

[SWS\_KeyM\_00028] ⌈ A verification of a certificate shall only be started if the

verification shall be triggered at the latest by a call to one of the functions KeyM\_VerifyCertificate(), KeyM\_VerifyCertificates() or

certificate is in the status KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED. The

It is up to the implementation of a KeyM to start the verification process earlier than

[SWS\_KeyM\_00029] ⌈ The verification of a certificate shall be done in sequential steps as described in the following requirements. If one step fails, the certificate status shall be set to the corresponding value, it shall be reported through a callback function (if configured) and the verification shall be stopped. The certificate status shall remain in

by one of these function calls, e.g. in the background after initialization or if a

this status until it is reset as outlined in **[SWS\_KeyM\_00167]**.

to KEYM\_CERTIFICATE\_NOT\_PARSED.

the certificate status shall be set to

required by the configured callback.

KeyM\_VerifyCertificateChain().

certificate chain needs to be verified.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Note:

outlined in **[SWS\_KeyM\_00022]**. In the same way, the certificate status shall change

22 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

[SWS\_KeyM\_00030] ⌈ The verification of a certificate starts with a check if all certificates

that are linked with *KeyMCertUpperHierarchicalCertRef* are in the status

KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED, the parse and/respectively

verification process shall be started for these linked certificates in the order from top (the last one of the linked list that either has no further link or links to itself) down to

*KeyMCertUpperHierarchicalCertRef* of the currently processed certificate). In this case, the status check of the linked certificates shall be re-done after all initiated

*KeyMCertUpperHierarchicalCertRef* are in the status KEYM\_CERTIFICATE\_VALID, or *KeyMCertUpperHierarchicalCertRef* links to itself (self-signed certificates), the subject field of the currently validated certificate shall be verified with the issuer field

KEYM\_E\_CERTIFICATE\_INVALID\_CHAIN\_OF\_TRUST shall be set and reported through callback function (if configured) and the validation process shall stop. Otherwise, the check outlined in **[SWS\_KEYM\_00032]** shall be performed at next.

[SWS\_KeyM\_00032] ⌈ The signature of the certificate shall be verified by using the

*KeyMCertCsmSignatureVerifyJobRef* (see [Figure 7-4\)](#page-19-1). It should be noted, that for self-signed certificates, the public key of this certificate needs to be set and validated

KEYM\_E\_CERTIFICATE\_SIGNATURE\_FAIL shall be set and reported through

Otherwise, the check outlined in **[SWS\_KEYM\_00033]** shall be performed at next.

[SWS\_KeyM\_00033] ⌈ If the KeyM module maintains revocation lists, it shall check if the certificate under validation is part of the revoked one. If so, the certificate status KEYM\_E\_CERTIFICATE\_REVOKED shall be set and reported through callback

Otherwise, the check outlined in **[SWS\_KEYM\_00034]** shall be performed at next.

[SWS\_KeyM\_00034] ⌈ If the certificate format type contains a time period, the KeyM

(*KeyMCertTimebaseRef*) and compare the current time if it is within the validity

CSM verify job referenced with *KeyMCertUpperHierarchicalCertRef*/

callback function (if configured) and the validation process shall stop.

function (if configured) and the validation process shall stop.

module shall query the current time from configured time source

If either of these referenced certificates are in the status

the bottom (the next certificate that is directly linked with

[SWS\_KeyM\_00031] ⌈ If all certificates that are linked with

certificate verifications have reached a final status.

of the next upper certificate (the one referenced by

If one of the checks above have failed, the status

in *KeyMCertCsmSignatureVerifyKeyRef* beforehand. If the signature verification fails, the certificate status

*KeyMCertUpperHierarchicalCertRef*).

KEYM\_CERTIFICATE\_VALID.

⌋()

⌋()

⌋()

⌋()

KEYM\_CERTIFICATE\_NOT\_PARSED or

23 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

period of the certificate. If not, the certificate status

⌋()

stop.

⌋()

<span id="page-22-0"></span>⌋()

**7.3 Security Events**

⌋(RS\_Ids\_00810)

**[SWS\_KeyM\_00172]**⌈

AUTOSAR\_SWS\_BSWGeneral.

together with their trigger conditions:

KEYM\_SEV\_INST\_INTERMEDIATE\_

KEYM\_SEV\_UPD\_INTERMEDIATE\_

KEYM\_E\_CERTIFICATE\_VALIDITY\_PERIOD\_FAIL shall be set and reported through callback function (if configured) and the validation process shall stop. Otherwise, the check outlined in **[SWS\_KEYM\_00035]** shall be performed at next.

[SWS\_KeyM\_00035] ⌈ The contents of certificate elements shall be checked through by a check of all *KeyMCertCertificateElementRuleRef*. If one of the rules are violated, the certificate status KEYM\_E\_CERTIFICATE\_INVALID\_CONTENT shall be set and reported through callback function (if configured) and the validation process shall

Otherwise, the requirement outlined in **[SWS\_KeyM\_00170]** shall be performed.

detected during the verification, the public key of the certificate shall be set and

validated (Csm\_KeySetValid()) to the CSM key referenced by

shall be reported to the IdsM via the interfaces defined in

be set and reported to the application if required by configured callback.

**[SWS\_KeyM\_00170]** ⌈ If all verification steps have been performed and no error was

*KeyMCertCsmSignatureVerifyKeyRef* (if not already done for self-signed certificates, see **[SWS\_KeyM\_00032]**). The certificate status KEYM\_CERTIFICATE\_VALID shall

[**SWS\_KeyM\_00171**] ⌈ ⌈ If security event reporting has been enabled for the KeyM module ( *KeyMEnableSecurityEventReporting* = true) the respective security events

The following table lists the security events which are standardized for the KeyM

*Name Description ID*

KEYM\_SEV\_INST\_ROOT\_CERT\_OP Attempt to install a root certificate. 1

KEYM\_SEV\_UPD\_ROOT\_CERT\_OP Attempt to update an existing root certificate. 2

CERT\_OP Attempt to install an intermediate certificate. <sup>3</sup>

CERT\_OP Attempt to update an intermediate certificate. <sup>4</sup>

chain was not successful. <sup>5</sup>

o Operation failed: 0x0 o Operation succeeded: 0x1

o Operation failed: 0x0 o Operation succeeded: 0x1

o Operation failed: 0x0 o Operation succeeded: 0x1

o Operation failed: 0x0 o Operation succeeded: 0x1

 HashedID8 of certificate (8 Byte) certificateIssuerName (32 Byte)

> o E\_NOT\_OK: 0x0 o KEYM\_E\_BUSY: 0x1

> > TCH: 0x05

 HashedID8 of certificate (8 Byte) certificateIssuerName (32 Byte)

0x0A

o KEYM\_E\_PARAMETER\_MISMA

o KEYM\_E\_KEY\_CERT\_EMPTY:

o KEYM\_E\_CERT\_INVALID\_ CHAIN\_OF\_TRUST: 0x0B

 HashedID8 of certificate (8 Byte) certificateIssuerName (32 Byte)

 HashedID8 of certificate (8 Byte) certificateIssuerName (32 Byte)

 HashedID8 of certificate (8 Byte) certificateIssuerName (32 Byte)

Result (1 Byte)

Result (1 Byte)

Context Data (41 Byte) Result (1 Byte)

Context Data (41 Byte) Result (1 Byte)

Result (1 Byte)

24 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KEYM\_SEV\_CERT\_VERIF\_FAILED A request to verify a certificate against a certificate

[**SWS\_KeyM\_00173**] ⌈ The following table describes the context data which shall be

⌋()

P

P

reported for the respective security event:

KEYM\_SEV\_INST\_INTERMEDIATE\_CERT\_O

KEYM\_SEV\_UPD\_INTERMEDIATE\_CERT\_O

**Security Event Context Data**

KEYM\_SEV\_INST\_ROOT\_CERT\_OP Context Data (41 Byte)

KEYM\_SEV\_UPD\_ROOT\_CERT\_OP Context Data (41 Byte)

KEYM\_SEV\_CERT\_VERIF\_FAILED Context Data (41 Byte)

25 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

⌋(RS\_Ids\_00810)

<span id="page-24-0"></span>**7.4 Error classification**

may occur in BSW modules.

**7.4.1 Development Errors**

**[SWS\_KeyM\_00036]**⌈

<span id="page-24-2"></span>**7.4.2 Runtime Errors**

**7.4.3 Transient Faults**

<span id="page-24-3"></span>There are no runtime errors.

There are no transient faults.

⌋()

<span id="page-24-1"></span>the respective subsections below.

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API service called with invalid parameter (Null Pointer) KEYM\_E\_PARAM\_POINTER 0x01

Buffer is too small for operation KEYM\_E\_SMALL\_BUFFER 0x02

API called before module has been initialized KEYM\_E\_UNINIT 0x03

KeyM module initialization failed KEYM\_E\_INIT\_FAILED 0x04

KeyM configuration failure KEYM\_E\_CONFIG\_FAILURE 0x05

26 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00144]** ⌈ If development errors are active the Key Manager shall check on every function call if the module has been initialized with KeyM\_Init() and not yet

**[SWS\_KeyM\_00145]** ⌈ If development errors are active the Key Manager shall check on every function where result buffers are provided if the provided buffer is large

**[SWS\_KeyM\_00146]** ⌈ If development errors are active the Key Manager shall check on every function where pointers are provided if the pointer is not a NULL\_PTR. If a

been de-initialized with KeyM\_Deinit(). Otherwise, the Development error

enough to store the requested result. If not, the development error

NULL\_PTR is provided but not expected, the development error

<span id="page-25-0"></span>**7.4.4 Production Errors**

**7.5 Error detection**

⌋()

⌋()

⌋()

KEYM\_E\_UNINIT shall be set.

<span id="page-25-1"></span>There are no production errors.

**7.4.5 Extended Production Errors**

<span id="page-25-2"></span>There are no extended production errors.

KEYM\_E\_SMALL\_BUFFER shall be set.

KEYM\_E\_PARAM\_POINTER shall be set.

27 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

The Key Management module uses the following extension to the Std\_ReturnType:

KEYM\_E\_BUSY 0x02 Key management is busy with other operations.

SIZE\_MISMATCH 0x04 Parameter size does not match the expected value.

be given through callback.

Operation request accepted, response is pending. It runs now in asynchronous mode, response will

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_KeyM\_00037]**⌈

Csm

StbM

Std

⌋()

*Range*

**[SWS\_KeyM\_00040]**⌈

In this chapter all types included from the following files are listed:

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType

Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

Rte\_StbM\_Type.h StbM\_TimeStampType

Rte\_StbM\_Type.h StbM\_UserDataType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

KEYM\_E\_PENDING 0x03

KEYM\_E\_KEY\_CERT\_

Rte\_Csm\_Type.h Crypto\_VerifyResultType

*Module Header File Imported Type*

28 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KEYM\_E\_PARAMETER\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_CERT\_ INVALID\_CHAIN\_OF\_

TRUST

*Available* 

<span id="page-27-0"></span>⌋()

*via* KeyM.h

**8.2 Type definitions**

<span id="page-27-1"></span>**8.2.1 KeyM\_ConfigType**

*Name* KeyM\_ConfigType

Implementation specific

*Type* --

**[SWS\_KeyM\_00157]**⌈

*Kind* Structure

*Elements*

MISMATCH 0x05 Parameter to function does not provide the expected value.

WRITE\_FAIL 0x07 Certificate or key write operation failed.

UPDATE\_FAIL 0x08 Key or certificate update operation failed.

READ\_FAIL 0x09 Certificate or key could not be provided due to a

EMPTY 0x0A The requested key or certificate is not available, slot is empty.

Trust

*Description* Key management specific return values for use in Std\_ReturnType.

read or permission failure.

0x0B Certificate verification failed - Invalid Chain of

INVALID 0x06 Key or certificate is invalid and cannot be used for the operation.

*Comment* The content of this data structure is implementation specific

A pointer to an instance of this structure will be used in the initialization of the Key

key handler is requested.

Update operation.

*Description* Specifies the type of key handler update operation that was performed in the callback.

Key handler has successfully performed the operation and provides new key data that shall be further operated by the update function of the key manager. A next call to

Key handler has successfully performed all update operation. The update operation is finished and the result data can be provided back for a final result of the KeyM\_

This structure is the base type to initialize the Key Manager module.

*Description*

*Available* 

*via* KeyM.h

⌋(SWS\_BSW\_00216)

**[SWS\_KeyM\_00055]**⌈

*Range*

*Available* 

<span id="page-28-1"></span>⌋()

*via* KeyM.h

**[SWS\_KeyM\_00042]**⌈

*Kind* Enumeration

Manager module.

<span id="page-28-0"></span>**8.2.2 KeyM\_KH\_UpdateOperationType**

*Name* KeyM\_KH\_UpdateOperationType

0x01

KEYM\_KH\_ UPDATE\_KEY\_ UPDATE\_REPEAT

KEYM\_KH\_

**8.2.3 KeyM\_CertElementIteratorType**

*Name* KeyM\_CertElementIteratorType

UPDATE\_FINISH 0x02

29 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

30 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Kind* Structure

*Available via* KeyM.h

**[SWS\_KeyM\_00302]**⌈

<span id="page-29-0"></span>**8.2.4 KeyM\_CryptoKeyIdType**

*Kind* Type

*Derived from* uint16

*Available via* KeyM.h

**8.2.5 KeyM\_CertDataPointerType**

*Kind* Pointer

**[SWS\_KeyM\_91011]**⌈

Implementation specific

*Name* KeyM\_CryptoKeyIdType

*Description* Crypto key handle.

*Name* KeyM\_CertDataPointerType

*Comment* The content of this data structure is implementation specific

*Description* This structure is used to iterate through a number of elements of a certificate.

*Type* --

*Elements*

⌋()

<span id="page-29-1"></span>⌋()

31 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This function initializes the key management module.

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

*Type* uint8\*

*Available via* KeyM.h

<span id="page-30-0"></span>**8.3 Function definitions**

**8.3.1 General**

*Syntax*

**8.3.1.1 KeyM\_Init**

**[SWS\_KeyM\_00043]**⌈

*Service Name* KeyM\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* KeyM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

⌋()

*Description* Byte-pointer to the data of the certificate

<span id="page-30-1"></span>This is a list of functions provided to upper layer modules.

void KeyM\_Init (

const KeyM\_ConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set in VARIANT-POST-BUILD.

32 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00158]** ⌈ The Configuration pointer configPtr shall always have a

Note: A Configuration of the Key Manager at initialization is currently not used and

**[SWS\_KeyM\_00044]** ⌈ If the initialization of the key management module fails and development errors are activated, the error KEYM\_E\_INIT\_FAILED shall be reported

**[SWS\_KeyM\_00045]** ⌈ If the certificate submodule is active and permanently stored certificates are available in unparsed and unverified state, the KeyM certificate

submodule part shall start a background task to pre-parse and pre-verify certificates.

Rationale: The operation can be done in a background task if CPU time is available, Pre-validating certificates will help to speed-up the authentication when a certificate is presented and shall be verified at runtime against a pre-installed certificate chain.

**[SWS\_KeyM\_00046]** ⌈ If the crypto key submodule is active, all keys stored in NVM

shall be read from and stored to CSM (RAM-) key slots during initialization.

void KeyM\_Deinit (

void

)

NULL\_PTR value. ⌋(SWS\_BSW\_00050)

to the DET.

⌋ ( )

⌋()

⌋()

*Syntax*

**8.3.1.2 KeyM\_Deinit**

**[SWS\_KeyM\_00047]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Service Name* KeyM\_Deinit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

shall therefore pass a NULL\_PTR to the module.

33 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Parameters (out)* VersionInfo Pointer to the version information of this module.

*Description* Provides the version information of this module.

*Description* This function resets the key management module to the uninitialized state.

For security reason the crypto key submodule shall actively destroy all data in RAM that was used for cryptographical key material. Especially symmetric keys and

void KeyM\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* None

*Return value* None

*Available via* KeyM.h

**8.3.1.3 KeyM\_GetVersionInfo**

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* KeyM.h

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

intermediate results shall be set to an initial value.

*Service Name* KeyM\_GetVersionInfo

)

**[SWS\_KeyM\_00048]** ⌈

**[SWS\_KeyM\_00049]**⌈

⌋()

⌋()

*Syntax*

34 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

doesn't match

operations are now allowed.

match with expected value.

E\_NOT\_OK: Start operation not accepted.

Length Length of data in the RequestData array

Actual number

StartType Defines in which mode the key operation shall be executed.

RequestData Information that comes along with the request, e.g. signature

In: Max number of bytes available in ResponseData Out:

E\_OK: Start operation successfully performed. Key update

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

<span id="page-33-0"></span>**8.3.2 Crypto key operation**

**8.3.2.1 KeyM\_Start**

**[SWS\_KeyM\_00050]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(in)*

*[hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

Length

*Return value* Std\_ReturnType

*Service Name* KeyM\_Start

)

Std\_ReturnType KeyM\_Start ( KeyM\_StartType StartType, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

35 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This function is optional and only used if the configuration item KeyMCryptoKey

**[SWS\_KeyM\_00085]** ⌈ If *KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to TRUE, this function shall be called to initiate a key update session. The function

**[SWS\_KeyM\_00086]** ⌈ If a key update session is already active and the function is called with the same parameter, this function shall return with E\_OK and continue to

**[SWS\_KeyM\_00087]** ⌈ By default, the KeyM\_Start() function does not check RequestData length or values. It will accept every function call with valid startTypes

**[SWS\_KeyM\_00088]** ⌈ OEM or security specific checks for the start operation shall

indicates with E\_OK that key operations are now possible.

be performed in the corresponding key handler operation.

Std\_ReturnType KeyM\_Prepare ( const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

*Available via* KeyM.h

accept key update operations.

to initiate key update sessions.

**8.3.2.2 KeyM\_Prepare**

**[SWS\_KeyM\_00051]**⌈

*Name* KeyM\_Prepare

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x05

⌋()

⌋()

⌋()

⌋()

⌋()

StartFinalizeFunctionEnabled is set to true. It intents to allow key update operation.

In: Max number of bytes available in ResponseData Out: Actual

E\_OK: Service has been accepted and will be processed internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

This function is used to prepare a key update operation. The main intent is to provide information for the key operation to the key server. Other operations may start the negotiation for a common secret that is used further to derive key material. This function is only available if KeyMCryptoKeyPrepareFunctionEnabled is set to TRUE.

36 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00090]** ⌈ By default, the function returns E\_NOT\_OK. If a key handler is configured to be called, this function will call the key handler with the exact parameter

RequestData Information that comes along with the request

Length Length of data in the RequestData array

number of bytes

with expected value.

doesn't match

**[SWS\_KeyM\_00089]** ⌈ The function KeyM\_Prepare() is provided when

and will pass the return value of this key handler back to the caller.

*KeyMCryptoKeyPrepareFunctionEnabled* is set to TRUE. There is no dedicated implementation, but a key handler can be used to provide specific information to the key server that is required to generate key material. Such information or further operation can be performed through the key handler callback KeyM\_KH\_Prepare() when enabled, e.g. providing SHE information or generating secret key generation

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

operations.

⌋()

⌋()

*Available via* KeyM.h

**8.3.2.3 KeyM\_Update**

**[SWS\_KeyM\_00052]**⌈

*Service Name* KeyM\_Update

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

Length

*Return value* Std\_ReturnType

*(in)*

37 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x06

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

KeyName Length

RequestData

RequestData

ResultDataMax

Std\_ReturnType KeyM\_Update ( const uint8\* KeyNamePtr, uint16 KeyNameLength,

const uint8\* RequestDataPtr, uint16 RequestDataLength, uint8\* ResultDataPtr, uint16 ResultDataMaxLength

updated

KeyNamePtr Pointer to an array that defines the name of the key to be

Ptr Information that comes along with the request

Length Max number of bytes available in ResultDataPtr.

Length Length of data in the RequestData array

*(out)* ResultDataPtr Pointer to a data buffer used by the function to store results.

with expected value.

doesn't match

*Description* This function is used to initiate the key generation or update process.

that no keyName is provided within this function.

Specifies the number of bytes in keyName. The value 0 indicates

E\_OK: Service has been accepted and will be processed internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. E\_BUSY: Service could not be accepted because another

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

operation is already ongoing. Try next time.

38 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Available via* KeyM.h

(derive or store the key value).

KEYM\_E\_PARAMETER\_MISMATCH.

value 0xFFFFFFFFul shall be used.

key data after it has been set.

By the call of this function a key update operation is requested.

**[SWS\_KeyM\_00155]** ⌈ If a KeyID could not be identified and

perform a key handler operation then KeyM\_Update() shall call

not perform a key update operation and shall return

**[SWS\_KeyM\_00091]** ⌈ If a KeyName is provided the Key Manager shall search for an element in the container that matches */KeyMCryptoKey/KeyMCryptoKeyName*. If found, the CryptoKeyId shall be used as KeyID and this container shall be used for

**[SWS\_KeyM\_00154]** ⌈ If either KeyNamePtr is not valid or KeyNameLength is 0 and *KeyMCryptoKeyCryptoProps* is defined then the Key Manager shall interpret the RequestData as M1M2M3 values of a SHE key. The Key Manager shall extract bits 121..124 located in RequestDataPtr (if RequestDataLength indicates enough data) and shall check for a corresponding value in *KeyMCryptoKeyCryptoProps*. If a matching value is found then *CryptoKeyId* of this container shall be used as KeyID and this container shall be used for reference of any further key update operation

*KeyMCryptoKeyHandlerUpdateEnabled* is set to FALSE then KeyM\_Update() shall

**[SWS\_KeyM\_00092]** ⌈ If *KeyMCryptoKeyHandlerUpdateEnabled* is set to TRUE to

**[SWS\_KeyM\_00098]** ⌈ If no key handler is configured for the key update operation (*KeyMCryptoKeyHandlerUpdateEnabled* is set to FALSE) and a CryptoKey container

configuration (derive or store key in CSM). stored according to the configuration. Thus, if *KeyMCryptoKeyStorage* is set to KEYM\_STORAGE\_IN\_NVM is set, the ResultData and length for this key ID shall be stored in the configured NVM block. Otherwise, if KEYM\_STORAGE\_IN\_CSM is set, the CSM is responsible to store the

was identified, a key update operation shall be performed according to the

KeyM\_KH\_Update(). The parameter RequestDataPtr, RequestDataLength, KeyName and KeyNameLength shall be passed on to the key handler. If a *KeyMCryptoKey* container was identified in one of the previous steps then the *KeyMCryptoKeyID* shall be provided with the KeymId parameter. Otherwise, the

reference of any further key update operation (derive or store the key value).

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

39 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00099]** ⌈ If a key was identified by its ID and either RequestDataPtr and RequestDataLength indicates data or KeyM\_KH\_Update() has returned E\_OK and ResultDataPtr and ResultDataLengthPtr indicates data and the configuration */KeyMCryptoKey/KeyMCryptoKeyGenerationType* is set to KEYM\_STORED\_KEY, then this function shall call Csm\_KeyElementSet() to provide the data to CSM. The key element ID is always 1 and the *KeyMCryptoKeyCsmKeyTargetRef* is used to identify

RequestDataPtr and RequestDataLength provides data or KeyM\_KH\_Update() has returned E\_OK and ResultDataPtr and ResultDataLengthPtr provides data and the

*KeyMCryptoKeyGenerationInfo* is set, then this value shall be used as the salt for the

CRYPTO\_KE\_KEYDERIVATION\_SALT. The *KeyMCryptoKeyCsmKeyTargetRef* is used to identify the target key and *KeyMCryptoKeyCsmKeySourceDeriveRef* as the source key for the derivation and the function Csm\_KeyDerive() shall be called

*KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to FALSE, then the function Csm\_KeySetValid() shall be called immediately after the key element has been

**[SWS\_KeyM\_00102]** ⌈ If a key update operation was successfully performed through CSM operation and *KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to TRUE, then a flag shall be set for this key to indicate, that Csm\_KeySetValid() for the key

**[SWS\_KeyM\_00094]** ⌈ KeyM\_Update() runs in asynchronous mode. Note that the key handler KeyM\_KH\_Update() is called in synchronous mode. It shall be called

**[SWS\_KeyM\_00095]** ⌈ If a single key update operation was finished with success or a key update operation has failed because a function call to CSM or key handler has

not returned E\_OK or KeyM\_KH\_Update() has provided the operation type

KeyM\_CryptoKeyUpdateCallbackNotification() has to be called.

**[SWS\_KeyM\_00100]** ⌈ If a *CryptoKey* container was found and either

configuration */KeyMCryptoKey/KeyMCryptoKeyGenerationType* is set to

KEYM\_DERIVE\_KEY, then the data shall be set to the key element CRYPTO\_KE\_KEYDERIVATION\_PASSWORD. If the configuration value

**[SWS\_KeyM\_00101]** ⌈ If a key update operation was successful and

shall be called during finalization of the key update operation.

therefore from within the background task.

KEYM\_KH\_UPDATE\_FINISH, the callback function

target key and shall set the value to the key element ID

the target key.

accordingly.

successfully set in CSM.

⌋()

⌋()

⌋()

⌋()

⌋()

40 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

In: Max number of bytes available in ResponseData Out: Actual number of bytes in ResponseData or left untouched if service runs

in asynchronous mode and function returns KEYM\_E\_OK.

RequestDataPtr Information that comes along with the request

Length Length of data in the RequestData array

Ptr Data returned by the function.

**[SWS\_KeyM\_00156]** ⌈ The function that calls KeyM\_Update() shall provide a pointer to a buffer with ResultDataPtr. If KeyM\_Update() accepts the operation by returning E\_OK the function shall not touch this buffer until the callback notification KeyM\_CryptoKeyUpdateCallbackNotification() has been called. Any

buffer pointer provided with the call to KeyM\_Update() (ResultDataPtr) will be provided as ResultDataPtr with the callback notification. The callback also indicates

the length of the result data and the overall result of the update operation.

Std\_ReturnType KeyM\_Finalize ( const uint8\* RequestDataPtr, uint16 RequestDataLength, uint8\* ResponseDataPtr, uint16 ResponseMaxDataLength

results from the KeyM\_Update() operation will be copied into this buffer. The same

The result data is either the result from the key handler or, if no key handler is used,

⌋()

⌋()

Info:

contains the M4M5 for a SHE key.

**8.3.2.4 KeyM\_Finalize**

**[SWS\_KeyM\_00053]**⌈

*Name* KeyM\_Finalize

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

RequestData

ResponseMax DataLength

ResponseData

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x07

E\_OK: Operation has been accepted and will be processed internally. Results will be provided through a callback

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY: Validation cannot be performed yet. KeyM is

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size doesn't

currently busy with other jobs.

The function is used to finalize key update operations. It is typically used in

conjunction with the KeyM\_Start operation and returns the key operation into the idle mode. Further key prepare or update operations are not accepted until a new KeyM\_ Start operation has been initialized. This function is only available if KeyMCryptoKey StartFinalizeFunctionEnabled is set to TRUE. In addition, updated key material will

with expected value.

be persisted and set into valid state (calling Csm\_KeySetValid).

**[SWS\_KeyM\_00103]** ⌈ If *KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to TRUE, this function will conclude the key update operation. All keys that have

Csm\_KeySetValid() returns a failure for one of the keys. This is to finalize as much keys as possible even if one key fails. If at least one key fails, then the overall

**[SWS\_KeyM\_00104]** ⌈ If *KeyMCryptoKeyStartFinalizeFunctionEnabled* and *KeyMCryptoKeyHandlerStartFinalizeEnabled* is set to TRUE this function will call

validation of the key (the call to Csm\_KeySetValid()). If the key handler returns E\_OK, then this function will continue its operation as specified. If the key handler

KeyM\_CryptoKeyFinalizeCallbackNotification() will be called if the operation has finished. The parameter 'ResultDataPtr' of this callback shall provide the buffer pointer 'ResponseDataPtr' provided with the call to KeyM\_Finalize().

The result information provides the residual result of the validation of all keys.

KeyM\_KH\_Finalize() with the exact same parameter as provided with KeyM\_Finalize(). The finalize key handler has to be called BEFORE the

finalization function returns E\_NOT\_OK, then no validation shall be done.

flagged to be updated during the session shall be finalized by calling

The validation shall be done for all keys that have been updated, even if

match

41 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Return value* Std\_Return-

*Description*

⌋()

⌋()

⌋()

⌋()

*Available via* KeyM.h

Csm\_KeySetValid().

result is a fail information in the callback result.

**[SWS\_KeyM\_00105]** ⌈ The callback function

Type

42 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

RequestData Information that comes along with the request

Length Length of data in the RequestData array

KeyNamePtr Points to an array that defines the name of the key to be updated

that no KeyNamePtr is provided within this function.

Specifies the number of bytes in KeyNamePtr. The value 0 indicates

Since key validation can take considerable amount of time this function is used in asynchronous mode only. Since the key handler is called in synchronous mode it is recommended to call it not from within KeyM\_Finalize() but delegate the call to

The caller of KeyM\_Finalize() shall provide a buffer that is large enough to store the response. This buffer shall not be touched by the caller if KeyM\_Finalize() returns E\_OK until the callback notification has indicated the end of the finalize

**[SWS\_KeyM\_00106]** ⌈ At the end of a key finalize operation, all flags for key validation have to be cleared and the session state shall be set to the init mode.

Thus, no further key update operations are allowed anymore.

Std\_ReturnType KeyM\_Verify ( const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

*Sync/Async* Synchronous Synchronous/Asynchronous

Info:

operation.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x08

⌋()

the background task.

**8.3.2.5 KeyM\_Verify [SWS\_KeyM\_00054]**⌈

*Name* KeyM\_Verify

)

*Reentrancy* Non Reentrant

KeyName Length

RequestData

In: Max number of bytes available in ResponseData Out: Actual number of bytes in ResponseData or left untouched if service runs in asynchronous mode and function returns KEYM\_E\_PENDING

KEYM\_E\_PENDING: Operation runs in asynchronous mode, has been accepted and will be processed internally. Results will be

E\_OK: Operation was successfully performed. Result information

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match with

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size doesn't

KEYM\_E\_KEY\_CERT\_EMPTY: The key for this slot has not been

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY: Validation cannot be performed yet. KeyM is currently busy with other jobs (for asynchronous mode).

KEYM\_E\_KEY\_CERT\_INVALID: Key operation cannot be

performed because the key name is invalid.

The key server requests to verify the provided keys. The key manager performs operation on the assigned job and returns the result to the key server who verifies if the results was provided with this key as expected. This function is only available if

43 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

⌋()

⌋()

Info:

*Available via* KeyM.h

*(out)*

Response DataLength

Response

*Return value* Std\_Return-

Type

Data Data returned by the function.

are available.

expected value.

KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE.

**[SWS\_KeyM\_00107]** ⌈ If *KeyMCryptoKeyVerifyFunctionEnabled* is set to TRUE this function is available to perform a verification of a key. This function can always be

**[SWS\_KeyM\_00108]** ⌈ If *KeyMCryptoKeyVerifyAsyncMode* is set to FALSE, the function will use *KeyMCryptoKey/KeyMCryptoKeyCsmKeyVerifyJobRef* to perform a crypto operation. If specified then the configuration KeyMCryptoCsmVerifyJobType

Since only one input and output buffer is specified, only MAC generate and data decrypt/encrypt operations can be done autonomously in this function. Other operations such as AEAD encrypt/decrypt or MAC verify requires interpretation of

match

set.

called and is not bound to a key update session.

shall be specified as well to identify which job shall be called.

provided through callback

44 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

updated

Service Provides the type of service the key manager has to perform.

CertNamePtr Points to an array that defines the name of the certificate to be

structured RequestData which needs to be interpreted in the key handler verification

KEYM\_E\_PENDING if the job was accepted or any other return value if the job could

In asynchronous mode, the KeyM\_CryptoKeyVerifyCallbackNotification will provide

This is especially useful if at least one CSM verify job is configured for asynchronous

<span id="page-43-0"></span>operation. Ideally, the verification is initiated in the background task.

Std\_ReturnType KeyM\_ServiceCertificate ( KeyM\_ServiceCertificateType Service,

const uint8\* CertNamePtr, uint16 CertNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16 ResponseDataLength

**[SWS\_KeyM\_00109]** ⌈ If *KeyMCryptoKeyVerifyAsyncMode* is set to TRUE, the function will run in asynchronous mode. The direct function call will return

function.

⌋()

Info:

not be accepted.

the result of the crypto job operation.

**8.3.3 Certificate handling**

**[SWS\_KeyM\_00056]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x09

**8.3.3.1 KeyM\_ServiceCertificate**

*Name* KeyM\_ServiceCertificate

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

CertNameLength Specifies the number of bytes in CertNamePtr. The value 0

RequestData Information that comes along with the request

Length Max number of bytes available in ResponseDataPtr.

Length Length of data in the RequestData array

with expected value.

doesn't match

operation is busy.

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

of operation is specified by the Service parameter.

and no further operation will be performed.

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

⌋()

*Available via* KeyM.h

*(inout)* None

*Return value* Std\_ReturnType

indicates that no CertNamePtr is provided within this function.

E\_OK: Service data operation successfully accepted.

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

KEYM\_E\_BUSY Certificate service cannot be executed,

The key server requests an operation from the key client. The type of operation is specified in the first parameter KeyM\_ServiceCertificateType. Certificate operation requests are operated through this function. This function is only available if the configuration parameter KeyMServiceCertificateFunctionEnabled is set to TRUE.

45 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00110]** ⌈ If *KeyMServiceCertificateFunctionEnabled* is set to TRUE, this service function is provided to update certificates or certificate information. The type

**[SWS\_KeyM\_00111]** ⌈ A service certificate key handler can be configured to defer the service operation. If *KeyMCryptoKeyHandlerServiceCertificateEnabled* is set to TRUE, this function will directly call the service certificate key handler by passing the exact parameter to the handler. It will also return the value returned by the handler

46 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00114]** ⌈ If *KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to TRUE, then a key update session shall be started before a service certificate

**[SWS\_KeyM\_00149]** ⌈ The service operation runs asynchronously and will call KeyM\_ServiceCertificateCallbackNotification() with results when the

**[SWS\_KeyM\_00112]** ⌈ If *KeyMCryptoKeyHandlerServiceCertificateEnabled* is set to FALSE, the service certificate function will check for the requested service and will perform the requested operation by first searching for a configured certificate by its

**[SWS\_KeyM\_00113]** ⌈ Depending on the Service parameter the following services

storage.

updated.

The implementation of either or all of the services are optional.

Key server requests a certificate signing request. Service certificate shall generate a certificate according to the format, will generate a key pair, either as RSA or ECC, and will store the values in the configured container. The generated certificate will be provided to the key server.

The key server has modified and signed the certificate. It is provided back and this function stores now the valid certificate in the configured

The key server requests to store a root certificate. The service checks if the certificate slot is empty and if so will validate the root certificate according to the configured rule and will store the root certificate

The key server requests to update an existing root certificate. The service checks if a root certificate exists and verifies the new root certificate against the already existing ones. If the validation was

The key server requests to store an intermediate certificate. A root certificate shall already exist to allow to validate the intermediate certificate against the root certificate and other certificates that might exist in the chain. The certificate slot is checked to be empty. If the validation was successful, the certificate is stored in the slot.

The key server requests to update an intermediate certificate. It is verified against the root certificate and other certificates that might exist in the chain. If the validation was successful the certificate is

The key server provides a certificate revocation list. The service checks the signature of the list and stores it in the slot if the validation was successful. The revocation list shall then be checked during the

verification of certificates if at least one CRL is available.

successful, the root certificate is re-newed in the slot.

name. ⌋()

shall be offered:

REQUEST\_CSR

SET\_ROOT

E

⌋()

⌋()

⌋()

UPDATE\_ROOT

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_ UPDATE\_SIGNED\_CSR

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_ SET\_INTERMEDIATE

KEYM\_SERVICE\_CERT\_ UPDATE\_INTERMEDIAT

KEYM\_SERVICE\_CERT\_

operation can be performed.

**8.3.3.2 KeyM\_SetCertificate**

operation has finished.

**[SWS\_KeyM\_00057]**⌈

UPDATE\_CRL

47 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00115]** ⌈ If all parameters are accepted the function shall store the provided certificate data in an internal memory that is assigned to the certificate slot

*Service Name* KeyM\_SetCertificate

)

*Service ID [hex]* 0x0a

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* KeyM.h

⌋()

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

CertificateData

Std\_ReturnType KeyM\_SetCertificate ( KeyM\_CertificateIdType CertId,

CertId Holds the identifier of the certificate

Ptr Pointer to a structure that provides the certificate data.

E\_OK: Certificate accepted.

with expected value.

*Description* This function provides the certificate data to the key management module to

The KeyM\_SetCertificate() function is used to store a given certificate to verify

temporarily in dedicated certificate slots and stored with KeyM\_SetCertificate() or are permanently stored with the KeyM\_ServiceCertificate(). This can be done, for example, through proprietary operations during the manufacturing process. At least it is necessary for a proper operation, that the root certificate is available.

it against a certificate chain. Certificates from the chain can either be provided

doesn't match

temporarily store the certificate.

E\_NOT\_OK: Certificate could not be set.

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

const KeyM\_CertDataType\* CertificateDataPtr

*Syntax*

48 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

referenced by the given CertId, typically in RAM. Once the certificate is provided the

The parsing of a certificate can either be done directly within this function or can be

Note: Setting the certificate and parsing it successfully does not necessarily imply that the certificate is validated in its chain of trust. The parsing is merely a prerequisite to perform a certificate validation which is requested with another function.

**[SWS\_KeyM\_00116]** ⌈ The function returns E\_OK if the certificate was basically accepted. Any other return value indicates that the certificate was not accepted. No parsing and validation operation can be performed on this certificate until a new

Info: The status of the certificate if it is parsed or validated successfully can be

*KeyMCertificate*//*KeyMCertificateStorage* is set to KEYM\_STORAGE\_IN\_CSM or

**[SWS\_KeyM\_00141]** ⌈ The status of a certificate can be reset by calling

Std\_ReturnType KeyM\_GetCertificate ( KeyM\_CertificateIdType CertId,

KeyM\_CertDataType\* CertificateDataPtr

KEYM\_STORAGE\_IN\_NVM a development error KEYM\_E\_CONFIG\_FAILURE shall be generated. If development mode is disabled the value E\_NOT\_OK shall be returned.

KeyM\_SetCertificate() with the corresponding certificate ID but with length information 0. The function will return E\_OK and will reset the status of the certificate

to KEYM\_CERTIFICATE\_NOT\_AVAILABLE (see KeyM\_CertGetStatus()).

If the storage class of the certificate referenced by the container

certificate submodule will start parsing the certificate.

operated in the background or main function.

certificate is provided and accepted.

**[SWS\_KeyM\_00166]** ⌈

**8.3.3.3 KeyM\_GetCertificate**

*Name* KeyM\_GetCertificate

)

*Sync/Async* Synchronous

**[SWS\_KeyM\_00058]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x0b

checked with KeyM\_CertGetStatus().

⌋()

⌋()

⌋()

⌋()

Provides a pointer to a certificate data structure. The buffer located by the pointer in the structure shall be provided by the caller of this function. The length information indicates the maximum length of the buffer when the function is called. If E\_OK is returned, the length information indicates the actual length of the certificate data in the

E\_OK Certificate data available and provided.

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID invalid. KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Provided buffer for the

KEYM\_E\_KEY\_CERT\_EMPTY: No certificate data available, the

KEYM\_E\_KEY\_CERT\_READ\_FAIL: Certificate cannot be provided,

49 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Syntax* Std\_ReturnType KeyM\_VerifyCertificates (

KeyM\_CertificateIdType CertId,

*Reentrancy* Non Reentrant

Certificate DataPtr

Std\_- Return-Type

the certificate data cannot be provided.

**8.3.3.4 KeyM\_VerifyCertificates**

*Name* KeyM\_VerifyCertificates

**[SWS\_KeyM\_00059]**⌈

*Service* 

*(in)* CertId Holds the identifier of the certificate

buffer.

certificate too small.

access denied.

*Description* This function provides the certificate data

certificate slot is empty.

**[SWS\_KeyM\_00117]** ⌈ This function shall provide certificate data referenced by certificate ID. It retrieves the information from the corresponding slot, checks if the data structure references a data buffer that is large enough to store the requested certificate, copies the data into the elements of CertificateDataPtr and adjusts the size. The function returns E\_OK on success, or any other appropriate return value if

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

*(out)* None

*Available via* KeyM.h

⌋()

⌋()

50 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00118]** ⌈ The function shall validate two certificates referenced by certificate IDs. Both certificate data shall be present, the certificate referenced by CertUpperId shall have been validated before, otherwise the function will return

**[SWS\_KeyM\_00119]** ⌈ The function returns E\_OK if the validation request was accepted. Any other return value indicates an error and the validation will not be

KeyM\_CertificateIdType CertUpperId

CertId Holds the identifier of the lower certificate in the chain

CertUpperId Holds the identifier of the upper certificate in the chain

E\_OK: Certificate verification request accepted. Operation will be performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY:Validation cannot be performed yet. KeyM is

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID invalid. KEYM\_E\_KEY\_CERT\_EMPTY: One of the certificate slots are

This function verifies two certificates that are stored and parsed internally against each other. The certificate referenced with CertId was signed by the certificate referenced with certUpperId. Only these two certificates are validated against each

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST: An upper certificate

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

*Available via* KeyM.h

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

other.

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST.

callback.

empty.

is not valid.

currently busy with other jobs.

*(in)*

*[hex]* 0x0c

51 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

currently busy with other jobs.

E\_OK: Certificate verification request accepted. Operation will be performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY: Validation cannot be performed yet. KeyM is

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID invalid. KEYM\_E\_KEY\_CERT\_EMPTY: One of the certificate slots are

started. It does not perform the validation operation directly, but in the background. A

**[SWS\_KeyM\_00123]** ⌈ After the certificate submodule has successfully validated the certificate, the corresponding public key shall be stored in the assigned key element of the CSM. This allows the application to operate jobs where this key is assigned to.

**[SWS\_KeyM\_00139]** ⌈ If a certificate shall be verified but has not yet been parsed, the parsing operation shall be done as soon as possible and the verification process

Std\_ReturnType KeyM\_VerifyCertificate (

KeyM\_CertificateIdType CertId

*(in)* CertId Holds the identifier of the certificate

callback.

empty.

callback will be called after validation to provide the result.

⌋()

⌋()

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

ReturnType

shall be started afterwards.

**[SWS\_KeyM\_00060]**⌈

*[hex]* 0x0d

**8.3.3.5 KeyM\_VerifyCertificate**

*Service Name* KeyM\_VerifyCertificate

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST: An upper certificate

This function verifies a certificate that was previously provided with KeyM\_Set Certificate() against already stored and provided certificates stored with other

is not valid.

The intention of KeyM\_VerifyCertificate() is to autonomously identify the certificates referenced by CertID and the associated certificates in the chain. The certificate that shall be validated is expected to be set prior to this function call with KeyM\_SetCertificate(). If a certificate in the chain is not yet verified, it will be parsed and verified automatically until the complete chain of trust has been parsed and verified up to the root certificate. The verification shall be done from the top of the certificate hierarchy to the bottom. Thus, the function shall first identify the chain of trust and check if the root certificate has been validated. If this is valid, the next intermediate certificate shall be checked until the certificate referenced by CertID is to be verified. The order of the validation is important to meet security requirements.

**[SWS\_KeyM\_00120]** ⌈ The verification of the certificate(s) shall be done

asynchronously. All certificates that are involved in the chain of trust shall be verified,

**[SWS\_KeyM\_00121]** ⌈ The function returns E\_OK if the operation has been accepted and can be performed. Any other return value will indicate the appropriate error and

KeyM\_CertificateVerifyCallbackNotification() shall be called if the verification has been finished and provide the result of the operation in the callback.

**[SWS\_KeyM\_00135]** ⌈ Elements of the certificate associated and defined in

*KeyMCertificateElement* and subcontainers shall be used to verify elements of the certificate according to the configuration. This shall be done for every certificate that

certificate IDs.

from top to bottom. The callback function

the verification will not be started.

**8.3.3.6 KeyM\_VerifyCertificateChain**

*Name* KeyM\_VerifyCertificateChain

*Description*

⌋()

⌋()

⌋()

⌋()

has to be verified.

**[SWS\_KeyM\_00061]**⌈

*Service* 

*Available via* KeyM.h

52 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Syntax* Std\_ReturnType KeyM\_VerifyCertificateChain ( KeyM\_CertificateIdType CertId,

53 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

The function KeyM\_VerifyCertificateChain() is called when a certificate shall be validated, but there are one or more other certificates that is required for the chain of trust. For example, a PKI consists of four certificates, including the root certificate

const KeyM\_CertDataType[] certChainData,

CertId Holds the identifier of the last certificate in the chain.

order in the PKI.

array.

callback.

empty.

assigned to one of the other certificates.

currently busy with other jobs.

certificate is not valid.

certChainData This is a pointer to an array of certificates sorted according to the

Defines the number of certificates stored in the CertChainData

E\_OK: Certificate verification request accepted. Operation will be performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY: Validation cannot be performed yet. KeyM is

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID invalid. KEYM\_E\_KEY\_CERT\_EMPTY: One of the certificate slots are

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST: An upper

This function performs a certificate verification against a list of certificates. It is a prerequisite that the certificate that shall be checked has already been written with Key M\_SetCertificate() and that the root certificate is either in the list or is already

uint8 NumberOfCertificates

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

NumberOf Certificates

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Available via* KeyM.h

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*[hex]* 0x0e

54 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

and the certificate used for authentication. Two other certificates are not permanently available in the configuration and they are just needed to proof the authentication of

the one in place. Thus, only the to-be-verified certificate need to be set with KeyM\_SetCertificate() while the other two certificates of the chain can be provided in a temporary buffer. They are needed to complete the chain of trust. The verification will start by identifying the permanently provided certificate, namely the root certificate in-place. This certificate is checked followed by any other permanently

stored certificates until the missing one in the chain. These certificates are

This would be the root certificate in our example. If the first certificate in certChainData can be verified against the root certificate, the next one in

**[SWS\_KeyM\_00124]** ⌈ The verification of the certificate(s) shall be done

certChainData is not important and can be dropped.

from top to bottom. The callback function

the verification will not be started.

**8.3.3.7 KeyM\_CertElementGet**

)

*Name* KeyM\_CertElementGet

**[SWS\_KeyM\_00063]**⌈

*Service* 

*Syntax*

⌋()

⌋()

⌋()

referenced by certChainData. The first one from the list will be parsed and verified against the last one that has been permanently stored in the certificate submodule.

certChainData will be verified against the previously verified until all certificates in certChainData have been verified. The last one in the list will then be used to verify

asynchronously. All certificates that are involved in the chain of trust shall be verified,

**[SWS\_KeyM\_00125]** ⌈ The function returns E\_OK if the operation has been accepted and can be performed. Any other return value will indicate the appropriate error and

**[SWS\_KeyM\_00126]** ⌈ After the certificate submodule has successfully validated the certificate, the corresponding public key shall be stored in the assigned key element of the CSM. This allows the application to operate jobs where this key is assigned to.

This has to be done each time a verification of a certificate was successfully

Std\_ReturnType KeyM\_CertElementGet ( KeyM\_CertificateIdType CertId,

uint32\* CertElementDataLength

KeyM\_CertElementIdType CertElementId,

performed, regardless of the function call that has been used.

uint8\* CertElementData,

KeyM\_CertificateVerifyCallbackNotification() shall be called if the verification has been finished and provide the result of the operation in the callback.

the certificate referenced with CertId. Only the final result of this verification is important and need to be stored. The intermediate results for the verification of

55 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00127]** ⌈ The function shall retrieve certificate elements from the

section of the certificate and provide the data from the parsed and validated

certificate as defined in the configuration by searching the object ID in the configured

certificate by copying the content into the provided data buffer when the indicated

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value* Std\_-

*Description*

⌋()

⌋()

*Available via* KeyM.h

buffer size is large enough.

*(out)*

*(in)*

*[hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Cert

Cert Element DataLength

Cert Element Data

ReturnType

CertId Holds the identifier of the certificate.

buffer.

element ID invalid.

yet been verified.

element is assigned to the respective OID.

certificate element too small.

certificate slot is empty.

ElementId Specifies the ElementId where the data shall be read from.

In: Pointer to a value that contains the maximum data length of the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if the function returns E\_

OK. Otherwise, the it will be overwritten with the value zero.

E\_OK: Element found and data provided in the buffer.

Provides the content of a specific certificate element. The certificate configuration defines how the certificate submodule can find the element, e.g. by providing the object identifier (OID). This function is used to retrieve this information if only one

E\_NOT\_OK: Element data not found.

Pointer to a data buffer allocated by the caller of this function. If available, the function returns E\_OK and copies the data into this

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID or certificate

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Provided buffer for the

KEYM\_E\_KEY\_CERT\_EMPTY: No certificate data available, the

KEYM\_E\_KEY\_CERT\_INVALID: The certificate is not valid or has not

56 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**8.3.3.8 KeyM\_CertElementGetByIndex**

*Name* KeyM\_CertificateElementGetByIndex

uint32 Index,

CertElementData

CertElementData

LengthPtr

Ptr

*Return value* Std\_ReturnType

Std\_ReturnType KeyM\_CertificateElementGetByIndex (

CertId Identifier of the certificate where the element shall be read from.

CertElementId Specifies the ElementId where the data shall be read from.

Index Specifies the index to the element that shall be read (0..N).

the CertElementData buffer.

buffer.

In: Pointer to a value that contains the maximum data length of

Out: The data length will be overwritten with the actual length of

Pointer to a data buffer allocated by the caller of this function. If the function returns E\_OK element data are copied into this

data placed to the buffer if the function returns E\_OK.

E\_OK: Element found and data provided in the buffer.

KEYM\_E\_PARAMETER\_MISMATCH: Invalid certificate ID,

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Provided buffer for

KEYM\_E\_KEY\_CERT\_EMPTY: No certificate data available, the

KEYM\_E\_CERT\_INVALID: Certificate is not valid or not verified

E\_NOT\_OK: Unable to read the element data.

element ID invalid or index out of range.

This function provides the element data of a certificate. The function is used if an element type can have more than one parameter. The index specifies which element shall be read. The function works similar to the KeyM\_CertElementGetFirst/KeyM\_

the certificate element too small.

certificate is empty.

successfully

KeyM\_CertificateIdType CertId,

uint32\* CertElementDataLengthPtr

uint8\* CertElementDataPtr,

KeyM\_CertElementIdType CertElementId,

**[SWS\_KeyM\_91014]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

*(out)*

*(in)*

*[hex]* 0x1b

CertElementGetNext, but instead of the iteration, the individual elements can be

accessed by index (like the operation in the service interface)

Std\_ReturnType KeyM\_CertificateElementGetCount (

KeyM\_CertificateIdType CertId,

CertId Identifier of the certificate.

CertElementId Specifies the certificate element.

KeyM\_CertElementIdType CertElementId,

*Available via* KeyM.h

**[SWS\_KeyM\_91015]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x1c

**8.3.3.9 KeyM\_CertElementGetCount**

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Name* KeyM\_CertificateElementGetCount

uint16\* CountPtr

⌋()

57 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

group of data elements of one certificate element.

*(out)* CountPtr Pointer to the buffer where the number of available data elements

for this certificate element shall be copied to.

E\_NOT\_OK: Unable to provide the count value.

This function provides the total number of data elements that are available for the specified certificate element. Typically, only one data element is available. But in some cases, several data elements can be assigned to one certificate element in a row. This function retrieves the total number of elements. The individual data

elements can then accessed with KeyM\_CertificateElementGetByIndex(). It is similar to the functions KeyM\_CertElementGetFirst/KeyM\_CertElementGetNext to retrieve a

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID or certificate

E\_OK: Count value has been provided.

element ID invalid resp. out of range.

58 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

used for further calls.

*Available via* KeyM.h

**[SWS\_KeyM\_00064]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)*

*(in)*

*[hex]* 0x10

**8.3.3.10 KeyM\_CertElementGetFirst**

*Name* KeyM\_CertElementGetFirst

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant Reentrant for one iterator.

CertElement

CertElement Iterator

CertElement DataLength

CertElement

Data

Type

*Return value* Std\_Return-

OK.

buffer.

Std\_ReturnType KeyM\_CertElementGetFirst (

KeyM\_CertElementIdType CertElementId,

KeyM\_CertElementIteratorType\* CertElementIterator,

Id Specifies the CertElementId where the data shall be read from.

Pointer to a structure that is allocated and maintained by the caller. It shall not be destroyed or altered by the application until all elements

In: Pointer to a value that contains the maximum data length of the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if the function returns E\_

Pointer to a data buffer allocated by the caller of this function. If available, the function returns E\_OK and copies the data into this

E\_OK: Element found and data provided in the buffer. The cert

E\_NOT\_OK: Element data not found. CertElementIterator cannot be

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID or certificate

ElementIterator has been initialized accordingly.

have been retrieved through KeyM\_CertElementGetNext().

KeyM\_CertificateIdType CertId,

uint32\* CertElementDataLength

CertId Holds the identifier of the certificate.

uint8\* CertElementData,

⌋()

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Provided buffer for the

KEYM\_E\_KEY\_CERT\_EMPTY: No certificate data available, the

KEYM\_E\_CERT\_INVALID: Certificate is not valid or not verified

This function is used to initialize the interative extraction of a certificate data element. It always retrieves the top element from the configured certificate element and initializes the structure KeyM\_CertElementIterator so that consecutive data from this

59 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyM\_CertElementIteratorType\* CertElementIterator,

Std\_ReturnType KeyM\_CertElementGetNext (

uint8\* CertElementData,

element ID invalid.

certificate is empty.

element can be read with KeyM\_CertElementGetNext().

**[SWS\_KeyM\_00128]** ⌈ The function shall retrieve certificate elements from the

**[SWS\_KeyM\_00129]** ⌈ The function returns E\_OK, the iterator structure shall be initialized in a way, that further listed elements associated to the referenced

Some certificate elements can contain more than one element associated to an

KeyM\_CertElementGetNext() shall be used to retrieve a list of elements one after another. The iterator, which is implementation specific, shall be used to forward

object ID. The function pair of KeyM\_CertElementGetFirst()/

certificate element can be retrieved one after another.

iterate through the list of elements.

**[SWS\_KeyM\_00065]**⌈

*Service* 

*Syntax*

**8.3.3.11 KeyM\_CertElementGetNext**

*Name* KeyM\_CertElementGetNext

certificate as defined in the configuration by searching the object ID in the configured section of the certificate. If no error is detected, the identified data from the parsed and validated shall be provided from the certificate by copying the content into the provided data buffer when the indicated buffer size is large enough and the function shall return E\_OK. Otherwise, any other appropriate error code shall be provided.

successfully

*Description*

⌋()

⌋()

⌋()

Rationale:

*Available via* KeyM.h

certificate element too small.

Pointer to a structure that is allocated by the caller and used by the function. It shall not be destroyed or altered by the application until all

In: Pointer to a value that contains the maximum data length of the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if the function returns E\_

Pointer to a data buffer allocated by the caller of this function. If available, the function returns E\_OK and copies the data into this

E\_OK: Element found and data provided in the buffer. The Cert

E\_NOT\_OK: Element data not found. CertElementIterator cannot be

KEYM\_E\_PARAMETER\_MISMATCH: Certificate ID or certificate

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Provided buffer for the

KEYM\_E\_KEY\_CERT\_EMPTY: No certificate data available, the

KEYM\_E\_CERT\_INVALID: Certificate is not valid or not verified

This function provides further data from a certificate element, e.g. if a set of data are located in one certificate element that shall be read one after another. This function can only be called if the function KeyM\_CertElementGetFirst() has been called once

ElementIterator has been initialized accordingly.

elements have been read from the list.

60 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

uint32\* CertElementDataLength

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant Reentrant for one iterator.

CertElement Iterator

CertElement DataLength

CertElement

Data

Type

before.

*Return value* Std\_Return-

OK.

buffer.

used for further calls.

certificate element too small.

element ID invalid.

certificate is empty.

successfully

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*Available via* KeyM.h

*(out)*

*(in)* None

*[hex]* 0x11

61 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

E\_OK Status successfully provided

E\_NOT\_OK Status provision currently not possible.

KEYM\_E\_PARAMETER\_MISMATCH: Invalid certificate ID.

**[SWS\_KeyM\_00148]** ⌈ This function can only be called for certificate elements where *KeyMCertificateElementHasIteration* is set to TRUE. Otherwise, the function shall

**[SWS\_KeyM\_00130]** ⌈ The function KeyM\_CertGetElementFirst() shall be called once with return value E\_OK before the KeyM\_CertGetElementNext() can

**[SWS\_KeyM\_00131]** ⌈ If KeyM\_CertGetElementNext() returns any other value than E\_OK, no further function call to KeyM\_CertElementGetNext() is allowed

**[SWS\_KeyM\_00132]** ⌈ The function KeyM\_CertGetElementNext() returns E\_OK

and provides further data from the list referenced by certificate and certificate

Std\_ReturnType KeyM\_CertGetStatus ( KeyM\_CertificateIdType CertId, KeyM\_CertificateStatusType\* Status

element ID used by the call to KeyM\_CertGetElementFirst().

*Parameters (in)* CertId Holds the identifier of the certificate

*Parameters (out)* Status Provides the status of the certificate.

with the iterator structure until a new a successful call to KeyM\_CertElementGetFirst() was performed.

return KEYM\_E\_CERT\_INVALID.

**8.3.3.12 KeyM\_CertGetStatus**

*Service Name* KeyM\_CertGetStatus

)

**[SWS\_KeyM\_00066]**⌈

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

⌋()

⌋()

⌋()

⌋()

*Syntax*

be called.

62 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This function provides the status of a certificate.

**[SWS\_KeyM\_00133]** ⌈ The certificate submodule shall maintain the status of a

was parsed and verified completely against other certificates of the PKI. All

the contents could not be parsed due to an internal error, e.g. a format error, signature failure period failure or any other failure occurred during the verification.

certificates of the chain of trust are available and verified completely.

**[SWS\_KeyM\_00134]** ⌈ A certificate has the status KEYM\_CERTIFICATE\_VALID if it

**[SWS\_KeyM\_00136]** ⌈ A certificate is in the status KEYM\_CERTIFICATE\_INVALID if

KEYM\_CERTIFICATE\_PARSED\_NOT\_VALID if the certificate has been provided e.g. with the function KeyM\_SetCertificate() and has been parsed successfully, but

KEYM\_CERTIFICATE\_NOT\_PARSED if the certificate was already provided, e.g. with

KEYM\_CERTIFICATE\_NOT\_AVAILABLE if the certificate has not yet been provided by a function call KeyM\_SetCertificate() or the function was called with the

KeyM\_SetCertificate() but the parsing process is still ongoing in the

*Available via* KeyM.h

certificate and provide the status on demand.

**[SWS\_KeyM\_00137]** ⌈ A certificate has the status

**[SWS\_KeyM\_00138]** ⌈ A certificate has the status

**[SWS\_KeyM\_00140]** ⌈ A certificate is in the status

certificate ID but with certificate length of 0.

The KeyM module provides no callouts.

<span id="page-61-0"></span>**8.4 Call-out definitions**

KeyM\_VerifyCertificate().

the verification has not yet been initiated, e.g. by a call to

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

background.

63 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

In this chapter all external interfaces required from other modules are listed.

Function is called from a pre-emptive operating system when no other task operation is needed. Can be used for calling time consuming synchronous functions such as

<span id="page-62-0"></span>**8.5 Scheduled functions**

<span id="page-62-1"></span>**8.5.1 KeyM\_MainFunction**

*Service Name* KeyM\_MainFunction

)

void

void KeyM\_MainFunction (

void KeyM\_MainBackgroundFunction (

*Description* Function is called periodically according the specified time interval.

**[SWS\_KeyM\_00074]**⌈

*Service ID [hex]* 0x19

**[SWS\_KeyM\_00075]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

<span id="page-62-3"></span>⌋()

*[hex]* 0x1a

*Available via* SchM\_KeyM.h

<span id="page-62-2"></span>**8.5.2 KeyM\_MainBackgroudFunction**

*Name* KeyM\_MainBackgroundFunction

KeyM\_KH\_Update().

void

)

*Available via* SchM\_KeyM.h

**8.6 Expected Interfaces**

*Syntax*

⌋()

64 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Verify Csm.h Verifies the given MAC by comparing if the signature is generated with

SecurityEvent IdsM.h This API is the application interface to report security events to the Ids

<span id="page-63-0"></span>**8.6.1 Mandatory Interfaces**

functionality of the module.

**[SWS\_KeyM\_00076]**⌈

*API Function Header* 

ElementGet Csm.h

<span id="page-63-1"></span>**8.6.2 Optional Interfaces**

functionality of the module.

*API Function Header* 

Csm\_KeyDerive Csm.h

Csm\_Signature-

IdsM\_Set-

*File Description*

the given data.

Det\_ReportError Det.h Service to report development errors.

M.

**[SWS\_KeyM\_00078]**⌈

Csm\_Key-

Csm\_Key-

Csm\_KeySet-

⌋()

*File Description*

This chapter defines all external interfaces which are required to fulfill the core

pointed by the key pointer.

Valid Csm.h Sets the key state of the key identified by keyId to valid.

ElementSet Csm.h Sets the given key element bytes to the key identified by keyId.

This chapter defines all external interfaces which are required to fulfill an optional

Retrieves the key element bytes from a specific key element of the key identified by the keyId and stores the key element in the memory location

Derives a new key by using the key elements in the given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element

with the id 1 of the key identified by targetCryptoKeyId.

IdsM.h This API is the application interface to report security events with

Returns a time value (Local Time Base derived from Global Time

Note: This API shall be called with locked interrupts / within an

Exclusive Area to prevent interruption (i.e., the risk that the time stamp

context data to the IdsM.

Base) in standard format.

is outdated on return of the function call).

In this chapter all interfaces are listed where the target function could be configured.

The target function is usually a call-back function. The names of these kind of

The functional behaviour of key handler functions is described in the respective

Std\_ReturnType KeyM\_KH\_Start ( KeyM\_StartType StartType, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

65 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

StartType Defines in which mode the key operation shall be executed.

RequestData Information that comes along with the request, e.g. signature

IdsM\_Set-SecurityEvent-WithContextData

StbM\_Get-

⌋()

Hint:

CurrentTime StbM.h

<span id="page-64-0"></span>**8.6.3 Configurable interfaces**

**8.6.3.1 KeyM\_KH\_Start**

*Name* KeyM\_KH\_Start

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_KeyM\_00067]**⌈

*Service* 

*Syntax*

*Parameters* 

*(in)*

interfaces is not fixed because they are configurable.

section of the calling Key Management function.

In: Max number of bytes available in ResponseData Out: Actual number of bytes in ResponseData if function returns E\_OK.

E\_OK: Start operation successfully performed. Key update

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

66 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Length Length of data in the RequestData array

RequestData Information that comes along with the request

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

active state for any key operation.

Std\_ReturnType KeyM\_KH\_Prepare ( const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseDataPtr, uint16\* ResponseDataLength

Length

*Return value* Std\_ReturnType

*Available via* KeyM\_Externals.h

**8.6.3.2 KeyM\_KH\_Prepare**

*Name* KeyM\_KH\_Prepare

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

RequestData

**[SWS\_KeyM\_00068]**⌈

*Service* 

*Syntax*

*Parameters* 

*(in)*

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

Length Length of data in the RequestData array

operations are now allowed.

with expected value.

doesn't match

E\_NOT\_OK: Start operation not accepted.

If KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStart FinalizeEnabled is set to TRUE, this function will be called immediately when KeyM\_ Start gets called. The function shall return E\_OK to switch the Key Manager into the

In: Max number of bytes available in ResponseData Out: Actual

E\_OK: Service has been accepted and will be processed internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

number of bytes in ResponseData.

If the configuration parameters KeyMCryptoKeyPrepareFunctionEnabled and Key MCryptoKeyHandlerPrepareEnabled are both set to TRUE, then this function will be called immediately when KeyM\_Prepare gets called. The function takes over the task to prepare a key management operation. The response data will be passed on as is

with expected value.

doesn't match

67 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Ptr Points to an array that defines the name of the key to be updated

KeyM\_KH\_UpdateOperationType\* UpdateOperation

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

ResponseData

*(out)* ResponseDataPtr Data returned by the function.

to the caller of Key\_Prepare.

Std\_ReturnType KeyM\_KH\_Update ( const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResultDataPtr,

uint16\* ResultDataLengthPtr, KeyM\_CryptoKeyIdType\* KeymId,

Length

*Return value* Std\_ReturnType

*Available via* KeyM\_Externals.h

**8.6.3.3 KeyM\_KH\_Update**

*Name* KeyM\_KH\_Update

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

KeyName

**[SWS\_KeyM\_00069]**⌈

*Service* 

*Syntax*

*Parameters* 

*(in)*

Specifies the number of bytes in KeyNamePtr. The value 0 indicates

In: Max number of bytes available in ResultDataPtr Out: Actual

number of bytes in ResultData or 0 if no data available. Unspecified or

Provides a reference to the crypto key as an index to the crypto key table. In: Providing the key ID if a name was provided and a key was found. Returns 0xFFFFFFFFul if no key was found. Out: Key ID of the key where the operation shall be performed to if updateOperation

Provides information to the caller what operation has been performed

E\_BUSY: Service could not be accepted because another operation is

KEYM\_E\_PARAMETER\_MISMATCH: A parameter does not have

KEYM\_E\_KEY\_CERT\_WRITE\_FAIL: Key could not be written. KEYM\_E\_KEY\_CERT\_UPDATE\_FAIL: General failure on updating a

If the configuration item KeyMCryptoKeyHandlerUpdateEnabled is set to TRUE, the KeyM\_Update function will not perform any operation but will delegate the operation to the key handler. On return, the function provides the status of the key operation.

that no KeyNamePtr is provided within this function.

untouched if return value indicates a failure.

Data Information that comes along with the request

DataLength Length of data in the RequestData array

indicates a key operation.

and how to interpret the ResultData.

E\_OK: Data returned by this function.

already ongoing. Try next time.

expected value. Service discarded.

E\_NOT\_OK: General error, no data provided.

Ptr Data returned by the function.

key.

68 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00097]** ⌈ If a key handler is used for key update operation

provide a pointer to an internal buffer to the key handler when calling

(*KeyMCryptoKeyHandlerUpdateEnabled* is set to TRUE), the Key Manager shall

KeyM\_KH\_Update(). This buffer can be used by the key handler to store the key data results during the operation. As a consequence, the KeyM\_Update() function shall not touch this buffer after calling KeyM\_KH\_Update() until the key handler

KeyName Length

Request

Request

ResultData LengthPtr

KeymId

ResultData

Update Operation

*Return value* Std\_Return-

Type

*Available via* KeyM\_Externals.h

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*(out)*

69 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

RequestData Information that comes along with the request

returns. The length of the buffer shall be at least as large as the largest value of all

**[SWS\_KeyM\_00096]** ⌈ If the key handler returns E\_OK and provides the operation type KEYM\_KH\_UPDATE\_KEY\_UPDATE\_REPEAT and ResultDataLengthPtr indicates a value greater than 0 then the key manager shall perform the key update operation according to the configuration (store or derive the key in CSM) and use the data

Info: The repeated call to the key handler update operation allows the key handler to

**[SWS\_KeyM\_00093]** ⌈ If the key handler returns and provides the operation type KEYM\_KH\_UPDATE\_FINISH, the key update operation shall finish and use the return value from the key handler. The data buffer from KeyM\_KH\_Update::ResultDataPtr shall be copied to the buffer provided with KeyM\_Update::ResultDataPtr and the KeyM\_CryptoKeyUpdateCallbackNotification() function shall be called by

This allows the key handler update operation to provide results back to the key

Std\_ReturnType KeyM\_KH\_Finalize ( const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

*KeyMCryptoKey/KeyMCryptoKeyMaxLength* defined in the KeyMCryptoKey

If the update operation was successful, the key handler shall be called again.

container.

stored in ResultDataPtr.

update several keys at a time.

the KeyM\_Update() function.

**8.6.3.4 KeyM\_KH\_Finalize**

*Name* KeyM\_KH\_Finalize

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_KeyM\_00070]**⌈

⌋()

⌋()

⌋ ()

Info:

server.

*Service* 

*Syntax*

In: Max number of bytes available in ResponseData Out: Actual

E\_OK: Operation has been accepted and will be processed internally. Results will be provided through a callback

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY: Validation cannot be performed yet. KeyM is

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

70 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyNamePtr Pointer to an array that defines the name of the key to be updated

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

Length

*Return value* Std\_ReturnType

*Available via* KeyM\_Externals.h

**8.6.3.5 KeyM\_KH\_Verify**

*Name* KeyM\_KH\_Verify

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_KeyM\_00071]**⌈

*Service* 

*Syntax*

Length Length of data in the RequestData array

number of bytes in ResponseData.

currently busy with other jobs.

If KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStart FinalizeEnabled is set to TRUE, this function will be called immediately when KeyM\_ Finalize gets called KeyM\_Finalize() will not perform any operation but will call this

with expected value.

doesn't match

key handler function to delegate the operation.

Std\_ReturnType KeyM\_KH\_Verify ( const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

*(in)*

Specifies the number of bytes in keyName. The value 0 indicates

In: Max number of bytes available in ResponseData Out: Actual

KEYM\_E\_PENDING: Operation runs in asynchronous mode, has been accepted and will be processed internally. Results will be

E\_OK: Operation was successfully performed. Result information

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_BUSY: Validation cannot be performed yet. KeyM is currently busy with other jobs (for asynchronous mode).

KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_INVALID: Key operation cannot be

performed because the key name is invalid.

If KeyMCryptoKeyHandlerVerifyEnabled is set to TRUE, the KeyM\_Verify function will not perform any operation but will delegate its operation to this service callback. The intention is to perform a verification of input data using the CSM job referenced

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size doesn't

KEYM\_E\_KEY\_CERT\_EMPTY: The key for this slot has not been

that no keyName is provided within this function.

RequestData Information that comes along with the request

number of bytes in ResponseData.

Length Length of data in the RequestData array

provided through callback

are available.

match

set.

with KeyMCryptoKeyCsmVerifyJobRef.

const uint8\* CertName, uint16 CertNameLength,

with expected value.

71 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Std\_ReturnType KeyM\_KH\_ServiceCertificate ( KeyM\_ServiceCertificateType Service,

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*Syntax*

KeyName Length

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

Length

*Return value* Std\_Return-

Type

*Available via* KeyM\_Externals.h

**[SWS\_KeyM\_00072]**⌈

**8.6.3.6 KeyM\_KH\_ServiceCertificate**

*Service Name* KeyM\_KH\_ServiceCertificate

*(in)*

72 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData,

uint16\* ResponseDataLength

perform.

updated

Service Provides the type of service the certificate submodule has to

CertName Points to an array that defines the name of the key to be

CertNameLength Specifies the number of bytes in keyName. The value 0

number of bytes in ResponseData.

RequestData Information that comes along with the request

Length Length of data in the RequestData array

with expected value.

doesn't match

indicates that no keyName is provided within this function.

In: Max number of bytes available in ResponseData Out: Actual

E\_OK: Service data operation successfully accepted.

If KeyMCryptoKeyHandlerServiceCertificateEnabled is set to TRUE, this function will be called by KeyM\_ServiceCertificate() to delegate the operation to this user

E\_NOT\_OK: Operation not accepted due to an internal error. KEYM\_E\_PARAMETER\_MISMATCH: Parameter do not match

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH: Parameter size

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

RequestData

ResponseData

*(out)* ResponseData Data returned by the function.

specific service function.

**8.6.3.7 KeyM\_CryptoKeyUpdateCallbackNotification**

Length

*Return value* Std\_ReturnType

*Available via* KeyM\_Externals.h

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Description*

⌋()

*(in)*

73 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00077]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* KeyM\_Externals.h

*KeyMCryptoKeyManagerEnabled* is set to TRUE.

**8.6.3.8 KeyM\_CryptoKeyFinalizeCallbackNotification**

*Syntax*

*Service Name* KeyM\_CryptoKeyUpdateCallbackNotification

KeyM\_ResultType Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

any.

ResultDataPtr Pointer to the data of the result.

*Description* Notifies the application that a crypto key update operation has been finished. This

**[SWS\_KeyM\_00150]** ⌈ This callback function indicates the end of a key update operation. It is called after a successful call to KeyM\_Update() that has returned E\_OK and the requested key update operation was finished. It is only needed if

function is used by the key manager.

void KeyM\_CryptoKeyUpdateCallbackNotification (

Result Contains information about the result of the operation.

ResultDataLength Contains the length of the resulting data of this operation if

74 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00080]** ⌈ If *KeyMCryptoKeyStartFinalizeFunctionEnabled* is set to

KeyM\_CryptoKeyFinalizeCallbackNotification() indicates that the finalize operation has been concluded. The result value provides the status of the finalization operation, if all keys have been validated successfully or not. The ResultData can provide additional information about the finalization operation used to provide this

**[SWS\_KeyM\_00079]**⌈

)

ResultData

Enabled is set to TRUE.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋ ( )

*(inout)* None

*(out)* None

*Return value* None

*Available via* KeyM\_Externals.h

TRUE the callback function

back to the key server.

*(in)*

*Service Name* KeyM\_CryptoKeyFinalizeCallbackNotification

KeyM\_ResultType Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

void KeyM\_CryptoKeyFinalizeCallbackNotification (

Result Contains information about the result of the operation.

Length ontains the length of the resulting data of this operation.

ResultDataPtr Pointer to the data of the result (the data buffer that has been provided with the service function).

Notifies the application that a crypto key finalize operation has been finished. The callback function is only called and needed if KeyMCryptoKeyStartFinalizeFunction

75 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

**[SWS\_KeyM\_00151]** ⌈ If *KeyMCryptoKeyVerifyFunctionEnabled* is set to TRUE and

*KeyMCryptoKeyVerifyAsyncMode* is set to TRUE then the Key Manager will perform

KeyM\_CryptoKeyVerifyCallbackNotification() will be called by the Key

KeyM\_Verify() has been called successfully and returned E\_OK and if

Manager after the verification for the given key and will provide the result.

the verification operation in asynchronous mode. The function

*Description* Notifies the application that a crypto key verify operation has been finished. This

function is used by the key manager.

**8.6.3.9 KeyM\_CryptoKeyVerifyCallbackNotification**

*Service Name* KeyM\_CryptoKeyVerifyCallbackNotification

uint32 KeyId,

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* KeyM\_Externals.h

KeyM\_ResultType Result,

uint16 ResultDataLength, const uint8\* ResultDataPtr

any.

ResultDataPtr Pointer to the data of the result.

void KeyM\_CryptoKeyVerifyCallbackNotification (

Result Contains information about the result of the operation.

KeyId The key identifier where this verification was started for.

ResultDataLength Contains the length of the resulting data of this operation if

**[SWS\_KeyM\_00081]**⌈

*Syntax*

76 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

configurable by KeyMServiceCertificateCallbackNotificationFunc.

⌋()

**[SWS\_KeyM\_00147]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* KeyM\_Externals.h

*(in)*

*Service* 

*Syntax*

**8.6.3.10 KeyM\_ServiceCertificateCallbackNotification**

KeyM\_CertificateIdType CertId,

any.

ResultDataPtr Pointer to the data of the result.

KeyM\_ResultType Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

void KeyM\_ServiceCertificateCallbackNotification (

CertId The certificate identifier where this service was started for.

ResultDataLength Contains the length of the resulting data of this operation if

Notifies the application that the certificate service operation has been finished. This function is used by the certificate submodule. This callback is only provided if Key MServiceCertificateFunctionEnabled is set to TRUE. The function name is

Result Contains information about the result of the operation.

*Name* KeyM\_ServiceCertificateCallbackNotification

77 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*KeyMCertificateVerifyCallbackNotificationFunc* is configured with a valid function

**[SWS\_KeyM\_00153]** ⌈ If a certificate verification request was successfully submitted

by KeyM\_VerifyCertificate(), KeyM\_VerifyCertificates() or

KeyM\_VerifyCertificateChain() by returning E\_OK and

*Description* Notifies the application that a certificate verification has been finished. The function name is configurable by KeyMCertificateVerifyCallbackNotificationFunc.

**[SWS\_KeyM\_00152]** ⌈ If *KeyMServiceCertificateFunctionEnabled* is set to TRUE and KeyM\_ServiceCertificate() was called successfully by returning E\_OK and *KeyMServiceCertificateCallbackNotificationFunc* is configured with a valid function name, this function will get called for the corresponding certificate to indicate the

Std\_ReturnType KeyM\_CertificateVerifyCallbackNotification (

CertId The certificate identifier that has been verified.

Result Contains information about the result of the operation.

result of the requested operation.

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_KeyM\_00073]**⌈

**8.6.3.11 KeyM\_CertificateVerifyCallbackNotification**

KeyM\_CertificateIdType CertId, KeyM\_CertificateStatusType Result

*Service Name* KeyM\_CertificateVerifyCallbackNotification

⌋()

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType E\_OK

*Available via* KeyM\_Externals.h

*(in)*

⌋()

78 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This type specifies in which mode the key operation will start. The OEM production mode provides higher privileges compared to workshop mode.

name, this function will get called for the corresponding certificate to indicate the

This chapter is an add-on to the specification of the KeyM module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally describes the

corresponding AUTOSAR services for SWC generated by the RTE. The interfaces described here will be visible on the VFB and are used to generate the RTE between

This chapter defines blueprints of the AUTOSAR Interfaces of the Key Manager

According to TPS\_GST\_00081 these blueprints are placed in ARPackage

PRODUCTIONMODE 0x01 Key operation starts in OEM

WORKSHOPMODE 0x02 Key operation starts in workshop

0x9F

production mode

The range from 0x80-0x9F is reserved

for user specific extensions

mode

result of the verification operation.

<span id="page-77-1"></span>application and the KEYM module.

**8.7.1 Scope of this Chapter**

Service (KeyM).

<span id="page-77-2"></span>/AUTOSAR/KeyM.

**8.7.2 Data Types**

**8.7.2.1 KeyM\_StartType**

*Name* KeyM\_StartType

KEYM\_START\_OEM\_

reserved 0x80-

KEYM\_START\_

*Kind* Enumeration

**[SWS\_KeyM\_00038]**⌈

*Range*

*Variation* --

<span id="page-77-0"></span>**8.7 Service Interfaces**

⌋()

79 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Available* 

⌋()

⌋()

⌋()

*via* Rte\_KeyM\_Type.h

**8.7.2.2 KeyM\_CertElementIdType**

*Kind* Type

*Derived from* uint16

*Variation* --

**8.7.2.3 KeyM\_CertificateIdType**

*Kind* Type

*Derived from* uint16

*Variation* --

**8.7.2.4 KeyM\_ServiceCertificateType**

**[SWS\_KeyM\_00039]**⌈

**[SWS\_KeyM\_00301]**⌈

*Name* KeyM\_CertElementIdType

*Description* Certificate Element handle.

*Name* KeyM\_CertificateIdType

*Description* Certificate handle.

*Available via* Rte\_KeyM\_Type.h

*Available via* Rte\_KeyM\_Type.h

**[SWS\_KeyM\_00300]**⌈

80 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Name* KeyM\_ServiceCertificateType

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_

with this function.

**8.7.2.5 KeyM\_KeyCertNameDataType**

*Name* KeyM\_KeyCertNameDataType

*via* Rte\_KeyM\_Type.h

SET\_INTERMEDIATE 0x05

reserved 0x80-

UPDATE\_SIGNED\_CSR 0x02

REQUEST\_CSR 0x01 Key server requests to generate a certificate

CA.

SET\_ROOT 0x03 Key server wants to add a new root certificate.

UPDATE\_ROOT 0x04 Key server wants to update an existing root certificate.

UPDATE\_INTERMEDIATE 0x06 Key server wants to update an existing CA certificate.

UPDATE\_CRL 0x07 Provide or update a certificate revocation list.

specific extensions

0x9F

*Description* This type specifies the requested service operation and what information is provided

from the key client.

Key server returns a previously received certificate and has been now signed by the

Key server wants to add a new CA certificate. pre-requisite: Root certificate shall have been stored beforefor a successful verification.

The range from 0x80-0x9F is reserved for user

*Kind* Enumeration

*Range*

*Variation* --

**[SWS\_KeyM\_91000]**⌈

*Available* 

⌋()

81 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Kind* Array *Element type* uint8

*Size* {ecuc(KeyM/KeyMGeneral/KeyMKeyCertNameMaxLength)} Elements

baseTypeEncoding = UTF-8

KEYM\_CERTIFICATE\_PARSED\_NOT\_

KEYM\_E\_CERTIFICATE\_VALIDITY\_

KEYM\_E\_CERTIFICATE\_INVALID\_

KEYM\_CERTIFICATE\_NOT\_

KEYM\_E\_CERTIFICATE\_

Array long enough to store the key or certificate name.

KEYM\_CERTIFICATE\_VALID 0x00 Certificate successfully parsed and

KEYM\_CERTIFICATE\_NOT\_PARSED 0x02 Certificate has not been parsed so

VALIDATED 0x03 Certificate parsed but not yet

PERIOD\_FAIL 0x05 Certificate verification failed -

SIGNATURE\_FAIL 0x06 Certificate verification failed -

CHAIN\_OF\_TRUST 0x07 Certificate verification failed -

AVAILABLE 0x04 Certificate not set

KEYM\_CERTIFICATE\_INVALID 0x01 The certificate is invalid

verified.

far.

validated

(unspedified failure)

Invalid Time Period

Invalid Signature

Invalid Chain of Trust

*Description*

⌋()

*Range*

*Variation* --

**[SWS\_KeyM\_91003]**⌈

*Kind* Enumeration

*Available via* Rte\_KeyM\_Type.h

**8.7.2.6 KeyM\_CertificateStatusType**

*Name* KeyM\_CertificateStatusType

Invalid Type

Invalid Format

Invalid Content

Invalid Scope

82 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KEYM\_E\_CERTIFICATE\_INVALID\_

KEYM\_E\_CERTIFICATE\_INVALID\_

KEYM\_E\_CERTIFICATE\_INVALID\_

*Description* Enumeration of the result type of verification operations.

**8.7.2.7 KeyM\_CertificateElementType\_{ KeyMCertificate }\_{** 

*Name* KeyM\_CertificateElementType\_{KeyMCertificate}\_{KeyMCertificateElement}

*Size* {ecuc(KeyM/KeyMCertificateElement/KeyMCertificateElementMaxLength} Elements

*Variation* KeyMCertificate ={ecuc(KeyM/KeyMCertificate.SHORT-NAME)}KeyMCertificate

Element ={ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

*Kind* Array *Element type* uint8

*Variation* --

**[SWS\_KeyM\_91004]**⌈

*via* Rte\_KeyM\_Type.h

**KeyMCertificateElement }**

*Description* Array long enough to store data

*via* Rte\_KeyM\_Type.h

**[SWS\_KeyM\_91012]**⌈

**8.7.2.8 KeyM\_CryptoKeyDataType**

*Available* 

*Available* 

⌋()

⌋()

TYPE 0x08 Certificate verification failed -

FORMAT 0x09 Certificate verification failed -

CONTENT 0x0A Certificate verification failed -

KEYM\_E\_CERTIFICATE\_REVOKED 0x0B Certificate verification failed -

83 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* Specifies the result type of an asynchronous key management function.

KEYM\_RT\_OK 0x00 Key management operation successful.

KEYM\_RT\_NOT\_OK 0x01 General error occured during key management operation.

INVALID 0x02 Key or certificate is invalid and cannot be used for the operation.

WRITE\_FAIL 0x03 Key or certificate could not be written to designated

other error codes)

General failure while updating a key or certificate (error code could not be precised by one of the

0x05 Certificate verification failed - Invalid Chain of Trust

storage.

*Name* KeyM\_CryptoKeyDataType

*Description* Byte-pointer to the input or output data

*Kind* Pointer

*Type* uint8\*

*Variation* --

**8.7.2.9 KeyM\_ResultType** 

*Name* KeyM\_ResultType

*Kind* Enumeration

**[SWS\_KeyM\_91008]**⌈

⌋()

*Range*

*Variation* --

*Available via* Rte\_KeyM\_Type.h

KEYM\_RT\_KEY\_CERT\_

KEYM\_RT\_KEY\_CERT\_

KEYM\_RT\_KEY\_CERT\_ UPDATE\_FAIL 0x04

KEYM\_RT\_CERT\_ INVALID\_CHAIN\_OF\_

TRUST

84 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Comment* Pointer references the data for a certificate on a local data area of the

*Description* This structure is used to exchange certificate data through interface functions.

*Available* 

*Elements*

*Variation* --

*via* KeyM.h

<span id="page-83-0"></span>**8.7.3 Client-Server-Interfaces**

*Name* KeyMCertificate\_{KeyMCertificate}

**8.7.3.1 KeyM\_Certificate**

**[SWS\_KeyM\_00082]**⌈

*Available* 

⌋()

⌋()

*via* Rte\_KeyM\_Type.h

**8.7.2.10 KeyM\_CertDataType**

*Name* KeyM\_CertDataType

certDataLength

certData

*Type* uint32

*Type* VoidPtr

caller.

*Comment* Length of the certificate data.

**[SWS\_KeyM\_00041]**⌈

*Kind* Structure

85 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

*Comment* Service of Certificate sub module

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

0 E\_OK --

1 E\_NOT\_OK --

2 KEYM\_E\_BUSY --

4 KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH --

5 KEYM\_E\_PARAMETER\_MISMATCH --

7 KEYM\_E\_KEY\_CERT\_WRITE\_FAIL --

9 KEYM\_E\_KEY\_CERT\_READ\_FAIL --

10 KEYM\_E\_KEY\_CERT\_EMPTY --

11 KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST --

*IsService* true

*Possible Errors*

*Operation* GetCertificate

Certificate

*Direction* OUT

E\_NOT\_OK

*Comment* Certificate

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Comment* Read certificate data from the certificate sub module

*Type* KeyM\_CertDataType

86 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH KEYM\_E\_KEY\_CERT\_READ\_FAIL KEYM\_E\_KEY\_CERT\_EMPTY

*Comment* Provides the status of a certificate.

Status

*Direction* OUT

*Variation* --

*Comment* Provides certificate data to be processed by the certificate sub module

E\_NOT\_OK

*Type* KeyM\_CertDataType

*Comment* Certificate data

*Type* KeyM\_CertificateStatusType

*Comment* Provides the status type.

*Operation* GetStatus

*Variation* --

*Possible Errors* E\_OK

*Operation* SetCertificate

Certificate

*Direction* IN

E\_NOT\_OK

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Parameters*

87 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH KEYM\_E\_KEY\_CERT\_WRITE\_FAIL

*Comment* Verify certificate data from the certificate sub module

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH KEYM\_E\_KEY\_CERT\_EMPTY

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST

*Comment* This service interface provides callbacks for certificate management operation.

*Operation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Comment* Notifies the application that a certificate verification has been finished.

*Type* KeyM\_CertificateStatusType

*Possible Errors* -- -- --

*Operation* VerifyCertificate

**8.7.3.2 KeyMCertificateNotification**

*Name* KeyMCertificateNotification

Result

E\_OK E\_NOT\_OK KEYM\_E\_BUSY

*Variation* --

*Possible Errors*

**[SWS\_KeyM\_00159]**⌈

*IsService* true

*Variation* --

*Parameters*

⌋()

88 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Type* KeyM\_CryptoKeyDataType

*Direction* IN

*Variation* --

*Operation* ServiceCertificateCallbackNotification

TRUE.

Result

function is used by the certificate submodule.

*Type* KeyM\_ResultType

*Direction* IN

*Variation* --

ResponseDataLength

*Direction* IN

*Comment* --

*Variation* --

ResponseData

*Type* uint16

*Possible Errors* --

*Comment*

*Variation* --

*Parameters*

*Comment* Contains information about the result of the operation.

Notifies the application that the certificate service operation has been finished. This

This callback is only provided if KeyMServiceCertificateFunctionEnabled is set to

*Comment* Contains information about the result of the operation.

89 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

element is assigned to the respective OID.

*Direction* IN

*Variation* --

*Possible* 

⌋()

*Errors* --

**[SWS\_KeyM\_00083]**⌈

*IsService* true

*Possible Errors*

*Comment*

**8.7.3.3 KeyMCertificateElement**

*Operation* CertificateElementGet

*Comment* Data returned by this operation

*Name* KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}

*Comment* Service of the certificate sub module to access certificate elements.

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)} KeyMCertificate

Element ={ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

0 E\_OK --

1 E\_NOT\_OK --

4 KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH --

5 KEYM\_E\_PARAMETER\_MISMATCH --

6 KEYM\_E\_CERT\_INVALID --

10 KEYM\_E\_KEY\_CERT\_EMPTY --

Provides the content of a specific certificate element. The certificate configuration defines how the certificate submodule can find the element, e.g. by providing the object identifier (OID). This function is used to retrieve this information if only one

90 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

This operation provides the data of a certificate element. The function is used when an element may contain more than one element. The index allows to access the n(th)

value of an element. This can be considered like an "array" access. Index=0

*Variation* --

CertificateElementData

*Direction* OUT

CertificateDataLength

*Type* uint32

*Direction* OUT

*Comment* --

*Variation* --

*Operation* CertificateElementGetByIndex

Index

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

KEYM\_E\_CERT\_INVALID KEYM\_E\_KEY\_CERT\_EMPTY

accesses the first element.

*Type* uint16

E\_OK E\_NOT\_OK

*Comment* --

*Variation*

Element}

Element.SHORT-NAME)}

*Type* KeyM\_CertificateElementType\_{KeyMCertificate}\_{KeyMCertificate-

KeyMCertificate ={ecuc(KeyM/KeyMCertificate.SHORT-NAME)}, Key MCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificate

*Parameters*

*Possible Errors*

*Comment*

*Variation* --

*Parameters*

91 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

This operation provides the amount of data elements available for the certificate element. This function is useful to retrieve the total amount of data elements available in one certificate element and is used in combination with the operation Certificate ElementGetByIndex. If only one data element is available, the function returns "1".

*Direction* IN

*Variation* --

CertificateElementData

*Direction* OUT

CertificateDataLength

*Type* uint32

*Direction* OUT

*Comment* --

*Variation* --

*Operation* CertificateElementGetCount

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

KEYM\_E\_CERT\_INVALID KEYM\_E\_KEY\_CERT\_EMPTY

E\_OK E\_NOT\_OK

*Possible Errors*

*Comment*

*Variation* --

*Comment* --

*Variation*

Element}

Element.SHORT-NAME)}

*Comment* This is the index to dedicated element in the list

*Type* KeyM\_CertificateElementType\_{KeyMCertificate}\_{KeyMCertificate-

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}, Key MCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificate

92 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

0 E\_OK --

1 E\_NOT\_OK --

2 KEYM\_E\_BUSY --

3 KEYM\_E\_PENDING --

4 KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH --

5 KEYM\_E\_PARAMETER\_MISMATCH --

6 KEYM\_E\_CERT\_INVALID --

*Parameters*

*Possible Errors*

⌋()

count

E\_OK E\_NOT\_OK

**8.7.3.4 KeyMCryptoKey**

*IsService* true

*Variation* --

*Possible Errors*

*Name* KeyMCryptoKey

**[SWS\_KeyM\_00084]**⌈

*Type* uint16

*Direction* OUT

*Variation* --

KEYM\_E\_CERT\_INVALID KEYM\_E\_KEY\_CERT\_EMPTY

*Comment* Service of CryptoKey sub module

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

*Comment* Number of items available for an element

10 KEYM\_E\_KEY\_CERT\_EMPTY --

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyHandlerStartFinalizeEnabled)} == true

*Comment* Information that comes along with the request, e.g. signature

*Type* KeyM\_CryptoKeyDataType

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

*Operation* Finalize

RequestData

*Direction* IN

*Variation* --

RequestDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

ResponseData

*Direction* OUT

*Variation* --

ResponseDataLength

*Type* uint16

*Comment* --

*Parameters*

93 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

94 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Type* KeyM\_CryptoKeyDataType

*Direction* OUT

*Comment* --

*Variation* --

RequestData

*Direction* IN

*Variation* --

RequestDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

ResponseData

*Direction* OUT

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

*Type* KeyM\_CryptoKeyDataType

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyPrepareFunctionEnabled)} == true

*Comment* Information that comes along with the request, e.g. signature

E\_OK E\_NOT\_OK

*Possible Errors*

*Operation* Prepare

*Comment* --

*Parameters*

95 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Comment* Data returned by this operation

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyHandlerStartFinalizeEnabled)} == true

*Comment* Defines in which mode the key operation shall be executed

*Comment* Information that comes along with the request, e.g. signature

*Comment* This function intents to start a key update operation.

*Type* KeyM\_StartType

*Type* KeyM\_CryptoKeyDataType

*Variation* --

ResponseDataLength

*Type* uint16

*Direction* OUT

*Comment* --

*Variation* --

E\_OK E\_NOT\_OK

StartType

*Direction* IN

*Variation* --

RequestData

*Direction* IN

*Possible Errors*

*Parameters*

*Operation* Start

96 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Variation* --

RequestDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

ResponseData

*Direction* OUT

*Variation* --

ResponseDataLength

*Type* uint16

*Direction* OUT

*Comment* --

*Variation* --

E\_OK E\_NOT\_OK

*Possible Errors*

*Operation* Update

*Comment* --

*Variation* --

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

97 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Parameters*

KeyName

*Direction* IN

*Variation* --

KeyNameLength

*Direction* IN

*Comment* --

*Variation* --

RequestData

*Direction* IN

*Variation* --

RequestDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

ResponseData

*Type* KeyM\_CryptoKeyDataType

*Comment* Information that comes along with the request, e.g. signature

*Type* uint16

*Type* KeyM\_KeyCertNameDataType

*Comment* Provides the name of the key that shall be verified

98 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Comment* Provides the name of the key that shall be verified

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

*Comment* The intention is to perform a verification of input data using an assigned crypto job

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyVerifyFunctionEnabled)} == true

*Type* KeyM\_KeyCertNameDataType

*Direction* OUT

*Variation* --

ResponseDataLength

*Type* uint16

*Direction* OUT

*Comment* --

*Variation* --

E\_OK E\_NOT\_OK

with its key.

KeyName

*Direction* IN

*Variation* --

KeyNameLength

*Possible Errors*

*Parameters*

*Operation* Verify

99 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Variation* --

RequestDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

ResponseData

*Direction* OUT

*Variation* --

ResponseDataLength

*Type* uint16

*Type* KeyM\_CryptoKeyDataType

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

*Comment* Information that comes along with the request, e.g. signature

RequestData

100 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyStartFinalizeFunctionEnabled)} == true

Notifies the application that a crypto key finalize operation has been finished.

The callback function is only called and needed if KeyMCryptoKeyStartFinalize

*Direction* OUT

*Comment* --

*Variation* --

KEYM\_E\_KEY\_CERT\_SIZE\_MISMATCH KEYM\_E\_PARAMETER\_MISMATCH

KEYM\_E\_CERT\_INVALID KEYM\_E\_KEY\_CERT\_EMPTY

*Name* KeyMCryptoKeyNotification

*Possible Errors* -- -- --

*Comment* Service of <module>

*Operation* CryptoKeyFinalizeCallbackNotification

*Direction* IN

FunctionEnabled is set to TRUE.

*Type* KeyM\_ResultType

E\_OK E\_NOT\_OK KEYM\_E\_BUSY KEYM\_E\_PENDING

**8.7.3.5 KeyMCryptoKeyNotification**

*IsService* true

*Variation* --

Result

**[SWS\_KeyM\_91005]**⌈

*Comment*

*Parameters*

*Possible Errors*

⌋()

*Comment* Contains information about the result of the operation.

*Variation* --

ResponseDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Variation* --

*Operation* CryptoKeyUpdateCallbackNotification

*Direction* IN

Result

function is used by the key manager.

*Type* KeyM\_ResultType

*Possible* 

*Errors* --

*Variation* --

*Parameters*

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

ResponseData

101 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Comment* Contains information about the result of the operation.

*Comment* Notifies the application that a crypto key update operation has been finished. This

102 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Comment* Contains information about the result of the operation.

*Comment* Notifies the application that a crypto key verify operation has been finished. This

*Variation* --

ResponseDataLength

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Variation* --

*Operation* CryptoKeyVerifyCallbackNotification

*Direction* IN

*Variation* --

Result

function is used by the key manager.

*Type* KeyM\_ResultType

*Possible* 

*Errors* --

*Variation* --

*Parameters*

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

ResponseData

*Type* uint16

103 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyId

*Type* uint32

*Comment* The key identifier where this verification was started for.

*Direction* IN

*Variation* --

ResultDataLength

*Type* uint16

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Variation* --

**8.7.4.1 KeyM\_Certificate\_{KeyMCertificate}**

*Possible* 

<span id="page-102-0"></span>**8.7.4 Ports**

**[SWS\_KeyM\_00160]**⌈

⌋()

*Errors* --

*Type* KeyM\_CryptoKeyDataType

*Comment* Data returned by this operation

ResultData

104 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Kind* ProvidedPort *Interface* KeyMCertificateElement\_{KeyMCertificate}\_{-

*Name* KeyMCertificate\_{KeyMCertificate}

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

*Description* Port to execute certificate related functions.

**8.7.4.2 KeyM\_CertificateNotification\_{KeyMCertificate}**

*Name* KeyMCertificateNotification\_{KeyMCertificate}

*Kind* RequiredPort *Interface* KeyMCertificateNotification

*Description* Port to execute certificate notification related functions.

*Variation* KeyMCertificateVerifyCallbackNotificationFunc == NULL

**8.7.4.3 KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}**

*Name* KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}

*Type* KeyM\_CertificateIdType

*Port Defined Argument Value(s)*

**[SWS\_KeyM\_00161]**⌈

*Port Defined Argument Value(s)*

**[SWS\_KeyM\_00162]**⌈

*Description* Port to execute certificate related functions.

*Kind* ProvidedPort *Interface* KeyMCertificate\_{KeyMCertificate}

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

*Type* KeyM\_CertificateIdType

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

KeyMCertificateElement}

105 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Port Defined Argument Value(s)*

*Variation*

**8.7.4.4 KeyMCryptoKey**

*Variation* --

**[SWS\_KeyM\_00164]**⌈

*Variation* --

*Name* KeyMCryptoKey

**8.7.4.5 KeyMCryptoKeyNotification**

*Name* KeyMCryptoKeyNotification

**[SWS\_KeyM\_00163]**⌈

*Type* KeyM\_CertificateIdType

*Type* KeyM\_CertElementIdType

*Kind* ProvidedPort *Interface* KeyMCryptoKey

*Kind* RequiredPort *Interface* KeyMCryptoKeyNotification

*Description* Port to execute crypto key notification related functions.

Element.SHORT-NAME)}

*Description* Port to execute crypto key related functions.

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

⌋(SRS\_CryptoStack\_00090, SRS\_CryptoStack\_00091)

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

MCertificateElementId)}

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateElement/Key

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)} Key MCertificateElement = {ecuc(KeyM/KeyMCertificate/KeyMCertificate

106 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Configuration item *KeyMCryptoKeyStartFinalizeFunctionEnabled* assumed to be

**Store single key sequence (KeyMCryptoKeyGenerationType==KEYM\_STORED\_KEY)**

Application KeyHandler «module»

KeyM\_KH\_Prepare()

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

FALSE, KeyM\_Prepare() is activated and delegated to the key handler.

KeyM\_Update() operation completely covered by KeyM.

«module» KeyM

<span id="page-105-0"></span>**9 Sequence diagrams**

KeyM\_Prepare(Std\_ReturnType, const uint8\*,

KeyM\_Update("SHE", ...)

uint16, uint8\*\*, uint16\*\*)

<span id="page-105-1"></span>**9.1 Store single key** 

AUTOSAR CP R20-11

107 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyM needs to derive the correct function name from

Csm\_XXXVerify(KeyMCryptpKeyCsmVerifyJobRef)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

KeyMCryptoCsmVerifyJobType

<span id="page-106-0"></span>**9.2 Store multiple keys** 

the configuration of the keys.

KeyM\_Start(Std\_ReturnType, KeyM\_StartType, const uint8\*, uint16,

KeyM\_Prepare(Std\_ReturnType, const uint8\*,

KeyM\_Verify(Std\_ReturnType, const uint8\*, uint16, const uint8\*, uint16, uint8\*\*, uint16\*\*): int

KeyM\_Finalize(Std\_ReturnType, const uint8\*, uint16, uint8\*\*, uint16\*)

KeyM\_Update("3",...)

KeyM\_Update("2",...)

KeyM\_Update("1", ...)

uint8\*\*, uint16\*\*): int

uint16, uint8\*\*, uint16\*\*)

During finalization the KeyM sets all keys to valid.

«module» KeyM

state = active

Example with StartFinalize enabled and managed by KeyM (no delegation via

KeyM\_KH\_Start() to key handler). The KeyM\_Prepare() operation is delegated to the key handler. Multiple keys are set or updated using multiple KeyM\_Update() calls. The keys are updated using the Csm\_KeyElementSet() function according to

**Store multiple keys sequence (KeyMCryptoKeyGenerationType==KEYM\_STORED\_KEY)**

KeyM\_KH\_Prepare()

Application KeyHandler «module»

AUTOSAR CP R20-11

108 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Example using Csm\_KeyDerive sequence instead of Csm\_KeyElementSet()

Application KeyHandler «module»

KeyM\_KH\_Prepare()

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyDerive(Std\_ReturnType, uint32, uint32)

**(KeyMCryptoKeyGenerationType==KEYM\_DERIVED\_KEY)**.

KeyM\_Prepare(Std\_ReturnType, const uint8\*, uint16, uint8\*\*, uint16\*\*)

KeyM\_Update("Hugo", ...)

«module» KeyM

<span id="page-107-0"></span>**9.3 Derive key**

AUTOSAR CP R20-11

«module» NvM

«module» StbM

109 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Application «module»

Parsing all sub elements

Verifying

Parsing

KeyMCertificateElementverification() executed successfully

of the certificate in the lower hierarchy.

E\_OK

uint32, const uint8\*, uint32, Crypto\_VerifyResultType\*\*)

StbM\_TimeStampType\*\*, StbM\_UserDataType\*\*)

time stamp check

subject check

The subject field of the certificate in the upper hierarchy matches the issuer field

The current time provided by the time server (i.e. the time provided by STBM)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_SignatureVerify(Std\_ReturnType, uint32, Crypto\_OperationModeType, const uint8\*,

matches the "not before" and "not after" time period.

NvM\_ReadBlock(Std\_ReturnType, NvM\_BlockIdType, void\*\*)

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

«module» KeyM

opt

status = KEYM\_CERTIFICATE\_VALID

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

[certificate stored in NvM]

<span id="page-108-0"></span>**9.4 Add working certificate**

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

KeyM\_SetCertificate(Std\_ReturnType, KeyM\_CertificateIdType, const KeyM\_CertDataType\*)

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

KeyM\_VerifyCertificate(Std\_ReturnType,

status = KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED

KeyM\_CertificateIdType)

status = KEYM\_CERTIFICATE\_NOT\_AVAILABLE

AUTOSAR CP R20-11

«module» NvM

«module» StbM

Search for KeyMCertificate with identical KeyMCertStorageCryptoKeyRef->KeyMCryptoKeyName

110 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-109-0"></span>**9.5 Add root or intermediate certificate**

KeyM\_ServiceCertificate(Std\_ReturnType, KeyM\_ServiceCertificateType, const

KeyM

opt

alt

[Verification successful]

[NvM uesd for Key storage]

[Csm uesd for Key storage]

Parsing all sub elements

Search for KeyMCertificate

subject check

Parsing

Verifying

time stamp check

StbM\_TimeStampType\*\*, StbM\_UserDataType\*\*)

KeyMCertificateElementerification() executed successfully

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

issuer field of the certificate in the lower hierarchy.

matches the "not before" and "not after" time period.

Csm\_SignatureVerify(Std\_ReturnType, uint32, Crypto\_OperationModeType, const uint8\*, uint32, const uint8\*, uint32, Crypto\_VerifyResultType\*\*)

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

The subject field of the certificate in the upper hierarchy matches the

The current time provided by the time server (i.e. the time provided by STBM)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

KeyElementSet to destroy the worker key

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Application «module»

uint8\*, uint16, const uint8\*, uint16, uint8\*\*, uint16): int

service == KEYM\_SERVICE\_CERT\_SET\_ROOT service == KEYM\_SERVICE\_CERT\_SET\_INTERMEDIATE\_CERT service == KEYM\_SERVICE\_CERT\_UPDATE\_INTERMEDIATE

AUTOSAR CP R20-11

«module» Csm

111 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-110-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_KeyM\_00001 :** 

KeyM.

<span id="page-110-2"></span>**10.1.1 KeyM**

*Included Containers* 

n

*Module Name KeyM*

*Post-Build Variant Support* true

KeyMCertificateElementVerificatio

KeyMNvmBlock 0..65535

Chapter 10.1 specifies the structure (containers) and the parameters of the module

<span id="page-110-1"></span>Chapter 10.2 specifies additionally published information of the module KeyM.

The following chapters summarize all configuration parameters. The detailed

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-10-0) and Chapter [8.](#page-26-0)

*Module Description* Configuration of the Mcu (Microcontroller Unit) module.

KeyMCertificate 0..65535 This container contains the certificate configuration.

KeyMCryptoKey 0..65535 This container contains the crypto keys that can be updated. KeyMGeneral 1 This container holds general configuration (parameters)

to be verified.

for key manager.

0..65535 This container defines if and how certificate elements are

information (e.g. crypto keys or certificates).

Configuration of optional usage of Nvm in case the KeyM module requires non volatile memory in the Ecu to store

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

KeyMGeneral: EcucParamConfContainerDef

KeyMCertificate: EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 65535

> lowerMultiplicity = 0 upperMultiplicity = 65535

> lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementVerification: EcucParamConfContainerDef

> KeyMCryptoKey: EcucParamConfContainerDef

112 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This container holds general configuration (parameters) for key manager.

+container

+container

+container

+container

*Description* Maximum number of certificates defined in a certificate chain.

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-111-0"></span>**10.1.2 KeyMGeneral**

*Parent Container* KeyM

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_KeyM\_00002 :** 

*SWS Item* **ECUC\_KeyM\_00008 :** 

*Type* EcucIntegerParamDef

*Name* KeyMCertificateChainMaxDepth

*Container Name* KeyMGeneral

KeyM: EcucModuleDef

AUTOSARParameterDefinition: EcucDefinitionCollection

upperMultiplicity = 1 lowerMultiplicity = 0

+module

*Parent Container* KeyMGeneral

113 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* Enables (TRUE) or disables (FALSE) the key handler start and finalize

KeyM\_KH\_Finalize() shall be provided.

function call. If set to true, the key handler functions KeyM\_KH\_Start() and

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) the part that manages certificates.

*Description* Enables (TRUE) or disables (FALSE) the key handler prepare function call.

*Description* Enables (TRUE) or disables (FALSE) the key handler service function call. If set to true, the certificate submodule function KeyM\_KH\_ServiceCertificate() shall be provided.

If set to true, the corresponding key handler function shall be provided.

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_KeyM\_00010 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00018 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00021 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00017 :** 

*Type* EcucBooleanParamDef

*Name* KeyMCertificateManagerEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyHandlerPrepareEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyHandlerServiceCertificateEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyHandlerStartFinalizeEnabled

*Link time* -- *Post-build time* --

114 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

manager. If set to true, the KeyM\_Prepare() function has to be called

*Description* Enables (TRUE) or disables (FALSE) the prepare function of the key

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyHandlerUpdateEnabled

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*SWS Item* **ECUC\_KeyM\_00019 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00020 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00011 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00013 :** 

*Name* KeyMCryptoKeyManagerEnabled

operations.

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyPrepareFunctionEnabled

accordingly.

*Link time* -- *Post-build time* --

function shall be provided.

*Link time* -- *Post-build time* --

function shall be provided.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) the part that manages crypto key

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables (TRUE) or disables (FALSE) the call to the key handler verify

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyHandlerVerifyEnabled

*Description* Enables (TRUE) or disables (FALSE) the call to the key handler update

function KeyM\_KH\_Update(). If set to true, the corresponding key handler

function KeyM\_KH\_Verify(). If set to true, the corresponding key handler

115 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Type* EcucBooleanParamDef

*Pre-compile time* X All Variants

*Description* Enables (TRUE) or disables (FALSE) the start and Finish function of the

*Pre-compile time* X All Variants

*Description* This parameter defines if the function KeyM\_Verify() runs in synchronous

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

key manager. If set to true, the KeyM\_Start() and KeyM\_Finalize()

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

functions have to be called.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyStartFinalizeFunctionEnabled

*Value Configuration Class Pre-compile time* X All Variants

or asynchronous mode

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCryptoKeyVerifyFunctionEnabled

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*SWS Item* **ECUC\_KeyM\_00014 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00015 :** 

*Type* EcucBooleanParamDef

*Name* KeyMCryptoKeyVerifyAsyncMode

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00012 :** 

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

116 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* Maximum length in bytes of certificate or key names used for the service

*Description* Enables (TRUE) or disables (FALSE) the verify function of the key

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the reporting of security events to the IdsM: - true: reporting is enabled. - false: reporting is disabled.

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* KeyMGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*SWS Item* **ECUC\_KeyM\_00006 :**  *Name* KeyMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00078 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00009 :** 

*Name* KeyMKeyCertNameMaxLength

interface.

*Name* KeyMEnableSecurityEventReporting

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

manager. If set to true, the KeyM\_Verify() function can be called.

117 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

atp.Status=draft

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_KeyM\_00007 :**  *Name* KeyMMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_KeyM\_00016 :** 

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMServiceCertificateFunctionEnabled

be called accordingly.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Specifies the period of main function KeyM\_MainFunction in seconds.

*Link time* -- *Post-build time* --

*Description* Enables (TRUE) or disables (FALSE) the certificate service function of the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**Tags:**

key manager. If set to true, the KeyM\_ServiceCertificate() function has to

Container for the references to IdsMEvent elements

can be extended by vendor-specific security events.

representing the security events that the KeyM module shall report to the IdsM in case the coresponding security related event occurs (and if KeyMEnableSecurityEventReporting is set to "true"). The standardized security events in this container

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* KeyMGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

KeyMSecurityEventRefs 0..1

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

KeyMMainFunctionPeriod: EcucFloatParamDef

KeyMKeyCertNameMaxLength: EcucIntegerParamDef

KeyMCryptoKeyManagerEnabled: EcucBooleanParamDef

KeyMCryptoKeyPrepareFunctionEnabled: EcucBooleanParamDef

KeyMCryptoKeyVerifyAsyncMode: EcucBooleanParamDef

KeyMCryptoKeyHandlerStartFinalizeEnabled: EcucBooleanParamDef

KeyMCryptoKeyHandlerUpdateEnabled: EcucBooleanParamDef

KeyMCryptoKeyHandlerServiceCertificateEnabled: EcucBooleanParamDef

min = 0 max = INF

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

118 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyMDevErrorDetect: EcucBooleanParamDef

KeyMCertificateChainMaxDepth: EcucIntegerParamDef

KeyMCertificateManagerEnabled: EcucBooleanParamDef

KeyMCryptoKeyStartFinalizeFunctionEnabled: EcucBooleanParamDef

KeyMCryptoKeyVerifyFunctionEnabled: EcucBooleanParamDef

KeyMServiceCertificateFunctionEnabled: EcucBooleanParamDef

KeyMCryptoKeyHandlerPrepareEnabled: EcucBooleanParamDef

KeyMCryptoKeyHandlerVerifyEnabled: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-117-0"></span>**10.1.3 KeyMCertificate**

KeyMGeneral: EcucParamConfContainerDef

*SWS Item* **ECUC\_KeyM\_00003 :**  *Container Name* KeyMCertificate

+parameter

+parameter

119 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Parent Container* KeyM

*Parent Container* KeyMCertificate

*SWS Item* **ECUC\_KeyM\_00029 :**  *Name* KeyMCertAlgorithmType

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00028 :**  *Name* KeyMCertFormatType *Parent Container* KeyMCertificate

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00022 :**  *Name* KeyMCertificateId *Parent Container* KeyMCertificate

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* KeyMCertificate

*SWS Item* **ECUC\_KeyM\_00023 :**  *Name* KeyMCertificateMaxLength

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* This container contains the certificate configuration.

*Description* Specify in which format the certificate will be provided.

*Description* Specify in which format the certificate will be provided.

*Range* CRL --

RSA --

*Link time* -- *Post-build time* --

CVC -- X509 --

*Link time* -- *Post-build time* --

consecutive and gapless.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Identifier of the certificate. The set of configured identifiers shall be

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specify the maximum length in bytes of the certificate.

*Range* ECC --

120 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

is omitted, no callback will be provided.

<KeyM\_CertificateVerifyCallbackNotification>. It indicates if a certificate verification operation was finished and provides its status. If this parameter

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* KeyMCertificate

*Multiplicity* 1

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_KeyM\_00073 :**  *Name* KeyMCertificateStorage

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00025 :** 

*Type* EcucFunctionNameDef

*Parent Container* KeyMCertificate

*Multiplicity* 0..1

*Default value* - *maxLength* --

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_KeyM\_00024 :**  *Name* KeyMCertificateName *Parent Container* KeyMCertificate

*Type* EcucStringParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specify the storage location of the certificate.

*Range* KEYM\_STORAGE\_IN\_CSM --

*Link time* -- *Post-build time* --

KEYM\_STORAGE\_IN\_NVM -- KEYM\_STORAGE\_IN\_RAM --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter provides the function name for the callback

*Name* KeyMCertificateVerifyCallbackNotificationFunc

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Provides a unique name of the certificate for identification. The certificate

provisional will reference certificates by this unique name.

121 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

dependency: Key will be located in RAM if this configuration item is not

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter provides the function name for the service certificate

parameter is not set, no callback will be provided.

*Pre-compile time* X All Variants

*Description* Reference to certificate element rules which should be verified within the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

certification validation step.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

callback <KeyM\_ServiceCertificateCallbackNotification>. It indicates if a certificate service operation was finished and provides its status. If this

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMServiceCertificateCallbackNotificationFunc

*minLength* - *regularExpression* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCertificate

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCertificate

*Multiplicity* 0..65535

*Scope / Dependency* scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_KeyM\_00034 :** 

*Name* KeyMCertCertificateElementRuleRef

*Type* Reference to [ KeyMCertificateElementRule ]

*Value Configuration Class Pre-compile time* X All Variants

present.

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00026 :** 

*Type* EcucFunctionNameDef

*Post-Build Variant* 

*Class* 

122 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* Defines a reference to the associated CSM key where the certificate shall

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_KeyM\_00077 :** 

*SWS Item* **ECUC\_KeyM\_00030 :** 

*Parent Container* KeyMCertificate

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCertificate

*Multiplicity* 0..1

*Multiplicity Configuration* 

*SWS Item* **ECUC\_KeyM\_00074 :** 

*Name* KeyMCertificateCsmKeyTargetRef

be stored to.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CsmKey ]

*Post-Build Variant* 

*Class* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCertificate

*SWS Item* **ECUC\_KeyM\_00031 :** 

*Parent Container* KeyMCertificate

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Name* KeyMCertCsmSignatureGenerateJobRef

*Type* Symbolic name reference to [ CsmJob ]

*Name* KeyMCertCsmSignatureVerifyJobRef

*Type* Symbolic name reference to [ CsmJob ]

*Name* KeyMCertCsmSignatureVerifyKeyRef

*Type* Symbolic name reference to [ CsmKey ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a CSM job to calculate a signature

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to the CSM job that is used to verify the signature

*Link time* -- *Post-build time* --

*Description* Reference to the CSM key associated to the CSM signature verify job.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

The Public Key of this certificate shall be set to the key element (CRYPTO\_KE\_SIGNATURE\_KEY) where the key references to.

dependency: This item is only needed if a signature need to be generated

for a certificate, e.g. for a certificate signing request (CSR).

123 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This is a reference to an StbM time base to validate the validity period.

*Type* Symbolic name reference to [ StbMSynchronizedTimeBase ]

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

CertificateValidityPeriodNotAfter could be used.

Alternatively, KeyMCertificateElementVerification with the KeyMCertificateElement of CertificateValidityPeriodNotBefore or

*Link time* -- *Post-build time* --

KEYM\_STORAGE\_IN\_CSM

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- *Scope / Dependency* dependency: Only necessary if KeyMCertificateStorage is set to KEYM\_STORAGE\_IN\_NVM

*Description* Defines a storage location of the private key of a certificate.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Defines a reference to the NvMblock where the certificate is going to be

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Key will be located in RAM if this configuration item is not

dependency: Only necessary if KeyMCertificateStorage is set to

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00075 :**  *Name* KeyMCertificateNvmBlockRef

*SWS Item* **ECUC\_KeyM\_00033 :** 

*Type* Reference to [ KeyMCryptoKey ]

*Parent Container* KeyMCertificate

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00032 :**  *Name* KeyMCertTimebaseRef

*Parent Container* KeyMCertificate

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

stored.

*Value Configuration Class Pre-compile time* X All Variants

*Name* KeyMCertPrivateKeyStorageCryptoKeyRef

*Value Configuration Class Pre-compile time* X All Variants

present.

*Type* Reference to [ KeyMNvmBlock ]

*Parent Container* KeyMCertificate

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Class* 

dependency: Key will be located in RAM if this configuration item is not

124 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00027 :** 

*Parent Container* KeyMCertificate

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

present.

*Name* KeyMCertUpperHierarchicalCertRef

*Type* Reference to [ KeyMCertificate ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Description* Identifier of the certificate that is the next higher in the PKI hierarchical

KeyMCertificateElement 0..65535 This container contains the certificate element configuration.

*Link time* -- *Post-build time* --

structure. The reference points to itself for root certificates.

CsmJob:

CertificateSerialNumber: EcucEnumerationLiteralDef

> CertificateIssuerName: EcucEnumerationLiteralDef

CertificateValidityPeriodNotBefore: EcucEnumerationLiteralDef

CertificateSubjectName: EcucEnumerationLiteralDef CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm: EcucEnumerationLiteralDef CertificateSubjectPublicKeyInfo\_SubjectPublicKey: EcucEnumerationLiteralDef CertificateIssuerUniqueIdentifier: EcucEnumerationLiteralDef CertificateSubjectUniqueIdentifier: EcucEnumerationLiteralDef CertificateExtension: EcucEnumerationLiteralDef CertificateSignatureAlgorithm: EcucEnumerationLiteralDef CertificateSignature: EcucEnumerationLiteralDef

125 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyMCertificateElementMaxLength: EcucIntegerParamDef

KeyMCertificateElementObjectType: EcucIntegerParamDef

min = 1 max = 65535

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from Csm)*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from Csm)*

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* *(from StbMSynchronizedTimeBase)*

KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

EcucEnumerationParamDef CertificateVersionNumber:

+literal

+literal

+literal

+literal

EcucEnumerationLiteralDef

CertificateSignatureAlgorithmID: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

CertificateValidityPeriodNotBefore: EcucEnumerationLiteralDef

CertificateValidityPeriodNotAfter: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

KeyMCertificateElementHasIteration: EcucBooleanParamDef defaultValue = false

KeyMCertificateElementId: EcucIntegerParamDef

EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 KeyMCertificateElementOfStructure:

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 symbolicNameValue = true

+destination

upperMultiplicity = 65535 KeyMCertificateElementObjectId:

+parameter

+parameter

+parameter

+destination

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535 KeyMCertificateId: EcucIntegerParamDef

KeyMCertificateMaxLength: EcucIntegerParamDef

KeyMCertificateVerifyCallbackNotificationFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 KeyMServiceCertificateCallbackNotificationFunc: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1 KeyMCertUpperHierarchicalCertRef: EcucReferenceDef KeyMCertFormatType: EcucEnumerationParamDef

X509: EcucEnumerationLiteralDef CVC: EcucEnumerationLiteralDef CRL: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

RSA: EcucEnumerationLiteralDef

ECC: EcucEnumerationLiteralDef

+destination

+destination

+destination

min = 0 max = 65535 symbolicNameValue = true

min = 1 max = 65535

+parameter

+parameter

+parameter

KeyMCertificateName: EcucStringParamDef

KeyMCertAlgorithmType: EcucEnumerationParamDef

+parameter

+parameter

+reference

+reference

+destination

+parameter

+reference

+parameter

KeyMCertCsmSignatureVerifyJobRef: EcucReferenceDef requiresSymbolicNameValue = true

KeyMCertCsmSignatureVerifyKeyRef: EcucReferenceDef requiresSymbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertTimebaseRef: EcucReferenceDef requiresSymbolicNameValue = true lowerMultiplicity = 1 upperMultiplicity = 1

KeyMCertPrivateKeyStorageCryptoKeyRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 KeyMCertCertificateElementRuleRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0

+reference

+reference

+reference

+subContainer

126 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-125-0"></span>**10.1.4 KeyMCertificateElement**

*Parent Container* KeyMCertificate

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00039 :** 

*Parent Container* KeyMCertificateElement *Description* Maximum length in bytes

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_KeyM\_00037 :** 

*Parent Container* KeyMCertificateElement

*Name* KeyMCertificateElementObjectId

*Name* KeyMCertificateElementMaxLength

*SWS Item* **ECUC\_KeyM\_00035 :**  *Container Name* KeyMCertificateElement

*SWS Item* **ECUC\_KeyM\_00040 :** 

*Parent Container* KeyMCertificateElement

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_KeyM\_00036 :**  *Name* KeyMCertificateElementId *Parent Container* KeyMCertificateElement

*Description* Identifier of a certificate element.

*Name* KeyMCertificateElementHasIteration

element.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This container contains the certificate element configuration.

*Description* Defines if the certificate element can occur more than one time. If so, the

iterator can be used to retrieve the individual data values of this certificate

127 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This is the object identifier (OID) that is used to identify the certificate element within its element structure.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Certificate elements are stored in ASN.1 format. In this item the type of

encoding datatype is used to read the value.

element is not included in the search.

*Link time* -- *Post-build time* --

*Description* This defines in which structure the certificate element is located.

CertificateIssuerName -- CertificateIssuerUniqueIdentifier -- CertificateSerialNumber -- CertificateSignature -- CertificateSignatureAlgorithm -- CertificateSignatureAlgorithmID -- CertificateSubjectAuthorization -- CertificateSubjectName --

*Range* CertificateExtension --

CertificateSubjectPublicKeyInfo\_-

PublicKeyAlgorithm

ASN.1 TLV can be specified (e.g. INTEGER has the value '2'). This can be used to identify only such certificate elements. If the type is different, the

--

If KeyMCertificateElementObjectType is not specified, any ASN.1

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00038 :** 

*Parent Container* KeyMCertificateElement

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Name* KeyMCertificateElementOfStructure

*SWS Item* **ECUC\_KeyM\_00041 :** 

*Parent Container* KeyMCertificateElement

*Type* EcucIntegerParamDef

*Name* KeyMCertificateElementObjectType

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Type* EcucStringParamDef

--

This container contains the configuration of KeyElement compare conditions which can be used as arguments for a

One KeyMCertificateElementCondition shall contain either

This container contains the configuration of a mode rule

All arguments are processed with the operator defined by KeyMLogicalOperator, for instance: Argument\_A AND

one KeyMCertificateElementSwcCallback or one KeyMCertificateElementSwcSRDataElementRef or one KeyMCertificateElementSwcSRDataElementValueRef.

which represents a logical expression with KeyMCertificateElementCondition or other KeyMCertificateElementRule as arguments.

128 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

CertificateSubjectPublicKeyInfo\_-

CertificateSubjectUniqueIdentifier -- CertificateValidityPeriodNotAfter -- CertificateValidityPeriodNotBefore -- CertificateVersionNumber -- RevokedCertificates --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* This container defines if and how certificate elements are to be verified.

KeyMCertificateElementRule.

Argument\_B AND Argument\_C.

SubjectPublicKey

scope: local

<span id="page-127-0"></span>**10.1.5 KeyMCertificateElementVerification**

*Container Name* KeyMCertificateElementVerification

*Container Name Multiplicity Scope / Dependency* 

1..\*

*SWS Item* **ECUC\_KeyM\_00004 :** 

*Parent Container* KeyM

*Configuration Parameters* 

KeyMCertificateElementConditio

KeyMCertificateElementRule 1..\*

*Included Containers* 

n

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

129 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Pre-compile time* X All Variants

KeyMCertificateElementRule as arguments.

KeyMCertElementConditionType: EcucEnumerationParamDef KEYM\_EQUALS: EcucEnumerationLiteralDef

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

KeyMCertificateElementConditionValue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

KEYM\_EQUALS\_NOT: EcucEnumerationLiteralDef KEYM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_THAN: EcucEnumerationLiteralDef

KeyMCertificateElementConditionPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionCerificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionSenderReceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

destinationType = AUTOSAR-DATA-PROTOTYPE lowerMultiplicity = 1 upperMultiplicity = 1

KeyMCertificateElementConditionArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+literal

+literal

+literal

+literal

+literal

*Description* This parameter specifies the logical operator to be used in the logical expression. If

All arguments are processed with the operator defined by

This container contains the configuration of a mode rule which represents a logical expression with KeyMCertificateElementCondition or other

KeyMCertificateElementConditionSenderReceiver: EcucInstanceReferenceDef destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

KeyMCertificateElementConditionPrimitiveValue: EcucIntegerParamDef

KeyMCertificateElementConditionArrayElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 18446744073709551615

+parameter

+subContainer

KeyMLogicalOperator, for instance: Argument\_A AND Argument\_B AND

the expression only consists of a single condition this parameter shall not be used.

<span id="page-128-0"></span>**10.1.6 KeyMCertificateElementRule**

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*SWS Item* **ECUC\_KeyM\_00043 :**  *Container Name* KeyMCertificateElementRule *Parent Container* KeyMCertificateElementVerification

KeyMCertificateElementVerification: EcucParamConfContainerDef

Argument\_C.

*Description* 

lowerMultiplicity = 0 upperMultiplicity = 65535

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_KeyM\_00057 :**  *Name* KeyMLogicalOperator *Parent Container* KeyMCertificateElementRule

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00058 :**  *Name* KeyMArgumentRef

*Range* KEYM\_AND --

KEYM\_OR --

*Link time* -- *Post-build time* -- AUTOSAR CP R20-11

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+destination

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 65535

+parameter

+parameter

+destination

+reference

min = 0 max = 18446744073709551615

KeyMCertificateElementConditionArrayElementIndex: EcucIntegerParamDef

KeyMCertificateElementConditionArrayElementValue: EcucIntegerParamDef

130 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyMCertificateElementSwcCallback or one

KeyMCertificateElementRule.

KeyMCertificateElementVerification: EcucParamConfContainerDef

conditions which can be used as arguments for a

This container contains the configuration of KeyElement compare

One KeyMCertificateElementCondition shall contain either one

KeyMCertificateElementSwcSRDataElementRef or one KeyMCertificateElementSwcSRDataElementValueRef.

*Parent Container* KeyMCertificateElementRule

<span id="page-129-0"></span>**10.1.7 KeyMCertificateElementCondition**

*Container Name* KeyMCertificateElementCondition *Parent Container* KeyMCertificateElementVerification

*SWS Item* **ECUC\_KeyM\_00042 :** 

*Description* 

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

lowerMultiplicity = 0 upperMultiplicity = 65535 sub-expression.

*Value Configuration Class Pre-compile time* X All Variants

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

KeyMCertificateElementConditionValue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

*Type* Choice reference to [ KeyMCertificateElementCondition , KeyMCertificateElementRule ]

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

> > KeyMCertElementConditionType: EcucEnumerationParamDef KEYM\_EQUALS: EcucEnumerationLiteralDef

*Description* This is a choice reference either to a condition or another rule serving as

*Pre-compile time* X All Variants

KEYM\_EQUALS\_NOT: EcucEnumerationLiteralDef KEYM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_THAN: EcucEnumerationLiteralDef

KeyMCertificateElementConditionPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionCerificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionSenderReceiver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

destinationType = AUTOSAR-DATA-PROTOTYPE lowerMultiplicity = 1 upperMultiplicity = 1

KeyMCertificateElementConditionSenderReceiver: EcucInstanceReferenceDef destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

KeyMCertificateElementConditionPrimitiveValue: EcucIntegerParamDef

KeyMCertificateElementConditionArrayElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 18446744073709551615

+parameter

+subContainer

KeyMCertificateElementConditionArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

+subContainer

+literal

+literal

+literal

+literal

+literal

AUTOSAR CP R20-11

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+destination

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> min = 0 max = 65535

+parameter

+parameter

+destination

+reference

min = 0 max = 18446744073709551615

KeyMCertificateElementConditionArrayElementIndex: EcucIntegerParamDef

KeyMCertificateElementConditionArrayElementValue: EcucIntegerParamDef

131 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This container contains the configuration of a primitive compare value.

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

e

*Scope / Dependency* 

*SWS Item* **ECUC\_KeyM\_00044 :** 

*Name* KeyMCertElementConditionType *Parent Container* KeyMCertificateElementCondition

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00045 :**  *Name* KeyMCertificateElementRef *Parent Container* KeyMCertificateElementCondition

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

KeyMCertificateElementConditionValu

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Configuration Parameters* 

the mode condition.

*Range* KEYM\_EQUALS --

KEYM\_EQUALS\_NOT -- KEYM\_GREATER\_OR\_EQUAL -- KEYM\_LESS\_OR\_EQUAL -- KEYM\_LESS\_THAN --

*Link time* -- *Post-build time* --

*Description* Reference to a certificate element used for the condition.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Reference to [ KeyMCertificateElement ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-130-0"></span>**10.1.8 KeyMCertificateElementConditionPrimitive**

*Container Name* KeyMCertificateElementConditionPrimitive *Parent Container* KeyMCertificateElementConditionValue

*SWS Item* **ECUC\_KeyM\_00047 :** 

*Description* This parameter specifies what kind of comparison that is made for the evaluation of

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

<sup>1</sup>This container contains the configuration of a

compare value.

132 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Link time* --

*SWS Item* **ECUC\_KeyM\_00053 :** 

*Description* Primitive compare value

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Included Containers* 

*Name* KeyMCertificateElementConditionPrimitiveValue *Parent Container* KeyMCertificateElementConditionPrimitive

18446744073709551615

*Link time* -- *Post-build time* --

*Description* This container contains the configuration of a array compare value.

*Description* This container contains the configuration of a array compare value.

t 0..\* This container contains the configuration of a

array compare value.

*Container Name Multiplicity Scope / Dependency* 

<span id="page-131-1"></span>**10.1.10 KeyMCertificateElementConditionArrayElement**

*Container Name* KeyMCertificateElementConditionArrayElement

*Name* KeyMCertificateElementConditionArrayElementIndex *Parent Container* KeyMCertificateElementConditionArrayElement *Description* Index to an element of the compare value array.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* KeyMCertificateElementConditionArray

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-131-0"></span>**10.1.9 KeyMCertificateElementConditionArray**

*Container Name* KeyMCertificateElementConditionArray *Parent Container* KeyMCertificateElementConditionValue

*SWS Item* **ECUC\_KeyM\_00048 :** 

KeyMCertificateElementConditionArrayElemen

*SWS Item* **ECUC\_KeyM\_00054 :** 

*SWS Item* **ECUC\_KeyM\_00055 :** 

*Type* EcucIntegerParamDef

133 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This container contains the configuration of a compare value.

*Post-build time* --

*Name* KeyMCertificateElementConditionArrayElementValue *Parent Container* KeyMCertificateElementConditionArrayElement *Description* Value of an array element compare value.

18446744073709551615

<span id="page-132-0"></span>**10.1.11 KeyMCertificateElementConditionCerificateElement**

*Container Name* KeyMCertificateElementConditionCerificateElement

*Parent Container* KeyMCertificateElementConditionCerificateElement

*Description* This container contains the configuration of a certificate element as a

*Parent Container* KeyMCertificateElementConditionValue

*Description* Reference to another certificate element.

*Type* Reference to [ KeyMCertificateElement ]

**10.1.12 KeyMCertificateElementConditionValue**

*Container Name* KeyMCertificateElementConditionValue *Parent Container* KeyMCertificateElementCondition

*SWS Item* **ECUC\_KeyM\_00046 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

compare value.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

<span id="page-132-1"></span>*No Included Containers* 

*Configuration Parameters* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00056 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_KeyM\_00049 :** 

*SWS Item* **ECUC\_KeyM\_00051 :**  *Name* KeyMCertificateElementRef

This container contains the configuration of a certificate element as a compare

This container contains the configuration of a dynamic compare value in a sender-

of a array compare value.

of a primitive compare value.

/receiver interface.

value.

134 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Included Containers* 

KeyMCertificateElementConditionCerificateElemen

<sup>t</sup>0..1

KeyMCertificateElementConditionSenderReceiver 0..1

*SWS Item* **ECUC\_KeyM\_00050 :** 

*SWS Item* **ECUC\_KeyM\_00052 :** 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Scope / Dependency* scope: local

<span id="page-133-1"></span>**10.1.14 KeyMCryptoKey**

*Parent Container* KeyM

*SWS Item* **ECUC\_KeyM\_00067 :** 

*Name* KeyMCryptoCsmVerifyJobType

*Configuration Parameters* 

*SWS Item* **ECUC\_KeyM\_00005 :**  *Container Name* KeyMCryptoKey

*Container Name Multiplicity Scope / Dependency* 

<span id="page-133-0"></span>**10.1.13 KeyMCertificateElementConditionSenderReceiver**

*Container Name* KeyMCertificateElementConditionSenderReceiver

*Name* KeyMCertificateElementConditionSenderReceiver *Parent Container* KeyMCertificateElementConditionSenderReceiver

PORT-PROTOTYPE ]

*Link time* -- *Post-build time* --

*Description* This container contains the crypto keys that can be updated.

*Value Configuration Class Pre-compile time* X All Variants

sender-/receiver interface.

*Parent Container* KeyMCertificateElementConditionValue

KeyMCertificateElementConditionArray 0..1 This container contains the configuration

KeyMCertificateElementConditionPrimitive 0..1 This container contains the configuration

*Description* This container contains the configuration of a dynamic compare value in a

*Description* This parameter references a mode in a particular mode request port of a software component that is used for the condition.

*Type* Instance reference to [ AUTOSAR-DATA-PROTOTYPE context: ROOT-

SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

135 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Description* This data may contain static data for key derivation. If a key is configured

*Parent* 

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Container* KeyMCryptoKey

*Type* EcucEnumerationParamDef

scope: local

*Parent Container* KeyMCryptoKey

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCryptoKey

*Multiplicity* 0..1

*Default value* - *maxLength* --

*SWS Item* **ECUC\_KeyM\_00068 :** 

*Type* EcucStringParamDef

*Name* KeyMCryptoKeyGenerationInfo

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00069 :**  *Name* KeyMCryptoKeyCryptoProps

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Variant Value* false

*Description* Specifies what type of function for key verification operation is used.

KEYM\_VERIFY\_AEADENCRYPT -- KEYM\_VERIFY\_DECRYPT -- KEYM\_VERIFY\_ENCRYPT -- KEYM\_VERIFY\_MACGENERATE -- KEYM\_VERIFY\_MACVERIFY --

*Link time* -- *Post-build time* --

dependency: This parameter is only needed if

to identify the key.

field of the M1M2M3 data.

*Pre-compile time* X All Variants

*Description* If set, it will provide additional hints to the crypto key that is used by KeyM

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

will be added as salt.

KeymGeneral/KeyMCryptoKey/KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE.

Typical approach is to set the value to the SHE-Slot ID where the key was placed to. If present, the KeyM will take the information and identify the key by its slot ID. The slot information will be extracted from the corresponding

to be derived from another key and this configuration item is set, the data

*Range* KEYM\_VERIFY\_AEADDECRYPT --

136 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Link time* --

*Pre-compile time* X All Variants

*Description* Specifies how the CryptoKey will be generated. If it is derived from another key or

*Pre-compile time* X All Variants

*Description* Identifier of the crypto key. The set of configured identifiers shall be

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

simply stored with KeyElementSet.

KEYM\_STORED\_KEY --

*Link time* -- *Post-build time* --

consecutive and gapless.

*Value Configuration Class Pre-compile time* X All Variants

*Description* The maximum size in bytes of a CryptoKey.

*Value Configuration Class Pre-compile time* X All Variants

*Range* KEYM\_DERIVED\_KEY --

*minLength* - *regularExpression* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCryptoKey

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* KeyMCryptoKey

*SWS Item* **ECUC\_KeyM\_00060 :**  *Name* KeyMCryptoKeyMaxLength

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_KeyM\_00061 :** 

*Name* KeyMCryptoKeyGenerationType

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00059 :**  *Name* KeyMCryptoKeyId *Parent Container* KeyMCryptoKey

*Post-Build Variant* 

*Class* 

137 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

dependency: Only needed if KeyMCryptoKeyGenerationType is set to

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specify the storage location of the certificate.

*Range* KEYM\_STORAGE\_IN\_CSM --

*Name* KeyMCryptoKeyCsmKeySourceDeriveRef

*Type* Symbolic name reference to [ CsmKey ]

*Value Configuration Class Pre-compile time* X All Variants

KEYM\_DERIVED\_KEY

*Link time* -- *Post-build time* --

KEYM\_STORAGE\_IN\_NVM -- KEYM\_STORAGE\_IN\_RAM --

*Link time* -- *Post-build time* --

the key derivation of this key.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Defines a reference to the associated CSM key that is used as source for

*Pre-compile time* X All Variants

*Description* Provides a unique name of the key for identification. The key master will reference keys by this unique key name.

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* KeyMCryptoKey

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_KeyM\_00063 :**  *Name* KeyMCryptoKeyStorage

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_KeyM\_00064 :** 

*Parent Container* KeyMCryptoKey

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_KeyM\_00062 :**  *Name* KeyMCryptoKeyName *Parent Container* KeyMCryptoKey

*Type* EcucStringParamDef

138 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*SWS Item* **ECUC\_KeyM\_00065 :** 

*Parent Container* KeyMCryptoKey

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_KeyM\_00066 :** 

*Parent Container* KeyMCryptoKey

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* KeyMCryptoKey

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_KeyM\_00076 :**  *Name* KeyMCryptoKeyNvmBlockRef

*Type* Reference to [ KeyMNvmBlock ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Class* 

*Name* KeyMCryptoKeyCsmVerifyJobRef

a certain key.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ CsmJob ]

*Name* KeyMCryptoKeyCsmKeyTargetRef

*Type* Symbolic name reference to [ CsmKey ]

*Value Configuration Class Pre-compile time* X All Variants

KEYM\_DERIVED\_KEY

*Description* Defines a reference to the associated CSM key that shall be generated.

*Description* Defines the crypto job that the key verify function can use for verification of

*Pre-compile time* X All Variants

*Description* Defines a reference to the NvM block where the key is going to be stored.

*Pre-compile time* X All Variants

dependency: Only necessary if KeyMCryptoKeyStorage is set to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

KEYM\_STORAGE\_IN\_NVM

dependency: Only needed if KeyMCryptoKeyGenerationType is set to

*Link time* -- *Post-build time* --

139 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCryptoKeyId: EcucIntegerParamDef

KeyMCryptoKeyMaxLength: EcucIntegerParamDef

EcucEnumerationParamDef KEYM\_STORED\_KEY:

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+destination

EcucEnumerationLiteralDef KEYM\_DERIVED\_KEY: EcucEnumerationLiteralDef

> KEYM\_STORAGE\_IN\_CSM: EcucEnumerationLiteralDef KEYM\_STORAGE\_IN\_NVM: EcucEnumerationLiteralDef KEYM\_STORAGE\_IN\_RAM: EcucEnumerationLiteralDef

> > CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*(from Csm)*

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from Csm)*

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 *(from Nvm)*

+destination

KEYM\_VERIFY\_MACGENERATE: EcucEnumerationLiteralDef KEYM\_VERIFY\_MACVERIFY: EcucEnumerationLiteralDef KEYM\_VERIFY\_ENCRYPT: EcucEnumerationLiteralDef KEYM\_VERIFY\_DECRYPT: EcucEnumerationLiteralDef KEYM\_VERIFY\_AEADENCRYPT: EcucEnumerationLiteralDef KEYM\_VERIFY\_AEADDECRYPT: EcucEnumerationLiteralDef

+literal

+reference

+literal

+literal

+literal

+literal

+literal

KeyMNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCryptoKeyGenerationType:

KeyMCryptoKeyStorage: EcucEnumerationParamDef

KeyMCryptoKeyCsmKeySourceDeriveRef: EcucReferenceDef requiresSymbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1

> KeyMCryptoKeyCsmKeyTargetRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

KeyMCryptoKeyCsmVerifyJobRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

KeyMCryptoCsmVerifyJobType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

KeyMCryptoKeyGenerationInfo: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 KeyMCryptoKeyCryptoProps: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCryptoKeyName: EcucStringParamDef

min = 0 max = 65535 symbolicNameValue = true

min = 1 max = 4294967295

+parameter

+parameter

+parameter

+reference

+reference

+reference

+parameter

+parameter

Configuration of optional usage of Nvm in case the KeyM module requires non volatile memory in the Ecu to store information (e.g. crypto keys or

A value of 0 means, that the key is written immediately after it has been

shall be used. All keys that have been updated during that time shall be

If several keys are update that are assigned to the same container, the first

140 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-139-0"></span>**10.1.15 KeyMNvmBlock**

*Parent Container* KeyM

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Class* 

*Range* 0 .. 65535

*Description* 

*SWS Item* **ECUC\_KeyM\_00070 :**  *Container Name* KeyMNvmBlock

*SWS Item* **ECUC\_KeyM\_00072 :**  *Name* KeyMNvmBlockWriteDelayed

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_KeyM\_00071 :**  *Name* KeyMNvmBlockDescriptorRef

*Parent Container* KeyMNvmBlock

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Parent Container* KeyMNvmBlock

certificates).

updated.

updated.

delay time expiration

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* This is the delay time in ms to write a key to NVM after it has been

updated and its delay timer shall be stopped.

*Pre-compile time* X All Variants

*Description* Reference to the Nvm block description in the Nvm module configuration.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

141 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

Container for the references to IdsMEvent elements representing the security events that the KeyM module shall report to the IdsM in case the

KeyMEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

coresponding security related event occurs (and if

KeyMNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

KeyMNvmBlockWriteDelayed: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* A request to verify a certificate against a certificate chain was not

<span id="page-140-0"></span>**10.1.16 KeyMSecurityEventRefs**

*Parent Container* KeyMGeneral

*Description* 

*Class* 

*Post-Build Variant* 

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+container

KeyM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_KeyM\_00079 :**  *Container Name* KeyMSecurityEventRefs

*SWS Item* **ECUC\_KeyM\_00084 :** 

*Parent Container* KeyMSecurityEventRefs

security events.

atp.Status=draft

**Tags:**

*Name* KEYM\_SEV\_CERT\_VERIF\_FAILED

successful. **Tags:**

*Type* Symbolic name reference to [ IdsMEvent ]

atp.Status=draft

AUTOSAR CP R20-11

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

+destination

*(from Nvm)*

142 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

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

*Name* KEYM\_SEV\_INST\_INTERMEDIATE\_CERT\_OP

*Description* Attempt to install an intermediate certificate.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* KEYM\_SEV\_INST\_ROOT\_CERT\_OP

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* KEYM\_SEV\_UPD\_INTERMEDIATE\_CERT\_OP

atp.Status=draft

*Type* Symbolic name reference to [ IdsMEvent ]

*Description* Attempt to update an existing intermediate certificate.

*Type* Symbolic name reference to [ IdsMEvent ]

*Description* Attempt to install a root certificate. **Tags:**

*Type* Symbolic name reference to [ IdsMEvent ]

**Tags:**

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false

*Post-Build Variant* 

*SWS Item* **ECUC\_KeyM\_00083 :** 

*Parent Container* KeyMSecurityEventRefs

**Tags:**

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00080 :** 

*Parent Container* KeyMSecurityEventRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00082 :** 

*Parent Container* KeyMSecurityEventRefs

*Class* 

143 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* KEYM\_SEV\_UPD\_ROOT\_CERT\_OP

**Tags:**

*Description* Attempt to update an existing root certificate.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ IdsMEvent ]

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_KeyM\_00081 :** 

*Parent Container* KeyMSecurityEventRefs

*Multiplicity Configuration* 

*Class* 

+destination

+destination

+destination

+destination

+destination

144 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

KeyMGeneral: EcucParamConfContainerDef

KeyMEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

+parameter

+reference

+reference

+reference

<span id="page-143-0"></span>**10.2Published Information**

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

KEYM\_SEV\_INST\_ROOT\_CERT\_OP: EcucReferenceDef

KEYM\_SEV\_UPD\_ROOT\_CERT\_OP: EcucReferenceDef

KEYM\_SEV\_INST\_INTERMEDIATE\_CERT\_OP: EcucReferenceDef

KEYM\_SEV\_UPD\_INTERMEDIATE\_CERT\_OP: EcucReferenceDef

KEYM\_SEV\_CERT\_VERIF\_FAILED: EcucReferenceDef

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

Additional module-specific published parameters are listed below if applicable.

KeyMSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R20-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

*(from IdsM)*

145 of 145 Document ID 907: AUTOSAR\_SWS\_KeyManager

<span id="page-144-0"></span>**11 Not applicable requirements**