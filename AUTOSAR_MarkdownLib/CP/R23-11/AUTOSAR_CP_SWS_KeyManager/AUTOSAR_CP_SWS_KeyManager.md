• Supported certificate encodings in KeyM

• Add the certificate handling to keyM.

• Add new configuration parameter to

KeyMCertificate container.

• Add upstream requirements.

• Add security events for IdsM.

• Editorial changes, improve error section.

• Detail order of certificate verification.

• Align functions, parameters and return values for C-API and service interfaces.

• Signing request reference for CSR.

• Add new format for representing

**Document Title** Specification of Key Manager

**Document Change History**

5

1 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

• Minor bugfixes

certificate.

• Editorial changes.

• Editorial changes.

• Editorial changes.

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 907

• Create general error detection in chapter

• Changed Document Status from Final to

4

2 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

• Editorial changes.

7.4.

published

• Initial release

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-22-0) 23

[8 API specification](#page-38-0) 39

4 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[8.1 Imported types](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2 Type definitions](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.1 KeyM\\_ConfigType](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.2.2 KeyM\\_KH\\_UpdateOperationType](#page-39-0) . . . . . . . . . . . . . . . 40 [8.2.3 KeyM\\_CertElementIteratorType](#page-39-1) . . . . . . . . . . . . . . . . 40

[7.1 Crypto key submodule](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 General behavior](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Certificate Submodule](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1 General behavior](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.2 Initialization](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.3 Certificate configuration](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [7.2.4 Operation mode](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3 Custom Handling](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3.1 Processing Custom Service Requests](#page-34-1) . . . . . . . . . . . . . 35 [7.4 Security Events](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.5 Error Classification](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.1 Development Errors](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.2 Runtime Errors](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.3 Transient Faults](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.4 Production Errors](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.5 Extended Production Errors](#page-37-3) . . . . . . . . . . . . . . . . . . . 38 [7.6 Error detection](#page-37-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Dependencies to Crypto Service Manager](#page-12-1) . . . . . . . . . . . . . . . . 13 [5.2 Dependencies to Non Volatile Memory](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.3 Dependencies to Synchronized Time Base](#page-12-3) . . . . . . . . . . . . . . . . 13

[1.1 Important note](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[8.2.4 KeyM\\_CryptoKeyIdType](#page-39-2) . . . . . . . . . . . . . . . . . . . . . 40 [8.2.5 KeyM\\_CertDataPointerType](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [8.2.6 Extension to Std\\_ReturnType](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [8.3 Function definitions](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.1 General](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.1 KeyM\\_Init](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.3.1.2 KeyM\\_Deinit](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.1.3 KeyM\\_GetVersionInfo](#page-42-1) . . . . . . . . . . . . . . . . . 43 [8.3.2 Crypto key operation](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.2.1 KeyM\\_Start](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.3.2.2 KeyM\\_Prepare](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [8.3.2.3 KeyM\\_Update](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.2.4 KeyM\\_Finalize](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [8.3.2.5 KeyM\\_Verify](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.3 Certificate handling](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.3.1 KeyM\\_ServiceCertificate](#page-50-1) . . . . . . . . . . . . . . . . 51 [8.3.3.2 KeyM\\_SetCertificate](#page-54-0) . . . . . . . . . . . . . . . . . . 55 [8.3.3.3 KeyM\\_GetCertificate](#page-55-0) . . . . . . . . . . . . . . . . . . 56 [8.3.3.4 KeyM\\_VerifyCertificates](#page-56-0) . . . . . . . . . . . . . . . . 57 [8.3.3.5 KeyM\\_VerifyCertificate](#page-57-0) . . . . . . . . . . . . . . . . . 58 [8.3.3.6 KeyM\\_VerifyCertificateChain](#page-58-0) . . . . . . . . . . . . . 59 [8.3.3.7 KeyM\\_CertElementGet](#page-60-0) . . . . . . . . . . . . . . . . . 61 [8.3.3.8 KeyM\\_CertElementGetByIndex](#page-61-0) . . . . . . . . . . . . 62 [8.3.3.9 KeyM\\_CertElementGetCount](#page-62-0) . . . . . . . . . . . . . 63 [8.3.3.10 KeyM\\_CertElementGetFirst](#page-62-1) . . . . . . . . . . . . . . 63 [8.3.3.11 KeyM\\_CertElementGetNext](#page-64-0) . . . . . . . . . . . . . . 65 [8.3.3.12 KeyM\\_CertGetStatus](#page-65-0) . . . . . . . . . . . . . . . . . . 66

[8.4 Callback notifications](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.5 Call-out definitions](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.6 Scheduled functions](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.6.1 KeyM\\_MainFunction](#page-66-3) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.6.2 KeyM\\_MainBackgroudFunction](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.7 Expected interfaces](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.1 Mandatory interfaces](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.2 Optional interfaces](#page-67-3) . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.7.3 Configurable interfaces](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [8.7.3.1 KeyM\\_KH\\_Start](#page-68-1) . . . . . . . . . . . . . . . . . . . . . 69 [8.7.3.2 KeyM\\_KH\\_Prepare](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [8.7.3.3 KeyM\\_KH\\_Update](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [8.7.3.4 KeyM\\_KH\\_Finalize](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [8.7.3.5 KeyM\\_KH\\_Verify](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [8.7.3.6 KeyM\\_KH\\_ServiceCertificate](#page-73-0) . . . . . . . . . . . . . 74 [8.7.3.7 KeyM\\_CryptoKeyUpdateCallbackNotification](#page-73-1) . . . . 74 [8.7.3.8 KeyM\\_CryptoKeyFinalizeCallbackNotification](#page-74-0) . . . . 75 [8.7.3.9 KeyM\\_CryptoKeyVerifyCallbackNotification](#page-75-0) . . . . . 76 [8.7.3.10 KeyM\\_ServiceCertificateCallbackNotification](#page-76-0) . . . . 77

5 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[8.7.3.11 KeyM\\_CertificateVerifyCallbackNotification](#page-76-1) . . . . . 77

[8.8 Service Interfaces](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.8.1 Scope of this Chapter](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . 78 [8.8.2 Data Types](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.8.2.1 KeyM\\_StartType](#page-77-3) . . . . . . . . . . . . . . . . . . . . 78 [8.8.2.2 KeyM\\_CertElementIdType](#page-78-0) . . . . . . . . . . . . . . . 79 [8.8.2.3 KeyM\\_CertificateIdType](#page-78-1) . . . . . . . . . . . . . . . . 79 [8.8.2.4 KeyM\\_ServiceCertificateType](#page-79-0) . . . . . . . . . . . . . 80 [8.8.2.5 KeyM\\_KeyCertNameDataType](#page-79-1) . . . . . . . . . . . . 80 [8.8.2.6 KeyM\\_CertificateStatusType](#page-80-0) . . . . . . . . . . . . . . 81

[8.8.2.7 KeyM\\_CertificateElementType\\_{ KeyMCertificate }\\_{](#page-80-1)

[8.8.4.3 KeyMCertificateElement\\_{KeyMCertificate}\\_{Key](#page-96-3)

[9 Sequence diagrams](#page-99-0) 100

[10 Configuration specification](#page-104-0) 105

6 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[10.1 How to read this chapter](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2 Containers and configuration parameters](#page-104-2) . . . . . . . . . . . . . . . . . 105 [10.2.1 KeyM](#page-104-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.2 KeyMGeneral](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[9.1 Store single key](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.2 Store multiple keys](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [9.3 Derive key](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [9.4 Add working certificate](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [9.5 Add root or intermediate certificate](#page-103-0) . . . . . . . . . . . . . . . . . . . . 104

[8.8.4.4 KeyMCryptoKey](#page-97-0) . . . . . . . . . . . . . . . . . . . . . 98 [8.8.4.5 KeyMCryptoKeyNotification](#page-97-1) . . . . . . . . . . . . . . 98 [8.8.4.6 KeyM\\_VerifiyCertificateNotification\\_{KeyMCertificate}](#page-98-0) 99 [8.8.4.7 KeyM\\_ServiceCertificate\\_{KeyMCertificate}](#page-98-1) . . . . . 99 [8.8.4.8 KeyM\\_ServiceCertificateByCertId\\_{KeyMCertificate}](#page-98-2) 99

[8.8.2.8 KeyM\\_CryptoKeyDataType](#page-81-0) . . . . . . . . . . . . . . 82 [8.8.2.9 KeyM\\_ResultType](#page-81-1) . . . . . . . . . . . . . . . . . . . 82 [8.8.2.10 KeyM\\_CertDataType](#page-82-0) . . . . . . . . . . . . . . . . . . 83 [8.8.3 Client-Server-Interfaces](#page-82-1) . . . . . . . . . . . . . . . . . . . . . 83 [8.8.3.1 KeyM\\_Certificate](#page-82-2) . . . . . . . . . . . . . . . . . . . . 83 [8.8.3.2 KeyMCertificateElement](#page-84-0) . . . . . . . . . . . . . . . . 85 [8.8.3.3 KeyMCryptoKey](#page-86-0) . . . . . . . . . . . . . . . . . . . . . 87 [8.8.3.4 KeyMVerifyCertificateNotification](#page-90-0) . . . . . . . . . . . 91 [8.8.3.5 KeyMServiceCertificate](#page-91-0) . . . . . . . . . . . . . . . . 92 [8.8.3.6 KeyMServiceCertificatetByCertId](#page-92-0) . . . . . . . . . . . 93 [8.8.3.7 KeyMServiceCertificateNotification](#page-93-0) . . . . . . . . . . 94 [8.8.3.8 KeyMCryptoKeyNotification](#page-94-0) . . . . . . . . . . . . . . 95 [8.8.4 Ports](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.8.4.1 KeyM\\_Certificate\\_{KeyMCertificate}](#page-96-1) . . . . . . . . . 97 [8.8.4.2 KeyMServiceCertificateNotification\\_{KeyMCertificate}](#page-96-2) 97

[KeyMCertificateElement }](#page-80-1) . . . . . . . . . . . . . . . 81

[MCertificateElement}](#page-96-3) . . . . . . . . . . . . . . . . . . 97

[10.2.3 KeyMCertificate](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.4 KeyMCertificateElement](#page-124-0) . . . . . . . . . . . . . . . . . . . . . 125 [10.2.5 KeyMCertificateElementVerification](#page-126-0) . . . . . . . . . . . . . . 127 [10.2.6 KeyMCertificateElementRule](#page-128-0) . . . . . . . . . . . . . . . . . . 129 [10.2.7 KeyMCertificateElementCondition](#page-130-0) . . . . . . . . . . . . . . . 131 [10.2.8 KeyMCertificateElementConditionPrimitive](#page-131-0) . . . . . . . . . . 132 [10.2.9 KeyMCertificateElementConditionArray](#page-131-1) . . . . . . . . . . . . 132 [10.2.10 KeyMCertificateElementConditionArrayElement](#page-131-2) . . . . . . . 132 [10.2.11 KeyMCertificateElementConditionCerificateElement](#page-132-0) . . . . . 133 [10.2.12 KeyMCertificateElementConditionSenderReceiver](#page-133-0) . . . . . . 134 [10.2.13 KeyMCryptoKey](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.2.14 KeyMNvmBlock](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . 141 [10.2.15 KeyMSecurityEventRefs](#page-141-0) . . . . . . . . . . . . . . . . . . . . . 142 [10.3 Published Information](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 145

[A Not applicable requirements](#page-145-0) 146

[B History of Specification Items](#page-146-0) 147

7 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[R22-11.](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [B.1.1 Added Specification Items in R23-11](#page-146-2) . . . . . . . . . . . . . . 147 [B.1.2 Changed Specification Items in R23-11](#page-146-3) . . . . . . . . . . . . 147 [B.1.3 Deleted Specification Items in R23-11](#page-147-0) . . . . . . . . . . . . . 148

[B.1 Specification Item History of this document compared to AUTOSAR](#page-146-1)

**Known Limitations**

8 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

None.

<span id="page-8-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module <KeyManager>.

Stack".

the application.

its contents.

<span id="page-8-1"></span>**1.1 Important note**

change in upcoming AUTOSAR releases.

This specification describes the functionality, API and the configuration for the AU-

The AUTOSAR KeyM module consists of two sub modules, the crypto key submodule and the certificate submodule as required by [\[1\]](#page-10-3) "AUTOSAR Requirements on Crypto

The crypto key submodule provides an API and configuration items to introduce or update pre-defined cryptographic key material. It acts as a key client to interpret the provided data from a key server and to create respective key materials. These keys are provided to the crypto service manager. After successful installation of the key material, the application is able to utilize the crypto operations. This allows OEMs to introduce key materials in production or maintenance phase to ECUs separate from

The certificate submodule provides an API and configuration to operate on certificates. It allows to define certificate slots and associate them in a hierarchy as it is used in a PKI. Certificates can be permanently stored like a Root or intermediate certificate(s) so that they can be used to verify a given certificate against a certificate chain. Furthermore, the certificate submodule allows to access certificate elements or to verify

This specification provides skeletons of an API for a Vehicle Key and Certificate Management system. Not all functionalities have been completely specified. This may allow some freedom of interpretation and implementation details. Even though the interfaces have been designed in a generic and flexible way it might be the case that they can

9 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

Abbreviation / Acronym: Description: KeyM Key Manager

PKI Public Key Infrastructure CSR Certificate Signing Request CSM Crypto Service Manager CRL Certificate Revocation List CA Certificate Authority

The glossary below includes acronyms and abbreviations relevant to the <MOD-

OID Object Identifier. A byte array that identifies a certificate

10 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

element or group or list of certificate elements.

ULE\_NAME> module that are not included in the [\[2,](#page-10-4) AUTOSAR glossary].

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Requirements on Crypto Stack

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-5"></span>[3] IEC:The Basic Model, IEC Norm

<span id="page-10-7"></span>[6] Secure Hardware Extension Secure Hardware Extension

<span id="page-10-8"></span>[7] Layered Software Architecture

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-9"></span>[8] Standard X.509

<span id="page-10-4"></span>[2] Glossary

AUTOSAR\_CP\_SRS\_CryptoStack

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-6"></span>[5] Specification of Crypto Service Manager

<https://www.itu.int/rec/T-REC-X.509/en>

<span id="page-10-10"></span>[9] Requirements on Intrusion Detection System

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

General], which is also valid for the Key Management module.

quired specification for the Key and Certificate Management module.

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This specification has no limitations to specific car domains.

The Key Management module shall be used with a Crypto Service Manager and its

12 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Only a single KeyElement (with ID = 1) per CsmKey is currently supported.

<span id="page-11-1"></span>**4.1 Limitations**

underlying modules.

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 Dependencies to Crypto Service Manager**

elements and to verify signatures of certificates, namely:

<span id="page-12-2"></span>**5.2 Dependencies to Non Volatile Memory**

<span id="page-12-3"></span>**5.3 Dependencies to Synchronized Time Base**

The time for certificate validation period is provided by the STBM.

• Key Setting Interface

• Key Extraction Interface

• Key Generation Interface

• Key Derivation Interface

• Key Exchange Interface

• Signature Interface

interfaces to NVM.

• Key Copying Interface

module.

This chapter lists the relations to other modules that are used by the AUTOSAR KeyM

The KeyM module depends on cryptographic algorithms and functions provided by the [\[5\]](#page-10-6) "Csm module". The KeyM module requires API functions to retrieve and set key

The KeyM can be configured to store key material in non volatile memory. This requires

13 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-13-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

horizontal interfaces

<span id="page-13-8"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-13-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-9"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-13-10"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-13-11"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-13-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-13-7"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-13-3"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-13-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

information

the Basis-SW

used in the system

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy

<span id="page-13-5"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_KeyM\\_00043\]](#page-41-2) [\[SWS\\_KeyM\\_00047\]](#page-42-2)

<span id="page-13-6"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_KeyM\\_00064\]](#page-62-2) [\[SWS\\_KeyM\\_00065\]](#page-64-1)

5

14 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

strictly separate error and status

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_KeyM\\_00173\]](#page-35-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00043\]](#page-41-2)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00036\]](#page-36-2)

[\[SWS\\_KeyM\\_91015\]](#page-62-3)

[\[SWS\\_KeyM\\_00147\]](#page-76-3)

[\[SWS\\_KeyM\\_00036\]](#page-36-2)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00074\]](#page-66-4) [\[SWS\\_KeyM\\_00075\]](#page-67-4)

[\[SWS\\_KeyM\\_00049\]](#page-42-3) [\[SWS\\_KeyM\\_00050\]](#page-43-2) [\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00057\]](#page-54-1) [\[SWS\\_KeyM\\_00058\]](#page-55-1) [\[SWS\\_KeyM\\_00059\]](#page-56-1) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00061\]](#page-58-1) [\[SWS\\_KeyM\\_00063\]](#page-60-1) [\[SWS\\_KeyM\\_00064\]](#page-62-2) [\[SWS\\_KeyM\\_00065\]](#page-64-1) [\[SWS\\_KeyM\\_00066\]](#page-65-1) [\[SWS\\_KeyM\\_00067\]](#page-68-2) [\[SWS\\_KeyM\\_00068\]](#page-69-1) [\[SWS\\_KeyM\\_00069\]](#page-70-1) [\[SWS\\_KeyM\\_00070\]](#page-71-1) [\[SWS\\_KeyM\\_00071\]](#page-72-1) [\[SWS\\_KeyM\\_00072\]](#page-73-2) [\[SWS\\_KeyM\\_00073\]](#page-76-2) [\[SWS\\_KeyM\\_00074\]](#page-66-4) [\[SWS\\_KeyM\\_00075\]](#page-67-4) [\[SWS\\_KeyM\\_00077\]](#page-73-3) [\[SWS\\_KeyM\\_00079\]](#page-74-1) [\[SWS\\_KeyM\\_00081\]](#page-75-1) [\[SWS\\_KeyM\\_00147\]](#page-76-3) [\[SWS\\_KeyM\\_91014\]](#page-61-1)

[\[SWS\\_KeyM\\_00073\]](#page-76-2) [\[SWS\\_KeyM\\_00077\]](#page-73-3) [\[SWS\\_KeyM\\_00079\]](#page-74-1) [\[SWS\\_KeyM\\_00081\]](#page-75-1)

<span id="page-13-1"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_KeyM\\_00171\]](#page-35-1) [\[SWS\\_KeyM\\_00172\]](#page-35-2)

4

[\[SWS\\_KeyM\\_00157\]](#page-38-4)

[\[SWS\\_KeyM\\_00144\]](#page-37-5)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00043\]](#page-41-2)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00040\]](#page-40-3)

[\[SWS\\_KeyM\\_00037\]](#page-38-5)

[\[SWS\\_KeyM\\_00037\]](#page-38-5)

[\[SWS\\_KeyM\\_00157\]](#page-38-4)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00049\]](#page-42-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00050\]](#page-43-2) [\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00056\]](#page-50-2) [\[SWS\\_KeyM\\_00057\]](#page-54-1) [\[SWS\\_KeyM\\_00058\]](#page-55-1) [\[SWS\\_KeyM\\_00059\]](#page-56-1) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00061\]](#page-58-1) [\[SWS\\_KeyM\\_00063\]](#page-60-1) [\[SWS\\_KeyM\\_00064\]](#page-62-2) [\[SWS\\_KeyM\\_00065\]](#page-64-1) [\[SWS\\_KeyM\\_00066\]](#page-65-1) [\[SWS\\_KeyM\\_00067\]](#page-68-2) [\[SWS\\_KeyM\\_00068\]](#page-69-1) [\[SWS\\_KeyM\\_00069\]](#page-70-1) [\[SWS\\_KeyM\\_00070\]](#page-71-1) [\[SWS\\_KeyM\\_00071\]](#page-72-1) [\[SWS\\_KeyM\\_91014\]](#page-61-1) [\[SWS\\_KeyM\\_91015\]](#page-62-3)

[\[SWS\\_KeyM\\_00036\]](#page-36-2) [\[SWS\\_KeyM\\_00078\]](#page-68-3)

[\[SWS\\_KeyM\\_00036\]](#page-36-2) [\[SWS\\_KeyM\\_00078\]](#page-68-3)

**Requirement Description Satisfied by**

pre-compile configuration

development errors.

methods to map objects

Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules

<span id="page-14-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_KeyM\\_00036\]](#page-36-2)

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

instances of BSW modules shall be

5

15 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

a module specific types

<span id="page-14-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-14-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-14-12"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific

<span id="page-14-11"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-14-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-0"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-14-4"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-14-5"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-14-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-14-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-14-14"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-14-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-14-15"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

implementation

<span id="page-14-13"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-14-8"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

description

they require

detecting an error

post-build configuration

[\[SWS\\_KeyM\\_00043\]](#page-41-2) [\[SWS\\_KeyM\\_00158\]](#page-41-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

5

16 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[\[SWS\\_KeyM\\_00159\]](#page-90-1) [\[SWS\\_KeyM\\_91021\]](#page-94-1)

4

**Requirement Description Satisfied by**

configuration structure as single

initialized shall be configurable

SW-C shall report error events only after the Dem is fully operational.

parameter is implemented as const it should be placed into a separate

information is done within the Dem

processing functions for read/receive and write/transmit data path

requirements from other modules

Application Software shall return a

<span id="page-15-11"></span><span id="page-15-10"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_KeyM\\_00174\]](#page-145-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_KeyM\\_00174\]](#page-145-1)

> parameter of category DATA\_ REFERENCE shall be available.

to harmonize BSW Modules

software components shall be invoked by the Basis SW

<span id="page-15-14"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_KeyM\\_00174\]](#page-145-1)

execute a service offered by a BSW module in different partitions

shall satisfy all interfaces requested

shall have unique requirement Id /

production errors and extended

by the generic module

template shall provide means to model the defined trigger conditions

of schedulable objects

<span id="page-15-0"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-15-2"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-15-3"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-15-4"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-15-5"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-15-6"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-15-8"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-15-7"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-15-9"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-15-12"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-15-1"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-15-15"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-15-16"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-15-17"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces

number

<span id="page-15-18"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

<span id="page-15-19"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-15-20"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-15-13"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order

Std\_ReturnType

4

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00146\]](#page-37-6)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00049\]](#page-42-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00061\]](#page-58-1)

[\[SWS\\_KeyM\\_00144\]](#page-37-5)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00050\]](#page-43-2) [\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00056\]](#page-50-2) [\[SWS\\_KeyM\\_00057\]](#page-54-1) [\[SWS\\_KeyM\\_00058\]](#page-55-1) [\[SWS\\_KeyM\\_00059\]](#page-56-1) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00061\]](#page-58-1) [\[SWS\\_KeyM\\_00063\]](#page-60-1) [\[SWS\\_KeyM\\_00064\]](#page-62-2) [\[SWS\\_KeyM\\_00066\]](#page-65-1) [\[SWS\\_KeyM\\_91014\]](#page-61-1) [\[SWS\\_KeyM\\_91015\]](#page-62-3)

[\[SWS\\_KeyM\\_00043\]](#page-41-2) [\[SWS\\_KeyM\\_00057\]](#page-54-1)

[\[SWS\\_KeyM\\_00050\]](#page-43-2) [\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00056\]](#page-50-2)

[\[SWS\\_KeyM\\_00041\]](#page-82-3) [\[SWS\\_KeyM\\_91000\]](#page-79-2) [\[SWS\\_KeyM\\_91004\]](#page-80-2) [\[SWS\\_KeyM\\_91012\]](#page-81-2)

[\[SWS\\_KeyM\\_00001\]](#page-22-2) [\[SWS\\_KeyM\\_00002\]](#page-22-3)

[\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00091\]](#page-45-2)

**Requirement Description Satisfied by**

of production errors - the ability to heal from previously detected

errors with the same root cause.

errors shall follow a naming rule

types shall be passed as a value.

shall be passed as a reference to a

be passed as a reference to the constant array base type

The crypto stack shall be able to incorporate modules of the crypto

Each primitive of the CRYIF shall belong to exactly one service of the

The Crypto Stack shall provide scalability for the cryptographic

The Crypto Stack shall allow static configuration of keys used for

The Crypto Stack shall support reentrancy for all crypto services

The Crypto Stack shall conceal symmetric keys from the users of

5

17 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-16-16"></span><span id="page-16-8"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_KeyM\\_00174\]](#page-145-1) **[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_KeyM\\_00074\]](#page-66-4)

<span id="page-16-14"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection

<span id="page-16-15"></span>**[SRS\_BSW\_00472]** Avoid detection of two production

<span id="page-16-17"></span>**[SRS\_BSW\_00479]** Interfaces for handling request from external devices

<span id="page-16-2"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-16-18"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-16-19"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-16-4"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-16-5"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and enum

<span id="page-16-3"></span>**[SRS\_BSW\_00485]** Input parameters of structure type

<span id="page-16-6"></span>**[SRS\_BSW\_00486]** Input parameters of array type shall

<span id="page-16-1"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-16-9"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with a

library

CSM

features

cryptographic jobs

crypto services

<span id="page-16-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-12"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-13"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-7"></span>**[SRS\_CryptoStack\_-**

**00003]**

**00006]**

**00007]**

**00008]**

**00009]**

**00010]**

constant structure

follow a naming rule

pointer datatype

follow a naming rule

alignments internally

production errors

4

[\[SWS\\_KeyM\\_00302\]](#page-39-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00108\]](#page-50-3)

[\[SWS\\_KeyM\\_00182\]](#page-52-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00100\]](#page-46-0)

[\[SWS\\_KeyM\\_00086\]](#page-43-4)

[\[SWS\\_KeyM\\_00139\]](#page-57-2)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00113\]](#page-52-0) [\[SWS\\_KeyM\\_00136\]](#page-65-2)

[\[SWS\\_KeyM\\_00089\]](#page-44-2) [\[SWS\\_KeyM\\_00091\]](#page-45-2)

[\[SWS\\_KeyM\\_00003\]](#page-23-2) [\[SWS\\_KeyM\\_00004\]](#page-23-3) [\[SWS\\_KeyM\\_00005\]](#page-23-4) [\[SWS\\_KeyM\\_00085\]](#page-43-3)

[\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00052\]](#page-45-1)

[\[SWS\\_KeyM\\_00045\]](#page-41-4) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00134\]](#page-65-3) [\[SWS\\_KeyM\\_00135\]](#page-58-2)

[\[SWS\\_KeyM\\_00001\]](#page-22-2) [\[SWS\\_KeyM\\_00002\]](#page-22-3) [\[SWS\\_KeyM\\_00007\]](#page-23-1) [\[SWS\\_KeyM\\_00010\]](#page-24-0)

**Requirement Description Satisfied by**

configuration

The Crypto Stack shall conceal asymmetric private keys from the users of Crypto services

The modules of the crypto stack shall support only pre-compile time

The Crypto Interface shall have an interface to the static configuration information of the Crypto Driver

Channels mapped to different Crypto Driver Objects shall be uniquely configurable in Crypto Interface

The Crypto Stack shall identify random number generation as a cryptographic primitive which can be

The Crypto Stack shall identify symmetric encryption/decryption as a cryptographic primitive which can be

The Crypto Stack shall identify asymmetric encryption/decryption as a cryptographic primitive which can

The Crypto Stack shall identify asymmetric signature generation/ verification as a cryptographic primitive which can be requested to a

The Crypto Stack shall identify MAC generation/verification as a cryptographic primitive which can be

The Crypto Stack shall identify hash calculation as a cryptographic primitive which can be requested to a

The Crypto Stack shall provide an interface for the generation of

The Crypto Stack shall provide an interface for the generation of

The Crypto Stack shall provide an interface for key exchange

The Crypto Stack shall provide an interface for key wrapping/extraction

The Crypto Stack shall provide an interface for parsing certificates

The Crypto Interface shall report detected development errors to the

5

18 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

requested to a driver

requested to a driver

be requested to a driver

requested to a driver

driver

driver

asymmetric keys

symmetric keys

mechanisms

mechanisms

Default Error Tracer

<span id="page-17-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-12"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-13"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-14"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-15"></span>**[SRS\_CryptoStack\_-**

**00011]**

**00013]**

**00014]**

**00015]**

**00019]**

**00020]**

**00021]**

**00022]**

**00023]**

**00024]**

**00026]**

**00027]**

**00028]**

**00029]**

**00031]**

**00034]**

4

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00021\]](#page-30-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_91003\]](#page-80-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00036\]](#page-36-2) [\[SWS\\_KeyM\\_00155\]](#page-46-1)

[\[SWS\\_KeyM\\_00037\]](#page-38-5) [\[SWS\\_KeyM\\_00044\]](#page-41-5) [\[SWS\\_KeyM\\_00078\]](#page-68-3) [\[SWS\\_KeyM\\_00144\]](#page-37-5) [\[SWS\\_KeyM\\_00145\]](#page-37-7) [\[SWS\\_KeyM\\_00146\]](#page-37-6)

[\[SWS\\_KeyM\\_00160\]](#page-96-4) [\[SWS\\_KeyM\\_00161\]](#page-98-3) [\[SWS\\_KeyM\\_00162\]](#page-96-5) [\[SWS\\_KeyM\\_00163\]](#page-97-2) [\[SWS\\_KeyM\\_00164\]](#page-97-3) [\[SWS\\_KeyM\\_91009\]](#page-98-4) [\[SWS\\_KeyM\\_91019\]](#page-98-5) [\[SWS\\_KeyM\\_91020\]](#page-96-6)

[\[SWS\\_KeyM\\_00160\]](#page-96-4) [\[SWS\\_KeyM\\_00161\]](#page-98-3) [\[SWS\\_KeyM\\_00162\]](#page-96-5) [\[SWS\\_KeyM\\_00163\]](#page-97-2) [\[SWS\\_KeyM\\_00164\]](#page-97-3) [\[SWS\\_KeyM\\_91009\]](#page-98-4) [\[SWS\\_KeyM\\_91019\]](#page-98-5) [\[SWS\\_KeyM\\_91020\]](#page-96-6)

[\[SWS\\_KeyM\\_00113\]](#page-52-0) [\[SWS\\_KeyM\\_00182\]](#page-52-1)

**Requirement Description Satisfied by**

layers

Software

required

selected

selected services

between error types

Default Error Tracer

The Crypto Driver shall allow static configuration of Crypto Driver Objects

The Crypto Stack shall support detection of invalid keys

The Crypto Interface shall be the interface layer between the

underlying crypto driver(s) and upper

The Crypto Interface implementation and interface shall be independent from underlying Crypto Hardware or

(synchronous or asynchronous) of a CSM service shall be defined by

The set of cryptographic services provided by the CSM shall be defined

The CSM module specification shall specify which other modules are

The CSM module specification shall specify the interface and behavior of the callback function, if the

asynchronous job processing mode is

The CSM module shall use the streaming approach for some

The CSM module shall distinguish

The CSM module shall provide an abstraction layer which offers a standardized interface to higher software layers to access cryptographic algorithms

The CSM module shall be located in the AUTOSAR service layer

The CSM shall provide an interface to

The configuration files of the crypto stack modules shall be readable for

5

19 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

The Crypto Driver module shall strictly separate error and status

be accessible via the RTE

The CSM shall provide one Provide–Port for each configuration

human beings

information

The CSM module shall report detected development errors to the

The job processing mode

static configuration

by static configuration

<span id="page-18-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-12"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-13"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-14"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-15"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-16"></span>**[SRS\_CryptoStack\_-**

**00036]**

**00061]**

**00075]**

**00076]**

**00079]**

**00080]**

**00081]**

**00082]**

**00084]**

**00086]**

**00087]**

**00088]**

**00089]**

**00090]**

**00091]**

**00094]**

**00095]**

[\[SWS\\_KeyM\\_00009\]](#page-24-1) [\[SWS\\_KeyM\\_00040\]](#page-40-3) [\[SWS\\_KeyM\\_00082\]](#page-82-4) [\[SWS\\_KeyM\\_00083\]](#page-84-1) [\[SWS\\_KeyM\\_00084\]](#page-86-1) [\[SWS\\_KeyM\\_00085\]](#page-43-3) [\[SWS\\_KeyM\\_00086\]](#page-43-4) [\[SWS\\_KeyM\\_00090\]](#page-44-3) [\[SWS\\_KeyM\\_00099\]](#page-46-2) [\[SWS\\_KeyM\\_00104\]](#page-48-0) [\[SWS\\_KeyM\\_00116\]](#page-55-2) [\[SWS\\_KeyM\\_00117\]](#page-56-2) [\[SWS\\_KeyM\\_00119\]](#page-56-3) [\[SWS\\_KeyM\\_00121\]](#page-58-3) [\[SWS\\_KeyM\\_00125\]](#page-59-0) [\[SWS\\_KeyM\\_00128\]](#page-63-0) [\[SWS\\_KeyM\\_00132\]](#page-65-4) [\[SWS\\_KeyM\\_00141\]](#page-55-3) [\[SWS\\_KeyM\\_00155\]](#page-46-1) [\[SWS\\_KeyM\\_00166\]](#page-55-4)

[\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00057\]](#page-54-1) [\[SWS\\_KeyM\\_00058\]](#page-55-1) [\[SWS\\_KeyM\\_00063\]](#page-60-1) [\[SWS\\_KeyM\\_00064\]](#page-62-2) [\[SWS\\_KeyM\\_00065\]](#page-64-1) [\[SWS\\_KeyM\\_00066\]](#page-65-1) [\[SWS\\_KeyM\\_00067\]](#page-68-2) [\[SWS\\_KeyM\\_00068\]](#page-69-1) [\[SWS\\_KeyM\\_00069\]](#page-70-1) [\[SWS\\_KeyM\\_00070\]](#page-71-1) [\[SWS\\_KeyM\\_00071\]](#page-72-1) [\[SWS\\_KeyM\\_00072\]](#page-73-2) [\[SWS\\_KeyM\\_00073\]](#page-76-2) [\[SWS\\_KeyM\\_00075\]](#page-67-4) [\[SWS\\_KeyM\\_00077\]](#page-73-3) [\[SWS\\_KeyM\\_00079\]](#page-74-1) [\[SWS\\_KeyM\\_00081\]](#page-75-1) [\[SWS\\_KeyM\\_00147\]](#page-76-3) [\[SWS\\_KeyM\\_91014\]](#page-61-1)

[\[SWS\\_KeyM\\_00056\]](#page-50-2) [\[SWS\\_KeyM\\_00059\]](#page-56-1) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00061\]](#page-58-1) [\[SWS\\_KeyM\\_00094\]](#page-47-2) [\[SWS\\_KeyM\\_00109\]](#page-50-4) [\[SWS\\_KeyM\\_00120\]](#page-58-4) [\[SWS\\_KeyM\\_00124\]](#page-59-1) [\[SWS\\_KeyM\\_00149\]](#page-54-2) [\[SWS\\_KeyM\\_00151\]](#page-75-2)

[\[SWS\\_KeyM\\_00013\]](#page-24-2) [\[SWS\\_KeyM\\_00091\]](#page-45-2)

[\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00056\]](#page-50-2) [\[SWS\\_KeyM\\_00059\]](#page-56-1) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00061\]](#page-58-1) [\[SWS\\_KeyM\\_00073\]](#page-76-2) [\[SWS\\_KeyM\\_00074\]](#page-66-4) [\[SWS\\_KeyM\\_00077\]](#page-73-3) [\[SWS\\_KeyM\\_00079\]](#page-74-1) [\[SWS\\_KeyM\\_00080\]](#page-74-2) [\[SWS\\_KeyM\\_00081\]](#page-75-1) [\[SWS\\_KeyM\\_00095\]](#page-47-3) [\[SWS\\_KeyM\\_00105\]](#page-48-1) [\[SWS\\_KeyM\\_00109\]](#page-50-4) [\[SWS\\_KeyM\\_00119\]](#page-56-3) [\[SWS\\_KeyM\\_00120\]](#page-58-4) [\[SWS\\_KeyM\\_00124\]](#page-59-1) [\[SWS\\_KeyM\\_00149\]](#page-54-2) [\[SWS\\_KeyM\\_00150\]](#page-74-3) [\[SWS\\_KeyM\\_00151\]](#page-75-2) [\[SWS\\_KeyM\\_00152\]](#page-76-4) [\[SWS\\_KeyM\\_00153\]](#page-77-4) [\[SWS\\_KeyM\\_00156\]](#page-47-4) [\[SWS\\_KeyM\\_00159\]](#page-90-1) [\[SWS\\_KeyM\\_91008\]](#page-81-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_91015\]](#page-62-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00003\]](#page-23-2)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_91021\]](#page-94-1)

5

20 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Synchronous Job Processing [\[SWS\\_KeyM\\_00047\]](#page-42-2) [\[SWS\\_KeyM\\_00050\]](#page-43-2)

Asynchronous Job Processing [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00054\]](#page-49-1)

4

**Requirement Description Satisfied by**

the API

The CSM module shall not return specific development error codes via

The CSM shall check passed API

The Crypto Driver shall provide access to all cryptographic algorithms

The priority of a user and its crypto jobs shall be defined by static

The Crypto Stack shall provide an interface for the derivation of

Crypto Interface keys mapped to different Crypto Driver Keys shall be uniquely configurable in the Crypto

The Crypto Stack shall only allow

Key manager operation shall either run synchronously or asynchronously.

configuration

symmetric keys

unique key identifiers

Interface

supported by the hardware

parameters for validity

<span id="page-19-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-19-4"></span>**[SRS\_CryptoStack\_-**

**00096]**

**00097]**

**00098]**

**00100]**

**00101]**

**00102]**

**00103]**

**00104]**

**00105]**

**00106]**

[\[SWS\\_KeyM\\_00012\]](#page-24-3) [\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00053\]](#page-47-1) [\[SWS\\_KeyM\\_00055\]](#page-39-4) [\[SWS\\_KeyM\\_00087\]](#page-43-5) [\[SWS\\_KeyM\\_00089\]](#page-44-2) [\[SWS\\_KeyM\\_00092\]](#page-46-3) [\[SWS\\_KeyM\\_00093\]](#page-71-2) [\[SWS\\_KeyM\\_00095\]](#page-47-3) [\[SWS\\_KeyM\\_00096\]](#page-71-3) [\[SWS\\_KeyM\\_00097\]](#page-70-2) [\[SWS\\_KeyM\\_00099\]](#page-46-2) [\[SWS\\_KeyM\\_00100\]](#page-46-0) [\[SWS\\_KeyM\\_00101\]](#page-46-4) [\[SWS\\_KeyM\\_00102\]](#page-47-5) [\[SWS\\_KeyM\\_00103\]](#page-48-2) [\[SWS\\_KeyM\\_00104\]](#page-48-0)

[\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00089\]](#page-44-2)

[\[SWS\\_KeyM\\_00011\]](#page-24-4) [\[SWS\\_KeyM\\_00051\]](#page-44-1)

[\[SWS\\_KeyM\\_00022\]](#page-27-1) [\[SWS\\_KeyM\\_00024\]](#page-28-1) [\[SWS\\_KeyM\\_00027\]](#page-31-0) [\[SWS\\_KeyM\\_00028\]](#page-32-0) [\[SWS\\_KeyM\\_00029\]](#page-32-1) [\[SWS\\_KeyM\\_00030\]](#page-32-2) [\[SWS\\_KeyM\\_00031\]](#page-32-3) [\[SWS\\_KeyM\\_00032\]](#page-33-0) [\[SWS\\_KeyM\\_00033\]](#page-33-1) [\[SWS\\_KeyM\\_00034\]](#page-33-2) [\[SWS\\_KeyM\\_00035\]](#page-33-3) [\[SWS\\_KeyM\\_00045\]](#page-41-4) [\[SWS\\_KeyM\\_00059\]](#page-56-1) [\[SWS\\_KeyM\\_00060\]](#page-57-1) [\[SWS\\_KeyM\\_00110\]](#page-52-2) [\[SWS\\_KeyM\\_00111\]](#page-52-3) [\[SWS\\_KeyM\\_00112\]](#page-52-4) [\[SWS\\_KeyM\\_00113\]](#page-52-0) [\[SWS\\_KeyM\\_00114\]](#page-53-0) [\[SWS\\_KeyM\\_00115\]](#page-54-3) [\[SWS\\_KeyM\\_00118\]](#page-56-4) [\[SWS\\_KeyM\\_00135\]](#page-58-2) [\[SWS\\_KeyM\\_00139\]](#page-57-2) [\[SWS\\_KeyM\\_00168\]](#page-31-1) [\[SWS\\_KeyM\\_00169\]](#page-32-4) [\[SWS\\_KeyM\\_00182\]](#page-52-1) [\[SWS\\_KeyM\\_91000\]](#page-79-2) [\[SWS\\_KeyM\\_91003\]](#page-80-3)

[\[SWS\\_KeyM\\_00041\]](#page-82-3) [\[SWS\\_KeyM\\_00042\]](#page-39-5) [\[SWS\\_KeyM\\_00058\]](#page-55-1) [\[SWS\\_KeyM\\_00117\]](#page-56-2) [\[SWS\\_KeyM\\_00127\]](#page-60-2) [\[SWS\\_KeyM\\_00128\]](#page-63-0) [\[SWS\\_KeyM\\_00129\]](#page-63-1) [\[SWS\\_KeyM\\_00130\]](#page-64-2) [\[SWS\\_KeyM\\_00131\]](#page-64-3) [\[SWS\\_KeyM\\_00132\]](#page-65-4) [\[SWS\\_KeyM\\_00148\]](#page-64-4) [\[SWS\\_KeyM\\_00175\]](#page-29-0) [\[SWS\\_KeyM\\_00300\]](#page-78-2) [\[SWS\\_KeyM\\_00301\]](#page-78-3) [\[SWS\\_KeyM\\_91004\]](#page-80-2) [\[SWS\\_KeyM\\_91011\]](#page-40-4)

[\[SWS\\_KeyM\\_00013\]](#page-24-2) [\[SWS\\_KeyM\\_00052\]](#page-45-1) [\[SWS\\_KeyM\\_00091\]](#page-45-2) [\[SWS\\_KeyM\\_91012\]](#page-81-2)

[\[SWS\\_KeyM\\_00046\]](#page-41-6) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00071\]](#page-72-1) [\[SWS\\_KeyM\\_00154\]](#page-45-3)

[\[SWS\\_KeyM\\_00006\]](#page-23-5) [\[SWS\\_KeyM\\_00011\]](#page-24-4) [\[SWS\\_KeyM\\_00038\]](#page-77-5) [\[SWS\\_KeyM\\_00039\]](#page-79-3) [\[SWS\\_KeyM\\_00068\]](#page-69-1) [\[SWS\\_KeyM\\_00088\]](#page-43-6) [\[SWS\\_KeyM\\_00089\]](#page-44-2) [\[SWS\\_KeyM\\_00133\]](#page-65-5) [\[SWS\\_KeyM\\_00134\]](#page-65-3) [\[SWS\\_KeyM\\_00136\]](#page-65-2) [\[SWS\\_KeyM\\_00137\]](#page-65-6) [\[SWS\\_KeyM\\_00138\]](#page-66-5) [\[SWS\\_KeyM\\_00140\]](#page-66-6) [\[SWS\\_KeyM\\_00141\]](#page-55-3) [\[SWS\\_KeyM\\_00167\]](#page-31-2) [\[SWS\\_KeyM\\_00176\]](#page-34-2) [\[SWS\\_KeyM\\_00177\]](#page-34-3) [\[SWS\\_KeyM\\_00178\]](#page-34-4) [\[SWS\\_KeyM\\_00181\]](#page-53-1) [\[SWS\\_KeyM\\_00731\]](#page-30-2) [\[SWS\\_KeyM\\_91000\]](#page-79-2) [\[SWS\\_KeyM\\_91003\]](#page-80-3) [\[SWS\\_KeyM\\_91004\]](#page-80-2) [\[SWS\\_KeyM\\_91012\]](#page-81-2)

[\[SWS\\_KeyM\\_00051\]](#page-44-1) [\[SWS\\_KeyM\\_00052\]](#page-45-1)

[\[SWS\\_KeyM\\_00156\]](#page-47-4)

[\[SWS\\_KeyM\\_00011\]](#page-24-4)

[\[SWS\\_KeyM\\_00096\]](#page-71-3)

4

**Requirement Description Satisfied by**

Key manager shall be able to negotiate a shared secret by exchanging messages with other

Key manager shall be able to manage derivation of key material

The KeyM module shall support on-board generated keys

The KeyM module shall support verification of certificates based on

The KeyM module shall support retrieving arbitrary elements of a

Keys in the crypto stack can be

Crypto driver shall place keys into

KeyM shall be highly configurable to support different OEM use cases

Keys shall use a default value if

5

21 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

configured

uniquely identified

specific key slots

from a common secret

configured rules

certificate

ECUs

Key manager shall provide interfaces to generate or update key material.

<span id="page-20-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-20-9"></span>**[SRS\_CryptoStack\_-**

**00107]**

**00108]**

**00109]**

**00110]**

**00111]**

**00112]**

**00113]**

**00114]**

**00115]**

**00116]**

[\[SWS\\_KeyM\\_00023\]](#page-27-2) [\[SWS\\_KeyM\\_00026\]](#page-31-3) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00071\]](#page-72-1)

[\[SWS\\_KeyM\\_00008\]](#page-23-6) [\[SWS\\_KeyM\\_00011\]](#page-24-4) [\[SWS\\_KeyM\\_00014\]](#page-24-5) [\[SWS\\_KeyM\\_00016\]](#page-25-0) [\[SWS\\_KeyM\\_00017\]](#page-25-1) [\[SWS\\_KeyM\\_00018\]](#page-25-2) [\[SWS\\_KeyM\\_00019\]](#page-25-3) [\[SWS\\_KeyM\\_00022\]](#page-27-1) [\[SWS\\_KeyM\\_00023\]](#page-27-2) [\[SWS\\_KeyM\\_00037\]](#page-38-5) [\[SWS\\_KeyM\\_00046\]](#page-41-6) [\[SWS\\_KeyM\\_00076\]](#page-67-5) [\[SWS\\_KeyM\\_00078\]](#page-68-3) [\[SWS\\_KeyM\\_00098\]](#page-46-5) [\[SWS\\_KeyM\\_00123\]](#page-57-3) [\[SWS\\_KeyM\\_00126\]](#page-59-2) [\[SWS\\_KeyM\\_00166\]](#page-55-4) [\[SWS\\_KeyM\\_00170\]](#page-33-4)

[\[SWS\\_KeyM\\_00009\]](#page-24-1) [\[SWS\\_KeyM\\_00015\]](#page-25-4) [\[SWS\\_KeyM\\_00019\]](#page-25-3) [\[SWS\\_KeyM\\_00020\]](#page-25-5) [\[SWS\\_KeyM\\_00054\]](#page-49-1) [\[SWS\\_KeyM\\_00107\]](#page-50-5)

[\[SWS\\_KeyM\\_00025\]](#page-29-1) [\[SWS\\_KeyM\\_00047\]](#page-42-2) [\[SWS\\_KeyM\\_00048\]](#page-42-4) [\[SWS\\_KeyM\\_00106\]](#page-49-2)

[\[SWS\\_KeyM\\_00037\]](#page-38-5) [\[SWS\\_KeyM\\_00078\]](#page-68-3)

[\[SWS\\_KeyM\\_00176\]](#page-34-2) [\[SWS\\_KeyM\\_00177\]](#page-34-3) [\[SWS\\_KeyM\\_00178\]](#page-34-4) [\[SWS\\_KeyM\\_00181\]](#page-53-1)

[\[SWS\\_KeyM\\_00098\]](#page-46-5)

[\[SWS\\_KeyM\\_00108\]](#page-50-3)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

[\[SWS\\_KeyM\\_00174\]](#page-145-1)

4

**Requirement Description Satisfied by**

empty or corrupted

either in NVM or CSM

programmed correctly

operation

and X.509.

Keys shall not be used if they are

Key material shall be securely stored

Provide a proof that the key has been

Cleanup all key material on shutdown

Log security events reported by basic software modules and SWC

Allow authorized users to read SEM data via diagnostic interfaces

AUTOSAR certificate handler shall support the certificate formats CVC

Configure security event properties [\[SWS\\_KeyM\\_00174\]](#page-145-1)

**Table 6.1: RequirementsTracing**

22 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-21-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-21-4"></span>**[SRS\_CryptoStack\_-**

**00117]**

**00118]**

**00119]**

**00120]**

**00122]**

**00123]**

**00124]**

**00125]**

<span id="page-22-0"></span>**7 Functional specification**

**Figure 7.1: AUTOSAR layered view with KEYM.**

The Key Management module can roughly be divided into two parts: the crypto key sub module and the certificate sub module. The crypto key sub module is mainly used to interact with a key provisioning entity (key master) that initiates the generation or provides key material directly. These keys are assigned to crypto keys of the CSM and stored in dedicated NVM blocks or can be stored as keys of the respective crypto driver. The certificate sub module allows to configure certificates of a chain, providing interfaces to store and verify them. The public key contained in a certificate can further

<span id="page-22-2"></span>**[SWS\_KeyM\_00001]** dThe crypto key sub module of the Key Manager shall be completely disabled if KeyMCryptoKeyManagerEnabled is set to FALSE. No function shall be available, and no resources shall be allocated in this case that is not needed for

<span id="page-22-3"></span>**[SWS\_KeyM\_00002]** dThe support of the certificate sub module within the Key Manager shall be completely disabled if KeyMCertificateManagerEnabled is set to FALSE. No function shall be available and no resources shall be allocated in this case that is associated to certificate operations.c*[\(SRS\\_CryptoStack\\_00013,](#page-17-0) [SRS\\_CryptoStack\\_-](#page-16-0)*

The crypto key submodule is used to initialize, update and maintain cryptographic key material for an ECU. One use case is the provision of keys for the secured on-board communication that need to be distributed to the involved ECUs. These keys should

23 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

be assigned to CSM keys so that they can be used by crypto jobs.

*[00007\)](#page-16-0)*

<span id="page-22-1"></span>**7.1 Crypto key submodule**

other operation.c*[\(SRS\\_CryptoStack\\_00013,](#page-17-0) [SRS\\_CryptoStack\\_00007\)](#page-16-0)*

be provided to CSM keys which are assigned to crypto jobs that are used for authentication of Secured I-PDUs. It is therefore crucial from a modelling aspect to assign the keys provided by the key master to the CSM keys and jobs used for the respective Secured-I PDUs. This is an overall task in a vehicle and affects several ECUs in the same way. It is one purpose of the crypto key submodule to support this operation.

The key master can either be located directly in the vehicle to coordinate the key generation internally, e.g. as a particular ECU. It is also possible to use a backend system in the cloud that generates the key material and provides the necessary data in a secure way to the ECUs. Usually diagnostic commands are used for the communication,

<span id="page-23-2"></span>**[SWS\_KeyM\_00003]** dThe crypto key submodule can be configured to perform crypto key operation in a session like manner. In this way, key operation such as KeyM\_ Prepare() or KeyM\_Update() are only accepted during an open session.c*[\(SRS\\_Cryp-](#page-17-1)*

<span id="page-23-3"></span>**[SWS\_KeyM\_00004]** dA session is started by a call to KeyM\_Start(). Afterwards key operations can be performed until the session is closed with a call to the function Key

<span id="page-23-4"></span>**[SWS\_KeyM\_00005]** dBy default, the KeyM\_Start() function will not consider any input data or length information and will not provide any output data nor will the output data

<span id="page-23-5"></span>**[SWS\_KeyM\_00006]** dOptionally, a key handler can be called if the configuration option KeyMCryptoKeyHandlerStartFinalizeEnabled is set to TRUE. The KeyM\_Start() function will call in turn the KeyM\_KH\_Start() function with the same parameter of Key M\_Start(). The return value of KeyM\_KH\_Start() will be used as the return value of Key

The KeyM\_KH\_Start() function can perform OEM specific checks like signature verification of any input data to prove the authenticity for a key management operation.

Note: The definition of KeyMCryptoKeyHandlerStartFinalizeEnabled has only effect if

<span id="page-23-1"></span>**[SWS\_KeyM\_00007]** dIf the configuration option KeyMCryptoKeyStartFinalizeFunction Enabled is set to FALSE, the function KeyM\_Start() and KeyM\_Finalize() are not provided by the Key Management module. A key update operation can then be performed

<span id="page-23-6"></span>**[SWS\_KeyM\_00008]** dA session is closed by a call to KeyM\_Finalize(). During the call, all keys that were updated within the session will be set to valid by calling Csm\_Key

24 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE.

directly or indirectly, between the key master and the crypto key sub module.

<span id="page-23-0"></span>**7.1.1 General behavior**

*[toStack\\_00028,](#page-17-1) [SRS\\_CryptoStack\\_00103\)](#page-19-0)*

M\_Finalize().c*[\(SRS\\_CryptoStack\\_00028\)](#page-17-1)*

M\_Start().c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

at any time.c*[\(SRS\\_CryptoStack\\_00013\)](#page-17-0)*

Rationale:

length be changed.c*[\(SRS\\_CryptoStack\\_00028\)](#page-17-1)*

SetValid(). After the function has been completed its operation, no further key update

<span id="page-24-1"></span>**[SWS\_KeyM\_00009]** dThe function KeyM\_Finalize() will return E\_OK if all keys have been validated successfully. If at least one key could not be validated successfully, the function shall return E\_NOT\_OK. Nevertheless, all keys shall be validated that have been updated and the operation shall not be aborted if one key validation has failed.c

<span id="page-24-0"></span>**[SWS\_KeyM\_00010]** dIf the configuration option KeyMCryptoKeyPrepareFunctionEnabled is set to TRUE the function KeyM\_Prepare() is provided. This function has currently no functional behavior. If the configuration option is set to FALSE, the functional

<span id="page-24-4"></span>**[SWS\_KeyM\_00011]** dIf the configuration option KeyMCryptoKeyHandlerPrepareEnabled is set to TRUE, then a call to KeyM\_Prepare() will in turn passed on to KeyM\_KH\_Prepare() and the arguments and return value will be passed accordingly.c*[\(SRS\\_CryptoStack\\_00108,](#page-20-1) [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_-](#page-21-0)*

The intention is to call KeyM\_Prepare() once at the beginning after the key update session has been initiated. The calling diagnostic service can provide specific data to the key handler which is needed to perform the following key update operation. For example, it could be used to extract crypto driver specific information needed by the key master which is extracted from the (SHE-)hardware and provided in the output buffer back again. Or it can initiate an OEM specific key negotiation process with results that are later on necessary for the key update process. Another possibility would be, that a (encrypted) common key is provided by the key master during preparation. The specific key handler is able to (decrypt and) store the key in the CSM. This results in a common key that is assigned to a CSM key and can further be used to derive other

<span id="page-24-3"></span>**[SWS\_KeyM\_00012]** dA key update is triggered by a call to KeyM\_Update(), typically

<span id="page-24-2"></span>**[SWS\_KeyM\_00013]** dIf KeyM\_Update() is called and KeyMCryptoKeyHandlerUpdateEnabled is set to FALSE and keyNameLength is greater than 0, the crypto key submodule shall search for the key name configured in KeyMCryptoKey/KeyMCryptoKey Name. If the key name is not found, the function shall return KEYM\_E\_PARAMETER\_ MISMATCH. If found, the function shall trigger the key update operation.c*[\(SRS\\_Cryp-](#page-20-4)*

<span id="page-24-5"></span>**[SWS\_KeyM\_00014]** dIf KeyM\_Update() is called and KeyMCryptoKeyHandlerUpdate Enabled is set to FALSE and keyNameLength is 0, the crypto key submodule will interpret the input data as M1M2M3 values of a [\[6\]](#page-10-7) "SHE" key. The key\_ID is extracted from M1 by extracting bit 121..124 of the input data and will search for the corresponding value in KeyMCryptoKeyCryptoProps to identify the KeyMCryptoKeyId and

25 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

initiated by a diagnostic service.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

*[toStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00105\)](#page-19-2)*

operations will be accepted.c*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

*[\(SRS\\_CryptoStack\\_00119,](#page-21-1) [SRS\\_CryptoStack\\_00096\)](#page-19-1)*

interface is not provided.c*[\(SRS\\_CryptoStack\\_00013\)](#page-17-0)*

*[00118,](#page-21-0) [SRS\\_CryptoStack\\_00110\)](#page-20-2)*

Rationale:

keys from it.

the associated CsmKeyRef. If found, the function will trigger the keyupdate operation.c

Note: In this case, the CsmKey should be configured as a SHE key. The format should be of algorithm type SHE and the KeyMCryptoKeyGenerationType should be set to

<span id="page-25-4"></span>**[SWS\_KeyM\_00015]** dWhen KeyM\_Update() is called and a KeyMCryptoKeyId is found through the provision of the key handler KeyM\_KH\_Update(), the key generation shall be performed as configured in KeyMCryptoKeyGenerationType. If no associated key was found the KeyM\_CryptoKeyUpdateCallbackNotification() function shall

<span id="page-25-0"></span>**[SWS\_KeyM\_00016]** dIf a key ID was identified and KeyMCryptoKeyGenerationType is configured as KEYM\_STORED\_KEY, the function Csm\_KeyElementSet() will be called with the reference to KeyMCryptoKeyCsmKeyTargetRef and key element id '1'. An internal marker will be set for this key that the contents have been altered and need to

<span id="page-25-1"></span>**[SWS\_KeyM\_00017]** dIf a key ID was identified and KeyMCryptoKeyGenerationType is configured as KEYM\_DERIVE\_KEY, the function Csm\_KeyDerive() will be called to derive a new key (referenced by KeyMCryptoKeyCsmKeyTargetRef) out of the common key (referenced by KeyMCryptoKeyCsmKeySourceDeriveRef). An internal marker will be set for this key that the contents have been altered and need to be finalized.c*[\(SRS\\_-](#page-21-0)*

<span id="page-25-2"></span>**[SWS\_KeyM\_00018]** dIf the KeyMCryptoKeyStartFinalizeFunctionEnabled is set to FALSE, the function Csm\_KeySetValid() shall be called immediately after a successful

One obvious option is to call the KeyM\_Update() function several times, i.e. once per key that shall be updated. The key master will trigger the function call from outside and will provide the key material with every service function. Another possibility is to provide a container with one single call to e.g. KeyM\_Prepare() which in turn calls Key M\_KH\_Prepare(). This allows to provide the container in an OEM specific format. The key handler will scan the container and has to call KeyM\_Update() several times for

<span id="page-25-3"></span>**[SWS\_KeyM\_00019]** dIf the configuration item KeyMCryptoKeyStartFinalizeFunction Enabled is set to TRUE, the crypto key operation has to be concluded with a call to Key M\_Finalize(). This function will trigger a call to Csm\_KeySetValid() for all keys that have an internal marker set to finalize the key update operation. The key update session is closed after this function call and all internal markers are cleared, regardless if the function call was successful or not.c*[\(SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_-](#page-21-1)*

<span id="page-25-5"></span>**[SWS\_KeyM\_00020]** dIf the configuration item KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE, the crypto key submodule shall provide the function KeyM\_Verify(). This

26 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

be called with KEYM\_RT\_NOT\_OK.c*[\(SRS\\_CryptoStack\\_00119\)](#page-21-1)*

key derive or store operation.c*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

There are several options on how to operate key updates:

*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

be finalized.c*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

each key available in the container.

KEYM\_STORED\_KEY.

*[CryptoStack\\_00118\)](#page-21-0)*

*[00119\)](#page-21-1)*

function can be triggered by the key master and is used to run a crypto job referenced by KeyMCryptoKeyCsmVerifyJobRef. KeyM\_Verify() can be called at any time and is

The certificate submodule functions of KeyM allow BSW modules and SWCs to perform operations with certificates more efficiently and on a central point within [\[7\]](#page-10-8) "the AUTOSAR software architecture". Examples for such operations are the verification of a complete certificate chain or retrieving elements from a certificate that was provided

The required cryptographic operations such as verification of a certificate signature are still performed by associated crypto jobs that are defined in the Crypto Service Manager. Also, the secure storage of certificates can be located in key storage locations of

The certificate submodule allows to define and configure certificates so that they can be stored at production time and further be used for several purposes. The configuration allows to define certificates of a certificate chain in a hierarchical structure with root, intermediate and target certificates used in a PKI system. The stored certificates will be checked at startup according to the configured hierarchy. The configuration allows also to check if specific certificate elements have determined values. There is further support to read specific elements of a certificate and the contained public key can be

One important part of the specification is therefore the configuration to define the parts of a certificate for flexible and comprehensive verification and for information extraction. The certificates can be associated to KeyMCryptoKey container. This allows a

27 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

not bound to an active crypto key session.c*[\(SRS\\_CryptoStack\\_00119\)](#page-21-1)*

the CSM, e.g. to allow to store the root certificate within the HSM.

associated to a CsmKey to use them with configured CSM crypto jobs.

permanent storage of certificates in either NVM or CSM.

<span id="page-26-0"></span>**7.2 Certificate Submodule**

and verified at runtime.

<span id="page-26-1"></span>**7.2.1 General behavior**

**Figure 7.2: Exemplary PKI certificate chain.**

Root and intermediate certificates, if required, can be provided in the production phase of the ECU or the vehicle. These certificates will be permanently stored in a specified place. If a certificate is now presented to the ECU, this certificate can be stored in a temporary place to request the verification. The certificate submodule will check for existing certificates in the associated chain and will start to parse the contents, verify them against pre-configured conditions and will then check the signatures against all

<span id="page-27-1"></span>**[SWS\_KeyM\_00022]** dDuring initialization, the certificate submodule will retrieve the permanently stored certificates, will prepare them for parsing and make them available on demand, e.g. for certificate element extraction or verification against other certifi-

Optionally, instead of parsing the certificate on every startup, the certificate submodule can parse the certificate once and store the parsed information in a dedicated NVM block. The advantage to store parsing results in NVM would lead to faster startup of

Since parsing and verification of certificates can take a significant amount of time it is recommended to perform this operation for stored certificates in the background task

<span id="page-27-2"></span>**[SWS\_KeyM\_00023]** dIf the parsing operation was successful, the certificate submodule shall extract the public key from the certificate and shall store it in the provided

28 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

cates.c*[\(SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_CryptoStack\\_00118\)](#page-21-0)*

available certificates in its chain.

<span id="page-27-0"></span>**7.2.2 Initialization**

the system.

after startup.

key reference of the CSM or in NVM.c*[\(SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_CryptoStack\\_-](#page-21-0)*

Note: Parsing may contain additional processing when defined by the particular specification. For example, KeyMCertFormatType X509 has to consider X.509 specification, and this also includes ECC SubjectPublicKeyInfo (RFC 5480) that defines compression

<span id="page-28-1"></span>**[SWS\_KeyM\_00024]** dAt least one certificate shall be defined as the Root certificate of a PKI. The KeyMCertUpperHierarchicalCertRef of the corresponding KeyMCertificate

A root certificate has the characteristics, that the signature is verified with the public key stored in the same certificate (self-signed certificate). It is the top certificate in the

Figure 7-3 shows a configuration of three KeyMCertificate containers in a hierarchal way. It illustrates the configuration of the CSM job and key and the references from the KeyMCertificate. This shows, which CSM job and key are referenced by the containers

**Figure 7.3: Exemplary configuration of a certificate chain in a hierarchy with references**

29 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

container is referencing to itself.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

and which job is used for signature verification.

*[00118\)](#page-21-0)*

handling.

Rationale:

hierarchy.

**to CSM jobs and keys.**

<span id="page-28-0"></span>**7.2.3 Certificate configuration**

<span id="page-29-1"></span>**[SWS\_KeyM\_00025]** dA certificate is stored for verification with the call of the function KeyM\_SetCertificate(). The certificate will be placed in the preconfigured storage class

Such a certificate is typically placed in RAM and is not intended to be used for permanent storage. KeyM\_SetCertificate() is just used for the verification of a presented certificate. It is not intended to be used for permanent storage like for example the Root certificate. For operation to store a certificate permanently, the function KeyM\_

<span id="page-29-0"></span>**[SWS\_KeyM\_00175]** dThe configuration shall support three different formats, [\[8\]](#page-10-9) the

Key elements that are assigned to certificates can be categorized into basic elements of the structure. This is configured with KeyMCertificateElement/KeyMCertificateEle-

The following tables give correspondences of the enum values of KeyMCertificateEle-

MCertificateElementOfStructure

MCertificateElementOfStructure

mentOfStructure to the naming convention of the respective specifications.

Version CertificateVersionNumber Certificate Serial Number CertificateSerialNumber Signature Algorithm Identifier CertificateSignatureAlgorithmID

Issuer Name CertificateIssuerName

Subject Name CertificateSubjectName

Extensions CertificateExtension

Certificate Profile Identifier CertificateVersionNumber Certificate Authority Reference CertificateIssuerName

Signature Algorithm Identifier CertificateSignatureAlgorithmID

Validity Not Before Time CertificateValidityPeriodNotBefore Validity Not After Time CertificateValidityPeriodNotAfter

RFC 5280 KeyM Configuration of KeyMCertificateElement/ Key

Subject Public Key Algorithm CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm Subject Public Key CertificateSubjectPublicKeyInfo\_SubjectPublicKey

BSI - Technical Guideline TR-03110 KeyM Configuration of KeyMCertificateElement/ Key

Public Key Object Identifier CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm 5

30 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Table 7-1: Corresponding items of X.509 elements from RFC5280 with element item configuration of KeyMCertificateElement/KeyMCertificateElementOfStructure in

of the KeyMCertificate/KeyMCertificateStorage.c*[\(SRS\\_CryptoStack\\_00120\)](#page-21-3)*

ServiceCertificate{ByCertId}() shall be used.

Certificates can be represented in different formats.

X.509, CVC and CRL.c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

Note:

mentOfStructure.

[ECUC\_KeyM\_00038].

CVC

X.509

4

Table 7-2: Corresponding items of CVC elements as defined in BSI - Technical Guideline TR-03110 with element item configuration of KeyMCertificateElement/KeyMCertifi-

The element RevokedCertificates in [ECUC\_KeyM\_00038] is used to indicate that this

<span id="page-30-2"></span>**[SWS\_KeyM\_00731]** dA KeyM that supports encoding types beyond the pre-defined ones available in [ECUC\_KeyM\_00088] shall define custom specific Encoding types through the parameter KeyMCertEncodingTypeCustom.c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

<span id="page-30-1"></span>**[SWS\_KeyM\_00021]** dIf the configuration item KeyMServiceCertificateFunctionEnabled and KeyMCertificateManagerEnabled is set to TRUE, the certificate submodule shall provide the function KeyM\_ServiceCertificate{ByCertId}(). This function can be triggered by the key master and is used to provide certificate related information to the certificate submodule. Several certificate related operations can be performed like introduction or update of certificates that are permanently stored in the system.c

Every certificate that can be addressed by its symbolic name KeyMCertificate/Key MCertificateId provides a status as defined in KeyM\_CertificateStatusType. Each status will be entered by a defined state transition that is outlined in Figure 7-4. The

31 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

current status of a certificate can be requested by KeyM\_CertGetStatus().

element is the list of revoked certificates in the certificate revocation list (CRL).

MCertificateElementOfStructure

BSI - Technical Guideline TR-03110 KeyM Configuration of KeyMCertificateElement/ Key

Public Key Domain Parameters CertificateSubjectPublicKeyInfo\_SubjectPublicKey

Certificate Holder Reference CertificateSubjectName Certificate Holder Authorization Template CertificateSubjectAuthorization Certificate Effective Date CertificateValidityPeriodNotBefore Certificate Expiration Date CertificateValidityPeriodNotAfter

Certificate Extensions CertificateExtension

cateElementOfStructure in [ECUC\_KeyM\_00038].

<span id="page-30-0"></span>**7.2.4 Operation mode**

*[\(SRS\\_CryptoStack\\_00080\)](#page-18-0)*

CVC

**Figure 7.4: Certificate status and possible state transitions.**

<span id="page-31-2"></span>**[SWS\_KeyM\_00167]** dThe certificate status "KEYM\_CERTIFICATE\_NOT\_AVAIL-ABLE" is entered after initialization of KeyM. This status can also be entered by a call to KeyM\_SetCertificate() with a length value of 0 in certDataLength within the Key M\_CertDataType structure to reset a certificate and its status (see also [SWS\_Key

<span id="page-31-3"></span>**[SWS\_KeyM\_00026]** dThe parsing process of a certificate shall be started as soon as the certificate has been stored with either KeyM\_SetCertificate() or KeyM\_Service Certificate{ByCertId}(). When parsing is in progress, the certificate status shall change to the transient status KEYM\_CERTIFICATE\_NOT\_PARSED until the parsing process

The parsing process can also be already triggered on initialization of KeyM, as outlined in [SWS\_KeyM\_00022]. In the same way, the certificate status shall change to KEYM\_

<span id="page-31-0"></span>**[SWS\_KeyM\_00027]** dIf the certificate parse operation detects violations to encoding rules specified by KeyMCertEncodingType (if configured), or violations to syntax such as ASN.1 or TLV (Tag-Length-Values) on the KeyMCertFormatType, the certificate status KEYM\_E\_CERTIFICATE\_INVALID\_FORMAT shall be set and reported to the application if required by configured callback. No further operation like parsing and validating shall be performed on this certificate until the status has been reset.c

<span id="page-31-1"></span>**[SWS\_KeyM\_00168]** dIf the certificate is in a well-formatted ASN.1 structure but basic elements as outlined in KeyMCertificateElementOfStructure for the specified format type (KeyMCertFormatType) are missing, the certificate status KEYM\_E\_CER-TIFICATE\_INVALID\_TYPE shall be set and reported to the application if required by

32 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

CERTIFICATE\_NOT\_PARSED.c*[\(SRS\\_CryptoStack\\_00117\)](#page-21-2)*

M\_00141]).c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

is completed.

*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

the configured callback. No further operation like validating shall be performed on this

<span id="page-32-4"></span>**[SWS\_KeyM\_00169]** dIf the parsing operation has been completed without failure, the certificate status shall be set to KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED and reported to the application if required by the configured callback.c*[\(SRS\\_Cryp-](#page-20-5)*

<span id="page-32-0"></span>**[SWS\_KeyM\_00028]** dA verification of a certificate shall only be started if the certificate is in the status KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED. The verification shall be triggered at the latest by a call to one of the functions KeyM\_Verify Certificate(), KeyM\_VerifyCertificates() or KeyM\_VerifyCertificateChain().c*[\(SRS\\_Cryp-](#page-20-5)*

It is up to the implementation of a KeyM to start the verification process earlier than by one of these function calls, e.g. in the background after initialization or if a certificate

<span id="page-32-1"></span>**[SWS\_KeyM\_00029]** dThe verification of a certificate shall be done in sequential steps as described in the following requirements. If one step fails, the certificate status shall be set to the corresponding value, it shall be reported through a callback function (if configured) and the verification shall be stopped. The certificate status shall remain in this status until it is reset as outlined in [SWS\_KeyM\_00167].c*[\(SRS\\_CryptoStack\\_-](#page-20-5)*

<span id="page-32-2"></span>**[SWS\_KeyM\_00030]** dThe verification of a certificate starts with a check if all certificates that are linked with KeyMCertUpperHierarchicalCertRef are in the status KEYM\_

If either of these referenced certificates are in the status KEYM\_CERTIFICATE\_ NOT\_PARSED or KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED, the parse and/ respectively verification process shall be started for these linked certificates in the order from top (the last one of the linked list that either has no further link or links to itself) down to the bottom (the next certificate that is directly linked with KeyMCertUpperHierarchicalCertRef of the currently processed certificate). In this case, the status check of the linked certificates shall be re-done after all initiated certificate verifications have

<span id="page-32-3"></span>**[SWS\_KeyM\_00031]** dIf all certificates that are linked with KeyMCertUpperHierarchicalCertRef are in the status KEYM\_CERTIFICATE\_VALID, or KeyMCertUpperHierarchicalCertRef links to itself (self-signed certificates), the subject field of the currently validated certificate shall be verified with the issuer field of the next upper certificate

If one of the checks above have failed, the status KEYM\_E\_CERTIFICATE\_INVALID\_ CHAIN\_OF\_TRUST shall be set and reported through callback function (if configured)

33 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

certificate until the status has been reset.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[toStack\\_00111\)](#page-20-5)*

*[toStack\\_00111\)](#page-20-5)*

chain needs to be verified.

CERTIFICATE\_VALID.

reached a final status.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

and the validation process shall stop.

(the one referenced by KeyMCertUpperHierarchicalCertRef).

Note:

*[00111\)](#page-20-5)*

Otherwise, the check outlined in [SWS\_KEYM\_00032] shall be performed at next.c

<span id="page-33-0"></span>**[SWS\_KeyM\_00032]** dThe signature of the certificate shall be verified by using the CSM verify job referenced with KeyMCertUpperHierarchicalCertRef/ KeyMCertCsm SignatureVerifyJobRef (see Figure 7-4). It should be noted, that for self-signed certificates, the public key of this certificate needs to be set and validated in KeyMCert

If the signature verification fails, the certificate status KEYM\_E\_CERTIFICATE\_SIG-NATURE\_FAIL shall be set and reported through callback function (if configured) and

Otherwise, the check outlined in [SWS\_KEYM\_00033] shall be performed at next.c

<span id="page-33-1"></span>**[SWS\_KeyM\_00033]** dIf the KeyM module maintains revocation lists, it shall check if the certificate under validation is part of the revoked one. If so, the certificate status KEYM\_E\_CERTIFICATE\_REVOKED shall be set and reported through callback func-

Otherwise, the check outlined in [SWS\_KEYM\_00034] shall be performed at next.c

<span id="page-33-2"></span>**[SWS\_KeyM\_00034]** dIf the certificate format type contains a time period, the KeyM module shall query the current time from configured time source (KeyMCertTimebase Ref) and compare the current time if it is within the validity period of the certificate. If not, the certificate status KEYM\_E\_CERTIFICATE\_VALIDITY\_PERIOD\_FAIL shall be set and reported through callback function (if configured) and the validation process

Otherwise, the check outlined in [SWS\_KEYM\_00035] shall be performed at next.c

<span id="page-33-3"></span>**[SWS\_KeyM\_00035]** dThe contents of certificate elements shall be checked through by a check of all KeyMCertCertificateElementRuleRef. If one of the rules are violated, the certificate status KEYM\_E\_CERTIFICATE\_INVALID\_CONTENT shall be set and reported through callback function (if configured) and the validation process shall stop.

Otherwise, the requirement outlined in [SWS\_KeyM\_00170] shall be performed.c

<span id="page-33-4"></span>**[SWS\_KeyM\_00170]** dIf all verification steps have been performed and no error was detected during the verification, the public key of the certificate shall be set and validated (Csm\_KeySetValid()) to the CSM key referenced by KeyMCertCsmSignatureVerifyKeyRef (if not already done for self-signed certificates, see [SWS\_KeyM\_00032]). The certificate status KEYM\_CERTIFICATE\_VALID shall be set and reported to the

34 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

application if required by configured callback.c*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

CsmSignatureVerifyKeyRef beforehand.

tion (if configured) and the validation process shall stop.

the validation process shall stop.

*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

shall stop.

<span id="page-34-0"></span>**7.3 Custom Handling**

within Crypto Stack .

profile also defines settings for it.

*[SRS\\_CryptoStack\\_00125\)](#page-21-4)*

*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125\)](#page-21-4)*

<span id="page-34-1"></span>**7.3.1 Processing Custom Service Requests**

Incoming service requests to KeyM can be processed either locally on KeyM or alternatively on an adapted Crypto Driver (e.g. HSM). This is realized by linking KeyM service requests through custom CSM jobs and APIs to an adapted Crypto driver. The adapted Crypto driver may transfer the requests to HSM. This way the KeyM acts as a proxy and the certificate operations which are configured accordingly are processed completely in the crypto stack (e.g. HSM). The KeyM APIs remain the same, independently if the certificate is handled on KeyM locally or in the Crypto Driver. This has the advantage that serialization and deserialization of passed data is handled completely

To be able to execute the KeyM job as a custom crypto job, a mapping to an asynchronous or synchronous job processing at Csm is provided in a dedicated profile in Crypto (see SWS Crypto Driver Chapter 7.5.2 .<ref>). For KeyM synchronous functions like status requests the Csm\_CustomSync function is used. The Crypto Driver

<span id="page-34-2"></span>**[SWS\_KeyM\_00176]** dAll certificates of a chain shall either by processed by KeyM locally or Csm Custom handling.c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125\)](#page-21-4)*

<span id="page-34-3"></span>**[SWS\_KeyM\_00177]** dIf the configuration container KeyMCertificateCustomService is included to the configuration of a certificate, the certificate submodule shall use the provided Csm Jobs and functions for custom processing (Csm\_CustomService and Csm\_CustomSync) using the reference definition KeyMCertCsmCustomJobRef.c

<span id="page-34-4"></span>**[SWS\_KeyM\_00178]** dThe following table shows the provided custom processing functions and their corresponding service requests/functions.c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0)*

35 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*KeyM Service Request Csm API (Custom Processing Function)*

KeyM\_ServiceCertificate Csm\_CustomService KeyM\_ServiceCertificateByCertId Csm\_CustomService KeyM\_VerifyCertificates Csm\_CustomService KeyM\_VerifyCertificate Csm\_CustomService KeyM\_VerifyCertificateChain Csm\_CustomService KeyM\_CertElementGet Csm\_CustomSync KeyM\_CertGetStatus Csm\_CustomSync KeyM\_CertificateElementGetByIndex Csm\_CustomSync KeyM\_CertificateElementGetCount Csm\_CustomSync KeyM\_SetCertificate Csm\_CustomSync KeyM\_GetCertificate Csm\_CustomSync

Note: In case of custom service API is used the APIs KeyM\_CertificateElementGet First() and KeyM\_CertificateElementGetNext() need to be implemented by usage of KeyM\_CertificateElementGetByIndex() and KeyM\_CertificateElementGetCount().

<span id="page-35-1"></span>**[SWS\_KeyM\_00171]** dIf security event reporting has been enabled for the KeyM module ( KeyMEnableSecurityEventReporting = true) the respective security events shall be reported to [\[9\]](#page-10-10) "the IdsM" via the interfaces defined in [\[4\]](#page-10-5) "AUTOSAR\_SWS\_

The following table lists the security events which are standardized for the KeyM to-

was not successful.

<span id="page-35-3"></span>**[SWS\_KeyM\_00173]** dThe following table describes the context data which shall be

5

36 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

• Result (1 Byte)

• Result (1 Byte)

**–** Operation failed: 0x0 **–** Operation succeeded: 0x1 • HashedID8 of certificate (8 Byte) • certificateIssuerName (32 Byte)

**–** Operation failed: 0x0 **–** Operation succeeded: 0x1 • HashedID8 of certificate (8 Byte) • certificateIssuerName (32 Byte)

*Name Description ID* SEV\_CERT\_ROOT\_INST\_REQ Attempt to install a root certificate. 1 SEV\_CERT\_ROOT\_UPD\_REQ Attempt to update an existing root certificate. 2 SEV\_CERT\_INTERMEDIATE\_INST\_REQ Attempt to install an intermediate certificate. 3 SEV\_CERT\_INTERMEDIATE\_UPD\_REQ Attempt to update an intermediate certificate. 4 SEV\_CERT\_VERIF\_FAILED A request to verify a certificate against a certificate chain

<span id="page-35-0"></span>**7.4 Security Events**

BSWGeneral".c*[\(RS\\_Ids\\_00810\)](#page-13-1)*

gether with their trigger conditions:

reported for the respective security event:

Security Event Context Data

SEV\_CERT\_ROOT\_INST\_REQ Context Data (41 Byte)

SEV\_CERT\_ROOT\_UPD\_REQ Context Data (41 Byte)

c*[\(RS\\_Ids\\_00810\)](#page-13-1)*

c*[\(RS\\_Ids\\_00810\)](#page-13-1)*

<span id="page-35-2"></span>**[SWS\_KeyM\_00172] Security events for KeyM** d

AUTOSAR CP R23-11

5

4

• Result (1 Byte)

• Result (1 Byte)

• Result (1 Byte) **–** E\_NOT\_OK: 0x0 **–** KEYM\_E\_BUSY: 0x1

Section "Error Handling" of the document [\[4\]](#page-10-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-36-2"></span>**[SWS\_KeyM\_00036] Definiton of development errors in module KeyM** d

Buffer is too small for operation KEYM\_E\_SMALL\_BUFFER 0x02

*Type of error Related error code Error value*

5

37 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**–** Operation failed: 0x0 **–** Operation succeeded: 0x1 • HashedID8 of certificate (8 Byte) • certificateIssuerName (32 Byte)

**–** Operation failed: 0x0 **–** Operation succeeded: 0x1 • HashedID8 of certificate (8 Byte) • certificateIssuerName (32 Byte)

**–** KEYM\_E\_PARAMETER\_MISMATCH: 0x05 **–** KEYM\_E\_KEY\_CERT\_EMPTY: 0x0A

• HashedID8 of certificate (8 Byte) • certificateIssuerName (32 Byte)

KEYM\_E\_PARAM\_POINTER 0x01

**–** KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST: 0x0B

Security Event Context Data

SEV\_CERT\_INTERMEDIATE\_INST\_REQ Context Data (41 Byte)

SEV\_CERT\_INTERMEDIATE\_UPD\_REQ Context Data (41 Byte)

SEV\_CERT\_VERIF\_FAILED Context Data (41 Byte)

<span id="page-36-0"></span>**7.5 Error Classification**

the respective subsections below.

API service called with invalid parameter (Null

<span id="page-36-1"></span>**7.5.1 Development Errors**

BSW modules.

Pointer)

4 *Type of error Related error code Error value* API called before module has been initialized KEYM\_E\_UNINIT 0x03 KeyM module initialization failed KEYM\_E\_INIT\_FAILED 0x04 KeyM configuration failure KEYM\_E\_CONFIG\_FAILURE 0x05

c*[\(SRS\\_CryptoStack\\_00086,](#page-18-1) [SRS\\_BSW\\_00170,](#page-13-2) [SRS\\_BSW\\_00331,](#page-13-3) [SRS\\_BSW\\_-](#page-14-0)*

<span id="page-37-5"></span>**[SWS\_KeyM\_00144]** dIf development errors are active the Key Manager shall check on every function call if the module has been initialized with KeyM\_Init() and not yet been de-initialized with KeyM\_Deinit(). Otherwise, the Development error KEYM\_E\_UNINIT

<span id="page-37-7"></span>**[SWS\_KeyM\_00145]** dIf development errors are active the Key Manager shall check on every function where result buffers are provided if the provided buffer is large enough to store the requested result. If not, the development error KEYM\_E\_SMALL\_BUFFER

<span id="page-37-6"></span>**[SWS\_KeyM\_00146]** dIf development errors are active the Key Manager shall check on every function where pointers are provided if the pointer is not a NULL\_PTR. If a NULL\_PTR is provided but not expected, the development error KEYM\_E\_PARAM\_

38 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

POINTER shall be set.c*[\(SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_BSW\\_00480\)](#page-16-2)*

shall be set.c*[\(SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_BSW\\_00487,](#page-16-1) [SRS\\_BSW\\_00350\)](#page-14-3)*

*[00369,](#page-14-0) [SRS\\_BSW\\_00385,](#page-14-1) [SRS\\_BSW\\_00386\)](#page-14-2)*

<span id="page-37-0"></span>**7.5.2 Runtime Errors**

<span id="page-37-1"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-37-2"></span>**7.5.4 Production Errors**

<span id="page-37-4"></span>**7.6 Error detection**

There are no production errors.

<span id="page-37-3"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

shall be set.c*[\(SRS\\_CryptoStack\\_00087\)](#page-18-2)*

<span id="page-38-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

*[SRS\\_BSW\\_00383,](#page-14-4) [SRS\\_BSW\\_00384\)](#page-14-5)*

<span id="page-38-2"></span>**8.2 Type definitions**

<span id="page-38-3"></span>**8.2.1 KeyM\_ConfigType**

*Kind* Structure

*Available via* KeyM.h

*Elements*

*Name* KeyM\_ConfigType

<span id="page-38-5"></span>**[SWS\_KeyM\_00037] Definition of imported datatypes of module KeyM** d

Rte\_Csm\_Type.h Crypto\_VerifyResultType

StbM.h StbM\_VirtualLocalTimeType

c*[\(SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_CryptoStack\\_00122,](#page-21-5)*

*Comment* The content of this data structure is implementation specific

39 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

A pointer to an instance of this structure will be used in the initialization of the Key Manager

Std\_Types.h Std\_VersionInfoType

<span id="page-38-4"></span>**[SWS\_KeyM\_00157] Definition of datatype KeyM\_ConfigType** d

*Description* This structure is the base type to initialize the Key Manager module.

<span id="page-38-6"></span>Implementation specific *Type* –

module.

c*[\(SRS\\_BSW\\_00404,](#page-14-6) [SRS\\_BSW\\_00345\)](#page-14-7)*

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

<span id="page-38-1"></span>**8.1 Imported types**

StbM

<span id="page-39-8"></span>0x01 Key handler has successfully performed the

key handler is requested.

0x02 Key handler has successfully performed all

operation.

operation and provides new key data that shall be further operated by the update function of the key manager. A next call to

update operation. The update operation is finished and the result data can be provided back for a final result of the KeyM\_Update

<span id="page-39-0"></span>**8.2.2 KeyM\_KH\_UpdateOperationType**

*Name* KeyM\_KH\_UpdateOperationType

FINISH

<span id="page-39-1"></span>**8.2.3 KeyM\_CertElementIteratorType**

*Name* KeyM\_CertElementIteratorType

<span id="page-39-6"></span>Implementation specific *Type* –

KEYM\_KH\_UPDATE\_KEY\_ UPDATE\_REPEAT

KEYM\_KH\_UPDATE\_

*Kind* Enumeration

*Available via* KeyM.h

c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

*Kind* Structure

*Available via* KeyM.h

*Kind* Type *Derived from* uint16

*Available via* KeyM.h

c*[\(SRS\\_CryptoStack\\_00011\)](#page-17-2)*

c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

<span id="page-39-2"></span>**8.2.4 KeyM\_CryptoKeyIdType**

*Name* KeyM\_CryptoKeyIdType

*Description* Crypto key handle.

*Elements*

*Range*

<span id="page-39-4"></span>**[SWS\_KeyM\_00055] Definition of datatype KeyM\_KH\_UpdateOperationType** d

*Description* Specifies the type of key handler update operation that was performed in the callback.

<span id="page-39-5"></span>**[SWS\_KeyM\_00042] Definition of datatype KeyM\_CertElementIteratorType** d

*Description* This structure is used to iterate through a number of elements of a certificate.

<span id="page-39-3"></span>**[SWS\_KeyM\_00302] Definition of datatype KeyM\_CryptoKeyIdType** d

40 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-39-7"></span>*Comment* The content of this data structure is implementation specific

other operations.

the expected value.

provide the expected value.

provided due to a read or permission failure.

not available, slot is empty.

Invalid Chain of Trust

cannot be used for the operation.

<span id="page-40-8"></span><span id="page-40-6"></span>0x04 Parameter size does not match

0x05 Parameter to function does not

0x06 Key or certificate is invalid and

0x07 Certificate or key write operation failed.

0x08 Key or certificate update operation failed.

0x0A The requested key or certificate is

0x09 Certificate or key could not be

<span id="page-40-12"></span>0x0B Certificate verification failed -

response is pending. It runs now in asynchronous mode, response will be given through callback.

<span id="page-40-0"></span>**8.2.5 KeyM\_CertDataPointerType**

*Name* KeyM\_CertDataPointerType

<span id="page-40-1"></span>**8.2.6 Extension to Std\_ReturnType**

*Description* Byte-pointer to the data of the certificate

KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

KEYM\_E\_PARAMETER\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

<span id="page-40-14"></span>KEYM\_E\_KEY\_CERT\_ UPDATE\_FAIL

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_CERT\_INVALID\_ CHAIN\_OF\_TRUST

This is a list of functions provided to upper layer modules.

41 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Description* Key management specific return values for use in Std\_ReturnType.

<span id="page-40-5"></span>MISMATCH

<span id="page-40-13"></span>WRITE\_FAIL

<span id="page-40-11"></span>READ\_FAIL

c*[\(SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_BSW\\_00377\)](#page-14-8)*

<span id="page-40-10"></span>EMPTY

*Available via* KeyM.h

<span id="page-40-2"></span>**8.3 Function definitions**

<span id="page-40-9"></span>INVALID

*Kind* Pointer *Type* uint8\*

*Available via* KeyM.h

*Range*

c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

<span id="page-40-4"></span>**[SWS\_KeyM\_91011] Definition of datatype KeyM\_CertDataPointerType** d

The Key Management module uses the following extension to the Std\_ReturnType:

<span id="page-40-3"></span>**[SWS\_KeyM\_00040] Definition of Std\_ReturnType-extension for module KeyM** d

<span id="page-40-7"></span>KEYM\_E\_BUSY 0x02 Key management is busy with

KEYM\_E\_PENDING 0x03 Operation request accepted,

<span id="page-41-0"></span>**8.3.1 General**

<span id="page-41-1"></span>**8.3.1.1 KeyM\_Init**

*Service Name* KeyM\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* KeyM.h

PTR value.c*[\(SRS\\_BSW\\_00414\)](#page-15-0)*

the DET.c*[\(SRS\\_CryptoStack\\_00087\)](#page-18-2)*

*[SRS\\_BSW\\_00485\)](#page-16-3)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void KeyM\_Init (

)

<span id="page-41-2"></span>**[SWS\_KeyM\_00043] Definition of API function KeyM\_Init** d

*Description* This function initializes the key management module.

shall therefore pass a NULL\_PTR to the module.

*[\(SRS\\_CryptoStack\\_00031,](#page-17-3) [SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[CryptoStack\\_00114,](#page-20-7) [SRS\\_CryptoStack\\_00118\)](#page-21-0)*

[const KeyM\\_ConfigType\\*](#page-38-6) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set in VARIANT-POST-BUILD.

c*[\(SRS\\_BSW\\_00101,](#page-13-4) [SRS\\_BSW\\_00358,](#page-14-9) [SRS\\_BSW\\_00414,](#page-15-0) [SRS\\_BSW\\_00310,](#page-13-5)*

<span id="page-41-3"></span>**[SWS\_KeyM\_00158]** dThe Configuration pointer configPtr shall always have a NULL\_

Note: A Configuration of the Key Manager at initialization is currently not used and

<span id="page-41-5"></span>**[SWS\_KeyM\_00044]** dIf the initialization of the key management module fails and development errors are activated, the error KEYM\_E\_INIT\_FAILED shall be reported to

<span id="page-41-4"></span>**[SWS\_KeyM\_00045]** dIf the certificate submodule is active and permanently stored certificates are available in unparsed and unverified state, the KeyM certificate submodule part shall start a background task to pre-parse and pre-verify certificates.c

Rationale: The operation can be done in a background task if CPU time is available,

Pre-validating certificates will help to speed-up the authentication when a certificate is presented and shall be verified at runtime against a pre-installed certificate chain.

<span id="page-41-6"></span>**[SWS\_KeyM\_00046]** dIf the crypto key submodule is active, all keys stored in NVM shall be read from and stored to CSM (RAM-) key slots during initialization.c*[\(SRS\\_-](#page-20-7)*

42 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-42-0"></span>**8.3.1.2 KeyM\_Deinit**

*Service Name* KeyM\_Deinit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* KeyM.h

<span id="page-42-1"></span>**8.3.1.3 KeyM\_GetVersionInfo**

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* KeyM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* KeyM\_GetVersionInfo

*Syntax* void KeyM\_GetVersionInfo (

*Description* Provides the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-14-10) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00482\)](#page-16-4)*

)

*[toStack\\_00120\)](#page-21-3)*

*Syntax* void KeyM\_Deinit (

void )

<span id="page-42-2"></span>**[SWS\_KeyM\_00047] Definition of API function KeyM\_Deinit** d

*Description* This function resets the key management module to the uninitialized state.

c*[\(SRS\\_CryptoStack\\_00120,](#page-21-3) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310\)](#page-13-5)*

<span id="page-42-3"></span>**[SWS\_KeyM\_00049] Definition of API function KeyM\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to the version information of this module.

43 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-42-4"></span>**[SWS\_KeyM\_00048]** dFor security reason the crypto key submodule shall actively destroy all data in RAM that was used for cryptographical key material. Especially symmetric keys and intermediate results shall be set to an initial value.c*[\(SRS\\_Cryp-](#page-21-3)*

<span id="page-43-0"></span>**8.3.2 Crypto key operation**

*Service Name* KeyM\_Start

*Service ID [hex]* 0x04

*Available via* KeyM.h

*[00484,](#page-16-5) [SRS\\_BSW\\_00486\)](#page-16-6)*

key update sessions.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

*[CryptoStack\\_00096\)](#page-19-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_Start (

)

<span id="page-43-2"></span>**[SWS\_KeyM\_00050] Definition of API function KeyM\_Start** d

*Parameters (out)* ResponseData Data returned by the function.

<span id="page-43-7"></span>[KeyM\\_StartType](#page-77-6) StartType, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

StartType Defines in which mode the key operation shall be executed. RequestData Information that comes along with the request, e.g. signature

operations are now allowed.

E\_NOT\_OK: Start operation not accepted.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual number

expected value.

match *Description* This function is optional and only used if the configuration item KeyMCryptoKeyStartFinalize FunctionEnabled is set to true. It intents to allow key update operation.

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_-](#page-16-5)*

<span id="page-43-3"></span>**[SWS\_KeyM\_00085]** dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, this function shall be called to initiate a key update session. The function indicates with E\_OK that key operations are now possible.c*[\(SRS\\_CryptoStack\\_00028,](#page-17-1) [SRS\\_-](#page-19-1)*

<span id="page-43-4"></span>**[SWS\_KeyM\_00086]** dIf a key update session is already active and the function is called with the same parameter, this function shall return with E\_OK and continue to accept key update operations.c*[\(SRS\\_CryptoStack\\_00028,](#page-17-1) [SRS\\_CryptoStack\\_00096\)](#page-19-1)*

<span id="page-43-5"></span>**[SWS\_KeyM\_00087]** dBy default, the KeyM\_Start() function does not check Request Data length or values. It will accept every function call with valid startTypes to initiate

<span id="page-43-6"></span>**[SWS\_KeyM\_00088]** dOEM or security specific checks for the start operation shall be performed in the corresponding key handler operation.c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

44 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Return value* Std\_ReturnType E\_OK: Start operation successfully performed. Key update

<span id="page-43-1"></span>**8.3.2.1 KeyM\_Start**

<span id="page-44-0"></span>**8.3.2.2 KeyM\_Prepare**

*Service ID [hex]* 0x05

*Available via* KeyM.h

*[00115,](#page-20-0) [SRS\\_CryptoStack\\_00027\)](#page-17-5)*

*[00116\)](#page-20-9)*

*[toStack\\_00096\)](#page-19-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* KeyM\_Prepare

*Syntax* Std\_ReturnType KeyM\_Prepare (

)

<span id="page-44-1"></span>**[SWS\_KeyM\_00051] Definition of API function KeyM\_Prepare** d

<span id="page-44-4"></span>const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (in)* RequestData Information that comes along with the request

*Return value* Std\_ReturnType E\_OK: Service has been accepted and will be processed

*Description* This function is used to prepare a key update operation. The main intent is to provide

KeyMCryptoKeyPrepareFunctionEnabled is set to TRUE.

*Parameters (out)* ResponseData Data returned by the function.

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

number of bytes

expected value.

information for the key operation to the key server. Other operations may start the negotiation for a common secret that is used further to derive key material. This function is only available if

match

c*[\(SRS\\_CryptoStack\\_00109,](#page-20-8) [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00110,](#page-20-2) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00029,](#page-17-4) [SRS\\_CryptoStack\\_00010,](#page-16-7) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484,](#page-16-5) [SRS\\_BSW\\_00486,](#page-16-6) [SRS\\_CryptoStack\\_-](#page-20-9)*

<span id="page-44-2"></span>**[SWS\_KeyM\_00089]** dThe function KeyM\_Prepare() is provided when KeyMCrypto KeyPrepareFunctionEnabled is set to TRUE. There is no dedicated implementation, but a key handler can be used to provide specific information to the key server that is required to generate key material. Such information or further operation can be performed through the key handler callback KeyM\_KH\_Prepare() when enabled, e.g. providing SHE information or generating secret key generation operations.c*[\(SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00109,](#page-20-8) [SRS\\_CryptoStack\\_-](#page-20-0)*

<span id="page-44-3"></span>**[SWS\_KeyM\_00090]** dBy default, the function returns E\_NOT\_OK. If a key handler is configured to be called, this function will call the key handler with the exact parameter and will pass the return value of this key handler back to the caller.c*[\(SRS\\_Cryp-](#page-19-1)*

45 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

<span id="page-45-0"></span>**8.3.2.3 KeyM\_Update**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* KeyM.h

operation is requested.

*[CryptoStack\\_00010\)](#page-16-7)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* KeyM\_Update

*Syntax* Std\_ReturnType KeyM\_Update (

)

<span id="page-45-1"></span>**[SWS\_KeyM\_00052] Definition of API function KeyM\_Update** d

<span id="page-45-4"></span>const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestDataPtr, uint16 RequestDataLength, uint8\* ResultDataPtr, uint16 ResultDataMaxLength

KeyNamePtr Pointer to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in keyName. The value 0 indicates

RequestDataPtr Information that comes along with the request RequestDataLength Length of data in the RequestData array

ResultDataMaxLength Max number of bytes available in ResultDataPtr.

expected value.

match

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00029,](#page-17-4) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484,](#page-16-5) [SRS\\_BSW\\_00486,](#page-16-6) [SRS\\_CryptoStack\\_00116\)](#page-20-9)* By the call of this function a key update

<span id="page-45-2"></span>**[SWS\_KeyM\_00091]** dIf a KeyName is provided the Key Manager shall search for an element in the container that matches /KeyMCryptoKey/KeyMCryptoKeyName. If found, the CryptoKeyId shall be used as KeyID and this container shall be used for reference of any further key update operation (derive or store the key value).c*[\(SRS\\_-](#page-20-4) [CryptoStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00105,](#page-19-2) [SRS\\_CryptoStack\\_00027,](#page-17-5) [SRS\\_-](#page-16-7)*

<span id="page-45-3"></span>**[SWS\_KeyM\_00154]** dIf either KeyNamePtr is not valid or KeyNameLength is 0 and KeyMCryptoKeyCryptoProps is defined then the Key Manager shall interpret the RequestData as M1M2M3 values of a SHE key. The Key Manager shall extract bits 121..124 located in RequestDataPtr (if RequestDataLength indicates enough data) and shall check for a corresponding value in KeyMCryptoKeyCryptoProps. If a matching value is found then CryptoKeyId of this container shall be used as KeyID and this con-

46 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Description* This function is used to initiate the key generation or update process.

*Parameters (out)* ResultDataPtr Pointer to a data buffer used by the function to store results. *Return value* Std\_ReturnType E\_OK: Service has been accepted and will be processed

that no keyName is provided within this function.

internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. E\_BUSY: Service could not be accepted because another

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

operation is already ongoing. Try next time.

tainer shall be used for reference of any further key update operation (derive or store

<span id="page-46-1"></span>**[SWS\_KeyM\_00155]** dIf a KeyID could not be identified and KeyMCryptoKeyHandler UpdateEnabled is set to FALSE then KeyM\_Update() shall not perform a key update operation and shall return KEYM\_E\_PARAMETER\_MISMATCH.c*[\(SRS\\_CryptoStack\\_-](#page-18-1)*

<span id="page-46-3"></span>**[SWS\_KeyM\_00092]** dIf KeyMCryptoKeyHandlerUpdateEnabled is set to TRUE to perform a key handler operation then KeyM\_Update() shall call KeyM\_KH\_Update(). The parameter RequestDataPtr, RequestDataLength, KeyName and KeyNameLength shall be passed on to the key handler. If a KeyMCryptoKey container was identified in one of the previous steps then the KeyMCryptoKeyID shall be provided with the KeymId parameter. Otherwise, the value 0xFFFF shall be used.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

<span id="page-46-5"></span>**[SWS\_KeyM\_00098]** dIf no key handler is configured for the key update operation (KeyMCryptoKeyHandlerUpdateEnabled is set to FALSE) and a CryptoKey container was identified, a key update operation shall be performed according to the configuration (derive or store key in CSM). stored according to the configuration. Thus, if Key MCryptoKeyStorage is set to KEYM\_STORAGE\_IN\_NVM is set, the ResultData and length for this key ID shall be stored in the configured NVM block. Otherwise, if KEYM\_ STORAGE\_IN\_CSM is set, the CSM is responsible to store the key data after it has

<span id="page-46-2"></span>**[SWS\_KeyM\_00099]** dIf a key was identified by its ID and either RequestDataPtr and RequestDataLength indicates data or KeyM\_KH\_Update() has returned E\_OK and ResultDataPtr and ResultDataLengthPtr indicates data and the configuration /Key MCryptoKey/KeyMCryptoKeyGenerationType is set to KEYM\_STORED\_KEY, then this function shall call Csm\_KeyElementSet() to provide the data to CSM. The key element ID is always 1 and the KeyMCryptoKeyCsmKeyTargetRef is used to identify the target

<span id="page-46-0"></span>**[SWS\_KeyM\_00100]** dIf a CryptoKey container was found and either RequestData Ptr and RequestDataLength provides data or KeyM\_KH\_Update() has returned E\_OK and ResultDataPtr and ResultDataLengthPtr provides data and the configuration /Key MCryptoKey/KeyMCryptoKeyGenerationType is set to KEYM\_DERIVE\_KEY, then the data shall be set to the key element CRYPTO\_KE\_KEYDERIVATION\_PASSWORD. If the configuration value KeyMCryptoKeyGenerationInfo is set, then this value shall be used as the salt for the target key and shall set the value to the key element ID CRYPTO\_KE\_KEYDERIVATION\_SALT. The KeyMCryptoKeyCsmKeyTargetRef is used to identify the target key and KeyMCryptoKeyCsmKeySourceDeriveRef as the source key for the derivation and the function Csm\_KeyDerive() shall be called accord-

<span id="page-46-4"></span>**[SWS\_KeyM\_00101]** dIf a key update operation was successful and KeyMCryptoKey StartFinalizeFunctionEnabled is set to FALSE, then the function Csm\_KeySetValid() shall be called immediately after the key element has been successfully set in CSM.c

47 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

been set.c*[\(SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_CryptoStack\\_00118\)](#page-21-0)*

key.c*[\(SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00107\)](#page-20-3)*

ingly.c*[\(SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00027\)](#page-17-5)*

*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

the key value).c*[\(SRS\\_CryptoStack\\_00114\)](#page-20-7)*

*[00086,](#page-18-1) [SRS\\_CryptoStack\\_00096\)](#page-19-1)*

<span id="page-47-5"></span>**[SWS\_KeyM\_00102]** dIf a key update operation was successfully performed through CSM operation and KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, then a flag shall be set for this key to indicate, that Csm\_KeySetValid() for the key shall be called during finalization of the key update operation.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

<span id="page-47-2"></span>**[SWS\_KeyM\_00094]** dKeyM\_Update() runs in asynchronous mode. Note that the key handler KeyM\_KH\_Update() is called in synchronous mode. It shall be called therefore

<span id="page-47-3"></span>**[SWS\_KeyM\_00095]** dIf a single key update operation was finished with success or a key update operation has failed because a function call to CSM or key handler has not returned E\_OK or KeyM\_KH\_Update() has provided the operation type KEYM\_KH\_ UPDATE\_FINISH, the callback function KeyM\_CryptoKeyUpdateCallbackNotification()

<span id="page-47-4"></span>**[SWS\_KeyM\_00156]** dThe function that calls KeyM\_Update() shall provide a pointer to a buffer with ResultDataPtr. If KeyM\_Update() accepts the operation by returning E\_ OK the function shall not touch this buffer until the callback notification KeyM\_Crypto KeyUpdateCallbackNotification() has been called. Any results from the KeyM\_Update() operation will be copied into this buffer. The same buffer pointer provided with the call to KeyM\_Update() (ResultDataPtr) will be provided as ResultDataPtr with the callback notification. The callback also indicates the length of the result data and the overall result of the update operation.c*[\(SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00106\)](#page-19-4)*

The result data is either the result from the key handler or, if no key handler is used,

RequestDataPtr Information that comes along with the request RequestDataLength Length of data in the RequestData array

5

48 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

ResponseMaxDataLength Max number of bytes available in ResponseDataPtr

from within the background task.c*[\(SRS\\_CryptoStack\\_00101\)](#page-19-5)*

Info:

contains the M4M5 for a SHE key.

*Service Name* KeyM\_Finalize

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_Finalize (

)

<span id="page-47-0"></span>**8.3.2.4 KeyM\_Finalize**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Parameters (in)*

has to be called.c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00107\)](#page-20-3)*

<span id="page-47-1"></span>**[SWS\_KeyM\_00053] Definition of API function KeyM\_Finalize** d

*Parameters (out)* ResponseDataPtr Data returned by the function.

<span id="page-47-6"></span>const uint8\* RequestDataPtr, uint16 RequestDataLength, uint8\* ResponseDataPtr, uint16 ResponseMaxDataLength

internally. Results will be provided through a callback E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

currently busy with other jobs.

KeyM\_Start operation and returns the key operation into the idle mode. Further key prepare or update operations are not accepted until a new KeyM\_Start operation has been initialized. This function is only available if KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE. In addition, updated key material will be persisted and set into valid state (calling Csm\_KeySet

expected value.

4 *Return value* Std\_ReturnType E\_OK: Operation has been accepted and will be processed

match *Description* The function is used to finalize key update operations. It is typically used in conjunction with the

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_CryptoStack\\_00107,](#page-20-3)*

<span id="page-48-2"></span>**[SWS\_KeyM\_00103]** dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, this function will conclude the key update operation. All keys that have flagged to be

The validation shall be done for all keys that have been updated, even if Csm\_KeySet Valid() returns a failure for one of the keys. This is to finalize as much keys as possible even if one key fails. If at least one key fails, then the overall result is a fail information

<span id="page-48-0"></span>**[SWS\_KeyM\_00104]** dIf KeyMCryptoKeyStartFinalizeFunctionEnabled and Key MCryptoKeyHandlerStartFinalizeEnabled is set to TRUE this function will call KeyM\_ KH\_Finalize() with the exact same parameter as provided with KeyM\_Finalize(). The finalize key handler has to be called BEFORE the validation of the key (the call to Csm\_ KeySetValid()). If the key handler returns E\_OK, then this function will continue its operation as specified. If the key handler finalization function returns E\_NOT\_OK, then no validation shall be done.c*[\(SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00107\)](#page-20-3)*

<span id="page-48-1"></span>**[SWS\_KeyM\_00105]** dThe callback function KeyM\_CryptoKeyFinalizeCallbackNotification() will be called if the operation has finished. The parameter 'ResultDataPtr' of this callback shall provide the buffer pointer 'ResponseDataPtr' provided with the call to KeyM\_Finalize(). The result information provides the residual result of the validation

Since key validation can take considerable amount of time this function is used in asynchronous mode only. Since the key handler is called in synchronous mode it is recommended to call it not from within KeyM\_Finalize() but delegate the call to the

The caller of KeyM\_Finalize() shall provide a buffer that is large enough to store the response. This buffer shall not be touched by the caller if KeyM\_Finalize() returns E\_

49 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

OK until the callback notification has indicated the end of the finalize operation.

*[SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484,](#page-16-5) [SRS\\_BSW\\_00486\)](#page-16-6)*

updated during the session shall be finalized by calling Csm\_KeySetValid().

Valid).

in the callback result.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

of all keys.c*[\(SRS\\_CryptoStack\\_00106\)](#page-19-4)*

Info:

background task.

*Available via* KeyM.h

<span id="page-49-2"></span>**[SWS\_KeyM\_00106]** dAt the end of a key finalize operation, all flags for key validation have to be cleared and the session state shall be set to the init mode. Thus, no further

> KeyNamePtr Points to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in KeyNamePtr. The value 0

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

PENDING

are available.

expected value.

match

set. *Description* The key server requests to verify the provided keys. The key manager performs operation on

c*[\(SRS\\_CryptoStack\\_00114,](#page-20-7) [SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_CryptoStack\\_00119,](#page-21-1) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484,](#page-16-5)*

50 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

provided through callback

*Return value* Std\_ReturnType [KEYM\\_E\\_PENDING](#page-40-8): Operation runs in asynchronous mode, has

indicates that no KeyNamePtr is provided within this function.

number of bytes in ResponseData or left untouched if service runs in asynchronous mode and function returns KEYM\_E\_

been accepted and will be processed internally. Results will be

E\_OK: Operation was successfully performed. Result information

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): The key for this slot has not been

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-40-9): Key operation cannot be

performed because the key name is invalid.

the assigned job and returns the result to the key server who verifies if the results was provided with this key as expected. This function is only available if KeyMCryptoKeyVerifyFunction

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7): Validation cannot be performed yet. KeyM is currently busy with other jobs (for asynchronous mode). [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

key update operations are allowed anymore.c*[\(SRS\\_CryptoStack\\_00120\)](#page-21-3)*

<span id="page-49-1"></span>**[SWS\_KeyM\_00054] Definition of API function KeyM\_Verify** d

<span id="page-49-3"></span>const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (out)* ResponseData Data returned by the function.

Enabled is set to TRUE.

<span id="page-49-0"></span>**8.3.2.5 KeyM\_Verify**

*Service Name* KeyM\_Verify

*Service ID [hex]* 0x08

*Available via* KeyM.h

*[SRS\\_BSW\\_00486\)](#page-16-6)*

*Parameters (in)*

*Syntax* Std\_ReturnType KeyM\_Verify (

)

*Sync/Async* Depends on configuration

*Reentrancy* Non Reentrant

<span id="page-50-5"></span>**[SWS\_KeyM\_00107]** dIf KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE this function is available to perform a verification of a key. This function can always be

<span id="page-50-3"></span>**[SWS\_KeyM\_00108]** dIf KeyMCryptoKeyVerifyAsyncMode is set to FALSE, the function will use KeyMCryptoKey/KeyMCryptoKeyCsmKeyVerifyJobRef to perform a crypto operation. If specified then the configuration KeyMCryptoCsmVerifyJobType shall be specified as well to identify which job shall be called.c*[\(SRS\\_CryptoStack\\_00119,](#page-21-1)*

Since only one input and output buffer is specified, only MAC generate and data decrypt/encrypt operations can be done autonomously in this function. Other operations such as AEAD encrypt/decrypt or MAC verify requires interpretation of structured Re-

<span id="page-50-4"></span>**[SWS\_KeyM\_00109]** dIf KeyMCryptoKeyVerifyAsyncMode is set to TRUE, the function will run in asynchronous mode. The direct function call will return KEYM\_E\_PENDING if the job was accepted or any other return value if the job could not be accepted.

In asynchronous mode, the KeyM\_CryptoKeyVerifyCallbackNotification will provide the result of the crypto job operation.c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_-](#page-19-5)*

This is especially useful if at least one CSM verify job is configured for asynchronous

<span id="page-50-2"></span>**[SWS\_KeyM\_00056] Definition of API function KeyM\_ServiceCertificate** d

<span id="page-50-6"></span>[KeyM\\_ServiceCertificateType](#page-79-4) Service,

5

51 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

const uint8\* CertNamePtr, uint32 CertNameLength, const uint8\* RequestData, uint32 RequestDataLength, uint8\* ResponseData, uint32\* ResponseDataLength

operation. Ideally, the verification is initiated in the background task.

*Syntax* Std\_ReturnType KeyM\_ServiceCertificate (

questData which needs to be interpreted in the key handler verification function.

called and is not bound to a key update session.c*[\(SRS\\_CryptoStack\\_00119\)](#page-21-1)*

*[SRS\\_CryptoStack\\_00022\)](#page-17-6)*

<span id="page-50-0"></span>**8.3.3 Certificate handling**

*Service ID [hex]* 0x09

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-50-1"></span>**8.3.3.1 KeyM\_ServiceCertificate**

*Service Name* KeyM\_ServiceCertificate

)

Info:

*[00101\)](#page-19-5)*

Info:

4

*Parameters (in)*

*Available via* KeyM.h

*Service ID [hex]* 0x13

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

d

*[BSW\\_00484,](#page-16-5) [SRS\\_BSW\\_00486\)](#page-16-6)*

*Service Name* KeyM\_ServiceCertificateByCertId

)

updated

RequestData Information that comes along with the request

expected value.

match

is busy. *Description* The key server requests an operation from the key client. The type of operation is specified in

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_-](#page-16-5)*

<span id="page-51-1"></span>**[SWS\_KeyM\_91016] Definition of API function KeyM\_ServiceCertificateByCertId**

CertId Holds the identifier of the certificate.

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array

5

52 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Parameters (inout)* ResponseDataLength Max number of bytes available in ResponseDataPtr.

*Parameters (out)* ResponseData Data returned by the function.

Service Provides the type of service the key manager has to perform.

RequestDataLength Length of data in the RequestData array

*Parameters (inout)* ResponseDataLength Max number of bytes available in ResponseDataPtr.

*Return value* Std\_ReturnType E\_OK: Service data operation successfully accepted.

CertificateFunctionEnabled is set to TRUE.

*Syntax* Std\_ReturnType KeyM\_ServiceCertificateByCertId (

const uint8\* RequestData, uint32 RequestDataLength, uint8\* ResponseData, uint32\* ResponseDataLength

<span id="page-51-0"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_ServiceCertificateType](#page-79-4) Service,

*Parameters (out)* ResponseData Data returned by the function.

Service Provides the type of service the key manager has to perform. CertNamePtr Points to an array that defines the name of the certificate to be

CertNameLength Specifies the number of bytes in CertNamePtr. The value 0

the first parameter KeyM\_ServiceCertificateType. Certificate operation requests are operated through this function. This function is only available if the configuration parameter KeyMService

indicates that no CertNamePtr is provided within this function.

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

[KEYM\\_E\\_BUSY](#page-40-7) Certificate service cannot be executed, operation

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

[KEYM\\_E\\_BUSY](#page-40-7) Certificate service cannot be executed, operation

certificate shall generate a certificate according to the format, will generate a key pair, either as RSA or ECC, and will store the values in the configured container. The generated certificate will be provided to the key server.

provided back and this function stores now the valid

service checks if the certificate slot is empty and if so will validate the root certificate according to the configured rule

certificate in the configured storage.

and will store the root certificate

4

match.

is busy. *Description* The key server requests an operation from the key client. The type of operation is specified in

<span id="page-52-2"></span>**[SWS\_KeyM\_00110]** dIf KeyMServiceCertificateFunctionEnabled is set to TRUE, this service function is provided to update certificates or certificate information. The type

<span id="page-52-3"></span>**[SWS\_KeyM\_00111]** dA service certificate key handler can be configured to defer the service operation. If KeyMCryptoKeyHandlerServiceCertificateEnabled is set to TRUE, this function will directly call the service certificate key handler by passing the exact parameter to the handler. It will also return the value returned by the handler and no

<span id="page-52-4"></span>**[SWS\_KeyM\_00112]** dIf KeyMCryptoKeyHandlerServiceCertificateEnabled is set to FALSE, the service certificate function will check for the requested service and will perform the requested operation by first searching for a configured certificate by its

<span id="page-52-0"></span>**[SWS\_KeyM\_00113]** dDepending on the Service parameter the following services shall be offered according to [\[SWS\\_KeyM\\_00182\]](#page-52-1). The implementation of either or all of the services are optional.c*[\(SRS\\_CryptoStack\\_00023,](#page-17-7) [SRS\\_CryptoStack\\_00111,](#page-20-5)*

KEYM\_SERVICE\_CERT\_REQUEST\_CSR Key server requests a certificate signing request. Service

KEYM\_SERVICE\_CERT\_UPDATE\_SIGNED\_CSR The key server has modified and signed the certificate. It is

5

53 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KEYM\_SERVICE\_CERT\_SET\_ROOT The key server requests to store a root certificate. The

of operation is specified by the Service parameter.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

expected value.

the parameter KeyM\_ServiceCertificateType. Certificate operation requests are operated through this function. This function is only available if the configuration parameter KeyMService

This function is identical to the function KeyM\_ServiceCertificate(), but uses already the

In consequence there is no need to search the configured certificate by its name.

*Return value* Std\_ReturnType E\_OK: Service data operation successfully accepted.

CertificateFunctionEnabled is set to TRUE.

certificate identifier as parameter.

further operation will be performed.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*Available via* KeyM.h

name.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[SRS\\_CryptoStack\\_00061\)](#page-18-3)*

<span id="page-52-1"></span>**[SWS\_KeyM\_00182]** d

c*()*

certificate. The service checks if a root certificate exists and verifies the new root certificate against the already existing ones. If the validation was successful, the root certificate is

A root certificate shall already exist to allow to validate the intermediate certificate against the root certificate and other certificates that might exist in the chain. The certificate slot is checked to be empty. If the validation was successful, the

certificate. It is verified against the root certificate and other certificates that might exist in the chain. If the validation was

service checks the signature of the list and stores it in the slot if the validation was successful. The revocation list shall then be checked during the verification of certificates if at

4

KEYM\_SERVICE\_CERT\_SET\_INTERMEDIATE The key server requests to store an intermediate certificate.

re-newed in the slot.

certificate is stored in the slot.

least one CRL is available.

successful the certificate is updated.

certificate \_

certificate \_

KEYM\_SERVICE\_CERT\_UPDATE\_ROOT The key server requests to update an existing root

KEYM\_SERVICE\_CERT\_UPDATE\_INTERMEDIATE The key server requests to update an intermediate

KEYM\_SERVICE\_CERT\_UPDATE\_CRL The key server provides a certificate revocation list. The

**Table 8.1: Service Parameters**

c*[\(SRS\\_CryptoStack\\_00023,](#page-17-7) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_CryptoStack\\_00061\)](#page-18-3)*

*Service parameter Request Re-*

KEYM\_SERVICE\_CERT\_SET\_ROOT root certificate \_ KEYM\_SERVICE\_CERT\_UPDATE\_ROOT root certificate \_ KEYM\_SERVICE\_CERT\_SET\_INTERMEDIATE certificate \_

KEYM\_SERVICE\_CERT\_UPDATE\_CRL revocation list \_

In this table the input and output parameters of KeyM\_ServiceCertificate() API depending on

Note: The KeyM\_SetCertificate() function is used to store a given certificate to verify it against a certificate chain. Certificates from the chain can either be provided temporarily in dedicated certificate slots and stored with KeyM\_SetCertificate() or are permanently stored with the KeyM\_ServiceCertificate{ByCertId}(). This can be done, for example, through proprietary operations during the manufacturing process. At least

<span id="page-53-0"></span>**[SWS\_KeyM\_00114]** dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, then a key update session shall be started before a service certificate operation can

54 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

it is necessary for a proper operation, that the root certificate is available.

KEYM\_SERVICE\_CERT\_REQUEST\_CSR \_ certificate

<span id="page-53-1"></span>**[SWS\_KeyM\_00181]** d

CSR

INTERMEDIATE

KEYM\_SERVICE\_CERT\_UPDATE\_SIGNED\_

the Service parameter are specified.

be performed.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125\)](#page-21-4)*

KEYM\_SERVICE\_CERT\_UPDATE\_

AUTOSAR CP R23-11

*sponse*

<span id="page-54-2"></span>**[SWS\_KeyM\_00149]** dThe service operation runs asynchronously and will call KeyM\_ ServiceCertificateCallbackNotification() with results when the operation has finished.c

<span id="page-54-1"></span>**[SWS\_KeyM\_00057] Definition of API function KeyM\_SetCertificate** d

<span id="page-54-4"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId,

*Parameters (in)* CertId Holds the identifier of the certificate

*Return value* Std\_ReturnType E\_OK: Certificate accepted.

the certificate.

operated in the background or main function.

[const KeyM\\_CertDataType\\*](#page-82-5) CertificateDataPtr

CertificateDataPtr Pointer to a structure that provides the certificate data.

expected value.

match *Description* This function provides the certificate data to the key management module to temporarily store

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_-](#page-16-5) [00484,](#page-16-5) [SRS\\_BSW\\_00485\)](#page-16-3)* The KeyM\_SetCertificate() function is used to store a given certificate to verify it against a certificate chain. Certificates from the chain can either be provided temporarily in dedicated certificate slots and stored with KeyM\_SetCertificate() or are permanently stored with the KeyM\_ServiceCertificate(). This can be done, for example, through proprietary operations during the manufacturing process. At least it is necessary for a proper operation, that the root certificate is available.

<span id="page-54-3"></span>**[SWS\_KeyM\_00115]** dIf all parameters are accepted the function shall store the provided certificate data in an internal memory that is assigned to the certificate slot referenced by the given CertId, typically in RAM. Once the certificate is provided the certificate submodule will start parsing the certificate.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

The parsing of a certificate can either be done directly within this function or can be

Note: Setting the certificate and parsing it successfully does not necessarily imply that the certificate is validated in its chain of trust. The parsing is merely a pre-requisite to

55 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

perform a certificate validation which is requested with another function.

E\_NOT\_OK: Certificate could not be set.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101\)](#page-19-5)*

*Syntax* Std\_ReturnType KeyM\_SetCertificate (

<span id="page-54-0"></span>**8.3.3.2 KeyM\_SetCertificate**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* KeyM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* KeyM\_SetCertificate

)

<span id="page-55-2"></span>**[SWS\_KeyM\_00116]** dThe function returns E\_OK if the certificate was basically accepted. Any other return value indicates that the certificate was not accepted. No parsing and validation operation can be performed on this certificate until a new certifi-

Info: The status of the certificate if it is parsed or validated successfully can be checked

<span id="page-55-4"></span>**[SWS\_KeyM\_00166]** dIf the storage class of the certificate referenced by the container KeyMCertificate//KeyMCertificateStorage is set to KEYM\_STORAGE\_IN\_CSM or KEYM\_STORAGE\_IN\_NVM a development error KEYM\_E\_CONFIG\_FAILURE shall be generated. If development mode is disabled the value E\_NOT\_OK shall be

<span id="page-55-3"></span>**[SWS\_KeyM\_00141]** dThe status of a certificate can be reset by calling KeyM\_ SetCertificate() with the corresponding certificate ID but with length information 0. The function will return E\_OK and will reset the status of the certificate to KEYM\_ CERTIFICATE\_NOT\_AVAILABLE (see KeyM\_CertGetStatus()).c*[\(SRS\\_CryptoStack\\_-](#page-19-1)*

cate is provided and accepted.c*[\(SRS\\_CryptoStack\\_00096\)](#page-19-1)*

returned.c*[\(SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00096\)](#page-19-1)*

<span id="page-55-1"></span>**[SWS\_KeyM\_00058] Definition of API function KeyM\_GetCertificate** d

<span id="page-55-5"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertDataType\\*](#page-82-5) CertificateDataPtr

*Return value* Std\_ReturnType E\_OK Certificate data available and provided.

*Description* This function provides the DER encoded certificate data

*Parameters (inout)* CertificateDataPtr Provides a pointer to a certificate data structure. The buffer

located by the pointer in the structure shall be provided by the caller of this function. The length information indicates the maximum length of the buffer when the function is called. If E\_OK is returned, the length information indicates the actual length of

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_READ\\_FAIL](#page-40-11): Certificate cannot be

the certificate data in the buffer.

certificate too small.

56 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

certificate slot is empty.

provided, access denied.

*Parameters (in)* CertId Holds the identifier of the certificate

with KeyM\_CertGetStatus().

*[00096,](#page-19-1) [SRS\\_CryptoStack\\_00115\)](#page-20-0)*

<span id="page-55-0"></span>**8.3.3.3 KeyM\_GetCertificate**

*Service ID [hex]* 0x0b

*Parameters (out)* None

*Available via* KeyM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* KeyM\_GetCertificate

)

*Syntax* Std\_ReturnType KeyM\_GetCertificate (

c*[\(SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-14-11)*

<span id="page-56-2"></span>**[SWS\_KeyM\_00117]** dThis function shall provide DER encoded certificate data referenced by certificate ID. It retrieves the information from the corresponding slot, checks if the data structure references a data buffer that is large enough to store the requested certificate, copies the data into the elements of CertificateDataPtr and adjusts the size. The function returns E\_OK on success, or any other appropriate return value if the certificate data cannot be provided.c*[\(SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_CryptoStack\\_-](#page-19-1)*

<span id="page-56-1"></span>**[SWS\_KeyM\_00059] Definition of API function KeyM\_VerifyCertificates** d

*Parameters (in)* CertId Holds the identifier of the lower certificate in the chain

*Return value* Std\_ReturnType E\_OK: Certificate verification request accepted. Operation will be

callback.

empty.

*Description* This function verifies two certificates that are stored and parsed internally against each other.

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_CryptoStack\\_00111,](#page-20-5)*

<span id="page-56-4"></span>**[SWS\_KeyM\_00118]** dThe function shall validate two certificates referenced by certificate IDs. Both certificate data shall be present, the certificate referenced by Cert UpperId shall have been validated before, otherwise the function will return KEYM\_E\_

<span id="page-56-3"></span>**[SWS\_KeyM\_00119]** dThe function returns E\_OK if the validation request was accepted. Any other return value indicates an error and the validation will not be started.

57 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Only these two certificates are validated against each other.

CertUpperId Holds the identifier of the upper certificate in the chain

currently busy with other jobs.

The certificate referenced with CertId was signed by the certificate referenced with certUpperId.

certificate is not valid.

performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7):Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): One of the certificate slots are

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-40-12): An upper

[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertificateIdType](#page-78-4) CertUpperId

*[BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484\)](#page-16-5)*

<span id="page-56-0"></span>**8.3.3.4 KeyM\_VerifyCertificates**

*Service Name* KeyM\_VerifyCertificates

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* KeyM.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType KeyM\_VerifyCertificates (

*[SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484\)](#page-16-5)*

CERT\_INVALID\_CHAIN\_OF\_TRUST.c*[\(SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*[00096\)](#page-19-1)*

It does not perform the validation operation directly, but in the background. A callback will be called after validation to provide the result.c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_-](#page-19-1)*

<span id="page-57-3"></span>**[SWS\_KeyM\_00123]** dAfter the certificate submodule has successfully validated the certificate, the corresponding public key shall be stored in the assigned key element of the CSM. This allows the application to operate jobs where this key is assigned to.c

<span id="page-57-2"></span>**[SWS\_KeyM\_00139]** dIf a certificate shall be verified but has not yet been parsed, the parsing operation shall be done as soon as possible and the verification process shall

*Return value* Std\_ReturnType E\_OK: Certificate verification request accepted. Operation will be

callback.

empty.

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_CryptoStack\\_00031,](#page-17-3) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484\)](#page-16-5)* The intention of KeyM\_VerifyCertificate() is to autonomously identify the certificates referenced by CertID and the associated certificates in the chain. The certificate that shall be validated is expected to be set prior to this function call with KeyM\_SetCertificate(). If a certificate in the chain is not yet verified, it will be parsed and verified automatically until the complete chain of trust has been parsed and verified up to the root certificate. The verification shall be done from the top of the certificate hierarchy to the bottom. Thus, the function shall first identify the chain of trust and check if the root certificate has been validated. If this is valid, the next intermediate certificate shall be checked

58 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Description* This function verifies a certificate that was previously provided with KeyM\_SetCertificate()

currently busy with other jobs.

certificate is not valid.

against already stored and provided certificates stored with other certificate IDs.

performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): One of the certificate slots are

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-40-12): An upper

be started afterwards.c*[\(SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_CryptoStack\\_00031\)](#page-17-3)*

<span id="page-57-1"></span>**[SWS\_KeyM\_00060] Definition of API function KeyM\_VerifyCertificate** d

<span id="page-57-4"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId

*Parameters (in)* CertId Holds the identifier of the certificate

*[CryptoStack\\_00096\)](#page-19-1)*

*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

<span id="page-57-0"></span>**8.3.3.5 KeyM\_VerifyCertificate**

*Service Name* KeyM\_VerifyCertificate

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* KeyM.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType KeyM\_VerifyCertificate (

until the certificate referenced by CertID is to be verified. The order of the validation is

<span id="page-58-4"></span>**[SWS\_KeyM\_00120]** dThe verification of the certificate(s) shall be done asynchronously. All certificates that are involved in the chain of trust shall be verified, from top to bottom. The callback function KeyM\_CertificateVerifyCallbackNotification() shall be called if the verification has been finished and provide the result of the operation in

<span id="page-58-3"></span>**[SWS\_KeyM\_00121]** dThe function returns E\_OK if the operation has been accepted and can be performed. Any other return value will indicate the appropriate error and

<span id="page-58-2"></span>**[SWS\_KeyM\_00135]** dElements of the certificate associated and defined in KeyMCertificateElement and subcontainers shall be used to verify elements of the certificate according to the configuration. This shall be done for every certificate that has to be

<span id="page-58-1"></span>**[SWS\_KeyM\_00061] Definition of API function KeyM\_VerifyCertificateChain** d

[const KeyM\\_CertDataType\[\]](#page-82-5) certChainData,

CertId Holds the identifier of the last certificate in the chain.

order in the PKI.

array.

*Return value* Std\_ReturnType E\_OK: Certificate verification request accepted. Operation will be

callback.

empty.

5

59 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

certChainData This is a pointer to an array of certificates sorted according to the

performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): One of the certificate slots are

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-40-12): An upper

NumberOfCertificates Defines the number of certificates stored in the CertChainData

currently busy with other jobs.

certificate is not valid.

the callback.c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101\)](#page-19-5)*

the verification will not be started.c*[\(SRS\\_CryptoStack\\_00096\)](#page-19-1)*

verified.c*[\(SRS\\_CryptoStack\\_00031,](#page-17-3) [SRS\\_CryptoStack\\_00111\)](#page-20-5)*

*Syntax* Std\_ReturnType KeyM\_VerifyCertificateChain (

[KeyM\\_CertificateIdType](#page-78-4) CertId,

uint8 NumberOfCertificates

important to meet security requirements.

<span id="page-58-0"></span>**8.3.3.6 KeyM\_VerifyCertificateChain**

*Service Name* KeyM\_VerifyCertificateChain

)

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

4 *Description* This function performs a certificate verification against a list of certificates. It is a pre-requisite

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-14-11) [BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_00484,](#page-16-5) [SRS\\_BSW\\_00485\)](#page-16-3)* The function KeyM\_VerifyCertificateChain() is called when a certificate shall be validated, but there are one or more other certificates that is required for the chain of trust. For example, a PKI consists of four certificates, including the root certificate and the certificate used for authentication. Two other certificates are not permanently available in the configuration and they are just needed to proof the authentication of the one in place. Thus, only the to-be-verified certificate need to be set with KeyM\_SetCertificate() while the other two certificates of the chain can be provided in a temporary buffer. They are needed to complete the chain of trust. The verification will start by identifying the permanently provided certificate, namely the root certificate in-place. This certificate is checked followed by any other permanently stored certificates until the missing one in the chain. These certificates are referenced by certChainData. The first one from the list will be parsed and verified against the last one that has been permanently stored in the certificate submodule. This would be the root certificate in our example. If the first certificate in certChainData can be verified against the root certificate, the next one in certChain Data will be verified against the previously verified until all certificates in certChainData have been verified. The last one in the list will then be used to verify the certificate referenced with CertId. Only the final result of this verification is important and need to be stored. The intermediate results for the verification of certChainData is not important

<span id="page-59-1"></span>**[SWS\_KeyM\_00124]** dThe verification of the certificate(s) shall be done asynchronously. All certificates that are involved in the chain of trust shall be verified, from top to bottom. The callback function KeyM\_CertificateVerifyCallbackNotification() shall be called if the verification has been finished and provide the result of the operation in

<span id="page-59-0"></span>**[SWS\_KeyM\_00125]** dThe function returns E\_OK if the operation has been accepted and can be performed. Any other return value will indicate the appropriate error and

<span id="page-59-2"></span>**[SWS\_KeyM\_00126]** dAfter the certificate submodule has successfully validated the certificate, the corresponding public key shall be stored in the assigned key element of the CSM. This allows the application to operate jobs where this key is assigned to.

This has to be done each time a verification of a certificate was successfully performed,

60 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

regardless of the function call that has been used.c*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

the callback.c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101\)](#page-19-5)*

the verification will not be started.c*[\(SRS\\_CryptoStack\\_00096\)](#page-19-1)*

certificates.

*Available via* KeyM.h

and can be dropped.

that the certificate that shall be checked has already been written with KeyM\_SetCertificate() and that the root certificate is either in the list or is already assigned to one of the other

<span id="page-60-0"></span>**8.3.3.7 KeyM\_CertElementGet**

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* KeyM\_CertElementGet

)

OID.

*Available via* KeyM.h

enough.c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

*[00484\)](#page-16-5)*

*Syntax* Std\_ReturnType KeyM\_CertElementGet (

<span id="page-60-1"></span>**[SWS\_KeyM\_00063] Definition of API function KeyM\_CertElementGet** d

<span id="page-60-3"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertElementIdType](#page-78-5) CertElementId,

uint8\* CertElementData, uint32\* CertElementDataLength

*Parameters (in)* CertId Holds the identifier of the certificate.

CertElementId Specifies the ElementId where the data shall be read from.

E\_NOT\_OK: Element data not found.

the certificate submodule can find the element, e.g. by providing the object identifier (OID). This function is used to retrieve this information if only one element is assigned to the respective

certificate element too small.

certificate slot is empty.

not yet been verified.

with the value zero.

element ID invalid.

the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if the function returns E\_OK. Otherwise, the it will be overwritten

available, the function returns E\_OK and copies the data into this

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID or certificate

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-40-9): The certificate is not valid or has

*Parameters (inout)* CertElementDataLength In: Pointer to a value that contains the maximum data length of

*Parameters (out)* CertElementData Pointer to a data buffer allocated by the caller of this function. If

*Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer.

buffer.

*Description* Provides the content of a specific certificate element. The certificate configuration defines how

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_-](#page-16-5)*

<span id="page-60-2"></span>**[SWS\_KeyM\_00127]** dThe function shall retrieve certificate elements from the certificate as defined in the configuration by searching the object ID in the configured section of the certificate and provide the data from the parsed and validated certificate by copying the content into the provided data buffer when the indicated buffer size is large

61 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-61-0"></span>**8.3.3.8 KeyM\_CertElementGetByIndex**

*Service Name* KeyM\_CertificateElementGetByIndex

)

*Parameters (inout)* CertElementDataLength Ptr

*Service ID [hex]* 0x1b

*Available via* KeyM.h

*[00484\)](#page-16-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_CertificateElementGetByIndex ( [KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertElementIdType](#page-78-5) CertElementId,

> uint8\* CertElementDataPtr, uint32\* CertElementDataLengthPtr

<span id="page-61-2"></span>uint16 Index,

the service interface)

**Index** d

<span id="page-61-1"></span>**[SWS\_KeyM\_91014] Definition of API function KeyM\_CertificateElementGetBy**

CertId Identifier of the certificate where the element shall be read from. CertElementId Specifies the ElementId where the data shall be read from.

In: Pointer to a value that contains the maximum data length of

Out: The data length will be overwritten with the actual length of

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Invalid certificate ID, element

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): No certificate data available, the

KEYM\_E\_CERT\_INVALID: Certificate is not valid or not verified

the function returns E\_OK element data are copied into this

data placed to the buffer if the function returns E\_OK.

E\_NOT\_OK: Unable to read the element data.

Index Specifies the index to the element that shall be read (0..N).

the CertElementData buffer.

ID invalid or index out of range.

certificate element too small.

can have more than one parameter. The index specifies which element shall be read. The function works similar to the KeyM\_CertElementGetFirst/KeyM\_CertElementGetNext, but instead of the iteration, the individual elements can be accessed by index (like the operation in

certificate is empty.

successfully *Description* This function provides the element data of a certificate. The function is used if an element type

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_-](#page-16-5)*

62 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Parameters (out)* CertElementDataPtr Pointer to a data buffer allocated by the caller of this function. If

*Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer.

buffer.

<span id="page-62-0"></span>**8.3.3.9 KeyM\_CertElementGetCount**

*Service Name* KeyM\_CertificateElementGetCount

)

*Service ID [hex]* 0x1c

*Parameters (inout)* None

*Available via* KeyM.h

<span id="page-62-1"></span>**8.3.3.10 KeyM\_CertElementGetFirst**

*Service Name* KeyM\_CertElementGetFirst

)

*Reentrancy* Reentrant Reentrant for one iterator.

*Service ID [hex]* 0x10

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType KeyM\_CertElementGetFirst (

*[00484\)](#page-16-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_CertificateElementGetCount (

uint16\* CountPtr

*Parameters (in)* CertId Identifier of the certificate.

*Return value* Std\_ReturnType E\_OK: Count value has been provided.

<span id="page-62-4"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertElementIdType](#page-78-5) CertElementId,

**Count** d

<span id="page-62-3"></span>**[SWS\_KeyM\_91015] Definition of API function KeyM\_CertificateElementGet**

CertElementId Specifies the certificate element.

*Parameters (out)* CountPtr Pointer to the buffer where the number of available data elements

*Description* This function provides the total number of data elements that are available for the specified

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_-](#page-16-5)*

<span id="page-62-2"></span>**[SWS\_KeyM\_00064] Definition of API function KeyM\_CertElementGetFirst** d

[KeyM\\_CertElementIteratorType\\*](#page-39-6) CertElementIterator,

5

63 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

CertElementId Specifies the CertElementId where the data shall be read from.

[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertElementIdType](#page-78-5) CertElementId,

uint8\* CertElementData, uint32\* CertElementDataLength

*Parameters (in)* CertId Holds the identifier of the certificate.

for this certificate element shall be copied to.

E\_NOT\_OK: Unable to provide the count value.

element ID invalid resp. out of range.

certificate element. Typically, only one data element is available. But in some cases, several data elements can be assigned to one certificate element in a row. This function retrieves the total number of elements. The individual data elements can then accessed with KeyM\_ CertificateElementGetByIndex(). It is similar to the functions KeyM\_CertElementGetFirst/Key M\_CertElementGetNext to retrieve a group of data elements of one certificate element.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID or certificate

4

*Parameters (inout)*

Next().

*Parameters (out)* CertElementData Pointer to a data buffer allocated by the caller of this function. If

buffer. *Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer. The cert

CertElementIterator Pointer to a structure that is allocated and maintained by the

CertElementDataLength In: Pointer to a value that contains the maximum data length of

the function returns E\_OK.

be used for further calls.

certificate element too small.

retrieves the top element from the configured certificate element and initializes the structure KeyM\_CertElementIterator so that consecutive data from this element can be read with KeyM\_

element ID invalid.

certificate is empty.

successfully *Description* This function is used to initialize the interative extraction of a certificate data element. It always

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00312,](#page-13-6) [SRS\\_BSW\\_-](#page-14-11)*

<span id="page-63-0"></span>**[SWS\_KeyM\_00128]** dThe function shall retrieve certificate elements from the certificate as defined in the configuration by searching the object ID in the configured section of the certificate. If no error is detected, the identified data from the parsed and validated shall be provided from the certificate by copying the content into the provided data buffer when the indicated buffer size is large enough and the function shall return E\_OK. Otherwise, any other appropriate error code shall be provided.c*[\(SRS\\_Cryp-](#page-19-1)*

<span id="page-63-1"></span>**[SWS\_KeyM\_00129]** dThe function returns E\_OK, the iterator structure shall be initialized in a way, that further listed elements associated to the referenced certificate

Some certificate elements can contain more than one element associated to an object ID. The function pair of KeyM\_CertElementGetFirst()/ KeyM\_CertElementGetNext() shall be used to retrieve a list of elements one after another. The iterator, which is implementation specific, shall be used to forward iterate through the list of elements.

64 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

element can be retrieved one after another.c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

CertElementGetNext().

*Available via* KeyM.h

*[00357,](#page-14-11) [SRS\\_BSW\\_00484\)](#page-16-5)*

Rationale:

*[toStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00112\)](#page-20-6)*

caller. It shall not be destroyed or altered by the application until all elements have been retrieved through KeyM\_CertElementGet

available, the function returns E\_OK and copies the data into this

E\_NOT\_OK: Element data not found. CertElementIterator cannot

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID or certificate

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): No certificate data available, the

KEYM\_E\_CERT\_INVALID: Certificate is not valid or not verified

the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if

ElementIterator has been initialized accordingly.

<span id="page-64-0"></span>**8.3.3.11 KeyM\_CertElementGetNext**

*Service Name* KeyM\_CertElementGetNext

)

*Reentrancy* Reentrant Reentrant for one iterator.

*Service ID [hex]* 0x11

*Parameters (in)* None

*Available via* KeyM.h

*[CryptoStack\\_00112\)](#page-20-6)*

*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

*[00357\)](#page-14-11)*

*Parameters (inout)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType KeyM\_CertElementGetNext (

uint8\* CertElementData, uint32\* CertElementDataLength

<span id="page-64-1"></span>**[SWS\_KeyM\_00065] Definition of API function KeyM\_CertElementGetNext** d

[KeyM\\_CertElementIteratorType\\*](#page-39-6) CertElementIterator,

CertElementIterator Pointer to a structure that is allocated by the caller and used by

CertElementDataLength In: Pointer to a value that contains the maximum data length of

the function returns E\_OK.

be used for further calls.

certificate element too small.

one certificate element that shall be read one after another. This function can only be called if

element ID invalid.

certificate is empty.

successfully *Description* This function provides further data from a certificate element, e.g. if a set of data are located in

the function KeyM\_CertElementGetFirst() has been called once before.

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00312,](#page-13-6) [SRS\\_BSW\\_-](#page-14-11)*

<span id="page-64-4"></span>**[SWS\_KeyM\_00148]** dThis function can only be called for certificate elements where KeyMCertificateElementHasIteration is set to TRUE. Otherwise, the function shall re-

<span id="page-64-2"></span>**[SWS\_KeyM\_00130]** dThe function KeyM\_CertGetElementFirst() shall be called once with return value E\_OK before the KeyM\_CertGetElementNext() can be called.c*[\(SRS\\_-](#page-20-6)*

<span id="page-64-3"></span>**[SWS\_KeyM\_00131]** dIf KeyM\_CertGetElementNext() returns any other value than E\_ OK, no further function call to KeyM\_CertElementGetNext() is allowed with the iterator structure until a new a successful call to KeyM\_CertElementGetFirst() was performed.c

65 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

turn KEYM\_E\_CERT\_INVALID.c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

*Parameters (out)* CertElementData Pointer to a data buffer allocated by the caller of this function. If

buffer. *Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer. The Cert

until all elements have been read from the list.

ElementIterator has been initialized accordingly.

the function. It shall not be destroyed or altered by the application

available, the function returns E\_OK and copies the data into this

E\_NOT\_OK: Element data not found. CertElementIterator cannot

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Certificate ID or certificate

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): No certificate data available, the

KEYM\_E\_CERT\_INVALID: Certificate is not valid or not verified

the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if

<span id="page-65-4"></span>**[SWS\_KeyM\_00132]** dThe function KeyM\_CertGetElementNext() returns E\_OK and provides further data from the list referenced by certificate and certificate element ID used by the call to KeyM\_CertGetElementFirst().c*[\(SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_-](#page-20-6)*

<span id="page-65-1"></span>**[SWS\_KeyM\_00066] Definition of API function KeyM\_CertGetStatus** d

<span id="page-65-7"></span>[KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertificateStatusType\\*](#page-80-4) Status

*Parameters (in)* CertId Holds the identifier of the certificate

*Parameters (out)* Status Provides the status of the certificate. *Return value* Std\_ReturnType E\_OK Status successfully provided

cate and provide the status on demand.c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357,](#page-14-11) [SRS\\_BSW\\_-](#page-16-5)*

<span id="page-65-5"></span>**[SWS\_KeyM\_00133]** dThe certificate submodule shall maintain the status of a certifi-

<span id="page-65-3"></span>**[SWS\_KeyM\_00134]** dA certificate has the status KEYM\_CERTIFICATE\_VALID if it was parsed and verified completely against other certificates of the PKI. All certificates of the chain of trust are available and verified completely.c*[\(SRS\\_CryptoStack\\_00031,](#page-17-3)*

<span id="page-65-2"></span>**[SWS\_KeyM\_00136]** dA certificate is in the status KEYM\_CERTIFICATE\_INVALID if the contents could not be parsed due to an internal error, e.g. a format error, signature failure period failure or any other failure occurred during the verification.c*[\(SRS\\_Cryp-](#page-20-0)*

<span id="page-65-6"></span>**[SWS\_KeyM\_00137]** dA certificate has the status KEYM\_CERTIFICATE\_PARSED\_ NOT\_VALIDATED if the certificate has been provided e.g. with the function KeyM\_Set Certificate() and has been parsed successfully, but the verification has not yet been

66 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

initiated, e.g. by a call to KeyM\_VerifyCertificate().c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

E\_NOT\_OK Status provision currently not possible. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Invalid certificate ID.

*[CryptoStack\\_00112\)](#page-20-6)*

<span id="page-65-0"></span>**8.3.3.12 KeyM\_CertGetStatus**

*Service Name* KeyM\_CertGetStatus

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Available via* KeyM.h

*[SRS\\_CryptoStack\\_00115\)](#page-20-0)*

*[toStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00023\)](#page-17-7)*

*[00484\)](#page-16-5)*

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType KeyM\_CertGetStatus (

*Description* This function provides the status of a certificate.

<span id="page-66-5"></span>**[SWS\_KeyM\_00138]** dA certificate has the status KEYM\_CERTIFICATE\_NOT\_ PARSED if the certificate was already provided, e.g. with KeyM\_SetCertificate() but the parsing process is still ongoing in the background.c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

<span id="page-66-6"></span>**[SWS\_KeyM\_00140]** dA certificate is in the status KEYM\_CERTIFICATE\_NOT\_ AVAILABLE if the certificate has not yet been provided by a function call KeyM\_Set Certificate() or the function was called with the certificate ID but with certificate length

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-66-4"></span>**[SWS\_KeyM\_00074] Definition of scheduled function KeyM\_MainFunction** d

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00172,](#page-13-7) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_-](#page-16-8)*

67 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Description* Function is called periodically according the specified time interval.

)

)

of 0.c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

<span id="page-66-0"></span>**8.4 Callback notifications**

<span id="page-66-1"></span>**8.5 Call-out definitions**

<span id="page-66-2"></span>**8.6 Scheduled functions**

<span id="page-66-3"></span>**8.6.1 KeyM\_MainFunction**

*Service ID [hex]* 0x19

*[00478\)](#page-16-8)*

*Available via* SchM\_KeyM.h

*Service Name* KeyM\_MainFunction

*Syntax* void KeyM\_MainFunction ( void )

The KeyM module provides no callouts.

This is a list of functions provided for other modules.

element of the key identified by the keyId and stores the key element in the memory location pointed by

the key pointer.

valid.

identified by keyId.

<span id="page-67-0"></span>**8.6.2 KeyM\_MainBackgroudFunction**

*Service Name* KeyM\_MainBackgroundFunction

*Syntax* void KeyM\_MainBackgroundFunction ( void )

**Function** d

*Service ID [hex]* 0x1a

*Available via* SchM\_KeyM.h

<span id="page-67-1"></span>**8.7 Expected interfaces**

<span id="page-67-2"></span>**8.7.1 Mandatory interfaces**

c*[\(SRS\\_CryptoStack\\_00118\)](#page-21-0)*

<span id="page-67-3"></span>**8.7.2 Optional interfaces**

of the module.

ality of the module.

<span id="page-67-4"></span>**[SWS\_KeyM\_00075] Definition of scheduled function KeyM\_MainBackground**

*Description* Function is called from a pre-emptive operating system when no other task operation is needed.

Note: This section defines all interfaces, which are required to fulfill the core function-

Csm\_KeyElementGet Csm.h Retrieves the key element bytes from a specific key

<span id="page-67-5"></span>**[SWS\_KeyM\_00076] Definition of mandatory interfaces in module KeyM** d

Csm\_KeyElementSet Csm.h Sets the given key element bytes to the key

Csm\_KeySetValid Csm.h Sets the key state of the key identified by keyId to

This section defines all interfaces, which are required to fulfill an optional functionality

68 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00172,](#page-13-7) [SRS\\_BSW\\_00310\)](#page-13-5)*

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Can be used for calling time consuming synchronous functions such as KeyM\_KH\_Update().

given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

security events with context data to the IdsM.

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

is generated with the given data.

security events to the IdsM.

IdsM.h This API is the application interface to report

function call).

<span id="page-68-3"></span>**[SWS\_KeyM\_00078] Definition of optional interfaces in module KeyM** d

Det\_ReportError Det.h Service to report development errors. IdsM\_SetSecurityEvent IdsM.h This API is the application interface to report

Csm\_KeyDerive Csm.h Derives a new key by using the key elements in the

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

c*[\(SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_CryptoStack\\_00122,](#page-21-5)*

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

The functional behaviour of key handler functions is described in the respective section

5

69 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-68-2"></span>**[SWS\_KeyM\_00067] Definition of configurable interface KeyM\_KH\_Start** d

[KeyM\\_StartType](#page-77-6) StartType, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

*[SRS\\_BSW\\_00369,](#page-14-0) [SRS\\_BSW\\_00386\)](#page-14-2)*

are not fixed because they are configurable.

of the calling Key Management function.

<span id="page-68-1"></span>**8.7.3.1 KeyM\_KH\_Start**

*Service Name* KeyM\_KH\_Start

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_KH\_Start (

)

<span id="page-68-0"></span>**8.7.3 Configurable interfaces**

Data

Hint:

4

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

expected value.

match *Description* If KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStartFinalize

<span id="page-69-1"></span>**[SWS\_KeyM\_00068] Definition of configurable interface KeyM\_KH\_Prepare** d

*Return value* Std\_ReturnType E\_OK: Start operation successfully performed. Key update

*Parameters (out)* ResponseData Data returned by the function.

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357\)](#page-14-11)*

const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseDataPtr, uint16\* ResponseDataLength

*Parameters (in)* RequestData Information that comes along with the request

*Return value* Std\_ReturnType E\_OK: Service has been accepted and will be processed

*Parameters (out)* ResponseDataPtr Data returned by the function.

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

expected value.

match *Description* If the configuration parameters KeyMCryptoKeyPrepareFunctionEnabled and KeyMCryptoKey

c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-14-11)*

70 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

number of bytes in ResponseData.

HandlerPrepareEnabled are both set to TRUE, then this function will be called immediately when KeyM\_Prepare gets called. The function takes over the task to prepare a key

management operation. The response data will be passed on as is to the caller of Key\_Prepare.

internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

operation.

*Syntax* Std\_ReturnType KeyM\_KH\_Prepare (

)

*Available via* KeyM\_Externals.h

<span id="page-69-0"></span>**8.7.3.2 KeyM\_KH\_Prepare**

*Service Name* KeyM\_KH\_Prepare

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* KeyM\_Externals.h

*[BSW\\_00357\)](#page-14-11)*

*Parameters (in)*

StartType Defines in which mode the key operation shall be executed. RequestData Information that comes along with the request, e.g. signature

operations are now allowed.

Enabled is set to TRUE, this function will be called immediately when KeyM\_Start gets called. The function shall return E\_OK to switch the Key Manager into the active state for any key

E\_NOT\_OK: Start operation not accepted.

number of bytes in ResponseData if function returns E\_OK.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

<span id="page-70-0"></span>**8.7.3.3 KeyM\_KH\_Update**

*Service Name* KeyM\_KH\_Update

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* KeyM\_Externals.h

*Parameters (in)*

*Parameters (inout)*

*Syntax* Std\_ReturnType KeyM\_KH\_Update (

)

<span id="page-70-1"></span>**[SWS\_KeyM\_00069] Definition of configurable interface KeyM\_KH\_Update** d

[KeyM\\_KH\\_UpdateOperationType\\*](#page-39-8) UpdateOperation

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array

a key. *Description* If the configuration item KeyMCryptoKeyHandlerUpdateEnabled is set to TRUE, the KeyM\_

<span id="page-70-2"></span>**[SWS\_KeyM\_00097]** dIf a key handler is used for key update operation (KeyMCrypto KeyHandlerUpdateEnabled is set to TRUE), the Key Manager shall provide a pointer to an internal buffer to the key handler when calling KeyM\_KH\_Update(). This buffer can be used by the key handler to store the key data results during the operation. As a consequence, the KeyM\_Update() function shall not touch this buffer after calling Key M\_KH\_Update() until the key handler returns. The length of the buffer shall be at least as large as the largest value of all KeyMCryptoKey/KeyMCryptoKeyMaxLength defined

71 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

handler. On return, the function provides the status of the key operation.

KeyNamePtr Points to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in KeyNamePtr. The value 0

ResultDataLengthPtr In: Max number of bytes available in ResultDataPtr Out: Actual

KeymId Provides a reference to the crypto key as an index to the crypto

UpdateOperation Provides information to the caller what operation has been

updateOperation indicates a key operation.

performed and how to interpret the ResultData.

E\_BUSY: Service could not be accepted because another

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): A parameter does not have

[KEYM\\_E\\_KEY\\_CERT\\_WRITE\\_FAIL](#page-40-13): Key could not be written. [KEYM\\_E\\_KEY\\_CERT\\_UPDATE\\_FAIL](#page-40-14): General failure on updating

E\_NOT\_OK: General error, no data provided.

operation is already ongoing. Try next time.

expected value. Service discarded.

Update function will not perform any operation but will delegate the operation to the key

indicates that no KeyNamePtr is provided within this function.

key table. In: Providing the key ID if a name was provided and a key was found. Returns 0xFFFFFFFFul if no key was found. Out: Key ID of the key where the operation shall be performed to if

number of bytes in ResultData or 0 if no data available. Unspecified or untouched if return value indicates a failure.

const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResultDataPtr, uint16\* ResultDataLengthPtr, [KeyM\\_CryptoKeyIdType\\*](#page-39-7) KeymId,

*Parameters (out)* ResultDataPtr Data returned by the function.

*Return value* Std\_ReturnType E\_OK: Data returned by this function.

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357\)](#page-14-11)*

in the KeyMCryptoKey container.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

<span id="page-71-3"></span>**[SWS\_KeyM\_00096]** dIf the key handler returns E\_OK and provides the operation type KEYM\_KH\_UPDATE\_KEY\_UPDATE\_REPEAT and ResultDataLengthPtr indicates a value greater than 0 then the key manager shall perform the key update operation according to the configuration (store or derive the key in CSM) and use the data stored

If the update operation was successful, the key handler shall be called again.c*[\(SRS\\_-](#page-20-3)*

Info: The repeated call to the key handler update operation allows the key handler to

<span id="page-71-2"></span>**[SWS\_KeyM\_00093]** dIf the key handler returns and provides the operation type KEYM\_KH\_UPDATE\_FINISH, the key update operation shall finish and use the return value from the key handler.The data buffer from KeyM\_KH\_Update::ResultDataPtr shall be copied to the buffer provided with KeyM\_Update::ResultDataPtr and the Key M\_CryptoKeyUpdateCallbackNotification() function shall be called by the job of the Key

This allows the key handler update operation to provide results back to the key server.

<span id="page-71-1"></span>**[SWS\_KeyM\_00070] Definition of configurable interface KeyM\_KH\_Finalize** d

in ResultDataPtr.

Info:

update several keys at a time.

<span id="page-71-0"></span>**8.7.3.4 KeyM\_KH\_Finalize**

*Service Name* KeyM\_KH\_Finalize

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*[CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00109\)](#page-20-8)*

M\_Update() function.c*[\(SRS\\_CryptoStack\\_00107\)](#page-20-3)*

*Syntax* Std\_ReturnType KeyM\_KH\_Finalize (

const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (in)* RequestData Information that comes along with the request

*Parameters (out)* ResponseData Data returned by the function.

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

*Return value* Std\_ReturnType E\_OK: Operation has been accepted and will be processed

number of bytes in ResponseData.

currently busy with other jobs.

expected value.

match 5

72 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

internally. Results will be provided through a callback E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

4 *Description* If KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStartFinalize

the operation.

*Syntax* Std\_ReturnType KeyM\_KH\_Verify (

)

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357\)](#page-14-11)*

const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (out)* ResponseData Data returned by the function.

VerifyJobRef.

*Available via* KeyM\_Externals.h

*[SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00357\)](#page-14-11)*

<span id="page-72-1"></span>**[SWS\_KeyM\_00071] Definition of configurable interface KeyM\_KH\_Verify** d

*Available via* KeyM\_Externals.h

*Service Name* KeyM\_KH\_Verify

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

<span id="page-72-0"></span>**8.7.3.5 KeyM\_KH\_Verify**

Enabled is set to TRUE, this function will be called immediately when KeyM\_Finalize gets called KeyM\_Finalize() will not perform any operation but will call this key handler function to delegate

KeyNamePtr Pointer to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in keyName. The value 0 indicates

number of bytes in ResponseData.

provided through callback

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

are available.

expected value.

match

set. *Description* If KeyMCryptoKeyHandlerVerifyEnabled is set to TRUE, the KeyM\_Verify function will not

c*[\(SRS\\_CryptoStack\\_00114,](#page-20-7) [SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_CryptoStack\\_00100,](#page-19-3)*

73 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Return value* Std\_ReturnType [KEYM\\_E\\_PENDING](#page-40-8): Operation runs in asynchronous mode, has

that no keyName is provided within this function.

been accepted and will be processed internally. Results will be

E\_OK: Operation was successfully performed. Result information

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-40-10): The key for this slot has not been

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-40-9): Key operation cannot be

performed because the key name is invalid.

perform any operation but will delegate its operation to this service callback. The intention is to perform a verification of input data using the CSM job referenced with KeyMCryptoKeyCsm

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-40-7): Validation cannot be performed yet. KeyM is currently busy with other jobs (for asynchronous mode). [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

<span id="page-73-0"></span>**8.7.3.6 KeyM\_KH\_ServiceCertificate**

*Service Name* KeyM\_KH\_ServiceCertificate

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* KeyM\_Externals.h

**CallbackNotification** d

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310\)](#page-13-5)*

<span id="page-73-1"></span>**8.7.3.7 KeyM\_CryptoKeyUpdateCallbackNotification**

*Syntax* void KeyM\_CryptoKeyUpdateCallbackNotification ( [KeyM\\_ResultType](#page-81-4) Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

*Service Name* KeyM\_CryptoKeyUpdateCallbackNotification

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType KeyM\_KH\_ServiceCertificate (

*Parameters (out)* ResponseData Data returned by the function.

const uint8\* CertName, uint32 CertNameLength, const uint8\* RequestData, uint32 RequestDataLength, uint8\* ResponseData, uint32\* ResponseDataLength

**tificate** d

*Parameters (in)*

<span id="page-73-2"></span>**[SWS\_KeyM\_00072] Definition of configurable interface KeyM\_KH\_ServiceCer-**

perform.

RequestData Information that comes along with the request

expected value.

match *Description* If KeyMCryptoKeyHandlerServiceCertificateEnabled is set to TRUE, this function will be called

<span id="page-73-3"></span>**[SWS\_KeyM\_00077] Definition of configurable interface KeyM\_CryptoKeyUpdate**

<span id="page-73-4"></span>5

74 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

*Return value* Std\_ReturnType E\_OK: Service data operation successfully accepted.

Service Provides the type of service the certificate submodule has to

CertName Points to an array that defines the name of the key to be updated CertNameLength Specifies the number of bytes in keyName. The value 0 indicates

number of bytes in ResponseData.

by KeyM\_ServiceCertificate() to delegate the operation to this user specific service function.

that no keyName is provided within this function.

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-40-5): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-40-6): Parameter size doesn't

[KeyM\\_ServiceCertificateType](#page-79-4) Service,

4

ResultDataPtr Pointer to the data of the result.

*Description* Notifies the application that a crypto key update operation has been finished. This function is

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-13-6)*

<span id="page-74-3"></span>**[SWS\_KeyM\_00150]** dThis callback function indicates the end of a key update operation. It is called after a successful call to KeyM\_Update() that has returned E\_OK and the requested key update operation was finished. It is only needed if KeyMCryptoKey

<span id="page-74-1"></span>**[SWS\_KeyM\_00079] Definition of configurable interface KeyM\_CryptoKeyFinal-**

*Description* Notifies the application that a crypto key finalize operation has been finished. The callback

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-13-6)*

<span id="page-74-2"></span>**[SWS\_KeyM\_00080]** dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE the callback function KeyM\_CryptoKeyFinalizeCallbackNotification() indicates that the finalize operation has been concluded. The result value provides the status of the

75 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Result Contains information about the result of the operation. ResultDataLength ontains the length of the resulting data of this operation.

ResultDataPtr Pointer to the data of the result (the data buffer that has been provided with the service function).

function is only called and needed if KeyMCryptoKeyStartFinalizeFunctionEnabled is set to

used by the key manager.

ManagerEnabled is set to TRUE.c*[\(SRS\\_CryptoStack\\_00106\)](#page-19-4)*

<span id="page-74-0"></span>**8.7.3.8 KeyM\_CryptoKeyFinalizeCallbackNotification**

*Syntax* void KeyM\_CryptoKeyFinalizeCallbackNotification ( [KeyM\\_ResultType](#page-81-4) Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

*Service Name* KeyM\_CryptoKeyFinalizeCallbackNotification

<span id="page-74-4"></span>)

TRUE.

*Available via* KeyM\_Externals.h

*Parameters (in)*

*[BSW\\_00312\)](#page-13-6)*

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**izeCallbackNotification** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

*[BSW\\_00312\)](#page-13-6)*

*Available via* KeyM\_Externals.h

Result Contains information about the result of the operation.

ResultDataLength Contains the length of the resulting data of this operation if any.

finalization operation, if all keys have been validated successfully or not. The Result Data can provide additional information about the finalization operation used to provide

<span id="page-75-1"></span>**[SWS\_KeyM\_00081] Definition of configurable interface KeyM\_CryptoKeyVerify**

ResultDataPtr Pointer to the data of the result.

*Description* Notifies the application that a crypto key verify operation has been finished. This function is

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-13-6)*

<span id="page-75-2"></span>**[SWS\_KeyM\_00151]** dIf KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE and KeyM\_Verify() has been called successfully and returned E\_OK and if KeyMCrypto KeyVerifyAsyncMode is set to TRUE then the Key Manager will perform the verification operation in asynchronous mode. The function KeyM\_CryptoKeyVerifyCallbackNotification() will be called by the Key Manager after the verification for the given key and

76 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

will provide the result.c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101\)](#page-19-5)*

Result Contains information about the result of the operation. KeyId The key identifier where this verification was started for. ResultDataLength Contains the length of the resulting data of this operation if any.

this back to the key server.c*[\(SRS\\_CryptoStack\\_00106\)](#page-19-4)*

<span id="page-75-0"></span>**8.7.3.9 KeyM\_CryptoKeyVerifyCallbackNotification**

*Service Name* KeyM\_CryptoKeyVerifyCallbackNotification

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* KeyM\_Externals.h

*Syntax* void KeyM\_CryptoKeyVerifyCallbackNotification ( [KeyM\\_ResultType](#page-81-4) Result,

> uint16 ResultDataLength, const uint8\* ResultDataPtr

<span id="page-75-3"></span>uint32 KeyId,

used by the key manager.

**CallbackNotification** d

*Parameters (in)*

*[BSW\\_00312\)](#page-13-6)*

<span id="page-76-0"></span>**8.7.3.10 KeyM\_ServiceCertificateCallbackNotification**

*Service Name* <KeyM\_ServiceCertificateCallbackNotification>

)

*Syntax* void <KeyM\_ServiceCertificateCallbackNotification> ( [KeyM\\_CertificateIdType](#page-78-4) CertId,

<span id="page-76-6"></span>[KeyM\\_ResultType](#page-81-4) Result

CallbackNotificationFunc.

of the requested operation.c*[\(SRS\\_CryptoStack\\_00106\)](#page-19-4)*

<span id="page-76-1"></span>**8.7.3.11 KeyM\_CertificateVerifyCallbackNotification**

*Service Name* <KeyM\_CertificateVerifyCallbackNotification>

)

*Return value* Std\_ReturnType E\_OK

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00312\)](#page-13-6)*

**cateCallbackNotification>** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* KeyM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**CallbackNotification>** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

<span id="page-76-3"></span>**[SWS\_KeyM\_00147] Definition of configurable interface <KeyM\_ServiceCertifi-**

*Parameters (in)* CertId The certificate identifier where this service was started for.

*Description* Notifies the application that the certificate service operation has been finished. This function is

<span id="page-76-4"></span>**[SWS\_KeyM\_00152]** dIf KeyMServiceCertificateFunctionEnabled is set to TRUE and KeyM\_ServiceCertificate{ByCertId}() was called successfully by returning E\_OK and KeyMServiceCertificateCallbackNotificationFunc is configured with a valid function name, this function will get called for the corresponding certificate to indicate the result

<span id="page-76-2"></span>**[SWS\_KeyM\_00073] Definition of configurable interface <KeyM\_CertificateVerify**

<span id="page-76-5"></span>5

77 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Result Contains information about the result of the operation.

*Syntax* Std\_ReturnType <KeyM\_CertificateVerifyCallbackNotification> ( [KeyM\\_CertificateIdType](#page-78-4) CertId, [KeyM\\_CertificateStatusType](#page-80-4) Result

*Parameters (in)* CertId The certificate identifier that has been verified.

Result Contains information about the result of the operation.

used by the certificate submodule. This callback is only provided if KeyMServiceCertificate FunctionEnabled is set to TRUE. The function name is configurable by KeyMServiceCertificate

4 *Description* Notifies the application that a certificate verification has been finished. The function name is configurable by KeyMCertificateVerifyCallbackNotificationFunc.

c*[\(SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_-](#page-13-6)*

<span id="page-77-4"></span>**[SWS\_KeyM\_00153]** dIf a certificate verification request was successfully submitted by KeyM\_VerifyCertificate(), KeyM\_VerifyCertificates() or KeyM\_VerifyCertificateChain() by returning E\_OK and KeyMCertificateVerifyCallbackNotificationFunc is configured with a valid function name, this function will get called for the corresponding certificate to indicate the result of the verification operation.c*[\(SRS\\_CryptoStack\\_00106\)](#page-19-4)*

This chapter is an add-on to the specification of the KeyM module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally describes the corresponding AUTOSAR services for SWC generated by the RTE. The interfaces described here will be visible on the VFB and are used to generate the RTE between application and the KEYM

This chapter defines blueprints of the AUTOSAR Interfaces of the Key Manager Service

According to TPS\_GST\_00081 these blueprints are placed in ARPackage /AUTOSAR/

<span id="page-77-5"></span>**[SWS\_KeyM\_00038] Definition of ImplementationDataType KeyM\_StartType** d

5

78 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-77-6"></span>0x01 Key operation starts in OEM

production mode

*Available via* KeyM\_Externals.h

<span id="page-77-0"></span>**8.8 Service Interfaces**

<span id="page-77-1"></span>**8.8.1 Scope of this Chapter**

*[BSW\\_00312\)](#page-13-6)*

module.

(KeyM).

KeyM.

<span id="page-77-2"></span>**8.8.2 Data Types**

<span id="page-77-3"></span>**8.8.2.1 KeyM\_StartType**

*Kind* Type *Derived from* uint8

*Name* KeyM\_StartType

*Range* KEYM\_START\_OEM\_

PRODUCTIONMODE

reserved for user specific

0x02 Key operation starts in workshop mode

extensions

4

*Description* This type specifies in which mode the key operation will start. The OEM production mode provides

<span id="page-78-2"></span>**[SWS\_KeyM\_00300] Definition of ImplementationDataType KeyM\_CertElementId**

<span id="page-78-3"></span>**[SWS\_KeyM\_00301] Definition of ImplementationDataType KeyM\_CertificateId**

79 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

higher privileges compared to workshop mode.

reserved 0x80-0x9F The range from 0x80-0x9F is

KEYM\_START\_ WORKSHOPMODE

*Variation* –

**Type** d

**Type** d

*Available via* Rte\_KeyM\_Type.h

<span id="page-78-0"></span>**8.8.2.2 KeyM\_CertElementIdType**

<span id="page-78-5"></span>*Name* KeyM\_CertElementIdType

*Description* Certificate Element handle.

*Available via* Rte\_KeyM\_Type.h

<span id="page-78-1"></span>**8.8.2.3 KeyM\_CertificateIdType**

<span id="page-78-4"></span>*Name* KeyM\_CertificateIdType

*Description* Certificate handle.

*Available via* Rte\_KeyM\_Type.h

c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

*Kind* Type *Derived from* uint16

*Variation* –

c*[\(SRS\\_CryptoStack\\_00112\)](#page-20-6)*

c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

*Kind* Type *Derived from* uint16

*Variation* –

certificate from the key client.

now signed by the CA.

existing root certificate.

existing CA certificate.

reserved for user specific

revocation list.

extensions

root certificate.

received certificate and has been

CA certificate. pre-requisite: Root certificate shall have been stored beforefor a successful verification.

<span id="page-79-4"></span>0x01 Key server requests to generate a

0x02 Key server returns a previously

0x03 Key server wants to add a new

0x04 Key server wants to update an

0x05 Key server wants to add a new

0x06 Key server wants to update an

0x07 Provide or update a certificate

reserved 0x80-0x9F The range from 0x80-0x9F is

*Description* This type specifies the requested service operation and what information is provided with this

<span id="page-79-2"></span>**[SWS\_KeyM\_91000] Definition of ImplementationDataType KeyM\_KeyCertName**

<span id="page-79-0"></span>**8.8.2.4 KeyM\_ServiceCertificateType**

*Name* KeyM\_ServiceCertificateType

KEYM\_SERVICE\_CERT\_ REQUEST\_CSR

KEYM\_SERVICE\_CERT\_ UPDATE\_SIGNED\_CSR

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_ UPDATE\_ROOT

KEYM\_SERVICE\_CERT\_ SET\_INTERMEDIATE

KEYM\_SERVICE\_CERT\_ UPDATE\_INTERMEDIATE

KEYM\_SERVICE\_CERT\_

UPDATE\_CRL

<span id="page-79-5"></span>function.

<span id="page-79-1"></span>**8.8.2.5 KeyM\_KeyCertNameDataType**

*Name* KeyM\_KeyCertNameDataType

*Kind* Array *Element type* uint8

*Description* Array long enough to store the key or certificate name. baseTypeEncoding = UTF-8

*Size* {ecuc(KeyM/KeyMGeneral/KeyMKeyCertNameMaxLength)} Elements

c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_BSW\\_00494\)](#page-16-9)*

80 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

SET\_ROOT

**cateType** d

*Range*

*Kind* Type *Derived from* uint8

*Variation* –

**DataType** d

*Variation* –

*Available via* Rte\_KeyM\_Type.h

*Available via* Rte\_KeyM\_Type.h

c*[\(SRS\\_CryptoStack\\_00115\)](#page-20-0)*

<span id="page-79-3"></span>**[SWS\_KeyM\_00039] Definition of ImplementationDataType KeyM\_ServiceCertifi-**

<span id="page-80-4"></span>0x00 Certificate successfully parsed

0x02 Certificate has not been parsed so far.

0x03 Certificate parsed but not yet

0x05 Certificate verification failed -

0x06 Certificate verification failed -

0x07 Certificate verification failed -

0x08 Certificate verification failed -

0x09 Certificate verification failed -

0x0A Certificate verification failed -

0x0B Certificate verification failed -

0x01 The certificate is invalid

0x04 Certificate not set

and verified.

validated

(unspedified failure)

Invalid Time Period

Invalid Signature

Invalid Type

Invalid Format

Invalid Content

Invalid Scope

Invalid Chain of Trust

<span id="page-80-0"></span>**8.8.2.6 KeyM\_CertificateStatusType**

*Name* KeyM\_CertificateStatusType

VALID

INVALID

TRUST

INVALID\_TYPE

REVOKED

*Variation* –

*Available via* Rte\_KeyM\_Type.h

**ement }**

KEYM\_CERTIFICATE\_

KEYM\_CERTIFICATE\_

KEYM\_CERTIFICATE\_ NOT\_PARSED

KEYM\_CERTIFICATE\_ PARSED\_NOT\_VALIDATED

KEYM\_CERTIFICATE\_ NOT\_AVAILABLE

KEYM\_E\_CERTIFICATE\_ VALIDITY\_PERIOD\_FAIL

KEYM\_E\_CERTIFICATE\_ SIGNATURE\_FAIL

KEYM\_E\_CERTIFICATE\_ INVALID\_CHAIN\_OF\_

KEYM\_E\_CERTIFICATE\_

KEYM\_E\_CERTIFICATE\_ INVALID\_FORMAT

KEYM\_E\_CERTIFICATE\_ INVALID\_CONTENT

KEYM\_E\_CERTIFICATE\_

*Description* Enumeration of the result type of verification operations.

**mentType\_{KeyMCertificate}\_{KeyMCertificateElement}** d

*Kind* Array *Element type* uint8

*Description* Array long enough to store data

*Name* KeyM\_CertificateElementType\_{KeyMCertificate}\_{KeyMCertificateElement}

*Size* {ecuc(KeyM/KeyMCertificateElement/KeyMCertificateElementMaxLength} Elements

c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_CryptoStack\\_00094\)](#page-18-4)*

<span id="page-80-1"></span>**8.8.2.7 KeyM\_CertificateElementType\_{ KeyMCertificate }\_{ KeyMCertificateEl-**

<span id="page-80-2"></span>**[SWS\_KeyM\_91004] Definition of ImplementationDataType KeyM\_CertificateEle-**

<span id="page-80-5"></span>5

81 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**tusType** d

*Range*

*Kind* Type *Derived from* uint8

<span id="page-80-3"></span>**[SWS\_KeyM\_91003] Definition of ImplementationDataType KeyM\_CertificateSta-**

<span id="page-81-5"></span>4

<span id="page-81-2"></span>**[SWS\_KeyM\_91012] Definition of ImplementationDataType KeyM\_CryptoKey**

c*[\(SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_BSW\\_00494\)](#page-16-9)*

c*[\(SRS\\_CryptoStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_BSW\\_00494\)](#page-16-9)*

<span id="page-81-3"></span>**[SWS\_KeyM\_91008] Definition of ImplementationDataType KeyM\_ResultType** d

<span id="page-81-4"></span>KEYM\_RT\_OK 0x00 Key management operation

KEYM\_RT\_NOT\_OK 0x01 General error occured during key

successful.

0x02 Key or certificate is invalid and

0x03 Key or certificate could not be

0x04 General failure while updating a

0x05 Certificate verification failed -

management operation.

other error codes)

Invalid Chain of Trust

cannot be used for the operation.

key or certificate (error code could not be precised by one of the

written to designated storage.

KeyMCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

*Variation* KeyMCertificate ={ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

*Available via* Rte\_KeyM\_Type.h

**DataType** d

<span id="page-81-0"></span>**8.8.2.8 KeyM\_CryptoKeyDataType**

*Name* KeyM\_CryptoKeyDataType

*Available via* Rte\_KeyM\_Type.h

<span id="page-81-1"></span>**8.8.2.9 KeyM\_ResultType**

*Name* KeyM\_ResultType

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_KeyM\_Type.h

c*[\(SRS\\_CryptoStack\\_00106\)](#page-19-4)*

*Range*

*Description* Byte-pointer to the input or output data

KEYM\_RT\_KEY\_CERT\_

KEYM\_RT\_KEY\_CERT\_

KEYM\_RT\_KEY\_CERT\_

*Description* Specifies the result type of an asynchronous key management function.

82 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

INVALID

TRUST

WRITE\_FAIL

UPDATE\_FAIL

KEYM\_RT\_CERT\_ INVALID\_CHAIN\_OF\_

*Kind* Pointer *Type* uint8\*

*Variation* –

<span id="page-82-0"></span>**8.8.2.10 KeyM\_CertDataType**

*Name* KeyM\_CertDataType

<span id="page-82-5"></span>certDataLength

certData

c*[\(SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_BSW\\_00494\)](#page-16-9)*

*Name* KeyMCertificate\_{KeyMCertificate} *Comment* Service of Certificate sub module

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

5 KEYM\_E\_PARAMETER\_ MISMATCH

7 KEYM\_E\_KEY\_CERT\_ WRITE\_FAIL

9 KEYM\_E\_KEY\_CERT\_ READ\_FAIL

10 KEYM\_E\_KEY\_CERT\_ EMPTY

<span id="page-82-11"></span>INVALID\_CHAIN\_OF\_

83 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

11 KEYM\_E\_CERT\_

<span id="page-82-14"></span>TRUST

<span id="page-82-6"></span>0 E\_OK – 1 E\_NOT\_OK – 2 KEYM\_E\_BUSY – 4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

*Type* uint32

*Type* VoidPtr

*Comment* Length of the certificate data.

caller.

<span id="page-82-4"></span>**[SWS\_KeyM\_00082] Definition of ClientServerInterface KeyMCertificate\_{Key**

<span id="page-82-15"></span><span id="page-82-13"></span><span id="page-82-8"></span><span id="page-82-7"></span>–

<span id="page-82-9"></span>–

<span id="page-82-12"></span>–

<span id="page-82-10"></span>–

–

–

*Description* This structure is used to exchange certificate data through interface functions.

*Kind* Structure

*Variation* – *Available via* KeyM.h

<span id="page-82-1"></span>**8.8.3 Client-Server-Interfaces**

<span id="page-82-2"></span>**8.8.3.1 KeyM\_Certificate**

*IsService* true

**MCertificate}** d

*Possible Errors*

d

*Elements*

<span id="page-82-3"></span>**[SWS\_KeyM\_00041] Definition of ImplementationDataType KeyM\_CertDataType**

*Comment* Pointer references the data for a certificate on a local data area of the

*Operation* GetCertificate

*Variation* –

*Possible Errors* [E\\_OK](#page-82-6)

*Operation* GetStatus

*Variation* –

*Possible Errors* [E\\_OK](#page-82-6)

*Variation* –

*Possible Errors* [E\\_OK](#page-82-6)

*Variation* –

*Operation* VerifyCertificate

*Mapped to API* [KeyM\\_VerifyCertificate](#page-57-4)

*Operation* SetCertificate

*Mapped to API* [KeyM\\_SetCertificate](#page-54-4)

*Parameters*

*Parameters*

*Mapped to API* [KeyM\\_CertGetStatus](#page-65-7)

*Parameters*

*Mapped to API* [KeyM\\_GetCertificate](#page-55-5)

Certificate

[E\\_NOT\\_OK](#page-82-7)

*Comment* Provides the status of a certificate.

Status

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-82-7)

Certificate

[E\\_NOT\\_OK](#page-82-7)

*Direction* IN

*Comment* Verify certificate data from the certificate sub module

*Comment* Read DER encoded certificate data from the certificate sub module

*Type* [KeyM\\_CertDataType](#page-82-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-82-8) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-82-9) [KEYM\\_E\\_KEY\\_CERT\\_READ\\_FAIL](#page-82-10) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-82-11)

*Type* [KeyM\\_CertificateStatusType](#page-80-4)

*Comment* Provides the status type.

*Comment* Provides certificate data to be processed by the certificate sub module

*Type* [KeyM\\_CertDataType](#page-82-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-82-8) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-82-9) [KEYM\\_E\\_KEY\\_CERT\\_WRITE\\_FAIL](#page-82-12)

*Comment* Certificate data

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

5

84 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Direction* INOUT *Comment* Certificate

4

<span id="page-84-1"></span>**[SWS\_KeyM\_00083] Definition of ClientServerInterface KeyMCertificateEle-**

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)} KeyMCertificateElement

*Comment* Provides the content of a specific certificate element. The certificate configuration defines how

Element.SHORT-NAME)}

5

85 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

={ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

<span id="page-84-8"></span><span id="page-84-4"></span><span id="page-84-3"></span>–

<span id="page-84-5"></span>–

<span id="page-84-6"></span>–

the certificate submodule can find the element, e.g. by providing the object identifier (OID). This function is used to retrieve this information if only one element is assigned to the respective

*Type* [KeyM\\_CertificateElementType\\_{KeyMCertificate}\\_{KeyMCertificateElement}](#page-80-5)

MCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificate

*Variation* KeyMCertificate ={ecuc(KeyM/KeyMCertificate.SHORT-NAME)}, Key

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-82-8) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-82-9) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-82-11)

*Name* KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement} *Comment* Service of the certificate sub module to access certificate elements.

> <span id="page-84-2"></span>0 E\_OK – 1 E\_NOT\_OK – 4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

<span id="page-84-7"></span>10 KEYM\_E\_KEY\_CERT\_ EMPTY

6 KEYM\_E\_CERT\_INVALID –

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-82-14)

*Possible Errors* [E\\_OK](#page-82-6)

c*[\(SRS\\_CryptoStack\\_00096\)](#page-19-1)*

*IsService* true

*Possible Errors*

<span id="page-84-0"></span>**8.8.3.2 KeyMCertificateElement**

*Operation* CertificateElementGet

*Mapped to API* [KeyM\\_CertElementGet](#page-60-3)

*Variation* –

*Parameters*

OID.

CertificateElementData

*Direction* OUT *Comment* –

CertificateDataLength *Type* uint32 *Direction* INOUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-82-7) [KEYM\\_E\\_BUSY](#page-82-13)

**ment\_{KeyMCertificate}\_{KeyMCertificateElement}** d

4

*Comment* This operation provides the data of a certificate element. The function is used when an element

*Comment* This is the index to dedicated element in the list

Element.SHORT-NAME)}

*Comment* This operation provides the amount of data elements available for the certificate element. This

one data element is available, the function returns "1".

*Comment* Number of items available for an element

5

86 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

may contain more than one element. The index allows to access the n(th) value of an element.

*Type* [KeyM\\_CertificateElementType\\_{KeyMCertificate}\\_{KeyMCertificateElement}](#page-80-5)

MCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificate

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}, Key

function is useful to retrieve the total amount of data elements available in one certificate element and is used in combination with the operation CertificateElementGetByIndex. If only

This can be considered like an "array" access. Index=0 accesses the first element.

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-84-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-84-5)

[KEYM\\_E\\_CERT\\_INVALID](#page-84-6) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-84-7)

*Type* uint16 *Direction* IN

*Variation* – CertificateElementData

*Direction* OUT *Comment* –

CertificateDataLength *Type* uint32 *Direction* INOUT *Comment* –

*Variation* –

[KEYM\\_E\\_CERT\\_INVALID](#page-84-6) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-84-7)

*Type* uint16 *Direction* OUT

*Variation* –

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-84-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-84-5)

[E\\_NOT\\_OK](#page-84-3)

*Operation* CertificateElementGetCount

*Mapped to API* [KeyM\\_CertificateElementGetCount](#page-62-4)

count

*Possible Errors* [E\\_OK](#page-84-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-84-2)

*Variation* –

*Parameters*

*Parameters*

[E\\_NOT\\_OK](#page-84-3)

*Operation* CertificateElementGetByIndex

*Mapped to API* [KeyM\\_CertificateElementGetByIndex](#page-61-2)

Index

4

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-84-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-84-5)

<span id="page-86-1"></span>**[SWS\_KeyM\_00084] Definition of ClientServerInterface KeyMCryptoKey** d

<span id="page-86-7"></span><span id="page-86-6"></span><span id="page-86-4"></span><span id="page-86-3"></span>–

<span id="page-86-5"></span>–

<span id="page-86-8"></span>–

*Comment* Information that comes along with the request, e.g. signature

<span id="page-86-10"></span><span id="page-86-2"></span>0 E\_OK – E\_NOT\_OK – KEYM\_E\_BUSY – KEYM\_E\_PENDING – KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

<span id="page-86-9"></span>10 KEYM\_E\_KEY\_CERT\_ EMPTY

6 KEYM\_E\_CERT\_INVALID –

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyHandlerStartFinalizeEnabled)} == true

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Comment* Data returned by this operation

5

87 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[KEYM\\_E\\_CERT\\_INVALID](#page-84-6) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-84-7)

*Possible Errors* [E\\_OK](#page-84-2)

c*[\(SRS\\_CryptoStack\\_00096\)](#page-19-1)*

<span id="page-86-0"></span>**8.8.3.3 KeyMCryptoKey**

*IsService* true *Variation* –

*Operation* Finalize *Comment* –

*Mapped to API* [KeyM\\_Finalize](#page-47-6)

RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Possible Errors*

*Parameters*

*Name* KeyMCryptoKey

*Comment* Service of CryptoKey sub module

[E\\_NOT\\_OK](#page-84-3)

4

*Variation* – ResponseMaxDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-86-3)

RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* INOUT *Comment* –

*Variation* –

*Comment* This function intents to start a key update operation.

*Direction* IN

*Type* [KeyM\\_StartType](#page-77-6)

[E\\_NOT\\_OK](#page-86-3)

StartType

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-86-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-86-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyPrepareFunctionEnabled)} == true

*Comment* Information that comes along with the request, e.g. signature

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-86-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-86-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyHandlerStartFinalizeEnabled)} == true

*Comment* Defines in which mode the key operation shall be executed

5

88 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by this operation

*Possible Errors* [E\\_OK](#page-86-2)

*Operation* Prepare *Comment* –

*Possible Errors* [E\\_OK](#page-86-2)

*Operation* Start

*Parameters*

*Mapped to API* [KeyM\\_Start](#page-43-7)

*Parameters*

*Mapped to API* [KeyM\\_Prepare](#page-44-4)

4

*Comment* Information that comes along with the request, e.g. signature

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-86-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-86-5)

*Type* [KeyM\\_KeyCertNameDataType](#page-79-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Comment* Provides the name of the key that shall be verified

*Comment* Information that comes along with the request, e.g. signature

5

89 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by this operation

*Variation* – RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* OUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-86-3)

KeyName

*Direction* IN

*Variation* – KeyNameLength *Type* uint16 *Direction* IN *Comment* – *Variation* – RequestData

*Direction* IN

*Variation* – RequestDataLength

*Type* uint16

*Possible Errors* [E\\_OK](#page-86-2)

*Operation* Update *Comment* –

*Variation* –

*Parameters*

*Mapped to API* [KeyM\\_Update](#page-45-4)

4

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-86-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-86-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyVerifyFunctionEnabled)} == true

*Type* [KeyM\\_KeyCertNameDataType](#page-79-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Comment* Data returned by this operation

5

90 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* The intention is to perform a verification of input data using an assigned crypto job with its key.

*Comment* Provides the name of the key that shall be verified

*Comment* Information that comes along with the request, e.g. signature

*Comment* Data returned by this operation

*Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* OUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-86-3)

KeyName

*Direction* IN

*Variation* – KeyNameLength *Type* uint16 *Direction* IN *Comment* – *Variation* – RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* –

*Possible Errors* [E\\_OK](#page-86-2)

*Operation* Verify

*Parameters*

*Mapped to API* [KeyM\\_Verify](#page-49-3)

4

<span id="page-90-1"></span>**[SWS\_KeyM\_00159] Definition of ClientServerInterface KeyMVerifyCertificateNo-**

*Comment* contains information which certificate is verified.

*Comment* Contains information about the result of the operation.

91 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* This service interface provides callbacks for certificate management operation.

*Comment* Notifies the application that a certificate verification has been finished.

*Type* [KeyM\\_CertificateIdType](#page-78-4)

*Type* [KeyM\\_CertificateStatusType](#page-80-4)

ResponseDataLength *Type* uint16 *Direction* INOUT *Comment* – *Variation* –

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-86-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-86-5)

[KEYM\\_E\\_CERT\\_INVALID](#page-86-8) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-86-9)

[E\\_NOT\\_OK](#page-86-3) [KEYM\\_E\\_BUSY](#page-86-6) [KEYM\\_E\\_PENDING](#page-86-7)

<span id="page-90-0"></span>**8.8.3.4 KeyMVerifyCertificateNotification**

*Name* KeyMVerifyCertificateNotification

*Possible Errors* – – –

*Mapped to API* [<KeyM\\_CertificateVerifyCallbackNotification>](#page-76-5)

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00457\)](#page-15-1)*

<span id="page-90-2"></span>CertId

Result

*Possible Errors* [E\\_OK](#page-86-2)

c*[\(SRS\\_CryptoStack\\_00096\)](#page-19-1)*

*IsService* true *Variation* –

*Variation* –

*Possible Errors* –

*Operation* VerifyNotification

**tification** d

*Parameters*

<span id="page-91-0"></span>**8.8.3.5 KeyMServiceCertificate**

*Name* KeyMServiceCertificate

*Operation* ServiceCertificate

*Mapped to API* [KeyM\\_ServiceCertificate](#page-50-6)

Service

*Direction* IN

*Variation* – CertNamePtr

*Direction* IN *Comment* – *Variation* – CertNameLength *Type* uint32 *Direction* IN

*Variation* – RequestData

*Direction* IN *Comment* – *Variation* – RequestDataLength *Type* uint32 *Direction* IN

*Variation* –

ResponseData

*Type* ConstVoidPtr

*IsService* true

*Possible Errors*

*Parameters*

<span id="page-91-7"></span>**[SWS\_KeyM\_91010] Definition of ClientServerInterface KeyMServiceCertificate** d

<span id="page-91-6"></span><span id="page-91-1"></span> E\_OK Service data operation successfully accepted. E\_NOT\_OK Operation not accepted due to an internal error KEYM\_E\_BUSY Certificate service cannot be executed, operation is busy

<span id="page-91-4"></span><span id="page-91-3"></span><span id="page-91-2"></span>Parameter size doesn't match

<span id="page-91-5"></span>Parameter do not match with expected

*Comment* This service interface provides the certificate management operation.

4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Type* [KeyM\\_ServiceCertificateType](#page-79-4)

*Comment* Provides the type of service the key manager has to perform

*Comment* Specifies the number of bytes in CertNamePtr. The value 0 indicates that no

CertNamePtr is provided within this function.

*Comment* Length of data in the RequestData array

5

92 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Operation to execute the certificate management operation.

*Type* ConstVoidPtr

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

4

*Comment* Max number of bytes available in ResponseDataPtr.

<span id="page-92-7"></span>**[SWS\_KeyM\_91017] Definition of ClientServerInterface KeyMServiceCertificate**

<span id="page-92-1"></span> E\_OK Service data operation successfully accepted. E\_NOT\_OK Operation not accepted due to an internal error KEYM\_E\_BUSY Certificate service cannot be executed, operation is busy

<span id="page-92-6"></span><span id="page-92-4"></span><span id="page-92-3"></span><span id="page-92-2"></span>Parameter size doesn't match

<span id="page-92-5"></span>Parameter do not match with expected

*Type* VoidPtr *Direction* OUT

*Variation* – ResponseDataLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-91-2) [KEYM\\_E\\_BUSY](#page-91-3)

<span id="page-92-0"></span>**8.8.3.6 KeyMServiceCertificatetByCertId**

*Name* KeyMServiceCertificateByCertId

*Operation* ServiceCertificateByCertId

*Mapped to API* [KeyM\\_ServiceCertificateByCertId](#page-51-0)

Service

*Direction* IN

*Variation* – RequestData

*Possible Errors* [E\\_OK](#page-91-1)

*IsService* true

c*()*

**ByCertId** d

*Possible Errors*

*Parameters*

*Comment* Data returned by the service

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-91-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-91-5)

*Comment* This service interface provides the certificate management operation.

4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Type* [KeyM\\_ServiceCertificateType](#page-79-4)

*Comment* Provides the type of service the key manager has to perform

5

93 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Operation to execute the certificate management operation.

*Type* ConstVoidPtr

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

4

*Comment* Length of data in the RequestData array

*Comment* Max number of bytes available in ResponseDataPtr.

<span id="page-93-2"></span>**[SWS\_KeyM\_91018] Definition of ClientServerInterface KeyMServiceCertificate**

*Comment* The service was started for the certificate with this identifier.

5

94 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* This service interface provides callbacks for certificate management operation.

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Comment* Notifies the application that certificate service operation has been finished

*Type* [KeyM\\_CertificateIdType](#page-78-4)

*Comment* Data returned by the service

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-92-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-92-5)

*Direction* IN *Comment* – *Variation* – RequestDataLength *Type* uint32 *Direction* IN

*Variation* – ResponseData

*Variation* – ResponseDataLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-92-2) [KEYM\\_E\\_BUSY](#page-92-3)

<span id="page-93-0"></span>**8.8.3.7 KeyMServiceCertificateNotification**

*Name* KeyMServiceCertificateNotification

*Possible Errors* – – –

*Mapped to API* [<KeyM\\_ServiceCertificateCallbackNotification>](#page-76-6)

*Direction* IN

<span id="page-93-1"></span>CertId

*Possible Errors* [E\\_OK](#page-92-1)

c*()*

**Notification** d

*IsService* true

*Variation* –

*Parameters*

*Operation* ServiceNotification

*Type* VoidPtr *Direction* OUT

4

*Comment* Contains information about the result of the operation.

<span id="page-94-1"></span>**[SWS\_KeyM\_91021] Definition of ClientServerInterface KeyMCryptoKeyNotifica-**

<span id="page-94-2"></span>The callback function is only called and needed if KeyMCryptoKeyStartFinalizeFunctionEnabled

*Comment* Notifies the application that a crypto key finalize operation has been finished.

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyStartFinalizeFunctionEnabled)} == true

*Comment* Contains information about the result of the operation.

*Type* [KeyM\\_ResultType](#page-81-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Comment* Data returned by this operation

95 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Variation* –

*Direction* IN

*Variation* –

*Type* [KeyM\\_ResultType](#page-81-4)

Result

<span id="page-94-0"></span>**8.8.3.8 KeyMCryptoKeyNotification**

*Name* KeyMCryptoKeyNotification *Comment* Service of <module>

*Possible Errors* – – –

is set to TRUE. *Mapped to API* [KeyM\\_CryptoKeyFinalizeCallbackNotification](#page-74-4)

*Direction* IN

*Variation* – ResponseDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* IN

*Variation* –

*Operation* CryptoKeyFinalizeCallbackNotification

Result

*Possible Errors* –

*IsService* true *Variation* –

*Possible Errors* –

c*()*

**tion** d

*Parameters*

*Operation* CryptoKeyUpdateCallbackNotification

Result

*Variation* –

*Possible Errors* –

*Variation* –

*Parameters*

*Parameters*

*Mapped to API* [KeyM\\_CryptoKeyUpdateCallbackNotification](#page-73-4)

*Direction* IN

*Variation* – ResponseDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* IN

*Variation* –

used by the key manager.

*Type* [KeyM\\_ResultType](#page-81-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Comment* Data returned by this operation

5

96 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Operation* CryptoKeyVerifyCallbackNotification

Result

KeyId

*Mapped to API* [KeyM\\_CryptoKeyVerifyCallbackNotification](#page-75-3)

*Direction* IN

*Variation* –

*Variation* – ResultDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResultData

*Direction* IN

*Variation* –

*Type* uint32 *Direction* IN

used by the key manager.

*Type* [KeyM\\_ResultType](#page-81-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-81-5)

*Comment* Data returned by this operation

*Comment* Notifies the application that a crypto key verify operation has been finished. This function is

*Comment* Contains information about the result of the operation.

*Comment* The key identifier where this verification was started for.

*Comment* Notifies the application that a crypto key update operation has been finished. This function is

*Comment* Contains information about the result of the operation.

4

<span id="page-96-4"></span>**[SWS\_KeyM\_00160] Definition of Port KeyMCertificate\_{KeyMCertificate} pro-**

<span id="page-96-6"></span>**[SWS\_KeyM\_91020] Definition of Port KeyMServiceCertificateNotification\_{Key**

*Kind* ProvidedPort *Interface* [KeyMCertificate\\_{KeyMCertificate}](#page-82-15)

*Argument Value(s) Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)} *Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-96-2"></span>**8.8.4.2 KeyMServiceCertificateNotification\_{KeyMCertificate}**

*Kind* RequiredPort *Interface* [KeyMServiceCertificateNotification](#page-93-1)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-96-3"></span>**8.8.4.3 KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}**

<span id="page-96-5"></span>**[SWS\_KeyM\_00162] Definition of Port KeyMCertificateElement\_{KeyMCertifi-**

5

97 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[CertificateElement}](#page-84-8)

*Kind* ProvidedPort *Interface* [KeyMCertificateElement\\_{KeyMCertificate}\\_{KeyM](#page-84-8)

*Possible Errors* –

**vided by module KeyM** d

<span id="page-96-0"></span>**8.8.4 Ports**

c*[\(SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00457\)](#page-15-1)*

<span id="page-96-1"></span>**8.8.4.1 KeyM\_Certificate\_{KeyMCertificate}**

*Name* KeyMCertificate\_{KeyMCertificate}

**MCertificate} required by module KeyM** d

*Description* Port to execute certificate related functions. *Port Defined Type* [KeyM\\_CertificateIdType](#page-78-4)

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

*Name* KeyMServiceCertificateNotification\_{KeyMCertificate}

*Description* Port to execute certificate notification related functions.

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

**cate}\_{KeyMCertificateElement} provided by module KeyM** d

*Name* KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}

4

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)} KeyMCertificateElement = {ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

<span id="page-97-2"></span>**[SWS\_KeyM\_00163] Definition of Port KeyMCryptoKey provided by module Key**

<span id="page-97-3"></span>**[SWS\_KeyM\_00164] Definition of Port KeyMCryptoKeyNotification required by**

98 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateElement/KeyMCertificate

*Description* Port to execute certificate related functions.

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

*Kind* ProvidedPort *Interface* [KeyMCryptoKey](#page-86-10)

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

*Kind* RequiredPort *Interface* [KeyMCryptoKeyNotification](#page-94-2)

*Description* Port to execute crypto key notification related functions.

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

*Description* Port to execute crypto key related functions.

<span id="page-97-1"></span>**8.8.4.5 KeyMCryptoKeyNotification**

*Name* KeyMCryptoKeyNotification

*Port Defined Argument Value(s)*

**M** d

<span id="page-97-0"></span>**8.8.4.4 KeyMCryptoKey**

*Name* KeyMCryptoKey

*Variation* –

**module KeyM** d

*Variation* –

*Type* [KeyM\\_CertificateIdType](#page-78-4)

*Type* [KeyM\\_CertElementIdType](#page-78-5)

ElementId)}

<span id="page-98-0"></span>**8.8.4.6 KeyM\_VerifiyCertificateNotification\_{KeyMCertificate}**

*Kind* RequiredPort *Interface* [KeyMVerifyCertificateNotification](#page-90-2)

**MCertificate} required by module KeyM** d

**provided by module KeyM** d

*Name* KeyMVerifyCertificateNotification\_{KeyMCertificate}

*Description* Port to execute certificate notification related functions. *Variation* KeyMCertificateVerifyCallbackNotificationFunc == NULL

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

<span id="page-98-1"></span>**8.8.4.7 KeyM\_ServiceCertificate\_{KeyMCertificate}**

*Kind* ProvidedPort *Interface* [KeyMServiceCertificate](#page-91-6)

*Argument Value(s) Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

<span id="page-98-2"></span>**8.8.4.8 KeyM\_ServiceCertificateByCertId\_{KeyMCertificate}**

*Kind* ProvidedPort *Interface* [KeyMServiceCertificateByCertId](#page-92-6)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

99 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Argument Value(s) Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-98-5"></span>**[SWS\_KeyM\_91019] Definition of Port KeyMServiceCertificateByCertId\_{Key**

*Name* KeyMServiceCertificate\_{KeyMCertificate}

*Description* Port to execute certificate related functions. *Port Defined Type* [KeyM\\_CertificateIdType](#page-78-4)

**MCertificate} provided by module KeyM** d

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

*Name* KeyMServiceCertificateByCertId\_{KeyMCertificate}

c*[\(SRS\\_CryptoStack\\_00090,](#page-18-5) [SRS\\_CryptoStack\\_00091\)](#page-18-6)*

*Description* Port to execute certificate related functions. *Port Defined Type* [KeyM\\_CertificateIdType](#page-78-4)

<span id="page-98-3"></span>**[SWS\_KeyM\_00161] Definition of Port KeyMVerifyCertificateNotification\_{Key**

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-98-4"></span>**[SWS\_KeyM\_91009] Definition of Port KeyMServiceCertificate\_{KeyMCertificate}**

<span id="page-99-0"></span>**9 Sequence diagrams**

KeyM\_Prepare(Std\_ReturnType, const uint8\*,

KeyM\_Update("SHE", ...)

<span id="page-99-2"></span>**9.2 Store multiple keys**

During finalization the KeyM sets all keys to valid.

of the keys.

KEY)

uint16, uint8\*\*, uint16\*\*)

Configuration item KeyMCryptoKeyStartFinalizeFunctionEnabled assumed to be

Store single key sequence (KeyMCryptoKeyGenerationType==KEYM\_STORED\_KEY)

Application KeyHandler «module»

KeyM\_KH\_Prepare()

**Figure 9.1: Store single key**

Example with StartFinalize enabled and managed by KeyM (no delegation via Key M\_KH\_Start() to key handler). The KeyM\_Prepare() operation is delegated to the key handler. Multiple keys are set or updated using multiple KeyM\_Update() calls. The keys are updated using the Csm\_KeyElementSet() function according to the configuration

Store multiple keys sequence (KeyMCryptoKeyGenerationType==KEYM\_STORED\_

100 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

FALSE, KeyM\_Prepare() is activated and delegated to the key handler.

KeyM\_Update() operation completely covered by KeyM.

«module» KeyM

<span id="page-99-1"></span>**9.1 Store single key**

AUTOSAR CP R23-11

Application KeyHandler «module»

«module» KeyM

> --

KeyM\_Finalize::KeyM\_Finalize (Std\_ReturnType, const uint8\*, uint16,

<span id="page-100-0"></span>**9.3 Derive key**

KeyM\_Verify(Std\_ReturnType, const uint8\*, uint16, const uint8\*, uint16, uint8\*\*, uint16\*\*): int

KeyM\_Start(Std\_ReturnType, KeyM\_StartType, const uint8\*, uint16,

KeyM\_Update("2",...)

KeyM\_Update("3",...)

KeyM\_Update("1", ...)

KeyM\_Prepare(Std\_ReturnType, const uint8\*,

uint8\*\*, uint16\*\*): int

uint16, uint8\*\*, uint16\*\*)

uint8\*\*, uint16\*)

 - 

KeyM\_KH\_Prepare()

 -

MCryptoKeyGenerationType==KEYM\_DERIVED\_KEY).

 -

**Figure 9.2: Store multiple key**

Example using Csm\_KeyDerive sequence instead of Csm\_KeyElementSet() (Key

101 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

 - --

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_XXXVerify(KeyMCryptpKeyCsmVerifyJobRef)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

AUTOSAR CP R23-11

«module» KeyM

KeyM\_Prepare(Std\_ReturnType, const uint8\*, uint16, uint8\*\*, uint16\*\*)

KeyM\_Update("Hugo", ...)

Application KeyHandler «module»

KeyM\_KH\_Prepare()

**Figure 9.3: Derive key**

102 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyDerive(Std\_ReturnType, uint32, uint32)

AUTOSAR CP R23-11

«module» NvM

«module» StbM

<span id="page-102-0"></span>**9.4 Add working certificate**

status = KEYM\_CERTIFICATE\_NOT\_AVAILABLE

KeyM\_SetCertificate(Std\_ReturnType, KeyM\_CertificateIdType, const KeyM\_CertDataType\*)

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

KeyM\_VerifyCertificate(Std\_ReturnType,

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

status = KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED

KeyM\_CertificateIdType)

Application «module»

-

Verifying

Parsing

-

 

 

time stamp check

-

[certificate stored in NvM]

opt

status = KEYM\_CERTIFICATE\_VALID

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

  -

subject check

 - 

 
-

   -

  \$ \$ -

E\_OK

uint32, const uint8\*, uint32, Crypto\_VerifyResultType\*\*)

**Figure 9.4: Add Working Certificate**

103 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

   -

NvM\_ReadBlock(Std\_ReturnType, NvM\_BlockIdType, void\*\*)

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

 

  -

 
     !!  
  "#

\$  !

!

\$ -

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_SignatureVerify(Std\_ReturnType, uint32, Crypto\_OperationModeType, const uint8\*,

 

 

 - 

 

«module» KeyM

AUTOSAR CP R23-11

«module» NvM

% --&' -

)##

(-

 (-%!-

-

! \* 0,

! )-

«module» StbM

 !-"# --\$-

" +, ---)-

> " - # - -/

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

! \* - (- -- +/-/ -

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_SignatureVerify(Std\_ReturnType, uint32, Crypto\_OperationModeType, const uint8\*, uint32, const uint8\*, uint32, Crypto\_VerifyResultType\*\*)

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

 " - )%%--

> 1 (- %-!/

<span id="page-103-0"></span>**9.5 Add root or intermediate certificate**

KeyM\_ServiceCertificate(Std\_ReturnType, KeyM\_ServiceCertificateType, const

 

uint8\*, uint16, const uint8\*, uint16, uint8\*\*, uint16): int

KeyM

-

Parsing

 --- #-(-"-

subject check

Verifying

-

- )-" (-

opt

alt

[Verification successful]

[NvM uesd for Key storage]

[Csm uesd for Key storage]

(-

time stamp check

)--

 ---

Search for KeyMCertificate

 )\*.- -#! - --

 - 1" \*--<sup>1</sup> "! 1" -

> - #-(-" -

**Figure 9.5: Add Root or intermediate Certificate**

104 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

 !- - 2- 2-

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

#! - --

StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

%!-

"\$ ## )\* -#-(-"

Application «module»

--

--

--  

 

  AUTOSAR CP R23-11

«module» Csm

% -

(-

<span id="page-104-0"></span>**10 Configuration specification**

<span id="page-104-1"></span>**10.1 How to read this chapter**

KeyM.

SWS\_BSWGeneral.

<span id="page-104-3"></span>**10.2.1 KeyM**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-104-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-104-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-104-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-144-0) specifies published information of the module KeyM.

<span id="page-104-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the Mcu (Microcontroller Unit) module.

[KeyMCertificate](#page-113-1) 0..65535 This container contains the certificate configuration.

[KeyMCertificateElementVerification](#page-126-1) 0..65535 This container defines if and how certificate elements are to be verified. [KeyMCryptoKey](#page-134-1) 0..65535 This container contains the crypto keys that can be updated. [KeyMGeneral](#page-105-1) 1 This container holds general configuration (parameters) for key manager. [KeyMNvmBlock](#page-140-1) 0..65535 Configuration of optional usage of Nvm in case the KeyM module

105 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

crypto keys or certificates).

requires non volatile memory in the Ecu to store information (e.g.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapter [7](#page-22-0) and Chapter [8.](#page-38-0)

**SWS Item [ECUC\_KeyM\_00001]**

<span id="page-104-4"></span>**Module Name** KeyM

**Post-Build Variant Support** true

KeyMGeneral: EcucParamConfContainerDef

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535 KeyMCertificateElementVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+container

+container

+container

+container

<span id="page-105-1"></span>**Figure 10.1: KeyM Definition**

**Description** This container holds general configuration (parameters) for key manager.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

106 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** Maximum number of certificates defined in a certificate chain.

KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

<span id="page-105-0"></span>**10.2.2 KeyMGeneral**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00002]**

**SWS Item [ECUC\_KeyM\_00008]**

**Type** EcucIntegerParamDef

**Parameter Name** KeyMCertificateChainMaxDepth

**Container Name** KeyMGeneral **Parent Container** [KeyM](#page-104-4)

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**SWS Item [ECUC\_KeyM\_00010]**

**Parameter Name** KeyMCertificateManagerEnabled

AUTOSARParameterDefinition: EcucDefinitionCollection

4

**Pre-compile time** X All Variants

true, the corresponding key handler function shall be provided.

**Pre-compile time** X All Variants

**Description** Enables (TRUE) or disables (FALSE) the part that manages certificates.

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the key handler prepare function call. If set to

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the key handler start and finalize function call. If

5

107 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** Enables (TRUE) or disables (FALSE) the key handler service function call. If set to true,

**Pre-compile time** X All Variants

the certificate submodule function KeyM\_KH\_ServiceCertificate() shall be provided.

set to true, the key handler functions KeyM\_KH\_Start() and KeyM\_KH\_Finalize() shall

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Default value** false

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00018]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00021]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00017]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMCryptoKeyHandlerStartFinalizeEnabled

be provided.

**Parameter Name** KeyMCryptoKeyHandlerServiceCertificateEnabled

**Parameter Name** KeyMCryptoKeyHandlerPrepareEnabled

4

**Description** Enables (TRUE) or disables (FALSE) the call to the key handler update function KeyM\_

**Pre-compile time** X All Variants

KH\_Update(). If set to true, the corresponding key handler function shall be provided.

KH\_Verify(). If set to true, the corresponding key handler function shall be provided.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the call to the key handler verify function KeyM\_

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the part that manages crypto key operations.

**Link time** –

**Post-build time** –

108 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00019]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00020]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00011]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMCryptoKeyManagerEnabled

**Parameter Name** KeyMCryptoKeyHandlerVerifyEnabled

**Parameter Name** KeyMCryptoKeyHandlerUpdateEnabled

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00013]**

**Type** EcucBooleanParamDef

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_KeyM\_00015]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMCryptoKeyVerifyAsyncMode

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00012]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMCryptoKeyStartFinalizeFunctionEnabled

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyPrepareFunctionEnabled

**Description** Enables (TRUE) or disables (FALSE) the prepare function of the key manager. If set to

true, the KeyM\_Prepare() function has to be called accordingly.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the start and Finish function of the key manager.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines if the function KeyM\_Verify() runs in synchronous or

**Link time** –

5

109 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

asynchronous mode

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

If set to true, the KeyM\_Start() and KeyM\_Finalize() functions have to be called.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the verify function of the key manager. If set to true, the KeyM\_Verify() function can be called.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

5

110 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**SWS Item [ECUC\_KeyM\_00006] Parameter Name** KeyMDevErrorDetect **Parent Container** [KeyMGeneral](#page-105-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00078]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMEnableSecurityEventReporting

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00014]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMCryptoKeyVerifyFunctionEnabled

4

**Link time** –

**Post-build time** –

**Description** Maximum length in bytes of certificate or key names used for the service interface.

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function KeyM\_MainFunction in seconds.

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the certificate service function of the key

5

111 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

manager. If set to true, the KeyM\_ServiceCertificate{ByCertId}() function has to be

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-105-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_KeyM\_00016]**

**Type** EcucBooleanParamDef

**Parameter Name** KeyMServiceCertificateFunctionEnabled

called accordingly.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**SWS Item [ECUC\_KeyM\_00007] Parameter Name** KeyMMainFunctionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_KeyM\_00009]**

**Type** EcucIntegerParamDef

**Parameter Name** KeyMKeyCertNameMaxLength

**Value Configuration Class**

the security events that the KeyM module shall report to the IdsM in case the coresponding security related event occurs (and if KeyMEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

4

[KeyMSecurityEventRefs](#page-141-1) 0..1 Container for the references to IdsMEvent elements representing

112 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

KeyMMainFunctionPeriod: EcucFloatParamDef

KeyMKeyCertNameMaxLength: EcucIntegerParamDef

KeyMCryptoKeyManagerEnabled: EcucBooleanParamDef

KeyMCryptoKeyPrepareFunctionEnabled: EcucBooleanParamDef

KeyMCryptoKeyVerifyAsyncMode: EcucBooleanParamDef

KeyMCryptoKeyHandlerStartFinalizeEnabled: EcucBooleanParamDef

KeyMCryptoKeyHandlerUpdateEnabled: EcucBooleanParamDef

KeyMCryptoKeyHandlerServiceCertificateEnabled: EcucBooleanParamDef

> KeyMEnableSecurityEventReporting: EcucBooleanParamDef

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

+parameter

defaultValue = false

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

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: KeyMGeneral Definition**

113 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

min = 1 max = 255

KeyMGeneral: EcucParamConfContainerDef

<span id="page-113-0"></span>**10.2.3 KeyMCertificate**

**Configuration Parameters**

**Parent Container** [KeyM](#page-104-4)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00088] Parameter Name** KeyMCertEncodingType

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00089]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Parameter Name** KeyMCertEncodingTypeCustom

**Description** Customer specific encoding types

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Value Configuration Class**

<span id="page-113-1"></span>**SWS Item [ECUC\_KeyM\_00003] Container Name** KeyMCertificate

**SWS Item [ECUC\_KeyM\_00029] Parameter Name** KeyMCertAlgorithmType

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificate](#page-113-1)

**Description** This container contains the certificate configuration.

**Description** Specify the cryptographic algorithm used by the CA to sign this certificate.

**Range** ECC ECC stands for uncompressed keys only. RSA –

**Link time** –

**Post-build time** –

**Description** Specify in which encoding the certificate will be accepted. If this parameter is not

**Pre-compile time** X All Variants

present, then the KeyM will try to detect the encoding type in a vendor specific way from the received certificate itself, e.g., if vendor supports only DER encoding and the certificate is in a different encoding type then KeyM will reject it; if a vendor supports two encoding types, they may decide which one it is, depending on the certificate data.

CUSTOM Custom value should be selected by KeyMCert

DER Distinguished Encoding Rules

PEM Privacy Enhanced Mail

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

114 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

EncodingTypeCustom.

4

**Link time** –

**Post-build time** –

CRL – CVC –

X509 –

**Link time** –

**Post-build time** –

**Description** Identifier of the certificate. The set of configured identifiers shall be consecutive and

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

115 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CUSTOM.

**Description** Specify in which format the certificate will be provided.

**Pre-compile time** X All Variants

dependency: This parameter shall only be present if KeyMCertEncodingType is set to

**Range** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00023] Parameter Name** KeyMCertificateMaxLength

**Type** EcucIntegerParamDef

**Parent Container** [KeyMCertificate](#page-113-1)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00022] Parameter Name** KeyMCertificateId **Parent Container** [KeyMCertificate](#page-113-1)

gapless.

**Description** Specify the maximum length in bytes of the certificate.

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00028] Parameter Name** KeyMCertFormatType **Parent Container** [KeyMCertificate](#page-113-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** Provides a unique name of the certificate for identification. The certificate provisional will reference certificates by this unique name.

**Link time** –

**Post-build time** –

KEYM\_STORAGE\_IN\_CSM – KEYM\_STORAGE\_IN\_NVM –

KEYM\_STORAGE\_IN\_RAM –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter provides the function name for the callback <KeyM\_CertificateVerify

5

116 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CallbackNotification>. It indicates if a certificate verification operation was finished and

provides its status. If this parameter is omitted, no callback will be provided.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00025]**

**Type** EcucFunctionNameDef

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Default value** –

**Value Configuration Class**

**Range**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00024] Parameter Name** KeyMCertificateName **Parent Container** [KeyMCertificate](#page-113-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00073] Parameter Name** KeyMCertificateStorage **Parent Container** [KeyMCertificate](#page-113-1)

**Type** EcucEnumerationParamDef

**Description** Specify the storage location of the certificate.

**Parameter Name** KeyMCertificateVerifyCallbackNotificationFunc

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specify in which format the certificates public key will be provided. If this parameter is

ECC\_COMPRESS\_INFO\_

RSA –

**Link time** –

**Post-build time** –

**Description** This parameter provides the function name for the service certificate callback <KeyM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

117 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

FROM\_KEY

**Parameter Name** KeyMServiceCertificateCallbackNotificationFunc

provided.

omitted, KeyMCertAlgorithmType shall be used as default value.

**Pre-compile time** X All Variants

ECC ECC stands for uncompressed keys only.

ServiceCertificateCallbackNotification>. It indicates if a certificate service operation was finished and provides its status. If this parameter is not set, no callback will be

–

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00087]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00026]**

**Type** EcucFunctionNameDef

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range**

**Parameter Name** KeyMCertPublicKeyAlgorithmType

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00034]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00077]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00030]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00031]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Value Configuration Class**

**Multiplicity** 0..1

**Value Configuration Class**

**Parameter Name** KeyMCertCsmSignatureGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** KeyMCertCsmSignatureVerifyJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** KeyMCertCsmSignatureVerifyKeyRef

**Description** Reference to the CSM job that is used to verify the signature

**Description** Reference to a CSM job to calculate a signature

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCertCertificateElementRuleRef

**Type** Reference to [KeyMCertificateElementRule](#page-128-1)

validation step.

**Description** Reference to certificate element rules which should be verified within the certification

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

118 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

certificate, e.g. for a certificate signing request (CSR).

**Pre-compile time** X All Variants

dependency: Key will be located in RAM if this configuration item is not present.

dependency: This item is only needed if a signature need to be generated for a

4 **Description** Reference to the CSM key associated to the CSM signature verify job. The Public Key

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

where the key references to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines a reference to the NvMblock where the certificate is going to be stored.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: Only necessary if KeyMCertificateStorage is set to KEYM\_STORAGE\_

119 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** Defines a reference to the associated CSM key where the certificate shall be stored to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only necessary if KeyMCertificateStorage is set to KEYM\_STORAGE\_

**Type** Symbolic name reference to CsmKey

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00074]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00075] Parameter Name** KeyMCertificateNvmBlockRef

**Type** Reference to [KeyMNvmBlock](#page-140-1)

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCertificateCsmKeyTargetRef

**Type** Symbolic name reference to CsmKey

IN\_CSM

IN\_NVM

**Multiplicity Configuration Class**

**Value Configuration Class**

of this certificate shall be set to the key element (CRYPTO\_KE\_SIGNATURE\_KEY)

**SWS Item [ECUC\_KeyM\_00033]**

**Type** Reference to [KeyMCryptoKey](#page-134-1)

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00027]**

**Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertUpperHierarchicalCertRef

**Type** Reference to [KeyMCertificate](#page-113-1)

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00032] Parameter Name** KeyMCertTimebaseRef **Parent Container** [KeyMCertificate](#page-113-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCertPrivateKeyStorageCryptoKeyRef

**Description** Defines a storage location of the private key of a certificate.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Key will be located in RAM if this configuration item is not present.

KeyMCertificateElementVerification with the KeyMCertificateElement of Certificate ValidityPeriodNotBefore or CertificateValidityPeriodNotAfter could be used.

dependency: Key will be located in RAM if this configuration item is not present.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is a reference to an StbM time base to validate the validity period. Alternatively,

**Link time** –

**Post-build time** –

**Description** Identifier of the certificate that is the next higher in the PKI hierarchical structure. The reference points to itself for root certificates.

**Link time** –

**Post-build time** –

[KeyMCertificateElement](#page-124-1) 0..65535 This container contains the certificate element configuration.

120 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**SWS Item [ECUC\_KeyM\_00085]**

**SWS Item [ECUC\_KeyM\_00086] Parameter Name** KeyMCertCsmCustomJobRef **Parent Container** [KeyMCertificateCustomService](#page-120-0)

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** KeyMCertificateCustomService **Parent Container** [KeyMCertificateElement](#page-124-1)

**Type** Symbolic name reference to CsmJob

**Description** The presence of this container defines the custom processing for this certificate.

<span id="page-120-0"></span>**Pre-compile time** X All Variants

**Description** Reference to the CSM job that is used to process the custom actions.

**Link time** –

**Post-build time** –

121 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateId: EcucIntegerParamDef

KeyMCertificateMaxLength: EcucIntegerParamDef

KeyMCertificateVerifyCallbackNotificationFunc: EcucFunctionNameDef

KeyMServiceCertificateCallbackNotificationFunc: EcucFunctionNameDef

min = 0 max = 65535 symbolicNameValue = true

min = 1 max = 65535

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

KeyMCertificateName: EcucStringParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertFormatType: EcucEnumerationParamDef

KeyMCertAlgorithmType: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true KeyMCertCsmSignatureGenerateJobRef: EcucReferenceDef

KeyMCertCsmSignatureVerifyKeyRef: EcucReferenceDef

KeyMCertCsmSignatureVerifyJobRef: EcucReferenceDef

KeyMCertTimebaseRef: EcucReferenceDef

KeyMCertPrivateKeyStorageCryptoKeyRef: EcucReferenceDef

**Figure 10.3**

122 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

X509: EcucEnumerationLiteralDef

CRL: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

RSA: EcucEnumerationLiteralDef ECC: EcucEnumerationLiteralDef

+destination

+destination

+destination

+destination

+destination

CVC: EcucEnumerationLiteralDef

(from Csm)

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from Csm)

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from StbMSynchronizedTimeBase)

KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KEYM\_STORAGE\_IN\_CSM: EcucEnumerationLiteralDef

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+container

KEYM\_STORAGE\_IN\_NVM: EcucEnumerationLiteralDef

KEYM\_STORAGE\_IN\_RAM: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from Csm)

ECC: EcucEnumerationLiteralDef

RSA: EcucEnumerationLiteralDef

ECC\_COMPRESS\_INFO\_FROM\_KEY: EcucEnumerationLiteralDef

CUSTOM: EcucEnumerationLiteralDef

PEM: EcucEnumerationLiteralDef

DER: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+literal

+literal

+literal

+destination

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+container

upperMultiplicity = 1 lowerMultiplicity = 0

KeyM: EcucModuleDef

KeyMCertificateStorage: EcucEnumerationParamDef

KeyMCertificateNvmBlockRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateCsmKeyTargetRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

KeyMCertPublicKeyAlgorithmType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertEncodingType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertEncodingTypeCustom: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4**

123 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

+parameter

+parameter

+parameter

+reference

+parameter

+reference

KeyMCertificateElementId: EcucIntegerParamDef

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 symbolicNameValue = true

EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CertificateVersionNumber: EcucEnumerationLiteralDef CertificateSerialNumber: EcucEnumerationLiteralDef CertificateSignatureAlgorithmID: EcucEnumerationLiteralDef CertificateIssuerName: EcucEnumerationLiteralDef CertificateValidityPeriodNotBefore: EcucEnumerationLiteralDef CertificateValidityPeriodNotAfter: EcucEnumerationLiteralDef CertificateSubjectName: EcucEnumerationLiteralDef

CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm: EcucEnumerationLiteralDef CertificateSubjectPublicKeyInfo\_SubjectPublicKey: EcucEnumerationLiteralDef

CertificateIssuerUniqueIdentifier: EcucEnumerationLiteralDef CertificateSubjectUniqueIdentifier: EcucEnumerationLiteralDef CertificateExtension: EcucEnumerationLiteralDef CertificateSignatureAlgorithm: EcucEnumerationLiteralDef CertificateSignature: EcucEnumerationLiteralDef

CertificateSubjectAuthorization: EcucEnumerationLiteralDef

+literal

+literal

**Figure 10.5: KeyMCertificate Definition**

124 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

RevokedCertificates: EcucEnumerationLiteralDef

upperMultiplicity = 65535 KeyMCertificateElementObjectId:

+destination

+parameter

+parameter

+literal

+literal

+literal

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertUpperHierarchicalCertRef: EcucReferenceDef

+reference

+destination

KeyMCertCertificateElementRuleRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0

+reference

+subContainer

KeyMCertificateElementOfStructure: EcucEnumerationParamDef

+parameter

<span id="page-124-0"></span>**10.2.4 KeyMCertificateElement**

**SWS Item [ECUC\_KeyM\_00035] Container Name** KeyMCertificateElement

**SWS Item [ECUC\_KeyM\_00040]**

**Parent Container** [KeyMCertificateElement](#page-124-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_KeyM\_00036] Parameter Name** KeyMCertificateElementId **Parent Container** [KeyMCertificateElement](#page-124-1)

**Description** Identifier of a certificate element.

**Parameter Name** KeyMCertificateElementHasIteration

**Description** This container contains the certificate element configuration.

**Description** Defines if the certificate element can occur more than one time. If so, the iterator can

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

5

125 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-124-1"></span>be used to retrieve the individual data values of this certificate element.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [KeyMCertificate](#page-113-1)

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 1 .. 65535

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00039]**

**Parent Container** [KeyMCertificateElement](#page-124-1) **Description** Maximum length in bytes

**Type** EcucIntegerParamDef

**Parameter Name** KeyMCertificateElementMaxLength

**Value Configuration Class Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

**Description** This is the object identifier (OID) that is used to identify the certificate element within its

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

used to read the value.

**Description** Certificate elements are stored in ASN.1 format. In this item the type of ASN.1 TLV can

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

CertificateIssuerName –

5

126 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** This defines in which structure the certificate element is located.

be specified (e.g. INTEGER has the value '2'). This can be used to identify only such certificate elements. If the type is different, the element is not included in the search. If KeyMCertificateElementObjectType is not specified, any ASN.1 encoding datatype is

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_KeyM\_00038]**

**Parent Container** [KeyMCertificateElement](#page-124-1)

**Type** EcucEnumerationParamDef

**Parameter Name** KeyMCertificateElementOfStructure

**Range** CertificateExtension –

**SWS Item [ECUC\_KeyM\_00041]**

**Parent Container** [KeyMCertificateElement](#page-124-1)

**Type** EcucIntegerParamDef

**Parameter Name** KeyMCertificateElementObjectType

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00037]**

**Parent Container** [KeyMCertificateElement](#page-124-1)

**Type** EcucStringParamDef

**Parameter Name** KeyMCertificateElementObjectId

element structure.

4

–

–

CertificateIssuerUniqueIdentifier – CertificateSerialNumber – CertificateSignature – CertificateSignatureAlgorithm – CertificateSignatureAlgorithmID – CertificateSubjectAuthorization – CertificateSubjectName – CertificateSubjectPublicKeyInfo\_

PublicKeyAlgorithm

SubjectPublicKey

**Container Name Multiplicity Scope / Dependency**

<span id="page-126-0"></span>**10.2.5 KeyMCertificateElementVerification**

**Container Name** KeyMCertificateElementVerification

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_KeyM\_00004]**

**Parent Container** [KeyM](#page-104-4)

**Configuration Parameters**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

CertificateSubjectPublicKeyInfo\_

CertificateSubjectUniqueIdentifier – CertificateValidityPeriodNotAfter – CertificateValidityPeriodNotBefore – CertificateVersionNumber – RevokedCertificates –

**Link time** –

**Post-build time** –

**Description** This container defines if and how certificate elements are to be verified.

[KeyMCertificateElementCondition](#page-130-1) 1..\* This container contains the configuration of KeyElement

5

127 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-126-1"></span>compare conditions which can be used as arguments for a Key MCertificateElementRule. One KeyMCertificateElement Condition shall contain either one KeyMCertificateElementSwc Callback or one KeyMCertificateElementSwcSRDataElementRef or one KeyMCertificateElementSwcSRDataElementValueRef.

[KeyMCertificateCustomService](#page-120-0) 0..1 The presence of this container defines the custom processing for this certificate.

**Pre-compile time** X All Variants

EcucEnumerationLiteralDef KEYM\_EQUALS\_NOT: EcucEnumerationLiteralDef KEYM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_THAN: EcucEnumerationLiteralDef

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

represents a logical expression with KeyMCertificateElement Condition or other KeyMCertificateElementRule as arguments. All arguments are processed with the operator defined by Key MLogicalOperator, for instance: Argument\_A AND Argument\_B

+literal

+destination

+literal

+literal

+literal

4

[KeyMCertificateElementRule](#page-128-1) 1..\* This container contains the configuration of a mode rule which

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

KeyMCertElementConditionType:

+parameter +literal

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionValue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.6: KeyMCertificateElementVerification Definition**

128 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

+subContainer

+reference

AND Argument\_C.

EcucEnumerationParamDef KEYM\_EQUALS:

**Container Name Multiplicity Scope / Dependency**

+subContainer

**Included Containers**

KeyMCertificateElementVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

KeyMCertificateElementVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

KeyMCertificateElementConditionValue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

KeyMCertificateElementConditionPrimitive: EcucParamConfContainerDef

+subContainer +parameter

KeyMCertificateElementConditionCerificateElement: EcucParamConfContainerDef

KeyMCertificateElementConditionSenderReceiver: EcucParamConfContainerDef

KeyMCertificateElementConditionSenderReceiver: EcucInstanceReferenceDef destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

KeyMCertificateElementConditionArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionArrayElement: EcucParamConfContainerDef

**Figure 10.7: KeyMCertificateElementVerification Definition**

<span id="page-128-1"></span>5

129 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

KeyMCertificateElementConditionArrayElementIndex: EcucIntegerParamDef

+parameter

min = 0 max = 65535

<span id="page-128-0"></span>**10.2.6 KeyMCertificateElementRule**

**SWS Item [ECUC\_KeyM\_00043] Container Name** KeyMCertificateElementRule **Parent Container** [KeyMCertificateElementVerification](#page-126-1)

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

destinationType = AUTOSAR-DATA-PROTOTYPE

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+subContainer

AUTOSAR CP R23-11

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

KeyMCertificateElementConditionPrimitiveValue: EcucIntegerParamDef

max = 18446744073709551615

min = 0

+reference

KeyMCertificateElementConditionArrayElementValue: EcucIntegerParamDef

max = 18446744073709551615

min = 0

+parameter

KEYM\_AND: EcucEnumerationLiteralDef KEYM\_OR: EcucEnumerationLiteralDef

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal

+literal

+destination

4 **Description** This container contains the configuration of a mode rule which represents a logical

**Description** This parameter specifies the logical operator to be used in the logical expression. If the

**Pre-compile time** X All Variants

KEYM\_OR –

**Link time** –

**Post-build time** –

**Description** This is a choice reference either to a condition or another rule serving as

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** Choice reference to [ [KeyMCertificateElementCondition,](#page-130-1) [KeyMCertificateElementRule](#page-128-1) ]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

KeyMLogicalOperator: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMArgumentRef: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.8: KeyMCertificateElementRule Definition**

130 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

sub-expression.

+parameter

+reference

+destination

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00058] Parameter Name** KeyMArgumentRef

**Parent Container** [KeyMCertificateElementRule](#page-128-1)

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00057] Parameter Name** KeyMLogicalOperator **Parent Container** [KeyMCertificateElementRule](#page-128-1)

**Type** EcucEnumerationParamDef

**Range** KEYM\_AND –

expression with KeyMCertificateElementCondition or other KeyMCertificateElement Rule as arguments. All arguments are processed with the operator defined by Key MLogicalOperator, for instance: Argument\_A AND Argument\_B AND Argument\_C.

expression only consists of a single condition this parameter shall not be used.

<span id="page-130-0"></span>**10.2.7 KeyMCertificateElementCondition**

**SWS Item [ECUC\_KeyM\_00042]**

**SWS Item [ECUC\_KeyM\_00044]**

**Parameter Name** KeyMCertElementConditionType **Parent Container** [KeyMCertificateElementCondition](#page-130-1)

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

[KeyMCertificateElementCondition](#page-132-1)

**Value Configuration Class**

**Included Containers**

[Value](#page-132-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00045] Parameter Name** KeyMCertificateElementRef **Parent Container** [KeyMCertificateElementCondition](#page-130-1)

**Value Configuration Class**

**Container Name** KeyMCertificateElementCondition **Parent Container** [KeyMCertificateElementVerification](#page-126-1)

**Description** This container contains the configuration of KeyElement compare conditions which can

**Description** This parameter specifies what kind of comparison that is made for the evaluation of the

KEYM\_EQUALS – KEYM\_EQUALS\_NOT – KEYM\_GREATER\_OR\_EQUAL – KEYM\_LESS\_OR\_EQUAL –

KEYM\_LESS\_THAN –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

131 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

1 This container contains the configuration of a compare value.

SRDataElementValueRef.

mode condition.

**Description** Reference to a certificate element used for the condition.

**Type** Reference to [KeyMCertificateElement](#page-124-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-130-1"></span>be used as arguments for a KeyMCertificateElementRule. One KeyMCertificate ElementCondition shall contain either one KeyMCertificateElementSwcCallback or one KeyMCertificateElementSwcSRDataElementRef or one KeyMCertificateElementSwc

<span id="page-131-0"></span>**10.2.8 KeyMCertificateElementConditionPrimitive**

**Container Name** KeyMCertificateElementConditionPrimitive **Parent Container** [KeyMCertificateElementConditionValue](#page-132-1)

**Parameter Name** KeyMCertificateElementConditionPrimitiveValue **Parent Container** [KeyMCertificateElementConditionPrimitive](#page-131-3)

**Description** This container contains the configuration of a primitive compare value.

<span id="page-131-3"></span>**Pre-compile time** X All Variants

0..\* This container contains the configuration of a array compare

**Link time** –

**Post-build time** –

**Description** This container contains the configuration of a array compare value.

<span id="page-131-5"></span>value.

<span id="page-131-4"></span>5

132 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**SWS Item [ECUC\_KeyM\_00047]**

**SWS Item [ECUC\_KeyM\_00053]**

**Description** Primitive compare value

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-131-1"></span>**10.2.9 KeyMCertificateElementConditionArray**

**Container Name** KeyMCertificateElementConditionArray **Parent Container** [KeyMCertificateElementConditionValue](#page-132-1)

**Container Name Multiplicity Scope / Dependency**

<span id="page-131-2"></span>**10.2.10 KeyMCertificateElementConditionArrayElement**

**Container Name** KeyMCertificateElementConditionArrayElement

**Parent Container** [KeyMCertificateElementConditionArray](#page-131-5)

**SWS Item [ECUC\_KeyM\_00048]**

**SWS Item [ECUC\_KeyM\_00054]**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

[KeyMCertificateElementCondition](#page-131-4)

**Included Containers**

[ArrayElement](#page-131-4)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-132-1"></span>**Post-build time** –

**Description** This container contains the configuration of a array compare value.

**Parameter Name** KeyMCertificateElementConditionArrayElementIndex **Parent Container** [KeyMCertificateElementConditionArrayElement](#page-131-4) **Description** Index to an element of the compare value array.

**Parameter Name** KeyMCertificateElementConditionArrayElementValue **Parent Container** [KeyMCertificateElementConditionArrayElement](#page-131-4) **Description** Value of an array element compare value.

<span id="page-132-0"></span>**10.2.11 KeyMCertificateElementConditionCerificateElement**

**Description** This container contains the configuration of a compare value.

133 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00046]**

**Container Name** KeyMCertificateElementConditionValue **Parent Container** [KeyMCertificateElementCondition](#page-130-1)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00056]**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**SWS Item [ECUC\_KeyM\_00055]**

**Type** EcucIntegerParamDef

0..1 This container contains the configuration of a array compare

0..1 This container contains the configuration of a certificate element

0..1 This container contains the configuration of a primitive compare

0..1 This container contains the configuration of a dynamic compare value in a sender-/receiver interface.

value.

<span id="page-133-1"></span>value.

**Description** This container contains the configuration of a certificate element as a compare value.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This container contains the configuration of a dynamic compare value in a sender-/receiver interface.

**Description** This parameter references a mode in a particular mode request port of a software component that is used for the condition.

<span id="page-133-2"></span>5

134 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

as a compare value.

**Included Containers**

[CerificateElement](#page-133-1)

[SenderReceiver](#page-133-2)

[Array](#page-131-5)

[Primitive](#page-131-3)

[KeyMCertificateElementCondition](#page-131-5)

[KeyMCertificateElementCondition](#page-133-1)

[KeyMCertificateElementCondition](#page-131-3)

[KeyMCertificateElementCondition](#page-133-2)

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00050]**

**SWS Item [ECUC\_KeyM\_00052]**

**SWS Item [ECUC\_KeyM\_00049]**

**SWS Item [ECUC\_KeyM\_00051] Parameter Name** KeyMCertificateElementRef

**Container Name Multiplicity Scope / Dependency**

**Container Name** KeyMCertificateElementConditionCerificateElement

**Parent Container** [KeyMCertificateElementConditionCerificateElement](#page-133-1)

<span id="page-133-0"></span>**10.2.12 KeyMCertificateElementConditionSenderReceiver**

**Container Name** KeyMCertificateElementConditionSenderReceiver

**Parameter Name** KeyMCertificateElementConditionSenderReceiver **Parent Container** [KeyMCertificateElementConditionSenderReceiver](#page-133-2)

**Parent Container** [KeyMCertificateElementConditionValue](#page-132-1)

**Description** Reference to another certificate element.

**Type** Reference to [KeyMCertificateElement](#page-124-1)

**Parent Container** [KeyMCertificateElementConditionValue](#page-132-1)

4

**Link time** –

<span id="page-134-1"></span>**Post-build time** –

**Pre-compile time** X All Variants

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

**Type** Instance reference to AUTOSAR-DATA-PROTOTYPE context:

PORT-PROTOTYPE

**Description** This container contains the crypto keys that can be updated.

**Description** Specifies what type of function for key verification operation is used.

KEYM\_VERIFY\_AEADDECRYPT – KEYM\_VERIFY\_AEADENCRYPT – KEYM\_VERIFY\_DECRYPT – KEYM\_VERIFY\_ENCRYPT – KEYM\_VERIFY\_MACGENERATE –

KEYM\_VERIFY\_MACVERIFY –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

MCryptoKeyVerifyFunctionEnabled is set to TRUE.

5

135 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

dependency: This parameter is only needed if KeymGeneral/KeyMCryptoKey/Key

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00005] Container Name** KeyMCryptoKey

**SWS Item [ECUC\_KeyM\_00067]**

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Parameter Name** KeyMCryptoCsmVerifyJobType

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range**

<span id="page-134-0"></span>**10.2.13 KeyMCryptoKey**

**Parent Container** [KeyM](#page-104-4)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00069] Parameter Name** KeyMCryptoKeyCryptoProps

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Value Configuration Class**

4 **Description** If set, it will provide additional hints to the crypto key that is used by KeyM to identify the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This data may contain static data for key derivation. If a key is configured to be derived

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies how the CryptoKey will be generated. If it is derived from another key or simply stored with KeyElementSet.

KEYM\_STORED\_KEY –

5

136 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Value Configuration Class Pre-compile time** X All Variants

from another key and this configuration item is set, the data will be added as salt.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00068]**

**Type** EcucStringParamDef

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00061]**

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Parameter Name** KeyMCryptoKeyGenerationType

**Type** EcucEnumerationParamDef

**Range** KEYM\_DERIVED\_KEY –

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyGenerationInfo

**Value Configuration Class**

**Type** EcucStringParamDef

key. Typical approach is to set the value to the SHE-Slot ID where the key was placed to. If present, the KeyM will take the information and identify the key by its slot ID. The slot information will be extracted from the corresponding field of the M1M2M3 data.

4

**Description** Identifier of the crypto key. The set of configured identifiers shall be consecutive and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

by this unique key name.

**Description** Provides a unique name of the key for identification. The key master will reference keys

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

137 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00062] Parameter Name** KeyMCryptoKeyName **Parent Container** [KeyMCryptoKey](#page-134-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00060] Parameter Name** KeyMCryptoKeyMaxLength

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [KeyMCryptoKey](#page-134-1)

**SWS Item [ECUC\_KeyM\_00059] Parameter Name** KeyMCryptoKeyId **Parent Container** [KeyMCryptoKey](#page-134-1)

gapless.

**Description** The maximum size in bytes of a CryptoKey.

**SWS Item [ECUC\_KeyM\_00063] Parameter Name** KeyMCryptoKeyStorage **Parent Container** [KeyMCryptoKey](#page-134-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00064]**

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00065]**

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyCsmKeyTargetRef

**Type** Symbolic name reference to CsmKey

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyCsmKeySourceDeriveRef

**Type** Symbolic name reference to CsmKey

derivation of this key.

DERIVED\_KEY

DERIVED\_KEY

**Value Configuration Class**

**Range**

**Description** Specify the storage location of the certificate.

KEYM\_STORAGE\_IN\_CSM – KEYM\_STORAGE\_IN\_NVM –

KEYM\_STORAGE\_IN\_RAM –

**Link time** –

**Post-build time** –

**Description** Defines a reference to the associated CSM key that is used as source for the key

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines a reference to the associated CSM key that shall be generated.

**Link time** –

**Post-build time** –

138 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only needed if KeyMCryptoKeyGenerationType is set to KEYM\_

dependency: Only needed if KeyMCryptoKeyGenerationType is set to KEYM\_

**SWS Item [ECUC\_KeyM\_00066]**

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_KeyM\_00076] Parameter Name** KeyMCryptoKeyNvmBlockRef

**Type** Reference to [KeyMNvmBlock](#page-140-1)

IN\_NVM

**Parent Container** [KeyMCryptoKey](#page-134-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyCsmVerifyJobRef

key.

**Type** Symbolic name reference to CsmJob

**Description** Defines the crypto job that the key verify function can use for verification of a certain

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines a reference to the NvM block where the key is going to be stored.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

139 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only necessary if KeyMCryptoKeyStorage is set to KEYM\_STORAGE\_

KEYM\_STORED\_KEY: EcucEnumerationLiteralDef KEYM\_DERIVED\_KEY: EcucEnumerationLiteralDef

KEYM\_STORAGE\_IN\_CSM: EcucEnumerationLiteralDef KEYM\_STORAGE\_IN\_NVM: EcucEnumerationLiteralDef KEYM\_STORAGE\_IN\_RAM: EcucEnumerationLiteralDef

CsmKey: EcucParamConfContainerDef

CsmJob: EcucParamConfContainerDef

(from Csm)

(from Csm)

KEYM\_VERIFY\_MACGENERATE: EcucEnumerationLiteralDef KEYM\_VERIFY\_MACVERIFY: EcucEnumerationLiteralDef KEYM\_VERIFY\_ENCRYPT: EcucEnumerationLiteralDef KEYM\_VERIFY\_DECRYPT: EcucEnumerationLiteralDef KEYM\_VERIFY\_AEADENCRYPT: EcucEnumerationLiteralDef KEYM\_VERIFY\_AEADDECRYPT: EcucEnumerationLiteralDef

KeyMCryptoKeyCryptoProps: EcucStringParamDef

KeyMNvmBlock: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 65535

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

symbolicNameValue = true KeyMCryptoKeyMaxLength: EcucIntegerParamDef

+parameter

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+literal

+literal

+literal

+literal

+parameter

+destination

+literal

+literal

min = 1 max = 4294967295

KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCryptoKeyId: EcucIntegerParamDef

KeyMCryptoKeyGenerationType: EcucEnumerationParamDef

KeyMCryptoKeyStorage: EcucEnumerationParamDef

KeyMCryptoKeyCsmKeySourceDeriveRef: EcucReferenceDef requiresSymbolicNameValue = true

KeyMCryptoKeyCsmKeyTargetRef: EcucReferenceDef

KeyMCryptoKeyCsmVerifyJobRef: EcucReferenceDef

+reference +destination

KeyMCryptoCsmVerifyJobType: EcucEnumerationParamDef

KeyMCryptoKeyGenerationInfo: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCryptoKeyNvmBlockRef: EcucReferenceDef

**Figure 10.9: KeyMCryptoKey Definition**

140 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+parameter

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCryptoKeyName: EcucStringParamDef

min = 0 max = 65535

<span id="page-140-0"></span>**10.2.14 KeyMNvmBlock**

**Configuration Parameters**

**Parent Container** [KeyM](#page-104-4)

**SWS Item [ECUC\_KeyM\_00070] Container Name** KeyMNvmBlock

**SWS Item [ECUC\_KeyM\_00072] Parameter Name** KeyMNvmBlockWriteDelayed

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_KeyM\_00071] Parameter Name** KeyMNvmBlockDescriptorRef

**Parent Container** [KeyMNvmBlock](#page-140-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parent Container** [KeyMNvmBlock](#page-140-1)

**Multiplicity** 1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Range** 0 .. 65535

**Description** Configuration of optional usage of Nvm in case the KeyM module requires non volatile

**Description** This is the delay time in ms to write a key to NVM after it has been updated. A value of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

delay timer shall be stopped.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the Nvm block description in the Nvm module configuration.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

141 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Type** Symbolic name reference to NvMBlockDescriptor

<span id="page-140-1"></span>memory in the Ecu to store information (e.g. crypto keys or certificates).

0 means, that the key is written immediately after it has been updated. If several keys are update that are assigned to the same container, the first delay time expiration shall be used. All keys that have been updated during that time shall be updated and its

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 (from Nvm)

+destination

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

<span id="page-141-0"></span>**10.2.15 KeyMSecurityEventRefs**

**Parent Container** [KeyMGeneral](#page-105-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_KeyM\_00079] Container Name** KeyMSecurityEventRefs

**SWS Item [ECUC\_KeyM\_00082]**

**Parent Container** [KeyMSecurityEventRefs](#page-141-1)

**Parameter Name** SEV\_CERT\_INTERMEDIATE\_INST\_REQ

**Description** Attempt to install an intermediate certificate.

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

+container

KeyM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> KeyMNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

KeyMNvmBlockWriteDelayed: EcucIntegerParamDef

**Figure 10.10: KeyMNvmBlock Definition**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Link time** –

5

142 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

<span id="page-141-1"></span>that the KeyM module shall report to the IdsM in case the coresponding security related event occurs (and if KeyMEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

security events. **Tags:** atp.Status=draft

+reference

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

143 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Tags:** atp.Status=draft

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_KeyM\_00081]**

**Parameter Name** SEV\_CERT\_ROOT\_UPD\_REQ **Parent Container** [KeyMSecurityEventRefs](#page-141-1)

**Description** Attempt to update an existing root certificate.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00080]**

**Parameter Name** SEV\_CERT\_ROOT\_INST\_REQ **Parent Container** [KeyMSecurityEventRefs](#page-141-1)

**Description** Attempt to install a root certificate.

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_KeyM\_00083]**

**Parent Container** [KeyMSecurityEventRefs](#page-141-1)

**Parameter Name** SEV\_CERT\_INTERMEDIATE\_UPD\_REQ

**Type** Symbolic name reference to IdsMEvent

**Description** Attempt to update an existing intermediate certificate. **Tags:** atp.Status=draft

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A request to verify a certificate against a certificate chain was not successful.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

144 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Tags:** atp.Status=draft

**Type** Symbolic name reference to IdsMEvent

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to IdsMEvent

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_KeyM\_00084] Parameter Name** SEV\_CERT\_VERIF\_FAILED **Parent Container** [KeyMSecurityEventRefs](#page-141-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

+destination

+destination

+destination

+destination

KeyMGeneral: EcucParamConfContainerDef

KeyMEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+parameter

+reference

<span id="page-144-0"></span>**10.3 Published Information**

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

environment. It thus contains version and manufacturer information.

SEV\_CERT\_ROOT\_INST\_REQ: EcucReferenceDef

SEV\_CERT\_ROOT\_UPD\_REQ: EcucReferenceDef

SEV\_CERT\_INTERMEDIATE\_INST\_REQ: EcucReferenceDef

+reference +destination

SEV\_CERT\_INTERMEDIATE\_UPD\_REQ: EcucReferenceDef

SEV\_CERT\_VERIF\_FAILED: EcucReferenceDef

**Figure 10.11: KeyMSecurityEventRefs Definition**

For details refer to the chapter 10.3 'Published Information' in SWS\_BSWGeneral.

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW

145 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyMSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

<span id="page-145-0"></span>**A Not applicable requirements**

*[BSW\\_00483\)](#page-16-19)*

<span id="page-145-1"></span>**[SWS\_KeyM\_00174]** dThese requirements are not applicable to this specification.c*[\(SRS\\_CryptoStack\\_00003,](#page-16-10) [SRS\\_CryptoStack\\_00006,](#page-16-11) [SRS\\_CryptoStack\\_-](#page-16-12) [00008,](#page-16-12) [SRS\\_CryptoStack\\_00009,](#page-16-13) [SRS\\_CryptoStack\\_00014,](#page-17-8) [SRS\\_CryptoStack\\_-](#page-17-9) [00015,](#page-17-9) [SRS\\_CryptoStack\\_00019,](#page-17-10) [SRS\\_CryptoStack\\_00020,](#page-17-11) [SRS\\_CryptoStack\\_-](#page-17-12) [00021,](#page-17-12) [SRS\\_CryptoStack\\_00024,](#page-17-13) [SRS\\_CryptoStack\\_00026,](#page-17-14) [SRS\\_CryptoStack\\_-](#page-17-15) [00034,](#page-17-15) [SRS\\_CryptoStack\\_00036,](#page-18-7) [SRS\\_CryptoStack\\_00075,](#page-18-8) [SRS\\_CryptoStack\\_-](#page-18-9) [00076,](#page-18-9) [SRS\\_CryptoStack\\_00079,](#page-18-10) [SRS\\_CryptoStack\\_00081,](#page-18-11) [SRS\\_CryptoStack\\_-](#page-18-12) [00082,](#page-18-12) [SRS\\_CryptoStack\\_00084,](#page-18-13) [SRS\\_CryptoStack\\_00088,](#page-18-14) [SRS\\_CryptoStack\\_-](#page-18-15) [00089,](#page-18-15) [SRS\\_CryptoStack\\_00095,](#page-18-16) [SRS\\_CryptoStack\\_00097,](#page-19-6) [SRS\\_CryptoStack\\_-](#page-19-7) [00098,](#page-19-7) [SRS\\_CryptoStack\\_00102,](#page-19-8) [SRS\\_CryptoStack\\_00104,](#page-19-9) [SRS\\_CryptoStack\\_-](#page-21-5) [00122,](#page-21-5) [SRS\\_CryptoStack\\_00123,](#page-21-6) [SRS\\_CryptoStack\\_00124,](#page-21-7) [SRS\\_BSW\\_00005,](#page-13-8) [SRS\\_BSW\\_00161,](#page-13-9) [SRS\\_BSW\\_00162,](#page-13-10) [SRS\\_BSW\\_00168,](#page-13-11) [SRS\\_BSW\\_00336,](#page-13-12) [SRS\\_-](#page-14-12) [BSW\\_00351,](#page-14-12) [SRS\\_BSW\\_00375,](#page-14-13) [SRS\\_BSW\\_00406,](#page-14-14) [SRS\\_BSW\\_00413,](#page-14-15) [SRS\\_-](#page-15-2) [BSW\\_00416,](#page-15-2) [SRS\\_BSW\\_00417,](#page-15-3) [SRS\\_BSW\\_00419,](#page-15-4) [SRS\\_BSW\\_00422,](#page-15-5) [SRS\\_-](#page-15-6) [BSW\\_00425,](#page-15-6) [SRS\\_BSW\\_00432,](#page-15-7) [SRS\\_BSW\\_00448,](#page-15-8) [SRS\\_BSW\\_00449,](#page-15-9) [SRS\\_-](#page-15-10) [BSW\\_00452,](#page-15-10) [SRS\\_BSW\\_00453,](#page-15-11) [SRS\\_BSW\\_00454,](#page-15-12) [SRS\\_BSW\\_00456,](#page-15-13) [SRS\\_-](#page-15-14) [BSW\\_00458,](#page-15-14) [SRS\\_BSW\\_00459,](#page-15-15) [SRS\\_BSW\\_00461,](#page-15-16) [SRS\\_BSW\\_00462,](#page-15-17) [SRS\\_-](#page-15-18) [BSW\\_00466,](#page-15-18) [SRS\\_BSW\\_00469,](#page-15-19) [SRS\\_BSW\\_00470,](#page-15-20) [SRS\\_BSW\\_00471,](#page-16-14) [SRS\\_-](#page-16-15) [BSW\\_00472,](#page-16-15) [SRS\\_BSW\\_00473,](#page-16-16) [SRS\\_BSW\\_00479,](#page-16-17) [SRS\\_BSW\\_00481,](#page-16-18) [SRS\\_-](#page-16-19)*

146 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-146-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R22-11.**

**Number Heading**

**Number Heading**

[\[SWS\\_KeyM\\_00182\]](#page-52-1) [\[SWS\\_KeyM\\_00731\]](#page-30-2)

[\[SWS\\_KeyM\\_00027\]](#page-31-0)

[\[SWS\\_KeyM\\_00083\]](#page-84-1)

[\[SWS\\_KeyM\\_00117\]](#page-56-2)

[\[SWS\\_KeyM\\_00147\]](#page-76-3)

<span id="page-146-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-146-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_KeyM\\_00054\]](#page-49-1) Definition of API function KeyM\_Verify

Notification>

[\[SWS\\_KeyM\\_00172\]](#page-35-2) Security events for KeyM

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-146-1"></span>**B.1 Specification Item History of this document compared to AU-**

**Table B.1: Added Specification Items in R23-11**

[\[SWS\\_KeyM\\_91021\]](#page-94-1) Definition of ClientServerInterface KeyMCryptoKeyNotification

[\[SWS\\_KeyM\\_00038\]](#page-77-5) Definition of ImplementationDataType KeyM\_StartType

[\[SWS\\_KeyM\\_00056\]](#page-50-2) Definition of API function KeyM\_ServiceCertificate [\[SWS\\_KeyM\\_00058\]](#page-55-1) Definition of API function KeyM\_GetCertificate

[\[SWS\\_KeyM\\_00078\]](#page-68-3) Definition of optional interfaces in module KeyM

[\[SWS\\_KeyM\\_00084\]](#page-86-1) Definition of ClientServerInterface KeyMCryptoKey

[\[SWS\\_KeyM\\_00039\]](#page-79-3) Definition of ImplementationDataType KeyM\_ServiceCertificateType

[\[SWS\\_KeyM\\_00072\]](#page-73-2) Definition of configurable interface KeyM\_KH\_ServiceCertificate

[\[SWS\\_KeyM\\_00082\]](#page-82-4) Definition of ClientServerInterface KeyMCertificate\_{KeyMCertificate}

MCertificate}\_{KeyMCertificateElement}

[\[SWS\\_KeyM\\_00159\]](#page-90-1) Definition of ClientServerInterface KeyMVerifyCertificateNotification

5

147 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Definition of ClientServerInterface KeyMCertificateElement\_{Key

Definition of configurable interface <KeyM\_ServiceCertificateCallback

4

[\[SWS\\_KeyM\\_91003\]](#page-80-3) Definition of ImplementationDataType KeyM\_CertificateStatusType

[\[SWS\\_KeyM\\_91017\]](#page-92-7) Definition of ClientServerInterface KeyMServiceCertificateByCertId [\[SWS\\_KeyM\\_91018\]](#page-93-2) Definition of ClientServerInterface KeyMServiceCertificateNotification

**Table B.2: Changed Specification Items in R23-11**

148 of 148 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[\[SWS\\_KeyM\\_91008\]](#page-81-3) Definition of ImplementationDataType KeyM\_ResultType [\[SWS\\_KeyM\\_91010\]](#page-91-7) Definition of ClientServerInterface KeyMServiceCertificate [\[SWS\\_KeyM\\_91016\]](#page-51-1) Definition of API function KeyM\_ServiceCertificateByCertId

**Number Heading**

<span id="page-147-0"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_KeyM\\_00173\]](#page-35-3) [\[SWS\\_KeyM\\_00181\]](#page-53-1)

none