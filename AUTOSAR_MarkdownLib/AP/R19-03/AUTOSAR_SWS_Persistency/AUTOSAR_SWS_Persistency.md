**Document Title** Specification of Persistency

**Document Change History**

• Improved naming of

multiple threads

concepts

classes/methods/functions • Reworked installation/update • Support for parallel execution in

• Cleaned up usage of ara::core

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

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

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

2 of 96

writing from the publisher.

**Table of Contents**

3 of 96

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-5-1) 6

[3 Related documentation](#page-5-2) 6

[4 Constraints and assumptions](#page-6-0) 7

[5 Dependencies to other modules](#page-7-0) 8

[6 Requirements Tracing](#page-7-1) 8

[7 Functional specification](#page-22-0) 23

[8 API specification](#page-34-0) 35

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.1 Key-Value Storage](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.1.1 OpenKeyValueStorage](#page-34-2) . . . . . . . . . . . . . . . . . . . . . 35 [8.1.2 RecoverKeyValueStorage](#page-35-0) . . . . . . . . . . . . . . . . . . . . 36 [8.1.3 ResetKeyValueStorage](#page-35-1) . . . . . . . . . . . . . . . . . . . . . 36 [8.1.4 KeyValueStorage class](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.1.4.1 KeyValueStorage::KeyValueStorage](#page-36-1) . . . . . . . . . 37 [8.1.4.2 KeyValueStorage::operator=](#page-37-0) . . . . . . . . . . . . . . 38 [8.1.4.3 KeyValueStorage::~KeyValueStorage](#page-37-1) . . . . . . . . . 38 [8.1.4.4 KeyValueStorage::GetAllKeys](#page-38-0) . . . . . . . . . . . . . 39 [8.1.4.5 KeyValueStorage::HasKey](#page-38-1) . . . . . . . . . . . . . . . 39 [8.1.4.6 KeyValueStorage::GetValue](#page-39-0) . . . . . . . . . . . . . . 40 [8.1.4.7 KeyValueStorage::SetValue](#page-40-0) . . . . . . . . . . . . . . 41

[7.1 Architecture](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Security concepts](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3 Redundancy concepts](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4 Installation and Update of Persistent Data](#page-24-1) . . . . . . . . . . . . . . . . 25 [7.4.1 Installation of Persistent Data](#page-27-0) . . . . . . . . . . . . . . . . . . 28 [7.4.1.1 Installation of Key-Value Storage](#page-27-1) . . . . . . . . . . . 28 [7.4.1.2 Installation of File Storage](#page-28-0) . . . . . . . . . . . . . . . 29 [7.4.2 Update of Persistent Data](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [7.4.2.1 Update of Key-Value Storage](#page-29-1) . . . . . . . . . . . . . 30 [7.4.2.2 Update of File Storage](#page-30-0) . . . . . . . . . . . . . . . . . 31 [7.4.3 Roll-Back of Persistent Data after Failed Update](#page-31-0) . . . . . . . 32 [7.4.4 Removal of Persistent Data](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [7.5 Supported data types in Key-Value Storage](#page-32-1) . . . . . . . . . . . . . . . 33 [7.6 Resource management concepts](#page-32-2) . . . . . . . . . . . . . . . . . . . . . 33

[3.1 Input documents & related standards and norms](#page-5-3) . . . . . . . . . . . . 6

[4.1 Limitations](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Constraints on Configuration](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.3 Direct Access to Storage Hardware](#page-6-3) . . . . . . . . . . . . . . . . . . . . 7

[8.1.4.8 KeyValueStorage::RemoveKey](#page-40-1) . . . . . . . . . . . . 41 [8.1.4.9 KeyValueStorage::RemoveAllKeys](#page-41-0) . . . . . . . . . . 42 [8.1.4.10 KeyValueStorage::SyncToStorage](#page-41-1) . . . . . . . . . . 42 [8.1.4.11 KeyValueStorage::DiscardPendingChanges](#page-42-0) . . . . . 43

[8.2 File Storage](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.1 OpenFileStorage](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.2 RecoverAllFiles](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.2.3 ResetAllFiles](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2.4 Helper Functions for BasicOperations Class](#page-44-1) . . . . . . . . . 45 [8.2.4.1 operator| for BasicOperations::OpenMode](#page-45-0) . . . . . . 46 [8.2.4.2 operator& for BasicOperations::OpenMode](#page-45-1) . . . . . 46 [8.2.5 Helper Functions for ReadWriteAccessor Class](#page-45-2) . . . . . . . 46 [8.2.5.1 endl](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.5.2 flush](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.6 FileStorage Class](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [8.2.6.1 FileStorage::FileStorage](#page-47-0) . . . . . . . . . . . . . . . . 48 [8.2.6.2 FileStorage::operator=](#page-47-1) . . . . . . . . . . . . . . . . . 48 [8.2.6.3 FileStorage::~FileStorage](#page-48-0) . . . . . . . . . . . . . . . 49 [8.2.6.4 FileStorage::GetAllFileNames](#page-48-1) . . . . . . . . . . . . . 49 [8.2.6.5 FileStorage::DeleteFile](#page-49-0) . . . . . . . . . . . . . . . . . 50 [8.2.6.6 FileStorage::FileExists](#page-49-1) . . . . . . . . . . . . . . . . . 50 [8.2.6.7 FileStorage::RecoverFile](#page-50-0) . . . . . . . . . . . . . . . . 51 [8.2.6.8 FileStorage::ResetFile](#page-50-1) . . . . . . . . . . . . . . . . . 51 [8.2.6.9 FileStorage::OpenFileReadWrite](#page-51-0) . . . . . . . . . . . 52 [8.2.6.10 FileStorage::OpenFileReadOnly](#page-52-0) . . . . . . . . . . . 53 [8.2.6.11 FileStorage::OpenFileWriteOnly](#page-53-0) . . . . . . . . . . . . 54 [8.2.7 Char Traits Wrapper](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.7.1 int\\_type](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.7.2 pos\\_type](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.7.3 off\\_type](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.8 BasicOperations class](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.8.1 BasicOperations::BasicOperations](#page-56-0) . . . . . . . . . . 57 [8.2.8.2 BasicOperations::operator=](#page-56-1) . . . . . . . . . . . . . . 57 [8.2.8.3 BasicOperations::~BasicOperations](#page-57-0) . . . . . . . . . 58 [8.2.8.4 BasicOperations::SeekDirection](#page-57-1) . . . . . . . . . . . . 58 [8.2.8.5 BasicOperations::OpenMode](#page-58-0) . . . . . . . . . . . . . 59 [8.2.8.6 BasicOperations::tell](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [8.2.8.7 BasicOperations::seek](#page-59-0) . . . . . . . . . . . . . . . . . 60 [8.2.8.8 BasicOperations::good](#page-60-0) . . . . . . . . . . . . . . . . . 61 [8.2.8.9 BasicOperations::eof](#page-60-1) . . . . . . . . . . . . . . . . . . 61 [8.2.8.10 BasicOperations::fail](#page-60-2) . . . . . . . . . . . . . . . . . . 61 [8.2.8.11 BasicOperations::bad](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.2.8.12 BasicOperations::operator!](#page-61-1) . . . . . . . . . . . . . . 62 [8.2.8.13 BasicOperations::operator bool](#page-62-0) . . . . . . . . . . . . 63 [8.2.8.14 BasicOperations::clear](#page-62-1) . . . . . . . . . . . . . . . . . 63 [8.2.9 ReadAccessor class](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.2.9.1 ReadAccessor::peek](#page-63-1) . . . . . . . . . . . . . . . . . . 64 [8.2.9.2 ReadAccessor::get](#page-63-2) . . . . . . . . . . . . . . . . . . . 64 [8.2.9.3 ReadAccessor::read](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.2.9.4 ReadAccessor::getline](#page-64-1) . . . . . . . . . . . . . . . . . 65 [8.2.10 ReadWriteAccessor class](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66 [8.2.10.1 ReadWriteAccessor::fsync](#page-65-1) . . . . . . . . . . . . . . . 66 [8.2.10.2 ReadWriteAccessor::write](#page-66-0) . . . . . . . . . . . . . . . 67 [8.2.10.3 ReadWriteAccessor::flush](#page-66-1) . . . . . . . . . . . . . . . 67 [8.2.10.4 ReadWriteAccessor::operator«](#page-67-0) . . . . . . . . . . . . 68

[8.3 Update and Removal of Persistent Data](#page-68-0) . . . . . . . . . . . . . . . . . 69 [8.3.1 RegisterApplicationDataUpdateCallback](#page-68-1) . . . . . . . . . . . 69 [8.3.2 UpdatePersistency](#page-68-2) . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.3 ResetPersistency](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4 Handle Classes](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.1 SharedHandle Class](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . 70 [8.4.1.1 SharedHandle::SharedHandle](#page-70-0) . . . . . . . . . . . . . 71 [8.4.1.2 SharedHandle::operator=](#page-71-0) . . . . . . . . . . . . . . . 72 [8.4.1.3 SharedHandle::Operator->](#page-71-1) . . . . . . . . . . . . . . . 72 [8.4.2 UniqueHandle Class](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [8.4.2.1 UniqueHandle::UniqueHandle](#page-72-1) . . . . . . . . . . . . . 73 [8.4.2.2 UniqueHandle::operator=](#page-73-0) . . . . . . . . . . . . . . . 74 [8.4.2.3 UniqueHandle::Operator->](#page-74-0) . . . . . . . . . . . . . . . 75 [8.4.2.4 UniqueHandle::Operator\\*](#page-75-0) . . . . . . . . . . . . . . . 76

[8.5 Errors](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.5.1 PerErrc](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.5.2 GetPerDomain](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.3 MakeErrorCode](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.4 PerException](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.4.1 PerException::PerException](#page-78-0) . . . . . . . . . . . . . . 79 [8.5.5 PerErrorDomain](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.5.5.1 PerErrorDomain::PerErrorDomain](#page-79-0) . . . . . . . . . . . 80 [8.5.5.2 PerErrorDomain::Name](#page-79-1) . . . . . . . . . . . . . . . . 80 [8.5.5.3 PerErrorDomain::Message](#page-79-2) . . . . . . . . . . . . . . . 80 [8.5.5.4 PerErrorDomain::ThrowAsException](#page-80-0) . . . . . . . . . 81

[A Not applicable requirements](#page-80-1) 81

[B Mentioned Class Tables](#page-80-2) 81

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-5-0"></span>**1 Introduction and functional overview**

<span id="page-5-1"></span>**2 Acronyms and Abbreviations**

KVS [Key-Value Storage](#page-5-6)

**Abbreviation / Acronym Description**

**Terms Description**

<span id="page-5-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-5-10"></span>[2] Specification of Manifest

<span id="page-5-5"></span>[1] Glossary

6 of 96

[tency](#page-5-4) that are not included in the [\[1,](#page-5-5) AUTOSAR glossary].

<span id="page-5-9"></span>File Storage A set of files that are stored persistently.

within the Adaptive Platform.

cycles.

This document is the software specification of the [Persistency](#page-5-4) functional cluster

[Persistency](#page-5-4) offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition

The [Persistency](#page-5-4) functional cluster will typically be implemented as a library that runs within a [Process](#page-91-0) of an Adaptive Application, with the rights of that [Process](#page-91-0).

The glossary below includes acronyms and abbreviations relevant to the [Persis-](#page-5-4)

<span id="page-5-7"></span>Key-Value Pair A key with an associated value, to be stored in a [Key-Value](#page-5-6)

<span id="page-5-4"></span>Persistency The functional cluster described in this document, which han-

— AUTOSAR CONFIDENTIAL —

<span id="page-5-8"></span>[Key-Value Storages](#page-5-6). Persistent Data Data that is stored in the persistent memory that can be accessed

by one [Process](#page-91-0).

one [Process](#page-91-0).

<span id="page-5-3"></span>**3.1 Input documents & related standards and norms**

<span id="page-5-6"></span>Key-Value Storage A set of [key-value pairs](#page-5-7) that are stored persistently.

[Storage](#page-5-6) together with the type of the value.

dles [persistent data](#page-5-8) of AUTOSAR Adaptive Applications and other functional clusters in [File Storages](#page-5-9) and

[Persistency](#page-5-4) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-91-0)es is not supported as the data is owned exclusively by

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-6-4"></span>[3] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

<span id="page-6-5"></span>[4] General Requirements specific to Adaptive Platform

AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-6-6"></span>[5] Requirements on Update and Configuration Management

<span id="page-6-7"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

• The configuration of encryption for [Persistency](#page-5-4) is not defined in [\[2\]](#page-5-10).

There are several constraints on the [Persistency](#page-5-4) configuration that need to be observed by the tooling which creates/processes this part of the Execution Manifest.

Modern embedded controllers use flash memory and similar hardware to store data. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses.

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash [d](#page-5-4)river that takes care of wear leveling, such that a typical implementation of the [Per-](#page-5-4)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

In the end, the cell will produce arbitrary values on each read access.

<span id="page-6-8"></span>[7] Specification of Platform Types for Adaptive Platform

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-6-0"></span>**4 Constraints and assumptions**

<span id="page-6-2"></span>**4.2 Constraints on Configuration**

<span id="page-6-3"></span>**4.3 Direct Access to Storage Hardware**

These constraints are defined in [\[2\]](#page-5-10).

over the whole memory area.

7 of 96

AUTOSAR\_SWS\_CoreTypes

<span id="page-6-1"></span>**4.1 Limitations**

<span id="page-6-9"></span>[8] Specification of Core Types for Adaptive Platform

[\[SWS\\_PER\\_NA\]](#page-80-3)

[\[SWS\\_PER\\_NA\]](#page-80-3)

Document ID 858: AUTOSAR\_SWS\_Persistency

[sistency](#page-5-4) will not have to care about the wear leveling. This use case is therefore not

The [Persistency](#page-5-4) is (at least partially) compiled as part of an [Executable](#page-82-0) of an Adaptive Application, and therefore also executed as part of a [Process](#page-91-0), which

For the implementation of redundancy and security purposes, the [Persistency](#page-5-4) ac-

For the installation, update, and deletion of persisted data, the [Persistency](#page-5-4) interacts

The following table references the features specified in [\[3\]](#page-6-4), [\[4\]](#page-6-5), [\[5\]](#page-6-6) and links to the

**Feature Description Satisfied by**

source code portability for AUTOSAR Adaptive

<span id="page-7-6"></span><span id="page-7-5"></span><span id="page-7-2"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with C++11. [\[SWS\\_PER\\_NA\]](#page-80-3) **[RS\_AP\_00115]** Namespaces. [\[SWS\\_PER\\_00002\]](#page-34-3) **[RS\_AP\_00116]** Header file name. [\[SWS\\_PER\\_NA\]](#page-80-3)

— AUTOSAR CONFIDENTIAL —

described in any detail in this specification.

<span id="page-7-1"></span>**6 Requirements Tracing**

fulfillments of these.

8 of 96

<span id="page-7-0"></span>**5 Dependencies to other modules**

cesses services of the Adaptive Crypto Interface.

with the Update and Configuration Management (UCM).

<span id="page-7-3"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall support

<span id="page-7-4"></span>**[RS\_AP\_00113]** API specification shall comply with selected coding

applications.

guidelines.

creates an implicit dependency on the Execution Management.

> [\[SWS\\_PER\\_00043\]](#page-38-3) [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00106\]](#page-60-3) [\[SWS\\_PER\\_00107\]](#page-60-4) [\[SWS\\_PER\\_00108\]](#page-60-5) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00126\]](#page-67-2) [\[SWS\\_PER\\_00127\]](#page-46-3) [\[SWS\\_PER\\_00128\]](#page-46-4) [\[SWS\\_PER\\_00140\]](#page-61-2) [\[SWS\\_PER\\_00142\]](#page-61-3) [\[SWS\\_PER\\_00143\]](#page-62-2) [\[SWS\\_PER\\_00144\]](#page-45-3) [\[SWS\\_PER\\_00145\]](#page-45-4) [\[SWS\\_PER\\_00162\]](#page-58-2) [\[SWS\\_PER\\_00163\]](#page-59-1) [\[SWS\\_PER\\_00164\]](#page-59-2) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00167\]](#page-63-3) [\[SWS\\_PER\\_00168\]](#page-63-4) [\[SWS\\_PER\\_00313\]](#page-79-3) [\[SWS\\_PER\\_00314\]](#page-79-4) [\[SWS\\_PER\\_00315\]](#page-79-5) [\[SWS\\_PER\\_00323\]](#page-37-2) [\[SWS\\_PER\\_00325\]](#page-37-3) [\[SWS\\_PER\\_00327\]](#page-47-2) [\[SWS\\_PER\\_00329\]](#page-48-3) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2)

<span id="page-8-0"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_PER\\_00042\]](#page-38-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00345\]](#page-56-2) [\[SWS\\_PER\\_00347\]](#page-57-2) [\[SWS\\_PER\\_00351\]](#page-77-3) [\[SWS\\_PER\\_00352\]](#page-77-4) [\[SWS\\_PER\\_00357\]](#page-68-3) [\[SWS\\_PER\\_00358\]](#page-69-3) [\[SWS\\_PER\\_00360\]](#page-74-1) [\[SWS\\_PER\\_00361\]](#page-74-2) [\[SWS\\_PER\\_00363\]](#page-71-2) [\[SWS\\_PER\\_00364\]](#page-72-2) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00368\]](#page-71-3) [\[SWS\\_PER\\_00370\]](#page-71-4) [\[SWS\\_PER\\_00372\]](#page-73-1) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2) [\[SWS\\_PER\\_00400\]](#page-75-1) [\[SWS\\_PER\\_00401\]](#page-75-2)

> [\[SWS\\_PER\\_00043\]](#page-38-3) [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00050\]](#page-37-4) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00106\]](#page-60-3) [\[SWS\\_PER\\_00107\]](#page-60-4) [\[SWS\\_PER\\_00108\]](#page-60-5) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00124\]](#page-66-3) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00126\]](#page-67-2)

<span id="page-9-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-38-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00127\]](#page-46-3) [\[SWS\\_PER\\_00128\]](#page-46-4) [\[SWS\\_PER\\_00140\]](#page-61-2) [\[SWS\\_PER\\_00141\]](#page-62-3) [\[SWS\\_PER\\_00142\]](#page-61-3) [\[SWS\\_PER\\_00143\]](#page-62-2) [\[SWS\\_PER\\_00144\]](#page-45-3) [\[SWS\\_PER\\_00145\]](#page-45-4) [\[SWS\\_PER\\_00162\]](#page-58-2) [\[SWS\\_PER\\_00163\]](#page-59-1) [\[SWS\\_PER\\_00164\]](#page-59-2) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00167\]](#page-63-3) [\[SWS\\_PER\\_00168\]](#page-63-4) [\[SWS\\_PER\\_00313\]](#page-79-3) [\[SWS\\_PER\\_00314\]](#page-79-4) [\[SWS\\_PER\\_00315\]](#page-79-5) [\[SWS\\_PER\\_00322\]](#page-36-2) [\[SWS\\_PER\\_00323\]](#page-37-2) [\[SWS\\_PER\\_00324\]](#page-36-3) [\[SWS\\_PER\\_00325\]](#page-37-3) [\[SWS\\_PER\\_00326\]](#page-47-3) [\[SWS\\_PER\\_00327\]](#page-47-2) [\[SWS\\_PER\\_00328\]](#page-47-4) [\[SWS\\_PER\\_00329\]](#page-48-3) [\[SWS\\_PER\\_00330\]](#page-48-4) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00344\]](#page-56-3) [\[SWS\\_PER\\_00345\]](#page-56-2) [\[SWS\\_PER\\_00346\]](#page-56-4) [\[SWS\\_PER\\_00347\]](#page-57-2) [\[SWS\\_PER\\_00348\]](#page-57-3) [\[SWS\\_PER\\_00350\]](#page-80-4) [\[SWS\\_PER\\_00351\]](#page-77-3) [\[SWS\\_PER\\_00352\]](#page-77-4) [\[SWS\\_PER\\_00355\]](#page-78-2) [\[SWS\\_PER\\_00356\]](#page-68-4) [\[SWS\\_PER\\_00357\]](#page-68-3) [\[SWS\\_PER\\_00358\]](#page-69-3) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00367\]](#page-70-1)

11 of 96

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00368\]](#page-71-3) [\[SWS\\_PER\\_00369\]](#page-70-2) [\[SWS\\_PER\\_00370\]](#page-71-4) [\[SWS\\_PER\\_00371\]](#page-72-3) [\[SWS\\_PER\\_00372\]](#page-73-1) [\[SWS\\_PER\\_00373\]](#page-73-2) [\[SWS\\_PER\\_00374\]](#page-73-3) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2)

> [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00126\]](#page-67-2) [\[SWS\\_PER\\_00127\]](#page-46-3) [\[SWS\\_PER\\_00128\]](#page-46-4) [\[SWS\\_PER\\_00144\]](#page-45-3) [\[SWS\\_PER\\_00145\]](#page-45-4) [\[SWS\\_PER\\_00163\]](#page-59-1) [\[SWS\\_PER\\_00164\]](#page-59-2) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00315\]](#page-79-5) [\[SWS\\_PER\\_00322\]](#page-36-2)

<span id="page-11-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-38-3)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00323\]](#page-37-2) [\[SWS\\_PER\\_00326\]](#page-47-3) [\[SWS\\_PER\\_00327\]](#page-47-2) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00344\]](#page-56-3) [\[SWS\\_PER\\_00345\]](#page-56-2) [\[SWS\\_PER\\_00350\]](#page-80-4) [\[SWS\\_PER\\_00351\]](#page-77-3) [\[SWS\\_PER\\_00355\]](#page-78-2) [\[SWS\\_PER\\_00356\]](#page-68-4) [\[SWS\\_PER\\_00367\]](#page-70-1) [\[SWS\\_PER\\_00368\]](#page-71-3) [\[SWS\\_PER\\_00369\]](#page-70-2) [\[SWS\\_PER\\_00370\]](#page-71-4) [\[SWS\\_PER\\_00371\]](#page-72-3) [\[SWS\\_PER\\_00372\]](#page-73-1) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2)

> [\[SWS\\_PER\\_00147\]](#page-58-3) [\[SWS\\_PER\\_00180\]](#page-54-2) [\[SWS\\_PER\\_00181\]](#page-55-3) [\[SWS\\_PER\\_00182\]](#page-55-4) [\[SWS\\_PER\\_00311\]](#page-76-2) [\[SWS\\_PER\\_00312\]](#page-78-3) [\[SWS\\_PER\\_00339\]](#page-36-4) [\[SWS\\_PER\\_00340\]](#page-46-5) [\[SWS\\_PER\\_00341\]](#page-55-5) [\[SWS\\_PER\\_00342\]](#page-63-5) [\[SWS\\_PER\\_00343\]](#page-65-3) [\[SWS\\_PER\\_00354\]](#page-77-5) [\[SWS\\_PER\\_00359\]](#page-72-4) [\[SWS\\_PER\\_00362\]](#page-69-4)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-12-0"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-57-4)

<span id="page-12-1"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_PER\\_NA\]](#page-80-3)

— AUTOSAR CONFIDENTIAL —

> [\[SWS\\_PER\\_00043\]](#page-38-3) [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00311\]](#page-76-2) [\[SWS\\_PER\\_00312\]](#page-78-3) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00354\]](#page-77-5) [\[SWS\\_PER\\_00356\]](#page-68-4) [\[SWS\\_PER\\_00357\]](#page-68-3) [\[SWS\\_PER\\_00358\]](#page-69-3) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2)

<span id="page-13-0"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-38-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00357\]](#page-68-3) [\[SWS\\_PER\\_00358\]](#page-69-3) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2)

> [\[SWS\\_PER\\_00042\]](#page-38-2) [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00050\]](#page-37-4) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00322\]](#page-36-2) [\[SWS\\_PER\\_00326\]](#page-47-3) [\[SWS\\_PER\\_00330\]](#page-48-4) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-14-0"></span>**[RS\_AP\_00128]** Use of exceptions in API. [\[SWS\\_PER\\_00044\]](#page-39-1)

<span id="page-14-1"></span>**[RS\_AP\_00129]** Public types defined by functional clusters shall be

memory allocation.

15 of 96

designed to allow implementation without dynamic

— AUTOSAR CONFIDENTIAL —

> [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00344\]](#page-56-3) [\[SWS\\_PER\\_00348\]](#page-57-3) [\[SWS\\_PER\\_00360\]](#page-74-1) [\[SWS\\_PER\\_00361\]](#page-74-2) [\[SWS\\_PER\\_00363\]](#page-71-2) [\[SWS\\_PER\\_00364\]](#page-72-2) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00367\]](#page-70-1) [\[SWS\\_PER\\_00369\]](#page-70-2) [\[SWS\\_PER\\_00371\]](#page-72-3) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2) [\[SWS\\_PER\\_00400\]](#page-75-1) [\[SWS\\_PER\\_00401\]](#page-75-2)

[\[SWS\\_PER\\_NA\]](#page-80-3)

[\[SWS\\_PER\\_00043\]](#page-38-3) [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00050\]](#page-37-4) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00106\]](#page-60-3) [\[SWS\\_PER\\_00107\]](#page-60-4) [\[SWS\\_PER\\_00108\]](#page-60-5) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00124\]](#page-66-3) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00126\]](#page-67-2)

<span id="page-15-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall represent a rich

16 of 96

and modern programming environment.

<span id="page-15-2"></span><span id="page-15-0"></span>**[RS\_AP\_00131]** Use of verbal forms to express requirement levels. [\[SWS\\_PER\\_NA\]](#page-80-3) **[RS\_AP\_00132]** Usage of noexcept keyword. [\[SWS\\_PER\\_00042\]](#page-38-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00127\]](#page-46-3) [\[SWS\\_PER\\_00128\]](#page-46-4) [\[SWS\\_PER\\_00140\]](#page-61-2) [\[SWS\\_PER\\_00141\]](#page-62-3) [\[SWS\\_PER\\_00142\]](#page-61-3) [\[SWS\\_PER\\_00143\]](#page-62-2) [\[SWS\\_PER\\_00162\]](#page-58-2) [\[SWS\\_PER\\_00163\]](#page-59-1) [\[SWS\\_PER\\_00164\]](#page-59-2) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00167\]](#page-63-3) [\[SWS\\_PER\\_00168\]](#page-63-4) [\[SWS\\_PER\\_00313\]](#page-79-3) [\[SWS\\_PER\\_00314\]](#page-79-4) [\[SWS\\_PER\\_00315\]](#page-79-5) [\[SWS\\_PER\\_00322\]](#page-36-2) [\[SWS\\_PER\\_00323\]](#page-37-2) [\[SWS\\_PER\\_00326\]](#page-47-3) [\[SWS\\_PER\\_00327\]](#page-47-2) [\[SWS\\_PER\\_00330\]](#page-48-4) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00344\]](#page-56-3) [\[SWS\\_PER\\_00345\]](#page-56-2) [\[SWS\\_PER\\_00348\]](#page-57-3) [\[SWS\\_PER\\_00351\]](#page-77-3) [\[SWS\\_PER\\_00352\]](#page-77-4) [\[SWS\\_PER\\_00355\]](#page-78-2) [\[SWS\\_PER\\_00356\]](#page-68-4) [\[SWS\\_PER\\_00357\]](#page-68-3) [\[SWS\\_PER\\_00358\]](#page-69-3) [\[SWS\\_PER\\_00360\]](#page-74-1) [\[SWS\\_PER\\_00361\]](#page-74-2) [\[SWS\\_PER\\_00363\]](#page-71-2) [\[SWS\\_PER\\_00364\]](#page-72-2) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00367\]](#page-70-1) [\[SWS\\_PER\\_00368\]](#page-71-3) [\[SWS\\_PER\\_00369\]](#page-70-2) [\[SWS\\_PER\\_00370\]](#page-71-4) [\[SWS\\_PER\\_00371\]](#page-72-3) [\[SWS\\_PER\\_00372\]](#page-73-1) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2) [\[SWS\\_PER\\_00400\]](#page-75-1) [\[SWS\\_PER\\_00401\]](#page-75-2)

17 of 96

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00330\]](#page-48-4) [\[SWS\\_PER\\_00348\]](#page-57-3)

> [\[SWS\\_PER\\_00106\]](#page-60-3) [\[SWS\\_PER\\_00107\]](#page-60-4) [\[SWS\\_PER\\_00108\]](#page-60-5) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00124\]](#page-66-3) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00126\]](#page-67-2) [\[SWS\\_PER\\_00127\]](#page-46-3) [\[SWS\\_PER\\_00128\]](#page-46-4) [\[SWS\\_PER\\_00140\]](#page-61-2) [\[SWS\\_PER\\_00141\]](#page-62-3) [\[SWS\\_PER\\_00142\]](#page-61-3) [\[SWS\\_PER\\_00143\]](#page-62-2) [\[SWS\\_PER\\_00144\]](#page-45-3) [\[SWS\\_PER\\_00145\]](#page-45-4) [\[SWS\\_PER\\_00162\]](#page-58-2) [\[SWS\\_PER\\_00163\]](#page-59-1) [\[SWS\\_PER\\_00164\]](#page-59-2) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00167\]](#page-63-3) [\[SWS\\_PER\\_00168\]](#page-63-4) [\[SWS\\_PER\\_00302\]](#page-32-3) [\[SWS\\_PER\\_00303\]](#page-32-4) [\[SWS\\_PER\\_00304\]](#page-32-5) [\[SWS\\_PER\\_00309\]](#page-23-1) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00349\]](#page-78-4) [\[SWS\\_PER\\_00353\]](#page-79-6) [\[SWS\\_PER\\_00360\]](#page-74-1) [\[SWS\\_PER\\_00361\]](#page-74-2) [\[SWS\\_PER\\_00363\]](#page-71-2) [\[SWS\\_PER\\_00364\]](#page-72-2) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2) [\[SWS\\_PER\\_00400\]](#page-75-1) [\[SWS\\_PER\\_00401\]](#page-75-2)

<span id="page-17-1"></span>**[RS\_AP\_00134]** Library destructors shall be tagged with noexcept. [\[SWS\\_PER\\_00050\]](#page-37-4)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-17-0"></span>**[RS\_PER\_00001]** Persistency shall support storage of persistent

data

> [\[SWS\\_PER\\_00049\]](#page-41-3) [\[SWS\\_PER\\_00050\]](#page-37-4) [\[SWS\\_PER\\_00322\]](#page-36-2) [\[SWS\\_PER\\_00323\]](#page-37-2) [\[SWS\\_PER\\_00324\]](#page-36-3) [\[SWS\\_PER\\_00325\]](#page-37-3) [\[SWS\\_PER\\_00339\]](#page-36-4) [\[SWS\\_PER\\_00344\]](#page-56-3) [\[SWS\\_PER\\_00345\]](#page-56-2) [\[SWS\\_PER\\_00346\]](#page-56-4) [\[SWS\\_PER\\_00347\]](#page-57-2) [\[SWS\\_PER\\_00348\]](#page-57-3) [\[SWS\\_PER\\_00359\]](#page-72-4) [\[SWS\\_PER\\_00360\]](#page-74-1) [\[SWS\\_PER\\_00361\]](#page-74-2) [\[SWS\\_PER\\_00362\]](#page-69-4) [\[SWS\\_PER\\_00363\]](#page-71-2) [\[SWS\\_PER\\_00364\]](#page-72-2) [\[SWS\\_PER\\_00365\]](#page-42-1) [\[SWS\\_PER\\_00371\]](#page-72-3) [\[SWS\\_PER\\_00372\]](#page-73-1) [\[SWS\\_PER\\_00373\]](#page-73-2) [\[SWS\\_PER\\_00374\]](#page-73-3) [\[SWS\\_PER\\_00400\]](#page-75-1) [\[SWS\\_PER\\_00401\]](#page-75-2)

> [\[SWS\\_PER\\_00042\]](#page-38-2) [\[SWS\\_PER\\_00043\]](#page-38-3) [\[SWS\\_PER\\_00044\]](#page-39-1) [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00146\]](#page-57-4) [\[SWS\\_PER\\_00147\]](#page-58-3) [\[SWS\\_PER\\_00180\]](#page-54-2) [\[SWS\\_PER\\_00181\]](#page-55-3) [\[SWS\\_PER\\_00182\]](#page-55-4) [\[SWS\\_PER\\_00331\]](#page-36-5) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00341\]](#page-55-5) [\[SWS\\_PER\\_00360\]](#page-74-1) [\[SWS\\_PER\\_00361\]](#page-74-2) [\[SWS\\_PER\\_00363\]](#page-71-2) [\[SWS\\_PER\\_00364\]](#page-72-2) [\[SWS\\_PER\\_00400\]](#page-75-1) [\[SWS\\_PER\\_00401\]](#page-75-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-18-1"></span>**[RS\_PER\_00002]** Persistency shall support to retrieve data that has

<span id="page-18-0"></span>**[RS\_PER\_00003]** Persistency shall support identification of data using a unique identifier

— AUTOSAR CONFIDENTIAL —

19 of 96

been persistently stored on a platform instance

> [\[SWS\\_PER\\_00106\]](#page-60-3) [\[SWS\\_PER\\_00107\]](#page-60-4) [\[SWS\\_PER\\_00108\]](#page-60-5) [\[SWS\\_PER\\_00110\]](#page-48-2) [\[SWS\\_PER\\_00111\]](#page-49-2) [\[SWS\\_PER\\_00112\]](#page-49-3) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00119\]](#page-64-2) [\[SWS\\_PER\\_00122\]](#page-65-2) [\[SWS\\_PER\\_00124\]](#page-66-3) [\[SWS\\_PER\\_00125\]](#page-67-1) [\[SWS\\_PER\\_00126\]](#page-67-2) [\[SWS\\_PER\\_00127\]](#page-46-3) [\[SWS\\_PER\\_00128\]](#page-46-4) [\[SWS\\_PER\\_00140\]](#page-61-2) [\[SWS\\_PER\\_00141\]](#page-62-3) [\[SWS\\_PER\\_00142\]](#page-61-3) [\[SWS\\_PER\\_00143\]](#page-62-2) [\[SWS\\_PER\\_00144\]](#page-45-3) [\[SWS\\_PER\\_00145\]](#page-45-4) [\[SWS\\_PER\\_00162\]](#page-58-2) [\[SWS\\_PER\\_00163\]](#page-59-1) [\[SWS\\_PER\\_00164\]](#page-59-2) [\[SWS\\_PER\\_00165\]](#page-64-3) [\[SWS\\_PER\\_00166\]](#page-66-2) [\[SWS\\_PER\\_00167\]](#page-63-3) [\[SWS\\_PER\\_00168\]](#page-63-4) [\[SWS\\_PER\\_00326\]](#page-47-3) [\[SWS\\_PER\\_00327\]](#page-47-2) [\[SWS\\_PER\\_00328\]](#page-47-4) [\[SWS\\_PER\\_00329\]](#page-48-3) [\[SWS\\_PER\\_00330\]](#page-48-4) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00337\]](#page-50-2) [\[SWS\\_PER\\_00338\]](#page-50-3) [\[SWS\\_PER\\_00340\]](#page-46-5) [\[SWS\\_PER\\_00342\]](#page-63-5) [\[SWS\\_PER\\_00343\]](#page-65-3) [\[SWS\\_PER\\_00367\]](#page-70-1) [\[SWS\\_PER\\_00368\]](#page-71-3) [\[SWS\\_PER\\_00369\]](#page-70-2) [\[SWS\\_PER\\_00370\]](#page-71-4) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2)

> [\[SWS\\_PER\\_00210\]](#page-23-2) [\[SWS\\_PER\\_00211\]](#page-23-3)

> [\[SWS\\_PER\\_00221\]](#page-24-2) [\[SWS\\_PER\\_00317\]](#page-24-3) [\[SWS\\_PER\\_00318\]](#page-24-4) [\[SWS\\_PER\\_00319\]](#page-24-5)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-19-2"></span>**[RS\_PER\_00004]** Persistency shall support access to file-like

<span id="page-19-0"></span>**[RS\_PER\_00005]** Persistency shall support encryption/decryption of

corruption in persistent memory

— AUTOSAR CONFIDENTIAL —

persistent data

20 of 96

<span id="page-19-1"></span>**[RS\_PER\_00008]** Persistency shall support detection of data

structures

> [\[SWS\\_PER\\_00222\]](#page-24-6) [\[SWS\\_PER\\_00317\]](#page-24-3) [\[SWS\\_PER\\_00318\]](#page-24-4) [\[SWS\\_PER\\_00319\]](#page-24-5)

> [\[SWS\\_PER\\_00046\]](#page-40-2) [\[SWS\\_PER\\_00047\]](#page-40-3) [\[SWS\\_PER\\_00048\]](#page-41-2) [\[SWS\\_PER\\_00052\]](#page-34-4) [\[SWS\\_PER\\_00113\]](#page-51-1) [\[SWS\\_PER\\_00114\]](#page-52-1) [\[SWS\\_PER\\_00115\]](#page-53-1) [\[SWS\\_PER\\_00116\]](#page-43-3) [\[SWS\\_PER\\_00210\]](#page-23-2) [\[SWS\\_PER\\_00211\]](#page-23-3) [\[SWS\\_PER\\_00251\]](#page-26-0) [\[SWS\\_PER\\_00252\]](#page-27-2) [\[SWS\\_PER\\_00253\]](#page-28-1) [\[SWS\\_PER\\_00254\]](#page-28-2) [\[SWS\\_PER\\_00265\]](#page-28-3) [\[SWS\\_PER\\_00266\]](#page-28-4) [\[SWS\\_PER\\_00267\]](#page-28-5) [\[SWS\\_PER\\_00275\]](#page-30-1) [\[SWS\\_PER\\_00277\]](#page-30-2) [\[SWS\\_PER\\_00281\]](#page-31-1) [\[SWS\\_PER\\_00283\]](#page-31-2) [\[SWS\\_PER\\_00304\]](#page-32-5) [\[SWS\\_PER\\_00317\]](#page-24-3) [\[SWS\\_PER\\_00318\]](#page-24-4) [\[SWS\\_PER\\_00319\]](#page-24-5) [\[SWS\\_PER\\_00320\]](#page-32-6) [\[SWS\\_PER\\_00321\]](#page-33-0) [\[SWS\\_PER\\_00332\]](#page-39-2) [\[SWS\\_PER\\_00333\]](#page-35-2) [\[SWS\\_PER\\_00334\]](#page-35-3) [\[SWS\\_PER\\_00335\]](#page-43-4) [\[SWS\\_PER\\_00336\]](#page-44-2) [\[SWS\\_PER\\_00375\]](#page-51-2) [\[SWS\\_PER\\_00376\]](#page-52-2) [\[SWS\\_PER\\_00377\]](#page-53-2) [\[SWS\\_PER\\_00378\]](#page-25-0) [\[SWS\\_PER\\_00379\]](#page-25-1) [\[SWS\\_PER\\_00380\]](#page-26-1) [\[SWS\\_PER\\_00381\]](#page-26-2) [\[SWS\\_PER\\_00382\]](#page-27-3) [\[SWS\\_PER\\_00383\]](#page-27-4) [\[SWS\\_PER\\_00384\]](#page-28-6) [\[SWS\\_PER\\_00385\]](#page-28-7) [\[SWS\\_PER\\_00386\]](#page-29-2) [\[SWS\\_PER\\_00387\]](#page-29-3) [\[SWS\\_PER\\_00388\]](#page-29-4) [\[SWS\\_PER\\_00389\]](#page-29-5)

<span id="page-20-1"></span>**[RS\_PER\_00009]** Persistency shall support data recovery

21 of 96

mechanisms if persistent data was corrupted

<span id="page-20-0"></span>**[RS\_PER\_00010]** The layout of persistent data shall be configurable [\[SWS\\_PER\\_00044\]](#page-39-1)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

> [\[SWS\\_PER\\_00390\]](#page-29-6) [\[SWS\\_PER\\_00391\]](#page-30-3) [\[SWS\\_PER\\_00392\]](#page-30-4) [\[SWS\\_PER\\_00393\]](#page-30-5) [\[SWS\\_PER\\_00394\]](#page-30-6) [\[SWS\\_PER\\_00395\]](#page-31-3)

> [\[SWS\\_PER\\_00320\]](#page-32-6) [\[SWS\\_PER\\_00321\]](#page-33-0)

> [\[SWS\\_PER\\_00251\]](#page-26-0) [\[SWS\\_PER\\_00252\]](#page-27-2) [\[SWS\\_PER\\_00253\]](#page-28-1) [\[SWS\\_PER\\_00254\]](#page-28-2) [\[SWS\\_PER\\_00265\]](#page-28-3) [\[SWS\\_PER\\_00266\]](#page-28-4) [\[SWS\\_PER\\_00267\]](#page-28-5) [\[SWS\\_PER\\_00379\]](#page-25-1) [\[SWS\\_PER\\_00380\]](#page-26-1) [\[SWS\\_PER\\_00381\]](#page-26-2) [\[SWS\\_PER\\_00382\]](#page-27-3) [\[SWS\\_PER\\_00383\]](#page-27-4) [\[SWS\\_PER\\_00384\]](#page-28-6) [\[SWS\\_PER\\_00385\]](#page-28-7)

<span id="page-21-4"></span>**[RS\_PER\_00011]** Persistency shall be able to ensure and limit the

<span id="page-21-2"></span>**[RS\_PER\_00012]** Persistency shall support installation of persistent

<span id="page-21-1"></span>**[RS\_PER\_00014]** Persistency shall support roll-back of persistent

<span id="page-21-3"></span>**[RS\_PER\_00015]** Persistency shall support removal of persistent

data

data

22 of 96

data

amount of storage used by persisted data

<span id="page-21-0"></span>**[RS\_PER\_00013]** Persistency shall support update of persistent data [\[SWS\\_PER\\_00251\]](#page-26-0)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-25-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-25-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-28-8) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-29-7)

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-25-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-25-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-28-8) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-29-7)

[\[SWS\\_PER\\_00275\]](#page-30-1) [\[SWS\\_PER\\_00277\]](#page-30-2) [\[SWS\\_PER\\_00281\]](#page-31-1) [\[SWS\\_PER\\_00283\]](#page-31-2) [\[SWS\\_PER\\_00356\]](#page-68-4) [\[SWS\\_PER\\_00357\]](#page-68-3) [\[SWS\\_PER\\_00378\]](#page-25-0) [\[SWS\\_PER\\_00379\]](#page-25-1) [\[SWS\\_PER\\_00380\]](#page-26-1) [\[SWS\\_PER\\_00381\]](#page-26-2) [\[SWS\\_PER\\_00386\]](#page-29-2) [\[SWS\\_PER\\_00387\]](#page-29-3) [\[SWS\\_PER\\_00388\]](#page-29-4) [\[SWS\\_PER\\_00389\]](#page-29-5) [\[SWS\\_PER\\_00390\]](#page-29-6) [\[SWS\\_PER\\_00391\]](#page-30-3) [\[SWS\\_PER\\_00392\]](#page-30-4) [\[SWS\\_PER\\_00393\]](#page-30-5) [\[SWS\\_PER\\_00394\]](#page-30-6) [\[SWS\\_PER\\_00395\]](#page-31-3)

[\[SWS\\_PER\\_00378\]](#page-25-0) [\[SWS\\_PER\\_00396\]](#page-31-4)

[\[SWS\\_PER\\_00358\]](#page-69-3) [\[SWS\\_PER\\_00397\]](#page-32-7)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-22-0"></span>**7 Functional specification**

sistent memory as shown in [Figure](#page-22-2) [7.1.](#page-22-2)

tive Application. See [section](#page-24-1) [7.4.](#page-24-1)

[Pairs](#page-5-7).

23 of 96

The typical usage of the [Persistency](#page-5-4) within an Adaptive Application is depicted in [Figure](#page-22-2) [7.1.](#page-22-2) As shown there, an Adaptive Application can use a combi-

<span id="page-22-2"></span>**Figure 7.1: Typical usage of [Persistency](#page-5-4) within an Adaptive Application**

The functional cluster [Persistency](#page-5-4) offers two different mechanisms to access per-

[Key-Value Storage](#page-5-6) offers access to one or multiple [Key-Value Storages](#page-5-6) for every [AdaptiveApplicationSwComponentType](#page-81-0). Every [Key-Value Storage](#page-5-6) is represented by a [PortPrototype](#page-90-0) typed by a [PersistencyKeyValueDataba](#page-87-0)[seInterface](#page-87-0) in the application design for the respective [AdaptiveApplication-](#page-81-0)[SwComponentType](#page-81-0). Every [Key-Value Storage](#page-5-6) can hold multiple [Key-Value](#page-5-7)

A [Key-Value Storage](#page-5-6) with predefined [Key-Value Pairs](#page-5-7) can be deployed with default data during installation or update of an Adaptive Application. This operation is triggered by the UCM module (see [\[6\]](#page-6-7)) during installation or update using the deployment information and data provided by the software package of the Adap-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

nation of multiple [Key-Value Storages](#page-5-6) and multiple [File Storages](#page-5-9).

<span id="page-22-1"></span>**7.1 Architecture**

[File Storages](#page-5-9) offer access to a set of files, they are similar to a directory of a file system. Every [File Storage](#page-5-9) is represented by a [PortPrototype](#page-90-0) typed by a [PersistencyFileProxyInterface](#page-86-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-81-0). Every [File Storage](#page-5-9) can hold multiple files as described in [\[2\]](#page-5-10). Similar to the [Key-Value Pairs](#page-5-7) mentioned above, additional files can be created by the Adaptive Application using the [Persis-](#page-5-4)

A [File Storage](#page-5-9) with predefined files with initial content can be deployed during installation or update. This operation is triggered by the UCM module, too. All needed deployment information and files come with the software package of the Adap-

The API specification holds classes for [Key-Value Storage](#page-5-6) and [File Stor](#page-5-9)[age](#page-5-9) access with appropriate creator functions. These receive the identifier (the fully qualified [shortName](#page-92-0) path) of a [PortPrototype](#page-90-0) typed by a [Persisten](#page-87-0)[cyKeyValueDatabaseInterface](#page-87-0) or a [PersistencyFileProxyInterface](#page-86-0) as an ara::core::InstanceSpecifier input parameter (see [8.1.1](#page-34-2) and [8.2.1\)](#page-43-1). Depending on the nature of the [PortPrototype](#page-90-0), the [Key-Value Storage](#page-5-6) or [File](#page-5-9) [Storage](#page-5-9) can be only read (when the [PortPrototype](#page-90-0) is instantiated as [RPort-](#page-92-1)[Prototype](#page-92-1)) or read and written (when the [PortPrototype](#page-90-0) is instantiated as [PR-](#page-82-1)[PortPrototype](#page-82-1)) or only be written (when the [PortPrototype](#page-90-0) is instantiated as

The [Persistency](#page-5-4) shall not provide an additional communication path for applications besides the mechanisms provided by the functional cluster Communication Management (e.g. using ara::com). Therefore, [persistent data](#page-5-8) shall never be shared

<span id="page-23-1"></span>**[SWS\_PER\_00309]**{DRAFT} d [Persistent data](#page-5-8) shall always be local to one [Pro-](#page-91-0)

If [persistent data](#page-5-8) needs to be accessed by multiple [Process](#page-91-0)es (of the same or different applications), it is the duty of the application designer to provide Service

Security requirements of the [Key-Value Storage](#page-5-6) and [File Storage](#page-5-9) are currently

<span id="page-23-2"></span>**[SWS\_PER\_00210]**{DRAFT} d The [Persistency](#page-5-4) cluster shall encrypt data before

<span id="page-23-3"></span>**[SWS\_PER\_00211]**{DRAFT} d The [Persistency](#page-5-4) cluster shall decrypt data after

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

storing it to the persistent memory. c*[\(RS\\_PER\\_00005,](#page-19-0) [RS\\_PER\\_00010\)](#page-20-0)*

reading it from persistent memory. c*[\(RS\\_PER\\_00005,](#page-19-0) [RS\\_PER\\_00010\)](#page-20-0)*

[tency](#page-5-4) API (see [8.2.6.9](#page-51-0) and [8.2.6.11\)](#page-53-0).

tive Application. See section [7.4.](#page-24-1)

between two (or more) [Process](#page-91-0)es.

Interfaces for communication.

<span id="page-23-0"></span>**7.2 Security concepts**

not modeled in [\[2\]](#page-5-10).

24 of 96

[cess](#page-91-0). c*[\(RS\\_PER\\_00001\)](#page-17-0)*

[PPortPrototype](#page-82-2)).

<span id="page-24-0"></span>**7.3 Redundancy concepts**

<span id="page-24-2"></span>*[RS\\_PER\\_00010\)](#page-20-0)*

<span id="page-24-3"></span>[PersistencyDeployment](#page-84-0).[redundancyHandling](#page-84-1).

<span id="page-24-4"></span>[sistencyDeployment](#page-84-0).[redundancyHandling](#page-84-1).

by [m](#page-90-4). c*[\(RS\\_PER\\_00008,](#page-19-1) [RS\\_PER\\_00009,](#page-20-1) [RS\\_PER\\_00010\)](#page-20-0)*

<span id="page-24-1"></span>**7.4 Installation and Update of Persistent Data**

tive Applications with the following phases:

• Update of already installed software

• Installation of new software

25 of 96

<span id="page-24-5"></span>*[RS\\_PER\\_00009,](#page-20-1) [RS\\_PER\\_00010\)](#page-20-0)*

The [Persistency](#page-5-4) functional cluster shall take care of the integrity of the stored data. The measures taken to ensure integrity are configurable. The application designer can use [PersistencyInterface](#page-86-1).[redundancy](#page-86-2) to request redundancy. During deployment, the integrator can define the actual measures taken to ensure integrity using

**[SWS\_PER\_00317]**{DRAFT} d The [Persistency](#page-5-4) cluster shall store redundant information for every [Key-Value Storage](#page-5-6) and every [File Storage](#page-5-9) represented by a [PortPrototype](#page-90-0) typed by a [PersistencyInterface](#page-86-1) where [PersistencyIn](#page-86-1)[terface](#page-86-1).[redundancy](#page-86-2) is set to [redundant](#page-89-0). c*[\(RS\\_PER\\_00008,](#page-19-1) [RS\\_PER\\_00009,](#page-20-1)*

**[SWS\_PER\_00221]**{DRAFT} d The [Persistency](#page-5-4) cluster shall use the redundant information to detect data corruption in the persistent memory. c*[\(RS\\_PER\\_00008\)](#page-19-1)*

<span id="page-24-6"></span>**[SWS\_PER\_00222]**{DRAFT} d The [Persistency](#page-5-4) cluster shall use the redundant

The type of redundancy that is applied by the [Persistency](#page-5-4) functional cluster is defined by the set of [PersistencyRedundancyHandling](#page-90-1) classes aggregated as [Per-](#page-84-0)

**[SWS\_PER\_00318]**{DRAFT} d In case a [PersistencyRedundancyHandling](#page-90-1) aggregated as [PersistencyDeployment](#page-84-0).[redundancyHandling](#page-84-1) is derived as [Per](#page-89-1)[sistencyRedundancyCrc](#page-89-1), the [Persistency](#page-5-4) cluster shall calculate a CRC value with the bit width defined by [length](#page-89-2) when persisting the [Key-Value Storage](#page-5-6) or a file in the [File Storage](#page-5-9), and shall use this CRC to check the [Key-Value](#page-5-6) [Storage](#page-5-6) or the file in the [File Storage](#page-5-9) when it is read back. c*[\(RS\\_PER\\_00008,](#page-19-1)*

**[SWS\_PER\_00319]**{DRAFT} d In case a [PersistencyRedundancyHandling](#page-90-1) aggregated as [PersistencyDeployment](#page-84-0).[redundancyHandling](#page-84-1) is derived as [Per](#page-90-2)[sistencyRedundancyMOutOfN](#page-90-2), the [Persistency](#page-5-4) cluster shall store N copies when persisting the [Key-Value Storage](#page-5-6) or a file in the [File Storage](#page-5-9), and shall check that at least M of the N copies of the [Key-Value Storage](#page-5-6) or the file in the [File Storage](#page-5-9) are identical when it is read back. N is defined by [n](#page-90-3), and M is defined

The Update and Configuration Management handles the life cycle of Adap-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

information to recover corrupted data if possible. c*[\(RS\\_PER\\_00009\)](#page-20-1)*

• Finalization of updated software after the update succeeded

For all these phases, [persistent data](#page-5-8) needs to be handled alongside the application. The Adaptive Application may trigger this handling explicitly by calling UpdatePersistency during the verification phase that follows the installation or update, or rely on the [Persistency](#page-5-4) cluster to do this implicitly when [persistent data](#page-5-8) is accessed (OpenKeyValueStorage/OpenFileStorage). In both cases, the [Per](#page-5-4)[sistency](#page-5-4) cluster will compare the stored manifest version against the current mani-

**[SWS\_PER\_00378]**{DRAFT} d [Persistency](#page-5-4) shall store the [Executable](#page-82-0).[version](#page-82-3) and the [SoftwareCluster](#page-92-2).[version](#page-94-0) of the manifest persistently. c*[\(RS\\_PER\\_00010,](#page-20-0)*

The [Executable](#page-82-0).[version](#page-82-3) is used by [Persistency](#page-5-4) to detect a change of the application (see [\[SWS\\_PER\\_00387\]](#page-29-3)), while the [SoftwareCluster](#page-92-2).[version](#page-94-0) is used to detect a change of the deployed [persistent data](#page-5-8) (see [\[SWS\\_PER\\_00386\]](#page-29-2) and

**[SWS\_PER\_CONSTR\_00001]**{DRAFT} d When the [Executable](#page-82-0).[version](#page-82-3) is increased, the [SoftwareCluster](#page-92-2).[version](#page-94-0) needs to be increased, too. c

The [SoftwareCluster](#page-92-2).[version](#page-94-0) and [Executable](#page-82-0).[version](#page-82-3) are [StrongRevi](#page-95-0)[sionLabelString](#page-95-0)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and a BuildVersion. It is assumed that the first three will be in-

**[SWS\_PER\_CONSTR\_00002]**{DRAFT} d When the [SoftwareCluster](#page-92-2).[version](#page-94-0) or [Executable](#page-82-0).[version](#page-82-3) is increased, the MajorVersion, MinorVersion, or

After installation of the Adaptive Application, the [Persistency](#page-5-4) cluster will install pre-defined [persistent data](#page-5-8) from the manifest. There are different possibili-

• [Persistent data](#page-5-8) can be defined by an application designer within [Persis](#page-87-0)[tencyKeyValueDatabaseInterface](#page-87-0) or [PersistencyFileProxyInter-](#page-86-0)

• [Persistent data](#page-5-8) that was defined by an application designer can be changed by an integrator within [PersistencyKeyValueDatabase](#page-87-1) or [Persistency-](#page-85-0)

<span id="page-25-1"></span>• [Persistent data](#page-5-8) can be directly defined by an integrator within [Persisten-](#page-87-1)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

PatchVersion have to be incremented. c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

<span id="page-25-3"></span>cremented when the version is changed, while the last might be arbitrary.

ties how this [persistent data](#page-5-8) can be defined in the manifest:

[cyKeyValueDatabase](#page-87-1) or [PersistencyFileArray](#page-85-0).

• Roll-back of updated software after the update failed

• Removal of installed software

<span id="page-25-0"></span>fest version, and perform the required action.

*[RS\\_PER\\_00013,](#page-21-0) [RS\\_PER\\_00014\)](#page-21-1)*

*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

<span id="page-25-2"></span>[\[SWS\\_PER\\_00396\]](#page-31-4)).

[face](#page-86-0).

26 of 96

[FileArray](#page-85-0).

**[SWS\_PER\_00379]**{DRAFT} d Elements defined in the deployment data ([Persis](#page-87-1)[tencyKeyValueDatabase](#page-87-1) and [PersistencyFileArray](#page-85-0) and associated classes) shall always be preferred over elements defined in the application design ([Persis](#page-87-0)[tencyKeyValueDatabaseInterface](#page-87-0) and [PersistencyFileProxyInterface](#page-86-0) and associated classes). The latter shall only be used if the former does not exist. c

Please note that the manifest contains separate deployment data for each [Pro](#page-91-0)[cess](#page-91-0) that references the [Executable](#page-82-0). The [Process](#page-91-0) is bound to the deployment data by a mapping class. In case of a [Key-Value Storage](#page-5-6), the [Persisten](#page-87-1)[cyKeyValueDatabase](#page-87-1) is mapped by [PersistencyPortPrototypeToKeyVal](#page-88-0)[ueDatabaseMapping](#page-88-0) to a [Process](#page-91-0) and a [PortPrototype](#page-90-0) typed by a [Persis](#page-87-0)[tencyKeyValueDatabaseInterface](#page-87-0). In case of a [File Storage](#page-5-9), the [Per](#page-85-0)[sistencyFileArray](#page-85-0) is mapped by a [PersistencyPortPrototypeToFileAr](#page-88-1)[rayMapping](#page-88-1) to a [Process](#page-91-0) and a [PortPrototype](#page-90-0) typed by a [Persistency-](#page-86-0)

After an update of the Adaptive Application or the manifest, the [Persistency](#page-5-4) cluster will create a backup of the [persistent data](#page-5-8), and then update the existing

• Existing [persistent data](#page-5-8) is kept unchanged (keepExisting).

• New [persistent data](#page-5-8) is added (keepExisting and overwrite).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9) ([PersistencyCol](#page-83-0)[lectionLevelUpdateStrategyEnum](#page-83-0) – keepExisting or delete) and for a single key or file ([PersistencyElementLevelUpdateStrategyEnum](#page-84-2) – keepExist-

<span id="page-26-0"></span>**[SWS\_PER\_00251]**{DRAFT} d An update strategy defined in the deployment data ([PersistencyDeployment](#page-84-0).[updateStrategy](#page-84-3), [PersistencyKeyVal](#page-88-2)[uePair](#page-88-2).[updateStrategy](#page-88-3), [PersistencyFile](#page-85-1).[updateStrategy](#page-85-2)) shall always be preferred over the update strategy defined in the application design ([Per](#page-86-1)[sistencyInterface](#page-86-1).[updateStrategy](#page-87-2), [PersistencyDataElement](#page-83-1).[updateS](#page-83-2)[trategy](#page-83-2), [PersistencyFileProxy](#page-85-3).[updateStrategy](#page-86-3)). The latter shall only be used if the former does not exist. c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012,](#page-21-2)*

**[SWS\_PER\_00380]**{DRAFT} d An update strategy defined for a single key ([Persis](#page-88-2)[tencyKeyValuePair](#page-88-2).[updateStrategy](#page-88-3), [PersistencyDataElement](#page-83-1).[updateS](#page-83-2)[trategy](#page-83-2)) shall always be preferred over the update strategy defined for the enclosing [Key-Value Storage](#page-5-6) ([PersistencyDeployment](#page-84-0).[updateStrategy](#page-84-3), [Per](#page-86-1)[sistencyInterface](#page-86-1).[updateStrategy](#page-87-2)). The latter shall only be used if the former

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-26-2"></span>does not exist. c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012,](#page-21-2) [RS\\_PER\\_00013\)](#page-21-0)*

*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012,](#page-21-2) [RS\\_PER\\_00013\)](#page-21-0)*

[persistent data](#page-5-8) using one of the following strategies:

• Existing [persistent data](#page-5-8) is replaced (overwrite).

• Existing [persistent data](#page-5-8) is removed (delete).

[FileProxyInterface](#page-86-0).

ing, overwrite, or delete).

<span id="page-26-1"></span>*[RS\\_PER\\_00013\)](#page-21-0)*

**[SWS\_PER\_00381]**{DRAFT} d An update strategy defined for a single file ([Per](#page-85-1)[sistencyFile](#page-85-1).[updateStrategy](#page-85-2), [PersistencyFileProxy](#page-85-3).[updateStrategy](#page-86-3)) shall always be preferred over the update strategy defined for the enclosing [File Storage](#page-5-9) ([PersistencyDeployment](#page-84-0).[updateStrategy](#page-84-3), [PersistencyIn](#page-86-1)[terface](#page-86-1).[updateStrategy](#page-87-2)). The latter shall only be used if the former does not exist.

When the update succeeded, the Update and Configuration Management will finalize the new Adaptive Application. The [Persistency](#page-5-4) cluster is not required

When the update failed, the Update and Configuration Management will revert to the old Adaptive Application and/or manifest. The [Persistency](#page-5-4) cluster will then replace the currently used [persistent data](#page-5-8) by the backup created during the

Finally, to remove [persistent data](#page-5-8) before the Adaptive Application is re-

<span id="page-27-3"></span>**[SWS\_PER\_00382]**{DRAFT} d When a [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-5-4) shall check for the existence of stored data. If no [persistent data](#page-5-8) is found, the [Persistency](#page-5-4) shall initialize the

<span id="page-27-4"></span>**[SWS\_PER\_00383]**{DRAFT} d [Persistency](#page-5-4) shall create a [Key-Value Storage](#page-5-6) for each [PortPrototype](#page-90-0) typed by a [PersistencyKeyValueDatabaseInter](#page-87-0)[face](#page-87-0) that is found in the manifest of a newly installed Adaptive Application. The [Key-Value Storage](#page-5-6) shall be identified at run-time by the [shortName](#page-92-0) path of the [PortPrototype](#page-90-0), passed as InstanceSpecifier to OpenKeyValueStorage.

<span id="page-27-2"></span>**[SWS\_PER\_00252]**{DRAFT} d [Persistency](#page-5-4) shall create an entry in the [Key-Value Storage](#page-5-6) for each [PersistencyKeyValueDatabaseInter](#page-87-0)[face](#page-87-0).[dataElement](#page-87-3) and [PersistencyKeyValueDatabase](#page-87-1).[keyValuePair](#page-87-4) that is found in the manifest of a newly installed or updated Adaptive Application, and for which the update strategy is keepExisting or overwrite. c

[Key-Value Storage](#page-5-6) entries are identified by the key. An entry with identical key might be defined both in the [PersistencyKeyValueDatabaseInterface](#page-87-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

Initialization of [persistent data](#page-5-8) is described in sections [7.4.1.1](#page-27-1) and [7.4.1.2.](#page-28-0)

to do anything, though it could free the resources allocated by the last backup.

moved, the Adaptive Application needs to call ResetPersistency.

c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012,](#page-21-2) [RS\\_PER\\_00013\)](#page-21-0)*

[persistent data](#page-5-8). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

<span id="page-27-0"></span>**7.4.1 Installation of Persistent Data**

<span id="page-27-1"></span>**7.4.1.1 Installation of Key-Value Storage**

c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

28 of 96

update.

and the [PersistencyKeyValueDatabase](#page-87-1), in which case [\[SWS\\_PER\\_00379\]](#page-25-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-26-0) and

**[SWS\_PER\_00253]**{DRAFT} d Entries in the [Key-Value Storage](#page-5-6) shall use the [shortName](#page-92-0) of the [PersistencyDataElement](#page-83-1) and/or [PersistencyKeyValue-](#page-88-2)

<span id="page-28-2"></span>**[SWS\_PER\_00254]**{DRAFT} d Entries in the [Key-Value Storage](#page-5-6) shall be created with the data type defined by the [CppImplementationDataType](#page-81-1) which types the [PersistencyDataElement](#page-83-1) and/or by the [CppImplementationDataType](#page-81-1) referenced as [PersistencyKeyValuePair](#page-88-2).[valueDataType](#page-88-4). c*[\(RS\\_PER\\_00010,](#page-20-0)*

<span id="page-28-6"></span>**[SWS\_PER\_00384]**{DRAFT} d Entries in the [Key-Value Storage](#page-5-6) shall be created with the value taken from the [PersistencyKeyValuePair](#page-88-2).[initValue](#page-88-5) or, if that does not exist, from the [PersistencyDataRequiredComSpec](#page-83-3).[initValue](#page-84-4). c

**[SWS\_PER\_CONSTR\_00003]**{DRAFT} d A manifest is not valid if the value or data type of any [PersistencyKeyValuePair](#page-88-2) or [PersistencyDataElement](#page-83-1) cannot be determined, or if the determined data types are conflicting. c*[\(RS\\_PER\\_00010,](#page-20-0)*

<span id="page-28-7"></span>**[SWS\_PER\_00385]**{DRAFT} d [Persistency](#page-5-4) shall create a [File Storage](#page-5-9) for each [PortPrototype](#page-90-0) typed by a [PersistencyFileProxyInterface](#page-86-0) that is found in the manifest of a newly installed Adaptive Application. The [File Stor](#page-5-9)[age](#page-5-9) shall be identified at run-time by the [shortName](#page-92-0) path of the [PortProto](#page-90-0)[type](#page-90-0), passed as InstanceSpecifier to OpenFileStorage. c*[\(RS\\_PER\\_00010,](#page-20-0)*

<span id="page-28-3"></span>**[SWS\_PER\_00265]**{DRAFT} d [Persistency](#page-5-4) shall create a file in the [File Stor](#page-5-9)[age](#page-5-9) for each [PersistencyFileProxyInterface](#page-86-0).[fileProxy](#page-86-4) and [Persisten](#page-85-0)[cyFileArray](#page-85-0).[file](#page-85-4) that is found in the manifest of a newly installed or updated Adaptive Application, and for which the update strategy is keepExisting or

The files within a [File Storage](#page-5-9) are identified by their name. A file with the same name might be defined both in the [PersistencyFileProxyInterface](#page-86-0) and the [PersistencyFileArray](#page-85-0), in which case [\[SWS\\_PER\\_00379\]](#page-25-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-26-0) and [\[SWS\\_PER\\_00381\]](#page-26-2).

<span id="page-28-4"></span>**[SWS\_PER\_00266]**{DRAFT} d Files in the [File Storage](#page-5-9) shall use the name identified by [PersistencyFileProxy](#page-85-3).[fileName](#page-85-5) and/or [PersistencyFile](#page-85-1).[fileName](#page-85-6).

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-28-1"></span>[\[SWS\\_PER\\_00380\]](#page-26-1).

*[RS\\_PER\\_00012\)](#page-21-2)*

*[RS\\_PER\\_00012\)](#page-21-2)*

*[RS\\_PER\\_00012\)](#page-21-2)*

29 of 96

<span id="page-28-8"></span>*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

<span id="page-28-0"></span>**7.4.1.2 Installation of File Storage**

[Pair](#page-88-2) as key. c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

Invalid manifests should be rejected by the tooling.

overwrite. c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

<span id="page-28-5"></span>c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

**[SWS\_PER\_00267]**{DRAFT} d Files in the [File Storage](#page-5-9) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-94-1)) that is addressed by [PersistencyFile](#page-85-1).[contentUri](#page-85-7) or, if that does not exist, by [Persis](#page-85-3)[tencyFileProxy](#page-85-3).[contentUri](#page-85-8). If that does not exist either, and empty file shall be

<span id="page-29-7"></span>**[SWS\_PER\_CONSTR\_00004]**{DRAFT} d A manifest is invalid if the [shortName](#page-92-0)s of a [PersistencyFileProxy](#page-85-3) and a [PersistencyFile](#page-85-1) with the same file name differs.

<span id="page-29-2"></span>**[SWS\_PER\_00386]**{DRAFT} d When a [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-5-4) shall compare the [Soft](#page-92-2)[wareCluster](#page-92-2).[version](#page-94-0) in the manifest against the stored version. If the version in the manifest is higher than the stored version, the [Persistency](#page-5-4) shall first create a backup of the [persistent data](#page-5-8) and then update the data. c*[\(RS\\_PER\\_00010,](#page-20-0)*

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-5-8) is

**[SWS\_PER\_00387]**{DRAFT} d When a [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-5-4) shall compare the [Exe](#page-82-0)[cutable](#page-82-0).[version](#page-82-3) in the manifest against the stored version. If the version in the manifest is higher than the stored version, the [Persistency](#page-5-4) shall call the function registered by the application using RegisterApplicationDataUpdateCallback for each [Key-Value Storage](#page-5-6) and [File Storage](#page-5-9) that was updated according to

<span id="page-29-4"></span>**[SWS\_PER\_00388]**{DRAFT} d When a new [PortPrototype](#page-90-0) typed by a [Persis](#page-87-0)[tencyKeyValueDatabaseInterface](#page-87-0) is detected in an updated manifest, the [Per](#page-5-4)[sistency](#page-5-4) shall create a [Key-Value Storage](#page-5-6) as specified in [\[SWS\\_PER\\_00383\]](#page-27-4).

<span id="page-29-5"></span>**[SWS\_PER\_00389]**{DRAFT} d When a [PortPrototype](#page-90-0) typed by a [Persisten](#page-87-0)[cyKeyValueDatabaseInterface](#page-87-0) is missing in an updated manifest, the [Persis](#page-5-4)[tency](#page-5-4) shall remove the corresponding [Key-Value Storage](#page-5-6). c*[\(RS\\_PER\\_00010,](#page-20-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

created. c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

Invalid manifests should be rejected by the tooling.

c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00012\)](#page-21-2)*

<span id="page-29-0"></span>**7.4.2 Update of Persistent Data**

<span id="page-29-3"></span>described in sections [7.4.2.1](#page-29-1) and [7.4.2.2.](#page-30-0)

<span id="page-29-1"></span>**7.4.2.1 Update of Key-Value Storage**

c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

<span id="page-29-6"></span>*[RS\\_PER\\_00013\)](#page-21-0)*

30 of 96

[\[SWS\\_PER\\_00386\]](#page-29-2). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

*[RS\\_PER\\_00013\)](#page-21-0)*

**[SWS\_PER\_00390]**{DRAFT} d When a [PersistencyKeyValueDatabaseIn](#page-87-0)[terface](#page-87-0).[dataElement](#page-87-3) and/or a [PersistencyKeyValueDatabase](#page-87-1).[key-](#page-87-4)[ValuePair](#page-87-4) with a new key is detected in an updated manifest, the [Per](#page-5-4)[sistency](#page-5-4) shall create a new entry in the [Key-Value Storage](#page-5-6) as specified in [\[SWS\\_PER\\_00252\]](#page-27-2), [\[SWS\\_PER\\_00253\]](#page-28-1), [\[SWS\\_PER\\_00254\]](#page-28-2), and

<span id="page-30-3"></span>**[SWS\_PER\_00391]**{DRAFT} d When an existing key of a [Key-Value Stor](#page-5-6)[age](#page-5-6) cannot be associated with any [PersistencyKeyValueDatabaseInter](#page-87-0)[face](#page-87-0).[dataElement](#page-87-3) or [PersistencyKeyValueDatabase](#page-87-1).[keyValuePair](#page-87-4) in an updated manifest, and the update strategy of the [PersistencyKeyValueDatabase](#page-87-1) or [PersistencyKeyValueDatabaseInterface](#page-87-0) corresponding to the [Key-Value](#page-5-6) [Storage](#page-5-6) is delete, the [Persistency](#page-5-4) shall remove the entry for that key from the

**[SWS\_PER\_00275]**{DRAFT} d When an existing key of a [Key-Value Storage](#page-5-6) can be associated with a [PersistencyKeyValueDatabaseInterface](#page-87-0).[dataElement](#page-87-3) or [PersistencyKeyValueDatabase](#page-87-1).[keyValuePair](#page-87-4) in an updated manifest, and the update strategy is overwrite, the [Persistency](#page-5-4) shall replace the entry in the [Key-Value Storage](#page-5-6) with the new type and value as specified in [\[SWS\\_PER\\_00254\]](#page-28-2)

An entry with identical key might be defined both in the [PersistencyKey-](#page-87-0)[ValueDatabaseInterface](#page-87-0) and the [PersistencyKeyValueDatabase](#page-87-1), in which case [\[SWS\\_PER\\_00379\]](#page-25-1) applies. The update strategy is determined according to

**[SWS\_PER\_00277]**{DRAFT} d When an existing key of a [Key-Value Storage](#page-5-6) can be associated with a [PersistencyKeyValueDatabaseInterface](#page-87-0).[dataElement](#page-87-3) or [PersistencyKeyValueDatabase](#page-87-1).[keyValuePair](#page-87-4) in an updated manifest, and the update strategy is delete, the [Persistency](#page-5-4) shall remove the entry for that key

Updated keys with the update strategy keepExisting will not be touched during an update. [Persistency](#page-5-4) will neither check the value nor the type of the existing entry.

<span id="page-30-4"></span>**[SWS\_PER\_00392]**{DRAFT} d When a new [PortPrototype](#page-90-0) typed by a [Persis](#page-86-0)[tencyFileProxyInterface](#page-86-0) is detected in an updated manifest, the [Persistency](#page-5-4) shall create a [File Storage](#page-5-9) as specified in [\[SWS\\_PER\\_00385\]](#page-28-7). c*[\(RS\\_PER\\_00010,](#page-20-0)*

<span id="page-30-5"></span>**[SWS\_PER\_00393]**{DRAFT} d When a [PortPrototype](#page-90-0) typed by a [Persistency-](#page-86-0)[FileProxyInterface](#page-86-0) is missing in an updated manifest, the [Persistency](#page-5-4) shall remove the corresponding [File Storage](#page-5-9). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00384\]](#page-28-6). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

[Key-Value Storage](#page-5-6). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

and [\[SWS\\_PER\\_00384\]](#page-28-6). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

from the [Key-Value Storage](#page-5-6). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

<span id="page-30-2"></span>[\[SWS\\_PER\\_00251\]](#page-26-0) and [\[SWS\\_PER\\_00380\]](#page-26-1).

<span id="page-30-0"></span>**7.4.2.2 Update of File Storage**

*[RS\\_PER\\_00013\)](#page-21-0)*

<span id="page-30-6"></span>31 of 96

<span id="page-30-1"></span>The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-26-0).

**[SWS\_PER\_00394]**{DRAFT} d When a [PersistencyFileProxyInter](#page-86-0)[face](#page-86-0).[fileProxy](#page-86-4) and/or [PersistencyFileArray](#page-85-0).[file](#page-85-4) with a new file name is detected in an updated manifest, the [Persistency](#page-5-4) shall create a new file in the [File Storage](#page-5-9) as specified in [\[SWS\\_PER\\_00265\]](#page-28-3), [\[SWS\\_PER\\_00266\]](#page-28-4), and

<span id="page-31-3"></span>**[SWS\_PER\_00395]**{DRAFT} d When an existing file of a [File Storage](#page-5-9) cannot be associated with any [PersistencyFileProxyInterface](#page-86-0).[fileProxy](#page-86-4) or [Per](#page-85-0)[sistencyFileArray](#page-85-0).[file](#page-85-4) in an updated manifest, and the update strategy of the [PersistencyFileArray](#page-85-0) or [PersistencyFileProxyInterface](#page-86-0) corresponding to the [File Storage](#page-5-9) is delete, the [Persistency](#page-5-4) shall remove the file from the

**[SWS\_PER\_00281]**{DRAFT} d When an existing file of a [File Storage](#page-5-9) can be associated with a [PersistencyFileProxyInterface](#page-86-0).[fileProxy](#page-86-4) or [Persisten](#page-85-0)[cyFileArray](#page-85-0).[file](#page-85-4) in an updated manifest, and the update strategy is overwrite, the [Persistency](#page-5-4) shall replace the content of the file in the [File Storage](#page-5-9) with the new content as specified in [\[SWS\\_PER\\_00267\]](#page-28-5). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

A file with the same name might be defined both in the [PersistencyFileProxy-](#page-86-0)[Interface](#page-86-0) and the [PersistencyFileArray](#page-85-0), in which case [\[SWS\\_PER\\_00379\]](#page-25-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-26-0) and

**[SWS\_PER\_00283]**{DRAFT} d When an existing file of a [File Storage](#page-5-9) can be associated with a [PersistencyFileProxyInterface](#page-86-0).[fileProxy](#page-86-4) or [Persisten](#page-85-0)[cyFileArray](#page-85-0).[file](#page-85-4) in an updated manifest, and the update strategy is delete, the [Persistency](#page-5-4) shall remove the file from the [File Storage](#page-5-9). c*[\(RS\\_PER\\_00010,](#page-20-0)*

Updated files with the update strategy keepExisting will not be touched during an

<span id="page-31-4"></span>**[SWS\_PER\_00396]**{DRAFT} d When a [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-5-4) shall compare the [Soft](#page-92-2)[wareCluster](#page-92-2).[version](#page-94-0) in the manifest against the stored version. If the version in the manifest is lower than the stored version, the [Persistency](#page-5-4) shall compare the version in the manifest against the version stored in backup data. If the versions match, the [Persistency](#page-5-4) shall restore the backup. Otherwise, it shall remove all [Key-](#page-5-6)[Value Storages](#page-5-6) and [File Storages](#page-5-9), and re-install the lost [persistent data](#page-5-8).

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

update. [Persistency](#page-5-4) will not check the content of the existing file.

<span id="page-31-0"></span>**7.4.3 Roll-Back of Persistent Data after Failed Update**

Initialization of [persistent data](#page-5-8) is described in section [7.4.1.](#page-27-0)

[\[SWS\\_PER\\_00267\]](#page-28-5). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

[File Storage](#page-5-9). c*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00013\)](#page-21-0)*

<span id="page-31-2"></span>[\[SWS\\_PER\\_00381\]](#page-26-2).

*[RS\\_PER\\_00013\)](#page-21-0)*

c*[\(RS\\_PER\\_00014\)](#page-21-1)*

32 of 96

<span id="page-31-1"></span>The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-26-0).

<span id="page-32-0"></span>**7.4.4 Removal of Persistent Data**

*[\(RS\\_PER\\_00015\)](#page-21-3)*

<span id="page-32-3"></span>[8.1.4.7.](#page-40-0)

<span id="page-32-7"></span>**[SWS\_PER\_00397]**{DRAFT} d When ResetPersistency is called, the [Per](#page-5-4)[sistency](#page-5-4) shall remove all [Key-Value Storages](#page-5-6) and [File Storages](#page-5-9). c

The [Persistency](#page-5-4) cluster supports the following classes of data types in the functions for getting and setting the values of a [Key-Value Storage](#page-5-6). See sections [8.1.4.6](#page-39-0) and

**[SWS\_PER\_00302]**{DRAFT} d The [Persistency](#page-5-4) cluster shall be able to store all

<span id="page-32-4"></span>**[SWS\_PER\_00303]**{DRAFT} d The [Persistency](#page-5-4) cluster shall be able to store seri-

**[SWS\_PER\_00304]**{DRAFT} d The [Persistency](#page-5-4) cluster shall be able to store all [CppImplementationDataType](#page-81-1)s referred via [PersistencyKeyValueDataba](#page-87-0)[seInterface](#page-87-0).[dataTypeForSerialization](#page-87-5) or via [PersistencyKeyValue-](#page-87-0)[DatabaseInterface](#page-87-0).[dataElement](#page-87-3) in the application design of a [Persisten](#page-87-1)[cyKeyValueDatabase](#page-87-1) in the corresponding [Key-Value Storage](#page-5-6). See [\[2\]](#page-5-10). c

The [Persistency](#page-5-4) cluster supports configuration of both an upper and a lower limit

The lower limit may already be defined by the application developer using [Persis-](#page-86-1)

During deployment, the integrator may update the lower limit using [PersistencyDe](#page-84-0)[ployment](#page-84-0).[minimumSustainedSize](#page-84-5) and add an upper limit using [Persistency-](#page-84-0)

**[SWS\_PER\_00320]**{DRAFT} d The [Persistency](#page-5-4) cluster shall ensure that the space configured by [PersistencyDeployment](#page-84-0).[minimumSustainedSize](#page-84-5) is always available for the [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9). c*[\(RS\\_PER\\_00010,](#page-20-0)*

One possibility to achieve this would be to initially allocate the minimum size during deployment, and never reduce the size below this value when [persistent data](#page-5-8) is

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

for the resources used by a [Key-Value Storage](#page-5-6) or a [File Storage](#page-5-9).

data types described in [\[7\]](#page-6-8) in a [Key-Value Storage](#page-5-6). c*[\(RS\\_PER\\_00001\)](#page-17-0)*

alized binary data in a [Key-Value Storage](#page-5-6). c*[\(RS\\_PER\\_00001\)](#page-17-0)*

<span id="page-32-5"></span>This allows the application to store custom data types.

<span id="page-32-2"></span>**7.6 Resource management concepts**

[tencyInterface](#page-86-1).[minimumSustainedSize](#page-86-5).

<span id="page-32-6"></span>[Deployment](#page-84-0).[maximumAllowedSize](#page-84-6).

*[RS\\_PER\\_00011\)](#page-21-4)*

33 of 96

*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00010\)](#page-20-0)*

<span id="page-32-1"></span>**7.5 Supported data types in Key-Value Storage**

removed. But the implementation of the [Persistency](#page-5-4) cluster is free to chose other

**[SWS\_PER\_00321]**{DRAFT} d The [Persistency](#page-5-4) cluster shall ensure that the space actually allocated by a [Key-Value Storage](#page-5-6) or [File Storage](#page-5-9) never surpasses the amount configured by [PersistencyDeployment](#page-84-0).[maximumAllowedSize](#page-84-6). c

This could be ensured by supervising all write accesses to [persistent data](#page-5-8). But again, the implementation of the [Persistency](#page-5-4) cluster is free to chose other appropri-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-33-0"></span>appropriate measures.

ate measures.

34 of 96

*[\(RS\\_PER\\_00010,](#page-20-0) [RS\\_PER\\_00011\)](#page-21-4)*

<span id="page-34-0"></span>**8 API specification**

ods are defined as noexcept.

<span id="page-34-1"></span>**8.1 Key-Value Storage**

<span id="page-34-2"></span>**8.1.1 OpenKeyValueStorage**

<span id="page-34-4"></span>**[SWS\_PER\_00052]**{DRAFT} d

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< Key ValueStorage > >

*Header file:* #include "ara/per/key\_value\_storage.h"

*Description:* Opens a key-value storage.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

35 of 96

[Storage](#page-5-6).

mind:

The API of the [Persistency](#page-5-4) cluster was designed with the following paradigm in the

Still, the APIs for accessing [File Storages](#page-5-9) and [Key-Value Storage](#page-5-6) are com-

**[SWS\_PER\_00002]**{DRAFT} d All specified classes within the [Persistency](#page-5-4) specifi-

The ara::per API is based heavily on the ara::core types defined in [\[8\]](#page-6-9). ara::core::Result is used wherever possible, and because of this, most meth-

This section lists all functions and classes that are required to operate a [Key-Value](#page-5-6)

The following functions are used to get access to a [Key-Value Storage](#page-5-6), to recover as much as possible after it was corrupted, and to reset it to the deployed defaults.

*Syntax:* ara::core::Result<SharedHandle<KeyValueStorage> > OpenKeyValueStorage (ara::core::InstanceSpecifier kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

PersistencyKeyValueDatabaseInterface.

errors defined for Persistency in PerErrc.

A Result, containing a SharedHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

cation shall reside within the C++ namespace ara::per. c*[\(RS\\_AP\\_00115\)](#page-7-2)*

files. This applies especially to the BasicOperations class.

<span id="page-34-3"></span>pletely separate, and therefore divided into separate sections.

*Symbol:* ara::per::OpenKeyValueStorage(ara::core::InstanceSpecifier kvs)

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

• The API to access files is modeled relatively close to the POSIX API for accessing

PersistencyKeyValueDatabaseInterface.

PersistencyKeyValueDatabaseInterface.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

the errors defined for Persistency in PerErrc.

<span id="page-35-0"></span>**8.1.2 RecoverKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Recover an instance of KeyValueStorage.

*Symbol:* ara::per::RecoverKeyValueStorage(ara::core::InstanceSpecifier kvs)

Specifier kvs) noexcept;

or initial value, or might be lost.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Symbol:* ara::per::ResetKeyValueStorage(ara::core::InstanceSpecifier kvs)

Specifier kvs) noexcept;

*Description:* Reset an instance of KeyValueStorage to the initial state.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

when the key-value storage is currently open.

*Syntax:* ara::core::Result<void> RecoverKeyValueStorage (ara::core::Instance

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

This method allows to recover a key-value storage when the redundancy checks fail. It will fail

This method does a best-effort recovery of all keys. After recovery, keys might show outdated

This method allows to reset a key-value storage to the initial state, containing only keys which were deployed from the manifest, with their initial values. It will fail with a kResourceBusyError

with a kResourceBusyError when the key-value storage is currently open.

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

*Syntax:* ara::core::Result<void> ResetKeyValueStorage (ara::core::Instance

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

<span id="page-35-2"></span>**[SWS\_PER\_00333]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-35-1"></span>**8.1.3 ResetKeyValueStorage**

<span id="page-35-3"></span>**[SWS\_PER\_00334]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-36-0"></span>**8.1.4 KeyValueStorage class**

**[SWS\_PER\_00339]**{DRAFT} d

*Symbol:* ara::per::KeyValueStorage *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-36-2"></span>**[SWS\_PER\_00322]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-36-3"></span>**[SWS\_PER\_00324]**{DRAFT} d

37 of 96

*Syntax:* class KeyValueStorage {...}; *Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-36-1"></span>**8.1.4.1 KeyValueStorage::KeyValueStorage**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Move constructor for KeyValueStorage.

*Kind:* class

<span id="page-36-5"></span>from a call to [8.1.1.](#page-34-2)

*[\(RS\\_PER\\_00003\)](#page-18-0)*

This section shows the methods available for a KeyValueStorage object obtained

**[SWS\_PER\_00331]**{DRAFT} d Operations that modify a [Key-Value Storage](#page-5-6) shall only be executed temporarily, such that following operations are aware of the change. The actual storage shall only be updated when SyncToStorage is called. c

Therefore, if the [Key-Value Storage](#page-5-6) is just destructed (also implicitly when the [Process](#page-91-0) terminates), the [Key-Value Storage](#page-5-6) is not updated, and the next time the [Key-Value Storage](#page-5-6) is accessed, the application will see the last saved state.

*Please note:* Threads that access a KVS in parallel need to be aware that changes done by other threads will become visible immediately, and that the effect of Sync-

The last saved state can also be restored using DiscardPendingChanges.

<span id="page-36-4"></span>ToStorage and DiscardPendingChanges affects all threads.

*Description:* The key-value storage contains a set of keys with associated values. .

*Symbol:* ara::per::KeyValueStorage::KeyValueStorage(KeyValueStorage &&kvs)

*Parameters (in):* kvs The KeyValueStorage object to be moved.

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* KeyValueStorage (KeyValueStorage &&kvs) noexcept;

*Kind:* function

*Scope:* class ara::per::KeyValueStorage

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120\)](#page-9-0)*

<span id="page-37-2"></span>**[SWS\_PER\_00323]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-37-3"></span>**[SWS\_PER\_00325]**{DRAFT} d

<span id="page-37-4"></span>**[SWS\_PER\_00050]**{DRAFT} d

38 of 96

*Kind:* function

<span id="page-37-0"></span>**8.1.4.2 KeyValueStorage::operator=**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120\)](#page-9-0)*

<span id="page-37-1"></span>**8.1.4.3 KeyValueStorage::~KeyValueStorage**

*Description:* Move assignment operator for KeyValueStorage.

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* ara::per::KeyValueStorage::KeyValueStorage(const KeyValueStorage &)

*Syntax:* KeyValueStorage (const KeyValueStorage &)=delete;

*Description:* The copy constructor for KeyValueStorage shall not be used.

*Symbol:* ara::per::KeyValueStorage::operator=(KeyValueStorage &&kvs)

*Symbol:* ara::per::KeyValueStorage::operator=(const KeyValueStorage &)

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

*Syntax:* KeyValueStorage& operator= (const KeyValueStorage &)=delete;

*Syntax:* KeyValueStorage& operator= (KeyValueStorage &&kvs) noexcept; *Parameters (in):* kvs The KeyValueStorage object to be moved. *Return value:* KeyValueStorage & The moved KeyValueStorage object.

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a list of available keys, or one of the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ara::per::KeyValueStorage::~KeyValueStorage()

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132,](#page-15-0) [RS\\_AP\\_00134\)](#page-17-1)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllKeys ()

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00129,](#page-14-1)*

*Syntax:* ara::core::Result<bool> HasKey (ara::core::StringView key) const

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* key The key that shall be checked.

*Scope:* class ara::per::KeyValueStorage *Syntax:* ~KeyValueStorage () noexcept;

<span id="page-38-0"></span>**8.1.4.4 KeyValueStorage::GetAllKeys**

*Symbol:* ara::per::KeyValueStorage::GetAllKeys() *Scope:* class ara::per::KeyValueStorage

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-38-1"></span>**8.1.4.5 KeyValueStorage::HasKey**

*Scope:* class ara::per::KeyValueStorage

noexcept;

<span id="page-38-3"></span>**[SWS\_PER\_00043]**{DRAFT} d

*Kind:* function

const noexcept;

ara::core::String > >

*Description:* Returns a list of all currently available keys of the KeyValueStorage.

*Symbol:* ara::per::KeyValueStorage::HasKey(ara::core::StringView key)

<span id="page-38-2"></span>**[SWS\_PER\_00042]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-15-0)*

39 of 96

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Destructor for KeyValueStorage.

or false if it couldn't, or one of the errors defined for

Persistency in PerErrc.

ara::core::Result<void> GetValue (ara::core::StringView key, T &value)

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

4 *Return value:* ara::core::Result< bool > A Result, containing true if the key could be located

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0)*

*Symbol:* ara::per::KeyValueStorage::GetValue(ara::core::StringView key, T &value)

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

This method may be useful to avoid superfluous instantiation of complex types.

ara::core::Result<T> GetValue (ara::core::StringView key) const

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

5

— AUTOSAR CONFIDENTIAL —

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-15-0)*

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Checks if a key exists in the KeyValueStorage.

<span id="page-39-0"></span>**8.1.4.6 KeyValueStorage::GetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

*Header file:* #include "ara/per/key\_value\_storage.h"

const noexcept;

*Parameters (in):* key The key to look up. *Parameters (out):* value The retrieved value.

*Description:* Returns the value assigned to a key of the KeyValueStorage.

<span id="page-39-2"></span>*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Symbol:* ara::per::KeyValueStorage::GetValue(ara::core::StringView key)

<span id="page-39-1"></span>**[SWS\_PER\_00044]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00332]**{DRAFT} d

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

noexcept;

*Kind:* function

containing one of the errors defined for Persistency

4

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

in PerErrc.

ara::core::Result<void> SetValue (ara::core::StringView key, const T

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result, being either the retrieved value or

*Parameters (in):* key The key to look up.

*Description:* Returns the value assigned to a key of the KeyValueStorage.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

This method is mainly useful for primitive types.

*Symbol:* ara::per::KeyValueStorage::SetValue(ara::core::StringView key, const T &value)

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

value The value to store. *Return value:* ara::core::Result< void > A Result, being empty or containing one of the

*Description:* Stores a key in the KeyValueStorage. If a value already exists, it is overwritten, independent of

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-40-0"></span>**8.1.4.7 KeyValueStorage::SetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-40-1"></span>**8.1.4.8 KeyValueStorage::RemoveKey**

<span id="page-40-3"></span>**[SWS\_PER\_00047]**{DRAFT} d

41 of 96

the stored data type.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

&value) noexcept;

<span id="page-40-2"></span>**[SWS\_PER\_00046]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Exception Safety:* noexcept *Thread Safety:* re-entrant

errors defined for Persistency in PerErrc.

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-41-0"></span>**8.1.4.9 KeyValueStorage::RemoveAllKeys**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*[RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-41-1"></span>**8.1.4.10 KeyValueStorage::SyncToStorage**

*Scope:* class ara::per::KeyValueStorage

*Symbol:* ara::per::KeyValueStorage::SyncToStorage()

<span id="page-41-3"></span>**[SWS\_PER\_00049]**{DRAFT} d

*Kind:* function

42 of 96

*Symbol:* ara::per::KeyValueStorage::RemoveAllKeys()

<span id="page-41-2"></span>**[SWS\_PER\_00048]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* ara::per::KeyValueStorage::RemoveKey(ara::core::StringView key)

*Parameters (in):* key The key to be removed.

*Description:* Removes a key and the associated value from the KeyValueStorage.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Syntax:* ara::core::Result<void> RemoveAllKeys () noexcept;

*Description:* Removes all keys and associated values from the KeyValueStorage.

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0)*

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* ara::core::Result<void> RemoveKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

the errors defined for Persistency in PerErrc.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

4

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0)*

*Syntax:* ara::core::Result<void> DiscardPendingChanges () const noexcept; *Return value:* ara::core::Result< void > A Result, being either empty or containing one of

*Description:* Removes all pending changes to the KeyValueStorage since the last call to SyncToStorage() or since the KeyValueStorage was opened using OpenKeyValueStorage().

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0)*

— AUTOSAR CONFIDENTIAL —

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

*Syntax:* ara::core::Result<void> SyncToStorage () const noexcept;

*Description:* Triggers flushing of key-value pairs to the physical storage of the KeyValueStorage.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-42-1"></span>**[SWS\_PER\_00365]**{DRAFT} d

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

43 of 96

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-42-0"></span>**8.1.4.11 KeyValueStorage::DiscardPendingChanges**

*Symbol:* ara::per::KeyValueStorage::DiscardPendingChanges()

This section lists all functions and classes that are required to operate a [File Stor-](#page-5-9)

The following functions are used to get access to a [File Storage](#page-5-9), to recover as

much as possible after it was corrupted, and to reset it to the deployed defaults.

*Syntax:* ara::core::Result<SharedHandle<FileStorage> > OpenFileStorage (ara::core::InstanceSpecifier fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

*Syntax:* ara::core::Result<void> RecoverAllFiles (ara::core::InstanceSpecifier

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

5

— AUTOSAR CONFIDENTIAL —

PersistencyFileProxyInterface.

PersistencyFileProxyInterface.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a SharedHandle, or one of the

errors defined for Persistency in PerErrc.

*Symbol:* ara::per::OpenFileStorage(ara::core::InstanceSpecifier fs)

*Symbol:* ara::per::RecoverAllFiles(ara::core::InstanceSpecifier fs)

fs) noexcept;

<span id="page-43-0"></span>**8.2 File Storage**

<span id="page-43-1"></span>**8.2.1 OpenFileStorage**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-15-0)*

44 of 96

<span id="page-43-2"></span>**8.2.2 RecoverAllFiles**

<span id="page-43-4"></span>**[SWS\_PER\_00335]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

<span id="page-43-3"></span>**[SWS\_PER\_00116]**{DRAFT} d

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< File Storage > >

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file storage.

[age](#page-5-9).

4

ResourceBusyError when the file storage is currently open.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

*Syntax:* ara::core::Result<void> ResetAllFiles (ara::core::InstanceSpecifier

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

The following functions can be used by the application when accessing [8.2.6.10,](#page-52-0) [8.2.6.11,](#page-53-0) and [8.2.6.9](#page-51-0) to combine the values of BasicOperations::OpenMode.

— AUTOSAR CONFIDENTIAL —

This method allows to recover a file storage when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of all files. After recovery, files might show outdated or

PersistencyFileProxyInterface.

This method allows to reset a file storage to the initial state, containing only the files which were deployed from the manifest, with their initial content. It will fail with a kResourceBusyError when

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-44-0"></span>**8.2.3 ResetAllFiles**

<span id="page-44-2"></span>**[SWS\_PER\_00336]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-15-0)*

45 of 96

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Recover the whole file storage, including all files.

initial content, or might be lost.

*Symbol:* ara::per::ResetAllFiles(ara::core::InstanceSpecifier fs)

fs) noexcept;

*Description:* Reset the whole file storage, including all files.

<span id="page-44-1"></span>**8.2.4 Helper Functions for BasicOperations Class**

the file storage is currently open.

<span id="page-45-0"></span>**8.2.4.1 operator| for BasicOperations::OpenMode**

&right)

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-45-1"></span>**8.2.4.2 operator& for BasicOperations::OpenMode**

const &right)

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Intersects two OpenMode modifiers into one.

<span id="page-45-2"></span>**8.2.5 Helper Functions for ReadWriteAccessor Class**

*Symbol:* ara::per::operator|(BasicOperations::OpenMode const &left, BasicOperations::OpenMode const

*Syntax:* constexpr BasicOperations::OpenMode operator| (BasicOperations::Open

*Parameters (in):* left First OpenMode modifiers.

*Description:* Merges two OpenMode modifiers into one. BasicOperations class.

*Return value:* BasicOperations::OpenMode returns Merged OpenMode modifiers.

Mode const &left, BasicOperations::OpenMode const &right);

right Second OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Symbol:* ara::per::operator&(BasicOperations::OpenMode const &left, BasicOperations::OpenMode

*Syntax:* constexpr BasicOperations::OpenMode operator& (BasicOperations::Open

*Return value:* BasicOperations::OpenMode returns Intersected OpenMode modifiers.

*Parameters (in):* left First OpenMode modifiers.

Mode const &left, BasicOperations::OpenMode const &right);

right Second OpenMode modifiers,

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

The following functions can be used by the application within a ReadWriteAccessor

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-45-3"></span>**[SWS\_PER\_00144]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-45-4"></span>**[SWS\_PER\_00145]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

*Thread Safety:* re-entrant

*[RS\\_AP\\_00121\)](#page-11-0)*

stream.

46 of 96

*[RS\\_AP\\_00121\)](#page-11-0)*

<span id="page-46-0"></span>**8.2.5.1 endl**

*[RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-46-1"></span>**8.2.5.2 flush**

*[RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-46-5"></span>call to [8.2.1.](#page-43-1)

47 of 96

<span id="page-46-3"></span>**[SWS\_PER\_00127]**{DRAFT} d

*Scope:* namespace ara::per

*Symbol:* ara::per::endl(ReadWriteAccessor &rwa)

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes a newline to the file and calls flush().

*Symbol:* ara::per::flush(ReadWriteAccessor &rwa)

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Syntax:* ReadWriteAccessor& endl (ReadWriteAccessor &rwa) noexcept; *Parameters (in):* rwa The ReadWriteAccessor object. *Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

*Syntax:* ReadWriteAccessor& flush (ReadWriteAccessor &rwa) noexcept; *Parameters (in):* rwa The ReadWriteAccessor object. *Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

This section shows the methods available for a FileStorage object obtained from a

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-46-4"></span>**[SWS\_PER\_00128]**{DRAFT} d

*Scope:* namespace ara::per

*Description:* Calls flush() on the file.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-46-2"></span>**8.2.6 FileStorage Class**

**[SWS\_PER\_00340]**{DRAFT} d

*Kind:* class

*Symbol:* ara::per::FileStorage *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-47-0"></span>**8.2.6.1 FileStorage::FileStorage**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Description:* Move constructor for FileStorage.

<span id="page-47-3"></span>**[SWS\_PER\_00326]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-47-4"></span>**[SWS\_PER\_00328]**{DRAFT} d

*Scope:* class ara::per::FileStorage

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120\)](#page-9-0)*

<span id="page-47-1"></span>**8.2.6.2 FileStorage::operator=**

<span id="page-47-2"></span>**[SWS\_PER\_00327]**{DRAFT} d

48 of 96

*Header file:* #include "ara/per/file\_storage.h"

*Kind:* function

*Syntax:* class FileStorage {...}; *Header file:* #include "ara/per/file\_storage.h"

*Description:* The FileStorage contains a set of files identified by their names.

*Symbol:* ara::per::FileStorage::FileStorage(FileStorage &&fs)

*Syntax:* FileStorage (FileStorage &&fs) noexcept;

*Symbol:* ara::per::FileStorage::FileStorage(const FileStorage &)

*Syntax:* FileStorage (const FileStorage &)=delete;

*Description:* The copy constructor for FileStorage shall not be used.

*Parameters (in):* fs The FileStorage object to be moved.

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-48-3"></span>**[SWS\_PER\_00329]**{DRAFT} d

*Scope:* class ara::per::FileStorage

<span id="page-48-0"></span>**8.2.6.3 FileStorage::~FileStorage**

<span id="page-48-4"></span>**[SWS\_PER\_00330]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120\)](#page-9-0)*

*Symbol:* ara::per::FileStorage::~FileStorage()

*Scope:* class ara::per::FileStorage *Syntax:* ~FileStorage () noexcept;

*Header file:* #include "ara/per/file\_storage.h" *Description:* Destructor for FileStorage.

<span id="page-48-1"></span>**8.2.6.4 FileStorage::GetAllFileNames**

<span id="page-48-2"></span>**[SWS\_PER\_00110]**{DRAFT} d

49 of 96

*Kind:* function

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Move assignment operator for FileStorage.

*Symbol:* ara::per::FileStorage::operator=(const FileStorage &)

*Syntax:* FileStorage& operator= (const FileStorage &)=delete;

*Description:* The copy assignment operator for FileStorage shall not be used.

*Symbol:* ara::per::FileStorage::operator=(FileStorage &&fs)

*Syntax:* FileStorage& operator= (FileStorage &&fs) noexcept;

*Parameters (in):* fs The FileStorage object to be moved. *Return value:* FileStorage & The moved FileStorage object.

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132,](#page-15-0) [RS\\_AP\\_00134\)](#page-17-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a list of availables files, or one of the errors defined for Persistency in PerErrc.

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-49-0"></span>**8.2.6.5 FileStorage::DeleteFile**

<span id="page-49-2"></span>**[SWS\_PER\_00111]**{DRAFT} d

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Description:* Deletes a file from this file storage.

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-49-1"></span>**8.2.6.6 FileStorage::FileExists**

<span id="page-49-3"></span>**[SWS\_PER\_00112]**{DRAFT} d

50 of 96

*Symbol:* ara::per::FileStorage::GetAllFileNames()

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/file\_storage.h"

ara::core::String > >

*Description:* Returns a list of available files within this file storage.

*Symbol:* ara::per::FileStorage::DeleteFile(ara::core::StringView file)

*Parameters (in):* file The identifier of the file.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

Names () const noexcept;

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllFile

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0)*

*Syntax:* ara::core::Result<void> DeleteFile (ara::core::StringView file)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

This operation will fail with a kResourceBusyError when the file is currently open.

*Scope:* class ara::per::FileStorage

doesn't, or one of the errors defined for Persistency

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

This method allows to recover a single file when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of the file. After recovery, the file might show outdated

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-50-0"></span>**8.2.6.7 FileStorage::RecoverFile**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Description:* Recovers a file of this file storage.

noexcept;

<span id="page-50-2"></span>**[SWS\_PER\_00337]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-50-1"></span>**8.2.6.8 FileStorage::ResetFile**

<span id="page-50-3"></span>**[SWS\_PER\_00338]**{DRAFT} d

51 of 96

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

noexcept;

*Description:* Queries if a file is available in this file storage.

*Symbol:* ara::per::FileStorage::FileExists(ara::core::StringView file)

*Parameters (in):* file Identifier of the file.

*Symbol:* ara::per::FileStorage::RecoverFile(ara::core::StringView fileName)

*Parameters (in):* fileName The identifier of the file.

or initial content, or might be lost.

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Syntax:* ara::core::Result<bool> FileExists (ara::core::StringView file) const

*Return value:* ara::core::Result< bool > A Result, containing true if the file exists or false if it

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

*Syntax:* ara::core::Result<void> RecoverFile (ara::core::StringView fileName)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

ResourceBusyError when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

in PerErrc.

errors defined for Persistency in PerErrc.

File.fileName of a configured file.

errors defined for Persistency in PerErrc.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-51-0"></span>**8.2.6.9 FileStorage::OpenFileReadWrite**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadWriteAccessor > >

<span id="page-51-2"></span>**[SWS\_PER\_00375]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00113]**{DRAFT} d

<span id="page-51-1"></span>*[RS\\_AP\\_00132\)](#page-15-0)*

52 of 96

noexcept;

*Description:* Resets a file of this file storage to its initial content.

*Symbol:* ara::per::FileStorage::ResetFile(ara::core::StringView fileName)

*Parameters (in):* fileName The identifier of the file.

does not define an initial content for the file.

*Symbol:* ara::per::FileStorage::OpenFileReadWrite(ara::core::StringView fileName)

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Syntax:* ara::core::Result<void> ResetFile (ara::core::StringView fileName)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Description:* Opens a file of the file storage for reading and writing. An error that occurs when a new file is

surpassed) is reported using a failbit similarly to std::fstream.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

created in the file storage (e.g. that PersistencyFileProxyInterface.maxNumberOfFiles is

This method allows to reset a single file to its initial content. It will fail with a kResourceBusy Error when the file is currently open, and with a kInitValueNotAvailableError when deployment

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Parameters (in):*

*[RS\\_AP\\_00132\)](#page-15-0)*

*Scope:* class ara::per::FileStorage

noexcept;

ReadWriteAccessor > >

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-52-0"></span>**8.2.6.10 FileStorage::OpenFileReadOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file of the file storage for reading.

ReadAccessor > >

<span id="page-52-2"></span>**[SWS\_PER\_00376]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00114]**{DRAFT} d

<span id="page-52-1"></span>*[RS\\_AP\\_00132\)](#page-15-0)*

53 of 96

*Symbol:* ara::per::FileStorage::OpenFileReadWrite(ara::core::StringView fileName, Basic

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite

*Description:* Opens a file of the file storage for reading and writing. An error that occurs when a new file is

surpassed) is reported using a failbit similarly to std::fstream.

*Symbol:* ara::per::FileStorage::OpenFileReadOnly(ara::core::StringView fileName)

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

(ara::core::StringView fileName, BasicOperations::OpenMode const mode)

fileName Name of the file. May correspond to the Persistency

mode Mode with which the file shall be opened.

created in the file storage (e.g. that PersistencyFileProxyInterface.maxNumberOfFiles is

File.fileName of a configured file.

File.fileName of a configured file.

errors defined for Persistency in PerErrc.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a UniqueHandle, or one of the

errors defined for Persistency in PerErrc.

Operations::OpenMode const mode)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Parameters (in):*

*[RS\\_AP\\_00132\)](#page-15-0)*

*Scope:* class ara::per::FileStorage

noexcept;

ReadAccessor > >

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-53-0"></span>**8.2.6.11 FileStorage::OpenFileWriteOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadWriteAccessor > >

<span id="page-53-2"></span>**[SWS\_PER\_00377]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00115]**{DRAFT} d

<span id="page-53-1"></span>*[RS\\_AP\\_00132\)](#page-15-0)*

54 of 96

*Description:* Opens a file of the file storage for reading.

*Symbol:* ara::per::FileStorage::OpenFileReadOnly(ara::core::StringView fileName, Basic

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Description:* Opens a file of the file storage for writing. An error that occurs when a new file is created in the

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

— AUTOSAR CONFIDENTIAL —

reported using a failbit similarly to std::fstream.

file storage (e.g. that PersistencyFileProxyInterface.maxNumberOfFiles is surpassed) is

*Symbol:* ara::per::FileStorage::OpenFileWriteOnly(ara::core::StringView fileName)

(ara::core::StringView fileName, BasicOperations::OpenMode const mode)

fileName Name of the file. May correspond to the Persistency

mode Mode with which the file shall be opened.

File.fileName of a configured file.

File.fileName of a configured file.

errors defined for Persistency in PerErrc.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a UniqueHandle, or one of the

errors defined for Persistency in PerErrc.

Operations::OpenMode const mode)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-54-0"></span>**8.2.7 Char Traits Wrapper**

([\[SWS\\_PER\\_00182\]](#page-55-4)) types. c*()*

<span id="page-54-2"></span>**[SWS\_PER\_00180]**{DRAFT} d

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

*Kind:* type alias *Symbol:* ara::per::int\_type *Scope:* namespace ara::per

<span id="page-54-1"></span>**8.2.7.1 int\_type**

55 of 96

*Parameters (in):*

*[RS\\_AP\\_00132\)](#page-15-0)*

*Scope:* class ara::per::FileStorage

noexcept;

ReadWriteAccessor > >

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* ara::per::FileStorage::OpenFileWriteOnly(ara::core::StringView fileName, Basic

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly

*Description:* Opens a file of the file storage for writing. An error that occurs when a new file is created in the

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_PER\\_00010,](#page-20-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0) [RS\\_AP\\_00129,](#page-14-1)*

This section shows the types that are used by the classes [8.2.8,](#page-55-2) [8.2.9,](#page-63-0) and [8.2.10.](#page-65-0)

**[SWS\_PER\_00366]**{DRAFT} d The types defined in this section shall be at least 16 bits wide, i.e. shall have at least the range 0 . . . 65535 for unsigned ([\[SWS\\_PER\\_00180\]](#page-54-2), [\[SWS\\_PER\\_00181\]](#page-55-3)) and −32768 . . . 32767 for signed

reported using a failbit similarly to std::fstream.

They correspond to the std::char\_traits types of the same name.

*Syntax:* using ara::per::int\_type = \_\_implementation\_specific\_\_;

5

— AUTOSAR CONFIDENTIAL —

(ara::core::StringView fileName, BasicOperations::OpenMode const mode)

fileName Name of the file. May correspond to the Persistency

mode Mode with which the file shall be opened.

file storage (e.g. that PersistencyFileProxyInterface.maxNumberOfFiles is surpassed) is

File.fileName of a configured file.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

errors defined for Persistency in PerErrc.

Operations::OpenMode const mode)

4

*Description:* Character value read from a file, used in file storage operations. Signed type similar

*Syntax:* using ara::per::pos\_type = \_\_implementation\_specific\_\_;

*Syntax:* using ara::per::off\_type = \_\_implementation\_specific\_\_;

This section shows the types and methods defined by the BasicOperations class that are used by the classes [8.2.9](#page-63-0) and [8.2.10.](#page-65-0) They correspond roughly to the types

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Offset in a file, used in file storage operations. Unsigned type similar to

*Description:* Position in a file or number of characters, used in file storage operations. Unsigned type similar

std::char\_traits::int\_type.

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-55-3"></span>**[SWS\_PER\_00181]**{DRAFT} d

*Symbol:* ara::per::pos\_type *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-55-4"></span>**[SWS\_PER\_00182]**{DRAFT} d

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00122\)](#page-12-0)*

and methods provided by std::iostream.

<span id="page-55-2"></span>**8.2.8 BasicOperations class**

<span id="page-55-5"></span>**[SWS\_PER\_00341]**{DRAFT} d

56 of 96

*Kind:* type alias *Symbol:* ara::per::off\_type *Scope:* namespace ara::per

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

std::char\_traits::off\_type.

to std::char\_traits::pos\_type.

*Kind:* type alias

<span id="page-55-0"></span>**8.2.7.2 pos\_type**

<span id="page-55-1"></span>**8.2.7.3 off\_type**

*Kind:* class

*Symbol:* ara::per::BasicOperations *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-56-3"></span>**[SWS\_PER\_00344]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

**[SWS\_PER\_00346]**{DRAFT} d

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120\)](#page-9-0)*

<span id="page-56-2"></span>**[SWS\_PER\_00345]**{DRAFT} d

57 of 96

<span id="page-56-1"></span>**8.2.8.2 BasicOperations::operator=**

*Kind:* function

*Thread Safety:* no

*Syntax:* class BasicOperations {...}; *Header file:* #include "ara/per/basic\_operations.h"

<span id="page-56-0"></span>**8.2.8.1 BasicOperations::BasicOperations**

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Move constructor for BasicOperations.

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Symbol:* ara::per::BasicOperations::BasicOperations(BasicOperations &&kvs)

*Syntax:* BasicOperations (BasicOperations &&kvs) noexcept;

*Symbol:* ara::per::BasicOperations::BasicOperations(const BasicOperations &)

*Syntax:* BasicOperations (const BasicOperations &)=delete;

*Description:* The copy constructor for BasicOperations shall not be used.

*Parameters (in):* kvs The BasicOperations object to be moved.

<span id="page-56-4"></span>c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

error checking.

*Description:* The basic operations have to be supported by all accessor interfaces. It contains seeking and

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-57-2"></span>**[SWS\_PER\_00347]**{DRAFT} d

<span id="page-57-3"></span>**[SWS\_PER\_00348]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Thread Safety:* no

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120\)](#page-9-0)*

*Symbol:* ara::per::BasicOperations::~BasicOperations()

<span id="page-57-0"></span>**8.2.8.3 BasicOperations::~BasicOperations**

*Scope:* class ara::per::BasicOperations *Syntax:* ~BasicOperations () noexcept;

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Destructor for BasicOperations.

<span id="page-57-1"></span>**8.2.8.4 BasicOperations::SeekDirection**

<span id="page-57-4"></span>**[SWS\_PER\_00146]**{DRAFT} d

58 of 96

*Description:* Move assignment operator for BasicOperations.

*Symbol:* ara::per::BasicOperations::operator=(BasicOperations &&kvs)

*Symbol:* ara::per::BasicOperations::operator=(const BasicOperations &)

*Description:* The copy assignment operator for BasicOperations shall not be used.

*Syntax:* BasicOperations& operator= (BasicOperations &&kvs) noexcept; *Parameters (in):* kvs The BasicOperations object to be moved. *Return value:* BasicOperations & The moved BasicOperations object.

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132,](#page-15-0) [RS\\_AP\\_00134\)](#page-17-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* BasicOperations& operator= (const BasicOperations &)=delete;

*Kind:* enumeration

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-58-3"></span>**[SWS\_PER\_00147]**{DRAFT} d

*Kind:* enumeration

<span id="page-58-0"></span>**8.2.8.5 BasicOperations::OpenMode**

*Symbol:* ara::per::BasicOperations::OpenMode *Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

c*[\(RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-58-1"></span>**8.2.8.6 BasicOperations::tell**

<span id="page-58-2"></span>**[SWS\_PER\_00162]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::tell() *Scope:* class ara::per::BasicOperations *Syntax:* pos\_type tell () noexcept;

*Kind:* function

*Exception Safety:* noexcept

59 of 96

*Values:*

*Values:*

*Symbol:* ara::per::BasicOperations::SeekDirection

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Specification of seek direction.

kBeg= 0 Seek from the beginning. kEnd= 1 Seek from the end.

kCur= 2 Seek from the current position.

kApp= 1 << 0 Append to the end. Seeks to the end of the file

kTrunc= 1 << 4 Deletes existing content when the file is opened.

*Description:* This enumeration defines how a file shall be opened. The values can be combined (using &

and |) as long as they do not contradict each other.

*Return value:* pos\_type Current position in the file in bytes from the

5

— AUTOSAR CONFIDENTIAL —

kAte= 1 << 5 Sets the seek pointer to the end of the file when the file is opened.

beginning.

Document ID 858: AUTOSAR\_SWS\_Persistency

before writing. kBinary= 1 << 1 Opens the file as binary. Otherwise (if not specified),

the file will be opened as text.

*Scope:* class ara::per::BasicOperations

4

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Syntax:* ara::per::BasicOperations& seek (pos\_type const pos) noexcept; *Parameters (in):* pos Current position in the file in bytes from the

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

*Syntax:* ara::per::BasicOperations& seek (off\_type const off, SeekDirection

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

dir Direction into which to move off bytes.

*Return value:* ara::per::BasicOperations & BasicOperations object for chaining.

*Symbol:* ara::per::BasicOperations::seek(off\_type const off, SeekDirection const dir)

*Parameters (in):* off Current offset in bytes relative to dir.

*Return value:* ara::per::BasicOperations & BasicOperations object for chaining.

*Description:* Sets the current position in the file according to the SeekDirection.

beginning.

*Thread Safety:* no

<span id="page-59-0"></span>**8.2.8.7 BasicOperations::seek**

<span id="page-59-1"></span>**[SWS\_PER\_00163]**{DRAFT} d

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

**[SWS\_PER\_00164]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-59-2"></span>*[RS\\_AP\\_00132\)](#page-15-0)*

*[RS\\_AP\\_00132\)](#page-15-0)*

60 of 96

*[RS\\_AP\\_00132\)](#page-15-0)*

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Returns the current position relative to the beginning of the file.

*Symbol:* ara::per::BasicOperations::seek(pos\_type const pos)

*Description:* Sets the current position relative to the beginning of the file.

const dir) noexcept;

<span id="page-60-0"></span>**8.2.8.8 BasicOperations::good**

<span id="page-60-3"></span>**[SWS\_PER\_00106]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::good() *Scope:* class ara::per::BasicOperations *Syntax:* bool good () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if no error occurred during an operation.

*Return value:* bool True if no error occurred, false otherwise.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Return value:* bool True if the end of the file was reached, false

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

otherwise.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-60-1"></span>**8.2.8.9 BasicOperations::eof**

<span id="page-60-4"></span>**[SWS\_PER\_00107]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::eof() *Scope:* class ara::per::BasicOperations *Syntax:* bool eof () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if end of file was reached during an operation.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-60-2"></span>**8.2.8.10 BasicOperations::fail**

<span id="page-60-5"></span>**[SWS\_PER\_00108]**{DRAFT} d

*[RS\\_AP\\_00132\)](#page-15-0)*

61 of 96

*[RS\\_AP\\_00132\)](#page-15-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-61-0"></span>**8.2.8.11 BasicOperations::bad**

<span id="page-61-2"></span>**[SWS\_PER\_00140]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::bad() *Scope:* class ara::per::BasicOperations *Syntax:* bool bad () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-61-1"></span>**8.2.8.12 BasicOperations::operator!**

*Symbol:* ara::per::BasicOperations::operator!() *Scope:* class ara::per::BasicOperations

*Syntax:* bool operator! () const noexcept;

<span id="page-61-3"></span>**[SWS\_PER\_00142]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

62 of 96

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-15-0)*

*[RS\\_AP\\_00132\)](#page-15-0)*

*Symbol:* ara::per::BasicOperations::fail() *Scope:* class ara::per::BasicOperations *Syntax:* bool fail () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if an error occurred during an operation.

*Return value:* bool True if an error occurred, false otherwise.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Return value:* bool True if an error occurred and the integrity of the

*Description:* Checks if an error occurred during an operation which destroyed the integrity of the stream.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Return value:* bool True if an error occurred, false otherwise.

5

— AUTOSAR CONFIDENTIAL —

stream was lost, false otherwise.

Document ID 858: AUTOSAR\_SWS\_Persistency

4

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Description:* Checks if an error occurred during operation, functionally equivalent to ara::per::Basic

*Return value:* bool True if no error occurred, false otherwise.

*Description:* Checks if no error occurred during operation, functionally equivalent to ara::per::Basic

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-15-0)*

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-62-0"></span>**8.2.8.13 BasicOperations::operator bool**

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

Operations::good().

*Symbol:* ara::per::BasicOperations::operator bool()

*Syntax:* explicit operator bool () const noexcept;

<span id="page-62-2"></span>**[SWS\_PER\_00143]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-62-1"></span>**8.2.8.14 BasicOperations::clear**

*Symbol:* ara::per::BasicOperations::clear() *Scope:* class ara::per::BasicOperations *Syntax:* void clear () noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Clears all error flags.

<span id="page-62-3"></span>**[SWS\_PER\_00141]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

63 of 96

*[RS\\_AP\\_00132\)](#page-15-0)*

Operations::fail().

<span id="page-63-0"></span>**8.2.9 ReadAccessor class**

**[SWS\_PER\_00342]**{DRAFT} d

*Symbol:* ara::per::ReadAccessor *Scope:* namespace ara::per *Base class:* ara::per::BasicOperations

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-63-1"></span>**8.2.9.1 ReadAccessor::peek**

<span id="page-63-3"></span>**[SWS\_PER\_00167]**{DRAFT} d

*Symbol:* ara::per::ReadAccessor::peek() *Scope:* class ara::per::ReadAccessor *Syntax:* int\_type peek () noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Returns the character at the current position in the file.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-63-2"></span>**8.2.9.2 ReadAccessor::get**

<span id="page-63-4"></span>**[SWS\_PER\_00168]**{DRAFT} d

*[RS\\_AP\\_00132\)](#page-15-0)*

64 of 96

*Header file:* #include "ara/per/read\_accessor.h" *Description:* ReadAccessor is used to read file data.

<span id="page-63-5"></span>to [8.2.6.11](#page-53-0) or [8.2.6.9.](#page-51-0)

*Kind:* class

This section shows the methods available for a ReadAccessor object obtained from a call to [8.2.6.10,](#page-52-0) and for the inheriting ReadWriteAccessor object obtained from a call

*Syntax:* class ReadAccessor : public BasicOperations {...};

*Return value:* int\_type The character at the current position.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-64-0"></span>**8.2.9.3 ReadAccessor::read**

<span id="page-64-3"></span>**[SWS\_PER\_00165]**{DRAFT} d

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-64-1"></span>**8.2.9.4 ReadAccessor::getline**

<span id="page-64-2"></span>**[SWS\_PER\_00119]**{DRAFT} d

*Scope:* class ara::per::ReadAccessor

noexcept;

*Kind:* function

65 of 96

*[RS\\_AP\\_00132\)](#page-15-0)*

*Symbol:* ara::per::ReadAccessor::get() *Scope:* class ara::per::ReadAccessor *Syntax:* int\_type get () noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* ara::per::ReadAccessor::read(ara::core::Span< char > s)

*Syntax:* pos\_type read (ara::core::Span< char > s) noexcept;

actual number of characters that were read.

*Symbol:* ara::per::ReadAccessor::getline(ara::core::Span< char > s, char const delim= '\n')

*Syntax:* pos\_type getline (ara::core::Span< char > s, char const delim= '\n')

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* int\_type The character at the current position.

*Description:* Returns the character at the current position in the file, advancing the current position.

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0)*

*Parameters (out):* s A span of chars where the read characters shall be

*Return value:* pos\_type Actual number of characters that have been read.

*Description:* Reads a number of characters into a char pointer, advancing the current position. Returns the

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

stored.

4

*Parameters (out):* s A span of chars where the read line shall be stored. *Return value:* pos\_type Actual number of characters that have been read,

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

This section shows the methods available for a ReadWriteAccessor object obtained

For unformatted writing it provides the write() method and for formatted writing it provides the operator<<. It also provides the ability to force an fsync to flush the buffer of the operating

including the delimiter.

*Parameters (in):* delim The character that is used as delimiter.

*Description:* Reads a complete line into a sting, advancing the current position.

*Syntax:* class ReadWriteAccessor : public ReadAccessor {...};

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-65-0"></span>**8.2.10 ReadWriteAccessor class**

<span id="page-65-3"></span>from a call to [8.2.6.11](#page-53-0) or [8.2.6.9.](#page-51-0)

**[SWS\_PER\_00343]**{DRAFT} d

*Symbol:* ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Description:* ReadWriteAccessor is used to read and write file data.

system to the storage.

*Scope:* namespace ara::per *Base class:* ara::per::ReadAccessor

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-65-2"></span>**[SWS\_PER\_00122]**{DRAFT} d

*Kind:* function

66 of 96

<span id="page-65-1"></span>**8.2.10.1 ReadWriteAccessor::fsync**

*Symbol:* ara::per::ReadWriteAccessor::fsync() *Scope:* class ara::per::ReadWriteAccessor

*Syntax:* ara::core::Result<void> fsync () noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* class

the errors defined for Persistency in PerErrc.

4 *Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00128,](#page-14-0)*

*Parameters (in):* s A span of char from where the characters shall be

*Return value:* pos\_type Actual number of characters that have been written.

*Description:* Writes a number of characters from a char pointer. Returns the actual number of characters

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

taken.

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/read\_write\_accessor.h"

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

that were written.

<span id="page-66-0"></span>**8.2.10.2 ReadWriteAccessor::write**

<span id="page-66-2"></span>**[SWS\_PER\_00166]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-66-3"></span>**[SWS\_PER\_00124]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept

67 of 96

<span id="page-66-1"></span>**8.2.10.3 ReadWriteAccessor::flush**

*Symbol:* ara::per::ReadWriteAccessor::flush() *Scope:* class ara::per::ReadWriteAccessor *Syntax:* void flush () noexcept;

*Description:* Flushes and forces the write buffer to the persistent storage of the file.

*Symbol:* ara::per::ReadWriteAccessor::write(ara::core::Span< char > s)

*Syntax:* pos\_type write (ara::core::Span< char > s) noexcept;

4

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00132\)](#page-15-0)*

*Symbol:* ara::per::ReadWriteAccessor::operator<<(ara::core::StringView s)

*Parameters (in):* s The string to be written.

*Symbol:* ara::per::ReadWriteAccessor::operator<<(ReadWriteAccessor &(\*op)

Accessor &)) noexcept;

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

*Syntax:* ReadWriteAccessor& operator<< (ara::core::StringView s) noexcept;

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

*Syntax:* ReadWriteAccessor& operator<< (ReadWriteAccessor &(\*op)(ReadWrite

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* op The operation to be executed on the file.

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

*Thread Safety:* no

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Flushes the write buffer to the file.

<span id="page-67-0"></span>**8.2.10.4 ReadWriteAccessor::operator«**

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Executes endl or flush operations on the file.

*Description:* Writes a string to the file.

<span id="page-67-1"></span>**[SWS\_PER\_00125]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-67-2"></span>**[SWS\_PER\_00126]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-68-0"></span>**8.3 Update and Removal of Persistent Data**

<span id="page-68-1"></span>**8.3.1 RegisterApplicationDataUpdateCallback**

Specifier, ara::core::String)

Callback) noexcept;

*Description:* Register an application data update callback with persistency.

<span id="page-68-4"></span>**[SWS\_PER\_00356]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

<span id="page-68-2"></span>**8.3.2 UpdatePersistency**

*Kind:* function

69 of 96

<span id="page-68-3"></span>**[SWS\_PER\_00357]**{DRAFT} d

*Scope:* namespace ara::per

*Symbol:* ara::per::UpdatePersistency()

[File Storage](#page-5-9).

The [Persistency](#page-5-4) cluster allows for updating and resetting/removing all installed [Key-Value Storages](#page-5-6) and [File Storages](#page-5-9). And the application may also register a callback function that is called after the update of any [Key-Value Storage](#page-5-6) and

*Symbol:* ara::per::RegisterApplicationDataUpdateCallback(std::function< void(ara::core::Instance

*Parameters (in):* appDataUpdateCallback The callback function to be called by Persistency

c*[\(RS\\_PER\\_00013,](#page-21-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00132\)](#page-15-0)*

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* ara::core::Result<void> UpdatePersistency () noexcept;

void(ara::core::InstanceSpecifier, ara::core::String)> appDataUpdate

The provided callback function will be called by persistency if an update of stored application data might be necessary. This decision is based on the Executable versions. The version that last accessed Persistency is provided as an argument to the callback, as well as the Instance Specifier referring to the updated key-value storage or file storage. The provided function will be called from the context of UpdatePersistency(), OpenKeyValueStorage(), or OpenFileStorage().

was last accessed.

after an update of persistent data took place. The function will be called with the shortName path of an updated key-value storage or file storage, and with the Executable version with which the Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* void RegisterApplicationDataUpdateCallback (std::function<

the errors defined for Persistency in PerErrc.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

4 *Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00013,](#page-21-0) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0)*

This method can be used to update the persistent data of the application during verification

This method can be used to restore the initial state or to prepare removal of the application.

*Description:* Update all persistency file and key-value storages after a new manifest was installed.

*Syntax:* ara::core::Result<void> ResetPersistency () noexcept;

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00015,](#page-21-3) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00127,](#page-13-0) [RS\\_AP\\_00128,](#page-14-0)*

This section contains the definition of the handles used in the API of the [Persistency](#page-5-4) cluster. The shared handle (section [8.4.1\)](#page-69-2) is used to provide shared access to the [Key-Value Storage](#page-5-6) and [File Storage](#page-5-9), while the unique handle (section [8.4.2\)](#page-72-0) is used to provide non-shared access to ReadAccessors and ReadWriteAccessors of

— AUTOSAR CONFIDENTIAL —

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-69-0"></span>**8.3.3 ResetPersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-69-1"></span>**8.4 Handle Classes**

the [File Storage](#page-5-9).

70 of 96

<span id="page-69-2"></span>**8.4.1 SharedHandle Class**

<span id="page-69-4"></span>**[SWS\_PER\_00362]**{DRAFT} d

*[RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-69-3"></span>**[SWS\_PER\_00358]**{DRAFT} d

*Symbol:* ara::per::ResetPersistency() *Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

*Description:* Remove all file and key-value storages.

*Header file:* #include "ara/per/update.h"

phase.

*Kind:* class

*Symbol:* ara::per::SharedHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-70-1"></span>**[SWS\_PER\_00367]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00369]**{DRAFT} d

*Scope:* class ara::per::SharedHandle

noexcept;

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Copy constructor for SharedHandle.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

71 of 96

<span id="page-70-0"></span>**8.4.1.1 SharedHandle::SharedHandle**

*Scope:* class ara::per::SharedHandle

noexcept;

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Move constructor for SharedHandle.

*Syntax:* template <typename T >

*Template param:* typename T *Header file:* #include "ara/per/shared\_handle.h"

class SharedHandle final {...};

Storage() and OpenKeyValueStorage().

*Symbol:* ara::per::SharedHandle::SharedHandle(SharedHandle &&fsh)

*Symbol:* ara::per::SharedHandle::SharedHandle(SharedHandle const &fsh)

*Syntax:* ara::per::SharedHandle< T >::SharedHandle (SharedHandle &&fsh)

*Parameters (in):* fsh The SharedHandle object to be moved.

<span id="page-70-2"></span>c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Syntax:* ara::per::SharedHandle< T >::SharedHandle (SharedHandle const &fsh)

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* fsh The SharedHandle object to be moved.

*Description:* Handle to a file storage or key-value storage. This is returned by the functions OpenFile

Storage() and OpenKeyValueStorage() and can be passed between threads as needed. It provides the abstraction that is necessary to allow thead-safe implementation of OpenFile

<span id="page-71-0"></span>**8.4.1.2 SharedHandle::operator=**

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Move assignment operator for SharedHandle.

*Symbol:* ara::per::SharedHandle::operator=(SharedHandle const &fsh)

const &fsh) noexcept;

*Symbol:* ara::per::SharedHandle::operator=(SharedHandle &&fsh)

&&fsh) noexcept;

*Syntax:* SharedHandle& ara::per::SharedHandle< T >::operator= (SharedHandle

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

*Syntax:* SharedHandle& ara::per::SharedHandle< T >::operator= (SharedHandle

c*[\(RS\\_PER\\_00004,](#page-19-2) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* T\* ara::per::SharedHandle< T >::operator-> () noexcept;

*Parameters (in):* fsh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

*Parameters (in):* fsh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

<span id="page-71-3"></span>**[SWS\_PER\_00368]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-71-4"></span>**[SWS\_PER\_00370]**{DRAFT} d

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Symbol:* ara::per::SharedHandle::operator->() *Scope:* class ara::per::SharedHandle

*Return value:* T \* –

<span id="page-71-1"></span>**8.4.1.3 SharedHandle::Operator->**

<span id="page-71-2"></span>**[SWS\_PER\_00363]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

72 of 96

*Description:* Copy assignment operator for SharedHandle.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00002,](#page-18-1) [RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0)*

*Syntax:* T const\* ara::per::SharedHandle< T >::operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00002,](#page-18-1) [RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0)*

*Description:* Handle to a ReadAccessor or ReadWriteAccessor. This is returned by the functions OpenFile ReadOnly(), OpenFileReadWrite(), and OpenFileReadWrite().

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

class UniqueHandle final {...};

*Thread Safety:* re-entrant

<span id="page-72-2"></span>*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

**[SWS\_PER\_00364]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-72-0"></span>**8.4.2 UniqueHandle Class**

*Kind:* class

<span id="page-72-4"></span>**[SWS\_PER\_00359]**{DRAFT} d

*Symbol:* ara::per::UniqueHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00122\)](#page-12-0)*

<span id="page-72-3"></span>**[SWS\_PER\_00371]**{DRAFT} d

73 of 96

<span id="page-72-1"></span>**8.4.2.1 UniqueHandle::UniqueHandle**

*Syntax:* template <typename T >

*Template param:* typename T *Header file:* #include "ara/per/unique\_handle.h"

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant arrow operator.

*Symbol:* ara::per::SharedHandle::operator->() *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Constant arrow operator.

*Return value:* T const \* –

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-73-2"></span>**[SWS\_PER\_00373]**{DRAFT} d

*Scope:* class ara::per::UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120\)](#page-9-0)*

<span id="page-73-0"></span>**8.4.2.2 UniqueHandle::operator=**

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Description:* Move assignment operator for UniqueHandle.

<span id="page-73-1"></span>**[SWS\_PER\_00372]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-73-3"></span>**[SWS\_PER\_00374]**{DRAFT} d

74 of 96

&)=delete; *Header file:* #include "ara/per/unique\_handle.h"

*Kind:* function

*Scope:* class ara::per::UniqueHandle

noexcept;

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Move constructor for UniqueHandle.

*Symbol:* ara::per::UniqueHandle::UniqueHandle(UniqueHandle &&kvsh)

*Symbol:* ara::per::UniqueHandle::UniqueHandle(UniqueHandle const &)

*Description:* The copy constructor for UniqueHandle shall not be used.

*Symbol:* ara::per::UniqueHandle::operator=(UniqueHandle &&kvsh)

&&kvsh) noexcept;

*Syntax:* ara::per::UniqueHandle< T >::UniqueHandle (UniqueHandle &&kvsh)

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

*Syntax:* ara::per::UniqueHandle< T >::UniqueHandle (UniqueHandle const

*Syntax:* UniqueHandle& ara::per::UniqueHandle< T >::operator= (UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* kvsh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

*Parameters (in):* kvsh The UniqueHandle object to be moved.

*Kind:* function

*Scope:* class ara::per::UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-18-1) [RS\\_AP\\_00120\)](#page-9-0)*

<span id="page-74-0"></span>**8.4.2.3 UniqueHandle::Operator->**

<span id="page-74-1"></span>**[SWS\_PER\_00360]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-74-2"></span>*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

**[SWS\_PER\_00361]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

75 of 96

*Header file:* #include "ara/per/unique\_handle.h"

*Symbol:* ara::per::UniqueHandle::operator->() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant arrow operator.

*Symbol:* ara::per::UniqueHandle::operator->() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Description:* Constant arrow operator.

*Return value:* T const \* –

*Return value:* T \* –

*Symbol:* ara::per::UniqueHandle::operator=(UniqueHandle const &)

*Description:* The copy assignment operator for UniqueHandle shall not be used.

*Syntax:* T\* ara::per::UniqueHandle< T >::operator-> () noexcept;

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00002,](#page-18-1) [RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0)*

*Syntax:* T const\* ara::per::UniqueHandle< T >::operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00002,](#page-18-1) [RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

const &)=delete;

*Syntax:* UniqueHandle& ara::per::UniqueHandle< T >::operator= (UniqueHandle

<span id="page-75-0"></span>**8.4.2.4 UniqueHandle::Operator\***

*Symbol:* ara::per::UniqueHandle::operator\*() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant dereference operator.

*Symbol:* ara::per::UniqueHandle::operator\*() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Constant dereference operator.

*Return value:* T const & –

*Return value:* T & –

*Syntax:* T& ara::per::UniqueHandle< T >::operator\* () noexcept;

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00002,](#page-18-1) [RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0)*

*Syntax:* T const& ara::per::UniqueHandle< T >::operator\* () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-17-0) [RS\\_PER\\_00002,](#page-18-1) [RS\\_PER\\_00003,](#page-18-0) [RS\\_AP\\_00119,](#page-8-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-75-1"></span>**[SWS\_PER\_00400]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-75-2"></span>*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

**[SWS\_PER\_00401]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-14-1) [RS\\_AP\\_00132\)](#page-15-0)*

The [Persistency](#page-5-4) cluster implements an error handling based on ara::core::Result. The errors supported by the [Persistency](#page-5-4) cluster are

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

kInternalError= 11 Undefined error, implementation specific. kOutOfMemoryError= 12 The allocated storage quota was exceeded, or

kFileNotFoundError= 13 The file was not found.

— AUTOSAR CONFIDENTIAL —

is free to define additional errors starting from 256.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the errors for Persistency.

c*[\(RS\\_AP\\_00122,](#page-12-0) [RS\\_AP\\_00127\)](#page-13-0)*

77 of 96

initial value is available.

resource is currently busy.

memory could not be allocated.

configured read-only.

to the storage return an error.

configured in the AUTOSAR model.

operation, such as out of memory or writing/reading

This can happen when the structure of a key value database is corrupted, or a read-only file has no

single key, for the whole key value data base, or for

for the whole key value data base, or for a file.

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-76-0"></span>**8.5 Errors**

<span id="page-76-1"></span>**8.5.1 PerErrc**

*Values:*

listed in section [8.5.1.](#page-76-1)

<span id="page-76-2"></span>**[SWS\_PER\_00311]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::per::PerErrc *Scope:* namespace ara::per

<span id="page-77-0"></span>**8.5.2 GetPerDomain**

<span id="page-77-4"></span>**[SWS\_PER\_00352]**{DRAFT} d

*Symbol:* ara::per::GetPerDomain() *Scope:* namespace ara::per

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the global PerErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00132\)](#page-15-0)*

const \*message)

noexcept;

*Header file:* #include "ara/per/per\_error\_domain.h"

*Description:* Creates an error code.

*Syntax:* constexpr ara::core::ErrorDomain const& GetPerDomain () noexcept;

*Symbol:* ara::per::MakeErrorCode(PerErrc code, ara::core::ErrorDomain::SupportDataType data, char

code Error code number.

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::ErrorDomain::SupportDataType data, char const \*message)

data Vendor defined data associated with the error.

message Human readable message explaining the error.

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode (PerErrc code,

*Return value:* ara::core::ErrorCode An ErrorCode object.

c*[\(RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

*Return value:* ara::core::ErrorDomain const & The global PerErrorDomain object.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-77-1"></span>**8.5.3 MakeErrorCode**

<span id="page-77-3"></span>**[SWS\_PER\_00351]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-77-2"></span>**8.5.4 PerException**

78 of 96

<span id="page-77-5"></span>**[SWS\_PER\_00354]**{DRAFT} d

*Parameters (in):*

*Kind:* class

*Symbol:* ara::per::PerException *Scope:* namespace ara::per *Base class:* ara::core::Exception

c*[\(RS\\_AP\\_00122,](#page-12-0) [RS\\_AP\\_00127\)](#page-13-0)*

<span id="page-78-2"></span>**[SWS\_PER\_00355]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-78-1"></span>**8.5.5 PerErrorDomain**

*Kind:* class

**[SWS\_PER\_00312]**{DRAFT} d

c*[\(RS\\_AP\\_00122,](#page-12-0) [RS\\_AP\\_00127\)](#page-13-0)*

79 of 96

*Symbol:* ara::per::PerErrorDomain *Scope:* namespace ara::per *Base class:* ara::core::ErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the error domain for Persistency.

0x8000'0000'0000'0101. c*[\(RS\\_PER\\_00001\)](#page-17-0)*

<span id="page-78-0"></span>**8.5.4.1 PerException::PerException**

*Scope:* class ara::per::PerException

*Header file:* #include "ara/per/per\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

<span id="page-78-3"></span>check the errors returned via ara::core::Result.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Exception type thrown by persistency classes.

*Syntax:* class PerException : public Exception {...};

*Symbol:* ara::per::PerException::PerException(ara::core::ErrorCode errorCode)

*Description:* Construct a new persistency exception object containing an error code.

*Syntax:* class PerErrorDomain final : public ErrorDomain {...};

*Parameters (in):* errorCode The error code.

*Syntax:* explicit PerException (ara::core::ErrorCode errorCode) noexcept;

The error handling requires an ara::core::ErrorDomain, which can be used to

<span id="page-78-4"></span>**[SWS\_PER\_00349]**{DRAFT} d The numerical ID of the PerErrorDomain shall be

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-79-0"></span>**8.5.5.1 PerErrorDomain::PerErrorDomain**

*Scope:* class ara::per::PerErrorDomain *Syntax:* PerErrorDomain () noexcept;

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Creates a PerErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00132\)](#page-15-0)*

*Symbol:* ara::per::PerErrorDomain::Name() *Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the name of the error domain.

<span id="page-79-6"></span>c*[\(RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00132\)](#page-15-0)*

terminated string "Per". c*[\(RS\\_PER\\_00001\)](#page-17-0)*

*Scope:* class ara::per::PerErrorDomain

<span id="page-79-2"></span>**8.5.5.3 PerErrorDomain::Message**

<span id="page-79-5"></span>**[SWS\_PER\_00315]**{DRAFT} d

*Kind:* function

80 of 96

*Syntax:* char const\* Name () const noexcept override;

*Symbol:* ara::per::PerErrorDomain::Message(CodeType errorCode)

*Return value:* char const \* The name of the error domain.

**[SWS\_PER\_00353]**{DRAFT} d PerErrorDomain::Name shall return the NUL-

*Syntax:* char const\* Message (CodeType errorCode) const noexcept override; 5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Symbol:* ara::per::PerErrorDomain::PerErrorDomain()

<span id="page-79-3"></span>**[SWS\_PER\_00313]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-79-1"></span>**8.5.5.2 PerErrorDomain::Name**

<span id="page-79-4"></span>**[SWS\_PER\_00314]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

*Return value:* char const \* The message associated with the error code.

*Symbol:* ara::per::PerErrorDomain::ThrowAsException(ara::core::ErrorCode const &errorCode)

*Syntax:* void ThrowAsException (ara::core::ErrorCode const &errorCode) const

<span id="page-80-3"></span>**[SWS\_PER\_NA]**{DRAFT} d These requirements are not applicable to this specification. c*[\(RS\\_AP\\_00111,](#page-7-3) [RS\\_AP\\_00113,](#page-7-4) [RS\\_AP\\_00114,](#page-7-5) [RS\\_AP\\_00116,](#page-7-6)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

directly in the scope of describing specific meta-model semantics.

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00119,](#page-8-0) [RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121,](#page-11-0) [RS\\_AP\\_00132\)](#page-15-0)*

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-80-4"></span>**[SWS\_PER\_00350]**{DRAFT} d

*Kind:* function

*Return value:* None *Thread Safety:* no

c*[\(RS\\_AP\\_00120,](#page-9-0) [RS\\_AP\\_00121\)](#page-11-0)*

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-80-0"></span>**8.5.5.4 PerErrorDomain::ThrowAsException**

*Scope:* class ara::per::PerErrorDomain

override;

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-80-1"></span>**A Not applicable requirements**

*[RS\\_AP\\_00124,](#page-12-1) [RS\\_AP\\_00130,](#page-15-1) [RS\\_AP\\_00131\)](#page-15-2)*

<span id="page-80-2"></span>**B Mentioned Class Tables**

81 of 96

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

*Description:* Returns the message associated with the error code.

*Class* **AdaptiveApplicationSwComponentType**

**Tags:** atp.Status=draft

*Class CppImplementationDataType* (abstract)

C++ language binding **Tags:** atp.Status=draft

CppImplementation DataTypeElement

*Attribute Type Mul. Kind Note*

internalBehavior AdaptiveSwcInternal Behavior

namespace (ordered)

subElement (ordered)

templateArgument (ordered)

82 of 96

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

atp.recommendedPackage=AdaptiveApplicationSwComponentTypes

*Note* This meta-class represents the ability to support the formal modeling of application software on the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)*, *SwComponentType*

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

atp.Status=draft

Label

**Table B.1: AdaptiveApplicationSwComponentType**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

5

— AUTOSAR CONFIDENTIAL —

semantics.

SymbolProps \* aggr This aggregation allows for the definition an own

Type.

CppTemplateArgument \* aggr This aggreation allows for the specification of properties

**Stereotypes:** atpVariation

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

of template arguments **Tags:** atp.Status=draft

language binding.

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)*

*Subclasses* CustomCppImplementationDataType, StdCppImplementationDataType

<span id="page-81-0"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-81-1"></span>vh.latestBindingTime=preCompileTime

AdaptiveApplicationSwComponentType for the AUTOSAR

**Tags:** atp.Splitkey=internalBehavior, variationPoint.short

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** vh.latestBindingTime=preCompileTime

0..1 ref This reference shall be defined to define a type reference

(a.k.a. typedef). **Tags:** atp.Status=draft

platform implementation.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** isOfType

0..1 aggr This represents the root SwCompositionPrototype of the

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

Document ID 858: AUTOSAR\_SWS\_Persistency

4

<span id="page-82-0"></span>**Table B.2: CppImplementationDataType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

<span id="page-82-2"></span>**Table B.3: Executable**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 1 tref The interface that this port provides.

<span id="page-82-1"></span>**Table B.4: PPortPrototype**

— AUTOSAR CONFIDENTIAL —

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[PortPrototype](#page-90-0)*, *[Referrable](#page-92-3)* 5

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

*Class CppImplementationDataType* (abstract)

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-92-3) Attribute Type Mul. Kind Note*

atp.recommendedPackage=Executables

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-90-0)*, *[Referrable](#page-92-3)*

*Note* Component port providing a certain port interface.

*Attribute Type Mul. Kind Note*

**Tags:** atp.Status=draft

RootSwComponent Prototype

<span id="page-82-3"></span>version [StrongRevisionLabel](#page-95-0) [String](#page-95-0)

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

typeReference [CppImplementation](#page-81-1) [DataType](#page-81-1)

*Class* **Executable**

minimumTimer Granularity

rootSw Component Prototype

provided Interface

4

**Table B.5: PRPortPrototype**

*Note* This enumeration provides possible values for the update strategy on interface/database level.

PortInterface 1 tref This represents the PortInterface used to type the PRPort Prototype

<span id="page-83-0"></span>**Stereotypes:** isOfType

*Class* **PRPortPrototype**

*Literal Description*

*Class* **PersistencyDataElement**

updateStrategy [PersistencyElement](#page-84-2)

[Enum](#page-84-2)

*Base ARObject*, *RPortComSpec*

[Element](#page-83-1)

dataElement [PersistencyData](#page-83-1)

84 of 96

provides an initial value. **Tags:** atp.Status=draft

*Referrable*, *[Referrable](#page-92-3)*

<span id="page-83-2"></span>[LevelUpdateStrategy](#page-84-2)

*Class* **PersistencyDataRequiredComSpec**

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

persistency on the required side.

*Attribute Type Mul. Kind Note*

provided Required Interface

*Attribute Type Mul. Kind Note*

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

**Tags:** atp.EnumerationValue=1

<span id="page-83-1"></span>**Tags:** atp.EnumerationValue=0

**Tags:** atp.Status=draft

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

5

— AUTOSAR CONFIDENTIAL —

PersistencyDataElement represents also a key of the deployed PersistencyKeyValueDatabase and

<span id="page-83-3"></span>0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyDataElement.

1 ref This refrence represents the PersistencyDataElement for

**Tags:** atp.Status=draft

which the PersistencyDataRequiredComSpec applies.

Document ID 858: AUTOSAR\_SWS\_Persistency

value for the PersistencyDataElement referenced by the

allowed at deployment time for the enclosing Persistency

guaranteed at deployment time for the enclosing

<span id="page-84-2"></span>of the respective PersistencyDeployment as a whole.

Document ID 858: AUTOSAR\_SWS\_Persistency

\* aggr This aggregation represents the chosen approaches to

1 attr This attribute shall be used to specify the update strategy

enclosing PersistencyDataRequiredComSpec

**Tags:** atp.Status=draft

4

<span id="page-84-0"></span>**Table B.8: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

<span id="page-84-6"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-84-5"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

**Table B.9: PersistencyDeployment**

**Table B.10: PersistencyElementLevelUpdateStrategyEnum**

— AUTOSAR CONFIDENTIAL —

Deployment.

PersistencyDeployment.

handle redundancy. **Tags:** atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Element*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

<span id="page-84-4"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

*Class* **PersistencyDataRequiredComSpec**

*Class PersistencyDeployment* (abstract)

persistency.

maximum AllowedSize

minimum SustainedSize

<span id="page-84-1"></span>redundancy Handling

85 of 96

**Tags:** atp.Status=draft

[PersistencyRedundancy](#page-90-1)

<span id="page-84-3"></span>[LevelUpdateStrategy](#page-83-0)

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=1 overwrite The update strategy is to overwrite the respective data item. **Tags:** atp.EnumerationValue=0

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This enumeration provides possible values for the update strategy on element level.

delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

[Handling](#page-90-1)

updateStrategy [PersistencyCollection](#page-83-0)

*Literal Description*

[Enum](#page-83-0)

*Subclasses* [PersistencyFileArray,](#page-85-0) [PersistencyKeyValueDatabase](#page-87-1) *Attribute Type Mul. Kind Note*

*Class* **PersistencyFile**

updateStrategy [PersistencyElement](#page-84-2)

[Enum](#page-84-2)

*Class* **PersistencyFileArray**

*Class* **PersistencyFileProxy**

86 of 96

**Tags:** atp.Status=draft

atp.Status=draft

<span id="page-85-2"></span>[LevelUpdateStrategy](#page-84-2)

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-85-7"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-85-6"></span>fileName String 1 attr This attribute holds filename part of the storage location

<span id="page-85-0"></span>**Table B.11: PersistencyFile**

*Note* This meta-class comes with the ability to define an array of single files that creates the deployment-side

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

atp.recommendedPackage=PersistencyFileArrays

counterpart to a PortPrototype typed by a PersistencyFileProxyInterface.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[PersistencyDeployment](#page-84-0)*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

<span id="page-85-4"></span>file [PersistencyFile](#page-85-1) \* aggr This aggregation represents the collection of files

uri UriString 1 attr This attribute holds the storage location for the

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

behavior for accessing the represented file at run-time.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-92-3) Attribute Type Mul. Kind Note*

<span id="page-85-3"></span>**Table B.12: PersistencyFileArray**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-85-8"></span>contentUri UriString 1 attr This attribute represents the URI that identifies the initial

<span id="page-85-5"></span>fileName String 1 attr This attribute holds filename part of the storage location

5

— AUTOSAR CONFIDENTIAL —

content of the PersistencyFile.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyFile.

aggregated by the PersistencyFileArray.

PersistencyFileArray, e.g. a directory on the file system.

for the PersistencyFileProxy, e.g. file on the file system.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:** atp.Status=draft

content of the PersistencyFile.

**Tags:** atp.Status=draft

for the PersistencyFile, e.g. file on the file system.

<span id="page-85-1"></span>**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=PersistencyFiles

*Attribute Type Mul. Kind Note*

*Element*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyFileProxy.

0..1 attr This attribute supports the definition of an encoding of the

The possible values of this attribute may be partially standardized by AUTOSAR. But it is also possible to extend the set of values in a custom way (provided that the custom values use a notation that ensures the absence of clashes with further extensions of the standardized values, e.g. by using a company-specific

FileProxys in the context of the enclosing PersistencyFile

for the handling of files at run-time in the context of the

required at design time for the enclosing Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

0..1 attr This attribute represents a requirement towards the

redundancy of storage.

enclosing PersistencyFileProxyInterface.

corresponding physical files.

4

<span id="page-86-0"></span>**Table B.13: PersistencyFileProxy**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-86-1)*, *PortInterface*,

prefix).

ProxyInterface. **Tags:** atp.Status=draft

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

<span id="page-86-5"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

Interface.

<span id="page-86-4"></span>fileProxy [PersistencyFileProxy](#page-85-3) \* aggr This aggregation represents the collection of Persistency

<span id="page-86-1"></span>**Table B.14: PersistencyFileProxyInterface**

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-92-3)*

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* [PersistencyFileProxyInterface,](#page-86-0) [PersistencyKeyValueDatabaseInterface](#page-87-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyFileProxyInterfaces

*Class* **PersistencyFileProxy** updateStrategy [PersistencyElement](#page-84-2)

[Enum](#page-84-2)

files.

*[Referrable](#page-92-3)*

*Class PersistencyInterface* (abstract)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

cases.

<span id="page-86-2"></span>redundancy [PersistencyRedundancy](#page-89-3) [Enum](#page-89-3)

encoding BaseTypeEncoding String

maxNumberOf Files

minimum SustainedSize

87 of 96

*Class* **PersistencyFileProxyInterface**

<span id="page-86-3"></span>[LevelUpdateStrategy](#page-84-2)

**Tags:** atp.Status=draft

*Attribute Type Mul. Kind Note*

0..1 attr This attribute can be used to specify the update strategy

\* aggr This aggregation represents the key-value-pairs owned by the enclosing PersistencyKeyValueDatabase

\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

KeyValueDatabaseInterface. **Tags:** atp.Status=draft

PersistencyDataElement. **Tags:** atp.Status=draft

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value data base in addition to the types already referenced as

Document ID 858: AUTOSAR\_SWS\_Persistency

PersistencyKeyValueDatabase / PersistencyFile, e.g. file

**Tags:** atp.Status=draft

<span id="page-87-0"></span>on the file system.

of the respective PersistencyInterface as a whole.

4

<span id="page-87-1"></span>**Table B.15: PersistencyInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key/value data base on deployment level.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[PersistencyDeployment](#page-84-0)*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

uri UriString 0..1 attr This attribute holds the storage location for the

**Table B.16: PersistencyKeyValueDatabase**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table B.17: PersistencyKeyValueDatabaseInterface**

— AUTOSAR CONFIDENTIAL —

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-86-1)*, *PortInterface*,

atp.recommendedPackage=PersistencyKeyValueDatabases

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyKeyValueDatabaseInterfaces

**Tags:** atp.ManifestKind=ExecutionManifest

*Attribute Type Mul. Kind Note*

*Class* **PersistencyKeyValueDatabaseInterface**

**Tags:** atp.Status=draft

AbstractImplementation

*Attribute Type Mul. Kind Note*

*Class PersistencyInterface* (abstract)

*Class* **PersistencyKeyValueDatabase**

atp.Status=draft

<span id="page-87-2"></span>[LevelUpdateStrategy](#page-83-0)

updateStrategy [PersistencyCollection](#page-83-0)

<span id="page-87-4"></span>keyValuePair [PersistencyKeyValue](#page-88-2) [Pair](#page-88-2)

data.

*[Referrable](#page-92-3)*

<span id="page-87-3"></span>[Element](#page-83-1)

<span id="page-87-5"></span>DataType

dataElement [PersistencyData](#page-83-1)

dataTypeFor Serialization

88 of 96

[Enum](#page-83-0)

value for the value side of the key-value pair.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyKeyValuePair.

1 ref This reference represents the data type applicable for the

**Tags:** atp.Status=draft

<span id="page-88-1"></span>value of the key-value pair. **Tags:** atp.Status=draft

*Class* **PersistencyKeyValuePair**

updateStrategy [PersistencyElement](#page-84-2)

<span id="page-88-4"></span>[Enum](#page-84-2)

valueDataType AbstractImplementation DataType

<span id="page-88-2"></span>of persistency.

atp.Status=draft

<span id="page-88-3"></span>[LevelUpdateStrategy](#page-84-2)

*Class* **PersistencyPortPrototypeToFileArrayMapping**

*Attribute Type Mul. Kind Note*

*Class* **PersistencyPortPrototypeToKeyValueDatabaseMapping**

database used in a persistent storage. **Tags:** atp.ManifestKind=ExecutionManifest

*Element*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

atp.Status=draft

**Tags:** atp.ManifestKind=ExecutionManifest

*Element*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

to a given PortPrototype.

atp.Status=draft

persistencyFile Array

89 of 96

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:** atp.ManifestKind=ExecutionManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-92-3) Attribute Type Mul. Kind Note*

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

<span id="page-88-5"></span>initValue ValueSpecification 1 aggr This aggregation represents the ability to define an initial

**Table B.18: PersistencyKeyValuePair**

*Note* This meta-class represents the ability to define a mapping between an array of files on deployment level

[PersistencyFileArray](#page-85-0) 1 ref This reference represents the mapped array of files.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-88-0"></span>for the mapping. **Tags:** atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

portPrototype [PortPrototype](#page-90-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-91-0) 1 ref This reference represents the process required as context

**Table B.19: PersistencyPortPrototypeToFileArrayMapping**

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key value

atp.recommendedPackage=PersistentPortPrototypeToKeyValueDatabaseMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

atp.recommendedPackage=PersistentFileProxyToFileMappings

1 ref This reference represents the mapped key-value storage.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-89-1"></span>context of the mapping. **Tags:** atp.Status=draft

execute the CRC.

<span id="page-89-3"></span>bits.

The nature of the redundant persistent storage is not further qualified and subject to integrator

Prototype

4

portPrototype [PortPrototype](#page-90-0) 0..1 iref This reference represents the affected Persistency Port

**Table B.20: PersistencyPortPrototypeToKeyValueDatabaseMapping**

algorithmFamily String 1 attr This attribute identifies the algorithm family that is used to

<span id="page-89-2"></span>length PositiveInteger 1 attr This attribute describes the length of the CRC in the unit

**Table B.21: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-89-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency

**Table B.22: PersistencyRedundancyEnum**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

process [Process](#page-91-0) 1 ref This reference represents the process required for

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

*Class* **PersistencyPortPrototypeToKeyValueDatabaseMapping** *Attribute Type Mul. Kind Note*

[PersistencyKeyValue](#page-87-1)

[Database](#page-87-1)

*Class* **PersistencyRedundancyCrc**

**Tags:** atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-90-1) Attribute Type Mul. Kind Note*

*Enumeration* **PersistencyRedundancyEnum**

level.

*Literal Description*

90 of 96

**Tags:** atp.Status=draft

**Tags:** atp.EnumerationValue=1

**Tags:** atp.EnumerationValue=0

collection level.

collection level.

decisions.

keyValue Storage

*Class PersistencyRedundancyHandling* (abstract)

<span id="page-90-1"></span>**Tags:** atp.Status=draft

*Class* **PersistencyRedundancyMOutOfN**

access to the data. **Tags:** atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-90-1) Attribute Type Mul. Kind Note*

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

91 of 96

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

Annotation

IoHwAbstractionServer

*Base ARObject*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

<span id="page-90-2"></span>**Table B.23: PersistencyRedundancyHandling**

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-90-4"></span>m PositiveInteger 1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-90-3"></span>n PositiveInteger 1 attr This attribute represents the "N" coordinate in the "M out

<span id="page-90-0"></span>**Table B.24: PersistencyRedundancyMOutOfN**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-92-3)*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

5

— AUTOSAR CONFIDENTIAL —

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

of N" scheme.

of N" scheme.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to

client/server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

Document ID 858: AUTOSAR\_SWS\_Persistency

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:** atp.Status=draft

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses* [PersistencyRedundancyCrc,](#page-89-1) [PersistencyRedundancyMOutOfN](#page-90-2)

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note* – – – – –

4

**Table B.25: PortPrototype**

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable [Executable](#page-82-0) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

**Table B.26: Process**

— AUTOSAR CONFIDENTIAL —

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

UriString 0..1 attr This attribute defines the destination file to which the

String 0..1 attr This attribute can be used to describe the logTrace

more detail.

String 0..1 attr This attribute identifies the process in the log and trace

**Tags:** atp.Status=draft

deterministic clients. **Tags:** atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

preloaded into the memory.

**Tags:** atp.Status=draft

\* aggr Applicable startup configurations. **Tags:** atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

0..1 attr This attribute defines the destination of log messages

ProcessId that is used in the log and trace message in

Document ID 858: AUTOSAR\_SWS\_Persistency

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

\* aggr Collection of annotations of this ports sender/receiver

design-time representation for the Process that owns the

communication.

*Class PortPrototype* (abstract)

SenderReceiver Annotation

atp.Status=draft

LogTraceDefaultLog LevelEnum

LogTraceLogMode

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

Enum

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-91-0"></span>**Tags:** atp.ManifestKind=ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mul. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

senderReceiver Annotation

*Class* **Process**

triggerPort Annotation

deterministic Client

logTraceDefault LogLevel

logTraceFile Path

logTraceLog Mode

logTrace ProcessDesc

logTrace ProcessId

processState Machine

stateDependent StartupConfig

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

*Class* **SoftwareCluster**

conflictsTo SoftwareCluster

**Tags:** atp.Status=draft

*Element*, *[Referrable](#page-92-3)*

DependencyFormula

*Attribute Type Mul. Kind Note*

required Interface

shortName Fragment

93 of 96

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-92-1"></span>*MultilanguageReferrable*, *[PortPrototype](#page-90-0)*, *[Referrable](#page-92-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

<span id="page-92-3"></span>**Table B.27: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-92-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

<span id="page-92-2"></span>**Table B.28: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

5

— AUTOSAR CONFIDENTIAL —

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, *NetworkConfiguration*, NmNetworkHandle, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServer

PortInterface 1 tref The interface that this port requires, i.e. the port depends

**Stereotypes:** isOfType

on another port providing the specified interface.

needs to be unique within its context and is intended for humans but even more for technical reference.

**Tags:** xml.enforceMinMultiplicity=true

composed of several shortNameFragments.

xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=conflictsTo

atp.Status=draft

*Note* Component port requiring a certain port interface.

*Attribute Type Mul. Kind Note*

Configuration, TpConnectionIdent *Attribute Type Mul. Kind Note*

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

considered in the context of a SoftwareCluster.

**Tags:** atp.Splitkey=containedPackageElement

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

a license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

Document ID 858: AUTOSAR\_SWS\_Persistency

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

definition of the SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

atp.Status=draft

atp.Status=draft

atp.Status=draft

**Stereotypes:** atpUriDef **Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

**Tags:** atp.Status=draft

respective license. **Tags:** atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

atp.Status=draft

Cluster.

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the the full text of

5

— AUTOSAR CONFIDENTIAL —

[Process](#page-91-0) \* ref This reference represent the processes contained in the

**Tags:** atp.Status=draft

enclosing SoftwareCluster. **Tags:** atp.Status=draft

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=dependsOn

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

**Tags:** atp.Splitkey=diagnosticAddress

0..1 ref This reference represents the definition of the diagnostic

\* ref This reference identifies AdaptiveModuleInstantiations

**Tags:** atp.Splitkey=moduleInstantiation

FibexElement \* ref This allows for referencing FibexElements that need to be

4

ARElement \* ref This reference represents the collection of model

*Class* **SoftwareCluster**

UploadablePackage

DependencyFormula

SoftwareCluster DiagnosticAddress

AdaptiveModule Instantiation

Set

DiagnosticContribution

Element

dependsOn SoftwareCluster

contained ARElement

containedFibex Element

contained Package Element

contained Process

diagnostic Address

diagnostic Extract

module Instantiation

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

Clusters of an "umbrella" SoftwareCluster.

**Tags:** atp.Splitkey=subSoftwareCluster

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

only able to update but not for initial installation.

the packager generating the SoftwarePackage.

Document ID 858: AUTOSAR\_SWS\_Persistency

1 ref This reference identifies the certificate that represents the

1 attr This attribute governs the action to be taken after the installation of the SoftwareCluster completed.

the UCM for this SoftwarePackage.

the UCM for this SoftwarePackage.

PositiveInteger 1 attr This size represents the size of the compressed Software Package.

RevisionLabelString 1 attr This attribute identifies the maximum supported version of

RevisionLabelString 1 attr This attribute identifies the minimum supported version of

packager's signature. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Stereotypes:** atpSplitable

AUTOSAR vendor list.

1 attr This attribute can be used to describe a version

vendor's signature. **Tags:** atp.Status=draft

atp.Status=draft

4

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

<span id="page-94-1"></span>**Table B.29: SoftwareCluster**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

isDeltaPackage Boolean 1 attr This attribute denotes whether the SoftwarePackage is

packagerId PositiveInteger 1 attr This attribute identifies Id of the organization that provides

5

— AUTOSAR CONFIDENTIAL —

[SoftwareCluster](#page-92-2) \* ref This reference is used to identify the sub-Software

*Class* **SoftwareCluster**

CryptoService Certificate

**Tags:** atp.Status=draft

*Element*, *[Referrable](#page-92-3)*

ActivationActionEnum

CryptoService Certificate

*Attribute Type Mul. Kind Note*

<span id="page-94-0"></span>version [StrongRevisionLabel](#page-95-0) [String](#page-95-0)

*Class* **SoftwarePackage**

actionType SoftwarePackageAction TypeEnum

activationAction SoftwarePackage

compressed Software PackageSize

maximum SupportedUcm Version

minimum SupportedUcm Version

packager Signature

95 of 96

subSoftware Cluster

vendor Signature

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

ARElements cannot aggregate each other.

may be specific for a given country.

has to be available on the target.

**Tags:** atp.Status=draft

PositiveInteger 1 attr This attribute gives an indication about the storage that

which requires four integer numbers separated by a dot, representing from left to right MajorVersion,

4

softwareCluster [SoftwareCluster](#page-92-2) 1 ref This reference identifies the SoftwareCluster that belongs

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-95-0"></span>**Table B.30: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an engineering object. It represents a pattern

**Table B.31: StrongRevisionLabelString**

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

MinorVersion, PatchVersion, and BuildVersion.

xml.xsd.pattern=[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+

Legal patterns are for example:

**Tags:** atp.Status=draft

xml.xsd.type=string

*Class* **SoftwarePackage**

*Primitive* **StrongRevisionLabelString**

4.0.0.3456 4.0.0.1234565

uncompressed SoftwareCluster

Size