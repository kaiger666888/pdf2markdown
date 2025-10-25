**Document Title** Specification of Key Manager

**Document Change History**

• Add security events.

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

• Editorial changes.

• Minor bugfixes

certificate.

• Editorial changes.

• Editorial changes.

• Editorial changes.

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

5

1 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Document Identification No** 907

• Create general error detection in chapter

• Changed Document Status from Final to

4

2 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

3 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

[8 API specification](#page-42-0) 43

4 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[8.1 Imported types](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2 Type definitions](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.1 KeyM\\_ConfigType](#page-42-3) . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.2.2 KeyM\\_KH\\_UpdateOperationType](#page-43-0) . . . . . . . . . . . . . . . 44 [8.2.3 KeyM\\_CertElementIteratorType](#page-43-1) . . . . . . . . . . . . . . . . 44 [8.2.4 KeyM\\_CryptoKeyIdType](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45

[7.1 Crypto key submodule](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.1 General behavior](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Certificate Submodule](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.1 General behavior](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.2 Initialization](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.3 Certificate configuration](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [7.2.4 Operation mode](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3 Custom Handling](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.3.1 Processing Custom Service Requests](#page-37-0) . . . . . . . . . . . . . 38 [7.4 Security Events](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5 Error Classification](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.5.1 Development Errors](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.5.2 Runtime Errors](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.3 Production Errors](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.4 Extended Production Errors](#page-41-2) . . . . . . . . . . . . . . . . . . . 42 [7.6 Error detection](#page-41-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Dependencies to Crypto Service Manager](#page-12-1) . . . . . . . . . . . . . . . . 13 [5.2 Dependencies to Non Volatile Memory](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.3 Dependencies to Synchronized Time Base](#page-12-3) . . . . . . . . . . . . . . . . 13

[1.1 Important note](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[8.2.5 KeyM\\_CertDataPointerType](#page-44-1) . . . . . . . . . . . . . . . . . . 45 [8.2.6 Extension to Std\\_ReturnType](#page-44-2) . . . . . . . . . . . . . . . . . . 45 [8.3 Function definitions](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.1 General](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.1.1 KeyM\\_Init](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.3.1.2 KeyM\\_Deinit](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.1.3 KeyM\\_GetVersionInfo](#page-48-0) . . . . . . . . . . . . . . . . . 49 [8.3.2 Crypto key operation](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.2.1 KeyM\\_Start](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . 49 [8.3.2.2 KeyM\\_Prepare](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [8.3.2.3 KeyM\\_Update](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [8.3.2.4 KeyM\\_Finalize](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.2.5 KeyM\\_Verify](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . 58 [8.3.3 Certificate handling](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.3.1 KeyM\\_ServiceCertificate](#page-59-1) . . . . . . . . . . . . . . . . 60 [8.3.3.2 KeyM\\_SetCertificate](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [8.3.3.3 KeyM\\_GetCertificate](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.3.3.4 KeyM\\_VerifyCertificates](#page-66-0) . . . . . . . . . . . . . . . . 67 [8.3.3.5 KeyM\\_VerifyCertificate](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.3.3.6 KeyM\\_VerifyCertificateChain](#page-69-0) . . . . . . . . . . . . . 70 [8.3.3.7 KeyM\\_CertElementGet](#page-71-0) . . . . . . . . . . . . . . . . . 72 [8.3.3.8 KeyM\\_CertElementGetByIndex](#page-72-0) . . . . . . . . . . . . 73 [8.3.3.9 KeyM\\_CertElementGetCount](#page-73-0) . . . . . . . . . . . . . 74 [8.3.3.10 KeyM\\_CertElementGetFirst](#page-74-0) . . . . . . . . . . . . . . 75 [8.3.3.11 KeyM\\_CertElementGetNext](#page-75-0) . . . . . . . . . . . . . . 76 [8.3.3.12 KeyM\\_CertGetStatus](#page-77-0) . . . . . . . . . . . . . . . . . . 78

[8.4 Callback notifications](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.5 Call-out definitions](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.6 Scheduled functions](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.6.1 KeyM\\_MainFunction](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . 80 [8.6.2 KeyM\\_MainBackgroudFunction](#page-79-1) . . . . . . . . . . . . . . . . . 80 [8.7 Expected interfaces](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.7.1 Mandatory interfaces](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [8.7.2 Optional interfaces](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.7.3 Configurable interfaces](#page-81-0) . . . . . . . . . . . . . . . . . . . . . 82 [8.7.3.1 KeyM\\_KH\\_Start](#page-81-1) . . . . . . . . . . . . . . . . . . . . . 82 [8.7.3.2 KeyM\\_KH\\_Prepare](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [8.7.3.3 KeyM\\_KH\\_Update](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [8.7.3.4 KeyM\\_KH\\_Finalize](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [8.7.3.5 KeyM\\_KH\\_Verify](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [8.7.3.6 KeyM\\_KH\\_ServiceCertificate](#page-87-0) . . . . . . . . . . . . . 88 [8.7.3.7 KeyM\\_CryptoKeyUpdateCallbackNotification](#page-88-0) . . . . 89 [8.7.3.8 KeyM\\_CryptoKeyFinalizeCallbackNotification](#page-89-0) . . . . 90 [8.7.3.9 KeyM\\_CryptoKeyVerifyCallbackNotification](#page-90-0) . . . . . 91 [8.7.3.10 KeyM\\_ServiceCertificateCallbackNotification](#page-91-0) . . . . 92 [8.7.3.11 KeyM\\_CertificateVerifyCallbackNotification](#page-92-0) . . . . . 93

5 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[8.8 Service Interfaces](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.8.1 Scope of this Chapter](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.2 Data Types](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.8.2.1 KeyM\\_StartType](#page-93-2) . . . . . . . . . . . . . . . . . . . . 94 [8.8.2.2 KeyM\\_CertElementIdType](#page-94-0) . . . . . . . . . . . . . . . 95 [8.8.2.3 KeyM\\_CertificateIdType](#page-94-1) . . . . . . . . . . . . . . . . 95 [8.8.2.4 KeyM\\_ServiceCertificateType](#page-95-0) . . . . . . . . . . . . . 96 [8.8.2.5 KeyM\\_KeyCertNameDataType](#page-96-0) . . . . . . . . . . . . 97 [8.8.2.6 KeyM\\_CertificateStatusType](#page-96-1) . . . . . . . . . . . . . . 97

[8.8.2.7 KeyM\\_CertificateElementType\\_{ KeyMCertificate }\\_{](#page-97-0)

[8.8.4.3 KeyMCertificateElement\\_{KeyMCertificate}\\_{Key](#page-114-1)

[9 Sequence diagrams](#page-118-0) 119

[10 Configuration specification](#page-123-0) 124

6 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[10.1 How to read this chapter](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2 Containers and configuration parameters](#page-123-2) . . . . . . . . . . . . . . . . . 124 [10.2.1 KeyM](#page-123-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.2 KeyMGeneral](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.3 KeyMCertificate](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . 135

[9.1 Store single key](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.2 Store multiple keys](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.3 Derive key](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.4 Add working certificate](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [9.5 Add root or intermediate certificate](#page-122-0) . . . . . . . . . . . . . . . . . . . . 123

[8.8.4.4 KeyMCryptoKey](#page-115-0) . . . . . . . . . . . . . . . . . . . . . 116 [8.8.4.5 KeyMCryptoKeyNotification](#page-115-1) . . . . . . . . . . . . . . 116 [8.8.4.6 KeyM\\_VerifiyCertificateNotification\\_{KeyMCertificate}](#page-116-0) 117 [8.8.4.7 KeyM\\_ServiceCertificate\\_{KeyMCertificate}](#page-116-1) . . . . . 117 [8.8.4.8 KeyM\\_ServiceCertificateByCertId\\_{KeyMCertificate}](#page-117-0) 118

[8.8.2.8 KeyM\\_CryptoKeyDataType](#page-98-0) . . . . . . . . . . . . . . 99 [8.8.2.9 KeyM\\_ResultType](#page-98-1) . . . . . . . . . . . . . . . . . . . 99 [8.8.2.10 KeyM\\_CertDataType](#page-99-0) . . . . . . . . . . . . . . . . . . 100 [8.8.3 Client-Server-Interfaces](#page-99-1) . . . . . . . . . . . . . . . . . . . . . 100 [8.8.3.1 KeyMCertificate](#page-99-2) . . . . . . . . . . . . . . . . . . . . . 100 [8.8.3.2 KeyMCertificateElement](#page-101-0) . . . . . . . . . . . . . . . . 102 [8.8.3.3 KeyMCryptoKey](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [8.8.3.4 KeyMVerifyCertificateNotification](#page-107-0) . . . . . . . . . . . 108 [8.8.3.5 KeyMServiceCertificate](#page-108-0) . . . . . . . . . . . . . . . . 109 [8.8.3.6 KeyMServiceCertificatetByCertId](#page-109-0) . . . . . . . . . . . 110 [8.8.3.7 KeyMServiceCertificateNotification](#page-111-0) . . . . . . . . . . 112 [8.8.3.8 KeyMCryptoKeyNotification](#page-111-1) . . . . . . . . . . . . . . 112 [8.8.4 Ports](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.8.4.1 KeyMCertificate\\_{KeyMCertificate}](#page-113-1) . . . . . . . . . . 114 [8.8.4.2 KeyMServiceCertificateNotification\\_{KeyMCertificate}](#page-114-0) 115

[KeyMCertificateElement }](#page-97-0) . . . . . . . . . . . . . . . 98

[MCertificateElement}](#page-114-1) . . . . . . . . . . . . . . . . . . 115

[10.2.4 KeyMCertificateElement](#page-148-0) . . . . . . . . . . . . . . . . . . . . . 149 [10.2.5 KeyMCertificateElementVerification](#page-151-0) . . . . . . . . . . . . . . 152 [10.2.6 KeyMCertificateElementRule](#page-153-0) . . . . . . . . . . . . . . . . . . 154 [10.2.7 KeyMCertificateElementCondition](#page-155-0) . . . . . . . . . . . . . . . 156 [10.2.8 KeyMCertificateElementConditionPrimitive](#page-156-0) . . . . . . . . . . 157 [10.2.9 KeyMCertificateElementConditionArray](#page-157-0) . . . . . . . . . . . . 158 [10.2.10 KeyMCertificateElementConditionArrayElement](#page-158-0) . . . . . . . 159 [10.2.11 KeyMCertificateElementConditionCerificateElement](#page-159-0) . . . . . 160 [10.2.12 KeyMCertificateElementConditionSenderReceiver](#page-160-0) . . . . . . 161 [10.2.13 KeyMCryptoKey](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . 162 [10.2.14 KeyMNvmBlock](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . 170 [10.2.15 KeyMSecurityEventRefs](#page-170-0) . . . . . . . . . . . . . . . . . . . . . 171 [10.3 Published Information](#page-174-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 175

[A Not applicable requirements](#page-175-0) 176

[B History of Specification Items](#page-176-0) 177

[R22-11.](#page-176-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 177 [B.1.1 Added Specification Items in R23-11](#page-176-2) . . . . . . . . . . . . . . 177 [B.1.2 Changed Specification Items in R23-11](#page-176-3) . . . . . . . . . . . . 177 [B.1.3 Deleted Specification Items in R23-11](#page-177-0) . . . . . . . . . . . . . 178

[R23-11.](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [B.2.1 Added Specification Items in R24-11](#page-177-2) . . . . . . . . . . . . . . 178 [B.2.2 Changed Specification Items in R24-11](#page-178-0) . . . . . . . . . . . . 179 [B.2.3 Deleted Specification Items in R24-11](#page-178-1) . . . . . . . . . . . . . 179

[B.1 Specification Item History of this document compared to AUTOSAR](#page-176-1)

[B.2 Specification Item History of this document compared to AUTOSAR](#page-177-1)

7 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Known Limitations**

8 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

9 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[2,](#page-10-4) AUTOSAR Glossary].

Abbreviation / Acronym: Description: KeyM Key Manager

PKI Public Key Infrastructure CSR Certificate Signing Request CSM Crypto Service Manager CRL Certificate Revocation List CA Certificate Authority

The glossary below includes acronyms and abbreviations relevant to the KeyM module

OID Object Identifier. A byte array that identifies a certificate

10 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

element or group or list of certificate elements.

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Requirements on Crypto Stack

<span id="page-10-4"></span>[2] Glossary

AUTOSAR\_CP\_RS\_CryptoStack

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-5"></span>[3] IEC: The Basic Model, IEC Norm

<span id="page-10-7"></span>[6] Secure Hardware Extension Secure Hardware Extension

<span id="page-10-8"></span>[7] Layered Software Architecture

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-9"></span>[8] Standard X.509

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-6"></span>[5] Specification of Crypto Service Manager

<https://www.itu.int/rec/T-REC-X.509/en>

<span id="page-10-10"></span>[9] Requirements on Intrusion Detection System

AUTOSAR\_FO\_RS\_IntrusionDetectionSystem

General], which is also valid for the Key Management module.

quired specification for the Key and Certificate Management module.

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This specification has no limitations to specific car domains.

The Key Management module shall be used with a Crypto Service Manager and its

12 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

13 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[\[SWS\\_KeyM\\_00303\]](#page-38-1) [\[SWS\\_KeyM\\_00304\]](#page-38-2) [\[SWS\\_KeyM\\_00305\]](#page-39-0) [\[SWS\\_KeyM\\_00306\]](#page-39-1)

[\[SWS\\_KeyM\\_00307\]](#page-40-2)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00043\]](#page-46-2)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00036\]](#page-40-3)

[\[SWS\\_KeyM\\_91015\]](#page-73-1)

[\[SWS\\_KeyM\\_00147\]](#page-91-1)

[\[SWS\\_KeyM\\_00074\]](#page-79-3) [\[SWS\\_KeyM\\_00075\]](#page-79-4)

[\[SWS\\_KeyM\\_00049\]](#page-48-3) [\[SWS\\_KeyM\\_00050\]](#page-48-4) [\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00057\]](#page-63-1) [\[SWS\\_KeyM\\_00058\]](#page-65-1) [\[SWS\\_KeyM\\_00059\]](#page-66-1) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00061\]](#page-69-1) [\[SWS\\_KeyM\\_00063\]](#page-71-1) [\[SWS\\_KeyM\\_00064\]](#page-74-1) [\[SWS\\_KeyM\\_00065\]](#page-75-1) [\[SWS\\_KeyM\\_00066\]](#page-77-1) [\[SWS\\_KeyM\\_00067\]](#page-81-2) [\[SWS\\_KeyM\\_00068\]](#page-82-1) [\[SWS\\_KeyM\\_00069\]](#page-83-1) [\[SWS\\_KeyM\\_00070\]](#page-85-1) [\[SWS\\_KeyM\\_00071\]](#page-86-1) [\[SWS\\_KeyM\\_00072\]](#page-87-1) [\[SWS\\_KeyM\\_00073\]](#page-92-2) [\[SWS\\_KeyM\\_00074\]](#page-79-3) [\[SWS\\_KeyM\\_00075\]](#page-79-4) [\[SWS\\_KeyM\\_00077\]](#page-88-1) [\[SWS\\_KeyM\\_00079\]](#page-89-1) [\[SWS\\_KeyM\\_00081\]](#page-90-1) [\[SWS\\_KeyM\\_00147\]](#page-91-1) [\[SWS\\_KeyM\\_91014\]](#page-72-1)

[\[SWS\\_KeyM\\_00073\]](#page-92-2) [\[SWS\\_KeyM\\_00077\]](#page-88-1) [\[SWS\\_KeyM\\_00079\]](#page-89-1) [\[SWS\\_KeyM\\_00081\]](#page-90-1)

<span id="page-13-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

horizontal interfaces

<span id="page-13-7"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-13-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-8"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-13-9"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-13-10"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-13-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-13-6"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

the Basis-SW

used in the system

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy

<span id="page-13-4"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_KeyM\\_00043\]](#page-46-2) [\[SWS\\_KeyM\\_00047\]](#page-47-1)

<span id="page-13-5"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_KeyM\\_00064\]](#page-74-1) [\[SWS\\_KeyM\\_00065\]](#page-75-1)

5

14 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

<span id="page-13-1"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_KeyM\\_00171\]](#page-37-2) [\[SWS\\_KeyM\\_00172\]](#page-38-0)

4

[\[SWS\\_KeyM\\_00036\]](#page-40-3)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00157\]](#page-42-4)

[\[SWS\\_KeyM\\_00144\]](#page-41-4)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00043\]](#page-46-2)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00040\]](#page-45-1)

[\[SWS\\_KeyM\\_00037\]](#page-42-5)

[\[SWS\\_KeyM\\_00037\]](#page-42-5)

[\[SWS\\_KeyM\\_00157\]](#page-42-4)

[\[SWS\\_KeyM\\_00049\]](#page-48-3)

[\[SWS\\_KeyM\\_00050\]](#page-48-4) [\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00056\]](#page-59-2) [\[SWS\\_KeyM\\_00057\]](#page-63-1) [\[SWS\\_KeyM\\_00058\]](#page-65-1) [\[SWS\\_KeyM\\_00059\]](#page-66-1) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00061\]](#page-69-1) [\[SWS\\_KeyM\\_00063\]](#page-71-1) [\[SWS\\_KeyM\\_00064\]](#page-74-1) [\[SWS\\_KeyM\\_00065\]](#page-75-1) [\[SWS\\_KeyM\\_00066\]](#page-77-1) [\[SWS\\_KeyM\\_00067\]](#page-81-2) [\[SWS\\_KeyM\\_00068\]](#page-82-1) [\[SWS\\_KeyM\\_00069\]](#page-83-1) [\[SWS\\_KeyM\\_00070\]](#page-85-1) [\[SWS\\_KeyM\\_00071\]](#page-86-1) [\[SWS\\_KeyM\\_91014\]](#page-72-1) [\[SWS\\_KeyM\\_91015\]](#page-73-1)

[\[SWS\\_KeyM\\_00036\]](#page-40-3) [\[SWS\\_KeyM\\_00078\]](#page-80-2)

[\[SWS\\_KeyM\\_00036\]](#page-40-3) [\[SWS\\_KeyM\\_00078\]](#page-80-2)

**Requirement Description Satisfied by**

pre-compile configuration

development errors.

methods to map objects

strictly separate error and status

Modules shall allow the enabling/ disabling of detection and reporting of

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules

<span id="page-14-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_KeyM\\_00036\]](#page-40-3)

configuration and conditions for

<span id="page-14-16"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_KeyM\\_00174\]](#page-175-1)

5

15 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

function to read out the version information of a dedicated module

a module specific types

<span id="page-14-0"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-14-13"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-14-8"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-14-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-14-14"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific

<span id="page-14-12"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-14-10"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-1"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-14-5"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-14-6"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-14-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-14-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-14-11"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-14-15"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-14-9"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

description

they require

detecting an error

implementation

post-build configuration

information

4

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

5

16 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[\[SWS\\_KeyM\\_00159\]](#page-107-1) [\[SWS\\_KeyM\\_91021\]](#page-111-2)

[\[SWS\\_KeyM\\_00043\]](#page-46-2) [\[SWS\\_KeyM\\_00158\]](#page-46-3)

**Requirement Description Satisfied by**

instances of BSW modules shall be

configuration structure as single

initialized shall be configurable

SW-C shall report error events only after the Dem is fully operational.

parameter is implemented as const it should be placed into a separate

information is done within the Dem

processing functions for read/receive and write/transmit data path

requirements from other modules

Application Software shall return a

<span id="page-15-12"></span><span id="page-15-11"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_KeyM\\_00174\]](#page-175-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_KeyM\\_00174\]](#page-175-1)

> parameter of category DATA\_ REFERENCE shall be available.

to harmonize BSW Modules

software components shall be invoked by the Basis SW

<span id="page-15-15"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_KeyM\\_00174\]](#page-175-1)

execute a service offered by a BSW module in different partitions

shall satisfy all interfaces requested

shall have unique requirement Id /

production errors and extended

by the generic module

template shall provide means to model the defined trigger conditions

of schedulable objects

<span id="page-15-2"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-15-3"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-15-4"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-15-5"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-15-6"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

<span id="page-15-7"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-15-9"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-15-8"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-15-10"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-15-13"></span>**[SRS\_BSW\_00454]** An alternative interface without a

<span id="page-15-1"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-15-16"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-15-17"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-15-18"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces

number

<span id="page-15-19"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

<span id="page-15-20"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-15-21"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-15-14"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order

Std\_ReturnType

<span id="page-15-0"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

4

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00146\]](#page-41-5)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00049\]](#page-48-3)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00061\]](#page-69-1)

[\[SWS\\_KeyM\\_00144\]](#page-41-4)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00302\]](#page-44-3)

[\[SWS\\_KeyM\\_00050\]](#page-48-4) [\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00056\]](#page-59-2) [\[SWS\\_KeyM\\_00057\]](#page-63-1) [\[SWS\\_KeyM\\_00058\]](#page-65-1) [\[SWS\\_KeyM\\_00059\]](#page-66-1) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00061\]](#page-69-1) [\[SWS\\_KeyM\\_00063\]](#page-71-1) [\[SWS\\_KeyM\\_00064\]](#page-74-1) [\[SWS\\_KeyM\\_00066\]](#page-77-1) [\[SWS\\_KeyM\\_91014\]](#page-72-1) [\[SWS\\_KeyM\\_91015\]](#page-73-1)

[\[SWS\\_KeyM\\_00043\]](#page-46-2) [\[SWS\\_KeyM\\_00057\]](#page-63-1)

[\[SWS\\_KeyM\\_00050\]](#page-48-4) [\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00056\]](#page-59-2)

[\[SWS\\_KeyM\\_00041\]](#page-99-3) [\[SWS\\_KeyM\\_91000\]](#page-96-2) [\[SWS\\_KeyM\\_91004\]](#page-97-1) [\[SWS\\_KeyM\\_91012\]](#page-98-2)

[\[SWS\\_KeyM\\_00001\]](#page-22-1) [\[SWS\\_KeyM\\_00002\]](#page-22-2)

[\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00091\]](#page-52-0)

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

The Crypto Stack shall conceal asymmetric private keys from the users of Crypto services

5

17 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-16-9"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_KeyM\\_00074\]](#page-79-3)

<span id="page-16-15"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection

<span id="page-16-16"></span>**[SRS\_BSW\_00472]** Avoid detection of two production

<span id="page-16-17"></span>**[SRS\_BSW\_00479]** Interfaces for handling request from external devices

<span id="page-16-2"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-16-18"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-16-19"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-16-5"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-16-6"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and enum

<span id="page-16-4"></span>**[SRS\_BSW\_00485]** Input parameters of structure type

<span id="page-16-7"></span>**[SRS\_BSW\_00486]** Input parameters of array type shall

<span id="page-16-1"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-16-10"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with a

library

CSM

features

cryptographic jobs

crypto services

<span id="page-16-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-12"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-13"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-14"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-16-3"></span>**[SRS\_CryptoStack\_-**

**00003]**

**00006]**

**00007]**

**00008]**

**00009]**

**00010]**

**00011]**

constant structure

follow a naming rule

pointer datatype

follow a naming rule

alignments internally

production errors

[\[SWS\\_KeyM\\_00001\]](#page-22-1) [\[SWS\\_KeyM\\_00002\]](#page-22-2) [\[SWS\\_KeyM\\_00007\]](#page-24-0) [\[SWS\\_KeyM\\_00010\]](#page-24-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00108\]](#page-58-0)

[\[SWS\\_KeyM\\_00182\]](#page-61-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00100\]](#page-53-0)

[\[SWS\\_KeyM\\_00086\]](#page-49-1)

[\[SWS\\_KeyM\\_00139\]](#page-67-2)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00113\]](#page-61-0) [\[SWS\\_KeyM\\_00136\]](#page-77-2)

[\[SWS\\_KeyM\\_00089\]](#page-50-2) [\[SWS\\_KeyM\\_00091\]](#page-52-0)

[\[SWS\\_KeyM\\_00003\]](#page-23-2) [\[SWS\\_KeyM\\_00004\]](#page-23-3) [\[SWS\\_KeyM\\_00005\]](#page-23-4) [\[SWS\\_KeyM\\_00085\]](#page-49-0)

[\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00052\]](#page-51-1)

[\[SWS\\_KeyM\\_00045\]](#page-46-4) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00134\]](#page-77-3) [\[SWS\\_KeyM\\_00135\]](#page-68-0)

[\[SWS\\_KeyM\\_00113\]](#page-61-0) [\[SWS\\_KeyM\\_00182\]](#page-61-1)

4

**Requirement Description Satisfied by**

configuration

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

The Crypto Driver shall allow static configuration of Crypto Driver Objects

5

18 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

The Crypto Stack shall support detection of invalid keys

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

<span id="page-17-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-12"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-13"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-14"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-15"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-16"></span>**[SRS\_CryptoStack\_-**

<span id="page-17-7"></span>**[SRS\_CryptoStack\_-**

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

**00036]**

**00061]**

4

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00021\]](#page-32-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_91003\]](#page-96-3)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00036\]](#page-40-3) [\[SWS\\_KeyM\\_00155\]](#page-52-1)

[\[SWS\\_KeyM\\_00037\]](#page-42-5) [\[SWS\\_KeyM\\_00044\]](#page-46-5) [\[SWS\\_KeyM\\_00078\]](#page-80-2) [\[SWS\\_KeyM\\_00144\]](#page-41-4) [\[SWS\\_KeyM\\_00145\]](#page-41-6) [\[SWS\\_KeyM\\_00146\]](#page-41-5)

[\[SWS\\_KeyM\\_00160\]](#page-113-2) [\[SWS\\_KeyM\\_00161\]](#page-116-2) [\[SWS\\_KeyM\\_00162\]](#page-114-2) [\[SWS\\_KeyM\\_00163\]](#page-115-2) [\[SWS\\_KeyM\\_00164\]](#page-115-3) [\[SWS\\_KeyM\\_91009\]](#page-116-3) [\[SWS\\_KeyM\\_91019\]](#page-117-1) [\[SWS\\_KeyM\\_91020\]](#page-114-3)

[\[SWS\\_KeyM\\_00160\]](#page-113-2) [\[SWS\\_KeyM\\_00161\]](#page-116-2) [\[SWS\\_KeyM\\_00162\]](#page-114-2) [\[SWS\\_KeyM\\_00163\]](#page-115-2) [\[SWS\\_KeyM\\_00164\]](#page-115-3) [\[SWS\\_KeyM\\_91009\]](#page-116-3) [\[SWS\\_KeyM\\_91019\]](#page-117-1) [\[SWS\\_KeyM\\_91020\]](#page-114-3)

**Requirement Description Satisfied by**

The job processing mode

static configuration

by static configuration

layers

Software

required

selected

selected services

between error types

Default Error Tracer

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

19 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

The Crypto Driver module shall strictly separate error and status

be accessible via the RTE

The CSM shall provide one Provide–Port for each configuration

human beings

information

The CSM module shall report detected development errors to the

<span id="page-18-6"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-7"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-8"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-0"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-9"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-10"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-11"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-1"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-2"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-12"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-13"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-4"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-5"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-3"></span>**[SRS\_CryptoStack\_-**

<span id="page-18-14"></span>**[SRS\_CryptoStack\_-**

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

[\[SWS\\_KeyM\\_00009\]](#page-24-2) [\[SWS\\_KeyM\\_00040\]](#page-45-1) [\[SWS\\_KeyM\\_00082\]](#page-99-4) [\[SWS\\_KeyM\\_00083\]](#page-101-1) [\[SWS\\_KeyM\\_00084\]](#page-103-1) [\[SWS\\_KeyM\\_00085\]](#page-49-0) [\[SWS\\_KeyM\\_00086\]](#page-49-1) [\[SWS\\_KeyM\\_00090\]](#page-51-2) [\[SWS\\_KeyM\\_00099\]](#page-53-1) [\[SWS\\_KeyM\\_00104\]](#page-56-0) [\[SWS\\_KeyM\\_00116\]](#page-64-0) [\[SWS\\_KeyM\\_00117\]](#page-65-2) [\[SWS\\_KeyM\\_00119\]](#page-66-2) [\[SWS\\_KeyM\\_00121\]](#page-68-1) [\[SWS\\_KeyM\\_00125\]](#page-70-0) [\[SWS\\_KeyM\\_00128\]](#page-74-2) [\[SWS\\_KeyM\\_00132\]](#page-76-0) [\[SWS\\_KeyM\\_00141\]](#page-64-1) [\[SWS\\_KeyM\\_00155\]](#page-52-1) [\[SWS\\_KeyM\\_00166\]](#page-64-2)

[\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00057\]](#page-63-1) [\[SWS\\_KeyM\\_00058\]](#page-65-1) [\[SWS\\_KeyM\\_00063\]](#page-71-1) [\[SWS\\_KeyM\\_00064\]](#page-74-1) [\[SWS\\_KeyM\\_00065\]](#page-75-1) [\[SWS\\_KeyM\\_00066\]](#page-77-1) [\[SWS\\_KeyM\\_00067\]](#page-81-2) [\[SWS\\_KeyM\\_00068\]](#page-82-1) [\[SWS\\_KeyM\\_00069\]](#page-83-1) [\[SWS\\_KeyM\\_00070\]](#page-85-1) [\[SWS\\_KeyM\\_00071\]](#page-86-1) [\[SWS\\_KeyM\\_00072\]](#page-87-1) [\[SWS\\_KeyM\\_00073\]](#page-92-2) [\[SWS\\_KeyM\\_00075\]](#page-79-4) [\[SWS\\_KeyM\\_00077\]](#page-88-1) [\[SWS\\_KeyM\\_00079\]](#page-89-1) [\[SWS\\_KeyM\\_00081\]](#page-90-1) [\[SWS\\_KeyM\\_00147\]](#page-91-1) [\[SWS\\_KeyM\\_91014\]](#page-72-1)

[\[SWS\\_KeyM\\_00056\]](#page-59-2) [\[SWS\\_KeyM\\_00059\]](#page-66-1) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00061\]](#page-69-1) [\[SWS\\_KeyM\\_00094\]](#page-54-0) [\[SWS\\_KeyM\\_00109\]](#page-58-1) [\[SWS\\_KeyM\\_00120\]](#page-68-2) [\[SWS\\_KeyM\\_00124\]](#page-70-1) [\[SWS\\_KeyM\\_00149\]](#page-62-0) [\[SWS\\_KeyM\\_00151\]](#page-90-2)

[\[SWS\\_KeyM\\_00013\]](#page-25-0) [\[SWS\\_KeyM\\_00091\]](#page-52-0)

[\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00056\]](#page-59-2) [\[SWS\\_KeyM\\_00059\]](#page-66-1) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00061\]](#page-69-1) [\[SWS\\_KeyM\\_00073\]](#page-92-2) [\[SWS\\_KeyM\\_00074\]](#page-79-3) [\[SWS\\_KeyM\\_00077\]](#page-88-1) [\[SWS\\_KeyM\\_00079\]](#page-89-1) [\[SWS\\_KeyM\\_00080\]](#page-89-2) [\[SWS\\_KeyM\\_00081\]](#page-90-1) [\[SWS\\_KeyM\\_00095\]](#page-54-1) [\[SWS\\_KeyM\\_00105\]](#page-56-1) [\[SWS\\_KeyM\\_00109\]](#page-58-1) [\[SWS\\_KeyM\\_00119\]](#page-66-2) [\[SWS\\_KeyM\\_00120\]](#page-68-2) [\[SWS\\_KeyM\\_00124\]](#page-70-1) [\[SWS\\_KeyM\\_00149\]](#page-62-0) [\[SWS\\_KeyM\\_00150\]](#page-88-2) [\[SWS\\_KeyM\\_00151\]](#page-90-2) [\[SWS\\_KeyM\\_00152\]](#page-91-2) [\[SWS\\_KeyM\\_00153\]](#page-92-3) [\[SWS\\_KeyM\\_00156\]](#page-54-2) [\[SWS\\_KeyM\\_00159\]](#page-107-1) [\[SWS\\_KeyM\\_91008\]](#page-98-3)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_91015\]](#page-73-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00003\]](#page-23-2)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_91021\]](#page-111-2)

5

20 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Synchronous Job Processing [\[SWS\\_KeyM\\_00047\]](#page-47-1) [\[SWS\\_KeyM\\_00050\]](#page-48-4)

Asynchronous Job Processing [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00054\]](#page-57-1)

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

[\[SWS\\_KeyM\\_00012\]](#page-25-1) [\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00053\]](#page-55-1) [\[SWS\\_KeyM\\_00055\]](#page-43-2) [\[SWS\\_KeyM\\_00087\]](#page-49-2) [\[SWS\\_KeyM\\_00089\]](#page-50-2) [\[SWS\\_KeyM\\_00092\]](#page-52-2) [\[SWS\\_KeyM\\_00093\]](#page-84-0) [\[SWS\\_KeyM\\_00095\]](#page-54-1) [\[SWS\\_KeyM\\_00096\]](#page-84-1) [\[SWS\\_KeyM\\_00097\]](#page-84-2) [\[SWS\\_KeyM\\_00099\]](#page-53-1) [\[SWS\\_KeyM\\_00100\]](#page-53-0) [\[SWS\\_KeyM\\_00101\]](#page-53-2) [\[SWS\\_KeyM\\_00102\]](#page-53-3) [\[SWS\\_KeyM\\_00103\]](#page-55-2) [\[SWS\\_KeyM\\_00104\]](#page-56-0)

[\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00089\]](#page-50-2)

[\[SWS\\_KeyM\\_00011\]](#page-24-3) [\[SWS\\_KeyM\\_00051\]](#page-50-1)

[\[SWS\\_KeyM\\_00022\]](#page-28-1) [\[SWS\\_KeyM\\_00024\]](#page-29-1) [\[SWS\\_KeyM\\_00027\]](#page-33-0) [\[SWS\\_KeyM\\_00028\]](#page-33-1) [\[SWS\\_KeyM\\_00029\]](#page-34-0) [\[SWS\\_KeyM\\_00030\]](#page-34-1) [\[SWS\\_KeyM\\_00031\]](#page-34-2) [\[SWS\\_KeyM\\_00032\]](#page-35-0) [\[SWS\\_KeyM\\_00033\]](#page-35-1) [\[SWS\\_KeyM\\_00034\]](#page-35-2) [\[SWS\\_KeyM\\_00035\]](#page-35-3) [\[SWS\\_KeyM\\_00045\]](#page-46-4) [\[SWS\\_KeyM\\_00059\]](#page-66-1) [\[SWS\\_KeyM\\_00060\]](#page-67-1) [\[SWS\\_KeyM\\_00110\]](#page-60-0) [\[SWS\\_KeyM\\_00111\]](#page-60-1) [\[SWS\\_KeyM\\_00112\]](#page-61-2) [\[SWS\\_KeyM\\_00113\]](#page-61-0) [\[SWS\\_KeyM\\_00114\]](#page-62-1) [\[SWS\\_KeyM\\_00115\]](#page-63-2) [\[SWS\\_KeyM\\_00118\]](#page-66-3) [\[SWS\\_KeyM\\_00135\]](#page-68-0) [\[SWS\\_KeyM\\_00139\]](#page-67-2) [\[SWS\\_KeyM\\_00168\]](#page-33-2) [\[SWS\\_KeyM\\_00169\]](#page-33-3) [\[SWS\\_KeyM\\_00182\]](#page-61-1) [\[SWS\\_KeyM\\_91000\]](#page-96-2) [\[SWS\\_KeyM\\_91003\]](#page-96-3)

[\[SWS\\_KeyM\\_00041\]](#page-99-3) [\[SWS\\_KeyM\\_00042\]](#page-43-3) [\[SWS\\_KeyM\\_00058\]](#page-65-1) [\[SWS\\_KeyM\\_00117\]](#page-65-2) [\[SWS\\_KeyM\\_00127\]](#page-71-2) [\[SWS\\_KeyM\\_00128\]](#page-74-2) [\[SWS\\_KeyM\\_00129\]](#page-75-2) [\[SWS\\_KeyM\\_00130\]](#page-76-1) [\[SWS\\_KeyM\\_00131\]](#page-76-2) [\[SWS\\_KeyM\\_00132\]](#page-76-0) [\[SWS\\_KeyM\\_00148\]](#page-76-3) [\[SWS\\_KeyM\\_00175\]](#page-30-0) [\[SWS\\_KeyM\\_00300\]](#page-94-2) [\[SWS\\_KeyM\\_00301\]](#page-94-3) [\[SWS\\_KeyM\\_91004\]](#page-97-1) [\[SWS\\_KeyM\\_91011\]](#page-44-4)

[\[SWS\\_KeyM\\_00013\]](#page-25-0) [\[SWS\\_KeyM\\_00052\]](#page-51-1) [\[SWS\\_KeyM\\_00091\]](#page-52-0) [\[SWS\\_KeyM\\_91012\]](#page-98-2)

[\[SWS\\_KeyM\\_00046\]](#page-47-2) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00071\]](#page-86-1) [\[SWS\\_KeyM\\_00154\]](#page-52-3)

[\[SWS\\_KeyM\\_00006\]](#page-23-5) [\[SWS\\_KeyM\\_00011\]](#page-24-3) [\[SWS\\_KeyM\\_00038\]](#page-93-3) [\[SWS\\_KeyM\\_00039\]](#page-95-1) [\[SWS\\_KeyM\\_00068\]](#page-82-1) [\[SWS\\_KeyM\\_00088\]](#page-49-3) [\[SWS\\_KeyM\\_00089\]](#page-50-2) [\[SWS\\_KeyM\\_00133\]](#page-77-4) [\[SWS\\_KeyM\\_00134\]](#page-77-3) [\[SWS\\_KeyM\\_00136\]](#page-77-2) [\[SWS\\_KeyM\\_00137\]](#page-78-3) [\[SWS\\_KeyM\\_00138\]](#page-78-4) [\[SWS\\_KeyM\\_00140\]](#page-78-5) [\[SWS\\_KeyM\\_00141\]](#page-64-1) [\[SWS\\_KeyM\\_00167\]](#page-32-2) [\[SWS\\_KeyM\\_00176\]](#page-36-1) [\[SWS\\_KeyM\\_00177\]](#page-36-2) [\[SWS\\_KeyM\\_00178\]](#page-37-3) [\[SWS\\_KeyM\\_00181\]](#page-62-2) [\[SWS\\_KeyM\\_00731\]](#page-31-0) [\[SWS\\_KeyM\\_91000\]](#page-96-2) [\[SWS\\_KeyM\\_91003\]](#page-96-3) [\[SWS\\_KeyM\\_91004\]](#page-97-1) [\[SWS\\_KeyM\\_91012\]](#page-98-2)

[\[SWS\\_KeyM\\_00051\]](#page-50-1) [\[SWS\\_KeyM\\_00052\]](#page-51-1)

[\[SWS\\_KeyM\\_00156\]](#page-54-2)

[\[SWS\\_KeyM\\_00011\]](#page-24-3)

[\[SWS\\_KeyM\\_00096\]](#page-84-1)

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

21 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

[\[SWS\\_KeyM\\_00023\]](#page-29-2) [\[SWS\\_KeyM\\_00026\]](#page-33-4) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00071\]](#page-86-1)

[\[SWS\\_KeyM\\_00008\]](#page-24-4) [\[SWS\\_KeyM\\_00011\]](#page-24-3) [\[SWS\\_KeyM\\_00014\]](#page-25-2) [\[SWS\\_KeyM\\_00016\]](#page-26-0) [\[SWS\\_KeyM\\_00017\]](#page-26-1) [\[SWS\\_KeyM\\_00018\]](#page-26-2) [\[SWS\\_KeyM\\_00019\]](#page-26-3) [\[SWS\\_KeyM\\_00022\]](#page-28-1) [\[SWS\\_KeyM\\_00023\]](#page-29-2) [\[SWS\\_KeyM\\_00037\]](#page-42-5) [\[SWS\\_KeyM\\_00046\]](#page-47-2) [\[SWS\\_KeyM\\_00076\]](#page-80-3) [\[SWS\\_KeyM\\_00078\]](#page-80-2) [\[SWS\\_KeyM\\_00098\]](#page-52-4) [\[SWS\\_KeyM\\_00123\]](#page-67-3) [\[SWS\\_KeyM\\_00126\]](#page-70-2) [\[SWS\\_KeyM\\_00166\]](#page-64-2) [\[SWS\\_KeyM\\_00170\]](#page-36-3)

[\[SWS\\_KeyM\\_00009\]](#page-24-2) [\[SWS\\_KeyM\\_00015\]](#page-25-3) [\[SWS\\_KeyM\\_00019\]](#page-26-3) [\[SWS\\_KeyM\\_00020\]](#page-27-2) [\[SWS\\_KeyM\\_00054\]](#page-57-1) [\[SWS\\_KeyM\\_00107\]](#page-58-2)

[\[SWS\\_KeyM\\_00025\]](#page-30-1) [\[SWS\\_KeyM\\_00047\]](#page-47-1) [\[SWS\\_KeyM\\_00048\]](#page-47-3) [\[SWS\\_KeyM\\_00106\]](#page-56-2)

[\[SWS\\_KeyM\\_00037\]](#page-42-5) [\[SWS\\_KeyM\\_00078\]](#page-80-2)

[\[SWS\\_KeyM\\_00176\]](#page-36-1) [\[SWS\\_KeyM\\_00177\]](#page-36-2) [\[SWS\\_KeyM\\_00178\]](#page-37-3) [\[SWS\\_KeyM\\_00181\]](#page-62-2)

[\[SWS\\_KeyM\\_00098\]](#page-52-4)

[\[SWS\\_KeyM\\_00108\]](#page-58-0)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)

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

Configure security event properties [\[SWS\\_KeyM\\_00174\]](#page-175-1)

**Table 6.1: Requirements Tracing**

22 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

dThe crypto key sub module of the Key Manager shall be completely disabled if Key MCryptoKeyManagerEnabled is set to FALSE. No function shall be available, and no

dThe support of the certificate sub module within the Key Manager shall be completely disabled if KeyMCertificateManagerEnabled is set to FALSE. No function shall be available and no resources shall be allocated in this case that is associated to certificate

23 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

resources shall be allocated in this case that is not needed for other operation.c

be assigned to CSM keys so that they can be used by crypto jobs.

*Upstream requirements:* [SRS\\_CryptoStack\\_00013,](#page-17-0) [SRS\\_CryptoStack\\_00007](#page-16-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00013,](#page-17-0) [SRS\\_CryptoStack\\_00007](#page-16-0)

<span id="page-22-1"></span>**[SWS\_KeyM\_00001]**

<span id="page-22-2"></span>**[SWS\_KeyM\_00002]**

operations.c

<span id="page-23-0"></span>**7.1 Crypto key submodule**

<span id="page-23-1"></span>**7.1.1 General behavior**

<span id="page-23-2"></span>**[SWS\_KeyM\_00003]**

<span id="page-23-3"></span>**[SWS\_KeyM\_00004]**

<span id="page-23-4"></span>**[SWS\_KeyM\_00005]**

<span id="page-23-5"></span>**[SWS\_KeyM\_00006]**

The crypto key submodule is used to initialize, update and maintain cryptographic key material for an ECU. One use case is the provision of keys for the secured on-board communication that need to be distributed to the involved ECUs. These keys should be provided to CSM keys which are assigned to crypto jobs that are used for authentication of Secured I-PDUs. It is therefore crucial from a modelling aspect to assign the keys provided by the key master to the CSM keys and jobs used for the respective Secured-I PDUs. This is an overall task in a vehicle and affects several ECUs in the same way. It is one purpose of the crypto key submodule to support this operation.

The key master can either be located directly in the vehicle to coordinate the key generation internally, e.g. as a particular ECU. It is also possible to use a backend system in the cloud that generates the key material and provides the necessary data in a secure way to the ECUs. Usually diagnostic commands are used for the communication,

dThe crypto key submodule can be configured to perform crypto key operation in a session like manner. In this way, key operation such as KeyM\_Prepare() or KeyM\_

dA session is started by a call to KeyM\_Start(). Afterwards key operations can be performed until the session is closed with a call to the function KeyM\_Finalize().c

dBy default, the KeyM\_Start() function will not consider any input data or length information and will not provide any output data nor will the output data length be changed.c

dOptionally, a key handler can be called if the configuration option KeyMCryptoKey HandlerStartFinalizeEnabled is set to TRUE. The KeyM\_Start() function will call in turn the KeyM\_KH\_Start() function with the same parameter of KeyM\_Start(). The return

24 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

value of KeyM\_KH\_Start() will be used as the return value of KeyM\_Start().c

directly or indirectly, between the key master and the crypto key sub module.

*Upstream requirements:* [SRS\\_CryptoStack\\_00028,](#page-17-1) [SRS\\_CryptoStack\\_00103](#page-19-0)

Update() are only accepted during an open session.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00028](#page-17-1)

*Upstream requirements:* [SRS\\_CryptoStack\\_00028](#page-17-1)

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

The KeyM\_KH\_Start() function can perform OEM specific checks like signature verification of any input data to prove the authenticity for a key management operation.

Note: The definition of KeyMCryptoKeyHandlerStartFinalizeEnabled has only effect if

dIf the configuration option KeyMCryptoKeyStartFinalizeFunctionEnabled is set to FALSE, the function KeyM\_Start() and KeyM\_Finalize() are not provided by the Key Management module. A key update operation can then be performed at any time.c

dA session is closed by a call to KeyM\_Finalize(). During the call, all keys that were updated within the session will be set to valid by calling Csm\_KeySetValid(). After the function has been completed its operation, no further key update operations will be

dThe function KeyM\_Finalize() shall validate all keys that have been updated and the

dIf the configuration option KeyMCryptoKeyPrepareFunctionEnabled is set to TRUE the function KeyM\_Prepare() is provided. This function has currently no functional behavior. If the configuration option is set to FALSE, the functional interface is not

*Upstream requirements:* [SRS\\_CryptoStack\\_00108,](#page-20-1) [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_Cryp](#page-21-0)[toStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00110](#page-20-2)

dIf the configuration option KeyMCryptoKeyHandlerPrepareEnabled is set to TRUE, then a call to KeyM\_Prepare() will in turn passed on to KeyM\_KH\_Prepare() and the

25 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00119,](#page-21-1) [SRS\\_CryptoStack\\_00096](#page-19-1)

operation shall not be aborted if one key validation has failed.c

KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE.

*Upstream requirements:* [SRS\\_CryptoStack\\_00013](#page-17-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00013](#page-17-0)

arguments and return value will be passed accordingly.c

Rationale:

<span id="page-24-0"></span>**[SWS\_KeyM\_00007]**

<span id="page-24-4"></span>**[SWS\_KeyM\_00008]**

<span id="page-24-2"></span>**[SWS\_KeyM\_00009]**

<span id="page-24-1"></span>**[SWS\_KeyM\_00010]**

<span id="page-24-3"></span>**[SWS\_KeyM\_00011]**

accepted.c

provided.c

Rationale:

The intention is to call KeyM\_Prepare() once at the beginning after the key update session has been initiated. The calling diagnostic service can provide specific data to the key handler which is needed to perform the following key update operation. For example, it could be used to extract crypto driver specific information needed by the key master which is extracted from the (SHE-)hardware and provided in the output buffer back again. Or it can initiate an OEM specific key negotiation process with results that are later on necessary for the key update process. Another possibility would be, that a (encrypted) common key is provided by the key master during preparation. The specific key handler is able to (decrypt and) store the key in the CSM. This results in a common key that is assigned to a CSM key and can further be used to derive other

dA key update is triggered by a call to KeyM\_Update(), typically initiated by a diagnostic

dIf KeyM\_Update() is called and KeyMCryptoKeyHandlerUpdateEnabled is set to FALSE and keyNameLength is greater than 0, the crypto key submodule shall search for the key name configured in KeyMCryptoKey/KeyMCryptoKeyName. If the key name is not found, the function shall return KEYM\_E\_PARAMETER\_MISMATCH. If found,

dIf KeyM\_Update() is called and KeyMCryptoKeyHandlerUpdateEnabled is set to FALSE and keyNameLength is 0, the crypto key submodule will interpret the input data as M1M2M3 values of a [\[6\]](#page-10-7) "SHE" key. The key\_ID is extracted from M1 by extracting bit 121..124 of the input data and will search for the corresponding value in Key MCryptoKeyCryptoProps to identify the KeyMCryptoKeyId and the associated CsmKey

Note: In this case, the CsmKey should be configured as a SHE key. The format should be of algorithm type SHE and the KeyMCryptoKeyGenerationType should be set to

dWhen KeyM\_Update() is called and a KeyMCryptoKeyId is found through the provision of the key handler KeyM\_KH\_Update(), the key generation shall be performed as con-

26 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00105](#page-19-2)

keys from it.

service.c

<span id="page-25-1"></span>**[SWS\_KeyM\_00012]**

<span id="page-25-0"></span>**[SWS\_KeyM\_00013]**

<span id="page-25-2"></span>**[SWS\_KeyM\_00014]**

KEYM\_STORED\_KEY.

<span id="page-25-3"></span>**[SWS\_KeyM\_00015]**

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

the function shall trigger the key update operation.c

Ref. If found, the function will trigger the keyupdate operation.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00119](#page-21-1)

figured in KeyMCryptoKeyGenerationType. If no associated key was found the KeyM\_ CryptoKeyUpdateCallbackNotification() function shall be called with KEYM\_RT\_NOT\_

dIf a key ID was identified and KeyMCryptoKeyGenerationType is configured as KEYM\_ STORED\_KEY, the function Csm\_KeyElementSet() will be called with the reference to KeyMCryptoKeyCsmKeyTargetRef and key element id '1'. An internal marker will be

dIf a key ID was identified and KeyMCryptoKeyGenerationType is configured as KEYM\_ DERIVE\_KEY, the function Csm\_KeyDerive() will be called to derive a new key (referenced by KeyMCryptoKeyCsmKeyTargetRef) out of the common key (referenced by KeyMCryptoKeyCsmKeySourceDeriveRef). An internal marker will be set for this key

dIf the KeyMCryptoKeyStartFinalizeFunctionEnabled is set to FALSE, the function Csm\_KeySetValid() shall be called immediately after a successful key derive or store

One obvious option is to call the KeyM\_Update() function several times, i.e. once per key that shall be updated. The key master will trigger the function call from outside and will provide the key material with every service function. Another possibility is to provide a container with one single call to e.g. KeyM\_Prepare() which in turn calls Key M\_KH\_Prepare(). This allows to provide the container in an OEM specific format. The key handler will scan the container and has to call KeyM\_Update() several times for

dIf the configuration item KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, the crypto key operation has to be concluded with a call to KeyM\_Finalize(). This function will trigger a call to Csm\_KeySetValid() for all keys that have an internal marker set to finalize the key update operation. The key update session is closed after this function call and all internal markers are cleared, regardless if the function call was

27 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

set for this key that the contents have been altered and need to be finalized.c

OK.c

<span id="page-26-0"></span>**[SWS\_KeyM\_00016]**

<span id="page-26-1"></span>**[SWS\_KeyM\_00017]**

<span id="page-26-2"></span>**[SWS\_KeyM\_00018]**

operation.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

each key available in the container.

<span id="page-26-3"></span>**[SWS\_KeyM\_00019]**

successful or not.c

that the contents have been altered and need to be finalized.c

There are several options on how to operate key updates:

*Upstream requirements:* [SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00119](#page-21-1)

<span id="page-27-2"></span>**[SWS\_KeyM\_00020]**

active crypto key session.c

and verified at runtime.

<span id="page-27-1"></span>**7.2.1 General behavior**

<span id="page-27-0"></span>**7.2 Certificate Submodule**

*Upstream requirements:* [SRS\\_CryptoStack\\_00119](#page-21-1)

dIf the configuration item KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE, the crypto key submodule shall provide the function KeyM\_Verify(). This function can be triggered by the key master and is used to run a crypto job referenced by KeyMCrypto KeyCsmVerifyJobRef. KeyM\_Verify() can be called at any time and is not bound to an

The certificate submodule functions of KeyM allow BSW modules and SWCs to perform operations with certificates more efficiently and on a central point within [\[7\]](#page-10-8) "the AUTOSAR software architecture". Examples for such operations are the verification of a complete certificate chain or retrieving elements from a certificate that was provided

The required cryptographic operations such as verification of a certificate signature are still performed by associated crypto jobs that are defined in the Crypto Service Manager. Also, the secure storage of certificates can be located in key storage locations of

The certificate submodule allows to define and configure certificates so that they can be stored at production time and further be used for several purposes. The configuration allows to define certificates of a certificate chain in a hierarchical structure with root, intermediate and target certificates used in a PKI system. The stored certificates will be checked at startup according to the configured hierarchy. The configuration allows also to check if specific certificate elements have determined values. There is further support to read specific elements of a certificate and the contained public key can be

One important part of the specification is therefore the configuration to define the parts of a certificate for flexible and comprehensive verification and for information extraction. The certificates can be associated to KeyMCryptoKey container. This allows a

28 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

the CSM, e.g. to allow to store the root certificate within the HSM.

associated to a CsmKey to use them with configured CSM crypto jobs.

permanent storage of certificates in either NVM or CSM.

**Figure 7.2: Exemplary PKI certificate chain.**

Root and intermediate certificates, if required, can be provided in the production phase of the ECU or the vehicle. These certificates will be permanently stored in a specified place. If a certificate is now presented to the ECU, this certificate can be stored in a temporary place to request the verification. The certificate submodule will check for existing certificates in the associated chain and will start to parse the contents, verify them against pre-configured conditions and will then check the signatures against all

dDuring initialization, the certificate submodule will retrieve the permanently stored certificates, will prepare them for parsing and make them available on demand, e.g.

Optionally, instead of parsing the certificate on every startup, the certificate submodule can parse the certificate once and store the parsed information in a dedicated NVM block. The advantage to store parsing results in NVM would lead to faster startup of

Since parsing and verification of certificates can take a significant amount of time it is recommended to perform this operation for stored certificates in the background task

29 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_CryptoStack\\_00118](#page-21-0)

for certificate element extraction or verification against other certificates.c

available certificates in its chain.

<span id="page-28-0"></span>**7.2.2 Initialization**

<span id="page-28-1"></span>**[SWS\_KeyM\_00022]**

the system.

after startup.

<span id="page-29-2"></span>**[SWS\_KeyM\_00023]**

CSM or in NVM.c

<span id="page-29-0"></span>**7.2.3 Certificate configuration**

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

and which job is used for signature verification.

<span id="page-29-1"></span>**[SWS\_KeyM\_00024]**

ing to itself.c

Rationale:

hierarchy.

handling.

*Upstream requirements:* [SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_CryptoStack\\_00118](#page-21-0)

dIf the parsing operation was successful, the certificate submodule shall extract the public key from the certificate and shall store it in the provided key reference of the

Note: Parsing may contain additional processing when defined by the particular specification. For example, KeyMCertFormatType X509 has to consider X.509 specification, and this also includes ECC SubjectPublicKeyInfo (RFC 5480) that defines compression

dAt least one certificate shall be defined as the Root certificate of a PKI. The KeyMCert UpperHierarchicalCertRef of the corresponding KeyMCertificate container is referenc-

A root certificate has the characteristics, that the signature is verified with the public key stored in the same certificate (self-signed certificate). It is the top certificate in the

Figure 7-3 shows a configuration of three KeyMCertificate containers in a hierarchal way. It illustrates the configuration of the CSM job and key and the references from the KeyMCertificate. This shows, which CSM job and key are referenced by the containers

30 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Figure 7.3: Exemplary configuration of a certificate chain in a hierarchy with references**

dA certificate is stored for verification with the call of the function KeyM\_SetCertificate(). The certificate will be placed in the preconfigured storage class of the KeyMCertificate/

Such a certificate is typically placed in RAM and is not intended to be used for permanent storage. KeyM\_SetCertificate() is just used for the verification of a presented certificate. It is not intended to be used for permanent storage like for example the Root certificate. For operation to store a certificate permanently, the function KeyM\_

dThe configuration shall support three different formats, [\[8\]](#page-10-9) the X.509, CVC and CRL.c

Key elements that are assigned to certificates can be categorized into basic elements of the structure. This is configured with KeyMCertificateElement/KeyMCertificateEle-

31 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**to CSM jobs and keys.**

<span id="page-30-1"></span>**[SWS\_KeyM\_00025]**

KeyMCertificateStorage.c

<span id="page-30-0"></span>**[SWS\_KeyM\_00175]**

mentOfStructure.

Note:

*Upstream requirements:* [SRS\\_CryptoStack\\_00120](#page-21-3)

ServiceCertificate{ByCertId}() shall be used.

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

Certificates can be represented in different formats.

The following tables give correspondences of the enum values of KeyMCertificateEle-

MCertificateElementOfStructure

MCertificateElementOfStructure

mentOfStructure to the naming convention of the respective specifications.

Version CertificateVersionNumber Certificate Serial Number CertificateSerialNumber Signature Algorithm Identifier CertificateSignatureAlgorithmID

Issuer Name CertificateIssuerName

Subject Name CertificateSubjectName

Extensions CertificateExtension

Certificate Profile Identifier CertificateVersionNumber Certificate Authority Reference CertificateIssuerName

Certificate Holder Reference CertificateSubjectName Certificate Holder Authorization Template CertificateSubjectAuthorization Certificate Effective Date CertificateValidityPeriodNotBefore Certificate Expiration Date CertificateValidityPeriodNotAfter

Certificate Extensions CertificateExtension

cateElementOfStructure in [ECUC\_KeyM\_00038].

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

eter KeyMCertEncodingTypeCustom.c

Signature Algorithm Identifier CertificateSignatureAlgorithmID

Validity Not Before Time CertificateValidityPeriodNotBefore Validity Not After Time CertificateValidityPeriodNotAfter

RFC 5280 KeyM Configuration of KeyMCertificateElement/ Key

Subject Public Key Algorithm CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm Subject Public Key CertificateSubjectPublicKeyInfo\_SubjectPublicKey

BSI - Technical Guideline TR-03110 KeyM Configuration of KeyMCertificateElement/ Key

Public Key Object Identifier CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm Public Key Domain Parameters CertificateSubjectPublicKeyInfo\_SubjectPublicKey

Table 7-2: Corresponding items of CVC elements as defined in BSI - Technical Guideline TR-03110 with element item configuration of KeyMCertificateElement/KeyMCertifi-

The element RevokedCertificates in [ECUC\_KeyM\_00038] is used to indicate that this

dA KeyM that supports encoding types beyond the pre-defined ones available in [ECUC\_KeyM\_00088] shall define custom specific Encoding types through the param-

32 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

element is the list of revoked certificates in the certificate revocation list (CRL).

Table 7-1: Corresponding items of X.509 elements from RFC5280 with element item configuration of KeyMCertificateElement/KeyMCertificateElementOfStructure in

X.509

[ECUC\_KeyM\_00038].

<span id="page-31-0"></span>**[SWS\_KeyM\_00731]**

CVC

<span id="page-32-0"></span>**7.2.4 Operation mode**

*Upstream requirements:* [SRS\\_CryptoStack\\_00080](#page-18-0)

certificates that are permanently stored in the system.c

dIf the configuration item KeyMServiceCertificateFunctionEnabled and KeyMCertificate ManagerEnabled is set to TRUE, the certificate submodule shall provide the function KeyM\_ServiceCertificate{ByCertId}(). This function can be triggered by the key master and is used to provide certificate related information to the certificate submodule. Several certificate related operations can be performed like introduction or update of

Every certificate that can be addressed by its symbolic name KeyMCertificate/Key MCertificateId provides a status as defined in KeyM\_CertificateStatusType. Each status will be entered by a defined state transition that is outlined in Figure 7-4. The

**Figure 7.4: Certificate status and possible state transitions.**

dThe certificate status "KEYM\_CERTIFICATE\_NOT\_AVAILABLE" is entered after initialization of KeyM. This status can also be entered by a call to KeyM\_SetCertificate() with a length value of 0 in certDataLength within the KeyM\_CertDataType structure to

33 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

current status of a certificate can be requested by KeyM\_CertGetStatus().

<span id="page-32-1"></span>**[SWS\_KeyM\_00021]**

<span id="page-32-2"></span>**[SWS\_KeyM\_00167]**

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

reset a certificate and its status (see also [SWS\_KeyM\_00141]).c

<span id="page-33-4"></span>**[SWS\_KeyM\_00026]**

<span id="page-33-0"></span>**[SWS\_KeyM\_00027]**

<span id="page-33-2"></span>**[SWS\_KeyM\_00168]**

status has been reset.c

<span id="page-33-3"></span>**[SWS\_KeyM\_00169]**

<span id="page-33-1"></span>**[SWS\_KeyM\_00028]**

CERTIFICATE\_NOT\_PARSED.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00117](#page-21-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

plication if required by the configured callback.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

Certificates() or KeyM\_VerifyCertificateChain().c

performed on this certificate until the status has been reset.c

dThe parsing process of a certificate shall be started as soon as the certificate has been stored with either KeyM\_SetCertificate() or KeyM\_ServiceCertificate{ByCertId}(). When parsing is in progress, the certificate status shall change to the transient status

The parsing process can also be already triggered on initialization of KeyM, as outlined in [SWS\_KeyM\_00022]. In the same way, the certificate status shall change to KEYM\_

dIf the certificate parse operation detects violations to encoding rules specified by KeyMCertEncodingType (if configured), or violations to syntax such as ASN.1 or TLV (Tag-Length-Values) on the KeyMCertFormatType, the certificate status KEYM\_E\_ CERTIFICATE\_INVALID\_FORMAT shall be set and reported to the application if required by configured callback. No further operation like parsing and validating shall be

dIf the certificate is in a well-formatted ASN.1 structure but basic elements as outlined in KeyMCertificateElementOfStructure for the specified format type (KeyMCert FormatType) are missing, the certificate status KEYM\_E\_CERTIFICATE\_INVALID\_ TYPE shall be set and reported to the application if required by the configured callback. No further operation like validating shall be performed on this certificate until the

dIf the parsing operation has been completed without failure, the certificate status shall be set to KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED and reported to the ap-

dA verification of a certificate shall only be started if the certificate is in the status KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED. The verification shall be triggered at the latest by a call to one of the functions KeyM\_VerifyCertificate(), KeyM\_Verify

34 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KEYM\_CERTIFICATE\_NOT\_PARSED until the parsing process is completed.

It is up to the implementation of a KeyM to start the verification process earlier than by one of these function calls, e.g. in the background after initialization or if a certificate

dThe verification of a certificate shall be done in sequential steps as described in the following requirements. If one step fails, the certificate status shall be set to the corresponding value, it shall be reported through a callback function (if configured) and the verification shall be stopped. The certificate status shall remain in this status until it is

dThe verification of a certificate starts with a check if all certificates that are linked with KeyMCertUpperHierarchicalCertRef are in the status KEYM\_CERTIFICATE\_VALID.

If either of these referenced certificates are in the status KEYM\_CERTIFICATE\_ NOT\_PARSED or KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED, the parse and/ respectively verification process shall be started for these linked certificates in the order from top (the last one of the linked list that either has no further link or links to itself) down to the bottom (the next certificate that is directly linked with KeyMCertUpperHierarchicalCertRef of the currently processed certificate). In this case, the status check of the linked certificates shall be re-done after all initiated certificate verifications have

dIf all certificates that are linked with KeyMCertUpperHierarchicalCertRef are in the status KEYM\_CERTIFICATE\_VALID, or KeyMCertUpperHierarchicalCertRef links to itself (self-signed certificates), the subject field of the currently validated certificate shall be verified with the issuer field of the next upper certificate (the one referenced by Key

If one of the checks above have failed, the status KEYM\_E\_CERTIFICATE\_INVALID\_ CHAIN\_OF\_TRUST shall be set and reported through callback function (if configured)

Otherwise, the check outlined in [SWS\_KEYM\_00032] shall be performed at next.c

35 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Note:

chain needs to be verified.

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

reset as outlined in [SWS\_KeyM\_00167].c

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

MCertUpperHierarchicalCertRef).

and the validation process shall stop.

<span id="page-34-0"></span>**[SWS\_KeyM\_00029]**

<span id="page-34-1"></span>**[SWS\_KeyM\_00030]**

reached a final status.c

<span id="page-34-2"></span>**[SWS\_KeyM\_00031]**

<span id="page-35-0"></span>**[SWS\_KeyM\_00032]**

<span id="page-35-1"></span>**[SWS\_KeyM\_00033]**

<span id="page-35-2"></span>**[SWS\_KeyM\_00034]**

<span id="page-35-3"></span>**[SWS\_KeyM\_00035]**

validation process shall stop.

the validation process shall stop.

beforehand.

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

dThe signature of the certificate shall be verified by using the CSM verify job referenced with KeyMCertUpperHierarchicalCertRef/ KeyMCertCsmSignatureVerifyJobRef (see Figure 7-4). It should be noted, that for self-signed certificates, the public key of this certificate needs to be set and validated in KeyMCertCsmSignatureVerifyKeyRef

If the signature verification fails, the certificate status KEYM\_E\_CERTIFICATE\_SIG-NATURE\_FAIL shall be set and reported through callback function (if configured) and

Otherwise, the check outlined in [SWS\_KEYM\_00033] shall be performed at next.c

dIf the KeyM module maintains revocation lists, it shall check if the certificate under validation is part of the revoked one. If so, the certificate status KEYM\_E\_CERTIFICATE\_ REVOKED shall be set and reported through callback function (if configured) and the

Otherwise, the check outlined in [SWS\_KEYM\_00034] shall be performed at next.c

dIf the certificate format type contains a time period, the KeyM module shall query the current time from configured time source (KeyMCertTimebaseRef) and compare the current time if it is within the validity period of the certificate. If not, the certificate status KEYM\_E\_CERTIFICATE\_VALIDITY\_PERIOD\_FAIL shall be set and reported through

Otherwise, the check outlined in [SWS\_KEYM\_00035] shall be performed at next.c

dThe contents of certificate elements shall be checked through by a check of all Key MCertCertificateElementRuleRef. If one of the rules are violated, the certificate status KEYM\_E\_CERTIFICATE\_INVALID\_CONTENT shall be set and reported through

Otherwise, the requirement outlined in [SWS\_KeyM\_00170] shall be performed.c

36 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

callback function (if configured) and the validation process shall stop.

callback function (if configured) and the validation process shall stop.

<span id="page-36-3"></span>**[SWS\_KeyM\_00170]**

by configured callback.c

within Crypto Stack .

<span id="page-36-1"></span>**[SWS\_KeyM\_00176]**

<span id="page-36-2"></span>**[SWS\_KeyM\_00177]**

handling.c

profile also defines settings for it.

<span id="page-36-0"></span>**7.3 Custom Handling**

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

dIf all verification steps have been performed and no error was detected during the verification, the public key of the certificate shall be set and validated (Csm\_KeySet Valid()) to the CSM key referenced by KeyMCertCsmSignatureVerifyKeyRef (if not already done for self-signed certificates, see [SWS\_KeyM\_00032]). The certificate status KEYM\_CERTIFICATE\_VALID shall be set and reported to the application if required

Incoming service requests to KeyM can be processed either locally on KeyM or alternatively on an adapted Crypto Driver (e.g. HSM). This is realized by linking KeyM service requests through custom CSM jobs and APIs to an adapted Crypto driver. The adapted Crypto driver may transfer the requests to HSM. This way the KeyM acts as a proxy and the certificate operations which are configured accordingly are processed completely in the crypto stack (e.g. HSM). The KeyM APIs remain the same, independently if the certificate is handled on KeyM locally or in the Crypto Driver. This has the advantage that serialization and deserialization of passed data is handled completely

To be able to execute the KeyM job as a custom crypto job, a mapping to an asynchronous or synchronous job processing at Csm is provided in a dedicated profile in Crypto (see SWS Crypto Driver Chapter 7.5.2 .<ref>). For KeyM synchronous functions like status requests the Csm\_CustomSync function is used. The Crypto Driver

dAll certificates of a chain shall either by processed by KeyM locally or Csm Custom

dIf the configuration container KeyMCertificateCustomService is included to the configuration of a certificate, the certificate submodule shall use the provided Csm Jobs and functions for custom processing (Csm\_CustomService and Csm\_CustomSync) using

37 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125](#page-21-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125](#page-21-4)

the reference definition KeyMCertCsmCustomJobRef.c

<span id="page-37-0"></span>**7.3.1 Processing Custom Service Requests**

sponding service requests/functions.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125](#page-21-4)

*KeyM Service Request Csm API (Custom Processing Function)*

KeyM\_ServiceCertificate Csm\_CustomService KeyM\_ServiceCertificateByCertId Csm\_CustomService KeyM\_VerifyCertificates Csm\_CustomService KeyM\_VerifyCertificate Csm\_CustomService KeyM\_VerifyCertificateChain Csm\_CustomService KeyM\_CertElementGet Csm\_CustomSync KeyM\_CertGetStatus Csm\_CustomSync KeyM\_CertificateElementGetByIndex Csm\_CustomSync KeyM\_CertificateElementGetCount Csm\_CustomSync KeyM\_SetCertificate Csm\_CustomSync KeyM\_GetCertificate Csm\_CustomSync

dThe following table shows the provided custom processing functions and their corre-

Note: In case of custom service API is used the APIs KeyM\_CertificateElementGet First() and KeyM\_CertificateElementGetNext() need to be implemented by usage of KeyM\_CertificateElementGetByIndex() and KeyM\_CertificateElementGetCount().

dIf security event reporting has been enabled for the KeyM module ( KeyMEnableSecurityEventReporting = true) the respective security events shall be reported to [\[9\]](#page-10-10) "the

The following table lists the security events which are standardized for the KeyM to-

38 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

IdsM" via the interfaces defined in [\[4\]](#page-10-5) "AUTOSAR\_SWS\_BSWGeneral".c

<span id="page-37-3"></span>**[SWS\_KeyM\_00178]**

<span id="page-37-1"></span>**7.4 Security Events**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

gether with their trigger conditions:

<span id="page-37-2"></span>**[SWS\_KeyM\_00171]**

<span id="page-38-0"></span>**[SWS\_KeyM\_00172] Security events for KeyM**

*Name Description ID* SEV\_CERT\_ROOT\_INST\_REQ Attempt to install a root certificate. 1 SEV\_CERT\_ROOT\_UPD\_REQ Attempt to update an existing root certificate. 2 SEV\_CERT\_INTERMEDIATE\_INST\_REQ Attempt to install an intermediate certificate. 3 SEV\_CERT\_INTERMEDIATE\_UPD\_REQ Attempt to update an intermediate certificate. 4 SEV\_CERT\_VERIF\_FAILED A request to verify a certificate against a certificate chain

was not successful.

<span id="page-38-1"></span>**[SWS\_KeyM\_00303] Security event context data definition: SEV\_CERT\_ROOT\_**

<span id="page-38-2"></span>**[SWS\_KeyM\_00304] Security event context data definition: SEV\_CERT\_ROOT\_**

5

39 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Operation succeeded

*Status:* DRAFT

*Status:* DRAFT

*ID* 1

*Context Data Version* 1

HashedID8ofCertificate uint8 [8]

*Status:* DRAFT

*ID* 2

*Context Data Version* 1

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

*SEV Name SEV\_CERT\_ROOT\_UPD\_REQ*

*Description* Attempt to update an existing root certificate.

*Context Data Data Type Allowed Values*

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

*SEV Name SEV\_CERT\_ROOT\_INST\_REQ*

*Description* Attempt to install a root certificate.

certificateIssuerName uint8 [32, encoding UTF-8]

*Context Data Data Type Allowed Values* Result uint8 Operation failed

d

c

d

c

d

**UPD\_REQ**

**INST\_REQ**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

AUTOSAR CP R24-11

5

4

<span id="page-39-0"></span>**[SWS\_KeyM\_00305] Security event context data definition: SEV\_CERT\_INTER-**

<span id="page-39-1"></span>**[SWS\_KeyM\_00306] Security event context data definition: SEV\_CERT\_INTER-**

40 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Operation succeeded

Operation succeeded

Operation succeeded

*SEV Name SEV\_CERT\_ROOT\_UPD\_REQ*

certificateIssuerName uint8 [32, encoding UTF-8]

HashedID8ofCertificate uint8 [8]

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

**MEDIATE\_INST\_REQ**

*ID* 3

*Context Data Version* 1

**MEDIATE\_UPD\_REQ**

*ID* 4

*Context Data Version* 1

HashedID8ofCertificate uint8 [8]

certificateIssuerName uint8 [32, encoding UTF-8]

HashedID8ofCertificate uint8 [8]

*Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

certificateIssuerName uint8 [32, encoding UTF-8]

c

d

c

d

c

Result uint8 Operation failed

*SEV Name SEV\_CERT\_INTERMEDIATE\_INST\_REQ*

*Description* Attempt to install an intermediate certificate.

*SEV Name SEV\_CERT\_INTERMEDIATE\_UPD\_REQ*

*Description* Attempt to update an intermediate certificate.

*Context Data Data Type Allowed Values* Result uint8 Operation failed

*Context Data Data Type Allowed Values* Result uint8 Operation failed

<span id="page-40-2"></span>**[SWS\_KeyM\_00307] Security event context data definition: SEV\_CERT\_VERIF\_**

Section "Error Handling" of the document [\[4\]](#page-10-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_CryptoStack\\_00086,](#page-18-1) [SRS\\_BSW\\_00170,](#page-13-2) [SRS\\_BSW\\_00331,](#page-14-0)

*Type of error Related error code Error value*

5

41 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Buffer is too small for operation KEYM\_E\_SMALL\_BUFFER 0x02 API called before module has been initialized KEYM\_E\_UNINIT 0x03

[SRS\\_BSW\\_00369,](#page-14-1) [SRS\\_BSW\\_00385,](#page-14-2) [SRS\\_BSW\\_00386](#page-14-3)

KEYM\_E\_PARAM\_POINTER 0x01

<span id="page-40-3"></span>**[SWS\_KeyM\_00036] Definiton of development errors in module KeyM**

KEYM\_E\_BUSY (0x01)

KEYM\_E\_PARAMETER\_MISMATCH (0x05) KEYM\_E\_KEY\_CERT\_EMPTY (0x0A)

KEYM\_E\_CERT\_INVALID\_CHAIN\_OF\_TRUST (0x0B)

*Description* A request to verify a certificate against a certificate chain was not successful.

**FAILED**

d

c

d

Pointer)

*Status:* DRAFT

*ID* 5

*Context Data Version* 1

HashedID8ofCertificate uint8 [8]

<span id="page-40-0"></span>**7.5 Error Classification**

the respective subsections below.

API service called with invalid parameter (Null

<span id="page-40-1"></span>**7.5.1 Development Errors**

BSW modules.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-1)

*SEV Name SEV\_CERT\_VERIF\_FAILED*

certificateIssuerName uint8 [32, encoding UTF-8]

*Context Data Data Type Allowed Values* Result uint8 E\_NOT\_OK (0x00)

4 *Type of error Related error code Error value* KeyM module initialization failed KEYM\_E\_INIT\_FAILED 0x04 KeyM configuration failure KEYM\_E\_CONFIG\_FAILURE 0x05

*Upstream requirements:* [SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_BSW\\_00487,](#page-16-1) [SRS\\_BSW\\_00350](#page-14-4)

dIf development errors are active the Key Manager shall check on every function call if the module has been initialized with KeyM\_Init() and not yet been de-initialized with KeyM\_Deinit(). Otherwise, the Development error KEYM\_E\_UNINIT shall be set.c

dIf development errors are active the Key Manager shall check on every function where result buffers are provided if the provided buffer is large enough to store the requested

dIf development errors are active the Key Manager shall check on every function where pointers are provided if the pointer is not a NULL\_PTR. If a NULL\_PTR is provided but

42 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

not expected, the development error KEYM\_E\_PARAM\_POINTER shall be set.c

result. If not, the development error KEYM\_E\_SMALL\_BUFFER shall be set.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_BSW\\_00480](#page-16-2)

c

<span id="page-41-0"></span>**7.5.2 Runtime Errors**

There are no runtime errors.

<span id="page-41-1"></span>**7.5.3 Production Errors**

<span id="page-41-3"></span>**7.6 Error detection**

<span id="page-41-4"></span>**[SWS\_KeyM\_00144]**

<span id="page-41-6"></span>**[SWS\_KeyM\_00145]**

<span id="page-41-5"></span>**[SWS\_KeyM\_00146]**

There are no production errors.

<span id="page-41-2"></span>**7.5.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_CryptoStack\\_00087](#page-18-2)

<span id="page-42-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

Csm Rte\_Csm\_Type.h Crypto\_OperationModeType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-42-5"></span>**[SWS\_KeyM\_00037] Definition of imported datatypes of module KeyM**

Rte\_Csm\_Type.h Crypto\_VerifyResultType

StbM.h StbM\_VirtualLocalTimeType

*Comment* The content of this data structure is implementation specific

5

43 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Std\_Types.h Std\_VersionInfoType

<span id="page-42-4"></span>**[SWS\_KeyM\_00157] Definition of datatype KeyM\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-14-7) [SRS\\_BSW\\_00345](#page-14-8)

<span id="page-42-6"></span>Implementation specific *Type* –

*Upstream requirements:* [SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_Cryp](#page-21-5)[toStack\\_00122,](#page-21-5) [SRS\\_BSW\\_00383,](#page-14-5) [SRS\\_BSW\\_00384](#page-14-6)

> Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

<span id="page-42-1"></span>**8.1 Imported types**

<span id="page-42-2"></span>**8.2 Type definitions**

<span id="page-42-3"></span>**8.2.1 KeyM\_ConfigType**

*Name* KeyM\_ConfigType

*Kind* Structure

d

StbM

c

d

*Elements*

4

<span id="page-43-2"></span>**[SWS\_KeyM\_00055] Definition of datatype KeyM\_KH\_UpdateOperationType**

*Description* Specifies the type of key handler update operation that was performed in the callback.

<span id="page-43-3"></span>**[SWS\_KeyM\_00042] Definition of datatype KeyM\_CertElementIteratorType**

*Comment* The content of this data structure is implementation specific

<span id="page-43-4"></span>5

44 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

A pointer to an instance of this structure will be used in the initialization of the Key Manager

<span id="page-43-5"></span>0x01 Key handler has successfully performed the

key handler is requested.

0x02 Key handler has successfully performed all

operation.

operation and provides new key data that shall be further operated by the update function of the key manager. A next call to

update operation. The update operation is finished and the result data can be provided back for a final result of the KeyM\_Update

*Description* This structure is the base type to initialize the Key Manager module.

module.

<span id="page-43-0"></span>**8.2.2 KeyM\_KH\_UpdateOperationType**

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

KEYM\_KH\_UPDATE\_KEY\_ UPDATE\_REPEAT

KEYM\_KH\_UPDATE\_

*Name* KeyM\_KH\_UpdateOperationType

FINISH

<span id="page-43-1"></span>**8.2.3 KeyM\_CertElementIteratorType**

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

Implementation specific *Type* –

*Name* KeyM\_CertElementIteratorType

*Kind* Structure

*Kind* Enumeration

*Available via* KeyM.h

*Available via* KeyM.h

c

d

c

d

*Elements*

*Range*

4

*Description* This structure is used to iterate through a number of elements of a certificate.

<span id="page-44-3"></span>**[SWS\_KeyM\_00302] Definition of datatype KeyM\_CryptoKeyIdType**

<span id="page-44-4"></span>**[SWS\_KeyM\_91011] Definition of datatype KeyM\_CertDataPointerType**

The Key Management module uses the following extension to the Std\_ReturnType:

45 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Available via* KeyM.h

<span id="page-44-0"></span>**8.2.4 KeyM\_CryptoKeyIdType**

<span id="page-44-5"></span>*Name* KeyM\_CryptoKeyIdType

<span id="page-44-1"></span>**8.2.5 KeyM\_CertDataPointerType**

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

*Description* Byte-pointer to the data of the certificate

*Name* KeyM\_CertDataPointerType

<span id="page-44-2"></span>**8.2.6 Extension to Std\_ReturnType**

*Kind* Pointer *Type* uint8\*

*Available via* KeyM.h

*Description* Crypto key handle.

*Kind* Type *Derived from* uint16

*Available via* KeyM.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00011](#page-16-3)

c

d

c

d

c

other operations.

the expected value.

provide the expected value.

provided due to a read or permission failure.

not available, slot is empty.

Invalid Chain of Trust

cannot be used for the operation.

<span id="page-45-5"></span><span id="page-45-3"></span>0x04 Parameter size does not match

0x05 Parameter to function does not

0x06 Key or certificate is invalid and

0x07 Certificate or key write operation failed.

0x08 Key or certificate update operation failed.

0x0A The requested key or certificate is

0x09 Certificate or key could not be

<span id="page-45-9"></span>0x0B Certificate verification failed -

response is pending. It runs now in asynchronous mode, response will be given through callback.

<span id="page-45-1"></span>**[SWS\_KeyM\_00040] Definition of Std\_ReturnType-extension for module KeyM**

<span id="page-45-4"></span>KEYM\_E\_BUSY 0x02 Key management is busy with

KEYM\_E\_PENDING 0x03 Operation request accepted,

*Upstream requirements:* [SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_BSW\\_00377](#page-14-9)

KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

KEYM\_E\_PARAMETER\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

<span id="page-45-11"></span>KEYM\_E\_KEY\_CERT\_ UPDATE\_FAIL

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_KEY\_CERT\_

KEYM\_E\_CERT\_INVALID\_ CHAIN\_OF\_TRUST

This is a list of functions provided to upper layer modules.

46 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Description* Key management specific return values for use in Std\_ReturnType.

<span id="page-45-2"></span>MISMATCH

<span id="page-45-10"></span>WRITE\_FAIL

<span id="page-45-8"></span>READ\_FAIL

<span id="page-45-7"></span>EMPTY

*Available via* KeyM.h

<span id="page-45-0"></span>**8.3 Function definitions**

<span id="page-45-6"></span>INVALID

d

c

*Range*

<span id="page-46-0"></span>**8.3.1 General**

d

c

<span id="page-46-1"></span>**8.3.1.1 KeyM\_Init**

*Service Name* KeyM\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* KeyM.h

<span id="page-46-3"></span>**[SWS\_KeyM\_00158]**

<span id="page-46-5"></span>**[SWS\_KeyM\_00044]**

<span id="page-46-4"></span>**[SWS\_KeyM\_00045]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void KeyM\_Init (

)

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-15-0)

shall therefore pass a NULL\_PTR to the module.

*Upstream requirements:* [SRS\\_CryptoStack\\_00087](#page-18-2)

<span id="page-46-2"></span>**[SWS\_KeyM\_00043] Definition of API function KeyM\_Init**

*Description* This function initializes the key management module.

[00310,](#page-13-4) [SRS\\_BSW\\_00485](#page-16-4)

[const KeyM\\_ConfigType\\*](#page-42-6) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set in VARIANT-POST-BUILD.

dThe Configuration pointer configPtr shall always have a NULL\_PTR value.c

activated, the error KEYM\_E\_INIT\_FAILED shall be reported to the DET.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00031,](#page-17-2) [SRS\\_CryptoStack\\_00111](#page-20-5)

background task to pre-parse and pre-verify certificates.c

Note: A Configuration of the Key Manager at initialization is currently not used and

dIf the initialization of the key management module fails and development errors are

dIf the certificate submodule is active and permanently stored certificates are available in unparsed and unverified state, the KeyM certificate submodule part shall start a

Rationale: The operation can be done in a background task if CPU time is available,

47 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-13-3) [SRS\\_BSW\\_00358,](#page-14-10) [SRS\\_BSW\\_00414,](#page-15-0) [SRS\\_BSW\\_-](#page-13-4)

Pre-validating certificates will help to speed-up the authentication when a certificate is presented and shall be verified at runtime against a pre-installed certificate chain.

dIf the crypto key submodule is active, all keys stored in NVM shall be read from and

*Upstream requirements:* [SRS\\_CryptoStack\\_00120,](#page-21-3) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310](#page-13-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00114,](#page-20-7) [SRS\\_CryptoStack\\_00118](#page-21-0)

<span id="page-47-1"></span>**[SWS\_KeyM\_00047] Definition of API function KeyM\_Deinit**

*Description* This function resets the key management module to the uninitialized state.

dFor security reason the crypto key submodule shall actively destroy all data in RAM that was used for cryptographical key material. Especially symmetric keys and inter-

48 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

stored to CSM (RAM-) key slots during initialization.c

<span id="page-47-2"></span>**[SWS\_KeyM\_00046]**

<span id="page-47-0"></span>**8.3.1.2 KeyM\_Deinit**

*Service Name* KeyM\_Deinit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* KeyM.h

<span id="page-47-3"></span>**[SWS\_KeyM\_00048]**

*Syntax* void KeyM\_Deinit (

void )

*Upstream requirements:* [SRS\\_CryptoStack\\_00120](#page-21-3)

mediate results shall be set to an initial value.c

d

c

<span id="page-48-0"></span>**8.3.1.3 KeyM\_GetVersionInfo**

*Service Name* KeyM\_GetVersionInfo

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* KeyM.h

<span id="page-48-1"></span>**8.3.2 Crypto key operation**

*Service Name* KeyM\_Start

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_Start (

)

<span id="page-48-2"></span>**8.3.2.1 KeyM\_Start**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void KeyM\_GetVersionInfo (

*Description* Provides the version information of this module.

<span id="page-48-4"></span>**[SWS\_KeyM\_00050] Definition of API function KeyM\_Start**

<span id="page-48-5"></span>[KeyM\\_StartType](#page-93-4) StartType, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12)

[SRS\\_BSW\\_00484,](#page-16-6) [SRS\\_BSW\\_00486](#page-16-7)

*Parameters (in)* StartType Defines in which mode the key operation shall be executed.

5

49 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

RequestData Information that comes along with the request, e.g. signature

)

d

c

d

<span id="page-48-3"></span>**[SWS\_KeyM\_00049] Definition of API function KeyM\_GetVersionInfo** *Upstream requirements:* [SRS\\_BSW\\_00407,](#page-14-11) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00482](#page-16-5)

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to the version information of this module.

4 RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual number

*Return value* Std\_ReturnType E\_OK: Start operation successfully performed. Key update

operations are now allowed.

expected value.

match *Description* This function is optional and only used if the configuration item KeyMCryptoKeyStartFinalize FunctionEnabled is set to true. It intents to allow key update operation.

dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, this function shall be called to initiate a key update session. The function indicates with E\_OK that key

dIf a key update session is already active and the function is called with the same parameter, this function shall return with E\_OK and continue to accept key update

dBy default, the KeyM\_Start() function does not check RequestData length or values. It will accept every function call with valid startTypes to initiate key update sessions.c

dOEM or security specific checks for the start operation shall be performed in the

50 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

E\_NOT\_OK: Start operation not accepted.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

*Parameters (out)* ResponseData Data returned by the function.

*Upstream requirements:* [SRS\\_CryptoStack\\_00028,](#page-17-1) [SRS\\_CryptoStack\\_00096](#page-19-1)

*Upstream requirements:* [SRS\\_CryptoStack\\_00028,](#page-17-1) [SRS\\_CryptoStack\\_00096](#page-19-1)

*Available via* KeyM.h

operations are now possible.c

<span id="page-49-0"></span>**[SWS\_KeyM\_00085]**

<span id="page-49-1"></span>**[SWS\_KeyM\_00086]**

<span id="page-49-2"></span>**[SWS\_KeyM\_00087]**

<span id="page-49-3"></span>**[SWS\_KeyM\_00088]**

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

corresponding key handler operation.c

operations.c

c

<span id="page-50-0"></span>**8.3.2.2 KeyM\_Prepare**

*Service Name* KeyM\_Prepare

*Service ID [hex]* 0x05

*Available via* KeyM.h

or generating secret key generation operations.c

<span id="page-50-2"></span>**[SWS\_KeyM\_00089]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_Prepare (

)

d

c

<span id="page-50-1"></span>**[SWS\_KeyM\_00051] Definition of API function KeyM\_Prepare**

<span id="page-50-3"></span>const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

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

*Upstream requirements:* [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00109,](#page-20-8) [SRS\\_Cryp](#page-20-0)[toStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00027](#page-17-4)

dThe function KeyM\_Prepare() is provided when KeyMCryptoKeyPrepareFunctionEnabled is set to TRUE. There is no dedicated implementation, but a key handler can be used to provide specific information to the key server that is required to generate key material. Such information or further operation can be performed through the key handler callback KeyM\_KH\_Prepare() when enabled, e.g. providing SHE information

51 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

*Upstream requirements:* [SRS\\_CryptoStack\\_00109,](#page-20-8) [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_Cryp-](#page-20-2)

[SRS\\_BSW\\_00486,](#page-16-7) [SRS\\_CryptoStack\\_00116](#page-20-9)

[toStack\\_00110,](#page-20-2) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00029,](#page-17-3) [SRS\\_CryptoStack\\_00010,](#page-16-8) [SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484,](#page-16-6)

<span id="page-51-2"></span>**[SWS\_KeyM\_00090]**

<span id="page-51-0"></span>**8.3.2.3 KeyM\_Update**

*Service Name* KeyM\_Update

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* KeyM.h

c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

d

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

value of this key handler back to the caller.c

<span id="page-51-1"></span>**[SWS\_KeyM\_00052] Definition of API function KeyM\_Update**

<span id="page-51-3"></span>const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestDataPtr, uint16 RequestDataLength, uint8\* ResultDataPtr, uint16 ResultDataMaxLength

[toStack\\_00116](#page-20-9)

*Syntax* Std\_ReturnType KeyM\_Update (

)

dBy default, the function returns E\_NOT\_OK. If a key handler is configured to be called, this function will call the key handler with the exact parameter and will pass the return

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00113,](#page-20-4) [SRS\\_Cryp-](#page-20-3)

[toStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00029,](#page-17-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_-](#page-14-12) [BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484,](#page-16-6) [SRS\\_BSW\\_00486,](#page-16-7) [SRS\\_Cryp-](#page-20-9)

KeyNamePtr Pointer to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in keyName. The value 0 indicates

RequestDataPtr Information that comes along with the request RequestDataLength Length of data in the RequestData array

ResultDataMaxLength Max number of bytes available in ResultDataPtr.

expected value.

match

52 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Description* This function is used to initiate the key generation or update process.

*Parameters (out)* ResultDataPtr Pointer to a data buffer used by the function to store results. *Return value* Std\_ReturnType E\_OK: Service has been accepted and will be processed

that no keyName is provided within this function.

internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. E\_BUSY: Service could not be accepted because another

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

operation is already ongoing. Try next time.

By the call of this function a key update operation is requested.

update operation (derive or store the key value).c

*Upstream requirements:* [SRS\\_CryptoStack\\_00114](#page-20-7)

*Upstream requirements:* [SRS\\_CryptoStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00105,](#page-19-2) [SRS\\_Cryp](#page-17-4)[toStack\\_00027,](#page-17-4) [SRS\\_CryptoStack\\_00010](#page-16-8)

dIf a KeyName is provided the Key Manager shall search for an element in the container that matches /KeyMCryptoKey/KeyMCryptoKeyName. If found, the CryptoKeyId shall be used as KeyID and this container shall be used for reference of any further key

dIf either KeyNamePtr is not valid or KeyNameLength is 0 and KeyMCryptoKeyCrypto Props is defined then the Key Manager shall interpret the RequestData as M1M2M3 values of a SHE key. The Key Manager shall extract bits 121..124 located in RequestDataPtr (if RequestDataLength indicates enough data) and shall check for a corresponding value in KeyMCryptoKeyCryptoProps. If a matching value is found then CryptoKeyId of this container shall be used as KeyID and this container shall be used for reference of any further key update operation (derive or store the key value).c

dIf a KeyID could not be identified and KeyMCryptoKeyHandlerUpdateEnabled is set to FALSE then KeyM\_Update() shall not perform a key update operation and shall return

dIf KeyMCryptoKeyHandlerUpdateEnabled is set to TRUE to perform a key handler operation then KeyM\_Update() shall call KeyM\_KH\_Update(). The parameter Request DataPtr, RequestDataLength, KeyName and KeyNameLength shall be passed on to the key handler. If a KeyMCryptoKey container was identified in one of the previous steps then the KeyMCryptoKeyID shall be provided with the KeymId parameter. Other-

dIf no key handler is configured for the key update operation (KeyMCryptoKeyHandler UpdateEnabled is set to FALSE) and a CryptoKey container was identified, a key update operation shall be performed according to the configuration (derive or store key in CSM). stored according to the configuration. Thus, if KeyMCryptoKeyStorage is set to KEYM\_STORAGE\_IN\_NVM is set, the ResultData and length for this key ID shall be

53 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00086,](#page-18-1) [SRS\\_CryptoStack\\_00096](#page-19-1)

*Upstream requirements:* [SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_CryptoStack\\_00118](#page-21-0)

<span id="page-52-0"></span>**[SWS\_KeyM\_00091]**

<span id="page-52-3"></span>**[SWS\_KeyM\_00154]**

<span id="page-52-1"></span>**[SWS\_KeyM\_00155]**

<span id="page-52-2"></span>**[SWS\_KeyM\_00092]**

<span id="page-52-4"></span>**[SWS\_KeyM\_00098]**

KEYM\_E\_PARAMETER\_MISMATCH.c

wise, the value 0xFFFF shall be used.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

stored in the configured NVM block. Otherwise, if KEYM\_STORAGE\_IN\_CSM is set,

dIf a key was identified by its ID and either RequestDataPtr and RequestDataLength indicates data or KeyM\_KH\_Update() has returned E\_OK and ResultDataPtr and ResultDataLengthPtr indicates data and the configuration /KeyMCryptoKey/KeyMCrypto KeyGenerationType is set to KEYM\_STORED\_KEY, then this function shall call Csm\_ KeyElementSet() to provide the data to CSM. The key element ID is always 1 and the

dIf a CryptoKey container was found and either RequestDataPtr and RequestData Length provides data or KeyM\_KH\_Update() has returned E\_OK and ResultDataPtr and ResultDataLengthPtr provides data and the configuration /KeyMCryptoKey/Key MCryptoKeyGenerationType is set to KEYM\_DERIVE\_KEY, then the data shall be set to the key element CRYPTO\_KE\_KEYDERIVATION\_PASSWORD. If the configuration value KeyMCryptoKeyGenerationInfo is set, then this value shall be used as the salt for the target key and shall set the value to the key element ID CRYPTO\_KE\_KEYDERIVA-TION\_SALT. The KeyMCryptoKeyCsmKeyTargetRef is used to identify the target key and KeyMCryptoKeyCsmKeySourceDeriveRef as the source key for the derivation and

dIf a key update operation was successful and KeyMCryptoKeyStartFinalizeFunction Enabled is set to FALSE, then the function Csm\_KeySetValid() shall be called immedi-

dIf a key update operation was successfully performed through CSM operation and KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, then a flag shall be set for this key to indicate, that Csm\_KeySetValid() for the key shall be called during final-

54 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

the CSM is responsible to store the key data after it has been set.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00107](#page-20-3)

KeyMCryptoKeyCsmKeyTargetRef is used to identify the target key.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00027](#page-17-4)

the function Csm\_KeyDerive() shall be called accordingly.c

ately after the key element has been successfully set in CSM.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

ization of the key update operation.c

<span id="page-53-1"></span>**[SWS\_KeyM\_00099]**

<span id="page-53-0"></span>**[SWS\_KeyM\_00100]**

<span id="page-53-2"></span>**[SWS\_KeyM\_00101]**

<span id="page-53-3"></span>**[SWS\_KeyM\_00102]**

<span id="page-54-0"></span>**[SWS\_KeyM\_00094]**

background task.c

<span id="page-54-1"></span>**[SWS\_KeyM\_00095]**

<span id="page-54-2"></span>**[SWS\_KeyM\_00156]**

update operation.c

contains the M4M5 for a SHE key.

Info:

*Upstream requirements:* [SRS\\_CryptoStack\\_00101](#page-19-5)

dKeyM\_Update() runs in asynchronous mode. Note that the key handler KeyM\_KH\_ Update() is called in synchronous mode. It shall be called therefore from within the

dIf a single key update operation was finished with success or a key update operation has failed because a function call to CSM or key handler has not returned E\_OK or Key M\_KH\_Update() has provided the operation type KEYM\_KH\_UPDATE\_FINISH, the callback function KeyM\_CryptoKeyUpdateCallbackNotification() has to be called.c

dThe function that calls KeyM\_Update() shall provide a pointer to a buffer with ResultDataPtr. If KeyM\_Update() accepts the operation by returning E\_OK the function shall not touch this buffer until the callback notification KeyM\_CryptoKeyUpdateCallbackNotification() has been called. Any results from the KeyM\_Update() operation will be copied into this buffer. The same buffer pointer provided with the call to KeyM\_Update() (ResultDataPtr) will be provided as ResultDataPtr with the callback notification. The callback also indicates the length of the result data and the overall result of the

The result data is either the result from the key handler or, if no key handler is used,

55 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00107](#page-20-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00106](#page-19-4)

<span id="page-55-0"></span>**8.3.2.4 KeyM\_Finalize**

*Service Name* KeyM\_Finalize

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* KeyM.h

<span id="page-55-2"></span>**[SWS\_KeyM\_00103]**

in the callback result.c

c

*Parameters (in)*

*Syntax* Std\_ReturnType KeyM\_Finalize (

)

Valid).

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

session shall be finalized by calling Csm\_KeySetValid().

d

<span id="page-55-1"></span>**[SWS\_KeyM\_00053] Definition of API function KeyM\_Finalize**

[00484,](#page-16-6) [SRS\\_BSW\\_00486](#page-16-7)

<span id="page-55-3"></span>const uint8\* RequestDataPtr, uint16 RequestDataLength, uint8\* ResponseDataPtr, uint16 ResponseMaxDataLength

*Parameters (out)* ResponseDataPtr Data returned by the function.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_Cryp-](#page-20-3)

RequestDataPtr Information that comes along with the request RequestDataLength Length of data in the RequestData array

expected value.

match *Description* The function is used to finalize key update operations. It is typically used in conjunction with the

dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, this function will conclude the key update operation. All keys that have flagged to be updated during the

The validation shall be done for all keys that have been updated, even if Csm\_KeySet Valid() returns a failure for one of the keys. This is to finalize as much keys as possible even if one key fails. If at least one key fails, then the overall result is a fail information

56 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Return value* Std\_ReturnType E\_OK: Operation has been accepted and will be processed

ResponseMaxDataLength Max number of bytes available in ResponseDataPtr

currently busy with other jobs.

KeyM\_Start operation and returns the key operation into the idle mode. Further key prepare or update operations are not accepted until a new KeyM\_Start operation has been initialized. This function is only available if KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE. In addition, updated key material will be persisted and set into valid state (calling Csm\_KeySet

internally. Results will be provided through a callback E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

[toStack\\_00107,](#page-20-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_-](#page-16-6)

<span id="page-56-0"></span>**[SWS\_KeyM\_00104]**

<span id="page-56-1"></span>**[SWS\_KeyM\_00105]**

Info:

background task.

<span id="page-56-2"></span>**[SWS\_KeyM\_00106]**

are allowed anymore.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-19-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00120](#page-21-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00107](#page-20-3)

dIf KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStartFinalizeEnabled is set to TRUE this function will call KeyM\_KH\_Finalize() with the exact same parameter as provided with KeyM\_Finalize(). The finalize key handler has to be called BEFORE the validation of the key (the call to Csm\_KeySetValid()). If the key handler returns E\_OK, then this function will continue its operation as specified. If the key handler finalization function returns E\_NOT\_OK, then no validation shall be done.c

dThe callback function KeyM\_CryptoKeyFinalizeCallbackNotification() will be called if the operation has finished. The parameter 'ResultDataPtr' of this callback shall provide the buffer pointer 'ResponseDataPtr' provided with the call to KeyM\_Finalize(). The

Since key validation can take considerable amount of time this function is used in asynchronous mode only. Since the key handler is called in synchronous mode it is recommended to call it not from within KeyM\_Finalize() but delegate the call to the

The caller of KeyM\_Finalize() shall provide a buffer that is large enough to store the response. This buffer shall not be touched by the caller if KeyM\_Finalize() returns E\_

dAt the end of a key finalize operation, all flags for key validation have to be cleared and the session state shall be set to the init mode. Thus, no further key update operations

57 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

OK until the callback notification has indicated the end of the finalize operation.

result information provides the residual result of the validation of all keys.c

<span id="page-57-0"></span>**8.3.2.5 KeyM\_Verify**

*Service Name* KeyM\_Verify

*Service ID [hex]* 0x08

*Available via* KeyM.h

c

*Parameters (in)*

*Syntax* Std\_ReturnType KeyM\_Verify (

)

*Sync/Async* Depends on configuration

*Reentrancy* Non Reentrant

d

<span id="page-57-1"></span>**[SWS\_KeyM\_00054] Definition of API function KeyM\_Verify**

<span id="page-57-2"></span>const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (out)* ResponseData Data returned by the function.

Enabled is set to TRUE.

*Upstream requirements:* [SRS\\_CryptoStack\\_00114,](#page-20-7) [SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_Cryp-](#page-19-5)

[BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484,](#page-16-6) [SRS\\_BSW\\_00486](#page-16-7)

[toStack\\_00101,](#page-19-5) [SRS\\_CryptoStack\\_00119,](#page-21-1) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_-](#page-14-12)

KeyNamePtr Points to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in KeyNamePtr. The value 0

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

PENDING

are available.

expected value.

match

set. *Description* The key server requests to verify the provided keys. The key manager performs operation on

58 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

provided through callback

*Return value* Std\_ReturnType [KEYM\\_E\\_PENDING](#page-45-5): Operation runs in asynchronous mode, has

indicates that no KeyNamePtr is provided within this function.

number of bytes in ResponseData or left untouched if service runs in asynchronous mode and function returns KEYM\_E\_

been accepted and will be processed internally. Results will be

E\_OK: Operation was successfully performed. Result information

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): The key for this slot has not been

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-45-6): Key operation cannot be

performed because the key name is invalid.

the assigned job and returns the result to the key server who verifies if the results was provided with this key as expected. This function is only available if KeyMCryptoKeyVerifyFunction

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4): Validation cannot be performed yet. KeyM is currently busy with other jobs (for asynchronous mode). [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

<span id="page-58-2"></span>**[SWS\_KeyM\_00107]**

a key update session.c

<span id="page-58-0"></span>**[SWS\_KeyM\_00108]**

<span id="page-58-1"></span>**[SWS\_KeyM\_00109]**

result of the crypto job operation.c

Info:

Info:

tify which job shall be called.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00119](#page-21-1)

dIf KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE this function is available to perform a verification of a key. This function can always be called and is not bound to

dIf KeyMCryptoKeyVerifyAsyncMode is set to FALSE, the function will use KeyMCrypto Key/KeyMCryptoKeyCsmKeyVerifyJobRef to perform a crypto operation. If specified then the configuration KeyMCryptoCsmVerifyJobType shall be specified as well to iden-

Since only one input and output buffer is specified, only MAC generate and data decrypt/encrypt operations can be done autonomously in this function. Other operations such as AEAD encrypt/decrypt or MAC verify requires interpretation of structured Re-

dIf KeyMCryptoKeyVerifyAsyncMode is set to TRUE, the function will run in asynchronous mode. The direct function call will return KEYM\_E\_PENDING if the job was

In asynchronous mode, the KeyM\_CryptoKeyVerifyCallbackNotification will provide the

This is especially useful if at least one CSM verify job is configured for asynchronous

59 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

questData which needs to be interpreted in the key handler verification function.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101](#page-19-5)

accepted or any other return value if the job could not be accepted.

operation. Ideally, the verification is initiated in the background task.

*Upstream requirements:* [SRS\\_CryptoStack\\_00119,](#page-21-1) [SRS\\_CryptoStack\\_00022](#page-17-5)

<span id="page-59-0"></span>**8.3.3 Certificate handling**

d

<span id="page-59-1"></span>**8.3.3.1 KeyM\_ServiceCertificate**

*Service Name* KeyM\_ServiceCertificate

)

*Service ID [hex]* 0x09

*Available via* KeyM.h

c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_ServiceCertificate (

<span id="page-59-2"></span>**[SWS\_KeyM\_00056] Definition of API function KeyM\_ServiceCertificate**

<span id="page-59-3"></span>[KeyM\\_ServiceCertificateType](#page-95-2) Service,

const uint8\* CertNamePtr, uint32 CertNameLength, const uint8\* RequestData, uint32 RequestDataLength, uint8\* ResponseData, uint32\* ResponseDataLength

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_BSW\\_-](#page-14-12) [00357,](#page-14-12) [SRS\\_BSW\\_00484,](#page-16-6) [SRS\\_BSW\\_00486](#page-16-7)

> Service Provides the type of service the key manager has to perform. CertNamePtr Points to an array that defines the name of the certificate to be

CertNameLength Specifies the number of bytes in CertNamePtr. The value 0

the first parameter KeyM\_ServiceCertificateType. Certificate operation requests are operated through this function. This function is only available if the configuration parameter KeyMService

indicates that no CertNamePtr is provided within this function.

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

[KEYM\\_E\\_BUSY](#page-45-4) Certificate service cannot be executed, operation

updated

RequestData Information that comes along with the request

expected value.

match

is busy. *Description* The key server requests an operation from the key client. The type of operation is specified in

60 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

RequestDataLength Length of data in the RequestData array

*Parameters (inout)* ResponseDataLength Max number of bytes available in ResponseDataPtr.

*Return value* Std\_ReturnType E\_OK: Service data operation successfully accepted.

CertificateFunctionEnabled is set to TRUE.

*Parameters (out)* ResponseData Data returned by the function.

<span id="page-60-3"></span>**[SWS\_KeyM\_91016] Definition of API function KeyM\_ServiceCertificateByCertId**

CertId Holds the identifier of the certificate.

RequestData Information that comes along with the request

expected value.

the parameter KeyM\_ServiceCertificateType. Certificate operation requests are operated through this function. This function is only available if the configuration parameter KeyMService

This function is identical to the function KeyM\_ServiceCertificate(), but uses already the

In consequence there is no need to search the configured certificate by its name.

match.

is busy. *Description* The key server requests an operation from the key client. The type of operation is specified in

dIf KeyMServiceCertificateFunctionEnabled is set to TRUE, this service function is provided to update certificates or certificate information. The type of operation is specified

dA service certificate key handler can be configured to defer the service operation. If KeyMCryptoKeyHandlerServiceCertificateEnabled is set to TRUE, this function will directly call the service certificate key handler by passing the exact parameter to the

61 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

RequestDataLength Length of data in the RequestData array

*Parameters (inout)* ResponseDataLength Max number of bytes available in ResponseDataPtr.

*Return value* Std\_ReturnType E\_OK: Service data operation successfully accepted.

CertificateFunctionEnabled is set to TRUE.

certificate identifier as parameter.

*Parameters (out)* ResponseData Data returned by the function.

Service Provides the type of service the key manager has to perform.

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

[KEYM\\_E\\_BUSY](#page-45-4) Certificate service cannot be executed, operation

*Service Name* KeyM\_ServiceCertificateByCertId

)

*Service ID [hex]* 0x13

*Available via* KeyM.h

by the Service parameter.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

<span id="page-60-0"></span>**[SWS\_KeyM\_00110]**

<span id="page-60-1"></span>**[SWS\_KeyM\_00111]**

c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_ServiceCertificateByCertId (

const uint8\* RequestData, uint32 RequestDataLength, uint8\* ResponseData, uint32\* ResponseDataLength

<span id="page-60-2"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_ServiceCertificateType](#page-95-2) Service,

d

handler. It will also return the value returned by the handler and no further operation

dIf KeyMCryptoKeyHandlerServiceCertificateEnabled is set to FALSE, the service certificate function will check for the requested service and will perform the requested

*Upstream requirements:* [SRS\\_CryptoStack\\_00023,](#page-17-6) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_Cryp-](#page-17-7)

dDepending on the Service parameter the following services shall be offered according to [\[SWS\\_KeyM\\_00182\]](#page-61-1). The implementation of either or all of the services are

*Upstream requirements:* [SRS\\_CryptoStack\\_00023,](#page-17-6) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_Cryp-](#page-17-7)

KEYM\_SERVICE\_CERT\_REQUEST\_CSR Key server requests a certificate signing request. Service

KEYM\_SERVICE\_CERT\_UPDATE\_SIGNED\_CSR The key server has modified and signed the certificate. It is

KEYM\_SERVICE\_CERT\_SET\_INTERMEDIATE The key server requests to store an intermediate certificate.

5

62 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KEYM\_SERVICE\_CERT\_SET\_ROOT The key server requests to store a root certificate. The

KEYM\_SERVICE\_CERT\_UPDATE\_ROOT The key server requests to update an existing root

KEYM\_SERVICE\_CERT\_UPDATE\_INTERMEDIATE The key server requests to update an intermediate

certificate shall generate a certificate according to the format, will generate a key pair, either as RSA or ECC, and will store the values in the configured container. The generated certificate will be provided to the key server.

provided back and this function stores now the valid

service checks if the certificate slot is empty and if so will validate the root certificate according to the configured rule

certificate. The service checks if a root certificate exists and verifies the new root certificate against the already existing ones. If the validation was successful, the root certificate is

A root certificate shall already exist to allow to validate the intermediate certificate against the root certificate and other certificates that might exist in the chain. The certificate slot is checked to be empty. If the validation was successful, the

certificate. It is verified against the root certificate and other certificates that might exist in the chain. If the validation was

certificate in the configured storage.

and will store the root certificate

certificate is stored in the slot.

successful the certificate is updated.

re-newed in the slot.

operation by first searching for a configured certificate by its name.c

[toStack\\_00061](#page-17-7)

[toStack\\_00061](#page-17-7)

will be performed.c

<span id="page-61-2"></span>**[SWS\_KeyM\_00112]**

<span id="page-61-0"></span>**[SWS\_KeyM\_00113]**

<span id="page-61-1"></span>**[SWS\_KeyM\_00182]**

optional.c

d

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

service checks the signature of the list and stores it in the slot if the validation was successful. The revocation list shall then be checked during the verification of certificates if at

least one CRL is available.

certificate \_

certificate \_

4 KEYM\_SERVICE\_CERT\_UPDATE\_CRL The key server provides a certificate revocation list. The

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00125](#page-21-4)

*Service parameter Request Re-*

KEYM\_SERVICE\_CERT\_SET\_ROOT root certificate \_ KEYM\_SERVICE\_CERT\_UPDATE\_ROOT root certificate \_ KEYM\_SERVICE\_CERT\_SET\_INTERMEDIATE certificate \_

KEYM\_SERVICE\_CERT\_UPDATE\_CRL revocation list \_

In this table the input and output parameters of KeyM\_ServiceCertificate() API depending on

Note: The KeyM\_SetCertificate() function is used to store a given certificate to verify it against a certificate chain. Certificates from the chain can either be provided temporarily in dedicated certificate slots and stored with KeyM\_SetCertificate() or are permanently stored with the KeyM\_ServiceCertificate{ByCertId}(). This can be done, for example, through proprietary operations during the manufacturing process. At least

dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE, then a key update session shall be started before a service certificate operation can be performed.c

dThe service operation runs asynchronously and will call KeyM\_ServiceCertificateCall-

63 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

it is necessary for a proper operation, that the root certificate is available.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101](#page-19-5)

backNotification() with results when the operation has finished.c

KEYM\_SERVICE\_CERT\_REQUEST\_CSR \_ certificate

c

d

CSR

c

INTERMEDIATE

<span id="page-62-2"></span>**[SWS\_KeyM\_00181]**

KEYM\_SERVICE\_CERT\_UPDATE\_SIGNED\_

the Service parameter are specified.

KEYM\_SERVICE\_CERT\_UPDATE\_

<span id="page-62-1"></span>**[SWS\_KeyM\_00114]**

<span id="page-62-0"></span>**[SWS\_KeyM\_00149]**

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

AUTOSAR CP R24-11

*sponse*

<span id="page-63-0"></span>**8.3.3.2 KeyM\_SetCertificate**

*Service Name* KeyM\_SetCertificate

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* KeyM.h

<span id="page-63-2"></span>**[SWS\_KeyM\_00115]**

parsing the certificate.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType KeyM\_SetCertificate (

d

c

<span id="page-63-1"></span>**[SWS\_KeyM\_00057] Definition of API function KeyM\_SetCertificate**

<span id="page-63-3"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId,

*Parameters (in)* CertId Holds the identifier of the certificate

*Return value* Std\_ReturnType E\_OK: Certificate accepted.

the certificate.

proper operation, that the root certificate is available.

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

operated in the background or main function.

[SRS\\_BSW\\_00484,](#page-16-6) [SRS\\_BSW\\_00485](#page-16-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12)

[const KeyM\\_CertDataType\\*](#page-99-5) CertificateDataPtr

CertificateDataPtr Pointer to a structure that provides the certificate data.

expected value.

match *Description* This function provides the certificate data to the key management module to temporarily store

The KeyM\_SetCertificate() function is used to store a given certificate to verify it against a certificate chain. Certificates from the chain can either be provided temporarily in dedicated certificate slots and stored with KeyM\_SetCertificate() or are permanently stored with the KeyM\_ServiceCertificate(). This can be done, for example, through proprietary operations during the manufacturing process. At least it is necessary for a

dIf all parameters are accepted the function shall store the provided certificate data in an internal memory that is assigned to the certificate slot referenced by the given Cert Id, typically in RAM. Once the certificate is provided the certificate submodule will start

The parsing of a certificate can either be done directly within this function or can be

64 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

E\_NOT\_OK: Certificate could not be set.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

Note: Setting the certificate and parsing it successfully does not necessarily imply that the certificate is validated in its chain of trust. The parsing is merely a pre-requisite to

dThe function returns E\_OK if the certificate was basically accepted. Any other return value indicates that the certificate was not accepted. No parsing and validation operation can be performed on this certificate until a new certificate is provided and

Info: The status of the certificate if it is parsed or validated successfully can be checked

dIf the storage class of the certificate referenced by the container KeyMCertificate//Key MCertificateStorage is set to KEYM\_STORAGE\_IN\_CSM or KEYM\_STORAGE\_IN\_ NVM a development error KEYM\_E\_CONFIG\_FAILURE shall be generated. If devel-

dThe status of a certificate can be reset by calling KeyM\_SetCertificate() with the corresponding certificate ID but with length information 0. The function will return E\_OK and will reset the status of the certificate to KEYM\_CERTIFICATE\_NOT\_AVAILABLE

65 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

perform a certificate validation which is requested with another function.

*Upstream requirements:* [SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00096](#page-19-1)

opment mode is disabled the value E\_NOT\_OK shall be returned.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00115](#page-20-0)

<span id="page-64-0"></span>**[SWS\_KeyM\_00116]**

with KeyM\_CertGetStatus().

<span id="page-64-2"></span>**[SWS\_KeyM\_00166]**

<span id="page-64-1"></span>**[SWS\_KeyM\_00141]**

(see KeyM\_CertGetStatus()).c

accepted.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

located by the pointer in the structure shall be provided by the caller of this function. The length information indicates the maximum length of the buffer when the function is called. If E\_OK is returned, the length information indicates the actual length of

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_READ\\_FAIL](#page-45-8): Certificate cannot be

the certificate data in the buffer.

certificate too small.

certificate slot is empty.

provided, access denied.

<span id="page-65-0"></span>**8.3.3.3 KeyM\_GetCertificate**

*Service Name* KeyM\_GetCertificate

*Service ID [hex]* 0x0b

*Parameters (out)* None

*Available via* KeyM.h

<span id="page-65-2"></span>**[SWS\_KeyM\_00117]**

cannot be provided.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType KeyM\_GetCertificate (

d

c

<span id="page-65-1"></span>**[SWS\_KeyM\_00058] Definition of API function KeyM\_GetCertificate**

<span id="page-65-3"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertDataType\\*](#page-99-5) CertificateDataPtr

*Return value* Std\_ReturnType E\_OK Certificate data available and provided.

*Description* This function provides the DER encoded certificate data

*Upstream requirements:* [SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_CryptoStack\\_00096](#page-19-1)

dThis function shall provide DER encoded certificate data referenced by certificate ID. It retrieves the information from the corresponding slot, checks if the data structure references a data buffer that is large enough to store the requested certificate, copies the data into the elements of CertificateDataPtr and adjusts the size. The function returns E\_OK on success, or any other appropriate return value if the certificate data

66 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Parameters (inout)* CertificateDataPtr Provides a pointer to a certificate data structure. The buffer

*Parameters (in)* CertId Holds the identifier of the certificate

*Upstream requirements:* [SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_-](#page-13-4) [00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484](#page-16-6)

<span id="page-66-0"></span>**8.3.3.4 KeyM\_VerifyCertificates**

*Service Name* KeyM\_VerifyCertificates

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None

*Available via* KeyM.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00111](#page-20-5)

<span id="page-66-3"></span>**[SWS\_KeyM\_00118]**

<span id="page-66-2"></span>**[SWS\_KeyM\_00119]**

OF\_TRUST.c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

d

c

[00484](#page-16-6)

*Syntax* Std\_ReturnType KeyM\_VerifyCertificates (

<span id="page-66-1"></span>**[SWS\_KeyM\_00059] Definition of API function KeyM\_VerifyCertificates**

[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertificateIdType](#page-94-4) CertUpperId

*Parameters (in)* CertId Holds the identifier of the lower certificate in the chain

*Return value* Std\_ReturnType E\_OK: Certificate verification request accepted. Operation will be

callback.

empty.

*Description* This function verifies two certificates that are stored and parsed internally against each other.

dThe function shall validate two certificates referenced by certificate IDs. Both certificate data shall be present, the certificate referenced by CertUpperId shall have been validated before, otherwise the function will return KEYM\_E\_CERT\_INVALID\_CHAIN\_

dThe function returns E\_OK if the validation request was accepted. Any other return value indicates an error and the validation will not be started. It does not perform

67 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00096](#page-19-1)

Only these two certificates are validated against each other.

CertUpperId Holds the identifier of the upper certificate in the chain

currently busy with other jobs.

The certificate referenced with CertId was signed by the certificate referenced with certUpperId.

certificate is not valid.

performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4):Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): One of the certificate slots are

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-45-9): An upper

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_Cryp-](#page-20-5)

[toStack\\_00111,](#page-20-5) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_-](#page-16-6)

the validation operation directly, but in the background. A callback will be called after

dAfter the certificate submodule has successfully validated the certificate, the corresponding public key shall be stored in the assigned key element of the CSM. This

dIf a certificate shall be verified but has not yet been parsed, the parsing operation shall be done as soon as possible and the verification process shall be started afterwards.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_Cryp-](#page-17-2)

*Return value* Std\_ReturnType E\_OK: Certificate verification request accepted. Operation will be

callback.

empty.

5

68 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

currently busy with other jobs.

certificate is not valid.

[toStack\\_00031,](#page-17-2) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_-](#page-14-12)

performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): One of the certificate slots are

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-45-9): An upper

allows the application to operate jobs where this key is assigned to.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_CryptoStack\\_00031](#page-17-2)

<span id="page-67-1"></span>**[SWS\_KeyM\_00060] Definition of API function KeyM\_VerifyCertificate**

[BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484](#page-16-6)

<span id="page-67-4"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId

*Parameters (in)* CertId Holds the identifier of the certificate

*Syntax* Std\_ReturnType KeyM\_VerifyCertificate (

validation to provide the result.c

<span id="page-67-0"></span>**8.3.3.5 KeyM\_VerifyCertificate**

*Service Name* KeyM\_VerifyCertificate

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

<span id="page-67-3"></span>**[SWS\_KeyM\_00123]**

<span id="page-67-2"></span>**[SWS\_KeyM\_00139]**

d

4 *Description* This function verifies a certificate that was previously provided with KeyM\_SetCertificate()

The intention of KeyM\_VerifyCertificate() is to autonomously identify the certificates referenced by CertID and the associated certificates in the chain. The certificate that shall be validated is expected to be set prior to this function call with KeyM\_SetCertificate(). If a certificate in the chain is not yet verified, it will be parsed and verified automatically until the complete chain of trust has been parsed and verified up to the root certificate. The verification shall be done from the top of the certificate hierarchy to the bottom. Thus, the function shall first identify the chain of trust and check if the root certificate has been validated. If this is valid, the next intermediate certificate shall be checked until the certificate referenced by CertID is to be verified. The order of the

dThe verification of the certificate(s) shall be done asynchronously. All certificates that are involved in the chain of trust shall be verified, from top to bottom. The callback function KeyM\_CertificateVerifyCallbackNotification() shall be called if the verification

dThe function returns E\_OK if the operation has been accepted and can be performed. Any other return value will indicate the appropriate error and the verification will not be

dElements of the certificate associated and defined in KeyMCertificateElement and subcontainers shall be used to verify elements of the certificate according to the con-

69 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Available via* KeyM.h

<span id="page-68-2"></span>**[SWS\_KeyM\_00120]**

<span id="page-68-1"></span>**[SWS\_KeyM\_00121]**

<span id="page-68-0"></span>**[SWS\_KeyM\_00135]**

started.c

validation is important to meet security requirements.

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101](#page-19-5)

has been finished and provide the result of the operation in the callback.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00031,](#page-17-2) [SRS\\_CryptoStack\\_00111](#page-20-5)

figuration. This shall be done for every certificate that has to be verified.c

c

against already stored and provided certificates stored with other certificate IDs.

<span id="page-69-0"></span>**8.3.3.6 KeyM\_VerifyCertificateChain**

*Service Name* KeyM\_VerifyCertificateChain

)

certificates.

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Available via* KeyM.h

c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_VerifyCertificateChain (

[KeyM\\_CertificateIdType](#page-94-4) CertId,

uint8 NumberOfCertificates

d

<span id="page-69-1"></span>**[SWS\_KeyM\_00061] Definition of API function KeyM\_VerifyCertificateChain**

[const KeyM\\_CertDataType\[\]](#page-99-5) certChainData,

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101,](#page-19-5) [SRS\\_BSW\\_-](#page-13-4)

[00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484,](#page-16-6) [SRS\\_BSW\\_00485](#page-16-4)

CertId Holds the identifier of the last certificate in the chain.

order in the PKI.

array.

*Return value* Std\_ReturnType E\_OK: Certificate verification request accepted. Operation will be

callback.

empty.

*Description* This function performs a certificate verification against a list of certificates. It is a pre-requisite

The function KeyM\_VerifyCertificateChain() is called when a certificate shall be validated, but there are one or more other certificates that is required for the chain of trust. For example, a PKI consists of four certificates, including the root certificate and the certificate used for authentication. Two other certificates are not permanently available in the configuration and they are just needed to proof the authentication of the one in place. Thus, only the to-be-verified certificate need to be set with KeyM\_Set Certificate() while the other two certificates of the chain can be provided in a temporary buffer. They are needed to complete the chain of trust. The verification will start by identifying the permanently provided certificate, namely the root certificate in-place. This certificate is checked followed by any other permanently stored certificates until the missing one in the chain. These certificates are referenced by certChainData. The

70 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

certChainData This is a pointer to an array of certificates sorted according to the

performed in the background and response is given through a

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID invalid. [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): One of the certificate slots are

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-45-9): An upper

NumberOfCertificates Defines the number of certificates stored in the CertChainData

currently busy with other jobs.

that the certificate that shall be checked has already been written with KeyM\_SetCertificate() and that the root certificate is either in the list or is already assigned to one of the other

certificate is not valid.

first one from the list will be parsed and verified against the last one that has been permanently stored in the certificate submodule. This would be the root certificate in our example. If the first certificate in certChainData can be verified against the root certificate, the next one in certChainData will be verified against the previously verified until all certificates in certChainData have been verified. The last one in the list will then be used to verify the certificate referenced with CertId. Only the final result of this verification is important and need to be stored. The intermediate results for the

dThe verification of the certificate(s) shall be done asynchronously. All certificates that are involved in the chain of trust shall be verified, from top to bottom. The callback function KeyM\_CertificateVerifyCallbackNotification() shall be called if the verification

dThe function returns E\_OK if the operation has been accepted and can be performed. Any other return value will indicate the appropriate error and the verification will not be

dAfter the certificate submodule has successfully validated the certificate, the corresponding public key shall be stored in the assigned key element of the CSM. This

This has to be done each time a verification of a certificate was successfully performed,

71 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

allows the application to operate jobs where this key is assigned to.

verification of certChainData is not important and can be dropped.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101](#page-19-5)

has been finished and provide the result of the operation in the callback.c

<span id="page-70-1"></span>**[SWS\_KeyM\_00124]**

<span id="page-70-0"></span>**[SWS\_KeyM\_00125]**

<span id="page-70-2"></span>**[SWS\_KeyM\_00126]**

started.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

regardless of the function call that has been used.c

<span id="page-71-0"></span>**8.3.3.7 KeyM\_CertElementGet**

*Service Name* KeyM\_CertElementGet

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

OID.

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

*Available via* KeyM.h

<span id="page-71-2"></span>**[SWS\_KeyM\_00127]**

c

d

<span id="page-71-1"></span>**[SWS\_KeyM\_00063] Definition of API function KeyM\_CertElementGet**

<span id="page-71-3"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertElementIdType](#page-94-5) CertElementId,

uint8\* CertElementData, uint32\* CertElementDataLength

*Parameters (in)* CertId Holds the identifier of the certificate.

[SRS\\_BSW\\_00484](#page-16-6)

*Syntax* Std\_ReturnType KeyM\_CertElementGet (

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12)

*Parameters (inout)* CertElementDataLength In: Pointer to a value that contains the maximum data length of

*Parameters (out)* CertElementData Pointer to a data buffer allocated by the caller of this function. If

*Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer.

buffer.

*Description* Provides the content of a specific certificate element. The certificate configuration defines how

dThe function shall retrieve certificate elements from the certificate as defined in the configuration by searching the object ID in the configured section of the certificate and provide the data from the parsed and validated certificate by copying the content into

72 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

the provided data buffer when the indicated buffer size is large enough.c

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

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID or certificate

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-45-6): The certificate is not valid or has

<span id="page-72-0"></span>**8.3.3.8 KeyM\_CertElementGetByIndex**

*Service Name* KeyM\_CertificateElementGetByIndex

)

*Parameters (inout)* CertElementDataLength Ptr

*Service ID [hex]* 0x1b

*Available via* KeyM.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Index**

d

<span id="page-72-1"></span>**[SWS\_KeyM\_91014] Definition of API function KeyM\_CertificateElementGetBy**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12)

CertId Identifier of the certificate where the element shall be read from. CertElementId Specifies the ElementId where the data shall be read from.

In: Pointer to a value that contains the maximum data length of

Out: The data length will be overwritten with the actual length of

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Invalid certificate ID, element

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-45-6): Certificate is not valid or not

the function returns E\_OK element data are copied into this

data placed to the buffer if the function returns E\_OK.

E\_NOT\_OK: Unable to read the element data.

Index Specifies the index to the element that shall be read (0..N).

the CertElementData buffer.

ID invalid or index out of range.

certificate element too small.

can have more than one parameter. The index specifies which element shall be read. The function works similar to the KeyM\_CertElementGetFirst/KeyM\_CertElementGetNext, but instead of the iteration, the individual elements can be accessed by index (like the operation in

certificate is empty.

verified successfully

*Parameters (out)* CertElementDataPtr Pointer to a data buffer allocated by the caller of this function. If

*Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer.

buffer.

*Description* This function provides the element data of a certificate. The function is used if an element type

73 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-72-2"></span>[SRS\\_BSW\\_00484](#page-16-6)

uint16 Index,

the service interface)

*Syntax* Std\_ReturnType KeyM\_CertificateElementGetByIndex ( [KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertElementIdType](#page-94-5) CertElementId,

> uint8\* CertElementDataPtr, uint32\* CertElementDataLengthPtr

<span id="page-73-0"></span>**8.3.3.9 KeyM\_CertElementGetCount**

*Service Name* KeyM\_CertificateElementGetCount

)

*Service ID [hex]* 0x1c

*Parameters (inout)* None

*Available via* KeyM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Count**

d

c

<span id="page-73-1"></span>**[SWS\_KeyM\_91015] Definition of API function KeyM\_CertificateElementGet**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12)

CertElementId Specifies the certificate element.

*Parameters (out)* CountPtr Pointer to the buffer where the number of available data elements

*Description* This function provides the total number of data elements that are available for the specified

74 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

for this certificate element shall be copied to.

E\_NOT\_OK: Unable to provide the count value.

element ID invalid resp. out of range.

certificate element. Typically, only one data element is available. But in some cases, several data elements can be assigned to one certificate element in a row. This function retrieves the total number of elements. The individual data elements can then accessed with KeyM\_ CertificateElementGetByIndex(). It is similar to the functions KeyM\_CertElementGetFirst/Key M\_CertElementGetNext to retrieve a group of data elements of one certificate element.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID or certificate

[SRS\\_BSW\\_00484](#page-16-6)

*Syntax* Std\_ReturnType KeyM\_CertificateElementGetCount (

uint16\* CountPtr

*Parameters (in)* CertId Identifier of the certificate.

*Return value* Std\_ReturnType E\_OK: Count value has been provided.

<span id="page-73-2"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertElementIdType](#page-94-5) CertElementId,

<span id="page-74-0"></span>**8.3.3.10 KeyM\_CertElementGetFirst**

*Service Name* KeyM\_CertElementGetFirst

)

*Reentrancy* Reentrant Reentrant for one iterator.

*Service ID [hex]* 0x10

*Available via* KeyM.h

<span id="page-74-2"></span>**[SWS\_KeyM\_00128]**

c

*Parameters (inout)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType KeyM\_CertElementGetFirst (

d

<span id="page-74-1"></span>**[SWS\_KeyM\_00064] Definition of API function KeyM\_CertElementGetFirst**

[SRS\\_BSW\\_00357,](#page-14-12) [SRS\\_BSW\\_00484](#page-16-6)

[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertElementIdType](#page-94-5) CertElementId,

uint8\* CertElementData, uint32\* CertElementDataLength

*Parameters (in)* CertId Holds the identifier of the certificate.

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00312,](#page-13-5)

[KeyM\\_CertElementIteratorType\\*](#page-43-4) CertElementIterator,

Next().

*Parameters (out)* CertElementData Pointer to a data buffer allocated by the caller of this function. If

buffer. *Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer. The cert

*Description* This function is used to initialize the interative extraction of a certificate data element. It always

dThe function shall retrieve certificate elements from the certificate as defined in the configuration by searching the object ID in the configured section of the certificate. If

75 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

CertElementGetNext().

*Upstream requirements:* [SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00112](#page-20-6)

CertElementId Specifies the CertElementId where the data shall be read from. CertElementIterator Pointer to a structure that is allocated and maintained by the

CertElementDataLength In: Pointer to a value that contains the maximum data length of

the function returns E\_OK.

be used for further calls.

certificate element too small.

retrieves the top element from the configured certificate element and initializes the structure KeyM\_CertElementIterator so that consecutive data from this element can be read with KeyM\_

element ID invalid.

certificate is empty.

verified successfully

caller. It shall not be destroyed or altered by the application until all elements have been retrieved through KeyM\_CertElementGet

available, the function returns E\_OK and copies the data into this

E\_NOT\_OK: Element data not found. CertElementIterator cannot

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID or certificate

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-45-6): Certificate is not valid or not

the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if

ElementIterator has been initialized accordingly.

no error is detected, the identified data from the parsed and validated shall be provided from the certificate by copying the content into the provided data buffer when the indicated buffer size is large enough and the function shall return E\_OK. Otherwise, any

dThe function returns E\_OK, the iterator structure shall be initialized in a way, that further listed elements associated to the referenced certificate element can be retrieved

Some certificate elements can contain more than one element associated to an object ID. The function pair of KeyM\_CertElementGetFirst()/ KeyM\_CertElementGetNext() shall be used to retrieve a list of elements one after another. The iterator, which is implementation specific, shall be used to forward iterate through the list of elements.

<span id="page-75-1"></span>**[SWS\_KeyM\_00065] Definition of API function KeyM\_CertElementGetNext**

[SRS\\_BSW\\_00357](#page-14-12)

*Syntax* Std\_ReturnType KeyM\_CertElementGetNext (

uint8\* CertElementData, uint32\* CertElementDataLength

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00312,](#page-13-5)

[KeyM\\_CertElementIteratorType\\*](#page-43-4) CertElementIterator,

CertElementIterator Pointer to a structure that is allocated by the caller and used by

CertElementDataLength In: Pointer to a value that contains the maximum data length of

the function returns E\_OK.

*Parameters (out)* CertElementData Pointer to a data buffer allocated by the caller of this function. If

buffer. 5

76 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

until all elements have been read from the list.

the function. It shall not be destroyed or altered by the application

available, the function returns E\_OK and copies the data into this

the CertElementData buffer. Out: The data length will be overwritten with the actual length of data placed to the buffer if

other appropriate error code shall be provided.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

<span id="page-75-0"></span>**8.3.3.11 KeyM\_CertElementGetNext**

*Service Name* KeyM\_CertElementGetNext

)

*Reentrancy* Reentrant Reentrant for one iterator.

*Service ID [hex]* 0x11

*Parameters (in)* None

*Parameters (inout)*

*Sync/Async* Synchronous

<span id="page-75-2"></span>**[SWS\_KeyM\_00129]**

one after another.c

Rationale:

d

4 *Return value* Std\_ReturnType E\_OK: Element found and data provided in the buffer. The Cert

*Description* This function provides further data from a certificate element, e.g. if a set of data are located in

dThis function can only be called for certificate elements where KeyMCertificateElementHasIteration is set to TRUE. Otherwise, the function shall return KEYM\_E\_KEY\_

dThe function KeyM\_CertGetElementFirst() shall be called once with return value E\_

dIf KeyM\_CertGetElementNext() returns any other value than E\_OK, no further function call to KeyM\_CertElementGetNext() is allowed with the iterator structure until a

dThe function KeyM\_CertGetElementNext() returns E\_OK and provides further data from the list referenced by certificate and certificate element ID used by the call to Key

77 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

new a successful call to KeyM\_CertElementGetFirst() was performed.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00096,](#page-19-1) [SRS\\_CryptoStack\\_00112](#page-20-6)

*Available via* KeyM.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

OK before the KeyM\_CertGetElementNext() can be called.c

<span id="page-76-3"></span>**[SWS\_KeyM\_00148]**

CERT\_INVALID.c

<span id="page-76-1"></span>**[SWS\_KeyM\_00130]**

<span id="page-76-2"></span>**[SWS\_KeyM\_00131]**

<span id="page-76-0"></span>**[SWS\_KeyM\_00132]**

M\_CertGetElementFirst().c

c

the function KeyM\_CertElementGetFirst() has been called once before.

be used for further calls.

certificate element too small.

one certificate element that shall be read one after another. This function can only be called if

element ID invalid.

certificate is empty.

verified successfully

ElementIterator has been initialized accordingly.

E\_NOT\_OK: Element data not found. CertElementIterator cannot

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Certificate ID or certificate

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Provided buffer for the

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): No certificate data available, the

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-45-6): Certificate is not valid or not

<span id="page-77-0"></span>**8.3.3.12 KeyM\_CertGetStatus**

*Service Name* KeyM\_CertGetStatus

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Available via* KeyM.h

<span id="page-77-4"></span>**[SWS\_KeyM\_00133]**

status on demand.c

<span id="page-77-3"></span>**[SWS\_KeyM\_00134]**

<span id="page-77-2"></span>**[SWS\_KeyM\_00136]**

available and verified completely.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

d

c

<span id="page-77-1"></span>**[SWS\_KeyM\_00066] Definition of API function KeyM\_CertGetStatus**

<span id="page-77-5"></span>[KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertificateStatusType\\*](#page-96-4) Status

*Parameters (in)* CertId Holds the identifier of the certificate

*Parameters (out)* Status Provides the status of the certificate. *Return value* Std\_ReturnType E\_OK Status successfully provided

*Upstream requirements:* [SRS\\_CryptoStack\\_00031,](#page-17-2) [SRS\\_CryptoStack\\_00115](#page-20-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00023](#page-17-6)

or any other failure occurred during the verification.c

[SRS\\_BSW\\_00484](#page-16-6)

*Syntax* Std\_ReturnType KeyM\_CertGetStatus (

*Description* This function provides the status of a certificate.

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357,](#page-14-12)

dThe certificate submodule shall maintain the status of a certificate and provide the

dA certificate has the status KEYM\_CERTIFICATE\_VALID if it was parsed and verified completely against other certificates of the PKI. All certificates of the chain of trust are

dA certificate is in the status KEYM\_CERTIFICATE\_INVALID if the contents could not be parsed due to an internal error, e.g. a format error, signature failure period failure

78 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

E\_NOT\_OK Status provision currently not possible. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Invalid certificate ID.

<span id="page-78-3"></span>**[SWS\_KeyM\_00137]**

<span id="page-78-4"></span>**[SWS\_KeyM\_00138]**

<span id="page-78-5"></span>**[SWS\_KeyM\_00140]**

)

)

)

to KeyM\_VerifyCertificate().c

ongoing in the background.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

<span id="page-78-0"></span>**8.4 Callback notifications**

<span id="page-78-1"></span>**8.5 Call-out definitions**

<span id="page-78-2"></span>**8.6 Scheduled functions**

The KeyM module provides no callouts.

called with the certificate ID but with certificate length of 0.c

This is a list of functions provided for other modules.

dA certificate has the status KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED if the certificate has been provided e.g. with the function KeyM\_SetCertificate() and has been parsed successfully, but the verification has not yet been initiated, e.g. by a call

dA certificate has the status KEYM\_CERTIFICATE\_NOT\_PARSED if the certificate was already provided, e.g. with KeyM\_SetCertificate() but the parsing process is still

dA certificate is in the status KEYM\_CERTIFICATE\_NOT\_AVAILABLE if the certificate has not yet been provided by a function call KeyM\_SetCertificate() or the function was

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

79 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-79-0"></span>**8.6.1 KeyM\_MainFunction**

*Service Name* KeyM\_MainFunction

*Service ID [hex]* 0x19

*Service ID [hex]* 0x1a

*Available via* SchM\_KeyM.h

<span id="page-79-2"></span>**8.7 Expected interfaces**

*Available via* SchM\_KeyM.h

*Syntax* void KeyM\_MainFunction ( void )

<span id="page-79-1"></span>**8.6.2 KeyM\_MainBackgroudFunction**

*Service Name* KeyM\_MainBackgroundFunction

*Syntax* void KeyM\_MainBackgroundFunction ( void )

In this chapter all interfaces required from other modules are listed.

d

c

**Function**

d

c

<span id="page-79-3"></span>**[SWS\_KeyM\_00074] Definition of scheduled function KeyM\_MainFunction**

[SRS\\_BSW\\_00478](#page-16-9)

*Description* Function is called periodically according the specified time interval.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00172,](#page-13-6) [SRS\\_BSW\\_00310,](#page-13-4)

<span id="page-79-4"></span>**[SWS\_KeyM\_00075] Definition of scheduled function KeyM\_MainBackground**

*Description* Function is called from a pre-emptive operating system when no other task operation is needed.

80 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Can be used for calling time consuming synchronous functions such as KeyM\_KH\_Update().

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00172,](#page-13-6) [SRS\\_BSW\\_00310](#page-13-4)

element of the key identified by the keyId and stores the key element in the memory location pointed by

given key identified by the keyId. The given key contains the key elements for the password and salt. The derived key is stored in the key element with the id 1 of the key identified by targetCryptoKeyId.

generated with the given data.

security events to the IdsM. **Tags:** atp.Status=obsolete

the key pointer.

valid.

identified by keyId.

<span id="page-80-0"></span>**8.7.1 Mandatory interfaces**

<span id="page-80-1"></span>**8.7.2 Optional interfaces**

of the module.

*Upstream requirements:* [SRS\\_CryptoStack\\_00118](#page-21-0)

*API Function Header File Description*

*API Function Header File Description*

ality of the module.

**M**

d

c

d

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-80-3"></span>**[SWS\_KeyM\_00076] Definition of mandatory interfaces required by module Key**

Csm\_KeyElementGet Csm.h Retrieves the key element bytes from a specific key

Csm\_KeyElementSet Csm.h Sets the given key element bytes to the key

Csm\_KeySetValid Csm.h Sets the key state of the key identified by keyId to

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-80-2"></span>**[SWS\_KeyM\_00078] Definition of optional interfaces requested by module KeyM** *Upstream requirements:* [SRS\\_CryptoStack\\_00118,](#page-21-0) [SRS\\_CryptoStack\\_00087,](#page-18-2) [SRS\\_Cryp](#page-21-5)[toStack\\_00122,](#page-21-5) [SRS\\_BSW\\_00369,](#page-14-1) [SRS\\_BSW\\_00386](#page-14-3)

Csm\_KeyDerive Csm.h Derives a new key by using the key elements in the

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

5

81 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Det\_ReportError Det.h Service to report development errors. IdsM\_SetSecurityEvent (obsolete) IdsM.h This API is the application interface to report

security events with context data to the IdsM.

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

4

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

The functional behaviour of key handler functions is described in the respective section

StartType Defines in which mode the key operation shall be executed. RequestData Information that comes along with the request, e.g. signature

RequestDataLength Length of data in the RequestData array 5

82 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-81-2"></span>**[SWS\_KeyM\_00067] Definition of configurable interface KeyM\_KH\_Start** *Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357](#page-14-12)

> [KeyM\\_StartType](#page-93-4) StartType, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

IdsM.h This API is the application interface to report

function call).

**Tags:** atp.Status=obsolete

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

<span id="page-81-0"></span>**8.7.3 Configurable interfaces**

are not fixed because they are configurable.

of the calling Key Management function.

<span id="page-81-1"></span>**8.7.3.1 KeyM\_KH\_Start**

*Service Name* KeyM\_KH\_Start

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

*Syntax* Std\_ReturnType KeyM\_KH\_Start (

)

Data (obsolete)

c

Hint:

d

number of bytes in ResponseData if function returns E\_OK.

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

4 *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

operations are now allowed.

Enabled is set to TRUE, this function will be called immediately when KeyM\_Start gets called. The function shall return E\_OK to switch the Key Manager into the active state for any key

expected value.

match *Description* If KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStartFinalize

E\_NOT\_OK: Start operation not accepted.

*Return value* Std\_ReturnType E\_OK: Start operation successfully performed. Key update

<span id="page-82-1"></span>**[SWS\_KeyM\_00068] Definition of configurable interface KeyM\_KH\_Prepare**

[00310,](#page-13-4) [SRS\\_BSW\\_00357](#page-14-12)

const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseDataPtr, uint16\* ResponseDataLength

*Parameters (in)* RequestData Information that comes along with the request

*Return value* Std\_ReturnType E\_OK: Service has been accepted and will be processed

*Parameters (out)* ResponseDataPtr Data returned by the function.

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_-](#page-13-4)

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

expected value.

match *Description* If the configuration parameters KeyMCryptoKeyPrepareFunctionEnabled and KeyMCryptoKey

5

83 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

number of bytes in ResponseData.

HandlerPrepareEnabled are both set to TRUE, then this function will be called immediately when KeyM\_Prepare gets called. The function takes over the task to prepare a key

management operation. The response data will be passed on as is to the caller of Key\_Prepare.

internally. Results will be provided through a callback E\_NOT\_OK: Service not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

*Parameters (out)* ResponseData Data returned by the function.

operation.

*Available via* KeyM\_Externals.h

<span id="page-82-0"></span>**8.7.3.2 KeyM\_KH\_Prepare**

*Service Name* KeyM\_KH\_Prepare

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType KeyM\_KH\_Prepare (

)

c

d

4

<span id="page-83-1"></span>**[SWS\_KeyM\_00069] Definition of configurable interface KeyM\_KH\_Update** *Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357](#page-14-12)

[KeyM\\_KH\\_UpdateOperationType\\*](#page-43-5) UpdateOperation

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array

a key. 5

84 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyNamePtr Points to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in KeyNamePtr. The value 0

ResultDataLengthPtr In: Max number of bytes available in ResultDataPtr Out: Actual

KeymId Provides a reference to the crypto key as an index to the crypto

UpdateOperation Provides information to the caller what operation has been

updateOperation indicates a key operation.

performed and how to interpret the ResultData.

E\_BUSY: Service could not be accepted because another

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): A parameter does not have

[KEYM\\_E\\_KEY\\_CERT\\_WRITE\\_FAIL](#page-45-10): Key could not be written. [KEYM\\_E\\_KEY\\_CERT\\_UPDATE\\_FAIL](#page-45-11): General failure on updating

E\_NOT\_OK: General error, no data provided.

operation is already ongoing. Try next time.

expected value. Service discarded.

indicates that no KeyNamePtr is provided within this function.

key table. In: Providing the key ID if a name was provided and a key was found. Returns 0xFFFFFFFFul if no key was found. Out: Key ID of the key where the operation shall be performed to if

number of bytes in ResultData or 0 if no data available. Unspecified or untouched if return value indicates a failure.

*Available via* KeyM\_Externals.h

<span id="page-83-0"></span>**8.7.3.3 KeyM\_KH\_Update**

*Service Name* KeyM\_KH\_Update

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

*Parameters (inout)*

*Syntax* Std\_ReturnType KeyM\_KH\_Update (

)

const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResultDataPtr, uint16\* ResultDataLengthPtr, [KeyM\\_CryptoKeyIdType\\*](#page-44-5) KeymId,

*Parameters (out)* ResultDataPtr Data returned by the function.

*Return value* Std\_ReturnType E\_OK: Data returned by this function.

c

d

4 *Description* If the configuration item KeyMCryptoKeyHandlerUpdateEnabled is set to TRUE, the KeyM\_

dIf a key handler is used for key update operation (KeyMCryptoKeyHandlerUpdateEnabled is set to TRUE), the Key Manager shall provide a pointer to an internal buffer to the key handler when calling KeyM\_KH\_Update(). This buffer can be used by the key handler to store the key data results during the operation. As a consequence, the KeyM\_Update() function shall not touch this buffer after calling KeyM\_KH\_Update() until the key handler returns. The length of the buffer shall be at least as large as the largest value of all KeyMCryptoKey/KeyMCryptoKeyMaxLength defined in the Key

dIf the key handler returns E\_OK and provides the operation type KEYM\_KH\_UP-DATE\_KEY\_UPDATE\_REPEAT and ResultDataLengthPtr indicates a value greater than 0 then the key manager shall perform the key update operation according to the configuration (store or derive the key in CSM) and use the data stored in ResultData

Info: The repeated call to the key handler update operation allows the key handler to

dIf the key handler returns and provides the operation type KEYM\_KH\_UPDATE\_ FINISH, the key update operation shall finish and use the return value from the key handler.The data buffer from KeyM\_KH\_Update::ResultDataPtr shall be copied to the buffer provided with KeyM\_Update::ResultDataPtr and the KeyM\_CryptoKeyUpdate CallbackNotification() function shall be called by the job of the KeyM\_Update() func-

This allows the key handler update operation to provide results back to the key server.

85 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

If the update operation was successful, the key handler shall be called again.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00107,](#page-20-3) [SRS\\_CryptoStack\\_00109](#page-20-8)

*Available via* KeyM\_Externals.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

<span id="page-84-2"></span>**[SWS\_KeyM\_00097]**

MCryptoKey container.c

<span id="page-84-1"></span>**[SWS\_KeyM\_00096]**

update several keys at a time.

*Upstream requirements:* [SRS\\_CryptoStack\\_00107](#page-20-3)

<span id="page-84-0"></span>**[SWS\_KeyM\_00093]**

c

Ptr.

tion.c

Info:

handler. On return, the function provides the status of the key operation.

Update function will not perform any operation but will delegate the operation to the key

<span id="page-85-0"></span>**8.7.3.4 KeyM\_KH\_Finalize**

*Service Name* KeyM\_KH\_Finalize

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType KeyM\_KH\_Finalize (

const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (in)* RequestData Information that comes along with the request

*Parameters (out)* ResponseData Data returned by the function.

the operation.

*Available via* KeyM\_Externals.h

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

*Return value* Std\_ReturnType E\_OK: Operation has been accepted and will be processed

number of bytes in ResponseData.

currently busy with other jobs.

Enabled is set to TRUE, this function will be called immediately when KeyM\_Finalize gets called KeyM\_Finalize() will not perform any operation but will call this key handler function to delegate

expected value.

match *Description* If KeyMCryptoKeyStartFinalizeFunctionEnabled and KeyMCryptoKeyHandlerStartFinalize

86 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

internally. Results will be provided through a callback E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4): Validation cannot be performed yet. KeyM is

[KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

d

c

<span id="page-85-1"></span>**[SWS\_KeyM\_00070] Definition of configurable interface KeyM\_KH\_Finalize** *Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357](#page-14-12)

<span id="page-86-0"></span>**8.7.3.5 KeyM\_KH\_Verify**

*Service Name* KeyM\_KH\_Verify

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)*

*Syntax* Std\_ReturnType KeyM\_KH\_Verify (

)

d

<span id="page-86-1"></span>**[SWS\_KeyM\_00071] Definition of configurable interface KeyM\_KH\_Verify**

const uint8\* KeyNamePtr, uint16 KeyNameLength, const uint8\* RequestData, uint16 RequestDataLength, uint8\* ResponseData, uint16\* ResponseDataLength

*Parameters (out)* ResponseData Data returned by the function.

VerifyJobRef.

*Available via* KeyM\_Externals.h

c

*Upstream requirements:* [SRS\\_CryptoStack\\_00114,](#page-20-7) [SRS\\_CryptoStack\\_00117,](#page-21-2) [SRS\\_Cryp](#page-19-3)[toStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00357](#page-14-12)

> KeyNamePtr Pointer to an array that defines the name of the key to be updated KeyNameLength Specifies the number of bytes in keyName. The value 0 indicates

> > number of bytes in ResponseData.

provided through callback

RequestData Information that comes along with the request

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

are available.

expected value.

match

set. *Description* If KeyMCryptoKeyHandlerVerifyEnabled is set to TRUE, the KeyM\_Verify function will not

87 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Return value* Std\_ReturnType [KEYM\\_E\\_PENDING](#page-45-5): Operation runs in asynchronous mode, has

that no keyName is provided within this function.

been accepted and will be processed internally. Results will be

E\_OK: Operation was successfully performed. Result information

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

[KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-45-7): The key for this slot has not been

[KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-45-6): Key operation cannot be

performed because the key name is invalid.

perform any operation but will delegate its operation to this service callback. The intention is to perform a verification of input data using the CSM job referenced with KeyMCryptoKeyCsm

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_BUSY](#page-45-4): Validation cannot be performed yet. KeyM is currently busy with other jobs (for asynchronous mode). [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

<span id="page-87-0"></span>**8.7.3.6 KeyM\_KH\_ServiceCertificate**

*Service Name* KeyM\_KH\_ServiceCertificate

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* KeyM\_Externals.h

*Parameters (in)*

**tificate**

d

c

<span id="page-87-1"></span>**[SWS\_KeyM\_00072] Definition of configurable interface KeyM\_KH\_ServiceCer-**

Service Provides the type of service the certificate submodule has to

CertName Points to an array that defines the name of the key to be updated CertNameLength Specifies the number of bytes in keyName. The value 0 indicates

number of bytes in ResponseData.

by KeyM\_ServiceCertificate() to delegate the operation to this user specific service function.

that no keyName is provided within this function.

E\_NOT\_OK: Operation not accepted due to an internal error. [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-45-2): Parameter do not match with

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-45-3): Parameter size doesn't

perform.

RequestData Information that comes along with the request

expected value.

match *Description* If KeyMCryptoKeyHandlerServiceCertificateEnabled is set to TRUE, this function will be called

88 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

RequestDataLength Length of data in the RequestData array *Parameters (inout)* ResponseDataLength In: Max number of bytes available in ResponseData Out: Actual

*Return value* Std\_ReturnType E\_OK: Service data operation successfully accepted.

[KeyM\\_ServiceCertificateType](#page-95-2) Service,

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310](#page-13-4)

*Syntax* Std\_ReturnType KeyM\_KH\_ServiceCertificate (

*Parameters (out)* ResponseData Data returned by the function.

const uint8\* CertName, uint32 CertNameLength, const uint8\* RequestData, uint32 RequestDataLength, uint8\* ResponseData, uint32\* ResponseDataLength

<span id="page-88-0"></span>**8.7.3.7 KeyM\_CryptoKeyUpdateCallbackNotification**

*Service Name* KeyM\_CryptoKeyUpdateCallbackNotification

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-88-2"></span>**[SWS\_KeyM\_00150]**

set to TRUE.c

*Available via* KeyM\_Externals.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-19-4)

*Parameters (in)*

<span id="page-88-3"></span>[00310,](#page-13-4) [SRS\\_BSW\\_00312](#page-13-5)

*Syntax* void KeyM\_CryptoKeyUpdateCallbackNotification ( [KeyM\\_ResultType](#page-98-4) Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

used by the key manager.

**CallbackNotification**

d

c

<span id="page-88-1"></span>**[SWS\_KeyM\_00077] Definition of configurable interface KeyM\_CryptoKeyUpdate**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_-](#page-13-4)

ResultDataPtr Pointer to the data of the result.

*Description* Notifies the application that a crypto key update operation has been finished. This function is

dThis callback function indicates the end of a key update operation. It is called after a successful call to KeyM\_Update() that has returned E\_OK and the requested key update operation was finished. It is only needed if KeyMCryptoKeyManagerEnabled is

89 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Result Contains information about the result of the operation.

ResultDataLength Contains the length of the resulting data of this operation if any.

<span id="page-89-0"></span>**8.7.3.8 KeyM\_CryptoKeyFinalizeCallbackNotification**

*Service Name* KeyM\_CryptoKeyFinalizeCallbackNotification

)

TRUE.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-19-4)

*Available via* KeyM\_Externals.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-89-2"></span>**[SWS\_KeyM\_00080]**

*Parameters (in)*

<span id="page-89-3"></span>[00310,](#page-13-4) [SRS\\_BSW\\_00312](#page-13-5)

*Syntax* void KeyM\_CryptoKeyFinalizeCallbackNotification ( [KeyM\\_ResultType](#page-98-4) Result, uint16 ResultDataLength, const uint8\* ResultDataPtr

**izeCallbackNotification**

d

c

<span id="page-89-1"></span>**[SWS\_KeyM\_00079] Definition of configurable interface KeyM\_CryptoKeyFinal-**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_-](#page-13-4)

*Description* Notifies the application that a crypto key finalize operation has been finished. The callback

dIf KeyMCryptoKeyStartFinalizeFunctionEnabled is set to TRUE the callback function KeyM\_CryptoKeyFinalizeCallbackNotification() indicates that the finalize operation has been concluded. The result value provides the status of the finalization operation, if all keys have been validated successfully or not. The ResultData can provide additional information about the finalization operation used to provide this back to the key server.c

90 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Result Contains information about the result of the operation. ResultDataLength ontains the length of the resulting data of this operation.

ResultDataPtr Pointer to the data of the result (the data buffer that has been provided with the service function).

function is only called and needed if KeyMCryptoKeyStartFinalizeFunctionEnabled is set to

<span id="page-90-0"></span>**8.7.3.9 KeyM\_CryptoKeyVerifyCallbackNotification**

*Service Name* KeyM\_CryptoKeyVerifyCallbackNotification

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-90-2"></span>**[SWS\_KeyM\_00151]**

*Available via* KeyM\_Externals.h

*Parameters (in)*

[00310,](#page-13-4) [SRS\\_BSW\\_00312](#page-13-5)

*Syntax* void KeyM\_CryptoKeyVerifyCallbackNotification ( [KeyM\\_ResultType](#page-98-4) Result,

> uint16 ResultDataLength, const uint8\* ResultDataPtr

<span id="page-90-3"></span>uint32 KeyId,

used by the key manager.

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_CryptoStack\\_00101](#page-19-5)

**CallbackNotification**

d

c

<span id="page-90-1"></span>**[SWS\_KeyM\_00081] Definition of configurable interface KeyM\_CryptoKeyVerify**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_-](#page-13-4)

ResultDataPtr Pointer to the data of the result.

*Description* Notifies the application that a crypto key verify operation has been finished. This function is

dIf KeyMCryptoKeyVerifyFunctionEnabled is set to TRUE and KeyM\_Verify() has been called successfully and returned E\_OK and if KeyMCryptoKeyVerifyAsyncMode is set to TRUE then the Key Manager will perform the verification operation in asynchronous mode. The function KeyM\_CryptoKeyVerifyCallbackNotification() will be called by the

91 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Key Manager after the verification for the given key and will provide the result.c

Result Contains information about the result of the operation. KeyId The key identifier where this verification was started for. ResultDataLength Contains the length of the resulting data of this operation if any.

<span id="page-91-0"></span>**8.7.3.10 KeyM\_ServiceCertificateCallbackNotification**

*Service Name* <KeyM\_ServiceCertificateCallbackNotification>

)

**cateCallbackNotification>**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* KeyM\_Externals.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-19-4)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-91-2"></span>**[SWS\_KeyM\_00152]**

d

c

ation.c

<span id="page-91-1"></span>**[SWS\_KeyM\_00147] Definition of configurable interface <KeyM\_ServiceCertifi-**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_BSW\\_00310,](#page-13-4) [SRS\\_BSW\\_00312](#page-13-5)

*Parameters (in)* CertId The certificate identifier where this service was started for.

*Description* Notifies the application that the certificate service operation has been finished. This function is

dIf KeyMServiceCertificateFunctionEnabled is set to TRUE and KeyM\_ServiceCertificate{ByCertId}() was called successfully by returning E\_OK and KeyMServiceCertificateCallbackNotificationFunc is configured with a valid function name, this function will get called for the corresponding certificate to indicate the result of the requested oper-

92 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Result Contains information about the result of the operation.

used by the certificate submodule. This callback is only provided if KeyMServiceCertificate FunctionEnabled is set to TRUE. The function name is configurable by KeyMServiceCertificate

*Syntax* void <KeyM\_ServiceCertificateCallbackNotification> ( [KeyM\\_CertificateIdType](#page-94-4) CertId,

<span id="page-91-3"></span>[KeyM\\_ResultType](#page-98-4) Result

CallbackNotificationFunc.

<span id="page-92-0"></span>**8.7.3.11 KeyM\_CertificateVerifyCallbackNotification**

*Service Name* <KeyM\_CertificateVerifyCallbackNotification>

)

*Return value* Std\_ReturnType E\_OK

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-19-4)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* KeyM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None

<span id="page-92-3"></span>**[SWS\_KeyM\_00153]**

of the verification operation.c

<span id="page-92-1"></span>**8.8 Service Interfaces**

<span id="page-92-4"></span>[00310,](#page-13-4) [SRS\\_BSW\\_00312](#page-13-5)

**CallbackNotification>**

d

c

module.

<span id="page-92-2"></span>**[SWS\_KeyM\_00073] Definition of configurable interface <KeyM\_CertificateVerify**

*Upstream requirements:* [SRS\\_CryptoStack\\_00100,](#page-19-3) [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_-](#page-13-4)

Result Contains information about the result of the operation.

*Syntax* Std\_ReturnType <KeyM\_CertificateVerifyCallbackNotification> ( [KeyM\\_CertificateIdType](#page-94-4) CertId, [KeyM\\_CertificateStatusType](#page-96-4) Result

*Parameters (in)* CertId The certificate identifier that has been verified.

*Description* Notifies the application that a certificate verification has been finished. The function name is configurable by KeyMCertificateVerifyCallbackNotificationFunc.

dIf a certificate verification request was successfully submitted by KeyM\_VerifyCertificate(), KeyM\_VerifyCertificates() or KeyM\_VerifyCertificateChain() by returning E\_OK and KeyMCertificateVerifyCallbackNotificationFunc is configured with a valid function name, this function will get called for the corresponding certificate to indicate the result

This chapter is an add-on to the specification of the KeyM module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally describes the corresponding AUTOSAR services for SWC generated by the RTE. The interfaces described here will be visible on the VFB and are used to generate the RTE between application and the KEYM

93 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-93-0"></span>**8.8.1 Scope of this Chapter**

(KeyM).

KeyM.

d

c

*Range*

<span id="page-93-1"></span>**8.8.2 Data Types**

<span id="page-93-2"></span>**8.8.2.1 KeyM\_StartType**

*Name* KeyM\_StartType

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_KeyM\_Type.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

KEYM\_START\_OEM\_ PRODUCTIONMODE

KEYM\_START\_ WORKSHOPMODE

This chapter defines blueprints of the AUTOSAR Interfaces of the Key Manager Service

According to TPS\_GST\_00081 these blueprints are placed in ARPackage /AUTOSAR/

<span id="page-93-3"></span>**[SWS\_KeyM\_00038] Definition of ImplementationDataType KeyM\_StartType**

<span id="page-93-4"></span>0x01 Key operation starts in OEM

reserved 0x80-0x9F The range from 0x80-0x9F is

*Description* This type specifies in which mode the key operation will start. The OEM production mode provides

94 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

higher privileges compared to workshop mode.

0x02 Key operation starts in workshop mode

production mode

extensions

reserved for user specific

<span id="page-94-0"></span>**8.8.2.2 KeyM\_CertElementIdType**

<span id="page-94-5"></span>*Name* KeyM\_CertElementIdType

*Description* Certificate Element handle.

*Available via* Rte\_KeyM\_Type.h

<span id="page-94-1"></span>**8.8.2.3 KeyM\_CertificateIdType**

<span id="page-94-4"></span>*Name* KeyM\_CertificateIdType

*Description* Certificate handle.

*Available via* Rte\_KeyM\_Type.h

*Kind* Type *Derived from* uint16

*Variation* –

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

*Kind* Type *Derived from* uint16

*Variation* –

*Upstream requirements:* [SRS\\_CryptoStack\\_00112](#page-20-6)

**Type**

d

c

**Type**

d

c

<span id="page-94-2"></span>**[SWS\_KeyM\_00300] Definition of ImplementationDataType KeyM\_CertElementId**

<span id="page-94-3"></span>**[SWS\_KeyM\_00301] Definition of ImplementationDataType KeyM\_CertificateId**

95 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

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

<span id="page-95-2"></span>0x01 Key server requests to generate a

0x02 Key server returns a previously

0x03 Key server wants to add a new

0x04 Key server wants to update an

0x05 Key server wants to add a new

0x06 Key server wants to update an

0x07 Provide or update a certificate

reserved 0x80-0x9F The range from 0x80-0x9F is

*Description* This type specifies the requested service operation and what information is provided with this

96 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-95-0"></span>**8.8.2.4 KeyM\_ServiceCertificateType**

*Name* KeyM\_ServiceCertificateType

*Kind* Type *Derived from* uint8

*Variation* –

c

*Available via* Rte\_KeyM\_Type.h

*Upstream requirements:* [SRS\\_CryptoStack\\_00115](#page-20-0)

KEYM\_SERVICE\_CERT\_ REQUEST\_CSR

KEYM\_SERVICE\_CERT\_ UPDATE\_SIGNED\_CSR

KEYM\_SERVICE\_CERT\_

KEYM\_SERVICE\_CERT\_ UPDATE\_ROOT

KEYM\_SERVICE\_CERT\_ SET\_INTERMEDIATE

KEYM\_SERVICE\_CERT\_ UPDATE\_INTERMEDIATE

KEYM\_SERVICE\_CERT\_

UPDATE\_CRL

function.

SET\_ROOT

**cateType**

*Range*

d

<span id="page-95-1"></span>**[SWS\_KeyM\_00039] Definition of ImplementationDataType KeyM\_ServiceCertifi-**

<span id="page-96-0"></span>**8.8.2.5 KeyM\_KeyCertNameDataType**

<span id="page-96-5"></span>*Name* KeyM\_KeyCertNameDataType

<span id="page-96-1"></span>**8.8.2.6 KeyM\_CertificateStatusType**

*Name* KeyM\_CertificateStatusType

VALID

INVALID

*Kind* Type *Derived from* uint8

*Kind* Array *Element type* uint8

[toStack\\_00094](#page-18-3)

KEYM\_CERTIFICATE\_

KEYM\_CERTIFICATE\_

KEYM\_CERTIFICATE\_ NOT\_PARSED

KEYM\_CERTIFICATE\_ PARSED\_NOT\_VALIDATED

KEYM\_CERTIFICATE\_ NOT\_AVAILABLE

KEYM\_E\_CERTIFICATE\_ VALIDITY\_PERIOD\_FAIL

KEYM\_E\_CERTIFICATE\_ SIGNATURE\_FAIL

*Description* Array long enough to store the key or certificate name. baseTypeEncoding = UTF-8

*Size* {ecuc(KeyM/KeyMGeneral/KeyMKeyCertNameMaxLength)} Elements

**DataType**

*Variation* –

*Available via* Rte\_KeyM\_Type.h

d

c

**tusType**

*Range*

d

<span id="page-96-2"></span>**[SWS\_KeyM\_91000] Definition of ImplementationDataType KeyM\_KeyCertName**

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_BSW\\_00494](#page-16-10)

<span id="page-96-3"></span>**[SWS\_KeyM\_91003] Definition of ImplementationDataType KeyM\_CertificateSta-**

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00111,](#page-20-5) [SRS\\_Cryp-](#page-18-3)

5

97 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-96-4"></span>0x00 Certificate successfully parsed

0x02 Certificate has not been parsed so far.

0x03 Certificate parsed but not yet

0x05 Certificate verification failed -

0x06 Certificate verification failed -

0x01 The certificate is invalid

0x04 Certificate not set

and verified.

validated

(unspedified failure)

Invalid Time Period

Invalid Signature

Invalid Chain of Trust

Invalid Type

Invalid Format

Invalid Content

<span id="page-97-2"></span>Invalid Scope

0x07 Certificate verification failed -

0x08 Certificate verification failed -

0x09 Certificate verification failed -

0x0A Certificate verification failed -

0x0B Certificate verification failed -

4

<span id="page-97-0"></span>**8.8.2.7 KeyM\_CertificateElementType\_{ KeyMCertificate }\_{ KeyMCertificateEl-**

<span id="page-97-1"></span>**[SWS\_KeyM\_91004] Definition of ImplementationDataType KeyM\_CertificateEle-**

*Upstream requirements:* [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_BSW\\_00494](#page-16-10)

98 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyMCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

KEYM\_E\_CERTIFICATE\_ INVALID\_CHAIN\_OF\_

KEYM\_E\_CERTIFICATE\_

KEYM\_E\_CERTIFICATE\_ INVALID\_FORMAT

KEYM\_E\_CERTIFICATE\_ INVALID\_CONTENT

KEYM\_E\_CERTIFICATE\_

*Description* Enumeration of the result type of verification operations.

**mentType\_{KeyMCertificate}\_{KeyMCertificateElement}**

*Kind* Array *Element type* uint8

*Variation* KeyMCertificate ={ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

*Description* Array long enough to store data

*Available via* Rte\_KeyM\_Type.h

*Name* KeyM\_CertificateElementType\_{KeyMCertificate}\_{KeyMCertificateElement}

*Size* {ecuc(KeyM/KeyMCertificateElement/KeyMCertificateElementMaxLength} Elements

TRUST

INVALID\_TYPE

REVOKED

*Variation* –

c

d

c

*Available via* Rte\_KeyM\_Type.h

**ement }**

<span id="page-98-0"></span>**8.8.2.8 KeyM\_CryptoKeyDataType**

<span id="page-98-5"></span>*Name* KeyM\_CryptoKeyDataType

*Available via* Rte\_KeyM\_Type.h

<span id="page-98-1"></span>**8.8.2.9 KeyM\_ResultType**

*Name* KeyM\_ResultType

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_KeyM\_Type.h

*Description* Byte-pointer to the input or output data

*Upstream requirements:* [SRS\\_CryptoStack\\_00106](#page-19-4)

KEYM\_RT\_KEY\_CERT\_

KEYM\_RT\_KEY\_CERT\_

KEYM\_RT\_KEY\_CERT\_

*Description* Specifies the result type of an asynchronous key management function.

99 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

INVALID

TRUST

WRITE\_FAIL

UPDATE\_FAIL

KEYM\_RT\_CERT\_ INVALID\_CHAIN\_OF\_

*Kind* Pointer *Type* uint8\*

*Variation* –

**DataType**

d

c

d

c

*Range*

<span id="page-98-2"></span>**[SWS\_KeyM\_91012] Definition of ImplementationDataType KeyM\_CryptoKey**

*Upstream requirements:* [SRS\\_CryptoStack\\_00113,](#page-20-4) [SRS\\_CryptoStack\\_00115,](#page-20-0) [SRS\\_BSW\\_00494](#page-16-10)

<span id="page-98-3"></span>**[SWS\_KeyM\_91008] Definition of ImplementationDataType KeyM\_ResultType**

<span id="page-98-4"></span>KEYM\_RT\_OK 0x00 Key management operation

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

<span id="page-99-0"></span>**8.8.2.10 KeyM\_CertDataType**

*Name* KeyM\_CertDataType

<span id="page-99-5"></span>certDataLength

certData

*Kind* Structure

*Variation* – *Available via* KeyM.h

<span id="page-99-1"></span>**8.8.3 Client-Server-Interfaces**

*Name* KeyMCertificate

*IsService* true *Variation* -

*Possible Errors*

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

*Comment* Service of Certificate sub module

<span id="page-99-2"></span>**8.8.3.1 KeyMCertificate**

d

c

d

*Elements*

<span id="page-99-3"></span>**[SWS\_KeyM\_00041] Definition of ImplementationDataType KeyM\_CertDataType**

*Comment* Pointer references the data for a certificate on a local data area of the

<span id="page-99-11"></span><span id="page-99-8"></span><span id="page-99-7"></span>–

–

–

<span id="page-99-10"></span><span id="page-99-9"></span>5

100 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00112,](#page-20-6) [SRS\\_BSW\\_00494](#page-16-10)

*Type* uint32

*Type* VoidPtr

*Comment* Length of the certificate data.

caller.

<span id="page-99-4"></span>**[SWS\_KeyM\_00082] Definition of ClientServerInterface KeyMCertificate**

<span id="page-99-12"></span><span id="page-99-6"></span>0 E\_OK – 1 E\_NOT\_OK – 2 KEYM\_E\_BUSY – 4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

7 KEYM\_E\_KEY\_CERT\_ WRITE\_FAIL

*Description* This structure is used to exchange certificate data through interface functions.

<span id="page-100-0"></span>4

–

–

–

9 KEYM\_E\_KEY\_CERT\_ READ\_FAIL

10 KEYM\_E\_KEY\_CERT\_ EMPTY

<span id="page-100-1"></span>INVALID\_CHAIN\_OF\_

11 KEYM\_E\_CERT\_

<span id="page-100-2"></span>TRUST

*Comment* Read DER encoded certificate data from the certificate sub module

*Type* [KeyM\\_CertDataType](#page-99-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-99-8) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-99-9) [KEYM\\_E\\_KEY\\_CERT\\_READ\\_FAIL](#page-100-0) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-100-1)

*Type* [KeyM\\_CertificateStatusType](#page-96-4)

*Comment* Provides the status type.

*Comment* Provides certificate data to be processed by the certificate sub module

*Type* [KeyM\\_CertDataType](#page-99-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-99-8) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-99-9) [KEYM\\_E\\_KEY\\_CERT\\_WRITE\\_FAIL](#page-99-10)

101 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Certificate data

*Direction* INOUT *Comment* Certificate

*Variation* -

[E\\_NOT\\_OK](#page-99-7)

*Comment* Provides the status of a certificate.

Status

*Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-99-7)

Certificate

*Direction* IN

*Variation* -

[E\\_NOT\\_OK](#page-99-7)

*Operation* GetCertificate

*Variation* –

*Possible Errors* [E\\_OK](#page-99-6)

*Operation* GetStatus

*Variation* –

*Possible Errors* [E\\_OK](#page-99-6)

*Variation* –

*Possible Errors* [E\\_OK](#page-99-6)

*Operation* SetCertificate

*Mapped to API* [KeyM\\_SetCertificate](#page-63-3)

*Parameters*

*Parameters*

*Mapped to API* [KeyM\\_CertGetStatus](#page-77-5)

*Parameters*

*Mapped to API* [KeyM\\_GetCertificate](#page-65-3)

Certificate

*Operation* VerifyCertificate

*Variation* – *Possible Errors* [E\\_OK](#page-99-6)

c

d

*Mapped to API* [KeyM\\_VerifyCertificate](#page-67-4)

<span id="page-101-0"></span>**8.8.3.2 KeyMCertificateElement**

*IsService* true

*Operation* CertificateElementGet

*Mapped to API* [KeyM\\_CertElementGet](#page-71-3)

*Variation* –

*Parameters*

OID.

CertificateElementData

*Direction* OUT

*Possible Errors*

*Comment* Verify certificate data from the certificate sub module

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-99-8) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-99-9) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-100-1)

*Name* KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement} *Comment* Service of the certificate sub module to access certificate elements.

> <span id="page-101-2"></span>0 E\_OK – 1 E\_NOT\_OK – 4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

<span id="page-101-6"></span>6 KEYM\_E\_KEY\_CERT\_ INVALID

<span id="page-101-7"></span>10 KEYM\_E\_KEY\_CERT\_ EMPTY

[KEYM\\_E\\_CERT\\_INVALID\\_CHAIN\\_OF\\_TRUST](#page-100-2)

<span id="page-101-1"></span>**[SWS\_KeyM\_00083] Definition of ClientServerInterface KeyMCertificateEle-**

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)} KeyMCertificateElement

*Comment* Provides the content of a specific certificate element. The certificate configuration defines how

5

102 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

={ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

<span id="page-101-8"></span><span id="page-101-4"></span><span id="page-101-3"></span>–

<span id="page-101-5"></span>–

–

–

the certificate submodule can find the element, e.g. by providing the object identifier (OID). This function is used to retrieve this information if only one element is assigned to the respective

*Type* [KeyM\\_CertificateElementType\\_{KeyMCertificate}\\_{KeyMCertificateElement}](#page-97-2)

[E\\_NOT\\_OK](#page-99-7) [KEYM\\_E\\_BUSY](#page-99-11)

**ment\_{KeyMCertificate}\_{KeyMCertificateElement}**

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

4

*Comment* This operation provides the data of a certificate element. The function is used when an element

*Comment* This is the index to dedicated element in the list

Element.SHORT-NAME)}

*Comment* This operation provides the amount of data elements available for the certificate element. This

5

103 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

one data element is available, the function returns "1".

Element.SHORT-NAME)}

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-101-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-101-5) [KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-101-6) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-101-7)

*Variation* KeyMCertificate ={ecuc(KeyM/KeyMCertificate.SHORT-NAME)}, Key

MCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificate

may contain more than one element. The index allows to access the n(th) value of an element.

*Type* [KeyM\\_CertificateElementType\\_{KeyMCertificate}\\_{KeyMCertificateElement}](#page-97-2)

MCertificateElement ={ecuc(KeyM/KeyMCertificate/KeyMCertificate

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}, Key

function is useful to retrieve the total amount of data elements available in one certificate element and is used in combination with the operation CertificateElementGetByIndex. If only

This can be considered like an "array" access. Index=0 accesses the first element.

*Comment* –

CertificateDataLength *Type* uint32 *Direction* INOUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-101-3)

*Operation* CertificateElementGetByIndex

*Mapped to API* [KeyM\\_CertificateElementGetByIndex](#page-72-2)

Index

*Type* uint16 *Direction* IN

*Variation* – CertificateElementData

*Direction* OUT *Comment* –

CertificateDataLength *Type* uint32 *Direction* INOUT *Comment* –

*Variation* –

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-101-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-101-5) [KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-101-6) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-101-7)

[E\\_NOT\\_OK](#page-101-3)

*Operation* CertificateElementGetCount

*Mapped to API* [KeyM\\_CertificateElementGetCount](#page-73-2)

*Possible Errors* [E\\_OK](#page-101-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-101-2)

*Parameters*

4

*Comment* Number of items available for an element

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-101-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-101-5) [KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-101-6) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-101-7)

<span id="page-103-1"></span>**[SWS\_KeyM\_00084] Definition of ClientServerInterface KeyMCryptoKey**

<span id="page-103-10"></span><span id="page-103-2"></span>0 E\_OK – E\_NOT\_OK – KEYM\_E\_BUSY – KEYM\_E\_PENDING – KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

<span id="page-103-8"></span>6 KEYM\_E\_KEY\_CERT\_ INVALID

<span id="page-103-9"></span>10 KEYM\_E\_KEY\_CERT\_ EMPTY

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyHandlerStartFinalizeEnabled)} == true

5

104 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

<span id="page-103-7"></span><span id="page-103-6"></span><span id="page-103-4"></span><span id="page-103-3"></span>–

<span id="page-103-5"></span>–

–

–

*Variation* –

*Possible Errors* [E\\_OK](#page-101-2)

<span id="page-103-0"></span>**8.8.3.3 KeyMCryptoKey**

*Name* KeyMCryptoKey

*IsService* true *Variation* –

*Operation* Finalize *Comment* –

*Mapped to API* [KeyM\\_Finalize](#page-55-3)

RequestData

*Direction* IN

*Possible Errors*

*Parameters*

*Parameters*

c

d

count

*Type* uint16 *Direction* OUT

*Variation* –

[E\\_NOT\\_OK](#page-101-3)

*Upstream requirements:* [SRS\\_CryptoStack\\_00096](#page-19-1)

*Comment* Service of CryptoKey sub module

4

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-103-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-103-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyPrepareFunctionEnabled)} == true

*Comment* Information that comes along with the request, e.g. signature

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Comment* Data returned by this operation

5

105 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by this operation

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseMaxDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-103-3)

RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* INOUT *Comment* –

*Variation* –

*Possible Errors* [E\\_OK](#page-103-2)

*Operation* Prepare *Comment* –

*Parameters*

*Mapped to API* [KeyM\\_Prepare](#page-50-3)

*Comment* Information that comes along with the request, e.g. signature

4

*Comment* Defines in which mode the key operation shall be executed

*Comment* Information that comes along with the request, e.g. signature

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-103-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-103-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyHandlerStartFinalizeEnabled)} == true

*Possible Errors* [E\\_OK](#page-103-2)

*Operation* Start

*Parameters*

*Mapped to API* [KeyM\\_Start](#page-48-5)

[E\\_NOT\\_OK](#page-103-3)

StartType

*Comment* This function intents to start a key update operation.

*Direction* IN

*Variation* – RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-103-3)

KeyName

*Direction* IN

*Variation* –

*Possible Errors* [E\\_OK](#page-103-2)

*Operation* Update *Comment* –

*Variation* –

*Parameters*

*Mapped to API* [KeyM\\_Update](#page-51-3)

*Type* [KeyM\\_StartType](#page-93-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-103-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-103-5)

*Type* [KeyM\\_KeyCertNameDataType](#page-96-5)

*Comment* Provides the name of the key that shall be verified

5

106 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by this operation

4

*Comment* Information that comes along with the request, e.g. signature

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-103-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-103-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyVerifyFunctionEnabled)} == true

*Type* [KeyM\\_KeyCertNameDataType](#page-96-5)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Comment* The intention is to perform a verification of input data using an assigned crypto job with its key.

*Comment* Provides the name of the key that shall be verified

5

107 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by this operation

KeyNameLength *Type* uint16 *Direction* IN *Comment* – *Variation* – RequestData

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* OUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-103-3)

KeyName

*Direction* IN

*Variation* – KeyNameLength *Type* uint16 *Direction* IN *Comment* – *Variation* – RequestData

*Possible Errors* [E\\_OK](#page-103-2)

*Operation* Verify

*Parameters*

*Mapped to API* [KeyM\\_Verify](#page-57-2)

4

*Comment* Information that comes along with the request, e.g. signature

*Direction* IN

*Variation* – RequestDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* OUT

*Variation* – ResponseDataLength *Type* uint16 *Direction* INOUT *Comment* – *Variation* –

[E\\_NOT\\_OK](#page-103-3) [KEYM\\_E\\_BUSY](#page-103-6) [KEYM\\_E\\_PENDING](#page-103-7)

<span id="page-107-0"></span>**8.8.3.4 KeyMVerifyCertificateNotification**

<span id="page-107-2"></span>*Name* KeyMVerifyCertificateNotification

*Possible Errors* – – –

*IsService* true *Variation* –

*Possible Errors* [E\\_OK](#page-103-2)

c

**tification**

d

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-103-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-103-5) [KEYM\\_E\\_KEY\\_CERT\\_INVALID](#page-103-8) [KEYM\\_E\\_KEY\\_CERT\\_EMPTY](#page-103-9)

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00457](#page-15-1)

*Comment* This service interface provides callbacks for certificate management operation.

<span id="page-107-1"></span>**[SWS\_KeyM\_00159] Definition of ClientServerInterface KeyMVerifyCertificateNo-**

108 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by this operation

*Operation* VerifyNotification

*Variation* –

*Possible Errors* –

<span id="page-108-0"></span>**8.8.3.5 KeyMServiceCertificate**

*Name* KeyMServiceCertificate

*Operation* ServiceCertificate

*Mapped to API* [KeyM\\_ServiceCertificate](#page-59-3)

Service

*Direction* IN

*Variation* –

*IsService* true

*Possible Errors*

*Parameters*

*Parameters*

c

*Comment* Notifies the application that a certificate verification has been finished.

*Type* [KeyM\\_CertificateIdType](#page-94-4)

*Type* [KeyM\\_CertificateStatusType](#page-96-4)

*Comment* contains information which certificate is verified.

*Comment* Contains information about the result of the operation.

<span id="page-108-7"></span>**[SWS\_KeyM\_91010] Definition of ClientServerInterface KeyMServiceCertificate** d

<span id="page-108-6"></span><span id="page-108-1"></span> E\_OK Service data operation successfully accepted. E\_NOT\_OK Operation not accepted due to an internal error KEYM\_E\_BUSY Certificate service cannot be executed, operation is busy

<span id="page-108-4"></span><span id="page-108-3"></span><span id="page-108-2"></span>Parameter size doesn't match

<span id="page-108-5"></span>Parameter do not match with expected

*Comment* This service interface provides the certificate management operation.

4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Type* [KeyM\\_ServiceCertificateType](#page-95-2)

*Comment* Provides the type of service the key manager has to perform

5

109 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Operation to execute the certificate management operation.

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Mapped to API* [<KeyM\\_CertificateVerifyCallbackNotification>](#page-92-4)

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

CertId

Result

4

*Comment* Specifies the number of bytes in CertNamePtr. The value 0 indicates that no

CertNamePtr is provided within this function.

*Comment* Length of data in the RequestData array

*Comment* Max number of bytes available in ResponseDataPtr.

<span id="page-109-1"></span>**[SWS\_KeyM\_91017] Definition of ClientServerInterface KeyMServiceCertificate**

110 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by the service

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-108-4) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-108-5)

CertNamePtr

*Direction* IN *Comment* – *Variation* – CertNameLength *Type* uint32 *Direction* IN

*Variation* – RequestData

*Direction* IN *Comment* – *Variation* – RequestDataLength *Type* uint32 *Direction* IN

*Variation* – ResponseData

*Variation* – ResponseDataLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-108-2) [KEYM\\_E\\_BUSY](#page-108-3)

<span id="page-109-0"></span>**8.8.3.6 KeyMServiceCertificatetByCertId**

*Possible Errors* [E\\_OK](#page-108-1)

c

**ByCertId** d

*Type* VoidPtr *Direction* IN

*Type* ConstVoidPtr

*Type* ConstVoidPtr

*Name* KeyMServiceCertificateByCertId

*Operation* ServiceCertificateByCertId

*Mapped to API* [KeyM\\_ServiceCertificateByCertId](#page-60-2)

Service

*Direction* IN

*Variation* – RequestData

*Direction* IN *Comment* – *Variation* – RequestDataLength *Type* uint32 *Direction* IN

*Variation* – ResponseData

*Variation* – ResponseDataLength *Type* uint32 *Direction* INOUT

*Variation* –

[E\\_NOT\\_OK](#page-110-1) [KEYM\\_E\\_BUSY](#page-110-2)

*Possible Errors* [E\\_OK](#page-110-0)

c

*Type* VoidPtr *Direction* IN

*IsService* true

*Possible Errors*

*Parameters*

*Comment* This service interface provides the certificate management operation.

4 KEYM\_E\_KEY\_CERT\_ SIZE\_MISMATCH

5 KEYM\_E\_PARAMETER\_ MISMATCH

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Type* [KeyM\\_ServiceCertificateType](#page-95-2)

*Comment* Length of data in the RequestData array

*Comment* Max number of bytes available in ResponseDataPtr.

111 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* Data returned by the service

[KEYM\\_E\\_KEY\\_CERT\\_SIZE\\_MISMATCH](#page-110-3) [KEYM\\_E\\_PARAMETER\\_MISMATCH](#page-110-4)

*Comment* Provides the type of service the key manager has to perform

*Comment* Operation to execute the certificate management operation.

*Type* ConstVoidPtr

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

<span id="page-110-0"></span> E\_OK Service data operation successfully accepted. E\_NOT\_OK Operation not accepted due to an internal error KEYM\_E\_BUSY Certificate service cannot be executed, operation is busy

<span id="page-110-5"></span><span id="page-110-3"></span><span id="page-110-2"></span><span id="page-110-1"></span>Parameter size doesn't match

<span id="page-110-4"></span>Parameter do not match with expected

<span id="page-111-0"></span>**8.8.3.7 KeyMServiceCertificateNotification**

*Name* KeyMServiceCertificateNotification

*Possible Errors* – – –

*Mapped to API* [<KeyM\\_ServiceCertificateCallbackNotification>](#page-91-3)

*Direction* IN

*Variation* –

*Direction* IN

*Variation* –

<span id="page-111-3"></span>CertId

Result

<span id="page-111-1"></span>**8.8.3.8 KeyMCryptoKeyNotification**

<span id="page-111-4"></span>*Name* KeyMCryptoKeyNotification *Comment* Service of <module>

*Possible Errors* – – –

*IsService* true *Variation* –

**Notification** d

*IsService* true

*Variation* –

*Possible Errors* –

*Parameters*

c

**tion**

d

*Operation* ServiceNotification

<span id="page-111-5"></span>**[SWS\_KeyM\_91018] Definition of ClientServerInterface KeyMServiceCertificate**

*Comment* The service was started for the certificate with this identifier.

*Comment* Contains information about the result of the operation.

<span id="page-111-2"></span>**[SWS\_KeyM\_91021] Definition of ClientServerInterface KeyMCryptoKeyNotifica-**

112 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Comment* This service interface provides callbacks for certificate management operation.

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Comment* Notifies the application that certificate service operation has been finished

*Type* [KeyM\\_CertificateIdType](#page-94-4)

*Type* [KeyM\\_ResultType](#page-98-4)

*Upstream requirements:* [SRS\\_CryptoStack\\_00106,](#page-19-4) [SRS\\_BSW\\_00457](#page-15-1)

*Operation* CryptoKeyFinalizeCallbackNotification

Result

*Parameters*

*Possible Errors* –

*Variation* –

*Possible Errors* –

*Parameters*

is set to TRUE. *Mapped to API* [KeyM\\_CryptoKeyFinalizeCallbackNotification](#page-89-3)

*Direction* IN

*Variation* – ResponseDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* IN

*Variation* –

used by the key manager.

*Type* [KeyM\\_ResultType](#page-98-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Comment* Data returned by this operation

113 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Operation* CryptoKeyUpdateCallbackNotification

Result

*Mapped to API* [KeyM\\_CryptoKeyUpdateCallbackNotification](#page-88-3)

*Direction* IN

*Variation* – ResponseDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResponseData

*Direction* IN

*Variation* –

*Comment* Notifies the application that a crypto key finalize operation has been finished.

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMCryptoKeyStartFinalizeFunctionEnabled)} == true

*Comment* Contains information about the result of the operation.

*Type* [KeyM\\_ResultType](#page-98-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Comment* Data returned by this operation

*Comment* Notifies the application that a crypto key update operation has been finished. This function is

*Comment* Contains information about the result of the operation.

The callback function is only called and needed if KeyMCryptoKeyStartFinalizeFunctionEnabled

*Operation* CryptoKeyVerifyCallbackNotification

Result

KeyId

*Variation* –

*Possible Errors* –

c

**M**

d

<span id="page-113-0"></span>**8.8.4 Ports**

*Parameters*

*Mapped to API* [KeyM\\_CryptoKeyVerifyCallbackNotification](#page-90-3)

*Direction* IN

*Variation* –

*Variation* – ResultDataLength *Type* uint16 *Direction* IN *Comment* – *Variation* – ResultData

*Direction* IN

*Variation* –

<span id="page-113-1"></span>**8.8.4.1 KeyMCertificate\_{KeyMCertificate}**

*Name* KeyMCertificate

*Type* uint32 *Direction* IN

used by the key manager.

*Type* [KeyM\\_ResultType](#page-98-4)

*Type* [KeyM\\_CryptoKeyDataType](#page-98-5)

*Comment* Data returned by this operation

<span id="page-113-2"></span>**[SWS\_KeyM\_00160] Definition of Port KeyMCertificate provided by module Key**

5

114 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Kind* ProvidedPort *Interface* [KeyMCertificate](#page-99-12)

*Description* Port to execute certificate related functions.

*Comment* Notifies the application that a crypto key verify operation has been finished. This function is

*Comment* Contains information about the result of the operation.

*Comment* The key identifier where this verification was started for.

4

<span id="page-114-3"></span>**[SWS\_KeyM\_91020] Definition of Port KeyMServiceCertificateNotification\_{Key**

*Port Defined Type* [KeyM\\_CertificateIdType](#page-94-4)

**MCertificate} required by module KeyM**

c

d

c

d

*Port Defined Argument Value(s)*

*Argument Value(s) Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)} *Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-114-0"></span>**8.8.4.2 KeyMServiceCertificateNotification\_{KeyMCertificate}**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Kind* RequiredPort *Interface* [KeyMServiceCertificateNotification](#page-111-3)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-114-1"></span>**8.8.4.3 KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}**

<span id="page-114-2"></span>**[SWS\_KeyM\_00162] Definition of Port KeyMCertificateElement\_{KeyMCertifi-**

*Kind* ProvidedPort *Interface* [KeyMCertificateElement\\_{KeyMCertificate}\\_{KeyM](#page-101-8)

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

5

115 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[CertificateElement}](#page-101-8)

*Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateElement/KeyMCertificate

*Name* KeyMServiceCertificateNotification\_{KeyMCertificate}

*Description* Port to execute certificate notification related functions.

**cate}\_{KeyMCertificateElement} provided by module KeyM**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Name* KeyMCertificateElement\_{KeyMCertificate}\_{KeyMCertificateElement}

*Type* [KeyM\\_CertificateIdType](#page-94-4)

*Type* [KeyM\\_CertElementIdType](#page-94-5)

ElementId)}

*Description* Port to execute certificate related functions.

4

<span id="page-115-2"></span>**[SWS\_KeyM\_00163] Definition of Port KeyMCryptoKey provided by module Key**

<span id="page-115-3"></span>**[SWS\_KeyM\_00164] Definition of Port KeyMCryptoKeyNotification required by**

116 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Kind* RequiredPort *Interface* [KeyMCryptoKeyNotification](#page-111-4)

*Description* Port to execute crypto key notification related functions.

*Kind* ProvidedPort *Interface* [KeyMCryptoKey](#page-103-10)

*Description* Port to execute crypto key related functions.

<span id="page-115-1"></span>**8.8.4.5 KeyMCryptoKeyNotification**

*Name* KeyMCryptoKeyNotification

*Variation* KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)} KeyMCertificateElement = {ecuc(KeyM/KeyMCertificate/KeyMCertificateElement.SHORT-NAME)}

c

**M**

d

c

d

c

<span id="page-115-0"></span>**8.8.4.4 KeyMCryptoKey**

*Name* KeyMCryptoKey

*Variation* –

**module KeyM**

*Variation* –

<span id="page-116-0"></span>**8.8.4.6 KeyM\_VerifiyCertificateNotification\_{KeyMCertificate}**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Kind* RequiredPort *Interface* [KeyMVerifyCertificateNotification](#page-107-2)

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

*Kind* ProvidedPort *Interface* [KeyMServiceCertificate](#page-108-6)

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

<span id="page-116-3"></span>**[SWS\_KeyM\_91009] Definition of Port KeyMServiceCertificate provided by mod-**

117 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**MCertificate} required by module KeyM**

*Name* KeyMVerifyCertificateNotification\_{KeyMCertificate}

*Description* Port to execute certificate notification related functions. *Variation* KeyMCertificateVerifyCallbackNotificationFunc == NULL

<span id="page-116-1"></span>**8.8.4.7 KeyM\_ServiceCertificate\_{KeyMCertificate}**

*Name* KeyMServiceCertificate

*Description* Port to execute certificate related functions.

d

c

d

c

**ule KeyM**

<span id="page-116-2"></span>**[SWS\_KeyM\_00161] Definition of Port KeyMVerifyCertificateNotification\_{Key**

<span id="page-117-0"></span>**8.8.4.8 KeyM\_ServiceCertificateByCertId\_{KeyMCertificate}**

*Upstream requirements:* [SRS\\_CryptoStack\\_00090,](#page-18-4) [SRS\\_CryptoStack\\_00091](#page-18-5)

*Kind* ProvidedPort *Interface* [KeyMServiceCertificateByCertId](#page-110-5)

*Variation* {ecuc(KeyM/KeyMGeneral/KeyMServiceCertificateFunctionEnabled)} == true

KeyMCertificate = {ecuc(KeyM/KeyMCertificate.SHORT-NAME)}

118 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

*Argument Value(s) Value* {ecuc(KeyM/KeyMCertificate/KeyMCertificateId)}

**MCertificate} provided by module KeyM**

*Name* KeyMServiceCertificateByCertId\_{KeyMCertificate}

*Description* Port to execute certificate related functions. *Port Defined Type* [KeyM\\_CertificateIdType](#page-94-4)

d

c

<span id="page-117-1"></span>**[SWS\_KeyM\_91019] Definition of Port KeyMServiceCertificateByCertId\_{Key**

<span id="page-118-0"></span>**9 Sequence diagrams**

KeyM\_Update("SHE", ...)

<span id="page-118-2"></span>**9.2 Store multiple keys**

During finalization the KeyM sets all keys to valid.

of the keys.

KEY)

KeyM\_Prepare(Std\_ReturnType, const uint8\*,

uint16, uint8\*\*, uint16\*\*)

Configuration item KeyMCryptoKeyStartFinalizeFunctionEnabled assumed to be

Store single key sequence (KeyMCryptoKeyGenerationType==KEYM\_STORED\_KEY)

Application KeyHandler «module»

KeyM\_KH\_Prepare()

**Figure 9.1: Store single key**

Example with StartFinalize enabled and managed by KeyM (no delegation via Key M\_KH\_Start() to key handler). The KeyM\_Prepare() operation is delegated to the key handler. Multiple keys are set or updated using multiple KeyM\_Update() calls. The keys are updated using the Csm\_KeyElementSet() function according to the configuration

Store multiple keys sequence (KeyMCryptoKeyGenerationType==KEYM\_STORED\_

119 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

FALSE, KeyM\_Prepare() is activated and delegated to the key handler.

KeyM\_Update() operation completely covered by KeyM.

«module» KeyM

<span id="page-118-1"></span>**9.1 Store single key**

AUTOSAR CP R24-11

Application KeyHandler «module»

«module» KeyM

KeyM\_Start(Std\_ReturnType, KeyM\_StartType, const uint8\*, uint16,

KeyM\_Update("1", ...)

KeyM\_Update("2",...)

KeyM\_Update("3",...)

KeyM\_Verify(Std\_ReturnType, const uint8\*, uint16, const uint8\*, uint16, uint8\*\*, uint16\*\*): int

KeyM\_Prepare(Std\_ReturnType, const uint8\*,

uint8\*\*, uint16\*\*): int

uint16, uint8\*\*, uint16\*\*)

KeyM\_Finalize::KeyM\_Finalize (Std\_ReturnType, const uint8\*, uint16,

<span id="page-119-0"></span>**9.3 Derive key**

uint8\*\*, uint16\*)

--

 - 

KeyM\_KH\_Prepare()

 -

MCryptoKeyGenerationType==KEYM\_DERIVED\_KEY).

 -

**Figure 9.2: Store multiple key**

Example using Csm\_KeyDerive sequence instead of Csm\_KeyElementSet() (Key

120 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

 - --

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_XXXVerify(KeyMCryptpKeyCsmVerifyJobRef)

AUTOSAR CP R24-11

«module» KeyM

KeyM\_Update("Hugo", ...)

KeyM\_Prepare(Std\_ReturnType, const uint8\*, uint16, uint8\*\*, uint16\*\*)

Application KeyHandler «module»

KeyM\_KH\_Prepare()

**Figure 9.3: Derive key**

121 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Csm\_KeyDerive(Std\_ReturnType, uint32, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

AUTOSAR CP R24-11

«module» NvM

«module» StbM

<span id="page-121-0"></span>**9.4 Add working certificate**

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

KeyM\_SetCertificate(Std\_ReturnType, KeyM\_CertificateIdType, const KeyM\_CertDataType\*)

status = KEYM\_CERTIFICATE\_NOT\_AVAILABLE

status = KEYM\_CERTIFICATE\_PARSED\_NOT\_VALIDATED

KeyM\_VerifyCertificate(Std\_ReturnType,

KeyM\_CertGetStatus(Std\_ReturnType, KeyM\_CertificateIdType, KeyM\_CertificateStatusType\*\*)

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

StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

E\_OK

uint32, const uint8\*, uint32, Crypto\_VerifyResultType\*\*)

**Figure 9.4: Add Working Certificate**

122 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

   -

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

NvM\_ReadBlock(Std\_ReturnType, NvM\_BlockIdType, void\*\*)

 

  -

 
     !!  
  "#

\$  !

!

\$ -

Csm\_SignatureVerify(Std\_ReturnType, uint32, Crypto\_OperationModeType, const uint8\*,

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

 

 

 - 

 

«module» KeyM

AUTOSAR CP R24-11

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

"+, ---)-

> " - # - -/

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

! \* - (- -- +/-/ -

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_SignatureVerify(Std\_ReturnType, uint32, Crypto\_OperationModeType, const uint8\*, uint32, const uint8\*, uint32, Crypto\_VerifyResultType\*\*)

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

 " - )%%--

> 1 (- %-!/

<span id="page-122-0"></span>**9.5 Add root or intermediate certificate**

KeyM\_ServiceCertificate(Std\_ReturnType, KeyM\_ServiceCertificateType, const

 

uint8\*, uint16, const uint8\*, uint16, uint8\*\*, uint16): int

KeyM

-

Parsing

 --- #-(-"-

Verifying

subject check

-

-

opt

alt

[Verification successful]

[NvM uesd for Key storage]

[Csm uesd for Key storage]

(-

)--

 ---

Search for KeyMCertificate

 )\*.--

 )-" (-

time stamp check

 - 1" \*--<sup>1</sup> "! 1" -

> - #-(-"-

**Figure 9.5: Add Root or intermediate Certificate**

123 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

 !- - 2- 2-

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

Csm\_KeySetValid(Std\_ReturnType, uint32)

Csm\_KeyElementSet(Std\_ReturnType, uint32, uint32, const uint8\*, uint32)

#! - --

%!-

#! - --

StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

"\$ ## )\* -#-(-"

Application «module»

--

--

--  

 

  AUTOSAR CP R24-11

«module» Csm

% -

(-

<span id="page-123-0"></span>**10 Configuration specification**

<span id="page-123-1"></span>**10.1 How to read this chapter**

<span id="page-123-4"></span>**Module Name** KeyM

**Post-Build Variant Support** true

KeyM.

SWS\_BSWGeneral.

<span id="page-123-3"></span>**10.2.1 KeyM**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-123-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-123-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-123-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-174-0) specifies published information of the module KeyM.

<span id="page-123-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_KeyM\_00001] Definition of EcucModuleDef KeyM** d

**Description** Configuration of the Mcu (Microcontroller Unit) module.

[KeyMCertificate](#page-134-1) 0..65535 This container contains the certificate configuration.

[KeyMCertificateElementVerification](#page-151-1) 0..65535 This container defines if and how certificate elements are to be verified. [KeyMCryptoKey](#page-161-1) 0..65535 This container contains the crypto keys that can be updated. [KeyMGeneral](#page-124-1) 1 This container holds general configuration (parameters) for key manager. [KeyMNvmBlock](#page-169-1) 0..65535 Configuration of optional usage of Nvm in case the KeyM module

124 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

crypto keys or certificates).

requires non volatile memory in the Ecu to store information (e.g.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapter [7](#page-22-0) and Chapter [8.](#page-42-0)

KeyMGeneral: EcucParamConfContainerDef

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535 KeyMCertificateElementVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

> KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

+container

<span id="page-124-1"></span>**Figure 10.1: KeyM Definition**

**[ECUC\_KeyM\_00002] Definition of EcucParamConfContainerDef KeyMGeneral** d

5

125 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** This container holds general configuration (parameters) for key manager.

[KeyMCertificateChainMaxDepth](#page-125-0) 1 [\[ECUC\\_KeyM\\_00008\]](#page-125-1) [KeyMCertificateManagerEnabled](#page-125-2) 1 [\[ECUC\\_KeyM\\_00010\]](#page-125-3) [KeyMCryptoKeyHandlerPrepareEnabled](#page-126-0) 1 [\[ECUC\\_KeyM\\_00018\]](#page-126-1) [KeyMCryptoKeyHandlerServiceCertificateEnabled](#page-126-2) 1 [\[ECUC\\_KeyM\\_00021\]](#page-126-3) [KeyMCryptoKeyHandlerStartFinalizeEnabled](#page-127-0) 1 [\[ECUC\\_KeyM\\_00017\]](#page-127-1) [KeyMCryptoKeyHandlerUpdateEnabled](#page-127-2) 1 [\[ECUC\\_KeyM\\_00019\]](#page-127-3) [KeyMCryptoKeyHandlerVerifyEnabled](#page-127-4) 1 [\[ECUC\\_KeyM\\_00020\]](#page-127-5) [KeyMCryptoKeyManagerEnabled](#page-128-0) 1 [\[ECUC\\_KeyM\\_00011\]](#page-128-1) [KeyMCryptoKeyPrepareFunctionEnabled](#page-128-2) 0..1 [\[ECUC\\_KeyM\\_00013\]](#page-128-3) [KeyMCryptoKeyStartFinalizeFunctionEnabled](#page-129-0) 0..1 [\[ECUC\\_KeyM\\_00012\]](#page-129-1) [KeyMCryptoKeyVerifyAsyncMode](#page-129-2) 0..1 [\[ECUC\\_KeyM\\_00015\]](#page-129-3) [KeyMCryptoKeyVerifyFunctionEnabled](#page-130-0) 0..1 [\[ECUC\\_KeyM\\_00014\]](#page-130-1) [KeyMDevErrorDetect](#page-130-2) 1 [\[ECUC\\_KeyM\\_00006\]](#page-130-3) [KeyMEnableSecurityEventReporting](#page-131-0) 1 [\[ECUC\\_KeyM\\_00078\]](#page-131-1)

**Parameter Name Multiplicity ECUC ID**

+container

+container

+container

KeyM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

<span id="page-124-0"></span>**10.2.2 KeyMGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** KeyMGeneral **Parent Container** [KeyM](#page-123-4)

AUTOSARParameterDefinition: EcucDefinitionCollection

the security events that the KeyM module shall report to the IdsM in case the coresponding security related event occurs (and if KeyMEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

by vendor-specific security events.

<span id="page-125-0"></span>**Tags:** atp.Status=draft

4

[KeyMSecurityEventRefs](#page-171-0) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-125-1"></span>**[ECUC\_KeyM\_00008] Definition of EcucIntegerParamDef KeyMCertificateChain**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the part that manages certificates.

<span id="page-125-3"></span>**[ECUC\_KeyM\_00010] Definition of EcucBooleanParamDef KeyMCertificateMan-**

<span id="page-125-2"></span>5

126 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** KeyMCertificateChainMaxDepth

**Parameter Name** KeyMCertificateManagerEnabled

**Description** Maximum number of certificates defined in a certificate chain.

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**agerEnabled** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

[KeyMKeyCertNameMaxLength](#page-131-2) 1 [\[ECUC\\_KeyM\\_00009\]](#page-131-3) [KeyMMainFunctionPeriod](#page-131-4) 1 [\[ECUC\\_KeyM\\_00007\]](#page-131-5) [KeyMServiceCertificateFunctionEnabled](#page-132-0) 0..1 [\[ECUC\\_KeyM\\_00016\]](#page-132-1)

**Included Parameters**

**Included Containers**

c

c

**MaxDepth** d

4

<span id="page-126-1"></span>**[ECUC\_KeyM\_00018] Definition of EcucBooleanParamDef KeyMCryptoKeyHan-**

**Description** Enables (TRUE) or disables (FALSE) the key handler prepare function call. If set to

**Link time** –

**Post-build time** –

<span id="page-126-3"></span>**[ECUC\_KeyM\_00021] Definition of EcucBooleanParamDef KeyMCryptoKeyHan-**

**Description** Enables (TRUE) or disables (FALSE) the key handler service function call. If set to true,

**Link time** –

**Post-build time** –

127 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

<span id="page-126-2"></span>the certificate submodule function KeyM\_KH\_ServiceCertificate() shall be provided.

<span id="page-126-0"></span>true, the corresponding key handler function shall be provided.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**dlerPrepareEnabled** d

c

c

c

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**dlerServiceCertificateEnabled** d

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyHandlerPrepareEnabled

**Parameter Name** KeyMCryptoKeyHandlerServiceCertificateEnabled

**Pre-compile time** X All Variants

<span id="page-127-1"></span>**[ECUC\_KeyM\_00017] Definition of EcucBooleanParamDef KeyMCryptoKeyHan-**

**Description** Enables (TRUE) or disables (FALSE) the key handler start and finalize function call. If

**Link time** –

**Post-build time** –

<span id="page-127-3"></span>**[ECUC\_KeyM\_00019] Definition of EcucBooleanParamDef KeyMCryptoKeyHan-**

**Description** Enables (TRUE) or disables (FALSE) the call to the key handler update function KeyM\_

**Link time** –

**Post-build time** –

<span id="page-127-5"></span>**[ECUC\_KeyM\_00020] Definition of EcucBooleanParamDef KeyMCryptoKeyHan-**

**Description** Enables (TRUE) or disables (FALSE) the call to the key handler verify function KeyM\_

<span id="page-127-4"></span>5

128 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-127-0"></span>set to true, the key handler functions KeyM\_KH\_Start() and KeyM\_KH\_Finalize() shall

<span id="page-127-2"></span>KH\_Update(). If set to true, the corresponding key handler function shall be provided.

KH\_Verify(). If set to true, the corresponding key handler function shall be provided.

**Parameter Name** KeyMCryptoKeyHandlerStartFinalizeEnabled

be provided.

**Parameter Name** KeyMCryptoKeyHandlerUpdateEnabled

**Parameter Name** KeyMCryptoKeyHandlerVerifyEnabled

**dlerStartFinalizeEnabled** d

**Multiplicity** 1

**Value Configuration Class**

**dlerUpdateEnabled** d

**Value Configuration Class**

**dlerVerifyEnabled** d

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

4

<span id="page-128-1"></span>**[ECUC\_KeyM\_00011] Definition of EcucBooleanParamDef KeyMCryptoKeyMan-**

**Description** Enables (TRUE) or disables (FALSE) the part that manages crypto key operations.

**Link time** –

**Post-build time** –

<span id="page-128-3"></span>**[ECUC\_KeyM\_00013] Definition of EcucBooleanParamDef KeyMCryptoKeyPre-**

**Description** Enables (TRUE) or disables (FALSE) the prepare function of the key manager. If set to

<span id="page-128-2"></span>true, the KeyM\_Prepare() function has to be called accordingly.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

129 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-128-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**pareFunctionEnabled** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyManagerEnabled

**Parameter Name** KeyMCryptoKeyPrepareFunctionEnabled

**Value Configuration Class**

**agerEnabled** d

c

c

c

<span id="page-129-1"></span>**[ECUC\_KeyM\_00012] Definition of EcucBooleanParamDef KeyMCryptoKeyStart**

**Description** Enables (TRUE) or disables (FALSE) the start and Finish function of the key manager.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines if the function KeyM\_Verify() runs in synchronous or

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

130 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-129-2"></span>asynchronous mode

<span id="page-129-3"></span>**[ECUC\_KeyM\_00015] Definition of EcucBooleanParamDef KeyMCryptoKeyVerify**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-129-0"></span>If set to true, the KeyM\_Start() and KeyM\_Finalize() functions have to be called.

**Parameter Name** KeyMCryptoKeyStartFinalizeFunctionEnabled

**FinalizeFunctionEnabled** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyVerifyAsyncMode

**Multiplicity Configuration Class**

**Value Configuration Class**

**AsyncMode** d

c

c

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

<span id="page-130-1"></span>**[ECUC\_KeyM\_00014] Definition of EcucBooleanParamDef KeyMCryptoKeyVerify**

**Description** Enables (TRUE) or disables (FALSE) the verify function of the key manager. If set to true, the KeyM\_Verify() function can be called.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-130-3"></span>**[ECUC\_KeyM\_00006] Definition of EcucBooleanParamDef KeyMDevErrorDetect**

<span id="page-130-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

131 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

<span id="page-130-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**FunctionEnabled** d

**Parameter Name** KeyMCryptoKeyVerifyFunctionEnabled

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMDevErrorDetect **Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-131-1"></span>**[ECUC\_KeyM\_00078] Definition of EcucBooleanParamDef KeyMEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

<span id="page-131-2"></span>**Post-build time** –

<span id="page-131-3"></span>**[ECUC\_KeyM\_00009] Definition of EcucIntegerParamDef KeyMKeyCertNameMax**

**Description** Maximum length in bytes of certificate or key names used for the service interface.

**Link time** –

**Post-build time** –

**Description** Specifies the period of main function KeyM\_MainFunction in seconds.

<span id="page-131-5"></span>**[ECUC\_KeyM\_00007] Definition of EcucFloatParamDef KeyMMainFunctionPe-**

<span id="page-131-4"></span>5

132 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-131-0"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Parameter Name** KeyMEnableSecurityEventReporting

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Parameter Name** KeyMKeyCertNameMaxLength

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMMainFunctionPeriod

**Parent Container** [KeyMGeneral](#page-124-1)

**Multiplicity** 1

**EventReporting** *Status:* DRAFT

d

c

c

**riod** d

**Length** d

4

**Link time** –

**Post-build time** –

**Description** Enables (TRUE) or disables (FALSE) the certificate service function of the key

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

133 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-132-1"></span>**[ECUC\_KeyM\_00016] Definition of EcucBooleanParamDef KeyMServiceCertifi-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-132-0"></span>manager. If set to true, the KeyM\_ServiceCertificate{ByCertId}() function has to be

**Pre-compile time** X All Variants

**Type** EcucFloatParamDef

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** KeyMServiceCertificateFunctionEnabled

called accordingly.

**Value Configuration Class**

**cateFunctionEnabled** d

c

c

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

defaultValue = false

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false

defaultValue = false

defaultValue = false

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

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: KeyMGeneral Definition**

134 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

+subContainer

min = 1 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

KeyMGeneral: EcucParamConfContainerDef

<span id="page-134-0"></span>**10.2.3 KeyMCertificate**

<span id="page-134-1"></span>**Container Name** KeyMCertificate

**Description** This container contains the certificate configuration.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[KeyMCertificateElement](#page-148-1) 0..65535 This container contains the certificate element configuration.

135 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[KeyMCertAlgorithmType](#page-135-0) 1 [\[ECUC\\_KeyM\\_00029\]](#page-135-1) [KeyMCertEncodingType](#page-135-2) 0..1 [\[ECUC\\_KeyM\\_00088\]](#page-135-3) [KeyMCertEncodingTypeCustom](#page-136-0) 0..1 [\[ECUC\\_KeyM\\_00089\]](#page-136-1) [KeyMCertFormatType](#page-136-2) 1 [\[ECUC\\_KeyM\\_00028\]](#page-136-3) [KeyMCertificateId](#page-136-4) 1 [\[ECUC\\_KeyM\\_00022\]](#page-136-5) [KeyMCertificateMaxLength](#page-137-0) 1 [\[ECUC\\_KeyM\\_00023\]](#page-137-1) [KeyMCertificateName](#page-137-2) 1 [\[ECUC\\_KeyM\\_00024\]](#page-137-3) [KeyMCertificateStorage](#page-138-0) 1 [\[ECUC\\_KeyM\\_00073\]](#page-138-1) [KeyMCertificateVerifyCallbackNotificationFunc](#page-138-2) 0..1 [\[ECUC\\_KeyM\\_00025\]](#page-138-3) [KeyMCertPublicKeyAlgorithmType](#page-139-0) 0..1 [\[ECUC\\_KeyM\\_00087\]](#page-139-1) [KeyMServiceCertificateCallbackNotificationFunc](#page-139-2) 0..1 [\[ECUC\\_KeyM\\_00026\]](#page-139-3) [KeyMCertCertificateElementRuleRef](#page-140-0) 0..65535 [\[ECUC\\_KeyM\\_00034\]](#page-140-1) [KeyMCertCsmSignatureGenerateJobRef](#page-140-2) 0..1 [\[ECUC\\_KeyM\\_00077\]](#page-140-3) [KeyMCertCsmSignatureVerifyJobRef](#page-140-4) 0..1 [\[ECUC\\_KeyM\\_00030\]](#page-140-5) [KeyMCertCsmSignatureVerifyKeyRef](#page-141-0) 0..1 [\[ECUC\\_KeyM\\_00031\]](#page-141-1) [KeyMCertificateCsmKeyTargetRef](#page-141-2) 0..1 [\[ECUC\\_KeyM\\_00074\]](#page-141-3) [KeyMCertificateNvmBlockRef](#page-142-0) 0..1 [\[ECUC\\_KeyM\\_00075\]](#page-142-1) [KeyMCertPrivateKeyStorageCryptoKeyRef](#page-142-2) 0..1 [\[ECUC\\_KeyM\\_00033\]](#page-142-3) [KeyMCertTimebaseRef](#page-143-0) 0..1 [\[ECUC\\_KeyM\\_00032\]](#page-143-1) [KeyMCertUpperHierarchicalCertRef](#page-143-2) 1 [\[ECUC\\_KeyM\\_00027\]](#page-143-3)

**Parent Container** [KeyM](#page-123-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**[ECUC\_KeyM\_00003] Definition of EcucParamConfContainerDef KeyMCertificate**

<span id="page-135-1"></span>**[ECUC\_KeyM\_00029] Definition of EcucEnumerationParamDef KeyMCertAlgo-**

**Description** Specify the cryptographic algorithm used by the CA to sign this certificate.

**Range** ECC ECC stands for uncompressed keys only. RSA –

**Link time** –

**Post-build time** –

<span id="page-135-3"></span>**[ECUC\_KeyM\_00088] Definition of EcucEnumerationParamDef KeyMCertEncod-**

**Description** Specify in which encoding the certificate will be accepted. If this parameter is not

<span id="page-135-2"></span>present, then the KeyM will try to detect the encoding type in a vendor specific way from the received certificate itself, e.g., if vendor supports only DER encoding and the certificate is in a different encoding type then KeyM will reject it; if a vendor supports two encoding types, they may decide which one it is, depending on the certificate data.

CUSTOM Custom value should be selected by KeyMCert

DER Distinguished Encoding Rules

PEM Privacy Enhanced Mail

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

136 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

EncodingTypeCustom.

<span id="page-135-0"></span>**Pre-compile time** X All Variants

**rithmType** d

**Parameter Name** KeyMCertAlgorithmType

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertEncodingType

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

**ingType** d

**Range**

c

<span id="page-136-1"></span>**[ECUC\_KeyM\_00089] Definition of EcucEnumerationParamDef KeyMCertEncod-**

<span id="page-136-0"></span>**Pre-compile time** X All Variants

dependency: This parameter shall only be present if KeyMCertEncodingType is set to

**Link time** –

**Post-build time** –

<span id="page-136-3"></span>**[ECUC\_KeyM\_00028] Definition of EcucEnumerationParamDef KeyMCertFormat**

<span id="page-136-2"></span>CRL – CVC –

X509 –

**Link time** –

**Post-build time** –

<span id="page-136-5"></span>**[ECUC\_KeyM\_00022] Definition of EcucIntegerParamDef KeyMCertificateId** d

**Description** Identifier of the certificate. The set of configured identifiers shall be consecutive and

5

137 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**ingTypeCustom** d

**Parameter Name** KeyMCertEncodingTypeCustom

**Description** Customer specific encoding types

CUSTOM.

**Description** Specify in which format the certificate will be provided.

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificate](#page-134-1)

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertFormatType **Parent Container** [KeyMCertificate](#page-134-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertificateId **Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 1

**Range** 0 .. 65535

<span id="page-136-4"></span>gapless.

**Value Configuration Class**

**Multiplicity** 0..1

**Range** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Type** d

**Range**

c

4

<span id="page-137-1"></span>**[ECUC\_KeyM\_00023] Definition of EcucIntegerParamDef KeyMCertificateMax**

**Pre-compile time** X All Variants

**Link time** –

<span id="page-137-2"></span>**Post-build time** –

<span id="page-137-3"></span>**[ECUC\_KeyM\_00024] Definition of EcucStringParamDef KeyMCertificateName** d

**Description** Provides a unique name of the certificate for identification. The certificate provisional will reference certificates by this unique name.

**Link time** –

**Post-build time** –

138 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Link time** –

<span id="page-137-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertificateMaxLength

**Description** Specify the maximum length in bytes of the certificate.

**Parent Container** [KeyMCertificate](#page-134-1)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertificateName **Parent Container** [KeyMCertificate](#page-134-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**Length** d

<span id="page-138-1"></span>**[ECUC\_KeyM\_00073] Definition of EcucEnumerationParamDef KeyMCertificate**

<span id="page-138-0"></span>KEYM\_STORAGE\_IN\_CSM – KEYM\_STORAGE\_IN\_NVM –

KEYM\_STORAGE\_IN\_RAM –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-138-3"></span>**[ECUC\_KeyM\_00025] Definition of EcucFunctionNameDef KeyMCertificateVerify**

**Description** This parameter provides the function name for the callback <KeyM\_CertificateVerify

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

139 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-138-2"></span>CallbackNotification>. It indicates if a certificate verification operation was finished and

provides its status. If this parameter is omitted, no callback will be provided.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Storage** d

**Range**

c

c

**Parameter Name** KeyMCertificateStorage **Parent Container** [KeyMCertificate](#page-134-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [KeyMCertificate](#page-134-1)

**Type** EcucFunctionNameDef

**CallbackNotificationFunc** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Description** Specify the storage location of the certificate.

**Parameter Name** KeyMCertificateVerifyCallbackNotificationFunc

<span id="page-139-1"></span>**[ECUC\_KeyM\_00087] Definition of EcucEnumerationParamDef KeyMCertPublic**

**Description** Specify in which format the certificates public key will be provided. If this parameter is

ECC\_COMPRESS\_INFO\_

RSA –

**Link time** –

**Post-build time** –

<span id="page-139-3"></span>**[ECUC\_KeyM\_00026] Definition of EcucFunctionNameDef KeyMServiceCertifi-**

**Description** This parameter provides the function name for the service certificate callback <KeyM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

140 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

FROM\_KEY

**Parameter Name** KeyMServiceCertificateCallbackNotificationFunc

provided.

omitted, KeyMCertAlgorithmType shall be used as default value.

**Pre-compile time** X All Variants

ECC ECC stands for uncompressed keys only.

<span id="page-139-2"></span>ServiceCertificateCallbackNotification>. It indicates if a certificate service operation was finished and provides its status. If this parameter is not set, no callback will be

<span id="page-139-0"></span>–

**KeyAlgorithmType** d

**Range**

c

**Parameter Name** KeyMCertPublicKeyAlgorithmType

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**cateCallbackNotificationFunc** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parent Container** [KeyMCertificate](#page-134-1)

**Type** EcucFunctionNameDef

**Value Configuration Class**

<span id="page-140-1"></span>**[ECUC\_KeyM\_00034] Definition of EcucReferenceDef KeyMCertCertificateEle-**

**Description** Reference to certificate element rules which should be verified within the certification

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-140-3"></span>**[ECUC\_KeyM\_00077] Definition of EcucReferenceDef KeyMCertCsmSignature**

<span id="page-140-2"></span>**Pre-compile time** X All Variants

certificate, e.g. for a certificate signing request (CSR).

<span id="page-140-5"></span>**[ECUC\_KeyM\_00030] Definition of EcucReferenceDef KeyMCertCsmSignature**

<span id="page-140-4"></span>5

141 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Key will be located in RAM if this configuration item is not present.

dependency: This item is only needed if a signature need to be generated for a

**Parameter Name** KeyMCertCertificateElementRuleRef

**Type** Reference to [KeyMCertificateElementRule](#page-154-0)

**Parameter Name** KeyMCertCsmSignatureGenerateJobRef

**Type** Symbolic name reference to CsmJob

**Parameter Name** KeyMCertCsmSignatureVerifyJobRef

**Description** Reference to the CSM job that is used to verify the signature

**Description** Reference to a CSM job to calculate a signature

<span id="page-140-0"></span>validation step.

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..65535

**Scope / Dependency** scope: local

**Parent Container** [KeyMCertificate](#page-134-1)

**Scope / Dependency** scope: local

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**GenerateJobRef** d

**Value Configuration Class**

**VerifyJobRef** d

c

c

**mentRuleRef** d

4

<span id="page-141-1"></span>**[ECUC\_KeyM\_00031] Definition of EcucReferenceDef KeyMCertCsmSignature**

**Description** Reference to the CSM key associated to the CSM signature verify job. The Public Key

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

where the key references to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-141-3"></span>**[ECUC\_KeyM\_00074] Definition of EcucReferenceDef KeyMCertificateCsmKey**

**Description** Defines a reference to the associated CSM key where the certificate shall be stored to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-141-2"></span>The key element has key element id 0.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

142 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-141-0"></span>of this certificate shall be set to the key element (CRYPTO\_KE\_SIGNATURE\_KEY)

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** Symbolic name reference to CsmJob

**Parameter Name** KeyMCertCsmSignatureVerifyKeyRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** KeyMCertificateCsmKeyTargetRef

**Type** Symbolic name reference to CsmKey

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**VerifyKeyRef** d

c

c

**TargetRef** d

4

<span id="page-142-1"></span>**[ECUC\_KeyM\_00075] Definition of EcucReferenceDef KeyMCertificateNvmBlock**

<span id="page-142-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Defines a reference to the NvMblock where the certificate is going to be stored.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** – **Scope / Dependency** dependency: Only necessary if KeyMCertificateStorage is set to KEYM\_STORAGE\_

<span id="page-142-3"></span>**[ECUC\_KeyM\_00033] Definition of EcucReferenceDef KeyMCertPrivateKeyStor-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Key will be located in RAM if this configuration item is not present.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

143 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

dependency: Only necessary if KeyMCertificateStorage is set to KEYM\_STORAGE\_

**Scope / Dependency** scope: local

c

c

c

**Ref** d

IN\_CSM

**Parameter Name** KeyMCertificateNvmBlockRef

**Type** Reference to [KeyMNvmBlock](#page-169-1)

<span id="page-142-2"></span>IN\_NVM

**Parameter Name** KeyMCertPrivateKeyStorageCryptoKeyRef

**Description** Defines a storage location of the private key of a certificate.

**Parent Container** [KeyMCertificate](#page-134-1)

**Type** Reference to [KeyMCryptoKey](#page-161-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**ageCryptoKeyRef** d

<span id="page-143-1"></span>**[ECUC\_KeyM\_00032] Definition of EcucReferenceDef KeyMCertTimebaseRef** d

**Description** This is a reference to an StbM time base to validate the validity period. Alternatively,

**Link time** –

**Post-build time** –

<span id="page-143-3"></span>**[ECUC\_KeyM\_00027] Definition of EcucReferenceDef KeyMCertUpperHierarchi-**

**Description** Identifier of the certificate that is the next higher in the PKI hierarchical structure. The reference points to itself for root certificates.

**Link time** –

<span id="page-143-4"></span>**Post-build time** –

**[ECUC\_KeyM\_00085] Definition of EcucParamConfContainerDef KeyMCertificate**

**Description** The presence of this container defines the custom processing for this certificate.

144 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Parameter Name Multiplicity ECUC ID**

[KeyMCertCsmCustomJobRef](#page-144-0) 1 [\[ECUC\\_KeyM\\_00086\]](#page-144-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to StbMSynchronizedTimeBase

<span id="page-143-0"></span>KeyMCertificateElementVerification with the KeyMCertificateElement of Certificate ValidityPeriodNotBefore or CertificateValidityPeriodNotAfter could be used.

<span id="page-143-2"></span>dependency: Key will be located in RAM if this configuration item is not present.

**Parameter Name** KeyMCertTimebaseRef **Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMCertificate](#page-134-1)

**Multiplicity** 1

**Value Configuration Class**

**CustomService** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertUpperHierarchicalCertRef

**Type** Reference to [KeyMCertificate](#page-134-1)

**Container Name** KeyMCertificateCustomService **Parent Container** [KeyMCertificateElement](#page-148-1)

**Value Configuration Class**

c

c

**calCertRef** d

<span id="page-144-1"></span>**[ECUC\_KeyM\_00086] Definition of EcucReferenceDef KeyMCertCsmCustomJob**

<span id="page-144-0"></span>**Pre-compile time** X All Variants

**Description** Reference to the CSM job that is used to process the custom actions.

**Link time** –

**Post-build time** –

145 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Parameter Name** KeyMCertCsmCustomJobRef **Parent Container** [KeyMCertificateCustomService](#page-143-4)

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**Ref** d

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535 KeyMCertificateId: EcucIntegerParamDef

KeyMCertificateMaxLength: EcucIntegerParamDef

KeyMCertificateVerifyCallbackNotificationFunc: EcucFunctionNameDef

KeyMServiceCertificateCallbackNotificationFunc: EcucFunctionNameDef

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 65535

KeyMCertificateName: EcucStringParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertFormatType: EcucEnumerationParamDef

KeyMCertAlgorithmType: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true KeyMCertCsmSignatureGenerateJobRef: EcucReferenceDef

KeyMCertCsmSignatureVerifyKeyRef: EcucReferenceDef

KeyMCertCsmSignatureVerifyJobRef: EcucReferenceDef

> KeyMCertTimebaseRef: EcucReferenceDef

KeyMCertPrivateKeyStorageCryptoKeyRef: EcucReferenceDef

**Figure 10.3**

146 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+reference

+parameter

+parameter

+reference

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

X509: EcucEnumerationLiteralDef

CRL: EcucEnumerationLiteralDef

RSA: EcucEnumerationLiteralDef ECC: EcucEnumerationLiteralDef

+destination

+destination

+destination

+destination

+destination

CVC: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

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

+reference

+parameter

+parameter

+parameter

+reference

+parameter

KeyMCertificateCsmKeyTargetRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

KeyMCertPublicKeyAlgorithmType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertEncodingType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertEncodingTypeCustom: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4**

147 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyMCertificateElementId: EcucIntegerParamDef

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 65535 symbolicNameValue = true

EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

CertificateVersionNumber: EcucEnumerationLiteralDef CertificateSerialNumber: EcucEnumerationLiteralDef CertificateSignatureAlgorithmID: EcucEnumerationLiteralDef CertificateIssuerName: EcucEnumerationLiteralDef CertificateValidityPeriodNotBefore: EcucEnumerationLiteralDef CertificateValidityPeriodNotAfter: EcucEnumerationLiteralDef CertificateSubjectName: EcucEnumerationLiteralDef

CertificateSubjectPublicKeyInfo\_PublicKeyAlgorithm: EcucEnumerationLiteralDef CertificateSubjectPublicKeyInfo\_SubjectPublicKey: EcucEnumerationLiteralDef

CertificateIssuerUniqueIdentifier: EcucEnumerationLiteralDef CertificateSubjectUniqueIdentifier: EcucEnumerationLiteralDef CertificateExtension: EcucEnumerationLiteralDef CertificateSignatureAlgorithm: EcucEnumerationLiteralDef CertificateSignature: EcucEnumerationLiteralDef

CertificateSubjectAuthorization: EcucEnumerationLiteralDef

RevokedCertificates: EcucEnumerationLiteralDef

upperMultiplicity = 65535 KeyMCertificateElementObjectId:

+parameter

+parameter

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.5: KeyMCertificate Definition**

148 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

+literal

+literal

+literal

+literal

+literal

+literal

+literal

KeyMCertificate: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertUpperHierarchicalCertRef: EcucReferenceDef

+reference

+destination

KeyMCertCertificateElementRuleRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

+reference

KeyMCertificateElementOfStructure: EcucEnumerationParamDef

+parameter

<span id="page-148-0"></span>**10.2.4 KeyMCertificateElement**

<span id="page-148-1"></span>**Container Name** KeyMCertificateElement

**Parent Container** [KeyMCertificate](#page-134-1)

**Element** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**mentHasIteration** d

**Value Configuration Class**

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

**[ECUC\_KeyM\_00035] Definition of EcucParamConfContainerDef KeyMCertificate**

[KeyMCertificateCustomService](#page-143-4) 0..1 The presence of this container defines the custom processing for this certificate.

<span id="page-148-3"></span>**[ECUC\_KeyM\_00040] Definition of EcucBooleanParamDef KeyMCertificateEle-**

**Description** Defines if the certificate element can occur more than one time. If so, the iterator can

**Link time** –

**Post-build time** –

149 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-148-2"></span>be used to retrieve the individual data values of this certificate element.

**Pre-compile time** X All Variants

**Description** This container contains the certificate element configuration.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** KeyMCertificateElementHasIteration

**Parent Container** [KeyMCertificateElement](#page-148-1)

**Type** EcucBooleanParamDef

[KeyMCertificateElementHasIteration](#page-148-2) 1 [\[ECUC\\_KeyM\\_00040\]](#page-148-3) [KeyMCertificateElementId](#page-149-0) 1 [\[ECUC\\_KeyM\\_00036\]](#page-149-1) [KeyMCertificateElementMaxLength](#page-149-2) 1 [\[ECUC\\_KeyM\\_00039\]](#page-149-3) [KeyMCertificateElementObjectId](#page-149-4) 0..1 [\[ECUC\\_KeyM\\_00037\]](#page-149-5) [KeyMCertificateElementObjectType](#page-150-0) 0..1 [\[ECUC\\_KeyM\\_00041\]](#page-150-1) [KeyMCertificateElementOfStructure](#page-150-2) 1 [\[ECUC\\_KeyM\\_00038\]](#page-150-3)

<span id="page-149-1"></span>**[ECUC\_KeyM\_00036] Definition of EcucIntegerParamDef KeyMCertificateEle-**

<span id="page-149-0"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-149-2"></span>**Post-build time** –

<span id="page-149-3"></span>**[ECUC\_KeyM\_00039] Definition of EcucIntegerParamDef KeyMCertificateEle-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-149-5"></span>**[ECUC\_KeyM\_00037] Definition of EcucStringParamDef KeyMCertificateElement**

**Description** This is the object identifier (OID) that is used to identify the certificate element within its

<span id="page-149-4"></span>5

150 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**mentId** d

c

c

**ObjectId** d

**Parameter Name** KeyMCertificateElementId **Parent Container** [KeyMCertificateElement](#page-148-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**mentMaxLength** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Description** Identifier of a certificate element.

**Parameter Name** KeyMCertificateElementMaxLength

**Parameter Name** KeyMCertificateElementObjectId

element structure.

**Parent Container** [KeyMCertificateElement](#page-148-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Parent Container** [KeyMCertificateElement](#page-148-1) **Description** Maximum length in bytes

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-150-1"></span>**[ECUC\_KeyM\_00041] Definition of EcucIntegerParamDef KeyMCertificateEle-**

**Description** Certificate elements are stored in ASN.1 format. In this item the type of ASN.1 TLV can

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This defines in which structure the certificate element is located.

CertificateExtension – CertificateIssuerName – CertificateIssuerUniqueIdentifier – CertificateSerialNumber –

CertificateSignature –

<span id="page-150-2"></span>5

151 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-150-3"></span>**[ECUC\_KeyM\_00038] Definition of EcucEnumerationParamDef KeyMCertificate**

used to read the value.

<span id="page-150-0"></span>be specified (e.g. INTEGER has the value '2'). This can be used to identify only such certificate elements. If the type is different, the element is not included in the search. If KeyMCertificateElementObjectType is not specified, any ASN.1 encoding datatype is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCertificateElementObjectType

**Parameter Name** KeyMCertificateElementOfStructure

**Parent Container** [KeyMCertificateElement](#page-148-1)

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCertificateElement](#page-148-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**ElementOfStructure** d

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**mentObjectType** d

c

c

**Range**

4

–

–

CertificateSignatureAlgorithm – CertificateSignatureAlgorithmID – CertificateSubjectAuthorization – CertificateSubjectName – CertificateSubjectPublicKeyInfo\_

PublicKeyAlgorithm

SubjectPublicKey

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.2.5 KeyMCertificateElementVerification**

**Container Name** KeyMCertificateElementVerification

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**ElementVerification** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Parent Container** [KeyM](#page-123-4)

c

CertificateSubjectPublicKeyInfo\_

CertificateSubjectUniqueIdentifier – CertificateValidityPeriodNotAfter – CertificateValidityPeriodNotBefore – CertificateVersionNumber – RevokedCertificates –

**Link time** –

**Post-build time** –

**[ECUC\_KeyM\_00004] Definition of EcucParamConfContainerDef KeyMCertificate**

**Description** This container defines if and how certificate elements are to be verified.

[KeyMCertificateElementCondition](#page-155-1) 1..\* This container contains the configuration of KeyElement

[KeyMCertificateElementRule](#page-154-0) 1..\* This container contains the configuration of a mode rule which

152 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

AND Argument\_C.

<span id="page-151-1"></span>compare conditions which can be used as arguments for a Key MCertificateElementRule. One KeyMCertificateElement Condition shall contain either one KeyMCertificateElementSwc Callback or one KeyMCertificateElementSwcSRDataElementRef or one KeyMCertificateElementSwcSRDataElementValueRef.

represents a logical expression with KeyMCertificateElement Condition or other KeyMCertificateElementRule as arguments. All arguments are processed with the operator defined by Key MLogicalOperator, for instance: Argument\_A AND Argument\_B

**Pre-compile time** X All Variants

EcucEnumerationLiteralDef KEYM\_EQUALS\_NOT: EcucEnumerationLiteralDef KEYM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef KEYM\_LESS\_THAN: EcucEnumerationLiteralDef

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

c

KeyMCertificateElementVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+parameter

+reference

+subContainer

KeyMCertElementConditionType:

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionValue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.6: KeyMCertificateElementVerification Definition**

153 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

EcucEnumerationParamDef KEYM\_EQUALS:

+literal

+destination

+literal

+literal

+literal

+literal

KeyMCertificateElementVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

KeyMCertificateElementConditionValue: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> KeyMCertificateElementConditionPrimitive: EcucParamConfContainerDef

KeyMCertificateElementConditionCerificateElement: EcucParamConfContainerDef

KeyMCertificateElementConditionSenderReceiver: EcucParamConfContainerDef

KeyMCertificateElementConditionSenderReceiver: EcucInstanceReferenceDef destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

KeyMCertificateElementConditionArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCertificateElementConditionArrayElement: EcucParamConfContainerDef

**Figure 10.7: KeyMCertificateElementVerification Definition**

**[ECUC\_KeyM\_00043] Definition of EcucParamConfContainerDef KeyMCertificate**

154 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

KeyMCertificateElementConditionArrayElementIndex: EcucIntegerParamDef

+parameter

+subContainer

+subContainer

min = 0 max = 65535

<span id="page-153-0"></span>**10.2.6 KeyMCertificateElementRule**

**ElementRule** d

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

destinationType = AUTOSAR-DATA-PROTOTYPE

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

AUTOSAR CP R24-11

KeyMCertificateElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCertificateElementRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

KeyMCertificateElementConditionPrimitiveValue: EcucIntegerParamDef

max = 18446744073709551615

min = 0

+reference

+parameter

KeyMCertificateElementConditionArrayElementValue: EcucIntegerParamDef

max = 18446744073709551615

min = 0

+parameter

**Container Name** KeyMCertificateElementRule **Parent Container** [KeyMCertificateElementVerification](#page-151-1)

**Parameter Name** KeyMLogicalOperator **Parent Container** [KeyMCertificateElementRule](#page-154-0)

**Type** EcucEnumerationParamDef

**Range** KEYM\_AND –

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMArgumentRef

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false

**Parent Container** [KeyMCertificateElementRule](#page-154-0)

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**erator** d

**Description** This container contains the configuration of a mode rule which represents a logical

<span id="page-154-2"></span>**[ECUC\_KeyM\_00057] Definition of EcucEnumerationParamDef KeyMLogicalOp-**

**Description** This parameter specifies the logical operator to be used in the logical expression. If the

**Pre-compile time** X All Variants

KEYM\_OR –

**Link time** –

**Post-build time** –

**Description** This is a choice reference either to a condition or another rule serving as

<span id="page-154-3"></span>sub-expression.

<span id="page-154-4"></span>**[ECUC\_KeyM\_00058] Definition of EcucChoiceReferenceDef KeyMArgumentRef**

**Type** Choice reference to [ [KeyMCertificateElementCondition,](#page-155-1) [KeyMCertificateElementRule](#page-154-0) ]

5

155 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-154-1"></span>expression only consists of a single condition this parameter shall not be used.

**Parameter Name Multiplicity ECUC ID**

[KeyMLogicalOperator](#page-154-1) 0..1 [\[ECUC\\_KeyM\\_00057\]](#page-154-2) [KeyMArgumentRef](#page-154-3) 1..\* [\[ECUC\\_KeyM\\_00058\]](#page-154-4)

<span id="page-154-0"></span>expression with KeyMCertificateElementCondition or other KeyMCertificateElement Rule as arguments. All arguments are processed with the operator defined by Key MLogicalOperator, for instance: Argument\_A AND Argument\_B AND Argument\_C.

KEYM\_AND: EcucEnumerationLiteralDef KEYM\_OR: EcucEnumerationLiteralDef

+literal

+literal

+destination

KeyMCertificateElementCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

+parameter

+reference

+destination

<span id="page-155-0"></span>**10.2.7 KeyMCertificateElementCondition**

**Container Name** KeyMCertificateElementCondition **Parent Container** [KeyMCertificateElementVerification](#page-151-1)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

KeyMLogicalOperator: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMArgumentRef: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.8: KeyMCertificateElementRule Definition**

**[ECUC\_KeyM\_00042] Definition of EcucParamConfContainerDef KeyMCertificate**

**Description** This container contains the configuration of KeyElement compare conditions which can

156 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

SRDataElementValueRef.

[KeyMCertElementConditionType](#page-156-1) 1 [\[ECUC\\_KeyM\\_00044\]](#page-156-2) [KeyMCertificateElementRef](#page-156-3) 0..1 [\[ECUC\\_KeyM\\_00045\]](#page-156-4)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-155-1"></span>be used as arguments for a KeyMCertificateElementRule. One KeyMCertificate ElementCondition shall contain either one KeyMCertificateElementSwcCallback or one KeyMCertificateElementSwcSRDataElementRef or one KeyMCertificateElementSwc

1 This container contains the configuration of a compare value.

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

KeyMCertificateElementRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Multiplicity Configuration Class**

**Value Configuration Class**

**ElementCondition** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Value](#page-159-1)

c

[KeyMCertificateElementCondition](#page-159-1)

c

<span id="page-156-2"></span>**[ECUC\_KeyM\_00044] Definition of EcucEnumerationParamDef KeyMCertEle-**

**Description** This parameter specifies what kind of comparison that is made for the evaluation of the

KEYM\_EQUALS – KEYM\_EQUALS\_NOT – KEYM\_GREATER\_OR\_EQUAL – KEYM\_LESS\_OR\_EQUAL –

KEYM\_LESS\_THAN –

**Link time** –

**Post-build time** –

<span id="page-156-4"></span>**[ECUC\_KeyM\_00045] Definition of EcucReferenceDef KeyMCertificateElement**

<span id="page-156-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_KeyM\_00047] Definition of EcucParamConfContainerDef KeyMCertificate**

157 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**mentConditionType** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**ElementConditionPrimitive** d

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

c

c

**Ref** d

**Parameter Name** KeyMCertElementConditionType **Parent Container** [KeyMCertificateElementCondition](#page-155-1)

**Type** EcucEnumerationParamDef

**Parameter Name** KeyMCertificateElementRef **Parent Container** [KeyMCertificateElementCondition](#page-155-1)

**Type** Reference to [KeyMCertificateElement](#page-148-1)

<span id="page-156-0"></span>**10.2.8 KeyMCertificateElementConditionPrimitive**

**Description** Reference to a certificate element used for the condition.

<span id="page-156-1"></span>mode condition.

<span id="page-157-3"></span>**Container Name** KeyMCertificateElementConditionPrimitive **Parent Container** [KeyMCertificateElementConditionValue](#page-159-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**mentConditionPrimitiveValue** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**ElementConditionArray** d

**Configuration Parameters**

**No Included Parameters**

**Scope / Dependency** scope: local

<span id="page-157-0"></span>**10.2.9 KeyMCertificateElementConditionArray**

**Container Name** KeyMCertificateElementConditionArray **Parent Container** [KeyMCertificateElementConditionValue](#page-159-1)

**Value Configuration Class**

**Description** Primitive compare value

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

c

c

**Description** This container contains the configuration of a primitive compare value.

[KeyMCertificateElementConditionPrimitiveValue](#page-157-1) 1 [\[ECUC\\_KeyM\\_00053\]](#page-157-2)

<span id="page-157-2"></span>**[ECUC\_KeyM\_00053] Definition of EcucIntegerParamDef KeyMCertificateEle-**

<span id="page-157-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-157-4"></span>**Post-build time** –

**[ECUC\_KeyM\_00048] Definition of EcucParamConfContainerDef KeyMCertificate**

158 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** This container contains the configuration of a array compare value.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** KeyMCertificateElementConditionPrimitiveValue **Parent Container** [KeyMCertificateElementConditionPrimitive](#page-157-3)

0..\* This container contains the configuration of a array compare

<span id="page-158-1"></span>value.

**[ECUC\_KeyM\_00054] Definition of EcucParamConfContainerDef KeyMCertificate**

<span id="page-158-3"></span>**[ECUC\_KeyM\_00055] Definition of EcucIntegerParamDef KeyMCertificateEle-**

<span id="page-158-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

159 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Included Containers**

[ArrayElement](#page-158-1)

c

[KeyMCertificateElementCondition](#page-158-1)

**ElementConditionArrayElement** d

**mentConditionArrayElementIndex** d

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

<span id="page-158-0"></span>**10.2.10 KeyMCertificateElementConditionArrayElement**

**Container Name** KeyMCertificateElementConditionArrayElement

**Description** This container contains the configuration of a array compare value.

[KeyMCertificateElementConditionArrayElementIndex](#page-158-2) 1 [\[ECUC\\_KeyM\\_00055\]](#page-158-3) [KeyMCertificateElementConditionArrayElementValue](#page-159-2) 1 [\[ECUC\\_KeyM\\_00056\]](#page-159-3)

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** KeyMCertificateElementConditionArrayElementIndex **Parent Container** [KeyMCertificateElementConditionArrayElement](#page-158-1) **Description** Index to an element of the compare value array.

**Parent Container** [KeyMCertificateElementConditionArray](#page-157-4)

<span id="page-159-3"></span>**[ECUC\_KeyM\_00056] Definition of EcucIntegerParamDef KeyMCertificateEle-**

<span id="page-159-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_KeyM\_00046] Definition of EcucParamConfContainerDef KeyMCertificate**

<span id="page-159-1"></span>value.

value.

**[ECUC\_KeyM\_00049] Definition of EcucParamConfContainerDef KeyMCertificate**

160 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

as a compare value.

0..1 This container contains the configuration of a array compare

0..1 This container contains the configuration of a certificate element

0..1 This container contains the configuration of a primitive compare

0..1 This container contains the configuration of a dynamic compare value in a sender-/receiver interface.

**Parameter Name** KeyMCertificateElementConditionArrayElementValue **Parent Container** [KeyMCertificateElementConditionArrayElement](#page-158-1) **Description** Value of an array element compare value.

<span id="page-159-0"></span>**10.2.11 KeyMCertificateElementConditionCerificateElement**

**Description** This container contains the configuration of a compare value.

**Container Name** KeyMCertificateElementConditionValue **Parent Container** [KeyMCertificateElementCondition](#page-155-1)

**Container Name Multiplicity Scope / Dependency**

**mentConditionArrayElementValue** d

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**ElementConditionValue** d

**Configuration Parameters**

**No Included Parameters**

[KeyMCertificateElementCondition](#page-157-4)

[KeyMCertificateElementCondition](#page-160-1)

[KeyMCertificateElementCondition](#page-157-3)

[KeyMCertificateElementCondition](#page-160-2)

**ElementConditionCerificateElement** d

**Included Containers**

[CerificateElement](#page-160-1)

[SenderReceiver](#page-160-2)

[Array](#page-157-4)

[Primitive](#page-157-3)

c

**Scope / Dependency** scope: local

**Value Configuration Class**

c

<span id="page-160-1"></span>**Container Name** KeyMCertificateElementConditionCerificateElement

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [KeyMCertificateElementConditionCerificateElement](#page-160-1)

<span id="page-160-0"></span>**10.2.12 KeyMCertificateElementConditionSenderReceiver**

**Container Name** KeyMCertificateElementConditionSenderReceiver

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [KeyMCertificateElementConditionValue](#page-159-1)

**Description** Reference to another certificate element.

**Type** Reference to [KeyMCertificateElement](#page-148-1)

[KeyMCertificateElementRef](#page-160-3) 1 [\[ECUC\\_KeyM\\_00051\]](#page-160-4)

**Description** This container contains the configuration of a certificate element as a compare value.

<span id="page-160-4"></span>**[ECUC\_KeyM\_00051] Definition of EcucReferenceDef KeyMCertificateElement**

<span id="page-160-3"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-160-2"></span>**Post-build time** –

**[ECUC\_KeyM\_00050] Definition of EcucParamConfContainerDef KeyMCertificate**

161 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Description** This container contains the configuration of a dynamic compare value in a sender-/receiver interface.

[KeyMCertificateElementConditionSenderReceiver](#page-161-2) 1 [\[ECUC\\_KeyM\\_00052\]](#page-161-3)

**Parent Container** [KeyMCertificateElementConditionValue](#page-159-1)

**Parameter Name** KeyMCertificateElementRef

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**ElementConditionSenderReceiver** d

c

c

**Ref** d

<span id="page-161-3"></span>**[ECUC\_KeyM\_00052] Definition of EcucInstanceReferenceDef KeyMCertificate**

**Description** This parameter references a mode in a particular mode request port of a software component that is used for the condition.

**Link time** –

<span id="page-161-1"></span>**Post-build time** –

**[ECUC\_KeyM\_00005] Definition of EcucParamConfContainerDef KeyMCrypto**

162 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-161-2"></span>ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

**Pre-compile time** X All Variants

c

c

**Key** d

**ElementConditionSenderReceiver** d

**Multiplicity** 1

**Post-Build Variant Value** false

<span id="page-161-0"></span>**10.2.13 KeyMCryptoKey**

**Scope / Dependency** scope: local

**Container Name** KeyMCryptoKey

**Parent Container** [KeyM](#page-123-4)

**Configuration Parameters**

**Included Parameters**

**Value Configuration Class**

**Parameter Name** KeyMCertificateElementConditionSenderReceiver **Parent Container** [KeyMCertificateElementConditionSenderReceiver](#page-160-2)

**Type** Instance reference to AUTOSAR-DATA-PROTOTYPE context:

PORT-PROTOTYPE

**Description** This container contains the crypto keys that can be updated.

**Parameter Name Multiplicity ECUC ID**

[KeyMCryptoCsmVerifyJobType](#page-162-0) 0..1 [\[ECUC\\_KeyM\\_00067\]](#page-162-1) [KeyMCryptoKeyCryptoProps](#page-162-2) 0..1 [\[ECUC\\_KeyM\\_00069\]](#page-162-3) [KeyMCryptoKeyGenerationInfo](#page-163-0) 0..1 [\[ECUC\\_KeyM\\_00068\]](#page-163-1) [KeyMCryptoKeyGenerationType](#page-163-2) 1 [\[ECUC\\_KeyM\\_00061\]](#page-163-3) [KeyMCryptoKeyId](#page-164-0) 1 [\[ECUC\\_KeyM\\_00059\]](#page-164-1) [KeyMCryptoKeyMaxLength](#page-164-2) 1 [\[ECUC\\_KeyM\\_00060\]](#page-164-3) [KeyMCryptoKeyName](#page-165-0) 1 [\[ECUC\\_KeyM\\_00062\]](#page-165-1) [KeyMCryptoKeyStorage](#page-165-2) 1 [\[ECUC\\_KeyM\\_00063\]](#page-165-3) [KeyMCryptoKeyCsmKeySourceDeriveRef](#page-165-4) 0..1 [\[ECUC\\_KeyM\\_00064\]](#page-165-5) [KeyMCryptoKeyCsmKeyTargetRef](#page-166-0) 1 [\[ECUC\\_KeyM\\_00065\]](#page-166-1) [KeyMCryptoKeyCsmVerifyJobRef](#page-166-2) 0..1 [\[ECUC\\_KeyM\\_00066\]](#page-166-3) [KeyMCryptoKeyNvmBlockRef](#page-167-0) 0..1 [\[ECUC\\_KeyM\\_00076\]](#page-167-1)

<span id="page-162-1"></span>**[ECUC\_KeyM\_00067] Definition of EcucEnumerationParamDef KeyMCryptoCsm**

**Description** Specifies what type of function for key verification operation is used.

<span id="page-162-0"></span>KEYM\_VERIFY\_AEADDECRYPT – KEYM\_VERIFY\_AEADENCRYPT – KEYM\_VERIFY\_DECRYPT – KEYM\_VERIFY\_ENCRYPT – KEYM\_VERIFY\_MACGENERATE –

KEYM\_VERIFY\_MACVERIFY –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

MCryptoKeyVerifyFunctionEnabled is set to TRUE.

<span id="page-162-3"></span>**[ECUC\_KeyM\_00069] Definition of EcucStringParamDef KeyMCryptoKeyCrypto**

**Description** If set, it will provide additional hints to the crypto key that is used by KeyM to identify the

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

163 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

dependency: This parameter is only needed if KeymGeneral/KeyMCryptoKey/Key

<span id="page-162-2"></span>key. Typical approach is to set the value to the SHE-Slot ID where the key was placed to. If present, the KeyM will take the information and identify the key by its slot ID. The slot information will be extracted from the corresponding field of the M1M2M3 data.

**No Included Containers**

**VerifyJobType** d

**Parameter Name** KeyMCryptoCsmVerifyJobType

**Type** EcucEnumerationParamDef

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyCryptoProps

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

c

**Props** d

4

<span id="page-163-1"></span>**[ECUC\_KeyM\_00068] Definition of EcucStringParamDef KeyMCryptoKeyGenera-**

**Description** This data may contain static data for key derivation. If a key is configured to be derived

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-163-3"></span>**[ECUC\_KeyM\_00061] Definition of EcucEnumerationParamDef KeyMCryptoKey**

**Description** Specifies how the CryptoKey will be generated. If it is derived from another key or simply stored with KeyElementSet.

<span id="page-163-2"></span>KEYM\_STORED\_KEY –

**Link time** –

**Post-build time** –

5

164 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

<span id="page-163-0"></span>from another key and this configuration item is set, the data will be added as salt.

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

c

**tionInfo** d

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyGenerationInfo

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** KeyMCryptoKeyGenerationType

**Type** EcucEnumerationParamDef

**Range** KEYM\_DERIVED\_KEY –

**Value Configuration Class**

**GenerationType** d

**Pre-compile time** X All Variants

4

<span id="page-164-1"></span>**[ECUC\_KeyM\_00059] Definition of EcucIntegerParamDef KeyMCryptoKeyId** d

**Description** Identifier of the crypto key. The set of configured identifiers shall be consecutive and

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-164-2"></span>**Post-build time** –

<span id="page-164-3"></span>**[ECUC\_KeyM\_00060] Definition of EcucIntegerParamDef KeyMCryptoKeyMax**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

165 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyId **Parent Container** [KeyMCryptoKey](#page-161-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyMaxLength

**Description** The maximum size in bytes of a CryptoKey.

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-164-0"></span>gapless.

c

c

c

**Length** d

<span id="page-165-1"></span>**[ECUC\_KeyM\_00062] Definition of EcucStringParamDef KeyMCryptoKeyName** d

**Description** Provides a unique name of the key for identification. The key master will reference keys

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-165-2"></span>KEYM\_STORAGE\_IN\_CSM – KEYM\_STORAGE\_IN\_NVM –

KEYM\_STORAGE\_IN\_RAM –

**Link time** –

**Post-build time** –

<span id="page-165-5"></span>**[ECUC\_KeyM\_00064] Definition of EcucReferenceDef KeyMCryptoKeyCsmKey**

**Description** Defines a reference to the associated CSM key that is used as source for the key

<span id="page-165-4"></span>5

166 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

<span id="page-165-3"></span>**[ECUC\_KeyM\_00063] Definition of EcucEnumerationParamDef KeyMCryptoKey**

<span id="page-165-0"></span>by this unique key name.

**Parameter Name** KeyMCryptoKeyName **Parent Container** [KeyMCryptoKey](#page-161-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyStorage **Parent Container** [KeyMCryptoKey](#page-161-1)

**Type** EcucEnumerationParamDef

**Description** Specify the storage location of the certificate.

**Parameter Name** KeyMCryptoKeyCsmKeySourceDeriveRef

**Type** Symbolic name reference to CsmKey

derivation of this key.

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Value Configuration Class**

**SourceDeriveRef** d

**Value Configuration Class**

c

**Storage** d

**Range**

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-166-1"></span>**[ECUC\_KeyM\_00065] Definition of EcucReferenceDef KeyMCryptoKeyCsmKey**

<span id="page-166-0"></span>**Pre-compile time** X All Variants

dependency: Only needed if KeyMCryptoKeyGenerationType is set to KEYM\_

**Description** Defines a reference to the associated CSM key that shall be generated.

**Link time** –

**Post-build time** –

<span id="page-166-3"></span>**[ECUC\_KeyM\_00066] Definition of EcucReferenceDef KeyMCryptoKeyCsmVerify**

**Description** Defines the crypto job that the key verify function can use for verification of a certain

**Link time** –

**Post-build time** –

5

167 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

DERIVED\_KEY

**Parameter Name** KeyMCryptoKeyCsmKeyTargetRef

**Type** Symbolic name reference to CsmKey

**Parameter Name** KeyMCryptoKeyCsmVerifyJobRef

<span id="page-166-2"></span>key.

**Type** Symbolic name reference to CsmJob

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

DERIVED\_KEY

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only needed if KeyMCryptoKeyGenerationType is set to KEYM\_

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**JobRef** d

**TargetRef** d

4

<span id="page-167-1"></span>**[ECUC\_KeyM\_00076] Definition of EcucReferenceDef KeyMCryptoKeyNvmBlock**

<span id="page-167-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only necessary if KeyMCryptoKeyStorage is set to KEYM\_STORAGE\_

**Link time** – **Post-build time** –

**Description** Defines a reference to the NvM block where the key is going to be stored.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

168 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Scope / Dependency** scope: local

**Parameter Name** KeyMCryptoKeyNvmBlockRef

**Type** Reference to [KeyMNvmBlock](#page-169-1)

IN\_NVM

**Parent Container** [KeyMCryptoKey](#page-161-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

KeyMCryptoKeyMaxLength: EcucIntegerParamDef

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

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+destination

+destination

+destination

+literal

+literal

+literal

+literal

+literal

+parameter

+destination

lowerMultiplicity = 0 upperMultiplicity = 65535

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

min = 1 max = 4294967295

KeyMCryptoKey: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

KeyMCryptoKeyId: EcucIntegerParamDef

KeyMCryptoKeyGenerationType: EcucEnumerationParamDef

KeyMCryptoKeyStorage: EcucEnumerationParamDef

KeyMCryptoKeyCsmKeySourceDeriveRef: EcucReferenceDef requiresSymbolicNameValue = true

KeyMCryptoKeyCsmKeyTargetRef: EcucReferenceDef

KeyMCryptoKeyCsmVerifyJobRef: EcucReferenceDef

KeyMCryptoCsmVerifyJobType: EcucEnumerationParamDef

KeyMCryptoKeyGenerationInfo: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCryptoKeyNvmBlockRef: EcucReferenceDef

**Figure 10.9: KeyMCryptoKey Definition**

169 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

KeyMCryptoKeyName: EcucStringParamDef

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+reference

+reference

+reference

<span id="page-169-0"></span>**10.2.14 KeyMNvmBlock**

**Container Name** KeyMNvmBlock

**Parameter Name** KeyMNvmBlockWriteDelayed

**Parent Container** [KeyMNvmBlock](#page-169-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Range** 0 .. 65535

**Parent Container** [KeyM](#page-123-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

**Delayed** d

**[ECUC\_KeyM\_00070] Definition of EcucParamConfContainerDef KeyMNvmBlock**

**Description** Configuration of optional usage of Nvm in case the KeyM module requires non volatile

<span id="page-169-3"></span>**[ECUC\_KeyM\_00072] Definition of EcucIntegerParamDef KeyMNvmBlockWrite**

**Description** This is the delay time in ms to write a key to NVM after it has been updated. A value of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

delay timer shall be stopped.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

170 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

<span id="page-169-2"></span>0 means, that the key is written immediately after it has been updated. If several keys are update that are assigned to the same container, the first delay time expiration shall be used. All keys that have been updated during that time shall be updated and its

**Parameter Name Multiplicity ECUC ID**

[KeyMNvmBlockWriteDelayed](#page-169-2) 1 [\[ECUC\\_KeyM\\_00072\]](#page-169-3) [KeyMNvmBlockDescriptorRef](#page-170-1) 0..1 [\[ECUC\\_KeyM\\_00071\]](#page-170-2)

<span id="page-169-1"></span>memory in the Ecu to store information (e.g. crypto keys or certificates).

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 (from Nvm)

<span id="page-170-2"></span>**[ECUC\_KeyM\_00071] Definition of EcucReferenceDef KeyMNvmBlockDescriptor**

<span id="page-170-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to the Nvm block description in the Nvm module configuration.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

KeyMNvmBlockDescriptorRef: EcucReferenceDef requiresSymbolicNameValue = true

+destination +reference

KeyMNvmBlockWriteDelayed: EcucIntegerParamDef

**Figure 10.10: KeyMNvmBlock Definition**

**[ECUC\_KeyM\_00079] Definition of EcucParamConfContainerDef KeyMSecurity**

171 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Parameter Name** KeyMNvmBlockDescriptorRef

**Type** Symbolic name reference to NvMBlockDescriptor

**Parent Container** [KeyMNvmBlock](#page-169-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

KeyMNvmBlock: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65535

<span id="page-170-0"></span>**10.2.15 KeyMSecurityEventRefs**

**EventRefs**

d

*Status:* DRAFT

+container

KeyM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Multiplicity Configuration Class**

**Value Configuration Class**

**Ref** d

c

**Container Name** KeyMSecurityEventRefs

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_CERT\\_INTERMEDIATE\\_INST\\_REQ](#page-171-1) 0..1 [\[ECUC\\_KeyM\\_00082\]](#page-171-2) [SEV\\_CERT\\_INTERMEDIATE\\_UPD\\_REQ](#page-172-0) 0..1 [\[ECUC\\_KeyM\\_00083\]](#page-172-1) [SEV\\_CERT\\_ROOT\\_INST\\_REQ](#page-172-2) 0..1 [\[ECUC\\_KeyM\\_00080\]](#page-172-3) [SEV\\_CERT\\_ROOT\\_UPD\\_REQ](#page-173-0) 0..1 [\[ECUC\\_KeyM\\_00081\]](#page-173-1) [SEV\\_CERT\\_VERIF\\_FAILED](#page-173-2) 0..1 [\[ECUC\\_KeyM\\_00084\]](#page-173-3)

<span id="page-171-2"></span>**[ECUC\_KeyM\_00082] Definition of EcucReferenceDef SEV\_CERT\_INTERMEDI-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

172 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_CERT\_INTERMEDIATE\_INST\_REQ

**Description** Attempt to install an intermediate certificate.

**Type** Symbolic name reference to IdsMEvent

<span id="page-171-1"></span>**Tags:** atp.Status=draft

**Parent Container** [KeyMSecurityEventRefs](#page-171-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-171-0"></span>that the KeyM module shall report to the IdsM in case the coresponding security related event occurs (and if KeyMEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**Parent Container** [KeyMGeneral](#page-124-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ATE\_INST\_REQ** *Status:* DRAFT

c

d

c

<span id="page-172-1"></span>**[ECUC\_KeyM\_00083] Definition of EcucReferenceDef SEV\_CERT\_INTERMEDI-**

<span id="page-172-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-172-3"></span>**[ECUC\_KeyM\_00080] Definition of EcucReferenceDef SEV\_CERT\_ROOT\_INST\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

173 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Parameter Name** SEV\_CERT\_INTERMEDIATE\_UPD\_REQ

**Type** Symbolic name reference to IdsMEvent

**Description** Attempt to update an existing intermediate certificate. **Tags:** atp.Status=draft

**Parent Container** [KeyMSecurityEventRefs](#page-171-0)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_CERT\_ROOT\_INST\_REQ **Parent Container** [KeyMSecurityEventRefs](#page-171-0)

**Description** Attempt to install a root certificate.

**Type** Symbolic name reference to IdsMEvent

<span id="page-172-2"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**ATE\_UPD\_REQ** *Status:* DRAFT

d

c

d

c

**REQ**

*Status:* DRAFT

<span id="page-173-1"></span>**[ECUC\_KeyM\_00081] Definition of EcucReferenceDef SEV\_CERT\_ROOT\_UPD\_**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A request to verify a certificate against a certificate chain was not successful.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

174 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-173-2"></span>**Tags:** atp.Status=draft

<span id="page-173-3"></span>**[ECUC\_KeyM\_00084] Definition of EcucReferenceDef SEV\_CERT\_VERIF\_**

**REQ**

d

c

d

c

**FAILED**

*Status:* DRAFT

*Status:* DRAFT

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_CERT\_VERIF\_FAILED **Parent Container** [KeyMSecurityEventRefs](#page-171-0)

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** SEV\_CERT\_ROOT\_UPD\_REQ **Parent Container** [KeyMSecurityEventRefs](#page-171-0)

**Description** Attempt to update an existing root certificate.

**Type** Symbolic name reference to IdsMEvent

<span id="page-173-0"></span>**Tags:** atp.Status=draft

KeyMGeneral: EcucParamConfContainerDef

KeyMEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+reference

<span id="page-174-0"></span>**10.3 Published Information**

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

environment. It thus contains version and manufacturer information.

SEV\_CERT\_ROOT\_INST\_REQ: EcucReferenceDef

SEV\_CERT\_ROOT\_UPD\_REQ: EcucReferenceDef

+reference +destination

SEV\_CERT\_INTERMEDIATE\_INST\_REQ: EcucReferenceDef

SEV\_CERT\_INTERMEDIATE\_UPD\_REQ: EcucReferenceDef

SEV\_CERT\_VERIF\_FAILED: EcucReferenceDef

**Figure 10.11: KeyMSecurityEventRefs Definition**

For details refer to the chapter 10.3 'Published Information' in SWS\_BSWGeneral.

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW

175 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

KeyMSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

(from IdsM)

+destination

+destination

+destination

+destination

<span id="page-175-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* [SRS\\_CryptoStack\\_00003,](#page-16-11) [SRS\\_CryptoStack\\_00006,](#page-16-12) [SRS\\_Cryp-](#page-16-13)

176 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[toStack\\_00008,](#page-16-13) [SRS\\_CryptoStack\\_00009,](#page-16-14) [SRS\\_CryptoStack\\_00014,](#page-17-8) [SRS\\_CryptoStack\\_00015,](#page-17-9) [SRS\\_CryptoStack\\_00019,](#page-17-10) [SRS\\_Cryp](#page-17-11)[toStack\\_00020,](#page-17-11) [SRS\\_CryptoStack\\_00021,](#page-17-12) [SRS\\_CryptoStack\\_00024,](#page-17-13) [SRS\\_CryptoStack\\_00026,](#page-17-14) [SRS\\_CryptoStack\\_00034,](#page-17-15) [SRS\\_Cryp](#page-17-16)[toStack\\_00036,](#page-17-16) [SRS\\_CryptoStack\\_00075,](#page-18-6) [SRS\\_CryptoStack\\_00076,](#page-18-7) [SRS\\_CryptoStack\\_00079,](#page-18-8) [SRS\\_CryptoStack\\_00081,](#page-18-9) [SRS\\_Cryp](#page-18-10)[toStack\\_00082,](#page-18-10) [SRS\\_CryptoStack\\_00084,](#page-18-11) [SRS\\_CryptoStack\\_00088,](#page-18-12) [SRS\\_CryptoStack\\_00089,](#page-18-13) [SRS\\_CryptoStack\\_00095,](#page-18-14) [SRS\\_Cryp](#page-19-6)[toStack\\_00097,](#page-19-6) [SRS\\_CryptoStack\\_00098,](#page-19-7) [SRS\\_CryptoStack\\_00102,](#page-19-8) [SRS\\_CryptoStack\\_00104,](#page-19-9) [SRS\\_CryptoStack\\_00122,](#page-21-5) [SRS\\_Cryp](#page-21-6)[toStack\\_00123,](#page-21-6) [SRS\\_CryptoStack\\_00124,](#page-21-7) [SRS\\_BSW\\_00005,](#page-13-7) [SRS\\_-](#page-13-8) [BSW\\_00161,](#page-13-8) [SRS\\_BSW\\_00162,](#page-13-9) [SRS\\_BSW\\_00168,](#page-13-10) [SRS\\_BSW\\_00336,](#page-14-13) [SRS\\_BSW\\_00351,](#page-14-14) [SRS\\_BSW\\_00375,](#page-14-15) [SRS\\_BSW\\_00406,](#page-14-16) [SRS\\_BSW\\_-](#page-15-2) [00413,](#page-15-2) [SRS\\_BSW\\_00416,](#page-15-3) [SRS\\_BSW\\_00417,](#page-15-4) [SRS\\_BSW\\_00419,](#page-15-5) [SRS\\_BSW\\_00422,](#page-15-6) [SRS\\_BSW\\_00425,](#page-15-7) [SRS\\_BSW\\_00432,](#page-15-8) [SRS\\_BSW\\_-](#page-15-9) [00448,](#page-15-9) [SRS\\_BSW\\_00449,](#page-15-10) [SRS\\_BSW\\_00452,](#page-15-11) [SRS\\_BSW\\_00453,](#page-15-12) [SRS\\_BSW\\_00454,](#page-15-13) [SRS\\_BSW\\_00456,](#page-15-14) [SRS\\_BSW\\_00458,](#page-15-15) [SRS\\_BSW\\_-](#page-15-16) [00459,](#page-15-16) [SRS\\_BSW\\_00461,](#page-15-17) [SRS\\_BSW\\_00462,](#page-15-18) [SRS\\_BSW\\_00466,](#page-15-19) [SRS\\_BSW\\_00469,](#page-15-20) [SRS\\_BSW\\_00470,](#page-15-21) [SRS\\_BSW\\_00471,](#page-16-15) [SRS\\_BSW\\_-](#page-16-16) [00472,](#page-16-16) [SRS\\_BSW\\_00479,](#page-16-17) [SRS\\_BSW\\_00481,](#page-16-18) [SRS\\_BSW\\_00483](#page-16-19)

<span id="page-175-1"></span>**[SWS\_KeyM\_00174]**

<span id="page-176-0"></span>**B History of Specification Items**

appear as hyperlinks in the document.

**TOSAR R22-11.**

**Number Heading**

**Number Heading**

[\[SWS\\_KeyM\\_00182\]](#page-61-1) [\[SWS\\_KeyM\\_00731\]](#page-31-0)

[\[SWS\\_KeyM\\_00027\]](#page-33-0)

[\[SWS\\_KeyM\\_00083\]](#page-101-1)

[\[SWS\\_KeyM\\_00117\]](#page-65-2)

[\[SWS\\_KeyM\\_00147\]](#page-91-1)

<span id="page-176-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-176-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_KeyM\\_00054\]](#page-57-1) Definition of API function KeyM\_Verify

Notification>

[\[SWS\\_KeyM\\_00172\]](#page-38-0) Security events for KeyM

Please note that the lists in this chapter also include specification items that have been removed from the specification in a later version. These specification items do not

<span id="page-176-1"></span>**B.1 Specification Item History of this document compared to AU-**

**Table B.1: Added Specification Items in R23-11**

[\[SWS\\_KeyM\\_91021\]](#page-111-2) Definition of ClientServerInterface KeyMCryptoKeyNotification

[\[SWS\\_KeyM\\_00038\]](#page-93-3) Definition of ImplementationDataType KeyM\_StartType

[\[SWS\\_KeyM\\_00056\]](#page-59-2) Definition of API function KeyM\_ServiceCertificate [\[SWS\\_KeyM\\_00058\]](#page-65-1) Definition of API function KeyM\_GetCertificate

[\[SWS\\_KeyM\\_00078\]](#page-80-2) Definition of optional interfaces in module KeyM

[\[SWS\\_KeyM\\_00084\]](#page-103-1) Definition of ClientServerInterface KeyMCryptoKey

[\[SWS\\_KeyM\\_00039\]](#page-95-1) Definition of ImplementationDataType KeyM\_ServiceCertificateType

[\[SWS\\_KeyM\\_00072\]](#page-87-1) Definition of configurable interface KeyM\_KH\_ServiceCertificate

[\[SWS\\_KeyM\\_00082\]](#page-99-4) Definition of ClientServerInterface KeyMCertificate\_{KeyMCertificate}

MCertificate}\_{KeyMCertificateElement}

[\[SWS\\_KeyM\\_00159\]](#page-107-1) Definition of ClientServerInterface KeyMVerifyCertificateNotification

5

177 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Definition of ClientServerInterface KeyMCertificateElement\_{Key

Definition of configurable interface <KeyM\_ServiceCertificateCallback

4

[\[SWS\\_KeyM\\_91003\]](#page-96-3) Definition of ImplementationDataType KeyM\_CertificateStatusType

[\[SWS\\_KeyM\\_91017\]](#page-109-1) Definition of ClientServerInterface KeyMServiceCertificateByCertId [\[SWS\\_KeyM\\_91018\]](#page-111-5) Definition of ClientServerInterface KeyMServiceCertificateNotification

**Table B.2: Changed Specification Items in R23-11**

<span id="page-177-1"></span>**B.2 Specification Item History of this document compared to AU-**

[\[SWS\\_KeyM\\_00303\]](#page-38-1) Security event context data definition: SEV\_CERT\_ROOT\_INST\_REQ [\[SWS\\_KeyM\\_00304\]](#page-38-2) Security event context data definition: SEV\_CERT\_ROOT\_UPD\_REQ

[\[SWS\\_KeyM\\_00307\]](#page-40-2) Security event context data definition: SEV\_CERT\_VERIF\_FAILED

**Table B.3: Added Specification Items in R24-11**

178 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

Security event context data definition: SEV\_CERT\_INTERMEDIATE\_INST\_

Security event context data definition: SEV\_CERT\_INTERMEDIATE\_UPD\_

[\[SWS\\_KeyM\\_91008\]](#page-98-3) Definition of ImplementationDataType KeyM\_ResultType [\[SWS\\_KeyM\\_91010\]](#page-108-7) Definition of ClientServerInterface KeyMServiceCertificate [\[SWS\\_KeyM\\_91016\]](#page-60-3) Definition of API function KeyM\_ServiceCertificateByCertId

**Number Heading**

<span id="page-177-0"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-177-2"></span>**B.2.1 Added Specification Items in R24-11**

REQ

REQ

**TOSAR R23-11.**

**Number Heading**

[\[SWS\\_KeyM\\_00305\]](#page-39-0)

[\[SWS\\_KeyM\\_00306\]](#page-39-1)

[SWS\_KeyM\_00173] [\[SWS\\_KeyM\\_00181\]](#page-62-2)

none

<span id="page-178-0"></span>**B.2.2 Changed Specification Items in R24-11**

[\[SWS\\_KeyM\\_00172\]](#page-38-0) Security events for KeyM

<span id="page-178-1"></span>**B.2.3 Deleted Specification Items in R24-11**

**Number Heading**

[SWS\_KeyM\_00173]

[\[ECUC\\_KeyM\\_00074\]](#page-141-3) Definition of EcucReferenceDef KeyMCertificateCsmKeyTargetRef

[\[SWS\\_KeyM\\_91009\]](#page-116-3) Definition of Port KeyMServiceCertificate provided by module KeyM

[\[SWS\\_KeyM\\_91017\]](#page-109-1) Definition of ClientServerInterface KeyMServiceCertificateByCertId

**Table B.4: Changed Specification Items in R24-11**

**Table B.5: Deleted Specification Items in R24-11**

179 of 179 Document ID 907: AUTOSAR\_CP\_SWS\_KeyManager

[\[SWS\\_KeyM\\_00078\]](#page-80-2) Definition of optional interfaces requested by module KeyM

[\[SWS\\_KeyM\\_00160\]](#page-113-2) Definition of Port KeyMCertificate provided by module KeyM

[\[SWS\\_KeyM\\_91010\]](#page-108-7) Definition of ClientServerInterface KeyMServiceCertificate

[\[SWS\\_KeyM\\_00082\]](#page-99-4) Definition of ClientServerInterface KeyMCertificate

**Number Heading**

[\[SWS\\_KeyM\\_00009\]](#page-24-2)

[\[SWS\\_KeyM\\_00174\]](#page-175-1)