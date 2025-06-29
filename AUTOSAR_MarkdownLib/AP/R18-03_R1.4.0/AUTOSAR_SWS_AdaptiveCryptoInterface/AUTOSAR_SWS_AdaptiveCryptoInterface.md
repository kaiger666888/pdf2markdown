• Crypto API introduced at previous release is renamed to Modeled API,

• Added specification of additional Direct Crypto API (chapter 9)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

chapter 7 is updated

• Initial release

**Document Title** Specification of Crypto Interface

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 883

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

1 of 412

for Adaptive Platform

AUTOSAR AP Release 18-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 412

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Introduction and functional overview](#page-27-0) 28

[2 Acronyms and Abbreviations](#page-28-0) 29

[3 Related documentation](#page-29-0) 30

[4 Constraints and assumptions](#page-30-0) 31

[5 Dependencies to other functional clusters](#page-31-0) 32

[6 Requirements Tracing](#page-32-0) 33

[7 Functional specification](#page-49-0) 50

[8 Modeled API specification](#page-54-0) 55

[8.1 Modeled API C++ language binding](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [8.1.1 API Header files](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.1.1.1 CryptoNeed header files](#page-55-0) . . . . . . . . . . . . . . . . 56 [8.1.1.2 Common header files](#page-55-1) . . . . . . . . . . . . . . . . . 56 [8.1.2 API Reference](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.1.2.1 Common API](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . 58 [8.1.2.2 CryptoNeed API](#page-68-0) . . . . . . . . . . . . . . . . . . . . 69

[8.2 Modeled API Client Server Interfaces](#page-69-0) . . . . . . . . . . . . . . . . . . . 70

[9.1 Cryptographic Primitives Naming Convention](#page-82-1) . . . . . . . . . . . . . . 83 [9.2 ara Namespace Reference](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . 86 [9.2.1 Detailed Description](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . 86 [9.3 ara::crypto Namespace Reference](#page-85-2) . . . . . . . . . . . . . . . . . . . . 86 [9.3.1 Detailed Description](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . 87 [9.3.2 Typedef Documentation](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [9.3.2.1 ActorUID\\_t](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . 88 [9.3.2.2 CryptoProviderUID\\_t](#page-87-2) . . . . . . . . . . . . . . . . . . 88 [9.3.2.3 LogicalSlotUID\\_t](#page-87-3) . . . . . . . . . . . . . . . . . . . . 88 [9.3.2.4 CryptoAlgId\\_t](#page-87-4) . . . . . . . . . . . . . . . . . . . . . . 88

[9 Direct API specification](#page-82-0) 83

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[7.1 Architectural concepts](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.2 Integration of Adaptive Application and Crypto Stack](#page-50-0) . . . . . . . . . . 51 [7.2.1 Process isolation](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.2.2 Hardware isolation](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.3 Supported algorithms](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[4.1 Limitations](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.2 Applicability to car domains](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31

[3.1 Input documents](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.2 Related standards and norms](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . 30 [3.3 Related specification](#page-29-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

**Table of Contents**

3 of 412

AUTOSAR AP Release 18-03

[9.3.2.5 AllowedUsageFlags\\_t](#page-87-5) . . . . . . . . . . . . . . . . . 88 [9.3.2.6 GUID\\_t](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.3.2.7 byte\\_t](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [9.3.2.8 ReadWriteMemRegion](#page-88-2) . . . . . . . . . . . . . . . . . 89 [9.3.2.9 WritableMemRegion](#page-88-3) . . . . . . . . . . . . . . . . . . 89 [9.3.2.10 ReadOnlyMemRegion](#page-88-4) . . . . . . . . . . . . . . . . . 89 [9.3.3 Enumeration Type Documentation](#page-88-5) . . . . . . . . . . . . . . . 89 [9.3.3.1 CryptoObjectType](#page-88-6) . . . . . . . . . . . . . . . . . . . 89 [9.3.3.2 ErrorDomain](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . 90 [9.3.4 Function Documentation](#page-89-1) . . . . . . . . . . . . . . . . . . . . 90 [9.3.4.1 operator==\(const COUID &lhs, const COUID &rhs\)](#page-89-2) . 90 9.3.4.2 operator<[\(const COUID &lhs, const COUID &rhs\)](#page-90-0) . 91 9.3.4.3 operator>[\(const COUID &lhs, const COUID &rhs\)](#page-90-1) . 91 [9.3.4.4 operator"!=\(const COUID &lhs, const COUID &rhs\)](#page-90-2) . 91 9.3.4.5 operator<[=\(const COUID &lhs, const COUID &rhs\)](#page-90-3) . 91 9.3.4.6 operator>[=\(const COUID &lhs, const COUID &rhs\)](#page-91-0) . 92 [9.3.4.7 operator==\(const UUID &lhs, const UUID &rhs\)](#page-91-1) . . . 92 9.3.4.8 operator<[\(const UUID &lhs, const UUID &rhs\)](#page-91-2) . . . 92 9.3.4.9 operator>[\(const UUID &lhs, const UUID &rhs\)](#page-91-3) . . . 92 [9.3.4.10 operator"!=\(const UUID &lhs, const UUID &rhs\)](#page-92-0) . . . 93 9.3.4.11 operator<[=\(const UUID &lhs, const UUID &rhs\)](#page-92-1) . . . 93 9.3.4.12 operator>[=\(const UUID &lhs, const UUID &rhs\)](#page-92-2) . . . 93 [9.3.5 Variable Documentation](#page-92-3) . . . . . . . . . . . . . . . . . . . . . 93 [9.3.5.1 ALGID\\_UNDEFINED](#page-92-4) . . . . . . . . . . . . . . . . . . 93 [9.3.5.2 ALGID\\_ANY](#page-92-5) . . . . . . . . . . . . . . . . . . . . . . 93 [9.3.5.3 ALGID\\_DEFAULT](#page-92-6) . . . . . . . . . . . . . . . . . . . . 93 [9.3.5.4 ALGID\\_NONE](#page-92-7) . . . . . . . . . . . . . . . . . . . . . 93 [9.3.5.5 ALLOW\\_PROTOTYPED\\_ONLY](#page-92-8) . . . . . . . . . . . . 93 [9.3.5.6 ALLOW\\_DATA\\_ENCRYPTION](#page-93-0) . . . . . . . . . . . . 94 [9.3.5.7 ALLOW\\_DATA\\_DECRYPTION](#page-93-1) . . . . . . . . . . . . 94 [9.3.5.8 ALLOW\\_SIGNATURE](#page-93-2) . . . . . . . . . . . . . . . . . 94 [9.3.5.9 ALLOW\\_VERIFICATION](#page-93-3) . . . . . . . . . . . . . . . . 94 [9.3.5.10 ALLOW\\_KEY\\_AGREEMENT](#page-93-4) . . . . . . . . . . . . . 94 [9.3.5.11 ALLOW\\_KEY\\_DIVERSIFY](#page-93-5) . . . . . . . . . . . . . . 94 [9.3.5.12 ALLOW\\_DRNG\\_INIT](#page-93-6) . . . . . . . . . . . . . . . . . . 94 [9.3.5.13 ALLOW\\_KDF\\_MATERIAL](#page-93-7) . . . . . . . . . . . . . . . 94 [9.3.5.14 ALLOW\\_KEY\\_EXPORTING](#page-94-0) . . . . . . . . . . . . . . 95 [9.3.5.15 ALLOW\\_KEY\\_IMPORTING](#page-94-1) . . . . . . . . . . . . . . 95 [9.3.5.16 ALLOW\\_EXACT\\_MODE\\_ONLY](#page-94-2) . . . . . . . . . . . . 95 [9.3.5.17 ALLOW\\_DERIVED\\_DATA\\_ENCRYPTION](#page-94-3) . . . . . . 95 [9.3.5.18 ALLOW\\_DERIVED\\_DATA\\_DECRYPTION](#page-94-4) . . . . . . 95 [9.3.5.19 ALLOW\\_DERIVED\\_SIGNATURE](#page-94-5) . . . . . . . . . . . 95 [9.3.5.20 ALLOW\\_DERIVED\\_VERIFICATION](#page-94-6) . . . . . . . . . 95 [9.3.5.21 ALLOW\\_DERIVED\\_KEY\\_DIVERSIFY](#page-94-7) . . . . . . . . 95 [9.3.5.22 ALLOW\\_DERIVED\\_DRNG\\_INIT](#page-95-0) . . . . . . . . . . . 96 [9.3.5.23 ALLOW\\_DERIVED\\_KDF\\_MATERIAL](#page-95-1) . . . . . . . . . 96

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

4 of 412

AUTOSAR AP Release 18-03

[9.3.5.24 ALLOW\\_DERIVED\\_KEY\\_EXPORTING](#page-95-2) . . . . . . . 96 [9.3.5.25 ALLOW\\_DERIVED\\_KEY\\_IMPORTING](#page-95-3) . . . . . . . . 96 [9.3.5.26 ALLOW\\_DERIVED\\_EXACT\\_MODE\\_ONLY](#page-95-4) . . . . . 96 [9.3.5.27 ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE](#page-95-5) . . . . . . 96

∗[providerUid=nullptr\) noexcept\(false\)](#page-99-1) . . . . . . . . . 100

[9.4 ara::crypto::crypt Namespace Reference](#page-96-0) . . . . . . . . . . . . . . . . . 97 [9.4.1 Detailed Description](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [9.4.2 Typedef Documentation](#page-98-1) . . . . . . . . . . . . . . . . . . . . . 99 [9.4.2.1 ReservedContextIndex\\_t](#page-98-2) . . . . . . . . . . . . . . . . 99 [9.4.2.2 ReservedObjectIndex\\_t](#page-98-3) . . . . . . . . . . . . . . . . 99 [9.4.3 Enumeration Type Documentation](#page-98-4) . . . . . . . . . . . . . . . 99 [9.4.3.1 KeyType](#page-98-5) . . . . . . . . . . . . . . . . . . . . . . . . . 99 [9.4.4 Function Documentation](#page-99-0) . . . . . . . . . . . . . . . . . . . . 100 [9.4.4.1 loadCryptoProvider\(const CryptoProviderUID\\_t](#page-99-1)

[9.4.5 Variable Documentation](#page-99-2) . . . . . . . . . . . . . . . . . . . . . 100 [9.4.5.1 ALLOC\\_CONTEXT\\_ON\\_HEAP](#page-99-3) . . . . . . . . . . . . 100 [9.4.5.2 ALLOC\\_OBJECT\\_ON\\_HEAP](#page-99-4) . . . . . . . . . . . . . 100

[9.5 ara::crypto::keys Namespace Reference](#page-99-5) . . . . . . . . . . . . . . . . . 100 [9.5.1 Detailed Description](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . 101 [9.5.2 Enumeration Type Documentation](#page-100-1) . . . . . . . . . . . . . . . 101 [9.5.2.1 VersionControlType](#page-100-2) . . . . . . . . . . . . . . . . . . . 101 [9.5.3 Function Documentation](#page-100-3) . . . . . . . . . . . . . . . . . . . . 101 [9.5.3.1 loadKeyStorageProvider\(\) noexcept\(false\)](#page-100-4) . . . . . . 101

[9.6 ara::crypto::x509 Namespace Reference](#page-101-0) . . . . . . . . . . . . . . . . . 102 [9.6.1 Detailed Description](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . 102 [9.6.2 Function Documentation](#page-102-0) . . . . . . . . . . . . . . . . . . . . 103 [9.6.2.1 loadX509Provider\(\) noexcept\(false\)](#page-102-1) . . . . . . . . . . 103

[9.7 COUID Struct Reference](#page-102-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [9.7.1 Detailed Description](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . 104 [9.7.2 Constructor & Destructor Documentation](#page-103-1) . . . . . . . . . . . 104 [9.7.2.1 COUID\(\)](#page-103-2) . . . . . . . . . . . . . . . . . . . . . . . . . 104 [9.7.2.2 COUID\(const COUID &\)=default](#page-103-3) . . . . . . . . . . . 104 [9.7.2.3 COUID\(COUID &&\)=delete](#page-103-4) . . . . . . . . . . . . . . 104 [9.7.3 Member Function Documentation](#page-103-5) . . . . . . . . . . . . . . . 104 [9.7.3.1 operator=\(const COUID &\)=default](#page-103-6) . . . . . . . . . . 104 [9.7.3.2 operator=\(COUID &&\)=delete](#page-103-7) . . . . . . . . . . . . . 104 [9.7.3.3 isSourceCommon\(const COUID &anotherId\) const](#page-104-0) . 105 [9.7.3.4 myVersionEarlier\(const COUID &anotherId\) const](#page-104-1) . 105 [9.7.3.5 myVersionLater\(const COUID &anotherId\) const](#page-104-2) . . 105 [9.7.4 Member Data Documentation](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [9.7.4.1 generatorUid](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 [9.7.4.2 versionStamp](#page-105-2) . . . . . . . . . . . . . . . . . . . . . . 106

[9.8 CustomDeleter Struct Reference](#page-105-3) . . . . . . . . . . . . . . . . . . . . . 106 [9.8.1 Detailed Description](#page-105-4) . . . . . . . . . . . . . . . . . . . . . . . 106 [9.8.2 Constructor & Destructor Documentation](#page-106-0) . . . . . . . . . . . 107 [9.8.2.1 CustomDeleter\(\) noexcept\(true\)=default](#page-106-1) . . . . . . . 107

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

5 of 412

AUTOSAR AP Release 18-03

[cept\(true\)](#page-106-3) . . . . . . . . . . . . . . . . . . . . . . . . 107

[noexcept\(false\)=0](#page-110-4) . . . . . . . . . . . . . . . . . . . 111

[cept\(true\)=0](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . 112

[cept\(true\)=0](#page-114-3) . . . . . . . . . . . . . . . . . . . . . . . 115

[noexcept\(true\)=0](#page-114-4) . . . . . . . . . . . . . . . . . . . . 115

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.8.3 Member Function Documentation](#page-106-2) . . . . . . . . . . . . . . . 107 [9.8.3.1 operator\(\)\(CustomDisposable](#page-106-3) ∗ptr) const noex-

[9.9.3 Member Function Documentation](#page-108-3) . . . . . . . . . . . . . . . 109 [9.9.3.1 release\(\) noexcept\(true\)=0](#page-108-4) . . . . . . . . . . . . . . . 109 [9.9.3.2 operator delete\(void](#page-108-5) ∗p, std::size\_t n) . . . . . . . . . 109 [9.9.3.3 operator delete\(void](#page-108-6) ∗p) . . . . . . . . . . . . . . . . 109 [9.9.3.4 operator delete \\*\(void](#page-108-7) ∗p, std::size\_t n) . . . . . . . . 109 [9.9.3.5 operator delete \\*\(void](#page-109-0) ∗p) . . . . . . . . . . . . . . . 110

[9.9 CustomDisposable Interface Reference](#page-107-0) . . . . . . . . . . . . . . . . . 108 [9.9.1 Detailed Description](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . 109 [9.9.2 Constructor & Destructor Documentation](#page-108-1) . . . . . . . . . . . 109 9.9.2.1 ∼[CustomDisposable\(\)=default](#page-108-2) . . . . . . . . . . . . 109

[9.10 ProviderInfo Interface Reference](#page-109-1) . . . . . . . . . . . . . . . . . . . . . 110 [9.10.1 Detailed Description](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . 110 [9.10.2 Constructor & Destructor Documentation](#page-110-0) . . . . . . . . . . . 111 9.10.2.1 ∼[ProviderInfo\(\)=default](#page-110-1) . . . . . . . . . . . . . . . . 111

[9.10.3 Member Function Documentation](#page-110-2) . . . . . . . . . . . . . . . 111 [9.10.3.1 getProviderVersion\(\) const noexcept\(true\)=0](#page-110-3) . . . . . 111

[9.10.3.2 getProviderName\(std::string](#page-110-4) ∗name=nullptr) const

[9.10.3.3 getProviderId\(GUID\\_t &providerId\) const noex-](#page-111-0)

[9.11.4 Member Function Documentation](#page-114-2) . . . . . . . . . . . . . . . 115 [9.11.4.1 getObjectId\(COUID](#page-114-3) ∗objectUid=nullptr) const noex-

[9.11.4.2 getDependenceId\(COUID](#page-114-4) ∗objectUid=nullptr) const

[9.12 UUID Struct Reference](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [9.12.1 Detailed Description](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . 119 [9.12.2 Constructor & Destructor Documentation](#page-118-1) . . . . . . . . . . . 119

— AUTOSAR CONFIDENTIAL —

6 of 412

[9.11.4.3 capacity\(\) const noexcept\(true\)=0](#page-115-0) . . . . . . . . . . . 116 [9.11.4.4 isVolatile\(\) const noexcept\(true\)=0](#page-115-1) . . . . . . . . . . 116 [9.11.4.5 isObjectSession\(\) const noexcept\(true\)=0](#page-115-2) . . . . . . 116 [9.11.4.6 isObjectExportable\(\) const noexcept\(true\)=0](#page-116-0) . . . . . 117 [9.11.4.7 objectSize\(\) const noexcept\(true\)=0](#page-116-1) . . . . . . . . . 117 [9.11.4.8 typeRestriction\(\) const noexcept\(true\)=0](#page-116-2) . . . . . . . 117 [9.11.4.9 allowedUsage\(\) const noexcept\(true\)=0](#page-117-0) . . . . . . . 118

[9.11 TrustedContainer Interface Reference](#page-111-1) . . . . . . . . . . . . . . . . . . 112 [9.11.1 Detailed Description](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . 114 [9.11.2 Member Typedef Documentation](#page-113-1) . . . . . . . . . . . . . . . . 114 [9.11.2.1 uptr\\_t](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [9.11.2.2 uptrc\\_t](#page-113-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [9.11.2.3 ContentType](#page-113-4) . . . . . . . . . . . . . . . . . . . . . . 114 [9.11.3 Constructor & Destructor Documentation](#page-114-0) . . . . . . . . . . . 115 9.11.3.1 ∼[TrustedContainer\(\)=default](#page-114-1) . . . . . . . . . . . . . 115

AUTOSAR AP Release 18-03

[9.12.2.1 UUID\(\)](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [9.12.2.2 UUID\(const UUID &\)=default](#page-118-3) . . . . . . . . . . . . . 119 [9.12.2.3 UUID\(UUID &&\)=delete](#page-118-4) . . . . . . . . . . . . . . . . 119 [9.12.3 Member Function Documentation](#page-118-5) . . . . . . . . . . . . . . . 119 [9.12.3.1 operator=\(const UUID &\)=default](#page-118-6) . . . . . . . . . . . 119 [9.12.3.2 operator=\(UUID &&\)=delete](#page-118-7) . . . . . . . . . . . . . . 119 [9.12.4 Member Data Documentation](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [9.12.4.1 qwordMS](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . . . 120 [9.12.4.2 qwordLS](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . . . 120

[9.13 SecAccessViolation Interface Reference](#page-119-3) . . . . . . . . . . . . . . . . . 120 [9.13.1 Detailed Description](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . 121 [9.14 SecErrorInfo Interface Reference](#page-120-1) . . . . . . . . . . . . . . . . . . . . . 121 [9.14.1 Detailed Description](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . 122 [9.14.2 Member Typedef Documentation](#page-121-1) . . . . . . . . . . . . . . . . 122 [9.14.2.1 ErrorCode\\_t](#page-121-2) . . . . . . . . . . . . . . . . . . . . . . . 122 [9.14.3 Constructor & Destructor Documentation](#page-121-3) . . . . . . . . . . . 122 9.14.3.1 ∼[SecErrorInfo\(\)=default](#page-121-4) . . . . . . . . . . . . . . . . 122

[9.14.4 Member Function Documentation](#page-122-0) . . . . . . . . . . . . . . . 123 [9.14.4.1 errorDomain\(\) const noexcept\(true\)=0](#page-122-1) . . . . . . . . 123 [9.14.4.2 generalErrorCode\(\) const noexcept\(true\)=0](#page-122-2) . . . . . 123 [9.14.4.3 extendedErrorCode\(\) const noexcept\(true\)=0](#page-122-3) . . . . 123 [9.14.5 Member Data Documentation](#page-123-0) . . . . . . . . . . . . . . . . . . 124 [9.14.5.1 NO\\_ERROR](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . 124

[9.15 SecInvalidArgument Interface Reference](#page-123-2) . . . . . . . . . . . . . . . . . 124 [9.15.1 Detailed Description](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . 125 [9.16 SecLogicError Interface Reference](#page-124-1) . . . . . . . . . . . . . . . . . . . . 125 [9.16.1 Detailed Description](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . 126 [9.17 SecRuntimeError Interface Reference](#page-125-1) . . . . . . . . . . . . . . . . . . 126 [9.17.1 Detailed Description](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . 127 [9.18 AuthStreamCipherCtx Interface Reference](#page-126-1) . . . . . . . . . . . . . . . . 127 [9.18.1 Detailed Description](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . 129 [9.18.2 Member Typedef Documentation](#page-128-1) . . . . . . . . . . . . . . . . 129 [9.18.2.1 uptr\\_t](#page-128-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [9.18.3 Member Function Documentation](#page-128-3) . . . . . . . . . . . . . . . 129 [9.18.3.1 getMaxAssociatedDataSize\(\) const noexcept\(true\)=0](#page-128-4) 129

[9.19 BlockCryptor Interface Reference](#page-129-0) . . . . . . . . . . . . . . . . . . . . . 130 [9.19.1 Detailed Description](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . 131 [9.19.2 Constructor & Destructor Documentation](#page-130-1) . . . . . . . . . . . 131 9.19.2.1 ∼[BlockCryptor\(\)=default](#page-130-2) . . . . . . . . . . . . . . . . 131

[9.19.3 Member Function Documentation](#page-130-3) . . . . . . . . . . . . . . . 131 [9.19.3.1 isEncryption\(\) const noexcept\(true\)=0](#page-130-4) . . . . . . . . 131 [9.19.3.2 isMaxInputOnly\(\) const noexcept\(true\)](#page-130-5) . . . . . . . . 131 [9.19.3.3 isMaxOutputOnly\(\) const noexcept\(true\)](#page-131-0) . . . . . . . 132

[9.19.3.4 maxInputSize\(bool suppressPadding=false\) const](#page-132-0)

— AUTOSAR CONFIDENTIAL —

7 of 412

[noexcept\(true\)=0](#page-132-0) . . . . . . . . . . . . . . . . . . . . 133

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

[noexcept\(true\)=0](#page-132-1) . . . . . . . . . . . . . . . . . . . . 133

[noexcept\(false\)=0](#page-133-0) . . . . . . . . . . . . . . . . . . . 134

[Padding=false\) const noexcept\(false\)](#page-134-0) . . . . . . . . . 135

[cept\(false\)=0](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . 138

[ReservedObjectIndex\\_t reservedIn-](#page-139-1)

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-139-1) 140

[offset=0\) const noexcept\(false\)=0](#page-140-0) . . . . . . . . . . . 141

[std::size\\_t offset=0\) const noexcept\(false\)](#page-141-0) . . . . . . 142

[std::size\\_t offset=0\) const noexcept\(false\)=0](#page-142-0) . . . . . 143

[ters\) noexcept\(false\)=0](#page-146-2) . . . . . . . . . . . . . . . . . 147

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[MemRegion in, bool suppressPadding=false\) const](#page-133-0)

[&out, ReadOnlyMemRegion in, bool suppress-](#page-134-0)

[9.19.3.5 maxOutputSize\(bool suppressPadding=false\) const](#page-132-1)

[9.19.3.6 processBlock\(WritableMemRegion out, ReadOnly-](#page-133-0)

[9.19.3.7 processBlock\(std::vector](#page-134-0)< byte\_t, Alloc >

[9.20.3 Member Function Documentation](#page-136-3) . . . . . . . . . . . . . . . 137 [9.20.3.1 digestSize\(\) const noexcept\(true\)=0](#page-136-4) . . . . . . . . . 137 [9.20.3.2 bufferSize\(\) const noexcept\(true\)=0](#page-136-5) . . . . . . . . . . 137

[9.20.3.3 start\(ReadOnlyMemRegion](#page-137-0) ∗nonce=nullptr) noex-

[9.20.3.8 finish\(bool makeSignatureObject=false,](#page-139-1)

[9.20.3.9 getDigest\(WritableMemRegion output, std::size\\_t](#page-140-0)

[9.20.3.10 getDigest\(std::vector](#page-141-0)< byte\_t, Alloc > &output,

[9.20.3.11 compare\(ReadOnlyMemRegion expected,](#page-142-0)

[9.22.2.4 setParameters\(DomainParameters::sptrc\\_t parame-](#page-146-2)

[9.23 CryptoInvalidArgument Interface Reference](#page-147-0) . . . . . . . . . . . . . . . 148 [9.23.1 Detailed Description](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . . 148 [9.24 CryptoLogicError Interface Reference](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [9.24.1 Detailed Description](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . 149 [9.25 CryptoObject Interface Reference](#page-149-0) . . . . . . . . . . . . . . . . . . . . . 150 [9.25.1 Detailed Description](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . 151

— AUTOSAR CONFIDENTIAL —

8 of 412

[9.21 CryptoBadAlloc Interface Reference](#page-143-0) . . . . . . . . . . . . . . . . . . . 144 [9.21.1 Detailed Description](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . 145 [9.22 CryptoContext Interface Reference](#page-144-1) . . . . . . . . . . . . . . . . . . . . 145 [9.22.1 Detailed Description](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . 146 [9.22.2 Member Function Documentation](#page-145-1) . . . . . . . . . . . . . . . 146 [9.22.2.1 isKeyedContext\(\) const noexcept\(true\)=0](#page-145-2) . . . . . . 146 [9.22.2.2 isInitialized\(\) const noexcept\(true\)=0](#page-146-0) . . . . . . . . . 147 [9.22.2.3 clear\(\) noexcept\(true\)=0](#page-146-1) . . . . . . . . . . . . . . . . 147

[9.20.3.4 start\(const SecretSeed &nonce\) noexcept\(false\)=0](#page-137-1) . 138 [9.20.3.5 update\(const KeyMaterial &in\) noexcept\(false\)=0](#page-138-0) . . 139 [9.20.3.6 update\(ReadOnlyMemRegion in\) noexcept\(false\)=0](#page-138-1) 139 [9.20.3.7 update\(byte\\_t in\) noexcept\(false\)=0](#page-139-0) . . . . . . . . . 140

[9.20 BufferedDigest Interface Reference](#page-135-0) . . . . . . . . . . . . . . . . . . . . 136 [9.20.1 Detailed Description](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . 137 [9.20.2 Constructor & Destructor Documentation](#page-136-1) . . . . . . . . . . . 137 9.20.2.1 ∼[BufferedDigest\(\)=default](#page-136-2) . . . . . . . . . . . . . . . 137

AUTOSAR AP Release 18-03

[9.25.2 Member Typedef Documentation](#page-150-1) . . . . . . . . . . . . . . . . 151 [9.25.2.1 uptr\\_t](#page-150-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [9.25.2.2 uptrc\\_t](#page-150-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [9.25.2.3 Type](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [9.25.3 Member Function Documentation](#page-151-1) . . . . . . . . . . . . . . . 152 [9.25.3.1 getObjectType\(\) const noexcept\(true\)=0](#page-151-2) . . . . . . . 152 [9.25.3.2 isSession\(\) const noexcept\(true\)=0](#page-151-3) . . . . . . . . . . 152 [9.25.3.3 isExportable\(\) const noexcept\(true\)=0](#page-151-4) . . . . . . . . 152

[9.25.3.4 getObjectId\(COUID](#page-152-0) ∗objectId=nullptr) const noex-

[9.25.3.5 hasDependence\(COUID](#page-152-1) ∗objectId=nullptr) const

[9.25.3.7 save\(TrustedContainer &container\) const noex-](#page-153-1)

[9.26 CryptoPrimitiveId Interface Reference](#page-154-0) . . . . . . . . . . . . . . . . . . 155 [9.26.1 Detailed Description](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . 156 [9.26.2 Member Typedef Documentation](#page-155-1) . . . . . . . . . . . . . . . . 156 [9.26.2.1 AlgId\\_t](#page-155-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [9.26.3 Member Enumeration Documentation](#page-156-0) . . . . . . . . . . . . . 157 [9.26.3.1 Category](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . 157 [9.26.4 Member Function Documentation](#page-157-0) . . . . . . . . . . . . . . . 158 [9.26.4.1 getPrimitiveName\(\) const noexcept\(true\)=0](#page-157-1) . . . . . 158 [9.26.4.2 getPrimitiveId\(\) const noexcept\(true\)=0](#page-157-2) . . . . . . . . 158 [9.26.4.3 getCategory\(\) const noexcept\(true\)=0](#page-157-3) . . . . . . . . 158 [9.26.4.4 myProvider\(\) const noexcept\(true\)=0](#page-157-4) . . . . . . . . . 158

[9.27 CryptoProvider Interface Reference](#page-158-0) . . . . . . . . . . . . . . . . . . . . 159 [9.27.1 Detailed Description](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . 163 [9.27.2 Member Typedef Documentation](#page-162-1) . . . . . . . . . . . . . . . . 163 [9.27.2.1 sptr\\_t](#page-162-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [9.27.2.2 ObjectType](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . 164 [9.27.2.3 AlgId\\_t](#page-163-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 164 [9.27.2.4 ContainedContextsList\\_t](#page-163-2) . . . . . . . . . . . . . . . . 164 [9.27.2.5 ContainedObjectsList\\_t](#page-164-0) . . . . . . . . . . . . . . . . 165 [9.27.2.6 ContextReservationMap\\_t](#page-164-1) . . . . . . . . . . . . . . . 165 [9.27.2.7 ObjectReservationMap\\_t](#page-164-2) . . . . . . . . . . . . . . . . 165 [9.27.3 Constructor & Destructor Documentation](#page-165-0) . . . . . . . . . . . 166 9.27.3.1 ∼[CryptoProvider\(\)=default](#page-165-1) . . . . . . . . . . . . . . . 166

[9.27.4 Member Function Documentation](#page-165-2) . . . . . . . . . . . . . . . 166 [9.27.4.1 convertToAlgId\(const std::string &primitiveName\)](#page-165-3)

[9.27.4.2 convertToAlgName\(AlgId\\_t algId\) const noex-](#page-165-4)

[9.27.4.3 reserveContexts\(const ContextReservationMap\\_t](#page-166-0)

— AUTOSAR CONFIDENTIAL —

9 of 412

[const noexcept\(true\)=0](#page-165-3) . . . . . . . . . . . . . . . . . 166

[cept\(false\)=0](#page-165-4) . . . . . . . . . . . . . . . . . . . . . . 166

[&reservationMap\) noexcept\(false\)=0](#page-166-0) . . . . . . . . . 167

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.25.3.6 storageSize\(\) const noexcept\(true\)=0](#page-153-0) . . . . . . . . . 154

[cept\(true\)=0](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . 153

[noexcept\(true\)=0](#page-152-1) . . . . . . . . . . . . . . . . . . . . 153

[cept\(false\)=0](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . 154

AUTOSAR AP Release 18-03

[&reservationMap\) noexcept\(false\)=0](#page-166-1) . . . . . . . . . 167

[cept\(false\)=0](#page-167-0) . . . . . . . . . . . . . . . . . . . . . . 168

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-169-0) 170

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-170-0) 171

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-171-0) 172

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-172-0) 173

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-173-0) 174

[noexcept\(false\)=0](#page-174-0) . . . . . . . . . . . . . . . . . . . 175

[gId\) const noexcept\(false\)=0](#page-175-0) . . . . . . . . . . . . . 176

[cept\(false\)=0](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . 176

[&objectsList\) noexcept\(false\)=0](#page-176-0) . . . . . . . . . . . . 177

MemRegion ∗[serialized=nullptr\) noexcept\(false\)=0](#page-177-0) . 178

[cept\(false\)=0](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . 179

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[SymmetricKeyWrapCtx &transportContext, Writable-](#page-177-0)

[tainer, SymmetricKeyWrapCtx &transportContext,](#page-178-0) WritableMemRegion ∗[serialized=nullptr\) noex-](#page-178-0)

[isSession=false, bool isExportable=false,](#page-169-0) [ReservedObjectIndex\\_t reservedIn-](#page-169-0)

[Name, ReservedObjectIndex\\_t reservedIn-](#page-170-0)

[allowedUsage, bool isSession=true, bool is-](#page-171-0)[Exportable=false, DomainParameters::sptrc\\_t](#page-171-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn-](#page-171-0)

[allowedUsage, bool isSession=false, bool is-](#page-172-0)[Exportable=false, DomainParameters::sptrc\\_t](#page-172-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn-](#page-172-0)

[allowedUsage, bool isSession=false, bool isEx](#page-173-0)[portable=false, ReservedObjectIndex\\_t reservedIn-](#page-173-0)

[gId\\_t algId, Serializable::FormatId\\_t for](#page-174-0)[matId=Serializable::FORMAT\\_DEFAULT\) const](#page-174-0)

[9.27.4.4 reserveObjects\(const ObjectReservationMap\\_t](#page-166-1)

[9.27.4.5 reserveContexts\(std::size\\_t quantity\) noex-](#page-167-0)

[9.27.4.9 allocDomainParameters\(AlgId\\_t algId, bool](#page-169-0)

[9.27.4.10 knownDomainParameters\(const std::string &oid-](#page-170-0)

[9.27.4.11 generateSymmetricKey\(AlgId\\_t algId, Key::Usage\\_t](#page-171-0)

[9.27.4.12 generatePrivateKey\(AlgId\\_t algId, Key::Usage\\_t](#page-172-0)

[9.27.4.13 generateSeed\(AlgId\\_t algId, SecretSeed::Usage\\_t](#page-173-0)

[9.27.4.14 getSerializedSize\(ObjectType objectType, Al-](#page-174-0)

[9.27.4.15 getStorageSize\(ObjectType objectType, AlgId\\_t al-](#page-175-0)

[9.27.4.16 allocVolatileContainer\(std::size\\_t capacity=0\) noex-](#page-175-1)

[9.27.4.17 allocVolatileContainer\(const ContainedObjectsList\\_t](#page-176-0)

[9.27.4.18 exportSecuredObject\(const CryptoObject &object,](#page-177-0)

[9.27.4.19 exportSecuredObject\(const TrustedContainer &con-](#page-178-0)

— AUTOSAR CONFIDENTIAL —

10 of 412

[9.27.4.6 reserveObjects\(std::size\\_t quantity\) noexcept\(false\)=0](#page-167-1) 168 [9.27.4.7 enterRealTimeMode\(\) noexcept\(true\)=0](#page-168-0) . . . . . . . 169 [9.27.4.8 leaveRealTimeMode\(\) noexcept\(true\)=0](#page-168-1) . . . . . . . 169

AUTOSAR AP Release 18-03

[9.27.4.20 importSecuredObject\(TrustedContainer &con-](#page-178-1)

[9.27.4.21 exportPublicObject\(const TrustedCon-](#page-179-0)

[9.27.4.22 importPublicObject\(TrustedContainer &container,](#page-180-0)

[9.27.4.23 loadKey\(const TrustedContainer &con-](#page-181-0)

[9.27.4.24 loadSeed\(const TrustedContainer &con-](#page-181-1)

[9.27.4.25 loadDomainParameters\(const TrustedContainer](#page-182-0)

[9.27.4.26 allocPasswordCache\(std::size\\_t maximalLength,](#page-183-0)

[9.27.4.27 loadPasswordHash\(const TrustedContainer](#page-184-0)

[9.27.4.28 createHashPassword\(HashFunctionCtx](#page-185-0)

[9.27.4.30 setDefaultRNG\(RandomGeneratorCtx::sptr\\_t](#page-186-1)

— AUTOSAR CONFIDENTIAL —

11 of 412

[tainer, ReadOnlyMemRegion serialized, Sym](#page-178-1)[metricKeyWrapCtx &transportContext, bool](#page-178-1) [isExportable=false, ObjectType expectedOb-](#page-178-1)

[tainer &container, WritableMemRegion](#page-179-0) ∗[serialized=nullptr, Serializable::FormatId\\_t for](#page-179-0)[matId=Serializable::FORMAT\\_DEFAULT\) noex-](#page-179-0)

[ReadOnlyMemRegion &serialized, ObjectType](#page-180-0) [expectedObject=ObjectType::UNKNOWN\) noex-](#page-180-0)

[tainer, ReservedObjectIndex\\_t reservedIn-](#page-181-0)

[tainer, ReservedObjectIndex\\_t reservedIn-](#page-181-1)

[&container, ReservedObjectIndex\\_t reservedIn-](#page-182-0)

[std::size\\_t requiredLength, unsigned required-](#page-183-0)[Complexity, ReservedContextIndex\\_t reservedIn](#page-183-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-183-0)

[&container, ReservedObjectIndex\\_t reservedIn-](#page-184-0)

[&hashCtx, const PasswordCacheCtx &pass](#page-185-0)[word, bool isSession=false, bool isEx](#page-185-0)[portable=false, ReservedObjectIndex\\_t reservedIn-](#page-185-0)

[9.27.4.29 defaultRNG\(\) noexcept\(true\)=0](#page-186-0) . . . . . . . . . . . . 187

[9.27.4.31 createRandomGenerator\(AlgId\\_t algId,](#page-187-0)

[ject=ObjectType::UNKNOWN\) noexcept\(false\)=0](#page-178-1) . . 179

[cept\(false\)=0](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . 180

[cept\(false\)=0](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . 181

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-181-0) 182

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-181-1) 182

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-182-0) 183

[cept\(false\)=0](#page-183-0) . . . . . . . . . . . . . . . . . . . . . . 184

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-184-0) 185

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) noexcept\(false\)=0](#page-185-0) 186

[rng=nullptr\) noexcept\(false\)=0](#page-186-1) . . . . . . . . . . . . . 187

[cept\(false\)=0](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . 188

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[ReservedContextIndex\\_t reservedIn](#page-187-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-187-0)

AUTOSAR AP Release 18-03

[9.27.4.32 createSymmetricBlockCipher\(AlgId\\_t al-](#page-188-0)

[9.27.4.33 createSymmetricKeyWrap\(AlgId\\_t al-](#page-189-0)

[9.27.4.34 createStreamCipher\(AlgId\\_t algId, Re-](#page-190-0)

[9.27.4.35 createAuthStreamCipher\(AlgId\\_t algId,](#page-191-0)

[9.27.4.36 createMessageAuthCode\(AlgId\\_t al-](#page-192-0)

[9.27.4.37 createHashFunction\(AlgId\\_t algId, Re-](#page-193-0)

[9.27.4.38 createKeyDeriveFunc\(AlgId\\_t algId,](#page-194-0)

[9.27.4.39 createKeyDiversifier\(AlgId\\_t masterAlgId, std::size\\_t](#page-195-0)

[9.27.4.40 createPublicEncryptor\(AlgId\\_t algId,](#page-196-0)

[9.27.4.41 createPrivateDecryptor\(AlgId\\_t algId,](#page-197-0)

[9.27.4.42 createPublicEncapsulator\(AlgId\\_t al-](#page-197-1)

— AUTOSAR CONFIDENTIAL —

12 of 412

[gId, ReservedContextIndex\\_t reservedIn](#page-188-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-188-0)

[gId, ReservedContextIndex\\_t reservedIn](#page-189-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-189-0)

[servedContextIndex\\_t reservedIn](#page-190-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-190-0)

[ReservedContextIndex\\_t reservedIn](#page-191-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-191-0)

[gId, ReservedContextIndex\\_t reservedIn](#page-192-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-192-0)

[servedContextIndex\\_t reservedIn](#page-193-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-193-0)

[ReservedContextIndex\\_t reservedIn](#page-194-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-194-0)

[slaveKeyLength, ReservedContextIndex\\_t re-](#page-195-0)

[ReservedContextIndex\\_t reservedIn](#page-196-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-196-0)

[ReservedContextIndex\\_t reservedIn](#page-197-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-197-0)

[gId, ReservedContextIndex\\_t reservedIn](#page-197-1)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-197-1)

[servedIndex=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-195-0)

[cept\(false\)=0](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . 189

[cept\(false\)=0](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . 190

[cept\(false\)=0](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . 191

[cept\(false\)=0](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . 192

[cept\(false\)=0](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . 193

[cept\(false\)=0](#page-193-0) . . . . . . . . . . . . . . . . . . . . . . 194

[cept\(false\)=0](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . 195

[noexcept\(false\)=0](#page-195-0) . . . . . . . . . . . . . . . . . . . 196

[cept\(false\)=0](#page-196-0) . . . . . . . . . . . . . . . . . . . . . . 197

[cept\(false\)=0](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . 198

[cept\(false\)=0](#page-197-1) . . . . . . . . . . . . . . . . . . . . . . 198

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

[9.27.4.43 createPrivateDecapsulator\(AlgId\\_t al-](#page-198-0)

[9.27.4.44 createPrivateSigEncoder\(AlgId\\_t algId,](#page-199-0)

[9.27.4.45 createPublicMsgRecovery\(AlgId\\_t al-](#page-200-0)

[9.27.4.46 createPrivateSigner\(AlgId\\_t algId, Re-](#page-200-1)

[9.27.4.47 createPublicVerifier\(AlgId\\_t algId, Re-](#page-201-0)

[9.27.4.48 createPrivateKeyAgreement\(AlgId\\_t al-](#page-202-0)

[9.27.4.49 createX509RequestSigner\(AlgId\\_t al-](#page-203-0)

[9.28 CryptoRuntimeError Interface Reference](#page-204-0) . . . . . . . . . . . . . . . . . 205 [9.28.1 Detailed Description](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . 206 [9.29 CryptoUnsupported Interface Reference](#page-205-1) . . . . . . . . . . . . . . . . . 206 [9.29.1 Detailed Description](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . 207 [9.30 CryptoUsageViolation Interface Reference](#page-207-0) . . . . . . . . . . . . . . . . 208 [9.30.1 Detailed Description](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . 209 [9.31 DecryptPrivateCtx Interface Reference](#page-208-1) . . . . . . . . . . . . . . . . . . 209 [9.31.1 Detailed Description](#page-209-0) . . . . . . . . . . . . . . . . . . . . . . . 210 [9.31.2 Member Typedef Documentation](#page-210-0) . . . . . . . . . . . . . . . . 211 [9.31.2.1 uptr\\_t](#page-210-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 211

[9.32 DomainParameters Interface Reference](#page-210-2) . . . . . . . . . . . . . . . . . 211 [9.32.1 Detailed Description](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . 213 [9.32.2 Member Typedef Documentation](#page-212-1) . . . . . . . . . . . . . . . . 213 [9.32.2.1 sptr\\_t](#page-212-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [9.32.2.2 sptrc\\_t](#page-212-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [9.32.3 Member Function Documentation](#page-212-4) . . . . . . . . . . . . . . . 213 [9.32.3.1 isSecret\(\) const noexcept\(true\)=0](#page-212-5) . . . . . . . . . . . 213 [9.32.3.2 getParametersCount\(\) const noexcept\(true\)=0](#page-212-6) . . . . 213

— AUTOSAR CONFIDENTIAL —

13 of 412

[gId, ReservedContextIndex\\_t reservedIn](#page-198-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-198-0)

[ReservedContextIndex\\_t reservedIn](#page-199-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-199-0)

[gId, ReservedContextIndex\\_t reservedIn](#page-200-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-200-0)

[servedContextIndex\\_t reservedIn](#page-200-1)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-200-1)

[servedContextIndex\\_t reservedIn](#page-201-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-201-0)

[gId, ReservedContextIndex\\_t reservedIn](#page-202-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-202-0)

[gId, ReservedContextIndex\\_t reservedIn](#page-203-0)[dex=ALLOC\\_CONTEXT\\_ON\\_HEAP\) noex-](#page-203-0)

[cept\(false\)=0](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . 199

[cept\(false\)=0](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . 200

[cept\(false\)=0](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . 201

[cept\(false\)=0](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . 201

[cept\(false\)=0](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . 202

[cept\(false\)=0](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . 203

[cept\(false\)=0](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . 204

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

[cept\(true\)=0](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . 214

∗[name=nullptr\) const noexcept\(false\)=0](#page-213-1) . . . . . . . 214

[noexcept\(false\)=0](#page-214-0) . . . . . . . . . . . . . . . . . . . 215

[gion value\) noexcept\(false\)=0](#page-214-1) . . . . . . . . . . . . . 215

[9.32.3.3 getMaxParameterNameLength\(\) const noex-](#page-213-0)

[9.32.3.4 getParameterName\(std::size\\_t index, std::string](#page-213-1)

[9.32.3.5 expectedParameterSize\(std::size\\_t index\) const](#page-214-0)

[9.32.3.6 setParameter\(std::size\\_t index, ReadOnlyMemRe-](#page-214-1)

[9.33 EncryptPublicCtx Interface Reference](#page-217-0) . . . . . . . . . . . . . . . . . . 218 [9.33.1 Detailed Description](#page-218-0) . . . . . . . . . . . . . . . . . . . . . . . 219 [9.33.2 Member Typedef Documentation](#page-219-0) . . . . . . . . . . . . . . . . 220 [9.33.2.1 uptr\\_t](#page-219-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 220

[9.34 HashFunctionCtx Interface Reference](#page-219-2) . . . . . . . . . . . . . . . . . . 220 [9.34.1 Detailed Description](#page-220-0) . . . . . . . . . . . . . . . . . . . . . . . 221 [9.34.2 Member Typedef Documentation](#page-220-1) . . . . . . . . . . . . . . . . 221 [9.34.2.1 uptr\\_t](#page-220-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 221

[9.35 Key Interface Reference](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [9.35.1 Detailed Description](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . 223 [9.35.2 Member Typedef Documentation](#page-223-0) . . . . . . . . . . . . . . . . 224 [9.35.2.1 uptrc\\_t](#page-223-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 224 [9.35.2.2 Usage\\_t](#page-223-2) . . . . . . . . . . . . . . . . . . . . . . . . . 224 [9.35.3 Member Function Documentation](#page-223-3) . . . . . . . . . . . . . . . 224 [9.35.3.1 allowedUsage\(\) const noexcept\(true\)=0](#page-223-4) . . . . . . . 224 [9.35.3.2 isCompatible\(AlgId\\_t algId\) const noexcept\(true\)=0](#page-223-5) . 224

[9.35.3.3 isCompatible\(const KeyedContext &context\) const](#page-224-0)

[9.36 KeyAgreePrivateCtx Interface Reference](#page-226-0) . . . . . . . . . . . . . . . . . 227 [9.36.1 Detailed Description](#page-228-0) . . . . . . . . . . . . . . . . . . . . . . . 229 [9.36.2 Member Typedef Documentation](#page-228-1) . . . . . . . . . . . . . . . . 229 [9.36.2.1 uptr\\_t](#page-228-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 229 [9.36.3 Member Function Documentation](#page-228-3) . . . . . . . . . . . . . . . 229 [9.36.3.1 agree\(const PublicKey &other-](#page-228-4)

— AUTOSAR CONFIDENTIAL —

14 of 412

[9.35.3.4 getKeyType\(\) const noexcept\(true\)=0](#page-224-1) . . . . . . . . . 225 [9.35.3.5 isPublic\(\) const noexcept\(true\)=0](#page-224-2) . . . . . . . . . . . 225 [9.35.3.6 isExportable\(\) const noexcept\(true\)=0](#page-225-0) . . . . . . . . 226

[noexcept\(true\)=0](#page-224-0) . . . . . . . . . . . . . . . . . . . . 225

[SideKey, SecretSeed::Usage\\_t allowe](#page-228-4)[dUsage=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-228-4) [ReservedObjectIndex\\_t reservedIn](#page-228-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-228-4)

[cept\(false\)=0](#page-228-4) . . . . . . . . . . . . . . . . . . . . . . 229

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.32.3.7 complete\(\) const noexcept\(true\)=0](#page-215-0) . . . . . . . . . . 216 [9.32.3.8 complete\(\) noexcept\(true\)=0](#page-215-1) . . . . . . . . . . . . . . 216 [9.32.3.9 getUniqueName\(\) const noexcept\(true\)=0](#page-216-0) . . . . . . 217

AUTOSAR AP Release 18-03

[9.36.3.2 agree\(const PublicKey &otherSideKey, Key-](#page-229-0)

[9.37 KeyDecapsulatePrivateCtx Interface Reference](#page-231-0) . . . . . . . . . . . . . 232 [9.37.1 Detailed Description](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . 234 [9.37.2 Member Typedef Documentation](#page-233-1) . . . . . . . . . . . . . . . . 234 [9.37.2.1 uptr\\_t](#page-233-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [9.37.3 Member Function Documentation](#page-233-3) . . . . . . . . . . . . . . . 234

[9.37.3.2 decapsulateKey\(ReadOnlyMemRegion input,](#page-234-0)

[9.38 KeyDeriveFuncCtx Interface Reference](#page-236-0) . . . . . . . . . . . . . . . . . . 237 [9.38.1 Detailed Description](#page-237-0) . . . . . . . . . . . . . . . . . . . . . . . 238 [9.38.2 Member Typedef Documentation](#page-238-0) . . . . . . . . . . . . . . . . 239 [9.38.2.1 uptr\\_t](#page-238-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 239 [9.38.3 Member Function Documentation](#page-238-2) . . . . . . . . . . . . . . . 239 [9.38.3.1 configIterations\(std::uint32\\_t iterations=0\) noex-](#page-238-3)

[9.38.3.2 deriveKey\(AlgId\\_t targetAlgId, Key::Usage\\_t al-](#page-238-4)

— AUTOSAR CONFIDENTIAL —

15 of 412

[9.37.3.1 decapsulateSeed\(ReadOnlyMemRegion](#page-233-4)

[DeriveFuncCtx &kdf, AlgId\\_t targetAlgId,](#page-229-0) [Key::Usage\\_t allowedUsage, ReadOnlyMem-](#page-229-0)Region ∗[salt=nullptr, ReadOnlyMemRegion](#page-229-0) ∗[ctxLabel=nullptr, DomainParameters::sptrc\\_t](#page-229-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-229-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-229-0)

[cept\(false\)=0](#page-229-0) . . . . . . . . . . . . . . . . . . . . . . 230

[input, SecretSeed::Usage\\_t allowe](#page-233-4)[dUsage=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-233-4) [ReservedObjectIndex\\_t reservedIn](#page-233-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-233-4)

[KeyDeriveFuncCtx &kdf, AlgId\\_t kekAlgId, ReadOn](#page-234-0)lyMemRegion ∗[salt=nullptr, ReadOnlyMemRegion](#page-234-0) ∗[ctxLabel=nullptr, DomainParameters::sptrc\\_t](#page-234-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-234-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-234-0)

[cept\(false\)=0](#page-233-4) . . . . . . . . . . . . . . . . . . . . . . 234

[cept\(false\)=0](#page-234-0) . . . . . . . . . . . . . . . . . . . . . . 235

[cept\(true\)=0](#page-238-3) . . . . . . . . . . . . . . . . . . . . . . . 239

[iterations=0\) const noexcept\(false\)=0](#page-238-4) . . . . . . . . . 239

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[lowedUsage, const KeyMaterial &sourceKM,](#page-238-4) ReadOnlyMemRegion ∗[salt=nullptr, ReadOnlyMem-](#page-238-4)Region ∗[ctxLabel=nullptr, bool isSession=true, bool](#page-238-4) [isExportable=false, DomainParameters::sptrc\\_t](#page-238-4) [params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-238-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP, std::uint32\\_t](#page-238-4)

AUTOSAR AP Release 18-03

[9.38.3.3 deriveKey\(AlgId\\_t targetAlgId, Key::Usage\\_t al-](#page-240-0)

[9.38.3.4 deriveSeed\(AlgId\\_t targetAlgId, Secret-](#page-242-0)

[9.38.3.5 deriveSeed\(AlgId\\_t targetAlgId, Secret-](#page-243-0)

[9.39 KeyDiversifierCtx Interface Reference](#page-245-0) . . . . . . . . . . . . . . . . . . 246 [9.39.1 Detailed Description](#page-247-0) . . . . . . . . . . . . . . . . . . . . . . . 248 [9.39.2 Member Typedef Documentation](#page-247-1) . . . . . . . . . . . . . . . . 248 [9.39.2.1 uptr\\_t](#page-247-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 248 [9.39.3 Member Function Documentation](#page-247-3) . . . . . . . . . . . . . . . 248 [9.39.3.1 getKeyIdSize\(\) const noexcept\(true\)=0](#page-247-4) . . . . . . . . 248 [9.39.3.2 getFillerSize\(\) const noexcept\(true\)=0](#page-248-0) . . . . . . . . 249 [9.39.3.3 getTargetKeyBitLength\(\) const noexcept\(true\)=0](#page-248-1) . . 249

[9.39.3.4 init\(ReadOnlyMemRegion appFiller, AlgId\\_t tar-](#page-248-2)

[9.39.3.5 init\(const SecretSeed &appFiller, AlgId\\_t tar-](#page-250-0)

[9.39.3.8 diversify\(ReadOnlyMemRegion targetKeyId,](#page-252-0)

— AUTOSAR CONFIDENTIAL —

16 of 412

[9.39.3.6 getTargetAlgId\(\) const noexcept\(true\)=0](#page-251-0) . . . . . . . 252 [9.39.3.7 getTargetAllowedUsage\(\) const noexcept\(true\)=0](#page-251-1) . . 252

[getAlgId=ALGID\\_ANY, Key::Usage\\_t allowe](#page-248-2)[dUsage=ALLOW\\_PROTOTYPED\\_ONLY, Domain-](#page-248-2)

[getAlgId=ALGID\\_ANY, Key::Usage\\_t allowe](#page-250-0)[dUsage=ALLOW\\_PROTOTYPED\\_ONLY, Domain-](#page-250-0)

[bool isSession=true, bool isExportable=false,](#page-252-0) [ReservedObjectIndex\\_t reservedIn](#page-252-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-252-0)

[Parameters::sptrc\\_t params=nullptr\) noexcept\(false\)=02](#page-248-2)49

[Parameters::sptrc\\_t params=nullptr\) noexcept\(false\)=02](#page-250-0)51

[cept\(false\)=0](#page-252-0) . . . . . . . . . . . . . . . . . . . . . . 253

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[lowedUsage, const KeyMaterial &sourceKM,](#page-240-0) [const SecretSeed &salt, ReadOnlyMemRegion](#page-240-0) ∗[ctxLabel=nullptr, bool isSession=true, bool is-](#page-240-0)[Exportable=false, DomainParameters::sptrc\\_t](#page-240-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-240-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP, std::uint32\\_t](#page-240-0)

[iterations=0\) const noexcept\(false\)=0](#page-240-0) . . . . . . . . . 241

[iterations=0\) const noexcept\(false\)=0](#page-242-0) . . . . . . . . . 243

[std::uint32\\_t iterations=0\) const noexcept\(false\)=0](#page-243-0) . 244

[Seed::Usage\\_t allowedUsage, const KeyMaterial](#page-243-0) [&sourceKM, const SecretSeed &salt, ReadOnly-](#page-243-0)MemRegion ∗[ctxLabel=nullptr, bool isSession=true,](#page-243-0) [bool isExportable=false, ReservedObjectIndex\\_t](#page-243-0)

[reservedIndex=ALLOC\\_OBJECT\\_ON\\_HEAP,](#page-243-0)

[Seed::Usage\\_t allowedUsage, const Key-](#page-242-0)[Material &sourceKM, ReadOnlyMemRe](#page-242-0)gion ∗[salt=nullptr, ReadOnlyMemRegion](#page-242-0) ∗[ctxLabel=nullptr, bool isSession=true, bool isEx](#page-242-0)[portable=false, ReservedObjectIndex\\_t reservedIn](#page-242-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP, std::uint32\\_t](#page-242-0)

AUTOSAR AP Release 18-03

[const noexcept\(true\)=0](#page-255-1) . . . . . . . . . . . . . . . . . 256

[noexcept\(true\)=0](#page-255-4) . . . . . . . . . . . . . . . . . . . . 256

[std::size\\_t &outSize, SecretSeed::Usage\\_t allowe](#page-258-4)[dUsage=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-258-4) [ReservedObjectIndex\\_t reservedIn](#page-258-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-258-4)

loc > [&output, SecretSeed::Usage\\_t allowe](#page-260-0)[dUsage=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-260-0) [ReservedObjectIndex\\_t reservedIn](#page-260-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-260-0)

[put, std::size\\_t &outSize, KeyDeriveFunc-](#page-261-0)[Ctx &kdf, AlgId\\_t kekAlgId, ReadOnlyMem-](#page-261-0)Region ∗[salt=nullptr, ReadOnlyMemRegion](#page-261-0) ∗[ctxLabel=nullptr, DomainParameters::sptrc\\_t](#page-261-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-261-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-261-0)

[cept\(false\)=0](#page-258-4) . . . . . . . . . . . . . . . . . . . . . . 259

[cept\(false\)](#page-260-0) . . . . . . . . . . . . . . . . . . . . . . . . 261

[cept\(false\)=0](#page-261-0) . . . . . . . . . . . . . . . . . . . . . . 262

[noexcept\(false\)](#page-263-0) . . . . . . . . . . . . . . . . . . . . . 264

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[put, KeyDeriveFuncCtx &kdf, AlgId\\_t kekAlgId,](#page-263-0) ReadOnlyMemRegion ∗[salt=nullptr, ReadOnly-](#page-263-0)MemRegion ∗[ctxLabel=nullptr, DomainParame](#page-263-0)[ters::sptrc\\_t params=nullptr, ReservedObjectIndex\\_t](#page-263-0) [reservedIndex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const](#page-263-0)

[9.40.2.2 minKeyBitLength\(\) const noexcept\(true\)=0](#page-255-2) . . . . . . 256 [9.40.2.3 maxKeyBitLength\(\) const noexcept\(true\)=0](#page-255-3) . . . . . 256

[9.40.2.4 actualKeyBitLength\(COUID](#page-255-4) ∗keyId=nullptr) const

[9.41.3.2 encapsulateSeed\(std::vector](#page-260-0)< byte\_t, Al-

[9.41.3.3 encapsulateKey\(WritableMemRegion out-](#page-261-0)

[9.41.3.4 encapsulateKey\(std::vector](#page-263-0)< byte\_t, Alloc > &out-

[9.42 KeyEncapsulator Interface Reference](#page-265-0) . . . . . . . . . . . . . . . . . . . 266 [9.42.1 Detailed Description](#page-265-1) . . . . . . . . . . . . . . . . . . . . . . . 266 [9.42.2 Constructor & Destructor Documentation](#page-265-2) . . . . . . . . . . . 266 9.42.2.1 ∼[KeyEncapsulator\(\)=default](#page-265-3) . . . . . . . . . . . . . . 266

— AUTOSAR CONFIDENTIAL —

17 of 412

[9.42.3 Member Function Documentation](#page-266-0) . . . . . . . . . . . . . . . 267

[9.41 KeyEncapsulatePublicCtx Interface Reference](#page-256-0) . . . . . . . . . . . . . . 257 [9.41.1 Detailed Description](#page-258-0) . . . . . . . . . . . . . . . . . . . . . . . 259 [9.41.2 Member Typedef Documentation](#page-258-1) . . . . . . . . . . . . . . . . 259 [9.41.2.1 uptr\\_t](#page-258-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 259 [9.41.3 Member Function Documentation](#page-258-3) . . . . . . . . . . . . . . . 259 [9.41.3.1 encapsulateSeed\(WritableMemRegion output,](#page-258-4)

[9.40 KeyedContext Interface Reference](#page-253-0) . . . . . . . . . . . . . . . . . . . . 254 [9.40.1 Detailed Description](#page-254-0) . . . . . . . . . . . . . . . . . . . . . . . 255 [9.40.2 Member Function Documentation](#page-255-0) . . . . . . . . . . . . . . . 256 [9.40.2.1 isKeyBitLengthSupported\(std::size\\_t keyBitLength\)](#page-255-1)

AUTOSAR AP Release 18-03

[9.42.3.1 kekEntropy\(\) const noexcept\(true\)=0](#page-266-1) . . . . . . . . . 267 [9.42.3.2 encapsulatedSize\(\) const noexcept\(true\)=0](#page-266-2) . . . . . 267

[9.43 KeyMaterial Interface Reference](#page-267-0) . . . . . . . . . . . . . . . . . . . . . 268 [9.43.1 Detailed Description](#page-267-1) . . . . . . . . . . . . . . . . . . . . . . . 268 [9.43.2 Member Function Documentation](#page-267-2) . . . . . . . . . . . . . . . 268 [9.43.2.1 actualKeyBitLength\(\) const noexcept\(true\)=0](#page-267-3) . . . . 268

[9.44 MessageAuthCodeCtx Interface Reference](#page-268-0) . . . . . . . . . . . . . . . 269 [9.44.1 Detailed Description](#page-269-0) . . . . . . . . . . . . . . . . . . . . . . . 270 [9.44.2 Member Typedef Documentation](#page-270-0) . . . . . . . . . . . . . . . . 271 [9.44.2.1 uptr\\_t](#page-270-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 271

[9.45 MsgRecoveryPublicCtx Interface Reference](#page-270-2) . . . . . . . . . . . . . . . 271 [9.45.1 Detailed Description](#page-271-0) . . . . . . . . . . . . . . . . . . . . . . . 272 [9.45.2 Member Typedef Documentation](#page-272-0) . . . . . . . . . . . . . . . . 273 [9.45.2.1 uptr\\_t](#page-272-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 273

[9.46 PasswordCacheCtx Interface Reference](#page-272-2) . . . . . . . . . . . . . . . . . 273 [9.46.1 Detailed Description](#page-273-0) . . . . . . . . . . . . . . . . . . . . . . . 274 [9.46.2 Member Typedef Documentation](#page-273-1) . . . . . . . . . . . . . . . . 274 [9.46.2.1 uptr\\_t](#page-273-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 274 [9.46.3 Member Function Documentation](#page-274-0) . . . . . . . . . . . . . . . 275 [9.46.3.1 maximalLength\(\) const noexcept\(true\)=0](#page-274-1) . . . . . . . 275 [9.46.3.2 requiredLength\(\) const noexcept\(true\)=0](#page-274-2) . . . . . . . 275 [9.46.3.3 requiredComplexity\(\) const noexcept\(true\)=0](#page-274-3) . . . . 275 [9.46.3.4 clear\(\) noexcept\(true\)=0](#page-275-0) . . . . . . . . . . . . . . . . 276 [9.46.3.5 length\(\) const noexcept\(true\)=0](#page-275-1) . . . . . . . . . . . . 276 [9.46.3.6 complexity\(\) const noexcept\(true\)=0](#page-275-2) . . . . . . . . . 276 [9.46.3.7 reset\(const std::string &password\) noexcept\(false\)=0](#page-275-3) 276

[9.46.3.8 compare\(const std::string &password\) const noex-](#page-276-0)

[9.46.3.9 secureHash\(HashFunctionCtx &hash,](#page-276-1)

[9.46.3.10 verify\(HashFunctionCtx &hashCtx, const Password-](#page-277-0)

[9.47 PasswordHash Interface Reference](#page-278-0) . . . . . . . . . . . . . . . . . . . . 279 [9.47.1 Detailed Description](#page-279-0) . . . . . . . . . . . . . . . . . . . . . . . 280 [9.47.2 Member Typedef Documentation](#page-279-1) . . . . . . . . . . . . . . . . 280 [9.47.2.1 uptr\\_t](#page-279-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 280 [9.47.3 Member Function Documentation](#page-279-3) . . . . . . . . . . . . . . . 280 [9.47.3.1 hashSize\(\) const noexcept\(true\)=0](#page-279-4) . . . . . . . . . . 280 [9.47.3.2 seedSize\(\) const noexcept\(true\)=0](#page-280-0) . . . . . . . . . . 281

[9.48 PrivateKey Interface Reference](#page-280-1) . . . . . . . . . . . . . . . . . . . . . . 281 [9.48.1 Detailed Description](#page-281-0) . . . . . . . . . . . . . . . . . . . . . . . 282 [9.48.2 Member Typedef Documentation](#page-282-0) . . . . . . . . . . . . . . . . 283 [9.48.2.1 uptrc\\_t](#page-282-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 283 [9.48.3 Member Function Documentation](#page-282-2) . . . . . . . . . . . . . . . 283

— AUTOSAR CONFIDENTIAL —

18 of 412

[cept\(true\)=0](#page-276-0) . . . . . . . . . . . . . . . . . . . . . . . 277

[cept\(false\)=0](#page-276-1) . . . . . . . . . . . . . . . . . . . . . . 277

[Hash &passwordHash\) const noexcept\(false\)=0](#page-277-0) . . . 278

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[ReservedObjectIndex\\_t reservedIn](#page-276-1)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-276-1)

AUTOSAR AP Release 18-03

[params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-282-3)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-282-3)

[cept\(false\)=0](#page-282-3) . . . . . . . . . . . . . . . . . . . . . . 283

[ters::sptrc\\_t params=nullptr\) noexcept\(false\)=0](#page-284-2) . . . 285

[cept\(true\)=0](#page-288-0) . . . . . . . . . . . . . . . . . . . . . . . 289

[cept\(true\)=0](#page-291-4) . . . . . . . . . . . . . . . . . . . . . . . 292

[FunctionCtx &hashFunc\) const noexcept\(false\)=0](#page-291-5) . . 292

[HashFunctionCtx &hashFunc\) const noexcept\(false\)](#page-292-0) 293

[ters::sptrc\\_t params=nullptr\) noexcept\(false\)=0](#page-295-1) . . . 296

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.48.3.1 getPublicKey\(DomainParameters::sptrc\\_t](#page-282-3)

[9.49 PrivateKeyContext Interface Reference](#page-283-0) . . . . . . . . . . . . . . . . . . 284 [9.49.1 Detailed Description](#page-284-0) . . . . . . . . . . . . . . . . . . . . . . . 285 [9.49.2 Member Function Documentation](#page-284-1) . . . . . . . . . . . . . . . 285 [9.49.2.1 setKey\(const PrivateKey &key, DomainParame-](#page-284-2)

[9.50 RandomGeneratorCtx Interface Reference](#page-285-0) . . . . . . . . . . . . . . . . 286 [9.50.1 Detailed Description](#page-287-0) . . . . . . . . . . . . . . . . . . . . . . . 288 [9.50.2 Member Typedef Documentation](#page-287-1) . . . . . . . . . . . . . . . . 288 [9.50.2.1 sptr\\_t](#page-287-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 288 [9.50.3 Member Function Documentation](#page-287-3) . . . . . . . . . . . . . . . 288 [9.50.3.1 reseed\(ReadOnlyMemRegion seed\) noexcept\(true\)=0](#page-287-4) 288 [9.50.3.2 reseed\(const SecretSeed &seed\) noexcept\(false\)=0](#page-287-5) 288

[9.50.3.3 generate\(WritableMemRegion output\) noex-](#page-288-0)

[9.51.3.2 hashPublicKey\(WritableMemRegion hash, Hash-](#page-291-5)

[9.51.3.3 hashPublicKey\(std::vector](#page-292-0)< byte\_t, Alloc > &hash,

[9.52 PublicKeyContext Interface Reference](#page-293-0) . . . . . . . . . . . . . . . . . . 294 [9.52.1 Detailed Description](#page-294-0) . . . . . . . . . . . . . . . . . . . . . . . 295 [9.52.2 Member Function Documentation](#page-295-0) . . . . . . . . . . . . . . . 296 [9.52.2.1 setKey\(const PublicKey &key, DomainParame-](#page-295-1)

[9.53 SecretSeed Interface Reference](#page-296-0) . . . . . . . . . . . . . . . . . . . . . 297 [9.53.1 Detailed Description](#page-297-0) . . . . . . . . . . . . . . . . . . . . . . . 298 [9.53.2 Member Typedef Documentation](#page-297-1) . . . . . . . . . . . . . . . . 298 [9.53.2.1 uptrc\\_t](#page-297-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 298 [9.53.2.2 Usage\\_t](#page-297-3) . . . . . . . . . . . . . . . . . . . . . . . . . 298

[9.54 Serializable Interface Reference](#page-298-0) . . . . . . . . . . . . . . . . . . . . . . 299 [9.54.1 Detailed Description](#page-298-1) . . . . . . . . . . . . . . . . . . . . . . . 299 [9.54.2 Member Typedef Documentation](#page-299-0) . . . . . . . . . . . . . . . . 300 [9.54.2.1 FormatId\\_t](#page-299-1) . . . . . . . . . . . . . . . . . . . . . . . 300 [9.54.3 Constructor & Destructor Documentation](#page-299-2) . . . . . . . . . . . 300 9.54.3.1 ∼[Serializable\(\)=default](#page-299-3) . . . . . . . . . . . . . . . . . 300

[9.54.4 Member Function Documentation](#page-299-4) . . . . . . . . . . . . . . . 300

— AUTOSAR CONFIDENTIAL —

19 of 412

[9.51 PublicKey Interface Reference](#page-289-0) . . . . . . . . . . . . . . . . . . . . . . . 290 [9.51.1 Detailed Description](#page-291-0) . . . . . . . . . . . . . . . . . . . . . . . 292 [9.51.2 Member Typedef Documentation](#page-291-1) . . . . . . . . . . . . . . . . 292 [9.51.2.1 uptrc\\_t](#page-291-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 292 [9.51.3 Member Function Documentation](#page-291-3) . . . . . . . . . . . . . . . 292 [9.51.3.1 checkKey\(bool strongCheck=true\) const noex-](#page-291-4)

AUTOSAR AP Release 18-03

[9.54.4.1 exportPublicly\(WritableMemRegion](#page-299-5) ∗output=nullptr,

[9.54.4.2 exportPublicly\(std::vector](#page-300-0)< byte\_t, Alloc > &output,

[9.54.5 Member Data Documentation](#page-300-1) . . . . . . . . . . . . . . . . . . 301 [9.54.5.1 FORMAT\\_DEFAULT](#page-300-2) . . . . . . . . . . . . . . . . . . 301 [9.54.5.2 FORMAT\\_RAW\\_VALUE\\_ONLY](#page-301-0) . . . . . . . . . . . . 302

[9.55 SigEncodePrivateCtx Interface Reference](#page-301-1) . . . . . . . . . . . . . . . . 302 [9.55.1 Detailed Description](#page-302-0) . . . . . . . . . . . . . . . . . . . . . . . 303 [9.55.2 Member Typedef Documentation](#page-303-0) . . . . . . . . . . . . . . . . 304 [9.55.2.1 uptr\\_t](#page-303-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 304

[9.56 Signature Interface Reference](#page-303-2) . . . . . . . . . . . . . . . . . . . . . . . 304 [9.56.1 Detailed Description](#page-304-0) . . . . . . . . . . . . . . . . . . . . . . . 305 [9.56.2 Member Typedef Documentation](#page-305-0) . . . . . . . . . . . . . . . . 306 [9.56.2.1 uptrc\\_t](#page-305-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 306 [9.56.3 Constructor & Destructor Documentation](#page-305-2) . . . . . . . . . . . 306 9.56.3.1 ∼[Signature\(\)=default](#page-305-3) . . . . . . . . . . . . . . . . . . 306

[9.56.4 Member Function Documentation](#page-305-4) . . . . . . . . . . . . . . . 306 [9.56.4.1 getHashAlgId\(\) const noexcept\(true\)=0](#page-305-5) . . . . . . . . 306

[9.57.3 Member Function Documentation](#page-307-2) . . . . . . . . . . . . . . . 308 [9.57.3.1 requiredHashSize\(\) const noexcept\(true\)=0](#page-307-3) . . . . . 308 [9.57.3.2 requiredHashAlgId\(\) const noexcept\(true\)=0](#page-307-4) . . . . . 308 [9.57.3.3 signatureSize\(\) const noexcept\(true\)=0](#page-307-5) . . . . . . . . 308

> [ReservedObjectIndex\\_t reservedIn](#page-310-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-310-4)

[cept\(false\)=0](#page-310-4) . . . . . . . . . . . . . . . . . . . . . . 311

[Region hash\) const noexcept\(false\)=0](#page-311-0) . . . . . . . . 312

[OnlyMemRegion hash\) const noexcept\(false\)](#page-312-0) . . . . 313

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.57 SignatureHandler Interface Reference](#page-306-0) . . . . . . . . . . . . . . . . . . 307 [9.57.1 Detailed Description](#page-306-1) . . . . . . . . . . . . . . . . . . . . . . . 307 [9.57.2 Constructor & Destructor Documentation](#page-307-0) . . . . . . . . . . . 308 9.57.2.1 ∼[SignatureHandler\(\)=default](#page-307-1) . . . . . . . . . . . . . 308

[9.58 SignPrivateCtx Interface Reference](#page-308-0) . . . . . . . . . . . . . . . . . . . . 309 [9.58.1 Detailed Description](#page-310-0) . . . . . . . . . . . . . . . . . . . . . . . 311 [9.58.2 Member Typedef Documentation](#page-310-1) . . . . . . . . . . . . . . . . 311 [9.58.2.1 uptr\\_t](#page-310-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 311 [9.58.3 Member Function Documentation](#page-310-3) . . . . . . . . . . . . . . . 311 [9.58.3.1 sign\(const HashFunctionCtx &hash,](#page-310-4)

[9.58.3.2 sign\(WritableMemRegion signature, ReadOnlyMem-](#page-311-0)

[9.58.3.3 sign\(std::vector](#page-312-0)< byte\_t, Alloc > &signature, Read-

[9.59 StreamCipherCtx Interface Reference](#page-313-0) . . . . . . . . . . . . . . . . . . 314 [9.59.1 Detailed Description](#page-315-0) . . . . . . . . . . . . . . . . . . . . . . . 316 [9.59.2 Member Typedef Documentation](#page-315-1) . . . . . . . . . . . . . . . . 316 [9.59.2.1 uptr\\_t](#page-315-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 316

— AUTOSAR CONFIDENTIAL —

20 of 412

[FormatId\\_t formatId=FORMAT\\_DEFAULT\) const](#page-299-5)

[FormatId\\_t formatId=FORMAT\\_DEFAULT\) const](#page-300-0)

[noexcept\(false\)=0](#page-299-5) . . . . . . . . . . . . . . . . . . . 300

[noexcept\(false\)](#page-300-0) . . . . . . . . . . . . . . . . . . . . . 301

AUTOSAR AP Release 18-03

[9.59.3 Member Function Documentation](#page-315-3) . . . . . . . . . . . . . . . 316 [9.59.3.1 getIVSize\(\) const noexcept\(true\)=0](#page-315-4) . . . . . . . . . . 316 [9.59.3.2 getBlockSize\(\) const noexcept\(true\)=0](#page-316-0) . . . . . . . . 317 [9.59.3.3 isBytewiseMode\(\) const noexcept\(true\)=0](#page-316-1) . . . . . . 317 [9.59.3.4 isSeekableMode\(\) const noexcept\(true\)=0](#page-316-2) . . . . . . 317

[9.59.3.5 isValidIVSize\(std::size\\_t ivSize\) const noex-](#page-316-3)

[9.59.3.8 seek\(std::int64\\_t offset, bool fromBegin=true\) noex-](#page-318-0)

[9.59.3.9 processBlocks\(WritableMemRegion out, ReadOnly-](#page-319-0)

[9.59.3.10 processBlocks\(ReadWriteMemRegion inOut\) noex-](#page-319-1)

[9.59.3.11 processBytes\(WritableMemRegion out, ReadOnly-](#page-320-0)

[9.59.3.12 processBytes\(std::vector](#page-321-0)< byte\_t, Alloc > &out,

[9.59.3.13 finishBytes\(WritableMemRegion out, ReadOnly-](#page-322-0)

[9.59.3.14 finishBytes\(std::vector](#page-323-0)< byte\_t, Alloc > &out, Read-

[9.60.3.2 processBlocks\(WritableMemRegion out, ReadOnly-](#page-326-5)

[9.61 SymmetricKey Interface Reference](#page-327-0) . . . . . . . . . . . . . . . . . . . . 328 [9.61.1 Detailed Description](#page-328-0) . . . . . . . . . . . . . . . . . . . . . . . 329 [9.61.2 Member Typedef Documentation](#page-328-1) . . . . . . . . . . . . . . . . 329 [9.61.2.1 uptrc\\_t](#page-328-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 329

[9.62 SymmetricKeyContext Interface Reference](#page-329-0) . . . . . . . . . . . . . . . . 330 [9.62.1 Detailed Description](#page-330-0) . . . . . . . . . . . . . . . . . . . . . . . 331 [9.62.2 Member Function Documentation](#page-330-1) . . . . . . . . . . . . . . . 331 [9.62.2.1 setKey\(const SymmetricKey &key, bool directTrans-](#page-330-2)

[9.63 SymmetricKeyWrapCtx Interface Reference](#page-331-0) . . . . . . . . . . . . . . . 332 [9.63.1 Detailed Description](#page-333-0) . . . . . . . . . . . . . . . . . . . . . . . 334 [9.63.2 Member Typedef Documentation](#page-333-1) . . . . . . . . . . . . . . . . 334 [9.63.2.1 uptr\\_t](#page-333-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 334 [9.63.3 Member Function Documentation](#page-333-3) . . . . . . . . . . . . . . . 334

— AUTOSAR CONFIDENTIAL —

21 of 412

[9.60 SymmetricBlockCipherCtx Interface Reference](#page-324-0) . . . . . . . . . . . . . 325 [9.60.1 Detailed Description](#page-326-0) . . . . . . . . . . . . . . . . . . . . . . . 327 [9.60.2 Member Typedef Documentation](#page-326-1) . . . . . . . . . . . . . . . . 327 [9.60.2.1 uptr\\_t](#page-326-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 327 [9.60.3 Member Function Documentation](#page-326-3) . . . . . . . . . . . . . . . 327 [9.60.3.1 getBlockSize\(\) const noexcept\(true\)=0](#page-326-4) . . . . . . . . 327

[9.59.3.6 start\(ReadOnlyMemRegion iv\) noexcept\(false\)=0](#page-317-0) . . 318 [9.59.3.7 start\(const SecretSeed &iv\) noexcept\(false\)=0](#page-317-1) . . . 318

[cept\(true\)=0](#page-316-3) . . . . . . . . . . . . . . . . . . . . . . . 317

[cept\(false\)=0](#page-318-0) . . . . . . . . . . . . . . . . . . . . . . 319

[MemRegion in\) noexcept\(false\)=0](#page-319-0) . . . . . . . . . . 320

[cept\(false\)=0](#page-319-1) . . . . . . . . . . . . . . . . . . . . . . 320

[MemRegion in\) noexcept\(false\)=0](#page-320-0) . . . . . . . . . . 321

[ReadOnlyMemRegion in\) noexcept\(false\)](#page-321-0) . . . . . . 322

[MemRegion in\) noexcept\(false\)=0](#page-322-0) . . . . . . . . . . 323

[OnlyMemRegion in\) noexcept\(false\)](#page-323-0) . . . . . . . . . 324

[MemRegion in\) const noexcept\(false\)=0](#page-326-5) . . . . . . . 327

[form=true\) noexcept\(false\)=0](#page-330-2) . . . . . . . . . . . . . 331

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.62.2.2 isDirectTransform\(\) const noexcept\(true\)=0](#page-330-3) . . . . . 331

AUTOSAR AP Release 18-03

[9.63.3.1 targetKeyGranularity\(\) const noexcept\(true\)=0](#page-333-4) . . . . 334 [9.63.3.2 maxTargetKeyLength\(\) const noexcept\(true\)=0](#page-334-0) . . . 335

[const noexcept\(true\)=0](#page-334-1) . . . . . . . . . . . . . . . . . 335

[const KeyMaterial &key\) const noexcept\(false\)=0](#page-335-0) . . 336

[cept\(false\)=0](#page-335-1) . . . . . . . . . . . . . . . . . . . . . . 336

[cept\(false\)=0](#page-337-0) . . . . . . . . . . . . . . . . . . . . . . 338

[ture &signature\) const noexcept\(false\)=0](#page-340-4) . . . . . . . 341

[Region signature\) const noexcept\(false\)=0](#page-341-0) . . . . . . 342

[servedIndex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const](#page-344-0)

[noexcept\(false\)=0](#page-344-0) . . . . . . . . . . . . . . . . . . . 345

[&params\) const noexcept\(true\)=0](#page-344-1) . . . . . . . . . . . 345

[&verifier\) const noexcept\(false\)=0](#page-347-3) . . . . . . . . . . . 348

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.66.3.2 version\(\) const noexcept\(true\)=0](#page-347-4) . . . . . . . . . . . 348 [9.66.3.3 signature\(\) const noexcept\(true\)=0](#page-348-0) . . . . . . . . . . 349

[Seed, AlgId\\_t targetAlgId, SecretSeed::Usage\\_t](#page-335-1) [allowedUsage, ReservedObjectIndex\\_t reservedIn](#page-335-1)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-335-1)

[Key, AlgId\\_t algId, Key::Usage\\_t al](#page-337-0)[lowedUsage, DomainParameters::sptrc\\_t](#page-337-0) [params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-337-0)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-337-0)

[9.63.3.3 calculateWrappedKeySize\(std::size\\_t keyLength\)](#page-334-1)

[9.63.3.4 wrapKeyMaterial\(WritableMemRegion wrapped,](#page-335-0)

[9.63.3.5 unwrapSeed\(ReadOnlyMemRegion wrapped-](#page-335-1)

[9.63.3.6 unwrapKey\(ReadOnlyMemRegion wrapped-](#page-337-0)

[9.64 VerifyPublicCtx Interface Reference](#page-338-0) . . . . . . . . . . . . . . . . . . . . 339 [9.64.1 Detailed Description](#page-340-0) . . . . . . . . . . . . . . . . . . . . . . . 341 [9.64.2 Member Typedef Documentation](#page-340-1) . . . . . . . . . . . . . . . . 341 [9.64.2.1 uptr\\_t](#page-340-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 341 [9.64.3 Member Function Documentation](#page-340-3) . . . . . . . . . . . . . . . 341 [9.64.3.1 verify\(const HashFunctionCtx &hash, const Signa-](#page-340-4)

[9.64.3.2 verify\(ReadOnlyMemRegion hash, ReadOnlyMem-](#page-341-0)

[9.65.3.2 getDomainParameters\(ReservedObjectIndex\\_t re-](#page-344-0)

[9.65.3.3 isSameParameters\(const DomainParameters](#page-344-1)

[9.66 X509CertRequest Interface Reference](#page-345-0) . . . . . . . . . . . . . . . . . . 346 [9.66.1 Detailed Description](#page-346-0) . . . . . . . . . . . . . . . . . . . . . . . 347 [9.66.2 Member Typedef Documentation](#page-347-0) . . . . . . . . . . . . . . . . 348 [9.66.2.1 uptrc\\_t](#page-347-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 348 [9.66.3 Member Function Documentation](#page-347-2) . . . . . . . . . . . . . . . 348 [9.66.3.1 verify\(HashFunctionCtx &hash, VerifyPublicCtx](#page-347-3)

— AUTOSAR CONFIDENTIAL —

22 of 412

[9.65 X509AlgorithmId Interface Reference](#page-342-0) . . . . . . . . . . . . . . . . . . . 343 [9.65.1 Detailed Description](#page-343-0) . . . . . . . . . . . . . . . . . . . . . . . 344 [9.65.2 Member Typedef Documentation](#page-343-1) . . . . . . . . . . . . . . . . 344 [9.65.2.1 uptrc\\_t](#page-343-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 344 [9.65.3 Member Function Documentation](#page-343-3) . . . . . . . . . . . . . . . 344 [9.65.3.1 hasDomainParameters\(\) const noexcept\(true\)=0](#page-343-4) . . 344

AUTOSAR AP Release 18-03

[9.66.3.4 subjectPublicKeyInfo\(\) const noexcept\(true\)=0](#page-348-1) . . . 349

[params=nullptr, ReservedObjectIndex\\_t reservedIn](#page-350-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-350-4)

[derSubjectDN, ReadOnlyMemRegion](#page-354-4) ∗[x509Extensions=nullptr, unsigned ver](#page-354-4)[sion=1, ReservedObjectIndex\\_t reservedIn](#page-354-4)[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-354-4)

[dex=ALLOC\\_OBJECT\\_ON\\_HEAP\) const noex-](#page-357-3)

[cept\(false\)=0](#page-357-3) . . . . . . . . . . . . . . . . . . . . . . 358

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[cept\(false\)=0](#page-354-4) . . . . . . . . . . . . . . . . . . . . . . 355

[cept\(false\)=0](#page-350-4) . . . . . . . . . . . . . . . . . . . . . . 351

[cept\(true\)=0](#page-351-0) . . . . . . . . . . . . . . . . . . . . . . . 352

[9.67 X509PublicKeyInfo Interface Reference](#page-349-0) . . . . . . . . . . . . . . . . . 350 [9.67.1 Detailed Description](#page-350-0) . . . . . . . . . . . . . . . . . . . . . . . 351 [9.67.2 Member Typedef Documentation](#page-350-1) . . . . . . . . . . . . . . . . 351 [9.67.2.1 uptrc\\_t](#page-350-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 351 [9.67.3 Member Function Documentation](#page-350-3) . . . . . . . . . . . . . . . 351

[9.67.3.2 isSameKey\(const PublicKey &publicKey\) const noex-](#page-351-0)

[9.68 X509RequestSignerCtx Interface Reference](#page-352-0) . . . . . . . . . . . . . . . 353 [9.68.1 Detailed Description](#page-354-0) . . . . . . . . . . . . . . . . . . . . . . . 355 [9.68.2 Member Typedef Documentation](#page-354-1) . . . . . . . . . . . . . . . . 355 [9.68.2.1 uptr\\_t](#page-354-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 355 [9.68.3 Member Function Documentation](#page-354-3) . . . . . . . . . . . . . . . 355

[9.69 X509Signature Interface Reference](#page-355-0) . . . . . . . . . . . . . . . . . . . . 356 [9.69.1 Detailed Description](#page-356-0) . . . . . . . . . . . . . . . . . . . . . . . 357 [9.69.2 Member Typedef Documentation](#page-357-0) . . . . . . . . . . . . . . . . 358 [9.69.2.1 uptrc\\_t](#page-357-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 358 [9.69.3 Member Function Documentation](#page-357-2) . . . . . . . . . . . . . . . 358 [9.69.3.1 getSignature\(ReservedObjectIndex\\_t reservedIn-](#page-357-3)

[9.70 KeysAccessViolation Interface Reference](#page-358-0) . . . . . . . . . . . . . . . . 359 [9.70.1 Detailed Description](#page-359-0) . . . . . . . . . . . . . . . . . . . . . . . 360 [9.71 KeySlotContentProps Struct Reference](#page-359-1) . . . . . . . . . . . . . . . . . . 360 [9.71.1 Detailed Description](#page-359-2) . . . . . . . . . . . . . . . . . . . . . . . 360 [9.71.2 Member Data Documentation](#page-360-0) . . . . . . . . . . . . . . . . . . 361 [9.71.2.1 objectUid](#page-360-1) . . . . . . . . . . . . . . . . . . . . . . . . 361 [9.71.2.2 dependencyUid](#page-360-2) . . . . . . . . . . . . . . . . . . . . . 361 [9.71.2.3 algId](#page-360-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 361 [9.71.2.4 objectSize](#page-360-4) . . . . . . . . . . . . . . . . . . . . . . . . 361 [9.71.2.5 allowedUsage](#page-360-5) . . . . . . . . . . . . . . . . . . . . . . 361 [9.71.2.6 objectType](#page-360-6) . . . . . . . . . . . . . . . . . . . . . . . . 361 [9.71.2.7 exportability](#page-360-7) . . . . . . . . . . . . . . . . . . . . . . . 361

[9.72 KeySlotPrototypeProps Struct Reference](#page-361-0) . . . . . . . . . . . . . . . . . 362 [9.72.1 Detailed Description](#page-361-1) . . . . . . . . . . . . . . . . . . . . . . . 362 [9.72.2 Member Data Documentation](#page-361-2) . . . . . . . . . . . . . . . . . . 362

— AUTOSAR CONFIDENTIAL —

23 of 412

[9.68.3.1 createCertRequest\(ReadOnlyMemRegion](#page-354-4)

[9.67.3.1 getPublicKey\(DomainParameters::sptrc\\_t](#page-350-4)

AUTOSAR AP Release 18-03

[9.72.2.1 logicalSlotUid](#page-361-3) . . . . . . . . . . . . . . . . . . . . . . 362 [9.72.2.2 ownerUid](#page-361-4) . . . . . . . . . . . . . . . . . . . . . . . . 362 [9.72.2.3 cryptoProviderUid](#page-361-5) . . . . . . . . . . . . . . . . . . . 362 [9.72.2.4 versionTrack](#page-362-0) . . . . . . . . . . . . . . . . . . . . . . . 363 [9.72.2.5 algId](#page-362-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 363 [9.72.2.6 slotCapacity](#page-362-2) . . . . . . . . . . . . . . . . . . . . . . . 363 [9.72.2.7 objectType](#page-362-3) . . . . . . . . . . . . . . . . . . . . . . . . 363 [9.72.2.8 dependecyType](#page-362-4) . . . . . . . . . . . . . . . . . . . . . 363 [9.72.2.9 versionControl](#page-362-5) . . . . . . . . . . . . . . . . . . . . . 363 [9.72.2.10 exportability](#page-362-6) . . . . . . . . . . . . . . . . . . . . . . . 363

[9.73 KeyStorageProvider Interface Reference](#page-363-0) . . . . . . . . . . . . . . . . . 364 [9.73.1 Detailed Description](#page-364-0) . . . . . . . . . . . . . . . . . . . . . . . 365 [9.73.2 Member Typedef Documentation](#page-365-0) . . . . . . . . . . . . . . . . 366 [9.73.2.1 sptr\\_t](#page-365-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 366 [9.73.2.2 SlotNumber\\_t](#page-365-2) . . . . . . . . . . . . . . . . . . . . . . 366 [9.73.2.3 ObjectUid\\_t](#page-365-3) . . . . . . . . . . . . . . . . . . . . . . . 366 [9.73.2.4 SlotUid\\_t](#page-366-0) . . . . . . . . . . . . . . . . . . . . . . . . 367 [9.73.2.5 ContentType\\_t](#page-366-1) . . . . . . . . . . . . . . . . . . . . . 367 [9.73.3 Constructor & Destructor Documentation](#page-366-2) . . . . . . . . . . . 367 9.73.3.1 ∼[KeyStorageProvider\(\)=default](#page-366-3) . . . . . . . . . . . . 367

[9.73.4 Member Function Documentation](#page-366-4) . . . . . . . . . . . . . . . 367 [9.73.4.1 findSlot\(const SlotUid\\_t &slotUid, Crypto-](#page-366-5)

[9.73.4.2 findObject\(const ObjectUid\\_t &objectUid, Con-](#page-367-0)

[9.73.4.3 isEmpty\(SlotNumber\\_t slotNum\) const noex-](#page-368-0)

[9.73.4.4 openExisting\(SlotNumber\\_t slotNum\) noex-](#page-368-1)

[9.73.4.6 saveVolatile\(SlotNumber\\_t slotNum, const Trusted-](#page-369-1)

[9.73.4.8 getPrototypedProps\(SlotNumber\\_t slotNum,](#page-371-0)

[9.73.4.9 getContentProps\(SlotNumber\\_t slotNum, KeySlot-](#page-371-1)

[9.73.4.10 getDefaultCryptoProviderUid\(SlotNumber\\_t slot-](#page-372-0)

[9.73.4.11 getOwner\(SlotNumber\\_t slotNum, ActorUID\\_t](#page-372-1)

— AUTOSAR CONFIDENTIAL —

24 of 412

[9.73.4.5 openEmpty\(SlotNumber\\_t slotNum\) noexcept\(false\)=03](#page-369-0)70

[9.73.4.7 clear\(SlotNumber\\_t slotNum\) noexcept\(false\)=0](#page-370-0) . . . 371

[ProviderUID\\_t &providerUid, SlotNumber\\_t pre-](#page-366-5)

[tentType\\_t objectType, CryptoProviderUID\\_t](#page-367-0) [&providerUid, SlotNumber\\_t previous-](#page-367-0)

[viousFound=INVALID\\_SLOT\) const noexcept\(true\)=0](#page-366-5) 367

[Found=INVALID\\_SLOT\) const noexcept\(true\)=0](#page-367-0) . . 368

[cept\(false\)=0](#page-368-0) . . . . . . . . . . . . . . . . . . . . . . 369

[cept\(false\)=0](#page-368-1) . . . . . . . . . . . . . . . . . . . . . . 369

[Container &container\) noexcept\(false\)=0](#page-369-1) . . . . . . . 370

[KeySlotPrototypeProps &props\) noexcept\(false\)=0](#page-371-0) . 372

[ContentProps &props\) noexcept\(false\)=0](#page-371-1) . . . . . . 372

[cept\(false\)=0](#page-372-0) . . . . . . . . . . . . . . . . . . . . . . 373

[&ownerUid\) noexcept\(false\)=0](#page-372-1) . . . . . . . . . . . . 373

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[Num, CryptoProviderUID\\_t &providerUid\) noex-](#page-372-0)

AUTOSAR AP Release 18-03

Permissions > ∗[users=nullptr\) noexcept\(false\)=0](#page-373-0) . . 374

[9.73.4.12 getUsers\(SlotNumber\\_t slotNum, std::vector](#page-373-0)< User-

[9.73.5 Member Data Documentation](#page-374-0) . . . . . . . . . . . . . . . . . . 375 [9.73.5.1 INVALID\\_SLOT](#page-374-1) . . . . . . . . . . . . . . . . . . . . . 375

[9.74 UserPermissions Struct Reference](#page-374-2) . . . . . . . . . . . . . . . . . . . . 375 [9.74.1 Detailed Description](#page-374-3) . . . . . . . . . . . . . . . . . . . . . . . 375 [9.74.2 Member Data Documentation](#page-374-4) . . . . . . . . . . . . . . . . . . 375 [9.74.2.1 actorUid](#page-374-5) . . . . . . . . . . . . . . . . . . . . . . . . . 375 [9.74.2.2 allowedUsage](#page-375-0) . . . . . . . . . . . . . . . . . . . . . . 376

[9.75 BasicCertInfo Interface Reference](#page-375-1) . . . . . . . . . . . . . . . . . . . . 376 [9.75.1 Detailed Description](#page-376-0) . . . . . . . . . . . . . . . . . . . . . . . 377 [9.75.2 Member Typedef Documentation](#page-376-1) . . . . . . . . . . . . . . . . 377 [9.75.2.1 KeyConstraints\\_t](#page-376-2) . . . . . . . . . . . . . . . . . . . . 377 [9.75.3 Member Function Documentation](#page-376-3) . . . . . . . . . . . . . . . 377 [9.75.3.1 subjectPubKey\(\) const noexcept\(true\)=0](#page-376-4) . . . . . . . 377 [9.75.3.2 subjectDN\(\) const noexcept\(true\)=0](#page-376-5) . . . . . . . . . 377 [9.75.3.3 isCA\(\) const noexcept\(true\)=0](#page-377-0) . . . . . . . . . . . . . 378 [9.75.3.4 pathLimit\(\) const noexcept\(true\)=0](#page-377-1) . . . . . . . . . . 378 [9.75.3.5 constraints\(\) const noexcept\(true\)=0](#page-377-2) . . . . . . . . . 378 [9.75.4 Member Data Documentation](#page-378-0) . . . . . . . . . . . . . . . . . . 379 [9.75.4.1 CONSTR\\_NONE](#page-378-1) . . . . . . . . . . . . . . . . . . . . 379 [9.75.4.2 CONSTR\\_DIGITAL\\_SIGNATURE](#page-378-2) . . . . . . . . . . . 379 [9.75.4.3 CONSTR\\_NON\\_REPUDIATION](#page-378-3) . . . . . . . . . . . 379 [9.75.4.4 CONSTR\\_KEY\\_ENCIPHERMENT](#page-378-4) . . . . . . . . . . 379 [9.75.4.5 CONSTR\\_DATA\\_ENCIPHERMENT](#page-378-5) . . . . . . . . . 379 [9.75.4.6 CONSTR\\_KEY\\_AGREEMENT](#page-378-6) . . . . . . . . . . . . 379 [9.75.4.7 CONSTR\\_KEY\\_CERT\\_SIGN](#page-379-0) . . . . . . . . . . . . . 380 [9.75.4.8 CONSTR\\_CRL\\_SIGN](#page-379-1) . . . . . . . . . . . . . . . . . 380 [9.75.4.9 CONSTR\\_ENCIPHER\\_ONLY](#page-379-2) . . . . . . . . . . . . . 380 [9.75.4.10 CONSTR\\_DECIPHER\\_ONLY](#page-379-3) . . . . . . . . . . . . . 380

[9.76 Certificate Interface Reference](#page-379-4) . . . . . . . . . . . . . . . . . . . . . . 380 [9.76.1 Detailed Description](#page-380-0) . . . . . . . . . . . . . . . . . . . . . . . 381 [9.76.2 Member Typedef Documentation](#page-381-0) . . . . . . . . . . . . . . . . 382 [9.76.2.1 uptrc\\_t](#page-381-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 382 [9.76.3 Member Function Documentation](#page-381-2) . . . . . . . . . . . . . . . 382 [9.76.3.1 x509Version\(\) const noexcept\(true\)=0](#page-381-3) . . . . . . . . 382 [9.76.3.2 isRoot\(\) const noexcept\(true\)=0](#page-381-4) . . . . . . . . . . . . 382 [9.76.3.3 issuerDN\(\) const =0](#page-381-5) . . . . . . . . . . . . . . . . . . 382 [9.76.3.4 startTime\(\) const noexcept\(true\)=0](#page-382-0) . . . . . . . . . . 383 [9.76.3.5 endTime\(\) const noexcept\(true\)=0](#page-382-1) . . . . . . . . . . 383

[9.76.3.6 serialNumber\(WritableMemRegion](#page-382-2) ∗sn=nullptr)

[9.76.3.7 authorityKeyId\(WritableMemRegion](#page-383-0) ∗id=nullptr)

[9.76.3.8 subjectKeyId\(WritableMemRegion](#page-383-1) ∗id=nullptr) const

— AUTOSAR CONFIDENTIAL —

25 of 412

[const noexcept\(false\)=0](#page-382-2) . . . . . . . . . . . . . . . . 383

[const noexcept\(false\)=0](#page-383-0) . . . . . . . . . . . . . . . . 384

[noexcept\(false\)=0](#page-383-1) . . . . . . . . . . . . . . . . . . . 384

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

[noexcept\(false\)=0](#page-384-0) . . . . . . . . . . . . . . . . . . . 385

[const noexcept\(false\)=0](#page-386-5) . . . . . . . . . . . . . . . . 387

∗[attribute=nullptr\) const noexcept\(false\)=0](#page-391-0) . . . . . . 392

[tribute\) const noexcept\(false\)=0](#page-391-1) . . . . . . . . . . . . 392

∗[attribute=nullptr\) const noexcept\(false\)=0](#page-392-0) . . . . . . 393

[std::string &attribute\) const noexcept\(false\)=0](#page-393-0) . . . . 394

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[9.76.3.9 verifyMe\(const Certificate](#page-384-0) ∗caCert=nullptr) const

[9.77.3.2 challengePassword\(std::string](#page-386-5) ∗password=nullptr)

[9.79.5 Member Function Documentation](#page-390-2) . . . . . . . . . . . . . . . 391 9.79.5.1 getDN(std::string ∗[dn=nullptr\) const noexcept\(false\)=0](#page-390-3) 391 [9.79.5.2 setDN\(const std::string &dn\) noexcept\(false\)=0](#page-390-4) . . . 391

[9.79.5.3 getAttribute\(AttributeId id, std::string](#page-391-0)

[9.79.5.4 setAttribute\(AttributeId id, const std::string &at-](#page-391-1)

[9.79.5.5 getAttribute\(AttributeId id, unsigned index, std::string](#page-392-0)

[9.79.5.6 setAttribute\(AttributeId id, unsigned index, const](#page-393-0)

[9.80.4 Member Function Documentation](#page-394-4) . . . . . . . . . . . . . . . 395 [9.80.4.1 count\(\) const noexcept\(true\)=0](#page-394-5) . . . . . . . . . . . . 395

[9.81 X509InvalidArgument Interface Reference](#page-395-0) . . . . . . . . . . . . . . . . 396 [9.81.1 Detailed Description](#page-395-1) . . . . . . . . . . . . . . . . . . . . . . . 396 [9.82 X509LogicError Interface Reference](#page-396-0) . . . . . . . . . . . . . . . . . . . 397 [9.82.1 Detailed Description](#page-396-1) . . . . . . . . . . . . . . . . . . . . . . . 397 [9.83 X509Provider Interface Reference](#page-397-0) . . . . . . . . . . . . . . . . . . . . 398 [9.83.1 Detailed Description](#page-397-1) . . . . . . . . . . . . . . . . . . . . . . . 398 [9.83.2 Member Typedef Documentation](#page-398-0) . . . . . . . . . . . . . . . . 399

— AUTOSAR CONFIDENTIAL —

26 of 412

[9.80 X509Extensions Interface Reference](#page-393-1) . . . . . . . . . . . . . . . . . . . 394 [9.80.1 Detailed Description](#page-393-2) . . . . . . . . . . . . . . . . . . . . . . . 394 [9.80.2 Member Typedef Documentation](#page-394-0) . . . . . . . . . . . . . . . . 395 [9.80.2.1 sptr\\_t](#page-394-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 395 [9.80.3 Constructor & Destructor Documentation](#page-394-2) . . . . . . . . . . . 395 9.80.3.1 ∼[X509Extensions\(\)=default](#page-394-3) . . . . . . . . . . . . . . 395

[9.78 X509BadAlloc Interface Reference](#page-387-0) . . . . . . . . . . . . . . . . . . . . 388 [9.78.1 Detailed Description](#page-388-0) . . . . . . . . . . . . . . . . . . . . . . . 389 [9.79 X509DN Interface Reference](#page-388-1) . . . . . . . . . . . . . . . . . . . . . . . 389 [9.79.1 Detailed Description](#page-388-2) . . . . . . . . . . . . . . . . . . . . . . . 389 [9.79.2 Member Typedef Documentation](#page-389-0) . . . . . . . . . . . . . . . . 390 [9.79.2.1 uptrc\\_t](#page-389-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 390 [9.79.3 Member Enumeration Documentation](#page-389-2) . . . . . . . . . . . . . 390 [9.79.3.1 AttributeId](#page-389-3) . . . . . . . . . . . . . . . . . . . . . . . . 390 [9.79.4 Constructor & Destructor Documentation](#page-390-0) . . . . . . . . . . . 391 9.79.4.1 ∼[X509DN\(\)=default](#page-390-1) . . . . . . . . . . . . . . . . . . 391

[9.77 CertificateRequest Interface Reference](#page-385-0) . . . . . . . . . . . . . . . . . . 386 [9.77.1 Detailed Description](#page-386-0) . . . . . . . . . . . . . . . . . . . . . . . 387 [9.77.2 Member Typedef Documentation](#page-386-1) . . . . . . . . . . . . . . . . 387 [9.77.2.1 uptrc\\_t](#page-386-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 387 [9.77.3 Member Function Documentation](#page-386-3) . . . . . . . . . . . . . . . 387 [9.77.3.1 verify\(\) const noexcept\(true\)=0](#page-386-4) . . . . . . . . . . . . 387

AUTOSAR AP Release 18-03

[9.83.2.1 sptr\\_t](#page-398-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 399

[9.84 X509RuntimeError Interface Reference](#page-398-2) . . . . . . . . . . . . . . . . . . 399 [9.84.1 Detailed Description](#page-399-0) . . . . . . . . . . . . . . . . . . . . . . . 400 [9.85 X509Unsupported Interface Reference](#page-400-0) . . . . . . . . . . . . . . . . . . 401 [9.85.1 Detailed Description](#page-401-0) . . . . . . . . . . . . . . . . . . . . . . . 402 [9.86 Class Hierarchy](#page-401-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 402 [9.87 Class List](#page-403-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 404

[A Mentioned Class Tables](#page-406-0) 407

[B Span](#page-408-0) 409

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

27 of 412

AUTOSAR AP Release 18-03

<span id="page-27-0"></span>**1 Introduction and functional overview**

ment of the AUTOSAR Adaptive Platform.

28 of 412

This specification describes the functionality, API and the configuration for the AUTOSAR Adaptive Crypto Stack as part of the functional cluster Security Manage-

The Crypto Stack offers applications a standardized interface to cryptographic operations. The Crypto Stack realizes the APIs and manages actual implementations of operations, as well as management functionality handling configuration and brokering.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-28-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

29 of 412

module that are not included in the AUTOSAR glossary [\[1\]](#page-29-4).

HSM Hardware Security Module TPM Trusted Platform Module IPC Inter-Process Communication

The glossary below includes acronyms and abbreviations relevant to the Crypto Stack

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-29-0"></span>**3 Related documentation**

<span id="page-29-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

<span id="page-29-6"></span>[3] Specification of Manifest

<span id="page-29-3"></span>**3.3 Related specification**

AUTOSAR\_RS\_SecurityManagement

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-29-2"></span>**3.2 Related standards and norms**

<span id="page-29-5"></span>[2] Requirements on Security Management for Adaptive Platform

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-29-4"></span>[1] Glossary

See chapter [3.1.](#page-29-1)

See chapter [3.1.](#page-29-1)

30 of 412

AUTOSAR AP Release 18-03

<span id="page-30-0"></span>**4 Constraints and assumptions**

The current version of this document is missing some functionality that was available

The following functionality is required, but not worked out currently:

There is currently no API available to access secure counter primitives that an

Currently there is only a synchronous API specification and asynchronous behav-

An asynchronous interface requires a specification for managing memory and access to memory (e.g. shared state for std::shared\_ptr or std::future).

Both Crypto APIs don't provide complete support of the X.509 functionality yet. But the Direct Crypto API provides a skeleton of the future X.509 interface that

Now modeling and software specification of access control aspects are missed,

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-30-1"></span>**4.1 Limitations**

• **Secure Counter**

in the AUTOSAR Classic Platform:

• **Asynchronous interface**

• **Memory management**

• **X.509 certificates support**

implementation may provide.

ior must be implemented by the client.

Currently this has to be addressed by the client.

• **Access Control in the Modeled Crypto API**

but should be introduced in the next release.

<span id="page-30-2"></span>**4.2 Applicability to car domains**

No restrictions to applicability.

31 of 412

should be extended and completed in the next release.

AUTOSAR AP Release 18-03

<span id="page-31-0"></span>**5 Dependencies to other functional clusters**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

There are currently no dependencies to other functional clusters.

32 of 412

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_01233\]](#page-63-0) [\[SWS\\_CRYPTO\\_01234\]](#page-63-1) [\[SWS\\_CRYPTO\\_01235\]](#page-63-2) [\[SWS\\_CRYPTO\\_01236\]](#page-63-3) [\[SWS\\_CRYPTO\\_01237\]](#page-63-4) [\[SWS\\_CRYPTO\\_01238\]](#page-63-5) [\[SWS\\_CRYPTO\\_01239\]](#page-64-0) [\[SWS\\_CRYPTO\\_01240\]](#page-64-1) [\[SWS\\_CRYPTO\\_01241\]](#page-65-0) [\[SWS\\_CRYPTO\\_01242\]](#page-65-1) [\[SWS\\_CRYPTO\\_01243\]](#page-66-0) [\[SWS\\_CRYPTO\\_20733\]](#page-181-2) [\[SWS\\_CRYPTO\\_23800\]](#page-328-3) [\[SWS\\_CRYPTO\\_23911\]](#page-330-4)

[\[SWS\\_CRYPTO\\_01233\]](#page-63-0) [\[SWS\\_CRYPTO\\_01234\]](#page-63-1) [\[SWS\\_CRYPTO\\_01235\]](#page-63-2) [\[SWS\\_CRYPTO\\_01236\]](#page-63-3) [\[SWS\\_CRYPTO\\_01237\]](#page-63-4) [\[SWS\\_CRYPTO\\_01238\]](#page-63-5) [\[SWS\\_CRYPTO\\_01239\]](#page-64-0) [\[SWS\\_CRYPTO\\_01240\]](#page-64-1) [\[SWS\\_CRYPTO\\_01241\]](#page-65-0) [\[SWS\\_CRYPTO\\_01242\]](#page-65-1) [\[SWS\\_CRYPTO\\_01243\]](#page-66-0) [\[SWS\\_CRYPTO\\_20733\]](#page-181-2) [\[SWS\\_CRYPTO\\_22500\]](#page-281-1) [\[SWS\\_CRYPTO\\_22611\]](#page-284-3)

[\[SWS\\_CRYPTO\\_20512\]](#page-151-5) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_22611\]](#page-284-3) [\[SWS\\_CRYPTO\\_23911\]](#page-330-4)

[\[SWS\\_CRYPTO\\_10006\]](#page-88-7) [\[SWS\\_CRYPTO\\_10600\]](#page-113-5) [\[SWS\\_CRYPTO\\_10603\]](#page-113-6) [\[SWS\\_CRYPTO\\_10611\]](#page-114-5) [\[SWS\\_CRYPTO\\_10618\]](#page-116-3) [\[SWS\\_CRYPTO\\_20517\]](#page-153-2) [\[SWS\\_CRYPTO\\_30112\]](#page-367-1)

[\[SWS\\_CRYPTO\\_10100\]](#page-103-8) [\[SWS\\_CRYPTO\\_20514\]](#page-152-2) [\[SWS\\_CRYPTO\\_20515\]](#page-152-3) [\[SWS\\_CRYPTO\\_30004\]](#page-359-3) [\[SWS\\_CRYPTO\\_30104\]](#page-365-4) [\[SWS\\_CRYPTO\\_30112\]](#page-367-1)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The following tables reference the requirements specified in [\[2\]](#page-29-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

symmetric keys from the users

asymmetric private keys from

generation and usage of session

secure storage of different cryptographic artifacts

unique identification of cryptographic objects

— AUTOSAR CONFIDENTIAL —

**Requirement Description Satisfied by**

<span id="page-32-1"></span>**[RS\_CRYPTO\_02001]** The Crypto Stack shall conceal

<span id="page-32-2"></span>**[RS\_CRYPTO\_02002]** The Crypto Stack shall conceal

the users

<span id="page-32-5"></span>**[RS\_CRYPTO\_02003]** The Crypto Stack shall support

<span id="page-32-3"></span>**[RS\_CRYPTO\_02004]** The Crypto Stack shall support

<span id="page-32-4"></span>**[RS\_CRYPTO\_02005]** The Crypto Stack shall support

33 of 412

keys

<span id="page-32-0"></span>**6 Requirements Tracing**

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_10100\]](#page-103-8) [\[SWS\\_CRYPTO\\_10111\]](#page-104-3) [\[SWS\\_CRYPTO\\_10112\]](#page-104-4) [\[SWS\\_CRYPTO\\_10113\]](#page-104-5)

[\[SWS\\_CRYPTO\\_20723\]](#page-173-1) [\[SWS\\_CRYPTO\\_20734\]](#page-181-3) [\[SWS\\_CRYPTO\\_21311\]](#page-228-5) [\[SWS\\_CRYPTO\\_21411\]](#page-233-5) [\[SWS\\_CRYPTO\\_21514\]](#page-242-1) [\[SWS\\_CRYPTO\\_21515\]](#page-243-1) [\[SWS\\_CRYPTO\\_21811\]](#page-258-5) [\[SWS\\_CRYPTO\\_21812\]](#page-260-1) [\[SWS\\_CRYPTO\\_23000\]](#page-297-4) [\[SWS\\_CRYPTO\\_24015\]](#page-335-2)

[\[SWS\\_CRYPTO\\_10619\]](#page-117-2) [\[SWS\\_CRYPTO\\_21202\]](#page-223-6) [\[SWS\\_CRYPTO\\_21211\]](#page-223-7) [\[SWS\\_CRYPTO\\_21617\]](#page-251-2) [\[SWS\\_CRYPTO\\_23002\]](#page-297-5)

[\[SWS\\_CRYPTO\\_30002\]](#page-361-6) [\[SWS\\_CRYPTO\\_30003\]](#page-374-6) [\[SWS\\_CRYPTO\\_30117\]](#page-370-1) [\[SWS\\_CRYPTO\\_30121\]](#page-372-2) [\[SWS\\_CRYPTO\\_30122\]](#page-373-1)

[\[SWS\\_CRYPTO\\_01109\]](#page-56-0) [\[SWS\\_CRYPTO\\_01242\]](#page-65-1) [\[SWS\\_CRYPTO\\_01244\]](#page-66-1) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1)

[\[SWS\\_CRYPTO\\_01235\]](#page-63-2) [\[SWS\\_CRYPTO\\_01238\]](#page-63-5) [\[SWS\\_CRYPTO\\_01239\]](#page-64-0) [\[SWS\\_CRYPTO\\_01241\]](#page-65-0) [\[SWS\\_CRYPTO\\_01242\]](#page-65-1) [\[SWS\\_CRYPTO\\_01245\]](#page-66-2) [\[SWS\\_CRYPTO\\_01246\]](#page-66-3) [\[SWS\\_CRYPTO\\_10004\]](#page-87-6) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_21212\]](#page-223-8) [\[SWS\\_CRYPTO\\_21213\]](#page-224-3) [\[SWS\\_CRYPTO\\_21412\]](#page-234-1) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21614\]](#page-248-3) [\[SWS\\_CRYPTO\\_21615\]](#page-250-1) [\[SWS\\_CRYPTO\\_21813\]](#page-261-1) [\[SWS\\_CRYPTO\\_21814\]](#page-263-1)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

supported by Crypto Stack shall provide information about "origin" and "version" of the key

handling of "secret seeds" in a way similar to secret keys

restrictions of the allowed usage scope for keys and "secret

Stack shall support separation of applications access rights on two categories: owner and users

<span id="page-33-2"></span>**[RS\_CRYPTO\_02006]** The key objects' identifiers

<span id="page-33-4"></span>**[RS\_CRYPTO\_02007]** The Crypto Stack shall support

<span id="page-33-3"></span>**[RS\_CRYPTO\_02008]** The Crypto Stack shall support

seeds"

<span id="page-33-5"></span>**[RS\_CRYPTO\_02009]** For each key slot the Crypto

<span id="page-33-0"></span>**[RS\_CRYPTO\_02101]** The Crypto Stack shall provide

<span id="page-33-1"></span>**[RS\_CRYPTO\_02102]** The Crypto Stack shall prevent

34 of 412

interfaces to generate cryptographic keys for all supported primitives

keys from being used in incompatible or insecure ways

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_01110\]](#page-56-1) [\[SWS\\_CRYPTO\\_01248\]](#page-67-0) [\[SWS\\_CRYPTO\\_01249\]](#page-67-1) [\[SWS\\_CRYPTO\\_20748\]](#page-194-1) [\[SWS\\_CRYPTO\\_20749\]](#page-195-1) [\[SWS\\_CRYPTO\\_21500\]](#page-237-1) [\[SWS\\_CRYPTO\\_21600\]](#page-247-5)

[\[SWS\\_CRYPTO\\_01111\]](#page-56-2) [\[SWS\\_CRYPTO\\_01250\]](#page-67-2) [\[SWS\\_CRYPTO\\_01251\]](#page-67-3) [\[SWS\\_CRYPTO\\_01252\]](#page-67-4) [\[SWS\\_CRYPTO\\_20743\]](#page-189-1) [\[SWS\\_CRYPTO\\_20752\]](#page-197-2) [\[SWS\\_CRYPTO\\_20753\]](#page-198-1) [\[SWS\\_CRYPTO\\_20758\]](#page-202-1) [\[SWS\\_CRYPTO\\_21300\]](#page-228-6) [\[SWS\\_CRYPTO\\_21400\]](#page-233-6) [\[SWS\\_CRYPTO\\_21800\]](#page-258-6) [\[SWS\\_CRYPTO\\_24000\]](#page-333-5)

[\[SWS\\_CRYPTO\\_01109\]](#page-56-0) [\[SWS\\_CRYPTO\\_01242\]](#page-65-1) [\[SWS\\_CRYPTO\\_01246\]](#page-66-3) [\[SWS\\_CRYPTO\\_01247\]](#page-66-4) [\[SWS\\_CRYPTO\\_20728\]](#page-177-1) [\[SWS\\_CRYPTO\\_20729\]](#page-178-2) [\[SWS\\_CRYPTO\\_20730\]](#page-178-3) [\[SWS\\_CRYPTO\\_20731\]](#page-179-1) [\[SWS\\_CRYPTO\\_20732\]](#page-180-1) [\[SWS\\_CRYPTO\\_23100\]](#page-298-2)

[\[SWS\\_CRYPTO\\_20736\]](#page-183-1) [\[SWS\\_CRYPTO\\_20737\]](#page-184-1) [\[SWS\\_CRYPTO\\_20738\]](#page-185-1) [\[SWS\\_CRYPTO\\_22300\]](#page-273-3) [\[SWS\\_CRYPTO\\_22400\]](#page-279-5)

[\[SWS\\_CRYPTO\\_10004\]](#page-87-6) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21614\]](#page-248-3) [\[SWS\\_CRYPTO\\_21615\]](#page-250-1)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

cryptographic key material from

cryptographic keys with another

interfaces to import and export cryptographic keys into or from a local key storage or a session

interfaces for secure processing

the algorithm specification in any key generation or derivation

— AUTOSAR CONFIDENTIAL —

primitives to derive

a base key material

primitive to exchange

<span id="page-34-1"></span>**[RS\_CRYPTO\_02103]** The Crypto Stack shall support

<span id="page-34-2"></span>**[RS\_CRYPTO\_02104]** The Crypto Stack shall support a

entity

<span id="page-34-0"></span>**[RS\_CRYPTO\_02105]** The Crypto Stack shall provide

objects

<span id="page-34-4"></span>**[RS\_CRYPTO\_02106]** The Crypto Stack shall provide

<span id="page-34-3"></span>**[RS\_CRYPTO\_02107]** The Crypto Stack shall support

request

35 of 412

of passwords

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_20414\]](#page-146-3) [\[SWS\\_CRYPTO\\_20719\]](#page-169-1) [\[SWS\\_CRYPTO\\_20720\]](#page-170-1) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_20735\]](#page-182-1) [\[SWS\\_CRYPTO\\_20900\]](#page-212-7) [\[SWS\\_CRYPTO\\_21412\]](#page-234-1) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21614\]](#page-248-3) [\[SWS\\_CRYPTO\\_21615\]](#page-250-1) [\[SWS\\_CRYPTO\\_21813\]](#page-261-1) [\[SWS\\_CRYPTO\\_21814\]](#page-263-1) [\[SWS\\_CRYPTO\\_22502\]](#page-282-4) [\[SWS\\_CRYPTO\\_22611\]](#page-284-3) [\[SWS\\_CRYPTO\\_22811\]](#page-295-2) [\[SWS\\_CRYPTO\\_24211\]](#page-343-5) [\[SWS\\_CRYPTO\\_24212\]](#page-344-2) [\[SWS\\_CRYPTO\\_24213\]](#page-344-3) [\[SWS\\_CRYPTO\\_24411\]](#page-350-5)

[\[SWS\\_CRYPTO\\_30000\]](#page-100-5) [\[SWS\\_CRYPTO\\_30100\]](#page-364-1)

[\[SWS\\_CRYPTO\\_10001\]](#page-87-7) [\[SWS\\_CRYPTO\\_10613\]](#page-115-3) [\[SWS\\_CRYPTO\\_10618\]](#page-116-3) [\[SWS\\_CRYPTO\\_30002\]](#page-361-6) [\[SWS\\_CRYPTO\\_30118\]](#page-371-2)

[\[SWS\\_CRYPTO\\_10005\]](#page-87-8) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21614\]](#page-248-3) [\[SWS\\_CRYPTO\\_21615\]](#page-250-1)

[\[SWS\\_CRYPTO\\_20728\]](#page-177-1) [\[SWS\\_CRYPTO\\_20729\]](#page-178-2) [\[SWS\\_CRYPTO\\_20730\]](#page-178-3) [\[SWS\\_CRYPTO\\_20731\]](#page-179-1) [\[SWS\\_CRYPTO\\_20732\]](#page-180-1) [\[SWS\\_CRYPTO\\_23111\]](#page-299-6) [\[SWS\\_CRYPTO\\_23112\]](#page-300-3)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

domain parameters

interfaces for management and usage of algorithm-specific

<span id="page-35-3"></span>**[RS\_CRYPTO\_02108]** The Crypto Stack shall provide

<span id="page-35-2"></span>**[RS\_CRYPTO\_02109]** The Crypto Stack shall support a

<span id="page-35-0"></span>**[RS\_CRYPTO\_02110]** The Crypto Stack shall support

<span id="page-35-1"></span>**[RS\_CRYPTO\_02111]** The Crypto Stack shall provide

<span id="page-35-4"></span>**[RS\_CRYPTO\_02112]** The Crypto Stack shall execute

36 of 412

information

logically centralized "Key Storage" for all cryptographic artifacts used on the ECU

the prototyping of applications' access rights and content restrictions of key slot resources

applications a possibility to define usage restrictions of any new generated or derived key

export/import of a key value together with its meta

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_20513\]](#page-151-6) [\[SWS\\_CRYPTO\\_20719\]](#page-169-1) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_20730\]](#page-178-3) [\[SWS\\_CRYPTO\\_20738\]](#page-185-1) [\[SWS\\_CRYPTO\\_21216\]](#page-225-1) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21514\]](#page-242-1) [\[SWS\\_CRYPTO\\_21515\]](#page-243-1) [\[SWS\\_CRYPTO\\_21618\]](#page-252-1)

[\[SWS\\_CRYPTO\\_10001\]](#page-87-7) [\[SWS\\_CRYPTO\\_30003\]](#page-374-6) [\[SWS\\_CRYPTO\\_30122\]](#page-373-1)

[\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_21312\]](#page-229-1) [\[SWS\\_CRYPTO\\_21412\]](#page-234-1) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21614\]](#page-248-3) [\[SWS\\_CRYPTO\\_21813\]](#page-261-1) [\[SWS\\_CRYPTO\\_21814\]](#page-263-1) [\[SWS\\_CRYPTO\\_22502\]](#page-282-4) [\[SWS\\_CRYPTO\\_24016\]](#page-337-1)

[\[SWS\\_CRYPTO\\_30001\]](#page-100-6) [\[SWS\\_CRYPTO\\_30002\]](#page-361-6)

[\[SWS\\_CRYPTO\\_01103\]](#page-55-2) [\[SWS\\_CRYPTO\\_01104\]](#page-55-3) [\[SWS\\_CRYPTO\\_01203\]](#page-57-2) [\[SWS\\_CRYPTO\\_01204\]](#page-58-0) [\[SWS\\_CRYPTO\\_01205\]](#page-58-1) [\[SWS\\_CRYPTO\\_01206\]](#page-58-2) [\[SWS\\_CRYPTO\\_01207\]](#page-58-3) [\[SWS\\_CRYPTO\\_20200\]](#page-130-6) [\[SWS\\_CRYPTO\\_20742\]](#page-188-1) [\[SWS\\_CRYPTO\\_20744\]](#page-190-1) [\[SWS\\_CRYPTO\\_23600\]](#page-315-5) [\[SWS\\_CRYPTO\\_23700\]](#page-326-6) [\[SWS\\_CRYPTO\\_23900\]](#page-330-5)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

shall support control of the exportability property of a key

the possibility to restrict the allowed usage of a key individually to each user

assigning required domain parameters to a key in its generation or derivation

the version control of key objects

kept in the Key Storage according to the key slot

interfaces to use symmetric encryption and decryption

— AUTOSAR CONFIDENTIAL —

<span id="page-36-3"></span>**[RS\_CRYPTO\_02113]** The Crypto Stack interfaces

object

<span id="page-36-1"></span>**[RS\_CRYPTO\_02114]** The Crypto Stack shall support

application

procedure

<span id="page-36-2"></span>**[RS\_CRYPTO\_02116]** The Crypto Stack shall support

prototype

primitives

37 of 412

<span id="page-36-0"></span>**[RS\_CRYPTO\_02201]** The Crypto Stack shall provide

<span id="page-36-4"></span>**[RS\_CRYPTO\_02115]** The Crypto Stack shall enforce

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_01103\]](#page-55-2) [\[SWS\\_CRYPTO\\_01104\]](#page-55-3) [\[SWS\\_CRYPTO\\_01203\]](#page-57-2) [\[SWS\\_CRYPTO\\_01204\]](#page-58-0) [\[SWS\\_CRYPTO\\_01205\]](#page-58-1) [\[SWS\\_CRYPTO\\_01206\]](#page-58-2) [\[SWS\\_CRYPTO\\_01207\]](#page-58-3) [\[SWS\\_CRYPTO\\_20200\]](#page-130-6) [\[SWS\\_CRYPTO\\_20750\]](#page-196-1) [\[SWS\\_CRYPTO\\_20751\]](#page-197-3) [\[SWS\\_CRYPTO\\_20754\]](#page-199-1) [\[SWS\\_CRYPTO\\_20755\]](#page-200-2) [\[SWS\\_CRYPTO\\_20800\]](#page-209-1) [\[SWS\\_CRYPTO\\_21000\]](#page-218-1) [\[SWS\\_CRYPTO\\_22200\]](#page-271-1) [\[SWS\\_CRYPTO\\_22600\]](#page-284-4) [\[SWS\\_CRYPTO\\_22800\]](#page-294-1) [\[SWS\\_CRYPTO\\_23200\]](#page-302-1)

[\[SWS\\_CRYPTO\\_01104\]](#page-55-3) [\[SWS\\_CRYPTO\\_01105\]](#page-56-3) [\[SWS\\_CRYPTO\\_01106\]](#page-56-4) [\[SWS\\_CRYPTO\\_01217\]](#page-60-0) [\[SWS\\_CRYPTO\\_01218\]](#page-61-0) [\[SWS\\_CRYPTO\\_01219\]](#page-61-1) [\[SWS\\_CRYPTO\\_01220\]](#page-61-2) [\[SWS\\_CRYPTO\\_01221\]](#page-61-3) [\[SWS\\_CRYPTO\\_01222\]](#page-60-1) [\[SWS\\_CRYPTO\\_01223\]](#page-61-4) [\[SWS\\_CRYPTO\\_01225\]](#page-61-5) [\[SWS\\_CRYPTO\\_01226\]](#page-62-0) [\[SWS\\_CRYPTO\\_01227\]](#page-62-1) [\[SWS\\_CRYPTO\\_01228\]](#page-62-2) [\[SWS\\_CRYPTO\\_20300\]](#page-136-6) [\[SWS\\_CRYPTO\\_20746\]](#page-192-1) [\[SWS\\_CRYPTO\\_22100\]](#page-269-1) [\[SWS\\_CRYPTO\\_23300\]](#page-304-1)

**Requirement Description Satisfied by**

interfaces to use asymmetric encryption and decryption

<span id="page-37-0"></span>**[RS\_CRYPTO\_02202]** The Crypto Stack shall provide

primitives

<span id="page-37-1"></span>**[RS\_CRYPTO\_02203]** The Crypto Stack shall provide

38 of 412

interfaces to use message authentication code primitives

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_01104\]](#page-55-3) [\[SWS\\_CRYPTO\\_01105\]](#page-56-3) [\[SWS\\_CRYPTO\\_01106\]](#page-56-4) [\[SWS\\_CRYPTO\\_01217\]](#page-60-0) [\[SWS\\_CRYPTO\\_01218\]](#page-61-0) [\[SWS\\_CRYPTO\\_01219\]](#page-61-1) [\[SWS\\_CRYPTO\\_01220\]](#page-61-2) [\[SWS\\_CRYPTO\\_01221\]](#page-61-3) [\[SWS\\_CRYPTO\\_01222\]](#page-60-1) [\[SWS\\_CRYPTO\\_01223\]](#page-61-4) [\[SWS\\_CRYPTO\\_01225\]](#page-61-5) [\[SWS\\_CRYPTO\\_01226\]](#page-62-0) [\[SWS\\_CRYPTO\\_01227\]](#page-62-1) [\[SWS\\_CRYPTO\\_01228\]](#page-62-2) [\[SWS\\_CRYPTO\\_20754\]](#page-199-1) [\[SWS\\_CRYPTO\\_20755\]](#page-200-2) [\[SWS\\_CRYPTO\\_20756\]](#page-200-3) [\[SWS\\_CRYPTO\\_20757\]](#page-201-1) [\[SWS\\_CRYPTO\\_22200\]](#page-271-1) [\[SWS\\_CRYPTO\\_23200\]](#page-302-1) [\[SWS\\_CRYPTO\\_23300\]](#page-304-1) [\[SWS\\_CRYPTO\\_23400\]](#page-306-2) [\[SWS\\_CRYPTO\\_23500\]](#page-310-5) [\[SWS\\_CRYPTO\\_24100\]](#page-340-5)

[\[SWS\\_CRYPTO\\_01107\]](#page-56-5) [\[SWS\\_CRYPTO\\_01211\]](#page-59-0) [\[SWS\\_CRYPTO\\_01212\]](#page-59-1) [\[SWS\\_CRYPTO\\_01213\]](#page-60-2) [\[SWS\\_CRYPTO\\_01214\]](#page-60-3) [\[SWS\\_CRYPTO\\_01215\]](#page-60-4) [\[SWS\\_CRYPTO\\_01216\]](#page-60-5) [\[SWS\\_CRYPTO\\_20300\]](#page-136-6) [\[SWS\\_CRYPTO\\_20747\]](#page-193-1) [\[SWS\\_CRYPTO\\_21100\]](#page-220-3) [\[SWS\\_CRYPTO\\_23300\]](#page-304-1)

[\[SWS\\_CRYPTO\\_01108\]](#page-56-6) [\[SWS\\_CRYPTO\\_01229\]](#page-62-3) [\[SWS\\_CRYPTO\\_01230\]](#page-62-4) [\[SWS\\_CRYPTO\\_01231\]](#page-63-6) [\[SWS\\_CRYPTO\\_20739\]](#page-186-2) [\[SWS\\_CRYPTO\\_20740\]](#page-186-3) [\[SWS\\_CRYPTO\\_20741\]](#page-187-1) [\[SWS\\_CRYPTO\\_22900\]](#page-287-6)

[\[SWS\\_CRYPTO\\_01103\]](#page-55-2) [\[SWS\\_CRYPTO\\_01104\]](#page-55-3) [\[SWS\\_CRYPTO\\_01203\]](#page-57-2) [\[SWS\\_CRYPTO\\_01204\]](#page-58-0) [\[SWS\\_CRYPTO\\_01205\]](#page-58-1) [\[SWS\\_CRYPTO\\_01206\]](#page-58-2) [\[SWS\\_CRYPTO\\_01207\]](#page-58-3) [\[SWS\\_CRYPTO\\_20100\]](#page-128-5) [\[SWS\\_CRYPTO\\_20745\]](#page-191-1)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

interfaces to use digital signature primitives

<span id="page-38-1"></span>**[RS\_CRYPTO\_02204]** The Crypto Stack shall provide

<span id="page-38-2"></span>**[RS\_CRYPTO\_02205]** The Crypto Stack shall provide

primitives

<span id="page-38-3"></span>**[RS\_CRYPTO\_02206]** The Crypto Stack shall provide

<span id="page-38-0"></span>**[RS\_CRYPTO\_02207]** The Crypto Stack shall provide

39 of 412

other primitives

interfaces to use hashing

interfaces to configure and use random number generation primitives directly or indirectly by

interfaces to use authenticated symmetric encryption and decryption primitives

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_20743\]](#page-189-1) [\[SWS\\_CRYPTO\\_24000\]](#page-333-5)

[\[SWS\\_CRYPTO\\_20752\]](#page-197-2) [\[SWS\\_CRYPTO\\_20753\]](#page-198-1) [\[SWS\\_CRYPTO\\_21400\]](#page-233-6) [\[SWS\\_CRYPTO\\_21800\]](#page-258-6) [\[SWS\\_CRYPTO\\_21900\]](#page-265-4)

[\[SWS\\_CRYPTO\\_00001\]](#page-54-3) [\[SWS\\_CRYPTO\\_00002\]](#page-54-4) [\[SWS\\_CRYPTO\\_01001\]](#page-55-4) [\[SWS\\_CRYPTO\\_01101\]](#page-55-5) [\[SWS\\_CRYPTO\\_01102\]](#page-55-6) [\[SWS\\_CRYPTO\\_01103\]](#page-55-2) [\[SWS\\_CRYPTO\\_01104\]](#page-55-3) [\[SWS\\_CRYPTO\\_01105\]](#page-56-3) [\[SWS\\_CRYPTO\\_01106\]](#page-56-4) [\[SWS\\_CRYPTO\\_01107\]](#page-56-5) [\[SWS\\_CRYPTO\\_01108\]](#page-56-6) [\[SWS\\_CRYPTO\\_01109\]](#page-56-0) [\[SWS\\_CRYPTO\\_01110\]](#page-56-1) [\[SWS\\_CRYPTO\\_01111\]](#page-56-2) [\[SWS\\_CRYPTO\\_01112\]](#page-56-7) [\[SWS\\_CRYPTO\\_01114\]](#page-57-3) [\[SWS\\_CRYPTO\\_01201\]](#page-57-4) [\[SWS\\_CRYPTO\\_01202\]](#page-57-5) [\[SWS\\_CRYPTO\\_01301\]](#page-68-1) [\[SWS\\_CRYPTO\\_01302\]](#page-68-2)

[\[SWS\\_CRYPTO\\_01204\]](#page-58-0) [\[SWS\\_CRYPTO\\_01205\]](#page-58-1) [\[SWS\\_CRYPTO\\_01206\]](#page-58-2) [\[SWS\\_CRYPTO\\_01213\]](#page-60-2) [\[SWS\\_CRYPTO\\_01214\]](#page-60-3) [\[SWS\\_CRYPTO\\_01215\]](#page-60-4) [\[SWS\\_CRYPTO\\_01218\]](#page-61-0) [\[SWS\\_CRYPTO\\_01219\]](#page-61-1) [\[SWS\\_CRYPTO\\_01220\]](#page-61-2) [\[SWS\\_CRYPTO\\_01225\]](#page-61-5) [\[SWS\\_CRYPTO\\_01226\]](#page-62-0) [\[SWS\\_CRYPTO\\_01227\]](#page-62-1) [\[SWS\\_CRYPTO\\_20313\]](#page-137-2) [\[SWS\\_CRYPTO\\_20314\]](#page-137-3) [\[SWS\\_CRYPTO\\_20315\]](#page-138-2) [\[SWS\\_CRYPTO\\_20316\]](#page-138-3) [\[SWS\\_CRYPTO\\_20317\]](#page-139-2) [\[SWS\\_CRYPTO\\_20318\]](#page-139-3) [\[SWS\\_CRYPTO\\_23616\]](#page-317-2) [\[SWS\\_CRYPTO\\_23617\]](#page-317-3) [\[SWS\\_CRYPTO\\_23619\]](#page-319-2) [\[SWS\\_CRYPTO\\_23620\]](#page-319-3) [\[SWS\\_CRYPTO\\_23621\]](#page-320-1) [\[SWS\\_CRYPTO\\_23622\]](#page-321-1)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

encapsulation primitives

wrapping primitives

interfaces to use symmetric key

interfaces to use asymmetric key

provide a standardized header

support a streaming approach

— AUTOSAR CONFIDENTIAL —

<span id="page-39-2"></span>**[RS\_CRYPTO\_02208]** The Crypto Stack shall provide

<span id="page-39-3"></span>**[RS\_CRYPTO\_02209]** The Crypto Stack shall provide

<span id="page-39-0"></span>**[RS\_CRYPTO\_02301]** The Crypto Stack API shall

<span id="page-39-1"></span>**[RS\_CRYPTO\_02302]** The Crypto Stack API shall

40 of 412

files structure

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_23623\]](#page-322-1) [\[SWS\\_CRYPTO\\_23624\]](#page-323-1) [\[SWS\\_CRYPTO\\_23711\]](#page-326-7) [\[SWS\\_CRYPTO\\_23712\]](#page-326-8)

[\[SWS\\_CRYPTO\\_23618\]](#page-318-1)

[\[SWS\\_CRYPTO\\_20700\]](#page-162-3) [\[SWS\\_CRYPTO\\_30100\]](#page-364-1)

[\[SWS\\_CRYPTO\\_20759\]](#page-203-1) [\[SWS\\_CRYPTO\\_24212\]](#page-344-2) [\[SWS\\_CRYPTO\\_24311\]](#page-347-5) [\[SWS\\_CRYPTO\\_24313\]](#page-348-2) [\[SWS\\_CRYPTO\\_24314\]](#page-348-3) [\[SWS\\_CRYPTO\\_24411\]](#page-350-5) [\[SWS\\_CRYPTO\\_24511\]](#page-354-5) [\[SWS\\_CRYPTO\\_24611\]](#page-357-4) [\[SWS\\_CRYPTO\\_40000\]](#page-102-3) [\[SWS\\_CRYPTO\\_40100\]](#page-376-6) [\[SWS\\_CRYPTO\\_40200\]](#page-380-1) [\[SWS\\_CRYPTO\\_40300\]](#page-386-6) [\[SWS\\_CRYPTO\\_40400\]](#page-388-3) [\[SWS\\_CRYPTO\\_40500\]](#page-393-3) [\[SWS\\_CRYPTO\\_40600\]](#page-397-2)

[\[SWS\\_CRYPTO\\_20700\]](#page-162-3) [\[SWS\\_CRYPTO\\_20759\]](#page-203-1) [\[SWS\\_CRYPTO\\_24200\]](#page-343-6) [\[SWS\\_CRYPTO\\_24300\]](#page-346-1) [\[SWS\\_CRYPTO\\_24400\]](#page-350-6) [\[SWS\\_CRYPTO\\_24500\]](#page-354-6) [\[SWS\\_CRYPTO\\_24600\]](#page-356-1)

[\[SWS\\_CRYPTO\\_20611\]](#page-157-5) [\[SWS\\_CRYPTO\\_20711\]](#page-165-5) [\[SWS\\_CRYPTO\\_20712\]](#page-165-6)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

support the possibility to move a state of a "counter mode" stream cipher to a random position

separate cryptographic API from

separate cryptographic API from

unified cryptographic primitives naming convention, common for

— AUTOSAR CONFIDENTIAL —

integration with a Public Key

<span id="page-40-4"></span>**[RS\_CRYPTO\_02304]** The Crypto Stack API should

<span id="page-40-2"></span>**[RS\_CRYPTO\_02305]** The Crypto Stack design shall

<span id="page-40-0"></span>**[RS\_CRYPTO\_02306]** The Crypto Stack shall support

<span id="page-40-3"></span>**[RS\_CRYPTO\_02307]** The Crypto Stack design shall

the PKI API

<span id="page-40-1"></span>**[RS\_CRYPTO\_02308]** The Crypto Stack shall support a

all suppliers

41 of 412

key access API

Infrastructure (PKI)

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_20110\]](#page-128-6) [\[SWS\\_CRYPTO\\_20211\]](#page-130-7) [\[SWS\\_CRYPTO\\_20212\]](#page-130-8) [\[SWS\\_CRYPTO\\_20213\]](#page-131-1) [\[SWS\\_CRYPTO\\_20214\]](#page-132-2) [\[SWS\\_CRYPTO\\_20215\]](#page-132-3) [\[SWS\\_CRYPTO\\_20311\]](#page-136-7) [\[SWS\\_CRYPTO\\_20312\]](#page-136-8) [\[SWS\\_CRYPTO\\_20411\]](#page-145-3) [\[SWS\\_CRYPTO\\_20412\]](#page-146-4) [\[SWS\\_CRYPTO\\_20516\]](#page-153-3) [\[SWS\\_CRYPTO\\_20612\]](#page-157-6) [\[SWS\\_CRYPTO\\_20613\]](#page-157-7) [\[SWS\\_CRYPTO\\_20911\]](#page-212-8) [\[SWS\\_CRYPTO\\_20912\]](#page-212-9) [\[SWS\\_CRYPTO\\_20913\]](#page-213-2) [\[SWS\\_CRYPTO\\_20914\]](#page-213-3) [\[SWS\\_CRYPTO\\_20915\]](#page-214-2) [\[SWS\\_CRYPTO\\_20916\]](#page-214-3) [\[SWS\\_CRYPTO\\_20919\]](#page-216-1) [\[SWS\\_CRYPTO\\_21212\]](#page-223-8) [\[SWS\\_CRYPTO\\_21213\]](#page-224-3) [\[SWS\\_CRYPTO\\_21214\]](#page-224-4) [\[SWS\\_CRYPTO\\_21215\]](#page-224-5) [\[SWS\\_CRYPTO\\_21216\]](#page-225-1) [\[SWS\\_CRYPTO\\_21511\]](#page-238-6) [\[SWS\\_CRYPTO\\_21711\]](#page-255-5) [\[SWS\\_CRYPTO\\_21712\]](#page-255-6) [\[SWS\\_CRYPTO\\_21713\]](#page-255-7) [\[SWS\\_CRYPTO\\_21714\]](#page-255-8) [\[SWS\\_CRYPTO\\_21911\]](#page-266-3) [\[SWS\\_CRYPTO\\_21912\]](#page-266-4) [\[SWS\\_CRYPTO\\_22011\]](#page-267-4) [\[SWS\\_CRYPTO\\_22411\]](#page-279-6) [\[SWS\\_CRYPTO\\_22412\]](#page-280-2) [\[SWS\\_CRYPTO\\_23411\]](#page-307-6) [\[SWS\\_CRYPTO\\_23412\]](#page-307-7) [\[SWS\\_CRYPTO\\_23413\]](#page-307-8) [\[SWS\\_CRYPTO\\_23611\]](#page-315-6) [\[SWS\\_CRYPTO\\_23612\]](#page-316-4) [\[SWS\\_CRYPTO\\_23613\]](#page-316-5) [\[SWS\\_CRYPTO\\_23614\]](#page-316-6) [\[SWS\\_CRYPTO\\_23615\]](#page-316-7) [\[SWS\\_CRYPTO\\_23711\]](#page-326-7) [\[SWS\\_CRYPTO\\_23912\]](#page-330-6)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

support the run-time configurable usage style

<span id="page-41-0"></span>**[RS\_CRYPTO\_02309]** The Crypto Stack API shall

42 of 412

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_19000\]](#page-89-3) [\[SWS\\_CRYPTO\\_19100\]](#page-121-5) [\[SWS\\_CRYPTO\\_19111\]](#page-122-4) [\[SWS\\_CRYPTO\\_19112\]](#page-122-5) [\[SWS\\_CRYPTO\\_19113\]](#page-122-6) [\[SWS\\_CRYPTO\\_19600\]](#page-120-2) [\[SWS\\_CRYPTO\\_19700\]](#page-124-2) [\[SWS\\_CRYPTO\\_19800\]](#page-125-2) [\[SWS\\_CRYPTO\\_19900\]](#page-126-2) [\[SWS\\_CRYPTO\\_29400\]](#page-144-2) [\[SWS\\_CRYPTO\\_29500\]](#page-147-2) [\[SWS\\_CRYPTO\\_29600\]](#page-148-2) [\[SWS\\_CRYPTO\\_29700\]](#page-205-2) [\[SWS\\_CRYPTO\\_29800\]](#page-206-1) [\[SWS\\_CRYPTO\\_29900\]](#page-208-2) [\[SWS\\_CRYPTO\\_39900\]](#page-359-4) [\[SWS\\_CRYPTO\\_49500\]](#page-388-4) [\[SWS\\_CRYPTO\\_49600\]](#page-395-2) [\[SWS\\_CRYPTO\\_49700\]](#page-396-2) [\[SWS\\_CRYPTO\\_49800\]](#page-399-1) [\[SWS\\_CRYPTO\\_49900\]](#page-401-2)

[\[SWS\\_CRYPTO\\_10110\]](#page-103-9) [\[SWS\\_CRYPTO\\_10210\]](#page-108-8) [\[SWS\\_CRYPTO\\_10311\]](#page-106-4) [\[SWS\\_CRYPTO\\_10312\]](#page-106-5) [\[SWS\\_CRYPTO\\_10411\]](#page-118-8) [\[SWS\\_CRYPTO\\_10610\]](#page-114-6) [\[SWS\\_CRYPTO\\_10612\]](#page-114-7) [\[SWS\\_CRYPTO\\_10614\]](#page-115-4) [\[SWS\\_CRYPTO\\_10615\]](#page-115-5) [\[SWS\\_CRYPTO\\_10616\]](#page-116-4) [\[SWS\\_CRYPTO\\_10617\]](#page-116-5) [\[SWS\\_CRYPTO\\_19101\]](#page-121-6) [\[SWS\\_CRYPTO\\_19110\]](#page-121-7) [\[SWS\\_CRYPTO\\_20001\]](#page-98-6) [\[SWS\\_CRYPTO\\_20002\]](#page-98-7) [\[SWS\\_CRYPTO\\_20003\]](#page-98-8) [\[SWS\\_CRYPTO\\_20210\]](#page-130-9) [\[SWS\\_CRYPTO\\_20216\]](#page-133-1) [\[SWS\\_CRYPTO\\_20217\]](#page-134-1) [\[SWS\\_CRYPTO\\_20310\]](#page-136-9) [\[SWS\\_CRYPTO\\_20400\]](#page-145-4) [\[SWS\\_CRYPTO\\_20413\]](#page-146-5) [\[SWS\\_CRYPTO\\_20500\]](#page-150-4) [\[SWS\\_CRYPTO\\_20503\]](#page-151-7)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

support an efficient mechanism of error states notification

specification should be complete and allow flexible usage of the

— AUTOSAR CONFIDENTIAL —

stack functionality

<span id="page-42-0"></span>**[RS\_CRYPTO\_02310]** The Crypto Stack API shall

<span id="page-42-1"></span>**[RS\_CRYPTO\_02311]** The Crypto Stack API

43 of 412

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_20511\]](#page-151-8) [\[SWS\\_CRYPTO\\_20600\]](#page-155-3) [\[SWS\\_CRYPTO\\_20601\]](#page-155-4) [\[SWS\\_CRYPTO\\_20602\]](#page-156-2) [\[SWS\\_CRYPTO\\_20701\]](#page-162-4) [\[SWS\\_CRYPTO\\_20702\]](#page-163-3) [\[SWS\\_CRYPTO\\_20710\]](#page-165-7) [\[SWS\\_CRYPTO\\_20901\]](#page-212-10) [\[SWS\\_CRYPTO\\_20902\]](#page-212-11) [\[SWS\\_CRYPTO\\_20917\]](#page-215-2) [\[SWS\\_CRYPTO\\_20918\]](#page-215-3) [\[SWS\\_CRYPTO\\_21611\]](#page-247-6) [\[SWS\\_CRYPTO\\_21612\]](#page-248-4) [\[SWS\\_CRYPTO\\_21613\]](#page-248-5) [\[SWS\\_CRYPTO\\_21616\]](#page-251-3) [\[SWS\\_CRYPTO\\_21700\]](#page-254-1) [\[SWS\\_CRYPTO\\_21910\]](#page-265-5) [\[SWS\\_CRYPTO\\_22000\]](#page-267-5) [\[SWS\\_CRYPTO\\_22311\]](#page-274-4) [\[SWS\\_CRYPTO\\_22312\]](#page-274-5) [\[SWS\\_CRYPTO\\_22313\]](#page-274-6) [\[SWS\\_CRYPTO\\_22314\]](#page-275-4) [\[SWS\\_CRYPTO\\_22315\]](#page-275-5) [\[SWS\\_CRYPTO\\_22316\]](#page-275-6) [\[SWS\\_CRYPTO\\_22317\]](#page-275-7) [\[SWS\\_CRYPTO\\_22318\]](#page-276-2) [\[SWS\\_CRYPTO\\_22320\]](#page-277-1) [\[SWS\\_CRYPTO\\_22711\]](#page-291-6) [\[SWS\\_CRYPTO\\_22712\]](#page-291-7) [\[SWS\\_CRYPTO\\_22713\]](#page-292-1) [\[SWS\\_CRYPTO\\_22901\]](#page-287-7) [\[SWS\\_CRYPTO\\_22911\]](#page-287-8) [\[SWS\\_CRYPTO\\_22912\]](#page-287-9) [\[SWS\\_CRYPTO\\_22913\]](#page-288-1) [\[SWS\\_CRYPTO\\_23101\]](#page-299-7) [\[SWS\\_CRYPTO\\_23110\]](#page-299-8) [\[SWS\\_CRYPTO\\_23310\]](#page-305-6) [\[SWS\\_CRYPTO\\_23311\]](#page-305-7) [\[SWS\\_CRYPTO\\_23410\]](#page-307-9) [\[SWS\\_CRYPTO\\_24011\]](#page-333-6) [\[SWS\\_CRYPTO\\_24012\]](#page-334-2) [\[SWS\\_CRYPTO\\_24013\]](#page-334-3) [\[SWS\\_CRYPTO\\_24014\]](#page-335-3) [\[SWS\\_CRYPTO\\_24111\]](#page-340-6) [\[SWS\\_CRYPTO\\_24112\]](#page-341-1) [\[SWS\\_CRYPTO\\_24312\]](#page-347-6) [\[SWS\\_CRYPTO\\_24412\]](#page-351-1) [\[SWS\\_CRYPTO\\_30101\]](#page-365-5)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

44 of 412

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_30103\]](#page-374-7) [\[SWS\\_CRYPTO\\_30106\]](#page-366-6) [\[SWS\\_CRYPTO\\_30110\]](#page-366-7) [\[SWS\\_CRYPTO\\_30113\]](#page-368-2) [\[SWS\\_CRYPTO\\_30114\]](#page-368-3) [\[SWS\\_CRYPTO\\_30115\]](#page-369-2) [\[SWS\\_CRYPTO\\_30116\]](#page-369-3) [\[SWS\\_CRYPTO\\_30119\]](#page-371-3) [\[SWS\\_CRYPTO\\_40101\]](#page-376-7) [\[SWS\\_CRYPTO\\_40111\]](#page-376-8) [\[SWS\\_CRYPTO\\_40112\]](#page-376-9) [\[SWS\\_CRYPTO\\_40113\]](#page-377-3) [\[SWS\\_CRYPTO\\_40114\]](#page-377-4) [\[SWS\\_CRYPTO\\_40115\]](#page-377-5) [\[SWS\\_CRYPTO\\_40211\]](#page-381-6) [\[SWS\\_CRYPTO\\_40212\]](#page-381-7) [\[SWS\\_CRYPTO\\_40213\]](#page-381-8) [\[SWS\\_CRYPTO\\_40214\]](#page-382-3) [\[SWS\\_CRYPTO\\_40215\]](#page-382-4) [\[SWS\\_CRYPTO\\_40216\]](#page-382-5) [\[SWS\\_CRYPTO\\_40217\]](#page-383-2) [\[SWS\\_CRYPTO\\_40218\]](#page-383-3) [\[SWS\\_CRYPTO\\_40219\]](#page-384-1) [\[SWS\\_CRYPTO\\_40311\]](#page-386-7) [\[SWS\\_CRYPTO\\_40312\]](#page-386-8) [\[SWS\\_CRYPTO\\_40402\]](#page-389-4) [\[SWS\\_CRYPTO\\_40410\]](#page-390-5) [\[SWS\\_CRYPTO\\_40411\]](#page-390-6) [\[SWS\\_CRYPTO\\_40412\]](#page-390-7) [\[SWS\\_CRYPTO\\_40413\]](#page-391-2) [\[SWS\\_CRYPTO\\_40414\]](#page-391-3) [\[SWS\\_CRYPTO\\_40415\]](#page-392-1) [\[SWS\\_CRYPTO\\_40416\]](#page-393-4) [\[SWS\\_CRYPTO\\_40510\]](#page-394-6) [\[SWS\\_CRYPTO\\_40511\]](#page-394-7) [\[SWS\\_CRYPTO\\_40601\]](#page-398-3)

[\[SWS\\_CRYPTO\\_01208\]](#page-58-4) [\[SWS\\_CRYPTO\\_01209\]](#page-59-2) [\[SWS\\_CRYPTO\\_01210\]](#page-59-3) [\[SWS\\_CRYPTO\\_01303\]](#page-69-1) [\[SWS\\_CRYPTO\\_01304\]](#page-70-0) [\[SWS\\_CRYPTO\\_01305\]](#page-72-0) [\[SWS\\_CRYPTO\\_01306\]](#page-74-0) [\[SWS\\_CRYPTO\\_01307\]](#page-75-0) [\[SWS\\_CRYPTO\\_01308\]](#page-76-0) [\[SWS\\_CRYPTO\\_01309\]](#page-77-0) [\[SWS\\_CRYPTO\\_01310\]](#page-78-0) [\[SWS\\_CRYPTO\\_01311\]](#page-80-0) [\[SWS\\_CRYPTO\\_10002\]](#page-87-9) [\[SWS\\_CRYPTO\\_20000\]](#page-99-6) [\[SWS\\_CRYPTO\\_20614\]](#page-157-8) [\[SWS\\_CRYPTO\\_20700\]](#page-162-3) [\[SWS\\_CRYPTO\\_30000\]](#page-100-5) [\[SWS\\_CRYPTO\\_30100\]](#page-364-1) [\[SWS\\_CRYPTO\\_30120\]](#page-372-3)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Requirement Description Satisfied by**

<span id="page-44-0"></span>**[RS\_CRYPTO\_02401]** The Crypto Stack should

45 of 412

support a joint usage of multiple back-end cryptography providers

— AUTOSAR CONFIDENTIAL —

including ones with non-extractable keys AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_01232\]](#page-59-4)

[\[SWS\\_CRYPTO\\_01243\]](#page-66-0) [\[SWS\\_CRYPTO\\_21200\]](#page-222-1) [\[SWS\\_CRYPTO\\_22500\]](#page-281-1) [\[SWS\\_CRYPTO\\_22700\]](#page-291-8) [\[SWS\\_CRYPTO\\_23800\]](#page-328-3)

[\[SWS\\_CRYPTO\\_01236\]](#page-63-3) [\[SWS\\_CRYPTO\\_01240\]](#page-64-1) [\[SWS\\_CRYPTO\\_01245\]](#page-66-2) [\[SWS\\_CRYPTO\\_01246\]](#page-66-3) [\[SWS\\_CRYPTO\\_10001\]](#page-87-7) [\[SWS\\_CRYPTO\\_10002\]](#page-87-9) [\[SWS\\_CRYPTO\\_10003\]](#page-87-10) [\[SWS\\_CRYPTO\\_10004\]](#page-87-6) [\[SWS\\_CRYPTO\\_10005\]](#page-87-8) [\[SWS\\_CRYPTO\\_10100\]](#page-103-8) [\[SWS\\_CRYPTO\\_10200\]](#page-108-9) [\[SWS\\_CRYPTO\\_10211\]](#page-108-10) [\[SWS\\_CRYPTO\\_10300\]](#page-105-5) [\[SWS\\_CRYPTO\\_10400\]](#page-118-9) [\[SWS\\_CRYPTO\\_10601\]](#page-113-7) [\[SWS\\_CRYPTO\\_10602\]](#page-113-8) [\[SWS\\_CRYPTO\\_20101\]](#page-128-7) [\[SWS\\_CRYPTO\\_20312\]](#page-136-8) [\[SWS\\_CRYPTO\\_20318\]](#page-139-3) [\[SWS\\_CRYPTO\\_20319\]](#page-140-1) [\[SWS\\_CRYPTO\\_20320\]](#page-141-1) [\[SWS\\_CRYPTO\\_20321\]](#page-142-1) [\[SWS\\_CRYPTO\\_20501\]](#page-150-5) [\[SWS\\_CRYPTO\\_20502\]](#page-150-6)

**Requirement Description Satisfied by**

prioritizing the processing of

isolating keys and requests

interfaces shall support minimization of resources

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-45-0"></span>**[RS\_CRYPTO\_02402]** The Crypto Stack shall support

requests

<span id="page-45-2"></span>**[RS\_CRYPTO\_02403]** The Crypto Stack shall support

<span id="page-45-1"></span>**[RS\_CRYPTO\_02404]** Design of the Crypto Stack

46 of 412

consumption

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_20703\]](#page-163-4) [\[SWS\\_CRYPTO\\_20704\]](#page-163-5) [\[SWS\\_CRYPTO\\_20705\]](#page-164-3) [\[SWS\\_CRYPTO\\_20706\]](#page-164-4) [\[SWS\\_CRYPTO\\_20707\]](#page-164-5) [\[SWS\\_CRYPTO\\_20713\]](#page-166-2) [\[SWS\\_CRYPTO\\_20714\]](#page-166-3) [\[SWS\\_CRYPTO\\_20715\]](#page-167-2) [\[SWS\\_CRYPTO\\_20716\]](#page-167-3) [\[SWS\\_CRYPTO\\_20719\]](#page-169-1) [\[SWS\\_CRYPTO\\_20720\]](#page-170-1) [\[SWS\\_CRYPTO\\_20721\]](#page-171-1) [\[SWS\\_CRYPTO\\_20722\]](#page-172-1) [\[SWS\\_CRYPTO\\_20723\]](#page-173-1) [\[SWS\\_CRYPTO\\_20724\]](#page-174-1) [\[SWS\\_CRYPTO\\_20725\]](#page-175-2) [\[SWS\\_CRYPTO\\_20726\]](#page-175-3) [\[SWS\\_CRYPTO\\_20727\]](#page-176-1) [\[SWS\\_CRYPTO\\_20733\]](#page-181-2) [\[SWS\\_CRYPTO\\_20734\]](#page-181-3) [\[SWS\\_CRYPTO\\_20735\]](#page-182-1) [\[SWS\\_CRYPTO\\_20736\]](#page-183-1) [\[SWS\\_CRYPTO\\_20737\]](#page-184-1) [\[SWS\\_CRYPTO\\_20738\]](#page-185-1) [\[SWS\\_CRYPTO\\_20739\]](#page-186-2) [\[SWS\\_CRYPTO\\_20740\]](#page-186-3) [\[SWS\\_CRYPTO\\_20741\]](#page-187-1) [\[SWS\\_CRYPTO\\_20742\]](#page-188-1) [\[SWS\\_CRYPTO\\_20743\]](#page-189-1) [\[SWS\\_CRYPTO\\_20744\]](#page-190-1) [\[SWS\\_CRYPTO\\_20745\]](#page-191-1) [\[SWS\\_CRYPTO\\_20746\]](#page-192-1) [\[SWS\\_CRYPTO\\_20747\]](#page-193-1) [\[SWS\\_CRYPTO\\_20748\]](#page-194-1) [\[SWS\\_CRYPTO\\_20749\]](#page-195-1) [\[SWS\\_CRYPTO\\_20750\]](#page-196-1) [\[SWS\\_CRYPTO\\_20751\]](#page-197-3) [\[SWS\\_CRYPTO\\_20752\]](#page-197-2) [\[SWS\\_CRYPTO\\_20753\]](#page-198-1) [\[SWS\\_CRYPTO\\_20754\]](#page-199-1) [\[SWS\\_CRYPTO\\_20755\]](#page-200-2) [\[SWS\\_CRYPTO\\_20756\]](#page-200-3) [\[SWS\\_CRYPTO\\_20757\]](#page-201-1) [\[SWS\\_CRYPTO\\_20758\]](#page-202-1) [\[SWS\\_CRYPTO\\_20759\]](#page-203-1) [\[SWS\\_CRYPTO\\_20801\]](#page-210-3) [\[SWS\\_CRYPTO\\_21001\]](#page-219-3) [\[SWS\\_CRYPTO\\_21101\]](#page-220-4)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

47 of 412

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_21201\]](#page-223-9) [\[SWS\\_CRYPTO\\_21301\]](#page-228-7) [\[SWS\\_CRYPTO\\_21311\]](#page-228-5) [\[SWS\\_CRYPTO\\_21312\]](#page-229-1) [\[SWS\\_CRYPTO\\_21400\]](#page-233-6) [\[SWS\\_CRYPTO\\_21401\]](#page-233-7) [\[SWS\\_CRYPTO\\_21411\]](#page-233-5) [\[SWS\\_CRYPTO\\_21412\]](#page-234-1) [\[SWS\\_CRYPTO\\_21501\]](#page-238-7) [\[SWS\\_CRYPTO\\_21512\]](#page-238-5) [\[SWS\\_CRYPTO\\_21513\]](#page-240-1) [\[SWS\\_CRYPTO\\_21514\]](#page-242-1) [\[SWS\\_CRYPTO\\_21515\]](#page-243-1) [\[SWS\\_CRYPTO\\_21601\]](#page-247-7) [\[SWS\\_CRYPTO\\_21618\]](#page-252-1) [\[SWS\\_CRYPTO\\_21800\]](#page-258-6) [\[SWS\\_CRYPTO\\_21801\]](#page-258-7) [\[SWS\\_CRYPTO\\_21811\]](#page-258-5) [\[SWS\\_CRYPTO\\_21812\]](#page-260-1) [\[SWS\\_CRYPTO\\_21813\]](#page-261-1) [\[SWS\\_CRYPTO\\_21814\]](#page-263-1) [\[SWS\\_CRYPTO\\_22101\]](#page-270-3) [\[SWS\\_CRYPTO\\_22201\]](#page-272-3) [\[SWS\\_CRYPTO\\_22301\]](#page-273-4) [\[SWS\\_CRYPTO\\_22319\]](#page-276-3) [\[SWS\\_CRYPTO\\_22401\]](#page-279-7) [\[SWS\\_CRYPTO\\_22501\]](#page-282-5) [\[SWS\\_CRYPTO\\_22502\]](#page-282-4) [\[SWS\\_CRYPTO\\_22701\]](#page-291-9) [\[SWS\\_CRYPTO\\_23001\]](#page-297-6) [\[SWS\\_CRYPTO\\_23201\]](#page-303-3) [\[SWS\\_CRYPTO\\_23301\]](#page-305-8) [\[SWS\\_CRYPTO\\_23501\]](#page-310-6) [\[SWS\\_CRYPTO\\_23511\]](#page-310-7) [\[SWS\\_CRYPTO\\_23512\]](#page-311-1) [\[SWS\\_CRYPTO\\_23513\]](#page-312-1) [\[SWS\\_CRYPTO\\_23601\]](#page-315-7) [\[SWS\\_CRYPTO\\_23701\]](#page-326-9) [\[SWS\\_CRYPTO\\_23801\]](#page-328-4) [\[SWS\\_CRYPTO\\_24000\]](#page-333-5) [\[SWS\\_CRYPTO\\_24001\]](#page-333-7) [\[SWS\\_CRYPTO\\_24015\]](#page-335-2) [\[SWS\\_CRYPTO\\_24016\]](#page-337-1) [\[SWS\\_CRYPTO\\_24101\]](#page-340-7) [\[SWS\\_CRYPTO\\_24201\]](#page-343-7) [\[SWS\\_CRYPTO\\_24212\]](#page-344-2) [\[SWS\\_CRYPTO\\_24301\]](#page-347-7) [\[SWS\\_CRYPTO\\_24401\]](#page-350-7)

**Requirement Description Satisfied by**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

48 of 412

AUTOSAR AP Release 18-03

[\[SWS\\_CRYPTO\\_24411\]](#page-350-5) [\[SWS\\_CRYPTO\\_24501\]](#page-354-7) [\[SWS\\_CRYPTO\\_24511\]](#page-354-5) [\[SWS\\_CRYPTO\\_24601\]](#page-357-5) [\[SWS\\_CRYPTO\\_24611\]](#page-357-4) [\[SWS\\_CRYPTO\\_30002\]](#page-361-6) [\[SWS\\_CRYPTO\\_30003\]](#page-374-6) [\[SWS\\_CRYPTO\\_30004\]](#page-359-3) [\[SWS\\_CRYPTO\\_30102\]](#page-365-6) [\[SWS\\_CRYPTO\\_30105\]](#page-366-8) [\[SWS\\_CRYPTO\\_40201\]](#page-381-9) [\[SWS\\_CRYPTO\\_40301\]](#page-386-9) [\[SWS\\_CRYPTO\\_40401\]](#page-389-5) [\[SWS\\_CRYPTO\\_40501\]](#page-394-8)

[\[SWS\\_CRYPTO\\_10003\]](#page-87-10) [\[SWS\\_CRYPTO\\_30105\]](#page-366-8) [\[SWS\\_CRYPTO\\_30111\]](#page-366-9)

[\[SWS\\_CRYPTO\\_20717\]](#page-168-2) [\[SWS\\_CRYPTO\\_20718\]](#page-168-3)

**Requirement Description Satisfied by**

the key slots identification in a way independent from a concrete deployment

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

its efficient usage in the "real-time" and "non-real-time"

<span id="page-48-0"></span>**[RS\_CRYPTO\_02405]** The Crypto Stack shall support

<span id="page-48-1"></span>**[RS\_CRYPTO\_02406]** The Crypto Stack shall support

modes

49 of 412

AUTOSAR AP Release 18-03

<span id="page-49-0"></span>**7 Functional specification**

<span id="page-49-1"></span>**7.1 Architectural concepts**

• Crypto Stack management software.

it can also re-use the Public Interface.

cording to the modeled [CryptoJob](#page-406-2)s.

specification and are implementation-specific.

• Language binding

• **Public Interface**

• **Protected Interface**

• **Private Interface**

50 of 412

• Drivers

parts:

The AUTOSAR Adaptive architecture organizes the software of the AUTOSAR Adaptive foundation as functional clusters. These clusters offer common functionality as services to the applications. The Security Management (SEC) for AUTOSAR Adaptive is such a functional cluster and is part of "AUTOSAR Runtime for Adaptive Applications" - ARA. The functional cluster consists of multiple modules. The Crypto Stack is a module of this functional cluster that offers interfaces to Adaptive applications. It is

The Crypto Stack provides the infrastructure to access multiple implementations of

This specification includes the syntax of the API, the relationship of the API to the model and describes semantics. The specification does not pose constraints on the

The Crypto Stack of AUTOSAR Adaptive can be logically divided into the following

There are several types of interfaces available in the context of the Crypto Stack:

sub-domain APIs (common, crypto, keys, x509).

The AUTOSAR Adaptive Crypto Stack supports two different API:

• **Direct API** is a flexible API, available directly via linked library.

Part of the AUTOSAR Adaptive API and specified in this document. This is the standardized API presented in the name space ara::crypto. It includes a few

Used for interaction between functional clusters. This may be a custom API, but

Used for interaction within the module. These interfaces are not described in the

• **Modeled API** is a simplified API, available via [ClientServerInterface](#page-406-1)s ac-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

responsible for the construction and supervision of cryptographic primitives.

cryptographic algorithms through a standardized interface.

internal architecture and implementation of the Crypto Stack.

AUTOSAR AP Release 18-03

For the design of the both ARA Crypto APIs the following constraints were applied:

• Offer a "comfort layer" to enable the use of C++11/14 features.

Therefore the API of the Crypto Stack follows a specific set of design decisions:

• Support the integration into safety relevant systems.

• The memory management controllable by the caller.

supported which could also be layered on top of the API.

<span id="page-50-0"></span>**7.2 Integration of Adaptive Application and Crypto Stack**

platform implementation.

could also be layered on top of the API.

• Its API has zero-copy capabilities.

mented yet).

form suppliers.

nisms are envisioned:

1. Process isolation

2. Hardware isolation

<span id="page-50-1"></span>**7.2.1 Process isolation**

51 of 412

The two mechanisms will be outlined briefly below.

Differences of the APIs designs:

• Support the independence of application software components from a specific

• Make the API as lean as possible, no specific use cases are supported which

• It uses a pure virtual API to access different algorithms through a unified interface.

• A "comfort layer" provides functionality like asynchronous operation (not imple-

• **Modeled API** makes the API as lean as possible, no specific use cases are

• **Direct API** provides maximal flexibility to enable efficient usage of the cryptography by Adaptive Applications and their portability between different plat-

The Adaptive Application should not have direct access to keys within its own process. Therefore the Crypto Stack has to support features for isolating Adaptive Applications from the Crypto Stack implementation. The following separation mecha-

The implementer/integrator of this specification may choose to isolate the cryptographic algorithm implementation from the Adaptive Applications by means of separating them into two different processes. Generally it is strongly recommended to sepa-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

rate the Crypto Stack on two domains: "front-end" and isolated "back-end". At least the Crypto Stack back-end shall include all functionality that is subject of access control and implementations of cryptographic transformations that handle secret/private key

• **Modeled API.** The Crypto Stack implementation shall provide [ClientServer-](#page-406-1)[Interface](#page-406-1)s according to the modeled [CryptoJob](#page-406-2)s. The connection between the two pieces of software is implicitly made by the mapping of [CryptoNeed](#page-407-0) onto [CryptoJob](#page-406-2). The communication interface is described by the [ClientServer-](#page-406-1)[Interface](#page-406-1). The interface visible to the Adaptive Application developer is specified in section [8.1.2.1.](#page-57-1) The actual IPC protocol is specific per platform

• **Direct API.** The Crypto Stack back-end can be implemented in form of privileged independent process (e.g. driver or daemon). But independently from details of the Crypto Stack back-end implementation, its front-end should be presented to Adaptive Application's developers in form of a library, which hides all implementation and communication details. The front-end library can directly implement key-less transformations (like hashing) and public key transformations (like signature verification). The interface visible to the Adaptive Applications'

The implementer/integrator of this specification may choose to isolate the cryptographic algorithm implementation from the Adaptive Applications by means of separating them using a hardware mechanism (e.g. HSM, TPM). It should be done in following

• **Modeled API.** The Crypto Stack implementation shall provide [CryptoJob](#page-406-2)s that are implemented in the selected hardware. The connection between the software and hardware is made by the mapping of [CryptoNeed](#page-407-0) onto [CryptoJob](#page-406-2)s that can be identifier in the hardware or its driver. The interface visible to the Adaptive Application developer is specified in section [8.1.2.1.](#page-57-1) The actual

• **Direct API.** All communications with hardware should be implemented in the Crypto Stack "back-end" (in form of a driver), all other aspects are similar to the section [7.2.1.](#page-50-1) Switching between a hardware and a software based implementations is fully transparent for Adaptive Application developers, in both cases

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

implementation of the driver is specific per platform implementation.

material. It should be done in following ways:

developers is specified in section [9.](#page-82-0)

they use the API specified in section [9.](#page-82-0)

implementation.

<span id="page-51-0"></span>**7.2.2 Hardware isolation**

ways:

52 of 412

AUTOSAR AP Release 18-03

At least the following cryptographic algorithms or primitives should be supported by the

\* Modes: ECB, OFB, CFB, CBC, CTR, GCM, CCM, Poly1305

\* Modes: ECB, OFB, CFB, CBC, CTR, GCM, CCM

• Asymmetric Encryption/Decryption and Signature Handling

\* Key Length: 2048, 3072 and 4096 bits

**–** NIST curves P256, P384 and P521 / ECDSA

Length: 256, 384 and 512 bits

Length: 256, 384 and 512 bits

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• Message Authentication Code (MAC)

\* Padding: PKCS#1 v2.2

**–** Curve25519/Ed25519

**–** Deterministic Random Number Generator (DRNG)

**–** True Random Number Generator (TRNG)

\* Key Length: 128, 192 and 256 bits

\* Key Length: 128, 192 and 256 bits

<span id="page-52-0"></span>**7.3 Supported algorithms**

• Random Number Generation

• Symmetric Ciphers

**–** Camellia

**–** ChaCha20

**–** RSA

**–** SHA-1

**–** SHA-2

\*

**–** SHA-3

\*

**–** CBC-MAC

**–** CMAC

**–** GMAC

53 of 412

• Hash

**–** AES

Crypto Stack:

AUTOSAR AP Release 18-03

**–** HMAC

• Key Agreement

**–** HKDF

**–** PBKDF1

**–** PBKDF2

**–** RSA-KEM

**–** ECIES-KEM

**–** PSEC-KEM

**–** ACE-KEM

• Certificate Management

**–** Creation of CSRs

54 of 412

**–** Handling of X.509 Certificates

**–** Im/Export in DER format

**–** Diffie-Hellman (DH)

• Key Encapsulation Mechanism

The Crypto Stack should support handling the following cryptographic objects:

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• Key Derivation Function

**–** Elliptic Curve DH (ECDH)

AUTOSAR AP Release 18-03

<span id="page-54-0"></span>**8 Modeled API specification**

<span id="page-54-1"></span>**8.1 Modeled API C++ language binding**

as defined in the AUTOSAR Manifest Specification [\[3\]](#page-29-6).

<span id="page-54-3"></span>The following requirements are applicable for all header files.

therefore provide the following methods:

• Start

• Update

• Finish

• Process

final transformation.

<span id="page-54-2"></span>**8.1.1 API Header files**

shall be located within the folder:

platform vendor. c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

<folder>/

where:

55 of 412

Finish.

The API supports a streaming interface and a single call interface. Selected interfaces

The Start method resets the internal states of the algorithm to begin processing chunks of data. The Update method updates the internal state of the algorithm by processing the given chunk of data and, if feasible, returning a transformed data chunk. The Finish method concludes the operation cycle of the algorithm by returning the

The Process method can be used if all data is available at once and shall be processed in a single call. The Process method may internally call Start, Update and

This chapter describes the header files of the ara::crypto API. The input for the header files are AUTOSAR Adaptive meta model classes within the [CryptoNeed](#page-407-0) description,

**[SWS\_CRYPTO\_00001] No memory allocation in header files** d The header files

<span id="page-54-4"></span>**[SWS\_CRYPTO\_00002] Folder structure** d The *CryptoNeed header files* defined by [\[SWS\\_CRYPTO\\_01001\]](#page-55-4) and the *Common header file* defined by [\[SWS\\_CRYPTO\\_01101\]](#page-55-5), [\[SWS\\_CRYPTO\\_01103\]](#page-55-2), [\[SWS\\_CRYPTO\\_01104\]](#page-55-3), [\[SWS\\_CRYPTO\\_01105\]](#page-56-3), [\[SWS\\_CRYPTO\\_01106\]](#page-56-4), [\[SWS\\_CRYPTO\\_01107\]](#page-56-5), [\[SWS\\_CRYPTO\\_01108\]](#page-56-6), [\[SWS\\_CRYPTO\\_01109\]](#page-56-0), [\[SWS\\_CRYPTO\\_01110\]](#page-56-1), [\[SWS\\_CRYPTO\\_01111\]](#page-56-2), [\[SWS\\_CRYPTO\\_01112\]](#page-56-7) and [\[SWS\\_CRYPTO\\_01113\]](#page-57-6)

<folder> is the start folder for the ara::crypto header files specific for a project or

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

shall not contain code that creates objects on the heap. c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

AUTOSAR AP Release 18-03

The *CryptoNeed header files* are the central definitions of the ara::crypto API that are

**[SWS\_CRYPTO\_01001] CryptoNeed header files existence** d The Crypto Stack shall provide one *CryptoNeed header file* for each [CryptoNeed](#page-407-0) defined in the modeling and mapped onto the Adaptive Application's [PortPrototype](#page-407-1)'s. The file name for the *CryptoNeed header file* shall be <name>\_cryptoneed.h, where <name> is the [CryptoNeed](#page-407-0).[shortName](#page-408-1) converted to lower-case letters. c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

The *Common header files* are central definitions of the ara::crypto API that are required

<span id="page-55-5"></span>**[SWS\_CRYPTO\_01101] Existence of Span header file** d The Crypto Stack shall provide the *Common header file* span.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c

The Span defines a container class that has non-owning properties while still offering the benefits of iterators and size information. The API is shown in the appendix' section

**[SWS\_CRYPTO\_01102] An ara::crypto::Span header file shall be provided by the implementation** d The Crypto Stack shall provide a ara::crypto::Span implementation in the *Common header file* defined in [\[SWS\\_CRYPTO\\_01101\]](#page-55-5). The implemen-

The Crypto Stack supports standardized access to selected primitives. The standardized access is ensured by the definition of pure virtual C++ interfaces as part of the

**[SWS\_CRYPTO\_01103] A cipher interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* cipher.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0) [RS\\_CRYPTO\\_02201,](#page-36-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-55-2"></span>*Common header files*. The API for these interfaces is shown in section [8.1.2.](#page-57-0)

<span id="page-55-0"></span>**8.1.1.1 CryptoNeed header files**

<span id="page-55-1"></span>**8.1.1.2 Common header files**

tation shall be aliased as follows:

<span id="page-55-3"></span>*[RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02207\)](#page-38-0)*

<sup>1</sup> namespace ara { <sup>2</sup> namespace crypto {

c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

<sup>4</sup> using Span = span;

*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

<span id="page-55-6"></span>[B.](#page-408-0)

3

5 <sup>6</sup> } <sup>7</sup> }

56 of 412

to describe the API of the Crypto Stack.

<span id="page-55-4"></span>required to perform cryptographic operations.

AUTOSAR AP Release 18-03

**[SWS\_CRYPTO\_01104] A cipher parameters interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* cipher\_parameters.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0) [RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202,](#page-37-0)*

**[SWS\_CRYPTO\_01105] A signer interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* signer.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0) [RS\\_CRYPTO\\_02203,](#page-37-1)*

**[SWS\_CRYPTO\_01106] A verifier interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* verifier.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0) [RS\\_CRYPTO\\_02203,](#page-37-1)*

**[SWS\_CRYPTO\_01107] A hash interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* hash.h. The file shall be located in the start folder for the ara::crypto header files specific for a

**[SWS\_CRYPTO\_01108] A random number generation interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* random.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0)*

**[SWS\_CRYPTO\_01109] A key management interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key\_management.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0)*

**[SWS\_CRYPTO\_01110] A key derivation interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key\_derivation.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0)*

**[SWS\_CRYPTO\_01111] A key exchange interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key\_exchange.h. The file shall be located in the start folder for the ara::crypto header files specific for a project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0)*

**[SWS\_CRYPTO\_01112] A key interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* key.h. The file

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-56-6"></span>project or platform vendor. c*[\(RS\\_CRYPTO\\_02301,](#page-39-0) [RS\\_CRYPTO\\_02205\)](#page-38-2)*

<span id="page-56-3"></span>*[RS\\_CRYPTO\\_02207,](#page-38-0) [RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

<span id="page-56-4"></span>*[RS\\_CRYPTO\\_02204\)](#page-38-1)*

<span id="page-56-5"></span>*[RS\\_CRYPTO\\_02204\)](#page-38-1)*

<span id="page-56-0"></span>*[RS\\_CRYPTO\\_02206\)](#page-38-3)*

<span id="page-56-2"></span>*[RS\\_CRYPTO\\_02103\)](#page-34-1)*

<span id="page-56-7"></span>*[RS\\_CRYPTO\\_02104\)](#page-34-2)*

57 of 412

<span id="page-56-1"></span>*[RS\\_CRYPTO\\_02105,](#page-34-0) [RS\\_CRYPTO\\_02101\)](#page-33-0)*

AUTOSAR AP Release 18-03

shall be located in the start folder for the ara::crypto header files specific for a project

**[SWS\_CRYPTO\_01113] A keyed primitive interface header file shall be provided by the implementation** d The Crypto Stack shall provide the *Common header file* keyed\_primitive.h. The file shall be located in the start folder for the ara::crypto

<span id="page-57-3"></span>**[SWS\_CRYPTO\_01114] Every header file shall include the ara::crypto::Span header file** d The *Common header files* shall include the *Common header file* defined

The *Common header files* have a static interface that is described in the *Common API*.

<span id="page-57-4"></span>**[SWS\_CRYPTO\_01201] Keyed primitive interface** d The Crypto Stack shall provide a pure virtual interface for KeyedPrimitive located in the header file defined in

<span id="page-57-5"></span>**[SWS\_CRYPTO\_01202] GetKey method** d The Crypto Stack shall provide a method to retrieve a representation of a key associated with a primitive for the KeyedPrimi-

The returned Key should not contain raw key data but should be a proxy to query

<span id="page-57-2"></span>**[SWS\_CRYPTO\_01203] Cipher interface** d The Crypto Stack shall provide an interface for Cipher derived from KeyedPrimitive located in the header file defined in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-57-6"></span>or platform vendor. c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

<sup>1</sup> **#include** "ara/crypto/span.h"

**8.1.2.1.1 KeyedPrimitive interface**

<sup>1</sup> class KeyedPrimitive

c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

**8.1.2.1.2 Cipher interface**

tive interface.

58 of 412

[\[SWS\\_CRYPTO\\_01113\]](#page-57-6) in the namespace ara::crypto.

<sup>1</sup> virtual Key **const**& GetKey() **const** = 0;

information about the key or to use it in another primitive.

[\[SWS\\_CRYPTO\\_01103\]](#page-55-2) in the namespace ara::crypto.

in [\[SWS\\_CRYPTO\\_01101\]](#page-55-5):

c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

<span id="page-57-0"></span>**8.1.2 API Reference**

<span id="page-57-1"></span>**8.1.2.1 Common API**

header files specific for a project or platform vendor. c*()*

AUTOSAR AP Release 18-03

<sup>1</sup> class Cipher : public KeyedPrimitive

<span id="page-58-0"></span>the Start, Update and Finish methods.

<span id="page-58-1"></span>::Span<uint8\_t> output) = 0;

<span id="page-58-2"></span>*[RS\\_CRYPTO\\_02302\)](#page-39-1)*

<span id="page-58-3"></span>*[RS\\_CRYPTO\\_02302\)](#page-39-1)*

59 of 412

**8.1.2.1.3 CipherParameters interface**

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02207\)](#page-38-0)*

of the type CipherParameters to initialize the cipher if required. <sup>1</sup> virtual **void** Start(CipherParameters\* parameters) = 0;

The Cipher interface is employed for encrypting and decrypting data. The transformation may be done by a symmetric or asymmetric algorithm. The Cipher interface supports a single call interface via the Process method or a streaming interface via

**[SWS\_CRYPTO\_01204] Start method** d The Crypto Stack shall provide a method to start an operation cycle of the cipher. The start methods accepts an optional argument

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02207,](#page-38-0) [RS\\_CRYPTO\\_02302\)](#page-39-1)* **[SWS\_CRYPTO\_01205] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the cipher. The method allows transforming an arbitrary chunk of data by supplying the untransformed data in the input variable and the transformed data will be supplied in the output variable.

<sup>1</sup> virtual **void** Update(ara::crypto::Span<**const** uint8\_t> input, ara::crypto

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02207,](#page-38-0)*

**[SWS\_CRYPTO\_01206] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the cipher. The method closes the operation of the cipher

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02207,](#page-38-0)*

**[SWS\_CRYPTO\_01207] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the cipher in a single call. The Process method uses the same parameters with identical semantics as described for the streaming interface in [\[SWS\\_CRYPTO\\_01204\]](#page-58-0), [\[SWS\\_CRYPTO\\_01205\]](#page-58-1) and [\[SWS\\_CRYPTO\\_01206\]](#page-58-2).

<sup>1</sup> virtual **void** Process(CipherParameters\* parameters, ara::crypto::Span< **const** uint8\_t> input, ara::crypto::Span<uint8\_t> output) = 0;

<span id="page-58-4"></span>**[SWS\_CRYPTO\_01208] CipherParameters interface** d The Crypto Stack shall provide an interface for CipherParameters located in the header file defined in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02207\)](#page-38-0)*

[\[SWS\\_CRYPTO\\_01104\]](#page-55-3) in the namespace ara::crypto.

and may return final bytes from the cipher operation in the variable output. <sup>1</sup> virtual **void** Finish(ara::crypto::Span<uint8\_t> output) = 0;

AUTOSAR AP Release 18-03

<span id="page-59-2"></span>**[SWS\_CRYPTO\_01209] GetFlags method** d The Crypto Stack shall provide a method to query the flags for optimizing the algorithms operation. The returned value may be

<span id="page-59-3"></span>**[SWS\_CRYPTO\_01210] GetNonceIV method** d The Crypto Stack shall provide a

<span id="page-59-4"></span>**[SWS\_CRYPTO\_01232] AlgorithmFlags enumeration** d The Crypto Stack shall pro-

The AlgorithmFlags values' semantics are described in table [8.1.](#page-59-5) c

**Table 8.1: AlgorithmFlags**

<span id="page-59-0"></span>**[SWS\_CRYPTO\_01211] Hash interface** d The Crypto Stack shall provide an interface for Hash located in the header file defined in [\[SWS\\_CRYPTO\\_01107\]](#page-56-5) in the name-

<span id="page-59-1"></span>**[SWS\_CRYPTO\_01212] GetDigestSize method** d The Crypto Stack shall provide a method to query the size of the produced digest. The size shall be returned in bytes.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Background Optimize for processing in the background.

<sup>1</sup> virtual ara::crypto::Span<uint8\_t> **const** GetNonceIV() **const** = 0;

vide an enumeration of algorithm flags. The following flags shall be supported:

method to retrieve a nonce or initialization vector for an algorithm to use.

used by the implementation to select implementation strategies.

<sup>1</sup> virtual AlgorithmFlags GetFlags() **const** = 0;

**AlgorithmFlag Explanation**

None No optimization preferences.

Latency Optimize for latency.

<sup>1</sup> virtual AlgorithmFlags GetFlags() **const** = 0;

<sup>1</sup> class CipherParameters

c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

<sup>2</sup> {

<sup>6</sup> };

<sup>3</sup> None, <sup>4</sup> Latency, <sup>5</sup> Background

<span id="page-59-5"></span>*[\(RS\\_CRYPTO\\_02402\)](#page-45-0)*

**8.1.2.1.4 Hash interface**

space ara::crypto. <sup>1</sup> class Hash

c*[\(RS\\_CRYPTO\\_02205\)](#page-38-2)*

60 of 412

<sup>1</sup> **enum** class AlgorithmFlags

AUTOSAR AP Release 18-03

<span id="page-60-2"></span>**[SWS\_CRYPTO\_01213] Start method** d The Crypto Stack shall provide a method to

<span id="page-60-3"></span>**[SWS\_CRYPTO\_01214] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the hash. The method allows transforming an arbitrary

<span id="page-60-4"></span>**[SWS\_CRYPTO\_01215] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the hash. The method closes the operation of the hash and

**[SWS\_CRYPTO\_01216] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the hash in a single call. The Process method uses the same parameters with identical semantics as described for the streaming interface

<sup>1</sup> virtual **void** Process(ara::crypto::Span<**const** uint8\_t> input, ara::

<span id="page-60-0"></span>**[SWS\_CRYPTO\_01217] Signer interface** d The Crypto Stack shall provide an interface for Signer derived from KeyedPrimitive located in the header file defined in

The Signer interface is employed for signing data. The signature may be created using symmetric or asymmetric algorithms. The Signer interface supports a single call interface via the Process method or a streaming interface via the Start, Update

**[SWS\_CRYPTO\_01222] GetTagSize method** d The Crypto Stack shall provide a method to query the size of the produced signature. The size shall be reported in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

chunk of data by supplying the untransformed data in the input variable.

<sup>1</sup> virtual **void** Finish(ara::crypto::Span<uint8\_t> digest) = 0;

<sup>1</sup> virtual **void** Update(ara::crypto::Span<**const** uint8\_t> input) = 0;

c*[\(RS\\_CRYPTO\\_02205\)](#page-38-2)*

start an operation cycle of the hash. <sup>1</sup> virtual **void** Start() = 0;

c*[\(RS\\_CRYPTO\\_02205,](#page-38-2) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

c*[\(RS\\_CRYPTO\\_02205,](#page-38-2) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

<span id="page-60-5"></span>c*[\(RS\\_CRYPTO\\_02205,](#page-38-2) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

in [\[SWS\\_CRYPTO\\_01214\]](#page-60-3) and [\[SWS\\_CRYPTO\\_01215\]](#page-60-4).

crypto::Span<uint8\_t> digest) = 0;

[\[SWS\\_CRYPTO\\_01105\]](#page-56-3) in the namespace ara::crypto.

<sup>1</sup> class Signer : public KeyedPrimitive

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

return the digest in the variable digest.

c*[\(RS\\_CRYPTO\\_02205\)](#page-38-2)*

<span id="page-60-1"></span>and Finish methods.

bytes.

61 of 412

**8.1.2.1.5 Signer interface**

AUTOSAR AP Release 18-03

<sup>1</sup> virtual std::size\_t GetTagSize() **const** = 0;

of the type CipherParameters to initialize the signer if required. <sup>1</sup> virtual **void** Start(CipherParameters\* parameters) = 0;

<span id="page-61-2"></span>c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

<sup>1</sup> virtual **void** Finish(ara::crypto::Span<uint8\_t> output) = 0;

and returns the signature bytes in the variable output.

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

in [\[SWS\\_CRYPTO\\_01106\]](#page-56-4) in the namespace ara::crypto.

<sup>1</sup> class Verifier : public KeyedPrimitive

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

<span id="page-61-5"></span>the Start, Update and Finish methods.

**8.1.2.1.6 Verifier interface**

62 of 412

<span id="page-61-0"></span>**[SWS\_CRYPTO\_01218] Start method** d The Crypto Stack shall provide a method to start an operation cycle of the signer. The start methods accepts an optional argument

<span id="page-61-1"></span>c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02302\)](#page-39-1)* **[SWS\_CRYPTO\_01219] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the signer. The method allows transforming an arbitrary chunk of data by supplying the untransformed data in the input variable. <sup>1</sup> virtual **void** Update(ara::crypto::Span<**const** uint8\_t> input) = 0;

**[SWS\_CRYPTO\_01220] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the signer. The method closes the operation of the signer

<span id="page-61-3"></span>**[SWS\_CRYPTO\_01221] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the cipher in a single call. The Process method uses the same parameters with identical semantics as described for the streaming interface in [\[SWS\\_CRYPTO\\_01218\]](#page-61-0), [\[SWS\\_CRYPTO\\_01219\]](#page-61-1) and [\[SWS\\_CRYPTO\\_01220\]](#page-61-2).

<sup>1</sup> virtual **void** Process(CipherParameters\* parameters, ara::crypto::Span< **const** uint8\_t> input, ara::crypto::Span<uint8\_t> output) = 0;

<span id="page-61-4"></span>**[SWS\_CRYPTO\_01223] Verifier interface** d The Crypto Stack shall provide an interface for Verifier derived from KeyedPrimitive located in the header file defined

The Verifier interface is employed for verifying the authenticity data. The signature may be created using symmetric or asymmetric algorithms. The Verifier interface supports a single call interface via the Process method or a streaming interface via

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

AUTOSAR AP Release 18-03

**[SWS\_CRYPTO\_01225] Start method** d The Crypto Stack shall provide a method to start an operation cycle of the verifier. The start methods accepts an optional argument

<span id="page-62-0"></span>c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02302\)](#page-39-1)* **[SWS\_CRYPTO\_01226] Update method** d The Crypto Stack shall provide a method to update an operation cycle of the verifier. The method allows transforming an arbitrary chunk of data by supplying the untransformed data in the input variable.

<span id="page-62-1"></span>**[SWS\_CRYPTO\_01227] Finish method** d The Crypto Stack shall provide a method to finish an operation cycle of the verifier. The method closes the operation of the verifier and performs the verification. The original authenticator is given in the variable authenticator and will be compared against the computed one. The optional argument length describes the amount of leftmost bits that shall be considered in the comparison, it is therefore given in bits. If its not present the entire authenticator is

If the relevant bits of the given authenticator match the computed authenticator

<span id="page-62-2"></span>**[SWS\_CRYPTO\_01228] Process method** d The Crypto Stack shall provide a method to perform an operation cycle of the cipher in a single call. The Process method uses the same parameters with identical semantics and the same return values semantics as described for the streaming interface in [\[SWS\\_CRYPTO\\_01225\]](#page-61-5),

<sup>1</sup> virtual bool Process(CipherParameters\* parameters, ara::crypto::Span<

<span id="page-62-3"></span>**[SWS\_CRYPTO\_01229] Random interface** d The Crypto Stack shall provide an interface for Random located in the header file defined in [\[SWS\\_CRYPTO\\_01108\]](#page-56-6) in the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**const** uint8\_t> input, ara::crypto::Span<**const** uint8\_t>

<sup>1</sup> virtual bool Finish(ara::crypto::Span<**const** uint8\_t> authenticator, std

<sup>1</sup> virtual **void** Update(ara::crypto::Span<**const** uint8\_t> input) = 0;

of the type CipherParameters to initialize the verifier if required. <sup>1</sup> virtual **void** Start(CipherParameters\* parameters) = 0;

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02302\)](#page-39-1)*

authenticator, std::size\_t length = 0) = 0;

relevant.

true is returned, false otherwise.

::size\_t length = 0) = 0;

[\[SWS\\_CRYPTO\\_01226\]](#page-62-0) and [\[SWS\\_CRYPTO\\_01227\]](#page-62-1).

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

namespace ara::crypto.

<sup>1</sup> class Random

<span id="page-62-4"></span>c*[\(RS\\_CRYPTO\\_02206\)](#page-38-3)*

63 of 412

**8.1.2.1.7 Random number generation interface**

AUTOSAR AP Release 18-03

**[SWS\_CRYPTO\_01230] Seed method** d The Crypto Stack shall provide a method to add additional random data to increase entropy of the random number generator. The

**[SWS\_CRYPTO\_01231] Generate method** d The Crypto Stack shall provide a method

<span id="page-63-0"></span>**[SWS\_CRYPTO\_01233] Key interface** d The Crypto Stack shall provide an interface for Key located in the header file defined in [\[SWS\\_CRYPTO\\_01112\]](#page-56-7) in the namespace

**[SWS\_CRYPTO\_01234] GetId method** d The Crypto Stack shall provide a method to

<span id="page-63-2"></span>**[SWS\_CRYPTO\_01235] GetUsage method** d The Crypto Stack shall provide a

<span id="page-63-3"></span>**[SWS\_CRYPTO\_01236] GetProtection method** d The Crypto Stack shall provide a

<span id="page-63-4"></span>**[SWS\_CRYPTO\_01237] GetSize method** d The Crypto Stack shall provide a method

<span id="page-63-5"></span>**[SWS\_CRYPTO\_01238] GetType method** d The Crypto Stack shall provide a method

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

method to query the allowed usages of the key. See table [8.2](#page-64-2) for more details.

method to query the protection flags of the key. See table [8.3](#page-65-2) for more details.

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02102\)](#page-33-1)*

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

<sup>1</sup> virtual KeyProtection GetProtection() **const** = 0;

to query the size of the key. The size shall be returned in bits.

to query the type of the key. See table [8.4](#page-65-3) for more details.

<sup>1</sup> virtual std::size\_t GetSize() **const** = 0;

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002\)](#page-32-2)*

to generate random data. The random data will be place in the variable output. <sup>1</sup> virtual **void** Generate(ara::crypto::Span<uint8\_t> output) = 0;

additional entropy can be provided in the variable input.

<span id="page-63-6"></span>c*[\(RS\\_CRYPTO\\_02206\)](#page-38-3)*

c*[\(RS\\_CRYPTO\\_02206\)](#page-38-3)*

**8.1.2.1.8 Key interface**

<span id="page-63-1"></span>c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002\)](#page-32-2)*

<sup>1</sup> virtual uint32\_t GetId() **const** = 0;

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002\)](#page-32-2)*

<sup>1</sup> virtual KeyUsage GetUsage() **const** = 0;

query the unique identification of the key.

ara::crypto. <sup>1</sup> class Key

64 of 412

<sup>1</sup> virtual **void** Seed(ara::crypto::Span **const** input);

AUTOSAR AP Release 18-03

<sup>1</sup> virtual KeyType GetType() **const** = 0;

<sup>1</sup> **#define** CKI\_BIT(n) (1 << (n))

<sup>3</sup> **enum** class KeyUsage : uint32\_t

<span id="page-64-2"></span>*[RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02102\)](#page-33-1)*

<sup>1</sup> **#define** CKI\_BIT(n) (1 << (n))

 External = CKI\_BIT(1), Exportable = CKI\_BIT(2), Importable = CKI\_BIT(3), Unprotected = CKI\_BIT(4)

<sup>3</sup> **enum** class KeyProtection : uint8\_t

**KeyUsage Explanation**

 Encrypt = CKI\_BIT(1), Decrypt = CKI\_BIT(2), Sign = CKI\_BIT(3), Verify = CKI\_BIT(4), Exchange = CKI\_BIT(5), Derive = CKI\_BIT(6), Provision = CKI\_BIT(7), Migration = CKI\_BIT(8)

2

<sup>4</sup> {

<sup>13</sup> };

2

<sup>4</sup> {

<sup>9</sup> };

65 of 412

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02102\)](#page-33-1)*

enumeration of key usage flags. The following flags shall be supported:

<span id="page-64-0"></span>**[SWS\_CRYPTO\_01239] KeyUsage enumeration** d The Crypto Stack shall provide an

The KeyUsage values' semantics are described in table [8.2.](#page-64-2) c*[\(RS\\_CRYPTO\\_02001,](#page-32-1)*

Derive The key may be used as a base key for deriving

Provision The key may be used for unwrapping keys during

Migration The key may be used for exporting keys for migra-

**Table 8.2: AlgorithmFlags**

<span id="page-64-1"></span>**[SWS\_CRYPTO\_01240] KeyProtection enumeration** d The Crypto Stack shall provide an enumeration of key protection flags. The following flags shall be supported:

The KeyProtection values' semantics are described in table [8.3.](#page-65-2) c

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Encrypt The key may be used for encryption. Decrypt The key may be used for decryption. Sign The key may be used for signing. Verify The key may be used for verification. Exchange The key may be used for key exchange.

other keys.

tion.

*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

key provisioning.

AUTOSAR AP Release 18-03

<span id="page-65-2"></span>**KeyProtection Explanation**

<sup>1</sup> **enum** class KeyType : uint8\_t

<span id="page-65-3"></span>*[RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02102\)](#page-33-1)*

**8.1.2.1.9 KeyManagement interface**

<sup>1</sup> class KeyManagement

66 of 412

[\[SWS\\_CRYPTO\\_01109\]](#page-56-0) in the namespace ara::crypto.

**KeyType Explanation**

<sup>2</sup> {

<sup>13</sup> };

<sup>4</sup> RSA, <sup>5</sup> DH,

<sup>3</sup> Symmetric,

 Ecc\_NISTp256, Ecc\_NISTp384, Ecc\_NISTp521, Ecc\_Ed25519, Ecc\_X25519, Ecc\_Ed448, <sup>12</sup> Ecc\_X448

External The key may be stored externally (e.g. outside of

Unprotected The key may be handled without protection (i.e.

**Table 8.3: KeyProtection**

<span id="page-65-0"></span>**[SWS\_CRYPTO\_01241] KeyType enumeration** d The Crypto Stack shall provide an

The KeyType values' semantics are described in table [8.4.](#page-65-3) c*[\(RS\\_CRYPTO\\_02001,](#page-32-1)*

Symmetric The key is usable for symmetric algorithms. RSA The key is usable for RSA operations. DH The key is usable for key exchange.

Ecc\_NISTp256 The key is usable for elliptic curve cryptography. Ecc\_NISTp384 The key is usable for elliptic curve cryptography. Ecc\_NISTp521 The key is usable for elliptic curve cryptography. Ecc\_Ed25519 The key is usable for elliptic curve cryptography. Ecc\_X25519 The key is usable for elliptic curve cryptography. Ecc\_Ed448 The key is usable for elliptic curve cryptography. Ecc\_X448 The key is usable for elliptic curve cryptography.

**Table 8.4: KeyType**

<span id="page-65-1"></span>**[SWS\_CRYPTO\_01242] KeyManagement interface** d The Crypto Stack shall provide an interface for KeyManagement located in the header file defined in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

the HSM).

plaintext).

enumeration of key type flags. The following flags shall be supported:

Exportable The key may be exported. Importable The key may be imported. AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02101,](#page-33-0)*

**[SWS\_CRYPTO\_01243] GetKey method** d The Crypto Stack shall provide a method

**[SWS\_CRYPTO\_01244] Generate method** d The Crypto Stack shall provide a method to generate data into a key. The key to generate data into is identified by the parameter targetKey. Optionally a random number generator to be used can be specified in the

<sup>1</sup> virtual **void** Generate(Key **const**& targetKey, Random\* random = nullptr) =

**[SWS\_CRYPTO\_01245] Verify method** d The Crypto Stack shall provide a method to verify the validity of raw key data for a specific key. The key to verify the data for is identified by the parameter key. The data to be used for verification is supplied in the

<sup>1</sup> virtual bool Verify(Key **const**& key, ara::crypto::Span **const** data) **const**

**[SWS\_CRYPTO\_01246] Import method** d The Crypto Stack shall provide a method to import a key. The key to import the data for is identified by the parameter targetKey. The key to use for decrypting the protected key data is identified by the parameter

<sup>1</sup> virtual **void** Import(Key **const**& targetKey, Key **const**& provisioningKey,

<span id="page-66-4"></span>**[SWS\_CRYPTO\_01247] Export method** d The Crypto Stack shall provide a method to export a key. The key to export the data from is identified by the parameter sourceKey. The key to use for ecnrypting the protected key data is identified by the parameter

<sup>1</sup> virtual **void** Export(Key **const**& sourceKey, Key **const**& migrationKey, ara

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

migrationKey. The protected data is supplied in the output parameter data.

provisioningKey. The protected data is supplied in the parameter data.

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02404,](#page-45-1) [RS\\_CRYPTO\\_02105\)](#page-34-0)*

<span id="page-66-0"></span>*[RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02105\)](#page-34-0)*

<sup>1</sup> virtual Key **const**& GetKey(uint32\_t id) = 0;

<span id="page-66-1"></span>c*[\(RS\\_CRYPTO\\_02403,](#page-45-2) [RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002\)](#page-32-2)*

to query a Key interface by its identifier.

parameter random.

0;

<span id="page-66-2"></span>c*[\(RS\\_CRYPTO\\_02101\)](#page-33-0)*

= 0;

<span id="page-66-3"></span>c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

ara::crypto::Span **const** data);

::crypto::Span data);

c*[\(RS\\_CRYPTO\\_02105\)](#page-34-0)*

67 of 412

parameter data.

AUTOSAR AP Release 18-03

<span id="page-67-0"></span>**[SWS\_CRYPTO\_01248] KeyDeriviation interface** d The Crypto Stack shall provide an interface for KeyDeriviation located in the header file defined in [\[](#page-56-1)

**[SWS\_CRYPTO\_01249] Derive method** d The Crypto Stack shall provide a method to derive key material from a base key. The base key is identified by the parameter baseKey. The target key is identified by the parameter targetKey. The label to be used for derivation is supplied in the parameter label. An optional context of arbitrary

<sup>1</sup> virtual **void** Derive(Key **const**& baseKey, Key **const**& targetKey, ara:: crypto::Span label, ara::crypto::Span\* context = nullptr) = 0;

<span id="page-67-2"></span>**[SWS\_CRYPTO\_01250] KeyExchange interface** d The Crypto Stack shall provide an interface for KeyExchange derived from KeyedPrimitive located in the header file

<span id="page-67-3"></span>**[SWS\_CRYPTO\_01251] GetPublicValue method** d The Crypto Stack shall provide a method to get a public value that must be sent to the other party for exchanging keys.

<sup>1</sup> virtual **void** GetPublicValue(ara::crypto::Span<uint8\_t> pubValue) = 0;

**[SWS\_CRYPTO\_01252] Exchange method** d The Crypto Stack shall provide a method to execute the key exchange operation. The public value of the client is provided in the parameter ourPubVal. The public value of the other party is provided in the parameter theirPubVal. The computed shared key data will be supplied in the

<sup>1</sup> virtual **void** Exchange(ara::crypto::Span **const** ourPubVal, ara::crypto::

**[SWS\_CRYPTO\_01312] Primitive Factory** d The Crypto Stack shall provide a factory

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Span **const** theirPubVal, Key **const**& sharedKey) = 0;

class for each primitive class to create the actual crypto primitives.

defined in [\[SWS\\_CRYPTO\\_01111\]](#page-56-2) in the namespace ara::crypto.

**8.1.2.1.10 KeyDeriviation interface**

<sup>1</sup> class KeyDeriviation

<span id="page-67-1"></span>c*[\(RS\\_CRYPTO\\_02103\)](#page-34-1)*

c*[\(RS\\_CRYPTO\\_02103\)](#page-34-1)*

c*[\(RS\\_CRYPTO\\_02104\)](#page-34-2)*

<span id="page-67-4"></span>c*[\(RS\\_CRYPTO\\_02104\)](#page-34-2)*

c*[\(RS\\_CRYPTO\\_02104\)](#page-34-2)*

68 of 412

**8.1.2.1.11 KeyExchange interface**

<sup>1</sup> class KeyExchange : KeyedPrimitive

key identified by the parameter sharedKey.

The public value is provided in the parameter pubValue.

[SWS\\_CRYPTO\\_01110\]](#page-56-1) in the namespace ara::crypto.

data may be supplied in the parameter context.

AUTOSAR AP Release 18-03

<sup>1</sup> class HashFactory {

<span id="page-68-0"></span>**8.1.2.2 CryptoNeed API**

<sup>3</sup> //this could also be defined with vendor specific deleter

The [CryptoNeed](#page-407-0) description is the input for the generation of the *CryptoNeed header files* content. The *CryptoNeed header files* contain classes representing the [Cryp](#page-407-0)[toNeed](#page-407-0) and [ClientServerInterface](#page-406-1) referenced in the role [requiredInter](#page-408-2)[face](#page-408-2). The interface of the class is defined by the [ClientServerInterface](#page-406-1) which

**[SWS\_CRYPTO\_01301] CryptoNeed class** d The Crypto Stack shall provide the definition of a C++ class named <name>CryptoNeed in the *CryptoNeed header file* de-

<span id="page-68-2"></span>**[SWS\_CRYPTO\_01302] CryptoNeed class base type** d The CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01201\]](#page-57-4) shall have different base types with regard to the value

<sup>3</sup> class <CryptoNeed.shortName>CryptoNeed : public <baseType> {

The <baseType>s to be used are listed in Table [8.5.](#page-68-3) c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-68-3"></span>**primitiveFamily value <baseType> value <name> value** ASYMMETRIC\_ENCRYPT Cipher cipher.h ASYMMETRIC\_DECRYPT Cipher cipher.h SYMMETRIC\_ENCRYPT Cipher cipher.h SYMMETRIC\_DECRYPT Cipher cipher.h AEAD\_ENCRYPT Cipher cipher.h AEAD\_DECRYPT Cipher cipher.h SIGNATURE\_GENERATE Signer signer.h SIGNATURE\_VERIFY Verifier verifier.h MAC\_GENERATE Signer signer.h MAC\_VERIFY Verifier verifier.h HASH Hash hash.h

fined by [\[SWS\\_CRYPTO\\_01001\]](#page-55-4), where name is the [CryptoNeed](#page-407-0).[shortName](#page-408-1).

<sup>4</sup> using HashPtr = std::unique\_ptr<Hash>;

<span id="page-68-1"></span>in turn is influenced by the associated [CryptoNeed](#page-407-0).

<sup>1</sup> class <CryptoNeed.shortName>CryptoNeed {

<sup>6</sup> HashPtr CreateHash(**const** std::string& hashId);

<sup>2</sup> public:

5

c*()*

<sup>7</sup> }

<sup>2</sup> ... <sup>3</sup> }

2

69 of 412

<sup>4</sup> ... <sup>5</sup> }

c*[\(RS\\_CRYPTO\\_02301\)](#page-39-0)*

in [CryptoNeed](#page-407-0).[primitiveFamily](#page-407-2).

<sup>1</sup> **#include** "ara/sec/crypto/<name>.h"

AUTOSAR AP Release 18-03

RANDOM Random random.h

<span id="page-69-0"></span>**8.2 Modeled API Client Server Interfaces**

<span id="page-69-1"></span>tographic implementation from an Adaptive Application.

signed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Name* Cipher\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Starts a streaming context of the cipher.

*Variation* -

*Direction* IN

parameters

*Description* Requires operations to encipher or decipher data.

*Variation* Defined by the name of the CryptoNeed and the primitive family.

mechanism (see section [7.2\)](#page-50-0).

*Name* Start

*Name* Update

*Parameter*

70 of 412

KEY\_DERIVE KeyDerivation key\_derivation.h KEY\_EXCHANGE KeyExchange key\_exchange.h KEY\_MANAGEMENT KeyManagement key\_management.h

**Table 8.5: [CryptoNeed](#page-407-0).[primitiveFamily](#page-407-2) supported for interfaces**

The concrete CryptoNeed class may be created by the Adaptive Platform's "ARA::CRYPTO" implementation (e.g. a factory or factory method). This implementation is responsible for creating the correct binding for a software or hardware isolation

This chapter lists the [ClientServerInterface](#page-406-1)s that are used to access the cryp-

**[SWS\_CRYPTO\_01303] Port and ClientServerInterface for CryptoNeeds typed as a Cipher** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type Cipher its [RPortPrototype](#page-408-3) shall reference a [ClientServerInterface](#page-406-1) de-

**Table 8.6: Port - Cipher\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Description* The parameters for initializing the cipher's operation cycle.

**Table 8.7: ClientServerInterface Cipher - Method: Start**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

additional inizialization parameters.

*Description* Updates the streaming context of the cipher and hence transforms a chunk of data.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Kind* RequiredPort *Interface* ClientServerInterface

AUTOSAR AP Release 18-03

input

output

output

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

71 of 412

*Name* Finish

*Name* Process

*Variation* -

*Direction* IN

*Variation* -

*Variation* -

parameters

input

output

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Direction* OUT

*Description* Single call interface to transform (encipher, decipher) data.

*Direction* OUT

*Description* The input data to be transformed by the cipher.

*Description* The data that has been transformed by the cipher.

*Description* The data that has been transformed by the cipher.

*Description* Finishes a streaming context of the cipher and retrieves the remaining data.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.8: ClientServerInterface Cipher - Method: Update**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.9: ClientServerInterface Cipher - Method: Finish**

*Description* The parameters for initializing the cipher's operation cycle.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.10: ClientServerInterface Cipher - Method: Process**

<span id="page-70-0"></span>**[SWS\_CRYPTO\_01304] Port and ClientServerInterface for CryptoNeeds typed as a Signer** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

additional inizialization parameters.

*Description* The input data to be transformed by the cipher.

*Description* The data that has been transformed by the cipher.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

AUTOSAR AP Release 18-03

type Signer its [RPortPrototype](#page-408-3) shall reference a [ClientServerInterface](#page-406-1) de-

**Table 8.11: Port - Signer\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

**Table 8.12: ClientServerInterface Signer - Method: GetTagSize**

*Description* The parameters for initializing the signer's operation cycle.

**Table 8.13: ClientServerInterface Signer - Method: Start**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.14: ClientServerInterface Signer - Method: Update**

*Description* Finishes a streaming context of the signer and retrieves the digital signature/authentication tag.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

additional inizialization parameters.

*Description* Updates the streaming context of the signer and hence transforms a chunk of data.

*Description* The input data to be processed by the signer.

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Kind* RequiredPort *Interface* ClientServerInterface

*Description* The size of the produced tag in bytes.

signed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Description* Gets the size of the tag produced by the signer.

*Type* uint32 *Variation* -

*Direction* OUT

*Description* Starts a streaming context of the signer.

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

parameters

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Name* Signer\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Requires operations to sign data.

tagSize

*Name* GetTagSize

*Name* Start

*Name* Update

*Name* Finish

input

*Parameter*

*Parameter*

*Parameter*

72 of 412

AUTOSAR AP Release 18-03

output

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Name* Process

*Variation* -

*Description* Single call interface to sign data. parameters

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

designed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Name* Verifier\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Starts a streaming context of the verifier.

*Description* Requires operations to verify data.

*Name* Start

73 of 412

input

output

*Direction* OUT

*Description* The digital signature/authentication tag.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.15: ClientServerInterface Signer - Method: Finish**

*Description* The parameters for initializing the signers's operation cycle.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.16: ClientServerInterface Signer - Method: Process**

<span id="page-72-0"></span>**[SWS\_CRYPTO\_01305] Port and ClientServerInterface for CryptoNeeds typed as a Verifier** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type Verifier its [RPortPrototype](#page-408-3) shall reference a [ClientServerInterface](#page-406-1)

**Table 8.17: Port - Verifier\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

additional inizialization parameters.

*Description* The input data to be processed by the signer.

*Description* The digital signature/authentication tag.

*Kind* RequiredPort *Interface* ClientServerInterface

*Type* CipherParameters: Contains information on preferred algorithm strategy and

AUTOSAR AP Release 18-03

parameters

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

74 of 412

*Name* Process

*Name* Update

*Name* Finish

input

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

signature/authentication tag.

authenticator

length

result

*Variation* -

*Direction* IN

*Type* uint32 *Variation* -

*Type* boolean *Variation* -

*Direction* OUT

*Description* Single call interface to verify data.

*Direction* IN

against.

*Description* The result of the comparison.

*Description* The parameters for initializing the verifier's operation cycle.

**Table 8.18: ClientServerInterface Verifier - Method: Start**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.19: ClientServerInterface Verifier - Method: Update**

*Description* The digital signature/authentication tag to verify against. *Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.20: ClientServerInterface Verifier - Method: Finish**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The length in bits of the digital signature/authentication tag to verify the leftmost

additional inizialization parameters.

*Description* Updates the streaming context of the verifier and hence transforms a chunk of data.

*Description* The input data to be processed by the verifier.

*Description* Finishes a streaming context of the verifier and performs the verification of the digital

*Type* CipherParameters: Contains information on preferred algorithm strategy and

AUTOSAR AP Release 18-03

parameters

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Name* Seed

*Name* Generate

*Parameter*

75 of 412

*Description* Provide additional seed. seed

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Type* uint32 *Variation* -

*Type* boolean *Variation* -

*Direction* OUT

signed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* The buffer to hold seed data.

*Name* Random\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Requires operations to generate random data.

*Variation* -

*Direction* IN

*Direction* IN

against.

*Description* The result of the comparison.

authenticator

length

result

*Description* The parameters for initializing the verifier's operation cycle.

additional inizialization parameters.

*Description* The digital signature/authentication tag to verify against. *Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.21: ClientServerInterface Verifier - Method: Process**

<span id="page-74-0"></span>**[SWS\_CRYPTO\_01306] Port and ClientServerInterface for CryptoNeeds typed as a Random** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type Random its [RPortPrototype](#page-408-3) shall reference a [ClientServerInterface](#page-406-1) de-

**Table 8.22: Port - Random\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.23: ClientServerInterface Random - Method: Seed**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Kind* RequiredPort *Interface* ClientServerInterface

*Type* CipherParameters: Contains information on preferred algorithm strategy and

*Description* The length in bits of the digital signature/authentication tag to verify the leftmost

AUTOSAR AP Release 18-03

*Description* Generate random data. output

*Parameter*

*Variation* -

as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Description* Requires operations to generate hashes.

*Description* Starts a streaming context of the hash.

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Description* Finishes a streaming context of the hash and retrieves the digest.

*Description* The digest of the data.

*Name* Start

*Name* Update

*Name* Finish

*Name* Process

*Parameter*

*Parameter*

76 of 412

input

digest

*Name* Hash\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Direction* out

*Description* The generate random data.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.24: ClientServerInterface Random - Method: Generate**

<span id="page-75-0"></span>**[SWS\_CRYPTO\_01307] Port and ClientServerInterface for CryptoNeeds typed as a Hash** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type Hash its [RPortPrototype](#page-408-3) shall reference a [ClientServerInterface](#page-406-1) designed

**Table 8.25: Port - Hash\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

**Table 8.26: ClientServerInterface Hash - Method: Start**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.27: ClientServerInterface Hash - Method: Update**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.28: ClientServerInterface Hash - Method: Finish**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Kind* RequiredPort *Interface* ClientServerInterface

*Description* Updates the streaming context of the hash and hence transforms a chunk of data.

*Description* The input data to be transformed by the hash.

AUTOSAR AP Release 18-03

*Description* Single call operation for hashing.

*Variation* -

*Direction* IN

*Variation* -

*Direction* OUT

*Name* KeyDerivation\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Description* The key to derive from.

*Description* The key to be derived.

*Description* The label to use for the derivation.

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Direction* IN

*Variation* -

*Direction* IN

*Direction* IN

targetKey

label

*Description* Requires operations to derive a key.

*Description* Perform a key derivation. baseKey

*Name* Derive

*Parameter*

*Parameter*

*Parameter*

77 of 412

*Description* The digest of the data.

[Interface](#page-406-1) designed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Kind* RequiredPort *Interface* ClientServerInterface

*Description* The input data to be transformed by the hash.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.29: ClientServerInterface Hash - Method: Process**

<span id="page-76-0"></span>**[SWS\_CRYPTO\_01308] Port and ClientServerInterface for CryptoNeeds typed as a KeyDerivation** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type KeyDerivation its [RPortPrototype](#page-408-3) shall reference a [ClientServer-](#page-406-1)

**Table 8.30: Port - KeyDerivation\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

input

digest

*Parameter*

*Parameter*

AUTOSAR AP Release 18-03

context

*Parameter*

*Variation* -

*Direction* IN

*Description* The context for the derivation.

[terface](#page-406-1) designed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Variation* Defined by the name of the CryptoNeed and the primitive family.

*Kind* RequiredPort *Interface* ClientServerInterface

*Description* Our public value to be sent to the other party.

*Description* Our public value sent to the other party.

*Name* KeyExchange\_{CryptoNeed.name}\_{PrimitiveFamiliy}

*Description* Retrieve a public value to be sent to the other party.

*Description* Requires operations to exchange a shared key.

*Name* GetPublicValue

*Name* Exchange

*Description* Perform a key exchange. ourPubVal

*Parameter*

*Parameter*

*Parameter*

78 of 412

pubValue

*Variation* -

*Variation* -

*Direction* IN

*Variation* -

*Direction* IN

theirPubVal

*Direction* OUT

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.31: ClientServerInterface KeyDerivation - Method: Derive**

<span id="page-77-0"></span>**[SWS\_CRYPTO\_01309] Port and ClientServerInterface for CryptoNeeds typed as a KeyExchange** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type KeyExchange its [RPortPrototype](#page-408-3) shall reference a [ClientServerIn-](#page-406-1)

**Table 8.32: Port - KeyExchange\_{CryptoNeed.name}\_{PrimitiveFamiliy}**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.33: ClientServerInterface KeyExchange - Method: GetPublicValue**

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The public value received from by the other party.

AUTOSAR AP Release 18-03

*Description* The key handle into which to store the computed shared secret key.

**Table 8.34: ClientServerInterface KeyExchange - Method: Exchange**

<span id="page-78-0"></span>**[SWS\_CRYPTO\_01310] Port and ClientServerInterface for CryptoNeeds typed as a KeyManagement** d If the CryptoNeed class defined in [\[SWS\\_CRYPTO\\_01302\]](#page-68-2) has the base type KeyManagement its [RPortPrototype](#page-408-3) shall reference a [ClientServerInterface](#page-406-1) designed as the tables below. c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

**Table 8.35: Port - KeyManagement**

**Table 8.36: ClientServerInterface KeyManagement - Method: GetKey**

*Description* The random number generator to use for generating the key data.

**Table 8.37: ClientServerInterface KeyManagement - Method: Generate**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Description* The key handle to generate the key into.

*Description* Key identification which is unique within the stack.

*Kind* RequiredPort *Interface* ClientServerInterface

sharedKey

*Name* KeyManagement

*Name* GetKey

*Name* Generate

*Description* Generate key data.

targetKey

random

*Parameter*

*Parameter*

*Parameter*

*Parameter*

79 of 412

*Description* Requires operations to manage key.

keyId

key

*Description* Retrieve a key handle for the given identification.

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Direction* OUT

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Direction* IN

*Direction* IN

*Description* The key handle.

*Direction* IN

*Parameter*

*Type* uint32 *Variation* -

*Direction* IN

AUTOSAR AP Release 18-03

*Name* Verify

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

*Parameter*

80 of 412

*Name* Export

*Name* Import

*Description* Verify the given key data. key

data

result

targetKey

*Type* uint32 *Variation* -

*Description* The data to check.

*Description* The result of the check.

*Description* The key handle to import the data into.

*Direction* IN

*Variation* -

*Direction* IN

*Type* boolean *Variation* -

*Direction* OUT

*Description* Import some protected key data into the key store.

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Description* The data to import.

*Direction* IN

*Variation* -

*Direction* IN

*Description* Export key data from the key handle.

data

*Direction* IN provisioningKey

*Description* The key handle to check the data against.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.38: ClientServerInterface KeyManagement - Method: Verify**

*Description* The key handle to use when decrypting the data to import.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.39: ClientServerInterface KeyManagement - Method: Import**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

sourceKey

*Parameter*

*Parameter*

*Parameter*

*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

*Name* GetId

*Name* GetType

*Name* GetSize

*Parameter*

*Parameter*

81 of 412

*Type* uint32 *Variation* -

*Type* uint32 *Variation* -

*Description* The exported key data.

*Direction* IN

*Variation* -

*Description* Get the identifier associated with this key.

*Type* uint32 *Variation* -

*Direction* OUT

*Description* The key htype.

*Type* uint32 *Variation* -

*Direction* IN

keyId

*Description* Return the type of the key. type

*Direction* OUT

*Direction* IN

migrationKey

data

*Description* The key handle to export data from.

*Description* The key handle to use when protecting the data to export.

*Type* Span: Contains arbitrary data of an arbitrary but fixed length.

**Table 8.40: ClientServerInterface KeyManagement - Method: Export**

<span id="page-80-0"></span>**[SWS\_CRYPTO\_01311] ClientServerInterface for Keys** d The interfaces described in [8.1.2.1](#page-57-1) which are derived from the KeyedPrimitive ([\[SWS\\_CRYPTO\\_01201\]](#page-57-4)) and the interface KeyManagement ([\[SWS\\_CRYPTO\\_01242\]](#page-65-1)) can return a Key handle. This handle cannot be modeled as a [RPortPrototype](#page-408-3) to be used by the Adaptive Application. Still operations invoked on the returned Key shall behave as if they were modeled referencing a [ClientServerInterface](#page-406-1) designed as the tables below. c

*Description* Key identification which is unique within the stack.

**Table 8.41: ClientServerInterface Key - Method: GetId**

**Table 8.42: ClientServerInterface Key - Method: GetType**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

*Description* Return the key size in bits. size

usage

*Name* GetUsage

*Name* GetProtection

protection

*Parameter*

*Parameter*

*Parameter*

82 of 412

*Description* The key size in bits.

**Table 8.43: ClientServerInterface Key - Method: GetSize**

**Table 8.44: ClientServerInterface Key - Method: GetUsage**

**Table 8.45: ClientServerInterface Key - Method: GetProtection**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*Type* uint32 *Variation* -

*Direction* OUT

*Description* Return information on what this key may be used for.

*Type* uint32 *Variation* -

*Direction* out

*Type* uint32 *Variation* -

*Direction* OUT

*Description* The key's usage information.

*Description* Return information on what the restrictions for handling the key are.

*Description* The key protection flags.

AUTOSAR AP Release 18-03

<span id="page-82-0"></span>**9 Direct API specification**

begin processing chunks of data.

finalization of hashing or authentication).

<sup>1</sup> **#include** "ara/crypto/direct/crypt/EntryPoint.h" <sup>2</sup> **#include** "ara/crypto/direct/keys/EntryPoint.h" <sup>3</sup> **#include** "ara/crypto/direct/x509/EntryPoint.h"

<span id="page-82-1"></span>**9.1 Cryptographic Primitives Naming Convention**

**Any name of a crypto algorithm should satisfy to following rules**

Crypto Provider remain at the discretion of a supplier.

for crypto algorithm definition.

83 of 412

methods with following names:

The Direct Crypto API supports the streaming interface approach that supported by

• The start() methods reset the internal states of the cryptographic context to

• The update() methods update the internal state of the cryptographic context by

• The processBlocks() and processBytes() methods process the given chunk of data and may update internal state of the context (in most cases they

• The finish() methods conclude the operation cycle of the algorithm and may return a result of the transformation accumulated in the context (they are used for

• The finishBytes() methods conclude the data stream processing and as a result it may return on the output a data chunk of larger size than was provided

Direct Crypto API header files are located in the directory "ara/crypto/direct/". Each functional sub-domain of the Direct Crypto API is represented by own namespace. Files of each namespace are located in a sub-directory with correspondent name. Each of these namespace-dedicated sub-directories contains a header file named "EntryPoint.h". It is enough to include only this file for usage of the whole functionality of correspondent sub-domain of the Direct API. For example following set of the include directives grants access to whole functionality of the Direct Crypto API:

Future Crypto Providers can support some crypto algorithms that are not wellknown/standardized today, therefore this API specification doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. I.e. a concrete set of crypto algorithms supported by

1. Only latin alphanumeric characters and 6 defined below delimiters can be used

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

encrypt or decrypt the data chunk and additionally may authenticate it).

on the input (they are used for finalization of encryption/decryption).

processing the given chunk of data, but doesn't modify the data.

AUTOSAR AP Release 18-03

2. Case of letters does not matter, i.e. all comparisons of the identifiers must be

"{TargetTransformation(Mode)} / {SupportingAlgorithms} / {Encoding&Padding}"

• "{TargetTransformation(Mode)}" – a specificator of target transformation: for complex transformations it is a mode name, but for fully-defined

• "{SupportingAlgorithms}" – a specificator of basic crypto algorithm(s)

• "{Encoding&Padding}" – a specificator of encoding and/or padding method. It can support following predefined name (equal to empty speci-

• "Zero" – a default encoding & padding method: if data are already aligned to the block boundary then doesn't add anything, but if they are not aligned

• '/' – separator between main components of the whole algorithm specifi-

• '\_' – separator instead of general separation characters (e.g.: ' ', '.', ':', '-', '/') in original name of standard; this delimiter can be

• '-' – separator between a base algorithm name and its precise specifica-

• '+' – separator between a few base algorithms' specifications for a cascade

• ',' – separator between a few base algorithms' specifications for a case if the whole algorithm is based on a few types of basic transformations.

• '.' – separator between a common name of a standard and its specific part or its version that precises a specification of concrete transformation.

Examples of well-known algorithm names: "ECDSA-256", "ECDH-256", "AES-128", "Camellia-256", "3DES-168", "ChaCha20",

Examples of well-known modes names: "ECB", "OFB", "CFB", "CBC", "PCBC", "CTR", "HMAC", "CBC\_MAC", "OMAC1", "OMAC2", "VMAC",

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

"GOST28147\_89", "SHA1", "SHA2-256", "GOSTR3410.94",

"GOSTR3410.2001", "GOSTR3410.2012-512".

then applies a padding by '\0' bytes up to the block boundary.

3. Any name of a crypto algorithm should satisfy to following structure:

always case-insensitive.

fication):

4. Allowed delimiters:

cation.

84 of 412

algorithms it is just their name;

including key length and/or block length;

applied between two digits or two letters only!

transformation definition.

tors that define key-length or block-length in bits.

where

AUTOSAR AP Release 18-03

"Poly1305", "CCM", "GCM", "OCB", "CWC", "EAX", "KDF1",

"SAEP", "SAEPplus", "PSS", "EME", "EMSA".

Examples of fully defined transformations:

rithm with key-length 256 bit.

160/PKCS1.v1\_5,EMSA")

160/PKCS1.v1\_5,EMSA")

256/OAEP,EME")

256/OAEP,EME")

85 of 412

128,KDF3,SHA-256")

of last block according to PKCS#7.

• "HMAC/SHA-256" means HMAC based on SHA-256.

7. Following Mode specificators can be used for RSA-based algorithms:

160/PKCS1.v1\_5,EME", "ENC/RSA-4096,MGF1,SHA2-

160/PKCS1.v1\_5,EME", "DEC/RSA-4096,MGF1,SHA2-

— AUTOSAR CONFIDENTIAL —

Examples of the encoding and padding names: "ANSI\_X923", "ISO10126", "PKCS7", "ISO\_IEC7816\_4", "PKCS1.v1\_5", "OAEP", "OAEPplus",

• "ECDSA-384" means ECDSA signature algorithm with private key-length

• "ECDH-512" means ECDH key agreement algorithm with private key-length

• "CTR/AES-256" means a CTR-mode stream cipher based on AES algo-

• "CBC/AES-192+Camellia-192/PKCS7" means CBC-mode cipher based on cascade application of AES-192 and Camellia-192 with padding

5. If an algorithm support a few variable length parameters then they should be specified in following order: key, I/O-block or output digest, IV or input block (e.g.: "Kalyna-512-256" means block cipher Kalina with 512-bit key and 256-

6. If a transformation is based on a few basic cryptoalgorithms then they should be specified in an order corresponding to the level of their application (see example

• "SIG" – signature primitive (e.g.: "SIG/RSA-2048,SHA-

• "VER" – verification primitive (e.g.: "VER/RSA-2048,SHA-

• "ENC" – encryption primitive (e.g.: "ENC/RSA-2048,MGF1,SHA-

• "DEC" – decryption primitive (e.g.: "DEC/RSA-2048,MGF1,SHA-

• "KEM" – Key Encapsulation Mechanism (e.g.: "KEM/RSA-2048,AES-

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

"KDF2", "KDF3", "MGF1".

384 bit.

512 bit.

bit block).

below for RSA).

AUTOSAR AP Release 18-03

8. A supplier should strive to use shortest names of algorithms, sufficient for their

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

unambiguous identification.

<span id="page-85-0"></span>**9.2 ara Namespace Reference**

AUTOSAR Adaptive Platform namespace.

<span id="page-85-2"></span>**9.3 ara::crypto Namespace Reference**

**Namespaces**

<span id="page-85-3"></span>• [crypto](#page-85-3)

**Namespaces**

• [crypt](#page-96-1) • [keys](#page-99-7) • [x509](#page-101-2)

**Classes**

• struct [COUID](#page-102-4)

• struct [CustomDeleter](#page-105-6)

• interface [ProviderInfo](#page-109-3)

• interface [SecErrorInfo](#page-120-3)

• interface [SecLogicError](#page-124-3)

• struct [UUID](#page-117-3)

86 of 412

• interface [SecRuntimeError](#page-125-3) • interface [TrustedContainer](#page-111-2)

• interface [CustomDisposable](#page-106-6)

• interface [SecAccessViolation](#page-119-4)

• interface [SecInvalidArgument](#page-123-3)

<span id="page-85-1"></span>**9.2.1 Detailed Description**

AUTOSAR AP Release 18-03

**Typedefs**

**Enumerations**

**Functions**

**Variables**

87 of 412

<span id="page-86-0"></span>**9.3.1 Detailed Description**

domains (daughter namespaces).

• using [ActorUID\\_t](#page-87-7) = [UUID](#page-117-3)

• using [GUID\\_t](#page-88-8) = [UUID](#page-117-3)

• typedef std::uint8\_t [byte\\_t](#page-88-9)

• using [CryptoProviderUID\\_t](#page-87-9) = [UUID](#page-117-3)

• using [CryptoAlgId\\_t](#page-87-6) = std::uint64\_t

• using [AllowedUsageFlags\\_t](#page-87-8) = std::uint32\_t

• bool [operator==](#page-89-4) (const [COUID](#page-102-4) &lhs, const [COUID](#page-102-4) &rhs) • bool [operator](#page-90-4)< (const [COUID](#page-102-4) &lhs, const [COUID](#page-102-4) &rhs) • bool [operator](#page-90-5)> (const [COUID](#page-102-4) &lhs, const [COUID](#page-102-4) &rhs) • bool [operator!=](#page-90-6) (const [COUID](#page-102-4) &lhs, const [COUID](#page-102-4) &rhs) • bool [operator](#page-90-7)<= (const [COUID](#page-102-4) &lhs, const [COUID](#page-102-4) &rhs) • bool [operator](#page-91-4)>= (const [COUID](#page-102-4) &lhs, const [COUID](#page-102-4) &rhs)

• bool [operator==](#page-91-5) (const [UUID](#page-117-3) &lhs, const [UUID](#page-117-3) &rhs) • bool [operator](#page-91-6)< (const [UUID](#page-117-3) &lhs, const [UUID](#page-117-3) &rhs) • bool [operator](#page-91-7)> (const [UUID](#page-117-3) &lhs, const [UUID](#page-117-3) &rhs) • bool [operator!=](#page-92-9) (const [UUID](#page-117-3) &lhs, const [UUID](#page-117-3) &rhs) • bool [operator](#page-92-10)<= (const [UUID](#page-117-3) &lhs, const [UUID](#page-117-3) &rhs) • bool [operator](#page-92-11)>= (const [UUID](#page-117-3) &lhs, const [UUID](#page-117-3) &rhs)

• const [AllowedUsageFlags\\_t](#page-87-8) [ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE](#page-95-6)

This namespace contains whole Cryptography related API splitted on functional sub-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• using [LogicalSlotUID\\_t](#page-87-10) = [UUID](#page-117-3)

AUTOSAR AP Release 18-03

<span id="page-87-7"></span>**[SWS\_CRYPTO\_10001] Interface definition:** d Unique ID of the Actor process (it is a

Actor UID can be associated with "User" or "Owner" process permissions.

<span id="page-87-9"></span>**[SWS\_CRYPTO\_10002] Interface definition:** d Unique ID of a Crypto Provider (it is a

<span id="page-87-10"></span>**[SWS\_CRYPTO\_10003] Interface definition:** d Logical Slot UID (it is a persistent UID

<span id="page-87-6"></span>**[SWS\_CRYPTO\_10004] Interface definition:** d Crypto Algorithm Identifier type.

<span id="page-87-8"></span>**[SWS\_CRYPTO\_10005] Interface definition:** d A container type for bit-flags of al-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

<span id="page-87-0"></span>**9.3.2 Typedef Documentation**

Note

88 of 412

<span id="page-87-1"></span>**9.3.2.1 using ActorUID\_t = UUID**

persistent UID defined on the application design phase).

<span id="page-87-2"></span>**9.3.2.2 using CryptoProviderUID\_t = UUID**

c*[\(RS\\_CRYPTO\\_02401,](#page-44-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

<span id="page-87-3"></span>**9.3.2.3 using LogicalSlotUID\_t = UUID**

defined on the application design phase).

c*[\(RS\\_CRYPTO\\_02404,](#page-45-1) [RS\\_CRYPTO\\_02405\)](#page-48-0)*

<span id="page-87-4"></span>**9.3.2.4 using CryptoAlgId\_t = std::uint64\_t**

lowed usages of a key or a secret seed object.

<span id="page-87-5"></span>**9.3.2.5 using AllowedUsageFlags\_t = std::uint32\_t**

persistent UID defined on the provider design phase).

c*[\(RS\\_CRYPTO\\_02110,](#page-35-0) [RS\\_CRYPTO\\_02114,](#page-36-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

Only directly specified usages of a key are allowed, all other are prohibited!

<span id="page-88-8"></span>The Globally Unique Identifier (GUID) is an alias of Universally Unique Identifier

Similar set of flags are defined for the usage restrictions of original key/seed and for a symmetric key or seed that potentially can be derived from the original one. A symmetric key or secret seed can be derived from the original one, only if it supports ALLOW\_KEY\_AGREEMENT or ALLOW\_KEY\_DIVERSIFY or AL-

Note

[\(UUID\)](#page-117-3).

LOW\_KEY\_DERIVATION!

<span id="page-88-1"></span>**9.3.2.7 typedef std::uint8\_t byte\_t**

<span id="page-88-9"></span>A unified type definition for a single byte.

<span id="page-88-2"></span>**9.3.2.8 typedef std::vector**<**byte\_t**> **ReadWriteMemRegion**

<span id="page-88-12"></span>Read-Write Memory Region (intended for [in/out] arguments)

<span id="page-88-3"></span>**9.3.2.9 typedef std::vector**<**byte\_t**> **WritableMemRegion**

<span id="page-88-4"></span>**9.3.2.10 typedef const std::vector**<**byte\_t**> **ReadOnlyMemRegion**

<span id="page-88-7"></span>**[SWS\_CRYPTO\_10006] Interface definition:** d Enumeration of all types of crypto

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-88-10"></span>Writable Memory Region (intended for [out] arguments)

<span id="page-88-11"></span>Read-Only Memory Region (intended for [in] arguments)

<span id="page-88-6"></span>**9.3.3.1 enum CryptoObjectType : std::uint8\_t [strong]**

objects, i.e. types of content that can be stored to a key slot.

<span id="page-88-5"></span>**9.3.3 Enumeration Type Documentation**

c*[\(RS\\_CRYPTO\\_02004\)](#page-32-3)*

89 of 412

<span id="page-88-0"></span>**9.3.2.6 using GUID\_t = UUID**

c*[\(RS\\_CRYPTO\\_02111,](#page-35-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

*NONE* Used for empty containers (key slots) and in a case of the dependency

*PASSWORD\_HASH* Password Hash object (hash diversified by a random seed) *SECRET\_SEED* Secret Seed object (Note: the Seed cannot have an associated

<span id="page-89-3"></span>**[SWS\_CRYPTO\_19000] Interface definition:** d Enumeration of all known error do-

<span id="page-89-2"></span>**9.3.4.1 bool ara::crypto::operator== ( const COUID &** *lhs,* **const COUID &** *rhs*

operator== ara::crypto::COUID

— AUTOSAR CONFIDENTIAL —

::isSourceCommon

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*UNKNOWN* Object type unknown (meaning is identical to the previous one)

*DOMAIN\_PARAMETERS* Domain Parameters object.

*SIGNATURE* Digital Signature (or MAC/HMAC) object.

*CERT\_REQUEST* Certification Request object.

<span id="page-89-0"></span>**9.3.3.2 enum ErrorDomain : std::uint32\_t [strong]**

*UNDEFINED* Undefined/Unknown errors domain. *CRYPTO\_PROVIDER* Crypto Provider errors domain. *KEY\_STORAGE* Key Storage Provider errors domain. *X509\_PROVIDER* X.509 Provider errors domain.

<span id="page-89-4"></span>Standard comparison operator with default behavior.

*CERTIFICATE* Certificate object (Not supported yet!)

*SYMMETRIC\_KEY* Symmetric Key object.

*PRIVATE\_KEY* Private Key object. *PUBLIC\_KEY* Public Key object.

crypto algorithm!)

Enumerator

mains.

Enumerator

90 of 412

c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

<span id="page-89-1"></span>**9.3.4 Function Documentation**

**) [inline]**

Here is the call graph for this function:

<span id="page-89-6"></span><span id="page-89-5"></span>absence.

AUTOSAR AP Release 18-03

ara::crypto::COUID ::isSourceCommon

ara::crypto::COUID ::isSourceCommon

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-90-0"></span>**9.3.4.2 bool ara::crypto::operator**< **( const COUID &** *lhs,* **const COUID &** *rhs* **)**

**[inline]**

**[inline]**

**[inline]**

**) [inline]**

91 of 412

Here is the call graph for this function:

Here is the call graph for this function:

<span id="page-90-4"></span>Standard comparison operator with default behavior.

<span id="page-90-5"></span>Standard comparison operator with default behavior.

<span id="page-90-6"></span>Standard comparison operator with default behavior.

<span id="page-90-7"></span>Standard comparison operator with default behavior.

operator< ara::crypto::COUID

operator> ara::crypto::COUID

::myVersionLater

<span id="page-90-2"></span>**9.3.4.4 bool ara::crypto::operator!= ( const COUID &** *lhs,* **const COUID &** *rhs* **)**

<span id="page-90-3"></span>**9.3.4.5 bool ara::crypto::operator**<**= ( const COUID &** *lhs,* **const COUID &** *rhs*

— AUTOSAR CONFIDENTIAL —

::myVersionEarlier

<span id="page-90-1"></span>**9.3.4.3 bool ara::crypto::operator**> **( const COUID &** *lhs,* **const COUID &** *rhs* **)**

AUTOSAR AP Release 18-03

operator<= ara::crypto::COUID

<span id="page-91-0"></span>**9.3.4.6 bool ara::crypto::operator**>**= ( const COUID &** *lhs,* **const COUID &** *rhs*

operator>= ara::crypto::COUID

<span id="page-91-1"></span>**9.3.4.7 bool ara::crypto::operator== ( const UUID &** *lhs,* **const UUID &** *rhs* **)**

<span id="page-91-2"></span>**9.3.4.8 bool ara::crypto::operator**< **( const UUID &** *lhs,* **const UUID &** *rhs* **)**

<span id="page-91-3"></span>**9.3.4.9 bool ara::crypto::operator**> **( const UUID &** *lhs,* **const UUID &** *rhs* **)**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

::isSourceCommon

::isSourceCommon

Here is the call graph for this function:

**) [inline]**

**[inline]**

**[inline]**

**[inline]**

92 of 412

Here is the call graph for this function:

<span id="page-91-4"></span>Standard comparison operator with default behavior.

<span id="page-91-5"></span>Standard comparison operator with default behavior.

<span id="page-91-6"></span>Standard comparison operator with default behavior.

<span id="page-91-7"></span>Standard comparison operator with default behavior.

AUTOSAR AP Release 18-03

<span id="page-92-0"></span>**9.3.4.10 bool ara::crypto::operator!= ( const UUID &** *lhs,* **const UUID &** *rhs* **)**

<span id="page-92-1"></span>**9.3.4.11 bool ara::crypto::operator**<**= ( const UUID &** *lhs,* **const UUID &** *rhs* **)**

<span id="page-92-2"></span>**9.3.4.12 bool ara::crypto::operator**>**= ( const UUID &** *lhs,* **const UUID &** *rhs* **)**

**[inline]**

**[inline]**

**[inline]**

<span id="page-92-3"></span>**9.3.5 Variable Documentation**

Algorithm ID is undefined.

<span id="page-92-12"></span>Any Algorithm ID is allowed.

<span id="page-92-9"></span>Standard comparison operator with default behavior.

<span id="page-92-10"></span>Standard comparison operator with default behavior.

<span id="page-92-11"></span>Standard comparison operator with default behavior.

Default Algorithm ID (in current context/primitive).

used only after reloading from the slot).

93 of 412

<span id="page-92-4"></span>**9.3.5.1 const CryptoAlgId\_t ALGID\_UNDEFINED = 0ULL**

<span id="page-92-5"></span>**9.3.5.2 const CryptoAlgId\_t ALGID\_ANY = ALGID\_UNDEFINED**

<span id="page-92-6"></span>**9.3.5.3 const CryptoAlgId\_t ALGID\_DEFAULT = ALGID\_UNDEFINED**

<span id="page-92-7"></span>**9.3.5.4 const CryptoAlgId\_t ALGID\_NONE = ALGID\_UNDEFINED**

<span id="page-92-8"></span>**9.3.5.5 const AllowedUsageFlags\_t ALLOW\_PROTOTYPED\_ONLY = 0L**

<span id="page-92-13"></span>The key/seed usage will be fully specified by a key slot prototype (the object can be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

None of Algorithm ID (i.e. an algorithm definition is not applicable).

AUTOSAR AP Release 18-03

<span id="page-93-0"></span>**9.3.5.6 const AllowedUsageFlags\_t ALLOW\_DATA\_ENCRYPTION = 0x0001L**

<span id="page-93-1"></span>**9.3.5.7 const AllowedUsageFlags\_t ALLOW\_DATA\_DECRYPTION = 0x0002L**

<span id="page-93-2"></span>**9.3.5.8 const AllowedUsageFlags\_t ALLOW\_SIGNATURE = 0x0004L**

<span id="page-93-3"></span>**9.3.5.9 const AllowedUsageFlags\_t ALLOW\_VERIFICATION = 0x0008L**

The key/seed can be used for data decryption initialization (applicable to symmetric

The key/seed can be used for digital signature or MAC/HMAC production (applicable

The key/seed can be used for digital signature or MAC/HMAC verification (applicable

<span id="page-93-4"></span>**9.3.5.10 const AllowedUsageFlags\_t ALLOW\_KEY\_AGREEMENT = 0x0010L**

The seed or asymmetric key can be used for key-agreement protocol execution.

<span id="page-93-5"></span>**9.3.5.11 const AllowedUsageFlags\_t ALLOW\_KEY\_DIVERSIFY = 0x0020L**

The seed or symmetric key can be used for initialization of a Deterministic Random

<span id="page-93-8"></span>The seed or symmetric key can be used as a KeyMaterial for slave-keys derivation

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-93-7"></span>**9.3.5.13 const AllowedUsageFlags\_t ALLOW\_KDF\_MATERIAL = 0x0080L**

The seed or symmetric key can be used for slave-keys diversification.

<span id="page-93-6"></span>**9.3.5.12 const AllowedUsageFlags\_t ALLOW\_DRNG\_INIT = 0x0040L**

and asymmetric keys).

and asymmetric keys).

to symmetric and asymmetric keys).

to symmetric and asymmetric keys).

Number Generators (DRNG).

94 of 412

via a Key Derivation Function (KDF).

The key/seed can be used for data encryption initialization (applicable to symmetric

AUTOSAR AP Release 18-03

<span id="page-94-0"></span>**9.3.5.14 const AllowedUsageFlags\_t ALLOW\_KEY\_EXPORTING = 0x0100L**

<span id="page-94-1"></span>**9.3.5.15 const AllowedUsageFlags\_t ALLOW\_KEY\_IMPORTING = 0x0200L**

(applicable to symmetric and asymmetric keys).

tions (applicable to symmetric and asymmetric keys).

**ALLOW\_DATA\_ENCRYPTION** << **16**

**ALLOW\_DATA\_DECRYPTION** << **16**

**LOW\_SIGNATURE** << **16**

**LOW\_VERIFICATION** << **16**

**LOW\_KEY\_DIVERSIFY** << **16**

95 of 412

<span id="page-94-8"></span>A derived seed or symmetric key can be used for data encryption.

<span id="page-94-9"></span>A derived seed or symmetric key can be used for data decryption.

<span id="page-94-10"></span>A derived seed or symmetric key can be used for MAC/HMAC production.

<span id="page-94-11"></span>A derived seed or symmetric key can be used for MAC/HMAC verification.

<span id="page-94-12"></span>A derived seed or symmetric key can be used for slave-keys diversification.

The key can be used as "transport" one for Key-Wrap or Encapsulate transformations

The key can be used as "transport" one for Key-Unwrap or Decapsulate transforma-

<span id="page-94-2"></span>**9.3.5.16 const AllowedUsageFlags\_t ALLOW\_EXACT\_MODE\_ONLY = 0x8000L**

<span id="page-94-3"></span>**9.3.5.17 const AllowedUsageFlags\_t ALLOW\_DERIVED\_DATA\_ENCRYPTION =**

<span id="page-94-4"></span>**9.3.5.18 const AllowedUsageFlags\_t ALLOW\_DERIVED\_DATA\_DECRYPTION =**

<span id="page-94-5"></span>**9.3.5.19 const AllowedUsageFlags\_t ALLOW\_DERIVED\_SIGNATURE = AL-**

<span id="page-94-6"></span>**9.3.5.20 const AllowedUsageFlags\_t ALLOW\_DERIVED\_VERIFICATION = AL-**

<span id="page-94-7"></span>**9.3.5.21 const AllowedUsageFlags\_t ALLOW\_DERIVED\_KEY\_DIVERSIFY = AL-**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The key can be used only for the mode directly specified by Key::AlgId\_t.

AUTOSAR AP Release 18-03

<span id="page-95-0"></span>**9.3.5.22 const AllowedUsageFlags\_t ALLOW\_DERIVED\_DRNG\_INIT = AL-**

<span id="page-95-7"></span>A derived seed or symmetric key can be used for initialization of a Deterministic Ran-

<span id="page-95-1"></span>**9.3.5.23 const AllowedUsageFlags\_t ALLOW\_DERIVED\_KDF\_MATERIAL = AL-**

<span id="page-95-8"></span>A derived seed or symmetric key can be used as a KeyMaterial for slave-keys

<span id="page-95-2"></span>**9.3.5.24 const AllowedUsageFlags\_t ALLOW\_DERIVED\_KEY\_EXPORTING =**

<span id="page-95-9"></span>A derived seed or symmetric key can be used as a "transport" one for Key-Wrap trans-

<span id="page-95-3"></span>**9.3.5.25 const AllowedUsageFlags\_t ALLOW\_DERIVED\_KEY\_IMPORTING =**

<span id="page-95-10"></span>A derived seed or symmetric key can be used as a "transport" one for Key-Unwrap

<span id="page-95-4"></span>**9.3.5.26 const AllowedUsageFlags\_t ALLOW\_DERIVED\_EXACT\_MODE\_ONLY**

A derived seed or symmetric key can be used only for the mode directly specified by

<span id="page-95-5"></span>**9.3.5.27 const AllowedUsageFlags\_t ALLOW\_KDF\_MATERIAL\_ANY\_USAGE**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOW\_DRNG\_INIT** << **16**

**LOW\_KDF\_MATERIAL** << **16**

**ALLOW\_KEY\_EXPORTING** << **16**

**ALLOW\_KEY\_IMPORTING** << **16**

**= ALLOW\_EXACT\_MODE\_ONLY** << **16**

derivation via a Key Derivation Function (KDF).

dom Number Generators (DRNG).

formation.

transformation.

Key::AlgId\_t.

<span id="page-95-6"></span>**Initial value:**

96 of 412

= [ALLOW\\_KDF\\_MATERIAL](#page-93-8)

| [ALLOW\\_DERIVED\\_DATA\\_ENCRYPTION](#page-94-8) | [ALLOW\\_DERIVED\\_DATA\\_DECRYPTION](#page-94-9) |

| [ALLOW\\_DERIVED\\_KEY\\_DIVERSIFY](#page-94-12) |

[ALLOW\\_DERIVED\\_KEY\\_EXPORTING](#page-95-9) | [ALLOW\\_DERIVED\\_KEY\\_IMPORTING](#page-95-10)

[ALLOW\\_DERIVED\\_SIGNATURE](#page-94-10) | [ALLOW\\_DERIVED\\_VERIFICATION](#page-94-11)

[ALLOW\\_DERIVED\\_DRNG\\_INIT](#page-95-7) | [ALLOW\\_DERIVED\\_KDF\\_MATERIAL](#page-95-8) |

AUTOSAR AP Release 18-03

The seed or symmetric key can be used as a KeyMaterial for a Key Derivation

Function (KDF) and the derived "slave" keys can be used without limitations.

<span id="page-96-0"></span>**9.4 ara::crypto::crypt Namespace Reference**

• interface [AuthStreamCipherCtx](#page-126-3)

• interface [CryptoInvalidArgument](#page-146-6)

• interface [CryptoLogicError](#page-147-3)

• interface [CryptoPrimitiveId](#page-154-1)

• interface [CryptoRuntimeError](#page-203-2) • interface [CryptoUnsupported](#page-205-3)

• interface [CryptoUsageViolation](#page-206-2)

• interface [DecryptPrivateCtx](#page-208-3) • interface [DomainParameters](#page-210-4)

• interface [EncryptPublicCtx](#page-216-2) • interface [HashFunctionCtx](#page-219-4)

• interface [KeyAgreePrivateCtx](#page-225-2)

• interface [KeyDeriveFuncCtx](#page-235-0) • interface [KeyDiversifierCtx](#page-244-0)

• interface [KeyedContext](#page-253-1)

• interface [KeyMaterial](#page-266-5)

97 of 412

• interface [KeyEncapsulator](#page-264-0)

• interface [KeyDecapsulatePrivateCtx](#page-230-0)

• interface [KeyEncapsulatePublicCtx](#page-256-1)

• interface [MessageAuthCodeCtx](#page-268-1) • interface [MsgRecoveryPublicCtx](#page-270-4)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• interface [Key](#page-220-5)

• interface [CryptoProvider](#page-158-1)

• interface [CryptoObject](#page-148-3)

• interface [BlockCryptor](#page-128-8)

• interface [BufferedDigest](#page-135-1) • interface [CryptoBadAlloc](#page-143-1) • interface [CryptoContext](#page-144-3)

**Classes**

<span id="page-96-1"></span>AUTOSAR AP Release 18-03

• interface [PasswordCacheCtx](#page-272-4)

• interface [PrivateKeyContext](#page-283-1)

• interface [PublicKeyContext](#page-293-1)

• interface [RandomGeneratorCtx](#page-285-1)

• interface [SigEncodePrivateCtx](#page-301-2)

• interface [SignatureHandler](#page-306-3)

• interface [StreamCipherCtx](#page-312-2)

• interface [SymmetricBlockCipherCtx](#page-323-2)

• interface [SymmetricKeyContext](#page-329-1) • interface [SymmetricKeyWrapCtx](#page-331-1)

• interface [X509RequestSignerCtx](#page-352-1)

• using [ReservedContextIndex\\_t](#page-98-7) = std::size\_t • using [ReservedObjectIndex\\_t](#page-98-8) = std::size\_t

∗providerUid=nullptr) noexcept(false)

• [CryptoProvider::sptr\\_t](#page-162-4) [loadCryptoProvider](#page-99-6) (const [CryptoProviderUID\\_t](#page-87-9)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

• interface [SignPrivateCtx](#page-308-1)

• interface [SymmetricKey](#page-327-1)

• interface [VerifyPublicCtx](#page-338-1) • interface [X509AlgorithmId](#page-341-2) • interface [X509CertRequest](#page-345-1) • interface [X509PublicKeyInfo](#page-348-4)

• interface [X509Signature](#page-355-1)

**Typedefs**

**Enumerations**

**Functions**

98 of 412

• interface [PasswordHash](#page-277-2)

• interface [PrivateKey](#page-280-3)

• interface [PublicKey](#page-288-2)

• interface [SecretSeed](#page-295-3) • interface [Serializable](#page-297-7)

• interface [Signature](#page-303-4)

AUTOSAR AP Release 18-03

<span id="page-98-0"></span>**9.4.1 Detailed Description**

<span id="page-98-1"></span>**9.4.2 Typedef Documentation**

Note

Note

This namespace contains Crypto Provider interfaces.

<span id="page-98-2"></span>**9.4.2.1 using ReservedContextIndex\_t = std::size\_t**

<span id="page-98-3"></span>**9.4.2.2 using ReservedObjectIndex\_t = std::size\_t**

(maximal value means "NOT RESERVED").

Contexts in the "Memory Pool".

imal value means "NOT RESERVED").

Objects in the "Memory Pool".

<span id="page-98-4"></span>**9.4.3 Enumeration Type Documentation**

*SYMMETRIC\_KEY* [SymmetricKey.](#page-327-1)

*PRIVATE\_KEY* [PrivateKey.](#page-280-3) *PUBLIC\_KEY* [PublicKey.](#page-288-2)

<span id="page-98-5"></span>**9.4.3.1 enum KeyType : std::uint32\_t [strong]**

*UNKNOWN* A value reserved for erroneous situations.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

supported keys.

Enumerator

99 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

<span id="page-98-7"></span>**[SWS\_CRYPTO\_20002] Interface definition:** d Type of Reserved Context Index

<span id="page-98-8"></span>**[SWS\_CRYPTO\_20003] Interface definition:** d Type of Reserved Object Index (max-

<span id="page-98-6"></span>**[SWS\_CRYPTO\_20001] Interface definition:** d Enumeration of all known types of

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Values of this type should be used for indexing slots reserved for Cryptographic

Values of this type should be used for indexing slots reserved for Cryptographic

AUTOSAR AP Release 18-03

<span id="page-99-1"></span>**9.4.4.1 CryptoProvider::sptr\_t ara::crypto::crypt::loadCryptoProvider ( const CryptoProviderUID\_t** ∗ *providerUid =* **nullptr ) [noexcept]**

<span id="page-99-6"></span>**[SWS\_CRYPTO\_20000] Interface definition:** d Factory that creates or return existing

If (providerUid == nullptr) then platform default provider should be

<span id="page-99-3"></span>**9.4.5.1 const ReservedContextIndex\_t ALLOC\_CONTEXT\_ON\_HEAP =**

<span id="page-99-4"></span>**9.4.5.2 const ReservedObjectIndex\_t ALLOC\_OBJECT\_ON\_HEAP =**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**static\_cast**<**ReservedContextIndex\_t**>**(-1) [static]**

**static\_cast**<**ReservedObjectIndex\_t**>**(-1) [static]**

<span id="page-99-9"></span>Marker that the Context should be allocated on the heap.

<span id="page-99-8"></span><span id="page-99-7"></span>Marker that the Object should be allocated on the heap.

<span id="page-99-5"></span>**9.5 ara::crypto::keys Namespace Reference**

• interface [KeysAccessViolation](#page-357-6)

in *providerUid* A globally unique identifier of required Crypto Provider.

*CryptoRealtimeError* If requested Crypto Provider cannot be loaded.

Shared smart pointer to loaded Crypto Provider.

<span id="page-99-0"></span>**9.4.4 Function Documentation**

**Parameters**

Returns

**Exceptions**

**Classes**

100 of 412

loaded.

c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

<span id="page-99-2"></span>**9.4.5 Variable Documentation**

Note

single instance of specific Crypto Provider.

AUTOSAR AP Release 18-03

• struct [KeySlotContentProps](#page-359-5) • struct [KeySlotPrototypeProps](#page-360-8) • interface [KeyStorageProvider](#page-362-7)

• [KeyStorageProvider::sptr\\_t](#page-365-5) [loadKeyStorageProvider](#page-100-5) () noexcept(false)

<span id="page-100-6"></span>**[SWS\_CRYPTO\_30001] Interface definition:** d Enumeration of all Version Control

*LOCAL* Version control is applied, slot initialization is not required, but only lo-

*EXTERNAL* Version control is applied, slot must be initialized by a [COUID,](#page-102-4) spec-

*SWITCH\_TO\_LOCAL* Similar to LOCAL, but the slot can be initialized by an externally produced crypto object, which doesn't leave version control "track".

ifying concrete external source of objects and minimal version.

<span id="page-100-4"></span>**9.5.3.1 KeyStorageProvider::sptr\_t ara::crypto::keys::loadKeyStorageProvider**

<span id="page-100-5"></span>**[SWS\_CRYPTO\_30000] Interface definition:** d Factory that creates or return existing

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

This namespace contains Key Storage Provider interfaces

<span id="page-100-2"></span>**9.5.2.1 enum VersionControlType : std::uint8\_t [strong]**

*NONE* Version control is not applied for content of this slot.

<span id="page-100-7"></span>cally produced crypto object can be saved to the slot.

<span id="page-100-1"></span>**9.5.2 Enumeration Type Documentation**

• struct [UserPermissions](#page-374-8)

<span id="page-100-0"></span>**9.5.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02116\)](#page-36-2)*

<span id="page-100-3"></span>**9.5.3 Function Documentation**

**( ) [noexcept]**

single instance of the Key Storage Provider.

**Enumerations**

**Functions**

Types.

Enumerator

101 of 412

AUTOSAR AP Release 18-03

Returns

**Exceptions**

**Classes**

**Functions**

102 of 412

Shared smart pointer to loaded Key Storage Provider.

<span id="page-101-2"></span>c*[\(RS\\_CRYPTO\\_02109,](#page-35-2) [RS\\_CRYPTO\\_02401\)](#page-44-0)*

• interface [BasicCertInfo](#page-375-2)

• interface [X509BadAlloc](#page-387-1)

• interface [X509Extensions](#page-393-5)

• interface [X509LogicError](#page-395-3)

• interface [X509RuntimeError](#page-398-4) • interface [X509Unsupported](#page-399-2)

• interface [X509Provider](#page-396-3)

<span id="page-101-1"></span>**9.6.1 Detailed Description**

• interface [X509InvalidArgument](#page-394-9)

• interface [CertificateRequest](#page-384-2)

• interface [Certificate](#page-379-5)

• interface [X509DN](#page-388-5)

<span id="page-101-0"></span>**9.6 ara::crypto::x509 Namespace Reference**

• [X509Provider::sptr\\_t](#page-398-3) [loadX509Provider](#page-102-3) () noexcept(false)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

This namespace contains X.509 Provider interfaces

*CryptoRealtimeError* If a Crypto Provider instance cannot be created.

AUTOSAR AP Release 18-03

<span id="page-102-1"></span>**9.6.2.1 X509Provider::sptr\_t ara::crypto::x509::loadX509Provider ( ) [noex-**

<span id="page-102-3"></span>**[SWS\_CRYPTO\_40000] Interface definition:** d Factory that creates or return existing

COUID

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• bool [isSourceCommon](#page-104-3) (const [COUID](#page-102-4) &anotherId) const • bool [myVersionEarlier](#page-104-4) (const [COUID](#page-102-4) &anotherId) const • bool [myVersionLater](#page-104-5) (const [COUID](#page-102-4) &anotherId) const

UUID

generatorUid

<span id="page-102-0"></span>**9.6.2 Function Documentation**

single instance of the X.509 Provider.

<span id="page-102-2"></span>**9.7 COUID Struct Reference**

Collaboration diagram for COUID:

**Public Member Functions**

• [COUID](#page-103-10) (const [COUID](#page-102-4) &)=default

• [COUID](#page-103-11) [\(COUID](#page-102-4) &&)=delete

• [COUID](#page-103-9) ()

103 of 412

Shared smart pointer to loaded X.509 Provider.

*X509RealtimeError* If the X.509 Provider cannot be loaded.

**cept]**

<span id="page-102-4"></span>c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

Returns

**Exceptions**

AUTOSAR AP Release 18-03

• [COUID](#page-102-4) & [operator=](#page-103-12) (const [COUID](#page-102-4) &)=default

<span id="page-103-8"></span>**[SWS\_CRYPTO\_10100] Interface definition:** d Definition of Crypto Object Unique

<span id="page-103-9"></span>**[SWS\_CRYPTO\_10110] Interface definition:** d Default constructor (initializes the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02005,](#page-32-4) [RS\\_CRYPTO\\_02006,](#page-33-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

• [COUID](#page-102-4) & [operator=](#page-103-13) [\(COUID](#page-102-4) &&)=delete

<span id="page-103-1"></span>**9.7.2 Constructor & Destructor Documentation**

<span id="page-103-3"></span>**9.7.2.2 COUID ( const COUID & ) [default]**

<span id="page-103-4"></span>**9.7.2.3 COUID ( COUID && ) [delete]**

<span id="page-103-5"></span>**9.7.3 Member Function Documentation**

<span id="page-103-6"></span>**9.7.3.1 COUID& operator= ( const COUID & ) [default]**

<span id="page-103-7"></span>**9.7.3.2 COUID& operator= ( COUID && ) [delete]**

<span id="page-103-0"></span>**9.7.1 Detailed Description**

<span id="page-103-2"></span>**9.7.2.1 COUID ( ) [inline]**

<span id="page-103-10"></span>Default behavior of move and copy.

<span id="page-103-11"></span>Default behavior of move and copy.

<span id="page-103-12"></span>Default behavior of move and copy.

<span id="page-103-13"></span>Default behavior of move and copy.

104 of 412

Identifier [\(COUID\)](#page-102-4) type.

identifier by zeros).

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

<span id="page-104-0"></span>**9.7.3.3 bool isSourceCommon ( const COUID &** *anotherId* **) const [inline]**

<span id="page-104-3"></span>**[SWS\_CRYPTO\_10111] Interface definition:** d Checks whether this identifier has a

true if both identifiers has common source (identical value of the generatorUid

<span id="page-104-1"></span>**9.7.3.4 bool myVersionEarlier ( const COUID &** *anotherId* **) const [inline]**

<span id="page-104-4"></span>**[SWS\_CRYPTO\_10112] Interface definition:** d Checks whether this identifier was

myVersionEarlier isSourceCommon

<span id="page-104-2"></span>**9.7.3.5 bool myVersionLater ( const COUID &** *anotherId* **) const [inline]**

<span id="page-104-5"></span>**[SWS\_CRYPTO\_10113] Interface definition:** d Checks whether this identifier was

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

common source with the one provided by the argument.

in *anotherId* Another identifier for comparison.

generated earlier than the one provided by the argument.

true if this identifier was generated earlier than the anotherId.

in *anotherId* Another identifier for comparison.

generated later than the one provided by the argument.

**Parameters**

Returns

**Parameters**

Returns

105 of 412

field).

c*[\(RS\\_CRYPTO\\_02006\)](#page-33-2)*

c*[\(RS\\_CRYPTO\\_02006\)](#page-33-2)*

Here is the call graph for this function:

AUTOSAR AP Release 18-03

**Parameters**

Returns

c*[\(RS\\_CRYPTO\\_02006\)](#page-33-2)*

Here is the call graph for this function:

<span id="page-105-0"></span>**9.7.4 Member Data Documentation**

<span id="page-105-2"></span>**9.7.4.2 std::uint64\_t versionStamp**

<span id="page-105-3"></span>**9.8 CustomDeleter Struct Reference**

• constexpr [CustomDeleter](#page-106-4) () noexcept(true)=default

• void [operator\(\)](#page-106-5) [\(CustomDisposable](#page-106-6) ∗ptr) const noexcept(true)

<span id="page-105-5"></span>**[SWS\_CRYPTO\_10300] Interface definition:** d A custom deleter definition.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-105-1"></span>**9.7.4.1 GUID\_t generatorUid**

HSM, physical host/ECU or VM.

<span id="page-105-6"></span>spondent Crypto Object.

**Public Member Functions**

<span id="page-105-4"></span>**9.8.1 Detailed Description**

106 of 412

in *anotherId* Another identifier for comparison.

true if this identifier was generated later than the anotherId.

myVersionLater isSourceCommon

[UUID](#page-117-3) of a generator that has produced this [COUID.](#page-102-4) This [UUID](#page-117-3) can be associated with

Sequential value of a steady timer or simple counter, representing version of corre-

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

<span id="page-106-6"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Parameters**

107 of 412

<span id="page-106-0"></span>**9.8.2 Constructor & Destructor Documentation**

<span id="page-106-2"></span>**9.8.3 Member Function Documentation**

<span id="page-106-1"></span>**9.8.2.1 constexpr CustomDeleter ( ) [default], [noexcept]**

<span id="page-106-4"></span>**[SWS\_CRYPTO\_10311] Interface definition:** d Constructor of the Custom Deleter.

<span id="page-106-3"></span>**9.8.3.1 void operator() ( CustomDisposable** ∗ *ptr* **) const [inline], [noex-**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-106-5"></span>**[SWS\_CRYPTO\_10312] Interface definition:** d Custom Delete operator.

in *ptr* A pointer to an instance of the [CustomDisposable](#page-106-6) interface.

AUTOSAR AP Release 18-03

DecryptPrivateCtx KeyAgreePrivateCtx KeyDecapsulatePrivateCtx SigEncodePrivateCtx SignPrivateCtx X509RequestSignerCtx EncryptPublicCtx KeyEncapsulatePublicCtx MsgRecoveryPublicCtx VerifyPublicCtx KeyDiversifierCtx MessageAuthCodeCtx RandomGeneratorCtx StreamCipherCtx SymmetricBlockCipherCtx SymmetricKeyWrapCtx

<span id="page-107-0"></span>**9.9 CustomDisposable Interface Reference**

CryptoContext

HashFunctionCtx KeyDeriveFuncCtx KeyedContext

DomainParameters Key PasswordHash SecretSeed Signature X509CertRequest

X509PublicKeyInfo X509Signature

PrivateKeyContext

PublicKeyContext

SymmetricKeyContext

PrivateKey PublicKey SymmetricKey

CryptoObject

X509AlgorithmId

Inheritance diagram for CustomDisposable:

CustomDisposable

**Public Member Functions**

**Protected Member Functions**

108 of 412

**Static Protected Member Functions**

CryptoPrimitiveId TrustedContainer

• virtual void [release](#page-108-10) () noexcept(true)=0

• virtual ∼[CustomDisposable](#page-108-8) ()=default

• static void [operator delete](#page-108-12) (void ∗p)

• static void [operator delete\[ \]](#page-109-4) (void ∗p)

• static void [operator delete](#page-108-11) (void ∗p, std::size\_t n)

• static void [operator delete\[ \]](#page-108-13) (void ∗p, std::size\_t n)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

AuthStreamCipherCtx

<span id="page-108-9"></span>**[SWS\_CRYPTO\_10200] Interface definition:** d A basic interface of customly dispos-

<span id="page-108-2"></span>**9.9.2.1 virtual** ∼**CustomDisposable ( ) [protected], [virtual], [de-**

<span id="page-108-10"></span>**[SWS\_CRYPTO\_10211] Interface definition:** d Release allocated memory and other

<span id="page-108-5"></span>**9.9.3.2 void operator delete ( void** ∗ *p,* **std::size\_t** *n* **) [inline], [static],**

<span id="page-108-6"></span>**9.9.3.3 void operator delete ( void** ∗ *p* **) [inline], [static], [protected]**

<span id="page-108-7"></span>**9.9.3.4 void operator delete[ ] ( void** ∗ *p,* **std::size\_t** *n* **) [inline], [static],**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-108-8"></span>**[SWS\_CRYPTO\_10210] Interface definition:** d Hides destructor client side code.

<span id="page-108-4"></span>**9.9.3.1 virtual void release ( ) [pure virtual], [noexcept]**

<span id="page-108-0"></span>**9.9.1 Detailed Description**

<span id="page-108-1"></span>**9.9.2 Constructor & Destructor Documentation**

<span id="page-108-3"></span>**9.9.3 Member Function Documentation**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**fault]**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**[protected]**

**[protected]**

<span id="page-108-11"></span>Hides delete operator from client side code.

<span id="page-108-12"></span>Hides delete operator from client side code.

<span id="page-108-13"></span>Hides delete operator from client side code.

resources.

109 of 412

able objects.

AUTOSAR AP Release 18-03

<span id="page-109-0"></span>**9.9.3.5 void operator delete[ ] ( void** ∗ *p* **) [inline], [static], [protected]**

ProviderInfo

CryptoProvider KeyStorageProvider X509Provider

• virtual std::size\_t [getProviderName](#page-110-6) (std::string ∗name=nullptr) const noex-

• virtual std::uint64\_t [getProviderVersion](#page-110-5) () const noexcept(true)=0

• virtual void [getProviderId](#page-111-3) [\(GUID\\_t](#page-88-8) &providerId) const noexcept(true)=0

**[SWS\_CRYPTO\_10500] Interface definition:** d A common interface for obtaining an

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-109-4"></span>Hides delete operator from client side code.

Inheritance diagram for ProviderInfo:

**Public Member Functions**

cept(false)=0

**Protected Member Functions**

<span id="page-109-2"></span>**9.10.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

110 of 412

• virtual ∼[ProviderInfo](#page-110-7) ()=default

identification information of a Provider.

<span id="page-109-1"></span>**9.10 ProviderInfo Interface Reference**

<span id="page-109-3"></span>AUTOSAR AP Release 18-03

<span id="page-110-0"></span>**9.10.2 Constructor & Destructor Documentation**

<span id="page-110-2"></span>**9.10.3 Member Function Documentation**

**[noexcept]**

• Minor version (8 bits) • Patch version (8 bits)

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

the Provider.

**Parameters**

111 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Provider. Returns

Note

<span id="page-110-7"></span>**[SWS\_CRYPTO\_10510] Interface definition:** d Destructor.

Encoded version that has following structure:

<span id="page-110-1"></span>**9.10.2.1 virtual** ∼**ProviderInfo ( ) [protected], [virtual], [default]**

<span id="page-110-3"></span>**9.10.3.1 virtual std::uint64\_t getProviderVersion ( ) const [pure virtual],**

<span id="page-110-5"></span>**[SWS\_CRYPTO\_10511] Interface definition:** d Returns an encoded version of the

The QWORD value returned by this method includes two DWORD-length fields:

• "Build date & time" (32 bits) - least significant DWORD (LSDW) The "Version structure" includes four fields (each of them corresponds to one byte): • Major version (8 bits) - most significant byte (MSB) of the Version DWORD

• Revision version (8 bits) - least significant byte (LSB) of the Version DWORD The "Build date & time" is a number of minutes since 1st of January 1970

00:00. So generally the Version QWORD has following structure:

**MSB 8 bits 8 bits LSB LSDW (32 bits)** Major Minor Patch Revis Build date & time

<span id="page-110-4"></span>**9.10.3.2 virtual std::size\_t getProviderName ( std::string** ∗ *name =* **nullptr )**

<span id="page-110-6"></span>**[SWS\_CRYPTO\_10512] Interface definition:** d Returns a human readable name of

out *name* An optional pointer to a string where Provider Name should be saved.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**const [pure virtual], [noexcept]**

• "Version structure" (32 bits) - most significant DWORD

AUTOSAR AP Release 18-03

name->capacity() is not enough to

store the Provider Name.

Returns

**Exceptions**

changed.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Unique Identifier (GUID).

**Parameters**

112 of 412

**tual], [noexcept]**

<span id="page-111-2"></span>c*[\(RS\\_CRYPTO\\_02401,](#page-44-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Inheritance diagram for TrustedContainer:

out *providerId* An output buffer for the Provider's GUID.

<span id="page-111-1"></span>**9.11 TrustedContainer Interface Reference**

Note

Actual length of the Provider Name in chars.

This method doesn't change the capacity of the output buffer! But its size can be

<span id="page-111-0"></span>**9.10.3.3 virtual void getProviderId ( GUID\_t &** *providerId* **) const [pure vir-**

<span id="page-111-3"></span>**[SWS\_CRYPTO\_10513] Interface definition:** d Returns the Provider's Globally

TrustedContainer

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CustomDisposable

*[SecInvalidArgument](#page-123-3)* if (name != nullptr), but the

AUTOSAR AP Release 18-03

Collaboration diagram for TrustedContainer:

• using [ContentType](#page-113-6) = [CryptoObjectType](#page-88-7)

• virtual std::size\_t [capacity](#page-115-3) () const noexcept(true)=0

• virtual bool [isObjectSession](#page-115-5) () const noexcept(true)=0

• virtual std::size\_t [objectSize](#page-116-5) () const noexcept(true)=0

• virtual bool [isObjectExportable](#page-116-4) () const noexcept(true)=0

• virtual [ContentType](#page-88-7) [typeRestriction](#page-116-3) () const noexcept(true)=0

• virtual [AllowedUsageFlags\\_t](#page-87-8) [allowedUsage](#page-117-2) () const noexcept(true)=0

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual bool [isVolatile](#page-115-4) () const noexcept(true)=0

**Public Types**

**Public Member Functions**

cept(true)=0

cept(true)=0

**Protected Member Functions**

113 of 412

• virtual ∼[TrustedContainer](#page-114-6) ()=default

TrustedContainer

• typedef std::unique\_ptr< [TrustedContainer,](#page-111-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-113-7)

• typedef std::unique\_ptr< const [TrustedContainer,](#page-111-2) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-113-8)

• virtual [ContentType](#page-88-7) [getObjectId](#page-114-5) [\(COUID](#page-102-4) ∗objectUid=nullptr) const noex-

• virtual [ContentType](#page-88-7) [getDependenceId](#page-114-7) [\(COUID](#page-102-4) ∗objectUid=nullptr) const noex-

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-113-5"></span>**[SWS\_CRYPTO\_10600] Interface definition:** d Formal interface of a Trusted Con-

Actual saving and loading should be implemented by internal methods known to

Each object should be uniquely identified by its type and Crypto Object Unique

This interface suppose that objects in the container are compressed i.e. have a

<span id="page-113-2"></span>**9.11.2.1 typedef std::unique\_ptr**<**TrustedContainer, CustomDeleter**> **uptr\_t**

<span id="page-113-7"></span>**[SWS\_CRYPTO\_10601] Interface definition:** d Unique smart pointer of the interface.

<span id="page-113-3"></span>**9.11.2.2 typedef std::unique\_ptr**<**const TrustedContainer, CustomDeleter**> **up-**

<span id="page-113-8"></span>**[SWS\_CRYPTO\_10602] Interface definition:** d Unique smart pointer of the constant

<span id="page-113-6"></span>**[SWS\_CRYPTO\_10603] Interface definition:** d Content Type of the Trusted Con-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Additional Inherited Members**

<span id="page-113-0"></span>**9.11.1 Detailed Description**

Identifier [\(COUID\)](#page-102-4).

<span id="page-113-1"></span>**9.11.2 Member Typedef Documentation**

<span id="page-113-4"></span>**9.11.2.3 using ContentType = CryptoObjectType**

c*[\(RS\\_CRYPTO\\_02004\)](#page-32-3)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**trc\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02004\)](#page-32-3)*

interface.

tainer.

114 of 412

Note

tainer is used for saving and loading of security objects.

a trusted pair of Crypto Provider and Storage Provider.

minimal size optimized for saving or transferring.

AUTOSAR AP Release 18-03

<span id="page-114-0"></span>**9.11.3 Constructor & Destructor Documentation**

<span id="page-114-2"></span>**9.11.4 Member Function Documentation**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

stored to this trusted container.

**Parameters**

Returns

**Parameters**

115 of 412

by all zeros.

c*[\(RS\\_CRYPTO\\_02004\)](#page-32-3)*

Note

<span id="page-114-6"></span>**[SWS\_CRYPTO\_10610] Interface definition:** d Destructor.

**const [pure virtual], [noexcept]**

stored in the container.

**) const [pure virtual], [noexcept]**

which current object depends.

from which current object (in the container) depends.

Type of the content stored in the container.

<span id="page-114-1"></span>**9.11.3.1 virtual** ∼**TrustedContainer ( ) [protected], [virtual], [default]**

<span id="page-114-3"></span>**9.11.4.1 virtual ContentType getObjectId ( COUID** ∗ *objectUid =* **nullptr )**

<span id="page-114-5"></span>**[SWS\_CRYPTO\_10611] Interface definition:** d Returns [COUID](#page-102-4) and type of an object

out *objectUid* An optional pointer to buffer for getting [COUID](#page-102-4) of an object

If the container is empty then this method returns [ContentType::NONE.](#page-89-5)

<span id="page-114-4"></span>**9.11.4.2 virtual ContentType getDependenceId ( COUID** ∗ *objectUid =* **nullptr**

<span id="page-114-7"></span>**[SWS\_CRYPTO\_10612] Interface definition:** d Returns [COUID](#page-102-4) and type of an object

out *objectUid* An optional pointer to buffer for getting [COUID](#page-102-4) an object from

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

If (objectUid != nullptr), but the container is empty then the objectUid will be filled

AUTOSAR AP Release 18-03

Type of an object from which current one depends or [ContentType::NONE](#page-89-5) if it

If the object doesn't depend from (or refer to) another object then the objectId will

<span id="page-115-0"></span>**9.11.4.3 virtual std::size\_t capacity ( ) const [pure virtual], [noexcept]**

<span id="page-115-3"></span>**[SWS\_CRYPTO\_10613] Interface definition:** d Returns capacity of the trusted con-

<span id="page-115-1"></span>**9.11.4.4 virtual bool isVolatile ( ) const [pure virtual], [noexcept]**

A "session" object can be stored to a "volatile" container only!

<span id="page-115-4"></span>**[SWS\_CRYPTO\_10614] Interface definition:** d Returns volatility of the trusted con-

true if the container has a volatile nature (i.e. "temporary" or "in RAM") or false

A content of a "volatile" container will be destroyed together with the interface

<span id="page-115-2"></span>**9.11.4.5 virtual bool isObjectSession ( ) const [pure virtual], [noex-**

<span id="page-115-5"></span>**[SWS\_CRYPTO\_10615] Interface definition:** d Returns the "session" (or "tempo-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Returns

Note

tainer. Returns

tainer. Returns

Note

116 of 412

has no any dependencies.

Capacity of the trusted container (in bytes).

be filled by all zeros.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02110\)](#page-35-0)*

otherwise.

instance!

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

rary") attribute of an object stored to the container.

AUTOSAR AP Release 18-03

true if an object stored to the container has set the "session" attribute.

If a "volatile" container keeps a non-session object then it can be saved perma-

<span id="page-116-0"></span>**9.11.4.6 virtual bool isObjectExportable ( ) const [pure virtual], [noex-**

<span id="page-116-4"></span>**[SWS\_CRYPTO\_10616] Interface definition:** d Returns the "exportable" attribute of

true if an object stored to the container has set the "exportable" attribute.

The exportability of an object doesn't depend from the volatility of its container.

<span id="page-116-1"></span>**9.11.4.7 virtual std::size\_t objectSize ( ) const [pure virtual], [noex-**

<span id="page-116-5"></span>**[SWS\_CRYPTO\_10617] Interface definition:** d Returns size of an object stored to the

<span id="page-116-2"></span>**9.11.4.8 virtual ContentType typeRestriction ( ) const [pure virtual],**

<span id="page-116-3"></span>**[SWS\_CRYPTO\_10618] Interface definition:** d Returns content type restriction of this

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Size of an object stored to the trusted container (in bytes).

If the container is empty then this method returns 0.

A "session" object can be stored to a "volatile" container only!

Returns

Returns

Note

nently.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

trusted container.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

trusted container.

117 of 412

**[noexcept]**

Returns

Note

an object stored to the container.

Note

AUTOSAR AP Release 18-03

An object type of allowed content ([ContentType::NONE](#page-89-5) means without restric-

If a container has a type restriction different from [ContentType::NONE](#page-89-5) then

<span id="page-117-0"></span>**9.11.4.9 virtual AllowedUsageFlags\_t allowedUsage ( ) const [pure vir-**

<span id="page-117-2"></span>**[SWS\_CRYPTO\_10619] Interface definition:** d Returns actual allowed key/seed usage flags defined by the key slot prototype for this Actor (application) and current con-

Volatile containers don't have any prototyped restrictions, but can have restric-

A value returned by this method is bitwise AND of the common usage flags defined at run-time and the usage flags defined by the UserPermissions prototype

This method is especially useful for empty permanent prototyped containers!

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

only objects of the mentioned type can be saved to this container.

Volatile containers don't have any content type restrictions.

tions defined at run-time for a current instance of object.

c*[\(RS\\_CRYPTO\\_02004,](#page-32-3) [RS\\_CRYPTO\\_02110\)](#page-35-0)*

**tual], [noexcept]**

Allowed key/seed usage flags.

for current Actor (application).

<span id="page-117-1"></span>**9.12 UUID Struct Reference**

• [UUID](#page-118-10) (const [UUID](#page-117-3) &)=default

• [UUID](#page-117-3) & [operator=](#page-118-12) (const [UUID](#page-117-3) &)=default

• [UUID](#page-117-3) & [operator=](#page-118-13) [\(UUID](#page-117-3) &&)=delete

• [UUID](#page-118-11) [\(UUID](#page-117-3) &&)=delete

Returns

Note

tion).

tent of the container.

<span id="page-117-3"></span>c*[\(RS\\_CRYPTO\\_02008\)](#page-33-3)*

**Public Member Functions**

• [UUID](#page-118-8) ()

118 of 412

Returns

Note

AUTOSAR AP Release 18-03

<span id="page-118-9"></span>**[SWS\_CRYPTO\_10400] Interface definition:** d Definition of Universally Unique Iden-

<span id="page-118-8"></span>**[SWS\_CRYPTO\_10411] Interface definition:** d Default constructor (initializes the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

This definition is just an example and can be changed to any other. Actually only

<span id="page-118-0"></span>**9.12.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

identifier by zeros).

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

<span id="page-118-2"></span>**9.12.2.1 UUID ( ) [inline]**

<span id="page-118-10"></span>Default behavior of move and copy.

<span id="page-118-11"></span>Default behavior of move and copy.

<span id="page-118-12"></span>Default behavior of move and copy.

<span id="page-118-13"></span>Default behavior of move and copy.

119 of 412

<span id="page-118-4"></span>**9.12.2.3 UUID ( UUID && ) [delete]**

<span id="page-118-5"></span>**9.12.3 Member Function Documentation**

<span id="page-118-6"></span>**9.12.3.1 UUID& operator= ( const UUID & ) [default]**

<span id="page-118-7"></span>**9.12.3.2 UUID& operator= ( UUID && ) [delete]**

Note

tifier [\(UUID\)](#page-117-3) or Globally Unique Identifier (GUID) type.

its common length equal to 128 bit is principal!

<span id="page-118-1"></span>**9.12.2 Constructor & Destructor Documentation**

<span id="page-118-3"></span>**9.12.2.2 UUID ( const UUID & ) [default]**

AUTOSAR AP Release 18-03

<span id="page-119-0"></span>**9.12.4 Member Data Documentation**

<span id="page-119-1"></span>**9.12.4.1 std::uint64\_t qwordMS**

<span id="page-119-2"></span>**9.12.4.2 std::uint64\_t qwordLS**

<span id="page-119-3"></span>**9.13 SecAccessViolation Interface Reference**

SecAccessViolation

SecRuntimeError

runtime\_error SecErrorInfo

KeysAccessViolation

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Inheritance diagram for SecAccessViolation:

Most significant QWORD.

<span id="page-119-4"></span>Less significant QWORD.

120 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for SecAccessViolation:

**Additional Inherited Members**

<span id="page-120-0"></span>**9.13.1 Detailed Description**

<span id="page-120-1"></span>**9.14 SecErrorInfo Interface Reference**

CryptoBadAlloc

SecInvalidArgument

SecLogicError

SecRuntimeError

X509BadAlloc

Inheritance diagram for SecErrorInfo:

SecErrorInfo

Violation exception.

121 of 412

<span id="page-120-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

SecAccessViolation

<span id="page-120-2"></span>**[SWS\_CRYPTO\_19600] Interface definition:** d An interface of the Security Access

CryptoInvalidArgument

X509InvalidArgument

CryptoLogicError

X509LogicError

CryptoUnsupported

CryptoUsageViolation

KeysAccessViolation

X509Unsupported

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoRuntimeError

SecAccessViolation

X509RuntimeError

— AUTOSAR CONFIDENTIAL —

SecRuntimeError

runtime\_error SecErrorInfo

AUTOSAR AP Release 18-03

**Public Types**

• typedef std::uint32\_t [ErrorCode\\_t](#page-121-6)

• virtual ∼[SecErrorInfo](#page-121-7) ()=default

• static const [ErrorCode\\_t](#page-121-6) [NO\\_ERROR](#page-123-4) = 0

• virtual [ErrorDomain](#page-89-3) [errorDomain](#page-122-4) () const noexcept(true)=0

• virtual [ErrorCode\\_t](#page-121-6) [generalErrorCode](#page-122-5) () const noexcept(true)=0 • virtual [ErrorCode\\_t](#page-121-6) [extendedErrorCode](#page-122-6) () const noexcept(true)=0

<span id="page-121-5"></span>**[SWS\_CRYPTO\_19100] Interface definition:** d A basic interface for all classes that

<span id="page-121-6"></span>**[SWS\_CRYPTO\_19101] Interface definition:** d Unified Error Code type definition.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Public Member Functions**

**Static Public Attributes**

<span id="page-121-0"></span>**9.14.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

122 of 412

can report details about their error state.

<span id="page-121-1"></span>**9.14.2 Member Typedef Documentation**

<span id="page-121-2"></span>**9.14.2.1 typedef std::uint32\_t ErrorCode\_t**

<span id="page-121-3"></span>**9.14.3 Constructor & Destructor Documentation**

<span id="page-121-4"></span>**9.14.3.1 virtual** ∼**SecErrorInfo ( ) [virtual], [default]**

<span id="page-121-7"></span>**[SWS\_CRYPTO\_19110] Interface definition:** d Destructor.

AUTOSAR AP Release 18-03

<span id="page-122-0"></span>**9.14.4 Member Function Documentation**

Error Domain of this exception.

General Error Code of this exception.

It can be a code of a top-level error.

Extended error code of this exception.

**[noexcept]**

**[noexcept]**

**[noexcept]**

c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

Returns

Returns

Returns

123 of 412

Note

<span id="page-122-1"></span>**9.14.4.1 virtual ErrorDomain errorDomain ( ) const [pure virtual],**

<span id="page-122-2"></span>**9.14.4.2 virtual ErrorCode\_t generalErrorCode ( ) const [pure virtual],**

<span id="page-122-3"></span>**9.14.4.3 virtual ErrorCode\_t extendedErrorCode ( ) const [pure virtual],**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-122-6"></span>**[SWS\_CRYPTO\_19113] Interface definition:** d Returns an extended error code.

<span id="page-122-5"></span>**[SWS\_CRYPTO\_19112] Interface definition:** d Returns a general error code.

<span id="page-122-4"></span>**[SWS\_CRYPTO\_19111] Interface definition:** d Returns a domain of this error .

AUTOSAR AP Release 18-03

Note

c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

It can be a code of a low-level error.

<span id="page-123-1"></span>**9.14.5.1 const ErrorCode\_t NO\_ERROR = 0 [static]**

<span id="page-123-2"></span>**9.15 SecInvalidArgument Interface Reference**

SecInvalidArgument

invalid\_argument SecErrorInfo

CryptoInvalidArgument X509InvalidArgument

SecInvalidArgument

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

invalid\_argument SecErrorInfo

<span id="page-123-4"></span>The zero value is reserved for the "No Error" state.

Inheritance diagram for SecInvalidArgument:

Collaboration diagram for SecInvalidArgument:

124 of 412

<span id="page-123-0"></span>**9.14.5 Member Data Documentation**

<span id="page-123-3"></span>AUTOSAR AP Release 18-03

<span id="page-124-2"></span>**[SWS\_CRYPTO\_19700] Interface definition:** d An interface of the Security Invalid

SecLogicError

logic\_error SecErrorInfo

CryptoLogicError X509LogicError

SecLogicError

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

logic\_error SecErrorInfo

**Additional Inherited Members**

<span id="page-124-0"></span>**9.15.1 Detailed Description**

<span id="page-124-1"></span>**9.16 SecLogicError Interface Reference**

Inheritance diagram for SecLogicError:

Collaboration diagram for SecLogicError:

125 of 412

Argument exception

<span id="page-124-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

AUTOSAR AP Release 18-03

<span id="page-125-2"></span>**[SWS\_CRYPTO\_19800] Interface definition:** d A common interface for all Security

SecRuntimeError

runtime\_error SecErrorInfo

CryptoRuntimeError SecAccessViolation X509RuntimeError

CryptoUnsupported CryptoUsageViolation KeysAccessViolation X509Unsupported

SecRuntimeError

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

runtime\_error SecErrorInfo

**Additional Inherited Members**

<span id="page-125-0"></span>**9.16.1 Detailed Description**

<span id="page-125-1"></span>**9.17 SecRuntimeError Interface Reference**

Inheritance diagram for SecRuntimeError:

Collaboration diagram for SecRuntimeError:

126 of 412

Logic Error exceptions

<span id="page-125-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

AUTOSAR AP Release 18-03

<span id="page-126-2"></span>**[SWS\_CRYPTO\_19900] Interface definition:** d A common interface for all Security

AuthStreamCipherCtx

— AUTOSAR CONFIDENTIAL —

BufferedDigest

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

StreamCipherCtx

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-126-1"></span>**9.18 AuthStreamCipherCtx Interface Reference**

Inheritance diagram for AuthStreamCipherCtx:

**Additional Inherited Members**

<span id="page-126-0"></span>**9.17.1 Detailed Description**

Runtime Error exceptions

<span id="page-126-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

127 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for AuthStreamCipherCtx:

AuthStreamCipherCtx

• typedef std::unique\_ptr< [AuthStreamCipherCtx,](#page-126-3) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-128-7)

• virtual std::uint64\_t [getMaxAssociatedDataSize](#page-128-6) () const noexcept(true)=0

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BufferedDigest

StreamCipherCtx

**Public Types**

128 of 412

**Public Member Functions**

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-128-5"></span>**[SWS\_CRYPTO\_20100] Interface definition:** d Generalized Authenticated Stream Ci-

<span id="page-128-2"></span>**9.18.2.1 typedef std::unique\_ptr**<**AuthStreamCipherCtx, CustomDeleter**>

<span id="page-128-7"></span>**[SWS\_CRYPTO\_20101] Interface definition:** d Unique smart pointer of the interface.

<span id="page-128-4"></span>**9.18.3.1 virtual std::uint64\_t getMaxAssociatedDataSize ( ) const [pure**

<span id="page-128-6"></span>**[SWS\_CRYPTO\_20110] Interface definition:** d Gets maximal supported size of as-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Maximal supported size of associated public data in bytes.

**Additional Inherited Members**

<span id="page-128-0"></span>**9.18.1 Detailed Description**

<span id="page-128-1"></span>**9.18.2 Member Typedef Documentation**

<span id="page-128-3"></span>**9.18.3 Member Function Documentation**

**virtual], [noexcept]**

pher Context interface.

c*[\(RS\\_CRYPTO\\_02207\)](#page-38-0)*

**uptr\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

sociated public data.

<span id="page-128-8"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Returns

129 of 412

AUTOSAR AP Release 18-03

DecryptPrivateCtx

EncryptPublicCtx

MsgRecoveryPublicCtx

SigEncodePrivateCtx

SymmetricBlockCipherCtx

• virtual std::size\_t [maxInputSize](#page-132-2) (bool suppressPadding=false) const noex-

• virtual std::size\_t [maxOutputSize](#page-132-3) (bool suppressPadding=false) const noex-

• virtual std::size\_t [processBlock](#page-133-1) [\(WritableMemRegion](#page-88-10) out, [ReadOnlyMemRegion](#page-88-11)

void [processBlock](#page-134-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &out, [ReadOnlyMemRegion](#page-88-11) in,

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-129-0"></span>**9.19 BlockCryptor Interface Reference**

BlockCryptor

• virtual bool [isEncryption](#page-130-7) () const noexcept(true)=0

in, bool suppressPadding=false) const noexcept(false)=0

bool suppressPadding=false) const noexcept(false)

• bool [isMaxInputOnly](#page-130-8) () const noexcept(true) • bool [isMaxOutputOnly](#page-131-1) () const noexcept(true)

Inheritance diagram for BlockCryptor:

**Public Member Functions**

cept(true)=0

cept(true)=0

• template<typename Alloc >

**Protected Member Functions**

130 of 412

• virtual ∼[BlockCryptor](#page-130-9) ()=default

AUTOSAR AP Release 18-03

<span id="page-130-6"></span>**[SWS\_CRYPTO\_20200] Interface definition:** d General interface for stateless en-

The Block Cryptor context should include a defenition of a padding scheme ap-

Use non-default value of argument suppressPadding only if you know exactly

<span id="page-130-2"></span>**9.19.2.1 virtual** ∼**BlockCryptor ( ) [protected], [virtual], [default]**

<span id="page-130-4"></span>**9.19.3.1 virtual bool isEncryption ( ) const [pure virtual], [noexcept]**

<span id="page-130-7"></span>**[SWS\_CRYPTO\_20211] Interface definition:** d Returns target transformation of the

<span id="page-130-8"></span>**[SWS\_CRYPTO\_20212] Interface definition:** d Indicates that the currently configured

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

true if the Block Cryptor context is configured for encryption and false for

<span id="page-130-9"></span>**[SWS\_CRYPTO\_20210] Interface definition:** d Virtual destructor.

<span id="page-130-5"></span>**9.19.3.2 bool isMaxInputOnly ( ) const [inline], [noexcept]**

transformation accepts only complete blocks of input data.

<span id="page-130-0"></span>**9.19.1 Detailed Description**

plicable by default.

what you are doing!

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

decryption.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Returns

131 of 412

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02202\)](#page-37-0)*

<span id="page-130-3"></span>**9.19.3 Member Function Documentation**

current configuration of the Block Cryptor context.

<span id="page-130-1"></span>**9.19.2 Constructor & Destructor Documentation**

Note

cryption / decryption of a single data block with padding.

AUTOSAR AP Release 18-03

true if only the maximum size of input data is required by the transformation.

isMaxInputOnly isEncryption

<span id="page-131-1"></span>**[SWS\_CRYPTO\_20213] Interface definition:** d Indicates that the currently configured

— AUTOSAR CONFIDENTIAL —

true if only the maximum size of output data can be produced by the transfor-

isEncryption

maxInputSize

maxOutputSize

processBlock

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-131-0"></span>**9.19.3.3 bool isMaxOutputOnly ( ) const [inline], [noexcept]**

transformation can produce only complete blocks of output data.

isMaxOutputOnly

Returns

Returns

132 of 412

mation.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Here is the call graph for this function:

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Here is the call graph for this function:

AUTOSAR AP Release 18-03

<span id="page-132-0"></span>**9.19.3.4 virtual std::size\_t maxInputSize ( bool** *suppressPadding =* **false )**

<span id="page-132-2"></span>**[SWS\_CRYPTO\_20214] Interface definition:** d Returns maximum expected size of

in *suppressPadding* If true then the method calculates the size for the case

If [\(isEncryption\(\)](#page-130-7) == false) then a value returned by this method is independent from the suppressPadding argument and will be equal to the block

<span id="page-132-1"></span>**9.19.3.5 virtual std::size\_t maxOutputSize ( bool** *suppressPadding =* **false )**

<span id="page-132-3"></span>**[SWS\_CRYPTO\_20215] Interface definition:** d Returns maximum possible size of

in *suppressPadding* If true then the method calculates the size for the case

— AUTOSAR CONFIDENTIAL —

when whole space of the plain data block is used for a

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

when whole space of the plain data block is used for a

**const [pure virtual], [noexcept]**

payload only.

Maximum size of the input data block in bytes.

**const [pure virtual], [noexcept]**

payload only.

Maximum size of the output data block in bytes.

the input data block.

**Parameters**

Returns

size.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

the output data block.

**Parameters**

Returns

133 of 412

Note

AUTOSAR AP Release 18-03

If [\(isEncryption\(\)](#page-130-7) == true) then a value returned by this method is independent from the suppressPadding argument and will be equal to the block

<span id="page-133-0"></span>**9.19.3.6 virtual std::size\_t processBlock ( WritableMemRegion** *out,* **ReadOnly-**

<span id="page-133-1"></span>**[SWS\_CRYPTO\_20216] Interface definition:** d Process (encrypt / decrypt) an input

in *suppressPadding* If true then the method doesn't apply the padding, but

Actual size of output data (it always <= out.size()) or 0 if the input data block

Encryption with (suppressPadding == true) expects that: in.size() == maxInputSize(true) && out.size() >= maxOutputSize(true). Encryption with (suppressPadding == false) expects that: in.size() <= maxInputSize(false) && in.size() > 0 && out.size() >=

Decryption expects that: in.size() == [maxInputSize\(\)](#page-132-2) &&

The case (out.size() < [maxOutputSize\(\)\)](#page-132-3) should be used with caution,

In case of (suppressPadding == true) the actual size of plain text should

value.

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if the mentioned above rules about in/out

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

sizes are violated or the out.size() is

not enough to store the result.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out.size() >= maxOutputSize(suppressPadding).

only if you are strictly certain about the size of the output data!

be equal to full size of the plain data block (defined by the algorithm)!

**MemRegion** *in,* **bool** *suppressPadding =* **false ) const [pure vir-**

the payload should fill the whole block of the plain data.

Note

size.

**Parameters**

Returns

Note

**Exceptions**

134 of 412

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**tual], [noexcept]**

block according to the cryptor configuration.

out *out* An output buffer. in *in* An input data block.

has incorrect content.

maxOutputSize(false).

AUTOSAR AP Release 18-03

<span id="page-134-0"></span>**9.19.3.7 void processBlock ( std::vector**< **byte\_t, Alloc** > **&** *out,* **ReadOnly-**

<span id="page-134-1"></span>**[SWS\_CRYPTO\_20217] Interface definition:** d Process (encrypt / decrypt) an input

in *suppressPadding* If true then the method doesn't apply the padding, but

This method sets the size of the output container according to actually saved

Encryption with (suppressPadding == true) expects that: in.size()

Encryption with (suppressPadding == false) expects that: in.size() <= maxInputSize(false) && in.size() > 0 && out.capacity()

Decryption expects that: in.size() == [maxInputSize\(\)](#page-132-2) &&

The case (out.capacity() < [maxOutputSize\(\)\)](#page-132-3) should be used with

In case of (suppressPadding == true) the actual size of plain text should

*[CryptoInvalidArgument](#page-146-6)* if the mentioned above rules about

value.

— AUTOSAR CONFIDENTIAL —

store the result. *[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

in/out sizes are violated or the

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out.capacity() is not enough to

== maxInputSize(true) && out.capacity() >= maxOutput-

out.capacity() >= maxOutputSize(suppressPadding).

caution, only if you are strictly certain about the size of the output data!

be equal to full size of the plain data block (defined by the algorithm)!

the payload should fill the whole block of the plain data.

**MemRegion** *in,* **bool** *suppressPadding =* **false ) const [inline],**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Template Parameters**

**Parameters**

Note

value!

**Exceptions**

135 of 412

Size(true).

**[noexcept]**

block according to the cryptor configuration.

*Alloc* Custom allocator type of the output container.

in *in* An input data block.

>= maxOutputSize(false).

out *out* A managed container for output block.

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Here is the call graph for this function:

<span id="page-135-1"></span><span id="page-135-0"></span>**9.20 BufferedDigest Interface Reference**

• virtual std::size\_t [digestSize](#page-136-7) () const noexcept(true)=0 • virtual std::size\_t [bufferSize](#page-136-8) () const noexcept(true)=0

• virtual void [update](#page-139-2) [\(byte\\_t](#page-88-9) in) noexcept(false)=0

Inheritance diagram for BufferedDigest:

**Public Member Functions**

const noexcept(false)=0

136 of 412

processBlock processBlock

BufferedDigest

AuthStreamCipherCtx HashFunctionCtx MessageAuthCodeCtx

• virtual void [start](#page-137-2) [\(ReadOnlyMemRegion](#page-88-11) ∗nonce=nullptr) noexcept(false)=0

• virtual [Signature::uptrc\\_t](#page-305-8) [finish](#page-139-3) (bool makeSignatureObject=false, [ReservedOb](#page-98-8)[jectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

• virtual std::size\_t [getDigest](#page-140-1) [\(WritableMemRegion](#page-88-10) output, std::size\_t offset=0)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual void [start](#page-137-3) (const [SecretSeed](#page-295-3) &nonce) noexcept(false)=0

• virtual void [update](#page-138-3) [\(ReadOnlyMemRegion](#page-88-11) in) noexcept(false)=0

• virtual void [update](#page-138-2) (const [KeyMaterial](#page-266-5) &in) noexcept(false)=0

AUTOSAR AP Release 18-03

void [getDigest](#page-141-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &output, std::size\_t offset=0) const

• virtual bool [compare](#page-142-1) [\(ReadOnlyMemRegion](#page-88-11) expected, std::size\_t offset=0) const

<span id="page-136-6"></span>**[SWS\_CRYPTO\_20300] Interface definition:** d General interface for buffered compu-

<span id="page-136-2"></span>**9.20.2.1 virtual** ∼**BufferedDigest ( ) [protected], [virtual], [default]**

<span id="page-136-4"></span>**9.20.3.1 virtual std::size\_t digestSize ( ) const [pure virtual], [noex-**

<span id="page-136-5"></span>**9.20.3.2 virtual std::size\_t bufferSize ( ) const [pure virtual], [noex-**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-136-8"></span>**[SWS\_CRYPTO\_20312] Interface definition:** d Getter of internal buffer size.

<span id="page-136-7"></span>**[SWS\_CRYPTO\_20311] Interface definition:** d Getter of the output digest size.

Size of the full output from this digest-function in bytes.

• template<typename Alloc >

noexcept(false)

noexcept(false)=0

**Protected Member Functions**

<span id="page-136-0"></span>**9.20.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**cept]**

Returns

137 of 412

tation of a digest (MAC/HMAC/hash)

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02205\)](#page-38-2)*

<span id="page-136-3"></span>**9.20.3 Member Function Documentation**

<span id="page-136-1"></span>**9.20.2 Constructor & Destructor Documentation**

<span id="page-136-9"></span>**[SWS\_CRYPTO\_20310] Interface definition:** d Destructor.

• virtual ∼[BufferedDigest](#page-136-9) ()=default

AUTOSAR AP Release 18-03

Returns

message.

**Parameters**

**Exceptions**

message.

**Parameters**

138 of 412

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**[noexcept]**

Note

Size of the internal buffer in bytes (or block size).

c*[\(RS\\_CRYPTO\\_02309,](#page-41-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**virtual], [noexcept]**

It is an informative method intended only for optimization of this interface usage.

<span id="page-137-0"></span>**9.20.3.3 virtual void start ( ReadOnlyMemRegion** ∗ *nonce =* **nullptr ) [pure**

<span id="page-137-2"></span>**[SWS\_CRYPTO\_20313] Interface definition:** d Start the digest calculation for a new

<span id="page-137-1"></span>**9.20.3.4 virtual void start ( const SecretSeed &** *nonce* **) [pure virtual],**

<span id="page-137-3"></span>**[SWS\_CRYPTO\_20314] Interface definition:** d Start the digest calculation for a new

— AUTOSAR CONFIDENTIAL —

in *nonce* A reference to nonce (or initialization vector) value.

*[CryptoInvalidArgument](#page-146-6)* if provided nonce has unsupported

initialization).

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

length (i.e. it is not enough for the

value (for keyed digest only).

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *nonce* An optional pointer to nonce (or initialization vector) value.

AUTOSAR AP Release 18-03

length (i.e. it is not enough for the

by the "allowed usage" restrictions of the

value (for keyed digest only).

provided [SecretSeed](#page-295-3) object.

*[CryptoInvalidArgument](#page-146-6)* if provided nonce has unsupported

initialization).

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

<span id="page-138-0"></span>**9.20.3.5 virtual void update ( const KeyMaterial &** *in* **) [pure virtual],**

<span id="page-138-2"></span>**[SWS\_CRYPTO\_20315] Interface definition:** d Update the digest calculation context

<span id="page-138-1"></span>**9.20.3.6 virtual void update ( ReadOnlyMemRegion** *in* **) [pure virtual],**

<span id="page-138-3"></span>**[SWS\_CRYPTO\_20316] Interface definition:** d Update the digest calculation context

— AUTOSAR CONFIDENTIAL —

in *in* A part of input message that should be processed.

in *in* A part of input message that should be processed.

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a call of the [start\(\)](#page-137-2) method.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Exceptions**

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**[noexcept]**

by a new part of the message.

**Parameters**

**Exceptions**

**Parameters**

139 of 412

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**[noexcept]**

by a new part of the message.

AUTOSAR AP Release 18-03

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a call of the [start\(\)](#page-137-2) method.

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a call of the [start\(\)](#page-137-2) method.

be used for this allocation or default marker, which

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-139-0"></span>**9.20.3.7 virtual void update ( byte\_t** *in* **) [pure virtual], [noexcept]**

in *in* A byte value that is a part of input message.

**[pure virtual], [noexcept]**

tionally produce the "signature" object.

This method is convenient for processing of constant tags.

<span id="page-139-2"></span>**[SWS\_CRYPTO\_20317] Interface definition:** d Update the digest calculation context

<span id="page-139-1"></span>**9.20.3.8 virtual Signature::uptrc\_t finish ( bool** *makeSignatureObject =* **false***,*

<span id="page-139-3"></span>**[SWS\_CRYPTO\_20318] Interface definition:** d Finish the digest calculation and op-

produce the signature object.

says to allocate on the heap.

— AUTOSAR CONFIDENTIAL —

in *makeSignatureObject* If this argument is true then the method will also

in *reservedIndex* An optional index of reserved Object slot that should

**ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP )**

**Exceptions**

**Parameters**

**Exceptions**

**Parameters**

140 of 412

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

Note

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

by a new part of the message.

AUTOSAR AP Release 18-03

Unique smart pointer to created signature object, if (makeSignatureObject

Only after call of this method the digest can be signed, verified, extracted or

If the signature object produced by a plain hash-function then the dependence [COUID](#page-102-4) of the "signature" should be set to [COUID](#page-102-4) of domain parameters used by this context, but the "hash algorithm ID" field of the "signature" should be set according to own algorithm ID (i.e. equal to [CryptoPrimi-](#page-157-6)

If the signature object produced by a keyed MAC/HMAC/AE/AEAD algorithm then the dependence [COUID](#page-102-4) of the "signature" should be set to [COUID](#page-102-4) of used symmetric key, but the "hash algorithm ID" field of the "signature" should be set to

*[CryptoLogicError](#page-147-3)* if the digest calculation was not initiated

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible. *[CryptoUsageViolation](#page-206-2)* if the buffered digest belongs to a

true).

<span id="page-140-0"></span>**9.20.3.9 virtual std::size\_t getDigest ( WritableMemRegion** *output,* **std::size\_t**

<span id="page-140-1"></span>**[SWS\_CRYPTO\_20319] Interface definition:** d Gets requested part of calculated di-

out *output* An output buffer for storing the requested digest fragment (or fully).

— AUTOSAR CONFIDENTIAL —

*offset =* **0 ) const [pure virtual], [noexcept]**

by a call of the [start\(\)](#page-137-2) method.

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

MAC/HMAC context initialized by a key without ALLOW\_SIGNATURE permission,

but (makeSignatureObject ==

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

== true) or nullptr if (makeSignatureObject == false).

Returns

Note

**Exceptions**

compared!

ALGID\_NONE (0).

[tiveId::getPrimitiveId\(\)](#page-157-6)).

c*[\(RS\\_CRYPTO\\_02302,](#page-39-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

gest to existing memory buffer.

**Parameters**

141 of 412

AUTOSAR AP Release 18-03

in *offset* Position of first byte of digest that should be placed to the output

output.size() and denoted below as return\_size).

its part can be extracted again or verified.

Number of digest bytes really stored to the output buffer (they are always <=

Entire digest value is kept in the context up to next call [start\(\)](#page-137-2), therefore any

else return\_size = min(output.size(), (full\_digest\_size -

*[CryptoUsageViolation](#page-206-2)* if the buffered digest is part of

<span id="page-141-0"></span>**9.20.3.10 void getDigest ( std::vector**< **byte\_t, Alloc** > **&** *output,* **std::size\_t**

<span id="page-141-1"></span>**[SWS\_CRYPTO\_20320] Interface definition:** d Gets requested part of calculated di-

out *output* A managed container for storing the requested digest fragment (or

in *offset* Position of first byte of digest that should be placed to the output

— AUTOSAR CONFIDENTIAL —

*offset =* **0 ) const [inline], [noexcept]**

*[CryptoLogicError](#page-147-3)* if the digest calculation was not finished

by a call of the [finish\(\)](#page-139-3) method.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

MAC/HMAC context initialized by a key without ALLOW\_SIGNATURE permission.

If (full\_digest\_size <= offset) then return\_size = 0 bytes;

buffer.

offset)) bytes.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Template Parameters**

**Parameters**

142 of 412

gest to pre-reserved managed container.

fully).

buffer.

*Alloc* Custom allocator type of the output container.

Returns

Note

**Exceptions**

AUTOSAR AP Release 18-03

This method sets the size of the output container according to actually saved

Entire digest value is kept in the context up to next call [start\(\)](#page-137-2), therefore any

else return\_size = min(output.capacity(), (full\_digest\_size

*[CryptoUsageViolation](#page-206-2)* if the buffered digest is part of

*[CryptoLogicError](#page-147-3)* if the digest calculation was not finished

getDigest

compare

<span id="page-142-0"></span>**9.20.3.11 virtual bool compare ( ReadOnlyMemRegion** *expected,* **std::size\_t**

<span id="page-142-1"></span>**[SWS\_CRYPTO\_20321] Interface definition:** d Compares calculated digest against

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*offset =* **0 ) const [pure virtual], [noexcept]**

in *expected* A memory region containing an expected digest value.

in *offset* Position of first byte in calculated digest for the comparison

by a call of the [finish\(\)](#page-139-3) method.

MAC/HMAC context initialized by a key without ALLOW\_SIGNATURE permission.

If (full\_digest\_size <= offset) then return\_size = 0 bytes;

Note

value.

**Exceptions**

- offset)) bytes.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

an expected value.

starting.

**Parameters**

143 of 412

Here is the call graph for this function:

getDigest

its part can be extracted again or verified.

AUTOSAR AP Release 18-03

true if the expected bytes sequence is identical to first bytes of calculated digest.

Entire digest value is kept in the context up to next call [start\(\)](#page-137-2), therefore any

If (full\_digest\_size <= offset) || (expected.size() == 0) then

else comparison\_size = min(expected.size(),

*[CryptoRuntimeError](#page-203-2)* if the buffered digest is part of

CryptoBadAlloc

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

bad\_alloc SecErrorInfo

*[CryptoLogicError](#page-147-3)* if the digest calculation was not finished

the brute-force attack).

by a call of the [finish\(\)](#page-139-3) method.

MAC/HMAC context initialized by a key without ALLOW\_SIGNATURE permission, but actual size of requested digest is less than 8 bytes (it is a protection from

its part can be verified again or extracted.

(full\_digest\_size - offset)) bytes.

<span id="page-143-0"></span>**9.21 CryptoBadAlloc Interface Reference**

Inheritance diagram for CryptoBadAlloc:

Returns

**Exceptions**

144 of 412

return false;

<span id="page-143-1"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

Note

AUTOSAR AP Release 18-03

Collaboration diagram for CryptoBadAlloc:

**Additional Inherited Members**

<span id="page-144-0"></span>**9.21.1 Detailed Description**

<span id="page-144-1"></span>**9.22 CryptoContext Interface Reference**

CryptoContext

HashFunctionCtx KeyDeriveFuncCtx KeyedContext

PrivateKeyContext

DecryptPrivateCtx KeyAgreePrivateCtx KeyDecapsulatePrivateCtx SigEncodePrivateCtx SignPrivateCtx X509RequestSignerCtx EncryptPublicCtx KeyEncapsulatePublicCtx MsgRecoveryPublicCtx VerifyPublicCtx KeyDiversifierCtx MessageAuthCodeCtx RandomGeneratorCtx StreamCipherCtx SymmetricBlockCipherCtx SymmetricKeyWrapCtx

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AuthStreamCipherCtx

PublicKeyContext

SymmetricKeyContext

— AUTOSAR CONFIDENTIAL —

Inheritance diagram for CryptoContext:

CustomDisposable CryptoPrimitiveId

cation exception

145 of 412

<span id="page-144-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

CryptoBadAlloc

<span id="page-144-2"></span>**[SWS\_CRYPTO\_29400] Interface definition:** d An interface for the Crypto Bad Allo-

bad\_alloc SecErrorInfo

AUTOSAR AP Release 18-03

Collaboration diagram for CryptoContext:

**Public Member Functions**

cept(false)=0

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

initialization by a key value.

146 of 412

**Additional Inherited Members**

<span id="page-145-0"></span>**9.22.1 Detailed Description**

CryptoContext

• virtual void [setParameters](#page-146-3) [\(DomainParameters::sptrc\\_t](#page-212-11) parameters) noex-

<span id="page-145-4"></span>**[SWS\_CRYPTO\_20400] Interface definition:** d A common interface of a mutable

<span id="page-145-2"></span>**9.22.2.1 virtual bool isKeyedContext ( ) const [pure virtual], [noexcept]**

<span id="page-145-3"></span>**[SWS\_CRYPTO\_20411] Interface definition:** d Checks if the crypto context requires

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

cryptographic context, i.e. that is not binded to a single crypto object.

• virtual bool [isKeyedContext](#page-145-3) () const noexcept(true)=0

• virtual bool [isInitialized](#page-146-4) () const noexcept(true)=0

• virtual void [clear](#page-146-5) () noexcept(true)=0

<span id="page-145-1"></span>**9.22.2 Member Function Documentation**

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

true if the crypto context requires initialization by a key value.

true if the crypto context is already initialized and ready to use.

<span id="page-146-1"></span>**9.22.2.3 virtual void clear ( ) [pure virtual], [noexcept]**

tions (from key material and/or temporary data).

tions (from key material and/or temporary data).

**[pure virtual], [noexcept]**

<span id="page-146-0"></span>**9.22.2.2 virtual bool isInitialized ( ) const [pure virtual], [noexcept]**

<span id="page-146-4"></span>**[SWS\_CRYPTO\_20412] Interface definition:** d Checks if the crypto context is already initialized (by all required values, incl.: domain parameters, key value, IV/seed, etc.)

<span id="page-146-5"></span>**[SWS\_CRYPTO\_20413] Interface definition:** d Clear context after previous calcula-

<span id="page-146-2"></span>**9.22.2.4 virtual void setParameters ( DomainParameters::sptrc\_t** *parameters* **)**

<span id="page-146-3"></span>**[SWS\_CRYPTO\_20414] Interface definition:** d Clear context after previous calcula-

*[CryptoRuntimeError](#page-203-2)* if provided parameters are not

— AUTOSAR CONFIDENTIAL —

context (algorithm).

applicable to current cryptographic

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *parameters* Shared pointer to "domain parameters" applicable for this cryptographic context (algorithm).

Returns

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

and ready to use.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Parameters**

**Exceptions**

147 of 412

<span id="page-146-6"></span>c*[\(RS\\_CRYPTO\\_02108\)](#page-35-3)*

Returns

AUTOSAR AP Release 18-03

<span id="page-147-0"></span>**9.23 CryptoInvalidArgument Interface Reference**

CryptoInvalidArgument

CryptoInvalidArgument

<span id="page-147-2"></span>**[SWS\_CRYPTO\_29500] Interface definition:** d An interface of the Crypto Invalid Ar-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecInvalidArgument

invalid\_argument SecErrorInfo

SecInvalidArgument

invalid\_argument SecErrorInfo

Inheritance diagram for CryptoInvalidArgument:

Collaboration diagram for CryptoInvalidArgument:

**Additional Inherited Members**

<span id="page-147-1"></span>**9.23.1 Detailed Description**

gument exception

148 of 412

<span id="page-147-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

AUTOSAR AP Release 18-03

<span id="page-148-0"></span>**9.24 CryptoLogicError Interface Reference**

CryptoLogicError

CryptoLogicError

<span id="page-148-2"></span>**[SWS\_CRYPTO\_29600] Interface definition:** d A common interface for all Crypto

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecLogicError

logic\_error SecErrorInfo

SecLogicError

logic\_error SecErrorInfo

Inheritance diagram for CryptoLogicError:

Collaboration diagram for CryptoLogicError:

**Additional Inherited Members**

<span id="page-148-1"></span>**9.24.1 Detailed Description**

Logic Error exceptions

<span id="page-148-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

149 of 412

AUTOSAR AP Release 18-03

<span id="page-149-0"></span>**9.25 CryptoObject Interface Reference**

PrivateKey PublicKey SymmetricKey

CryptoObject

CryptoPrimitiveId

CustomDisposable

DomainParameters Key PasswordHash SecretSeed Signature X509CertRequest

CryptoObject

• typedef std::unique\_ptr< [CryptoObject,](#page-148-3) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-150-5)

• typedef std::unique\_ptr< const [CryptoObject,](#page-148-3) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-150-6)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for CryptoObject:

Collaboration diagram for CryptoObject:

• using [Type](#page-151-7) = [CryptoObjectType](#page-88-7)

**Public Types**

150 of 412

AUTOSAR AP Release 18-03

**Public Member Functions**

**Additional Inherited Members**

<span id="page-150-0"></span>**9.25.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

interface.

151 of 412

Note

• virtual [Type](#page-88-7) [getObjectType](#page-151-8) () const noexcept(true)=0

• virtual bool [isSession](#page-151-5) () const noexcept(true)=0

tograhic objects recognizable by the Crypto Provider.

<span id="page-150-1"></span>**9.25.2 Member Typedef Documentation**

• virtual bool [isExportable](#page-151-6) () const noexcept(true)=0

• virtual std::size\_t [storageSize](#page-153-3) () const noexcept(true)=0

object loadable to a temporary transformation context.

<span id="page-150-2"></span>**9.25.2.1 typedef std::unique\_ptr**<**CryptoObject, CustomDeleter**> **uptr\_t**

<span id="page-150-5"></span>**[SWS\_CRYPTO\_20501] Interface definition:** d Unique smart pointer of the interface.

<span id="page-150-3"></span>**9.25.2.2 typedef std::unique\_ptr**<**const CryptoObject, CustomDeleter**> **uptrc\_t**

<span id="page-150-6"></span>**[SWS\_CRYPTO\_20502] Interface definition:** d Unique smart pointer of the constant

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual bool [getObjectId](#page-152-2) [\(COUID](#page-102-4) ∗objectId=nullptr) const noexcept(true)=0

• virtual void [save](#page-153-2) [\(TrustedContainer](#page-111-2) &container) const noexcept(false)=0

<span id="page-150-4"></span>**[SWS\_CRYPTO\_20500] Interface definition:** d A common interface for all cryp-

This interface (or any its derivative) represents a non-mutable (after completion)

• virtual [Type](#page-88-7) [hasDependence](#page-152-3) [\(COUID](#page-102-4) ∗objectId=nullptr) const noexcept(true)=0

AUTOSAR AP Release 18-03

<span id="page-151-0"></span>**9.25.2.3 using Type = CryptoObjectType**

<span id="page-151-1"></span>**9.25.3 Member Function Documentation**

One of object types except [Type::UNKNOWN](#page-89-6).

objects.

Returns

Returns

Note

only).

stance!

the object.

Returns

152 of 412

c*[\(RS\\_CRYPTO\\_02003\)](#page-32-5)*

environment of the Crypto Provider).

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

rary") attribute of the object.

<span id="page-151-7"></span>**[SWS\_CRYPTO\_20503] Interface definition:** d Enumeration of all types of crypto

<span id="page-151-2"></span>**9.25.3.1 virtual Type getObjectType ( ) const [pure virtual], [noexcept]**

<span id="page-151-8"></span>**[SWS\_CRYPTO\_20511] Interface definition:** d Returns the type of this object.

<span id="page-151-3"></span>**9.25.3.2 virtual bool isSession ( ) const [pure virtual], [noexcept]**

A temporary object cannot be saved to a non-volatile trusted container!

<span id="page-151-5"></span>**[SWS\_CRYPTO\_20512] Interface definition:** d Returns the "session" (or "tempo-

true if the object is temporay (i.e. its life time is limited by the current session

A temporary object will be securely destroyed together with this interface in-

A non-session object must have an assigned [COUID](#page-102-4) (see [getObjectId\(\)](#page-152-2)).

<span id="page-151-4"></span>**9.25.3.3 virtual bool isExportable ( ) const [pure virtual], [noexcept]**

<span id="page-151-6"></span>**[SWS\_CRYPTO\_20513] Interface definition:** d Returns the "exportable" attribute of

— AUTOSAR CONFIDENTIAL —

true if the object is exportable (i.e. if it can be exported outside the trusted

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

An exportable object must have an assigned [COUID](#page-102-4) (see [getObjectId\(\)](#page-152-2)).

<span id="page-152-0"></span>**9.25.3.4 virtual bool getObjectId ( COUID** ∗ *objectId =* **nullptr ) const [pure**

<span id="page-152-2"></span>**[SWS\_CRYPTO\_20514] Interface definition:** d Returns the object's UID if it is as-

An object that has no an assigned [COUID](#page-102-4) cannot be (securely) serialized / ex-

An object should not have a [COUID](#page-102-4) if it is session and non-exportable simultaneously or if it is incomplete yet (last is applicable for domain parameters only). A few related objects of different types can share a single [COUID](#page-102-4) (e.g. private and public keys), but a combination of [COUID](#page-102-4) and object type must be unique

<span id="page-152-1"></span>**9.25.3.5 virtual Type hasDependence ( COUID** ∗ *objectId =* **nullptr ) const**

<span id="page-152-3"></span>**[SWS\_CRYPTO\_20515] Interface definition:** d Returns an identifier of an object from

Target object type for existing dependence or [Type::UNKNOWN](#page-89-6) if the current ob-

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

out *objectId* Optional pointer to a buffer for the target object UID.

out *objectId* Optional pointer to a buffer for the object's UID saving.

Note

c*[\(RS\\_CRYPTO\\_02113\)](#page-36-3)*

**virtual], [noexcept]**

true if the object has assigned [COUID.](#page-102-4)

ported or saved to a non-volatile container.

**[pure virtual], [noexcept]**

ject doesn't depend from any other one.

Implemented in [Key.](#page-225-1)

signed to the object.

always!

**Parameters**

Returns

153 of 412

c*[\(RS\\_CRYPTO\\_02005\)](#page-32-4)*

which depends the current one.

**Parameters**

Returns

Note

AUTOSAR AP Release 18-03

If (objectId != nullptr) but the current object has no dependence from

For signatures objects this method **must** return a reference to correspondent

For keys objects this method should return a reference to domain parameters. For domain parameters object this method (optionally) can return a reference to

<span id="page-153-0"></span>**9.25.3.6 virtual std::size\_t storageSize ( ) const [pure virtual], [noex-**

<span id="page-153-3"></span>**[SWS\_CRYPTO\_20516] Interface definition:** d Returns a storage size of the object.

<span id="page-153-1"></span>**9.25.3.7 virtual void save ( TrustedContainer &** *container* **) const [pure vir-**

<span id="page-153-2"></span>**[SWS\_CRYPTO\_20517] Interface definition:** d Saves itself to provided trusted con-

An object can be saved to a container only if the container is empty and has

The save operation is allowed to an empty container only, i.e. any updates of

Only a non-session/non-temporary and completed object (i.e. that have a

Only a single instance of an object is allowed in the persistent storage! Any object

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

is uniquely identified by the combination of its [COUID](#page-102-4) and type.

other one then the objectId should be filled by zeros.

another domain parameters required for this one.

Size in bytes of the objects required for its storage.

signature verification public key!

**tual], [noexcept]**

in *container* A target trusted container.

c*[\(RS\\_CRYPTO\\_02005\)](#page-32-4)*

**cept]**

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

enough capacity.

objects are prohibited!

[COUID\)](#page-102-4) can be saved!

Note

Returns

tainer.

Note

154 of 412

**Parameters**

AUTOSAR AP Release 18-03

• the target container is not empty; • an object with same [COUID](#page-102-4) and type already exists in the [Key](#page-220-5) Storage (if the container is

• an object is "session", but the

satisfy the slot restrictions.

DecryptPrivateCtx KeyAgreePrivateCtx KeyDecapsulatePrivateCtx SigEncodePrivateCtx SignPrivateCtx X509RequestSignerCtx EncryptPublicCtx KeyEncapsulatePublicCtx MsgRecoveryPublicCtx VerifyPublicCtx KeyDiversifierCtx MessageAuthCodeCtx RandomGeneratorCtx StreamCipherCtx SymmetricBlockCipherCtx SymmetricKeyWrapCtx

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

container is non-volatile or doesn't

AuthStreamCipherCtx

*[SecRuntimeError](#page-125-3)* if any of mentioned below conditions is

non-volatile);

satisfied:

**Exceptions**

<span id="page-154-1"></span>c*[\(RS\\_CRYPTO\\_02004\)](#page-32-3)*

<span id="page-154-0"></span>**9.26 CryptoPrimitiveId Interface Reference**

CryptoContext

HashFunctionCtx KeyDeriveFuncCtx KeyedContext

DomainParameters Key PasswordHash SecretSeed Signature X509CertRequest

X509PublicKeyInfo X509Signature

— AUTOSAR CONFIDENTIAL —

PrivateKeyContext

PublicKeyContext

SymmetricKeyContext

PrivateKey PublicKey SymmetricKey

CryptoObject

X509AlgorithmId

Inheritance diagram for CryptoPrimitiveId:

CryptoPrimitiveId

CustomDisposable

155 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for CryptoPrimitiveId:

• using [AlgId\\_t](#page-155-4) = [CryptoAlgId\\_t](#page-87-6)

**Public Member Functions**

**Additional Inherited Members**

<span id="page-155-0"></span>**9.26.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

nary Crypto Primitive ID.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

156 of 412

all Crypto Primitives and their keys & parameters.

<span id="page-155-1"></span>**9.26.2 Member Typedef Documentation**

<span id="page-155-2"></span>**9.26.2.1 using AlgId\_t = CryptoAlgId\_t**

**Public Types**

CryptoPrimitiveId

• virtual const std::string & [getPrimitiveName](#page-157-5) () const noexcept(true)=0

<span id="page-155-3"></span>**[SWS\_CRYPTO\_20600] Interface definition:** d Common interface for identification of

<span id="page-155-4"></span>**[SWS\_CRYPTO\_20601] Interface definition:** d Type definition of vendor specific bi-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual [AlgId\\_t](#page-155-4) [getPrimitiveId](#page-157-6) () const noexcept(true)=0 • virtual [Category](#page-156-2) [getCategory](#page-157-7) () const noexcept(true)=0

• virtual [CryptoProvider](#page-158-1) & [myProvider](#page-157-8) () const noexcept(true)=0

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-156-0"></span>**9.26.3 Member Enumeration Documentation**

cable to key objects only!

ported crypto primitives.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

jects only!

primitives.

tives.

tives.

[Ctx](#page-230-0)).

157 of 412

Enumerator

<span id="page-156-1"></span>**9.26.3.1 enum Category : std::uint8\_t [strong]**

*UNKNOWN* A value reserved for erroneous situations.

*HASH\_FUNCTION* Keyless [HashFunctionCtx](#page-219-4) primitives.

*RANDOM\_GENERATOR* [RandomGeneratorCtx](#page-285-1) primitives

DLP ([SignPrivateCtx](#page-308-1) / [VerifyPublicCtx](#page-338-1)).

([EncryptPublicCtx](#page-216-2) / [DecryptPrivateCtx](#page-208-3)).

DLP ([KeyAgreePrivateCtx](#page-225-2)).

[coveryPublicCtx](#page-270-4)).

<span id="page-156-2"></span>**[SWS\_CRYPTO\_20602] Interface definition:** d Enumeration of categories of all sup-

*GENERIC\_SYMMETRIC\_KEY* Generic set of [SymmetricKey](#page-327-1) primitives, appli-

*GENERIC\_ASYMMETRIC\_DLP* Generic set of [PublicKey](#page-288-2) / [PrivateKey](#page-280-3) primitives based on the Disrete Logarifm Problem (**DLP**), applicable to key ob-

*GENERIC\_ASYMMETRIC\_IFP* Generic set of [PublicKey](#page-288-2) / [PrivateKey](#page-280-3) primitives based on the Integer Factoring Problem (**IFP**), applicable to key objects only!

*SYMMETRIC\_BLOCK\_CIPHER* Symmetric [SymmetricBlockCipherCtx](#page-323-2)

*SYMMETRIC\_STREAM\_CIPHER* Symmetric [StreamCipherCtx](#page-312-2) primitives. *SYMMETRIC\_AUTHENTICATION* Symmetric [MessageAuthCodeCtx](#page-268-1) primi-

*AUTHENTIC\_STREAM\_CIPHER* Symmetric [AuthStreamCipherCtx](#page-126-3) primi-

*KEY\_AGREEMENT\_DLP* Asymmetric key agreement primitives, based on the

*DIGITAL\_SIGNATURE\_DLP* Asymmetric signature primitives, based on the

*SIGNATURE\_ENCODER\_IFP* Asymmetric signature encoding primitives with message recovery, based on the IFP ([SigEncodePrivateCtx](#page-301-2) / [MsgRe-](#page-270-4)

*ASYMMETRIC\_CIPHER\_IFP* Asymmetric cipher primitives, based on the IFP

*KEY\_ENCAPSULATION\_IFP* Asymmetric key encapsulation primitives, based on the IFP ([KeyEncapsulatePublicCtx](#page-256-1) / [KeyDecapsulatePrivate-](#page-230-0)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*KEY\_DEVERSIFICATION* Symmetric [KeyDiversifierCtx](#page-244-0) primitives. *SYMMETRIC\_KEY\_WRAP* Symmetric [SymmetricKeyWrapCtx](#page-331-1) primitives.

*KEY\_DERIVATION\_FUNCTION* Keyless [KeyDeriveFuncCtx](#page-235-0) primitives.

AUTOSAR AP Release 18-03

<span id="page-157-0"></span>**9.26.4 Member Function Documentation**

**tual], [noexcept]**

tives Naming Convention" for more details).

Returns

c*[\(RS\\_CRYPTO\\_02308\)](#page-40-1)*

**cept]**

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**cept]**

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

of this primitive.

158 of 412

The binary Crypto Primitive ID.

The category of the primitive.

**[noexcept]**

Note

tive.

Returns

Returns

<span id="page-157-1"></span>**9.26.4.1 virtual const std::string& getPrimitiveName ( ) const [pure vir-**

<span id="page-157-5"></span>**[SWS\_CRYPTO\_20611] Interface definition:** d Gets a unified name of the primitive.

A constant reference to string containing a unified name of the crypto primitive.

The crypto primitive name can be fully or partially specified (see "Crypto Primi-

<span id="page-157-2"></span>**9.26.4.2 virtual AlgId\_t getPrimitiveId ( ) const [pure virtual], [noex-**

<span id="page-157-6"></span>**[SWS\_CRYPTO\_20612] Interface definition:** d Gets vendor specific ID of the primi-

<span id="page-157-3"></span>**9.26.4.3 virtual Category getCategory ( ) const [pure virtual], [noex-**

<span id="page-157-4"></span>**9.26.4.4 virtual CryptoProvider& myProvider ( ) const [pure virtual],**

<span id="page-157-8"></span>**[SWS\_CRYPTO\_20614] Interface definition:** d Gets a reference to Crypto Provider

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-157-7"></span>**[SWS\_CRYPTO\_20613] Interface definition:** d Gets the category of the primitive.

AUTOSAR AP Release 18-03

A reference to Crypto Provider instance that provides this primitive.

CryptoProvider

CryptoProvider

\_this< CryptoProvider > ProviderInfo

• using [ContainedContextsList\\_t](#page-163-5) = std::vector< std::pair< [AlgId\\_t,](#page-163-4) bool > >

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\_this< CryptoProvider > ProviderInfo

<span id="page-158-0"></span>**9.27 CryptoProvider Interface Reference**

enable\_shared\_from

enable\_shared\_from

• typedef std::shared\_ptr< [CryptoProvider](#page-158-1) > [sptr\\_t](#page-162-4)

• using [ObjectType](#page-163-3) = [CryptoObject::Type](#page-88-7)

• using [AlgId\\_t](#page-163-4) = [CryptoPrimitiveId::AlgId\\_t](#page-155-4)

Inheritance diagram for CryptoProvider:

Collaboration diagram for CryptoProvider:

**Public Types**

159 of 412

Returns

<span id="page-158-1"></span>c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

AUTOSAR AP Release 18-03

• using [ContainedObjectsList\\_t](#page-164-3) = std::vector< std::pair< [AlgId\\_t,](#page-163-4) [ObjectType](#page-88-7) > >

• virtual [AlgId\\_t](#page-163-4) [convertToAlgId](#page-165-5) (const std::string &primitiveName) const noex-

• virtual void [reserveContexts](#page-166-2) (const [ContextReservationMap\\_t](#page-164-4) &reservationMap)

• virtual void [reserveObjects](#page-166-3) (const [ObjectReservationMap\\_t](#page-164-5) &reservationMap)

• virtual [DomainParameters::sptr\\_t](#page-212-10) [allocDomainParameters](#page-169-1) [\(AlgId\\_t](#page-163-4) algId, bool isSession=false, bool isExportable=false, [ReservedObjectIndex\\_t](#page-98-8) reservedIn-

• virtual [DomainParameters::sptrc\\_t](#page-212-11) [knownDomainParameters](#page-170-1) (const std::string &oidName, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

• virtual [SymmetricKey::uptrc\\_t](#page-328-4) [generateSymmetricKey](#page-171-1) [\(AlgId\\_t](#page-163-4) algId, [Key::Usage\\_t](#page-223-6) allowedUsage, bool isSession=true, bool isExportable=false, [DomainParameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIn-

• virtual [PrivateKey::uptrc\\_t](#page-282-5) [generatePrivateKey](#page-172-1) [\(AlgId\\_t](#page-163-4) algId, [Key::Usage\\_t](#page-223-6) allowedUsage, bool isSession=false, bool isExportable=false, [DomainPa](#page-212-11)[rameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [generateSeed](#page-173-1) [\(AlgId\\_t](#page-163-4) algId, [SecretSeed::Usage\\_t](#page-297-5) allowedUsage, bool isSession=false, bool isExportable=false, [ReservedObjectIn-](#page-98-8)

• virtual std::size\_t [getSerializedSize](#page-174-1) [\(ObjectType](#page-88-7) objectType, [AlgId\\_t](#page-163-4) algId, [Se](#page-299-7)[rializable::FormatId\\_t](#page-299-7) formatId[=Serializable::FORMAT\\_DEFAULT\)](#page-300-4) const noex-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[dex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

• virtual std::string [convertToAlgName](#page-165-6) [\(AlgId\\_t](#page-163-4) algId) const noexcept(false)=0

• virtual void [reserveContexts](#page-167-2) (std::size\_t quantity) noexcept(false)=0 • virtual void [reserveObjects](#page-167-3) (std::size\_t quantity) noexcept(false)=0

• virtual void [enterRealTimeMode](#page-168-2) () noexcept(true)=0 • virtual void [leaveRealTimeMode](#page-168-3) () noexcept(true)=0

dex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

dex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

• using [ContextReservationMap\\_t](#page-164-4) = std::vector< [ContainedContextsList\\_t](#page-163-5) >

• using [ObjectReservationMap\\_t](#page-164-5) = std::vector< [ContainedObjectsList\\_t](#page-164-3) >

**Public Member Functions**

cept(true)=0

noexcept(false)=0

noexcept(false)=0

cept(false)=0

160 of 412

• virtual ∼[CryptoProvider](#page-165-7) ()=default

AUTOSAR AP Release 18-03

• virtual std::size\_t [getStorageSize](#page-175-2) [\(ObjectType](#page-88-7) objectType, [AlgId\\_t](#page-163-4) algId) const

• virtual [TrustedContainer::uptr\\_t](#page-113-7) [allocVolatileContainer](#page-175-3) (std::size\_t capacity=0)

• virtual [TrustedContainer::uptr\\_t](#page-113-7) [allocVolatileContainer](#page-176-1) (const [ContainedObject-](#page-164-3)

• virtual std::size\_t [exportSecuredObject](#page-177-1) (const [CryptoObject](#page-148-3) &object, [Sym](#page-331-1)[metricKeyWrapCtx](#page-331-1) &transportContext, [WritableMemRegion](#page-88-10) ∗serialized=nullptr)

• virtual std::size\_t [exportSecuredObject](#page-178-2) (const [TrustedContainer](#page-111-2) &container, [SymmetricKeyWrapCtx](#page-331-1) &transportContext, [WritableMemRegion](#page-88-10)

• virtual void [importSecuredObject](#page-178-3) [\(TrustedContainer](#page-111-2) &container, [ReadOnly-](#page-88-11)[MemRegion](#page-88-11) serialized, [SymmetricKeyWrapCtx](#page-331-1) &transportContext, bool is-Exportable=false, [ObjectType](#page-88-7) expectedObject[=ObjectType::UNKNOWN\)](#page-89-6) noex-

• virtual std::size\_t [exportPublicObject](#page-179-1) (const [TrustedContainer](#page-111-2) &container, [WritableMemRegion](#page-88-10) ∗serialized=nullptr, [Serializable::FormatId\\_t](#page-299-7) formatId[=Seri-](#page-300-4)

• virtual void [importPublicObject](#page-180-1) [\(TrustedContainer](#page-111-2) &container, [ReadOnlyMem-](#page-88-11)[Region](#page-88-11) &serialized, [ObjectType](#page-88-7) expectedObject[=ObjectType::UNKNOWN\)](#page-89-6) noex-

• virtual [Key::uptrc\\_t](#page-223-9) [loadKey](#page-181-2) (const [TrustedContainer](#page-111-2) &container, [ReservedOb](#page-98-8)[jectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [loadSeed](#page-181-3) (const [TrustedContainer](#page-111-2) &container, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noex-

• virtual [DomainParameters::uptrc\\_t](#page-150-6) [loadDomainParameters](#page-182-1) (const [Trust](#page-111-2)[edContainer](#page-111-2) &container, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

• virtual [PasswordCacheCtx::uptr\\_t](#page-273-4) [allocPasswordCache](#page-183-1) (std::size\_t maximal-Length, std::size\_t requiredLength, unsigned requiredComplexity, [ReservedCon](#page-98-7)[textIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noexcept(false)=0 • virtual [PasswordHash::uptr\\_t](#page-279-7) [loadPasswordHash](#page-184-1) (const [TrustedContainer](#page-111-2) &container, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8)

• virtual [PasswordHash::uptr\\_t](#page-279-7) [createHashPassword](#page-185-1) [\(HashFunctionCtx](#page-219-4) &hashCtx, const [PasswordCacheCtx](#page-272-4) &password, bool isSession=false, bool isExportable=false, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual [RandomGeneratorCtx::sptr\\_t](#page-287-7) [defaultRNG](#page-186-2) () noexcept(true)=0

noexcept(false)=0

noexcept(false)=0

noexcept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

noexcept(false)=0

161 of 412

[sList\\_t](#page-164-3) &objectsList) noexcept(false)=0

∗serialized=nullptr) noexcept(false)=0

[alizable::FORMAT\\_DEFAULT\)](#page-300-4) noexcept(false)=0

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) noexcept(false)=0

AUTOSAR AP Release 18-03

• virtual void [setDefaultRNG](#page-186-3) [\(RandomGeneratorCtx::sptr\\_t](#page-287-7) rng=nullptr) noex-

• virtual [RandomGeneratorCtx::sptr\\_t](#page-287-7) [createRandomGenerator](#page-187-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [SymmetricBlockCipherCtx::uptr\\_t](#page-326-9) [createSymmetricBlockCipher](#page-188-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9)

• virtual [SymmetricKeyWrapCtx::uptr\\_t](#page-333-7) [createSymmetricKeyWrap](#page-189-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [StreamCipherCtx::uptr\\_t](#page-315-7) [createStreamCipher](#page-190-1) [\(AlgId\\_t](#page-163-4) algId, [Re](#page-98-7)[servedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [AuthStreamCipherCtx::uptr\\_t](#page-128-7) [createAuthStreamCipher](#page-191-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [MessageAuthCodeCtx::uptr\\_t](#page-270-3) [createMessageAuthCode](#page-192-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [HashFunctionCtx::uptr\\_t](#page-220-4) [createHashFunction](#page-193-1) [\(AlgId\\_t](#page-163-4) algId, [Re](#page-98-7)[servedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [KeyDeriveFuncCtx::uptr\\_t](#page-238-7) [createKeyDeriveFunc](#page-194-1) [\(AlgId\\_t](#page-163-4) algId, [Re](#page-98-7)[servedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [KeyDiversifierCtx::uptr\\_t](#page-247-7) [createKeyDiversifier](#page-195-1) [\(AlgId\\_t](#page-163-4) masterAlgId, std::size\_t slaveKeyLength, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=AL-](#page-99-9)

• virtual [EncryptPublicCtx::uptr\\_t](#page-219-3) [createPublicEncryptor](#page-196-1) [\(AlgId\\_t](#page-163-4) algId, [Re](#page-98-7)[servedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [DecryptPrivateCtx::uptr\\_t](#page-210-3) [createPrivateDecryptor](#page-197-3) [\(AlgId\\_t](#page-163-4) algId, [Re](#page-98-7)[servedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [KeyEncapsulatePublicCtx::uptr\\_t](#page-258-7) [createPublicEncapsulator](#page-197-2) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [KeyDecapsulatePrivateCtx::uptr\\_t](#page-233-7) [createPrivateDecapsulator](#page-198-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[LOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noexcept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

162 of 412

noexcept(false)=0

noexcept(false)=0

AUTOSAR AP Release 18-03

• virtual [SigEncodePrivateCtx::uptr\\_t](#page-303-3) [createPrivateSigEncoder](#page-199-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [MsgRecoveryPublicCtx::uptr\\_t](#page-272-3) [createPublicMsgRecovery](#page-200-2) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [SignPrivateCtx::uptr\\_t](#page-310-6) [createPrivateSigner](#page-200-3) [\(AlgId\\_t](#page-163-4) algId, [ReservedCon](#page-98-7)[textIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noexcept(false)=0 • virtual [VerifyPublicCtx::uptr\\_t](#page-340-7) [createPublicVerifier](#page-201-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedCon](#page-98-7)[textIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noexcept(false)=0 • virtual [KeyAgreePrivateCtx::uptr\\_t](#page-228-7) [createPrivateKeyAgreement](#page-202-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

• virtual [X509RequestSignerCtx::uptr\\_t](#page-354-7) [createX509RequestSigner](#page-203-1) [\(AlgId\\_t](#page-163-4) algId, [ReservedContextIndex\\_t](#page-98-7) reservedIndex[=ALLOC\\_CONTEXT\\_ON\\_HEAP\)](#page-99-9) noex-

<span id="page-162-3"></span>**[SWS\_CRYPTO\_20700] Interface definition:** d Crypto Provider is a "factory" interface of all supported Crypto Primitives and a "trusted environmet" for internal communica-

All Crypto Primitives should have an actual reference to their parent Crypto

A Crypto Provider can be destroyed only after destroying of all its daughterly

Each method of this interface that creates a Crypto Primitive instance is nonconstant, because any such creation increases a references counter of the

Any user of this interface should create shared pointers to it only by calls of the

<span id="page-162-4"></span>**[SWS\_CRYPTO\_20701] Interface definition:** d Shared smart pointer of the interface.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02305,](#page-40-2) [RS\\_CRYPTO\\_02307,](#page-40-3) [RS\\_CRYPTO\\_02401\)](#page-44-0)*

<span id="page-162-2"></span>**9.27.2.1 typedef std::shared\_ptr**<**CryptoProvider**> **sptr\_t**

cept(false)=0

cept(false)=0

cept(false)=0

cept(false)=0

tions between them.

Provider.

Crypto Primitives.

Crypto Primitive.

method shared\_from\_this()!

<span id="page-162-1"></span>**9.27.2 Member Typedef Documentation**

Note

163 of 412

**Additional Inherited Members**

<span id="page-162-0"></span>**9.27.1 Detailed Description**

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**bool**> >

objects.

definition.

164 of 412

<span id="page-163-0"></span>**9.27.2.2 using ObjectType = CryptoObject::Type**

<span id="page-163-1"></span>**9.27.2.3 using AlgId\_t = CryptoPrimitiveId::AlgId\_t**

<span id="page-163-3"></span>**[SWS\_CRYPTO\_20702] Interface definition:** d Enumeration of all types of crypto

<span id="page-163-4"></span>**[SWS\_CRYPTO\_20703] Interface definition:** d A short alias for Algorithm ID type

<span id="page-163-2"></span>**9.27.2.4 using ContainedContextsList\_t = std::vector**< **std::pair**<**AlgId\_t,**

<span id="page-163-5"></span>**[SWS\_CRYPTO\_20704] Interface definition:** d A list of Crypto Contexts that should

This vector indirectly specifies a minimal required capacity of a single reserved Context

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

be contained by a single shared memory slot in different time moments.

slot via a list of Contexts' IDs that must be hosted by the slot.

bool Specify direct (true) or reverse (false) transformation.

algId Specify target Crypto Primitive via it's algorithm ID.

AUTOSAR AP Release 18-03

This vector is used for calculation of minimal required capacity of the reserved

If at least one element of AlgId\_t has value 0 (ALGID\_UNDEFINED), then maximal

<span id="page-164-0"></span>**9.27.2.5 using ContainedObjectsList\_t = std::vector**< **std::pair**<**AlgId\_t,**

<span id="page-164-3"></span>**[SWS\_CRYPTO\_20705] Interface definition:** d A list of Crypto Objects that should be

This vector indirectly specifies a minimal required capacity of a single reserved Object

This vector is used for calculation of minimal required capacity of the reserved

If some AlgId\_t element of the list has value 0 (ALGID\_UNDEFINED), then maximal supported size of correspondent ObjectType should be reserved for

If at least one element ObjectType of the list has value 0 ([Object-](#page-89-6)[Type::UNKNOWN](#page-89-6)), then maximal supported object size should be reserved.

<span id="page-164-1"></span>**9.27.2.6 using ContextReservationMap\_t = std::vector**< **ContainedCon-**

<span id="page-164-4"></span>**[SWS\_CRYPTO\_20706] Interface definition:** d This vector specifies a whole mapping

<span id="page-164-2"></span>**9.27.2.7 using ObjectReservationMap\_t = std::vector**< **ContainedObjectsList\_t**

<span id="page-164-5"></span>**[SWS\_CRYPTO\_20707] Interface definition:** d This vector specifies a whole mapping

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

contained by a single shared memory slot in different time moments.

slot via a list of Objects' IDs that must be hosted by the slot.

AlgId\_t Specify target Crypto Primitive via it's algorithm ID.

of minimally required capacities to the Context slots' indexes.

of minimally required capacities to the Object slots' indexes.

Note

Note

Context slot.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

Object slot.

this element.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

>

165 of 412

**textsList\_t** >

**ObjectType**> >

ObjectType Specify concrete object type.

supported Context size should be reserved.

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Parameters**

Returns

**Parameters**

Returns

166 of 412

<span id="page-165-0"></span>**9.27.3 Constructor & Destructor Documentation**

<span id="page-165-2"></span>**9.27.4 Member Function Documentation**

vided name is not supported.

**virtual], [noexcept]**

in *algId* A vendor specific binary algorithm ID.

c*[\(RS\\_CRYPTO\\_02308\)](#page-40-1)*

more details).

<span id="page-165-1"></span>**9.27.3.1 virtual** ∼**CryptoProvider ( ) [virtual], [default]**

<span id="page-165-3"></span>**9.27.4.1 virtual AlgId\_t convertToAlgId ( const std::string &** *primitiveName* **)**

<span id="page-165-5"></span>**[SWS\_CRYPTO\_20711] Interface definition:** d Converts a common name of crypto

in *primitiveName* A unified name of the crypto primitive (see "Crypto Primitives Naming Convention" for more details).

Vendor specific binary algorithm ID or ALGID\_UNDEFINED if a primitive with pro-

<span id="page-165-4"></span>**9.27.4.2 virtual std::string convertToAlgName ( AlgId\_t** *algId* **) const [pure**

<span id="page-165-6"></span>**[SWS\_CRYPTO\_20712] Interface definition:** d Converts a vendor specific binary al-

A common name of the crypto algorithm (see "!\_Naming\_Convention.txt" for

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

gorithm ID to a correspondent common name of the crypto algorithm.

<span id="page-165-7"></span>**[SWS\_CRYPTO\_20710] Interface definition:** d Destructor.

**const [pure virtual], [noexcept]**

algorithm to a correspondent vendor specific binary algorithm ID.

AUTOSAR AP Release 18-03

*[CryptoInvalidArgument](#page-146-6)* if algId argument has an unsupported

value.

<span id="page-166-0"></span>**9.27.4.3 virtual void reserveContexts ( const ContextReservationMap\_t &**

<span id="page-166-2"></span>**[SWS\_CRYPTO\_20713] Interface definition:** d Reserves memory for simultaneous

in *reservationMap* Centexts reservation map that defines minimal required size

<span id="page-166-1"></span>**9.27.4.4 virtual void reserveObjects ( const ObjectReservationMap\_t &** *reser-*

<span id="page-166-3"></span>**[SWS\_CRYPTO\_20714] Interface definition:** d Reserves memory for simultaneous

in *reservationMap* Objects reservation map that defines minimal required size

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

for each reserved Object slot.

*vationMap* **) [pure virtual], [noexcept]**

*[CryptoInvalidArgument](#page-146-6)* if reservationMap includes unknown

executed.

algorithm identifiers. *[CryptoBadAlloc](#page-143-1)* if the requested reservation cannot be

for each reserved Context slot.

*reservationMap* **) [pure virtual], [noexcept]**

**Exceptions**

**Parameters**

**Exceptions**

**Parameters**

167 of 412

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02308\)](#page-40-1)*

hosting of all Contexts specified by the map.

hosting of all Objects specified by the map.

AUTOSAR AP Release 18-03

of object type and algorithm ID presents

*[CryptoInvalidArgument](#page-146-6)* if unknown or unsupported combination

executed.

<span id="page-167-0"></span>**9.27.4.5 virtual void reserveContexts ( std::size\_t** *quantity* **) [pure vir-**

<span id="page-167-2"></span>**[SWS\_CRYPTO\_20715] Interface definition:** d Reserves memory for simultaneous hosting of specified quantity of any type Contexts, i.e. maximal capacity will be re-

in the reservationMap. *[CryptoBadAlloc](#page-143-1)* if the requested reservation cannot be

*[CryptoBadAlloc](#page-143-1)* if the requested reservation cannot be

executed.

<span id="page-167-1"></span>**9.27.4.6 virtual void reserveObjects ( std::size\_t** *quantity* **) [pure virtual],**

<span id="page-167-3"></span>**[SWS\_CRYPTO\_20716] Interface definition:** d Reserves memory for simultaneous hosting of specified quantity of any type Objects, i.e. maximal capacity will be reserved

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Exceptions**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

served for each Context.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

for each Object.

**Parameters**

168 of 412

**[noexcept]**

**Parameters**

**Exceptions**

**tual], [noexcept]**

in *quantity* Number of Centexts for reservation.

in *quantity* Number of Objects for reservation.

AUTOSAR AP Release 18-03

*[CryptoBadAlloc](#page-143-1)* if the requested reservation cannot be

executed.

<span id="page-168-0"></span>**9.27.4.7 virtual void enterRealTimeMode ( ) [pure virtual], [noexcept]**

<span id="page-168-2"></span>**[SWS\_CRYPTO\_20717] Interface definition:** d Switches the memory management

After entering to the "Real-Time" mode, any allocations of Contexts or Objects on

In the "Real-Time" mode only reserved Objects and Contexts can be used (see

Indexes of reserved Objects and Contexts slots are presented in the API by the types ReservedObjectIndex\_t and ReservedContextIndex\_t respec-

<span id="page-168-1"></span>**9.27.4.8 virtual void leaveRealTimeMode ( ) [pure virtual], [noexcept]**

<span id="page-168-3"></span>**[SWS\_CRYPTO\_20718] Interface definition:** d Switches the memory management

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

emgine of the current execution thread to the "Real-Time" mode.

[reserveContexts\(\)](#page-166-2) and [reserveObjects\(\)](#page-166-3) methods and

emgine of the current execution thread to the "Non-Real-Time" mode.

**Exceptions**

Note

tively.

169 of 412

c*[\(RS\\_CRYPTO\\_02406\)](#page-48-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

the heap are prohibited.

AUTOSAR AP Release 18-03

After leaving the "Real-Time" mode, any allocations of Contexts or Objects on the

In the "Non-Real-Time" mode the reserved Objects and Contexts can be used

Indexes of reserved Objects and Contexts slots are presented in the API by the types ReservedObjectIndex\_t and ReservedContextIndex\_t respec-

<span id="page-169-0"></span>**9.27.4.9 virtual DomainParameters::sptr\_t allocDomainParameters ( AlgId\_t** *al-*

<span id="page-169-1"></span>**[SWS\_CRYPTO\_20719] Interface definition:** d Allocates an empty object of domain

in *algId* An identifier of the algorithm for which the domain parameters

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key context. in *reservedIndex* An optional index of reserved Object slot that should be used

for this allocation or default marker, which says to allocate on

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*[CryptoInvalidArgument](#page-146-6)* if algId has an incorrect value.

impossible.

— AUTOSAR CONFIDENTIAL —

domain parameters (if true).

Shared smart pointer to the allocated domain parameter object.

*gId,* **bool** *isSession =* **false***,* **bool** *isExportable =* **false***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) [pure**

too (see [reserveContexts\(\)](#page-166-2) and [reserveObjects\(\)](#page-166-3) methods).

Note

heap are allowed.

tively.

**Parameters**

Returns

**Exceptions**

170 of 412

c*[\(RS\\_CRYPTO\\_02406\)](#page-48-1)*

**virtual], [noexcept]**

are intended.

the heap.

parameters for specified algorithm.

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

by their OID/Name.

**Parameters**

Returns

**Exceptions**

171 of 412

Note

<span id="page-170-0"></span>**9.27.4.10 virtual DomainParameters::sptrc\_t knownDomainParameters ( const**

<span id="page-170-1"></span>**[SWS\_CRYPTO\_20720] Interface definition:** d Loads a known domain parameters

in *reservedIndex* An optional index of reserved Object slot that should be used

Crypto Provider can share a single instance of named (i.e. constant) domain

*[CryptoInvalidArgument](#page-146-6)* if oidName has an incorrect value.

impossible.

— AUTOSAR CONFIDENTIAL —

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *oidName* OID/Name of required domain parameters (names are

Shared smart pointer to the allocated domain parameter object.

case-insensitive).

the heap.

parameters between a few consumers.

c*[\(RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**LOC\_OBJECT\_ON\_HEAP ) [pure virtual], [noexcept]**

**std::string &** *oidName,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-**

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

<span id="page-171-0"></span>**9.27.4.11 virtual SymmetricKey::uptrc\_t generateSymmetricKey ( AlgId\_t** *al-*

<span id="page-171-1"></span>**[SWS\_CRYPTO\_20721] Interface definition:** d Allocate a new symmetric key object

in *allowedUsage* Flags that define a list of allowed transformations' types in

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key (if true). in *params* An optional pointer to Domain Parameters required for full

in *reservedIndex* An optional index of reserved Object slot that should be used

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

S-boxes of GOST28147-89).

Smart unique pointer to the created symmetric key object.

**) [pure virtual], [noexcept]**

in *algId* Identifier of target symmetric crypto algorithm.

[KeyMaterial](#page-266-5)).

key (if true).

the heap.

and fill it by a new randomly generated value.

**Parameters**

Returns

172 of 412

*gId,* **Key::Usage\_t** *allowedUsage,* **bool** *isSession =* **true***,* **bool** *is-Exportable =* **false***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP**

which the target key can be used (see constants in scope of

specification of the symmetric transformation (e.g. variable

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

Any serializable (i.e. savable/non-session or exportable) key must generate own

By default Crypto Provider should use an internal instance of a best from all

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

impossible.

**Key::Usage\_t** *allowedUsage,* **bool** *isSession =* **false***,* **bool** *isExportable =* **false***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP**

which the target key can be used (see constants in scope of

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02003,](#page-32-5) [RS\\_CRYPTO\\_02101,](#page-33-0) [RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02111,](#page-35-1)*

<span id="page-172-0"></span>**9.27.4.12 virtual PrivateKey::uptrc\_t generatePrivateKey ( AlgId\_t** *algId,*

<span id="page-172-1"></span>**[SWS\_CRYPTO\_20722] Interface definition:** d Allocate a new private key context of

in *algId* Identifier of target public-private key crypto algorithm.

in *allowedUsage* Flags that define a list of allowed transformations' types in

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key (if true).

— AUTOSAR CONFIDENTIAL —

*[RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02115,](#page-36-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**) [pure virtual], [noexcept]**

correspondent type and generates the key value randomly.

[KeyMaterial](#page-266-5)).

key (if true).

or they are incompatible. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

> is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

completed state (see [DomainParameters\)](#page-210-4)!

supported RNG (ideally TRNG).

to the dependency field of the generated key object.

Note

COUID!

**Exceptions**

**Parameters**

173 of 412

AUTOSAR AP Release 18-03

in *params* An optional pointer to Domain Parameters required for full specification of the transformation.

A common [COUID](#page-102-4) should be shared for both private and public keys.

Any serializable (i.e. savable/non-session or exportable) key must generate own

If (params != nullptr) then the domain parameters object must be in the

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

impossible.

**Seed::Usage\_t** *allowedUsage,* **bool** *isSession =* **false***,* **bool** *is-Exportable =* **false***,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-**

c*[\(RS\\_CRYPTO\\_02003,](#page-32-5) [RS\\_CRYPTO\\_02101,](#page-33-0) [RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02111,](#page-35-1)*

<span id="page-173-0"></span>**9.27.4.13 virtual SecretSeed::uptrc\_t generateSeed ( AlgId\_t** *algId,* **Secret-**

**LOC\_OBJECT\_ON\_HEAP ) [pure virtual], [noexcept]**

<span id="page-173-1"></span>**[SWS\_CRYPTO\_20723] Interface definition:** d Generate a random Secret Seed ob-

— AUTOSAR CONFIDENTIAL —

*[RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02115,](#page-36-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

or they are incompatible. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

> is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

the heap.

completed state (see [DomainParameters\)](#page-210-4)!

Smart unique pointer to the created private key object.

Returns

**Exceptions**

COUID!

ject of requested algorithm.

**Parameters**

174 of 412

Note

in *reservedIndex* An optional index of reserved Object slot that should be used

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

in *allowedUsage* Flags that define a list of allowed transformations' types in

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target seed (if true). in *reservedIndex* An optional index of reserved Object slot that should be used

[KeyMaterial](#page-266-5)).

seed (if true).

Unique smart pointer to generated [SecretSeed](#page-295-3) object.

the heap.

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

alization of an object in specific format.

in *objectType* Type of the target object.

Returns

**Exceptions**

**Parameters**

175 of 412

which the target seed can be used (see constants in scope of

for this allocation or default marker, which says to allocate on

*InvalidArgument* if seedSize exceeds capacity of the

specific limitation.

impossible.

**AlgId\_t** *algId,* **Serializable::FormatId\_t** *formatId =* **Serializable::FORMAT\_DEFAULT ) const [pure virtual], [noexcept]**

<span id="page-174-0"></span>**9.27.4.14 virtual std::size\_t getSerializedSize ( ObjectType** *objectType,*

<span id="page-174-1"></span>**[SWS\_CRYPTO\_20724] Interface definition:** d Returns required buffer size for seri-

— AUTOSAR CONFIDENTIAL —

in *algId* A Crypto Provider algorithm ID of the target object.

in *formatId* A Crypto Provider specific identifier of the output format.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

reserved slot (defined by

reservedIndex) or an implementation

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

supported for specified object type and

Size required for storing of the object serialized in the specified format.

<span id="page-175-0"></span>**9.27.4.15 virtual std::size\_t getStorageSize ( ObjectType** *objectType,* **AlgId\_t**

<span id="page-175-2"></span>**[SWS\_CRYPTO\_20725] Interface definition:** d Returns required capacity of a key

*algId* **) const [pure virtual], [noexcept]**

in *algId* A Crypto Provider algorithm ID of the target object.

Size required for storing of the object in the [Key](#page-220-5) Storage.

*[CryptoRuntimeError](#page-203-2)* if the specified format ID is not

algorithm ID. *[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

or they are incompatible.

*[CryptoRuntimeError](#page-203-2)* if the specified object type and algorithm

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value.

<span id="page-175-1"></span>**9.27.4.16 virtual TrustedContainer::uptr\_t allocVolatileContainer ( std::size\_t**

<span id="page-175-3"></span>**[SWS\_CRYPTO\_20726] Interface definition:** d Allocates a Volatile (virtual) Trusted

— AUTOSAR CONFIDENTIAL —

*capacity =* **0 ) [pure virtual], [noexcept]**

Container according to directly specified capacity.

ID are incompatible with each other.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Returns

**Exceptions**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

slot for saving of the object.

in *objectType* Type of the target object.

**Parameters**

Returns

**Exceptions**

176 of 412

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

in *capacity* Capacity required for this volatile trusted container (in bytes).

The Volatile Trusted Container can be used for execution of the import operations.

If (capacity == 0) then the capacity of the container will be selected auto-

A few volatile (temporary) containers can coexist at same time without any affect-

list.

<span id="page-176-0"></span>**9.27.4.17 virtual TrustedContainer::uptr\_t allocVolatileContainer ( const Con-**

<span id="page-176-1"></span>**[SWS\_CRYPTO\_20727] Interface definition:** d Allocates a Volatile (virtual) Trusted Container according to indirect specification of a minimal required capacity for hosting

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *objectsList* A list of objects that can be stored to this volatile trusted

Unique smart pointer to an allocated volatile trusted container.

container.

executed.

**tainedObjectsList\_t &** *objectsList* **) [pure virtual], [noexcept]**

*[CryptoRuntimeError](#page-203-2)* if unsupported combination of object

*[CryptoBadAlloc](#page-143-1)* if the requested allocation cannot be

type and algorithm ID presents in the

Unique smart pointer to an allocated volatile trusted container.

Current process obtains the "Owner" rights for allocated Container.

matically according to a maximal size of supported crypto objects.

**Parameters**

Returns

**Exceptions**

ing each-other.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

of any listed object.

**Parameters**

Returns

177 of 412

Note

AUTOSAR AP Release 18-03

The Volatile Trusted Container can be used for execution of the import operations.

Real container capacity is calculated as a maximal storage size of all listed ob-

<span id="page-177-0"></span>**9.27.4.18 virtual std::size\_t exportSecuredObject ( const CryptoObject &** *ob-*

<span id="page-177-1"></span>**[SWS\_CRYPTO\_20728] Interface definition:** d Export a crypto object in a secure

in *transportContext* A symmetric key wrap context initialized by a transport

out *serialized* Optional pointer to output buffer for serialized data.

in *object* A crypto object for export.

Actual capacity required for the serialized data.

content of the transportContext stays unchanged.

c*[\(RS\\_CRYPTO\\_02105,](#page-34-0) [RS\\_CRYPTO\\_02112\)](#page-35-4)*

**gion** ∗ *serialized =* **nullptr ) [pure virtual], [noexcept]**

*[CryptoBadAlloc](#page-143-1)* if the requested allocation cannot be

executed.

*ject,* **SymmetricKeyWrapCtx &** *transportContext,* **WritableMemRe-**

key (allowed usage: ALLOW\_KEY\_EXPORTING).

if (serialized == nullptr) then the method returns required size only, but

Only an exportable and completed object (i.e. that have a GUID) can be exported!

— AUTOSAR CONFIDENTIAL —

*[CryptoRuntimeError](#page-203-2)* if the transportContext is not initialized or

*[CryptoInvalidArgument](#page-146-6)* if size of the serialized is not enough for saving output data.

its key doesn't have required attributes.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Current process obtains the "Owner" rights for allocated Container.

Note

jects.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Exceptions**

manner.

Returns

**Exceptions**

178 of 412

Note

**Parameters**

AUTOSAR AP Release 18-03

<span id="page-178-0"></span>**9.27.4.19 virtual std::size\_t exportSecuredObject ( const TrustedContainer &**

<span id="page-178-2"></span>**[SWS\_CRYPTO\_20729] Interface definition:** d Exports securely an object directly

from a trusted container (i.e. without an intermediate creation of a crypto object).

in *container* A trusted container that contains an object for export. in *transportContext* A symmetric key wrap context initialized by a transport

out *serialized* Optional pointer to output buffer for serialized data.

Actual capacity required for the serialized data.

content of the transportContext stays unchanged.

c*[\(RS\\_CRYPTO\\_02105,](#page-34-0) [RS\\_CRYPTO\\_02112\)](#page-35-4)*

**Parameters**

Returns

**Exceptions**

transport key.

crypto object context).

179 of 412

Note

*container,* **SymmetricKeyWrapCtx &** *transportContext,* **WritableMem-Region** ∗ *serialized =* **nullptr ) [pure virtual], [noexcept]**

key (allowed usage: ALLOW\_KEY\_EXPORTING).

if (serialized == nullptr) then the method returns required size only, but

This method can be used for re-exporting of just imported object but on another

<span id="page-178-1"></span>**9.27.4.20 virtual void importSecuredObject ( TrustedContainer &** *container,*

**ObjectType::UNKNOWN ) [pure virtual], [noexcept]**

<span id="page-178-3"></span>**[SWS\_CRYPTO\_20730] Interface definition:** d Imports securely serialized object to a temporary (volatile) trusted container for following processing (without allocation of a

— AUTOSAR CONFIDENTIAL —

**ReadOnlyMemRegion** *serialized,* **SymmetricKeyWrapCtx &** *transport-Context,* **bool** *isExportable =* **false***,* **ObjectType** *expectedObject =*

*[CryptoRuntimeError](#page-203-2)* if the transportContext is not

required attributes.

*[CryptoInvalidArgument](#page-146-6)* if size of the serialized is not enough for saving output data.

initialized or its key doesn't have

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

out *container* A prealocated volatile trusted container for storing of the

object that should be imported to the trusted container.

key (allowed usage: ALLOW\_KEY\_IMPORTING).

[ObjectType::UNKNOWN](#page-89-6) means without check).

If (expectedObject != [ObjectType::UNKNOWN\)](#page-89-6) and an actual object type

If the transportContext is not initialized or initialized by a key with incorrect

<span id="page-179-0"></span>**9.27.4.21 virtual std::size\_t exportPublicObject ( const TrustedContainer &**

<span id="page-179-1"></span>**[SWS\_CRYPTO\_20731] Interface definition:** d Exports publicly an object from a trusted container (i.e. without an intermediate creation of a crypto object context).

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *container* A trusted container that contains an object for export. out *serialized* Optional pointer to output buffer for serialized data.

in *formatId* A Crypto Provider specific identifier of the output format.

value for public keys and public domain parameters

*[CryptoRuntimeError](#page-203-2)* if any of mentioned above fail conditions

is satisfied.

*container,* **WritableMemRegion** ∗ *serialized =* **nullptr***,* **Serializable::FormatId\_t** *formatId =* **Serializable::FORMAT\_DEFAULT )**

in *serialized* A memory region that contains a securely serialized

in *transportContext* A symmetric key wrap context initialized by a transport

in *isExportable* Defines the exportability attribute of the target object (this

imported object.

should be ignored).

If the serialized contains incorrect data then this method fails.

c*[\(RS\\_CRYPTO\\_02105,](#page-34-0) [RS\\_CRYPTO\\_02112,](#page-35-4) [RS\\_CRYPTO\\_02113\)](#page-36-3)*

**[pure virtual], [noexcept]**

in *expectedObject* Expected object type (default value

differs from the expected one then this method fails.

attributes then this method fails.

**Parameters**

Note

**Exceptions**

**Parameters**

180 of 412

AUTOSAR AP Release 18-03

capacity is not enough for storing result.

Returns

**Exceptions**

crypto object context).

**Parameters**

Note

**Exceptions**

181 of 412

Actual capacity required for the serialized data.

c*[\(RS\\_CRYPTO\\_02105,](#page-34-0) [RS\\_CRYPTO\\_02112\)](#page-35-4)*

*[CryptoRuntimeError](#page-203-2)* if the container is empty.

<span id="page-180-0"></span>**9.27.4.22 virtual void importPublicObject ( TrustedContainer &** *container,*

<span id="page-180-1"></span>**[SWS\_CRYPTO\_20732] Interface definition:** d Imports publicly serialized object to a temporary (volatile) trusted container for following processing (without allocation of a

**jectType::UNKNOWN ) [pure virtual], [noexcept]**

out *container* A prealocated volatile trusted container for storing of the

in *serialized* A memory region that contains a securely serialized object

imported object.

in *expectedObject* Expected object type (default value

differs from the expected one then this method fails.

c*[\(RS\\_CRYPTO\\_02105,](#page-34-0) [RS\\_CRYPTO\\_02112\)](#page-35-4)*

If the serialized contains incorrect data then this method fails.

**ReadOnlyMemRegion &** *serialized,* **ObjectType** *expectedObject =* **Ob-**

that should be imported to the trusted container.

[ObjectType::UNKNOWN](#page-89-6) means without check).

*[CryptoRuntimeError](#page-203-2)* if any of mentioned above fail conditions

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

is satisfied.

If (expectedObject != [ObjectType::UNKNOWN\)](#page-89-6) and an actual object type

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if (serialized != nullptr), but its

AUTOSAR AP Release 18-03

<span id="page-181-0"></span>**9.27.4.23 virtual Key::uptrc\_t loadKey ( const TrustedContainer &** *container,*

<span id="page-181-2"></span>**[SWS\_CRYPTO\_20733] Interface definition:** d Loads a whole key object (including

in *container* A trusted container that contains a key-object for loading.

in *reservedIndex* An optional index of reserved Object slot that should be used

**) [pure virtual], [noexcept]**

the heap.

Unique smart pointer to the created key object.

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

its meta-data) to an opaque volatile seed context.

the heap.

**Parameters**

Returns

**Exceptions**

**Parameters**

182 of 412

its meta-data) to an opaque volatile key context of correspondent type.

**ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP**

for this allocation or default marker, which says to allocate on

*[CryptoRuntimeError](#page-203-2)* if the container is empty or contains an

impossible.

**&** *container,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-**

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-181-1"></span>**9.27.4.24 virtual SecretSeed::uptrc\_t loadSeed ( const TrustedContainer**

<span id="page-181-3"></span>**[SWS\_CRYPTO\_20734] Interface definition:** d Loads a secret seed object (including

in *container* A trusted container that contains a key-object for loading.

in *reservedIndex* An optional index of reserved Object slot that should be used

— AUTOSAR CONFIDENTIAL —

**LOC\_OBJECT\_ON\_HEAP ) [pure virtual], [noexcept]**

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

object of type different from [Key.](#page-220-5)

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

AUTOSAR AP Release 18-03

object of type different from Seed.

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

*[CryptoRuntimeError](#page-203-2)* if the container is empty or contains an

impossible.

**TrustedContainer &** *container,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) [pure virtual], [noexcept]**

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-182-0"></span>**9.27.4.25 virtual DomainParameters::uptrc\_t loadDomainParameters ( const**

<span id="page-182-1"></span>**[SWS\_CRYPTO\_20735] Interface definition:** d Loads a domain parameters object

in *container* A trusted container that contains a key-object for loading.

in *reservedIndex* An optional index of reserved Object slot that should be used

— AUTOSAR CONFIDENTIAL —

(including its meta-data) to a volatile domain parameters context.

the heap.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

**Parameters**

183 of 412

Unique smart pointer to the created secret seed object.

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

object of type different from domain

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoRuntimeError](#page-203-2)* if the container is empty or contains an

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

parameters.

impossible.

*maximalLength,* **std::size\_t** *requiredLength,* **unsigned** *requiredComplexity,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-183-0"></span>**9.27.4.26 virtual PasswordCacheCtx::uptr\_t allocPasswordCache ( std::size\_t**

<span id="page-183-1"></span>**[SWS\_CRYPTO\_20736] Interface definition:** d Allocates new Password Cache con-

in *maximalLength* Maximal supported length of a target password (in

in *requiredComplexity* Minimal required complexity of a target password (0 means "no requirements"). in *reservedIndex* An optional index of reserved Context slot that should be

in *requiredLength* Minimal required length of a target password (in

allocate on the heap.

— AUTOSAR CONFIDENTIAL —

characters).

characters).

Smart unique pointer to the allocated password context.

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

Returns

**Exceptions**

text.

**Parameters**

Returns

184 of 412

Unique smart pointer to the created secret seed object.

c*[\(RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

The complexity is measured by a number symbols' categories (e.g.: lower/upper

A maximal supported value of the argument maximalLength can be restricted

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

impossible.

**Container &** *container,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-**

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-184-0"></span>**9.27.4.27 virtual PasswordHash::uptr\_t loadPasswordHash ( const Trusted-**

<span id="page-184-1"></span>**[SWS\_CRYPTO\_20737] Interface definition:** d Loads a password hash object to al-

in *container* A trusted container that contains the password hash object for

in *reservedIndex* An optional index of reserved Object slot that should be used

Unique smart pointer to the allocated password hash context or nullptr if the con-

An internal hash-function context required by the password hash context should

— AUTOSAR CONFIDENTIAL —

**LOC\_OBJECT\_ON\_HEAP ) [pure virtual], [noexcept]**

or they are incompatible. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

> is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Note

**Exceptions**

located context.

**Parameters**

Returns

Note

185 of 412

cases, numbers, special symbols).

c*[\(RS\\_CRYPTO\\_02106,](#page-34-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

loading.

the heap.

tainer doesn't have an object of this type.

be preallocated by this method too.

by an implementation.

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

**tionCtx &** *hashCtx,* **const PasswordCacheCtx &** *password,* **bool** *isSession =* **false***,* **bool** *isExportable =* **false***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) [pure vir-**

<span id="page-185-0"></span>**9.27.4.28 virtual PasswordHash::uptr\_t createHashPassword ( HashFunc-**

<span id="page-185-1"></span>**[SWS\_CRYPTO\_20738] Interface definition:** d Creates a password hash object.

in *hashCtx* A hash-function context that should be used in this context.

in *reservedIndex* An optional index of reserved Object slot that should be used

Unique smart pointer to the allocated password hash context or nullptr if the con-

An internal hash-function context required by the password hash context should

Any serializable (i.e. savable/non-session or exportable) password hash object

— AUTOSAR CONFIDENTIAL —

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *isSession* Defines the "session" (or "temporary") attribute for the password hash object (if true). in *isExportable* Defines the exportability attribute for the password hash

in *password* An original password that should be hashed.

object (if true).

the heap.

tainer doesn't have an object of this type.

be preallocated by this method too.

must generate own COUID!

**Exceptions**

**Parameters**

Returns

Note

186 of 412

c*[\(RS\\_CRYPTO\\_02106,](#page-34-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**tual], [noexcept]**

AUTOSAR AP Release 18-03

context (hashCtx) is not finished yet (i.e. Domain Parameters are required,

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoRuntimeError](#page-203-2)* if configuration of the hash-function

impossible.

<span id="page-186-0"></span>**9.27.4.29 virtual RandomGeneratorCtx::sptr\_t defaultRNG ( ) [pure vir-**

<span id="page-186-2"></span>**[SWS\_CRYPTO\_20739] Interface definition:** d Returns a shared pointer to instance of default Random Number Generator (RNG) used by the Crypto Provider internaly.

The default RNG should be the best one (i.e. a most secure) from all supported

<span id="page-186-1"></span>**9.27.4.30 virtual void setDefaultRNG ( RandomGeneratorCtx::sptr\_t** *rng =*

<span id="page-186-3"></span>**[SWS\_CRYPTO\_20740] Interface definition:** d Set default Random Number Gener-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02106,](#page-34-4) [RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Shared smart pointer to default Random Number Generator.

**nullptr ) [pure virtual], [noexcept]**

in *rng* Shared smart pointer to an instance of the RNG context.

**tual], [noexcept]**

c*[\(RS\\_CRYPTO\\_02206,](#page-38-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

RNG (ideally TRNG).

ator (RNG) instance.

**Parameters**

187 of 412

but not provided yet). *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

**Exceptions**

Returns

Note

AUTOSAR AP Release 18-03

provided RNG instance is not initialized

if (rng == nullptr) then internal pointer of default RNG should be returned

yet.

<span id="page-187-0"></span>**9.27.4.31 virtual RandomGeneratorCtx::sptr\_t createRandomGenerator**

<span id="page-187-1"></span>**[SWS\_CRYPTO\_20741] Interface definition:** d Creates a Random Number Genera-

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

*[CryptoRuntimeError](#page-203-2)* if (rng != nullptr), but the

**( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

to original CryptoProider-specific default RNG instance.

c*[\(RS\\_CRYPTO\\_02206,](#page-38-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target RNG algorithm.

allocate on the heap.

Shared smart pointer to the created RNG context.

Note

**Exceptions**

tor (RNG) context.

**Parameters**

Returns

188 of 412

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

A fully Deterministic RNG should be used only for debugging purposes, but any RNG used "in the field" should support an internal entropy source (not control-

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

impossible.

**pher ( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-188-0"></span>**9.27.4.32 virtual SymmetricBlockCipherCtx::uptr\_t createSymmetricBlockCi-**

<span id="page-188-1"></span>**[SWS\_CRYPTO\_20742] Interface definition:** d Creates a symmetric block cipher

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

or they are incompatible. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Note

**Exceptions**

context.

**Parameters**

189 of 412

lable by application).

c*[\(RS\\_CRYPTO\\_02206,](#page-38-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

impossible.

**AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-189-0"></span>**9.27.4.33 virtual SymmetricKeyWrapCtx::uptr\_t createSymmetricKeyWrap (**

<span id="page-189-1"></span>**[SWS\_CRYPTO\_20743] Interface definition:** d Creates a symmetric key-wrap con-

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

or they are incompatible. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

text.

**Parameters**

190 of 412

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

AUTOSAR AP Release 18-03

different from symmetric key-wrapping.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**gId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-190-0"></span>**9.27.4.34 virtual StreamCipherCtx::uptr\_t createStreamCipher ( Al-**

<span id="page-190-1"></span>**[SWS\_CRYPTO\_20744] Interface definition:** d Creates a symmetric stream cipher

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

context.

**Parameters**

191 of 412

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02208,](#page-39-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

AUTOSAR AP Release 18-03

different from symmetric stream cipher.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-191-0"></span>**9.27.4.35 virtual AuthStreamCipherCtx::uptr\_t createAuthStreamCipher**

<span id="page-191-1"></span>**[SWS\_CRYPTO\_20745] Interface definition:** d Creates a symmetric authenticated

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02201,](#page-36-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

stream cipher context.

**Parameters**

192 of 412

AUTOSAR AP Release 18-03

different from symmetric authenticated

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-192-0"></span>**9.27.4.36 virtual MessageAuthCodeCtx::uptr\_t createMessageAuthCode**

<span id="page-192-1"></span>**[SWS\_CRYPTO\_20746] Interface definition:** d Creates a symmetric message au-

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

stream cipher.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02207,](#page-38-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

thentication code context.

**Parameters**

193 of 412

AUTOSAR AP Release 18-03

different from symmetric message

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**gId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-193-0"></span>**9.27.4.37 virtual HashFunctionCtx::uptr\_t createHashFunction ( Al-**

<span id="page-193-1"></span>**[SWS\_CRYPTO\_20747] Interface definition:** d Creates a hash function context.

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

authentication code. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

**Parameters**

194 of 412

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

AUTOSAR AP Release 18-03

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**gId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

<span id="page-194-0"></span>**9.27.4.38 virtual KeyDeriveFuncCtx::uptr\_t createKeyDeriveFunc ( Al-**

<span id="page-194-1"></span>**[SWS\_CRYPTO\_20748] Interface definition:** d Creates a key derivation function con-

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

different from hash function.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

text.

**Parameters**

195 of 412

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02205,](#page-38-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target crypto algorithm.

allocate on the heap.

AUTOSAR AP Release 18-03

different from key derivation function.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

*terAlgId,* **std::size\_t** *slaveKeyLength,* **ReservedContextIndex\_t** *reservedIndex =* **ALLOC\_CONTEXT\_ON\_HEAP ) [pure virtual],**

used for this allocation or default marker, which says to

<span id="page-195-0"></span>**9.27.4.39 virtual KeyDiversifierCtx::uptr\_t createKeyDiversifier ( AlgId\_t** *mas-*

<span id="page-195-1"></span>**[SWS\_CRYPTO\_20749] Interface definition:** d Creates a symmetric key diversifica-

in *slaveKeyLength* Length of target slave-keys (derived from the master) in bits. in *reservedIndex* An optional index of reserved Context slot that should be

slaveAlgId can have partial specification (only algorithm family and key length are

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has incorrect value

or they are incompatible.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *masterAlgId* Crypto algorithm identifier of master-keys.

allocate on the heap.

Unique smart pointer to the created context.

required, but the mode and padding are optional).

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

Returns

**Exceptions**

tion context.

**Parameters**

Returns

**Exceptions**

196 of 412

Note

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02103,](#page-34-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**[noexcept]**

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

**gId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

— AUTOSAR CONFIDENTIAL —

different from asymmetric encryption/decryption. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

> is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-196-0"></span>**9.27.4.40 virtual EncryptPublicCtx::uptr\_t createPublicEncryptor ( Al-**

<span id="page-196-1"></span>**[SWS\_CRYPTO\_20750] Interface definition:** d Creates a public key encryption con-

in *algId* Identifier of target asymmetric encryption/decryption

allocate on the heap.

in *reservedIndex* An optional index of reserved Context slot that should be

algorithm.

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

c*[\(RS\\_CRYPTO\\_02103,](#page-34-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

text.

**Parameters**

Returns

**Exceptions**

197 of 412

AUTOSAR AP Release 18-03

<span id="page-197-0"></span>**9.27.4.41 virtual DecryptPrivateCtx::uptr\_t createPrivateDecryptor ( Al-**

<span id="page-197-3"></span>**[SWS\_CRYPTO\_20751] Interface definition:** d Creates a private key decryption con-

in *algId* Identifier of target asymmetric encryption/decryption

allocate on the heap.

in *reservedIndex* An optional index of reserved Context slot that should be

algorithm.

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Encapsulation Mechanism (KEM).

**Parameters**

198 of 412

text.

**Parameters**

Returns

**Exceptions**

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

**gId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

<span id="page-197-1"></span>**9.27.4.42 virtual KeyEncapsulatePublicCtx::uptr\_t createPublicEncapsulator**

<span id="page-197-2"></span>**[SWS\_CRYPTO\_20752] Interface definition:** d Creates a public key context of a [Key](#page-220-5)

— AUTOSAR CONFIDENTIAL —

in *algId* Identifier of target KEM crypto algorithm.

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

different from asymmetric encryption/decryption. *[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

> is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

in *reservedIndex* An optional index of reserved Context slot that should be

allocate on the heap.

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02209,](#page-39-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target KEM crypto algorithm.

allocate on the heap.

Unique smart pointer to the created context.

Encapsulation Mechanism (KEM).

Unique smart pointer to the created context.

Returns

**Exceptions**

**Parameters**

Returns

**Exceptions**

199 of 412

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

— AUTOSAR CONFIDENTIAL —

different from asymmetric KEM.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-198-0"></span>**9.27.4.43 virtual KeyDecapsulatePrivateCtx::uptr\_t createPrivateDecapsulator**

<span id="page-198-1"></span>**[SWS\_CRYPTO\_20753] Interface definition:** d Creates a private key context of a [Key](#page-220-5)

in *reservedIndex* An optional index of reserved Context slot that should be

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

different from asymmetric KEM.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

**AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

— AUTOSAR CONFIDENTIAL —

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

different from asymmetric signature encoding with message recovery.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-199-0"></span>**9.27.4.44 virtual SigEncodePrivateCtx::uptr\_t createPrivateSigEncoder (**

<span id="page-199-1"></span>**[SWS\_CRYPTO\_20754] Interface definition:** d Creates a signature encoding private

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02209,](#page-39-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target asymmetric crypto algorithm.

allocate on the heap.

c*[\(RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Unique smart pointer to the created context.

in *reservedIndex* An optional index of reserved Context slot that should be

key context.

**Parameters**

Returns

**Exceptions**

200 of 412

AUTOSAR AP Release 18-03

<span id="page-200-0"></span>**9.27.4.45 virtual MsgRecoveryPublicCtx::uptr\_t createPublicMsgRecovery (**

<span id="page-200-2"></span>**[SWS\_CRYPTO\_20755] Interface definition:** d Creates a message recovery public

in *algId* Identifier of target asymmetric crypto algorithm.

allocate on the heap.

c*[\(RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *algId* Identifier of target signature crypto algorithm.

**) [pure virtual], [noexcept]**

Unique smart pointer to the created context.

in *reservedIndex* An optional index of reserved Context slot that should be

key context.

**Parameters**

Returns

**Exceptions**

text.

**Parameters**

201 of 412

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

**AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**servedContextIndex\_t** *reservedIndex =* **ALLOC\_CONTEXT\_ON\_HEAP**

<span id="page-200-1"></span>**9.27.4.46 virtual SignPrivateCtx::uptr\_t createPrivateSigner ( AlgId\_t** *algId,* **Re-**

<span id="page-200-3"></span>**[SWS\_CRYPTO\_20756] Interface definition:** d Creates a private key signature con-

— AUTOSAR CONFIDENTIAL —

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

different from asymmetric signature encoding with message recovery.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

different from private key signature.

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

in *reservedIndex* An optional index of reserved Context slot that should be

allocate on the heap.

Unique smart pointer to the created context.

c*[\(RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Returns

**Exceptions**

text.

**Parameters**

Returns

202 of 412

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

**gId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-201-0"></span>**9.27.4.47 virtual VerifyPublicCtx::uptr\_t createPublicVerifier ( Al-**

<span id="page-201-1"></span>**[SWS\_CRYPTO\_20757] Interface definition:** d Creates a public key verification con-

in *reservedIndex* An optional index of reserved Context slot that should be

— AUTOSAR CONFIDENTIAL —

in *algId* Identifier of target signature crypto algorithm.

allocate on the heap.

Unique smart pointer to the created context.

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

AUTOSAR AP Release 18-03

different from public key signature

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

verification.

impossible.

**( AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

impossible.

— AUTOSAR CONFIDENTIAL —

different from key-agreement.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

<span id="page-202-0"></span>**9.27.4.48 virtual KeyAgreePrivateCtx::uptr\_t createPrivateKeyAgreement**

<span id="page-202-1"></span>**[SWS\_CRYPTO\_20758] Interface definition:** d Creates a private key-agreement con-

in *algId* Identifier of target key-agreement crypto algorithm.

allocate on the heap.

Unique smart pointer to the created context.

in *reservedIndex* An optional index of reserved Context slot that should be

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

**Exceptions**

text.

**Parameters**

Returns

**Exceptions**

203 of 412

c*[\(RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

tion context.

**Parameters**

Returns

**Exceptions**

204 of 412

<span id="page-203-0"></span>**9.27.4.49 virtual X509RequestSignerCtx::uptr\_t createX509RequestSigner (**

<span id="page-203-1"></span>**[SWS\_CRYPTO\_20759] Interface definition:** d Creates a symmetric key diversifica-

in *algId* Identifier of target signature crypto algorithm, that should be

in *reservedIndex* An optional index of reserved Context slot that should be

produced by it.

Unique smart pointer to the created context.

allocate on the heap.

<span id="page-203-2"></span>c*[\(RS\\_CRYPTO\\_02306,](#page-40-0) [RS\\_CRYPTO\\_02307,](#page-40-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**LOC\_CONTEXT\_ON\_HEAP ) [pure virtual], [noexcept]**

**AlgId\_t** *algId,* **ReservedContextIndex\_t** *reservedIndex =* **AL-**

used for hashing and signature of certification requests

used for this allocation or default marker, which says to

*[CryptoInvalidArgument](#page-146-6)* if algId specifies a crypto algorithm

specification.

impossible.

— AUTOSAR CONFIDENTIAL —

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

different from private key signature or

is busy yet or it was not allocated or its size is not enough for placing of the target context or if (reservedIndex == ALLOC\_CONTEXT\_ON\_HEAP), but allocation memory on the heap is

doesn't include hash algorithm

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-204-0"></span>**9.28 CryptoRuntimeError Interface Reference**

CryptoRuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

CryptoUnsupported CryptoUsageViolation

CryptoRuntimeError

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecRuntimeError

runtime\_error SecErrorInfo

Inheritance diagram for CryptoRuntimeError:

Collaboration diagram for CryptoRuntimeError:

205 of 412

AUTOSAR AP Release 18-03

<span id="page-205-2"></span>**[SWS\_CRYPTO\_29700] Interface definition:** d A common interface for all Crypto

CryptoUnsupported

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoRuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

<span id="page-205-1"></span>**9.29 CryptoUnsupported Interface Reference**

Inheritance diagram for CryptoUnsupported:

**Additional Inherited Members**

<span id="page-205-0"></span>**9.28.1 Detailed Description**

Runtime Error exceptions

<span id="page-205-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

206 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for CryptoUnsupported:

**Additional Inherited Members**

<span id="page-206-0"></span>**9.29.1 Detailed Description**

<span id="page-206-2"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

207 of 412

ported method/argument exceptions

CryptoUnsupported

<span id="page-206-1"></span>**[SWS\_CRYPTO\_29800] Interface definition:** d An interface of the Crypto Unsup-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoRuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

AUTOSAR AP Release 18-03

<span id="page-207-0"></span>**9.30 CryptoUsageViolation Interface Reference**

CryptoUsageViolation

CryptoUsageViolation

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoRuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

CryptoRuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

Inheritance diagram for CryptoUsageViolation:

Collaboration diagram for CryptoUsageViolation:

208 of 412

AUTOSAR AP Release 18-03

<span id="page-208-2"></span>**[SWS\_CRYPTO\_29900] Interface definition:** d An interface of the Cryptography Us-

DecryptPrivateCtx

— AUTOSAR CONFIDENTIAL —

BlockCryptor

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-208-1"></span>**9.31 DecryptPrivateCtx Interface Reference**

Inheritance diagram for DecryptPrivateCtx:

**Additional Inherited Members**

<span id="page-208-0"></span>**9.30.1 Detailed Description**

age Violation exceptions

<span id="page-208-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

209 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for DecryptPrivateCtx:

**Public Types**

Context interface

210 of 412

c*[\(RS\\_CRYPTO\\_02202\)](#page-37-0)*

**Additional Inherited Members**

<span id="page-209-0"></span>**9.31.1 Detailed Description**

DecryptPrivateCtx

• typedef std::unique\_ptr< [DecryptPrivateCtx,](#page-208-3) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-210-3)

<span id="page-209-1"></span>**[SWS\_CRYPTO\_20800] Interface definition:** d Asymmetric Decryption Private key

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BlockCryptor

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Serializable

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-210-0"></span>**9.31.2 Member Typedef Documentation**

Inheritance diagram for DomainParameters:

enable\_shared\_from

\_this< DomainParameters > CryptoObject

<span id="page-210-2"></span>**9.32 DomainParameters Interface Reference**

<span id="page-210-4"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

211 of 412

<span id="page-210-1"></span>**9.31.2.1 typedef std::unique\_ptr**<**DecryptPrivateCtx, CustomDeleter**> **uptr\_t**

<span id="page-210-3"></span>**[SWS\_CRYPTO\_20801] Interface definition:** d Unique smart pointer of the interface.

DomainParameters

— AUTOSAR CONFIDENTIAL —

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Serializable

DomainParameters

CryptoPrimitiveId

CustomDisposable

Collaboration diagram for DomainParameters:

enable\_shared\_from

**Public Types**

**Public Member Functions**

cept(false)=0

cept(false)=0

212 of 412

\_this< DomainParameters > CryptoObject

• typedef std::shared\_ptr< [DomainParameters](#page-210-4) > [sptr\\_t](#page-212-10)

• virtual bool [isSecret](#page-212-8) () const noexcept(true)=0

∗name=nullptr) const noexcept(false)=0

• virtual bool [complete](#page-215-2) () const noexcept(true)=0

• virtual bool [complete](#page-215-3) () noexcept(true)=0

• typedef std::shared\_ptr< const [DomainParameters](#page-210-4) > [sptrc\\_t](#page-212-11)

• virtual std::size\_t [getParametersCount](#page-212-9) () const noexcept(true)=0

• virtual const std::string [getUniqueName](#page-216-1) () const noexcept(true)=0

• virtual std::size\_t [getMaxParameterNameLength](#page-213-2) () const noexcept(true)=0

• virtual std::size\_t [getParameterName](#page-213-3) (std::size\_t index, std::string

• virtual std::size\_t [expectedParameterSize](#page-214-2) (std::size\_t index) const noex-

• virtual void [setParameter](#page-214-3) (std::size\_t index, [ReadOnlyMemRegion](#page-88-11) value) noex-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-212-7"></span>**[SWS\_CRYPTO\_20900] Interface definition:** d Generic Domain Parameters interface

<span id="page-212-10"></span>**[SWS\_CRYPTO\_20901] Interface definition:** d Shared smart pointer of the interface.

<span id="page-212-11"></span>**[SWS\_CRYPTO\_20902] Interface definition:** d Shared smart pointer of the constant

Any user of this interface should create shared pointers to it only by calls of the

**Additional Inherited Members**

<span id="page-212-0"></span>**9.32.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02108\)](#page-35-3)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**[noexcept]**

interface.

eters set. Returns

eters.

213 of 412

method shared\_from\_this()!

<span id="page-212-1"></span>**9.32.2 Member Typedef Documentation**

<span id="page-212-4"></span>**9.32.3 Member Function Documentation**

true if the set of these parameters is secret.

<span id="page-212-2"></span>**9.32.2.1 typedef std::shared\_ptr**<**DomainParameters**> **sptr\_t**

<span id="page-212-3"></span>**9.32.2.2 typedef std::shared\_ptr**<**const DomainParameters**> **sptrc\_t**

<span id="page-212-5"></span>**9.32.3.1 virtual bool isSecret ( ) const [pure virtual], [noexcept]**

<span id="page-212-8"></span>**[SWS\_CRYPTO\_20911] Interface definition:** d Get secrecy attribute of these param-

<span id="page-212-6"></span>**9.32.3.2 virtual std::size\_t getParametersCount ( ) const [pure virtual],**

<span id="page-212-9"></span>**[SWS\_CRYPTO\_20912] Interface definition:** d Returns number of supported param-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Note

AUTOSAR AP Release 18-03

Returns

Returns

index.

**Parameters**

Returns

**Exceptions**

214 of 412

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Note

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Number of supported parameters.

**virtual], [noexcept]**

Maximal length between all parameters' names.

than [getParametersCount\(\)](#page-212-9).

names of this domain parameters.

saved.

Actual length of the parameter name.

should be defined by a supplier.

<span id="page-213-0"></span>**9.32.3.3 virtual std::size\_t getMaxParameterNameLength ( ) const [pure**

<span id="page-213-2"></span>**[SWS\_CRYPTO\_20913] Interface definition:** d Returns maximal length between all

<span id="page-213-1"></span>**9.32.3.4 virtual std::size\_t getParameterName ( std::size\_t** *index,* **std::string** ∗ *name =* **nullptr ) const [pure virtual], [noexcept]**

<span id="page-213-3"></span>**[SWS\_CRYPTO\_20914] Interface definition:** d Returns the parameter name by its

in *index* Index of a parameter, name of which is requested. It should be less

out *name* An optional pointer to a string where the parameter name should be

A list of supported parameters is specific for Crypto Primitive implementation and

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if the index value is incorrect or if (name

!= nullptr), but the

store the parameter name.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

name->capacity() is not enough to

AUTOSAR AP Release 18-03

<span id="page-214-0"></span>**9.32.3.5 virtual std::size\_t expectedParameterSize ( std::size\_t** *index* **) const**

<span id="page-214-2"></span>**[SWS\_CRYPTO\_20915] Interface definition:** d Gets expected size of specific param-

Expected (presize or maximal) size of the parameter defined by the index.

<span id="page-214-1"></span>**9.32.3.6 virtual void setParameter ( std::size\_t** *index,* **ReadOnlyMemRegion**

<span id="page-214-3"></span>**[SWS\_CRYPTO\_20916] Interface definition:** d Sets a value to specific parameter of

All Crypto Primitives that supports custom parameters also should have a correct

A list of supported parameters is specific for Crypto Primitive implementation and

All named domain parameters (for which [getUniqueName\(\)](#page-216-1) returns non-empty string) are already created in the completed state and don't need a call of this

*[CryptoInvalidArgument](#page-146-6)* if the index or value are incorrect.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

in *index* Index of a parameter, which should be set. It should be less than

*value* **) [pure virtual], [noexcept]**

in *value* New value of the parameter that should be set.

[getParametersCount\(\).](#page-212-9)

default set of parameters.

should be defined by a supplier.

*[CryptoInvalidArgument](#page-146-6)* if the index value is incorrect.

in *index* Index of a parameter that should be set. It should be less than

**[pure virtual], [noexcept]**

[getParametersCount\(\)](#page-212-9).

eter of the Crypto Primitive.

**Parameters**

Returns

**Exceptions**

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

the Crypto Primitive.

method!

**Exceptions**

215 of 412

**Parameters**

Note

AUTOSAR AP Release 18-03

*[CryptoLogicError](#page-147-3)* if the domain parameters' set is already

completed.

<span id="page-215-0"></span>**9.32.3.7 virtual bool complete ( ) const [pure virtual], [noexcept]**

<span id="page-215-2"></span>**[SWS\_CRYPTO\_20917] Interface definition:** d Checks completeness and consis-

true if this set of domain parameters is completed and false otherwise.

<span id="page-215-3"></span>**[SWS\_CRYPTO\_20918] Interface definition:** d Checks completeness and consistency of this parameters set and generates the [COUID](#page-102-4) if the parameters are completed

"true" if this set of domain parameters is completed and "false" otherwise.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-215-1"></span>**9.32.3.8 virtual bool complete ( ) [pure virtual], [noexcept]**

Until the set of domain parameters is incomplete the object [COUID](#page-102-4) should not be

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

tency of this parameters set.

set (i.e. equal to zero)!

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Returns

at first time.

Returns

216 of 412

Note

AUTOSAR AP Release 18-03

Until the set of domain parameters is incomplete the object [COUID](#page-102-4) should not be

If the set of domain parameters is already completed then all following calls of the

All named domain parameters (for which [getUniqueName\(\)](#page-216-1) returns non-empty string) are already created in the completed state and have assigned COUID! Internal presence of a non-zero [COUID](#page-102-4) is a marker of completed domain parameters, therefore the real check for completeness is required only if the [COUID](#page-102-4) is

<span id="page-216-0"></span>**9.32.3.9 virtual const std::string getUniqueName ( ) const [pure virtual],**

<span id="page-216-1"></span>**[SWS\_CRYPTO\_20919] Interface definition:** d Returns a unique "well-known" name

Unique name of the Domain Parameters set or the empty string if a unique name

If this method returns non-empty string (i.e. all named domain parameters) then

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

it is already in the completed state and has assigned COUID!

Note

zeros.

Returns

Note

217 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

is not assigned.

<span id="page-216-2"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

set (i.e. equal to zero)!

**[noexcept]**

of the parameters set, if it is assigned (f.e. OID/Name).

method [setParameter\(\)](#page-214-3) will fail!

AUTOSAR AP Release 18-03

<span id="page-217-0"></span>**9.33 EncryptPublicCtx Interface Reference**

EncryptPublicCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BlockCryptor

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for EncryptPublicCtx:

218 of 412

AUTOSAR AP Release 18-03

EncryptPublicCtx

• typedef std::unique\_ptr< [EncryptPublicCtx,](#page-216-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-219-3)

<span id="page-218-1"></span>**[SWS\_CRYPTO\_21000] Interface definition:** d Asymmetric Encryption Public key

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BlockCryptor

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Collaboration diagram for EncryptPublicCtx:

**Public Types**

Context interface

219 of 412

c*[\(RS\\_CRYPTO\\_02202\)](#page-37-0)*

**Additional Inherited Members**

<span id="page-218-0"></span>**9.33.1 Detailed Description**

AUTOSAR AP Release 18-03

<span id="page-219-0"></span>**9.33.2 Member Typedef Documentation**

Inheritance diagram for HashFunctionCtx:

<span id="page-219-2"></span>**9.34 HashFunctionCtx Interface Reference**

<span id="page-219-4"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

220 of 412

<span id="page-219-1"></span>**9.33.2.1 typedef std::unique\_ptr**<**EncryptPublicCtx, CustomDeleter**> **uptr\_t**

<span id="page-219-3"></span>**[SWS\_CRYPTO\_21001] Interface definition:** d Unique smart pointer of the interface.

HashFunctionCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BufferedDigest

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Collaboration diagram for HashFunctionCtx:

**Public Types**

**Additional Inherited Members**

<span id="page-220-0"></span>**9.34.1 Detailed Description**

<span id="page-220-1"></span>**9.34.2 Member Typedef Documentation**

c*[\(RS\\_CRYPTO\\_02205\)](#page-38-2)*

<span id="page-220-5"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

221 of 412

HashFunctionCtx

• typedef std::unique\_ptr< [HashFunctionCtx,](#page-219-4) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-220-4)

<span id="page-220-3"></span>**[SWS\_CRYPTO\_21100] Interface definition:** d Hash function interface

<span id="page-220-2"></span>**9.34.2.1 typedef std::unique\_ptr**<**HashFunctionCtx, CustomDeleter**> **uptr\_t**

<span id="page-220-4"></span>**[SWS\_CRYPTO\_21101] Interface definition:** d Unique smart pointer of the interface.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BufferedDigest

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-221-0"></span>**9.35 Key Interface Reference**

Key

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

PrivateKey PublicKey SymmetricKey

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Inheritance diagram for Key:

222 of 412

AUTOSAR AP Release 18-03

Key

• typedef std::unique\_ptr< const [Key,](#page-220-5) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-223-9)

• virtual [Usage\\_t](#page-223-6) [allowedUsage](#page-223-7) () const noexcept(true)=0

• virtual [KeyType](#page-98-6) [getKeyType](#page-224-4) () const noexcept(true)=0

• virtual bool [isPublic](#page-224-5) () const noexcept(true)=0

• virtual bool [isExportable](#page-225-1) () const noexcept(true)=0

• virtual bool [isCompatible](#page-223-8) [\(AlgId\\_t](#page-155-4) algId) const noexcept(true)=0

• virtual bool [isCompatible](#page-224-3) (const [KeyedContext](#page-253-1) &context) const noexcept(true)=0

<span id="page-222-1"></span>**[SWS\_CRYPTO\_21200] Interface definition:** d Generalized [Key](#page-220-5) object interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• using [Usage\\_t](#page-223-6) = [AllowedUsageFlags\\_t](#page-87-8)

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

Collaboration diagram for Key:

**Public Types**

**Public Member Functions**

**Additional Inherited Members**

<span id="page-222-0"></span>**9.35.1 Detailed Description**

223 of 412

AUTOSAR AP Release 18-03

An implementation can filter allowed key values at generation/derivation time in order to prevent production of "weak" and "semi-weak" keys patterns specific to

<span id="page-223-1"></span>**9.35.2.1 typedef std::unique\_ptr**<**const Key, CustomDeleter**> **uptrc\_t**

<span id="page-223-9"></span>**[SWS\_CRYPTO\_21201] Interface definition:** d Unique smart pointer of the interface.

<span id="page-223-6"></span>**[SWS\_CRYPTO\_21202] Interface definition:** d Alias to the container type for bit-flags

<span id="page-223-4"></span>**9.35.3.1 virtual Usage\_t allowedUsage ( ) const [pure virtual], [noex-**

<span id="page-223-7"></span>**[SWS\_CRYPTO\_21211] Interface definition:** d Returns allowed usages of the key.

A combination of bit-flags that specifies allowed applications of the key.

<span id="page-223-5"></span>**9.35.3.2 virtual bool isCompatible ( AlgId\_t** *algId* **) const [pure virtual],**

<span id="page-223-8"></span>**[SWS\_CRYPTO\_21212] Interface definition:** d Checks compatibility of this key with

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Note

concrete algorithm.

<span id="page-223-0"></span>**9.35.2 Member Typedef Documentation**

<span id="page-223-2"></span>**9.35.2.2 using Usage\_t = AllowedUsageFlags\_t**

<span id="page-223-3"></span>**9.35.3 Member Function Documentation**

c*[\(RS\\_CRYPTO\\_02403\)](#page-45-2)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

of allowed usages of the key.

**cept]**

c*[\(RS\\_CRYPTO\\_02008\)](#page-33-3)*

**[noexcept]**

an algorithm specified by an ID.

in *algId* Target Algorithm ID.

Returns

**Parameters**

224 of 412

c*[\(RS\\_CRYPTO\\_02008\)](#page-33-3)*

AUTOSAR AP Release 18-03

true if the key is compatible with the algorithm specified by the algId and false

<span id="page-224-0"></span>**9.35.3.3 virtual bool isCompatible ( const KeyedContext &** *context* **) const**

<span id="page-224-3"></span>**[SWS\_CRYPTO\_21213] Interface definition:** d Checks compatibility of this key with

true if the key is compatible with the transformation of the context and false

<span id="page-224-1"></span>**9.35.3.4 virtual KeyType getKeyType ( ) const [pure virtual], [noex-**

<span id="page-224-4"></span>**[SWS\_CRYPTO\_21214] Interface definition:** d Returns actual type of this key object.

<span id="page-224-2"></span>**9.35.3.5 virtual bool isPublic ( ) const [pure virtual], [noexcept]**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-224-5"></span>**[SWS\_CRYPTO\_21215] Interface definition:** d Returns publicity of the key.

Returns

**Parameters**

Returns

Returns

225 of 412

otherwise.

**cept]**

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

otherwise.

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02309\)](#page-41-0)*

in *context* Target keyed context.

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02309\)](#page-41-0)*

Identifier of the top-level interface type of the key.

**[pure virtual], [noexcept]**

a crypto transformation configured in the keyed context.

AUTOSAR AP Release 18-03

true if the key is public and false if the key is private or secret.

<span id="page-225-0"></span>**9.35.3.6 virtual bool isExportable ( ) const [pure virtual], [noexcept]**

<span id="page-225-1"></span>**[SWS\_CRYPTO\_21216] Interface definition:** d Indicates a possibility to export the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

true if the key can be exported outside of the context (in any encrypted or plain

Returns

key.

Returns

226 of 412

format).

<span id="page-225-2"></span>Implements [CryptoObject.](#page-151-6)

c*[\(RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02309\)](#page-41-0)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

AUTOSAR AP Release 18-03

<span id="page-226-0"></span>**9.36 KeyAgreePrivateCtx Interface Reference**

KeyAgreePrivateCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for KeyAgreePrivateCtx:

227 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for KeyAgreePrivateCtx:

**Public Types**

228 of 412

**Public Member Functions**

noexcept(false)=0

KeyAgreePrivateCtx

• typedef std::unique\_ptr< [KeyAgreePrivateCtx,](#page-225-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-228-7)

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [agree](#page-228-5) (const [PublicKey](#page-288-2) &otherSideKey, [Secret-](#page-297-5)[Seed::Usage\\_t](#page-297-5) allowedUsage[=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-95-6) [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const

• virtual [SymmetricKey::uptrc\\_t](#page-328-4) [agree](#page-229-1) (const [PublicKey](#page-288-2) &otherSideKey, [Key-](#page-235-0)[DeriveFuncCtx](#page-235-0) &kdf, [AlgId\\_t](#page-155-4) targetAlgId, [Key::Usage\\_t](#page-223-6) allowedUsage, [Read-](#page-88-11)[OnlyMemRegion](#page-88-11) ∗salt=nullptr, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, [Domain-](#page-212-11)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

[Parameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

<span id="page-228-6"></span>**[SWS\_CRYPTO\_21300] Interface definition:** d [Key](#page-220-5) Agreement Private key Context

<span id="page-228-2"></span>**9.36.2.1 typedef std::unique\_ptr**<**KeyAgreePrivateCtx, CustomDeleter**> **uptr\_t**

<span id="page-228-7"></span>**[SWS\_CRYPTO\_21301] Interface definition:** d Unique smart pointer of this interface.

<span id="page-228-4"></span>**9.36.3.1 virtual SecretSeed::uptrc\_t agree ( const PublicKey &**

<span id="page-228-5"></span>**[SWS\_CRYPTO\_21311] Interface definition:** d Execute the key-agreement algorithm

in *reservedIndex* An optional index of reserved Object slot that should be used

A unique pointer to [SecretSeed](#page-295-3) object, which contains the key material pro-

— AUTOSAR CONFIDENTIAL —

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *otherSideKey* A public key of the other side of the Key-Agreement.

*otherSideKey,* **SecretSeed::Usage\_t** *allowedUsage =* **AL-LOW\_KDF\_MATERIAL\_ANY\_USAGE***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure vir-**

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

**Additional Inherited Members**

<span id="page-228-0"></span>**9.36.1 Detailed Description**

<span id="page-228-1"></span>**9.36.2 Member Typedef Documentation**

<span id="page-228-3"></span>**9.36.3 Member Function Documentation**

**tual], [noexcept]**

between this private key and a public key of another side.

the heap.

duced by the Key-Agreement algorithm.

in *allowedUsage* Allowed usage scope of the target seed.

c*[\(RS\\_CRYPTO\\_02104\)](#page-34-2)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

interface.

**Parameters**

Returns

229 of 412

AUTOSAR AP Release 18-03

to different algorithms or reference to

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

different domain parameters.

Produced [SecretSeed](#page-295-3) object has following attributes: session, non-exportable,

value.

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

*[CryptoInvalidArgument](#page-146-6)* if the public and private keys correspond

impossible.

*SideKey,* **KeyDeriveFuncCtx &** *kdf,* **AlgId\_t** *targetAlgId,* **Key::Usage\_t** *allowedUsage,* **ReadOnlyMemRegion** ∗ *salt =* **nullptr***,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-LOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noexcept]**

<span id="page-229-0"></span>**9.36.3.2 virtual SymmetricKey::uptrc\_t agree ( const PublicKey &** *other-*

<span id="page-229-1"></span>**[SWS\_CRYPTO\_21312] Interface definition:** d Execute the key-agreement algorithm

in *kdf* Context of a [Key](#page-220-5) Derivation Function, which should be used

in *targetAlgId* Target symmetric algorithm identifier (also defines a target

in *salt* Optional salt value (if used, it should be unique for each

in *ctxLabel* Optional application specific "context label" (it can identify

— AUTOSAR CONFIDENTIAL —

purpose of the target key and/or communication parties).

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *otherSideKey* A public key of the other side of the Key-Agreement.

for the target key production.

instance of the target key).

Note

**Exceptions**

**Parameters**

230 of 412

AlgID = this Key-Agreement AlgID.

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

between this private key and a public key of another side.

key-length).

in *allowedUsage* Allowed usage scope of the target key.

AUTOSAR AP Release 18-03

in *params* An optional pointer to Domain Parameters required for full

in *reservedIndex* An optional index of reserved Object slot that should be used

A unique pointer to [SecretSeed](#page-295-3) object, which contains the key material pro-

Produced [SymmetricKey](#page-327-1) object has following attributes: session, non-

This method can be used for direct production of the target key, without creation

value.

S-boxes of GOST28147-89).

the heap.

duced by the Key-Agreement algorithm.

of the intermediate [SecretSeed](#page-295-3) object.

<span id="page-230-0"></span>c*[\(RS\\_CRYPTO\\_02115,](#page-36-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Returns

Note

**Exceptions**

231 of 412

exportable.

specification of the symmetric transformation (e.g. variable

for this allocation or default marker, which says to allocate on

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

to different algorithms or reference to

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

different domain parameters.

*[CryptoInvalidArgument](#page-146-6)* if the public and private keys correspond

impossible.

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

<span id="page-231-0"></span>**9.37 KeyDecapsulatePrivateCtx Interface Reference**

KeyDecapsulatePrivateCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyEncapsulator

PrivateKeyContext

232 of 412

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for KeyDecapsulatePrivateCtx:

AUTOSAR AP Release 18-03

Collaboration diagram for KeyDecapsulatePrivateCtx:

KeyDecapsulatePrivateCtx

• typedef std::unique\_ptr< [KeyDecapsulatePrivateCtx,](#page-230-0) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-233-7)

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [decapsulateSeed](#page-233-5) [\(ReadOnlyMemRegion](#page-88-11) input, [SecretSeed::Usage\\_t](#page-297-5) allowedUsage[=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-95-6) [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const

• virtual [SymmetricKey::uptrc\\_t](#page-328-4) [decapsulateKey](#page-234-1) [\(ReadOnlyMemRegion](#page-88-11) input, [KeyDeriveFuncCtx](#page-235-0) &kdf, [AlgId\\_t](#page-155-4) kekAlgId, [ReadOnlyMemRegion](#page-88-11) ∗salt=nullptr, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, [DomainParame-](#page-212-11)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyEncapsulator

PrivateKeyContext

**Public Types**

233 of 412

**Public Member Functions**

noexcept(false)=0

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

[ters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

<span id="page-233-6"></span>**[SWS\_CRYPTO\_21400] Interface definition:** d Asymmetric [Key](#page-220-5) Encapsulation Mech-

<span id="page-233-2"></span>**9.37.2.1 typedef std::unique\_ptr**<**KeyDecapsulatePrivateCtx, CustomDeleter**>

<span id="page-233-7"></span>**[SWS\_CRYPTO\_21401] Interface definition:** d Unique smart pointer of the interface.

<span id="page-233-4"></span>**9.37.3.1 virtual SecretSeed::uptrc\_t decapsulateSeed ( ReadOnly-**

<span id="page-233-5"></span>**[SWS\_CRYPTO\_21411] Interface definition:** d Decapsulates key material.

[encapsulatedSize\(\)](#page-266-4) bytes).

in *reservedIndex* An optional index of reserved Object slot that should be used

— AUTOSAR CONFIDENTIAL —

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *input* An input buffer (its size should be equal

in *allowedUsage* Allowed usage scope of the target seed.

the heap.

**MemRegion** *input,* **SecretSeed::Usage\_t** *allowedUsage =* **AL-LOW\_KDF\_MATERIAL\_ANY\_USAGE***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure vir-**

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02209,](#page-39-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Additional Inherited Members**

<span id="page-233-0"></span>**9.37.1 Detailed Description**

**uptr\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Parameters**

234 of 412

anism (KEM) Private key Context interface

<span id="page-233-1"></span>**9.37.2 Member Typedef Documentation**

<span id="page-233-3"></span>**9.37.3 Member Function Documentation**

**tual], [noexcept]**

AUTOSAR AP Release 18-03

A unique pointer to [SecretSeed](#page-295-3) object, which keeps the key material decapsu-

Returned [Key](#page-220-5) Material object should be used for derivation of a symmetric key. Produced [SecretSeed](#page-295-3) object has following attributes: session, non-exportable,

> *[CryptoLogicError](#page-147-3)* if the context was not initialized by a public key value. *[CryptoInvalidArgument](#page-146-6)* if the output.size() is not enough to store the result.

> > impossible.

*input,* **KeyDeriveFuncCtx &** *kdf,* **AlgId\_t** *kekAlgId,* **ReadOnlyMemRegion** ∗ *salt =* **nullptr***,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure**

<span id="page-234-0"></span>**9.37.3.2 virtual SymmetricKey::uptrc\_t decapsulateKey ( ReadOnlyMemRegion**

<span id="page-234-1"></span>**[SWS\_CRYPTO\_21412] Interface definition:** d Decapsulates [Key](#page-220-5) Encryption [Key](#page-220-5)

[encapsulatedSize\(\)](#page-266-4) bytes).

for the target KEK production.

instance of the target key).

in *salt* Optional salt value (if used, it should be unique for each

in *kdf* Context of a [Key](#page-220-5) Derivation Function, which should be used

— AUTOSAR CONFIDENTIAL —

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Returns

Note

**Exceptions**

(KEK).

**Parameters**

235 of 412

lated from the input buffer.

AlgID = this KEM AlgID.

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**virtual], [noexcept]**

in *kekAlgId* Algorithm ID of target KEK.

in *input* An input buffer (its size should be equal

AUTOSAR AP Release 18-03

in *ctxLabel* Optional application specific "context label" (it can identify

in *params* An optional pointer to Domain Parameters required for full

in *reservedIndex* An optional index of reserved Object slot that should be used

A unique pointer to a Symmetric [Key](#page-220-5) object derived from a key material decap-

Produced [SymmetricKey](#page-327-1) object has following attributes: session, non-

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

This method can be used for direct production of the target key, without creation

*[CryptoInvalidArgument](#page-146-6)* if kekAlgId specifies incorrect

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a private key value.

*[CryptoRuntimeError](#page-203-2)* if (params != nullptr), but the

impossible.

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02115,](#page-36-4)*

— AUTOSAR CONFIDENTIAL —

incomplete state.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

algorithm or the input.size() is not equal to [encapsulatedSize\(\)](#page-266-4).

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

domain parameters object has

S-boxes of GOST28147-89).

the heap.

exportable, [Key](#page-220-5) Usage: ALLOW\_KEY\_IMPORTING.

to the dependency field of the generated key object.

completed state (see [DomainParameters\)](#page-210-4)!

of the intermediate [SecretSeed](#page-295-3) object.

sulated from the input block.

Returns

Note

**Exceptions**

<span id="page-235-0"></span>*[RS\\_CRYPTO\\_02404\)](#page-45-1)*

236 of 412

purpose of the target key and/or communication parties).

specification of the symmetric transformation (e.g. variable

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

<span id="page-236-0"></span>**9.38 KeyDeriveFuncCtx Interface Reference**

KeyDeriveFuncCtx

KeyDeriveFuncCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoContext

CryptoPrimitiveId

CustomDisposable

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for KeyDeriveFuncCtx:

Collaboration diagram for KeyDeriveFuncCtx:

237 of 412

AUTOSAR AP Release 18-03

• typedef std::unique\_ptr< [KeyDeriveFuncCtx,](#page-235-0) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-238-7)

• virtual std::uint32\_t [configIterations](#page-238-6) (std::uint32\_t iterations=0) noexcept(true)=0 • virtual [SymmetricKey::uptrc\\_t](#page-328-4) [deriveKey](#page-238-5) [\(AlgId\\_t](#page-155-4) targetAlgId, [Key::Usage\\_t](#page-223-6) allowedUsage, const [KeyMaterial](#page-266-5) &sourceKM, [ReadOnlyMemRegion](#page-88-11) ∗salt=nullptr, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, bool isSession=true, bool isExportable=false, [DomainParameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIn](#page-98-8)[dex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP,](#page-99-8) std::uint32\_t iterations=0)

• virtual [SymmetricKey::uptrc\\_t](#page-328-4) [deriveKey](#page-240-1) [\(AlgId\\_t](#page-155-4) targetAlgId, [Key::Usage\\_t](#page-223-6) allowedUsage, const [KeyMaterial](#page-266-5) &sourceKM, const [SecretSeed](#page-295-3) &salt, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, bool isSession=true, bool isExportable=false, [DomainParameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIn](#page-98-8)[dex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP,](#page-99-8) std::uint32\_t iterations=0)

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [deriveSeed](#page-242-1) [\(AlgId\\_t](#page-155-4) targetAlgId, [Secret-](#page-297-5)[Seed::Usage\\_t](#page-297-5) allowedUsage, const [KeyMaterial](#page-266-5) &sourceKM, [ReadOnly-](#page-88-11)[MemRegion](#page-88-11) ∗salt=nullptr, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, bool isSession=true, bool isExportable=false, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)[LOC\\_OBJECT\\_ON\\_HEAP,](#page-99-8) std::uint32\_t iterations=0) const noexcept(false)=0 • virtual [SecretSeed::uptrc\\_t](#page-297-6) [deriveSeed](#page-243-1) [\(AlgId\\_t](#page-155-4) targetAlgId, [Secret-](#page-297-5)[Seed::Usage\\_t](#page-297-5) allowedUsage, const [KeyMaterial](#page-266-5) &sourceKM, const [Se](#page-295-3)[cretSeed](#page-295-3) &salt, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, bool isSession=true, bool isExportable=false, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)[LOC\\_OBJECT\\_ON\\_HEAP,](#page-99-8) std::uint32\_t iterations=0) const noexcept(false)=0

<span id="page-237-1"></span>**[SWS\_CRYPTO\_21500] Interface definition:** d [Key](#page-220-5) Derivation Function interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Public Types**

**Public Member Functions**

const noexcept(false)=0

const noexcept(false)=0

**Additional Inherited Members**

<span id="page-237-0"></span>**9.38.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02103\)](#page-34-1)*

238 of 412

AUTOSAR AP Release 18-03

<span id="page-238-0"></span>**9.38.2 Member Typedef Documentation**

<span id="page-238-2"></span>**9.38.3 Member Function Documentation**

**[pure virtual], [noexcept]**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

that will be applied by default.

**Parameters**

Returns

ber.

**Parameters**

239 of 412

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

key material (with optional public salt).

Note

<span id="page-238-1"></span>**9.38.2.1 typedef std::unique\_ptr**<**KeyDeriveFuncCtx, CustomDeleter**> **uptr\_t**

<span id="page-238-7"></span>**[SWS\_CRYPTO\_21501] Interface definition:** d Unique smart pointer of the interface.

<span id="page-238-3"></span>**9.38.3.1 virtual std::uint32\_t configIterations ( std::uint32\_t** *iterations =* **0 )**

<span id="page-238-6"></span>**[SWS\_CRYPTO\_21511] Interface definition:** d Configure the number of iterations

Implementation can restrict minimal and/or maximal value of the iterations num-

<span id="page-238-4"></span>**9.38.3.2 virtual SymmetricKey::uptrc\_t deriveKey ( AlgId\_t** *targetAlgId,*

<span id="page-238-5"></span>**[SWS\_CRYPTO\_21512] Interface definition:** d Derive a symmetric key from provided

in *targetAlgId* Target symmetric algorithm identifier (also defines a target

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Key::Usage\_t** *allowedUsage,* **const KeyMaterial &** *sourceKM,* **Read-OnlyMemRegion** ∗ *salt =* **nullptr***,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **bool** *isSession =* **true***,* **bool** *isExportable =* **false***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP***,* **std::uint32\_t** *iterations*

in *iterations* Requred number of the base function iterations (0 means

implementation default number).

Actual number of iterations configured in the context now.

*=* **0 ) const [pure virtual], [noexcept]**

key-length).

AUTOSAR AP Release 18-03

in *allowedUsage* Allowed usage scope of the target key.

key (if true).

the heap.

completed state (see [DomainParameters\)](#page-210-4)!

to the dependency field of the produced key object.

with different meaning separated by single 0x00 byte.

Returns

**Exceptions**

240 of 412

Note

in *sourceKM* Source key material for the key derivation execution. in *salt* Optional salt value (if used, it should be unique for each

in *ctxLabel* Optional application specific "context label" (it can identify

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key (if true). in *params* An optional pointer to Domain Parameters required for full

in *reservedIndex* An optional index of reserved Object slot that should be used

in *iterations* Requred number of base function iterations (0 means the

purpose of the target key and/or communication parties).

specification of the symmetric transformation (e.g. variable

for this allocation or default marker, which says to allocate on

instance of the target key).

S-boxes of GOST28147-89).

current default number).

Unique smart pointer to created instance of derived symetric key.

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

The byte sequence provided via argument ctxLabel can include a few fields

algId.

*[CryptoInvalidArgument](#page-146-6)* if any of arguments is incorrect.

— AUTOSAR CONFIDENTIAL —

*[CryptoRuntimeError](#page-203-2)* if provided domain parameters object is

*[CryptoRuntimeError](#page-203-2)* if permissions associated with an object

not in the completed state or its content (at least algorithm) is incompatible with

presented by the secret argument disallow its usage in this context.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

by the "allowed usage" restrictions of the

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

provided sourceKM object.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible. *[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02111,](#page-35-1) [RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02115,](#page-36-4)*

<span id="page-240-0"></span>**9.38.3.3 virtual SymmetricKey::uptrc\_t deriveKey ( AlgId\_t** *targetAlgId,*

<span id="page-240-1"></span>**[SWS\_CRYPTO\_21513] Interface definition:** d Derive a symmetric key from provided

in *targetAlgId* Target symmetric algorithm identifier (also defines a target

in *salt* A secret salt value (an additional secret value independent

in *ctxLabel* Optional application specific "context label" (it can identify

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key (if true). in *params* An optional pointer to Domain Parameters required for full

— AUTOSAR CONFIDENTIAL —

S-boxes of GOST28147-89).

purpose of the target key and/or communication parties).

specification of the symmetric transformation (e.g. variable

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *sourceKM* Source key material for the key derivation execution.

**[pure virtual], [noexcept]**

key-length).

key (if true).

in *allowedUsage* Allowed usage scope of the target key.

from the sourceKM).

**Key::Usage\_t** *allowedUsage,* **const KeyMaterial &** *sourceKM,* **const SecretSeed &** *salt,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **bool** *isSession =* **true***,* **bool** *isExportable =* **false***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP***,* **std::uint32\_t** *iterations =* **0 ) const**

*[RS\\_CRYPTO\\_02404\)](#page-45-1)*

key material (with secret salt).

**Parameters**

241 of 412

AUTOSAR AP Release 18-03

in *reservedIndex* An optional index of reserved Object slot that should be used

in *iterations* Requred number of base function iterations (0 means the

current default number).

Unique smart pointer to created instance of derived symetric key.

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

The byte sequence provided via argument ctxLabel can include a few fields

algId.

*[CryptoInvalidArgument](#page-146-6)* if any of arguments is incorrect.

impossible. *[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02111,](#page-35-1) [RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02115,](#page-36-4)*

— AUTOSAR CONFIDENTIAL —

*[CryptoRuntimeError](#page-203-2)* if provided domain parameters object is

*[CryptoRuntimeError](#page-203-2)* if permissions associated with an object

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

not in the completed state or its content (at least algorithm) is incompatible with

presented by the secret argument disallow its usage in this context.

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

by the "allowed usage" restrictions of the provided sourceKM or salt objects.

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

the heap.

completed state (see [DomainParameters\)](#page-210-4)!

to the dependency field of the produced key object.

with different meaning separated by single 0x00 byte.

Returns

**Exceptions**

*[RS\\_CRYPTO\\_02404\)](#page-45-1)*

242 of 412

Note

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

<span id="page-242-0"></span>**9.38.3.4 virtual SecretSeed::uptrc\_t deriveSeed ( AlgId\_t** *targetAlgId,* **Secret-**

<span id="page-242-1"></span>**[SWS\_CRYPTO\_21514] Interface definition:** d Derive a "slave" key material (secret

in *targetAlgId* Target symmetric algorithm identifier (also defines a target

in *ctxLabel* Optional application specific "context label" (it can identify

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key material (if

in *reservedIndex* An optional index of reserved Object slot that should be used

Unique smart pointer to created [SecretSeed](#page-295-3) object, which keeps the derived

The byte sequence provided via argument ctxLabel can include a few fields

*[CryptoInvalidArgument](#page-146-6)* if any of arguments is incorrect.

— AUTOSAR CONFIDENTIAL —

in *iterations* Requred number of base function iterations (0 means the

purpose of the target key and/or communication parties).

for this allocation or default marker, which says to allocate on

*[CryptoRuntimeError](#page-203-2)* if permissions associated with an object

presented by the secret argument disallow its usage in this context.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *sourceKM* Source key material for the key derivation execution. in *salt* Optional salt value (if used, it should be unique for each

instance of the target key).

key material (if true).

current default number).

with different meaning separated by single 0x00 byte.

true).

the heap.

seed) from provided "master" key material (with optional public salt).

seed-length).

in *allowedUsage* Allowed usage scope of the target seed.

**Parameters**

Returns

Note

**Exceptions**

243 of 412

key material.

**Seed::Usage\_t** *allowedUsage,* **const KeyMaterial &** *sourceKM,* **Read-OnlyMemRegion** ∗ *salt =* **nullptr***,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **bool** *isSession =* **true***,* **bool** *isExportable =* **false***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP***,* **std::uint32\_t** *iterations =* **0 ) const [pure virtual], [noexcept]**

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

by the "allowed usage" restrictions of the

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

provided sourceKM object.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible. *[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

*=* **0 ) const [pure virtual], [noexcept]**

seed) from provided "master" key material (with secret salt).

seed-length).

in *allowedUsage* Allowed usage scope of the target seed.

from the sourceKM).

key material (if true).

current default number).

true).

the heap.

**Parameters**

244 of 412

<span id="page-243-0"></span>**9.38.3.5 virtual SecretSeed::uptrc\_t deriveSeed ( AlgId\_t** *targetAlgId,* **Secret-**

<span id="page-243-1"></span>**[SWS\_CRYPTO\_21515] Interface definition:** d Derive a "slave" key material (secret

in *targetAlgId* Target symmetric algorithm identifier (also defines a target

in *salt* A secret salt value (an additional secret value independent

in *ctxLabel* Optional application specific "context label" (it can identify

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key material (if

in *reservedIndex* An optional index of reserved Object slot that should be used

— AUTOSAR CONFIDENTIAL —

in *iterations* Requred number of base function iterations (0 means the

purpose of the target key and/or communication parties).

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *sourceKM* Source key material for the key derivation execution.

**Seed::Usage\_t** *allowedUsage,* **const KeyMaterial &** *sourceKM,* **const SecretSeed &** *salt,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **bool** *isSession =* **true***,* **bool** *isExportable =* **false***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP***,* **std::uint32\_t** *iterations*

AUTOSAR AP Release 18-03

Unique smart pointer to created [SecretSeed](#page-295-3) object, which keeps the derived

The byte sequence provided via argument ctxLabel can include a few fields

*[CryptoInvalidArgument](#page-146-6)* if any of arguments is incorrect.

impossible. *[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

*[CryptoRuntimeError](#page-203-2)* if permissions associated with an object

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

presented by the secret argument disallow its usage in this context.

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

by the "allowed usage" restrictions of the provided sourceKM or salt objects.

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

with different meaning separated by single 0x00 byte.

<span id="page-244-0"></span>c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

— AUTOSAR CONFIDENTIAL —

Returns

Note

**Exceptions**

245 of 412

key material.

AUTOSAR AP Release 18-03

<span id="page-245-0"></span>**9.39 KeyDiversifierCtx Interface Reference**

KeyDiversifierCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for KeyDiversifierCtx:

246 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for KeyDiversifierCtx:

**Public Types**

247 of 412

**Public Member Functions**

KeyDiversifierCtx

• typedef std::unique\_ptr< [KeyDiversifierCtx,](#page-244-0) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-247-7)

• virtual std::size\_t [getTargetKeyBitLength](#page-248-5) () const noexcept(true)=0

[mainParameters::sptrc\\_t](#page-212-11) params=nullptr) noexcept(false)=0

• virtual void [init](#page-248-3) [\(ReadOnlyMemRegion](#page-88-11) appFiller, [AlgId\\_t](#page-155-4) targetAlgId[=AL-](#page-92-12)[GID\\_ANY,](#page-92-12) [Key::Usage\\_t](#page-223-6) allowedUsage[=ALLOW\\_PROTOTYPED\\_ONLY,](#page-92-13) [Do-](#page-212-11)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual std::size\_t [getKeyIdSize](#page-247-6) () const noexcept(true)=0 • virtual std::size\_t [getFillerSize](#page-248-4) () const noexcept(true)=0

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

• virtual void [init](#page-250-1) (const [SecretSeed](#page-295-3) &appFiller, [AlgId\\_t](#page-155-4) targetAlgId[=ALGID\\_ANY,](#page-92-12) [Key::Usage\\_t](#page-223-6) allowedUsage[=ALLOW\\_PROTOTYPED\\_ONLY,](#page-92-13) [DomainParame-](#page-212-11)

• virtual [SymmetricKey::uptrc\\_t](#page-328-4) [diversify](#page-252-1) [\(ReadOnlyMemRegion](#page-88-11) targetKeyId, bool isSession=true, bool isExportable=false, [ReservedObjectIndex\\_t](#page-98-8) reservedIn-

<span id="page-247-5"></span>**[SWS\_CRYPTO\_21600] Interface definition:** d Interface of Symmetric Keys Diversi-

<span id="page-247-2"></span>**9.39.2.1 typedef std::unique\_ptr**<**KeyDiversifierCtx, CustomDeleter**> **uptr\_t**

<span id="page-247-7"></span>**[SWS\_CRYPTO\_21601] Interface definition:** d Unique smart pointer of the interface.

<span id="page-247-4"></span>**9.39.3.1 virtual std::size\_t getKeyIdSize ( ) const [pure virtual], [noex-**

<span id="page-247-6"></span>**[SWS\_CRYPTO\_21611] Interface definition:** d Returns a fixed size of the target key

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual [Key::Usage\\_t](#page-223-6) [getTargetAllowedUsage](#page-251-2) () const noexcept(true)=0

[ters::sptrc\\_t](#page-212-11) params=nullptr) noexcept(false)=0

**Additional Inherited Members**

<span id="page-247-0"></span>**9.39.1 Detailed Description**

fication algorithms Context.

<span id="page-247-1"></span>**9.39.2 Member Typedef Documentation**

<span id="page-247-3"></span>**9.39.3 Member Function Documentation**

ID required by diversification algorithm.

Size of the key ID in bytes.

c*[\(RS\\_CRYPTO\\_02103\)](#page-34-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**cept]**

Returns

248 of 412

• virtual [AlgId\\_t](#page-155-4) [getTargetAlgId](#page-251-3) () const noexcept(true)=0

dex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

AUTOSAR AP Release 18-03

Returned value is constant for each instance of the interface, i.e. independent

<span id="page-248-0"></span>**9.39.3.2 virtual std::size\_t getFillerSize ( ) const [pure virtual], [noex-**

<span id="page-248-4"></span>**[SWS\_CRYPTO\_21612] Interface definition:** d Returns a fixed size of an application

Returned value is constant for each instance of the interface, i.e. independent

<span id="page-248-1"></span>**9.39.3.3 virtual std::size\_t getTargetKeyBitLength ( ) const [pure vir-**

<span id="page-248-5"></span>**[SWS\_CRYPTO\_21613] Interface definition:** d Returns the bit-length of target (diver-

Returned value is configured by the context factory method, i.e. independent

<span id="page-248-2"></span>**9.39.3.4 virtual void init ( ReadOnlyMemRegion** *appFiller,* **AlgId\_t**

<span id="page-248-3"></span>**[SWS\_CRYPTO\_21614] Interface definition:** d Executes initialisation of the diversifier

— AUTOSAR CONFIDENTIAL —

**nullptr ) [pure virtual], [noexcept]**

*targetAlgId =* **ALGID\_ANY***,* **Key::Usage\_t** *allowedUsage =* **AL-LOW\_PROTOTYPED\_ONLY***,* **DomainParameters::sptrc\_t** *params =*

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

from configuration by the [init\(\)](#page-248-3) call.

specific "filler" required by the diversificator initialization.

Size of the application specific filler in bytes.

The length of target (diversified) keys in bits.

from configuration by the [init\(\)](#page-248-3) calls.

context by setting a public "filler" value.

from configuration by the [init\(\)](#page-248-3) call.

**tual], [noexcept]**

Note

Returns

sified) keys.

Returns

249 of 412

Note

Note

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

**Parameters**

Note

**Exceptions**

250 of 412

in *appFiller* An application specific "filler" value.

to the dependency field of the generated key object.

cause it is ignored in any case.

*[RS\\_CRYPTO\\_02111,](#page-35-1) [RS\\_CRYPTO\\_02115\)](#page-36-4)*

also satisfied)!

in *targetAlgId* Identifier of target symmetric crypto algorithm.

S-boxes of GOST28147-89).

in *allowedUsage* Flags that define a list of allowed transformations' types in which the target key can be used. in *params* An optional pointer to Domain Parameters required for full

specification of the symmetric transformation (e.g. variable

*[CryptoInvalidArgument](#page-146-6)* if size of the appFiller is incorrect, i.e.

if (appFiller.size() <

getTargetKeyLength().

the incompleted state or has

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

cryptographic algorithm different from a symmetric one with key length equal to

slave key incompatible with prototyped value of the master key loaded to the

provided domain parameters object is in

[getFillerSize\(\)\)](#page-248-4).

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoRuntimeError](#page-203-2)* if allowedUsage specifies usage of the

inappropriate type!

If [\(getFillerSize\(\)](#page-248-4) == 0) then the appFiller argument can have 0 size, be-

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

If (targetAlgId == ALGID\_ANY) then a diversified key can be loaded to any symmetric context that supports same key length (if the "allowed usage" flags are

*[CryptoInvalidArgument](#page-146-6)* if targetAlgId specifies a

value.

content. *[CryptoRuntimeError](#page-203-2)* if (params != nullptr) and

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02108,](#page-35-3)*

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

<span id="page-250-0"></span>**9.39.3.5 virtual void init ( const SecretSeed &** *appFiller,* **AlgId\_t**

<span id="page-250-1"></span>**[SWS\_CRYPTO\_21615] Interface definition:** d Executes initialisation of the diversifier

in *allowedUsage* Flags that define a list of allowed transformations' types in which the target key can be used. in *params* An optional pointer to Domain Parameters required for full

**nullptr ) [pure virtual], [noexcept]**

in *targetAlgId* Identifier of target symmetric crypto algorithm.

S-boxes of GOST28147-89).

in *appFiller* An application specific "filler" value.

to the dependency field of the generated key object.

context by setting a secret "filler" value.

cause it is ignored in any case.

also satisfied)!

**Parameters**

Note

**Exceptions**

251 of 412

*targetAlgId =* **ALGID\_ANY***,* **Key::Usage\_t** *allowedUsage =* **AL-LOW\_PROTOTYPED\_ONLY***,* **DomainParameters::sptrc\_t** *params =*

specification of the symmetric transformation (e.g. variable

If [\(getFillerSize\(\)](#page-248-4) == 0) then the appFiller argument can have 0 size, be-

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

If (targetAlgId == ALGID\_ANY) then a diversified key can be loaded to any symmetric context that supports same key length (if the "allowed usage" flags are

*[CryptoInvalidArgument](#page-146-6)* if targetAlgId specifies a

value.

content.

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if size of the appFiller is incorrect (i.e.

appFiller.size() < [getFillerSize\(\)](#page-248-4)).

getTargetKeyLength().

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoRuntimeError](#page-203-2)* if allowedUsage specifies usage of the

cryptographic algorithm different from a symmetric one with key length equal to

slave key incompatible with prototyped value of the master key loaded to the

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

provided domain parameters object is in

by the "allowed usage" restrictions of the

the incompleted state or has

provided appFiller object.

inappropriate type!

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02107,](#page-34-3) [RS\\_CRYPTO\\_02108,](#page-35-3)*

<span id="page-251-0"></span>**9.39.3.6 virtual AlgId\_t getTargetAlgId ( ) const [pure virtual], [noex-**

<span id="page-251-3"></span>**[SWS\_CRYPTO\_21616] Interface definition:** d Returns a symmetric algorithm ID of

Symmetric algorithm ID of target keys, configured by last call of the [init\(\)](#page-248-3)

If the context was not configured yet by a call of the [init\(\)](#page-248-3) method then AL-

<span id="page-251-1"></span>**9.39.3.7 virtual Key::Usage\_t getTargetAllowedUsage ( ) const [pure vir-**

<span id="page-251-2"></span>**[SWS\_CRYPTO\_21617] Interface definition:** d Returns allowed key usage of target

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*[RS\\_CRYPTO\\_02111\)](#page-35-1)*

target (slave) keys.

method.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

(slave) keys.

Returns

252 of 412

Returns

Note

**cept]**

GID\_UNDEFINED should be returned.

**tual], [noexcept]**

Allowed key usage of target keys.

*[CryptoRuntimeError](#page-203-2)* if (params != nullptr) and

AUTOSAR AP Release 18-03

Returned value depends from the master key prototype and the argument tar-

If the context was not configured yet by a call of the [init\(\)](#page-248-3) method then a

<span id="page-252-0"></span>**9.39.3.8 virtual SymmetricKey::uptrc\_t diversify ( ReadOnlyMemRegion** *tar-*

<span id="page-252-1"></span>**[SWS\_CRYPTO\_21618] Interface definition:** d Executes the key diversification from

in *isSession* Defines the "session" (or "temporary") attribute for the target

in *isExportable* Defines the exportability attribute for the target key (if true). in *reservedIndex* An optional index of reserved object slot that should be used

for this allocation or default marker, which says to allocate on

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoLogicError](#page-147-3)* if (0 < [getFillerSize\(\)\)](#page-248-4), but the

incorrect, e.g. if

[getKeyIdSize\(\)\)](#page-247-6).

context was not initialized by a "filler" value via call of the [init\(\)](#page-248-3) method.

(targetKeyId.size() <

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

value.

*[CryptoInvalidArgument](#page-146-6)* if size of the targetKeyId are

— AUTOSAR CONFIDENTIAL —

*getKeyId,* **bool** *isSession =* **true***,* **bool** *isExportable =* **false***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP )**

getAlgId of last call of the [init\(\)](#page-248-3) method.

prototyped value of the master key should be returned.

**const [pure virtual], [noexcept]**

key (if true).

the heap.

Unique smart pointer to the diversified slave key.

in *targetKeyId* ID of a target key.

Note

c*[\(RS\\_CRYPTO\\_02008\)](#page-33-3)*

provided key ID.

**Parameters**

Returns

**Exceptions**

253 of 412

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

> DecryptPrivateCtx KeyAgreePrivateCtx KeyDecapsulatePrivateCtx SigEncodePrivateCtx SignPrivateCtx X509RequestSignerCtx EncryptPublicCtx KeyEncapsulatePublicCtx MsgRecoveryPublicCtx VerifyPublicCtx KeyDiversifierCtx MessageAuthCodeCtx RandomGeneratorCtx StreamCipherCtx SymmetricBlockCipherCtx SymmetricKeyWrapCtx

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AuthStreamCipherCtx

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

PrivateKeyContext

PublicKeyContext

SymmetricKeyContext

KeyedContext

— AUTOSAR CONFIDENTIAL —

<span id="page-253-1"></span>c*[\(RS\\_CRYPTO\\_02113,](#page-36-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Inheritance diagram for KeyedContext:

<span id="page-253-0"></span>**9.40 KeyedContext Interface Reference**

CustomDisposable CryptoPrimitiveId CryptoContext

254 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for KeyedContext:

**Public Member Functions**

cept(true)=0

cept(true)=0

tographic contextes.

255 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Additional Inherited Members**

<span id="page-254-0"></span>**9.40.1 Detailed Description**

KeyedContext

• virtual bool [isKeyBitLengthSupported](#page-255-5) (std::size\_t keyBitLength) const noex-

• virtual std::size\_t [actualKeyBitLength](#page-255-8) [\(COUID](#page-102-4) ∗keyId=nullptr) const noex-

<span id="page-254-1"></span>**[SWS\_CRYPTO\_21700] Interface definition:** d A common interface of all keyed cryp-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual std::size\_t [minKeyBitLength](#page-255-6) () const noexcept(true)=0 • virtual std::size\_t [maxKeyBitLength](#page-255-7) () const noexcept(true)=0

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-255-0"></span>**9.40.2 Member Function Documentation**

in *keyBitLength* Length of the key in bits.

Minimal supported length of the key in bits.

Maximal supported length of the key in bits.

**const [pure virtual], [noexcept]**

length by the context.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

loaded to the context.

length in bits.

Returns

256 of 412

**[noexcept]**

**[noexcept]**

**Parameters**

Returns

in bits. Returns **const [pure virtual], [noexcept]**

<span id="page-255-1"></span>**9.40.2.1 virtual bool isKeyBitLengthSupported ( std::size\_t** *keyBitLength* **)**

<span id="page-255-5"></span>**[SWS\_CRYPTO\_21711] Interface definition:** d Verify supportness of specific key

true if provided value of the key length is supported by the context.

<span id="page-255-2"></span>**9.40.2.2 virtual std::size\_t minKeyBitLength ( ) const [pure virtual],**

<span id="page-255-6"></span>**[SWS\_CRYPTO\_21712] Interface definition:** d Returns minimal supported key length

<span id="page-255-3"></span>**9.40.2.3 virtual std::size\_t maxKeyBitLength ( ) const [pure virtual],**

<span id="page-255-7"></span>**[SWS\_CRYPTO\_21713] Interface definition:** d Returns maximal supported key

<span id="page-255-4"></span>**9.40.2.4 virtual std::size\_t actualKeyBitLength ( COUID** ∗ *keyId =* **nullptr )**

<span id="page-255-8"></span>**[SWS\_CRYPTO\_21714] Interface definition:** d Returns actual bit-length of a key

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

out *keyId* Optional pointer to a buffer for saving an [COUID](#page-102-4) of a key now loaded

KeyEncapsulatePublicCtx

— AUTOSAR CONFIDENTIAL —

KeyEncapsulator

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Actual length of a key (now set to the algorithm context) in bits.

If any key was not set to the context yet then 0 is returned.

<span id="page-256-0"></span>**9.41 KeyEncapsulatePublicCtx Interface Reference**

Inheritance diagram for KeyEncapsulatePublicCtx:

**Parameters**

Returns

257 of 412

<span id="page-256-1"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Note

to the context.

AUTOSAR AP Release 18-03

Collaboration diagram for KeyEncapsulatePublicCtx:

KeyEncapsulatePublicCtx

• typedef std::unique\_ptr< [KeyEncapsulatePublicCtx,](#page-256-1) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-258-7)

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [encapsulateSeed](#page-258-5) [\(WritableMemRegion](#page-88-10) output, std::size\_t &outSize, [SecretSeed::Usage\\_t](#page-297-5) allowedUsage[=AL-](#page-95-6)[LOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-95-6) [ReservedObjectIndex\\_t](#page-98-8) reservedIn-

[SecretSeed::uptrc\\_t](#page-297-6) [encapsulateSeed](#page-260-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &output, [SecretSeed::Usage\\_t](#page-297-5) allowedUsage[=ALLOW\\_KDF\\_MATERIAL\\_ANY\\_USAGE,](#page-95-6)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

dex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

KeyEncapsulator

PublicKeyContext

**Public Types**

258 of 412

**Public Member Functions**

• template<typename Alloc >

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

[ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const

• virtual [SymmetricKey::uptrc\\_t](#page-328-4) [encapsulateKey](#page-261-1) [\(WritableMemRegion](#page-88-10) output, std::size\_t &outSize, [KeyDeriveFuncCtx](#page-235-0) &kdf, [AlgId\\_t](#page-155-4) kekAlgId, [ReadOnly-](#page-88-11)[MemRegion](#page-88-11) ∗salt=nullptr, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, [DomainPa](#page-212-11)[rameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

[SymmetricKey::uptrc\\_t](#page-328-4) [encapsulateKey](#page-263-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &output, [KeyDeriveFuncCtx](#page-235-0) &kdf, [AlgId\\_t](#page-155-4) kekAlgId, [ReadOnlyMemRegion](#page-88-11) ∗salt=nullptr, [ReadOnlyMemRegion](#page-88-11) ∗ctxLabel=nullptr, [DomainParame](#page-212-11)[ters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

<span id="page-258-6"></span>**[SWS\_CRYPTO\_21800] Interface definition:** d Asymmetric [Key](#page-220-5) Encapsulation Mech-

<span id="page-258-2"></span>**9.41.2.1 typedef std::unique\_ptr**<**KeyEncapsulatePublicCtx, CustomDeleter**>

<span id="page-258-7"></span>**[SWS\_CRYPTO\_21801] Interface definition:** d Unique smart pointer of the interface.

<span id="page-258-4"></span>**9.41.3.1 virtual SecretSeed::uptrc\_t encapsulateSeed ( WritableMemRegion**

<span id="page-258-5"></span>**[SWS\_CRYPTO\_21811] Interface definition:** d Encapsulates key material (seed).

— AUTOSAR CONFIDENTIAL —

*output,* **std::size\_t &** *outSize,* **SecretSeed::Usage\_t** *allowedUsage =* **ALLOW\_KDF\_MATERIAL\_ANY\_USAGE***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure virtual],**

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02209,](#page-39-3) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

noexcept(false)

• template<typename Alloc >

**Additional Inherited Members**

<span id="page-258-0"></span>**9.41.1 Detailed Description**

**uptr\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

259 of 412

anism (KEM) Public key Context interface

<span id="page-258-1"></span>**9.41.2 Member Typedef Documentation**

<span id="page-258-3"></span>**9.41.3 Member Function Documentation**

**[noexcept]**

AUTOSAR AP Release 18-03

out *output* An output buffer (its size should be at least outputSize()

out *outSize* A variable for getting the actual size of output data (encapsulated key) in bytes.

in *reservedIndex* An optional index of reserved Object slot that should be

A unique pointer to [SecretSeed](#page-295-3) obhect, which keeps the randomly renerated

Only first [encapsulatedSize\(\)](#page-266-4) bytes of the output buffer can be updated by

Produced [SecretSeed](#page-295-3) object has following attributes: session, non-exportable,

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a public key value. *[CryptoInvalidArgument](#page-146-6)* if the output.size() is not enough to store the result.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

(reservedIndex ==

impossible.

— AUTOSAR CONFIDENTIAL —

is busy yet or it was not allocated or if

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Returned key material should be used for derivation of a symmetric key.

used for this allocation or default marker, which says to

in *allowedUsage* Allowed usage scope of the target seed.

allocate on the heap.

bytes).

key material encapsulated to the output buffer.

**Parameters**

Returns

Note

**Exceptions**

260 of 412

this method.

AlgID = this KEM AlgID.

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

<span id="page-260-0"></span>**9.41.3.2 SecretSeed::uptrc\_t encapsulateSeed ( std::vector**< **byte\_t,**

<span id="page-260-1"></span>**[SWS\_CRYPTO\_21812] Interface definition:** d Encapsulates key encryption mate-

out *output* A managed container for output data, i.e. for the

outputSize() bytes).

in *reservedIndex* An optional index of reserved Object slot that should be

A unique pointer to [SecretSeed](#page-295-3) obhect, which keeps the randomly renerated

This method sets the size of the output container according to actually saved

Produced [SecretSeed](#page-295-3) object has following attributes: session, non-exportable,

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a public key value.

enough to store the result.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*[CryptoInvalidArgument](#page-146-6)* if the output.capacity() is not

— AUTOSAR CONFIDENTIAL —

Returned key material should be used for derivation of a symmetric key.

in *allowedUsage* Allowed usage scope of the target seed.

key material encapsulated to the output buffer.

allocate on the heap.

**[noexcept]**

*Alloc* Custom allocator type of the output container.

rial.

**Parameters**

Returns

Note

value.

**Exceptions**

261 of 412

AlgID = this KEM AlgID.

**Template Parameters**

**Alloc** > **&** *output,* **SecretSeed::Usage\_t** *allowedUsage =* **AL-LOW\_KDF\_MATERIAL\_ANY\_USAGE***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [inline],**

"encapsulated key" (its capacity should be at least

used for this allocation or default marker, which says to

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

ara::crypto::crypt

<span id="page-261-0"></span>**9.41.3.3 virtual SymmetricKey::uptrc\_t encapsulateKey ( WritableMemRegion**

<span id="page-261-1"></span>**[SWS\_CRYPTO\_21813] Interface definition:** d Encapsulates [Key](#page-220-5) Encryption [Key](#page-220-5)

out *output* An output buffer (its size should be at least outputSize()

in *kdf* Context of a [Key](#page-220-5) Derivation Function, which should be used

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out *outSize* A variable for getting the actual size of output data (encapsulated key) in bytes.

for the target KEK production.

*output,* **std::size\_t &** *outSize,* **KeyDeriveFuncCtx &** *kdf,* **AlgId\_t** *kekAlgId,* **ReadOnlyMemRegion** ∗ *salt =* **nullptr***,* **Read-OnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-LOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noexcept]**

::KeyEncapsulator::encapsulatedSize

encapsulateSeed

encapsulateKey

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

encapsulateSeed

bytes).

in *kekAlgId* Algorithm ID of target KEK.

Here is the call graph for this function:

(KEK).

**Parameters**

262 of 412

AUTOSAR AP Release 18-03

in *salt* Optional salt value (if used, it should be unique for each

in *ctxLabel* Optional application specific "context label" (it can identify

in *params* An optional pointer to Domain Parameters required for full

purpose of the target key and/or communication parties).

specification of the symmetric transformation (e.g. variable

used for this allocation or default marker, which says to

A unique pointer to a Symmetric [Key](#page-220-5) object derived from a randomly renerated

Only first [encapsulatedSize\(\)](#page-266-4) bytes of the output buffer should be updated

Produced [SymmetricKey](#page-327-1) object has following attributes: session, non-

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

This method can be used for direct production of the target key, without creation

*[CryptoInvalidArgument](#page-146-6)* if kekAlgId specifies incorrect

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a public key value.

*[CryptoRuntimeError](#page-203-2)* if (params != nullptr), but the

impossible.

— AUTOSAR CONFIDENTIAL —

incomplete state.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

enough to store the result.

domain parameters object has

algorithm or the output.size() is not

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

instance of the target key).

S-boxes of GOST28147-89). in *reservedIndex* An optional index of reserved Object slot that should be

allocate on the heap.

exportable, Allowed [Key](#page-220-5) Usage: ALLOW\_KEY\_EXPORTING.

material encapsulated to the output buffer.

completed state (see [DomainParameters\)](#page-210-4)!

of the intermediate [SecretSeed](#page-295-3) object.

to the dependency field of the produced key object.

Returns

Note

**Exceptions**

263 of 412

by this method.

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02115,](#page-36-4)*

<span id="page-263-0"></span>**9.41.3.4 SymmetricKey::uptrc\_t encapsulateKey ( std::vector**< **byte\_t, Alloc**

<span id="page-263-1"></span>**[SWS\_CRYPTO\_21814] Interface definition:** d Encapsulates [Key](#page-220-5) Encryption [Key](#page-220-5)

out *output* A managed container for output data, i.e. for the

outputSize() bytes).

in *kdf* Context of a [Key](#page-220-5) Derivation Function, which should be used

for the target KEK production.

instance of the target key).

S-boxes of GOST28147-89). in *reservedIndex* An optional index of reserved Object slot that should be

allocate on the heap.

in *salt* Optional salt value (if used, it should be unique for each

in *ctxLabel* Optional application specific "context label" (it can identify

in *params* An optional pointer to Domain Parameters required for full

> **&** *output,* **KeyDeriveFuncCtx &** *kdf,* **AlgId\_t** *kekAlgId,* **ReadOnlyMemRegion** ∗ *salt =* **nullptr***,* **ReadOnlyMemRegion** ∗ *ctxLabel =* **nullptr***,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const**

"encapsulated key" (its capacity should be at least

purpose of the target key and/or communication parties).

specification of the symmetric transformation (e.g. variable

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

used for this allocation or default marker, which says to

A unique pointer to a Symmetric [Key](#page-220-5) object derived from a randomly renerated

— AUTOSAR CONFIDENTIAL —

*[RS\\_CRYPTO\\_02404\)](#page-45-1)*

(KEK).

**Parameters**

Returns

264 of 412

**Template Parameters**

**[inline], [noexcept]**

*Alloc* Custom allocator type of the output container.

in *kekAlgId* Algorithm ID of target KEK.

material encapsulated to the output buffer.

AUTOSAR AP Release 18-03

algorithm or the output.size() is not

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Only first [encapsulatedSize\(\)](#page-266-4) bytes of the output buffer should be updated

Produced [SymmetricKey](#page-327-1) object has following attributes: session, non-

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

This method can be used for direct production of the target key, without creation

*[CryptoInvalidArgument](#page-146-6)* if kekAlgId specifies incorrect

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a public key value.

*[CryptoRuntimeError](#page-203-2)* if (params != nullptr), but the

impossible.

c*[\(RS\\_CRYPTO\\_02102,](#page-33-1) [RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02115,](#page-36-4)*

ara::crypto::crypt

— AUTOSAR CONFIDENTIAL —

::KeyEncapsulator::encapsulatedSize

encapsulateKey

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

incomplete state.

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

enough to store the result.

domain parameters object has

exportable, Allowed [Key](#page-220-5) Usage: ALLOW\_KEY\_EXPORTING.

completed state (see [DomainParameters\)](#page-210-4)!

of the intermediate [SecretSeed](#page-295-3) object.

to the dependency field of the produced key object.

Note

**Exceptions**

*[RS\\_CRYPTO\\_02404\)](#page-45-1)*

<span id="page-264-0"></span>265 of 412

Here is the call graph for this function:

encapsulateKey

by this method.

AUTOSAR AP Release 18-03

<span id="page-265-0"></span>**9.42 KeyEncapsulator Interface Reference**

• virtual std::size\_t [kekEntropy](#page-266-3) () const noexcept(true)=0

• virtual std::size\_t [encapsulatedSize](#page-266-4) () const noexcept(true)=0

KeyEncapsulator

KeyDecapsulatePrivateCtx KeyEncapsulatePublicCtx

<span id="page-265-4"></span>**[SWS\_CRYPTO\_21900] Interface definition:** d Basic interface of Asymmetric [Key](#page-220-5)

<span id="page-265-3"></span>**9.42.2.1 virtual** ∼**KeyEncapsulator ( ) [protected], [virtual], [default]**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Inheritance diagram for KeyEncapsulator:

**Public Member Functions**

**Protected Member Functions**

<span id="page-265-1"></span>**9.42.1 Detailed Description**

Encapsulation Mechanism (KEM)

c*[\(RS\\_CRYPTO\\_02209\)](#page-39-3)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

266 of 412

• virtual ∼[KeyEncapsulator](#page-265-5) ()=default

<span id="page-265-2"></span>**9.42.2 Constructor & Destructor Documentation**

<span id="page-265-5"></span>**[SWS\_CRYPTO\_21910] Interface definition:** d Virtual destructor.

AUTOSAR AP Release 18-03

<span id="page-266-0"></span>**9.42.3 Member Function Documentation**

Entropy of encapsulated key material in bits.

Size of the encapsulated data block in bytes.

**cept]**

sulated key material.

Returns

1).

data block. Returns

267 of 412

(minus 1).

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

<span id="page-266-5"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**[noexcept]**

Note

<span id="page-266-1"></span>**9.42.3.1 virtual std::size\_t kekEntropy ( ) const [pure virtual], [noex-**

<span id="page-266-3"></span>**[SWS\_CRYPTO\_21911] Interface definition:** d Returns entropy (bit-length) of encap-

For RSA system the returned value corresponds to the length of module N (minus

For DH-like system the returned value corresponds to the length of module q

<span id="page-266-2"></span>**9.42.3.2 virtual std::size\_t encapsulatedSize ( ) const [pure virtual],**

<span id="page-266-4"></span>**[SWS\_CRYPTO\_21912] Interface definition:** d Returns fixed size of the encapsulated

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

KeyMaterial

PrivateKey PublicKey SymmetricKey

• virtual std::size\_t [actualKeyBitLength](#page-267-4) () const noexcept(true)=0

general case it represents a non-saveable temporary entity)

<span id="page-267-2"></span>**9.43.2 Member Function Documentation**

**[noexcept]**

<span id="page-267-5"></span>**[SWS\_CRYPTO\_22000] Interface definition:** d Generalized [Key](#page-220-5) Material interface (in

<span id="page-267-3"></span>**9.43.2.1 virtual std::size\_t actualKeyBitLength ( ) const [pure virtual],**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-267-4"></span>**[SWS\_CRYPTO\_22011] Interface definition:** d Returns actual key length in bits.

Key PasswordCacheCtx SecretSeed

<span id="page-267-0"></span>**9.43 KeyMaterial Interface Reference**

Inheritance diagram for KeyMaterial:

**Public Member Functions**

<span id="page-267-1"></span>**9.43.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

268 of 412

AUTOSAR AP Release 18-03

Returns

269 of 412

Actual key length in bits.

<span id="page-268-0"></span>**9.44 MessageAuthCodeCtx Interface Reference**

MessageAuthCodeCtx

— AUTOSAR CONFIDENTIAL —

BufferedDigest

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for MessageAuthCodeCtx:

<span id="page-268-1"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

AUTOSAR AP Release 18-03

Collaboration diagram for MessageAuthCodeCtx:

MessageAuthCodeCtx

• typedef std::unique\_ptr< [MessageAuthCodeCtx,](#page-268-1) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-270-3)

<span id="page-269-1"></span>**[SWS\_CRYPTO\_22100] Interface definition:** d Keyed Message Authentication Code

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BufferedDigest

SymmetricKeyContext

**Public Types**

**Additional Inherited Members**

<span id="page-269-0"></span>**9.44.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02203\)](#page-37-1)*

270 of 412

Context interface definition (MAC/HMAC).

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-270-0"></span>**9.44.2 Member Typedef Documentation**

Inheritance diagram for MsgRecoveryPublicCtx:

**uptr\_t**

<span id="page-270-4"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

271 of 412

<span id="page-270-1"></span>**9.44.2.1 typedef std::unique\_ptr**<**MessageAuthCodeCtx, CustomDeleter**>

<span id="page-270-3"></span>**[SWS\_CRYPTO\_22101] Interface definition:** d Unique smart pointer of the interface.

MsgRecoveryPublicCtx

— AUTOSAR CONFIDENTIAL —

BlockCryptor

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-270-2"></span>**9.45 MsgRecoveryPublicCtx Interface Reference**

AUTOSAR AP Release 18-03

Collaboration diagram for MsgRecoveryPublicCtx:

MsgRecoveryPublicCtx

• typedef std::unique\_ptr< [MsgRecoveryPublicCtx,](#page-270-4) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-272-3)

<span id="page-271-1"></span>**[SWS\_CRYPTO\_22200] Interface definition:** d A public key context for asymmetric

sages, if the public key is generated appropriately and kept in secret.

— AUTOSAR CONFIDENTIAL —

Restricted groups of trusted subscribers can use this primitive for simultaneous provisioning of confidentiality, authenticity and non-repudiation of short mes-

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

recovery of a short message and its signature verification (RSA-like).

BlockCryptor

PublicKeyContext

**Public Types**

Note

272 of 412

**Additional Inherited Members**

<span id="page-271-0"></span>**9.45.1 Detailed Description**

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

If (0 == [BlockCryptor::processBlock\(](#page-133-1)...)) then the input message-

<span id="page-272-1"></span>**9.45.2.1 typedef std::unique\_ptr**<**MsgRecoveryPublicCtx, CustomDeleter**>

<span id="page-272-3"></span>**[SWS\_CRYPTO\_22201] Interface definition:** d Unique smart pointer of the interface.

PasswordCacheCtx

PasswordCacheCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyMaterial

KeyMaterial

block is violated.

**uptr\_t**

<span id="page-272-4"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

273 of 412

c*[\(RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

<span id="page-272-0"></span>**9.45.2 Member Typedef Documentation**

Inheritance diagram for PasswordCacheCtx:

Collaboration diagram for PasswordCacheCtx:

<span id="page-272-2"></span>**9.46 PasswordCacheCtx Interface Reference**

AUTOSAR AP Release 18-03

• typedef std::unique\_ptr< [PasswordCacheCtx,](#page-272-4) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-273-4)

• virtual std::size\_t [maximalLength](#page-274-4) () const noexcept(true)=0 • virtual std::size\_t [requiredLength](#page-274-5) () const noexcept(true)=0

• virtual unsigned [requiredComplexity](#page-274-6) () const noexcept(true)=0

• virtual void [reset](#page-275-7) (const std::string &password) noexcept(false)=0

• virtual bool [compare](#page-276-2) (const std::string &password) const noexcept(true)=0

• virtual [PasswordHash::uptr\\_t](#page-279-7) [secureHash](#page-276-3) [\(HashFunctionCtx](#page-219-4) &hash, [Re](#page-98-8)[servedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noex-

• virtual bool [verify](#page-277-1) [\(HashFunctionCtx](#page-219-4) &hashCtx, const [PasswordHash](#page-277-2) &password-

<span id="page-273-3"></span>**[SWS\_CRYPTO\_22300] Interface definition:** d Password secure cache context inter-

<span id="page-273-2"></span>**9.46.2.1 typedef std::unique\_ptr**<**PasswordCacheCtx, CustomDeleter**> **uptr\_t**

<span id="page-273-4"></span>**[SWS\_CRYPTO\_22301] Interface definition:** d Unique smart pointer of the interface.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Public Types**

**Public Member Functions**

cept(false)=0

c*[\(RS\\_CRYPTO\\_02106\)](#page-34-4)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

274 of 412

face

<span id="page-273-0"></span>**9.46.1 Detailed Description**

• virtual void [clear](#page-275-4) () noexcept(true)=0

Hash) const noexcept(false)=0

<span id="page-273-1"></span>**9.46.2 Member Typedef Documentation**

• virtual std::size\_t [length](#page-275-5) () const noexcept(true)=0

• virtual unsigned [complexity](#page-275-6) () const noexcept(true)=0

AUTOSAR AP Release 18-03

<span id="page-274-0"></span>**9.46.3 Member Function Documentation**

**[noexcept]**

**[noexcept]**

**[noexcept]**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Returns

Returns

ity.

Returns

275 of 412

<span id="page-274-1"></span>**9.46.3.1 virtual std::size\_t maximalLength ( ) const [pure virtual],**

<span id="page-274-4"></span>**[SWS\_CRYPTO\_22311] Interface definition:** d Returns maximal password length.

<span id="page-274-2"></span>**9.46.3.2 virtual std::size\_t requiredLength ( ) const [pure virtual],**

<span id="page-274-5"></span>**[SWS\_CRYPTO\_22312] Interface definition:** d Returns required password length.

<span id="page-274-3"></span>**9.46.3.3 virtual unsigned requiredComplexity ( ) const [pure virtual],**

<span id="page-274-6"></span>**[SWS\_CRYPTO\_22313] Interface definition:** d Returns required password complex-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Minimal required password complexity (0 == no requirements).

Minimal required password length in characters.

Maximal supported password length (or buffer size) in characters.

AUTOSAR AP Release 18-03

Each symbol category in requirements means +1 to the complexity (f.e.: low-

<span id="page-275-4"></span>**[SWS\_CRYPTO\_22314] Interface definition:** d Securely clear the password cache.

<span id="page-275-1"></span>**9.46.3.5 virtual std::size\_t length ( ) const [pure virtual], [noexcept]**

<span id="page-275-2"></span>**9.46.3.6 virtual unsigned complexity ( ) const [pure virtual], [noexcept]**

<span id="page-275-6"></span>**[SWS\_CRYPTO\_22316] Interface definition:** d Returns actual password complexity.

<span id="page-275-3"></span>**9.46.3.7 virtual void reset ( const std::string &** *password* **) [pure virtual],**

<span id="page-275-7"></span>**[SWS\_CRYPTO\_22317] Interface definition:** d Reset password context to new value.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-275-5"></span>**[SWS\_CRYPTO\_22315] Interface definition:** d Returns actual password length.

er/upper cases, numbers, special symbols).

Actual password length in characters.

Actual password complexity level.

in *password* A new value of the password.

<span id="page-275-0"></span>**9.46.3.4 virtual void clear ( ) [pure virtual], [noexcept]**

Note

Returns

Returns

**Parameters**

276 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**[noexcept]**

AUTOSAR AP Release 18-03

than [maximalLength\(\)](#page-274-4) of this

Password Cache instance.

*[CryptoRuntimeError](#page-203-2)* if the new password has a length greater

<span id="page-276-0"></span>**9.46.3.8 virtual bool compare ( const std::string &** *password* **) const [pure**

<span id="page-276-2"></span>**[SWS\_CRYPTO\_22318] Interface definition:** d Compare password context with pro-

<span id="page-276-1"></span>**9.46.3.9 virtual PasswordHash::uptr\_t secureHash ( HashFunctionCtx &** *hash,*

<span id="page-276-3"></span>**[SWS\_CRYPTO\_22319] Interface definition:** d Calculate secure hash of the pass-

in *hash* A hash-function context that should be used for the digest

in *reservedIndex* An optional index of reserved Object slot that should be used

— AUTOSAR CONFIDENTIAL —

**ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP )**

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Exceptions**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

vided value for equality.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

word randomized by a salt.

**Parameters**

Returns

**Parameters**

Returns

277 of 412

**virtual], [noexcept]**

in *password* An external value for comparison.

true if internally stored and provided passwords are equal.

**const [pure virtual], [noexcept]**

calculation.

the heap.

Unique smart pointer to created Password Hash object.

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

<span id="page-277-0"></span>**9.46.3.10 virtual bool verify ( HashFunctionCtx &** *hashCtx,* **const Password-**

<span id="page-277-1"></span>**[SWS\_CRYPTO\_22320] Interface definition:** d Verifies a password stored in this con-

true if a password stored in this context matches to provided hash value.

Before returning from this method the hashCtx context should be cleaned (from

*[CryptoRuntimeError](#page-203-2)* if the hash algorithms of the

— AUTOSAR CONFIDENTIAL —

Hash object differ.

hash-function context and Password

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *hashCtx* A hash context that should be used for verification. in *passwordHash* A password hash object containing a reference value.

**Hash &** *passwordHash* **) const [pure virtual], [noexcept]**

**Exceptions**

**Parameters**

Returns

**Exceptions**

278 of 412

Note

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

text to compliance to the provided hash value.

intermediate results)!

<span id="page-277-2"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

<span id="page-278-0"></span>**9.47 PasswordHash Interface Reference**

PasswordHash

PasswordHash

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoObject

CryptoPrimitiveId

CustomDisposable

CryptoObject

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for PasswordHash:

Collaboration diagram for PasswordHash:

279 of 412

AUTOSAR AP Release 18-03

• typedef std::unique\_ptr< [PasswordHash,](#page-277-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-279-7)

<span id="page-279-5"></span>**[SWS\_CRYPTO\_22400] Interface definition:** d Secure Password Hash object inter-

<span id="page-279-2"></span>**9.47.2.1 typedef std::unique\_ptr**<**PasswordHash, CustomDeleter**> **uptr\_t**

<span id="page-279-7"></span>**[SWS\_CRYPTO\_22401] Interface definition:** d Unique smart pointer of the interface.

<span id="page-279-4"></span>**9.47.3.1 virtual std::size\_t hashSize ( ) const [pure virtual], [noexcept]**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-279-6"></span>**[SWS\_CRYPTO\_22411] Interface definition:** d Returns a hash size of this object.

This object includes "seed" (randomization vector) and hash value of the pass-

• virtual std::size\_t [hashSize](#page-279-6) () const noexcept(true)=0 • virtual std::size\_t [seedSize](#page-280-2) () const noexcept(true)=0

The password hash object cannot be exportable!

**Public Types**

face. Note

**Public Member Functions**

**Additional Inherited Members**

<span id="page-279-0"></span>**9.47.1 Detailed Description**

word and seed.

<span id="page-279-1"></span>**9.47.2 Member Typedef Documentation**

<span id="page-279-3"></span>**9.47.3 Member Function Documentation**

c*[\(RS\\_CRYPTO\\_02106\)](#page-34-4)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

280 of 412

AUTOSAR AP Release 18-03

Returns

Returns

281 of 412

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

<span id="page-280-3"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Size of the hash value in bytes.

Size of the seed value in bytes.

Inheritance diagram for PrivateKey:

<span id="page-280-1"></span>**9.48 PrivateKey Interface Reference**

<span id="page-280-0"></span>**9.47.3.2 virtual std::size\_t seedSize ( ) const [pure virtual], [noexcept]**

<span id="page-280-2"></span>**[SWS\_CRYPTO\_22412] Interface definition:** d Returns a seed size of this object.

PrivateKey

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Key

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Collaboration diagram for PrivateKey:

**Public Types**

interface

282 of 412

**Public Member Functions**

**Additional Inherited Members**

<span id="page-281-0"></span>**9.48.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02403\)](#page-45-2)*

PrivateKey

• typedef std::unique\_ptr< const [PrivateKey,](#page-280-3) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-282-5)

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

• virtual [PublicKey::uptrc\\_t](#page-291-9) [getPublicKey](#page-282-4) [\(DomainParameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

<span id="page-281-1"></span>**[SWS\_CRYPTO\_22500] Interface definition:** d Generalized Asymmetric Private [Key](#page-220-5)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Key

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-282-0"></span>**9.48.2 Member Typedef Documentation**

<span id="page-282-2"></span>**9.48.3 Member Function Documentation**

the heap.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

to this private key.

**Parameters**

Returns

**Exceptions**

283 of 412

<span id="page-282-1"></span>**9.48.2.1 typedef std::unique\_ptr**<**const PrivateKey, CustomDeleter**> **uptrc\_t**

<span id="page-282-5"></span>**[SWS\_CRYPTO\_22501] Interface definition:** d Unique smart pointer of the interface.

<span id="page-282-3"></span>**9.48.3.1 virtual PublicKey::uptrc\_t getPublicKey ( DomainParameters::sptrc\_t**

<span id="page-282-4"></span>**[SWS\_CRYPTO\_22502] Interface definition:** d Getter of the public key correspondent

in *params* An optional pointer to Domain Parameters required for full specification of the transformation.

A unique pointer to the public key correspondent to this private key.

in *reservedIndex* An optional index of reserved Object slot that should be used

*params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-LOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noexcept]**

for this allocation or default marker, which says to allocate on

*[CryptoInvalidArgument](#page-146-6)* if provided domain parameters value is

*[CryptoRuntimeError](#page-203-2)* if provided domain parameters object

returned by

impossible.

— AUTOSAR CONFIDENTIAL —

incorrect for this algorithm.

has [COUID](#page-102-4) different from the [COUID](#page-102-4) referenced in this private key (i.e.

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

this->[hasDependence\(\)](#page-152-3)).

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

AUTOSAR AP Release 18-03

PrivateKeyContext

<span id="page-283-1"></span>c*[\(RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02115,](#page-36-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

<span id="page-283-0"></span>**9.49 PrivateKeyContext Interface Reference**

CustomDisposable CryptoPrimitiveId CryptoContext KeyedContext

PrivateKeyContext

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for PrivateKeyContext:

Collaboration diagram for PrivateKeyContext:

284 of 412

AUTOSAR AP Release 18-03

DecryptPrivateCtx KeyAgreePrivateCtx KeyDecapsulatePrivateCtx SigEncodePrivateCtx SignPrivateCtx X509RequestSignerCtx

• virtual void [setKey](#page-284-3) (const [PrivateKey](#page-280-3) &key, [DomainParameters::sptrc\\_t](#page-212-11)

<span id="page-284-4"></span>**[SWS\_CRYPTO\_22600] Interface definition:** d Generalized interface of Private [Key](#page-220-5)

<span id="page-284-2"></span>**9.49.2.1 virtual void setKey ( const PrivateKey &** *key,* **DomainParame-**

<span id="page-284-3"></span>**[SWS\_CRYPTO\_22611] Interface definition:** d Sets (deploy) a key to the algorithm

in *params* An optional pointer to Domain Parameters required for full

specification of the transformation.

**ters::sptrc\_t** *params =* **nullptr ) [pure virtual], [noexcept]**

*[CryptoInvalidArgument](#page-146-6)* if values of provided key or domain

object.

— AUTOSAR CONFIDENTIAL —

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

provided key object.

*[CryptoRuntimeError](#page-203-2)* if provided private key object references

parameters are incompatible with algorithm of this private key context.

to another instance of the domain

parameters, i.e. if the [COUID](#page-102-4) of provided domain parameters is not equal to the [COUID](#page-102-4) referenced from the private key

by the "allowed usage" restrictions of

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Public Member Functions**

**Additional Inherited Members**

<span id="page-284-0"></span>**9.49.1 Detailed Description**

algorithm Context

context.

**Parameters**

**Exceptions**

285 of 412

c*[\(RS\\_CRYPTO\\_02202\)](#page-37-0)*

params=nullptr) noexcept(false)=0

<span id="page-284-1"></span>**9.49.2 Member Function Documentation**

in *key* A reference to a source key.

AUTOSAR AP Release 18-03

<span id="page-285-1"></span>c*[\(RS\\_CRYPTO\\_02002,](#page-32-2) [RS\\_CRYPTO\\_02003,](#page-32-5) [RS\\_CRYPTO\\_02108\)](#page-35-3)*

RandomGeneratorCtx

— AUTOSAR CONFIDENTIAL —

\_this< RandomGeneratorCtx > SymmetricKeyContext

KeyedContext

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-285-0"></span>**9.50 RandomGeneratorCtx Interface Reference**

Inheritance diagram for RandomGeneratorCtx:

enable\_shared\_from

286 of 412

AUTOSAR AP Release 18-03

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Collaboration diagram for RandomGeneratorCtx:

enable\_shared\_from

• typedef std::shared\_ptr< [RandomGeneratorCtx](#page-285-1) > [sptr\\_t](#page-287-7)

• virtual bool [reseed](#page-287-8) [\(ReadOnlyMemRegion](#page-88-11) seed) noexcept(true)=0

• virtual void [generate](#page-288-1) [\(WritableMemRegion](#page-88-10) output) noexcept(true)=0

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual bool [reseed](#page-287-9) (const [SecretSeed](#page-295-3) &seed) noexcept(false)=0

**Public Types**

287 of 412

**Public Member Functions**

RandomGeneratorCtx

\_this< RandomGeneratorCtx > SymmetricKeyContext

AUTOSAR AP Release 18-03

<span id="page-287-6"></span>**[SWS\_CRYPTO\_22900] Interface definition:** d Random Number Generator (RNG)

<span id="page-287-7"></span>**[SWS\_CRYPTO\_22901] Interface definition:** d Shared smart pointer of the interface.

<span id="page-287-4"></span>**9.50.3.1 virtual bool reseed ( ReadOnlyMemRegion** *seed* **) [pure virtual],**

<span id="page-287-8"></span>**[SWS\_CRYPTO\_22911] Interface definition:** d Reseed or update internal state of the

<span id="page-287-5"></span>**9.50.3.2 virtual bool reseed ( const SecretSeed &** *seed* **) [pure virtual],**

<span id="page-287-9"></span>**[SWS\_CRYPTO\_22912] Interface definition:** d Reseed or update internal state of the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Any user of this interface should create shared pointers to it only by calls of the

**Additional Inherited Members**

<span id="page-287-0"></span>**9.50.1 Detailed Description**

method shared\_from\_this()!

<span id="page-287-1"></span>**9.50.2 Member Typedef Documentation**

<span id="page-287-3"></span>**9.50.3 Member Function Documentation**

in *seed* A memory region with the seed value.

true if the method is supported.

**[noexcept]**

RNG by additional entropy.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**[noexcept]**

RNG by additional entropy.

**Parameters**

Returns

288 of 412

<span id="page-287-2"></span>**9.50.2.1 typedef std::shared\_ptr**<**RandomGeneratorCtx**> **sptr\_t**

Context interface

c*[\(RS\\_CRYPTO\\_02206\)](#page-38-3)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Note

AUTOSAR AP Release 18-03

by the "allowed usage" restrictions of the

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

<span id="page-288-0"></span>**9.50.3.3 virtual void generate ( WritableMemRegion** *output* **) [pure vir-**

<span id="page-288-1"></span>**[SWS\_CRYPTO\_22913] Interface definition:** d Fills whole provided buffer by gener-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out *output* A target buffer for filling by the generated random sequence.

provided seed object.

**Parameters**

Returns

**Exceptions**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

ated random sequence.

<span id="page-288-2"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Parameters**

289 of 412

in *seed* A memory region with the seed value.

true if the method is supported.

**tual], [noexcept]**

AUTOSAR AP Release 18-03

PublicKey

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoPrimitiveId

Serializable

CustomDisposable

Key

KeyMaterial CryptoObject

<span id="page-289-0"></span>**9.51 PublicKey Interface Reference**

Inheritance diagram for PublicKey:

290 of 412

AUTOSAR AP Release 18-03

PublicKey

CryptoPrimitiveId

Serializable

CustomDisposable

Key

• typedef std::unique\_ptr< const [PublicKey,](#page-288-2) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-291-9)

• virtual bool [checkKey](#page-291-6) (bool strongCheck=true) const noexcept(true)=0

• virtual std::size\_t [hashPublicKey](#page-291-7) [\(WritableMemRegion](#page-88-10) hash, [HashFunctionCtx](#page-219-4)

void [hashPublicKey](#page-292-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &hash, [HashFunctionCtx](#page-219-4)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyMaterial CryptoObject

Collaboration diagram for PublicKey:

**Public Types**

291 of 412

**Public Member Functions**

• template<typename Alloc >

&hashFunc) const noexcept(false)=0

&hashFunc) const noexcept(false)

AUTOSAR AP Release 18-03

<span id="page-291-8"></span>**[SWS\_CRYPTO\_22700] Interface definition:** d General Asymmetric Public [Key](#page-220-5) inter-

<span id="page-291-2"></span>**9.51.2.1 typedef std::unique\_ptr**<**const PublicKey, CustomDeleter**> **uptrc\_t**

<span id="page-291-9"></span>**[SWS\_CRYPTO\_22701] Interface definition:** d Unique smart pointer of the interface.

<span id="page-291-4"></span>**9.51.3.1 virtual bool checkKey ( bool** *strongCheck =* **true ) const [pure vir-**

<span id="page-291-6"></span>**[SWS\_CRYPTO\_22711] Interface definition:** d Checks the key for its correctness.

in *strongCheck* Indicates type of required check: strong (if true) or fast (if

<span id="page-291-5"></span>**9.51.3.2 virtual std::size\_t hashPublicKey ( WritableMemRegion** *hash,* **Hash-**

<span id="page-291-7"></span>**[SWS\_CRYPTO\_22712] Interface definition:** d Calculate hash of the Public [Key](#page-220-5)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out *hash* A buffer preallocated for the resulting hash value.

in *hashFunc* A hash-function instance that should be used the hashing.

**FunctionCtx &** *hashFunc* **) const [pure virtual], [noexcept]**

**Additional Inherited Members**

<span id="page-291-0"></span>**9.51.1 Detailed Description**

<span id="page-291-1"></span>**9.51.2 Member Typedef Documentation**

<span id="page-291-3"></span>**9.51.3 Member Function Documentation**

**tual], [noexcept]**

true if the key is correct.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

false).

c*[\(RS\\_CRYPTO\\_02403\)](#page-45-2)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Parameters**

Returns

value.

**Parameters**

292 of 412

face

AUTOSAR AP Release 18-03

Returns

**Exceptions**

value.

**Parameters**

Note

value!

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Exceptions**

293 of 412

**Template Parameters**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Note

Actual size of the hash value stored to the output buffer.

The original public key value BLOB is available via the [Serializable](#page-297-7) interface.

<span id="page-292-0"></span>**9.51.3.3 void hashPublicKey ( std::vector**< **byte\_t, Alloc** > **&** *hash,* **HashFunc-**

<span id="page-292-1"></span>**[SWS\_CRYPTO\_22713] Interface definition:** d Calculate hash of the Public [Key](#page-220-5)

out *hash* Pre-reserved managed container for the resulting hash value. in *hashFunc* A hash-function instance that should be used the hashing.

This method sets the size of the output container according to actually saved

*[CryptoInvalidArgument](#page-146-6)* if capacity of the hash buffer is not

enough for storing of the result.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The original public key value BLOB is available via the [Serializable](#page-297-7) interface.

— AUTOSAR CONFIDENTIAL —

**tionCtx &** *hashFunc* **) const [inline], [noexcept]**

*Alloc* Custom allocator type of the output container.

*[CryptoInvalidArgument](#page-146-6)* if size of the hash buffer is not enough

for storing of the result.

AUTOSAR AP Release 18-03

hashPublicKey hashPublicKey

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

EncryptPublicCtx KeyEncapsulatePublicCtx MsgRecoveryPublicCtx VerifyPublicCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Here is the call graph for this function:

<span id="page-293-1"></span><span id="page-293-0"></span>**9.52 PublicKeyContext Interface Reference**

Inheritance diagram for PublicKeyContext:

294 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for PublicKeyContext:

**Public Member Functions**

**Additional Inherited Members**

<span id="page-294-0"></span>**9.52.1 Detailed Description**

algorithm Context

295 of 412

c*[\(RS\\_CRYPTO\\_02202\)](#page-37-0)*

params=nullptr) noexcept(false)=0

PublicKeyContext

• virtual void [setKey](#page-295-2) (const [PublicKey](#page-288-2) &key, [DomainParameters::sptrc\\_t](#page-212-11)

<span id="page-294-1"></span>**[SWS\_CRYPTO\_22800] Interface definition:** d Generalized interface of Public [Key](#page-220-5)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

parameters are incompatible with this

by the "allowed usage" restrictions of

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-295-0"></span>**9.52.2 Member Function Documentation**

in *key* A reference to a source key.

context.

**Parameters**

**Exceptions**

296 of 412

<span id="page-295-3"></span>c*[\(RS\\_CRYPTO\\_02108\)](#page-35-3)*

<span id="page-295-1"></span>**9.52.2.1 virtual void setKey ( const PublicKey &** *key,* **DomainParame-**

<span id="page-295-2"></span>**[SWS\_CRYPTO\_22811] Interface definition:** d Sets (load) a key to the algorithm

in *params* An optional pointer to Domain Parameters required for full

specification of the transformation.

**ters::sptrc\_t** *params =* **nullptr ) [pure virtual], [noexcept]**

*[CryptoRuntimeError](#page-203-2)* if the provided key or domain

— AUTOSAR CONFIDENTIAL —

public key context.

provided key object.

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

AUTOSAR AP Release 18-03

<span id="page-296-0"></span>**9.53 SecretSeed Interface Reference**

SecretSeed

SecretSeed

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for SecretSeed:

Collaboration diagram for SecretSeed:

297 of 412

AUTOSAR AP Release 18-03

• typedef std::unique\_ptr< const [SecretSeed,](#page-295-3) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-297-6)

<span id="page-297-4"></span>**[SWS\_CRYPTO\_23000] Interface definition:** d Secret Seed object interface

This object contains a raw bit sequence of specific length (without any filtering of

The secret seed value can be loaded only to a non-key input of a cryptographic

Bit length of the secret seed is specific to concret crypto algorithm and corre-

<span id="page-297-2"></span>**9.53.2.1 typedef std::unique\_ptr**<**const SecretSeed, CustomDeleter**> **uptrc\_t**

<span id="page-297-6"></span>**[SWS\_CRYPTO\_23001] Interface definition:** d Unique smart pointer of the interface.

<span id="page-297-5"></span>**[SWS\_CRYPTO\_23002] Interface definition:** d Alias to the container type for bit-flags

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• using [Usage\\_t](#page-297-5) = [AllowedUsageFlags\\_t](#page-87-8)

**Additional Inherited Members**

<span id="page-297-0"></span>**9.53.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02007\)](#page-33-4)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

of allowed usages of the key.

<span id="page-297-7"></span>c*[\(RS\\_CRYPTO\\_02008\)](#page-33-3)*

298 of 412

allowed/disallowed values)!

<span id="page-297-1"></span>**9.53.2 Member Typedef Documentation**

<span id="page-297-3"></span>**9.53.2.2 using Usage\_t = AllowedUsageFlags\_t**

transformation context (like IV/salt/nonce)!

sponds to maximum of its input/output/salt block-length.

**Public Types**

Note

AUTOSAR AP Release 18-03

<span id="page-298-0"></span>**9.54 Serializable Interface Reference**

Serializable

DomainParameters PublicKey Signature X509AlgorithmId X509CertRequest

• virtual std::size\_t [exportPublicly](#page-299-6) [\(WritableMemRegion](#page-88-10) ∗output=nullptr, [For-](#page-299-7)

void [exportPublicly](#page-300-3) (std::vector< [byte\\_t,](#page-88-9) Alloc > &output, [FormatId\\_t](#page-299-7) for-

[matId\\_t](#page-299-7) formatId[=FORMAT\\_DEFAULT\)](#page-300-4) const noexcept(false)=0

<span id="page-298-2"></span>**[SWS\_CRYPTO\_23100] Interface definition:** d [Serializable](#page-297-7) object interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

matId[=FORMAT\\_DEFAULT\)](#page-300-4) const noexcept(false)

X509PublicKeyInfo X509Signature

Inheritance diagram for Serializable:

• typedef std::uint32\_t [FormatId\\_t](#page-299-7)

**Public Member Functions**

• template<typename Alloc >

**Protected Member Functions**

<span id="page-298-1"></span>**9.54.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02105\)](#page-34-0)*

299 of 412

• virtual ∼[Serializable](#page-299-8) ()=default

**Public Types**

AUTOSAR AP Release 18-03

<span id="page-299-0"></span>**9.54.2 Member Typedef Documentation**

<span id="page-299-1"></span>**9.54.2.1 typedef std::uint32\_t FormatId\_t**

<span id="page-299-2"></span>**9.54.3 Constructor & Destructor Documentation**

<span id="page-299-4"></span>**9.54.4 Member Function Documentation**

**virtual], [noexcept]**

<span id="page-299-8"></span>**[SWS\_CRYPTO\_23110] Interface definition:** d Destructor.

lowed usages of the key.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Parameters**

Returns

**Exceptions**

300 of 412

c*[\(RS\\_CRYPTO\\_02112\)](#page-35-4)*

<span id="page-299-7"></span>**[SWS\_CRYPTO\_23101] Interface definition:** d A container type for bit-flags of al-

<span id="page-299-3"></span>**9.54.3.1 virtual** ∼**Serializable ( ) [protected], [virtual], [default]**

<span id="page-299-5"></span>**9.54.4.1 virtual std::size\_t exportPublicly ( WritableMemRegion** ∗ *output =*

<span id="page-299-6"></span>**[SWS\_CRYPTO\_23111] Interface definition:** d Serialize itself publicly.

required size is interested.

Size required for storing of the output object.

out *output* Pointer to preallocated output buffer, it can be null if only the

in *formatId* A Crypto Provider specific identifier of the output format.

**nullptr***,* **FormatId\_t** *formatId =* **FORMAT\_DEFAULT ) const [pure**

*[CryptoInvalidArgument](#page-146-6)* if (output != nullptr) and it's

the object.

— AUTOSAR CONFIDENTIAL —

capacity is less than required or if the specified format ID is not supported for

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-300-0"></span>**9.54.4.2 void exportPublicly ( std::vector**< **byte\_t, Alloc** > **&** *output,* **FormatId\_t** *formatId =* **FORMAT\_DEFAULT ) const [inline], [noexcept]**

<span id="page-300-3"></span>**[SWS\_CRYPTO\_23112] Interface definition:** d Serialize itself publicly.

out *output* Pre-reserved managed container for the serialization output.

This method sets the size of the output container according to actually saved

exportPublicly exportPublicly

— AUTOSAR CONFIDENTIAL —

<span id="page-300-2"></span>**9.54.5.1 const FormatId\_t FORMAT\_DEFAULT = 0L [static]**

*[CryptoInvalidArgument](#page-146-6)* if capacity of the output buffer is less

than required or if the specified format ID is not supported for the object.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *formatId* A Crypto Provider specific identifier of the output format.

*Alloc* Custom allocator type of the output container.

**Template Parameters**

**Parameters**

Note

value!

c*[\(RS\\_CRYPTO\\_02112\)](#page-35-4)*

<span id="page-300-4"></span>Default format.

301 of 412

Here is the call graph for this function:

<span id="page-300-1"></span>**9.54.5 Member Data Documentation**

**Exceptions**

AUTOSAR AP Release 18-03

<span id="page-301-0"></span>**9.54.5.2 const FormatId\_t FORMAT\_RAW\_VALUE\_ONLY = 1L [static]**

SigEncodePrivateCtx

— AUTOSAR CONFIDENTIAL —

BlockCryptor

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-301-1"></span>**9.55 SigEncodePrivateCtx Interface Reference**

<span id="page-301-2"></span>Export only raw value of an object.

302 of 412

Inheritance diagram for SigEncodePrivateCtx:

AUTOSAR AP Release 18-03

Collaboration diagram for SigEncodePrivateCtx:

SigEncodePrivateCtx

• typedef std::unique\_ptr< [SigEncodePrivateCtx,](#page-301-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-303-3)

<span id="page-302-1"></span>**[SWS\_CRYPTO\_23200] Interface definition:** d A private key context for asymmetric

sages, if the public key is generated appropriately and kept in secret.

— AUTOSAR CONFIDENTIAL —

Restricted groups of trusted subscribers can use this primitive for simultaneous provisioning of confidentiality, authenticity and non-repudiation of short mes-

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

signature calculation and short message encoding (RSA-like).

BlockCryptor

PrivateKeyContext

**Public Types**

Note

303 of 412

**Additional Inherited Members**

<span id="page-302-0"></span>**9.55.1 Detailed Description**

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02202,](#page-37-0) [RS\\_CRYPTO\\_02204\)](#page-38-1)*

<span id="page-303-0"></span>**9.55.2 Member Typedef Documentation**

<span id="page-303-2"></span>**9.56 Signature Interface Reference**

Inheritance diagram for Signature:

**uptr\_t**

<span id="page-303-4"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

304 of 412

<span id="page-303-1"></span>**9.55.2.1 typedef std::unique\_ptr**<**SigEncodePrivateCtx, CustomDeleter**>

<span id="page-303-3"></span>**[SWS\_CRYPTO\_23201] Interface definition:** d Unique smart pointer of the interface.

Signature

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Serializable

CryptoObject

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Signature

Serializable

CryptoObject

• typedef std::unique\_ptr< const [Signature,](#page-303-4) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-305-8)

• virtual [CryptoPrimitiveId::AlgId\\_t](#page-155-4) [getHashAlgId](#page-305-7) () const noexcept(true)=0

<span id="page-304-1"></span>**[SWS\_CRYPTO\_23300] Interface definition:** d [Signature](#page-303-4) container interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

CryptoPrimitiveId

CustomDisposable

Collaboration diagram for Signature:

**Public Types**

**Public Member Functions**

**Protected Member Functions**

**Additional Inherited Members**

<span id="page-304-0"></span>**9.56.1 Detailed Description**

305 of 412

• virtual ∼[Signature](#page-305-6) ()=default

AUTOSAR AP Release 18-03

This interface is applicable for keeping the Digital [Signature,](#page-303-4) Hash Digest, (Hash-

In case of a keyed signature (Digital [Signature](#page-303-4) or MAC/HMAC) a [COUID](#page-102-4) of the signature verification key can be obtained by a call of [CryptoOb-](#page-152-3)

based) Message Authentication Code (MAC/HMAC).

c*[\(RS\\_CRYPTO\\_02203,](#page-37-1) [RS\\_CRYPTO\\_02204,](#page-38-1) [RS\\_CRYPTO\\_02205\)](#page-38-2)*

<span id="page-305-1"></span>**9.56.2.1 typedef std::unique\_ptr**<**const Signature, CustomDeleter**> **uptrc\_t**

<span id="page-305-3"></span>**9.56.3.1 virtual** ∼**Signature ( ) [protected], [virtual], [default]**

<span id="page-305-8"></span>**[SWS\_CRYPTO\_23301] Interface definition:** d Unique smart pointer of the interface.

<span id="page-305-5"></span>**9.56.4.1 virtual CryptoPrimitiveId::AlgId\_t getHashAlgId ( ) const [pure**

<span id="page-305-7"></span>**[SWS\_CRYPTO\_23311] Interface definition:** d Returns an ID of hash algorithm used

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[ject::hasDependence\(\)!](#page-152-3)

<span id="page-305-0"></span>**9.56.2 Member Typedef Documentation**

<span id="page-305-2"></span>**9.56.3 Constructor & Destructor Documentation**

<span id="page-305-4"></span>**9.56.4 Member Function Documentation**

**virtual], [noexcept]**

for this signature object production.

<span id="page-305-6"></span>**[SWS\_CRYPTO\_23310] Interface definition:** d Destructor.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

306 of 412

Note

AUTOSAR AP Release 18-03

ID of used hash algorithm only (without signature algorithm specification).

SignatureHandler

• virtual std::size\_t [requiredHashSize](#page-307-6) () const noexcept(true)=0

• virtual std::size\_t [signatureSize](#page-307-8) () const noexcept(true)=0

SignPrivateCtx VerifyPublicCtx X509AlgorithmId X509RequestSignerCtx

• virtual [CryptoPrimitiveId::AlgId\\_t](#page-155-4) [requiredHashAlgId](#page-307-7) () const noexcept(true)=0

<span id="page-306-2"></span>**[SWS\_CRYPTO\_23400] Interface definition:** d A basic interface for both types of the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

X509PublicKeyInfo X509Signature

<span id="page-306-0"></span>**9.57 SignatureHandler Interface Reference**

Inheritance diagram for SignatureHandler:

Returns

<span id="page-306-3"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Public Member Functions**

**Protected Member Functions**

<span id="page-306-1"></span>**9.57.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02204\)](#page-38-1)*

307 of 412

signature handlers: signer and verifier.

• virtual ∼[SignatureHandler](#page-307-9) ()=default

AUTOSAR AP Release 18-03

<span id="page-307-0"></span>**9.57.2 Constructor & Destructor Documentation**

<span id="page-307-2"></span>**9.57.3 Member Function Documentation**

**[noexcept]**

Required hash size in bytes.

quired by current signature algorithm.

**virtual], [noexcept]**

does not include a concrete hash function.

produced and required by the current algorithm.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

rent signature algorithm.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**cept]**

Returns

Returns

308 of 412

<span id="page-307-9"></span>**[SWS\_CRYPTO\_23410] Interface definition:** d Destructor.

<span id="page-307-1"></span>**9.57.2.1 virtual** ∼**SignatureHandler ( ) [protected], [virtual], [default]**

<span id="page-307-3"></span>**9.57.3.1 virtual std::size\_t requiredHashSize ( ) const [pure virtual],**

<span id="page-307-6"></span>**[SWS\_CRYPTO\_23411] Interface definition:** d Returns a hash size required by cur-

<span id="page-307-4"></span>**9.57.3.2 virtual CryptoPrimitiveId::AlgId\_t requiredHashAlgId ( ) const [pure**

<span id="page-307-7"></span>**[SWS\_CRYPTO\_23412] Interface definition:** d Returns an ID of hash algorithm re-

<span id="page-307-5"></span>**9.57.3.3 virtual std::size\_t signatureSize ( ) const [pure virtual], [noex-**

<span id="page-307-8"></span>**[SWS\_CRYPTO\_23413] Interface definition:** d Returns size of the signature value

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Required hash algorithm ID or ALGID\_ANY if the signature algorithm specification

AUTOSAR AP Release 18-03

Returns

309 of 412

<span id="page-308-1"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

Size of the signature value in bytes.

Inheritance diagram for SignPrivateCtx:

<span id="page-308-0"></span>**9.58 SignPrivateCtx Interface Reference**

SignPrivateCtx

— AUTOSAR CONFIDENTIAL —

SignatureHandler

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Collaboration diagram for SignPrivateCtx:

**Public Types**

310 of 412

**Public Member Functions**

cept(false)=0

hash) const noexcept(false)=0

• template<typename Alloc >

const noexcept(false)

SignPrivateCtx

• virtual [Signature::uptrc\\_t](#page-305-8) [sign](#page-310-7) (const [HashFunctionCtx](#page-219-4) &hash, [Reserve](#page-98-8)[dObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noex-

• virtual std::size\_t [sign](#page-311-1) [\(WritableMemRegion](#page-88-10) signature, [ReadOnlyMemRegion](#page-88-11)

void [sign](#page-312-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &signature, [ReadOnlyMemRegion](#page-88-11) hash)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

• typedef std::unique\_ptr< [SignPrivateCtx,](#page-308-1) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-310-6)

SignatureHandler

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-310-5"></span>**[SWS\_CRYPTO\_23500] Interface definition:** d [Signature](#page-303-4) Private key Context inter-

<span id="page-310-2"></span>**9.58.2.1 typedef std::unique\_ptr**<**SignPrivateCtx, CustomDeleter**> **uptr\_t**

<span id="page-310-6"></span>**[SWS\_CRYPTO\_23501] Interface definition:** d Unique smart pointer of the interface.

<span id="page-310-4"></span>**9.58.3.1 virtual Signature::uptrc\_t sign ( const HashFunctionCtx &** *hash,* **Re-**

<span id="page-310-7"></span>**[SWS\_CRYPTO\_23511] Interface definition:** d Sign a provided digest value stored in

in *hash* A finalized hash-function context that contains a digest value

in *reservedIndex* An optional index of reserved Object slot that should be used

This method must put the hash-function algorithm ID and a [COUID](#page-102-4) of the used

— AUTOSAR CONFIDENTIAL —

**servedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP )**

for this allocation or default marker, which says to allocate on

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Additional Inherited Members**

<span id="page-310-0"></span>**9.58.1 Detailed Description**

<span id="page-310-1"></span>**9.58.2 Member Typedef Documentation**

<span id="page-310-3"></span>**9.58.3 Member Function Documentation**

**const [pure virtual], [noexcept]**

ready for sign.

the heap.

Unique smart pointer to serialized signature.

key-pair to the resulting signature object!

c*[\(RS\\_CRYPTO\\_02204\)](#page-38-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

the hash-function context.

**Parameters**

Returns

311 of 412

Note

face

AUTOSAR AP Release 18-03

comply with the signature algorithm

called before the call of this method or this context was not initialized by a key

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

specification of the context.

*[CryptoLogicError](#page-147-3)* if the method hash.finish() was not

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

*[CryptoInvalidArgument](#page-146-6)* if hash-function algorithm does not

value.

impossible.

*[CryptoInvalidArgument](#page-146-6)* if sizes of the input hash or resulting

value.

— AUTOSAR CONFIDENTIAL —

buffer are incorrect. *[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-311-0"></span>**9.58.3.2 virtual std::size\_t sign ( WritableMemRegion** *signature,* **ReadOnly-MemRegion** *hash* **) const [pure virtual], [noexcept]**

<span id="page-311-1"></span>**[SWS\_CRYPTO\_23512] Interface definition:** d Sign a directly provided hash value.

out *signature* A buffer for resulting signature.

in *hash* A hash value that should be signed.

Actual size of the signature value stored to the output buffer.

**Exceptions**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Parameters**

Returns

**Exceptions**

312 of 412

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

<span id="page-312-0"></span>**9.58.3.3 void sign ( std::vector**< **byte\_t, Alloc** > **&** *signature,* **ReadOnlyMem-**

<span id="page-312-1"></span>**[SWS\_CRYPTO\_23513] Interface definition:** d Sign a directly provided hash value.

out *signature* Pre-reserved managed container for resulting signature.

This method sets the size of the output container according to actually saved

*[CryptoInvalidArgument](#page-146-6)* if size of the input hash value is incorrect

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

enough.

value.

sign sign

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

or capacity of the output container is not

**Region** *hash* **) const [inline], [noexcept]**

*Alloc* Custom allocator type of the output container.

in *hash* A hash value that should be signed.

**Template Parameters**

**Parameters**

Note

value!

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

Here is the call graph for this function:

**Exceptions**

<span id="page-312-2"></span>313 of 412

AUTOSAR AP Release 18-03

<span id="page-313-0"></span>**9.59 StreamCipherCtx Interface Reference**

StreamCipherCtx

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AuthStreamCipherCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Inheritance diagram for StreamCipherCtx:

314 of 412

AUTOSAR AP Release 18-03

Collaboration diagram for StreamCipherCtx:

**Public Types**

315 of 412

**Public Member Functions**

StreamCipherCtx

• typedef std::unique\_ptr< [StreamCipherCtx,](#page-312-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-315-7)

• virtual bool [isValidIVSize](#page-316-7) (std::size\_t ivSize) const noexcept(true)=0

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual void [start](#page-317-2) [\(ReadOnlyMemRegion](#page-88-11) iv) noexcept(false)=0

• virtual void [start](#page-317-3) (const [SecretSeed](#page-295-3) &iv) noexcept(false)=0

• virtual std::size\_t [getIVSize](#page-315-6) () const noexcept(true)=0

• virtual bool [isBytewiseMode](#page-316-5) () const noexcept(true)=0 • virtual bool [isSeekableMode](#page-316-6) () const noexcept(true)=0

• virtual std::size\_t [getBlockSize](#page-316-4) () const noexcept(true)=0

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

• virtual void [seek](#page-318-1) (std::int64\_t offset, bool fromBegin=true) noexcept(false)=0

• virtual void [processBlocks](#page-319-3) [\(ReadWriteMemRegion](#page-88-12) inOut) noexcept(false)=0

noexcept(false)=0

in) noexcept(false)=0 • template<typename Alloc >

noexcept(false)

noexcept(false)

noexcept(false)=0

• template<typename Alloc >

**Additional Inherited Members**

<span id="page-315-0"></span>**9.59.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02201\)](#page-36-0)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

tialization Vector (IV).

316 of 412

interface (cover all modes of operation)

<span id="page-315-1"></span>**9.59.2 Member Typedef Documentation**

<span id="page-315-3"></span>**9.59.3 Member Function Documentation**

• virtual void [processBlocks](#page-319-2) [\(WritableMemRegion](#page-88-10) out, [ReadOnlyMemRegion](#page-88-11) in)

• virtual std::size\_t [processBytes](#page-320-1) [\(WritableMemRegion](#page-88-10) out, [ReadOnlyMemRegion](#page-88-11)

void [processBytes](#page-321-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &out, [ReadOnlyMemRegion](#page-88-11) in)

• virtual std::size\_t [finishBytes](#page-322-1) [\(WritableMemRegion](#page-88-10) out, [ReadOnlyMemRegion](#page-88-11) in)

void [finishBytes](#page-323-1) (std::vector< [byte\\_t,](#page-88-9) Alloc > &out, [ReadOnlyMemRegion](#page-88-11) in)

<span id="page-315-5"></span>**[SWS\_CRYPTO\_23600] Interface definition:** d Generalized Stream Cipher Context

<span id="page-315-2"></span>**9.59.2.1 typedef std::unique\_ptr**<**StreamCipherCtx, CustomDeleter**> **uptr\_t**

<span id="page-315-7"></span>**[SWS\_CRYPTO\_23601] Interface definition:** d Unique smart pointer of the interface.

<span id="page-315-4"></span>**9.59.3.1 virtual std::size\_t getIVSize ( ) const [pure virtual], [noexcept]**

<span id="page-315-6"></span>**[SWS\_CRYPTO\_23611] Interface definition:** d Returns default expected size of Ini-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

Returns

Returns

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**cept]**

Size of block in bytes.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**cept]**

bytewise property.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**cept]**

ported in the current mode.

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**tual], [noexcept]**

Returns

Returns

317 of 412

Default expected size of IV in bytes.

<span id="page-316-0"></span>**9.59.3.2 virtual std::size\_t getBlockSize ( ) const [pure virtual], [noex-**

<span id="page-316-4"></span>**[SWS\_CRYPTO\_23612] Interface definition:** d Returns block size of base algorithm.

<span id="page-316-1"></span>**9.59.3.3 virtual bool isBytewiseMode ( ) const [pure virtual], [noex-**

<span id="page-316-5"></span>**[SWS\_CRYPTO\_23613] Interface definition:** d Checks the operation mode for the

<span id="page-316-2"></span>**9.59.3.4 virtual bool isSeekableMode ( ) const [pure virtual], [noex-**

<span id="page-316-6"></span>**[SWS\_CRYPTO\_23614] Interface definition:** d Checks if the seek operation is sup-

true the seek operation is supported in the current mode or false otherwise.

<span id="page-316-3"></span>**9.59.3.5 virtual bool isValidIVSize ( std::size\_t** *ivSize* **) const [pure vir-**

<span id="page-316-7"></span>**[SWS\_CRYPTO\_23615] Interface definition:** d Verifies validity of specific IV length.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

false if only the block by block (with padding).

true if the mode can process a message the byte by byte (without padding) or

AUTOSAR AP Release 18-03

**Parameters**

Returns

**Parameters**

**Exceptions**

**Parameters**

**Exceptions**

318 of 412

c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

**[noexcept]**

cryption/decryption session.

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**cept]**

cryption/decryption session.

in *ivSize* Length of the IV in bytes.

true if provided IV length is supported by the algorithm.

in *iv* A buffer containing the Initialization Vector.

in *iv* A buffer containing the Initialization Vector.

<span id="page-317-0"></span>**9.59.3.6 virtual void start ( ReadOnlyMemRegion** *iv* **) [pure virtual],**

<span id="page-317-2"></span>**[SWS\_CRYPTO\_23616] Interface definition:** d Initialize stream cipher for a new en-

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

value.

— AUTOSAR CONFIDENTIAL —

Vector is not enough for initialization.

value. *[CryptoInvalidArgument](#page-146-6)* if the size of provided Initialization

<span id="page-317-1"></span>**9.59.3.7 virtual void start ( const SecretSeed &** *iv* **) [pure virtual], [noex-**

<span id="page-317-3"></span>**[SWS\_CRYPTO\_23617] Interface definition:** d Initialize stream cipher for a new en-

AUTOSAR AP Release 18-03

Vector is not enough for initialization.

by the "allowed usage" restrictions of the

*[CryptoInvalidArgument](#page-146-6)* if the size of provided Initialization

<span id="page-318-0"></span>**9.59.3.8 virtual void seek ( std::int64\_t** *offset,* **bool** *fromBegin =* **true ) [pure**

<span id="page-318-1"></span>**[SWS\_CRYPTO\_23618] Interface definition:** d Sets the position of the next byte

in *offset* Offset value in bytes, relative to begin or current position in the

in *fromBegin* Define a starting point for positioning within the stream: from

begin (if true) or from current position (if false).

true if the seek operation is supported by the current mode and value of the

call.

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if value of the offset is incorrect (i.e.

error condition).

*[CryptoLogicError](#page-147-3)* if the seek operation is not supported by

the current mode or data processing was not started by the [start\(\)](#page-317-2) method

points before begin, it is an optional

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**Parameters**

Returns

**Exceptions**

319 of 412

c*[\(RS\\_CRYPTO\\_02304\)](#page-40-4)*

**virtual], [noexcept]**

within the stream of the encryption/decryption gamma.

gamma stream.

offset is correct (e.g. CTR or GCM modes).

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

provided iv object.

AUTOSAR AP Release 18-03

<span id="page-319-0"></span>**9.59.3.9 virtual void processBlocks ( WritableMemRegion** *out,* **ReadOnlyMem-**

<span id="page-319-2"></span>**[SWS\_CRYPTO\_23619] Interface definition:** d Processes initial parts of message

It is a copy-optimized method that doesn't use the internal cache buffer! It can be used only before processing of any non-aligned to the block-size boundary data.

<span id="page-319-1"></span>**9.59.3.10 virtual void processBlocks ( ReadWriteMemRegion** *inOut* **) [pure**

<span id="page-319-3"></span>**[SWS\_CRYPTO\_23620] Interface definition:** d Processes initial parts of message

in,out *inOut* An input and output data buffer, i.e. whole buffer will be updated.

The "inOut" buffer MUST have a size divisible by the block size (see [getBlock-](#page-316-4)

It is a copy-optimized method that doesn't use internal cache buffer! It can be

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if sizes of input and output buffers are

*[CryptoLogicError](#page-147-3)* if this method called after processign of

not equal or not divisible on the block

non-aligned data (to the block-size boundary) or data processing was not started by the [start\(\)](#page-317-2) method call.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

size (see [getBlockSize\(\)](#page-316-4)).

**Region** *in* **) [pure virtual], [noexcept]**

aligned to the block-size boundary.

out *out* An output data buffer. in *in* An input data buffer.

**Parameters**

Note

**Exceptions**

**Parameters**

[Size\(\)](#page-316-4)).

Note

320 of 412

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**virtual], [noexcept]**

used up to first non-block aligned data processing.

aligned to the block-size boundary.

AUTOSAR AP Release 18-03

non-aligned data (to the block-size boundary) or data processing was not started by the [start\(\)](#page-317-2) method call.

*[CryptoInvalidArgument](#page-146-6)* if size of the inOut buffer is not divisible

<span id="page-320-0"></span>**9.59.3.11 virtual std::size\_t processBytes ( WritableMemRegion** *out,* **ReadOn-**

<span id="page-320-1"></span>**[SWS\_CRYPTO\_23621] Interface definition:** d Processes a non-final part of mes-

Actual size of output data (i.e. a number of first bytes updated in the output

If [\(isBytewiseMode\(\)](#page-316-5) == false) then it **must** be: out.size() >= (((in.size() + [getBlockSize\(\)](#page-316-4) - 1) / [getBlockSize\(\)\)](#page-316-4) ∗ [get-](#page-316-4)

If [\(isBytewiseMode\(\)](#page-316-5) == true) then it **must** be: out.size() >=

This method is "copy inefficient", therefore it should be used only by a calling

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if the output buffer has incorrect size.

*[CryptoLogicError](#page-147-3)* if data processing was not started by the [start\(\)](#page-317-2) method call.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

application that cannot control the chunking of the original message!

**lyMemRegion** *in* **) [pure virtual], [noexcept]**

sage (that is not aligned to the block-size boundary).

out *out* An output data buffer. in *in* An input data buffer.

on the block size (see [getBlockSize\(\)](#page-316-4)). *[CryptoLogicError](#page-147-3)* if this method called after processign of

**Exceptions**

**Parameters**

Returns

Note

**Exceptions**

321 of 412

buffer).

[BlockSize\(\)\)](#page-316-4)

in.size()

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

AUTOSAR AP Release 18-03

<span id="page-321-0"></span>**9.59.3.12 void processBytes ( std::vector**< **byte\_t, Alloc** > **&** *out,* **ReadOnly-**

<span id="page-321-1"></span>**[SWS\_CRYPTO\_23622] Interface definition:** d Processes a non-final part of mes-

This method sets the size of the output container according to actually saved

If [\(isBytewiseMode\(\)](#page-316-5) == false) then it **must** be: out.capacity() >= (((in.size() + [getBlockSize\(\)](#page-316-4) - 1) / [getBlockSize\(\)\)](#page-316-4) ∗

If [\(isBytewiseMode\(\)](#page-316-5) == true) then it **must** be: out.capacity() >=

This method is "copy inefficient", therefore it should be used only by a calling

*[CryptoInvalidArgument](#page-146-6)* if capacity of the output container is not

*[CryptoLogicError](#page-147-3)* if data processing was not started by the [start\(\)](#page-317-2) method call.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

enough.

— AUTOSAR CONFIDENTIAL —

application that cannot control the chunking of the original message!

**MemRegion** *in* **) [inline], [noexcept]**

sage (that is not aligned to the block-size boundary).

*Alloc* Custom allocator type of the output container.

out *out* A managed container for output data.

in *in* An input data buffer.

[getBlockSize\(\)\)](#page-316-4)

in.size()

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**Template Parameters**

**Parameters**

Note

value.

**Exceptions**

322 of 412

AUTOSAR AP Release 18-03

processBytes

finishBytes

<span id="page-322-0"></span>**9.59.3.13 virtual std::size\_t finishBytes ( WritableMemRegion** *out,* **ReadOnly-**

<span id="page-322-1"></span>**[SWS\_CRYPTO\_23623] Interface definition:** d Processes a final part of message

Actual size of output data (i.e. a number of first bytes that were updated in the

If [\(isBytewiseMode\(\)](#page-316-5) == false) then it **must** be: out.size() >= (((in.size() + [getBlockSize\(\)](#page-316-4) ∗ [\(isDirectTransform\(\)](#page-330-6) ? 2 :

If [\(isBytewiseMode\(\)](#page-316-5) == true) then it **must** be: out.size() >=

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if the output buffer has incorrect size.

*[CryptoLogicError](#page-147-3)* if data processing was not started by the [start\(\)](#page-317-2) method call.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

1) - 1) / [getBlockSize\(\)\)](#page-316-4) ∗ [getBlockSize\(\)\)](#page-316-4)

**MemRegion** *in* **) [pure virtual], [noexcept]**

Here is the call graph for this function:

(that is not aligned to the block-size boundary).

out *out* An output data buffer. in *in* An input data buffer.

output buffer).

in.size()

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

**Parameters**

Returns

Note

**Exceptions**

323 of 412

processBytes

AUTOSAR AP Release 18-03

<span id="page-323-0"></span>**9.59.3.14 void finishBytes ( std::vector**< **byte\_t, Alloc** > **&** *out,* **ReadOnlyMem-**

<span id="page-323-1"></span>**[SWS\_CRYPTO\_23624] Interface definition:** d Processes a final part of message

This method sets the size of the output container according to actually saved

If [\(isBytewiseMode\(\)](#page-316-5) == false) then it **must** be: out.capacity() >= (((in.size() + [getBlockSize\(\)](#page-316-4) ∗ [\(isDirectTransform\(\)](#page-330-6) ? 2 :

If [\(isBytewiseMode\(\)](#page-316-5) == true) then it **must** be: out.capacity() >=

*[CryptoInvalidArgument](#page-146-6)* if capacity of the output container is not

*[CryptoLogicError](#page-147-3)* if data processing was not started by the [start\(\)](#page-317-2) method call.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

enough.

finishBytes finishBytes

— AUTOSAR CONFIDENTIAL —

1) - 1) / [getBlockSize\(\)\)](#page-316-4) ∗ [getBlockSize\(\)\)](#page-316-4)

**Region** *in* **) [inline], [noexcept]**

(that is not aligned to the block-size boundary).

*Alloc* Custom allocator type of the output container.

out *out* A managed container for output data.

in *in* An input data buffer.

**Template Parameters**

**Parameters**

Note

value.

**Exceptions**

<span id="page-323-2"></span>324 of 412

in.size()

c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

Here is the call graph for this function:

AUTOSAR AP Release 18-03

<span id="page-324-0"></span>**9.60 SymmetricBlockCipherCtx Interface Reference**

SymmetricKeyContext

325 of 412

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

SymmetricBlockCipherCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BlockCryptor

Inheritance diagram for SymmetricBlockCipherCtx:

AUTOSAR AP Release 18-03

Collaboration diagram for SymmetricBlockCipherCtx:

SymmetricBlockCipherCtx

• typedef std::unique\_ptr< [SymmetricBlockCipherCtx,](#page-323-2) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-326-9)

• virtual void [processBlocks](#page-326-8) [\(WritableMemRegion](#page-88-10) out, [ReadOnlyMemRegion](#page-88-11) in)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BlockCryptor

SymmetricKeyContext

• virtual std::size\_t [getBlockSize](#page-326-7) () const noexcept(true)=0

**Public Types**

326 of 412

**Public Member Functions**

const noexcept(false)=0

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-326-6"></span>**[SWS\_CRYPTO\_23700] Interface definition:** d Interface of a Symmetric Block Cipher

<span id="page-326-2"></span>**9.60.2.1 typedef std::unique\_ptr**<**SymmetricBlockCipherCtx, CustomDeleter**>

<span id="page-326-9"></span>**[SWS\_CRYPTO\_23701] Interface definition:** d Unique smart pointer of the interface.

<span id="page-326-4"></span>**9.60.3.1 virtual std::size\_t getBlockSize ( ) const [pure virtual], [noex-**

<span id="page-326-7"></span>**[SWS\_CRYPTO\_23711] Interface definition:** d Returns a fixed size of the input/out-

[getBlockSize\(\)](#page-326-7) == BlockCryptor::maxInputSize(true) ==

<span id="page-326-5"></span>**9.60.3.2 virtual void processBlocks ( WritableMemRegion** *out,* **ReadOnlyMem-**

<span id="page-326-8"></span>**[SWS\_CRYPTO\_23712] Interface definition:** d Processes provided blocks without

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Region** *in* **) const [pure virtual], [noexcept]**

**Additional Inherited Members**

<span id="page-326-0"></span>**9.60.1 Detailed Description**

<span id="page-326-1"></span>**9.60.2 Member Typedef Documentation**

<span id="page-326-3"></span>**9.60.3 Member Function Documentation**

Size of the data block in bytes.

c*[\(RS\\_CRYPTO\\_02302,](#page-39-1) [RS\\_CRYPTO\\_02309\)](#page-41-0)*

out *out* An output data buffer. in *in* An input data buffer.

BlockCryptor::maxOutputSize(true)

Context with padding

c*[\(RS\\_CRYPTO\\_02201\)](#page-36-0)*

**uptr\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**cept]**

put block of data.

Returns

padding.

**Parameters**

327 of 412

Note

AUTOSAR AP Release 18-03

The in and out buffers **must** have equal size and this size MUST be divisible by

value.

sizes.

SymmetricKey

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Key

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

*[CryptoInvalidArgument](#page-146-6)* if input or output buffers have incorrect

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

the block size (see [getBlockSize\(\)](#page-326-7)).

<span id="page-327-0"></span>**9.61 SymmetricKey Interface Reference**

Inheritance diagram for SymmetricKey:

Note

**Exceptions**

328 of 412

<span id="page-327-1"></span>c*[\(RS\\_CRYPTO\\_02302\)](#page-39-1)*

AUTOSAR AP Release 18-03

Collaboration diagram for SymmetricKey:

**Public Types**

**Additional Inherited Members**

<span id="page-328-0"></span>**9.61.1 Detailed Description**

**trc\_t**

329 of 412

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02403\)](#page-45-2)*

<span id="page-328-1"></span>**9.61.2 Member Typedef Documentation**

SymmetricKey

• typedef std::unique\_ptr< const [SymmetricKey,](#page-327-1) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-328-4)

<span id="page-328-2"></span>**9.61.2.1 typedef std::unique\_ptr**<**const SymmetricKey, CustomDeleter**> **up-**

<span id="page-328-4"></span>**[SWS\_CRYPTO\_23801] Interface definition:** d Unique smart pointer of the interface.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-328-3"></span>**[SWS\_CRYPTO\_23800] Interface definition:** d Symmetric [Key](#page-220-5) interface

Key

KeyMaterial CryptoObject

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

KeyDiversifierCtx MessageAuthCodeCtx RandomGeneratorCtx StreamCipherCtx SymmetricBlockCipherCtx SymmetricKeyWrapCtx

<span id="page-329-1"></span>c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

<span id="page-329-0"></span>**9.62 SymmetricKeyContext Interface Reference**

SymmetricKeyContext

SymmetricKeyContext

• virtual void [setKey](#page-330-4) (const [SymmetricKey](#page-327-1) &key, bool directTransform=true) noex-

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for SymmetricKeyContext:

CustomDisposable CryptoPrimitiveId CryptoContext KeyedContext

Collaboration diagram for SymmetricKeyContext:

**Public Member Functions**

cept(false)=0

330 of 412

AUTOSAR AP Release 18-03

AuthStreamCipherCtx

• virtual bool [isDirectTransform](#page-330-6) () const noexcept(true)=0

*=* **true ) [pure virtual], [noexcept]**

<span id="page-330-5"></span>**[SWS\_CRYPTO\_23900] Interface definition:** d Generalized interface of Symmetric

<span id="page-330-2"></span>**9.62.2.1 virtual void setKey ( const SymmetricKey &** *key,* **bool** *directTransform*

<span id="page-330-4"></span>**[SWS\_CRYPTO\_23911] Interface definition:** d Sets (deploy) a key to the symmetric

in *directTransform* Direction indicator: deploy the key for direct transformation (if true) or for reverse one (if false).

<span id="page-330-3"></span>**9.62.2.2 virtual bool isDirectTransform ( ) const [pure virtual], [noex-**

<span id="page-330-6"></span>**[SWS\_CRYPTO\_23912] Interface definition:** d Gets configured "direction" of the

— AUTOSAR CONFIDENTIAL —

transformation: direct (e.g. encryption) or reverse (e.g. decryption).

*[CryptoRuntimeError](#page-203-2)* if the crypto primitive or usage

*[CryptoUsageViolation](#page-206-2)* if this transformation type is prohibited

restictions of the provided key is incompatible with this context or

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

by the "allowed usage" restrictions of

transformation direction.

provided key object.

**Additional Inherited Members**

<span id="page-330-0"></span>**9.62.1 Detailed Description**

<span id="page-330-1"></span>**9.62.2 Member Function Documentation**

in *key* A reference to a source key.

c*[\(RS\\_CRYPTO\\_02001,](#page-32-1) [RS\\_CRYPTO\\_02003\)](#page-32-5)*

**cept]**

[Key](#page-220-5) algorithm Context

c*[\(RS\\_CRYPTO\\_02201\)](#page-36-0)*

algorithm context.

**Parameters**

**Exceptions**

331 of 412

AUTOSAR AP Release 18-03

true if the context configured for a direct transformation and false if for a re-

SymmetricKeyWrapCtx

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-331-0"></span>**9.63 SymmetricKeyWrapCtx Interface Reference**

Inheritance diagram for SymmetricKeyWrapCtx:

Returns

332 of 412

verse one.

<span id="page-331-1"></span>c*[\(RS\\_CRYPTO\\_02309\)](#page-41-0)*

AUTOSAR AP Release 18-03

Collaboration diagram for SymmetricKeyWrapCtx:

**Public Types**

**Public Member Functions**

cept(true)=0

333 of 412

&key) const noexcept(false)=0

SymmetricKeyWrapCtx

• typedef std::unique\_ptr< [SymmetricKeyWrapCtx,](#page-331-1) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-333-7)

• virtual std::size\_t [calculateWrappedKeySize](#page-334-3) (std::size\_t keyLength) const noex-

• virtual void [wrapKeyMaterial](#page-335-3) [\(WritableMemRegion](#page-88-10) wrapped, const [KeyMaterial](#page-266-5)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual std::size\_t [targetKeyGranularity](#page-333-6) () const noexcept(true)=0 • virtual std::size\_t [maxTargetKeyLength](#page-334-2) () const noexcept(true)=0

SymmetricKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

• virtual [SecretSeed::uptrc\\_t](#page-297-6) [unwrapSeed](#page-335-2) [\(ReadOnlyMemRegion](#page-88-11) wrappedSeed, [AlgId\\_t](#page-155-4) targetAlgId, [SecretSeed::Usage\\_t](#page-297-5) allowedUsage, [ReservedObjectIn](#page-98-8)[dex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0 • virtual [Key::uptrc\\_t](#page-223-9) [unwrapKey](#page-337-1) [\(ReadOnlyMemRegion](#page-88-11) wrappedKey, [AlgId\\_t](#page-155-4) algId, [Key::Usage\\_t](#page-223-6) allowedUsage, [DomainParameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const

<span id="page-333-5"></span>**[SWS\_CRYPTO\_24000] Interface definition:** d Interface of a symmetric key wrap

<span id="page-333-2"></span>**9.63.2.1 typedef std::unique\_ptr**<**SymmetricKeyWrapCtx, CustomDeleter**>

<span id="page-333-7"></span>**[SWS\_CRYPTO\_24001] Interface definition:** d Unique smart pointer of the interface.

<span id="page-333-4"></span>**9.63.3.1 virtual std::size\_t targetKeyGranularity ( ) const [pure virtual],**

<span id="page-333-6"></span>**[SWS\_CRYPTO\_24011] Interface definition:** d Returns expected granularity of the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[Key](#page-220-5) Wrapping of a whole key object (including associated meta-data) can be done by exportXxx() / importXxx() methods, but without compliance to

algorithm (for AES it should be compatible with RFC3394 or RFC5649).

c*[\(RS\\_CRYPTO\\_02104,](#page-34-2) [RS\\_CRYPTO\\_02208,](#page-39-2) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

noexcept(false)=0

**Additional Inherited Members**

<span id="page-333-0"></span>**9.63.1 Detailed Description**

RFC3394 or RFC5649.

**uptr\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

target key (block size).

Returns

334 of 412

<span id="page-333-1"></span>**9.63.2 Member Typedef Documentation**

<span id="page-333-3"></span>**9.63.3 Member Function Documentation**

**[noexcept]**

Size of the block in bytes.

Note

AUTOSAR AP Release 18-03

If the class implements RFC3394 (KW without padding) then this method should

If the class implements RFC5649 (KW with padding) then this method should

<span id="page-334-0"></span>**9.63.3.2 virtual std::size\_t maxTargetKeyLength ( ) const [pure virtual],**

<span id="page-334-2"></span>**[SWS\_CRYPTO\_24012] Interface definition:** d Returns maximum length of the target

This method can be useful for some implementations different from RFC3394 /

<span id="page-334-1"></span>**9.63.3.3 virtual std::size\_t calculateWrappedKeySize ( std::size\_t** *keyLength* **)**

<span id="page-334-3"></span>**[SWS\_CRYPTO\_24013] Interface definition:** d Calculates size of the wrapped key in

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Note

Returns

**Parameters**

Returns

335 of 412

Note

return 8 (i.e. 8 octets = 64 bits).

return 1 (i.e. 1 octet = 8 bits).

**[noexcept]**

key supported by the implementation.

bytes from original key length in bits.

in *keyLength* Original key length in bits.

Size of the wrapped key in bytes.

Maximum length of the target key in bits.

**const [pure virtual], [noexcept]**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

RFC5649.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

This method can be useful for some implementations different from RFC3394 /

<span id="page-335-0"></span>**9.63.3.4 virtual void wrapKeyMaterial ( WritableMemRegion** *wrapped,* **const KeyMaterial &** *key* **) const [pure virtual], [noexcept]**

<span id="page-335-3"></span>**[SWS\_CRYPTO\_24014] Interface definition:** d Executes the [Key](#page-220-5) Wrap operation for

A smart unique pointer to Secure BLOB that contains wrapped key.

based on the AES block cipher and applied to an AES key.

This method should be compliant to RFC3394 or RFC5649 if implementation is

Method [calculateWrappedKeySize\(\)](#page-334-3) can be used for size calculation of the

*[CryptoInvalidArgument](#page-146-6)* if the size of wrapped buffer is not

value.

**gion** *wrappedSeed,* **AlgId\_t** *targetAlgId,* **SecretSeed::Usage\_t** *allowedUsage,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-LOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noexcept]**

<span id="page-335-1"></span>**9.63.3.5 virtual SecretSeed::uptrc\_t unwrapSeed ( ReadOnlyMemRe-**

<span id="page-335-2"></span>**[SWS\_CRYPTO\_24015] Interface definition:** d Executes the [Key](#page-220-5) Unwrap operation

— AUTOSAR CONFIDENTIAL —

for provided BLOB and produce [SecretSeed](#page-295-3) object.

unsupported length. *[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

enough for storing the result or key has

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Note

RFC5649.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

the provided key material.

required output buffer.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

out *wrapped* Output buffer for the wrapped key. in *key* A key that should be wrapped.

**Parameters**

Returns

**Exceptions**

336 of 412

Note

AUTOSAR AP Release 18-03

**Parameters**

Returns

Note

**Exceptions**

337 of 412

terial.

in *wrappedSeed* A memory region that contains wrapped seed.

seed-length).

the heap.

c*[\(RS\\_CRYPTO\\_02007,](#page-33-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

in *allowedUsage* Allowed usage scope of the target seed.

in *targetAlgId* Target symmetric algorithm identifier (also defines a target

in *reservedIndex* An optional index of reserved Object slot that should be used

A smart unique pointer to [SecretSeed](#page-295-3) object, which keeps unwrapped key ma-

This method should be compliant to RFC3394 or RFC5649 if implementation is

The created [SecretSeed](#page-295-3) object has following attributes: session and non-

*[CryptoInvalidArgument](#page-146-6)* if the size of provided wrapped key is unsupported.

impossible.

— AUTOSAR CONFIDENTIAL —

value.

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

based on the AES block cipher and applied to an AES key material.

exportable (because it was imported without meta-information).

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

<span id="page-337-0"></span>**9.63.3.6 virtual Key::uptrc\_t unwrapKey ( ReadOnlyMemRegion** *wrapped-*

<span id="page-337-1"></span>**[SWS\_CRYPTO\_24016] Interface definition:** d Executes the [Key](#page-220-5) Unwrap operation

in *allowedUsage* Flags that define a list of allowed transformations' types in

in *params* An optional pointer to Domain Parameters required for full

in *reservedIndex* An optional index of reserved Object slot that should be used

A smart unique pointer to [Key](#page-220-5) object, which keeps unwrapped key material.

This method should be compliant to RFC3394 or RFC5649 if implementation is

The created [Key](#page-220-5) object has following attributes: session and non-exportable (be-

If (params != nullptr) then the domain parameters object must be in the

If (params != nullptr) then at least the parameters' [COUID](#page-102-4) must be saved

*[CryptoInvalidArgument](#page-146-6)* if the size of provided wrapped key is unsupported.

value.

— AUTOSAR CONFIDENTIAL —

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

S-boxes of GOST28147-89).

based on the AES block cipher and applied to an AES key.

cause it was imported without meta-information)!

to the dependency field of the produced key object.

completed state (see [DomainParameters\)](#page-210-4)!

in *wrappedKey* A memory region that contains wrapped key. in *algId* Identifier of target symmetric crypto algorithm.

**cept]**

**Parameters**

Returns

**Exceptions**

338 of 412

Note

for provided BLOB and produce [Key](#page-220-5) object.

[Key\)](#page-220-5).

the heap.

*Key,* **AlgId\_t** *algId,* **Key::Usage\_t** *allowedUsage,* **DomainParameters::sptrc\_t** *params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noex-**

which the target key can be used (see constants in scope of

specification of the symmetric transformation (e.g. variable

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

VerifyPublicCtx

— AUTOSAR CONFIDENTIAL —

SignatureHandler

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

<span id="page-338-1"></span>c*[\(RS\\_CRYPTO\\_02404,](#page-45-1) [RS\\_CRYPTO\\_02115\)](#page-36-4)*

Inheritance diagram for VerifyPublicCtx:

339 of 412

<span id="page-338-0"></span>**9.64 VerifyPublicCtx Interface Reference**

AUTOSAR AP Release 18-03

Collaboration diagram for VerifyPublicCtx:

**Public Types**

340 of 412

**Public Member Functions**

const noexcept(false)=0

const noexcept(false)=0

VerifyPublicCtx

• virtual bool [verify](#page-340-6) (const [HashFunctionCtx](#page-219-4) &hash, const [Signature](#page-303-4) &signature)

• virtual bool [verify](#page-341-1) [\(ReadOnlyMemRegion](#page-88-11) hash, [ReadOnlyMemRegion](#page-88-11) signature)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• typedef std::unique\_ptr< [VerifyPublicCtx,](#page-338-1) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-340-7)

SignatureHandler

PublicKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-340-5"></span>**[SWS\_CRYPTO\_24100] Interface definition:** d [Signature](#page-303-4) Verification Public key Con-

<span id="page-340-2"></span>**9.64.2.1 typedef std::unique\_ptr**<**VerifyPublicCtx, CustomDeleter**> **uptr\_t**

<span id="page-340-7"></span>**[SWS\_CRYPTO\_24101] Interface definition:** d Unique smart pointer of the interface.

<span id="page-340-4"></span>**9.64.3.1 virtual bool verify ( const HashFunctionCtx &** *hash,* **const Signature**

<span id="page-340-6"></span>**[SWS\_CRYPTO\_24111] Interface definition:** d Verify signature by a digest value

in *hash* A finalized hash-function context that contains a digest value ready

true if the signature was verified successfully and false otherwise.

the hash algorithm specified in the signature!

sponded dependency [COUID](#page-102-4) in the signature!

signature algorithm specification of the context!

signature object and the signature verification context!

If any of the 4 mentioned below conditions was violated then this method returns

• This method must control compliance of the real hash-function algorithm to

• This method must check equality of the real public key [COUID](#page-102-4) and corre-

• This method must control the hash-function algorithm ID compliance to the

• This method must control compliance of the signature algorithm ID in the

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

**&** *signature* **) const [pure virtual], [noexcept]**

**Additional Inherited Members**

<span id="page-340-0"></span>**9.64.1 Detailed Description**

<span id="page-340-1"></span>**9.64.2 Member Typedef Documentation**

<span id="page-340-3"></span>**9.64.3 Member Function Documentation**

for the verification. in *signature* A signature object for the verification.

stored in the hash-function context.

c*[\(RS\\_CRYPTO\\_02204\)](#page-38-1)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Parameters**

Returns

341 of 412

false:

Note

text interface

AUTOSAR AP Release 18-03

value or the method hash.finish() was not called before this method call.

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

<span id="page-341-0"></span>**9.64.3.2 virtual bool verify ( ReadOnlyMemRegion** *hash,* **ReadOnlyMemRegion**

<span id="page-341-1"></span>**[SWS\_CRYPTO\_24112] Interface definition:** d Verify signature by a directly provided

true if the signature was verified successfully and false otherwise.

If sizes of the hash or signature values are incorrect then this method returns

value.

— AUTOSAR CONFIDENTIAL —

*[CryptoLogicError](#page-147-3)* if the context was not initialized by a key

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*signature* **) const [pure virtual], [noexcept]**

in *hash* A hash value for the verification.

false (before starting of any calculations)!

in *signature* A signature value for the verification.

**Exceptions**

hash value.

**Parameters**

Returns

**Exceptions**

342 of 412

<span id="page-341-2"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Note

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

<span id="page-342-0"></span>**9.65 X509AlgorithmId Interface Reference**

CryptoPrimitiveId

Collaboration diagram for X509AlgorithmId:

CryptoPrimitiveId

**Public Types**

343 of 412

CustomDisposable

CustomDisposable

X509AlgorithmId

SignatureHandler Serializable

X509PublicKeyInfo X509Signature

X509AlgorithmId

• typedef std::unique\_ptr< const [X509AlgorithmId,](#page-341-2) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-343-7)

— AUTOSAR CONFIDENTIAL —

SignatureHandler Serializable

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Inheritance diagram for X509AlgorithmId:

AUTOSAR AP Release 18-03

**Public Member Functions**

cept(true)=0

c*[\(RS\\_CRYPTO\\_02307\)](#page-40-3)*

**trc\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

ters in this object.

344 of 412

<span id="page-343-1"></span>**9.65.2 Member Typedef Documentation**

<span id="page-343-3"></span>**9.65.3 Member Function Documentation**

**[noexcept]**

Note

**Additional Inherited Members**

<span id="page-343-0"></span>**9.65.1 Detailed Description**

• virtual bool [hasDomainParameters](#page-343-5) () const noexcept(true)=0

<span id="page-343-6"></span>**[SWS\_CRYPTO\_24200] Interface definition:** d X.509 Algorithm ID interface.

[getPrimitiveId\(\)](#page-157-6) will return ALGID\_UNKNOWN!

• virtual [DomainParameters::sptrc\\_t](#page-212-11) [getDomainParameters](#page-344-2) [\(ReservedObjectIn](#page-98-8)[dex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0 • virtual bool [isSameParameters](#page-344-3) (const [DomainParameters](#page-210-4) &params) const noex-

If instance of this interface is created for unsupported algorithm, then method

<span id="page-343-2"></span>**9.65.2.1 typedef std::unique\_ptr**<**const X509AlgorithmId, CustomDeleter**> **up-**

<span id="page-343-7"></span>**[SWS\_CRYPTO\_24201] Interface definition:** d Unique smart pointer of the interface.

<span id="page-343-4"></span>**9.65.3.1 virtual bool hasDomainParameters ( ) const [pure virtual],**

<span id="page-343-5"></span>**[SWS\_CRYPTO\_24211] Interface definition:** d Verifies presence of domain parame-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

Returns

**Parameters**

Returns

Note

ters.

**Exceptions**

345 of 412

c*[\(RS\\_CRYPTO\\_02108\)](#page-35-3)*

true if this instance includes domain parameters.

**[pure virtual], [noexcept]**

the heap.

ciated with the public key of the subject.

the public key of the subject.

<span id="page-344-0"></span>**9.65.3.2 virtual DomainParameters::sptrc\_t getDomainParameters ( Reserve-**

<span id="page-344-2"></span>**[SWS\_CRYPTO\_24212] Interface definition:** d Get domain parameters object asso-

in *reservedIndex* An optional index of reserved Object slot that should be used

Smart unique pointer to the created Domain parameters object associated with

This method returns nullptr if this instance does not include domain parame-

**dObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const**

for this allocation or default marker, which says to allocate on

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

<span id="page-344-1"></span>**9.65.3.3 virtual bool isSameParameters ( const DomainParameters &** *params* **)**

<span id="page-344-3"></span>**[SWS\_CRYPTO\_24213] Interface definition:** d Verifies the sameness of the provided

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02306,](#page-40-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**const [pure virtual], [noexcept]**

and internally stored domain parameters.

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

**Parameters**

Returns

346 of 412

ment are identical.

<span id="page-345-1"></span>c*[\(RS\\_CRYPTO\\_02108\)](#page-35-3)*

in *params* A domain parameters object for comparison.

<span id="page-345-0"></span>**9.66 X509CertRequest Interface Reference**

Inheritance diagram for X509CertRequest:

true if values of the stored domain parameters and object provided by the argu-

X509CertRequest

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Serializable

CryptoObject

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

Collaboration diagram for X509CertRequest:

**Public Types**

**Public Member Functions**

**Additional Inherited Members**

<span id="page-346-0"></span>**9.66.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02307\)](#page-40-3)*

347 of 412

cept(false)=0

X509CertRequest

• virtual bool [verify](#page-347-5) [\(HashFunctionCtx](#page-219-4) &hash, [VerifyPublicCtx](#page-338-1) &verifier) const noex-

• virtual const [X509PublicKeyInfo](#page-348-4) & [subjectPublicKeyInfo](#page-348-3) () const noexcept(true)=0

<span id="page-346-1"></span>**[SWS\_CRYPTO\_24300] Interface definition:** d Certificate Request object interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Serializable

CryptoObject

• typedef std::unique\_ptr< const [X509CertRequest](#page-345-1) > [uptrc\\_t](#page-347-7)

• virtual const [X509Signature](#page-355-1) & [signature](#page-348-2) () const noexcept(true)=0

• virtual unsigned [version](#page-347-6) () const noexcept(true)=0

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-347-0"></span>**9.66.2 Member Typedef Documentation**

<span id="page-347-2"></span>**9.66.3 Member Function Documentation**

true if the signature is correct.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

certificate request.

**Parameters**

Returns

**Exceptions**

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

cate request.

348 of 412

Note

<span id="page-347-1"></span>**9.66.2.1 typedef std::unique\_ptr**<**const X509CertRequest**> **uptrc\_t**

*fier* **) const [pure virtual], [noexcept]**

call (the Alg ID can be got as

<span id="page-347-7"></span>**[SWS\_CRYPTO\_24301] Interface definition:** d Unique smart pointer of the interface.

<span id="page-347-3"></span>**9.66.3.1 virtual bool verify ( HashFunctionCtx &** *hash,* **VerifyPublicCtx &** *veri-*

<span id="page-347-5"></span>**[SWS\_CRYPTO\_24311] Interface definition:** d Verifies self-signed signature of the

in *hash* Temporary hash-function context that should be used in the call (the

in *verifier* Temporary signature verification context that should be used in the

This method uses key values and domain parameters stored inside the object!

<span id="page-347-4"></span>**9.66.3.2 virtual unsigned version ( ) const [pure virtual], [noexcept]**

<span id="page-347-6"></span>**[SWS\_CRYPTO\_24312] Interface definition:** d Returns format version of the certifi-

— AUTOSAR CONFIDENTIAL —

*[CryptoInvalidArgument](#page-146-6)* if the hash or verifier arguments are

configured for algorithms different from

used for this request signature.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

[X509Signature::requiredHashAlgId\(\)](#page-307-7)).

Alg ID can be got as [X509Signature::getPrimitiveId\(\)](#page-157-6)).

AUTOSAR AP Release 18-03

Returns

quest.

Returns

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

<span id="page-348-4"></span>c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

to the request.

Returns

349 of 412

**[noexcept]**

[Signature](#page-303-4) object of the request.

**[pure virtual], [noexcept]**

Subject public key included to the request.

Format version of the certificate request.

<span id="page-348-0"></span>**9.66.3.3 virtual const X509Signature& signature ( ) const [pure virtual],**

<span id="page-348-2"></span>**[SWS\_CRYPTO\_24313] Interface definition:** d Returns signature object of the re-

<span id="page-348-1"></span>**9.66.3.4 virtual const X509PublicKeyInfo& subjectPublicKeyInfo ( ) const**

<span id="page-348-3"></span>**[SWS\_CRYPTO\_24314] Interface definition:** d Returns subject public key included

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-349-0"></span>**9.67 X509PublicKeyInfo Interface Reference**

X509PublicKeyInfo

X509PublicKeyInfo

— AUTOSAR CONFIDENTIAL —

X509AlgorithmId

SignatureHandler Serializable

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

X509AlgorithmId

SignatureHandler Serializable

Inheritance diagram for X509PublicKeyInfo:

CryptoPrimitiveId

Collaboration diagram for X509PublicKeyInfo:

CryptoPrimitiveId

350 of 412

CustomDisposable

CustomDisposable

AUTOSAR AP Release 18-03

• typedef std::unique\_ptr< const [X509PublicKeyInfo,](#page-348-4) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-350-7)

• virtual [PublicKey::uptrc\\_t](#page-291-9) [getPublicKey](#page-350-5) [\(DomainParameters::sptrc\\_t](#page-212-11) params=nullptr, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=AL-](#page-99-8)

• virtual bool [isSameKey](#page-351-1) (const [PublicKey](#page-288-2) &publicKey) const noexcept(true)=0

<span id="page-350-6"></span>**[SWS\_CRYPTO\_24400] Interface definition:** d X.509 Public [Key](#page-220-5) Information inter-

<span id="page-350-2"></span>**9.67.2.1 typedef std::unique\_ptr**<**const X509PublicKeyInfo, CustomDeleter**>

<span id="page-350-7"></span>**[SWS\_CRYPTO\_24401] Interface definition:** d Unique smart pointer of the interface.

<span id="page-350-4"></span>**9.67.3.1 virtual PublicKey::uptrc\_t getPublicKey ( DomainParameters::sptrc\_t**

<span id="page-350-5"></span>**[SWS\_CRYPTO\_24411] Interface definition:** d Get public key object of the subject.

in *params* An optional pointer to Domain Parameters required for full specification of the transformation.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*params =* **nullptr***,* **ReservedObjectIndex\_t** *reservedIndex =* **AL-LOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noexcept]**

[LOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

**Public Types**

**Public Member Functions**

**Additional Inherited Members**

<span id="page-350-0"></span>**9.67.1 Detailed Description**

<span id="page-350-1"></span>**9.67.2 Member Typedef Documentation**

<span id="page-350-3"></span>**9.67.3 Member Function Documentation**

c*[\(RS\\_CRYPTO\\_02307\)](#page-40-3)*

**uptrc\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**Parameters**

351 of 412

face.

AUTOSAR AP Release 18-03

inappropriate domain parameters.

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

in *reservedIndex* An optional index of reserved Object slot that should be used

*[CryptoInvalidArgument](#page-146-6)* if the argument params refers to

impossible.

<span id="page-351-0"></span>**9.67.3.2 virtual bool isSameKey ( const PublicKey &** *publicKey* **) const [pure**

<span id="page-351-1"></span>**[SWS\_CRYPTO\_24412] Interface definition:** d Verifies the sameness of the provided

true if values of the stored public key and object provided by argument are iden-

— AUTOSAR CONFIDENTIAL —

Smart unique pointer to the created public key of the subject.

c*[\(RS\\_CRYPTO\\_02108,](#page-35-3) [RS\\_CRYPTO\\_02306,](#page-40-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

**virtual], [noexcept]**

in *publicKey* A public key object for comparison.

and kept public keys.

**Parameters**

Returns

352 of 412

tical.

the heap.

Returns

**Exceptions**

for this allocation or default marker, which says to allocate on

AUTOSAR AP Release 18-03

Note

353 of 412

<span id="page-352-1"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

This method compare the public key values only.

<span id="page-352-0"></span>**9.68 X509RequestSignerCtx Interface Reference**

X509RequestSignerCtx

— AUTOSAR CONFIDENTIAL —

SignatureHandler

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

PrivateKeyContext

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

Inheritance diagram for X509RequestSignerCtx:

AUTOSAR AP Release 18-03

Collaboration diagram for X509RequestSignerCtx:

X509RequestSignerCtx

• typedef std::unique\_ptr< [X509RequestSignerCtx,](#page-352-1) [CustomDeleter](#page-105-6) > [uptr\\_t](#page-354-7)

• virtual [X509CertRequest::uptrc\\_t](#page-347-7) [createCertRequest](#page-354-5) [\(ReadOnlyMemRegion](#page-88-11) derSubjectDN, [ReadOnlyMemRegion](#page-88-11) ∗x509Extensions=nullptr, unsigned version=1, [ReservedObjectIndex\\_t](#page-98-8) reservedIndex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SignatureHandler

PrivateKeyContext

**Public Types**

354 of 412

**Public Member Functions**

const noexcept(false)=0

KeyedContext

CryptoContext

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-354-6"></span>**[SWS\_CRYPTO\_24500] Interface definition:** d X.509 Request Signer Context inter-

<span id="page-354-2"></span>**9.68.2.1 typedef std::unique\_ptr**<**X509RequestSignerCtx, CustomDeleter**>

<span id="page-354-7"></span>**[SWS\_CRYPTO\_24501] Interface definition:** d Unique smart pointer of the interface.

<span id="page-354-4"></span>**9.68.3.1 virtual X509CertRequest::uptrc\_t createCertRequest ( ReadOnlyMem-**

<span id="page-354-5"></span>**[SWS\_CRYPTO\_24511] Interface definition:** d Creates certification request for a pri-

in *derSubjectDN* A DER-encoded subject distinguished name (DN) of the

in *reservedIndex* An optional index of reserved Object slot that should be

— AUTOSAR CONFIDENTIAL —

used for this allocation or default marker, which says to

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

to the certification request. in *version* Format version of the target certification request.

in *x509Extensions* A DER-encoded X.509 Extensions that should be included

private key owner.

allocate on the heap.

**Region** *derSubjectDN,* **ReadOnlyMemRegion** ∗ *x509Extensions =* **nullptr***,* **unsigned** *version =* **1***,* **ReservedObjectIndex\_t** *reservedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure virtual], [noex-**

Any private key (including keys without Key::ALLOW\_SIGNATURE attribute) can

**Additional Inherited Members**

<span id="page-354-0"></span>**9.68.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02307\)](#page-40-3)*

**uptr\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**cept]**

vate key loaded to the context.

**Parameters**

355 of 412

be loaded to this interface context!

<span id="page-354-1"></span>**9.68.2 Member Typedef Documentation**

<span id="page-354-3"></span>**9.68.3 Member Function Documentation**

face Note AUTOSAR AP Release 18-03

incorrect/unsupported value.

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

X509Signature

— AUTOSAR CONFIDENTIAL —

X509AlgorithmId

SignatureHandler Serializable

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Returns

**Exceptions**

356 of 412

Unique smart pointer to created certification request.

<span id="page-355-1"></span>c*[\(RS\\_CRYPTO\\_02306,](#page-40-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Inheritance diagram for X509Signature:

<span id="page-355-0"></span>**9.69 X509Signature Interface Reference**

CryptoPrimitiveId

CustomDisposable

*[CryptoInvalidArgument](#page-146-6)* if any of arguments has

AUTOSAR AP Release 18-03

X509Signature

• typedef std::unique\_ptr< const [X509Signature,](#page-355-1) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-357-5)

dex[=ALLOC\\_OBJECT\\_ON\\_HEAP\)](#page-99-8) const noexcept(false)=0

• virtual [Signature::uptrc\\_t](#page-305-8) [getSignature](#page-357-4) [\(ReservedObjectIndex\\_t](#page-98-8) reservedIn-

<span id="page-356-1"></span>**[SWS\_CRYPTO\_24600] Interface definition:** d X.509 [Signature](#page-303-4) interface (X.509 Al-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

X509AlgorithmId

SignatureHandler Serializable

Collaboration diagram for X509Signature:

**Public Types**

**Public Member Functions**

**Additional Inherited Members**

<span id="page-356-0"></span>**9.69.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02307\)](#page-40-3)*

357 of 412

gorithm Identifier & [Signature](#page-303-4) Value).

CryptoPrimitiveId

CustomDisposable

AUTOSAR AP Release 18-03

<span id="page-357-0"></span>**9.69.2 Member Typedef Documentation**

<span id="page-357-2"></span>**9.69.3 Member Function Documentation**

the heap.

<span id="page-357-6"></span>c*[\(RS\\_CRYPTO\\_02306,](#page-40-0) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

Smart unique pointer to the created signature object.

**[noexcept]**

**trc\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

DER-straucture.

**Parameters**

Returns

**Exceptions**

358 of 412

<span id="page-357-1"></span>**9.69.2.1 typedef std::unique\_ptr**<**const X509Signature, CustomDeleter**> **up-**

<span id="page-357-5"></span>**[SWS\_CRYPTO\_24601] Interface definition:** d Unique smart pointer of the interface.

<span id="page-357-3"></span>**9.69.3.1 virtual Signature::uptrc\_t getSignature ( ReservedObjectIndex\_t** *re-*

<span id="page-357-4"></span>**[SWS\_CRYPTO\_24611] Interface definition:** d Get signature object of the hosted

in *reservedIndex* An optional index of reserved Object slot that should be used

*servedIndex =* **ALLOC\_OBJECT\_ON\_HEAP ) const [pure virtual],**

for this allocation or default marker, which says to allocate on

*[CryptoBadAlloc](#page-143-1)* if the slot specified by reservedIndex

impossible.

— AUTOSAR CONFIDENTIAL —

is busy yet or it was not allocated or its size is not enough for placing of the target object or if (reservedIndex ==

ALLOC\_OBJECT\_ON\_HEAP), but allocation memory on the heap is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-358-0"></span>**9.70 KeysAccessViolation Interface Reference**

KeysAccessViolation

KeysAccessViolation

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecAccessViolation

SecRuntimeError

runtime\_error SecErrorInfo

SecAccessViolation

SecRuntimeError

runtime\_error SecErrorInfo

Inheritance diagram for KeysAccessViolation:

Collaboration diagram for KeysAccessViolation:

359 of 412

AUTOSAR AP Release 18-03

<span id="page-359-4"></span>**[SWS\_CRYPTO\_39900] Interface definition:** d An interface of the Key Storage Ac-

KeySlotContentProps

<span id="page-359-3"></span>**[SWS\_CRYPTO\_30004] Interface definition:** d Properties of current Key Slot Con-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

COUID

UUID

 dependencyUid objectUid

generatorUid

<span id="page-359-1"></span>**9.71 KeySlotContentProps Struct Reference**

Collaboration diagram for KeySlotContentProps:

**Additional Inherited Members**

<span id="page-359-0"></span>**9.70.1 Detailed Description**

<span id="page-359-2"></span>**9.71.1 Detailed Description**

360 of 412

tent, i.e. of a current instance stored to the Key Slot.

cess Violation exception.

<span id="page-359-5"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

AUTOSAR AP Release 18-03

A value of the allowedUsage field is bitwise AND of the common usage flags defined at run-time and the usage flags defined by the [UserPermissions](#page-374-8) prototype

Note

for current Actor (application).

<span id="page-360-0"></span>**9.71.2 Member Data Documentation**

UID of a Crypto Object stored to the slot.

Cryptoalgorithm of actual object stored to slot.

Actual size of an object currently stored to the slot.

<span id="page-360-5"></span>**9.71.2.5 AllowedUsageFlags\_t allowedUsage**

<span id="page-360-8"></span>Effective value of the exportability attribute of current object.

<span id="page-360-6"></span>**9.71.2.6 CryptoObjectType objectType**

Actual type of an object stored to the slot.

<span id="page-360-7"></span>**9.71.2.7 bool exportability**

361 of 412

UID of a Crypto Object from which depends object stored to the slot.

Actual usage restriction flags of an object stored to the slot for the current application.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-360-2"></span>**9.71.2.2 COUID dependencyUid**

<span id="page-360-3"></span>**9.71.2.3 CryptoAlgId\_t algId**

<span id="page-360-4"></span>**9.71.2.4 std::size\_t objectSize**

<span id="page-360-1"></span>**9.71.2.1 COUID objectUid**

c*[\(RS\\_CRYPTO\\_02005,](#page-32-4) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

<span id="page-361-0"></span>**9.72 KeySlotPrototypeProps Struct Reference**

KeySlotPrototypeProps

UUID

 ownerUid cryptoProviderUid logicalSlotUid

<span id="page-361-6"></span>**[SWS\_CRYPTO\_30002] Interface definition:** d Prototyped Properties of a Key Slot.

c*[\(RS\\_CRYPTO\\_02009,](#page-33-5) [RS\\_CRYPTO\\_02110,](#page-35-0) [RS\\_CRYPTO\\_02116,](#page-36-2)*

[UUID](#page-117-3) of a Crypto Provider assigned for this key slot processing (at Integration stage).

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

COUID

generatorUid

versionTrack

Collaboration diagram for KeySlotPrototypeProps:

<span id="page-361-1"></span>**9.72.1 Detailed Description**

<span id="page-361-2"></span>**9.72.2 Member Data Documentation**

<span id="page-361-4"></span>**9.72.2.2 ActorUID\_t ownerUid**

362 of 412

<span id="page-361-3"></span>**9.72.2.1 LogicalSlotUID\_t logicalSlotUid**

UID of an Owner actor (application) of this key slot.

<span id="page-361-5"></span>**9.72.2.3 CryptoProviderUID\_t cryptoProviderUid**

Logical Slot UID defined at Design phase of the Owner software.

*[RS\\_CRYPTO\\_02404\)](#page-45-1)*

AUTOSAR AP Release 18-03

[COUID](#page-102-4) of last object stored to this slot (versionTrack.generatorUid restricts objects'

Cryptoalgorithm restriction (ALGID\_ANY means without restriction). Algorithm can be

Restriction of an object type that can be stored the slot (if [CryptoObject-](#page-89-6)

Type of object from which depends type prototyped for this slot (if [CryptoObject-](#page-100-7)

<span id="page-362-7"></span>Exportability restriction: if false then any exportable object cannot be saved to this slot.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Version Control Type selects a rule restriction source of stored objects.

<span id="page-362-0"></span>**9.72.2.4 COUID versionTrack**

<span id="page-362-1"></span>**9.72.2.5 CryptoAlgId\_t algId**

<span id="page-362-2"></span>**9.72.2.6 std::size\_t slotCapacity**

<span id="page-362-3"></span>**9.72.2.7 CryptoObjectType objectType**

[Type::UNKNOWN](#page-89-6) then without restriction).

[Type::NONE](#page-100-7) then without dependency).

<span id="page-362-6"></span>**9.72.2.10 bool exportability**

363 of 412

<span id="page-362-4"></span>**9.72.2.8 CryptoObjectType dependecyType**

<span id="page-362-5"></span>**9.72.2.9 VersionControlType versionControl**

Capacity of the slot in bytes.

partially specified: family & length, mode, padding.

source).

AUTOSAR AP Release 18-03

<span id="page-363-0"></span>**9.73 KeyStorageProvider Interface Reference**

enable\_shared\_from

enable\_shared\_from

• typedef std::shared\_ptr< [KeyStorageProvider](#page-362-7) > [sptr\\_t](#page-365-5)

• using [SlotNumber\\_t](#page-365-6) = std::size\_t

• using [SlotUid\\_t](#page-366-8) = [LogicalSlotUID\\_t](#page-87-10)

• using [ContentType\\_t](#page-366-6) = [CryptoObjectType](#page-88-7)

• virtual ∼[KeyStorageProvider](#page-366-7) ()=default

• using [ObjectUid\\_t](#page-365-4) = [COUID](#page-102-4)

**Public Member Functions**

KeyStorageProvider

KeyStorageProvider

\_this< KeyStorageProvider > ProviderInfo

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\_this< KeyStorageProvider > ProviderInfo

Inheritance diagram for KeyStorageProvider:

Collaboration diagram for KeyStorageProvider:

**Public Types**

364 of 412

AUTOSAR AP Release 18-03

• virtual [SlotNumber\\_t](#page-365-6) [findSlot](#page-366-9) (const [SlotUid\\_t](#page-366-8) &slotUid, [CryptoProviderUID\\_t](#page-87-9) &providerUid, [SlotNumber\\_t](#page-365-6) previousFound[=INVALID\\_SLOT\)](#page-374-9) const noex-

• virtual [SlotNumber\\_t](#page-365-6) [findObject](#page-367-1) (const [ObjectUid\\_t](#page-365-4) &objectUid, [Content-](#page-88-7)[Type\\_t](#page-88-7) objectType, [CryptoProviderUID\\_t](#page-87-9) &providerUid, [SlotNumber\\_t](#page-365-6) previous-

• virtual [TrustedContainer::uptrc\\_t](#page-113-8) [openExisting](#page-368-3) [\(SlotNumber\\_t](#page-365-6) slotNum) noex-

• virtual [TrustedContainer::uptr\\_t](#page-113-7) [openEmpty](#page-369-2) [\(SlotNumber\\_t](#page-365-6) slotNum) noex-

• virtual void [saveVolatile](#page-369-3) [\(SlotNumber\\_t](#page-365-6) slotNum, const [TrustedContainer](#page-111-2) &con-

• virtual void [getPrototypedProps](#page-371-2) [\(SlotNumber\\_t](#page-365-6) slotNum, [KeySlotPrototypeProps](#page-360-8)

• virtual void [getContentProps](#page-371-3) [\(SlotNumber\\_t](#page-365-6) slotNum, [KeySlotContentProps](#page-359-5)

• virtual void [getDefaultCryptoProviderUid](#page-372-3) [\(SlotNumber\\_t](#page-365-6) slotNum, [Crypto-](#page-87-9)

• virtual void [getOwner](#page-372-2) [\(SlotNumber\\_t](#page-365-6) slotNum, [ActorUID\\_t](#page-87-7) &ownerUid) noex-

• virtual std::size\_t [getUsers](#page-373-1) [\(SlotNumber\\_t](#page-365-6) slotNum, std::vector< [UserPermis-](#page-374-8)

• static const [SlotNumber\\_t](#page-365-6) [INVALID\\_SLOT](#page-374-9) = static\_cast<[SlotNumber\\_t](#page-365-6)>(-1LL)

<span id="page-364-1"></span>**[SWS\_CRYPTO\_30100] Interface definition:** d Key Storage Provider interface.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual bool [isEmpty](#page-368-2) [\(SlotNumber\\_t](#page-365-6) slotNum) const noexcept(false)=0

• virtual void [clear](#page-370-1) [\(SlotNumber\\_t](#page-365-6) slotNum) noexcept(false)=0

[ProviderUID\\_t](#page-87-9) &providerUid) noexcept(false)=0

[sions](#page-374-8) > ∗users=nullptr) noexcept(false)=0

Found[=INVALID\\_SLOT\)](#page-374-9) const noexcept(true)=0

cept(true)=0

cept(false)=0

cept(false)=0

cept(false)=0

**Static Public Attributes**

**Additional Inherited Members**

<span id="page-364-0"></span>**9.73.1 Detailed Description**

365 of 412

tainer) noexcept(false)=0

&props) noexcept(false)=0

&props) noexcept(false)=0

AUTOSAR AP Release 18-03

Any object is uniquely identified by the combination of its GUID and type.

c*[\(RS\\_CRYPTO\\_02109,](#page-35-2) [RS\\_CRYPTO\\_02305,](#page-40-2) [RS\\_CRYPTO\\_02401\)](#page-44-0)*

<span id="page-365-1"></span>**9.73.2.1 typedef std::shared\_ptr**<**KeyStorageProvider**> **sptr\_t**

Only a single instance of any object is allowed in scope of each Crypto Provider

HSMs/TPMs implementing non-extractable keys should use own copies of exter-

A few software Crypto Providers can share single key slot if they support same

<span id="page-365-5"></span>**[SWS\_CRYPTO\_30101] Interface definition:** d Shared smart pointer of the interface.

<span id="page-365-6"></span>**[SWS\_CRYPTO\_30102] Interface definition:** d The Slot Number is intended for direct

"Actor" is a permanently identifiable process defined by the Startup Configuration

Access control management is based on the key slot attributes: (1) Each persistent slot always has only one "Owner" Actor that can save an object to the slot or clear it. Actor is responsible for the slot content. Only "Owner" Actor can execute export operation of a crypto object (if it is allowed by the object attributes). (2) A "User" access right for a slot can be granted to an Actor application by the Owner's manifest. The "User" access means the right to load a crypto object from the slot to the Crypto Provider via the trusted container interface. Additionally all "User" Actors obtain the "Exportability" attribute enforced to "false" (i.e.

Each "Key Slot" is intended for storing of a single cryptographic object.

they cannot export objects independently from the actual attribute value).

<span id="page-365-4"></span>**[SWS\_CRYPTO\_30104] Interface definition:** d Definition of an object UID type.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Note

format.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

addressing of the "Key Slots".

of an Executable.

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

366 of 412

<span id="page-365-3"></span>**9.73.2.3 using ObjectUid\_t = COUID**

Note

in the persistent storage!

nally supplied crypto objects.

<span id="page-365-0"></span>**9.73.2 Member Typedef Documentation**

<span id="page-365-2"></span>**9.73.2.2 using SlotNumber\_t = std::size\_t**

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02005\)](#page-32-4)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

sistent) Slot UID.

**Parameters**

367 of 412

<span id="page-366-0"></span>**9.73.2.4 using SlotUid\_t = LogicalSlotUID\_t**

c*[\(RS\\_CRYPTO\\_02404,](#page-45-1) [RS\\_CRYPTO\\_02405\)](#page-48-0)*

<span id="page-366-1"></span>**9.73.2.5 using ContentType\_t = CryptoObjectType**

<span id="page-366-2"></span>**9.73.3 Constructor & Destructor Documentation**

<span id="page-366-4"></span>**9.73.4 Member Function Documentation**

in *slotUid* Logic Slot UID.

<span id="page-366-7"></span>**[SWS\_CRYPTO\_30110] Interface definition:** d Destructor.

<span id="page-366-8"></span>**[SWS\_CRYPTO\_30105] Interface definition:** d Definition of an object UID type.

<span id="page-366-6"></span>**[SWS\_CRYPTO\_30106] Interface definition:** d Definition of a slot content type.

<span id="page-366-3"></span>**9.73.3.1 virtual** ∼**KeyStorageProvider ( ) [virtual], [default]**

<span id="page-366-5"></span>**9.73.4.1 virtual SlotNumber\_t findSlot ( const SlotUid\_t &** *slotUid,* **Cryp-**

<span id="page-366-9"></span>**[SWS\_CRYPTO\_30111] Interface definition:** d Finds a slot number by the Logic (per-

in,out *providerUid* A UID of Crypto Provider responsible for servicing of

to specific Crypto Provider. in *previousFound* A number of previous found key slot (the search will

start the search from the begin.

— AUTOSAR CONFIDENTIAL —

**VALID\_SLOT ) const [pure virtual], [noexcept]**

**toProviderUID\_t &** *providerUid,* **SlotNumber\_t** *previousFound =* **IN-**

the slot. A non-zero input value restricts a search scope

start from next slot number). INVALID\_SLOT means

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

Number of found slot or INVALID\_SLOT if a slot with such logic UID was not

If the provider UID has the zero value then the search is executed through whole

If an application needs to find all instances of a logical key slot (through all Crypto Providers) then this method should be called multiple times until it will return

<span id="page-367-0"></span>**9.73.4.2 virtual SlotNumber\_t findObject ( const ObjectUid\_t &** *objectUid,* **Con-**

<span id="page-367-1"></span>**[SWS\_CRYPTO\_30112] Interface definition:** d Finds a slot number by the Crypto

in,out *providerUid* A UID of Crypto Provider responsible for servicing of

to specific Crypto Provider. in *previousFound* A number of previous found key slot (the search will

start the search from the begin.

Number of a slot containing the found object or INVALID\_SLOT if the object was

— AUTOSAR CONFIDENTIAL —

**tentType\_t** *objectType,* **CryptoProviderUID\_t &** *providerUid,* **Slot-Number\_t** *previousFound =* **INVALID\_SLOT ) const [pure virtual],**

the slot. A non-zero input value restricts a search scope

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

start from next slot number). INVALID\_SLOT means

Key Storage (without limitation to any specific Crypto Provider).

Returns

Note

found.

INVALID\_SLOT.

**[noexcept]**

in *objectUid* Target object UID.

in *objectType* Type of the target object.

c*[\(RS\\_CRYPTO\\_02405\)](#page-48-0)*

Object's UID and type.

**Parameters**

Returns

368 of 412

not found.

AUTOSAR AP Release 18-03

If the provider UID has the zero value then the search is executed through whole

If an application needs to find all instances of a crypto objects (through all Crypto Providers) then this method should be called multiple times until it will return

<span id="page-368-0"></span>**9.73.4.3 virtual bool isEmpty ( SlotNumber\_t** *slotNum* **) const [pure vir-**

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

rights to the key slot.

has no any ("Owner" or "User") access

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

not allocated). *[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

<span id="page-368-1"></span>**9.73.4.4 virtual TrustedContainer::uptrc\_t openExisting ( SlotNumber\_t** *slot-*

<span id="page-368-3"></span>**[SWS\_CRYPTO\_30114] Interface definition:** d Opens a slot containing an existing

— AUTOSAR CONFIDENTIAL —

*Num* **) [pure virtual], [noexcept]**

object and associate a trusted container to it (for reading only).

<span id="page-368-2"></span>**[SWS\_CRYPTO\_30113] Interface definition:** d Checks the slot for emptiness.

Key Storage (without limitation to any specific Crypto Provider).

Note

**Parameters**

Returns

**Exceptions**

**Parameters**

369 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

in *slotNum* Target slot number.

INVALID\_SLOT.

c*[\(RS\\_CRYPTO\\_02004,](#page-32-3) [RS\\_CRYPTO\\_02005\)](#page-32-4)*

**tual], [noexcept]**

in *slotNum* Target slot number.

"true" if the slot is empty or "false" otherwise.

AUTOSAR AP Release 18-03

has no any ("Owner" or "User") access

Unique smart pointer to allocated trusted container associated with the slot con-

<span id="page-369-0"></span>**9.73.4.5 virtual TrustedContainer::uptr\_t openEmpty ( SlotNumber\_t** *slotNum*

<span id="page-369-2"></span>**[SWS\_CRYPTO\_30115] Interface definition:** d Associates a trusted container with

Unique smart pointer to allocated trusted container associated to the slot's space.

<span id="page-369-1"></span>**9.73.4.6 virtual void saveVolatile ( SlotNumber\_t** *slotNum,* **const TrustedCon-**

<span id="page-369-3"></span>**[SWS\_CRYPTO\_30116] Interface definition:** d Saves a content of a temporary

— AUTOSAR CONFIDENTIAL —

**tainer &** *container* **) [pure virtual], [noexcept]**

(volatile) trusted container to persistent slot on the storage.

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

is not "Owner" of the key slot.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

not allocated). *[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

**) [pure virtual], [noexcept]**

an empty slot for following writting firstly and then for reading only.

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

rights to the key slot.

not allocated). *[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

Returns

**Exceptions**

**Parameters**

Returns

**Exceptions**

370 of 412

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

tent.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

in *slotNum* Target slot number.

AUTOSAR AP Release 18-03

• the target slot is not empty; • an object with same [COUID](#page-102-4) and type already exists in the storage (or equally if the source container

• an object in the container is

restrictions (including version

• the slot number is incorrect (the

• the source container is volatile.

slot is not allocated);

is not "Owner" of the key slot.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

"session" or doesn't satisfy the slot

*[SecRuntimeError](#page-125-3)* if any of mentioned below conditions is

is not volatile);

control);

*[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

<span id="page-370-0"></span>**9.73.4.7 virtual void clear ( SlotNumber\_t** *slotNum* **) [pure virtual],**

<span id="page-370-1"></span>**[SWS\_CRYPTO\_30117] Interface definition:** d Clears the slot identified by its num-

This method must perform a secure cleanup without the ability to restore the

— AUTOSAR CONFIDENTIAL —

satisfied:

**Parameters**

**Exceptions**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

object data!

ber.

Note

371 of 412

**Parameters**

**[noexcept]**

in *slotNum* Target slot number.

in *slotNum* Target slot number. The slot should be empty!

in *container* Source volatile container.

AUTOSAR AP Release 18-03

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

rights to the key slot.

has no any ("Owner" or "User") access

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

not allocated). *[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

is not "Owner" of the key slot.

not allocated). *[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

<span id="page-371-0"></span>**9.73.4.8 virtual void getPrototypedProps ( SlotNumber\_t** *slotNum,* **KeySlotPrototypeProps &** *props* **) [pure virtual], [noexcept]**

<span id="page-371-2"></span>**[SWS\_CRYPTO\_30118] Interface definition:** d Gets the prototyped properties of the

out *props* Output buffer for storing the prototype properties of the key slot.

<span id="page-371-1"></span>**9.73.4.9 virtual void getContentProps ( SlotNumber\_t** *slotNum,* **KeySlotCon-**

<span id="page-371-3"></span>**[SWS\_CRYPTO\_30119] Interface definition:** d Gets an actual properties of a content

out *props* Output buffer for storing an actual properties of a content in the

— AUTOSAR CONFIDENTIAL —

**tentProps &** *props* **) [pure virtual], [noexcept]**

**Exceptions**

key slot.

**Parameters**

**Exceptions**

c*[\(RS\\_CRYPTO\\_02110\)](#page-35-0)*

in the key slot..

**Parameters**

372 of 412

c*[\(RS\\_CRYPTO\\_02009\)](#page-33-5)*

in *slotNum* Target slot number.

in *slotNum* Target slot number.

key slot.

AUTOSAR AP Release 18-03

has no any ("Owner" or "User") access

If this method called by a User Actor then always: props.exportability ==

<span id="page-372-0"></span>**9.73.4.10 virtual void getDefaultCryptoProviderUid ( SlotNumber\_t** *slotNum,*

<span id="page-372-3"></span>**[SWS\_CRYPTO\_30120] Interface definition:** d Gets UID of an Actor granted by the

out *providerUid* A UID of Crypto Provider responsible for servicing of the slot.

<span id="page-372-1"></span>**9.73.4.11 virtual void getOwner ( SlotNumber\_t** *slotNum,* **ActorUID\_t &**

<span id="page-372-2"></span>**[SWS\_CRYPTO\_30121] Interface definition:** d Gets UID of an Actor granted by the

— AUTOSAR CONFIDENTIAL —

*ownerUid* **) [pure virtual], [noexcept]**

**CryptoProviderUID\_t &** *providerUid* **) [pure virtual], [noex-**

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

rights to the key slot.

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

not allocated).

not allocated). *[KeysAccessViolation](#page-357-6)* if this method is called by an Actor which

Note

**Exceptions**

false.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

Owner rights for the key slot.

c*[\(RS\\_CRYPTO\\_02401\)](#page-44-0)*

Owner rights for the key slot.

in *slotNum* Target slot number.

in *slotNum* Target slot number.

**Parameters**

**Exceptions**

**Parameters**

373 of 412

AUTOSAR AP Release 18-03

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

not allocated).

<span id="page-373-0"></span>**9.73.4.12 virtual std::size\_t getUsers ( SlotNumber\_t** *slotNum,* **std::vector**<

<span id="page-373-1"></span>**[SWS\_CRYPTO\_30122] Interface definition:** d Gets Users' Permissions list of all

If (users != nullptr) then capacity of the output vector should be enough

— AUTOSAR CONFIDENTIAL —

*[SecRuntimeError](#page-125-3)* if the slot number is incorrect (the slot is

vector is not enough.

not allocated) or capacity of the output

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out *users* Optional pointer to a vector for storing output list.

**UserPermissions** > ∗ *users =* **nullptr ) [pure virtual], [noex-**

out *ownerUid* Output buffer for storing the Owner UID of the key slot.

**Exceptions**

**Parameters**

Returns

**Exceptions**

374 of 412

Note

c*[\(RS\\_CRYPTO\\_02009\)](#page-33-5)*

**cept]**

Actors granted by the User rights for the key slot.

in *slotNum* Target slot number.

Number of Users in the output list.

for storing permissions of all Users.

c*[\(RS\\_CRYPTO\\_02009,](#page-33-5) [RS\\_CRYPTO\\_02114\)](#page-36-1)*

AUTOSAR AP Release 18-03

<span id="page-374-0"></span>**9.73.5 Member Data Documentation**

**1LL) [static]**

<span id="page-374-2"></span>**9.74 UserPermissions Struct Reference**

Collaboration diagram for UserPermissions:

<span id="page-374-8"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

<span id="page-374-3"></span>**9.74.1 Detailed Description**

defined at the Design (or the Integration) stage.

<span id="page-374-4"></span>**9.74.2 Member Data Documentation**

<span id="page-374-5"></span>**9.74.2.1 ActorUID\_t actorUid**

suitable crypto contexts. ∗/.

375 of 412

<span id="page-374-1"></span>**9.73.5.1 const SlotNumber\_t INVALID\_SLOT = static\_cast**<**SlotNumber\_t**>**(-**

<span id="page-374-9"></span>32 or 64 bit depending from the system. **[SWS\_CRYPTO\_30103] Interface definition:** d A reserved slot number that cannot be used for addressing of real slots of the storage.

UserPermissions

<span id="page-374-6"></span>**[SWS\_CRYPTO\_30003] Interface definition:** d Key slot User's Permissions prototype

UID of a User Actor (application). User actor has right to load the crypto object to

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

c*[\(RS\\_CRYPTO\\_02009,](#page-33-5) [RS\\_CRYPTO\\_02114,](#page-36-1) [RS\\_CRYPTO\\_02404\)](#page-45-1)*

UUID

actorUid

<span id="page-374-7"></span>AUTOSAR AP Release 18-03

<span id="page-375-0"></span>**9.74.2.2 AllowedUsageFlags\_t allowedUsage**

<span id="page-375-1"></span>**9.75 BasicCertInfo Interface Reference**

Inheritance diagram for BasicCertInfo:

Collaboration diagram for BasicCertInfo:

• typedef std::uint32\_t [KeyConstraints\\_t](#page-376-7)

**Public Types**

376 of 412

<span id="page-375-2"></span>the actorUid. ∗/.

Restriction flags of allowed usage of a key stored to the slot for application defined by

BasicCertInfo

Serializable

Certificate CertificateRequest

BasicCertInfo

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Serializable

AUTOSAR AP Release 18-03

• virtual const crypto::X509PublicKeyInfo & [subjectPubKey](#page-376-8) () const noex-

<span id="page-376-6"></span>**[SWS\_CRYPTO\_40100] Interface definition:** d Basic [Certificate](#page-379-5) Information inter-

<span id="page-376-7"></span>**[SWS\_CRYPTO\_40101] Interface definition:** d X.509 v3 Key Constraints type defini-

<span id="page-376-4"></span>**9.75.3.1 virtual const crypto::X509PublicKeyInfo& subjectPubKey ( ) const**

<span id="page-376-8"></span>**[SWS\_CRYPTO\_40111] Interface definition:** d Get the subject public key interface.

<span id="page-376-5"></span>**9.75.3.2 virtual const X509DN& subjectDN ( ) const [pure virtual],**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual const [X509DN](#page-388-5) & [subjectDN](#page-376-9) () const noexcept(true)=0

• virtual [KeyConstraints\\_t](#page-376-7) [constraints](#page-377-5) () const noexcept(true)=0

• virtual std::uint32\_t [pathLimit](#page-377-4) () const noexcept(true)=0

• virtual bool [isCA](#page-377-3) () const noexcept(true)=0

**Public Member Functions**

<span id="page-376-0"></span>**9.75.1 Detailed Description**

<span id="page-376-1"></span>**9.75.2 Member Typedef Documentation**

<span id="page-376-3"></span>**9.75.3 Member Function Documentation**

**[pure virtual], [noexcept]**

Constant reference of the subject public key interface.

<span id="page-376-9"></span>**[SWS\_CRYPTO\_40112] Interface definition:** d Get the subject DN.

<span id="page-376-2"></span>**9.75.2.1 typedef std::uint32\_t KeyConstraints\_t**

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**[noexcept]**

face.

tion.

Returns

377 of 412

cept(true)=0

AUTOSAR AP Release 18-03

Returns

Returns

Returns

378 of 412

path limit

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**[noexcept]**

associated with this PKCS#10 object.

subject DN

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

<span id="page-377-0"></span>**9.75.3.3 virtual bool isCA ( ) const [pure virtual], [noexcept]**

true if it is a CA request, false otherwise.

length defined in the BasicConstraints extension.

<span id="page-377-3"></span>**[SWS\_CRYPTO\_40113] Interface definition:** d Find out whether this is a CA request.

<span id="page-377-1"></span>**9.75.3.4 virtual std::uint32\_t pathLimit ( ) const [pure virtual], [noex-**

<span id="page-377-4"></span>**[SWS\_CRYPTO\_40114] Interface definition:** d Return the constraint on the path

<span id="page-377-2"></span>**9.75.3.5 virtual KeyConstraints\_t constraints ( ) const [pure virtual],**

<span id="page-377-5"></span>**[SWS\_CRYPTO\_40115] Interface definition:** d Get the key constraints for the key

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

Returns

key constraints

<span id="page-378-0"></span>**9.75.4 Member Data Documentation**

**[static]**

**[static]**

**[static]**

**[static]**

**[static]**

379 of 412

The key can be used for key encipherment.

The key can be used for data encipherment.

The key can be used for a key agreement protocol execution.

The key can be used for digital signature production.

<span id="page-378-1"></span>**9.75.4.1 const KeyConstraints\_t CONSTR\_NONE = 0 [static]**

<span id="page-378-2"></span>**9.75.4.2 const KeyConstraints\_t CONSTR\_DIGITAL\_SIGNATURE = 0x08000**

<span id="page-378-3"></span>**9.75.4.3 const KeyConstraints\_t CONSTR\_NON\_REPUDIATION = 0x04000**

<span id="page-378-4"></span>**9.75.4.4 const KeyConstraints\_t CONSTR\_KEY\_ENCIPHERMENT = 0x02000**

<span id="page-378-5"></span>**9.75.4.5 const KeyConstraints\_t CONSTR\_DATA\_ENCIPHERMENT = 0x01000**

<span id="page-378-6"></span>**9.75.4.6 const KeyConstraints\_t CONSTR\_KEY\_AGREEMENT = 0x00800**

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

The key can be used in cases requiring the "non-repudiation" guarantee.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

No constraints.

AUTOSAR AP Release 18-03

<span id="page-379-0"></span>**9.75.4.7 const KeyConstraints\_t CONSTR\_KEY\_CERT\_SIGN = 0x00400**

<span id="page-379-1"></span>**9.75.4.8 const KeyConstraints\_t CONSTR\_CRL\_SIGN = 0x00200 [static]**

<span id="page-379-2"></span>**9.75.4.9 const KeyConstraints\_t CONSTR\_ENCIPHER\_ONLY = 0x00100**

<span id="page-379-3"></span>**9.75.4.10 const KeyConstraints\_t CONSTR\_DECIPHER\_ONLY = 0x00080**

Certificate

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BasicCertInfo

Serializable

The key can be used for Certificates Revokation Lists (CRL) signing.

The enciphermet key can be used for enciphering only.

<span id="page-379-5"></span>The enciphermet key can be used for deciphering only.

<span id="page-379-4"></span>**9.76 Certificate Interface Reference**

**[static]**

**[static]**

**[static]**

Inheritance diagram for Certificate:

380 of 412

The key can be used for certificates signing.

AUTOSAR AP Release 18-03

Certificate

• typedef std::unique\_ptr< const [Certificate,](#page-379-5) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-381-9)

• virtual std::size\_t [serialNumber](#page-382-5) [\(WritableMemRegion](#page-88-10) ∗sn=nullptr) const noex-

• virtual std::size\_t [authorityKeyId](#page-383-2) [\(WritableMemRegion](#page-88-10) ∗id=nullptr) const noex-

• virtual std::size\_t [subjectKeyId](#page-383-3) [\(WritableMemRegion](#page-88-10) ∗id=nullptr) const noex-

• virtual bool [verifyMe](#page-384-1) (const [Certificate](#page-379-5) ∗caCert=nullptr) const noexcept(false)=0

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-380-1"></span>**[SWS\_CRYPTO\_40200] Interface definition:** d X.509 [Certificate](#page-379-5) interface

• virtual std::uint32\_t [x509Version](#page-381-6) () const noexcept(true)=0

• virtual bool [isRoot](#page-381-7) () const noexcept(true)=0 • virtual const [X509DN](#page-388-5) & [issuerDN](#page-381-8) () const =0

• virtual time\_t [startTime](#page-382-3) () const noexcept(true)=0 • virtual time\_t [endTime](#page-382-4) () const noexcept(true)=0

BasicCertInfo

Serializable

Collaboration diagram for Certificate:

**Public Types**

**Public Member Functions**

cept(false)=0

cept(false)=0

cept(false)=0

381 of 412

<span id="page-380-0"></span>**9.76.1 Detailed Description**

AUTOSAR AP Release 18-03

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

**cept]**

X.509 version

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

cate object.

to a root CA.

Returns

382 of 412

Returns

<span id="page-381-0"></span>**9.76.2 Member Typedef Documentation**

<span id="page-381-2"></span>**9.76.3 Member Function Documentation**

<span id="page-381-1"></span>**9.76.2.1 typedef std::unique\_ptr**<**const Certificate, CustomDeleter**> **uptrc\_t**

<span id="page-381-9"></span>**[SWS\_CRYPTO\_40201] Interface definition:** d Unique smart pointer of the interface.

<span id="page-381-3"></span>**9.76.3.1 virtual std::uint32\_t x509Version ( ) const [pure virtual], [noex-**

<span id="page-381-6"></span>**[SWS\_CRYPTO\_40211] Interface definition:** d Get the X.509 version of this certifi-

<span id="page-381-4"></span>**9.76.3.2 virtual bool isRoot ( ) const [pure virtual], [noexcept]**

<span id="page-381-5"></span>**9.76.3.3 virtual const X509DN& issuerDN ( ) const [pure virtual]**

<span id="page-381-8"></span>**[SWS\_CRYPTO\_40213] Interface definition:** d Get the issuer certificate DN.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-381-7"></span>**[SWS\_CRYPTO\_40212] Interface definition:** d Check whether this certificate belongs

true if this certificate belongs to a root CA (i.e. the certificate is self-signed).

AUTOSAR AP Release 18-03

Returns

Returns

Returns

cate.

**Parameters**

Returns

buffer.

**Exceptions**

383 of 412

Note

Issuer DN of this certificate.

"Not Before" of the certificate.

"Not After" of the certificate.

<span id="page-382-0"></span>**9.76.3.4 virtual time\_t startTime ( ) const [pure virtual], [noexcept]**

<span id="page-382-1"></span>**9.76.3.5 virtual time\_t endTime ( ) const [pure virtual], [noexcept]**

<span id="page-382-4"></span>**[SWS\_CRYPTO\_40215] Interface definition:** d Get the "Not After" of the certificate.

<span id="page-382-2"></span>**9.76.3.6 virtual std::size\_t serialNumber ( WritableMemRegion** ∗ *sn =* **nullptr**

<span id="page-382-5"></span>**[SWS\_CRYPTO\_40216] Interface definition:** d Get the serial number of this certifi-

If (sn == nullptr) then this method only returns required size of the output

— AUTOSAR CONFIDENTIAL —

*[X509InvalidArgument](#page-394-9)* if (sn != nullptr), but its size is not

enough for storing the output value.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

out *sn* Optional pointer to an output buffer for storing the serial number.

**) const [pure virtual], [noexcept]**

Size of the certificate serial number in bytes.

<span id="page-382-3"></span>**[SWS\_CRYPTO\_40214] Interface definition:** d Get the "Not Before" of the certificate.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

<span id="page-383-0"></span>**9.76.3.7 virtual std::size\_t authorityKeyId ( WritableMemRegion** ∗ *id =* **nullptr**

<span id="page-383-2"></span>**[SWS\_CRYPTO\_40217] Interface definition:** d Get the DER encoded AuthorityKeyI-

If (id == nullptr) then this method only returns required size of the output

*CertInvalidArgument* if (id != nullptr), but its size is not enough for storing

<span id="page-383-1"></span>**9.76.3.8 virtual std::size\_t subjectKeyId ( WritableMemRegion** ∗ *id =* **nullptr**

<span id="page-383-3"></span>**[SWS\_CRYPTO\_40218] Interface definition:** d Get the DER encoded SubjectKeyI-

If (id == nullptr) then this method only returns required size of the output

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

**) const [pure virtual], [noexcept]**

Size of the DER encoded AuthorityKeyIdentifier in bytes.

the output value.

**) const [pure virtual], [noexcept]**

Size of the DER encoded SubjectKeyIdentifier in bytes.

out *id* An optional pointer to the output buffer.

out *id* An optional pointer to the output buffer.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

dentifier of this certificate.

**Parameters**

Returns

buffer.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

dentifier of this certificate.

**Exceptions**

**Parameters**

Returns

384 of 412

buffer.

Note

Note

AUTOSAR AP Release 18-03

*CertInvalidArgument* if (id != nullptr), but its size is not enough for storing

<span id="page-384-0"></span>**9.76.3.9 virtual bool verifyMe ( const Certificate** ∗ *caCert =* **nullptr ) const**

<span id="page-384-1"></span>**[SWS\_CRYPTO\_40219] Interface definition:** d Verify signature of the certificate.

in *caCert* An optional pointer to a Certification Authority certificate used for

Call with (caCert == nullptr) is applicable only if this is a certificate of a

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

the output value.

**[pure virtual], [noexcept]**

signature of the current one.

true if this certificate was verified successfully.

*CertRuntimeError* if this or CA certificate has incorrect structure.

**Exceptions**

**Parameters**

Returns

**Exceptions**

385 of 412

root CA.

<span id="page-384-2"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Note

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

AUTOSAR AP Release 18-03

<span id="page-385-0"></span>**9.77 CertificateRequest Interface Reference**

CertificateRequest

CertificateRequest

• typedef std::unique\_ptr< const [CertificateRequest,](#page-384-2) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-386-9)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

BasicCertInfo

Serializable

BasicCertInfo

Serializable

Inheritance diagram for CertificateRequest:

Collaboration diagram for CertificateRequest:

**Public Types**

386 of 412

AUTOSAR AP Release 18-03

**Public Member Functions**

cept(false)=0

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

**uptrc\_t**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

certificate request.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Returns

**Parameters**

387 of 412

<span id="page-386-0"></span>**9.77.1 Detailed Description**

<span id="page-386-1"></span>**9.77.2 Member Typedef Documentation**

<span id="page-386-3"></span>**9.77.3 Member Function Documentation**

true if the signature is correct.

request (if it was included to the request).

out *password* Optional pointer to an output string.

• virtual bool [verify](#page-386-7) () const noexcept(true)=0

• virtual std::size\_t [challengePassword](#page-386-8) (std::string ∗password=nullptr) const noex-

<span id="page-386-6"></span>**[SWS\_CRYPTO\_40300] Interface definition:** d [Certificate](#page-379-5) Request object interface

<span id="page-386-2"></span>**9.77.2.1 typedef std::unique\_ptr**<**const CertificateRequest, CustomDeleter**>

<span id="page-386-9"></span>**[SWS\_CRYPTO\_40301] Interface definition:** d Unique smart pointer of the interface.

<span id="page-386-7"></span>**[SWS\_CRYPTO\_40311] Interface definition:** d Verifies self-signed signature of the

<span id="page-386-5"></span>**9.77.3.2 virtual std::size\_t challengePassword ( std::string** ∗ *password =*

<span id="page-386-8"></span>**[SWS\_CRYPTO\_40312] Interface definition:** d Get the challenge password for this

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**nullptr ) const [pure virtual], [noexcept]**

<span id="page-386-4"></span>**9.77.3.1 virtual bool verify ( ) const [pure virtual], [noexcept]**

AUTOSAR AP Release 18-03

capacity is less then required for storing

*[X509InvalidArgument](#page-394-9)* if (password != nullptr), but its

X509BadAlloc

X509BadAlloc

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

bad\_alloc SecErrorInfo

bad\_alloc SecErrorInfo

the password value.

Returns

**Exceptions**

388 of 412

<span id="page-387-1"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

Length of the password if it was provided or 0 otherwise.

<span id="page-387-0"></span>**9.78 X509BadAlloc Interface Reference**

Inheritance diagram for X509BadAlloc:

Collaboration diagram for X509BadAlloc:

AUTOSAR AP Release 18-03

<span id="page-388-4"></span>**[SWS\_CRYPTO\_49500] Interface definition:** d An interface for the X.509 Bad Allo-

• typedef std::unique\_ptr< const [X509DN,](#page-388-5) [CustomDeleter](#page-105-6) > [uptrc\\_t](#page-389-5)

• virtual std::size\_t [getDN](#page-390-6) (std::string ∗dn=nullptr) const noexcept(false)=0

• virtual std::size\_t [getAttribute](#page-391-2) [\(AttributeId](#page-389-4) id, std::string ∗attribute=nullptr) const

• virtual void [setAttribute](#page-391-3) [\(AttributeId](#page-389-4) id, const std::string &attribute) const noex-

• virtual std::size\_t [getAttribute](#page-392-1) [\(AttributeId](#page-389-4) id, unsigned index, std::string

• virtual void [setAttribute](#page-393-4) [\(AttributeId](#page-389-4) id, unsigned index, const std::string &attribute)

<span id="page-388-3"></span>**[SWS\_CRYPTO\_40400] Interface definition:** d Interface of X.509 Distinguished

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

• virtual void [setDN](#page-390-7) (const std::string &dn) noexcept(false)=0

∗attribute=nullptr) const noexcept(false)=0

**Additional Inherited Members**

<span id="page-388-0"></span>**9.78.1 Detailed Description**

<span id="page-388-1"></span>**9.79 X509DN Interface Reference**

cation exception

**Public Types**

<span id="page-388-5"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

**Public Member Functions**

noexcept(false)=0

const noexcept(false)=0

<span id="page-388-2"></span>**9.79.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

Name (DN).

389 of 412

cept(false)=0

• virtual ∼[X509DN](#page-390-5) ()=default

AUTOSAR AP Release 18-03

<span id="page-389-0"></span>**9.79.2 Member Typedef Documentation**

<span id="page-389-2"></span>**9.79.3 Member Enumeration Documentation**

*COMMON\_NAME* Common Name.

*ORGANIZATION* Organization. *ORG\_UNIT* Organization Unit.

*POSTAL\_CODE* Postal Code.

*GIVEN\_NAME* Given Name.

*PSEUDONYM* Pseudonym.

*SERIAL\_NUMBER* Serial Numbers.

*GENERATION\_QUALIFIER* Generation Qualifier. *DOMAIN\_COMPONENT* Domain Component. *DN\_QUALIFIER* Distinguished Name Qualifier.

*HOST\_NAME* Host Name (UNSTRUCTUREDNAME) *IP\_ADDRESS* IP Address (UNSTRUCTUREDADDRESS)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

<span id="page-389-3"></span>**9.79.3.1 enum AttributeId : std::uint8\_t [strong]**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

*STATE* State.

*COUNTRY* Country.

*LOCALITY* Locality.

*SURNAME* Surname.

*STREET* Street.

*INITIALS* Initials.

*EMAIL* E-mail.

*USER\_ID* User ID.

*URI* URI. *DNS* DNS.

390 of 412

*TITLE* Title.

fiers.

Enumerator

<span id="page-389-1"></span>**9.79.2.1 typedef std::unique\_ptr**<**const X509DN, CustomDeleter**> **uptrc\_t**

<span id="page-389-5"></span>**[SWS\_CRYPTO\_40401] Interface definition:** d Unique smart pointer of the interface.

<span id="page-389-4"></span>**[SWS\_CRYPTO\_40402] Interface definition:** d Enumeration of DN attributes' identi-

AUTOSAR AP Release 18-03

<span id="page-390-0"></span>**9.79.4 Constructor & Destructor Documentation**

<span id="page-390-2"></span>**9.79.5 Member Function Documentation**

**virtual], [noexcept]**

Length of the whole DN string.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

(DN) as a single string.

**Parameters**

Returns

**Exceptions**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

from a single string.

**Parameters**

391 of 412

**[noexcept]**

Note

<span id="page-390-1"></span>**9.79.4.1 virtual** ∼**X509DN ( ) [virtual], [default]**

<span id="page-390-5"></span>**[SWS\_CRYPTO\_40410] Interface definition:** d Destructor.

<span id="page-390-3"></span>**9.79.5.1 virtual std::size\_t getDN ( std::string** ∗ *dn =* **nullptr ) const [pure**

<span id="page-390-6"></span>**[SWS\_CRYPTO\_40411] Interface definition:** d Gets the whole Distinguished Name

Capacity of the output string must be enough for storing the output value! If (dn == nullptr) then method only returns required buffer capacity.

*CryptoInvalidArgument* if (dn != nullptr), but dn->capacity() is less

than required for the output storing!

<span id="page-390-4"></span>**9.79.5.2 virtual void setDN ( const std::string &** *dn* **) [pure virtual],**

<span id="page-390-7"></span>**[SWS\_CRYPTO\_40412] Interface definition:** d Sets whole Distinguished Name (DN)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

in *dn* A single string containing the whole DN value in text format.

out *dn* Pointer to a string for storing whole DN value as a single string.

AUTOSAR AP Release 18-03

**Exceptions**

**Parameters**

Returns

ity.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Exceptions**

**Parameters**

392 of 412

Note

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

*CryptoInvalidArgument* if the dn string has incorrect syntax

in *id* The identifier of required attribute.

out *attribute* Pointer to a string for storing attribute value.

Length of the attribute value (0 for empty attributes).

*CryptoInvalidArgument* if (attribute != nullptr), but

**const [pure virtual], [noexcept]**

in *id* The identifier of required attribute.

output storing!

<span id="page-391-0"></span>**9.79.5.3 virtual std::size\_t getAttribute ( AttributeId** *id,* **std::string** ∗ *attribute =*

<span id="page-391-2"></span>**[SWS\_CRYPTO\_40413] Interface definition:** d Gets DN attribute by its ID (this method is applicale to all attributes except ORG\_UNIT and DOMAIN\_COMPONENT).

Capacity of the output string must be enough for storing the output value!

<span id="page-391-1"></span>**9.79.5.4 virtual void setAttribute ( AttributeId** *id,* **const std::string &** *attribute* **)**

<span id="page-391-3"></span>**[SWS\_CRYPTO\_40414] Interface definition:** d Sets DN attribute by its ID (this method is applicale to all attributes except ORG\_UNIT and DOMAIN\_COMPONENT).

— AUTOSAR CONFIDENTIAL —

If (attribute == nullptr) then method only returns required buffer capac-

attribute->capacity() is less than required for the

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**nullptr ) const [pure virtual], [noexcept]**

AUTOSAR AP Release 18-03

in *attribute* A string containing the attribute value.

in *id* The identifier of required attribute.

out *attribute* Pointer to a string for storing attribute value.

Length of the attribute value (0 for empty attributes).

*CryptoInvalidArgument* if (attribute != nullptr), but

output storing! *CryptoInvalidArgument* if (id != ORG\_UNIT) && (id !=

*CryptoInvalidArgument* if the attribute string contains incorrect characters or has

<span id="page-392-0"></span>**9.79.5.5 virtual std::size\_t getAttribute ( AttributeId** *id,* **unsigned** *index,*

<span id="page-392-1"></span>**[SWS\_CRYPTO\_40415] Interface definition:** d Returns DN attribute by its ID and sequential index (this method is applicale to attributes ORG\_UNIT and DO-

in *index* The zero-based index of required component of the attribute.

Capacity of the output string must be enough for storing the output value!

If (attribute == nullptr) then method only returns required buffer capac-

DOMAIN\_COMPONENT) && (index > 0)!

— AUTOSAR CONFIDENTIAL —

attribute->capacity() is less than required for the

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**std::string** ∗ *attribute =* **nullptr ) const [pure virtual], [noex-**

unsupported length.

**Exceptions**

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**cept]**

MAIN\_COMPONENT).

**Parameters**

Returns

ity.

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Exceptions**

393 of 412

Note

AUTOSAR AP Release 18-03

<span id="page-393-0"></span>**9.79.5.6 virtual void setAttribute ( AttributeId** *id,* **unsigned** *index,* **const std::string &** *attribute* **) const [pure virtual], [noexcept]**

<span id="page-393-4"></span>**[SWS\_CRYPTO\_40416] Interface definition:** d Sets DN attribute by its ID and sequential index (this method is applicale to attributes ORG\_UNIT and DO-

in *index* The zero-based index of required component of the attribute.

*CryptoInvalidArgument* if the attribute string contains incorrect characters or has

DOMAIN\_COMPONENT) && (index > 0)!

unsupported length.

• typedef std::unique\_ptr< [X509Extensions,](#page-393-5) [CustomDeleter](#page-105-6) > [sptr\\_t](#page-394-8)

<span id="page-393-3"></span>**[SWS\_CRYPTO\_40500] Interface definition:** d Interface of X.509 Extensions.

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

*CryptoInvalidArgument* if (id != ORG\_UNIT) && (id !=

MAIN\_COMPONENT).

<span id="page-393-5"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

**Public Member Functions**

<span id="page-393-2"></span>**9.80.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

394 of 412

• virtual ∼[X509Extensions](#page-394-6) ()=default

**Public Types**

in *id* The identifier of required attribute.

in *attribute* A string containing the attribute value.

<span id="page-393-1"></span>**9.80 X509Extensions Interface Reference**

• virtual std::size\_t [count](#page-394-7) () const noexcept(true)=0

**Parameters**

**Exceptions**

AUTOSAR AP Release 18-03

<span id="page-394-0"></span>**9.80.2 Member Typedef Documentation**

<span id="page-394-2"></span>**9.80.3 Constructor & Destructor Documentation**

<span id="page-394-4"></span>**9.80.4 Member Function Documentation**

Number of elements in the sequence.

<span id="page-394-6"></span>**[SWS\_CRYPTO\_40510] Interface definition:** d Destructor.

<span id="page-394-3"></span>**9.80.3.1 virtual** ∼**X509Extensions ( ) [virtual], [default]**

c*[\(RS\\_CRYPTO\\_02404\)](#page-45-1)*

c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

<span id="page-394-9"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

quence.

Returns

395 of 412

<span id="page-394-1"></span>**9.80.2.1 typedef std::unique\_ptr**<**X509Extensions, CustomDeleter**> **sptr\_t**

<span id="page-394-8"></span>**[SWS\_CRYPTO\_40501] Interface definition:** d Shared smart pointer of the interface.

<span id="page-394-5"></span>**9.80.4.1 virtual std::size\_t count ( ) const [pure virtual], [noexcept]**

<span id="page-394-7"></span>**[SWS\_CRYPTO\_40511] Interface definition:** d Gets number of elements in the se-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

AUTOSAR AP Release 18-03

<span id="page-395-0"></span>**9.81 X509InvalidArgument Interface Reference**

X509InvalidArgument

X509InvalidArgument

<span id="page-395-2"></span>**[SWS\_CRYPTO\_49600] Interface definition:** d An interface of the X.509 Invalid Ar-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecInvalidArgument

invalid\_argument SecErrorInfo

SecInvalidArgument

invalid\_argument SecErrorInfo

Inheritance diagram for X509InvalidArgument:

Collaboration diagram for X509InvalidArgument:

**Additional Inherited Members**

<span id="page-395-1"></span>**9.81.1 Detailed Description**

gument exception

396 of 412

<span id="page-395-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

AUTOSAR AP Release 18-03

<span id="page-396-0"></span>**9.82 X509LogicError Interface Reference**

X509LogicError

X509LogicError

<span id="page-396-2"></span>**[SWS\_CRYPTO\_49700] Interface definition:** d A common interface for all X.509

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecLogicError

logic\_error SecErrorInfo

SecLogicError

logic\_error SecErrorInfo

Inheritance diagram for X509LogicError:

Collaboration diagram for X509LogicError:

**Additional Inherited Members**

<span id="page-396-1"></span>**9.82.1 Detailed Description**

Logic Error exceptions

<span id="page-396-3"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

397 of 412

AUTOSAR AP Release 18-03

<span id="page-397-0"></span>**9.83 X509Provider Interface Reference**

enable\_shared\_from

enable\_shared\_from

• typedef std::shared\_ptr< [X509Provider](#page-396-3) > [sptr\\_t](#page-398-3)

<span id="page-397-2"></span>**[SWS\_CRYPTO\_40600] Interface definition:** d X.509 Provider interface

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

X509Provider

X509Provider

\_this< X509Provider > ProviderInfo

\_this< X509Provider > ProviderInfo

Inheritance diagram for X509Provider:

Collaboration diagram for X509Provider:

**Public Types**

398 of 412

**Additional Inherited Members**

<span id="page-397-1"></span>**9.83.1 Detailed Description**

AUTOSAR AP Release 18-03

All X.509 objects created by the provider should have an actual reference to their

A X.509 Provider can be destroyed only after destroying of all its daughterly ob-

Each method of this interface that creates a X.509 object is non-constant, because any such creation increases a references counter of the X.509 Provider. Any user of this interface should create shared pointers to it only by calls of the

<span id="page-398-3"></span>**[SWS\_CRYPTO\_40601] Interface definition:** d Shared smart pointer of the interface.

X509RuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

X509Unsupported

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

Note

jects.

c*[\(RS\\_CRYPTO\\_02306\)](#page-40-0)*

<span id="page-398-4"></span>c*[\(RS\\_CRYPTO\\_02311\)](#page-42-1)*

399 of 412

parent X.509 Provider.

method shared\_from\_this()!

<span id="page-398-0"></span>**9.83.2 Member Typedef Documentation**

Inheritance diagram for X509RuntimeError:

<span id="page-398-1"></span>**9.83.2.1 typedef std::shared\_ptr**<**X509Provider**> **sptr\_t**

<span id="page-398-2"></span>**9.84 X509RuntimeError Interface Reference**

AUTOSAR AP Release 18-03

Collaboration diagram for X509RuntimeError:

**Additional Inherited Members**

<span id="page-399-0"></span>**9.84.1 Detailed Description**

time Error exceptions

400 of 412

<span id="page-399-2"></span>c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

X509RuntimeError

<span id="page-399-1"></span>**[SWS\_CRYPTO\_49800] Interface definition:** d A common interface for all X.509 Run-

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

SecRuntimeError

runtime\_error SecErrorInfo

AUTOSAR AP Release 18-03

<span id="page-400-0"></span>**9.85 X509Unsupported Interface Reference**

X509Unsupported

X509Unsupported

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

X509RuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

X509RuntimeError

SecRuntimeError

runtime\_error SecErrorInfo

Inheritance diagram for X509Unsupported:

Collaboration diagram for X509Unsupported:

401 of 412

AUTOSAR AP Release 18-03

<span id="page-401-2"></span>**[SWS\_CRYPTO\_49900] Interface definition:** d An interface of the X.509 Unsup-

CryptoBadAlloc . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [144](#page-143-0) X509BadAlloc . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [388](#page-387-0) BlockCryptor . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [130](#page-129-0) DecryptPrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [209](#page-208-1) EncryptPublicCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [218](#page-217-0) MsgRecoveryPublicCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [271](#page-270-2) SigEncodePrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [302](#page-301-1) SymmetricBlockCipherCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . [325](#page-324-0) BufferedDigest . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [136](#page-135-0) AuthStreamCipherCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [127](#page-126-1) HashFunctionCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [220](#page-219-2) MessageAuthCodeCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [269](#page-268-0) COUID . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [103](#page-102-2) CustomDeleter . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [106](#page-105-3) CustomDisposable . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [108](#page-107-0) CryptoPrimitiveId . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [155](#page-154-0) CryptoContext . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [145](#page-144-1) HashFunctionCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [220](#page-219-2) KeyDeriveFuncCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [237](#page-236-0) KeyedContext . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [254](#page-253-0) PrivateKeyContext . . . . . . . . . . . . . . . . . . . . . . . . . . . . [284](#page-283-0) DecryptPrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . . [209](#page-208-1) KeyAgreePrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . [227](#page-226-0) KeyDecapsulatePrivateCtx . . . . . . . . . . . . . . . . . . . . . [232](#page-231-0) SigEncodePrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . [302](#page-301-1) SignPrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . [309](#page-308-0) X509RequestSignerCtx . . . . . . . . . . . . . . . . . . . . . . . [353](#page-352-0) PublicKeyContext . . . . . . . . . . . . . . . . . . . . . . . . . . . . [294](#page-293-0) EncryptPublicCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . [218](#page-217-0) KeyEncapsulatePublicCtx . . . . . . . . . . . . . . . . . . . . . . [257](#page-256-0) MsgRecoveryPublicCtx . . . . . . . . . . . . . . . . . . . . . . . [271](#page-270-2) VerifyPublicCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . [339](#page-338-0)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

This inheritance list is sorted roughly, but not completely, alphabetically:

**Additional Inherited Members**

<span id="page-401-0"></span>**9.85.1 Detailed Description**

c*[\(RS\\_CRYPTO\\_02310\)](#page-42-0)*

bad\_alloc

402 of 412

<span id="page-401-1"></span>**9.86 Class Hierarchy**

ported method/argument exceptions

AUTOSAR AP Release 18-03

SymmetricKeyContext . . . . . . . . . . . . . . . . . . . . . . . . . . [330](#page-329-0) KeyDiversifierCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . [246](#page-245-0) MessageAuthCodeCtx . . . . . . . . . . . . . . . . . . . . . . . . [269](#page-268-0) RandomGeneratorCtx . . . . . . . . . . . . . . . . . . . . . . . . [286](#page-285-0) StreamCipherCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . [314](#page-313-0) AuthStreamCipherCtx . . . . . . . . . . . . . . . . . . . . . . . . [127](#page-126-1) SymmetricBlockCipherCtx . . . . . . . . . . . . . . . . . . . . . . [325](#page-324-0) SymmetricKeyWrapCtx . . . . . . . . . . . . . . . . . . . . . . . [332](#page-331-0)

CryptoObject . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [150](#page-149-0) DomainParameters . . . . . . . . . . . . . . . . . . . . . . . . . . . . [211](#page-210-2) Key . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [222](#page-221-0) PrivateKey . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [281](#page-280-1) PublicKey . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [290](#page-289-0) SymmetricKey . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [328](#page-327-0) PasswordHash . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [279](#page-278-0) SecretSeed . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [297](#page-296-0) Signature . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [304](#page-303-2) X509CertRequest . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [346](#page-345-0) X509AlgorithmId . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [343](#page-342-0) X509PublicKeyInfo . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [350](#page-349-0) X509Signature . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [356](#page-355-0)

TrustedContainer . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [112](#page-111-1)

CryptoProvider . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [159](#page-158-0) DomainParameters . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [211](#page-210-2) RandomGeneratorCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [286](#page-285-0) KeyStorageProvider . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [364](#page-363-0) X509Provider . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [398](#page-397-0)

SecInvalidArgument . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [124](#page-123-2) CryptoInvalidArgument . . . . . . . . . . . . . . . . . . . . . . . . . . . . [148](#page-147-0) X509InvalidArgument . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [396](#page-395-0)

KeyEncapsulator . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [266](#page-265-0) KeyDecapsulatePrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . [232](#page-231-0) KeyEncapsulatePublicCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . [257](#page-256-0) KeyMaterial . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [268](#page-267-0) Key . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [222](#page-221-0) PasswordCacheCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [273](#page-272-2) SecretSeed . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [297](#page-296-0) KeySlotContentProps . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [360](#page-359-1) KeySlotPrototypeProps . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [362](#page-361-0)

SecLogicError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [125](#page-124-1) CryptoLogicError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [149](#page-148-0) X509LogicError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [397](#page-396-0)

ProviderInfo . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [110](#page-109-1)

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

— AUTOSAR CONFIDENTIAL —

enable\_shared\_from\_this

invalid\_argument

logic\_error

403 of 412

AUTOSAR AP Release 18-03

CryptoProvider . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [159](#page-158-0) KeyStorageProvider . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [364](#page-363-0) X509Provider . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [398](#page-397-0)

SecRuntimeError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [126](#page-125-1) CryptoRuntimeError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [205](#page-204-0) CryptoUnsupported . . . . . . . . . . . . . . . . . . . . . . . . . . . . [206](#page-205-1) CryptoUsageViolation . . . . . . . . . . . . . . . . . . . . . . . . . . . [208](#page-207-0) SecAccessViolation . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [120](#page-119-3) KeysAccessViolation . . . . . . . . . . . . . . . . . . . . . . . . . . . . [359](#page-358-0) X509RuntimeError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [399](#page-398-2) X509Unsupported . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [401](#page-400-0)

SecErrorInfo . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [121](#page-120-1) CryptoBadAlloc . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [144](#page-143-0) SecInvalidArgument . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [124](#page-123-2) SecLogicError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [125](#page-124-1) SecRuntimeError . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [126](#page-125-1) X509BadAlloc . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [388](#page-387-0) Serializable . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [299](#page-298-0) DomainParameters . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [211](#page-210-2) PublicKey . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [290](#page-289-0) Signature . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [304](#page-303-2) X509AlgorithmId . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [343](#page-342-0) X509CertRequest . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [346](#page-345-0)

BasicCertInfo . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [376](#page-375-1) Certificate . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [380](#page-379-4) CertificateRequest . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [386](#page-385-0)

SignatureHandler . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [307](#page-306-0) SignPrivateCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [309](#page-308-0) VerifyPublicCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [339](#page-338-0) X509AlgorithmId . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [343](#page-342-0) X509RequestSignerCtx . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [353](#page-352-0) UserPermissions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [375](#page-374-2) UUID . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [118](#page-117-1) X509DN . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [389](#page-388-1) X509Extensions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [394](#page-393-1)

Here are the classes, structs, unions and interfaces with brief descriptions:

[AuthStreamCipherCtx](#page-126-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [127](#page-126-1) [BasicCertInfo](#page-375-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [376](#page-375-1) [BlockCryptor](#page-128-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [130](#page-129-0)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

runtime\_error

Serializable

<span id="page-403-0"></span>**9.87 Class List**

404 of 412

AUTOSAR AP Release 18-03

[BufferedDigest](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [136](#page-135-0) [Certificate](#page-379-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [380](#page-379-4) [CertificateRequest](#page-384-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [386](#page-385-0) [COUID](#page-102-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [103](#page-102-2) [CryptoBadAlloc](#page-143-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [144](#page-143-0) [CryptoContext](#page-144-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [145](#page-144-1) [CryptoInvalidArgument](#page-146-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [148](#page-147-0) [CryptoLogicError](#page-147-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [149](#page-148-0) [CryptoObject](#page-148-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [150](#page-149-0) [CryptoPrimitiveId](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [155](#page-154-0) [CryptoProvider](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [159](#page-158-0) [CryptoRuntimeError](#page-203-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [205](#page-204-0) [CryptoUnsupported](#page-205-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [206](#page-205-1) [CryptoUsageViolation](#page-206-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [208](#page-207-0) [CustomDeleter](#page-105-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [106](#page-105-3) [CustomDisposable](#page-106-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [108](#page-107-0) [DecryptPrivateCtx](#page-208-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [209](#page-208-1) [DomainParameters](#page-210-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [211](#page-210-2) [EncryptPublicCtx](#page-216-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [218](#page-217-0) [HashFunctionCtx](#page-219-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [220](#page-219-2) [Key](#page-220-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [222](#page-221-0) [KeyAgreePrivateCtx](#page-225-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [227](#page-226-0) [KeyDecapsulatePrivateCtx](#page-230-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [232](#page-231-0) [KeyDeriveFuncCtx](#page-235-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [237](#page-236-0) [KeyDiversifierCtx](#page-244-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [246](#page-245-0) [KeyedContext](#page-253-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [254](#page-253-0) [KeyEncapsulatePublicCtx](#page-256-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [257](#page-256-0) [KeyEncapsulator](#page-264-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [266](#page-265-0) [KeyMaterial](#page-266-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [268](#page-267-0) [KeysAccessViolation](#page-357-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [359](#page-358-0) [KeySlotContentProps](#page-359-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [360](#page-359-1) [KeySlotPrototypeProps](#page-360-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [362](#page-361-0) [KeyStorageProvider](#page-362-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [364](#page-363-0) [MessageAuthCodeCtx](#page-268-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [269](#page-268-0) [MsgRecoveryPublicCtx](#page-270-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [271](#page-270-2) [PasswordCacheCtx](#page-272-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [273](#page-272-2) [PasswordHash](#page-277-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [279](#page-278-0) [PrivateKey](#page-280-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [281](#page-280-1) [PrivateKeyContext](#page-283-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [284](#page-283-0) [ProviderInfo](#page-109-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [110](#page-109-1) [PublicKey](#page-288-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [290](#page-289-0) [PublicKeyContext](#page-293-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [294](#page-293-0) [RandomGeneratorCtx](#page-285-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [286](#page-285-0) [SecAccessViolation](#page-119-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [120](#page-119-3) [SecErrorInfo](#page-120-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [121](#page-120-1) [SecInvalidArgument](#page-123-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [124](#page-123-2)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

405 of 412

AUTOSAR AP Release 18-03

[SecLogicError](#page-124-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [125](#page-124-1) [SecretSeed](#page-295-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [297](#page-296-0) [SecRuntimeError](#page-125-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [126](#page-125-1) [Serializable](#page-297-7) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [299](#page-298-0) [SigEncodePrivateCtx](#page-301-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [302](#page-301-1) [Signature](#page-303-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [304](#page-303-2) [SignatureHandler](#page-306-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [307](#page-306-0) [SignPrivateCtx](#page-308-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [309](#page-308-0) [StreamCipherCtx](#page-312-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [314](#page-313-0) [SymmetricBlockCipherCtx](#page-323-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [325](#page-324-0) [SymmetricKey](#page-327-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [328](#page-327-0) [SymmetricKeyContext](#page-329-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [330](#page-329-0) [SymmetricKeyWrapCtx](#page-331-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [332](#page-331-0) [TrustedContainer](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [112](#page-111-1) [UserPermissions](#page-374-8) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [375](#page-374-2) [UUID](#page-117-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [118](#page-117-1) [VerifyPublicCtx](#page-338-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [339](#page-338-0) [X509AlgorithmId](#page-341-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [343](#page-342-0) [X509BadAlloc](#page-387-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [388](#page-387-0) [X509CertRequest](#page-345-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [346](#page-345-0) [X509DN](#page-388-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [389](#page-388-1) [X509Extensions](#page-393-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [394](#page-393-1) [X509InvalidArgument](#page-394-9) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [396](#page-395-0) [X509LogicError](#page-395-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [397](#page-396-0) [X509Provider](#page-396-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [398](#page-397-0) [X509PublicKeyInfo](#page-348-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [350](#page-349-0) [X509RequestSignerCtx](#page-352-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [353](#page-352-0) [X509RuntimeError](#page-398-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [399](#page-398-2) [X509Signature](#page-355-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [356](#page-355-0) [X509Unsupported](#page-399-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . [401](#page-400-0)

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

406 of 412

AUTOSAR AP Release 18-03

<span id="page-406-0"></span>**A Mentioned Class Tables**

<span id="page-406-1"></span>server by a client.

*PortInterface*, *[Referrable](#page-408-4) Attribute Type Mul. Kind Note*

*Class* **ClientServerInterface**

operation ClientServerO

r

*Class* **CryptoJob**

possibleErr

407 of 412

or

peration

ApplicationErro

crypto algorithm.

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* A client/server interface declares a number of operations that can be invoked on a

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

*CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

Time

<span id="page-406-2"></span>**Table A.1: ClientServerInterface**

interface.

represents a call to a specific routine that implements a crypto function and that uses a specific key and refers to a specific primitive as a formal representation of the

referencing crypto job applies.

applicable for the enclosing crypto job.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

1..\* aggr ClientServerOperation(s) of this ClientServerInterface.

**Stereotypes:** atpVariation

\* aggr Application errors that are defined as part of this

**Tags:** vh.latestBindingTime=blueprintDerivation

directly in the scope of describing specific meta model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

**Tags:** atp.recommendedPackage=PortInterfaces

*Package* M2::AUTOSARTemplates::AdaptivePlatform::Deployment::Crypto

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-408-4)*

*Note* This meta-class represents the ability to model a crypto job. The latter in turn

**Tags:** atp.ManifestKind=MachineManifest; atp.Status=draft

cryptoKey CryptoKeySlot 0..1 ref This represents the key slots to which the

primitive CryptoPrimitive 1 aggr This aggregation defines the crypto primitive

**Table A.2: CryptoJob**

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP Release 18-03

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This meta-class represents a statement regarding the applicable crypto use case.

**Tags:** atp.Status=draft; atp.recommendedPackage=CryptoNeeds *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*,

<span id="page-407-0"></span>*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-408-4)*

<span id="page-407-1"></span>**Table A.3: CryptoNeed**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

the conditional existence of ports.

*Referrable*, *[Referrable](#page-408-4)*

*Attribute Type Mul. Kind Note*

ClientServerAn notation

DelegatedPort Annotation

IoHwAbstractio nServerAnnota

ModePortAnno

NvDataPortAn notation

ParameterPort Annotation

PortPrototypeP

SenderReceiv erAnnotation

TriggerPortAnn

otation

tion

tation

rops

String 1 attr This attribute represents the ability to specify the

**Tags:** atp.Status=draft

The aggregation of PortPrototypes is subject to variability with the purpose to support

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this mode port.

\* aggr Annotations on this non voilatile data port.

0..1 aggr This attribute allows for the definition of further

sender/receiver communication.

qualification of the semantics of a PortPrototype.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

\* aggr Collection of annotations of this ports

\* aggr Annotations on this trigger port.

**Table A.4: PortPrototype**

— AUTOSAR CONFIDENTIAL —

algorithm family of the crypto need.

\* aggr Annotation of this PortPrototype with respect to client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

*Class* **CryptoNeed**

<span id="page-407-2"></span>primitiveFa mily

clientServer Annotation

delegatedP ortAnnotatio

ioHwAbstra ctionServer Annotation

modePortA nnotation

nvDataPort Annotation

parameterP ortAnnotatio

portPrototyp eProps

senderRece iverAnnotati

triggerPortA nnotation

408 of 412

n

n

on

*Attribute Type Mul. Kind Note*

*Class PortPrototype* **(abstract)**

AUTOSAR AP Release 18-03

depends on another port providing the specified

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

*Class* **RPortPrototype**

*Class Referrable* **(abstract)**

*Base ARObject*

shortName Fragment

<span id="page-408-0"></span>**B Span**

4

409 of 412

<sup>1</sup> class span { <sup>2</sup> public:

<sup>3</sup> ~span() = **default**;

<span id="page-408-2"></span>requiredInte rface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *Atp*

<span id="page-408-3"></span>*Prototype*, *Identifiable*, *MultilanguageReferrable*, *[PortPrototype](#page-407-1)*, *[Referrable](#page-408-4)*

PortInterface 1 tref The interface that this port requires, i.e. the port

ServerEntry, BswVariableAccess, CouplingPortTrafficClassAssignment, Diagnostic

*Referrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

reference.

**Stereotypes:** isOfType

interface.

<span id="page-408-4"></span>**Table A.5: RPortPrototype**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClient

<span id="page-408-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

**Table A.6: Referrable**

This section shall elaborate the concept of the span introduced in

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_CRYPTO\\_01102\]](#page-55-6). The listing below illustrates the interface of the span.

DebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, EventHandler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *Multilanguage*

*Note* Instances of this class can be referred to by their identifier (while adhering to

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

namespace borders).

*Attribute Type Mul. Kind Note*

ShortNameFra

gment

AUTOSAR AP Release 18-03

// internal types (further types omitted for easy readability)

 \* \param[in] count The number of elements to have in the subspan. \* \return A subspan of \p count elements from the beginning.

constexpr span<element\_type, dynamic\_extent> first(index\_type count)

\* \param[in] count The number of elements to have in the subspan.

constexpr span<element\_type, dynamic\_extent> last(index\_type count)

\* Retrieves the first \p count elements from the span.

\* Retrieves the last \p count elements from the span.

\* \return A subspan of \p count elements from the end.

containing \p count elemnents.

\* Return the number of elements in the span

\* Return the number of elements in the span

\* Return the number of bytes in the span.

constexpr index\_type length\_bytes() **const**;

\* Return the number of bytes in the span.

\* \return The number of elements.

\* \return The number of elements.

constexpr index\_type size() **const**;

\* \return The number of bytes.

constexpr index\_type length() **const**;

returned subspan.

\* Retrieves a view on the span beginning from \p offset and

\* \param[in] offset The index of the first element to be in the

 constexpr span<element\_type, dynamic\_extent> subspan(index\_type offset, index\_type count = dynamic\_extent) **const**;

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

 \* \param[in] count The number of elements to have in the subspan. \* \return A subspan of \p count elements from the element at \p

 using pointer = element\_type\*; using reference = element\_type&;

// range access

**const**;

**const**;

offset.

// size information

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

410 of 412

AUTOSAR AP Release 18-03

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

411 of 412

// data access

// iterators

\* \return The number of bytes.

constexpr bool empty() **const**;

\* Access the element at \p idx.

\* Access the element at \p idx.

constexpr pointer data() **const**;

iterator begin() **const**;

iterator end() **const**;

span.

in the span.

element in the span.

// element access

constexpr index\_type size\_bytes() **const**;

\* Query if there are elements in the span.

constexpr reference at(index\_type idx) **const**;

\* Access the data of the span directly.

\* \return False if there are elements in the span, true otherwise.

 \* \param[in] idx The index where the element is located. \* \return A reference to the element located an \p idx.

 \* \param[in] idx The index where the element is located. \* \return A reference to the element located an \p idx.

constexpr reference operator[](index\_type idx) **const**;

\* \return A pointer to the data managed by the span.

\* Obtain an iterator pointing to the first element in the span.

\* \return An iterator pointing to the first element in the span.

\* \return An iterator pointing to the position after the last

\* Obtain a constant iterator pointing to the first element in the

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

\* Obtain an iterator pointing to the position after the last element

AUTOSAR AP Release 18-03

\* \return A constant iterator pointing to the first element in the

\* Obtain a constant iterator pointing to the position after the last

\* \return A constant iterator pointing to the position after the

\* Obtain a reverse iterator pointing to the first element in the

\* Obtain a reverse iterator pointing to the position after the last

\* Obtain a constant reverse iterator pointing to the first element

 \* Obtain a constant reverse iterator pointing to the position after the last element in the reversed span (i.e. before the fist

— AUTOSAR CONFIDENTIAL —

Document ID 883: AUTOSAR\_SWS\_AdaptiveCryptoInterface

reversed span (i.e. the last element in the non-reversed span).

element in the reversed span (i.e. before the fist element in

in the reversed span (i.e. the last element in the non-reversed

span.

const\_iterator cbegin() **const**;

const\_iterator cend() **const**;

\* \return A reverse iterator.

\* \return A reverse iterator.

reverse\_iterator rend() **const**;

span).

reverse\_iterator rbegin() **const**;

the non-reversed span).

\* \return A constant reverse iterator.

const\_reverse\_iterator crbegin() **const**;

\* \return A constant reverse iterator.

const\_reverse\_iterator crend() **const**;

element in the non-reversed span).

element in the span.

last element in the span.

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

/\*\*

\*

\*/

}

412 of 412

AUTOSAR AP Release 18-03