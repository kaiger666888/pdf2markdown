• Introduction of ara::core types and switch to exceptionless API • Rework of redundancy approach • Support for resource limitation

• Improvements and harmonization of KeyValueStorage and FileProxy API

• Installation/update of persistent data

• Introduction of AUTOSAR model

• Rework of FileProxy/Stream API

Document ID 858: AUTOSAR\_SWS\_Persistency

• Data types supported by KeyValueStorage API

• Security added • Redundancy added

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title** Specification of Persistency

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

**Document Status** Final

**Part of Standard Release** 18-10

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 77

writing from the publisher.

**Table of Contents**

3 of 77

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-5-1) 6

[3 Related documentation](#page-5-2) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other modules](#page-6-3) 7

[6 Requirements Tracing](#page-6-4) 7

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.1 Key-Value Storage](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.1.1 CreateKeyValueStorage](#page-27-2) . . . . . . . . . . . . . . . . . . . . . 28 [8.1.2 RecoverKeyValueStorage](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.1.3 ResetKeyValueStorage](#page-28-1) . . . . . . . . . . . . . . . . . . . . . 29 [8.1.4 KeyValueStorage class](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.1.4.1 KeyValueStorage::KeyValueStorage](#page-29-1) . . . . . . . . . 30 [8.1.4.2 KeyValueStorage::operator=](#page-30-0) . . . . . . . . . . . . . . 31 [8.1.4.3 KeyValueStorage::~KeyValueStorage](#page-31-0) . . . . . . . . . 32 [8.1.4.4 KeyValueStorage::GetAllKeys](#page-31-1) . . . . . . . . . . . . . 32 [8.1.4.5 KeyValueStorage::HasKey](#page-32-0) . . . . . . . . . . . . . . . 33 [8.1.4.6 KeyValueStorage::GetValue](#page-32-1) . . . . . . . . . . . . . . 33 [8.1.4.7 KeyValueStorage::SetValue](#page-33-0) . . . . . . . . . . . . . . 34 [8.1.4.8 KeyValueStorage::RemoveKey](#page-34-0) . . . . . . . . . . . . 35 [8.1.4.9 KeyValueStorage::RemoveAllKeys](#page-34-1) . . . . . . . . . . 35 [8.1.4.10 KeyValueStorage::SyncToStorage](#page-35-0) . . . . . . . . . . 36

[7.1 Architecture](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Security concepts](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Redundancy concepts](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Persistent data in Update and Configuration Management](#page-20-0) . . . . . . . 21 [7.4.1 Installation of Key-Value-Databases](#page-21-0) . . . . . . . . . . . . . . 22 [7.4.2 Installation of File-Proxies](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.4.3 Update of Key-Value-Databases](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.4.4 Update of File-Proxies](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.5 Uninstallation of Key-Value-Databases](#page-25-0) . . . . . . . . . . . . 26 [7.4.6 Uninstallation of File-Proxies](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [7.5 Supported data types in KeyValueStorage](#page-25-2) . . . . . . . . . . . . . . . . 26 [7.6 Resource management concepts](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-5-3) . . . . . . . . . . . . 6

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Constraints on Configuration](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7

[8.2 FileProxy](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.1 CreateFileAccessorFactory](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [8.2.2 RecoverFileProxy](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.2.3 ResetFileProxy](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.2.4 Helper functions for BasicOperations class](#page-37-1) . . . . . . . . . . 38 [8.2.4.1 operator| for BasicOperations::OpenMode](#page-38-0) . . . . . . 39 [8.2.4.2 operator& for BasicOperations::OpenMode](#page-38-1) . . . . . 39 [8.2.5 Helper functions for ReadAccessor class](#page-38-2) . . . . . . . . . . . 39 [8.2.5.1 getline](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.6 Helper functions for WriteAccessor class](#page-39-1) . . . . . . . . . . . 40 [8.2.6.1 endl](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.6.2 flush](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.2.7 FileProxyAccessorFactory class](#page-40-1) . . . . . . . . . . . . . . . . 41 [8.2.7.1 FileProxyAccessorFactory::FileProxyAccessorFactory](#page-40-2) 41 [8.2.7.2 FileProxyAccessorFactory::operator=](#page-41-0) . . . . . . . . . 42 [8.2.7.3 FileProxyAccessorFactory::~FileProxyAccessorFactory](#page-42-0) 43 [8.2.7.4 FileProxyAccessorFactory::GetAllKeys](#page-42-1) . . . . . . . . 43 [8.2.7.5 FileProxyAccessorFactory::DeleteKey](#page-43-0) . . . . . . . . 44 [8.2.7.6 FileProxyAccessorFactory::HasKey](#page-43-1) . . . . . . . . . . 44 [8.2.7.7 FileProxyAccessorFactory::RecoverKey](#page-44-0) . . . . . . . 45 [8.2.7.8 FileProxyAccessorFactory::ResetKey](#page-44-1) . . . . . . . . . 45 [8.2.7.9 FileProxyAccessorFactory::CreateRWAccess](#page-45-0) . . . . 46 [8.2.7.10 FileProxyAccessorFactory::CreateReadAccess](#page-46-0) . . . 47 [8.2.7.11 FileProxyAccessorFactory::CreateWriteAccess](#page-46-1) . . . 47 [8.2.8 Char Traits Wrapper](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.8.1 int\\_type](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.8.2 pos\\_type](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2.8.3 off\\_type](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.9 BasicOperations class](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.9.1 BasicOperations::BasicOperations](#page-48-2) . . . . . . . . . . 49 [8.2.9.2 BasicOperations::operator=](#page-49-0) . . . . . . . . . . . . . . 50 [8.2.9.3 BasicOperations::~BasicOperations](#page-50-0) . . . . . . . . . 51 [8.2.9.4 BasicOperations::SeekDirection](#page-50-1) . . . . . . . . . . . . 51 [8.2.9.5 BasicOperations::OpenMode](#page-51-0) . . . . . . . . . . . . . 52 [8.2.9.6 BasicOperations::tell](#page-51-1) . . . . . . . . . . . . . . . . . . 52 [8.2.9.7 BasicOperations::seek](#page-51-2) . . . . . . . . . . . . . . . . . 52 [8.2.9.8 BasicOperations::good](#page-52-0) . . . . . . . . . . . . . . . . . 53 [8.2.9.9 BasicOperations::eof](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [8.2.9.10 BasicOperations::fail](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [8.2.9.11 BasicOperations::bad](#page-54-0) . . . . . . . . . . . . . . . . . 55 [8.2.9.12 BasicOperations::operator!](#page-54-1) . . . . . . . . . . . . . . 55 [8.2.9.13 BasicOperations::operator bool](#page-55-0) . . . . . . . . . . . . 56 [8.2.9.14 BasicOperations::clear](#page-55-1) . . . . . . . . . . . . . . . . . 56 [8.2.10 ReadAccessor class](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . 57 [8.2.10.1 ReadAccessor::peek](#page-56-1) . . . . . . . . . . . . . . . . . . 57 [8.2.10.2 ReadAccessor::get](#page-56-2) . . . . . . . . . . . . . . . . . . . 57

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.2.10.3 ReadAccessor::read](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [8.2.10.4 ReadAccessor::getline](#page-57-1) . . . . . . . . . . . . . . . . . 58 [8.2.10.5 ReadAccessor::operator»](#page-58-0) . . . . . . . . . . . . . . . 59 [8.2.11 ReadWriteAccessor class](#page-58-1) . . . . . . . . . . . . . . . . . . . . 59 [8.2.11.1 ReadWriteAccessor::fsync](#page-59-0) . . . . . . . . . . . . . . . 60 [8.2.11.2 ReadWriteAccessor::write](#page-59-1) . . . . . . . . . . . . . . . 60 [8.2.11.3 ReadWriteAccessor::flush](#page-60-0) . . . . . . . . . . . . . . . 61 [8.2.11.4 ReadWriteAccessor::operator«](#page-60-1) . . . . . . . . . . . . 61

[8.3 Errors](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.1 PerErrc](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.2 PerErrorDomain](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.2.1 PerErrorDomain::kId](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [8.3.2.2 PerErrorDomain::PerErrorDomain](#page-63-1) . . . . . . . . . . . 64 [8.3.2.3 PerErrorDomain::Name](#page-63-2) . . . . . . . . . . . . . . . . 64 [8.3.2.4 PerErrorDomain::Message](#page-64-0) . . . . . . . . . . . . . . . 65

[A Not applicable requirements](#page-64-1) 65

[B Mentioned Class Tables](#page-65-0) 66

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-5-0"></span>**1 Introduction and functional overview**

<span id="page-5-1"></span>**2 Acronyms and Abbreviations**

included in the [\[1,](#page-5-4) AUTOSAR glossary].

<span id="page-5-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-5-6"></span>[3] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-5-7"></span>[4] General Requirements specific to Adaptive Platform

AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-5-8"></span>[5] Requirements on Update and Configuration Management

<span id="page-5-9"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-5-10"></span>[7] Specification of Platform Types for Adaptive Platform

AUTOSAR\_SWS\_AdaptivePlatformTypes

AUTOSAR\_SWS\_CoreTypes

<span id="page-5-11"></span>[8] Specification of Core Types for Adaptive Platform

<span id="page-5-5"></span>[2] Specification of Manifest

within the Adaptive Platform.

cycles.

<span id="page-5-4"></span>[1] Glossary

6 of 77

This document is the software specification of the Persistency functional cluster

Persistency offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition

The Persistency functional cluster will typically be implemented as a library that runs within a Process of an Adaptive Application, with the rights of that Process.

There are no acronyms and abbreviations relevant within this document that are not

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-5-3"></span>**3.1 Input documents & related standards and norms**

[\[SWS\\_PER\\_NA\]](#page-64-2)

[\[SWS\\_PER\\_NA\]](#page-64-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-6-0"></span>**4 Constraints and assumptions**

after an update is not yet supported.

<span id="page-6-2"></span>**4.2 Constraints on Configuration**

<span id="page-6-3"></span>**5 Dependencies to other modules**

cesses services of the AdaptiveCryptoInterface.

with the UpdateAndConfigManagement (UCM).

<span id="page-6-4"></span>**6 Requirements Tracing**

fulfillments of these.

7 of 77

creates an implicit dependency on the ExecutionManagement.

These constraints are defined in [\[2\]](#page-5-5).

• The interpretation of deployment related information in the AUTOSAR model is not yet covered in detail in this specification. In addition, the concept of a roll-back

• The configuration of encryption for Persistency is not defined in [\[2\]](#page-5-5).

There are several constraints on the Persistency configuration that need to be observed by the tooling which creates/processes this part of the Execution Manifest.

The Persistency is (at least partially) compiled as part of an Executable of an Adaptive Application, and therefore also executed as part of a Process, which

For the implementation of redundancy and security purposes, the Persistency ac-

For the installation, update, and deletion of persisted data, the Persistency interacts

The following table references the features specified in [\[3\]](#page-5-6), [\[4\]](#page-5-7), [\[5\]](#page-5-8) and links to the

**Feature Description Satisfied by**

source code portability for AUTOSAR Adaptive

<span id="page-6-9"></span><span id="page-6-8"></span><span id="page-6-5"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++11. [\[SWS\\_PER\\_NA\]](#page-64-2) **[RS\_AP\_00115]** Namespaces. [\[SWS\\_PER\\_00002\]](#page-27-3) **[RS\_AP\_00116]** Header file name. [\[SWS\\_PER\\_NA\]](#page-64-2)

— AUTOSAR CONFIDENTIAL —

<span id="page-6-6"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall support

<span id="page-6-7"></span>**[RS\_AP\_00113]** API specification shall comply with selected coding

applications.

guidelines.

<span id="page-6-1"></span>**4.1 Limitations**

> [\[SWS\\_PER\\_00043\]](#page-32-2) [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00106\]](#page-52-1) [\[SWS\\_PER\\_00107\]](#page-53-2) [\[SWS\\_PER\\_00108\]](#page-53-3) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00126\]](#page-61-0) [\[SWS\\_PER\\_00127\]](#page-39-3) [\[SWS\\_PER\\_00128\]](#page-40-3) [\[SWS\\_PER\\_00140\]](#page-54-2) [\[SWS\\_PER\\_00142\]](#page-54-3) [\[SWS\\_PER\\_00143\]](#page-55-2) [\[SWS\\_PER\\_00144\]](#page-38-3) [\[SWS\\_PER\\_00145\]](#page-38-4) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00162\]](#page-51-3) [\[SWS\\_PER\\_00163\]](#page-51-4) [\[SWS\\_PER\\_00164\]](#page-52-2) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00167\]](#page-56-3) [\[SWS\\_PER\\_00168\]](#page-56-4) [\[SWS\\_PER\\_00313\]](#page-63-3) [\[SWS\\_PER\\_00314\]](#page-63-4) [\[SWS\\_PER\\_00315\]](#page-64-3) [\[SWS\\_PER\\_00323\]](#page-30-1) [\[SWS\\_PER\\_00325\]](#page-30-2) [\[SWS\\_PER\\_00327\]](#page-41-1) [\[SWS\\_PER\\_00329\]](#page-41-2) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3) [\[SWS\\_PER\\_00345\]](#page-49-1) [\[SWS\\_PER\\_00347\]](#page-49-2)

<span id="page-7-0"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_PER\\_00042\]](#page-31-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00043\]](#page-32-2) [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00050\]](#page-31-3) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00106\]](#page-52-1) [\[SWS\\_PER\\_00107\]](#page-53-2) [\[SWS\\_PER\\_00108\]](#page-53-3) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00124\]](#page-60-3) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00126\]](#page-61-0) [\[SWS\\_PER\\_00127\]](#page-39-3) [\[SWS\\_PER\\_00128\]](#page-40-3) [\[SWS\\_PER\\_00140\]](#page-54-2) [\[SWS\\_PER\\_00141\]](#page-55-3) [\[SWS\\_PER\\_00142\]](#page-54-3) [\[SWS\\_PER\\_00143\]](#page-55-2) [\[SWS\\_PER\\_00144\]](#page-38-3) [\[SWS\\_PER\\_00145\]](#page-38-4) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00162\]](#page-51-3) [\[SWS\\_PER\\_00163\]](#page-51-4) [\[SWS\\_PER\\_00164\]](#page-52-2) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00167\]](#page-56-3) [\[SWS\\_PER\\_00168\]](#page-56-4) [\[SWS\\_PER\\_00313\]](#page-63-3) [\[SWS\\_PER\\_00314\]](#page-63-4) [\[SWS\\_PER\\_00315\]](#page-64-3) [\[SWS\\_PER\\_00322\]](#page-29-2) [\[SWS\\_PER\\_00323\]](#page-30-1) [\[SWS\\_PER\\_00324\]](#page-30-3) [\[SWS\\_PER\\_00325\]](#page-30-2)

<span id="page-8-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-31-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00326\]](#page-40-4) [\[SWS\\_PER\\_00327\]](#page-41-1) [\[SWS\\_PER\\_00328\]](#page-41-3) [\[SWS\\_PER\\_00329\]](#page-41-2) [\[SWS\\_PER\\_00330\]](#page-42-3) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3) [\[SWS\\_PER\\_00344\]](#page-48-3) [\[SWS\\_PER\\_00345\]](#page-49-1) [\[SWS\\_PER\\_00346\]](#page-49-3) [\[SWS\\_PER\\_00347\]](#page-49-2) [\[SWS\\_PER\\_00348\]](#page-50-2)

> [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00126\]](#page-61-0) [\[SWS\\_PER\\_00127\]](#page-39-3) [\[SWS\\_PER\\_00128\]](#page-40-3) [\[SWS\\_PER\\_00144\]](#page-38-3) [\[SWS\\_PER\\_00145\]](#page-38-4) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00163\]](#page-51-4) [\[SWS\\_PER\\_00164\]](#page-52-2) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00315\]](#page-64-3) [\[SWS\\_PER\\_00322\]](#page-29-2) [\[SWS\\_PER\\_00323\]](#page-30-1) [\[SWS\\_PER\\_00326\]](#page-40-4) [\[SWS\\_PER\\_00327\]](#page-41-1) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3) [\[SWS\\_PER\\_00344\]](#page-48-3) [\[SWS\\_PER\\_00345\]](#page-49-1)

<span id="page-9-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-32-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00147\]](#page-51-5) [\[SWS\\_PER\\_00180\]](#page-47-3) [\[SWS\\_PER\\_00181\]](#page-47-4) [\[SWS\\_PER\\_00182\]](#page-48-4) [\[SWS\\_PER\\_00311\]](#page-62-3) [\[SWS\\_PER\\_00312\]](#page-62-4) [\[SWS\\_PER\\_00339\]](#page-29-3) [\[SWS\\_PER\\_00340\]](#page-40-5) [\[SWS\\_PER\\_00341\]](#page-48-5) [\[SWS\\_PER\\_00342\]](#page-56-5) [\[SWS\\_PER\\_00343\]](#page-58-3)

> [\[SWS\\_PER\\_00043\]](#page-32-2) [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00311\]](#page-62-3) [\[SWS\\_PER\\_00312\]](#page-62-4) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3)

<span id="page-10-1"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-50-3)

<span id="page-10-2"></span><span id="page-10-0"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_PER\\_NA\]](#page-64-2) **[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-31-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00311\]](#page-62-3) [\[SWS\\_PER\\_00312\]](#page-62-4) [\[SWS\\_PER\\_00313\]](#page-63-3) [\[SWS\\_PER\\_00314\]](#page-63-4) [\[SWS\\_PER\\_00315\]](#page-64-3) [\[SWS\\_PER\\_00316\]](#page-63-5) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3)

> [\[SWS\\_PER\\_00042\]](#page-31-2) [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00050\]](#page-31-3) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00322\]](#page-29-2) [\[SWS\\_PER\\_00326\]](#page-40-4) [\[SWS\\_PER\\_00330\]](#page-42-3) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3) [\[SWS\\_PER\\_00344\]](#page-48-3) [\[SWS\\_PER\\_00348\]](#page-50-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-11-0"></span>**[RS\_AP\_00128]** Use of exceptions in API. [\[SWS\\_PER\\_00044\]](#page-32-3)

<span id="page-11-1"></span>**[RS\_AP\_00129]** Public types defined by functional clusters shall be

memory allocation.

12 of 77

designed to allow implementation without dynamic

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_NA\]](#page-64-2)

[\[SWS\\_PER\\_00043\]](#page-32-2) [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00050\]](#page-31-3) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00106\]](#page-52-1) [\[SWS\\_PER\\_00107\]](#page-53-2) [\[SWS\\_PER\\_00108\]](#page-53-3) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00124\]](#page-60-3) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00126\]](#page-61-0) [\[SWS\\_PER\\_00127\]](#page-39-3) [\[SWS\\_PER\\_00128\]](#page-40-3) [\[SWS\\_PER\\_00140\]](#page-54-2) [\[SWS\\_PER\\_00141\]](#page-55-3) [\[SWS\\_PER\\_00142\]](#page-54-3) [\[SWS\\_PER\\_00143\]](#page-55-2) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00162\]](#page-51-3) [\[SWS\\_PER\\_00163\]](#page-51-4) [\[SWS\\_PER\\_00164\]](#page-52-2) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00167\]](#page-56-3) [\[SWS\\_PER\\_00168\]](#page-56-4) [\[SWS\\_PER\\_00313\]](#page-63-3) [\[SWS\\_PER\\_00314\]](#page-63-4) [\[SWS\\_PER\\_00315\]](#page-64-3) [\[SWS\\_PER\\_00322\]](#page-29-2) [\[SWS\\_PER\\_00323\]](#page-30-1) [\[SWS\\_PER\\_00326\]](#page-40-4) [\[SWS\\_PER\\_00327\]](#page-41-1) [\[SWS\\_PER\\_00330\]](#page-42-3) [\[SWS\\_PER\\_00332\]](#page-33-2)

<span id="page-12-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall represent a rich

13 of 77

and modern programming environment.

<span id="page-12-2"></span><span id="page-12-0"></span>**[RS\_AP\_00131]** Use of verbal forms to express requirement levels. [\[SWS\\_PER\\_NA\]](#page-64-2) **[RS\_AP\_00132]** Usage of noexcept keyword. [\[SWS\\_PER\\_00042\]](#page-31-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3) [\[SWS\\_PER\\_00344\]](#page-48-3) [\[SWS\\_PER\\_00345\]](#page-49-1) [\[SWS\\_PER\\_00348\]](#page-50-2)

> [\[SWS\\_PER\\_00330\]](#page-42-3) [\[SWS\\_PER\\_00348\]](#page-50-2)

> [\[SWS\\_PER\\_00106\]](#page-52-1) [\[SWS\\_PER\\_00107\]](#page-53-2) [\[SWS\\_PER\\_00108\]](#page-53-3) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00124\]](#page-60-3) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00126\]](#page-61-0) [\[SWS\\_PER\\_00127\]](#page-39-3) [\[SWS\\_PER\\_00128\]](#page-40-3) [\[SWS\\_PER\\_00140\]](#page-54-2) [\[SWS\\_PER\\_00141\]](#page-55-3) [\[SWS\\_PER\\_00142\]](#page-54-3) [\[SWS\\_PER\\_00143\]](#page-55-2) [\[SWS\\_PER\\_00144\]](#page-38-3) [\[SWS\\_PER\\_00145\]](#page-38-4) [\[SWS\\_PER\\_00160\]](#page-58-2) [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00162\]](#page-51-3) [\[SWS\\_PER\\_00163\]](#page-51-4) [\[SWS\\_PER\\_00164\]](#page-52-2) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00167\]](#page-56-3) [\[SWS\\_PER\\_00168\]](#page-56-4) [\[SWS\\_PER\\_00302\]](#page-26-1) [\[SWS\\_PER\\_00303\]](#page-26-2) [\[SWS\\_PER\\_00304\]](#page-26-3) [\[SWS\\_PER\\_00309\]](#page-19-2) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3)

<span id="page-13-1"></span>**[RS\_AP\_00134]** Library destructors shall be tagged with noexcept. [\[SWS\\_PER\\_00050\]](#page-31-3)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-13-0"></span>**[RS\_PER\_00001]** Persistency shall support storage of persistent

data

> [\[SWS\\_PER\\_00049\]](#page-35-1) [\[SWS\\_PER\\_00050\]](#page-31-3) [\[SWS\\_PER\\_00322\]](#page-29-2) [\[SWS\\_PER\\_00323\]](#page-30-1) [\[SWS\\_PER\\_00324\]](#page-30-3) [\[SWS\\_PER\\_00325\]](#page-30-2) [\[SWS\\_PER\\_00339\]](#page-29-3) [\[SWS\\_PER\\_00344\]](#page-48-3) [\[SWS\\_PER\\_00345\]](#page-49-1) [\[SWS\\_PER\\_00346\]](#page-49-3) [\[SWS\\_PER\\_00347\]](#page-49-2) [\[SWS\\_PER\\_00348\]](#page-50-2)

> [\[SWS\\_PER\\_00042\]](#page-31-2) [\[SWS\\_PER\\_00043\]](#page-32-2) [\[SWS\\_PER\\_00044\]](#page-32-3) [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00146\]](#page-50-3) [\[SWS\\_PER\\_00147\]](#page-51-5) [\[SWS\\_PER\\_00180\]](#page-47-3) [\[SWS\\_PER\\_00181\]](#page-47-4) [\[SWS\\_PER\\_00182\]](#page-48-4) [\[SWS\\_PER\\_00331\]](#page-29-4) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00341\]](#page-48-5)

> [\[SWS\\_PER\\_00106\]](#page-52-1) [\[SWS\\_PER\\_00107\]](#page-53-2) [\[SWS\\_PER\\_00108\]](#page-53-3) [\[SWS\\_PER\\_00110\]](#page-42-2) [\[SWS\\_PER\\_00111\]](#page-43-2) [\[SWS\\_PER\\_00112\]](#page-43-3) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00119\]](#page-57-2) [\[SWS\\_PER\\_00122\]](#page-59-2) [\[SWS\\_PER\\_00124\]](#page-60-3) [\[SWS\\_PER\\_00125\]](#page-60-2) [\[SWS\\_PER\\_00126\]](#page-61-0) [\[SWS\\_PER\\_00127\]](#page-39-3) [\[SWS\\_PER\\_00128\]](#page-40-3) [\[SWS\\_PER\\_00140\]](#page-54-2) [\[SWS\\_PER\\_00141\]](#page-55-3) [\[SWS\\_PER\\_00142\]](#page-54-3) [\[SWS\\_PER\\_00143\]](#page-55-2) [\[SWS\\_PER\\_00144\]](#page-38-3) [\[SWS\\_PER\\_00145\]](#page-38-4) [\[SWS\\_PER\\_00160\]](#page-58-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-14-1"></span>**[RS\_PER\_00002]** Persistency shall support to retrieve data that has

<span id="page-14-0"></span>**[RS\_PER\_00003]** Persistency shall support identification of data using a unique identifier

<span id="page-14-2"></span>**[RS\_PER\_00004]** Persistency shall support access to file-like

— AUTOSAR CONFIDENTIAL —

structures

15 of 77

been persistently stored on a platform instance

> [\[SWS\\_PER\\_00161\]](#page-39-4) [\[SWS\\_PER\\_00162\]](#page-51-3) [\[SWS\\_PER\\_00163\]](#page-51-4) [\[SWS\\_PER\\_00164\]](#page-52-2) [\[SWS\\_PER\\_00165\]](#page-57-3) [\[SWS\\_PER\\_00166\]](#page-59-3) [\[SWS\\_PER\\_00167\]](#page-56-3) [\[SWS\\_PER\\_00168\]](#page-56-4) [\[SWS\\_PER\\_00326\]](#page-40-4) [\[SWS\\_PER\\_00327\]](#page-41-1) [\[SWS\\_PER\\_00328\]](#page-41-3) [\[SWS\\_PER\\_00329\]](#page-41-2) [\[SWS\\_PER\\_00330\]](#page-42-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2) [\[SWS\\_PER\\_00337\]](#page-44-2) [\[SWS\\_PER\\_00338\]](#page-44-3) [\[SWS\\_PER\\_00340\]](#page-40-5) [\[SWS\\_PER\\_00342\]](#page-56-5) [\[SWS\\_PER\\_00343\]](#page-58-3)

> [\[SWS\\_PER\\_00210\]](#page-19-3) [\[SWS\\_PER\\_00211\]](#page-19-4)

> [\[SWS\\_PER\\_00221\]](#page-20-1) [\[SWS\\_PER\\_00317\]](#page-19-5) [\[SWS\\_PER\\_00318\]](#page-20-2) [\[SWS\\_PER\\_00319\]](#page-20-3)

> [\[SWS\\_PER\\_00222\]](#page-20-4) [\[SWS\\_PER\\_00317\]](#page-19-5) [\[SWS\\_PER\\_00318\]](#page-20-2) [\[SWS\\_PER\\_00319\]](#page-20-3)

> [\[SWS\\_PER\\_00046\]](#page-33-1) [\[SWS\\_PER\\_00047\]](#page-34-2) [\[SWS\\_PER\\_00048\]](#page-34-3) [\[SWS\\_PER\\_00052\]](#page-27-4) [\[SWS\\_PER\\_00113\]](#page-45-1) [\[SWS\\_PER\\_00114\]](#page-46-2) [\[SWS\\_PER\\_00115\]](#page-46-3) [\[SWS\\_PER\\_00116\]](#page-36-3) [\[SWS\\_PER\\_00210\]](#page-19-3) [\[SWS\\_PER\\_00211\]](#page-19-4) [\[SWS\\_PER\\_00251\]](#page-21-1) [\[SWS\\_PER\\_00252\]](#page-21-2) [\[SWS\\_PER\\_00253\]](#page-21-3) [\[SWS\\_PER\\_00254\]](#page-21-4) [\[SWS\\_PER\\_00255\]](#page-21-5) [\[SWS\\_PER\\_00256\]](#page-21-6) [\[SWS\\_PER\\_00257\]](#page-21-7) [\[SWS\\_PER\\_00258\]](#page-22-1) [\[SWS\\_PER\\_00259\]](#page-22-2) [\[SWS\\_PER\\_00260\]](#page-22-3) [\[SWS\\_PER\\_00261\]](#page-22-4) [\[SWS\\_PER\\_00262\]](#page-22-5) [\[SWS\\_PER\\_00264\]](#page-22-6)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-15-0"></span>**[RS\_PER\_00005]** Persistency shall support encryption/decryption of

corruption in persistent memory

mechanisms if persistent data was corrupted

<span id="page-15-1"></span>**[RS\_PER\_00010]** The layout of persistent data shall be configurable [\[SWS\\_PER\\_00044\]](#page-32-3)

— AUTOSAR CONFIDENTIAL —

persistent data

<span id="page-15-2"></span>**[RS\_PER\_00008]** Persistency shall support detection of data

<span id="page-15-3"></span>**[RS\_PER\_00009]** Persistency shall support data recovery

> [\[SWS\\_PER\\_00265\]](#page-22-7) [\[SWS\\_PER\\_00266\]](#page-22-8) [\[SWS\\_PER\\_00267\]](#page-23-0) [\[SWS\\_PER\\_00268\]](#page-23-1) [\[SWS\\_PER\\_00269\]](#page-23-2) [\[SWS\\_PER\\_00270\]](#page-23-3) [\[SWS\\_PER\\_00271\]](#page-23-4) [\[SWS\\_PER\\_00272\]](#page-23-5) [\[SWS\\_PER\\_00273\]](#page-23-6) [\[SWS\\_PER\\_00274\]](#page-24-2) [\[SWS\\_PER\\_00275\]](#page-24-3) [\[SWS\\_PER\\_00276\]](#page-24-4) [\[SWS\\_PER\\_00277\]](#page-24-5) [\[SWS\\_PER\\_00278\]](#page-24-6) [\[SWS\\_PER\\_00279\]](#page-24-7) [\[SWS\\_PER\\_00280\]](#page-24-8) [\[SWS\\_PER\\_00281\]](#page-24-9) [\[SWS\\_PER\\_00282\]](#page-25-3) [\[SWS\\_PER\\_00283\]](#page-25-4) [\[SWS\\_PER\\_00284\]](#page-25-5) [\[SWS\\_PER\\_00285\]](#page-25-6) [\[SWS\\_PER\\_00304\]](#page-26-3) [\[SWS\\_PER\\_00317\]](#page-19-5) [\[SWS\\_PER\\_00318\]](#page-20-2) [\[SWS\\_PER\\_00319\]](#page-20-3) [\[SWS\\_PER\\_00320\]](#page-26-4) [\[SWS\\_PER\\_00321\]](#page-26-5) [\[SWS\\_PER\\_00332\]](#page-33-2) [\[SWS\\_PER\\_00333\]](#page-28-2) [\[SWS\\_PER\\_00334\]](#page-28-3) [\[SWS\\_PER\\_00335\]](#page-36-4) [\[SWS\\_PER\\_00336\]](#page-37-2)

> [\[SWS\\_PER\\_00320\]](#page-26-4) [\[SWS\\_PER\\_00321\]](#page-26-5)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-16-0"></span>**[RS\_PER\_00011]** Persistency shall be able to ensure and limit the

17 of 77

amount of storage used by persisted data

— AUTOSAR CONFIDENTIAL —

> [\[SWS\\_PER\\_00251\]](#page-21-1) [\[SWS\\_PER\\_00252\]](#page-21-2) [\[SWS\\_PER\\_00253\]](#page-21-3) [\[SWS\\_PER\\_00254\]](#page-21-4) [\[SWS\\_PER\\_00255\]](#page-21-5) [\[SWS\\_PER\\_00256\]](#page-21-6) [\[SWS\\_PER\\_00257\]](#page-21-7) [\[SWS\\_PER\\_00258\]](#page-22-1) [\[SWS\\_PER\\_00259\]](#page-22-2) [\[SWS\\_PER\\_00260\]](#page-22-3) [\[SWS\\_PER\\_00261\]](#page-22-4) [\[SWS\\_PER\\_00262\]](#page-22-5) [\[SWS\\_PER\\_00264\]](#page-22-6) [\[SWS\\_PER\\_00265\]](#page-22-7) [\[SWS\\_PER\\_00266\]](#page-22-8) [\[SWS\\_PER\\_00267\]](#page-23-0) [\[SWS\\_PER\\_00268\]](#page-23-1) [\[SWS\\_PER\\_00269\]](#page-23-2) [\[SWS\\_PER\\_00270\]](#page-23-3) [\[SWS\\_PER\\_00271\]](#page-23-4) [\[SWS\\_PER\\_00272\]](#page-23-5) [\[SWS\\_PER\\_00273\]](#page-23-6)

> [\[SWS\\_PER\\_00274\]](#page-24-2) [\[SWS\\_PER\\_00275\]](#page-24-3) [\[SWS\\_PER\\_00276\]](#page-24-4) [\[SWS\\_PER\\_00277\]](#page-24-5) [\[SWS\\_PER\\_00278\]](#page-24-6) [\[SWS\\_PER\\_00279\]](#page-24-7) [\[SWS\\_PER\\_00280\]](#page-24-8) [\[SWS\\_PER\\_00281\]](#page-24-9) [\[SWS\\_PER\\_00282\]](#page-25-3) [\[SWS\\_PER\\_00283\]](#page-25-4) [\[SWS\\_PER\\_00284\]](#page-25-5) [\[SWS\\_PER\\_00285\]](#page-25-6)

[\[SWS\\_PER\\_NA\]](#page-64-2)

[\[SWS\\_PER\\_NA\]](#page-64-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00300\]](#page-25-7) [\[SWS\\_PER\\_00301\]](#page-25-8)

<span id="page-17-2"></span>**[RS\_PER\_00012]** Persistency shall support installation of persistent

<span id="page-17-5"></span>**[RS\_PER\_00014]** Persistency shall support roll-back of persistent

<span id="page-17-4"></span>**[RS\_PER\_00015]** Persistency shall support removal of persistent

of persistent data

<span id="page-17-6"></span>**[RS\_PER\_00016]** Persistency shall support finalization of an update

nation of multiple key-value databases and multiple file proxies.

data

data

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Architecture**

18 of 77

<span id="page-17-3"></span>**[RS\_PER\_00013]** Persistency shall support update of persistent data [\[SWS\\_PER\\_00251\]](#page-21-1)

The typical usage of the Persistency within an Adaptive Application is depicted in [Figure](#page-18-0) [7.1.](#page-18-0) As shown there, an Adaptive Application can use a combi-

— AUTOSAR CONFIDENTIAL —

data

<span id="page-18-0"></span>**Figure 7.1: Typical usage of Persistency within an Adaptive Application**

The functional cluster Persistency offers two different mechanisms to access per-

Key-Value-Storage offers access to one or multiple Key-Value-Databases for every [AdaptiveApplicationSwComponentType](#page-65-1). Every Key-Value-Database is represented by a [PortPrototype](#page-74-0) typed by a [PersistencyKeyValueDatabaseInter](#page-71-0)[face](#page-71-0) in the application design for the respective [AdaptiveApplicationSwCompo-](#page-65-1)

A Key-Value database with predefined Key-Value pairs can be deployed with default data during installation or update of an Adaptive Application. This operation is triggered by the UCM module (see [\[6\]](#page-5-9)) during installation or update using the deployment information and data provided by the installation package of the Adaptive

File-Proxies offer access to a set of files, they are similar to a directory of a file system. Every File-Proxy is represented by a [PortPrototype](#page-74-0) typed by a [Persisten](#page-70-0)[cyFileProxyInterface](#page-70-0) in the application design for the respective [AdaptiveAp](#page-65-1)[plicationSwComponentType](#page-65-1). Every File-Proxy can hold multiple files as described in [\[2\]](#page-5-5). Similar to the Key-Value Pairs mentioned above, additional files can be created by the Adaptive Application using the Persistency API (see [8.2.7.9](#page-45-0) and

A File-Proxy with predefined files with initial content can be deployed during installation or update. This operation is triggered by the UCM module, too. All needed deployment

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[nentType](#page-65-1). Every Key-Value-Database can hold multiple Key-Value-Pairs.

sistent memory as shown in [Figure](#page-18-0) [7.1.](#page-18-0)

Application. See [section](#page-20-0) [7.4.](#page-20-0)

[8.2.7.11\)](#page-46-1).

information and files come with the installation package of the Adaptive Applica-

The API specification holds classes for Key-Value-Storage and File-Proxy access, taking the [shortName](#page-76-0) of [PortPrototype](#page-74-0) typed by a [PersistencyKey-](#page-71-0)[ValueDatabaseInterface](#page-71-0) or a [PersistencyFileProxyInterface](#page-70-0) as an ara::core::StringView input parameter (see [8.1.1](#page-27-2) and [8.2.1\)](#page-36-1). Depending on the nature of the [PortPrototype](#page-74-0), the Key-Value-Storage or File-Proxy can be only read (when the [PortPrototype](#page-74-0) is instantiated as [RPortPrototype](#page-75-0)) or read and written (when the [PortPrototype](#page-74-0) is instantiated as [PRPortPrototype](#page-66-0)) or only be written

The Persistency shall not provide an additional communication path for applications besides the mechanisms provided by the functional cluster Communication Management (e.g. using ara::com). Therefore, persistent data shall never be shared between

**[SWS\_PER\_00309]** d Persistent data shall always be local to one Process. c

If persistent data needs to be accessed by multiple processes (of the same or different applications), it is the duty of the application designer to provide Service Inter-

Security requirements of the Key-Value-Storage and File-Proxy are currently not mod-

**[SWS\_PER\_00210]** d The Persistency cluster shall encrypt data before storing it to

<span id="page-19-4"></span>**[SWS\_PER\_00211]** d The Persistency cluster shall decrypt data after reading it

The Persistency functional cluster shall take care of the integrity of the stored data. The measures taken to ensure integrity are configurable. The application designer can use [PersistencyInterface](#page-70-1).[redundancy](#page-70-2) to request redundancy. During deployment, the integrator can define the actual measures taken to ensure integrity using

**[SWS\_PER\_00317]** d The Persistency cluster shall store redundant information for every Key-Value-Database and every File-Proxy represented by a [PortPrototype](#page-74-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

the persistent memory. c*[\(RS\\_PER\\_00005,](#page-15-0) [RS\\_PER\\_00010\)](#page-15-1)*

from persistent memory. c*[\(RS\\_PER\\_00005,](#page-15-0) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-19-5"></span>[PersistencyDeployment](#page-68-0).[redundancyHandling](#page-68-1).

(when the [PortPrototype](#page-74-0) is instantiated as [PPortPrototype](#page-66-1)).

tion. See section [7.4.](#page-20-0)

<span id="page-19-2"></span>two (or more) processes.

faces for communication.

<span id="page-19-0"></span>**7.2 Security concepts**

<span id="page-19-1"></span>**7.3 Redundancy concepts**

*[\(RS\\_PER\\_00001\)](#page-13-0)*

<span id="page-19-3"></span>eled in [\[2\]](#page-5-5).

typed by a [PersistencyInterface](#page-70-1) where [PersistencyInterface](#page-70-1).[redun](#page-70-2)[dancy](#page-70-2) is set to [redundant](#page-73-0). c*[\(RS\\_PER\\_00008,](#page-15-2) [RS\\_PER\\_00009,](#page-15-3) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-20-1"></span>**[SWS\_PER\_00221]** d The Persistency cluster shall use the redundant information

<span id="page-20-4"></span>**[SWS\_PER\_00222]** d The Persistency cluster shall use the redundant information

The type of redundancy that is applied by the Persistency functional cluster is defined by the set of [PersistencyRedundancyHandling](#page-73-1) classes aggregated as [Per-](#page-68-0)

**[SWS\_PER\_00318]** d In case a [PersistencyRedundancyHandling](#page-73-1) aggregated as [PersistencyDeployment](#page-68-0).[redundancyHandling](#page-68-1) is derived as [Persisten](#page-73-2)[cyRedundancyCrc](#page-73-2), the Persistency cluster shall calculate a CRC value with the bit width defined by [length](#page-73-3) when persisting the Key-Value-Database or a file in the File-Proxy, and shall use this CRC to check the Key-Value-Database or the file in the File-Proxy when it is read back. c*[\(RS\\_PER\\_00008,](#page-15-2) [RS\\_PER\\_00009,](#page-15-3) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-20-3"></span>**[SWS\_PER\_00319]** d In case a [PersistencyRedundancyHandling](#page-73-1) aggregated as [PersistencyDeployment](#page-68-0).[redundancyHandling](#page-68-1) is derived as [Persisten](#page-73-4)[cyRedundancyMOutOfN](#page-73-4), the Persistency cluster shall store N copies when persisting the Key-Value-Database or a file in the File-Proxy, and shall check that at least M of the N copies of the Key-Value-Database or the file in the File-Proxy are identical when it is read back. N is defined by [n](#page-74-1), and M is defined by [m](#page-74-2). c*[\(RS\\_PER\\_00008,](#page-15-2)*

<span id="page-20-0"></span>**7.4 Persistent data in Update and Configuration Management**

There are three main use cases in Update and Configuration Management for handling of Adaptive Applications over the lifecycle of a car, ECU or Adaptive

It is obvious that for all three use cases data in Persistency needs to be handled

• Deployment of persistent data that was defined by an application designer and

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

• Deployment of persistent data that was defined by an application designer

• Deployment of persistent data that was defined by an integrator

to detect data corruption in the persistent memory. c*[\(RS\\_PER\\_00008\)](#page-15-2)*

to recover corrupted data if possible. c*[\(RS\\_PER\\_00009\)](#page-15-3)*

<span id="page-20-2"></span>[sistencyDeployment](#page-68-0).[redundancyHandling](#page-68-1).

*[RS\\_PER\\_00009,](#page-15-3) [RS\\_PER\\_00010\)](#page-15-1)*

• Installation of new software

which includes the scenarios:

changed by an integrator

• Update of already installed software

• Uninstallation of installed software

• Roll-back of updated software (not yet described here)

Machine:

• Definition of update strategies for persistent data when a new version of an ap-

Based on the fact that persistent data can and will be changed by Adaptive Applications during their execution, a flexible and fine-grained configuration approach is needed to define the actions taken for persistent data in the Update and Configu-

**[SWS\_PER\_00251]** d All specification items on the updateStrategy in this section shall always refer to the final updateStrategy in a given configuration (e.g. [Persis](#page-71-1)[tencyKeyValueDatabase](#page-71-1).updateStrategy overrides [PersistencyKeyValue-](#page-71-0)[DatabaseInterface](#page-71-0).updateStrategy). c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00013,](#page-17-3)*

<span id="page-21-2"></span>**[SWS\_PER\_00252]** d When installing a new Adaptive Application, for every [PersistencyDataElement](#page-67-0) in a [PersistencyKeyValueDatabaseInterface](#page-71-0) used in a [PortPrototype](#page-74-0), Persistency shall create an entry in the Key-Value-Database addressed by this [PortPrototype](#page-74-0). c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-21-3"></span>**[SWS\_PER\_00253]** d The created entry in the Key-Value-Database shall have the [shortName](#page-76-0) of the [PersistencyDataElement](#page-67-0) as key. c*[\(RS\\_PER\\_00012,](#page-17-2)*

**[SWS\_PER\_00254]** d The created entry in the Key-Value-Database shall be of the datatype defined in [PersistencyDataElement](#page-67-0). c*[\(RS\\_PER\\_00012,](#page-17-2)*

**[SWS\_PER\_00255]** d The value of the created entry in the Key-Value-Database shall be taken from the [PersistencyDataRequiredComSpec](#page-67-1).[initValue](#page-67-2) referring to this [PersistencyDataElement](#page-67-0) in [dataElement](#page-67-3), if no [PersistencyKeyValue-](#page-71-2)[Pair](#page-71-2) with the same [shortName](#page-76-0) as the [PersistencyDataElement](#page-67-0) exists in the [PersistencyKeyValueDatabase](#page-71-1) that is mapped to the aggregating [PortProto](#page-74-0)[type](#page-74-0) typed by the [PersistencyKeyValueDatabaseInterface](#page-71-0) with a [Persis](#page-72-0)[tencyPortPrototypeToKeyValueDatabaseMapping](#page-72-0) in the context of the [Pro-](#page-74-3)

[cess](#page-74-3) of this Adaptive Application. c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-21-7"></span><span id="page-21-6"></span>**[SWS\_PER\_00256]** d The value of the created entry in the Key-Value-Database shall be taken from the [PersistencyKeyValuePair](#page-71-2).[initValue](#page-71-3), if a [Persisten](#page-71-2)[cyKeyValuePair](#page-71-2) with the same [shortName](#page-76-0) as the [PersistencyDataElement](#page-67-0) exists in the [PersistencyKeyValueDatabase](#page-71-1) that is mapped to the aggregating [PortPrototype](#page-74-0) typed by the [PersistencyKeyValueDatabaseInterface](#page-71-0) with a [PersistencyPortPrototypeToKeyValueDatabaseMapping](#page-72-0) in the context of the [Process](#page-74-3) of this Adaptive Application. c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

• Removing persistent data when an application is uninstalled

plication is installed

<span id="page-21-1"></span>ration Management use cases.

<span id="page-21-0"></span>**7.4.1 Installation of Key-Value-Databases**

*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-21-4"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-21-5"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

**[SWS\_PER\_00257]** d If a [PersistencyDataElement](#page-67-0) exists that is neither referenced by a [PersistencyDataRequiredComSpec](#page-67-1) with a [PersistencyDataRe](#page-67-1)[quiredComSpec](#page-67-1).[initValue](#page-67-2) nor a [PersistencyKeyValuePair](#page-71-2) with the same [shortName](#page-76-0) as the [PersistencyDataElement](#page-67-0) in the [PersistencyKeyValue-](#page-71-1)[Database](#page-71-1) that is mapped to the aggregating [PortPrototype](#page-74-0) typed by the [Per](#page-71-0)[sistencyKeyValueDatabaseInterface](#page-71-0) with a [PersistencyPortPrototype-](#page-72-0)[ToKeyValueDatabaseMapping](#page-72-0) in the context of the [Process](#page-74-3) of this Adaptive Application exists, no entry in the Key-Value-Database shall be created. c

**[SWS\_PER\_00258]** d Persistency shall reject any configuration in which incompatible [AutosarDataType](#page-65-2)s are given in the [PersistencyDataElement](#page-67-0) and the mapped [PersistencyKeyValuePair](#page-71-2).[valueDataType](#page-72-1). c*[\(RS\\_PER\\_00012,](#page-17-2)*

<span id="page-22-2"></span>**[SWS\_PER\_00259]** d When installing a new Adaptive Application, for every [PersistencyKeyValuePair](#page-71-2) in a [PersistencyKeyValueDatabase](#page-71-1) that is mapped to a [PortPrototype](#page-74-0) typed by the [PersistencyKeyValueDatabaseIn](#page-71-0)[terface](#page-71-0) using a [PersistencyPortPrototypeToKeyValueDatabaseMapping](#page-72-0), Persistency shall create an entry in this Key-Value-Database if no [Persisten](#page-67-0)[cyDataElement](#page-67-0) in the [PersistencyKeyValueDatabaseInterface](#page-71-0) exists with the same [shortName](#page-76-0) as the [PersistencyKeyValuePair](#page-71-2). c*[\(RS\\_PER\\_00012,](#page-17-2)*

**[SWS\_PER\_00260]** d The created entry in the Key-Value-Database shall have the [shortName](#page-76-0) of the [PersistencyKeyValuePair](#page-71-2) as key. c*[\(RS\\_PER\\_00012,](#page-17-2)*

**[SWS\_PER\_00261]** d The created entry in the Key-Value-Database shall be of the datatype defined in [PersistencyKeyValuePair](#page-71-2).[valueDataType](#page-72-1). c

**[SWS\_PER\_00262]** d The created entry in the Key-Value-Database shall have the [PersistencyKeyValuePair](#page-71-2).[initValue](#page-71-3) as value. c*[\(RS\\_PER\\_00012,](#page-17-2)*

**[SWS\_PER\_00264]** d If the final updateStrategy of an entry to be created is delete, no entry in the Key-Value-Database shall be created. c*[\(RS\\_PER\\_00012,](#page-17-2)*

<span id="page-22-7"></span>**[SWS\_PER\_00265]** d When installing a new Adaptive Application, for every [PersistencyFileProxy](#page-69-0) in a [PersistencyFileProxyInterface](#page-70-0) used in a [PortPrototype](#page-74-0), Persistency shall create an entry in the File-Proxy addressed by

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-22-8"></span>this [PortPrototype](#page-74-0). c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-22-1"></span>*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-22-5"></span>*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-22-0"></span>**7.4.2 Installation of File-Proxies**

*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-22-3"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-22-4"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-22-6"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

*[RS\\_PER\\_00010\)](#page-15-1)*

**[SWS\_PER\_00266]** d The created entry in the File-Proxy shall have the [Persisten-](#page-69-0)

<span id="page-23-0"></span>**[SWS\_PER\_00267]** d The content of the created entry in the File-Proxy shall be taken from a file in the Software Package addressed by [PersistencyFileProxy](#page-69-0).[con](#page-69-2)[tentUri](#page-69-2) if no [PersistencyFile](#page-68-2) with the same [shortName](#page-76-0) as the [Persistency-](#page-69-0)[FileProxy](#page-69-0) exists in the [PersistencyFileArray](#page-69-3) that is mapped to the aggregating [PortPrototype](#page-74-0) typed by the [PersistencyFileProxyInterface](#page-70-0) with a [Per](#page-72-2)[sistencyPortPrototypeToFileArrayMapping](#page-72-2) in the context of the [Process](#page-74-3) of

<span id="page-23-1"></span>**[SWS\_PER\_00268]** d The content of the created entry in the File-Proxy shall be taken from a file in the Software Package addressed by [PersistencyFile](#page-68-2).[contentUri](#page-68-3), if a [PersistencyFile](#page-68-2) with the same [shortName](#page-76-0) as the [PersistencyFileProxy](#page-69-0) exists in the [PersistencyFileArray](#page-69-3) that is mapped to the aggregating [PortPro](#page-74-0)[totype](#page-74-0) typed by the [PersistencyFileProxyInterface](#page-70-0) with a [Persistency-](#page-72-2)[PortPrototypeToFileArrayMapping](#page-72-2) in the context of the [Process](#page-74-3) of this Adap-

<span id="page-23-2"></span>**[SWS\_PER\_00269]** d When installing a new Adaptive Application, for every [PersistencyFile](#page-68-2) in a [PersistencyFileArray](#page-69-3) that is mapped to a [Persis](#page-70-0)[tencyFileProxyInterface](#page-70-0) using a [PersistencyPortPrototypeToFileAr](#page-72-2)[rayMapping](#page-72-2), Persistency shall create an entry in this File-Proxy if no [Persis](#page-69-0)[tencyFileProxy](#page-69-0) in the [PortPrototype](#page-74-0) typed by the [PersistencyFileProx](#page-70-0)[yInterface](#page-70-0) exists with the same [shortName](#page-76-0) as the [PersistencyFile](#page-68-2). c

**[SWS\_PER\_00270]** d The created entry in the File-Proxy shall have the [Persisten-](#page-68-2)

<span id="page-23-4"></span>**[SWS\_PER\_00271]** d The content of the created entry in the File-Proxy shall be taken from a file in the Software Package addressed by the [PersistencyFile](#page-68-2).[conten-](#page-68-3)

<span id="page-23-5"></span>**[SWS\_PER\_00272]** d Persistency shall reject any configuration in which a [Per](#page-69-0)[sistencyFileProxy](#page-69-0) and a [PersistencyFile](#page-68-2) with the same fileName but different [shortName](#page-76-0)s exist that are mapped by a [PersistencyPortPrototype-](#page-72-2)[ToFileArrayMapping](#page-72-2) referring to the [PortPrototype](#page-74-0) typed by the [Persisten](#page-70-0)[cyFileProxyInterface](#page-70-0) and the [PersistencyFileArray](#page-69-3). c*[\(RS\\_PER\\_00012,](#page-17-2)*

**[SWS\_PER\_00273]** d If the final updateStrategy of an entry to be created is delete, no entry in the File-Proxy shall be created. c*[\(RS\\_PER\\_00012,](#page-17-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[cyFileProxy](#page-69-0).[fileName](#page-69-1) as key. c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

this Adaptive Application. c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

tive Application. c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

[cyFile](#page-68-2).[fileName](#page-69-4) as key. c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-23-3"></span>*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-23-6"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

*[RS\\_PER\\_00010\)](#page-15-1)*

24 of 77

[tUri](#page-68-3). c*[\(RS\\_PER\\_00012,](#page-17-2) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-24-0"></span>**7.4.3 Update of Key-Value-Databases**

<span id="page-24-4"></span>*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-24-5"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-24-7"></span>*[RS\\_PER\\_00010\)](#page-15-1)*

*[RS\\_PER\\_00010\)](#page-15-1)*

25 of 77

<span id="page-24-1"></span>**7.4.4 Update of File-Proxies**

be respected. c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

needs to be respected. c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-24-2"></span>**[SWS\_PER\_00274]** d When updating an Adaptive Application, the requirements for installation of Key-Value-Databases shall apply but the final updateStrategy also

<span id="page-24-3"></span>**[SWS\_PER\_00275]** d If the final updateStrategy (enumeration [PersistencyEle](#page-68-4)[mentLevelUpdateStrategyEnum](#page-68-4)) of a [PersistencyDataElement](#page-67-0) or a [Per](#page-71-2)[sistencyKeyValuePair](#page-71-2) is overwrite, the entry to the Key-Value-Database shall be created and even overwrite an existing Key-Value-Pair with the same key. c

**[SWS\_PER\_00276]** d If the final updateStrategy (enumeration [PersistencyEle](#page-68-4)[mentLevelUpdateStrategyEnum](#page-68-4)) of a [PersistencyDataElement](#page-67-0) or a [Per](#page-71-2)[sistencyKeyValuePair](#page-71-2) is keepExisting, an existing Key-Value-Pair with the same key shall be kept in the Key-Value-Database. If no Key-Value-Pair with the same key exists, the entry to the Key-Value-Database shall be created. c*[\(RS\\_PER\\_00013,](#page-17-3)*

**[SWS\_PER\_00277]** d If the final updateStrategy (enumeration [PersistencyEle](#page-68-4)[mentLevelUpdateStrategyEnum](#page-68-4)) of a [PersistencyDataElement](#page-67-0) or a [Per](#page-71-2)[sistencyKeyValuePair](#page-71-2) is delete, an existing Key-Value-Pair with the same key shall be deleted and no entry to the Key-Value-Database shall be created. c

<span id="page-24-6"></span>**[SWS\_PER\_00278]** d If the final updateStrategy (enumeration [Persistency-](#page-67-4)[CollectionLevelUpdateStrategyEnum](#page-67-4)) of a [PersistencyKeyValueDataba](#page-71-0)[seInterface](#page-71-0) or a [PersistencyKeyValueDatabase](#page-71-1) is keepExisting, all Key-Value-Pairs in the Key-Value-Database that are not explicitly modeled as [Persisten](#page-67-0)[cyDataElement](#page-67-0) or [PersistencyKeyValuePair](#page-71-2) shall be kept. c*[\(RS\\_PER\\_00013,](#page-17-3)*

**[SWS\_PER\_00279]** d If the final updateStrategy (enumeration [Persistency-](#page-67-4)[CollectionLevelUpdateStrategyEnum](#page-67-4)) of a [PersistencyKeyValueDataba](#page-71-0)[seInterface](#page-71-0) or a [PersistencyKeyValueDatabase](#page-71-1) is delete, all Key-Value-Pairs in the Key-Value-Database that are not explicitly modeled as [Persistency-](#page-67-0)[DataElement](#page-67-0) or [PersistencyKeyValuePair](#page-71-2) shall be deleted. c*[\(RS\\_PER\\_00013,](#page-17-3)*

<span id="page-24-8"></span>**[SWS\_PER\_00280]** d When updating an Adaptive Application, the requirements for installation of File-Proxies shall apply but the final updateStrategy also needs to

<span id="page-24-9"></span>**[SWS\_PER\_00281]** d If the final updateStrategy (enumeration [PersistencyEle](#page-68-4)[mentLevelUpdateStrategyEnum](#page-68-4)) of a [PersistencyFileProxy](#page-69-0) or a [Persis-](#page-68-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[tencyFile](#page-68-2) is overwrite, the entry to the File-Proxy shall be created and even over-

<span id="page-25-3"></span>**[SWS\_PER\_00282]** d If the final updateStrategy (enumeration [PersistencyEle](#page-68-4)[mentLevelUpdateStrategyEnum](#page-68-4)) of a [PersistencyFileProxy](#page-69-0) or a [Persis](#page-68-2)[tencyFile](#page-68-2) is keepExisting, an existing entry with the same key shall be kept in the File-Proxy. If no entry with the same key exists, the entry to the File-Proxy shall be

<span id="page-25-4"></span>**[SWS\_PER\_00283]** d If the final updateStrategy (enumeration [PersistencyEle](#page-68-4)[mentLevelUpdateStrategyEnum](#page-68-4)) of a [PersistencyFileProxy](#page-69-0) or a [Persis](#page-68-2)[tencyFile](#page-68-2) is delete, an existing entry with the same key shall be deleted and no

<span id="page-25-5"></span>**[SWS\_PER\_00284]** d If the final updateStrategy (enumeration [PersistencyCol](#page-67-4)[lectionLevelUpdateStrategyEnum](#page-67-4)) of a [PersistencyFileProxyInterface](#page-70-0) or a [PersistencyFileArray](#page-69-3) is keepExisting, all entries in the File-Proxy that are not explicitly modeled as [PersistencyFileProxy](#page-69-0) or [PersistencyFile](#page-68-2) shall

<span id="page-25-6"></span>**[SWS\_PER\_00285]** d If the final updateStrategy (enumeration [PersistencyCol](#page-67-4)[lectionLevelUpdateStrategyEnum](#page-67-4)) of a [PersistencyFileProxyInterface](#page-70-0) or a [PersistencyFileArray](#page-69-3) is delete, all entries in the File-Proxy that are not explicitly modeled as [PersistencyFileProxy](#page-69-0) or [PersistencyFile](#page-68-2) shall be deleted.

<span id="page-25-7"></span>**[SWS\_PER\_00300]** d When uninstalling an Adaptive Application, Persistency shall remove all Key-Value-Databases used by this Adaptive Application

<span id="page-25-8"></span>**[SWS\_PER\_00301]** d When uninstalling an Adaptive Application, Persistency shall remove all File-Proxies and all files contained in these File-Proxies used by this Adaptive Application from the Adaptive Machine. c*[\(RS\\_PER\\_00015\)](#page-17-4)*

The Persistency cluster supports several data types for [PersistencyKeyVal](#page-71-1)[ueDatabase](#page-71-1)s, which can be used in templated functions for getting and setting the

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

entry to the File-Proxy shall be created. c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

write an existing entry with the same key. c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

created. c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

be kept. c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-25-0"></span>**7.4.5 Uninstallation of Key-Value-Databases**

from the Adaptive Machine. c*[\(RS\\_PER\\_00015\)](#page-17-4)*

<span id="page-25-2"></span>**7.5 Supported data types in KeyValueStorage**

c*[\(RS\\_PER\\_00013,](#page-17-3) [RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-25-1"></span>**7.4.6 Uninstallation of File-Proxies**

values of that database. See sections [8.1.4.6](#page-32-1) and [8.1.4.7.](#page-33-0) The following classes of

**[SWS\_PER\_00302]** d The Persistency cluster shall support all datatypes described in [\[7\]](#page-5-10) in templated functions for access to the [PersistencyKeyValueDatabase](#page-71-1). c

**[SWS\_PER\_00303]** d The Persistency cluster shall support byte arrays which contain streamed data types in templated functions for access to the [PersistencyKey-](#page-71-1)

<span id="page-26-3"></span>**[SWS\_PER\_00304]** d The Persistency cluster shall support all [Imple](#page-65-3)[mentationDataType](#page-65-3)s referred via [PersistencyKeyValueDatabaseInter](#page-71-0)[face](#page-71-0).[dataTypeForSerialization](#page-71-4) or via [PersistencyKeyValueDatabaseIn](#page-71-0)[terface](#page-71-0).[dataElement](#page-71-5) in the application design in templated functions for access to the [PersistencyKeyValueDatabase](#page-71-1). See [\[2\]](#page-5-5). c*[\(RS\\_PER\\_00001,](#page-13-0)*

The Persistency cluster supports configuration of both an upper and a lower limit

The lower limit may already be defined by the application developer using [Persis-](#page-70-1)

During deployment, the integrator may update the lower limit using [PersistencyDe](#page-68-0)[ployment](#page-68-0).[minimumSustainedSize](#page-68-5) and add an upper limit using [Persistency-](#page-68-0)

**[SWS\_PER\_00320]** d The Persistency cluster shall ensure that the space configured by [PersistencyDeployment](#page-68-0).[minimumSustainedSize](#page-68-5) is always available

One possibility to achieve this would be to initially allocate the minimum size during deployment, and never reduce the size below this value when persistent data is removed. But the implementation of the Persistency cluster is free to chose other appropriate

**[SWS\_PER\_00321]** d The Persistency cluster shall ensure that the space actually allocated by a Key-Value-Database or File-Proxy never surpasses the amount configured by [PersistencyDeployment](#page-68-0).[maximumAllowedSize](#page-68-6). c*[\(RS\\_PER\\_00010,](#page-15-1)*

This could be ensured by supervising all write accesses to persistent data. But again, the implementation of the Persistency cluster is free to chose other appropriate

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

for the Key-Value-Database or File-Proxy. c*[\(RS\\_PER\\_00010,](#page-15-1) [RS\\_PER\\_00011\)](#page-16-0)*

<span id="page-26-1"></span>data types are supported.

[ValueDatabase](#page-71-1). c*[\(RS\\_PER\\_00001\)](#page-13-0)*

<span id="page-26-0"></span>**7.6 Resource management concepts**

[tencyInterface](#page-70-1).[minimumSustainedSize](#page-70-3).

<span id="page-26-4"></span>[Deployment](#page-68-0).[maximumAllowedSize](#page-68-6).

for the resources used by a Key-Value-Database or a File-Proxy.

<span id="page-26-2"></span>*[\(RS\\_PER\\_00001\)](#page-13-0)*

*[RS\\_PER\\_00010\)](#page-15-1)*

<span id="page-26-5"></span>measures.

measures.

27 of 77

*[RS\\_PER\\_00011\)](#page-16-0)*

<span id="page-27-0"></span>**8 API specification**

divided into separate sections.

ods are defined as noexcept.

<span id="page-27-1"></span>**8.1 Key-Value Storage**

<span id="page-27-2"></span>**8.1.1 CreateKeyValueStorage**

*Kind:* function

*Scope:* namespace ara::per

*Return value:* ara::core::Result< std::unique\_ptr< Key ValueStorage > >

mind:

Storage.

defaults.

28 of 77

The API of the Persistency cluster was designed with the following paradigms in the

• The API of the key value storage and the file access should be as similar as possible. This leads to the decision that files are called "'keys"' on the top level.

• The API to access files is modeled relatively close to the POSIX API for accessing

Still, the APIs for accessing files and databases are completely separate, and therefore

<span id="page-27-3"></span>**[SWS\_PER\_00002]** d All specified classes within the Persistency specification shall

The ara::per API is based heavily on the ara::core types defined in [\[8\]](#page-5-11). ara::core::Result is used wherever possible, and because of this, most meth-

This section lists all functions and classes that are required to operate a Key-Value

The following functions are used to get access to a Key-Value Storage database, to recover as much as possible after it was corrupted, and to reset it to the deployed

<span id="page-27-4"></span>**[SWS\_PER\_00052]** d The function ara::per::CreateKeyValueStorage is defined in Table [8.1.](#page-27-5) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Syntax:* ara::core::Result<std::unique\_ptr<KeyValueStorage> > CreateKeyValue Storage (ara::core::StringView database) noexcept;

*Parameters (in):* database The shortName of a PortPrototype typed by a

5

— AUTOSAR CONFIDENTIAL —

PersistencyKeyValueDatabaseInterface.

in PerErrc.

A Result, containing an instance of KeyValue Storage, or one of the errors defined for Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-27-5"></span>*Symbol:* ara::per::CreateKeyValueStorage(ara::core::StringView database)

files. This applies especially to the BasicOperations class.

reside within the C++ namespace ara::per. c*[\(RS\\_AP\\_00115\)](#page-6-5)*

4

**Table 8.1: function ara::per::CreateKeyValueStorage**

<span id="page-28-2"></span>**[SWS\_PER\_00333]** d The function ara::per::RecoverKeyValueStorage is defined in Table [8.2.](#page-28-4) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Syntax:* ara::core::Result<void> RecoverKeyValueStorage (ara::core::StringView

PersistencyKeyValueDatabaseInterface.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* database The shortName of a PortPrototype typed by a

ResourceBusyError when the database is currently open.

**Table 8.2: function ara::per::RecoverKeyValueStorage**

<span id="page-28-3"></span>**[SWS\_PER\_00334]** d The function ara::per::ResetKeyValueStorage is defined in Table [8.3.](#page-29-5) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

This method allows to recover a database when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of all keys. After recovery, keys might show outdated

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-28-4"></span>*Symbol:* ara::per::RecoverKeyValueStorage(ara::core::StringView database)

database) noexcept;

or initial value, or might be lost.

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Recover an instance of KeyValueStorage.

*Description:* Creates an instance of KeyValueStorage which configures the storage location.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-28-0"></span>**8.1.2 RecoverKeyValueStorage**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-28-1"></span>**8.1.3 ResetKeyValueStorage**

29 of 77

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

PersistencyKeyValueDatabaseInterface.

the errors defined for Persistency in PerErrc.

<span id="page-29-5"></span>*Symbol:* ara::per::ResetKeyValueStorage(ara::core::StringView database)

database) noexcept;

*Description:* Reset an instance of KeyValueStorage to the initial state.

the database is currently open.

<span id="page-29-3"></span>age is accessed, the application will see the last saved state.

*Description:* Interface to the common key-value storage functions. .

*Header file:* #include "ara/per/key\_value\_storage.h"

*Syntax:* ara::core::Result<void> ResetKeyValueStorage (ara::core::StringView

*Parameters (in):* database The shortName of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

**Table 8.3: function ara::per::ResetKeyValueStorage**

This section shows the methods available for a KeyValueStorage object obtained

**[SWS\_PER\_00331]** d Operations that modify a KeyValueStorage shall only be executed temporarily, such that following operations are aware of the change. The actual storage shall only be updated when SyncToStorage is called. c*[\(RS\\_PER\\_00003\)](#page-14-0)*

Therefore, if the KeyValueStorage is just destructed (also implicitly when the Process terminates), the storage is not updated, and the next time the KeyValueStor-

**[SWS\_PER\_00339]** d The class ara::per::KeyValueStorage is defined in Table [8.4.](#page-29-6) c

**Table 8.4: class ara::per::KeyValueStorage**

<span id="page-29-2"></span>**[SWS\_PER\_00322]** d The function ara::per::KeyValueStorage::KeyValueStorage is defined in Table [8.5.](#page-30-4) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00129,](#page-11-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

This method allows to reset a database to the initial state, containing only keys which were deployed from the manifest, with their initial values. It will fail with a kResourceBusyError when

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-29-0"></span>**8.1.4 KeyValueStorage class**

*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00122\)](#page-10-1)*

*Syntax:* class KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-29-1"></span>**8.1.4.1 KeyValueStorage::KeyValueStorage**

<span id="page-29-6"></span>*Kind:* class *Base class:* None

*[RS\\_AP\\_00132\)](#page-12-0)*

30 of 77

<span id="page-29-4"></span>from a call to [8.1.1.](#page-27-2)

*Scope:* namespace ara::per

<span id="page-30-4"></span>*Symbol:* ara::per::KeyValueStorage::KeyValueStorage(KeyValueStorage &&kvs)

*Syntax:* KeyValueStorage (KeyValueStorage &&kvs) noexcept;

<span id="page-30-5"></span>*Symbol:* ara::per::KeyValueStorage::KeyValueStorage(const KeyValueStorage &)

*Syntax:* KeyValueStorage (const KeyValueStorage &)=delete;

*Description:* The copy constructor for KeyValueStorage shall not be used.

<span id="page-30-6"></span>*Symbol:* ara::per::KeyValueStorage::operator=(KeyValueStorage &&kvs)

*Syntax:* KeyValueStorage& operator= (KeyValueStorage &&kvs) noexcept; *Parameters (in):* kvs The KeyValueStorage object to be moved. *Return value:* KeyValueStorage & The moved KeyValueStorage object.

*Parameters (in):* kvs The KeyValueStorage object to be moved.

**Table 8.5: function ara::per::KeyValueStorage::KeyValueStorage**

<span id="page-30-3"></span>**[SWS\_PER\_00324]** d The function ara::per::KeyValueStorage::KeyValueStorage is de-

**Table 8.6: function ara::per::KeyValueStorage::KeyValueStorage**

<span id="page-30-1"></span>**[SWS\_PER\_00323]** d The function ara::per::KeyValueStorage::operator= is defined in Table [8.7.](#page-30-6) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

**Table 8.7: function ara::per::KeyValueStorage::operator=**

<span id="page-30-2"></span>**[SWS\_PER\_00325]** d The function ara::per::KeyValueStorage::operator= is defined in

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-12-0)*

31 of 77

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Move constructor for KeyValueStorage.

fined in Table [8.6.](#page-30-5) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00120\)](#page-8-0)*

*Scope:* class ara::per::KeyValueStorage

<span id="page-30-0"></span>**8.1.4.2 KeyValueStorage::operator=**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Description:* Move assignment operator for KeyValueStorage.

Table [8.8.](#page-31-4) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120\)](#page-8-0)*

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-31-4"></span>*Symbol:* ara::per::KeyValueStorage::operator=(const KeyValueStorage &)

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

*Syntax:* KeyValueStorage& operator= (const KeyValueStorage &)=delete;

**Table 8.8: function ara::per::KeyValueStorage::operator=**

<span id="page-31-3"></span>**[SWS\_PER\_00050]** d The function ara::per::KeyValueStorage::~KeyValueStorage is defined in Table [8.9.](#page-31-5) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00129,](#page-11-1)*

**Table 8.9: function ara::per::KeyValueStorage::~KeyValueStorage**

<span id="page-31-2"></span>**[SWS\_PER\_00042]** d The function ara::per::KeyValueStorage::GetAllKeys is defined in Table [8.10.](#page-31-6) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00127,](#page-10-0)*

*Syntax:* ara::core::Vector<ara::core::String> GetAllKeys () const noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* ara::core::Vector< ara::core::String > A list of available keys.

*Kind:* function

*[RS\\_AP\\_00132,](#page-12-0) [RS\\_AP\\_00134\)](#page-13-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Thread Safety:* no

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-31-0"></span>**8.1.4.3 KeyValueStorage::~KeyValueStorage**

<span id="page-31-5"></span>*Symbol:* ara::per::KeyValueStorage::~KeyValueStorage()

*Scope:* class ara::per::KeyValueStorage *Syntax:* ~KeyValueStorage () noexcept;

<span id="page-31-1"></span>**8.1.4.4 KeyValueStorage::GetAllKeys**

*[RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

32 of 77

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Destructor for KeyValueStorage.

<span id="page-31-6"></span>*Symbol:* ara::per::KeyValueStorage::GetAllKeys()

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* class ara::per::KeyValueStorage

4

**Table 8.10: function ara::per::KeyValueStorage::GetAllKeys**

<span id="page-32-2"></span>**[SWS\_PER\_00043]** d The function ara::per::KeyValueStorage::HasKey is defined in Table [8.11.](#page-32-4) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

*Return value:* bool True if the key could be located, false otherwise.

**Table 8.11: function ara::per::KeyValueStorage::HasKey**

<span id="page-32-3"></span>**[SWS\_PER\_00044]** d The function ara::per::KeyValueStorage::GetValue is defined in Table [8.12.](#page-32-5) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

ara::core::Result<void> GetValue (ara::core::StringView key, T &value)

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

5

— AUTOSAR CONFIDENTIAL —

<span id="page-32-5"></span>*Symbol:* ara::per::KeyValueStorage::GetValue(ara::core::StringView key, T &value)

*Description:* Returns a list of all currently available keys of the KeyValueStorage.

<span id="page-32-4"></span>*Symbol:* ara::per::KeyValueStorage::HasKey(ara::core::StringView key)

*Syntax:* bool HasKey (ara::core::StringView key) const noexcept; *Parameters (in):* key The key that shall be checked.

A list of available keys.

<span id="page-32-0"></span>**8.1.4.5 KeyValueStorage::HasKey**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Checks if a key exists in the KeyValueStorage.

<span id="page-32-1"></span>**8.1.4.6 KeyValueStorage::GetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

const noexcept;

*Parameters (in):* key The key to look up. *Parameters (out):* value The retrieved value.

*[RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

containing one of the errors defined for Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

4

**Table 8.12: function ara::per::KeyValueStorage::GetValue**

<span id="page-33-2"></span>**[SWS\_PER\_00332]** d The function ara::per::KeyValueStorage::GetValue is defined in Table [8.13.](#page-33-3) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result, being either the retrieved value or

This method may be useful to avoid superfluous instantiation of complex types.

ara::core::Result<T> GetValue (ara::core::StringView key) const

in PerErrc.

ara::core::Result<void> SetValue (ara::core::StringView key, const T

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-33-0"></span>**8.1.4.7 KeyValueStorage::SetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

&value) noexcept;

*Kind:* function

34 of 77

*Description:* Returns the value assigned to a key of the KeyValueStorage.

<span id="page-33-3"></span>*Symbol:* ara::per::KeyValueStorage::GetValue(ara::core::StringView key)

*Parameters (in):* key The key to look up.

*Description:* Returns the value assigned to a key of the KeyValueStorage.

This method is mainly useful for primitive types.

**Table 8.13: function ara::per::KeyValueStorage::GetValue**

<span id="page-33-1"></span>**[SWS\_PER\_00046]** d The function ara::per::KeyValueStorage::SetValue is defined in Table [8.14.](#page-33-4) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-33-4"></span>*Symbol:* ara::per::KeyValueStorage::SetValue(ara::core::StringView key, const T &value)

*Template param:* T The type of the value that shall be set.

5

— AUTOSAR CONFIDENTIAL —

errors defined for Persistency in PerErrc.

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

4

**Table 8.14: function ara::per::KeyValueStorage::SetValue**

<span id="page-34-2"></span>**[SWS\_PER\_00047]** d The function ara::per::KeyValueStorage::RemoveKey is defined in Table [8.15.](#page-34-4) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Syntax:* ara::core::Result<void> RemoveKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

**Table 8.15: function ara::per::KeyValueStorage::RemoveKey**

<span id="page-34-3"></span>**[SWS\_PER\_00048]** d The function ara::per::KeyValueStorage::RemoveAllKeys is defined in Table [8.16.](#page-35-2) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0)*

— AUTOSAR CONFIDENTIAL —

*[RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-34-4"></span>*Symbol:* ara::per::KeyValueStorage::RemoveKey(ara::core::StringView key)

*Parameters (in):* key The key to be removed.

*Description:* Removes a key and the associated value from the KeyValueStorage.

value The value to store. *Return value:* ara::core::Result< void > A Result, being empty or containing one of the

*Parameters (in):* key The key to assign the value to.

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

35 of 77

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Stores a key in the KeyValueStorage.

<span id="page-34-0"></span>**8.1.4.8 KeyValueStorage::RemoveKey**

*Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-34-1"></span>**8.1.4.9 KeyValueStorage::RemoveAllKeys**

errors defined for Persistency in PerErrc.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-35-2"></span>*Symbol:* ara::per::KeyValueStorage::RemoveAllKeys()

*Syntax:* ara::core::Result<void> RemoveAllKeys () noexcept;

*Description:* Removes all keys and associated values from the KeyValueStorage.

*[RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Syntax:* ara::core::Result<void> SyncToStorage () const noexcept;

*Description:* Triggers flushing of key-value pairs to the physical storage of the KeyValueStorage.

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

**Table 8.16: function ara::per::KeyValueStorage::RemoveAllKeys**

<span id="page-35-1"></span>**[SWS\_PER\_00049]** d The function ara::per::KeyValueStorage::SyncToStorage is defined in Table [8.17.](#page-35-3) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

**Table 8.17: function ara::per::KeyValueStorage::SyncToStorage**

— AUTOSAR CONFIDENTIAL —

A Result, being empty or containing one of the errors defined for Persistency in PerErrc.

A Result, being either empty or containing one of the errors defined for Persistency in PerErrc.

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-35-0"></span>**8.1.4.10 KeyValueStorage::SyncToStorage**

<span id="page-35-3"></span>*Symbol:* ara::per::KeyValueStorage::SyncToStorage()

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-36-0"></span>**8.2 FileProxy**

*[RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-36-2"></span>**8.2.2 RecoverFileProxy**

*Kind:* function

*Scope:* namespace ara::per

*[RS\\_AP\\_00132\)](#page-12-0)*

37 of 77

*Scope:* namespace ara::per

*Return value:* ara::core::Result< std::unique\_ptr< File

ProxyAccessorFactory > >

<span id="page-36-6"></span>*Symbol:* ara::per::RecoverFileProxy(ara::core::StringView proxy)

noexcept;

*Description:* Creates a factory to create objects to read and write persistent memory.

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

<span id="page-36-1"></span>**8.2.1 CreateFileAccessorFactory**

This section lists all functions and classes that are required to operate a File Proxy.

possible after it was corrupted, and to reset it to the deployed defaults.

<span id="page-36-5"></span>*Symbol:* ara::per::CreateFileAccessorFactory(ara::core::StringView proxy)

The following functions are used to get access to a File Proxy, to recover as much as

<span id="page-36-3"></span>**[SWS\_PER\_00116]** d The function ara::per::CreateFileAccessorFactory is defined in Table [8.18.](#page-36-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1)*

*Syntax:* ara::core::Result<std::unique\_ptr<FileProxyAccessorFactory> > Create

**Table 8.18: function ara::per::CreateFileAccessorFactory**

<span id="page-36-4"></span>**[SWS\_PER\_00335]** d The function ara::per::RecoverFileProxy is defined in Table [8.19.](#page-36-6) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1)*

*Syntax:* ara::core::Result<void> RecoverFileProxy (ara::core::StringView proxy)

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* proxy The shortName of a PortPrototype typed by a

FileAccessorFactory (ara::core::StringView proxy) noexcept;

PersistencyFileProxyInterface.

Persistency in PerErrc.

A Result, containing an instance of FileProxy AccessorFactory, or one of the errors defined for

Document ID 858: AUTOSAR\_SWS\_Persistency

PersistencyFileProxyInterface.

PersistencyFileProxyInterface.

This method allows to reset a file-proxy to the initial state, containing only the files which were deployed from the manifest, with their initial content. It will fail with a kResourceBusyError when

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

This method allows to recover a file-proxy when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of all files. After recovery, files might show outdated or

the errors defined for Persistency in PerErrc.

4 *Parameters (in):* proxy The shortName of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

ResourceBusyError when the file-proxy is currently open.

**Table 8.19: function ara::per::RecoverFileProxy**

<span id="page-37-2"></span>**[SWS\_PER\_00336]** d The function ara::per::ResetFileProxy is defined in Table [8.20.](#page-37-3) c *[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Syntax:* ara::core::Result<void> ResetFileProxy (ara::core::StringView proxy)

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

**Table 8.20: function ara::per::ResetFileProxy**

The following functions can be used by the application when accessing [8.2.7.10,](#page-46-0) [8.2.7.11,](#page-46-1) and [8.2.7.9](#page-45-0) to combine the values of BasicOperations::OpenMode.

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* proxy The shortName of a PortPrototype typed by a

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-37-0"></span>**8.2.3 ResetFileProxy**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

38 of 77

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Recover the whole file proxy, including all files.

initial content, or might be lost.

<span id="page-37-3"></span>*Symbol:* ara::per::ResetFileProxy(ara::core::StringView proxy)

noexcept;

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Reset the whole file proxy, including all files.

<span id="page-37-1"></span>**8.2.4 Helper functions for BasicOperations class**

the file-proxy is currently open.

<span id="page-38-0"></span>**8.2.4.1 operator| for BasicOperations::OpenMode**

&right)

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-38-1"></span>**8.2.4.2 operator& for BasicOperations::OpenMode**

const &right)

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Intersect two OpenMode modifiers into one.

<span id="page-38-2"></span>**8.2.5 Helper functions for ReadAccessor class**

<span id="page-38-5"></span>*Kind:* function

*Thread Safety:* no

*Kind:* function

*Thread Safety:* no

object.

39 of 77

*Scope:* namespace ara::per

*Scope:* namespace ara::per

<span id="page-38-3"></span>**[SWS\_PER\_00144]** d The function ara::per::operator| is defined in Table [8.21.](#page-38-5) c *[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121\)](#page-9-0) Symbol:* ara::per::operator|(BasicOperations::OpenMode const &left, BasicOperations::OpenMode const

*Syntax:* BasicOperations::OpenMode operator| (BasicOperations::OpenMode const &left, BasicOperations::OpenMode const &right);

right Second OpenMode modifiers.

**Table 8.21: function ara::per::operator|**

<span id="page-38-4"></span>**[SWS\_PER\_00145]** d The function ara::per::operator& is defined in Table [8.22.](#page-38-6) c *[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121\)](#page-9-0)*

<span id="page-38-6"></span>*Symbol:* ara::per::operator&(BasicOperations::OpenMode const &left, BasicOperations::OpenMode

*Syntax:* BasicOperations::OpenMode operator& (BasicOperations::OpenMode const &left, BasicOperations::OpenMode const &right);

*Return value:* BasicOperations::OpenMode returns Intersected OpenMode modifiers.

right Second OpenMode modifiers,

**Table 8.22: function ara::per::operator&**

The following functions can be used by the application to work with a ReadAccessor

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* left First OpenMode modifiers.

*Parameters (in):* left First OpenMode modifiers.

*Description:* Merges two OpenMode modifiers into one. BasicOperations class.

*Return value:* BasicOperations::OpenMode returns Merged OpenMode modifiers.

<span id="page-39-4"></span>**[SWS\_PER\_00161]** d The function ara::per::getline is defined in Table [8.23.](#page-39-5) c *[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

<span id="page-39-5"></span>*Symbol:* ara::per::getline(ReadAccessor &ra, ara::core::String &string, char const delim= '\n')

char const delim= '\n') noexcept; *Parameters (in):* ra The ReadAccessor object to read from.

*Return value:* ReadAccessor & The ReadAccessor object.

*Parameters (out):* string A string where the line will be stored.

*Syntax:* ReadAccessor& getline (ReadAccessor &ra, ara::core::String &string,

*Description:* Reads a complete line from a ReadAccessor into a sting, advancing the current position.

**Table 8.23: function ara::per::getline**

The following functions can be used by the application within a WriteAccessor

<span id="page-39-3"></span>**[SWS\_PER\_00127]** d The function ara::per::endl is defined in Table [8.24.](#page-39-6) c *[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

**Table 8.24: function ara::per::endl**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ReadWriteAccessor& endl (ReadWriteAccessor &rwa) noexcept; *Parameters (in):* rwa The ReadWriteAccessor object. *Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

delim The character that is used as delimiter.

<span id="page-39-0"></span>**8.2.5.1 getline**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

stream.

40 of 77

<span id="page-39-2"></span>**8.2.6.1 endl**

*[RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Scope:* namespace ara::per

*Scope:* namespace ara::per

*[RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-39-1"></span>**8.2.6 Helper functions for WriteAccessor class**

<span id="page-39-6"></span>*Symbol:* ara::per::endl(ReadWriteAccessor &rwa)

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes a newline to the file and calls flush().

<span id="page-40-3"></span>**[SWS\_PER\_00128]** d The function ara::per::flush is defined in Table [8.25.](#page-40-6) c *[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

**Table 8.25: function ara::per::flush**

This section shows the methods available for a FileProxyAccessorFactory object

**[SWS\_PER\_00340]** d The class ara::per::FileProxyAccessorFactory is defined in Table

*Description:* The FileProxyAccessorFactory creates objects to read or write memory blocks. Which block is

**Table 8.26: class ara::per::FileProxyAccessorFactory**

<span id="page-40-4"></span>**[SWS\_PER\_00326]** d The function ara::per::FileProxyAccessorFactory::FileProxy AccessorFactory is defined in Table [8.27.](#page-41-4) c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00120,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

going to be read or written is specified by a key.

<span id="page-40-2"></span>**8.2.7.1 FileProxyAccessorFactory::FileProxyAccessorFactory**

*Syntax:* ReadWriteAccessor& flush (ReadWriteAccessor &rwa) noexcept; *Parameters (in):* rwa The ReadWriteAccessor object. *Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

<span id="page-40-0"></span>**8.2.6.2 flush**

*[RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-40-5"></span>obtained from a call to [8.2.1.](#page-36-1)

<span id="page-40-7"></span>*Kind:* class *Base class:* None

41 of 77

*Scope:* namespace ara::per

*Description:* Calls flush() on the file.

<span id="page-40-1"></span>**8.2.7 FileProxyAccessorFactory class**

[8.26.](#page-40-7) c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00122\)](#page-10-1)*

*Syntax:* class FileProxyAccessorFactory *Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-40-6"></span>*Symbol:* ara::per::flush(ReadWriteAccessor &rwa)

*Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-41-4"></span>*Symbol:* ara::per::FileProxyAccessorFactory::FileProxyAccessorFactory(FileProxyAccessorFactory

*Syntax:* FileProxyAccessorFactory (FileProxyAccessorFactory &&fp) noexcept; *Parameters (in):* fp The FileProxyAccessorFactory object to be moved.

**Table 8.27: function ara::per::FileProxyAccessorFactory::FileProxyAccessorFactory**

<span id="page-41-3"></span>**[SWS\_PER\_00328]** d The function ara::per::FileProxyAccessorFactory::FileProxyAc-

<span id="page-41-5"></span>*Symbol:* ara::per::FileProxyAccessorFactory::FileProxyAccessorFactory(const FileProxyAccessor

*Syntax:* FileProxyAccessorFactory (const FileProxyAccessorFactory &)=delete;

**Table 8.28: function ara::per::FileProxyAccessorFactory::FileProxyAccessorFactory**

<span id="page-41-1"></span>**[SWS\_PER\_00327]** d The function ara::per::FileProxyAccessorFactory::operator= is defined in Table [8.29.](#page-41-6) c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Syntax:* FileProxyAccessorFactory& operator= (FileProxyAccessorFactory &&fp)

*Parameters (in):* fp The FileProxyAccessorFactory object to be moved. *Return value:* FileProxyAccessorFactory & The moved FileProxyAccessorFactory object.

**Table 8.29: function ara::per::FileProxyAccessorFactory::operator=**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-41-6"></span>*Symbol:* ara::per::FileProxyAccessorFactory::operator=(FileProxyAccessorFactory &&fp)

cessorFactory is defined in Table [8.28.](#page-41-5) c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00120\)](#page-8-0)*

*Description:* The copy constructor for FileProxyAccessorFactory shall not be used.

&&fp)

*Scope:* class ara::per::FileProxyAccessorFactory

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Move constructor for FileProxyAccessorFactory.

Factory &)

*Scope:* class ara::per::FileProxyAccessorFactory

<span id="page-41-0"></span>**8.2.7.2 FileProxyAccessorFactory::operator=**

*Scope:* class ara::per::FileProxyAccessorFactory

noexcept;

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

<span id="page-41-2"></span>*Description:* Move assignment operator for FileProxyAccessorFactory.

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

42 of 77

*Thread Safety:* no

**[SWS\_PER\_00329]** d The function ara::per::FileProxyAccessorFactory::operator= is

*Syntax:* FileProxyAccessorFactory& operator= (const FileProxyAccessorFactory

**Table 8.30: function ara::per::FileProxyAccessorFactory::operator=**

<span id="page-42-3"></span>**[SWS\_PER\_00330]** d The function ara::per::FileProxyAccessorFactory::~FileProxy AccessorFactory is defined in Table [8.31.](#page-42-5) c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00120,](#page-8-0)*

**Table 8.31: function ara::per::FileProxyAccessorFactory::~FileProxyAccessorFactory**

<span id="page-42-2"></span>**[SWS\_PER\_00110]** d The function ara::per::FileProxyAccessorFactory::GetAllKeys is defined in Table [8.32.](#page-42-6) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0)*

*Syntax:* ara::core::Vector<ara::core::String> GetAllKeys () const noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-42-4"></span>defined in Table [8.30.](#page-42-4) c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120\)](#page-8-0) Symbol:* ara::per::FileProxyAccessorFactory::operator=(const FileProxyAccessorFactory &)

*Description:* The copy assignment operator for FileProxyAccessorFactory shall not be used.

<span id="page-42-0"></span>**8.2.7.3 FileProxyAccessorFactory::~FileProxyAccessorFactory**

<span id="page-42-5"></span>*Symbol:* ara::per::FileProxyAccessorFactory::~FileProxyAccessorFactory()

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

43 of 77

*Thread Safety:* no

*Scope:* class ara::per::FileProxyAccessorFactory

&)=delete;

*[RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132,](#page-12-0) [RS\\_AP\\_00134\)](#page-13-1)*

*Scope:* class ara::per::FileProxyAccessorFactory

*Syntax:* ~FileProxyAccessorFactory () noexcept;

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Destructor for FileProxyAccessorFactory.

<span id="page-42-1"></span>**8.2.7.4 FileProxyAccessorFactory::GetAllKeys**

<span id="page-42-6"></span>*Symbol:* ara::per::FileProxyAccessorFactory::GetAllKeys()

*Scope:* class ara::per::FileProxyAccessorFactory

*[RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Return value:* ara::core::Vector< ara::core::String > A list of availables files.

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

4

**Table 8.32: function ara::per::FileProxyAccessorFactory::GetAllKeys**

<span id="page-43-2"></span>**[SWS\_PER\_00111]** d The function ara::per::FileProxyAccessorFactory::DeleteKey is defined in Table [8.33.](#page-43-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1)*

<span id="page-43-4"></span>*Symbol:* ara::per::FileProxyAccessorFactory::DeleteKey(ara::core::StringView key)

*Parameters (in):* key The identifier of the file.

*[RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-43-5"></span>*Symbol:* ara::per::FileProxyAccessorFactory::HasKey(ara::core::StringView key)

*Syntax:* bool HasKey (ara::core::StringView key) noexcept;

*Syntax:* ara::core::Result<void> DeleteKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

**Table 8.33: function ara::per::FileProxyAccessorFactory::DeleteKey**

<span id="page-43-3"></span>**[SWS\_PER\_00112]** d The function ara::per::FileProxyAccessorFactory::HasKey is defined in Table [8.34.](#page-43-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0)*

5

— AUTOSAR CONFIDENTIAL —

This operation will fail with a kResourceBusyError when the file is currently open.

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

44 of 77

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Returns a list of available files within this proxy. A list of availables files.

<span id="page-43-0"></span>**8.2.7.5 FileProxyAccessorFactory::DeleteKey**

*Scope:* class ara::per::FileProxyAccessorFactory

noexcept;

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

*Description:* Deletes a file from this proxy.

<span id="page-43-1"></span>**8.2.7.6 FileProxyAccessorFactory::HasKey**

*Scope:* class ara::per::FileProxyAccessorFactory

4

**Table 8.34: function ara::per::FileProxyAccessorFactory::HasKey**

<span id="page-44-2"></span>**[SWS\_PER\_00337]** d The function ara::per::FileProxyAccessorFactory::RecoverKey is defined in Table [8.35.](#page-44-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1)*

<span id="page-44-4"></span>*Symbol:* ara::per::FileProxyAccessorFactory::RecoverKey(ara::core::StringView key)

*Parameters (in):* key The identifier of the file.

or initial content, or might be lost.

*Syntax:* ara::core::Result<void> RecoverKey (ara::core::StringView key)

ResourceBusyError when the file is currently open.

**Table 8.35: function ara::per::FileProxyAccessorFactory::RecoverKey**

<span id="page-44-3"></span>**[SWS\_PER\_00338]** d The function ara::per::FileProxyAccessorFactory::ResetKey is defined in Table [8.36.](#page-45-2) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1)*

— AUTOSAR CONFIDENTIAL —

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

This method allows to recover a single file when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of the file. After recovery, the file might show outdated

*Parameters (in):* key Identifier of the file.

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

*Description:* Queries if a file is available in this proxy.

<span id="page-44-0"></span>**8.2.7.7 FileProxyAccessorFactory::RecoverKey**

*Scope:* class ara::per::FileProxyAccessorFactory

noexcept;

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

<span id="page-44-1"></span>**8.2.7.8 FileProxyAccessorFactory::ResetKey**

*Description:* Recovers a file of this proxy.

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-12-0)*

*[RS\\_AP\\_00132\)](#page-12-0)*

45 of 77

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Return value:* bool True if the file exists, false otherwise

errors defined for Persistency in PerErrc.

<span id="page-45-2"></span>*Symbol:* ara::per::FileProxyAccessorFactory::ResetKey(ara::core::StringView key)

does not define an initial content for the file.

*Parameters (in):* key The identifier of the file.

*Syntax:* ara::core::Result<void> ResetKey (ara::core::StringView key) noexcept;

**Table 8.36: function ara::per::FileProxyAccessorFactory::ResetKey**

<span id="page-45-1"></span>**[SWS\_PER\_00113]** d The function ara::per::FileProxyAccessorFactory::CreateRWAccess is defined in Table [8.37.](#page-45-3) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128,](#page-11-0)*

Operations::OpenMode const mode=BasicOperations::OpenMode::kOut|Basic

(ara::core::StringView key, BasicOperations::OpenMode const mode=Basic Operations::OpenMode::kOut|BasicOperations::OpenMode::kIn) noexcept; key Identifier of the file. May correspond to the

Persistency in PerErrc.

mode Mode with which the file shall be opened.

file is created in the proxy shall be reported using a failbit similarly to std::fstream. Such an error could occur when the number of files would afterwards exceed PersistencyFileProxy

PersistencyFile.fileName of a configured file.

A Result, containing an instance of ReadWrite Accessor, or one of the errors defined for

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-45-3"></span>*Symbol:* ara::per::FileProxyAccessorFactory::CreateRWAccess(ara::core::StringView key, Basic

*Syntax:* ara::core::Result<std::unique\_ptr<ReadWriteAccessor> > CreateRWAccess

*Description:* Creates an accessor for reading and writing a file of the proxy. An error that occurs when a new

**Table 8.37: function ara::per::FileProxyAccessorFactory::CreateRWAccess**

— AUTOSAR CONFIDENTIAL —

This method allows to reset a single file to its initial content. It will fail with a kResourceBusy Error when the file is currently open, and with a kInitValueNotAvailableError when deployment

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Parameters (in):*

46 of 77

*Scope:* class ara::per::FileProxyAccessorFactory

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Resets a file of this proxy to its initial content.

<span id="page-45-0"></span>**8.2.7.9 FileProxyAccessorFactory::CreateRWAccess**

Operations::OpenMode::kIn)

ReadWriteAccessor > >

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

Interface.maxNumberOfFiles.

*Scope:* class ara::per::FileProxyAccessorFactory

*Return value:* ara::core::Result< std::unique\_ptr<

<span id="page-46-0"></span>**8.2.7.10 FileProxyAccessorFactory::CreateReadAccess**

*[RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Scope:* class ara::per::FileProxyAccessorFactory

*Return value:* ara::core::Result< std::unique\_ptr<

ReadAccessor > >

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h" *Description:* Creates an accessor for reading a file of the proxy.

<span id="page-46-1"></span>**8.2.7.11 FileProxyAccessorFactory::CreateWriteAccess**

*[RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Scope:* class ara::per::FileProxyAccessorFactory

*Return value:* ara::core::Result< std::unique\_ptr<

ReadWriteAccessor > >

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Parameters (in):*

47 of 77

*Parameters (in):*

<span id="page-46-2"></span>**[SWS\_PER\_00114]** d The function ara::per::FileProxyAccessorFactory::Create ReadAccess is defined in Table [8.38.](#page-46-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0)*

<span id="page-46-4"></span>*Symbol:* ara::per::FileProxyAccessorFactory::CreateReadAccess(ara::core::StringView key, Basic

*Syntax:* ara::core::Result<std::unique\_ptr<ReadAccessor> > CreateReadAccess

**Table 8.38: function ara::per::FileProxyAccessorFactory::CreateReadAccess**

<span id="page-46-3"></span>**[SWS\_PER\_00115]** d The function ara::per::FileProxyAccessorFactory::Create WriteAccess is defined in Table [8.39.](#page-46-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_PER\\_00010,](#page-15-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0)*

<span id="page-46-5"></span>*Symbol:* ara::per::FileProxyAccessorFactory::CreateWriteAccess(ara::core::StringView key, Basic

*Syntax:* ara::core::Result<std::unique\_ptr<ReadWriteAccessor> > CreateWrite

mode=BasicOperations::OpenMode::kOut) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Operations::OpenMode const mode=BasicOperations::OpenMode::kOut)

Access (ara::core::StringView key, BasicOperations::OpenMode const

key Identifier of the file. May correspond to the

mode Mode with which the file shall be opened.

Operations::OpenMode::kIn) noexcept;

Operations::OpenMode const mode=BasicOperations::OpenMode::kIn)

(ara::core::StringView key, BasicOperations::OpenMode const mode=Basic

PersistencyFile.fileName of a configured file.

PersistencyFile.fileName of a configured file.

A Result, containing an instance of ReadWrite Accessor, or one of the errors defined for

Document ID 858: AUTOSAR\_SWS\_Persistency

Persistency in PerErrc.

A Result, containing an instance of ReadAccessor, or one of the errors defined for Persistency in Per

key Identifier of the file. May correspond to the

mode Mode with which the file shall be opened.

Errc.

4

**Table 8.39: function ara::per::FileProxyAccessorFactory::CreateWriteAccess**

This section shows the types that are used by the classes [8.2.9,](#page-48-1) [8.2.10,](#page-56-0) and [8.2.11.](#page-58-1)

<span id="page-47-3"></span>**[SWS\_PER\_00180]** d The type alias ara::per::int\_type is defined in Table [8.40.](#page-47-5) c

*Description:* Value read from a file, used in file-proxy operations similarly to std::char\_traits::int\_type.

**Table 8.40: type alias ara::per::int\_type**

<span id="page-47-4"></span>**[SWS\_PER\_00181]** d The type alias ara::per::pos\_type is defined in Table [8.41.](#page-47-6) c

*Description:* Position in a file, used in file-proxy operations similarly to std::char\_traits::pos\_type.

**Table 8.41: type alias ara::per::pos\_type**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

They correspond to the std::char\_traits types of the same name.

created in the proxy shall be reported using a failbit similarly to std::fstream. Such an error could occur when the number of files would afterwards exceed PersistencyFileProxy

*Description:* Creates an accessor for writing a file of the proxy. An error that occurs when a new file is

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-47-0"></span>**8.2.8 Char Traits Wrapper**

*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00122\)](#page-10-1)*

*Scope:* namespace ara::per

*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00122\)](#page-10-1)*

*Scope:* namespace ara::per

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

*Syntax:* using ara::per::pos\_type = \_\_implementation\_specific\_\_;

<span id="page-47-6"></span>*Kind:* type alias

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

*Syntax:* using ara::per::int\_type = \_\_implementation\_specific\_\_;

<span id="page-47-5"></span>*Kind:* type alias

<span id="page-47-1"></span>**8.2.8.1 int\_type**

<span id="page-47-2"></span>**8.2.8.2 pos\_type**

48 of 77

*Header file:* #include "ara/per/file\_proxy\_accessor\_factory.h"

Interface.maxNumberOfFiles.

<span id="page-48-4"></span>**[SWS\_PER\_00182]** d The type alias ara::per::off\_type is defined in Table [8.42.](#page-48-6) c

**Table 8.42: type alias ara::per::off\_type**

This section shows the types and methods defined by the BasicOperations class that are used by the classes [8.2.10](#page-56-0) and [8.2.11.](#page-58-1) They correspond roughly to the types

<span id="page-48-5"></span>**[SWS\_PER\_00341]** d The class ara::per::BasicOperations is defined in Table [8.43.](#page-48-7) c

*Description:* The basic operations have to be supported by all accessor interfaces. It contains seeking and

**Table 8.43: class ara::per::BasicOperations**

<span id="page-48-3"></span>**[SWS\_PER\_00344]** d The function ara::per::BasicOperations::BasicOperations is defined in Table [8.44.](#page-48-8) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

<span id="page-48-8"></span>*Symbol:* ara::per::BasicOperations::BasicOperations(BasicOperations &&kvs)

*Syntax:* BasicOperations (BasicOperations &&kvs) noexcept;

*Parameters (in):* kvs The BasicOperations object to be moved.

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Offset in a file, used in file-proxy operations similarly to std::char\_traits::off\_type.

<span id="page-48-0"></span>**8.2.8.3 off\_type**

*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00122\)](#page-10-1)*

*Scope:* namespace ara::per

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

and methods provided by std::iostream.

*Syntax:* class BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-48-2"></span>**8.2.9.1 BasicOperations::BasicOperations**

*Scope:* class ara::per::BasicOperations

*[RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

49 of 77

error checking.

*Syntax:* using ara::per::off\_type = \_\_implementation\_specific\_\_;

<span id="page-48-6"></span>*Kind:* type alias

<span id="page-48-1"></span>**8.2.9 BasicOperations class**

*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00122\)](#page-10-1)*

<span id="page-48-7"></span>*Kind:* class *Base class:* None

4

**Table 8.44: function ara::per::BasicOperations::BasicOperations**

<span id="page-49-3"></span>**[SWS\_PER\_00346]** d The function ara::per::BasicOperations::BasicOperations is de-

**Table 8.45: function ara::per::BasicOperations::BasicOperations**

<span id="page-49-1"></span>**[SWS\_PER\_00345]** d The function ara::per::BasicOperations::operator= is defined in Table [8.46.](#page-49-5) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0)*

**Table 8.46: function ara::per::BasicOperations::operator=**

<span id="page-49-2"></span>**[SWS\_PER\_00347]** d The function ara::per::BasicOperations::operator= is defined in

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-12-0)*

50 of 77

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Move constructor for BasicOperations.

*Scope:* class ara::per::BasicOperations

<span id="page-49-0"></span>**8.2.9.2 BasicOperations::operator=**

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Move assignment operator for BasicOperations.

Table [8.47.](#page-50-4) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120\)](#page-8-0)*

*Header file:* #include "ara/per/basic\_operations.h"

fined in Table [8.45.](#page-49-4) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00120\)](#page-8-0)*

<span id="page-49-4"></span>*Symbol:* ara::per::BasicOperations::BasicOperations(const BasicOperations &)

*Syntax:* BasicOperations (const BasicOperations &)=delete;

*Description:* The copy constructor for BasicOperations shall not be used.

<span id="page-49-5"></span>*Symbol:* ara::per::BasicOperations::operator=(BasicOperations &&kvs)

*Syntax:* BasicOperations& operator= (BasicOperations &&kvs) noexcept; *Parameters (in):* kvs The BasicOperations object to be moved. *Return value:* BasicOperations & The moved BasicOperations object.

<span id="page-50-4"></span>*Symbol:* ara::per::BasicOperations::operator=(const BasicOperations &)

*Description:* The copy assignment operator for BasicOperations shall not be used.

*Syntax:* BasicOperations& operator= (const BasicOperations &)=delete;

**Table 8.47: function ara::per::BasicOperations::operator=**

<span id="page-50-2"></span>**[SWS\_PER\_00348]** d The function ara::per::BasicOperations::~BasicOperations is defined in Table [8.48.](#page-50-5) c*[\(RS\\_PER\\_00002,](#page-14-1) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00129,](#page-11-1)*

**Table 8.48: function ara::per::BasicOperations::~BasicOperations**

<span id="page-50-3"></span>**[SWS\_PER\_00146]** d The enum ara::per::BasicOperations::SeekDirection is defined

kBeg= 0 Seek from the beginning. kEnd= 1 Seek from the end.

**Table 8.49: enum ara::per::BasicOperations::SeekDirection**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

kCur= 2 Seek from the current position.

*Kind:* function

*[RS\\_AP\\_00132,](#page-12-0) [RS\\_AP\\_00134\)](#page-13-1)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-50-6"></span>*Kind:* enum

*Values:*

51 of 77

*Thread Safety:* no

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-50-0"></span>**8.2.9.3 BasicOperations::~BasicOperations**

<span id="page-50-5"></span>*Symbol:* ara::per::BasicOperations::~BasicOperations()

*Scope:* class ara::per::BasicOperations *Syntax:* ~BasicOperations () noexcept;

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Destructor for BasicOperations.

<span id="page-50-1"></span>**8.2.9.4 BasicOperations::SeekDirection**

in Table [8.49.](#page-50-6) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00122\)](#page-10-1)*

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Specification of seek direction.

<span id="page-51-0"></span>**8.2.9.5 BasicOperations::OpenMode**

<span id="page-51-6"></span>*Kind:* enum

*Values:*

Table [8.50.](#page-51-6) c*[\(RS\\_PER\\_00003,](#page-14-0) [RS\\_AP\\_00122\)](#page-10-1)*

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-51-1"></span>**8.2.9.6 BasicOperations::tell**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-51-2"></span>**8.2.9.7 BasicOperations::seek**

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00132\)](#page-12-0)*

52 of 77

<span id="page-51-7"></span>*Symbol:* ara::per::BasicOperations::tell()

*Scope:* class ara::per::BasicOperations *Syntax:* pos\_type tell () noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Returns the current position relative to the beginning of the file.

*[RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-51-5"></span>**[SWS\_PER\_00147]** d The enum ara::per::BasicOperations::OpenMode is defined in

kIn= 1 « 2 Opens the file for reading. kOut= 1 « 3 Opens the file for writing.

*Description:* This enumeration defines how a file shall be opened. The values can be combined (using &

**Table 8.50: enum ara::per::BasicOperations::OpenMode**

<span id="page-51-3"></span>**[SWS\_PER\_00162]** d The function ara::per::BasicOperations::tell is defined in Table [8.51.](#page-51-7) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* pos\_type Current position in the file in bytes from the

Current position in the file in bytes from the beginning.

**Table 8.51: function ara::per::BasicOperations::tell**

<span id="page-51-4"></span>**[SWS\_PER\_00163]** d The function ara::per::BasicOperations::seek is defined in Table [8.52.](#page-52-3) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

and |) as long as they do not contradict each other.

kApp= 1 « 0 Append to the end. Seeks to the end of the file

kTrunc= 1 « 4 Deletes existing content when the file is opened.

kAte= 1 « 5 Sets the seek pointer to the end of the file when the file is opened.

beginning.

Document ID 858: AUTOSAR\_SWS\_Persistency

before writing. kBinary= 1 « 1 Opens the file as binary. Otherwise (if not specified),

the file will be opened as text.

<span id="page-52-3"></span>*Symbol:* ara::per::BasicOperations::seek(pos\_type const pos)

*Description:* Sets the current position relative to the beginning of the file.

const dir) noexcept;

*Syntax:* ara::per::BasicOperations& seek (pos\_type const pos) noexcept; *Parameters (in):* pos Current position in the file in bytes from the

**Table 8.52: function ara::per::BasicOperations::seek**

<span id="page-52-2"></span>**[SWS\_PER\_00164]** d The function ara::per::BasicOperations::seek is defined in Table [8.53.](#page-52-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Syntax:* ara::per::BasicOperations& seek (off\_type const off, SeekDirection

**Table 8.53: function ara::per::BasicOperations::seek**

<span id="page-52-1"></span>**[SWS\_PER\_00106]** d The function ara::per::BasicOperations::good is defined in Table [8.54.](#page-52-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

dir Direction into which to move off bytes.

*Return value:* ara::per::BasicOperations & BasicOperations object for chaining.

<span id="page-52-4"></span>*Symbol:* ara::per::BasicOperations::seek(off\_type const off, SeekDirection const dir)

*Parameters (in):* off Current offset in bytes relative to dir.

*Return value:* ara::per::BasicOperations & BasicOperations object for chaining.

*Description:* Sets the current position in the file according to the SeekDirection.

beginning.

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-52-5"></span>*Symbol:* ara::per::BasicOperations::good()

*Scope:* class ara::per::BasicOperations *Syntax:* bool good () const noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-52-0"></span>**8.2.9.8 BasicOperations::good**

*Kind:* function

*[RS\\_AP\\_00132\)](#page-12-0)*

4

**Table 8.54: function ara::per::BasicOperations::good**

<span id="page-53-2"></span>**[SWS\_PER\_00107]** d The function ara::per::BasicOperations::eof is defined in Table [8.55.](#page-53-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* bool True if the end of the file was reached, false

True if the end of the file was reached, false otherwise.

**Table 8.55: function ara::per::BasicOperations::eof**

<span id="page-53-3"></span>**[SWS\_PER\_00108]** d The function ara::per::BasicOperations::fail is defined in Table [8.56.](#page-53-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* bool True if an error occurred, false otherwise.

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

otherwise.

*Return value:* bool True if no error occurred, false otherwise.

True if no error occurred, false otherwise.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-53-0"></span>**8.2.9.9 BasicOperations::eof**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-53-1"></span>**8.2.9.10 BasicOperations::fail**

*Kind:* function

*Exception Safety:* noexcept

<span id="page-53-5"></span>*Symbol:* ara::per::BasicOperations::fail()

*Scope:* class ara::per::BasicOperations *Syntax:* bool fail () const noexcept;

*[RS\\_AP\\_00132\)](#page-12-0)*

54 of 77

<span id="page-53-4"></span>*Symbol:* ara::per::BasicOperations::eof()

*Scope:* class ara::per::BasicOperations *Syntax:* bool eof () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if end of file was reached during an operation.

*[RS\\_AP\\_00132\)](#page-12-0)*

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if no error occurred during an operation.

4

**Table 8.56: function ara::per::BasicOperations::fail**

<span id="page-54-2"></span>**[SWS\_PER\_00140]** d The function ara::per::BasicOperations::bad is defined in Table [8.57.](#page-54-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* bool True if an error occurred and the integrity of the

*Description:* Checks if an error occurred during an operation which destroyed the integrity of the stream.

**Table 8.57: function ara::per::BasicOperations::bad**

<span id="page-54-3"></span>**[SWS\_PER\_00142]** d The function ara::per::BasicOperations::operator! is defined in Table [8.58.](#page-54-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* bool True if an error occurred, false otherwise.

5

— AUTOSAR CONFIDENTIAL —

True if an error occurred and the integrity of the stream was lost, false otherwise.

stream was lost, false otherwise.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-12-0)*

*[RS\\_AP\\_00132\)](#page-12-0)*

55 of 77

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-54-0"></span>**8.2.9.11 BasicOperations::bad**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-54-4"></span>*Symbol:* ara::per::BasicOperations::bad()

*Scope:* class ara::per::BasicOperations *Syntax:* bool bad () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-54-1"></span>**8.2.9.12 BasicOperations::operator!**

<span id="page-54-5"></span>*Symbol:* ara::per::BasicOperations::operator!()

*Syntax:* bool operator! () const noexcept;

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if an error occurred during an operation.

True if an error occurred, false otherwise.

4

**Table 8.58: function ara::per::BasicOperations::operator!**

<span id="page-55-2"></span>**[SWS\_PER\_00143]** d The function ara::per::BasicOperations::operator bool is defined in Table [8.59.](#page-55-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Description:* Checks if no error occurred during operation, functionally equivalent to ara::per::Basic

**Table 8.59: function ara::per::BasicOperations::operator bool**

<span id="page-55-3"></span>**[SWS\_PER\_00141]** d The function ara::per::BasicOperations::clear is defined in Table

**Table 8.60: function ara::per::BasicOperations::clear**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.60.](#page-55-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00132\)](#page-12-0)*

True if no error occurred, false otherwise.

*Description:* Checks if an error occurred during operation, functionally equivalent to ara::per::Basic

True if an error occurred, false otherwise.

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-55-0"></span>**8.2.9.13 BasicOperations::operator bool**

<span id="page-55-4"></span>*Symbol:* ara::per::BasicOperations::operator bool()

*Syntax:* explicit operator bool () const noexcept;

Operations::good().

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*[RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-55-1"></span>**8.2.9.14 BasicOperations::clear**

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

56 of 77

<span id="page-55-5"></span>*Symbol:* ara::per::BasicOperations::clear()

*Scope:* class ara::per::BasicOperations *Syntax:* void clear () noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Clears all error flags.

Operations::fail().

<span id="page-56-0"></span>**8.2.10 ReadAccessor class**

*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00122\)](#page-10-1)*

<span id="page-56-1"></span>**8.2.10.1 ReadAccessor::peek**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-56-2"></span>**8.2.10.2 ReadAccessor::get**

*[RS\\_AP\\_00132\)](#page-12-0)*

57 of 77

<span id="page-56-7"></span>*Symbol:* ara::per::ReadAccessor::peek()

*Scope:* class ara::per::ReadAccessor *Syntax:* int\_type peek () noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Returns the character at the current position in the file.

The character at the current position.

*[RS\\_AP\\_00132\)](#page-12-0)*

*Base class:* ara::per::BasicOperations

*Header file:* #include "ara/per/read\_accessor.h" *Description:* ReadAccessor is used to read file data.

operator»

*Syntax:* class ReadAccessor : public BasicOperations

<span id="page-56-5"></span>to [8.2.7.11](#page-46-1) or [8.2.7.9.](#page-45-0)

<span id="page-56-6"></span>*Kind:* class

This section shows the methods available for a ReadAccessor object obtained from a call to [8.2.7.10,](#page-46-0) and for the inheriting ReadWriteAccessor object obtained from a call

**[SWS\_PER\_00342]** d The class ara::per::ReadAccessor is defined in Table [8.61.](#page-56-6) c

**Table 8.61: class ara::per::ReadAccessor**

<span id="page-56-3"></span>**[SWS\_PER\_00167]** d The function ara::per::ReadAccessor::peek is defined in Table [8.62.](#page-56-7) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

**Table 8.62: function ara::per::ReadAccessor::peek**

<span id="page-56-4"></span>**[SWS\_PER\_00168]** d The function ara::per::ReadAccessor::get is defined in Table [8.63.](#page-57-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* int\_type The character at the current position.

For unformatted reading it provides the read() method and for formatted reading it provides the

<span id="page-57-4"></span>*Symbol:* ara::per::ReadAccessor::get()

*Scope:* class ara::per::ReadAccessor *Syntax:* int\_type get () noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-57-5"></span>*Symbol:* ara::per::ReadAccessor::read(ara::core::Span< char > s)

*Syntax:* pos\_type read (ara::core::Span< char > s) noexcept;

actual number of characters that were read.

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Return value:* int\_type The character at the current position.

*Description:* Returns the character at the current position in the file, advancing the current position.

**Table 8.63: function ara::per::ReadAccessor::get**

<span id="page-57-3"></span>**[SWS\_PER\_00165]** d The function ara::per::ReadAccessor::read is defined in Table [8.64.](#page-57-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Parameters (out):* s A span of char where the read characters shall be

*Return value:* pos\_type Actual number of charactes that have been read.

*Description:* Reads a number of characters into a char pointer, advancing the current position. Returns the

**Table 8.64: function ara::per::ReadAccessor::read**

<span id="page-57-2"></span>**[SWS\_PER\_00119]** d The function ara::per::ReadAccessor::getline is defined in Table [8.65.](#page-58-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

stored.

The character at the current position.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-57-0"></span>**8.2.10.3 ReadAccessor::read**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-57-1"></span>**8.2.10.4 ReadAccessor::getline**

<span id="page-58-4"></span>*Symbol:* ara::per::ReadAccessor::getline(ara::core::String &string, char const delim= '\n')

*Parameters (in):* delim The character that is used as delimiter. *Parameters (out):* string A string where the line will be stored.

*Return value:* ReadAccessor & The ReadAccessor object.

*Description:* Reads a complete line into a sting, advancing the current position.

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-58-5"></span>*Symbol:* ara::per::ReadAccessor::operator»(ara::core::String &string)

*Syntax:* ReadAccessor& getline (ara::core::String &string, char const delim=

**Table 8.65: function ara::per::ReadAccessor::getline**

<span id="page-58-2"></span>**[SWS\_PER\_00160]** d The function ara::per::ReadAccessor::operator» is defined in Table [8.66.](#page-58-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Syntax:* ReadAccessor& operator» (ara::core::String &string) noexcept;

*Return value:* ReadAccessor & The ReadAccessor object.

*Description:* Reads all available characters into a string, advancing the current position.

*Parameters (out):* string A string where the read characters will be stored.

**Table 8.66: function ara::per::ReadAccessor::operator»**

This section shows the methods available for a ReadWriteAccessor object obtained

**[SWS\_PER\_00343]** d The class ara::per::ReadWriteAccessor is defined in Table [8.67.](#page-59-4)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-58-0"></span>**8.2.10.5 ReadAccessor::operator»**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-58-1"></span>**8.2.11 ReadWriteAccessor class**

<span id="page-58-3"></span>from a call to [8.2.7.11](#page-46-1) or [8.2.7.9.](#page-45-0)

c*[\(RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00122\)](#page-10-1)*

59 of 77

'\n') noexcept;

<span id="page-59-4"></span>*Kind:* class

*Base class:* ara::per::ReadAccessor

<span id="page-59-0"></span>**8.2.11.1 ReadWriteAccessor::fsync**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-59-5"></span>*Symbol:* ara::per::ReadWriteAccessor::fsync()

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-59-1"></span>**8.2.11.2 ReadWriteAccessor::write**

60 of 77

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Header file:* #include "ara/per/read\_write\_accessor.h"

operator»

*Syntax:* class ReadWriteAccessor : public ReadAccessor

*[RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00129,](#page-11-1) [RS\\_AP\\_00132\)](#page-12-0)*

*Syntax:* ara::core::Result<void> fsync () noexcept;

*Description:* Flushes and forces the write buffer to the persistent storage of the file.

For unformatted reading it provides the read() method and for formatted reading it provides the

For unformatted writing it provides the write() method and for formatted writing it provides the operator«. It also provides the ability to force an fsync to flush the buffer of the operating

A Result, being either empty or containing one of the errors defined for Persistency in PerErrc.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Table 8.67: class ara::per::ReadWriteAccessor**

<span id="page-59-2"></span>**[SWS\_PER\_00122]** d The function ara::per::ReadWriteAccessor::fsync is defined in Table [8.68.](#page-59-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

**Table 8.68: function ara::per::ReadWriteAccessor::fsync**

<span id="page-59-3"></span>**[SWS\_PER\_00166]** d The function ara::per::ReadWriteAccessor::write is defined in Table [8.69.](#page-60-4) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

*Description:* ReadWriteAccessor is used to read and write file data.

system to the storage.

<span id="page-60-4"></span>*Symbol:* ara::per::ReadWriteAccessor::write(ara::core::Span< char > s)

*Syntax:* pos\_type write (ara::core::Span< char > s) noexcept;

*Parameters (in):* s A span of char from where the characters shall be

*Return value:* pos\_type Actual number of characters that have been written.

*Description:* Writes a number of characters from a char pointer. Returns the actual number of characters

**Table 8.69: function ara::per::ReadWriteAccessor::write**

<span id="page-60-3"></span>**[SWS\_PER\_00124]** d The function ara::per::ReadWriteAccessor::flush is defined in Table [8.70.](#page-60-5) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00132\)](#page-12-0)*

**Table 8.70: function ara::per::ReadWriteAccessor::flush**

<span id="page-60-2"></span>**[SWS\_PER\_00125]** d The function ara::per::ReadWriteAccessor::operator« is defined in Table [8.71.](#page-60-6) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Syntax:* ReadWriteAccessor& operator« (ara::core::StringView s) noexcept; 5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

taken.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

61 of 77

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-60-0"></span>**8.2.11.3 ReadWriteAccessor::flush**

<span id="page-60-5"></span>*Symbol:* ara::per::ReadWriteAccessor::flush()

*Scope:* class ara::per::ReadWriteAccessor *Syntax:* void flush () noexcept;

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Flushes the write buffer to the file.

<span id="page-60-1"></span>**8.2.11.4 ReadWriteAccessor::operator«**

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Scope:* class ara::per::ReadWriteAccessor

<span id="page-60-6"></span>*Symbol:* ara::per::ReadWriteAccessor::operator«(ara::core::StringView s)

that were written.

4

**Table 8.71: function ara::per::ReadWriteAccessor::operator«**

<span id="page-61-0"></span>**[SWS\_PER\_00126]** d The function ara::per::ReadWriteAccessor::operator« is defined in Table [8.72.](#page-61-1) c*[\(RS\\_PER\\_00001,](#page-13-0) [RS\\_PER\\_00004,](#page-14-2) [RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0)*

*Syntax:* ReadWriteAccessor& operator« (ReadWriteAccessor &(\*op)(ReadWrite

**Table 8.72: function ara::per::ReadWriteAccessor::operator«**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* op The operation to be executed on the file.

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

*Parameters (in):* s The string to be written.

<span id="page-61-1"></span>*Symbol:* ara::per::ReadWriteAccessor::operator«(ReadWriteAccessor &(\*op)

Accessor &)) noexcept;

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Executes endl or flush operations on the file.

*Description:* Writes a string to the file.

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00132\)](#page-12-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

62 of 77

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

The Persistency cluster implements an error handling based on ara::core::Result. The errors supported by the Persistency cluster are

<span id="page-62-3"></span>**[SWS\_PER\_00311]** d The enum ara::per::PerErrc is defined in Table [8.73.](#page-62-5) c

kKeyNotFoundError= 2 The key was not found.

kStorageLocationNotFoundError= 1 Requested storage location is not found or not

kPhysicalStorageError= 4 A severe error which might happen during the

kIllegalWriteAccessError= 3 Opening the resource for writing failed because it is

kIntegrityError= 5 The integrity of the storage could not be established.

content. kValidationError= 6 The validation of redundancy measures failed for a

a file. kEncryptionError= 7 The encryption or decryption failed for a single key,

kDataTypeMismatchError= 8 The provided data type does not match the stored data type. kInitValueNotAvailableError= 9 The operation could not be performed because no

kResourceBusyError= 10 The operation could not be performed because the

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

kInternalError= 11 Undefined error, implementation specific.

is free to define additional errors starting from 256.

**Table 8.73: enum ara::per::PerErrc**

The error handling requires an ara::core::ErrorDomain, which can be used to

**[SWS\_PER\_00312]** d The class ara::per::PerErrorDomain is defined in Table [8.74.](#page-63-6) c

— AUTOSAR CONFIDENTIAL —

initial value is available.

resource is currently busy.

configured read-only.

to the storage return an error.

configured in the AUTOSAR model.

operation, such as out of memory or writing/reading

This can happen when the structure of a key value database is corrupted, or a read-only file has no

single key, for the whole key value data base, or for

for the whole key value data base, or for a file.

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-62-0"></span>**8.3 Errors**

<span id="page-62-1"></span>**8.3.1 PerErrc**

*Values:*

listed in section [8.3.1.](#page-62-1)

<span id="page-62-5"></span>*Kind:* enum

*[\(RS\\_AP\\_00122,](#page-10-1) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128\)](#page-11-0)*

*Header file:* #include "ara/per/error.h"

<span id="page-62-2"></span>**8.3.2 PerErrorDomain**

63 of 77

*Description:* Defines the errors for Persistency.

<span id="page-62-4"></span>check the errors returned via ara::core::Result.

*[\(RS\\_AP\\_00122,](#page-10-1) [RS\\_AP\\_00127,](#page-10-0) [RS\\_AP\\_00128\)](#page-11-0)*

<span id="page-63-6"></span>*Kind:* class

*Base class:* ara::core::ErrorDomain

*Header file:* #include "ara/per/error.h"

<span id="page-63-0"></span>**8.3.2.1 PerErrorDomain::kId**

[8.75.](#page-63-7) c*[\(RS\\_AP\\_00128\)](#page-11-0)*

<span id="page-63-7"></span>*Kind:* variable

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Type:* const ErrorDomain::IdType *Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/error.h"

*Description:* Key ID for persistency error domain.

<span id="page-63-1"></span>**8.3.2.2 PerErrorDomain::PerErrorDomain**

*Scope:* class ara::per::PerErrorDomain *Syntax:* PerErrorDomain () noexcept;

*Header file:* #include "ara/per/error.h"

<span id="page-63-2"></span>**8.3.2.3 PerErrorDomain::Name**

64 of 77

*Description:* Creates a PerErrorDomain instance.

<span id="page-63-8"></span>*Symbol:* ara::per::PerErrorDomain::PerErrorDomain()

*Description:* Defines the error domain for Persistency.

*Syntax:* class PerErrorDomain : public ErrorDomain

*Syntax:* const ErrorDomain::IdType ara::per::PerErrorDomain::kId;

**Table 8.74: class ara::per::PerErrorDomain**

<span id="page-63-5"></span>**[SWS\_PER\_00316]** d The variable ara::per::PerErrorDomain::kId is defined in Table

**Table 8.75: variable ara::per::PerErrorDomain::kId**

<span id="page-63-3"></span>**[SWS\_PER\_00313]** d The function ara::per::PerErrorDomain::PerErrorDomain is defined in Table [8.76.](#page-63-8) c*[\(RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00132\)](#page-12-0)*

**Table 8.76: function ara::per::PerErrorDomain::PerErrorDomain**

<span id="page-63-4"></span>**[SWS\_PER\_00314]** d The function ara::per::PerErrorDomain::Name is defined in Table

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.77.](#page-64-4) c*[\(RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00128,](#page-11-0) [RS\\_AP\\_00132\)](#page-12-0)*

<span id="page-64-4"></span>*Symbol:* ara::per::PerErrorDomain::Name()

*Syntax:* char const\* Name () const noexcept override;

The name of the error domain

<span id="page-64-5"></span>*Symbol:* ara::per::PerErrorDomain::Message(CodeType errorCode)

*Description:* Returns the message associated with the error code.

*[RS\\_AP\\_00116,](#page-6-9) [RS\\_AP\\_00124,](#page-10-2) [RS\\_AP\\_00130,](#page-12-1) [RS\\_AP\\_00131\)](#page-12-2)*

<span id="page-64-1"></span>**A Not applicable requirements**

*Parameters (in):* errorCode The error code number

*Return value:* char const \* The name of the error domain

**Table 8.77: function ara::per::PerErrorDomain::Name**

<span id="page-64-3"></span>**[SWS\_PER\_00315]** d The function ara::per::PerErrorDomain::Message is defined in Table [8.78.](#page-64-5) c*[\(RS\\_AP\\_00119,](#page-7-0) [RS\\_AP\\_00120,](#page-8-0) [RS\\_AP\\_00121,](#page-9-0) [RS\\_AP\\_00128,](#page-11-0)*

*Syntax:* char const\* Message (CodeType errorCode) const noexcept override;

*Return value:* char const \* The message associated with the error code.

**Table 8.78: function ara::per::PerErrorDomain::Message**

<span id="page-64-2"></span>**[SWS\_PER\_NA]** d These requirements are not applicable to this specification. c *[\(RS\\_PER\\_00014,](#page-17-5) [RS\\_PER\\_00016,](#page-17-6) [RS\\_AP\\_00111,](#page-6-6) [RS\\_AP\\_00113,](#page-6-7) [RS\\_AP\\_00114,](#page-6-8)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/error.h"

<span id="page-64-0"></span>**8.3.2.4 PerErrorDomain::Message**

*Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/error.h"

*[RS\\_AP\\_00132\)](#page-12-0)*

65 of 77

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Description:* Returns the name of the error domain.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-65-0"></span>**B Mentioned Class Tables**

*Class* **AdaptiveApplicationSwComponentType**

**Tags:** atp.Status=draft

internalBehavior AdaptiveSwcInternal Behavior

*Class AutosarDataType* (abstract)

*Class* **ImplementationDataType**

C-code.

*Element*, *[Referrable](#page-76-1)*

*Attribute Type Mul. Kind Note*

swDataDef Props

dynamicArray SizeProfile

66 of 77

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Note* This meta-class represents the ability to support the formal modeling of application software on the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-76-1)*, *SwComponentType*

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

atp.Status=draft

Label

<span id="page-65-2"></span>**Table B.1: AdaptiveApplicationSwComponentType**

SwDataDefProps 0..1 aggr The properties of this AutosarDataType.

<span id="page-65-3"></span>**Table B.2: AutosarDataType**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

— AUTOSAR CONFIDENTIAL —

*AtpType*, *[AutosarDataType](#page-65-2)*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

data type is a variable size array.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *Multilanguage*

<span id="page-65-1"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

AdaptiveApplicationSwComponentType for the AUTOSAR

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for ECU software.

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

*Referrable*, *PackageableElement*, *[Referrable](#page-76-1)*

*Subclasses AbstractImplementationDataType*, *ApplicationDataType Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

atp.recommendedPackage=AdaptiveApplicationSwComponentTypes

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

<span id="page-66-1"></span>**Table B.3: ImplementationDataType**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 1 tref The interface that this port provides.

<span id="page-66-0"></span>**Table B.4: PPortPrototype**

**Table B.5: PRPortPrototype**

— AUTOSAR CONFIDENTIAL —

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[PortPrototype](#page-74-0)*, *[Referrable](#page-76-1)*

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-74-0)*, *[Referrable](#page-76-1)*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

DataType.

definitions.

**Tags:** atp.Status=draft

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

AUTOSAR toolchain is supposed to trigger data type

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

**Stereotypes:** isOfType

PortInterface 1 tref This represents the PortInterface used to type the PRPort Prototype

**Stereotypes:** isOfType

Document ID 858: AUTOSAR\_SWS\_Persistency

*Class* **ImplementationDataType**

ImplementationData TypeElement

isStructWith Optional Element

subElement (ordered)

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

provided Interface

provided Required Interface

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

**Tags:** atp.EnumerationValue=1

<span id="page-67-0"></span>**Tags:** atp.EnumerationValue=0

<span id="page-67-4"></span>**Tags:** atp.Status=draft

*Literal Description*

*Class* **PersistencyDataElement**

updateStrategy [PersistencyElement](#page-68-4)

[Enum](#page-68-4)

*Base ARObject*, *RPortComSpec*

<span id="page-67-3"></span>[Element](#page-67-0)

dataElement [PersistencyData](#page-67-0)

68 of 77

provides an initial value. **Tags:** atp.Status=draft

*Referrable*, *[Referrable](#page-76-1)*

[LevelUpdateStrategy](#page-68-4)

*Class* **PersistencyDataRequiredComSpec**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

persistency on the required side.

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

delete The update strategy is to delete all values on the level of the respective collection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

the context of the enclosing PersistencyKeyValueDatabaseInterface.

keepExisting The update strategy is to keep the existing values on the level of the respective collection.

**Table B.6: PersistencyCollectionLevelUpdateStrategyEnum**

*Note* This meta-class represents the ability to formally specify a piece of data that is subject to persistency in

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

**Table B.7: PersistencyDataElement**

*Note* This meta-class represents the ability to define port-specific attributes for supporting use cases of data

<span id="page-67-2"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

**Table B.8: PersistencyDataRequiredComSpec**

— AUTOSAR CONFIDENTIAL —

PersistencyDataElement represents also a key of the deployed PersistencyKeyValueDatabase and

<span id="page-67-1"></span>0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyDataElement.

1 ref This refrence represents the PersistencyDataElement for

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

which the PersistencyDataRequiredComSpec applies.

value for the PersistencyDataElement referenced by the

Document ID 858: AUTOSAR\_SWS\_Persistency

enclosing PersistencyDataRequiredComSpec

*Note* This enumeration provides possible values for the update strategy on interface/database level.

allowed at deployment time for the enclosing Persistency

guaranteed at deployment time for the enclosing

<span id="page-68-4"></span>of the respective PersistencyDeployment as a whole.

\* aggr This aggregation represents the chosen approaches to

1 attr This attribute shall be used to specify the update strategy

*Class PersistencyDeployment* (abstract)

<span id="page-68-0"></span>persistency.

maximum AllowedSize

minimum SustainedSize

<span id="page-68-1"></span>redundancy Handling

**Tags:** atp.Status=draft

[PersistencyRedundancy](#page-73-1)

[LevelUpdateStrategy](#page-67-4)

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=1 overwrite The update strategy is to overwrite the respective data item. **Tags:** atp.EnumerationValue=0

**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=PersistencyFiles

*Attribute Type Mul. Kind Note*

*Element*, *[Referrable](#page-76-1)*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This enumeration provides possible values for the update strategy on element level.

delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-68-3"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

5

— AUTOSAR CONFIDENTIAL —

content of the PersistencyFile.

Document ID 858: AUTOSAR\_SWS\_Persistency

[Handling](#page-73-1)

updateStrategy [PersistencyCollection](#page-67-4)

*Literal Description*

*Class* **PersistencyFile**

69 of 77

atp.Status=draft

[Enum](#page-67-4)

*Subclasses* [PersistencyFileArray,](#page-69-3) [PersistencyKeyValueDatabase](#page-71-1) *Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Element*, *[Referrable](#page-76-1)*, *UploadablePackageElement*

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

<span id="page-68-6"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-68-5"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

**Table B.9: PersistencyDeployment**

<span id="page-68-2"></span>**Table B.10: PersistencyElementLevelUpdateStrategyEnum**

Deployment.

PersistencyDeployment.

handle redundancy. **Tags:** atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

for the PersistencyFile, e.g. file on the file system.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyFile.

aggregated by the PersistencyFileArray.

PersistencyFileArray, e.g. a directory on the file system.

for the PersistencyFileProxy, e.g. file on the file system.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

content of the PersistencyFile.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyFileProxy.

**Tags:** atp.Status=draft

4

<span id="page-69-4"></span>fileName String 1 attr This attribute holds filename part of the storage location

<span id="page-69-3"></span>**Table B.11: PersistencyFile**

*Note* This meta-class comes with the ability to define an array of single files that creates the deployment-side

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

atp.recommendedPackage=PersistencyFileArrays

counterpart to a PortPrototype typed by a PersistencyFileProxyInterface.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[PersistencyDeployment](#page-68-0)*, *[Referrable](#page-76-1)*, *UploadablePackageElement*

file [PersistencyFile](#page-68-2) \* aggr This aggregation represents the collection of files

uri UriString 1 attr This attribute holds the storage location for the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

behavior for accessing the represented file at run-time.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-1) Attribute Type Mul. Kind Note*

<span id="page-69-0"></span>**Table B.12: PersistencyFileArray**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-69-2"></span>contentUri UriString 1 attr This attribute represents the URI that identifies the initial

<span id="page-69-1"></span>fileName String 1 attr This attribute holds filename part of the storage location

**Table B.13: PersistencyFileProxy**

— AUTOSAR CONFIDENTIAL —

*Class* **PersistencyFile**

updateStrategy [PersistencyElement](#page-68-4)

[Enum](#page-68-4)

*Class* **PersistencyFileArray**

*Class* **PersistencyFileProxy**

updateStrategy [PersistencyElement](#page-68-4)

70 of 77

[Enum](#page-68-4)

**Tags:** atp.Status=draft

[LevelUpdateStrategy](#page-68-4)

[LevelUpdateStrategy](#page-68-4)

atp.Status=draft

*Class* **PersistencyFileProxyInterface**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

<span id="page-70-0"></span>files.

*[Referrable](#page-76-1)*

*Class PersistencyInterface* (abstract)

**Tags:** atp.Status=draft

[LevelUpdateStrategy](#page-67-4)

*Attribute Type Mul. Kind Note*

cases.

redundancy [PersistencyRedundancy](#page-73-5) [Enum](#page-73-5)

[Enum](#page-67-4)

updateStrategy [PersistencyCollection](#page-67-4)

encoding BaseTypeEncoding String

maxNumberOf Files

minimum SustainedSize

71 of 77

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyFileProxyInterfaces

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-70-1)*, *PortInterface*,

prefix).

ProxyInterface. **Tags:** atp.Status=draft

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

<span id="page-70-3"></span><span id="page-70-2"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

Interface.

fileProxy [PersistencyFileProxy](#page-69-0) \* aggr This aggregation represents the collection of Persistency

<span id="page-70-1"></span>**Table B.14: PersistencyFileProxyInterface**

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-76-1)*

**Table B.15: PersistencyInterface**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* [PersistencyFileProxyInterface,](#page-70-0) [PersistencyKeyValueDatabaseInterface](#page-71-0)

0..1 attr This attribute supports the definition of an encoding of the

The possible values of this attribute may be partially standardized by AUTOSAR. But it is also possible to extend the set of values in a custom way (provided that the custom values use a notation that ensures the absence of clashes with further extensions of the standardized values, e.g. by using a company-specific

FileProxys in the context of the enclosing PersistencyFile

for the handling of files at run-time in the context of the

required at design time for the enclosing Persistency

of the respective PersistencyInterface as a whole.

Document ID 858: AUTOSAR\_SWS\_Persistency

0..1 attr This attribute represents a requirement towards the

0..1 attr This attribute can be used to specify the update strategy

redundancy of storage.

enclosing PersistencyFileProxyInterface.

corresponding physical files.

<span id="page-71-1"></span>\* aggr This aggregation represents the key-value-pairs owned by the enclosing PersistencyKeyValueDatabase

\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

value for the value side of the key-value pair.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

KeyValueDatabaseInterface. **Tags:** atp.Status=draft

PersistencyDataElement. **Tags:** atp.Status=draft

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value data base in addition to the types already referenced as

PersistencyKeyValueDatabase / PersistencyFile, e.g. file

**Tags:** atp.Status=draft

<span id="page-71-0"></span>on the file system.

*Class* **PersistencyKeyValueDatabase**

atp.Status=draft

keyValuePair [PersistencyKeyValue](#page-71-2) [Pair](#page-71-2)

data.

*[Referrable](#page-76-1)*

<span id="page-71-5"></span>[Element](#page-67-0)

<span id="page-71-4"></span>DataType

*Class* **PersistencyKeyValuePair**

of persistency.

atp.Status=draft

dataElement [PersistencyData](#page-67-0)

dataTypeFor Serialization

72 of 77

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key/value data base on deployment level.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[PersistencyDeployment](#page-68-0)*, *[Referrable](#page-76-1)*, *UploadablePackageElement*

uri UriString 0..1 attr This attribute holds the storage location for the

**Table B.16: PersistencyKeyValueDatabase**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-71-2"></span>**Table B.17: PersistencyKeyValueDatabaseInterface**

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

<span id="page-71-3"></span>initValue ValueSpecification 1 aggr This aggregation represents the ability to define an initial

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:** atp.ManifestKind=ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-1) Attribute Type Mul. Kind Note*

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-70-1)*, *PortInterface*,

atp.recommendedPackage=PersistencyKeyValueDatabases

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyKeyValueDatabaseInterfaces

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

*Class* **PersistencyKeyValueDatabaseInterface**

**Tags:** atp.Status=draft

AbstractImplementation

*Attribute Type Mul. Kind Note*

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyKeyValuePair.

1 ref This reference represents the data type applicable for the

<span id="page-72-2"></span>value of the key-value pair. **Tags:** atp.Status=draft

4

**Table B.18: PersistencyKeyValuePair**

*Note* This meta-class represents the ability to define a mapping between an array of files on deployment level

[PersistencyFileArray](#page-69-3) 1 ref This reference represents the mapped array of files.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

1 ref This reference represents the mapped key-value storage.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

context of the mapping. **Tags:** atp.Status=draft

Prototype

<span id="page-72-0"></span>for the mapping. **Tags:** atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

portPrototype [PortPrototype](#page-74-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-74-3) 1 ref This reference represents the process required as context

**Table B.19: PersistencyPortPrototypeToFileArrayMapping**

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key value

atp.recommendedPackage=PersistentPortPrototypeToKeyValueDatabaseMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

portPrototype [PortPrototype](#page-74-0) 0..1 iref This reference represents the affected Persistency Port

**Table B.20: PersistencyPortPrototypeToKeyValueDatabaseMapping**

— AUTOSAR CONFIDENTIAL —

process [Process](#page-74-3) 1 ref This reference represents the process required for

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

atp.recommendedPackage=PersistentFileProxyToFileMappings

*Class* **PersistencyKeyValuePair** updateStrategy [PersistencyElement](#page-68-4)

<span id="page-72-1"></span>[Enum](#page-68-4)

valueDataType AbstractImplementation DataType

[LevelUpdateStrategy](#page-68-4)

*Class* **PersistencyPortPrototypeToFileArrayMapping**

*Attribute Type Mul. Kind Note*

*Class* **PersistencyPortPrototypeToKeyValueDatabaseMapping**

database used in a persistent storage. **Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

*Element*, *[Referrable](#page-76-1)*, *UploadablePackageElement*

atp.Status=draft

[PersistencyKeyValue](#page-71-1)

[Database](#page-71-1)

**Tags:** atp.ManifestKind=ExecutionManifest

*Element*, *[Referrable](#page-76-1)*, *UploadablePackageElement*

to a given PortPrototype.

atp.Status=draft

persistencyFile Array

keyValue Storage

*Class* **PersistencyRedundancyCrc**

**Tags:** atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-73-1) Attribute Type Mul. Kind Note*

*Enumeration* **PersistencyRedundancyEnum**

level.

*Literal Description*

*Base ARObject*

74 of 77

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

collection level.

collection level.

*Class PersistencyRedundancyHandling* (abstract)

**Tags:** atp.Status=draft

*Class* **PersistencyRedundancyMOutOfN**

access to the data. **Tags:** atp.Status=draft

decisions.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

algorithmFamily String 1 attr This attribute identifies the algorithm family that is used to

<span id="page-73-3"></span>length PositiveInteger 1 attr This attribute describes the length of the CRC in the unit

**Table B.21: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-73-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses* [PersistencyRedundancyCrc,](#page-73-2) [PersistencyRedundancyMOutOfN](#page-73-4)

*Attribute Type Mul. Kind Note* – – – – –

<span id="page-73-1"></span>**Table B.22: PersistencyRedundancyEnum**

**Table B.23: PersistencyRedundancyHandling**

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-73-4"></span>5

— AUTOSAR CONFIDENTIAL —

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-73-2"></span>execute the CRC.

<span id="page-73-5"></span>bits.

The nature of the redundant persistent storage is not further qualified and subject to integrator

4

<span id="page-74-2"></span>m PositiveInteger 1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-74-1"></span>n PositiveInteger 1 attr This attribute represents the "N" coordinate in the "M out

<span id="page-74-0"></span>**Table B.24: PersistencyRedundancyMOutOfN**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-76-1)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-76-1)*, *UploadablePackageElement* 5

— AUTOSAR CONFIDENTIAL —

**Table B.25: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

of N" scheme.

of N" scheme.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

Document ID 858: AUTOSAR\_SWS\_Persistency

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

communication.

*Class* **PersistencyRedundancyMOutOfN**

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

*Class* **Process**

triggerPort Annotation

75 of 77

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

atp.Status=draft

Annotation

IoHwAbstractionServer

*Base ARObject*, *[PersistencyRedundancyHandling](#page-73-1) Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-74-3"></span>**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=Processes

*Note* This meta-class provides information required to execute the referenced executable.

*Attribute Type Mul. Kind Note*

design-time representation for the Process that owns the

4

executable Executable 0..1 ref Reference to executable that is executed in the process.

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

UriString 0..1 attr This attribute defines the destination file to which the

String 0..1 attr This attribute can be used to describe the logTrace

more detail.

\* aggr Applicable startup configurations. **Tags:** atp.Status=draft

String 0..1 attr This attribute identifies the process in the log and trace

process.

PortInterface 1 tref The interface that this port requires, i.e. the port depends

**Stereotypes:** isOfType

<span id="page-75-0"></span>**Table B.26: Process**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

**Table B.27: RPortPrototype**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

deterministic clients. **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

**Tags:** atp.Status=draft

0..1 attr This attribute defines the destination of log messages

0..1 aggr Set of Process States (Modes) that are defined for the

on another port providing the specified interface.

Document ID 858: AUTOSAR\_SWS\_Persistency

ProcessId that is used in the log and trace message in

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

design ProcessDesign 0..1 ref This reference represents the identification of the

*Class* **Process**

deterministic Client

logTraceDefault LogLevel

logTraceFile Path

logTraceLog Mode

logTrace ProcessDesc

logTrace ProcessId

processMode Machine

required Interface

76 of 77

mode Dependent StartupConfig

*Attribute Type Mul. Kind Note*

LogTraceDefaultLog LevelEnum

LogTraceLogMode

ModeDependentStartup

ModeDeclarationGroup

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-74-0)*, *[Referrable](#page-76-1)*

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

Enum

Config

Prototype

*Class* **RPortPrototype**

needs to be unique within its context and is intended for humans but even more for technical reference.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

ConnectionIdent

*Attribute Type Mul. Kind Note*

*Base ARObject*

shortName Fragment

77 of 77

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-76-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Table B.28: Referrable**

— AUTOSAR CONFIDENTIAL —

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-76-1"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, *NetworkConfiguration*, PncMappingIdent, *SingleLanguage Referrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, Tp