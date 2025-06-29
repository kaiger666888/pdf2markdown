**Document Title** Specification of Persistency

**Document Change History**

storages

constants

• Introduced reset and restore of

• Improved compliance with general

• Changed Document Status from

• Improved naming of classes /

• Reworked installation/update • Support for parallel execution in

• Cleaned up usage of ara::core

• Introduction of ara::core types and switch to exceptionless API • Rework of redundancy approach • Support for resource limitation

• Improvements and harmonization of KeyValueStorage and FileProxy API

Document ID 858: AUTOSAR\_SWS\_Persistency

• Installation / update of persistent

• Data types supported by KeyValueStorage API

• Improved naming and consistency of classes / methods / functions /

• Introduced storage statistics

AUTOSAR concepts

Final to published

methods / functions

multiple threads

concepts

data

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 113

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

• Introduction of AUTOSAR model

• Rework of FileProxy / Stream API

• Security added • Redundancy added

• Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

2017-10-27 17-10

2017-03-31 17-03

2 of 113

AUTOSAR Release Management

AUTOSAR Release Management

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

3 of 113

writing from the publisher.

**Table of Contents**

4 of 113

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-7-1) 8

[3 Related documentation](#page-7-2) 8

[4 Constraints and assumptions](#page-8-0) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-9-1) 10

[7 Functional specification](#page-25-0) 26

[8 API specification](#page-39-0) 40

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.1 ara::core Types](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2 Key-Value Storage](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.2.1 OpenKeyValueStorage](#page-39-3) . . . . . . . . . . . . . . . . . . . . . 40 [8.2.2 RecoverKeyValueStorage](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [8.2.3 ResetKeyValueStorage](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [8.2.4 GetCurrentKeyValueStorageSize](#page-41-0) . . . . . . . . . . . . . . . . 42 [8.2.5 KeyValueStorage class](#page-41-1) . . . . . . . . . . . . . . . . . . . . . 42 [8.2.5.1 KeyValueStorage::KeyValueStorage](#page-42-0) . . . . . . . . . 43

[7.1 Architecture](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2 Functional Cluster Lifecycle](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1 Initialization and Shutdown of Persistency](#page-26-1) . . . . . . . . . . . 27 [7.3 Parallel Access to Persistent Data](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [7.4 Security concepts](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5 Redundancy concepts](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5.1 Redundancy types](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.6 Installation and Update of Persistent Data](#page-29-1) . . . . . . . . . . . . . . . . 30 [7.6.1 Installation of Persistent Data](#page-32-0) . . . . . . . . . . . . . . . . . . 33 [7.6.1.1 Installation of Key-Value Storage](#page-32-1) . . . . . . . . . . . 33 [7.6.1.2 Installation of File Storage](#page-33-0) . . . . . . . . . . . . . . . 34 [7.6.2 Update of Persistent Data](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [7.6.2.1 Update of Key-Value Storage](#page-34-1) . . . . . . . . . . . . . 35 [7.6.2.2 Update of File Storage](#page-35-0) . . . . . . . . . . . . . . . . . 36 [7.6.3 Roll-Back of Persistent Data after Failed Update](#page-36-0) . . . . . . . 37 [7.6.4 Removal of Persistent Data](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.7 Supported data types in Key-Value Storage](#page-37-1) . . . . . . . . . . . . . . . 38 [7.8 Resource management concepts](#page-37-2) . . . . . . . . . . . . . . . . . . . . . 38

[3.1 Input documents & related standards and norms](#page-7-3) . . . . . . . . . . . . 8

[4.1 Limitations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Constraints on Configuration](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.3 Direct Access to Storage Hardware](#page-8-3) . . . . . . . . . . . . . . . . . . . . 9

[8.2.5.2 KeyValueStorage::operator=](#page-43-0) . . . . . . . . . . . . . . 44 [8.2.5.3 KeyValueStorage::~KeyValueStorage](#page-43-1) . . . . . . . . . 44 [8.2.5.4 KeyValueStorage::GetAllKeys](#page-44-0) . . . . . . . . . . . . . 45 [8.2.5.5 KeyValueStorage::HasKey](#page-44-1) . . . . . . . . . . . . . . . 45 [8.2.5.6 KeyValueStorage::GetValue](#page-45-0) . . . . . . . . . . . . . . 46 [8.2.5.7 KeyValueStorage::SetValue](#page-45-1) . . . . . . . . . . . . . . 46 [8.2.5.8 KeyValueStorage::RemoveKey](#page-46-0) . . . . . . . . . . . . 47 [8.2.5.9 KeyValueStorage::RemoveAllKeys](#page-46-1) . . . . . . . . . . 47 [8.2.5.10 KeyValueStorage::SyncToStorage](#page-47-0) . . . . . . . . . . 48 [8.2.5.11 KeyValueStorage::DiscardPendingChanges](#page-47-1) . . . . . 48

[8.3 File Storage](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1 OpenFileStorage](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.2 RecoverAllFiles](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.3 ResetAllFiles](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.4 GetCurrentFileStorageSize](#page-50-1) . . . . . . . . . . . . . . . . . . . 51 [8.3.5 Helper Functions for BasicOperations Class](#page-51-0) . . . . . . . . . 52 [8.3.5.1 operator| for BasicOperations::OpenMode](#page-51-1) . . . . . . 52 [8.3.5.2 operator& for BasicOperations::OpenMode](#page-51-2) . . . . . 52 [8.3.6 Helper Functions for ReadWriteAccessor Class](#page-52-0) . . . . . . . 53 [8.3.6.1 endl](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.6.2 flush](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.7 FileStorage Class](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.7.1 FileStorage::FileStorage](#page-53-1) . . . . . . . . . . . . . . . . 54 [8.3.7.2 FileStorage::operator=](#page-54-0) . . . . . . . . . . . . . . . . . 55 [8.3.7.3 FileStorage::~FileStorage](#page-55-0) . . . . . . . . . . . . . . . 56 [8.3.7.4 FileStorage::GetAllFileNames](#page-55-1) . . . . . . . . . . . . . 56 [8.3.7.5 FileStorage::DeleteFile](#page-55-2) . . . . . . . . . . . . . . . . . 56 [8.3.7.6 FileStorage::FileExists](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.3.7.7 FileStorage::RecoverFile](#page-56-1) . . . . . . . . . . . . . . . . 57 [8.3.7.8 FileStorage::ResetFile](#page-57-0) . . . . . . . . . . . . . . . . . 58 [8.3.7.9 FileStorage::GetCurrentFileSize](#page-58-0) . . . . . . . . . . . . 59 [8.3.7.10 FileStorage::OpenFileReadWrite](#page-58-1) . . . . . . . . . . . 59 [8.3.7.11 FileStorage::OpenFileReadOnly](#page-59-0) . . . . . . . . . . . 60 [8.3.7.12 FileStorage::OpenFileWriteOnly](#page-60-0) . . . . . . . . . . . . 61 [8.3.8 Char Traits Wrapper](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.8.1 int\\_type](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.8.2 pos\\_type](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.8.3 off\\_type](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.9 BasicOperations class](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.9.1 BasicOperations::BasicOperations](#page-63-0) . . . . . . . . . . 64 [8.3.9.2 BasicOperations::operator=](#page-64-0) . . . . . . . . . . . . . . 65 [8.3.9.3 BasicOperations::~BasicOperations](#page-64-1) . . . . . . . . . 65 [8.3.9.4 BasicOperations::SeekOrigin](#page-65-0) . . . . . . . . . . . . . 66 [8.3.9.5 BasicOperations::OpenMode](#page-65-1) . . . . . . . . . . . . . 66 [8.3.9.6 BasicOperations::tell](#page-66-0) . . . . . . . . . . . . . . . . . . 67 [8.3.9.7 BasicOperations::seek](#page-66-1) . . . . . . . . . . . . . . . . . 67

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[8.3.9.8 BasicOperations::good](#page-67-0) . . . . . . . . . . . . . . . . . 68 [8.3.9.9 BasicOperations::eof](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [8.3.9.10 BasicOperations::fail](#page-68-1) . . . . . . . . . . . . . . . . . . 69 [8.3.9.11 BasicOperations::bad](#page-69-0) . . . . . . . . . . . . . . . . . 70 [8.3.9.12 BasicOperations::operator!](#page-69-1) . . . . . . . . . . . . . . 70 [8.3.9.13 BasicOperations::operator bool](#page-69-2) . . . . . . . . . . . . 70 [8.3.9.14 BasicOperations::clear](#page-70-0) . . . . . . . . . . . . . . . . . 71 [8.3.10 ReadAccessor class](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.10.1 ReadAccessor::peek](#page-71-0) . . . . . . . . . . . . . . . . . . 72 [8.3.10.2 ReadAccessor::get](#page-71-1) . . . . . . . . . . . . . . . . . . . 72 [8.3.10.3 ReadAccessor::read](#page-72-0) . . . . . . . . . . . . . . . . . . 73 [8.3.10.4 ReadAccessor::getline](#page-72-1) . . . . . . . . . . . . . . . . . 73 [8.3.11 ReadWriteAccessor class](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.3.11.1 ReadWriteAccessor::fsync](#page-73-1) . . . . . . . . . . . . . . . 74 [8.3.11.2 ReadWriteAccessor::write](#page-73-2) . . . . . . . . . . . . . . . 74 [8.3.11.3 ReadWriteAccessor::flush](#page-74-0) . . . . . . . . . . . . . . . 75 [8.3.11.4 ReadWriteAccessor::operator<<](#page-74-1) . . . . . . . . . . . 75

[8.4 Update and Removal of Persistent Data](#page-76-0) . . . . . . . . . . . . . . . . . 77 [8.4.1 RegisterApplicationDataUpdateCallback](#page-76-1) . . . . . . . . . . . 77 [8.4.2 UpdatePersistency](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.4.3 ResetPersistency](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5 Handle Classes](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.1 SharedHandle Class](#page-77-2) . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.1.1 SharedHandle::SharedHandle](#page-78-0) . . . . . . . . . . . . . 79 [8.5.1.2 SharedHandle::operator=](#page-79-0) . . . . . . . . . . . . . . . 80 [8.5.1.3 SharedHandle::operator bool](#page-79-1) . . . . . . . . . . . . . 80 [8.5.1.4 SharedHandle::Operator->](#page-80-0) . . . . . . . . . . . . . . . 81 [8.5.1.5 SharedHandle::Operator\\*](#page-81-0) . . . . . . . . . . . . . . . 82 [8.5.2 UniqueHandle Class](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . 82 [8.5.2.1 UniqueHandle::UniqueHandle](#page-82-0) . . . . . . . . . . . . . 83 [8.5.2.2 UniqueHandle::operator=](#page-82-1) . . . . . . . . . . . . . . . 83 [8.5.2.3 UniqueHandle::operator bool](#page-83-0) . . . . . . . . . . . . . 84 [8.5.2.4 UniqueHandle::Operator->](#page-84-0) . . . . . . . . . . . . . . . 85 [8.5.2.5 UniqueHandle::Operator\\*](#page-84-1) . . . . . . . . . . . . . . . 85

[8.6 Errors](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.6.1 PerErrc](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.6.2 GetPerDomain](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.6.3 MakeErrorCode](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.6.4 PerException](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.6.4.1 PerException::PerException](#page-88-0) . . . . . . . . . . . . . . 89 [8.6.5 PerErrorDomain](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.6.5.1 PerErrorDomain::PerErrorDomain](#page-89-0) . . . . . . . . . . . 90 [8.6.5.2 PerErrorDomain::Name](#page-89-1) . . . . . . . . . . . . . . . . 90 [8.6.5.3 PerErrorDomain::Message](#page-89-2) . . . . . . . . . . . . . . . 90 [8.6.5.4 PerErrorDomain::ThrowAsException](#page-90-0) . . . . . . . . . 91

[A Not applicable requirements](#page-90-1) 91

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[B Mentioned Class Tables](#page-90-2) 91

[C History of Specification Items](#page-107-0) 108

[Release 17-03](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [C.1.1 Added Traceables in 17-03](#page-107-2) . . . . . . . . . . . . . . . . . . . 108 [C.1.2 Changed Traceables in 17-03](#page-107-3) . . . . . . . . . . . . . . . . . . 108 [C.1.3 Deleted Traceables in 17-03](#page-107-4) . . . . . . . . . . . . . . . . . . 108

[Release 17-10](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [C.2.1 Added Traceables in 17-10](#page-108-1) . . . . . . . . . . . . . . . . . . . 109 [C.2.2 Changed Traceables in 17-10](#page-108-2) . . . . . . . . . . . . . . . . . . 109 [C.2.3 Deleted Traceables in 17-10](#page-108-3) . . . . . . . . . . . . . . . . . . 109

[Release 18-03](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [C.3.1 Added Traceables in 18-03](#page-109-1) . . . . . . . . . . . . . . . . . . . 110 [C.3.2 Changed Traceables in 18-03](#page-109-2) . . . . . . . . . . . . . . . . . . 110 [C.3.3 Deleted Traceables in 18-03](#page-109-3) . . . . . . . . . . . . . . . . . . 110

[Release 18-10](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [C.4.1 Added Traceables in 18-10](#page-110-1) . . . . . . . . . . . . . . . . . . . 111 [C.4.2 Changed Traceables in 18-10](#page-110-2) . . . . . . . . . . . . . . . . . . 111 [C.4.3 Deleted Traceables in 18-10](#page-110-3) . . . . . . . . . . . . . . . . . . 111

[Release 19-03](#page-110-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [C.5.1 Added Traceables in 19-03](#page-110-5) . . . . . . . . . . . . . . . . . . . 111 [C.5.2 Changed Traceables in 19-03](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [C.5.3 Deleted Traceables in 19-03](#page-111-1) . . . . . . . . . . . . . . . . . . 112

[Release 19-11](#page-111-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [C.6.1 Added Traceables in 19-11](#page-111-3) . . . . . . . . . . . . . . . . . . . 112 [C.6.2 Changed Traceables in 19-11](#page-112-0) . . . . . . . . . . . . . . . . . . 113 [C.6.3 Deleted Traceables in 19-11](#page-112-1) . . . . . . . . . . . . . . . . . . 113

[C.1 Specification Item History of this document according to AUTOSAR](#page-107-1)

[C.2 Specification Item History of this document according to AUTOSAR](#page-108-0)

[C.3 Specification Item History of this document according to AUTOSAR](#page-109-0)

[C.4 Specification Item History of this document according to AUTOSAR](#page-110-0)

[C.5 Specification Item History of this document according to AUTOSAR](#page-110-4)

[C.6 Specification Item History of this document according to AUTOSAR](#page-111-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-7-0"></span>**1 Introduction and functional overview**

<span id="page-7-1"></span>**2 Acronyms and Abbreviations**

KVS [Key-Value Storage](#page-7-6)

**Abbreviation / Acronym Description**

**Terms Description**

<span id="page-7-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-7-10"></span>[2] Specification of Manifest

<span id="page-7-5"></span>[1] Glossary

8 of 113

[tency](#page-7-4) that are not included in the [\[1,](#page-7-5) AUTOSAR glossary].

<span id="page-7-9"></span>File Storage A set of files that are stored persistently.

within the Adaptive Platform.

cycles.

This document is the software specification of the [Persistency](#page-7-4) functional cluster

[Persistency](#page-7-4) offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition

The [Persistency](#page-7-4) functional cluster will typically be implemented as a library that runs within a [Process](#page-102-0) of an Adaptive Application, with the rights of that [Process](#page-102-0).

The glossary below includes acronyms and abbreviations relevant to the [Persis-](#page-7-4)

<span id="page-7-7"></span>Key-Value Pair A key with an associated value, to be stored in a [Key-Value](#page-7-6)

<span id="page-7-4"></span>Persistency The functional cluster described in this document, which han-

— AUTOSAR CONFIDENTIAL —

<span id="page-7-8"></span>[Key-Value Storages](#page-7-6). Persistent Data Data that is stored in the persistent memory that can be accessed

by one [Process](#page-102-0).

one [Process](#page-102-0).

<span id="page-7-3"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-6"></span>Key-Value Storage A set of [key-value pairs](#page-7-7) that are stored persistently.

[Storage](#page-7-6) together with the type of the value.

dles [persistent data](#page-7-8) of AUTOSAR Adaptive Applications and other functional clusters in [File Storages](#page-7-9) and

[Persistency](#page-7-4) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-102-0)es is not supported as the data is owned exclusively by

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-8-4"></span>[3] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

<span id="page-8-5"></span>[4] General Requirements specific to Adaptive Platform

AUTOSAR\_RS\_UpdateAndConfigManagement

<span id="page-8-6"></span>[5] Requirements on Update and Configuration Management

<span id="page-8-7"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

• The configuration of encryption for [Persistency](#page-7-4) is not defined in [\[2\]](#page-7-10).

There are several constraints on the [Persistency](#page-7-4) configuration that need to be observed by the tooling which creates/processes this part of the Execution Manifest.

Modern embedded controllers use flash memory and similar hardware to store data. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses.

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash [d](#page-7-4)river that takes care of wear leveling, such that a typical implementation of the [Per-](#page-7-4)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

In the end, the cell will produce arbitrary values on each read access.

<span id="page-8-8"></span>[7] Specification of Platform Types for Adaptive Platform

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Constraints on Configuration**

<span id="page-8-3"></span>**4.3 Direct Access to Storage Hardware**

These constraints are defined in [\[2\]](#page-7-10).

over the whole memory area.

9 of 113

AUTOSAR\_SWS\_CoreTypes

<span id="page-8-1"></span>**4.1 Limitations**

<span id="page-8-9"></span>[8] Specification of Core Types for Adaptive Platform

[\[SWS\\_PER\\_NA\]](#page-90-3)

[\[SWS\\_PER\\_NA\]](#page-90-3)

Document ID 858: AUTOSAR\_SWS\_Persistency

[sistency](#page-7-4) will not have to care about the wear leveling. This use case is therefore not

The [Persistency](#page-7-4) is (at least partially) compiled as part of an [Executable](#page-92-0) of an Adaptive Application, and therefore also executed as part of a [Process](#page-102-0), which

For the implementation of redundancy and security purposes, the [Persistency](#page-7-4) ac-

For the installation, update, and deletion of persisted data, the [Persistency](#page-7-4) interacts

The following table references the features specified in [\[3\]](#page-8-4), [\[4\]](#page-8-5), [\[5\]](#page-8-6) and links to the

— AUTOSAR CONFIDENTIAL —

**Feature Description Satisfied by**

<span id="page-9-5"></span><span id="page-9-2"></span>**[RS\_AP\_00115]** Namespaces. [\[SWS\\_PER\\_00002\]](#page-39-4) **[RS\_AP\_00116]** Header file name. [\[SWS\\_PER\\_NA\]](#page-90-3)

support source code portability for AUTOSAR Adaptive applications.

described in any detail in this specification.

<span id="page-9-1"></span>**6 Requirements Tracing**

fulfillments of these.

10 of 113

<span id="page-9-0"></span>**5 Dependencies to other modules**

cesses services of the Adaptive Crypto Interface.

<span id="page-9-3"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall

<span id="page-9-4"></span>**[RS\_AP\_00114]** C++ interface shall be compatible with

C++11.

with the Update and Configuration Management (UCM).

creates an implicit dependency on the Execution Management.

[\[SWS\\_PER\\_00043\]](#page-44-3) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00162\]](#page-66-2) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [\[SWS\\_PER\\_00313\]](#page-89-3) [\[SWS\\_PER\\_00314\]](#page-89-4) [\[SWS\\_PER\\_00315\]](#page-89-5) [\[SWS\\_PER\\_00323\]](#page-43-2) [\[SWS\\_PER\\_00325\]](#page-43-3) [\[SWS\\_PER\\_00327\]](#page-54-1) [\[SWS\\_PER\\_00329\]](#page-54-2) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3)

<span id="page-10-0"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_PER\\_00042\]](#page-44-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00345\]](#page-64-2) [\[SWS\\_PER\\_00347\]](#page-64-3) [\[SWS\\_PER\\_00351\]](#page-87-3) [\[SWS\\_PER\\_00352\]](#page-87-4) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00368\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-79-3) [\[SWS\\_PER\\_00372\]](#page-82-2) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00398\]](#page-79-4) [\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00043\]](#page-44-3) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-11-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-44-2)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00162\]](#page-66-2) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [\[SWS\\_PER\\_00313\]](#page-89-3) [\[SWS\\_PER\\_00314\]](#page-89-4) [\[SWS\\_PER\\_00315\]](#page-89-5) [\[SWS\\_PER\\_00322\]](#page-42-1) [\[SWS\\_PER\\_00323\]](#page-43-2) [\[SWS\\_PER\\_00324\]](#page-42-2) [\[SWS\\_PER\\_00325\]](#page-43-3) [\[SWS\\_PER\\_00326\]](#page-53-2) [\[SWS\\_PER\\_00327\]](#page-54-1) [\[SWS\\_PER\\_00328\]](#page-54-3) [\[SWS\\_PER\\_00329\]](#page-54-2) [\[SWS\\_PER\\_00330\]](#page-55-5) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00344\]](#page-63-1) [\[SWS\\_PER\\_00345\]](#page-64-2) [\[SWS\\_PER\\_00346\]](#page-63-2) [\[SWS\\_PER\\_00347\]](#page-64-3) [\[SWS\\_PER\\_00348\]](#page-64-4) [\[SWS\\_PER\\_00350\]](#page-90-4) [\[SWS\\_PER\\_00351\]](#page-87-3) [\[SWS\\_PER\\_00352\]](#page-87-4) [\[SWS\\_PER\\_00355\]](#page-88-2) [\[SWS\\_PER\\_00356\]](#page-76-4) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00367\]](#page-78-1) [\[SWS\\_PER\\_00368\]](#page-79-2)

13 of 113

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00369\]](#page-78-2) [\[SWS\\_PER\\_00370\]](#page-79-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-82-2) [\[SWS\\_PER\\_00373\]](#page-82-4) [\[SWS\\_PER\\_00374\]](#page-83-2) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00404\]](#page-63-3) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00315\]](#page-89-5) [\[SWS\\_PER\\_00322\]](#page-42-1) [\[SWS\\_PER\\_00323\]](#page-43-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-13-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-44-3)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00326\]](#page-53-2) [\[SWS\\_PER\\_00327\]](#page-54-1) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00344\]](#page-63-1) [\[SWS\\_PER\\_00345\]](#page-64-2) [\[SWS\\_PER\\_00350\]](#page-90-4) [\[SWS\\_PER\\_00351\]](#page-87-3) [\[SWS\\_PER\\_00355\]](#page-88-2) [\[SWS\\_PER\\_00356\]](#page-76-4) [\[SWS\\_PER\\_00367\]](#page-78-1) [\[SWS\\_PER\\_00368\]](#page-79-2) [\[SWS\\_PER\\_00369\]](#page-78-2) [\[SWS\\_PER\\_00370\]](#page-79-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-82-2) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00147\]](#page-65-3) [\[SWS\\_PER\\_00180\]](#page-61-2) [\[SWS\\_PER\\_00181\]](#page-62-3) [\[SWS\\_PER\\_00182\]](#page-62-4) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-88-3) [\[SWS\\_PER\\_00339\]](#page-42-3) [\[SWS\\_PER\\_00340\]](#page-53-3) [\[SWS\\_PER\\_00341\]](#page-62-5) [\[SWS\\_PER\\_00342\]](#page-70-3) [\[SWS\\_PER\\_00343\]](#page-73-5) [\[SWS\\_PER\\_00354\]](#page-87-5) [\[SWS\\_PER\\_00359\]](#page-81-4) [\[SWS\\_PER\\_00362\]](#page-77-4)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-14-0"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-65-2)

<span id="page-14-1"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_PER\\_NA\]](#page-90-3)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00043\]](#page-44-3) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-88-3) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00354\]](#page-87-5) [\[SWS\\_PER\\_00356\]](#page-76-4) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

<span id="page-15-0"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-44-2)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00042\]](#page-44-2) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00322\]](#page-42-1) [\[SWS\\_PER\\_00326\]](#page-53-2) [\[SWS\\_PER\\_00330\]](#page-55-5) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-16-0"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_PER\\_00046\]](#page-45-2)

<span id="page-16-1"></span>**[RS\_AP\_00129]** Public types defined by functional clusters

17 of 113

shall be designed to allow implementation without dynamic memory allocation.

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00344\]](#page-63-1) [\[SWS\\_PER\\_00348\]](#page-64-4) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00367\]](#page-78-1) [\[SWS\\_PER\\_00369\]](#page-78-2) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00398\]](#page-79-4) [\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_NA\]](#page-90-3)

[\[SWS\\_PER\\_00043\]](#page-44-3) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-17-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform shall

environment.

18 of 113

represent a rich and modern programming

<span id="page-17-0"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_PER\\_00042\]](#page-44-2)

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00162\]](#page-66-2) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [\[SWS\\_PER\\_00313\]](#page-89-3) [\[SWS\\_PER\\_00314\]](#page-89-4) [\[SWS\\_PER\\_00315\]](#page-89-5) [\[SWS\\_PER\\_00322\]](#page-42-1) [\[SWS\\_PER\\_00323\]](#page-43-2) [\[SWS\\_PER\\_00326\]](#page-53-2) [\[SWS\\_PER\\_00327\]](#page-54-1) [\[SWS\\_PER\\_00330\]](#page-55-5) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00344\]](#page-63-1) [\[SWS\\_PER\\_00345\]](#page-64-2) [\[SWS\\_PER\\_00348\]](#page-64-4) [\[SWS\\_PER\\_00351\]](#page-87-3) [\[SWS\\_PER\\_00352\]](#page-87-4) [\[SWS\\_PER\\_00355\]](#page-88-2) [\[SWS\\_PER\\_00356\]](#page-76-4) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00367\]](#page-78-1) [\[SWS\\_PER\\_00368\]](#page-79-2) [\[SWS\\_PER\\_00369\]](#page-78-2) [\[SWS\\_PER\\_00370\]](#page-79-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-82-2) [\[SWS\\_PER\\_00375\]](#page-58-3)

19 of 113

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00398\]](#page-79-4) [\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00330\]](#page-55-5) [\[SWS\\_PER\\_00348\]](#page-64-4)

[\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00162\]](#page-66-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-19-1"></span>**[RS\_AP\_00134]** noexcept behavior of class destructors [\[SWS\\_PER\\_00050\]](#page-43-4)

— AUTOSAR CONFIDENTIAL —

<span id="page-19-0"></span>**[RS\_PER\_00001]** Persistency shall support storage of persistent data

[\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [\[SWS\\_PER\\_00302\]](#page-37-3) [\[SWS\\_PER\\_00303\]](#page-37-4) [\[SWS\\_PER\\_00304\]](#page-37-5) [\[SWS\\_PER\\_00309\]](#page-27-1) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00349\]](#page-88-4) [\[SWS\\_PER\\_00353\]](#page-89-6) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00398\]](#page-79-4) [\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3)

[\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [\[SWS\\_PER\\_00322\]](#page-42-1) [\[SWS\\_PER\\_00323\]](#page-43-2) [\[SWS\\_PER\\_00324\]](#page-42-2) [\[SWS\\_PER\\_00325\]](#page-43-3) [\[SWS\\_PER\\_00339\]](#page-42-3) [\[SWS\\_PER\\_00344\]](#page-63-1) [\[SWS\\_PER\\_00345\]](#page-64-2) [\[SWS\\_PER\\_00346\]](#page-63-2) [\[SWS\\_PER\\_00347\]](#page-64-3) [\[SWS\\_PER\\_00348\]](#page-64-4) [\[SWS\\_PER\\_00359\]](#page-81-4) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00362\]](#page-77-4) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-82-2) [\[SWS\\_PER\\_00373\]](#page-82-4) [\[SWS\\_PER\\_00374\]](#page-83-2) [\[SWS\\_PER\\_00398\]](#page-79-4)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-20-0"></span>**[RS\_PER\_00002]** Persistency shall support to retrieve data

platform instance

21 of 113

that has been persistently stored on a

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3) [\[SWS\\_PER\\_00404\]](#page-63-3)

[\[SWS\\_PER\\_00042\]](#page-44-2) [\[SWS\\_PER\\_00043\]](#page-44-3) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00146\]](#page-65-2) [\[SWS\\_PER\\_00147\]](#page-65-3) [\[SWS\\_PER\\_00180\]](#page-61-2) [\[SWS\\_PER\\_00181\]](#page-62-3) [\[SWS\\_PER\\_00182\]](#page-62-4) [\[SWS\\_PER\\_00331\]](#page-41-3) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00341\]](#page-62-5) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00398\]](#page-79-4) [\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3)

[\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00162\]](#page-66-2)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-21-0"></span>**[RS\_PER\_00003]** Persistency shall support identification of

<span id="page-21-1"></span>**[RS\_PER\_00004]** Persistency shall support access to file-like

— AUTOSAR CONFIDENTIAL —

structures

22 of 113

data using a unique identifier

[\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [\[SWS\\_PER\\_00326\]](#page-53-2) [\[SWS\\_PER\\_00327\]](#page-54-1) [\[SWS\\_PER\\_00328\]](#page-54-3) [\[SWS\\_PER\\_00329\]](#page-54-2) [\[SWS\\_PER\\_00330\]](#page-55-5) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00340\]](#page-53-3) [\[SWS\\_PER\\_00342\]](#page-70-3) [\[SWS\\_PER\\_00343\]](#page-73-5) [\[SWS\\_PER\\_00367\]](#page-78-1) [\[SWS\\_PER\\_00368\]](#page-79-2) [\[SWS\\_PER\\_00369\]](#page-78-2) [\[SWS\\_PER\\_00370\]](#page-79-3) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2)

[\[SWS\\_PER\\_00210\]](#page-28-2) [\[SWS\\_PER\\_00211\]](#page-28-3)

[\[SWS\\_PER\\_00221\]](#page-28-4) [\[SWS\\_PER\\_00317\]](#page-28-5) [\[SWS\\_PER\\_00318\]](#page-29-2) [\[SWS\\_PER\\_00319\]](#page-29-3)

[\[SWS\\_PER\\_00222\]](#page-28-6) [\[SWS\\_PER\\_00317\]](#page-28-5) [\[SWS\\_PER\\_00318\]](#page-29-2) [\[SWS\\_PER\\_00319\]](#page-29-3)

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-22-0"></span>**[RS\_PER\_00005]** Persistency shall support encryption/

<span id="page-22-1"></span>**[RS\_PER\_00008]** Persistency shall support detection of data

<span id="page-22-2"></span>**[RS\_PER\_00009]** Persistency shall support data recovery

corrupted

23 of 113

decryption of persistent data

corruption in persistent memory

mechanisms if persistent data was

— AUTOSAR CONFIDENTIAL —

[\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00210\]](#page-28-2) [\[SWS\\_PER\\_00211\]](#page-28-3) [\[SWS\\_PER\\_00251\]](#page-31-0) [\[SWS\\_PER\\_00252\]](#page-32-2) [\[SWS\\_PER\\_00253\]](#page-32-3) [\[SWS\\_PER\\_00254\]](#page-33-1) [\[SWS\\_PER\\_00265\]](#page-33-2) [\[SWS\\_PER\\_00266\]](#page-33-3) [\[SWS\\_PER\\_00267\]](#page-33-4) [\[SWS\\_PER\\_00275\]](#page-35-1) [\[SWS\\_PER\\_00277\]](#page-35-2) [\[SWS\\_PER\\_00281\]](#page-36-1) [\[SWS\\_PER\\_00283\]](#page-36-2) [\[SWS\\_PER\\_00304\]](#page-37-5) [\[SWS\\_PER\\_00317\]](#page-28-5) [\[SWS\\_PER\\_00318\]](#page-29-2) [\[SWS\\_PER\\_00319\]](#page-29-3) [\[SWS\\_PER\\_00320\]](#page-37-6) [\[SWS\\_PER\\_00321\]](#page-38-0) [\[SWS\\_PER\\_00332\]](#page-45-3) [\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00378\]](#page-30-0) [\[SWS\\_PER\\_00379\]](#page-30-1) [\[SWS\\_PER\\_00380\]](#page-31-1) [\[SWS\\_PER\\_00381\]](#page-31-2) [\[SWS\\_PER\\_00382\]](#page-32-4) [\[SWS\\_PER\\_00383\]](#page-32-5) [\[SWS\\_PER\\_00384\]](#page-33-5) [\[SWS\\_PER\\_00385\]](#page-33-6) [\[SWS\\_PER\\_00386\]](#page-34-2) [\[SWS\\_PER\\_00387\]](#page-34-3) [\[SWS\\_PER\\_00388\]](#page-34-4) [\[SWS\\_PER\\_00389\]](#page-34-5) [\[SWS\\_PER\\_00390\]](#page-34-6)

<span id="page-23-0"></span>**[RS\_PER\_00010]** The layout of persistent data shall be configurable

24 of 113

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_CONSTR\\_00002\]](#page-30-2) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-33-7) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-34-7)

[\[SWS\\_PER\\_CONSTR\\_00002\]](#page-30-2) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-33-7) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-34-7)

[\[SWS\\_PER\\_00251\]](#page-31-0) [\[SWS\\_PER\\_00275\]](#page-35-1) [\[SWS\\_PER\\_00277\]](#page-35-2) [\[SWS\\_PER\\_00281\]](#page-36-1) [\[SWS\\_PER\\_00283\]](#page-36-2) [\[SWS\\_PER\\_00356\]](#page-76-4) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00378\]](#page-30-0) [\[SWS\\_PER\\_00379\]](#page-30-1) [\[SWS\\_PER\\_00380\]](#page-31-1) [\[SWS\\_PER\\_00381\]](#page-31-2) [\[SWS\\_PER\\_00386\]](#page-34-2) [\[SWS\\_PER\\_00387\]](#page-34-3) [\[SWS\\_PER\\_00388\]](#page-34-4) [\[SWS\\_PER\\_00389\]](#page-34-5) [\[SWS\\_PER\\_00390\]](#page-34-6) [\[SWS\\_PER\\_00391\]](#page-35-3) [\[SWS\\_PER\\_00392\]](#page-35-4) [\[SWS\\_PER\\_00393\]](#page-35-5) [\[SWS\\_PER\\_00394\]](#page-35-6) [\[SWS\\_PER\\_00395\]](#page-36-3)

[\[SWS\\_PER\\_00378\]](#page-30-0) [\[SWS\\_PER\\_00396\]](#page-36-4)

[\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00397\]](#page-37-7)

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00391\]](#page-35-3) [\[SWS\\_PER\\_00392\]](#page-35-4) [\[SWS\\_PER\\_00393\]](#page-35-5) [\[SWS\\_PER\\_00394\]](#page-35-6) [\[SWS\\_PER\\_00395\]](#page-36-3)

[\[SWS\\_PER\\_00320\]](#page-37-6) [\[SWS\\_PER\\_00321\]](#page-38-0)

[\[SWS\\_PER\\_00251\]](#page-31-0) [\[SWS\\_PER\\_00252\]](#page-32-2) [\[SWS\\_PER\\_00253\]](#page-32-3) [\[SWS\\_PER\\_00254\]](#page-33-1) [\[SWS\\_PER\\_00265\]](#page-33-2) [\[SWS\\_PER\\_00266\]](#page-33-3) [\[SWS\\_PER\\_00267\]](#page-33-4) [\[SWS\\_PER\\_00379\]](#page-30-1) [\[SWS\\_PER\\_00380\]](#page-31-1) [\[SWS\\_PER\\_00381\]](#page-31-2) [\[SWS\\_PER\\_00382\]](#page-32-4) [\[SWS\\_PER\\_00383\]](#page-32-5) [\[SWS\\_PER\\_00384\]](#page-33-5) [\[SWS\\_PER\\_00385\]](#page-33-6)

<span id="page-24-4"></span>**[RS\_PER\_00011]** Persistency shall be able to ensure and limit

<span id="page-24-2"></span>**[RS\_PER\_00012]** Persistency shall support installation of persistent data

<span id="page-24-0"></span>**[RS\_PER\_00013]** Persistency shall support update of persistent data

<span id="page-24-1"></span>**[RS\_PER\_00014]** Persistency shall support roll-back of persistent data

<span id="page-24-3"></span>**[RS\_PER\_00015]** Persistency shall support removal of persistent data

— AUTOSAR CONFIDENTIAL —

25 of 113

data

the amount of storage used by persisted

[\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00408\]](#page-26-2) [\[SWS\\_PER\\_00409\]](#page-26-3) [\[SWS\\_PER\\_00410\]](#page-27-2)

<span id="page-25-4"></span>**[RS\_PER\_00017]** Persistency shall be able to report the

<span id="page-25-3"></span>**[RS\_PER\_00018]** Persistency shall support central

<span id="page-25-0"></span>**7 Functional specification**

sistent memory as shown in [Figure](#page-25-2) [7.1.](#page-25-2)

26 of 113

<span id="page-25-1"></span>**7.1 Architecture**

amount of currently used storage

The typical usage of the [Persistency](#page-7-4) within an Adaptive Application is depicted in [Figure](#page-25-2) [7.1.](#page-25-2) As shown there, an Adaptive Application can use a combi-

<span id="page-25-2"></span>**Figure 7.1: Typical usage of [Persistency](#page-7-4) within an Adaptive Application**

The functional cluster [Persistency](#page-7-4) offers two different mechanisms to access per-

[Key-Value Storage](#page-7-6) offers access to one or multiple [Key-Value Storages](#page-7-6) for every [AdaptiveApplicationSwComponentType](#page-91-0). Every [Key-Value Storage](#page-7-6) is represented by a [PortPrototype](#page-101-0) typed by a [PersistencyKeyValueDataba](#page-97-0)[seInterface](#page-97-0) in the application design for the respective [AdaptiveApplication-](#page-91-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

nation of multiple [Key-Value Storages](#page-7-6) and multiple [File Storages](#page-7-9).

initialization and shutdown

[SwComponentType](#page-91-0). Every [Key-Value Storage](#page-7-6) can hold multiple [Key-Value](#page-7-7)

A [Key-Value Storage](#page-7-6) with predefined [Key-Value Pairs](#page-7-7) can be deployed with default data during installation or update of an Adaptive Application. This operation is triggered by the UCM module (see [\[6\]](#page-8-7)) during installation or update using the deployment information and data provided by the software package of the Adap-

[File Storages](#page-7-9) offer access to a set of files, they are similar to a directory of a file system. Every [File Storage](#page-7-9) is represented by a [PortPrototype](#page-101-0) typed by a [PersistencyFileProxyInterface](#page-96-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-91-0). Every [File Storage](#page-7-9) can hold multiple files as described in [\[2\]](#page-7-10). Similar to the [Key-Value Pairs](#page-7-7) mentioned above, additional files can be created by the Adaptive Application using the [Persis-](#page-7-4)

A [File Storage](#page-7-9) with predefined files with initial content can be deployed during installation or update. This operation is triggered by the UCM module, too. All needed deployment information and files come with the software package of the Adap-

The API specification holds classes for [Key-Value Storage](#page-7-6) and [File Stor](#page-7-9)[age](#page-7-9) access with appropriate creator functions. These receive the identifier (the fully qualified [shortName](#page-103-0) path) of a [PortPrototype](#page-101-0) typed by a [Persisten](#page-97-0)[cyKeyValueDatabaseInterface](#page-97-0) or a [PersistencyFileProxyInterface](#page-96-0) as an ara::core::InstanceSpecifier input parameter (see [8.2.1](#page-39-3) and [8.3.1\)](#page-49-1). Depending on the nature of the [PortPrototype](#page-101-0), the [Key-Value Storage](#page-7-6) or [File](#page-7-9) [Storage](#page-7-9) can be only read (when the [PortPrototype](#page-101-0) is instantiated as [RPort-](#page-103-1)[Prototype](#page-103-1)) or read and written (when the [PortPrototype](#page-101-0) is instantiated as [PR-](#page-93-0)[PortPrototype](#page-93-0)) or only be written (when the [PortPrototype](#page-101-0) is instantiated as

Using ara::core::Intitialize and ara::core::Deinitialize, the application can start and shut down all functional clusters with direct ARA interfaces (i.e. the

<span id="page-26-2"></span>**[SWS\_PER\_00408]**{DRAFT} dWhen ara::core::Intitialize is called, the [Persistency](#page-7-4) shall read in the manifest information and prepare the access structures to all [Key-Value Storages](#page-7-6) and [File Storages](#page-7-9) that are defined in the manifest.c

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[Pairs](#page-7-7).

tive Application. See [section](#page-29-1) [7.6.](#page-29-1)

[tency](#page-7-4) API (see [8.3.7.10](#page-58-1) and [8.3.7.12\)](#page-60-0).

tive Application. See section [7.6.](#page-29-1)

<span id="page-26-0"></span>**7.2 Functional Cluster Lifecycle**

Adaptive Platform Foundation).

<span id="page-26-1"></span>**7.2.1 Initialization and Shutdown of Persistency**

[PPortPrototype](#page-92-1)).

<span id="page-26-3"></span>*[\(RS\\_PER\\_00018\)](#page-25-3)*

**[SWS\_PER\_00409]**{DRAFT} dWhen ara::core::Deinitialize is called, the [Persistency](#page-7-4) shall implicitly ensure that all open files of all [File Storages](#page-7-9) are persisted as though fsync was called, and that not persisted values in all [Key-Value](#page-7-6) [Storages](#page-7-6) are dropped as though DiscardPendingChanges was called. After-

The application is expected not to call any API of [Persistency](#page-7-4) before ara::core::Intitialize or after ara::core::Deinitialize, but [Persis-](#page-7-4)

<span id="page-27-2"></span>**[SWS\_PER\_00410]**{DRAFT} dAll functions of [Persistency](#page-7-4) and all methods of its classes shall return the error kNotInitialized when they are called after static initialization but before ara::core::Intitialize was called or after

The [Persistency](#page-7-4) shall not provide an additional communication path for applications besides the mechanisms provided by the functional cluster Communication Management (e.g. using ara::com). Therefore, [persistent data](#page-7-8) shall never be shared

<span id="page-27-1"></span>**[SWS\_PER\_00309]**{DRAFT} d[Persistent data](#page-7-8) shall always be local to one [Pro-](#page-102-0)

If [persistent data](#page-7-8) needs to be accessed by multiple [Process](#page-102-0)es (of the same or different applications), it is the duty of the application designer to provide Service

[Persistency](#page-7-4) is, on the other hand, prepared to handle concurrent access from multiple threads of the same application, running in the context of the same [Process](#page-102-0). To create shared access to a [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9), either the SharedHandle returned by OpenKeyValueStorage and OpenFileStorage can be passed on (i.e. copied) to another thread, or OpenKeyValueStorage and Open-FileStorage can be called in independent threads for the same [Key-Value Stor](#page-7-6)[age](#page-7-6) or [File Storage](#page-7-9), respectively. All operations of the [Key-Value Storage](#page-7-6) and [File Storage](#page-7-9) concurrent access from multiple threads. Operations like RecoverKeyValueStorage and ResetKeyValueStorage or RecoverAllFiles and ResetAllFiles will only be possible when the corresponding [Key-Value Stor-](#page-7-6)

Access to single keys of a [Key-Value Storage](#page-7-6) is possible from multiple threads at the same time, because the operation of GetValue and SetValue are atomic, as are those of DeleteKey, DeleteAllKeys, SyncToStorage, and DiscardPend-

Access to single files of a [File Storage](#page-7-9) cannot be shared between multiple threads, because it would be impossible to synchronize read and write accesses and the cor-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

wards, all access structures shall be freed.c*[\(RS\\_PER\\_00018\)](#page-25-3)*

ara::core::Deinitialize was called.c*[\(RS\\_PER\\_00018\)](#page-25-3)*

[tency](#page-7-4) needs to protect itself against such eventualities.

<span id="page-27-0"></span>**7.3 Parallel Access to Persistent Data**

between two (or more) [Process](#page-102-0)es.

Interfaces for communication.

[age](#page-7-6) or [File Storage](#page-7-9) is not opened.

ingChanges.

28 of 113

[cess](#page-102-0).c*[\(RS\\_PER\\_00001\)](#page-19-0)*

responding change of the seek position in a file. Accordingly, the UniqueHandle returned by the OpenFile\* APIs can only be moved to another thread, and trying to open an already opened file will fail. Likewise, operations like DeleteFile, Recov-

Security requirements of the [Key-Value Storage](#page-7-6) and [File Storage](#page-7-9) are currently

**[SWS\_PER\_00210]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall encrypt data before

<span id="page-28-3"></span>**[SWS\_PER\_00211]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall decrypt data after

The [Persistency](#page-7-4) functional cluster shall take care of the integrity of the stored data. The measures taken to ensure integrity are configurable. The application designer can use [PersistencyInterface](#page-97-1).[redundancy](#page-97-2) to request redundancy. During deployment, the integrator can define the actual measures taken to ensure integrity using

**[SWS\_PER\_00317]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall store redundant information for every [Key-Value Storage](#page-7-6) and every [File Storage](#page-7-9) represented by a [PortPrototype](#page-101-0) typed by a [PersistencyInterface](#page-97-1) where [Persistency-](#page-97-1)[Interface](#page-97-1).[redundancy](#page-97-2) is set to [redundant](#page-100-0) or [redundantPerKey](#page-100-1).c*[\(RS\\_PER\\_-](#page-22-1)*

**[SWS\_PER\_00221]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall use the redundant in-

<span id="page-28-6"></span>**[SWS\_PER\_00222]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall use the redundant in-

If data is corrupted that cannot be restored using the redundant information, OpenKeyValueStorage, OpenFileStorage, and the OpenFileReadOnly, OpenFileWriteOnly, and OpenFileReadWrite methods of FileStorage will fail

The application can then choose to use RecoverKeyValueStorage, RecoverAll-Files, or FileStorage::RecoverFile to recover as much as possible and set the corresponding Key-Value Storage or File Storage again into a consistent state. Of course the application has to validate the restored data in this case. Or it can use Re-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

formation to detect data corruption in the persistent memory.c*[\(RS\\_PER\\_00008\)](#page-22-1)*

formation to recover corrupted data if possible.c*[\(RS\\_PER\\_00009\)](#page-22-2)*

storing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-22-0) [RS\\_PER\\_00010\)](#page-23-0)*

reading it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-22-0) [RS\\_PER\\_00010\)](#page-23-0)*

erFile, and ResetFile will also not possible on open files.

<span id="page-28-0"></span>**7.4 Security concepts**

<span id="page-28-1"></span>**7.5 Redundancy concepts**

<span id="page-28-5"></span>[PersistencyDeployment](#page-94-0).[redundancyHandling](#page-94-1).

<span id="page-28-4"></span>*[00008,](#page-22-1) [RS\\_PER\\_00009,](#page-22-2) [RS\\_PER\\_00010\)](#page-23-0)*

with PerErrc::kIntegrityError.

29 of 113

<span id="page-28-2"></span>not modeled in [\[2\]](#page-7-10).

setKeyValueStorage, ResetAllFiles, or FileStorage::ResetFile to reset

The type of redundancy that is applied by the [Persistency](#page-7-4) functional cluster is defined by the set of [PersistencyRedundancyHandling](#page-100-2) classes aggregated as [PersistencyDeployment](#page-94-0).[redundancyHandling](#page-94-1). The level to which redundancy is applied is defined by the possible values of the [Persisten](#page-100-3)[cyRedundancyHandlingScopeEnum](#page-100-3), which are [persistencyRedundancyHan](#page-100-4)[dlingScopeDatabase](#page-100-4) and [persistencyRedundancyHandlingScopeKey](#page-101-1) for a [Key-Value Storage](#page-7-6) and its keys, respectively, and [persistencyRedundancy-](#page-100-5)

**[SWS\_PER\_00318]**{DRAFT} dIn case a [PersistencyRedundancyHandling](#page-100-2) aggregated as [PersistencyDeployment](#page-94-0).[redundancyHandling](#page-94-1) is derived as [Per](#page-99-0)[sistencyRedundancyCrc](#page-99-0), the [Persistency](#page-7-4) cluster shall calculate a CRC value with the bit width defined by [length](#page-99-1) when persisting the [Key-Value Storage](#page-7-6), a key in the [Key-Value Storage](#page-7-6), or a file in the [File Storage](#page-7-9) (depending on [Per](#page-94-0)[sistencyDeployment](#page-94-0).[redundancyHandling](#page-94-1).[scope](#page-100-6)), and shall use this CRC to check the [Key-Value Storage](#page-7-6), the key in the [Key-Value Storage](#page-7-6), or the file in the [File Storage](#page-7-9) when it is read back.c*[\(RS\\_PER\\_00008,](#page-22-1) [RS\\_PER\\_00009,](#page-22-2) [RS\\_-](#page-23-0)*

<span id="page-29-3"></span>**[SWS\_PER\_00319]**{DRAFT} dIn case a [PersistencyRedundancyHandling](#page-100-2) aggregated as [PersistencyDeployment](#page-94-0).[redundancyHandling](#page-94-1) is derived as [Per](#page-101-2)[sistencyRedundancyMOutOfN](#page-101-2), the [Persistency](#page-7-4) cluster shall store N copies when persisting the [Key-Value Storage](#page-7-6), a key in the [Key-Value Storage](#page-7-6), or a file in the [File Storage](#page-7-9) (depending on [PersistencyDeployment](#page-94-0).[redundancy-](#page-94-1)[Handling](#page-94-1).[scope](#page-100-6)), and shall check that at least M of the N copies of the [Key-Value](#page-7-6) [Storage](#page-7-6), the key in the [Key-Value Storage](#page-7-6), or the file in the [File Storage](#page-7-9) are identical when it is read back. N is defined by [n](#page-101-3), and M is defined by [m](#page-101-4).c*[\(RS\\_PER\\_-](#page-22-1)*

The Update and Configuration Management handles the life cycle of Adap-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

the corrupted item to the initial state according to the current manifest.

<span id="page-29-2"></span>[HandlingScopeFile](#page-100-5) for the files of a [File Storage](#page-7-9).

*[00008,](#page-22-1) [RS\\_PER\\_00009,](#page-22-2) [RS\\_PER\\_00010\)](#page-23-0)*

tive Applications with the following phases:

• Update of already installed software

• Installation of new software

<span id="page-29-1"></span>**7.6 Installation and Update of Persistent Data**

• Finalization of updated software after the update succeeded

• Roll-back of updated software after the update failed

<span id="page-29-0"></span>**7.5.1 Redundancy types**

*[PER\\_00010\)](#page-23-0)*

• Removal of installed software

<span id="page-30-0"></span>fest version, and perform the required action.

*[RS\\_PER\\_00013,](#page-24-0) [RS\\_PER\\_00014\)](#page-24-1)*

[\[SWS\\_PER\\_00396\]](#page-36-4)).

[face](#page-96-0).

31 of 113

[FileArray](#page-95-0).

For all these phases, [persistent data](#page-7-8) needs to be handled alongside the application. The Adaptive Application may trigger this handling explicitly by calling UpdatePersistency during the verification phase that follows the installation or update, or rely on the [Persistency](#page-7-4) cluster to do this implicitly when [persistent data](#page-7-8) is accessed (OpenKeyValueStorage/OpenFileStorage). In both cases, the [Per](#page-7-4)[sistency](#page-7-4) cluster will compare the stored manifest version against the current mani-

**[SWS\_PER\_00378]**{DRAFT} d[Persistency](#page-7-4) shall store the [Executable](#page-92-0).[version](#page-92-2) and the [SoftwareCluster](#page-103-2).[version](#page-105-0) of the manifest persistently.c*[\(RS\\_PER\\_00010,](#page-23-0)*

The [Executable](#page-92-0).[version](#page-92-2) is used by [Persistency](#page-7-4) to detect a change of the application (see [\[SWS\\_PER\\_00387\]](#page-34-3)), while the [SoftwareCluster](#page-103-2).[version](#page-105-0) is used to detect a change of the deployed [persistent data](#page-7-8) (see [\[SWS\\_PER\\_00386\]](#page-34-2) and

According to [SWS\_UCM\_CONSTR\_00001], the [SoftwareCluster](#page-103-2).[version](#page-105-0) is al-

The [SoftwareCluster](#page-103-2).[version](#page-105-0) and [Executable](#page-92-0).[version](#page-92-2) are [StrongRevi](#page-106-0)[sionLabelString](#page-106-0)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and a BuildVersion. It is assumed that the first three will be in-

**[SWS\_PER\_CONSTR\_00002]**{DRAFT} dWhen the [SoftwareCluster](#page-103-2).[version](#page-105-0) or [Executable](#page-92-0).[version](#page-92-2) is increased, the MajorVersion, MinorVersion, or

After installation of the Adaptive Application, the [Persistency](#page-7-4) cluster will install pre-defined [persistent data](#page-7-8) from the manifest. There are different possibili-

• [Persistent data](#page-7-8) can be defined by an application designer within [Persis](#page-97-0)[tencyKeyValueDatabaseInterface](#page-97-0) or [PersistencyFileProxyInter-](#page-96-0)

• [Persistent data](#page-7-8) that was defined by an application designer can be changed by an integrator within [PersistencyKeyValueDatabase](#page-97-3) or [Persistency-](#page-95-0)

• [Persistent data](#page-7-8) can be directly defined by an integrator within [Persisten-](#page-97-3)

<span id="page-30-1"></span>**[SWS\_PER\_00379]**{DRAFT} dElements defined in the deployment data ([Persis](#page-97-3)[tencyKeyValueDatabase](#page-97-3) and [PersistencyFileArray](#page-95-0) and associated classes) shall always be preferred over elements defined in the application design ([Persis](#page-97-0)[tencyKeyValueDatabaseInterface](#page-97-0) and [PersistencyFileProxyInterface](#page-96-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

ways increased when the [Executable](#page-92-0).[version](#page-92-2) is increased.

ties how this [persistent data](#page-7-8) can be defined in the manifest:

[cyKeyValueDatabase](#page-97-3) or [PersistencyFileArray](#page-95-0).

<span id="page-30-2"></span>cremented when the version is changed, while the last might be arbitrary.

PatchVersion have to be incremented.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

and associated classes). The latter shall only be used if the former does not exist.c

Please note that the manifest contains separate deployment data for each [Pro](#page-102-0)[cess](#page-102-0) that references the [Executable](#page-92-0). The [Process](#page-102-0) is bound to the deployment data by a mapping class. In case of a [Key-Value Storage](#page-7-6), the [Persisten](#page-97-3)[cyKeyValueDatabase](#page-97-3) is mapped by [PersistencyPortPrototypeToKeyVal](#page-99-2)[ueDatabaseMapping](#page-99-2) to a [Process](#page-102-0) and a [PortPrototype](#page-101-0) typed by a [Persis](#page-97-0)[tencyKeyValueDatabaseInterface](#page-97-0). In case of a [File Storage](#page-7-9), the [Per](#page-95-0)[sistencyFileArray](#page-95-0) is mapped by a [PersistencyPortPrototypeToFileAr](#page-98-0)[rayMapping](#page-98-0) to a [Process](#page-102-0) and a [PortPrototype](#page-101-0) typed by a [Persistency-](#page-96-0)

After an update of the Adaptive Application or the manifest, the [Persistency](#page-7-4) cluster will create a backup of the [persistent data](#page-7-8), and then update the existing

• Existing [persistent data](#page-7-8) is kept unchanged (keepExisting).

• New [persistent data](#page-7-8) is added (keepExisting and overwrite).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) ([PersistencyCol](#page-93-1)[lectionLevelUpdateStrategyEnum](#page-93-1) – keepExisting or delete) and for a single key or file ([PersistencyElementLevelUpdateStrategyEnum](#page-94-2) – keepExist-

**[SWS\_PER\_00251]**{DRAFT} dAn update strategy defined in the deployment data [\(](#page-94-0) [PersistencyDeployment](#page-94-0).[updateStrategy](#page-94-3), [PersistencyKeyValuePair](#page-98-1).[up](#page-98-2)[dateStrategy](#page-98-2), [PersistencyFile](#page-95-1).[updateStrategy](#page-95-2)) shall always be preferred over the update strategy defined in the application design ([PersistencyInterface](#page-97-1)[.](#page-97-4) [updateStrategy](#page-97-4), [PersistencyDataElement](#page-93-2).[updateStrategy](#page-93-3), [Persisten](#page-96-1)[cyFileProxy](#page-96-1).[updateStrategy](#page-96-2)). The latter shall only be used if the former does

**[SWS\_PER\_00380]**{DRAFT} dAn update strategy defined for a single key ([Persis](#page-98-1)[tencyKeyValuePair](#page-98-1).[updateStrategy](#page-98-2), [PersistencyDataElement](#page-93-2).[updateS](#page-93-3)[trategy](#page-93-3)) shall always be preferred over the update strategy defined for the enclosing [Key-Value Storage](#page-7-6) ([PersistencyDeployment](#page-94-0).[updateStrategy](#page-94-3), [Per](#page-97-1)[sistencyInterface](#page-97-1).[updateStrategy](#page-97-4)). The latter shall only be used if the former

<span id="page-31-2"></span>**[SWS\_PER\_00381]**{DRAFT} dAn update strategy defined for a single file ([Per](#page-95-1)[sistencyFile](#page-95-1).[updateStrategy](#page-95-2), [PersistencyFileProxy](#page-96-1).[updateStrategy](#page-96-2)) shall always be preferred over the update strategy defined for the enclosing [File Storage](#page-7-9) ([PersistencyDeployment](#page-94-0).[updateStrategy](#page-94-3), [PersistencyIn-](#page-97-1)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012,](#page-24-2) [RS\\_PER\\_00013\)](#page-24-0)*

[persistent data](#page-7-8) using one of the following strategies:

• Existing [persistent data](#page-7-8) is replaced (overwrite).

<span id="page-31-1"></span>not exist.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012,](#page-24-2) [RS\\_PER\\_00013\)](#page-24-0)*

does not exist.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012,](#page-24-2) [RS\\_PER\\_00013\)](#page-24-0)*

• Existing [persistent data](#page-7-8) is removed (delete).

[FileProxyInterface](#page-96-0).

<span id="page-31-0"></span>ing, overwrite, or delete).

[terface](#page-97-1).[updateStrategy](#page-97-4)). The latter shall only be used if the former does not

When the update succeeded, the Update and Configuration Management will finalize the new Adaptive Application. The [Persistency](#page-7-4) cluster is not required

When the update failed, the Update and Configuration Management will revert to the old Adaptive Application and/or manifest. The [Persistency](#page-7-4) cluster will then replace the currently used [persistent data](#page-7-8) by the backup created during the

Finally, to remove [persistent data](#page-7-8) before the Adaptive Application is re-

<span id="page-32-4"></span>**[SWS\_PER\_00382]**{DRAFT} dWhen a [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-7-4) shall check for the existence of stored data. If no [persistent data](#page-7-8) is found, the [Persistency](#page-7-4) shall initialize the

<span id="page-32-5"></span>**[SWS\_PER\_00383]**{DRAFT} d[Persistency](#page-7-4) shall create a [Key-Value Storage](#page-7-6) for each [PortPrototype](#page-101-0) typed by a [PersistencyKeyValueDatabaseInter](#page-97-0)[face](#page-97-0) that is found in the manifest of a newly installed Adaptive Application. The [Key-Value Storage](#page-7-6) shall be identified at run-time by the [shortName](#page-103-0) path of the [PortPrototype](#page-101-0), passed as InstanceSpecifier to OpenKeyValueStor-

<span id="page-32-2"></span>**[SWS\_PER\_00252]**{DRAFT} d[Persistency](#page-7-4) shall create an entry in the [Key-Value](#page-7-6) [Storage](#page-7-6) for each [PersistencyKeyValueDatabaseInterface](#page-97-0).[dataElement](#page-98-3) and [PersistencyKeyValueDatabase](#page-97-3).[keyValuePair](#page-97-5) that is found in the manifest of a newly installed or updated Adaptive Application, and for which the update

[Key-Value Storage](#page-7-6) entries are identified by the key. An entry with identical key might be defined both in the [PersistencyKeyValueDatabaseInterface](#page-97-0) and the [PersistencyKeyValueDatabase](#page-97-3), in which case [\[SWS\\_PER\\_00379\]](#page-30-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-31-0) and

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

strategy is keepExisting or overwrite.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

Initialization of [persistent data](#page-7-8) is described in sections [7.6.1.1](#page-32-1) and [7.6.1.2.](#page-33-0)

to do anything, though it could free the resources allocated by the last backup.

moved, the Adaptive Application needs to call ResetPersistency.

exist.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012,](#page-24-2) [RS\\_PER\\_00013\)](#page-24-0)*

[persistent data](#page-7-8).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

<span id="page-32-0"></span>**7.6.1 Installation of Persistent Data**

<span id="page-32-1"></span>**7.6.1.1 Installation of Key-Value Storage**

age.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

<span id="page-32-3"></span>[\[SWS\\_PER\\_00380\]](#page-31-1).

33 of 113

update.

**[SWS\_PER\_00253]**{DRAFT} dEntries in the [Key-Value Storage](#page-7-6) shall use the [shortName](#page-103-0) of the [PersistencyDataElement](#page-93-2) and/or [PersistencyKeyValue-](#page-98-1)

<span id="page-33-1"></span>**[SWS\_PER\_00254]**{DRAFT} dEntries in the [Key-Value Storage](#page-7-6) shall be created with the data type defined by the [CppImplementationDataType](#page-91-1) which types the [PersistencyDataElement](#page-93-2) and/or by the [CppImplementationDataType](#page-91-1) referenced as [PersistencyKeyValuePair](#page-98-1).[valueDataType](#page-98-4).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_-](#page-24-2)*

**[SWS\_PER\_00384]**{DRAFT} dEntries in the [Key-Value Storage](#page-7-6) shall be created with the value taken from the [PersistencyKeyValuePair](#page-98-1).[initValue](#page-98-5) or, if that does not exist, from the [PersistencyDataRequiredComSpec](#page-93-4).[initValue](#page-94-4).c*[\(RS\\_-](#page-23-0)*

**[SWS\_PER\_CONSTR\_00003]**{DRAFT} dA manifest is not valid if the value or data type of any [PersistencyKeyValuePair](#page-98-1) or [PersistencyDataElement](#page-93-2) cannot be determined, or if the determined data types are conflicting.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_-](#page-24-2)*

<span id="page-33-6"></span>**[SWS\_PER\_00385]**{DRAFT} d[Persistency](#page-7-4) shall create a [File Storage](#page-7-9) for each [PortPrototype](#page-101-0) typed by a [PersistencyFileProxyInterface](#page-96-0) that is found in the manifest of a newly installed Adaptive Application. The [File Stor](#page-7-9)[age](#page-7-9) shall be identified at run-time by the [shortName](#page-103-0) path of the [PortPrototype](#page-101-0), passed as InstanceSpecifier to OpenFileStorage.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_-](#page-24-2)*

**[SWS\_PER\_00265]**{DRAFT} d[Persistency](#page-7-4) shall create a file in the [File Stor](#page-7-9)[age](#page-7-9) for each [PersistencyFileProxyInterface](#page-96-0).[fileProxy](#page-96-3) and [Persisten](#page-95-0)[cyFileArray](#page-95-0).[file](#page-95-3) that is found in the manifest of a newly installed or updated Adaptive Application, and for which the update strategy is keepExisting or

The files within a [File Storage](#page-7-9) are identified by their name. A file with the same name might be defined both in the [PersistencyFileProxyInterface](#page-96-0) and the [PersistencyFileArray](#page-95-0), in which case [\[SWS\\_PER\\_00379\]](#page-30-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-31-0) and [\[SWS\\_PER\\_00381\]](#page-31-2).

<span id="page-33-3"></span>**[SWS\_PER\_00266]**{DRAFT} dFiles in the [File Storage](#page-7-9) shall use the name identified by [PersistencyFileProxy](#page-96-1).[fileName](#page-96-4) and/or [PersistencyFile](#page-95-1).[file-](#page-95-4)

<span id="page-33-4"></span>**[SWS\_PER\_00267]**{DRAFT} dFiles in the [File Storage](#page-7-9) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-105-1)) that is ad[d](#page-96-1)ressed by [PersistencyFile](#page-95-1).[contentUri](#page-95-5) or, if that does not exist, by [Persis-](#page-96-1)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[Pair](#page-98-1) as key.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

Invalid manifests should be rejected by the tooling.

overwrite.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

[Name](#page-95-4).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

<span id="page-33-0"></span>**7.6.1.2 Installation of File Storage**

<span id="page-33-5"></span>*[PER\\_00012\)](#page-24-2)*

*[PER\\_00012\)](#page-24-2)*

<span id="page-33-2"></span>*[PER\\_00012\)](#page-24-2)*

34 of 113

<span id="page-33-7"></span>*[PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

[tencyFileProxy](#page-96-1).[contentUri](#page-96-5). If that does not exist either, and empty file shall be

<span id="page-34-7"></span>**[SWS\_PER\_CONSTR\_00004]**{DRAFT} dA manifest is invalid if the [shortName](#page-103-0)s of a [PersistencyFileProxy](#page-96-1) and a [PersistencyFile](#page-95-1) with the same file name dif-

<span id="page-34-2"></span>**[SWS\_PER\_00386]**{DRAFT} dWhen a [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-7-4) shall compare the [Soft](#page-103-2)[wareCluster](#page-103-2).[version](#page-105-0) in the manifest against the stored version. If the version in the manifest is higher than the stored version, the [Persistency](#page-7-4) shall first create a backup of the [persistent data](#page-7-8) and then update the data.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_-](#page-24-0)*

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-7-8) is

**[SWS\_PER\_00387]**{DRAFT} dWhen a [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-7-4) shall compare the [Exe](#page-92-0)[cutable](#page-92-0).[version](#page-92-2) in the manifest against the stored version. If the version in the manifest is higher than the stored version, the [Persistency](#page-7-4) shall call the function registered by the application using RegisterApplicationDataUpdateCallback for each [Key-Value Storage](#page-7-6) and [File Storage](#page-7-9) that was updated according to

<span id="page-34-4"></span>**[SWS\_PER\_00388]**{DRAFT} dWhen a new [PortPrototype](#page-101-0) typed by a [Persis](#page-97-0)[tencyKeyValueDatabaseInterface](#page-97-0) is detected in an updated manifest, the [Per](#page-7-4)[sistency](#page-7-4) shall create a [Key-Value Storage](#page-7-6) as specified in [\[SWS\\_PER\\_00383\]](#page-32-5).c

<span id="page-34-5"></span>**[SWS\_PER\_00389]**{DRAFT} dWhen a [PortPrototype](#page-101-0) typed by a [Persisten](#page-97-0)[cyKeyValueDatabaseInterface](#page-97-0) is missing in an updated manifest, the [Persis](#page-7-4)[tency](#page-7-4) shall remove the corresponding [Key-Value Storage](#page-7-6).c*[\(RS\\_PER\\_00010,](#page-23-0)*

**[SWS\_PER\_00390]**{DRAFT} dWhen a [PersistencyKeyValueDatabaseInter](#page-97-0)[face](#page-97-0).[dataElement](#page-98-3) and/or a [PersistencyKeyValueDatabase](#page-97-3).[keyValuePair](#page-97-5)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

created.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

fers.c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00012\)](#page-24-2)*

<span id="page-34-3"></span>described in sections [7.6.2.1](#page-34-1) and [7.6.2.2.](#page-35-0)

<span id="page-34-1"></span>**7.6.2.1 Update of Key-Value Storage**

*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

<span id="page-34-6"></span>*[RS\\_PER\\_00013\)](#page-24-0)*

35 of 113

[\[SWS\\_PER\\_00386\]](#page-34-2).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

<span id="page-34-0"></span>**7.6.2 Update of Persistent Data**

*[PER\\_00013\)](#page-24-0)*

Invalid manifests should be rejected by the tooling.

with a new key is detected in an updated manifest, the [Persistency](#page-7-4) shall create a new entry in the [Key-Value Storage](#page-7-6) as specified in [\[SWS\\_PER\\_00252\]](#page-32-2), [\[SWS\\_PER\\_00253\]](#page-32-3), [\[SWS\\_PER\\_00254\]](#page-33-1), and [\[SWS\\_PER\\_00384\]](#page-33-5).c*[\(RS\\_PER\\_00010,](#page-23-0)*

<span id="page-35-3"></span>**[SWS\_PER\_00391]**{DRAFT} dWhen an existing key of a [Key-Value Stor](#page-7-6)[age](#page-7-6) cannot be associated with any [PersistencyKeyValueDatabaseInterface](#page-97-0)[.](#page-98-3) [dataElement](#page-98-3) or [PersistencyKeyValueDatabase](#page-97-3).[keyValuePair](#page-97-5) in an updated manifest, and the update strategy of the [PersistencyKeyValueDatabase](#page-97-3) or [PersistencyKeyValueDatabaseInterface](#page-97-0) corresponding to the [Key-Value](#page-7-6) [Storage](#page-7-6) is delete, the [Persistency](#page-7-4) shall remove the entry for that key from the

**[SWS\_PER\_00275]**{DRAFT} dWhen an existing key of a [Key-Value Storage](#page-7-6) can be associated with a [PersistencyKeyValueDatabaseInterface](#page-97-0).[dataElement](#page-98-3) or [PersistencyKeyValueDatabase](#page-97-3).[keyValuePair](#page-97-5) in an updated manifest, and the update strategy is overwrite, the [Persistency](#page-7-4) shall replace the entry in the [Key-Value Storage](#page-7-6) with the new type and value as specified in [\[SWS\\_PER\\_00254\]](#page-33-1)

An entry with identical key might be defined both in the [PersistencyKey-](#page-97-0)[ValueDatabaseInterface](#page-97-0) and the [PersistencyKeyValueDatabase](#page-97-3), in which case [\[SWS\\_PER\\_00379\]](#page-30-1) applies. The update strategy is determined according to

**[SWS\_PER\_00277]**{DRAFT} dWhen an existing key of a [Key-Value Storage](#page-7-6) can be associated with a [PersistencyKeyValueDatabaseInterface](#page-97-0).[dataElement](#page-98-3) or [PersistencyKeyValueDatabase](#page-97-3).[keyValuePair](#page-97-5) in an updated manifest, and the update strategy is delete, the [Persistency](#page-7-4) shall remove the entry for that key

Updated keys with the update strategy keepExisting will not be touched during an update. [Persistency](#page-7-4) will neither check the value nor the type of the existing entry.

<span id="page-35-4"></span>**[SWS\_PER\_00392]**{DRAFT} dWhen a new [PortPrototype](#page-101-0) typed by a [Persis](#page-96-0)[tencyFileProxyInterface](#page-96-0) is detected in an updated manifest, the [Persistency](#page-7-4) shall create a [File Storage](#page-7-9) as specified in [\[SWS\\_PER\\_00385\]](#page-33-6).c*[\(RS\\_PER\\_00010,](#page-23-0)*

<span id="page-35-5"></span>**[SWS\_PER\_00393]**{DRAFT} dWhen a [PortPrototype](#page-101-0) typed by a [Persistency-](#page-96-0)[FileProxyInterface](#page-96-0) is missing in an updated manifest, the [Persistency](#page-7-4) shall remove the corresponding [File Storage](#page-7-9).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

<span id="page-35-6"></span>**[SWS\_PER\_00394]**{DRAFT} dWhen a [PersistencyFileProxyInterface](#page-96-0)[.](#page-96-3) [fileProxy](#page-96-3) and/or [PersistencyFileArray](#page-95-0).[file](#page-95-3) with a new file name is de-

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[Key-Value Storage](#page-7-6).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

and [\[SWS\\_PER\\_00384\]](#page-33-5).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

from the [Key-Value Storage](#page-7-6).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

<span id="page-35-2"></span>[\[SWS\\_PER\\_00251\]](#page-31-0) and [\[SWS\\_PER\\_00380\]](#page-31-1).

<span id="page-35-0"></span>**7.6.2.2 Update of File Storage**

*[RS\\_PER\\_00013\)](#page-24-0)*

36 of 113

<span id="page-35-1"></span>The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-31-0).

*[RS\\_PER\\_00013\)](#page-24-0)*

tected in an updated manifest, the [Persistency](#page-7-4) shall create a new file in the [File Storage](#page-7-9) as specified in [\[SWS\\_PER\\_00265\]](#page-33-2), [\[SWS\\_PER\\_00266\]](#page-33-3), and

<span id="page-36-3"></span>**[SWS\_PER\_00395]**{DRAFT} dWhen an existing file of a [File Storage](#page-7-9) cannot be associated with any [PersistencyFileProxyInterface](#page-96-0).[fileProxy](#page-96-3) or [Persis](#page-95-0)[tencyFileArray](#page-95-0).[file](#page-95-3) in an updated manifest, and the update strategy of the [PersistencyFileArray](#page-95-0) or [PersistencyFileProxyInterface](#page-96-0) corresponding to the [File Storage](#page-7-9) is delete, the [Persistency](#page-7-4) shall remove the file from the

**[SWS\_PER\_00281]**{DRAFT} dWhen an existing file of a [File Storage](#page-7-9) can be associated with a [PersistencyFileProxyInterface](#page-96-0).[fileProxy](#page-96-3) or [Persisten](#page-95-0)[cyFileArray](#page-95-0).[file](#page-95-3) in an updated manifest, and the update strategy is overwrite, the [Persistency](#page-7-4) shall replace the content of the file in the [File Storage](#page-7-9) with the new content as specified in [\[SWS\\_PER\\_00267\]](#page-33-4).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

A file with the same name might be defined both in the [PersistencyFileProxy-](#page-96-0)[Interface](#page-96-0) and the [PersistencyFileArray](#page-95-0), in which case [\[SWS\\_PER\\_00379\]](#page-30-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-31-0) and

**[SWS\_PER\_00283]**{DRAFT} dWhen an existing file of a [File Storage](#page-7-9) can be associated with a [PersistencyFileProxyInterface](#page-96-0).[fileProxy](#page-96-3) or [Persisten](#page-95-0)[cyFileArray](#page-95-0).[file](#page-95-3) in an updated manifest, and the update strategy is delete, the [Persistency](#page-7-4) shall remove the file from the [File Storage](#page-7-9).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_-](#page-24-0)*

Updated files with the update strategy keepExisting will not be touched during an

<span id="page-36-4"></span>**[SWS\_PER\_00396]**{DRAFT} dWhen a [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) is opened by the application using OpenKeyValueStorage or OpenFileStorage, or when UpdatePersistency is called, the [Persistency](#page-7-4) shall compare the [Soft](#page-103-2)[wareCluster](#page-103-2).[version](#page-105-0) in the manifest against the stored version. If the version in the manifest is lower than the stored version, the [Persistency](#page-7-4) shall compare the version in the manifest against the version stored in backup data. If the versions match, the [Persistency](#page-7-4) shall restore the backup. Otherwise, it shall remove all [Key-Value](#page-7-6) [Storages](#page-7-6) and [File Storages](#page-7-9), and re-install the lost [persistent data](#page-7-8).c*[\(RS\\_-](#page-24-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

update. [Persistency](#page-7-4) will not check the content of the existing file.

<span id="page-36-0"></span>**7.6.3 Roll-Back of Persistent Data after Failed Update**

Initialization of [persistent data](#page-7-8) is described in section [7.6.1.](#page-32-0)

[\[SWS\\_PER\\_00267\]](#page-33-4).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

[File Storage](#page-7-9).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_00013\)](#page-24-0)*

<span id="page-36-2"></span>[\[SWS\\_PER\\_00381\]](#page-31-2).

*[PER\\_00013\)](#page-24-0)*

*[PER\\_00014\)](#page-24-1)*

37 of 113

<span id="page-36-1"></span>The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-31-0).

<span id="page-37-0"></span>**7.6.4 Removal of Persistent Data**

*[00015\)](#page-24-3)*

<span id="page-37-3"></span>[8.2.5.7.](#page-45-1)

*[00011\)](#page-24-4)*

38 of 113

<span id="page-37-7"></span>**[SWS\_PER\_00397]**{DRAFT} dWhen ResetPersistency is called, the [Persis](#page-7-4)[tency](#page-7-4) shall remove all [Key-Value Storages](#page-7-6) and [File Storages](#page-7-9).c*[\(RS\\_PER\\_-](#page-24-3)*

The [Persistency](#page-7-4) cluster supports the following classes of data types in the functions for getting and setting the values of a [Key-Value Storage](#page-7-6). See sections [8.2.5.6](#page-45-0) and

**[SWS\_PER\_00302]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall be able to store all

<span id="page-37-4"></span>**[SWS\_PER\_00303]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall be able to store serialized binary data in a [Key-Value Storage](#page-7-6). Serialized binary data has to be pre-

**[SWS\_PER\_00304]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall be able to store all [CppImplementationDataType](#page-91-1)s referred via [PersistencyKeyValueDataba](#page-97-0)[seInterface](#page-97-0).[dataTypeForSerialization](#page-98-6) or via [PersistencyKeyValue-](#page-97-0)[DatabaseInterface](#page-97-0).[dataElement](#page-98-3) in the application design of a [Persisten](#page-97-3)[cyKeyValueDatabase](#page-97-3) in the corresponding [Key-Value Storage](#page-7-6). See [\[2\]](#page-7-10).c*[\(RS\\_-](#page-19-0)*

The [Persistency](#page-7-4) cluster supports configuration of both an upper and a lower limit

The lower limit may already be defined by the application developer using [Persis-](#page-97-1)

During deployment, the integrator may update the lower limit using [PersistencyDe](#page-94-0)[ployment](#page-94-0).[minimumSustainedSize](#page-94-5) and add an upper limit using [Persistency-](#page-94-0)

**[SWS\_PER\_00320]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall ensure that the space configured by [PersistencyDeployment](#page-94-0).[minimumSustainedSize](#page-94-5) is always available for the [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9).c*[\(RS\\_PER\\_00010,](#page-23-0) [RS\\_PER\\_-](#page-24-4)*

One possibility to achieve this would be to initially allocate the minimum size during deployment, and never reduce the size below this value when [persistent data](#page-7-8) is

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

for the resources used by a [Key-Value Storage](#page-7-6) or a [File Storage](#page-7-9).

data types described in [\[7\]](#page-8-8) in a [Key-Value Storage](#page-7-6).c*[\(RS\\_PER\\_00001\)](#page-19-0)*

<span id="page-37-1"></span>**7.7 Supported data types in Key-Value Storage**

sented as ara::core::Vector<ara::core::Byte>.c*[\(RS\\_PER\\_00001\)](#page-19-0)*

<span id="page-37-5"></span>This allows the application to store custom data types.

<span id="page-37-2"></span>**7.8 Resource management concepts**

[tencyInterface](#page-97-1).[minimumSustainedSize](#page-97-6).

<span id="page-37-6"></span>[Deployment](#page-94-0).[maximumAllowedSize](#page-94-6).

*[PER\\_00001,](#page-19-0) [RS\\_PER\\_00010\)](#page-23-0)*

removed. But the implementation of the [Persistency](#page-7-4) cluster is free to chose other

**[SWS\_PER\_00321]**{DRAFT} dThe [Persistency](#page-7-4) cluster shall ensure that the space actually allocated by a [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) never surpasses the amount configured by [PersistencyDeployment](#page-94-0).[maximumAllowedSize](#page-94-6).c*[\(RS\\_-](#page-23-0)*

This could be ensured by supervising all write accesses to [persistent data](#page-7-8). But again, the implementation of the [Persistency](#page-7-4) cluster is free to chose other appropri-

The application can also poll the amount of storage currently occupied by a complete [Key-Value Storage](#page-7-6) or [File Storage](#page-7-9) by using GetCurrentKeyValueStorageSize or GetCurrentFileStorageSize, respectively. Naturally, the returned values will not drop below a configured minimum size ([PersistencyDeployment](#page-94-0).[min](#page-94-5)[imumSustainedSize](#page-94-5)) or rise above a configured maximum size ([PersistencyDe](#page-94-0)[ployment](#page-94-0).[maximumAllowedSize](#page-94-6)). In addition, the application can poll the amount of storage currently occupied by a single file using GetCurrentFileSize of an open

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-38-0"></span>appropriate measures.

ate measures.

[File Storage](#page-7-9).

39 of 113

*[PER\\_00010,](#page-23-0) [RS\\_PER\\_00011\)](#page-24-4)*

<span id="page-39-0"></span>**8 API specification**

<span id="page-39-1"></span>**8.1 ara::core Types**

are defined as noexcept.

<span id="page-39-2"></span>**8.2 Key-Value Storage**

<span id="page-39-3"></span>**8.2.1 OpenKeyValueStorage**

<span id="page-39-5"></span>**[SWS\_PER\_00052]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

[Storage](#page-7-6).

40 of 113

mind:

The API of the [Persistency](#page-7-4) cluster was designed with the following paradigm in the

Still, the APIs for accessing [File Storages](#page-7-9) and [Key-Value Storage](#page-7-6) are com-

**[SWS\_PER\_00002]**{DRAFT} dAll specified classes within the [Persistency](#page-7-4) specifi-

ara::core::Result is used wherever possible, and because of this, most methods

Consequently, in situations where memory cannot be allocated for new objects, the [Persistency](#page-7-4) shall terminate the process by calling ara::core::Abort (see [\[8\]](#page-8-9)).

This section lists all functions and classes that are required to operate a [Key-Value](#page-7-6)

The following functions are used to get access to a [Key-Value Storage](#page-7-6), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to

*Syntax:* ara::core::Result<SharedHandle<KeyValueStorage> > OpenKeyValueStorage (ara::core::InstanceSpecifier kvs) noexcept; 5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

get the amount of storage allocated to the [Key-Value Storage](#page-7-6).

*Symbol:* ara::per::OpenKeyValueStorage(ara::core::InstanceSpecifier kvs)

files. This applies especially to the BasicOperations class.

cation shall reside within the C++ namespace ara::per.c*[\(RS\\_AP\\_00115\)](#page-9-2)*

The ara::per API is based heavily on the ara::core types defined in [\[8\]](#page-8-9).

<span id="page-39-4"></span>pletely separate, and therefore divided into separate sections.

• The API to access files is modeled relatively close to the POSIX API for accessing

PersistencyKeyValueDatabaseInterface.

errors defined for Persistency in PerErrc.

PersistencyKeyValueDatabaseInterface.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a SharedHandle, or one of the

4 *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Syntax:* ara::core::Result<void> RecoverKeyValueStorage (ara::core::Instance

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

This method allows to recover a key-value storage when the redundancy checks fail. It will fail

This method does a best-effort recovery of all keys. After recovery, keys might show outdated

with a kResourceBusyError when the key-value storage is currently open.

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

*Return value:* ara::core::Result< SharedHandle< Key ValueStorage > >

*Header file:* #include "ara/per/key\_value\_storage.h"

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::RecoverKeyValueStorage(ara::core::InstanceSpecifier kvs)

Specifier kvs) noexcept;

or initial value, or might be lost.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Description:* Opens a key-value storage.

<span id="page-40-0"></span>**8.2.2 RecoverKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Recover an instance of KeyValueStorage.

<span id="page-40-2"></span>**[SWS\_PER\_00333]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-40-1"></span>**8.2.3 ResetKeyValueStorage**

<span id="page-40-3"></span>**[SWS\_PER\_00334]**{DRAFT} d

41 of 113

*Exception Safety:* noexcept *Thread Safety:* re-entrant

PersistencyKeyValueDatabaseInterface.

PersistencyKeyValueDatabaseInterface.

one of the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

the errors defined for Persistency in PerErrc.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-41-0"></span>**8.2.4 GetCurrentKeyValueStorageSize**

*Header file:* #include "ara/per/key\_value\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-41-2"></span>**[SWS\_PER\_00405]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-41-1"></span>**8.2.5 KeyValueStorage class**

<span id="page-41-3"></span>from a call to [8.2.1.](#page-39-3)

42 of 113

*Symbol:* ara::per::ResetKeyValueStorage(ara::core::InstanceSpecifier kvs)

Specifier kvs) noexcept;

*Description:* Reset an instance of KeyValueStorage to the initial state.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

when the key-value storage is currently open.

*Symbol:* ara::per::GetCurrentKeyValueStorageSize(ara::core::InstanceSpecifier kvs)

*Syntax:* ara::core::Result<uint64\_t> GetCurrentKeyValueStorageSize

*Description:* Returns the space in bytes currently occupied by a Key-Value Storage.

(ara::core::InstanceSpecifier kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< uint64\_t > A Result, containing the occupied space in bytes, or

c*[\(RS\\_PER\\_00017,](#page-25-4) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0)*

This section shows the methods available for a KeyValueStorage object obtained

— AUTOSAR CONFIDENTIAL —

*Syntax:* ara::core::Result<void> ResetKeyValueStorage (ara::core::Instance

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

This method allows to reset a key-value storage to the initial state, containing only keys which were deployed from the manifest, with their initial values. It will fail with a kResourceBusyError

**[SWS\_PER\_00331]**{DRAFT} dOperations that modify a [Key-Value Storage](#page-7-6) shall only be executed temporarily, such that following operations are aware of the change. The actual storage shall only be updated when SyncToStorage is called.c*[\(RS\\_PER\\_-](#page-21-0)*

Therefore, if the [Key-Value Storage](#page-7-6) is just destructed (also implicitly when the [Process](#page-102-0) terminates), the [Key-Value Storage](#page-7-6) is not updated, and the next time the [Key-Value Storage](#page-7-6) is accessed, the application will see the last saved state.

*Please note:* Threads that access a KVS in parallel need to be aware that changes done by other threads will become visible immediately, and that the effect of Sync-

The last saved state can also be restored using DiscardPendingChanges.

<span id="page-42-3"></span>ToStorage and DiscardPendingChanges affects all threads.

*Description:* The key-value storage contains a set of keys with associated values. .

*Symbol:* ara::per::KeyValueStorage::KeyValueStorage(KeyValueStorage &&kvs)

*Parameters (in):* kvs The KeyValueStorage object to be moved.

<span id="page-42-2"></span>c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* KeyValueStorage (KeyValueStorage &&kvs) noexcept;

**[SWS\_PER\_00339]**{DRAFT} d

*Symbol:* ara::per::KeyValueStorage *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-42-1"></span>**[SWS\_PER\_00322]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00324]**{DRAFT} d

43 of 113

*Syntax:* class KeyValueStorage {...}; *Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-42-0"></span>**8.2.5.1 KeyValueStorage::KeyValueStorage**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Move constructor for KeyValueStorage.

*Kind:* class

*[00003\)](#page-21-0)*

*Kind:* function

*Scope:* class ara::per::KeyValueStorage

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-43-2"></span>**[SWS\_PER\_00323]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-43-3"></span>**[SWS\_PER\_00325]**{DRAFT} d

<span id="page-43-4"></span>**[SWS\_PER\_00050]**{DRAFT} d

44 of 113

*Kind:* function

<span id="page-43-0"></span>**8.2.5.2 KeyValueStorage::operator=**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-43-1"></span>**8.2.5.3 KeyValueStorage::~KeyValueStorage**

*Description:* Move assignment operator for KeyValueStorage.

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* ara::per::KeyValueStorage::KeyValueStorage(const KeyValueStorage &)

*Syntax:* KeyValueStorage (const KeyValueStorage &)=delete;

*Description:* The copy constructor for KeyValueStorage shall not be used.

*Symbol:* ara::per::KeyValueStorage::operator=(KeyValueStorage &&kvs)

*Symbol:* ara::per::KeyValueStorage::operator=(const KeyValueStorage &)

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

*Syntax:* KeyValueStorage& operator= (const KeyValueStorage &)=delete;

*Syntax:* KeyValueStorage& operator= (KeyValueStorage &&kvs) &noexcept; *Parameters (in):* kvs The KeyValueStorage object to be moved. *Return value:* KeyValueStorage & The moved KeyValueStorage object.

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a list of available keys, or one of the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ara::per::KeyValueStorage::~KeyValueStorage()

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-19-1)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllKeys ()

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1)*

*Syntax:* ara::core::Result<bool> HasKey (ara::core::StringView key) const

5

— AUTOSAR CONFIDENTIAL —

*Parameters (in):* key The key that shall be checked.

*Scope:* class ara::per::KeyValueStorage *Syntax:* ~KeyValueStorage () noexcept;

<span id="page-44-0"></span>**8.2.5.4 KeyValueStorage::GetAllKeys**

*Symbol:* ara::per::KeyValueStorage::GetAllKeys() *Scope:* class ara::per::KeyValueStorage

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-44-1"></span>**8.2.5.5 KeyValueStorage::HasKey**

*Scope:* class ara::per::KeyValueStorage

noexcept;

<span id="page-44-3"></span>**[SWS\_PER\_00043]**{DRAFT} d

*Kind:* function

const noexcept;

ara::core::String > >

*Description:* Returns a list of all currently available keys of the KeyValueStorage.

*Symbol:* ara::per::KeyValueStorage::HasKey(ara::core::StringView key)

<span id="page-44-2"></span>**[SWS\_PER\_00042]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-17-0)*

45 of 113

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Destructor for KeyValueStorage.

or false if it couldn't, or one of the errors defined for

containing one of the errors defined for Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

Persistency in PerErrc.

4 *Return value:* ara::core::Result< bool > A Result, containing true if the key could be located

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0)*

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result, being either the retrieved value or

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

5

— AUTOSAR CONFIDENTIAL —

ara::core::Result<T> GetValue (ara::core::StringView key) const

in PerErrc.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Checks if a key exists in the KeyValueStorage.

*Symbol:* ara::per::KeyValueStorage::GetValue(ara::core::StringView key)

*Parameters (in):* key The key to look up.

*Description:* Returns the value assigned to a key of the KeyValueStorage.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::KeyValueStorage::SetValue(ara::core::StringView key, const T &value)

<span id="page-45-0"></span>**8.2.5.6 KeyValueStorage::GetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-45-1"></span>**8.2.5.7 KeyValueStorage::SetValue**

*Scope:* class ara::per::KeyValueStorage

<span id="page-45-2"></span>**[SWS\_PER\_00046]**{DRAFT} d

*Kind:* function

46 of 113

<span id="page-45-3"></span>**[SWS\_PER\_00332]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

value The value to store. *Return value:* ara::core::Result< void > A Result, being empty or containing one of the

*Description:* Stores a key in the KeyValueStorage. If a value already exists, it is overwritten, independent of

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

ara::core::Result<void> SetValue (ara::core::StringView key, const T

errors defined for Persistency in PerErrc.

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* template <class T>

*Exception Safety:* noexcept *Thread Safety:* re-entrant

&value) noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-46-0"></span>**8.2.5.8 KeyValueStorage::RemoveKey**

*Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-46-1"></span>**8.2.5.9 KeyValueStorage::RemoveAllKeys**

<span id="page-46-3"></span>**[SWS\_PER\_00048]**{DRAFT} d

47 of 113

<span id="page-46-2"></span>**[SWS\_PER\_00047]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

the stored data type.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::KeyValueStorage::RemoveKey(ara::core::StringView key)

*Parameters (in):* key The key to be removed.

*Description:* Removes a key and the associated value from the KeyValueStorage.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* ara::core::Result<void> RemoveKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

errors defined for Persistency in PerErrc.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* ara::per::KeyValueStorage::RemoveAllKeys()

*Syntax:* ara::core::Result<void> RemoveAllKeys () noexcept;

*Description:* Removes all keys and associated values from the KeyValueStorage.

*Syntax:* ara::core::Result<void> SyncToStorage () noexcept;

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0)*

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0)*

*Description:* Triggers flushing of key-value pairs to the physical storage of the KeyValueStorage.

*Syntax:* ara::core::Result<void> DiscardPendingChanges () noexcept;

5

— AUTOSAR CONFIDENTIAL —

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-47-0"></span>**8.2.5.10 KeyValueStorage::SyncToStorage**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-47-1"></span>**8.2.5.11 KeyValueStorage::DiscardPendingChanges**

*Symbol:* ara::per::KeyValueStorage::DiscardPendingChanges()

*Symbol:* ara::per::KeyValueStorage::SyncToStorage()

<span id="page-47-2"></span>**[SWS\_PER\_00049]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-47-3"></span>**[SWS\_PER\_00365]**{DRAFT} d

*Scope:* class ara::per::KeyValueStorage

*Kind:* function

the errors defined for Persistency in PerErrc.

4 *Return value:* ara::core::Result< void > A Result, being either empty or containing one of

*Description:* Removes all pending changes to the KeyValueStorage since the last call to SyncToStorage() or since the KeyValueStorage was opened using OpenKeyValueStorage().

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

49 of 113

*Header file:* #include "ara/per/key\_value\_storage.h"

This section lists all functions and classes that are required to operate a [File Stor-](#page-7-9)

The following functions are used to get access to a [File Storage](#page-7-9), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to get

the amount of storage allocated to the [File Storage](#page-7-9).

*Symbol:* ara::per::OpenFileStorage(ara::core::InstanceSpecifier fs)

*Symbol:* ara::per::RecoverAllFiles(ara::core::InstanceSpecifier fs)

fs) noexcept;

*Syntax:* ara::core::Result<SharedHandle<FileStorage> > OpenFileStorage (ara::core::InstanceSpecifier fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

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

<span id="page-49-0"></span>**8.3 File Storage**

<span id="page-49-1"></span>**8.3.1 OpenFileStorage**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-49-2"></span>**8.3.2 RecoverAllFiles**

<span id="page-49-4"></span>**[SWS\_PER\_00335]**{DRAFT} d

*Scope:* namespace ara::per

*Kind:* function

*[00132\)](#page-17-0)*

50 of 113

<span id="page-49-3"></span>**[SWS\_PER\_00116]**{DRAFT} d

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< File Storage > >

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file storage.

[age](#page-7-9).

4

ResourceBusyError when the file storage is currently open.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> ResetAllFiles (ara::core::InstanceSpecifier

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

This method allows to recover a file storage when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of all files. After recovery, files might show outdated or

PersistencyFileProxyInterface.

This method allows to reset a file storage to the initial state, containing only the files which were deployed from the manifest, with their initial content. It will fail with a kResourceBusyError when

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

51 of 113

<span id="page-50-0"></span>**8.3.3 ResetAllFiles**

<span id="page-50-2"></span>**[SWS\_PER\_00336]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-50-1"></span>**8.3.4 GetCurrentFileStorageSize**

<span id="page-50-3"></span>**[SWS\_PER\_00406]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Recover the whole file storage, including all files.

initial content, or might be lost.

*Symbol:* ara::per::ResetAllFiles(ara::core::InstanceSpecifier fs)

fs) noexcept;

*Description:* Reset the whole file storage, including all files.

the file storage is currently open.

PersistencyFileProxyInterface.

one of the errors defined for Persistency in PerErrc.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-51-3"></span>**[SWS\_PER\_00144]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-51-2"></span>**8.3.5.2 operator& for BasicOperations::OpenMode**

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-51-4"></span>**[SWS\_PER\_00145]**{DRAFT} d

*[00121\)](#page-13-0)*

52 of 113

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-51-0"></span>**8.3.5 Helper Functions for BasicOperations Class**

<span id="page-51-1"></span>**8.3.5.1 operator| for BasicOperations::OpenMode**

*Symbol:* ara::per::GetCurrentFileStorageSize(ara::core::InstanceSpecifier fs)

*Description:* Returns the space in bytes currently occupied by a File Storage.

*Syntax:* ara::core::Result<uint64\_t> GetCurrentFileStorageSize

(ara::core::InstanceSpecifier fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< uint64\_t > A Result, containing the occupied space in bytes, or

c*[\(RS\\_PER\\_00017,](#page-25-4) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0)*

The following functions can be used by the application when accessing [8.3.7.11,](#page-59-0) [8.3.7.12,](#page-60-0) and [8.3.7.10](#page-58-1) to combine the values of BasicOperations::OpenMode.

*Symbol:* ara::per::operator|(BasicOperations::OpenMode left, BasicOperations::OpenMode right)

*Parameters (in):* left First OpenMode modifiers.

*Description:* Merges two OpenMode modifiers into one. BasicOperations class.

*Return value:* BasicOperations::OpenMode returns Merged OpenMode modifiers.

*Syntax:* constexpr BasicOperations::OpenMode operator| (BasicOperations::Open Mode left, BasicOperations::OpenMode right);

right Second OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Thread Safety:* re-entrant

*[00121\)](#page-13-0)*

stream.

<span id="page-52-1"></span>**8.3.6.1 endl**

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-52-2"></span>**8.3.6.2 flush**

53 of 113

<span id="page-52-3"></span>**[SWS\_PER\_00127]**{DRAFT} d

*Scope:* namespace ara::per

*Symbol:* ara::per::endl(ReadWriteAccessor &rwa)

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes a newline to the file and calls flush().

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-52-4"></span>**[SWS\_PER\_00128]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Intersects two OpenMode modifiers into one.

<span id="page-52-0"></span>**8.3.6 Helper Functions for ReadWriteAccessor Class**

*Symbol:* ara::per::operator &(BasicOperations::OpenMode left, BasicOperations::OpenMode right)

*Return value:* BasicOperations::OpenMode returns Intersected OpenMode modifiers.

*Parameters (in):* left First OpenMode modifiers.

*Syntax:* constexpr BasicOperations::OpenMode operator & (BasicOperations::Open Mode left, BasicOperations::OpenMode right);

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-13-0)*

The following functions can be used by the application within a ReadWriteAccessor

*Syntax:* ReadWriteAccessor& endl (ReadWriteAccessor &rwa) noexcept; *Parameters (in):* rwa The ReadWriteAccessor object. *Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

right Second OpenMode modifiers,

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-53-0"></span>**8.3.7 FileStorage Class**

*Kind:* class

**[SWS\_PER\_00340]**{DRAFT} d

*Symbol:* ara::per::FileStorage *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-53-1"></span>**8.3.7.1 FileStorage::FileStorage**

*Scope:* class ara::per::FileStorage

<span id="page-53-2"></span>**[SWS\_PER\_00326]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

54 of 113

*Syntax:* class FileStorage {...}; *Header file:* #include "ara/per/file\_storage.h"

*Description:* The FileStorage contains a set of files identified by their names.

*Symbol:* ara::per::FileStorage::FileStorage(FileStorage &&fs)

*Syntax:* FileStorage (FileStorage &&fs) noexcept;

*Parameters (in):* fs The FileStorage object to be moved.

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-53-3"></span>call to [8.3.1.](#page-49-1)

*Scope:* namespace ara::per

*Description:* Calls flush() on the file.

*Symbol:* ara::per::flush(ReadWriteAccessor &rwa)

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Syntax:* ReadWriteAccessor& flush (ReadWriteAccessor &rwa) noexcept; *Parameters (in):* rwa The ReadWriteAccessor object. *Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

This section shows the methods available for a FileStorage object obtained from a

4

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/file\_storage.h" *Description:* Move constructor for FileStorage.

*Symbol:* ara::per::FileStorage::FileStorage(const FileStorage &)

*Syntax:* FileStorage (const FileStorage &)=delete;

*Description:* The copy constructor for FileStorage shall not be used.

*Symbol:* ara::per::FileStorage::operator=(FileStorage &&fs)

*Syntax:* FileStorage& operator= (FileStorage &&fs) &noexcept;

*Parameters (in):* fs The FileStorage object to be moved. *Return value:* FileStorage & The moved FileStorage object.

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-54-3"></span>**[SWS\_PER\_00328]**{DRAFT} d

*Scope:* class ara::per::FileStorage

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-54-0"></span>**8.3.7.2 FileStorage::operator=**

<span id="page-54-1"></span>**[SWS\_PER\_00327]**{DRAFT} d

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Move assignment operator for FileStorage.

*Symbol:* ara::per::FileStorage::operator=(const FileStorage &)

*Syntax:* FileStorage& operator= (const FileStorage &)=delete;

*Description:* The copy assignment operator for FileStorage shall not be used.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-54-2"></span>**[SWS\_PER\_00329]**{DRAFT} d

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120\)](#page-11-0)*

*Kind:* function

55 of 113

*Header file:* #include "ara/per/file\_storage.h"

*Kind:* function

A Result, containing a list of availables files, or one of the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-55-0"></span>**8.3.7.3 FileStorage::~FileStorage**

*Symbol:* ara::per::FileStorage::~FileStorage()

*Scope:* class ara::per::FileStorage *Syntax:* ~FileStorage () noexcept;

*Header file:* #include "ara/per/file\_storage.h" *Description:* Destructor for FileStorage.

<span id="page-55-1"></span>**8.3.7.4 FileStorage::GetAllFileNames**

*Scope:* class ara::per::FileStorage

*Symbol:* ara::per::FileStorage::GetAllFileNames()

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/file\_storage.h"

ara::core::String > >

*Description:* Returns a list of available files within this file storage.

Names () const noexcept;

*Symbol:* ara::per::FileStorage::DeleteFile(ara::core::StringView fileName)

<span id="page-55-3"></span>**[SWS\_PER\_00110]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-55-2"></span>**8.3.7.5 FileStorage::DeleteFile**

<span id="page-55-4"></span>**[SWS\_PER\_00111]**{DRAFT} d

*Scope:* class ara::per::FileStorage

*Kind:* function

56 of 113

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-19-1)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllFile

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0)*

5

— AUTOSAR CONFIDENTIAL —

<span id="page-55-5"></span>**[SWS\_PER\_00330]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

File.fileName of a configured file.

File.fileName of a configured file.

in PerErrc.

doesn't, or one of the errors defined for Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

errors defined for Persistency in PerErrc.

4 *Syntax:* ara::core::Result<void> DeleteFile (ara::core::StringView fileName)

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Syntax:* ara::core::Result<bool> FileExists (ara::core::StringView fileName)

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< bool > A Result, containing true if the file exists or false if it

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::FileStorage::FileExists(ara::core::StringView fileName)

const noexcept;

This operation will fail with a kResourceBusyError when the file is currently open.

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

noexcept;

*Header file:* #include "ara/per/file\_storage.h" *Description:* Deletes a file from this file storage.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-56-0"></span>**8.3.7.6 FileStorage::FileExists**

<span id="page-56-2"></span>**[SWS\_PER\_00112]**{DRAFT} d

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Queries if a file is available in this file storage.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-56-1"></span>**8.3.7.7 FileStorage::RecoverFile**

<span id="page-56-3"></span>**[SWS\_PER\_00337]**{DRAFT} d

File.fileName of a configured file.

File.fileName of a configured file.

This method allows to reset a single file to its initial content. It will fail with a kResourceBusy Error when the file is currently open, and with a kInitValueNotAvailableError when deployment

errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

This method allows to recover a single file when the redundancy checks fail. It will fail with a k

This method does a best-effort recovery of the file. After recovery, the file might show outdated

errors defined for Persistency in PerErrc.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-57-0"></span>**8.3.7.8 FileStorage::ResetFile**

<span id="page-57-1"></span>**[SWS\_PER\_00338]**{DRAFT} d

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Resets a file of this file storage to its initial content.

does not define an initial content for the file.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

58 of 113

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Description:* Recovers a file of this file storage.

noexcept;

*Symbol:* ara::per::FileStorage::RecoverFile(ara::core::StringView fileName)

*Syntax:* ara::core::Result<void> RecoverFile (ara::core::StringView fileName)

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Syntax:* ara::core::Result<void> ResetFile (ara::core::StringView fileName)

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

*Return value:* ara::core::Result< void > A Result, being empty or containing one of the

ResourceBusyError when the file is currently open.

or initial content, or might be lost.

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::FileStorage::ResetFile(ara::core::StringView fileName)

File.fileName of a configured file.

File.fileName of a configured file.

errors defined for Persistency in PerErrc.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

one of the errors defined for Persistency in PerErrc.

<span id="page-58-0"></span>**8.3.7.9 FileStorage::GetCurrentFileSize**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-58-1"></span>**8.3.7.10 FileStorage::OpenFileReadWrite**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadWriteAccessor > >

the file does not exist, it is created.

<span id="page-58-3"></span>**[SWS\_PER\_00375]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**[SWS\_PER\_00113]**{DRAFT} d

<span id="page-58-2"></span>*[00132\)](#page-17-0)*

59 of 113

*Symbol:* ara::per::FileStorage::GetCurrentFileSize(ara::core::StringView fileName)

*Description:* Returns the space in bytes currently occupied by a file of this File Storage.

*Symbol:* ara::per::FileStorage::OpenFileReadWrite(ara::core::StringView fileName)

fileName) noexcept;

*Syntax:* ara::core::Result<uint64\_t> GetCurrentFileSize (ara::core::StringView

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< uint64\_t > A Result, containing the occupied space in bytes, or

c*[\(RS\\_PER\\_00017,](#page-25-4) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Description:* Opens a file of the file storage for reading and writing. The file is opened as configured by

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

PersistencyFileProxyInterface.category or, if that is not configured, as text (corresponding to k Text), and with the seek position set to the beginning (corresponding to kAtTheBeginning). If

<span id="page-58-4"></span>**[SWS\_PER\_00407]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Parameters (in):*

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

60 of 113

*Scope:* class ara::per::FileStorage

noexcept;

ReadWriteAccessor > >

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-59-0"></span>**8.3.7.11 FileStorage::OpenFileReadOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadAccessor > >

<span id="page-59-2"></span>**[SWS\_PER\_00376]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-59-1"></span>**[SWS\_PER\_00114]**{DRAFT} d

*Symbol:* ara::per::FileStorage::OpenFileReadWrite(ara::core::StringView fileName, Basic

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite

*Description:* Opens a file of the file storage for reading and writing. If not otherwise specified by the provided

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* ara::per::FileStorage::OpenFileReadOnly(ara::core::StringView fileName)

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Description:* Opens a file of the file storage for reading. The file is opened as configured by PersistencyFile

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

the seek position set to the beginning (corresponding to kAtTheBeginning).

ProxyInterface.category or, if that is not configured, as text (corresponding to kText), and with

(corresponding to kAtTheBeginning). If the file does not exist, it is created.

(ara::core::StringView fileName, BasicOperations::OpenMode mode)

mode Mode with which the file shall be opened.

fileName Name of the file. May correspond to the Persistency

mode, the file is opened as configured by PersistencyFileProxyInterface.category or, if that is not configured, as text (corresponding to kText), and with the seek position set to the beginning

File.fileName of a configured file.

File.fileName of a configured file.

errors defined for Persistency in PerErrc.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a UniqueHandle, or one of the

errors defined for Persistency in PerErrc.

Operations::OpenMode mode)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Parameters (in):*

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

61 of 113

*Scope:* class ara::per::FileStorage

noexcept;

ReadAccessor > >

(corresponding to kAtTheBeginning).

*Symbol:* ara::per::FileStorage::OpenFileWriteOnly(ara::core::StringView fileName)

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-60-0"></span>**8.3.7.12 FileStorage::OpenFileWriteOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadWriteAccessor > >

<span id="page-60-2"></span>**[SWS\_PER\_00377]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-60-1"></span>**[SWS\_PER\_00115]**{DRAFT} d

*Symbol:* ara::per::FileStorage::OpenFileReadOnly(ara::core::StringView fileName, Basic

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly

*Description:* Opens a file of the file storage for reading. If not otherwise specified by the provided mode, the

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Description:* Opens a file of the file storage for writing. The file is truncated (corresponding to kTruncate),

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

and opened as configured by PersistencyFileProxyInterface.category or, if that is not configured, as text (corresponding to kText). If the file does not exist, it is created.

(ara::core::StringView fileName, BasicOperations::OpenMode mode)

mode Mode with which the file shall be opened.

file is opened as configured by PersistencyFileProxyInterface.category or, if that is not configured, as text (corresponding to kText), and with the seek position set to the beginning

fileName Name of the file. May correspond to the Persistency

File.fileName of a configured file.

File.fileName of a configured file.

errors defined for Persistency in PerErrc.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

A Result, containing a UniqueHandle, or one of the

errors defined for Persistency in PerErrc.

Operations::OpenMode mode)

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-61-0"></span>**8.3.8 Char Traits Wrapper**

<span id="page-61-2"></span>**[SWS\_PER\_00180]**{DRAFT} d

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

*Kind:* type alias *Symbol:* ara::per::int\_type *Scope:* namespace ara::per

<span id="page-61-1"></span>**8.3.8.1 int\_type**

62 of 113

*Parameters (in):*

*[00132\)](#page-17-0)*

*Scope:* class ara::per::FileStorage

noexcept;

ReadWriteAccessor > >

does not exist, it is created.

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* ara::per::FileStorage::OpenFileWriteOnly(ara::core::StringView fileName, Basic

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly

*Description:* Opens a file of the file storage for writing. If not otherwise specified by the provided mode, the

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_PER\\_00010,](#page-23-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-11-0) [00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

This section shows the types that are used by the classes [8.3.9,](#page-62-2) [8.3.10,](#page-70-1) and [8.3.11.](#page-73-0)

<span id="page-61-3"></span>**[SWS\_PER\_00366]**{DRAFT} dThe types defined in this section shall be at least 16 bits wide, i.e. shall have at least the range 0 . . . 65535 for unsigned ([\[SWS\\_PER\\_00180\]](#page-61-2), [\[SWS\\_PER\\_00181\]](#page-62-3)) and −32768 . . . 32767 for signed ([\[SWS\\_PER\\_00182\]](#page-62-4)) types.c*()*

They correspond to the std::char\_traits types of the same name.

*Syntax:* using ara::per::int\_type = \_\_implementation\_specific\_\_;

5

— AUTOSAR CONFIDENTIAL —

(ara::core::StringView fileName, BasicOperations::OpenMode mode)

mode Mode with which the file shall be opened.

fileName Name of the file. May correspond to the Persistency

file is truncated (corresponding to kTruncate), and opened as configured by PersistencyFile ProxyInterface.category or, if that is not configured, as text (corresponding to kText). If the file

File.fileName of a configured file.

A Result, containing a UniqueHandle, or one of the

Document ID 858: AUTOSAR\_SWS\_Persistency

errors defined for Persistency in PerErrc.

Operations::OpenMode mode)

4 *Description:* Character value read from a file, used in file storage operations. Signed type similar std::char\_

traits::int\_type.

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-62-3"></span>**[SWS\_PER\_00181]**{DRAFT} d

*Symbol:* ara::per::pos\_type *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-62-4"></span>**[SWS\_PER\_00182]**{DRAFT} d

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-62-2"></span>**8.3.9 BasicOperations class**

**[SWS\_PER\_00341]**{DRAFT} d

63 of 113

*Kind:* type alias *Symbol:* ara::per::off\_type *Scope:* namespace ara::per

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

*Derived from:* typedef \_\_implementation\_specific\_\_

*Header file:* #include "ara/per/char\_traits\_wrapper.h"

<span id="page-62-5"></span>and methods provided by std::iostream.

to std::char\_traits::pos\_type.

*Syntax:* using ara::per::pos\_type = \_\_implementation\_specific\_\_;

*Syntax:* using ara::per::off\_type = \_\_implementation\_specific\_\_;

*Description:* Offset in a file, used in file storage operations. Signed type similar to std::char\_traits::off\_type.

This section shows the types and methods defined by the BasicOperations class that are used by the classes [8.3.10](#page-70-1) and [8.3.11.](#page-73-0) They correspond roughly to the types

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Position in a file or number of characters, used in file storage operations. Unsigned type similar

*Kind:* type alias

<span id="page-62-0"></span>**8.3.8.2 pos\_type**

<span id="page-62-1"></span>**8.3.8.3 off\_type**

*Kind:* class

*Symbol:* ara::per::BasicOperations *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-63-3"></span>**[SWS\_PER\_00404]**{DRAFT} d

*Kind:* function

*Visibility:* protected

<span id="page-63-1"></span>c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120\)](#page-11-0)*

**[SWS\_PER\_00344]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

**[SWS\_PER\_00346]**{DRAFT} d

64 of 113

*Thread Safety:* no

*Syntax:* class BasicOperations {...}; *Header file:* #include "ara/per/basic\_operations.h"

<span id="page-63-0"></span>**8.3.9.1 BasicOperations::BasicOperations**

*Scope:* class ara::per::BasicOperations

*Syntax:* BasicOperations ()=default;

*Header file:* #include "ara/per/basic\_operations.h"

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Move constructor for BasicOperations.

*Description:* Default constructor for BasicOperations. Not accessible to the application.

*Symbol:* ara::per::BasicOperations::BasicOperations(BasicOperations &&bo)

*Syntax:* BasicOperations (BasicOperations &&bo) noexcept;

*Parameters (in):* bo The BasicOperations object to be moved.

<span id="page-63-2"></span>c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Symbol:* ara::per::BasicOperations::BasicOperations()

error checking.

*Description:* The basic operations have to be supported by all accessor interfaces. It contains seeking and

*Kind:* function

*Thread Safety:* no

*Scope:* class ara::per::BasicOperations

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-64-2"></span>**[SWS\_PER\_00345]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-64-3"></span>**[SWS\_PER\_00347]**{DRAFT} d

<span id="page-64-4"></span>**[SWS\_PER\_00348]**{DRAFT} d

65 of 113

*Kind:* function

*Thread Safety:* no

<span id="page-64-0"></span>**8.3.9.2 BasicOperations::operator=**

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-64-1"></span>**8.3.9.3 BasicOperations::~BasicOperations**

*Description:* Move assignment operator for BasicOperations.

*Header file:* #include "ara/per/basic\_operations.h"

*Symbol:* ara::per::BasicOperations::BasicOperations(const BasicOperations &)

*Syntax:* BasicOperations (const BasicOperations &)=delete;

*Description:* The copy constructor for BasicOperations shall not be used.

*Symbol:* ara::per::BasicOperations::operator=(BasicOperations &&bo)

*Symbol:* ara::per::BasicOperations::operator=(const BasicOperations &)

*Description:* The copy assignment operator for BasicOperations shall not be used.

*Syntax:* BasicOperations& operator= (BasicOperations &&bo) &noexcept; *Parameters (in):* bo The BasicOperations object to be moved. *Return value:* BasicOperations & The moved BasicOperations object.

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* BasicOperations& operator= (const BasicOperations &)=delete;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ara::per::BasicOperations::~BasicOperations()

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-19-1)*

kBeginning= 0 Seek from the beginning. kEnd= 1 Seek from the end.

kCurrent= 2 Seek from the current position.

kAtTheBeginning= 1 << 0 Sets the seek pointer to the beginning of the file

5

— AUTOSAR CONFIDENTIAL —

kAtTheEnd= 1 << 1 Sets the seek pointer to the end of the file when the file is opened.

when the file is opened.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Scope:* class ara::per::BasicOperations *Syntax:* ~BasicOperations () noexcept;

*Header file:* #include "ara/per/basic\_operations.h" *Description:* Destructor for BasicOperations.

<span id="page-65-0"></span>**8.3.9.4 BasicOperations::SeekOrigin**

*Symbol:* ara::per::BasicOperations::SeekOrigin *Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Specification of seek origin.

<span id="page-65-1"></span>**8.3.9.5 BasicOperations::OpenMode**

*Symbol:* ara::per::BasicOperations::OpenMode *Scope:* class ara::per::BasicOperations

*Syntax:* enum class OpenMode : uint8\_t {...};

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-65-3"></span>**[SWS\_PER\_00147]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint8\_t

*Syntax:* enum class SeekOrigin : uint8\_t {...};

<span id="page-65-2"></span>**[SWS\_PER\_00146]**{DRAFT} d

*Kind:* enumeration

*Underlying type:* uint8\_t

*Values:*

*Values:*

4

*Description:* This enumeration defines how a file shall be opened. The values can be combined (using &

and |) as long as they do not contradict each other.

*Return value:* pos\_type Current position in the file in bytes from the

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::per::BasicOperations& seek (pos\_type position) noexcept;

5

— AUTOSAR CONFIDENTIAL —

*Header file:* #include "ara/per/basic\_operations.h"

c*[\(RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-66-0"></span>**8.3.9.6 BasicOperations::tell**

<span id="page-66-2"></span>**[SWS\_PER\_00162]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::tell() *Scope:* class ara::per::BasicOperations *Syntax:* pos\_type tell () noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Returns the current position relative to the beginning of the file.

*Symbol:* ara::per::BasicOperations::seek(pos\_type position)

*Scope:* class ara::per::BasicOperations

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-66-1"></span>**8.3.9.7 BasicOperations::seek**

<span id="page-66-3"></span>**[SWS\_PER\_00163]**{DRAFT} d

*Kind:* function

*[00132\)](#page-17-0)*

67 of 113

kTruncate= 1 << 2 Removes existing content when the file is opened. kAppend= 1 << 3 Append to the end. Always seeks to the end of the

kText= 1 << 4 Opens the file as text. The encoding is specified

kBinary= 1 << 5 Opens the file as binary. If not set, the file will be

text.

beginning.

file before writing.

during design time for the whole file storage by PersistencyFileProxyInterface.encoding.

opened as configured by PersistencyFileProxy Interface.category or, if that is not configured, as

Document ID 858: AUTOSAR\_SWS\_Persistency

4

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Syntax:* ara::per::BasicOperations& seek (off\_type offset, SeekOrigin origin)

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Return value:* bool True if no error occurred, false otherwise.

5

— AUTOSAR CONFIDENTIAL —

*Return value:* ara::per::BasicOperations & BasicOperations object for chaining.

*Description:* Sets the current position in the file according to 'offset' relatively to 'origin'.

beginning.

offset Offset in bytes relative to 'origin'. Can be positive in

origin Starting point from which to move 'offset' bytes.

case of kCurrent and kEnd.

case of kBeginning and kCurrent and negative in

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* position Current position in the file in bytes from the

*Return value:* ara::per::BasicOperations & BasicOperations object for chaining.

*Exception Safety:* noexcept *Thread Safety:* no

**[SWS\_PER\_00164]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-67-0"></span>**8.3.9.8 BasicOperations::good**

<span id="page-67-1"></span>**[SWS\_PER\_00106]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::good() *Scope:* class ara::per::BasicOperations *Syntax:* bool good () const noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

68 of 113

<span id="page-67-2"></span>*[RS\\_AP\\_00132\)](#page-17-0)*

*Parameters (in):*

*[RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/basic\_operations.h"

*Scope:* class ara::per::BasicOperations

noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Sets the current position relative to the beginning of the file.

*Symbol:* ara::per::BasicOperations::seek(off\_type offset, SeekOrigin origin)

4

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

*Return value:* bool True if the end of the file was reached, false

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

*Return value:* bool True if an error occurred, false otherwise.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

otherwise.

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-68-0"></span>**8.3.9.9 BasicOperations::eof**

<span id="page-68-2"></span>**[SWS\_PER\_00107]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::eof() *Scope:* class ara::per::BasicOperations *Syntax:* bool eof () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if end of file was reached during an operation.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-68-1"></span>**8.3.9.10 BasicOperations::fail**

<span id="page-68-3"></span>**[SWS\_PER\_00108]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::fail() *Scope:* class ara::per::BasicOperations *Syntax:* bool fail () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

*Description:* Checks if an error occurred during an operation.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

69 of 113

*Description:* Checks if no error occurred during an operation.

stream was lost, false otherwise.

<span id="page-69-0"></span>**8.3.9.11 BasicOperations::bad**

<span id="page-69-3"></span>**[SWS\_PER\_00140]**{DRAFT} d

*Symbol:* ara::per::BasicOperations::bad() *Scope:* class ara::per::BasicOperations *Syntax:* bool bad () const noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-69-1"></span>**8.3.9.12 BasicOperations::operator!**

*Symbol:* ara::per::BasicOperations::operator!() *Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

<span id="page-69-2"></span>**8.3.9.13 BasicOperations::operator bool**

<span id="page-69-5"></span>**[SWS\_PER\_00143]**{DRAFT} d

*Syntax:* bool operator! () const noexcept;

Operations::fail().

<span id="page-69-4"></span>**[SWS\_PER\_00142]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Return value:* bool True if an error occurred and the integrity of the

*Description:* Checks if an error occurred during an operation which destroyed the integrity of the stream.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

*Return value:* bool True if an error occurred, false otherwise.

*Description:* Checks if an error occurred during operation, functionally equivalent to ara::per::Basic

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-70-0"></span>**8.3.9.14 BasicOperations::clear**

*Symbol:* ara::per::BasicOperations::clear() *Scope:* class ara::per::BasicOperations *Syntax:* void clear () noexcept;

*Header file:* #include "ara/per/basic\_operations.h"

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00132\)](#page-17-0)*

This section shows the methods available for a ReadAccessor object obtained from a call to [8.3.7.11,](#page-59-0) and for the inheriting ReadWriteAccessor object obtained from a call

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Clears all error flags.

<span id="page-70-1"></span>**8.3.10 ReadAccessor class**

**[SWS\_PER\_00342]**{DRAFT} d

*Symbol:* ara::per::ReadAccessor *Scope:* namespace ara::per

<span id="page-70-3"></span>to [8.3.7.12](#page-60-0) or [8.3.7.10.](#page-58-1)

*Kind:* class

71 of 113

<span id="page-70-2"></span>**[SWS\_PER\_00141]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*Symbol:* ara::per::BasicOperations::operator bool()

*Syntax:* explicit operator bool () const noexcept;

*Return value:* bool True if no error occurred, false otherwise.

*Description:* Checks if no error occurred during operation, functionally equivalent to ara::per::Basic

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

*Scope:* class ara::per::BasicOperations

*Header file:* #include "ara/per/basic\_operations.h"

Operations::good().

4

*Syntax:* class ReadAccessor : public BasicOperations {...};

*Return value:* int\_type The character at the current position.

*Return value:* int\_type The character at the current position.

*Description:* Returns the character at the current position in the file, advancing the current position.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_-](#page-17-0)*

*Base class:* ara::per::BasicOperations

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-71-0"></span>**8.3.10.1 ReadAccessor::peek**

<span id="page-71-2"></span>**[SWS\_PER\_00167]**{DRAFT} d

*Symbol:* ara::per::ReadAccessor::peek() *Scope:* class ara::per::ReadAccessor *Syntax:* int\_type peek () noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Returns the character at the current position in the file.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-71-1"></span>**8.3.10.2 ReadAccessor::get**

<span id="page-71-3"></span>**[SWS\_PER\_00168]**{DRAFT} d

*Symbol:* ara::per::ReadAccessor::get() *Scope:* class ara::per::ReadAccessor *Syntax:* int\_type get () noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*[00132\)](#page-17-0)*

72 of 113

*Header file:* #include "ara/per/read\_accessor.h" *Description:* ReadAccessor is used to read file data.

<span id="page-72-0"></span>**8.3.10.3 ReadAccessor::read**

<span id="page-72-3"></span>**[SWS\_PER\_00165]**{DRAFT} d

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* ara::per::ReadAccessor::read(ara::core::Span< char > s)

*Syntax:* pos\_type read (ara::core::Span< char > s) noexcept;

actual number of characters that were read.

*Symbol:* ara::per::ReadAccessor::getline(ara::core::Span< char > s, char const delim='\n')

*Parameters (in):* delim The character that is used as delimiter.

*Syntax:* pos\_type getline (ara::core::Span< char > s, char const delim='\n')

*Parameters (out):* s A span of char where the read line shall be stored. *Return value:* pos\_type Actual number of bytes that have been read,

*Description:* Reads a complete line into a span of char, advancing the current position in the file. If a

copied. Otherwise, the number of bytes that fit into the span are copied.

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

including the delimiter.

Document ID 858: AUTOSAR\_SWS\_Persistency

delimiter is found within the number of bytes that fit into the span, it is copied to the span together with the preceding bytes. If EOF is encountered, only the bytes up to the end are

*Parameters (out):* s A span of chars where the read characters shall be

*Return value:* pos\_type Actual number of characters that have been read.

*Description:* Reads a number of characters into a char pointer, advancing the current position. Returns the

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

stored.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-72-1"></span>**8.3.10.4 ReadAccessor::getline**

*Scope:* class ara::per::ReadAccessor

noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-72-2"></span>**[SWS\_PER\_00119]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-73-0"></span>**8.3.11 ReadWriteAccessor class**

<span id="page-73-5"></span>from a call to [8.3.7.12](#page-60-0) or [8.3.7.10.](#page-58-1)

**[SWS\_PER\_00343]**{DRAFT} d

*Symbol:* ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Description:* ReadWriteAccessor is used to read and write file data.

system to the storage.

*Scope:* namespace ara::per *Base class:* ara::per::ReadAccessor

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-73-3"></span>**[SWS\_PER\_00122]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-73-1"></span>**8.3.11.1 ReadWriteAccessor::fsync**

*Symbol:* ara::per::ReadWriteAccessor::fsync() *Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-73-2"></span>**8.3.11.2 ReadWriteAccessor::write**

<span id="page-73-4"></span>**[SWS\_PER\_00166]**{DRAFT} d

74 of 113

*Syntax:* ara::core::Result<void> fsync () noexcept;

*Description:* Flushes and forces the write buffer to the persistent storage of the file.

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00128,](#page-16-0)*

— AUTOSAR CONFIDENTIAL —

*Kind:* class

This section shows the methods available for a ReadWriteAccessor object obtained

For unformatted writing it provides the write() method and for formatted writing it provides the operator<<. It also provides the ability to force an fsync to flush the buffer of the operating

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* class ReadWriteAccessor : public ReadAccessor {...};

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-74-3"></span>**[SWS\_PER\_00124]**{DRAFT} d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

<span id="page-74-0"></span>**8.3.11.3 ReadWriteAccessor::flush**

*Symbol:* ara::per::ReadWriteAccessor::flush() *Scope:* class ara::per::ReadWriteAccessor *Syntax:* void flush () noexcept;

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Flushes the write buffer to the file.

<span id="page-74-1"></span>**8.3.11.4 ReadWriteAccessor::operator<<**

*Scope:* class ara::per::ReadWriteAccessor

<span id="page-74-2"></span>**[SWS\_PER\_00125]**{DRAFT} d

*Kind:* function

75 of 113

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::ReadWriteAccessor::operator<<(ara::core::StringView s)

*Parameters (in):* s The string to be written.

*Syntax:* ReadWriteAccessor& operator<< (ara::core::StringView s) noexcept;

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Symbol:* ara::per::ReadWriteAccessor::write(ara::core::Span< char > s)

*Syntax:* pos\_type write (ara::core::Span< char > s) noexcept;

*Parameters (in):* s A span of char from where the characters shall be

*Return value:* pos\_type Actual number of characters that have been written.

*Description:* Writes a number of characters from a char pointer. Returns the actual number of characters

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

taken.

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

that were written.

4

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

*Symbol:* ara::per::ReadWriteAccessor::operator<<(ReadWriteAccessor &(\*op)(ReadWriteAccessor &))

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ReadWriteAccessor& operator<< (ReadWriteAccessor &(\*op)(ReadWrite

*Parameters (in):* op The operation to be executed on the file.

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-75-0"></span>*[RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

**[SWS\_PER\_00126]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-17-0)*

76 of 113

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Executes endl or flush operations on the file.

Accessor &)) noexcept;

*Description:* Writes a string to the file.

<span id="page-76-0"></span>**8.4 Update and Removal of Persistent Data**

<span id="page-76-1"></span>**8.4.1 RegisterApplicationDataUpdateCallback**

<span id="page-76-4"></span>**[SWS\_PER\_00356]**{DRAFT} d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

<span id="page-76-2"></span>**8.4.2 UpdatePersistency**

*Kind:* function

77 of 113

<span id="page-76-3"></span>**[SWS\_PER\_00357]**{DRAFT} d

*Scope:* namespace ara::per

*Symbol:* ara::per::UpdatePersistency()

[File Storage](#page-7-9).

The [Persistency](#page-7-4) cluster allows for updating and resetting/removing all installed [Key-Value Storages](#page-7-6) and [File Storages](#page-7-9). And the application may also register a callback function that is called after the update of any [Key-Value Storage](#page-7-6) and

*Symbol:* ara::per::RegisterApplicationDataUpdateCallback(std::function< void(ara::core::Instance Specifier, ara::core::String)> appDataUpdateCallback)

*Parameters (in):* appDataUpdateCallback The callback function to be called by Persistency

c*[\(RS\\_PER\\_00013,](#page-24-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

5

— AUTOSAR CONFIDENTIAL —

*Syntax:* ara::core::Result<void> UpdatePersistency () noexcept;

void(ara::core::InstanceSpecifier, ara::core::String)> appDataUpdate

The provided callback function will be called by persistency if an update of stored application data might be necessary. This decision is based on the Executable versions. The version that last accessed Persistency is provided as an argument to the callback, as well as the Instance Specifier referring to the updated key-value storage or file storage. The provided function will be called from the context of UpdatePersistency(), OpenKeyValueStorage(), or OpenFileStorage().

was last accessed.

after an update of persistent data took place. The function will be called with the shortName path of an updated key-value storage or file storage, and with the Executable version with which the Persistency

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* void RegisterApplicationDataUpdateCallback (std::function<

Callback) noexcept;

*Description:* Register an application data update callback with persistency.

the errors defined for Persistency in PerErrc.

the errors defined for Persistency in PerErrc.

Document ID 858: AUTOSAR\_SWS\_Persistency

4 *Return value:* ara::core::Result< void > A Result, being either empty or containing one of

This method can be used to update the persistent data of the application during verification

This method can be used to restore the initial state or to prepare removal of the application.

*Description:* Update all persistency file and key-value storages after a new manifest was installed.

*Syntax:* ara::core::Result<void> ResetPersistency () noexcept;

c*[\(RS\\_PER\\_00013,](#page-24-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0)*

*Return value:* ara::core::Result< void > A Result, being either empty or containing one of

c*[\(RS\\_PER\\_00015,](#page-24-3) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00127,](#page-15-0) [RS\\_AP\\_00128,](#page-16-0)*

This section contains the definition of the handles used in the API of the [Persistency](#page-7-4) cluster. The shared handle (section [8.5.1\)](#page-77-2) is used to provide shared access to the [Key-Value Storage](#page-7-6) and [File Storage](#page-7-9), while the unique handle (section [8.5.2\)](#page-81-1) is used to provide non-shared access to ReadAccessors and ReadWriteAccessors of

— AUTOSAR CONFIDENTIAL —

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-77-0"></span>**8.4.3 ResetPersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-77-1"></span>**8.5 Handle Classes**

the [File Storage](#page-7-9).

78 of 113

<span id="page-77-2"></span>**8.5.1 SharedHandle Class**

<span id="page-77-4"></span>**[SWS\_PER\_00362]**{DRAFT} d

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-77-3"></span>**[SWS\_PER\_00358]**{DRAFT} d

*Symbol:* ara::per::ResetPersistency() *Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

*Description:* Remove all file and key-value storages.

*Header file:* #include "ara/per/update.h"

phase.

*Kind:* class

*Symbol:* ara::per::SharedHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-78-1"></span>**[SWS\_PER\_00367]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-78-2"></span>**[SWS\_PER\_00369]**{DRAFT} d

*Scope:* class ara::per::SharedHandle

noexcept;

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Copy constructor for SharedHandle.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

79 of 113

<span id="page-78-0"></span>**8.5.1.1 SharedHandle::SharedHandle**

*Scope:* class ara::per::SharedHandle

noexcept;

*Header file:* #include "ara/per/shared\_handle.h"

*Syntax:* template <typename T>

*Template param:* typename T –

*Header file:* #include "ara/per/shared\_handle.h"

class SharedHandle final {...};

Storage() and OpenKeyValueStorage().

*Symbol:* ara::per::SharedHandle::SharedHandle(SharedHandle &&sh)

*Syntax:* ara::per::SharedHandle< T >::SharedHandle (SharedHandle &&sh)

*Parameters (in):* sh The SharedHandle object to be moved.

using any other operators of the handle object.

*Symbol:* ara::per::SharedHandle::SharedHandle(SharedHandle const &sh)

*Description:* Move constructor for SharedHandle. The source handle object is invalidated and cannot be

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* ara::per::SharedHandle< T >::SharedHandle (SharedHandle const &sh)

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* sh The SharedHandle object to be moved.

used anymore. The operator bool() shall be used to check the state of a handle object before

*Description:* Handle to a file storage or key-value storage. This is returned by the functions OpenFile

Storage() and OpenKeyValueStorage() and can be passed between threads as needed. It provides the abstraction that is necessary to allow thread-safe implementation of OpenFile

<span id="page-79-0"></span>**8.5.1.2 SharedHandle::operator=**

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Symbol:* ara::per::SharedHandle::operator=(SharedHandle &&sh)

*Symbol:* ara::per::SharedHandle::operator=(SharedHandle const &sh)

const &sh) &noexcept;

&&sh) &noexcept;

*Syntax:* SharedHandle& ara::per::SharedHandle< T >::operator= (SharedHandle

*Description:* Move assignment operator for SharedHandle. The source handle object is invalidated and

object before using any other operators of the handle object.

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* SharedHandle& ara::per::SharedHandle< T >::operator= (SharedHandle

c*[\(RS\\_PER\\_00004,](#page-21-1) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* explicit ara::per::SharedHandle< T >::operator bool () const noexcept; 5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

cannot be used anymore. The operator bool() shall be used to check the state of a handle

*Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

<span id="page-79-2"></span>**[SWS\_PER\_00368]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-79-3"></span>**[SWS\_PER\_00370]**{DRAFT} d

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-79-1"></span>**8.5.1.3 SharedHandle::operator bool**

*Scope:* class ara::per::SharedHandle

*Symbol:* ara::per::SharedHandle::operator bool()

<span id="page-79-4"></span>**[SWS\_PER\_00398]**{DRAFT} d

*Kind:* function

80 of 113

*Description:* Copy assignment operator for SharedHandle.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

*Description:* True if the handle represents a valid object of the templated class, False if the handle is empty

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

*Syntax:* T const\* ara::per::SharedHandle< T >::operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* T\* ara::per::SharedHandle< T >::operator-> () noexcept;

(e.g. after a move operation). Using other operators than bool() of an empty handle will result in

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-80-0"></span>**8.5.1.4 SharedHandle::Operator->**

*Symbol:* ara::per::SharedHandle::operator->() *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant arrow operator.

*Symbol:* ara::per::SharedHandle::operator->() *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Constant arrow operator.

*Return value:* T const \* –

*Return value:* T \* –

<span id="page-80-1"></span>**[SWS\_PER\_00363]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-80-2"></span>*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

**[SWS\_PER\_00364]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

81 of 113

*Header file:* #include "ara/per/shared\_handle.h"

undefined behavior.

<span id="page-81-0"></span>**8.5.1.5 SharedHandle::Operator\***

*Symbol:* ara::per::SharedHandle::operator \*() *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant dereference operator.

*Symbol:* ara::per::SharedHandle::operator \*() *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Constant dereference operator.

*Return value:* T const & –

*Return value:* T & –

*Syntax:* T& ara::per::SharedHandle< T >::operator \* () noexcept;

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

*Syntax:* T const& ara::per::SharedHandle< T >::operator \* () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

class UniqueHandle final {...};

<span id="page-81-2"></span>**[SWS\_PER\_00402]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-81-3"></span>*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

**[SWS\_PER\_00403]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-81-1"></span>**8.5.2 UniqueHandle Class**

*Kind:* class

82 of 113

<span id="page-81-4"></span>**[SWS\_PER\_00359]**{DRAFT} d

*Symbol:* ara::per::UniqueHandle *Scope:* namespace ara::per

*Syntax:* template <typename T>

*Template param:* typename T –

*Header file:* #include "ara/per/unique\_handle.h"

4 *Description:* Handle to a ReadAccessor or ReadWriteAccessor. This is returned by the functions OpenFile ReadOnly(), OpenFileWriteOnly(), and OpenFileReadWrite().

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00122\)](#page-14-0)*

<span id="page-82-3"></span>**[SWS\_PER\_00371]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-82-4"></span>**[SWS\_PER\_00373]**{DRAFT} d

*Scope:* class ara::per::UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-82-1"></span>**8.5.2.2 UniqueHandle::operator=**

<span id="page-82-2"></span>**[SWS\_PER\_00372]**{DRAFT} d

83 of 113

&)=delete; *Header file:* #include "ara/per/unique\_handle.h"

*Kind:* function

<span id="page-82-0"></span>**8.5.2.1 UniqueHandle::UniqueHandle**

*Scope:* class ara::per::UniqueHandle

noexcept;

*Header file:* #include "ara/per/unique\_handle.h"

*Symbol:* ara::per::UniqueHandle::UniqueHandle(UniqueHandle &&uh)

*Syntax:* ara::per::UniqueHandle< T >::UniqueHandle (UniqueHandle &&uh)

*Parameters (in):* uh The UniqueHandle object to be moved.

using any other operators of the handle object.

*Symbol:* ara::per::UniqueHandle::UniqueHandle(UniqueHandle const &)

*Description:* The copy constructor for UniqueHandle shall not be used.

*Description:* Move constructor for UniqueHandle. The source handle object is invalidated and cannot be

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* ara::per::UniqueHandle< T >::UniqueHandle (UniqueHandle const

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

used anymore. The operator bool() shall be used to check the state of a handle object before

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-83-2"></span>**[SWS\_PER\_00374]**{DRAFT} d

*Scope:* class ara::per::UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00120\)](#page-11-0)*

<span id="page-83-1"></span>**[SWS\_PER\_00399]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

84 of 113

<span id="page-83-0"></span>**8.5.2.3 UniqueHandle::operator bool**

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

undefined behavior.

*Symbol:* ara::per::UniqueHandle::operator bool()

*Header file:* #include "ara/per/unique\_handle.h"

*Kind:* function

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Symbol:* ara::per::UniqueHandle::operator=(UniqueHandle &&uh)

*Symbol:* ara::per::UniqueHandle::operator=(UniqueHandle const &)

*Description:* The copy assignment operator for UniqueHandle shall not be used.

const &)=delete;

&&uh) &noexcept;

*Syntax:* UniqueHandle& ara::per::UniqueHandle< T >::operator= (UniqueHandle

*Description:* Move assignment operator for UniqueHandle. The source handle object is invalidated and

object before using any other operators of the handle object.

c*[\(RS\\_PER\\_00002,](#page-20-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* UniqueHandle& ara::per::UniqueHandle< T >::operator= (UniqueHandle

*Syntax:* explicit ara::per::UniqueHandle< T >::operator bool () const noexcept;

*Description:* True if the handle represents a valid object of the templated class, False if the handle is empty

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

— AUTOSAR CONFIDENTIAL —

(e.g. after a move operation). Using other operators than bool() of an empty handle will result in

Document ID 858: AUTOSAR\_SWS\_Persistency

cannot be used anymore. The operator bool() shall be used to check the state of a handle

*Parameters (in):* uh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

<span id="page-84-0"></span>**8.5.2.4 UniqueHandle::Operator->**

*Symbol:* ara::per::UniqueHandle::operator->() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant arrow operator.

*Symbol:* ara::per::UniqueHandle::operator->() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Symbol:* ara::per::UniqueHandle::operator \*() *Scope:* class ara::per::UniqueHandle

*Return value:* T & –

*Description:* Constant arrow operator.

<span id="page-84-1"></span>**8.5.2.5 UniqueHandle::Operator\***

<span id="page-84-4"></span>**[SWS\_PER\_00400]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

85 of 113

*Return value:* T const \* –

*Return value:* T \* –

*Syntax:* T\* ara::per::UniqueHandle< T >::operator-> () noexcept;

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

*Syntax:* T const\* ara::per::UniqueHandle< T >::operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* T& ara::per::UniqueHandle< T >::operator \* () noexcept;

<span id="page-84-2"></span>**[SWS\_PER\_00360]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-84-3"></span>*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

**[SWS\_PER\_00361]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

4

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

*Syntax:* T const& ara::per::UniqueHandle< T >::operator \* () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-19-0) [RS\\_PER\\_00002,](#page-20-0) [RS\\_PER\\_00003,](#page-21-0) [RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_-](#page-16-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant dereference operator.

*Symbol:* ara::per::UniqueHandle::operator \*() *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Constant dereference operator.

*Return value:* T const & –

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-85-0"></span>**[SWS\_PER\_00401]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

The [Persistency](#page-7-4) cluster implements an error handling based on ara::core::Result. The errors supported by the [Persistency](#page-7-4) cluster are

*Syntax:* enum class PerErrc : ara::core::ErrorDomain::CodeType {...};

kKeyNotFoundError= 2 The key was not found.

kStorageLocationNotFoundError= 1 Requested storage location is not found or not

kPhysicalStorageError= 4 A severe error which might happen during the

kIllegalWriteAccessError= 3 Opening the resource for writing failed because it is

kIntegrityError= 5 The integrity of the storage could not be established.

content. kValidationError= 6 The validation of redundancy measures failed for a

a file. kEncryptionError= 7 The encryption or decryption failed for a single key,

kDataTypeMismatchError= 8 The provided data type does not match the stored data type. kInitValueNotAvailableError= 9 The operation could not be performed because no

kResourceBusyError= 10 The operation could not be performed because the

kNotInitialized= 14 A function of Persistency or a method of one of its

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

kInternalError= 11 Undefined error, implementation specific. kOutOfMemoryError= 12 The allocated storage quota was exceeded.

kFileNotFoundError= 13 The file was not found.

— AUTOSAR CONFIDENTIAL —

is free to define additional errors starting from 256.

configured read-only.

storage return an error.

initial value is available.

resource is currently busy.

after ara::core::Deinitialize().

configured in the AUTOSAR model.

operation, e.g. when writing/reading to/from the

This can happen when the structure of a key value database is corrupted, or a read-only file has no

single key, for the whole key value data base, or for

for the whole key value data base, or for a file.

classes was called before ara::core::Initialize() or

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-86-0"></span>**8.6 Errors**

<span id="page-86-1"></span>**8.6.1 PerErrc**

*Values:*

listed in section [8.6.1.](#page-86-1)

<span id="page-86-2"></span>**[SWS\_PER\_00311]**{DRAFT} d

*Kind:* enumeration *Symbol:* ara::per::PerErrc *Scope:* namespace ara::per

*Underlying type:* ara::core::ErrorDomain::CodeType

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the errors for Persistency.

c*[\(RS\\_AP\\_00122,](#page-14-0) [RS\\_AP\\_00127\)](#page-15-0)*

<span id="page-87-0"></span>**8.6.2 GetPerDomain**

<span id="page-87-4"></span>**[SWS\_PER\_00352]**{DRAFT} d

*Symbol:* ara::per::GetPerDomain() *Scope:* namespace ara::per

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the global PerErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/per\_error\_domain.h"

*Syntax:* constexpr ara::core::ErrorDomain const& GetPerDomain () noexcept;

*Symbol:* ara::per::MakeErrorCode(PerErrc code, ara::core::ErrorDomain::SupportDataType data)

ara::core::ErrorDomain::SupportDataType data) noexcept;

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

data Vendor defined data associated with the error.

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode (PerErrc code,

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

c*[\(RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Return value:* ara::core::ErrorDomain const & The global PerErrorDomain object.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-87-1"></span>**8.6.3 MakeErrorCode**

<span id="page-87-3"></span>**[SWS\_PER\_00351]**{DRAFT} d

*Scope:* namespace ara::per

*Description:* Creates an error code.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-87-2"></span>**8.6.4 PerException**

88 of 113

<span id="page-87-5"></span>**[SWS\_PER\_00354]**{DRAFT} d

*Kind:* class

*Symbol:* ara::per::PerException *Scope:* namespace ara::per *Base class:* ara::core::Exception

c*[\(RS\\_AP\\_00122,](#page-14-0) [RS\\_AP\\_00127\)](#page-15-0)*

<span id="page-88-2"></span>**[SWS\_PER\_00355]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-88-1"></span>**8.6.5 PerErrorDomain**

*Kind:* class

**[SWS\_PER\_00312]**{DRAFT} d

c*[\(RS\\_AP\\_00122,](#page-14-0) [RS\\_AP\\_00127\)](#page-15-0)*

89 of 113

*Symbol:* ara::per::PerErrorDomain *Scope:* namespace ara::per *Base class:* ara::core::ErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the error domain for Persistency.

0x8000'0000'0000'0101.c*[\(RS\\_PER\\_00001\)](#page-19-0)*

<span id="page-88-0"></span>**8.6.4.1 PerException::PerException**

*Scope:* class ara::per::PerException

*Header file:* #include "ara/per/per\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-88-3"></span>check the errors returned via ara::core::Result.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Exception type thrown by persistency classes.

*Syntax:* class PerException : public Exception {...};

*Symbol:* ara::per::PerException::PerException(ara::core::ErrorCode errorCode)

*Description:* Construct a new persistency exception object containing an error code.

*Syntax:* class PerErrorDomain final : public ErrorDomain {...};

*Parameters (in):* errorCode The error code.

*Syntax:* explicit PerException (ara::core::ErrorCode errorCode) noexcept;

The error handling requires an ara::core::ErrorDomain, which can be used to

<span id="page-88-4"></span>**[SWS\_PER\_00349]**{DRAFT} dThe numerical ID of the PerErrorDomain shall be

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-89-0"></span>**8.6.5.1 PerErrorDomain::PerErrorDomain**

*Scope:* class ara::per::PerErrorDomain *Syntax:* PerErrorDomain () noexcept;

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Creates a PerErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ara::per::PerErrorDomain::Name() *Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the name of the error domain.

<span id="page-89-6"></span>c*[\(RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00132\)](#page-17-0)*

terminated string "Per".c*[\(RS\\_PER\\_00001\)](#page-19-0)*

*Scope:* class ara::per::PerErrorDomain

<span id="page-89-2"></span>**8.6.5.3 PerErrorDomain::Message**

<span id="page-89-5"></span>**[SWS\_PER\_00315]**{DRAFT} d

*Kind:* function

90 of 113

*Syntax:* char const\* Name () const noexcept override;

*Symbol:* ara::per::PerErrorDomain::Message(CodeType errorCode)

*Return value:* char const \* The name of the error domain.

**[SWS\_PER\_00353]**{DRAFT} dPerErrorDomain::Name shall return the NUL-

*Syntax:* char const\* Message (CodeType errorCode) const noexcept override; 5

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

*Symbol:* ara::per::PerErrorDomain::PerErrorDomain()

<span id="page-89-3"></span>**[SWS\_PER\_00313]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-89-1"></span>**8.6.5.2 PerErrorDomain::Name**

<span id="page-89-4"></span>**[SWS\_PER\_00314]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

*Return value:* char const \* The message associated with the error code.

*Symbol:* ara::per::PerErrorDomain::ThrowAsException(ara::core::ErrorCode const &errorCode)

*Syntax:* void ThrowAsException (ara::core::ErrorCode const &errorCode) const

<span id="page-90-3"></span>**[SWS\_PER\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c*[\(RS\\_AP\\_00111,](#page-9-3) [RS\\_AP\\_00114,](#page-9-4) [RS\\_AP\\_00116,](#page-9-5) [RS\\_AP\\_00124,](#page-14-1) [RS\\_AP\\_-](#page-17-1)*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

directly in the scope of describing specific meta-model semantics.

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00119,](#page-10-0) [RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121,](#page-13-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-90-4"></span>**[SWS\_PER\_00350]**{DRAFT} d

*Kind:* function

*Return value:* None *Thread Safety:* no

*[00130\)](#page-17-1)*

91 of 113

c*[\(RS\\_AP\\_00120,](#page-11-0) [RS\\_AP\\_00121\)](#page-13-0)*

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-90-0"></span>**8.6.5.4 PerErrorDomain::ThrowAsException**

*Scope:* class ara::per::PerErrorDomain

override;

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-90-1"></span>**A Not applicable requirements**

<span id="page-90-2"></span>**B Mentioned Class Tables**

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

*Description:* Returns the message associated with the error code.

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Class CppImplementationDataType* (abstract)

C++ language binding **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

**Tags:**

internalBehavior AdaptiveSwcInternal Behavior

namespace

subElement

template Argument (ordered)

92 of 113

(ordered) CppImplementation

DataTypeElement

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

atp.recommendedPackage=AdaptiveApplicationSwComponentTypes

*Note* This meta-class represents the ability to support the formal modeling of application software on the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table B.1: AdaptiveApplicationSwComponentType**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

5

— AUTOSAR CONFIDENTIAL —

(ordered) SymbolProps \* aggr This aggregation allows for the definition an own

semantics.

Type.

CppTemplateArgument \* aggr This aggreation allows for the specification of properties

**Stereotypes:** atpVariation

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

of template arguments **Tags:**atp.Status=draft

language binding.

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-103-3)*

*Subclasses* CustomCppImplementationDataType, StdCppImplementationDataType

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-103-3)*, *SwComponentType*

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

<span id="page-91-0"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-91-1"></span>vh.latestBindingTime=preCompileTime

adaptive platform.

atp.Status=draft

**Tags:**

AdaptiveApplicationSwComponentType for the AUTOSAR

atp.Splitkey=internalBehavior, variationPoint.shortLabel

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:**vh.latestBindingTime=preCompileTime

0..1 ref This reference shall be defined to define a type reference

(a.k.a. typedef). **Tags:**atp.Status=draft

platform implementation.

the enclosing Executable.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Stereotypes:** isOfType

context.

0..1 attr Version of the executable.

<span id="page-92-1"></span>**Table B.3: Executable**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

**Table B.4: PPortPrototype**

— AUTOSAR CONFIDENTIAL —

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

Document ID 858: AUTOSAR\_SWS\_Persistency

4

<span id="page-92-0"></span>**Table B.2: CppImplementationDataType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

Granularity TimeValue 0..1 attr This attribute describes the minimum timer resolution

*Class CppImplementationDataType* (abstract)

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-103-3) Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-101-0)*, *[Referrable](#page-103-3)*

Interface PortInterface <sup>1</sup> tref The interface that this port provides.

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

typeReference [CppImplementation](#page-91-1) [DataType](#page-91-1)

*Class* **Executable**

minimumTimer

Behavior ExecutionState

Enum

<span id="page-92-2"></span>version [StrongRevisionLabel](#page-106-0) [String](#page-106-0)

*Class* **PPortPrototype**

reporting

rootSw Component Prototype

provided

93 of 113

**Tags:**

atp.Status=draft

ReportingBehavior

RootSwComponent Prototype

*Class* **PRPortPrototype**

*Literal Description*

*Class* **PersistencyDataElement**

updateStrategy [PersistencyElement](#page-94-2)

[Enum](#page-94-2)

*Base ARObject*, *RPortComSpec*

94 of 113

provides an initial value. **Tags:**atp.Status=draft

*Referrable*, *[Referrable](#page-103-3)*

<span id="page-93-3"></span>[LevelUpdateStrategy](#page-94-2)

*Class* **PersistencyDataRequiredComSpec**

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

persistency on the required side.

provided Required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-93-2"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.Status=draft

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

<span id="page-93-4"></span>0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyDataElement.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp*

<span id="page-93-0"></span>*Feature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[PortPrototype](#page-101-0)*, *[Referrable](#page-103-3)*

**Table B.5: PRPortPrototype**

*Note* This enumeration provides possible values for the update strategy on interface/database level.

PortInterface <sup>1</sup> tref This represents the PortInterface used to type the PRPort Prototype

<span id="page-93-1"></span>**Stereotypes:** isOfType

1 ref This refrence represents the PersistencyDataElement for

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

which the PersistencyDataRequiredComSpec applies.

value for the PersistencyDataElement referenced by the

allowed at deployment time for the enclosing Persistency

guaranteed at deployment time for the enclosing

<span id="page-94-2"></span>of the respective PersistencyDeployment as a whole.

Document ID 858: AUTOSAR\_SWS\_Persistency

\* aggr This aggregation represents the chosen approaches to

1 attr This attribute shall be used to specify the update strategy

enclosing PersistencyDataRequiredComSpec

4

<span id="page-94-4"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

<span id="page-94-0"></span>**Table B.8: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

<span id="page-94-6"></span>AllowedSize PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

SustainedSize PositiveInteger 0..1 attr The value of this attribute represents the minimum size

**Table B.9: PersistencyDeployment**

5

— AUTOSAR CONFIDENTIAL —

Deployment.

PersistencyDeployment.

handle redundancy. **Tags:**atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Element*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

*Class* **PersistencyDataRequiredComSpec**

*Class PersistencyDeployment* (abstract)

persistency.

maximum

minimum

<span id="page-94-1"></span>redundancy Handling

95 of 113

**Tags:**atp.Status=draft

<span id="page-94-5"></span>[PersistencyRedundancy](#page-100-2)

<span id="page-94-3"></span>[LevelUpdateStrategy](#page-93-1)

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This enumeration provides possible values for the update strategy on element level.

delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=1

[Handling](#page-100-2)

updateStrategy [PersistencyCollection](#page-93-1)

*Literal Description*

[Enum](#page-93-1)

*Subclasses* [PersistencyFileArray,](#page-95-0) [PersistencyKeyValueDatabase](#page-97-3) *Attribute Type Mult. Kind Note*

dataElement [PersistencyData](#page-93-2)

[Element](#page-93-2)

*Attribute Type Mult. Kind Note*

4

<span id="page-95-1"></span>**Table B.10: PersistencyElementLevelUpdateStrategyEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

<span id="page-95-5"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-95-4"></span>fileName String <sup>1</sup> attr This attribute holds filename part of the storage location

<span id="page-95-0"></span>**Table B.11: PersistencyFile**

*Note* This meta-class comes with the ability to define an array of single files that creates the deployment-side

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

counterpart to a PortPrototype typed by a PersistencyFileProxyInterface.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[PersistencyDeployment](#page-94-0)*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

<span id="page-95-3"></span>file [PersistencyFile](#page-95-1) \* aggr This aggregation represents the collection of files

uri UriString <sup>1</sup> attr This attribute holds the storage location for the

**Table B.12: PersistencyFileArray**

— AUTOSAR CONFIDENTIAL —

content of the PersistencyFile.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyFile.

aggregated by the PersistencyFileArray.

PersistencyFileArray, e.g. a directory on the file system.

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

for the PersistencyFile, e.g. file on the file system.

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=PersistencyFileArrays

atp.recommendedPackage=PersistencyFiles

*Element*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

*Class* **PersistencyFile**

**Tags:**

updateStrategy [PersistencyElement](#page-94-2)

[Enum](#page-94-2)

*Class* **PersistencyFileArray**

**Tags:**

96 of 113

atp.Status=draft

atp.Status=draft

<span id="page-95-2"></span>[LevelUpdateStrategy](#page-94-2)

overwrite The update strategy is to overwrite the respective data item. **Tags:**atp.EnumerationLiteralIndex=0

*Class* **PersistencyFileProxy**

updateStrategy [PersistencyElement](#page-94-2)

[Enum](#page-94-2)

files. **Tags:**

*Class* **PersistencyFileProxyInterface**

atp.Status=draft

*Attribute Type Mult. Kind Note*

*[Referrable](#page-103-3)*

encoding BaseTypeEncoding String

maxNumberOf

97 of 113

**Tags:**atp.Status=draft

<span id="page-96-2"></span>[LevelUpdateStrategy](#page-94-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyFileProxyInterfaces

<span id="page-96-1"></span>behavior for accessing the represented file at run-time.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-103-3)*

*Attribute Type Mult. Kind Note*

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-96-5"></span>contentUri UriString <sup>1</sup> attr This attribute represents the URI that identifies the initial

<span id="page-96-4"></span>fileName String <sup>1</sup> attr This attribute holds filename part of the storage location

<span id="page-96-0"></span>**Table B.13: PersistencyFileProxy**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-97-1)*, *PortInterface*,

prefix).

ProxyInterface. **Tags:**atp.Status=draft

<span id="page-96-3"></span>fileProxy [PersistencyFileProxy](#page-96-1) \* aggr This aggregation represents the collection of Persistency

Files PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

**Table B.14: PersistencyFileProxyInterface**

— AUTOSAR CONFIDENTIAL —

content of the PersistencyFile.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyFileProxy.

0..1 attr This attribute supports the definition of an encoding of the

The possible values of this attribute may be partially standardized by AUTOSAR. But it is also possible to extend the set of values in a custom way (provided that the custom values use a notation that ensures the absence of clashes with further extensions of the standardized values, e.g. by using a company-specific

FileProxys in the context of the enclosing PersistencyFile

for the handling of files at run-time in the context of the

Document ID 858: AUTOSAR\_SWS\_Persistency

enclosing PersistencyFileProxyInterface.

corresponding physical files.

for the PersistencyFileProxy, e.g. file on the file system.

required at design time for the enclosing Persistency

of the respective PersistencyInterface as a whole.

0..1 attr This attribute represents a requirement towards the

0..1 attr This attribute can be used to specify the update strategy

\* aggr This aggregation represents the key-value-pairs owned by the enclosing PersistencyKeyValueDatabase

PersistencyKeyValueDatabase / PersistencyFile, e.g. file

Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:**atp.Status=draft

<span id="page-97-0"></span>on the file system.

redundancy of storage.

*Class PersistencyInterface* (abstract)

**Tags:**atp.Status=draft

<span id="page-97-4"></span>[LevelUpdateStrategy](#page-93-1)

*Attribute Type Mult. Kind Note*

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

*Class* **PersistencyKeyValueDatabaseInterface**

atp.Status=draft

*[Referrable](#page-103-3)*

98 of 113

<span id="page-97-1"></span>cases.

<span id="page-97-2"></span>redundancy [PersistencyRedundancy](#page-100-7) [Enum](#page-100-7)

[Enum](#page-93-1)

**Tags:**

<span id="page-97-5"></span>keyValuePair [PersistencyKeyValue](#page-98-1) [Pair](#page-98-1)

> data. **Tags:**

*Class* **PersistencyKeyValueDatabase**

atp.Status=draft

updateStrategy [PersistencyCollection](#page-93-1)

<span id="page-97-6"></span>minimum

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* [PersistencyFileProxyInterface,](#page-96-0) [PersistencyKeyValueDatabaseInterface](#page-97-0)

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-103-3)*

SustainedSize PositiveInteger 0..1 attr The value of this attribute represents the minimum size

<span id="page-97-3"></span>**Table B.15: PersistencyInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key/value data base on deployment level.

atp.recommendedPackage=PersistencyKeyValueDatabases

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyKeyValueDatabaseInterfaces

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable Element*, *[PersistencyDeployment](#page-94-0)*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

uri UriString 0..1 attr This attribute holds the storage location for the

**Table B.16: PersistencyKeyValueDatabase**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

5

— AUTOSAR CONFIDENTIAL —

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-97-1)*, *PortInterface*,

Interface.

\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

value for the value side of the key-value pair.

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyKeyValuePair.

1 ref This reference represents the data type applicable for the

**Tags:**atp.Status=draft

<span id="page-98-0"></span>value of the key-value pair. **Tags:**atp.Status=draft

KeyValueDatabaseInterface. **Tags:**atp.Status=draft

PersistencyDataElement. **Tags:**atp.Status=draft

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value data base in addition to the types already referenced as

4

<span id="page-98-1"></span>**Table B.17: PersistencyKeyValueDatabaseInterface**

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

<span id="page-98-5"></span>initValue ValueSpecification <sup>1</sup> aggr This aggregation represents the ability to define an initial

**Table B.18: PersistencyKeyValuePair**

*Note* This meta-class represents the ability to define a mapping between an array of files on deployment level

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

atp.recommendedPackage=PersistentFileProxyToFileMappings

*Element*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

5

— AUTOSAR CONFIDENTIAL —

[PersistencyFileArray](#page-95-0) 1 ref This reference represents the mapped array of files.

**Tags:**atp.Status=draft

Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Class* **PersistencyKeyValueDatabaseInterface**

dataElement [PersistencyData](#page-93-2)

dataTypeFor

<span id="page-98-3"></span>[Element](#page-93-2)

<span id="page-98-6"></span>Serialization AbstractImplementation DataType

*Class* **PersistencyKeyValuePair**

**Tags:**

updateStrategy [PersistencyElement](#page-94-2)

<span id="page-98-4"></span>[Enum](#page-94-2)

**Tags:**

persistencyFile Array

99 of 113

atp.Status=draft

valueDataType AbstractImplementation DataType

of persistency.

atp.Status=draft

<span id="page-98-2"></span>[LevelUpdateStrategy](#page-94-2)

*Class* **PersistencyPortPrototypeToFileArrayMapping**

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

to a given PortPrototype.

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-103-3)*

*Attribute Type Mult. Kind Note*

4

process [Process](#page-102-0) 1 ref This reference represents the process required as context

**Table B.19: PersistencyPortPrototypeToFileArrayMapping**

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key value

atp.recommendedPackage=PersistentPortPrototypeToKeyValueDatabaseMappings

portPrototype [PortPrototype](#page-101-0) 0..1 iref This reference represents the affected Persistency Port

**Table B.20: PersistencyPortPrototypeToKeyValueDatabaseMapping**

algorithmFamily String <sup>1</sup> attr This attribute identifies the algorithm family that is used to

<span id="page-99-1"></span>length PositiveInteger <sup>1</sup> attr This attribute describes the length of the CRC in the unit

**Table B.21: PersistencyRedundancyCrc**

— AUTOSAR CONFIDENTIAL —

bits.

process [Process](#page-102-0) 1 ref This reference represents the process required for

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:**atp.Status=draft

1 ref This reference represents the mapped key-value storage.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-99-0"></span>context of the mapping. **Tags:**atp.Status=draft

execute the CRC.

Document ID 858: AUTOSAR\_SWS\_Persistency

Prototype

<span id="page-99-2"></span>for the mapping. **Tags:**atp.Status=draft

portPrototype [PortPrototype](#page-101-0) 0..1 iref This reference represents the mapped PortPrototype.

*Class* **PersistencyPortPrototypeToFileArrayMapping**

*Class* **PersistencyPortPrototypeToKeyValueDatabaseMapping**

database used in a persistent storage.

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

**Tags:**

keyValue Storage

100 of 113

atp.Status=draft

[PersistencyKeyValue](#page-97-3)

[Database](#page-97-3)

*Class* **PersistencyRedundancyCrc**

**Tags:**atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-100-2)*

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyEnum**

<span id="page-100-7"></span>level.

*Literal Description*

**Tags:**atp.Status=draft

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-100-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=2

collection level.

collection level.

key-value database.

integrator decisions.

*Class PersistencyRedundancyHandling* (abstract)

**Tags:**atp.Status=draft

[HandlingScopeEnum](#page-100-3)

deployment

*Base ARObject*

<span id="page-100-6"></span>scope [PersistencyRedundancy](#page-100-3)

*Literal Description*

persistency Redundancy HandlingScope Database

<span id="page-100-4"></span>persistency Redundancy HandlingScopeFile

101 of 113

decisions.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-100-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency

redundantPerKey This value represents the requirement that redundancy measures are applied on key level of a

<span id="page-100-2"></span>**Table B.22: PersistencyRedundancyEnum**

**Table B.23: PersistencyRedundancyHandling**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

The redundancy handling shall be applied on file level.

*Note* This meta-class provides values to control the scope of redundancy measures in the persistency

The redundancy handling shall be applied on key-value database level.

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses* [PersistencyRedundancyCrc,](#page-99-0) [PersistencyRedundancyMOutOfN](#page-101-2)

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

**Tags:**atp.Status=draft

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-100-5"></span>**Tags:**atp.EnumerationLiteralIndex=2

The nature of the redundant persistent storage is not further qualified and subject to integrator

The nature of the redundancy used on the persistent storage is not further qualified and subject to

0..1 attr This attribute controls the scope in which the redundancy

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-100-3"></span>handling is applied.

<span id="page-101-2"></span>4

The redundancy handling shall be applied on key level of a key-value database.

**Table B.24: PersistencyRedundancyHandlingScopeEnum**

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-101-4"></span><sup>m</sup> PositiveInteger <sup>1</sup> attr This attribute represents the "M" coordinate in the "M out

<span id="page-101-0"></span>**Table B.25: PersistencyRedundancyMOutOfN**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-103-3)*

Annotation ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

of N" scheme.

PositiveInteger <sup>1</sup> attr This attribute represents the "N" coordinate in the "M out of N" scheme.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

Document ID 858: AUTOSAR\_SWS\_Persistency

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

*Class* **PersistencyRedundancyMOutOfN**

access to the data. **Tags:**atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-100-2)*

*Class PortPrototype* (abstract)

existence of ports.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

Annotation ModePortAnnotation \* aggr Annotations on this mode port.

Annotation NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

Props PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

5

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mult. Kind Note*

<span id="page-101-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

persistency Redundancy HandlingScopeKey

<span id="page-101-3"></span>n

clientServer

delegatedPort

ioHwAbstraction Server Annotation

modePort

nvDataPort

parameterPort

portPrototype

senderReceiver

102 of 113

Annotation DelegatedPort

Annotation ParameterPort

Annotation SenderReceiver

Annotation

Annotation

Annotation

Annotation

IoHwAbstractionServer

design-time representation for the Process that owns the

4

**Table B.26: PortPrototype**

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

Client DeterministicClient 0..1 ref This reference adds further execution characteristics for

executable [Executable](#page-92-0) 0..1 ref Reference to executable that is executed in the process.

Path UriString 0..1 attr This attribute defines the destination file to which the

ProcessDesc String 0..1 attr This attribute can be used to describe the logTrace

RestartAttempts PositiveInteger 0..1 attr This attribute defines how often a process shall be

preMapping Boolean 0..1 attr This attribute describes whether the executable is

5

— AUTOSAR CONFIDENTIAL —

ProcessId String 0..1 attr This attribute identifies the process in the log and trace

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-103-3)*, *UploadablePackageElement*

reference.

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

logging information is passed.

provided by the process.

message (ApplicationId).

restarted if the start fails.

preloaded into the memory.

**Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

existing, start once

</nowiki>

more detail.

0..1 attr This attribute allows to set the initial log reporting level for a logTraceProcessId (ApplicationId).

\* attr This attribute defines the destination of log messages

ProcessId that is used in the log and trace message in

<nowiki>numberOfRestartAttempts = "0" OR Attribute not

Document ID 858: AUTOSAR\_SWS\_Persistency

numberOfRestartAttempts = "1", start a second time

Annotation TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Note* This meta-class provides information required to execute the referenced executable.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.ManifestKind=ExecutionManifest

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=Processes

*Class PortPrototype* (abstract)

<span id="page-102-0"></span>**Tags:**

atp.Status=draft

*Class* **Process**

triggerPort

deterministic

logTraceDefault

logTraceFile

logTraceLog

logTrace

logTrace

numberOf

processState

103 of 113

LogLevel LogTraceDefaultLog

Mode LogTraceLogMode Enum

Machine ModeDeclarationGroup Prototype

LevelEnum

4

<span id="page-103-1"></span>**Table B.27: Process**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

<span id="page-103-3"></span>**Table B.28: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, *NetworkConfiguration*, NmNetworkHandle, PduActivation RoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnection

**Tags:**

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

composed of several shortNameFragments.

Bundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-103-0"></span>shortName Identifier <sup>1</sup> attr This specifies an identifying shortName for the object. It

<span id="page-103-2"></span>**Table B.29: Referrable**

5

— AUTOSAR CONFIDENTIAL —

Fragment ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-101-0)*, *[Referrable](#page-103-3)*

Interface PortInterface <sup>1</sup> tref The interface that this port requires.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Component port requiring a certain port interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

**Stereotypes:** isOfType

needs to be unique within its context and is intended for humans but even more for technical reference.

Document ID 858: AUTOSAR\_SWS\_Persistency

*Class* **Process**

StartupConfig StateDependentStartup Config

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

stateDependent

required

shortName

104 of 113

*Class* **SoftwareCluster**

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Splitkey=containedARElement

considered in the context of a SoftwareCluster.

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

atp.Splitkey=containedPackageElement

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

0..1 ref This reference represents the definition of the diagnostic

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

a license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

Document ID 858: AUTOSAR\_SWS\_Persistency

4

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

ARElement ARElement \* ref This reference represents the collection of model

Element FibexElement \* ref This allows for referencing FibexElements that need to be

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the the full text of

5

— AUTOSAR CONFIDENTIAL —

**Tags:**

**Tags:**

[Process](#page-102-0) \* ref This reference represent the processes contained in the

Cluster.

**Tags:**

atp.Status=draft

**Tags:**atp.Status=draft

respective license. **Tags:**atp.Status=draft

atp.Status=draft

atp.Status=draft

enclosing SoftwareCluster. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=diagnosticAddress

**Tags:**atp.Status=draft

shall contain all software and configuration for a given purpose.

atp.ManifestKind=SoftwareDistribution

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SoftwareClusters

*Element*, *[Referrable](#page-103-3)*, *SoftwareActivationDependency*

*Class* **SoftwareCluster**

contained

containedFibex

contained Package Element

contained Process

diagnostic

diagnostic

105 of 113

Address SoftwareCluster

Extract DiagnosticContribution Set

**Tags:**

atp.Status=draft

UploadablePackage

DiagnosticAddress

Element

\* ref This reference identifies AdaptiveModuleInstantiations

atp.Splitkey=moduleInstantiation

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

**Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=subSoftwareCluster

may be specific for a given country.

1 attr This attribute can be used to describe a version

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

only able to update but not for initial installation.

Document ID 858: AUTOSAR\_SWS\_Persistency

1 attr This attribute governs the action to be taken after the installation of the SoftwareCluster completed.

PositiveInteger <sup>1</sup> attr This size represents the size of the compressed Software Package.

**Tags:**

[SoftwareCluster](#page-103-2) \* ref This reference is used to identify the sub-Software

**Tags:**

atp.Status=draft

AUTOSAR vendor list.

vendor's signature. **Tags:**atp.Status=draft

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

Clusters of an "umbrella" SoftwareCluster.

4

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

<span id="page-105-1"></span>**Table B.30: SoftwareCluster**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::UploadableSoftwarePackage

atp.ManifestKind=SoftwareDistribution

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

isDeltaPackage Boolean <sup>1</sup> attr This attribute denotes whether the SoftwarePackage is

5

— AUTOSAR CONFIDENTIAL —

vendorId PositiveInteger <sup>1</sup> attr Vendor ID of this Implementation according to the

*Class* **SoftwareCluster**

Instantiation AdaptiveModule

Instantiation

module

subSoftware Cluster

vendor

Signature CryptoService

<span id="page-105-0"></span>version [StrongRevisionLabel](#page-106-0) [String](#page-106-0)

*Class* **SoftwarePackage**

**Tags:**

actionType SoftwarePackageAction TypeEnum

activationAction SoftwarePackage

compressed Software PackageSize

106 of 113

atp.Status=draft

*Element*, *[Referrable](#page-103-3)*

ActivationActionEnum

Certificate

4

packagerId PositiveInteger <sup>1</sup> attr This attribute identifies Id of the organization that provides

Reboot Boolean <sup>1</sup> attr Reboot the platform after the verification of the activated

preActivate ModeDeclaration \* iref The referenced function group states shall be established

Reboot Boolean <sup>1</sup> attr Reboot the platform before the switch to the activated

softwareCluster [SoftwareCluster](#page-103-2) 1 ref This reference identifies the SoftwareCluster that belongs

verify ModeDeclaration \* iref The referenced function group states shall be established

<span id="page-106-0"></span>**Table B.31: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an engineering object. It represents a pattern

**Table B.32: StrongRevisionLabelString**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

MinorVersion, PatchVersion, and BuildVersion.

xml.xsd.pattern=[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+

Legal patterns are for example: 4.0.0.3456 4.0.0.1234565

RevisionLabelString <sup>1</sup> attr This attribute identifies the maximum supported version of

RevisionLabelString <sup>1</sup> attr This attribute identifies the minimum supported version of

software.

software.

PositiveInteger <sup>1</sup> attr This attribute gives an indication about the storage that

which requires four integer numbers separated by a dot, representing from left to right MajorVersion,

packager's signature. **Tags:**atp.Status=draft

activated software. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

has to be available on the target.

the UCM for this SoftwarePackage.

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

for the switch between the already installed and the

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

ARElements cannot aggregate each other.

for the verification of the activated software.

Document ID 858: AUTOSAR\_SWS\_Persistency

1 ref This reference identifies the certificate that represents the

*Class* **SoftwarePackage**

Signature CryptoService

Certificate

*Primitive* **StrongRevisionLabelString**

**Tags:**

atp.Status=draft

xml.xsd.type=string

maximum SupportedUcm Version

minimum SupportedUcm Version

packager

postVerification

preActivation

uncompressed SoftwareCluster

Size

<span id="page-107-0"></span>**C History of Specification Items**

**AUTOSAR Release 17-03**

<span id="page-107-2"></span>**C.1.1 Added Traceables in 17-03**

<span id="page-107-3"></span>**C.1.2 Changed Traceables in 17-03**

<span id="page-107-4"></span>**C.1.3 Deleted Traceables in 17-03**

none

none

108 of 113

specification items do not appear as hyperlinks in the document.

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-107-1"></span>**C.1 Specification Item History of this document according to**

[\[SWS\\_PER\\_00002\]](#page-39-4) [SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00010] [SWS\_PER\_00011] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-44-2) [\[SWS\\_PER\\_00043\]](#page-44-3) [SWS\_PER\_00044] [SWS\_PER\_00045] [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [SWS\_PER\_00051] [\[SWS\\_PER\\_00052\]](#page-39-5) [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075] [SWS\_PER\_00076] [SWS\_PER\_00077] [SWS\_PER\_00078]

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-108-0"></span>**C.2 Specification Item History of this document according to**

[SWS\_PER\_00008] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [SWS\_PER\_00109] [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [SWS\_PER\_00117] [SWS\_PER\_00118] [\[SWS\\_PER\\_00119\]](#page-72-2) [SWS\_PER\_00120] [SWS\_PER\_00121] [\[SWS\\_PER\\_00122\]](#page-73-3) [SWS\_PER\_00123] [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154] [SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157] [SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00200] [SWS\_PER\_00201] [\[SWS\\_PER\\_00210\]](#page-28-2) [\[SWS\\_PER\\_00211\]](#page-28-3) [SWS\_PER\_00220] [\[SWS\\_PER\\_00221\]](#page-28-4) [\[SWS\\_PER\\_00222\]](#page-28-6) [SWS\_PER\_00500]

[SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00010] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-44-2) [\[SWS\\_PER\\_00043\]](#page-44-3) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076]

[SWS\_PER\_00011] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00045] [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075]

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

**AUTOSAR Release 17-10**

<span id="page-108-1"></span>**C.2.1 Added Traceables in 17-10**

<span id="page-108-2"></span>**C.2.2 Changed Traceables in 17-10**

<span id="page-108-3"></span>**C.2.3 Deleted Traceables in 17-10**

[SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-109-0"></span>**C.3 Specification Item History of this document according to**

[SWS\_PER\_00080] [\[SWS\\_PER\\_00146\]](#page-65-2) [\[SWS\\_PER\\_00147\]](#page-65-3) [SWS\_PER\_00148] [\[SWS\\_PER\\_00162\]](#page-66-2) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [\[SWS\\_PER\\_00180\]](#page-61-2) [\[SWS\\_PER\\_00181\]](#page-62-3) [\[SWS\\_PER\\_00182\]](#page-62-4) [SWS\_PER\_00250] [\[SWS\\_PER\\_00251\]](#page-31-0) [\[SWS\\_PER\\_00252\]](#page-32-2) [\[SWS\\_PER\\_00253\]](#page-32-3) [\[SWS\\_PER\\_00254\]](#page-33-1) [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [\[SWS\\_PER\\_00265\]](#page-33-2) [\[SWS\\_PER\\_00266\]](#page-33-3) [\[SWS\\_PER\\_00267\]](#page-33-4) [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [\[SWS\\_PER\\_00275\]](#page-35-1) [SWS\_PER\_00276] [\[SWS\\_PER\\_00277\]](#page-35-2) [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [\[SWS\\_PER\\_00281\]](#page-36-1) [SWS\_PER\_00282] [\[SWS\\_PER\\_00283\]](#page-36-2) [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [\[SWS\\_PER\\_00302\]](#page-37-3)

[SWS\_PER\_00004] [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00201]

[SWS\_PER\_00003] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00008] [SWS\_PER\_00010] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00109] [SWS\_PER\_00117] [SWS\_PER\_00118] [SWS\_PER\_00120] [SWS\_PER\_00121] [SWS\_PER\_00123] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154]

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00303\]](#page-37-4) [\[SWS\\_PER\\_00304\]](#page-37-5) [SWS\_PER\_UNUSED]

[SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157]

**AUTOSAR Release 18-03**

<span id="page-109-1"></span>**C.3.1 Added Traceables in 18-03**

<span id="page-109-2"></span>**C.3.2 Changed Traceables in 18-03**

[SWS\_PER\_00220] [SWS\_PER\_00500]

<span id="page-109-3"></span>**C.3.3 Deleted Traceables in 18-03**

<span id="page-110-0"></span>**C.4 Specification Item History of this document according to**

[\[SWS\\_PER\\_00309\]](#page-27-1) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-88-3) [\[SWS\\_PER\\_00317\]](#page-28-5) [\[SWS\\_PER\\_00318\]](#page-29-2) [\[SWS\\_PER\\_00319\]](#page-29-3) [\[SWS\\_PER\\_00320\]](#page-37-6) [\[SWS\\_PER\\_00321\]](#page-38-0) [\[SWS\\_PER\\_00331\]](#page-41-3) [\[SWS\\_PER\\_00339\]](#page-42-3) [\[SWS\\_PER\\_00341\]](#page-62-5) [\[SWS\\_PER\\_00342\]](#page-70-3)

[\[SWS\\_PER\\_00147\]](#page-65-3) [\[SWS\\_PER\\_00180\]](#page-61-2) [\[SWS\\_PER\\_00181\]](#page-62-3) [\[SWS\\_PER\\_00182\]](#page-62-4)

[SWS\_PER\_00004] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-44-2) [\[SWS\\_PER\\_00043\]](#page-44-3) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [\[SWS\\_PER\\_00052\]](#page-39-5) [SWS\_PER\_00080] [\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00146\]](#page-65-2) [SWS\_PER\_00148] [SWS\_PER\_00160] [SWS\_PER\_00161] [\[SWS\\_PER\\_00162\]](#page-66-2) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00200] [SWS\_PER\_00201] [SWS\_PER\_00220] [SWS\_PER\_00250]

<span id="page-110-4"></span>**C.5 Specification Item History of this document according to**

[\[SWS\\_PER\\_00340\]](#page-53-3) [\[SWS\\_PER\\_00349\]](#page-88-4) [\[SWS\\_PER\\_00353\]](#page-89-6) [\[SWS\\_PER\\_00354\]](#page-87-5) [\[SWS\\_PER\\_00359\]](#page-81-4) [\[SWS\\_PER\\_00362\]](#page-77-4) [\[SWS\\_PER\\_00366\]](#page-61-3) [\[SWS\\_PER\\_00378\]](#page-30-0)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

**AUTOSAR Release 18-10**

<span id="page-110-1"></span>**C.4.1 Added Traceables in 18-10**

[\[SWS\\_PER\\_00343\]](#page-73-5) [\[SWS\\_PER\\_NA\]](#page-90-3)

<span id="page-110-2"></span>**C.4.2 Changed Traceables in 18-10**

[\[SWS\\_PER\\_00210\]](#page-28-2) [\[SWS\\_PER\\_00211\]](#page-28-3)

<span id="page-110-3"></span>**C.4.3 Deleted Traceables in 18-10**

[SWS\_PER\_00500] [SWS\_PER\_UNUSED]

**AUTOSAR Release 19-03**

<span id="page-110-5"></span>**C.5.1 Added Traceables in 19-03**

[\[SWS\\_PER\\_00379\]](#page-30-1) [\[SWS\\_PER\\_00380\]](#page-31-1) [\[SWS\\_PER\\_00381\]](#page-31-2) [\[SWS\\_PER\\_00382\]](#page-32-4) [\[SWS\\_PER\\_00383\]](#page-32-5) [\[SWS\\_PER\\_00384\]](#page-33-5) [\[SWS\\_PER\\_00385\]](#page-33-6) [\[SWS\\_PER\\_00386\]](#page-34-2) [\[SWS\\_PER\\_00387\]](#page-34-3) [\[SWS\\_PER\\_00388\]](#page-34-4) [\[SWS\\_PER\\_00389\]](#page-34-5) [\[SWS\\_PER\\_00390\]](#page-34-6) [\[SWS\\_PER\\_00391\]](#page-35-3) [\[SWS\\_PER\\_00392\]](#page-35-4) [\[SWS\\_PER\\_00393\]](#page-35-5) [\[SWS\\_PER\\_00394\]](#page-35-6) [\[SWS\\_PER\\_00395\]](#page-36-3) [\[SWS\\_PER\\_00396\]](#page-36-4) [\[SWS\\_PER\\_00397\]](#page-37-7) [SWS\_PER\_CONSTR\_- 00001] [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-30-2) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-33-7) [\[SWS\\_PER\\_-](#page-34-7)

[\[SWS\\_PER\\_00251\]](#page-31-0) [\[SWS\\_PER\\_00252\]](#page-32-2) [\[SWS\\_PER\\_00253\]](#page-32-3) [\[SWS\\_PER\\_00254\]](#page-33-1) [\[SWS\\_PER\\_00265\]](#page-33-2) [\[SWS\\_PER\\_00266\]](#page-33-3) [\[SWS\\_PER\\_00267\]](#page-33-4) [\[SWS\\_PER\\_00275\]](#page-35-1) [\[SWS\\_PER\\_00277\]](#page-35-2) [\[SWS\\_PER\\_00281\]](#page-36-1) [\[SWS\\_PER\\_00283\]](#page-36-2) [\[SWS\\_PER\\_00304\]](#page-37-5)

[SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [SWS\_PER\_00276] [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [SWS\_PER\_00282] [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300]

<span id="page-111-2"></span>**C.6 Specification Item History of this document according to**

[\[SWS\\_PER\\_00042\]](#page-44-2) [\[SWS\\_PER\\_00043\]](#page-44-3) [\[SWS\\_PER\\_00046\]](#page-45-2) [\[SWS\\_PER\\_00047\]](#page-46-2) [\[SWS\\_PER\\_00048\]](#page-46-3) [\[SWS\\_PER\\_00049\]](#page-47-2) [\[SWS\\_PER\\_00050\]](#page-43-4) [\[SWS\\_PER\\_00052\]](#page-39-5) [\[SWS\\_PER\\_00106\]](#page-67-1) [\[SWS\\_PER\\_00107\]](#page-68-2) [\[SWS\\_PER\\_00108\]](#page-68-3) [\[SWS\\_PER\\_00110\]](#page-55-3) [\[SWS\\_PER\\_00111\]](#page-55-4) [\[SWS\\_PER\\_00112\]](#page-56-2) [\[SWS\\_PER\\_00113\]](#page-58-2) [\[SWS\\_PER\\_00114\]](#page-59-1) [\[SWS\\_PER\\_00115\]](#page-60-1) [\[SWS\\_PER\\_00116\]](#page-49-3) [\[SWS\\_PER\\_00119\]](#page-72-2) [\[SWS\\_PER\\_00122\]](#page-73-3) [\[SWS\\_PER\\_00124\]](#page-74-3) [\[SWS\\_PER\\_00125\]](#page-74-2) [\[SWS\\_PER\\_00126\]](#page-75-0) [\[SWS\\_PER\\_00127\]](#page-52-3) [\[SWS\\_PER\\_00128\]](#page-52-4) [\[SWS\\_PER\\_00140\]](#page-69-3) [\[SWS\\_PER\\_00141\]](#page-70-2) [\[SWS\\_PER\\_00142\]](#page-69-4) [\[SWS\\_PER\\_00143\]](#page-69-5) [\[SWS\\_PER\\_00144\]](#page-51-3) [\[SWS\\_PER\\_00145\]](#page-51-4) [\[SWS\\_PER\\_00146\]](#page-65-2) [\[SWS\\_PER\\_00162\]](#page-66-2) [\[SWS\\_PER\\_00163\]](#page-66-3) [\[SWS\\_PER\\_00164\]](#page-67-2) [\[SWS\\_PER\\_00165\]](#page-72-3) [\[SWS\\_PER\\_00166\]](#page-73-4) [\[SWS\\_PER\\_00167\]](#page-71-2) [\[SWS\\_PER\\_00168\]](#page-71-3) [\[SWS\\_PER\\_00313\]](#page-89-3) [\[SWS\\_PER\\_00314\]](#page-89-4) [\[SWS\\_PER\\_00315\]](#page-89-5) [\[SWS\\_PER\\_00322\]](#page-42-1) [\[SWS\\_PER\\_00323\]](#page-43-2) [\[SWS\\_PER\\_00324\]](#page-42-2) [\[SWS\\_PER\\_00325\]](#page-43-3) [\[SWS\\_PER\\_00326\]](#page-53-2) [\[SWS\\_PER\\_00327\]](#page-54-1) [\[SWS\\_PER\\_00328\]](#page-54-3) [\[SWS\\_PER\\_00329\]](#page-54-2) [\[SWS\\_PER\\_00330\]](#page-55-5) [\[SWS\\_PER\\_00332\]](#page-45-3)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[CONSTR\\_00004\]](#page-34-7)

[SWS\_PER\_00301]

112 of 113

<span id="page-111-0"></span>**C.5.2 Changed Traceables in 19-03**

<span id="page-111-1"></span>**C.5.3 Deleted Traceables in 19-03**

**AUTOSAR Release 19-11**

<span id="page-111-3"></span>**C.6.1 Added Traceables in 19-11**

[\[SWS\\_PER\\_00333\]](#page-40-2) [\[SWS\\_PER\\_00334\]](#page-40-3) [\[SWS\\_PER\\_00335\]](#page-49-4) [\[SWS\\_PER\\_00336\]](#page-50-2) [\[SWS\\_PER\\_00337\]](#page-56-3) [\[SWS\\_PER\\_00338\]](#page-57-1) [\[SWS\\_PER\\_00344\]](#page-63-1) [\[SWS\\_PER\\_00345\]](#page-64-2) [\[SWS\\_PER\\_00346\]](#page-63-2) [\[SWS\\_PER\\_00347\]](#page-64-3) [\[SWS\\_PER\\_00348\]](#page-64-4) [\[SWS\\_PER\\_00350\]](#page-90-4) [\[SWS\\_PER\\_00351\]](#page-87-3) [\[SWS\\_PER\\_00352\]](#page-87-4) [\[SWS\\_PER\\_00355\]](#page-88-2) [\[SWS\\_PER\\_00356\]](#page-76-4) [\[SWS\\_PER\\_00357\]](#page-76-3) [\[SWS\\_PER\\_00358\]](#page-77-3) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-84-3) [\[SWS\\_PER\\_00363\]](#page-80-1) [\[SWS\\_PER\\_00364\]](#page-80-2) [\[SWS\\_PER\\_00365\]](#page-47-3) [\[SWS\\_PER\\_00367\]](#page-78-1) [\[SWS\\_PER\\_00368\]](#page-79-2) [\[SWS\\_PER\\_00369\]](#page-78-2) [\[SWS\\_PER\\_00370\]](#page-79-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-82-2) [\[SWS\\_PER\\_00373\]](#page-82-4) [\[SWS\\_PER\\_00374\]](#page-83-2) [\[SWS\\_PER\\_00375\]](#page-58-3) [\[SWS\\_PER\\_00376\]](#page-59-2) [\[SWS\\_PER\\_00377\]](#page-60-2) [\[SWS\\_PER\\_00398\]](#page-79-4) [\[SWS\\_PER\\_00399\]](#page-83-1) [\[SWS\\_PER\\_00400\]](#page-84-4) [\[SWS\\_PER\\_00401\]](#page-85-0) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-81-3) [\[SWS\\_PER\\_00404\]](#page-63-3) [\[SWS\\_PER\\_00405\]](#page-41-2) [\[SWS\\_PER\\_00406\]](#page-50-3) [\[SWS\\_PER\\_00407\]](#page-58-4)

[\[SWS\\_PER\\_00303\]](#page-37-4) [\[SWS\\_PER\\_00317\]](#page-28-5) [\[SWS\\_PER\\_00318\]](#page-29-2) [\[SWS\\_PER\\_00319\]](#page-29-3)

— AUTOSAR CONFIDENTIAL —

Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00408\]](#page-26-2) [\[SWS\\_PER\\_00409\]](#page-26-3) [\[SWS\\_PER\\_00410\]](#page-27-2)

<span id="page-112-0"></span>**C.6.2 Changed Traceables in 19-11**

<span id="page-112-1"></span>**C.6.3 Deleted Traceables in 19-11**

[SWS\_PER\_CONSTR\_00001]