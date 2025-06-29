• Replaced POSIX based file access API and improved error handling and

redundancy by hashes using Crypto

• Added information to application about safety related problems • Improved installation/update and

• Introduced reset and restore of

• Improved compliance with general

• Changed Document Status from

• Improved naming of classes /

• Reworked installation/update • Support for parallel execution in

• Cleaned up usage of ara::core

• Improved naming and consistency of classes / methods / functions /

• Introduced storage statistics

AUTOSAR concepts

Final to published

methods / functions

multiple threads

concepts

1 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

symmetry of other APIs • Full support for encryption and

**Document Title** Specification of Persistency

**Document Change History**

API

redundancy

storages

constants

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

• Introduction of ara::core types and switch to exceptionless API • Rework of redundancy approach • Support for resource limitation

• Improvements and harmonization of KeyValueStorage and FileProxy API

• Installation / update of persistent

• Introduction of AUTOSAR model

• Rework of FileProxy / Stream API

• Data types supported by KeyValueStorage API

• Security added • Redundancy added

• Initial release

2 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

data

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction and Functional Overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related Documentation](#page-10-0) 11

[4 Constraints and Assumptions](#page-11-0) 12

[5 Dependencies to Other Functional Clusters](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional Specification](#page-22-0) 23

[8 API Specification](#page-44-0) 45

4 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[8.1 ara::core Types](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45

[7.1 The Architecture of Persistency](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Persistency in the Manifest](#page-22-2) . . . . . . . . . . . . . . . . . . . 23 [7.1.2 Key-Value Storages in the Manifest](#page-23-0) . . . . . . . . . . . . . . 24 [7.1.3 File Storages in the Manifest](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [7.2 Functional Cluster Lifecycle](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 Initialization and Shutdown of Persistency](#page-25-1) . . . . . . . . . . . 26 [7.3 Parallel Access to Persistent Data](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [7.4 Security Concepts](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5 Redundancy Concepts](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5.1 Redundancy Types](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.6 Installation and Update of Persistent Data](#page-33-0) . . . . . . . . . . . . . . . . 34 [7.6.1 Installation of Persistent Data](#page-35-0) . . . . . . . . . . . . . . . . . . 36 [7.6.1.1 Installation of Key-Value Storage](#page-35-1) . . . . . . . . . . . 36 [7.6.1.2 Installation of File Storage](#page-36-0) . . . . . . . . . . . . . . . 37 [7.6.2 Update of Persistent Data](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [7.6.2.1 Update of Key-Value Storage](#page-38-0) . . . . . . . . . . . . . 39 [7.6.2.2 Update of File Storage](#page-39-0) . . . . . . . . . . . . . . . . . 40 [7.6.3 Finalization of Persistent Data after Successful Update](#page-40-0) . . . 41 [7.6.4 Roll-Back of Persistent Data after Failed Update](#page-40-1) . . . . . . . 41 [7.6.5 Removal of Persistent Data](#page-40-2) . . . . . . . . . . . . . . . . . . . 41 [7.7 Resource Management Concepts](#page-41-0) . . . . . . . . . . . . . . . . . . . . . 42 [7.8 Supported Data Types in Key-Value Storages](#page-42-0) . . . . . . . . . . . . . . 43 [7.9 Access to Additional Information about Files](#page-43-0) . . . . . . . . . . . . . . . 44

[5.1 Protocol Layer Dependencies](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input Documents & Related Standards and Norms](#page-10-1) . . . . . . . . . . . 11 [3.2 Further Applicable Specifications](#page-10-2) . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Constraints on Configuration](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Direct Access to Storage Hardware](#page-11-3) . . . . . . . . . . . . . . . . . . . . 12

[8.2 Key-Value Storage](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.1 OpenKeyValueStorage](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 [8.2.2 RecoverKeyValueStorage](#page-46-0) . . . . . . . . . . . . . . . . . . . . 47 [8.2.3 ResetKeyValueStorage](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [8.2.4 GetCurrentKeyValueStorageSize](#page-47-1) . . . . . . . . . . . . . . . . 48 [8.2.5 KeyValueStorage Class](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.2.5.1 KeyValueStorage::KeyValueStorage](#page-49-0) . . . . . . . . . 50 [8.2.5.2 KeyValueStorage::operator=](#page-49-1) . . . . . . . . . . . . . . 50 [8.2.5.3 KeyValueStorage::~KeyValueStorage](#page-50-0) . . . . . . . . . 51 [8.2.5.4 KeyValueStorage::GetAllKeys](#page-50-1) . . . . . . . . . . . . . 51 [8.2.5.5 KeyValueStorage::KeyExists](#page-51-0) . . . . . . . . . . . . . . 52 [8.2.5.6 KeyValueStorage::GetValue](#page-52-0) . . . . . . . . . . . . . . 53 [8.2.5.7 KeyValueStorage::SetValue](#page-53-0) . . . . . . . . . . . . . . 54 [8.2.5.8 KeyValueStorage::RemoveKey](#page-53-1) . . . . . . . . . . . . 54 [8.2.5.9 KeyValueStorage::RecoverKey](#page-54-0) . . . . . . . . . . . . 55 [8.2.5.10 KeyValueStorage::ResetKey](#page-55-0) . . . . . . . . . . . . . . 56 [8.2.5.11 KeyValueStorage::RemoveAllKeys](#page-56-0) . . . . . . . . . . 57 [8.2.5.12 KeyValueStorage::SyncToStorage](#page-57-0) . . . . . . . . . . 58 [8.2.5.13 KeyValueStorage::DiscardPendingChanges](#page-57-1) . . . . . 58

[8.3 File Storage](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.1 OpenFileStorage](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [8.3.2 RecoverAllFiles](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.3 ResetAllFiles](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.4 GetCurrentFileStorageSize](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [8.3.5 OpenMode](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.6 operator| for FileStorage::OpenMode](#page-63-0) . . . . . . . . . . . . . 64 [8.3.7 operator|= for FileStorage::OpenMode](#page-63-1) . . . . . . . . . . . . . 64 [8.3.8 FileCreationState](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.9 FileModificationState](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.10 FileInfo](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.10.1 FileInfo.creationTime](#page-65-1) . . . . . . . . . . . . . . . . . . 66 [8.3.10.2 FileInfo.modificationTime](#page-66-0) . . . . . . . . . . . . . . . 67 [8.3.10.3 FileInfo.accessTime](#page-66-1) . . . . . . . . . . . . . . . . . . 67 [8.3.10.4 FileInfo.fileCreationState](#page-66-2) . . . . . . . . . . . . . . . . 67 [8.3.10.5 FileInfo.fileModificationState](#page-67-0) . . . . . . . . . . . . . . 68 [8.3.11 FileStorage Class](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.11.1 FileStorage::FileStorage](#page-67-2) . . . . . . . . . . . . . . . . 68 [8.3.11.2 FileStorage::operator=](#page-68-0) . . . . . . . . . . . . . . . . . 69 [8.3.11.3 FileStorage::~FileStorage](#page-69-0) . . . . . . . . . . . . . . . 70 [8.3.11.4 FileStorage::GetAllFileNames](#page-69-1) . . . . . . . . . . . . . 70 [8.3.11.5 FileStorage::DeleteFile](#page-70-0) . . . . . . . . . . . . . . . . . 71 [8.3.11.6 FileStorage::FileExists](#page-70-1) . . . . . . . . . . . . . . . . . 71 [8.3.11.7 FileStorage::RecoverFile](#page-71-0) . . . . . . . . . . . . . . . . 72 [8.3.11.8 FileStorage::ResetFile](#page-72-0) . . . . . . . . . . . . . . . . . 73 [8.3.11.9 FileStorage::GetCurrentFileSize](#page-73-0) . . . . . . . . . . . . 74 [8.3.11.10 FileStorage::GetFileInfo](#page-73-1) . . . . . . . . . . . . . . . . 74

[8.3.11.11 FileStorage::OpenFileReadWrite](#page-74-0) . . . . . . . . . . . 75 [8.3.11.12 FileStorage::OpenFileReadOnly](#page-77-0) . . . . . . . . . . . 78 [8.3.11.13 FileStorage::OpenFileWriteOnly](#page-80-0) . . . . . . . . . . . . 81 [8.3.12 Origin](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.13 ReadAccessor Class](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.13.1 ReadAccessor::ReadAccessor](#page-84-0) . . . . . . . . . . . . 85 [8.3.13.2 ReadAccessor::operator=](#page-84-1) . . . . . . . . . . . . . . . 85 [8.3.13.3 ReadAccessor::~ReadAccessor](#page-85-0) . . . . . . . . . . . 86 [8.3.13.4 ReadAccessor::PeekChar](#page-85-1) . . . . . . . . . . . . . . . 86 [8.3.13.5 ReadAccessor::PeekByte](#page-86-0) . . . . . . . . . . . . . . . 87 [8.3.13.6 ReadAccessor::GetChar](#page-87-0) . . . . . . . . . . . . . . . . 88 [8.3.13.7 ReadAccessor::GetByte](#page-87-1) . . . . . . . . . . . . . . . . 88 [8.3.13.8 ReadAccessor::ReadText](#page-88-0) . . . . . . . . . . . . . . . 89 [8.3.13.9 ReadAccessor::ReadBinary](#page-89-0) . . . . . . . . . . . . . . 90 [8.3.13.10 ReadAccessor::ReadLine](#page-91-0) . . . . . . . . . . . . . . . 92 [8.3.13.11 ReadAccessor::GetSize](#page-92-0) . . . . . . . . . . . . . . . . 93 [8.3.13.12 ReadAccessor::GetPosition](#page-92-1) . . . . . . . . . . . . . . 93 [8.3.13.13 ReadAccessor::SetPosition](#page-92-2) . . . . . . . . . . . . . . 93 [8.3.13.14 ReadAccessor::MovePosition](#page-93-0) . . . . . . . . . . . . . 94 [8.3.13.15 ReadAccessor::IsEof](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [8.3.14 ReadWriteAccessor Class](#page-94-1) . . . . . . . . . . . . . . . . . . . 95 [8.3.14.1 ReadWriteAccessor::SyncToFile](#page-95-0) . . . . . . . . . . . 96 [8.3.14.2 ReadWriteAccessor::SetFileSize](#page-95-1) . . . . . . . . . . . 96 [8.3.14.3 ReadWriteAccessor::WriteText](#page-96-0) . . . . . . . . . . . . 97 [8.3.14.4 ReadWriteAccessor::WriteBinary](#page-97-0) . . . . . . . . . . . 98 [8.3.14.5 ReadWriteAccessor::operator<<](#page-98-0) . . . . . . . . . . . 99

[8.4 Update and Removal of Persistent Data](#page-99-0) . . . . . . . . . . . . . . . . . 100 [8.4.1 RegisterApplicationDataUpdateCallback](#page-99-1) . . . . . . . . . . . 100 [8.4.2 UpdatePersistency](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.4.3 ResetPersistency](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.5 Redundancy Handling](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.5.1 RecoveryReportKind](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . 103 [8.5.2 RegisterRecoveryReportCallback](#page-103-0) . . . . . . . . . . . . . . . 104 [8.6 Handle Classes](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [8.6.1 SharedHandle Class](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . 106 [8.6.1.1 SharedHandle::SharedHandle](#page-105-2) . . . . . . . . . . . . . 106 [8.6.1.2 SharedHandle::operator=](#page-106-0) . . . . . . . . . . . . . . . 107 [8.6.1.3 SharedHandle::operator bool](#page-107-0) . . . . . . . . . . . . . 108 [8.6.1.4 SharedHandle::Operator->](#page-107-1) . . . . . . . . . . . . . . . 108 [8.6.1.5 SharedHandle::Operator\\*](#page-108-0) . . . . . . . . . . . . . . . 109 [8.6.2 UniqueHandle Class](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . 110 [8.6.2.1 UniqueHandle::UniqueHandle](#page-109-1) . . . . . . . . . . . . . 110 [8.6.2.2 UniqueHandle::operator=](#page-110-0) . . . . . . . . . . . . . . . 111 [8.6.2.3 UniqueHandle::operator bool](#page-111-0) . . . . . . . . . . . . . 112 [8.6.2.4 UniqueHandle::Operator->](#page-111-1) . . . . . . . . . . . . . . . 112 [8.6.2.5 UniqueHandle::Operator\\*](#page-112-0) . . . . . . . . . . . . . . . 113

[8.7 Errors](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.7.1 PerErrc](#page-114-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.7.2 GetPerDomain](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.7.3 MakeErrorCode](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.7.4 PerException Class](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . 117 [8.7.4.1 PerException::PerException](#page-116-1) . . . . . . . . . . . . . . 117 [8.7.5 PerErrorDomain Class](#page-116-2) . . . . . . . . . . . . . . . . . . . . . . 117 [8.7.5.1 PerErrorDomain::Errc](#page-117-0) . . . . . . . . . . . . . . . . . 118 [8.7.5.2 PerErrorDomain::Exception](#page-117-1) . . . . . . . . . . . . . . 118 [8.7.5.3 PerErrorDomain::PerErrorDomain](#page-118-0) . . . . . . . . . . . 119 [8.7.5.4 PerErrorDomain::Name](#page-118-1) . . . . . . . . . . . . . . . . 119 [8.7.5.5 PerErrorDomain::Message](#page-118-2) . . . . . . . . . . . . . . . 119 [8.7.5.6 PerErrorDomain::ThrowAsException](#page-119-0) . . . . . . . . . 120

[9 Service Interfaces](#page-120-0) 121

[A Mentioned Class Tables](#page-121-0) 122

[B Platform Extension API \(normative\)](#page-140-0) 141

[C Interfaces to Other Functional Clusters \(informative\)](#page-141-0) 142

[D History of Constraints and Specification Items](#page-142-0) 143

[to AUTOSAR Release 17-03](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . 143 [D.1.1 Added Traceables in 17-03](#page-142-2) . . . . . . . . . . . . . . . . . . . 143 [D.1.2 Changed Traceables in 17-03](#page-142-3) . . . . . . . . . . . . . . . . . . 143 [D.1.3 Deleted Traceables in 17-03](#page-142-4) . . . . . . . . . . . . . . . . . . 143

[to AUTOSAR Release 17-10](#page-143-0) . . . . . . . . . . . . . . . . . . . . . . . . 144 [D.2.1 Added Traceables in 17-10](#page-143-1) . . . . . . . . . . . . . . . . . . . 144 [D.2.2 Changed Traceables in 17-10](#page-143-2) . . . . . . . . . . . . . . . . . . 144 [D.2.3 Deleted Traceables in 17-10](#page-143-3) . . . . . . . . . . . . . . . . . . 144

[to AUTOSAR Release 18-03](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . 145 [D.3.1 Added Traceables in 18-03](#page-144-1) . . . . . . . . . . . . . . . . . . . 145 [D.3.2 Changed Traceables in 18-03](#page-144-2) . . . . . . . . . . . . . . . . . . 145 [D.3.3 Deleted Traceables in 18-03](#page-144-3) . . . . . . . . . . . . . . . . . . 145

[to AUTOSAR Release 18-10](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . 146 [D.4.1 Added Traceables in 18-10](#page-145-1) . . . . . . . . . . . . . . . . . . . 146 [D.4.2 Changed Traceables in 18-10](#page-145-2) . . . . . . . . . . . . . . . . . . 146 [D.4.3 Deleted Traceables in 18-10](#page-145-3) . . . . . . . . . . . . . . . . . . 146

[to AUTOSAR Release 19-03](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . 147 [D.5.1 Added Traceables in 19-03](#page-146-1) . . . . . . . . . . . . . . . . . . . 147 [D.5.2 Changed Traceables in 19-03](#page-146-2) . . . . . . . . . . . . . . . . . . 147

[D.1 Constraint and Specification Item History of this Document According](#page-142-1)

[D.2 Constraint and Specification Item History of this Document According](#page-143-0)

[D.3 Constraint and Specification Item History of this Document According](#page-144-0)

[D.4 Constraint and Specification Item History of this Document According](#page-145-0)

[D.5 Constraint and Specification Item History of this Document According](#page-146-0)

[D.5.3 Deleted Traceables in 19-03](#page-146-3) . . . . . . . . . . . . . . . . . . 147

[to AUTOSAR Release R19-11](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . 148 [D.6.1 Added Traceables in R19-11](#page-147-1) . . . . . . . . . . . . . . . . . . 148 [D.6.2 Changed Traceables in R19-11](#page-147-2) . . . . . . . . . . . . . . . . . 148 [D.6.3 Deleted Traceables in R19-11](#page-147-3) . . . . . . . . . . . . . . . . . 148

[to AUTOSAR Release R20-11](#page-147-4) . . . . . . . . . . . . . . . . . . . . . . . 148 [D.7.1 Added Traceables in R20-11](#page-147-5) . . . . . . . . . . . . . . . . . . 148 [D.7.2 Changed Traceables in R20-11](#page-148-0) . . . . . . . . . . . . . . . . . 149 [D.7.3 Deleted Traceables in R20-11](#page-148-1) . . . . . . . . . . . . . . . . . 149

[D.6 Constraint and Specification Item History of this Document According](#page-147-0)

[D.7 Constraint and Specification Item History of this Document According](#page-147-4)

[E Not Applicable Requirements](#page-149-0) 150

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

within the Adaptive Platform.

cycles.

This document is the software specification of the [Persistency](#page-9-1) functional cluster

[Persistency](#page-9-1) offers mechanisms to Adaptive Applications to store information in the non-volatile memory of a machine. The data is available over boot and ignition

The [Persistency](#page-9-1) functional cluster will typically be implemented as a library that runs within a [Process](#page-134-0) of an Adaptive Application, with the rights of that [Process](#page-134-0).

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

KVS [Key-Value Storage](#page-9-2)

**Abbreviation / Acronym Description**

**Terms Description**

[tency](#page-9-1) that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

<span id="page-9-5"></span>File Storage A set of files that are stored persistently.

The glossary below includes acronyms and abbreviations relevant to the [Persis-](#page-9-1)

<span id="page-9-3"></span>Key-Value Pair A key with an associated value, to be stored in a [Key-Value](#page-9-2)

<span id="page-9-1"></span>Persistency The functional cluster described in this document, which han-

<span id="page-9-7"></span>Integrity [Persistency](#page-9-1) distinguishes data integrity, which is ensured by

<span id="page-9-6"></span>Redundancy Redundancy is used by [Persistency](#page-9-1) to ensure the [in-](#page-9-7)

allow to repair corrupted data.

10 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-9-4"></span>[Key-Value Storages](#page-9-2). Persistent Data Data that is stored in the persistent memory that can be accessed

by one [Process](#page-134-0).

one [Process](#page-134-0).

[Storage](#page-9-5).

<span id="page-9-2"></span>Key-Value Storage A set of [key-value pairs](#page-9-3) that are stored persistently.

[Storage](#page-9-2) together with the type of the value.

dles [persistent data](#page-9-4) of AUTOSAR Adaptive Applications and other functional clusters in [File Storages](#page-9-5) and

[Persistency](#page-9-1) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-134-0)es is not supported as the data is owned exclusively by

the configured [redundancy](#page-9-6), from structural integrity, i.e. the readability of the structure of a [Key-Value Storage](#page-9-2) or [File](#page-9-5)

[tegrity](#page-9-7) of stored data. It can be configured to use replication of stored data, CRCs, or Hashes. Typically, only replication will

<span id="page-10-0"></span>**3 Related Documentation**

AUTOSAR\_TR\_Glossary

<span id="page-10-5"></span>[3] Specification of Manifest

<span id="page-10-6"></span>[4] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

<span id="page-10-4"></span>[2] Specification of the Adaptive Core AUTOSAR\_SWS\_AdaptiveCore

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-10-9"></span>[7] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_SWS\_Cryptography

of the [Persistency](#page-9-1).

<span id="page-10-7"></span>[5] General Requirements specific to Adaptive Platform

<span id="page-10-10"></span>[8] Specification of Cryptography for Adaptive Platform

<span id="page-10-11"></span>[9] Specification of Platform Types for Adaptive Platform

AUTOSAR provides a core specification [\[2\]](#page-10-4) which is also applicable for the [Persis](#page-9-1)[tency](#page-9-1). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for implementation

11 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-10-2"></span>**3.2 Further Applicable Specifications**

<span id="page-10-8"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigManagement

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-11-0"></span>**4 Constraints and Assumptions**

• Although a [Key-Value Storage](#page-9-2) and [File Storage](#page-9-5) can be configured as write-only, the current API always allows read access. Read access is even possible when a file has been opened with [ara::per::FileStorage::Open-](#page-80-1)

There are several constraints on the [Persistency](#page-9-1) configuration that need to be observed by the tooling which creates/processes this part of the Execution Manifest.

Modern embedded controllers use flash memory and similar hardware to store data. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses.

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash driver that takes care of wear leveling, such that a typical implementation of the [Per](#page-9-1)[sistency](#page-9-1) will not have to care about the wear leveling. This use case is therefore not

12 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

In the end, the cell will produce arbitrary values on each read access.

<span id="page-11-1"></span>**4.1 Known Limitations**

[FileWriteOnly](#page-80-1).

<span id="page-11-2"></span>**4.2 Constraints on Configuration**

<span id="page-11-3"></span>**4.3 Direct Access to Storage Hardware**

These constraints are defined in [\[3\]](#page-10-5).

over the whole memory area.

described in any detail in this specification.

<span id="page-12-0"></span>**5 Dependencies to Other Functional Clusters**

creates an implicit dependency on the Execution Management.

cesses services of the Adaptive Crypto Interface.

with the Update and Configuration Management (UCM).

The [Persistency](#page-9-1) is (at least partially) compiled as part of an [Executable](#page-123-0) of an Adaptive Application, and therefore also executed as part of a [Process](#page-134-0), which

For the implementation of redundancy and security purposes, the [Persistency](#page-9-1) ac-

For the installation, update, and deletion of persisted data, the [Persistency](#page-9-1) interacts

13 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-12-1"></span>**5.1 Protocol Layer Dependencies**

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-3"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-13-4"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-13-2"></span>**[RS\_AP\_00119]** Return values / application errors.

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

compatible with C++14.

Platform shall support source code portability for AUTOSAR

<span id="page-13-5"></span><span id="page-13-1"></span>**[RS\_AP\_00115]** Namespaces. [\[SWS\\_PER\\_00002\]](#page-44-2) **[RS\_AP\_00116]** Header file name. [\[SWS\\_PER\\_NA\]](#page-149-1)

The following table references the requirements specified in the AUTOSAR RS Persistency [\[4\]](#page-10-6) and the AUTOSAR RS General [\[5\]](#page-10-7), and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means

14 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_NA\]](#page-149-1)

[\[SWS\\_PER\\_NA\]](#page-149-1)

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00107\]](#page-94-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00144\]](#page-63-2) [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [\[SWS\\_PER\\_00313\]](#page-118-3) [\[SWS\\_PER\\_00314\]](#page-118-4) [\[SWS\\_PER\\_00315\]](#page-118-5) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00325\]](#page-50-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00329\]](#page-68-2) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00351\]](#page-115-2) [\[SWS\\_PER\\_00352\]](#page-115-3) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00360\]](#page-111-2) [\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00368\]](#page-106-1) [\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00372\]](#page-110-1) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00414\]](#page-84-2) [\[SWS\\_PER\\_00416\]](#page-85-3) [\[SWS\\_PER\\_00418\]](#page-86-1) [\[SWS\\_PER\\_00419\]](#page-87-3) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1)

[\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00434\]](#page-63-3)

[\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00107\]](#page-94-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00144\]](#page-63-2) [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [\[SWS\\_PER\\_00313\]](#page-118-3) [\[SWS\\_PER\\_00314\]](#page-118-4) [\[SWS\\_PER\\_00315\]](#page-118-5) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00324\]](#page-49-4) [\[SWS\\_PER\\_00325\]](#page-50-3) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00328\]](#page-68-3) [\[SWS\\_PER\\_00329\]](#page-68-2) [\[SWS\\_PER\\_00330\]](#page-69-3) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00350\]](#page-119-1) [\[SWS\\_PER\\_00351\]](#page-115-2) [\[SWS\\_PER\\_00352\]](#page-115-3) [\[SWS\\_PER\\_00355\]](#page-116-3) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00367\]](#page-105-3) [\[SWS\\_PER\\_00368\]](#page-106-1) [\[SWS\\_PER\\_00369\]](#page-106-3) [\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00371\]](#page-109-2) [\[SWS\\_PER\\_00372\]](#page-110-1) [\[SWS\\_PER\\_00373\]](#page-110-2) [\[SWS\\_PER\\_00374\]](#page-110-3) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00413\]](#page-84-3) [\[SWS\\_PER\\_00414\]](#page-84-2) [\[SWS\\_PER\\_00415\]](#page-84-4) [\[SWS\\_PER\\_00416\]](#page-85-3) [\[SWS\\_PER\\_00417\]](#page-85-4) [\[SWS\\_PER\\_00418\]](#page-86-1) [\[SWS\\_PER\\_00419\]](#page-87-3) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00433\]](#page-103-1) [\[SWS\\_PER\\_00434\]](#page-63-3)

[\[SWS\\_PER\\_00438\]](#page-73-3)

[\[SWS\\_PER\\_00438\]](#page-73-3)

15 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1)

[\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00144\]](#page-63-2) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00315\]](#page-118-5) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00350\]](#page-119-1) [\[SWS\\_PER\\_00351\]](#page-115-2) [\[SWS\\_PER\\_00355\]](#page-116-3) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00367\]](#page-105-3) [\[SWS\\_PER\\_00368\]](#page-106-1) [\[SWS\\_PER\\_00369\]](#page-106-3) [\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00371\]](#page-109-2) [\[SWS\\_PER\\_00372\]](#page-110-1) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00413\]](#page-84-3) [\[SWS\\_PER\\_00414\]](#page-84-2) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00433\]](#page-103-1) [\[SWS\\_PER\\_00434\]](#page-63-3) [\[SWS\\_PER\\_00438\]](#page-73-3)

[\[SWS\\_PER\\_00311\]](#page-114-2) [\[SWS\\_PER\\_00312\]](#page-117-2) [\[SWS\\_PER\\_00339\]](#page-48-1) [\[SWS\\_PER\\_00340\]](#page-67-4) [\[SWS\\_PER\\_00342\]](#page-83-3) [\[SWS\\_PER\\_00343\]](#page-94-3) [\[SWS\\_PER\\_00354\]](#page-116-4) [\[SWS\\_PER\\_00359\]](#page-109-3) [\[SWS\\_PER\\_00362\]](#page-105-4) [\[SWS\\_PER\\_00411\]](#page-117-3) [\[SWS\\_PER\\_00412\]](#page-117-4) [\[SWS\\_PER\\_00432\]](#page-102-2) [\[SWS\\_PER\\_00435\]](#page-64-2) [\[SWS\\_PER\\_00436\]](#page-64-3)

[\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00311\]](#page-114-2) [\[SWS\\_PER\\_00312\]](#page-117-2) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2)

[\[SWS\\_PER\\_00437\]](#page-65-2)

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-51-1) [\[SWS\\_PER\\_00046\]](#page-53-2)

<span id="page-15-2"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-83-2) [\[SWS\\_PER\\_00147\]](#page-62-3)

<span id="page-15-1"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1)

16 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-15-3"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_PER\\_NA\]](#page-149-1)

[\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00354\]](#page-116-4) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00433\]](#page-103-1) [\[SWS\\_PER\\_00438\]](#page-73-3)

[\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0)

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00330\]](#page-69-3) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1)

[\[SWS\\_PER\\_00438\]](#page-73-3)

**Requirement Description Satisfied by**

<span id="page-16-1"></span>**[RS\_AP\_00129]** Public types defined by

functional clusters shall be

implementation without dynamic

17 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

designed to allow

memory allocation.

<span id="page-16-0"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3)

[\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00360\]](#page-111-2) [\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00367\]](#page-105-3) [\[SWS\\_PER\\_00369\]](#page-106-3) [\[SWS\\_PER\\_00371\]](#page-109-2) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00413\]](#page-84-3) [\[SWS\\_PER\\_00417\]](#page-85-4) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0)

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00107\]](#page-94-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [\[SWS\\_PER\\_00313\]](#page-118-3) [\[SWS\\_PER\\_00314\]](#page-118-4) [\[SWS\\_PER\\_00315\]](#page-118-5) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00330\]](#page-69-3) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00351\]](#page-115-2) [\[SWS\\_PER\\_00352\]](#page-115-3) [\[SWS\\_PER\\_00355\]](#page-116-3) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00360\]](#page-111-2)

[\[SWS\\_PER\\_00438\]](#page-73-3)

[\[SWS\\_PER\\_NA\]](#page-149-1)

**Requirement Description Satisfied by**

shall represent a rich and modern programming

18 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-17-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-17-0"></span>**[RS\_AP\_00132]** noexcept behavior of API

environment.

functions

[\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00367\]](#page-105-3) [\[SWS\\_PER\\_00368\]](#page-106-1) [\[SWS\\_PER\\_00369\]](#page-106-3) [\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00371\]](#page-109-2) [\[SWS\\_PER\\_00372\]](#page-110-1) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00413\]](#page-84-3) [\[SWS\\_PER\\_00414\]](#page-84-2) [\[SWS\\_PER\\_00417\]](#page-85-4) [\[SWS\\_PER\\_00418\]](#page-86-1) [\[SWS\\_PER\\_00419\]](#page-87-3) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00433\]](#page-103-1) [\[SWS\\_PER\\_00438\]](#page-73-3)

[\[SWS\\_PER\\_00050\]](#page-50-4) [\[SWS\\_PER\\_00330\]](#page-69-3)

[\[SWS\\_PER\\_00107\]](#page-94-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00144\]](#page-63-2) [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [\[SWS\\_PER\\_00302\]](#page-42-1) [\[SWS\\_PER\\_00303\]](#page-42-2) [\[SWS\\_PER\\_00304\]](#page-42-3) [\[SWS\\_PER\\_00309\]](#page-26-1) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00353\]](#page-118-6) [\[SWS\\_PER\\_00360\]](#page-111-2) [\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3) [\[SWS\\_PER\\_00418\]](#page-86-1) [\[SWS\\_PER\\_00419\]](#page-87-3) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00425\]](#page-27-0) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0)

[\[SWS\\_PER\\_00417\]](#page-85-4)

[\[SWS\\_PER\\_00434\]](#page-63-3)

19 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**Requirement Description Satisfied by**

<span id="page-18-1"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-18-0"></span>**[RS\_PER\_00001]** Persistency shall support

destructors

storage of persistent data

[\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00324\]](#page-49-4) [\[SWS\\_PER\\_00325\]](#page-50-3) [\[SWS\\_PER\\_00339\]](#page-48-1) [\[SWS\\_PER\\_00359\]](#page-109-3) [\[SWS\\_PER\\_00360\]](#page-111-2) [\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00362\]](#page-105-4) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00371\]](#page-109-2) [\[SWS\\_PER\\_00372\]](#page-110-1) [\[SWS\\_PER\\_00373\]](#page-110-2) [\[SWS\\_PER\\_00374\]](#page-110-3) [\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3)

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00146\]](#page-83-2) [\[SWS\\_PER\\_00147\]](#page-62-3) [\[SWS\\_PER\\_00331\]](#page-48-2) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00360\]](#page-111-2) [\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1)

[\[SWS\\_PER\\_00107\]](#page-94-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00144\]](#page-63-2) [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00328\]](#page-68-3) [\[SWS\\_PER\\_00329\]](#page-68-2) [\[SWS\\_PER\\_00330\]](#page-69-3) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00340\]](#page-67-4) [\[SWS\\_PER\\_00342\]](#page-83-3) [\[SWS\\_PER\\_00343\]](#page-94-3) [\[SWS\\_PER\\_00367\]](#page-105-3) [\[SWS\\_PER\\_00368\]](#page-106-1) [\[SWS\\_PER\\_00369\]](#page-106-3) [\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00413\]](#page-84-3) [\[SWS\\_PER\\_00414\]](#page-84-2) [\[SWS\\_PER\\_00415\]](#page-84-4) [\[SWS\\_PER\\_00416\]](#page-85-3) [\[SWS\\_PER\\_00417\]](#page-85-4) [\[SWS\\_PER\\_00418\]](#page-86-1) [\[SWS\\_PER\\_00419\]](#page-87-3) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0)

**Requirement Description Satisfied by**

retrieve data that has been persistently stored on a platform

identification of data using a

unique identifier

<span id="page-19-0"></span>**[RS\_PER\_00004]** Persistency shall support access

to file-like structures

20 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-19-2"></span>**[RS\_PER\_00002]** Persistency shall support to

<span id="page-19-1"></span>**[RS\_PER\_00003]** Persistency shall support

instance

[\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00434\]](#page-63-3) [\[SWS\\_PER\\_00435\]](#page-64-2) [\[SWS\\_PER\\_00436\]](#page-64-3) [\[SWS\\_PER\\_00437\]](#page-65-2) [\[SWS\\_PER\\_00438\]](#page-73-3) [\[SWS\\_PER\\_00440\]](#page-43-1) [\[SWS\\_PER\\_00441\]](#page-65-3) [\[SWS\\_PER\\_00442\]](#page-66-3) [\[SWS\\_PER\\_00443\]](#page-66-4) [\[SWS\\_PER\\_00444\]](#page-66-5) [\[SWS\\_PER\\_00445\]](#page-67-5)

[\[SWS\\_PER\\_00210\]](#page-28-1) [\[SWS\\_PER\\_00211\]](#page-28-2) [\[SWS\\_PER\\_00449\]](#page-28-3) [\[SWS\\_PER\\_00450\]](#page-28-4)

[\[SWS\\_PER\\_00221\]](#page-30-2) [\[SWS\\_PER\\_00317\]](#page-30-3) [\[SWS\\_PER\\_00318\]](#page-31-0) [\[SWS\\_PER\\_00319\]](#page-31-1) [\[SWS\\_PER\\_00432\]](#page-102-2) [\[SWS\\_PER\\_00433\]](#page-103-1) [\[SWS\\_PER\\_00439\]](#page-31-2) [\[SWS\\_PER\\_00447\]](#page-31-3)

[\[SWS\\_PER\\_00222\]](#page-30-4) [\[SWS\\_PER\\_00317\]](#page-30-3) [\[SWS\\_PER\\_00318\]](#page-31-0) [\[SWS\\_PER\\_00319\]](#page-31-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00439\]](#page-31-2) [\[SWS\\_PER\\_00447\]](#page-31-3) [\[SWS\\_PER\\_00448\]](#page-31-4)

[\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00210\]](#page-28-1) [\[SWS\\_PER\\_00211\]](#page-28-2) [\[SWS\\_PER\\_00251\]](#page-34-0) [\[SWS\\_PER\\_00252\]](#page-35-2) [\[SWS\\_PER\\_00253\]](#page-35-3) [\[SWS\\_PER\\_00254\]](#page-35-4) [\[SWS\\_PER\\_00265\]](#page-36-1) [\[SWS\\_PER\\_00266\]](#page-36-2) [\[SWS\\_PER\\_00267\]](#page-36-3) [\[SWS\\_PER\\_00275\]](#page-38-1) [\[SWS\\_PER\\_00277\]](#page-38-2) [\[SWS\\_PER\\_00281\]](#page-39-1) [\[SWS\\_PER\\_00283\]](#page-39-2) [\[SWS\\_PER\\_00304\]](#page-42-3) [\[SWS\\_PER\\_00317\]](#page-30-3) [\[SWS\\_PER\\_00318\]](#page-31-0) [\[SWS\\_PER\\_00319\]](#page-31-1) [\[SWS\\_PER\\_00320\]](#page-41-1) [\[SWS\\_PER\\_00321\]](#page-41-2) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00378\]](#page-33-1) [\[SWS\\_PER\\_00379\]](#page-34-1) [\[SWS\\_PER\\_00380\]](#page-34-2) [\[SWS\\_PER\\_00382\]](#page-35-5) [\[SWS\\_PER\\_00383\]](#page-35-6) [\[SWS\\_PER\\_00384\]](#page-36-4) [\[SWS\\_PER\\_00385\]](#page-36-5) [\[SWS\\_PER\\_00386\]](#page-37-1) [\[SWS\\_PER\\_00387\]](#page-37-2) [\[SWS\\_PER\\_00388\]](#page-38-3) [\[SWS\\_PER\\_00389\]](#page-38-4) [\[SWS\\_PER\\_00390\]](#page-38-5) [\[SWS\\_PER\\_00391\]](#page-38-6)

[\[SWS\\_PER\\_00451\]](#page-29-0)

[\[SWS\\_PER\\_00448\]](#page-31-4)

**Requirement Description Satisfied by**

encryption/decryption of

recovery mechanisms if persistent data was corrupted

shall be configurable

21 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

detection of data corruption in

persistent data

persistent memory

<span id="page-20-0"></span>**[RS\_PER\_00005]** Persistency shall support

<span id="page-20-2"></span>**[RS\_PER\_00008]** Persistency shall support

<span id="page-20-3"></span>**[RS\_PER\_00009]** Persistency shall support data

<span id="page-20-1"></span>**[RS\_PER\_00010]** The layout of persistent data

[\[SWS\\_PER\\_00392\]](#page-39-3) [\[SWS\\_PER\\_00393\]](#page-39-4) [\[SWS\\_PER\\_00394\]](#page-39-5) [\[SWS\\_PER\\_00395\]](#page-39-6) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00439\]](#page-31-2) [\[SWS\\_PER\\_00447\]](#page-31-3) [\[SWS\\_PER\\_00448\]](#page-31-4) [\[SWS\\_PER\\_00449\]](#page-28-3) [\[SWS\\_PER\\_00450\]](#page-28-4)

[\[SWS\\_PER\\_00320\]](#page-41-1) [\[SWS\\_PER\\_00321\]](#page-41-2)

[\[SWS\\_PER\\_00251\]](#page-34-0) [\[SWS\\_PER\\_00252\]](#page-35-2) [\[SWS\\_PER\\_00253\]](#page-35-3) [\[SWS\\_PER\\_00254\]](#page-35-4) [\[SWS\\_PER\\_00265\]](#page-36-1) [\[SWS\\_PER\\_00266\]](#page-36-2) [\[SWS\\_PER\\_00267\]](#page-36-3) [\[SWS\\_PER\\_00379\]](#page-34-1) [\[SWS\\_PER\\_00380\]](#page-34-2) [\[SWS\\_PER\\_00382\]](#page-35-5) [\[SWS\\_PER\\_00383\]](#page-35-6) [\[SWS\\_PER\\_00384\]](#page-36-4)

[\[SWS\\_PER\\_00251\]](#page-34-0) [\[SWS\\_PER\\_00275\]](#page-38-1) [\[SWS\\_PER\\_00277\]](#page-38-2) [\[SWS\\_PER\\_00281\]](#page-39-1) [\[SWS\\_PER\\_00283\]](#page-39-2) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00378\]](#page-33-1) [\[SWS\\_PER\\_00379\]](#page-34-1) [\[SWS\\_PER\\_00380\]](#page-34-2) [\[SWS\\_PER\\_00386\]](#page-37-1) [\[SWS\\_PER\\_00387\]](#page-37-2) [\[SWS\\_PER\\_00388\]](#page-38-3) [\[SWS\\_PER\\_00389\]](#page-38-4) [\[SWS\\_PER\\_00390\]](#page-38-5) [\[SWS\\_PER\\_00391\]](#page-38-6) [\[SWS\\_PER\\_00392\]](#page-39-3) [\[SWS\\_PER\\_00393\]](#page-39-4) [\[SWS\\_PER\\_00394\]](#page-39-5) [\[SWS\\_PER\\_00395\]](#page-39-6)

[\[SWS\\_PER\\_00378\]](#page-33-1) [\[SWS\\_PER\\_00396\]](#page-40-4)

[\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00397\]](#page-40-5)

[\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00424\]](#page-92-5)

[\[SWS\\_PER\\_00408\]](#page-25-2) [\[SWS\\_PER\\_00409\]](#page-25-3)

[\[SWS\\_PER\\_00451\]](#page-29-0)

[\[SWS\\_PER\\_00385\]](#page-36-5)

[\[SWS\\_PER\\_00446\]](#page-40-3)

[\[SWS\\_PER\\_00410\]](#page-25-4)

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-36-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-37-3)

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-36-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-37-3)

**Requirement Description Satisfied by**

ensure and limit the amount of storage used by persisted data

installation of persistent data

<span id="page-21-5"></span>**[RS\_PER\_00011]** Persistency shall be able to

<span id="page-21-3"></span>**[RS\_PER\_00012]** Persistency shall support

<span id="page-21-1"></span>**[RS\_PER\_00013]** Persistency shall support update

<span id="page-21-2"></span>**[RS\_PER\_00014]** Persistency shall support

<span id="page-21-4"></span>**[RS\_PER\_00015]** Persistency shall support

<span id="page-21-6"></span>**[RS\_PER\_00017]** Persistency shall be able to

used storage

<span id="page-21-0"></span>**[RS\_PER\_00018]** Persistency shall support central

of persistent data

roll-back of persistent data

removal of persistent data

initialization and shutdown

report the amount of currently

<span id="page-22-0"></span>**7 Functional Specification**

(similar to a directory of a file system).

<span id="page-22-2"></span>**7.1.1 Persistency in the Manifest**

[ueStorage](#page-130-1) and the [PersistencyFileStorage](#page-128-1).

<span id="page-22-1"></span>**7.1 The Architecture of Persistency**

The functional cluster [Persistency](#page-9-1) offers two different mechanisms to access persistent memory: [Key-Value Storages](#page-9-2) offer access to a set of keys with associated values (similar to a database), while [File Storages](#page-9-5) offer access to a set of files

The typical usage of the [Persistency](#page-9-1) within an Adaptive Application is depicted in [Figure](#page-22-3) [7.1.](#page-22-3) As shown there, an Adaptive Application can use a combi-

<span id="page-22-3"></span>**Figure 7.1: Typical usage of [Persistency](#page-9-1) within an Adaptive Application**

The [Persistency](#page-9-1) usage of an Adaptive Application is modeled in the Execution Manifest (furtheron simply referred to as the "manifest") as part of the [AdaptiveApplicationSwComponentType](#page-121-1)s of an Executable. The model has two principal parts: The application design information, aggregated by the [Persis](#page-130-0)[tencyKeyValueStorageInterface](#page-130-0) and the [PersistencyFileStorageInter](#page-128-0)[face](#page-128-0), and the deployment information, aggregated by the [PersistencyKeyVal-](#page-130-1)

23 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

nation of multiple [Key-Value Storages](#page-9-2) and multiple [File Storages](#page-9-5).

The API specification holds the classes [ara::per::KeyValueStorage](#page-49-5) and [ara:-](#page-67-6) [:per::FileStorage](#page-67-6) for access to a [Key-Value Storage](#page-9-2) or a [File Storage](#page-9-5), respectively. The global functions of these classes receive the identifier (the fully qualified [shortName](#page-136-0) path) of a [PortPrototype](#page-134-1) typed by a [PersistencyInterface](#page-129-0) as an ara::core::InstanceSpecifier input parameter (see [8.2.1](#page-45-1) and [8.3.1\)](#page-59-1). Depending on the nature of the [PortPrototype](#page-134-1), the [Key-Value Storage](#page-9-2) or [File](#page-9-5)

**Read Only** if the [PortPrototype](#page-134-1) is instantiated as [RPortPrototype](#page-135-0), or

**Write Only** if the [PortPrototype](#page-134-1) is instantiated as [PPortPrototype](#page-124-1).

[PersistencyKeyValueStorage](#page-130-1) and [PersistencyFileStorage](#page-128-1).

**Read/Write** if the [PortPrototype](#page-134-1) is instantiated as [PRPortPrototype](#page-124-0), or

The manifest contains separate deployment data for each [Process](#page-134-0) that references the [Executable](#page-123-0). The [Process](#page-134-0) is bound to the deployment data by specialization of the class [PersistencyPortPrototypeToDeploymentMapping](#page-131-0), which refers to a [PortPrototype](#page-134-1) typed by a [PersistencyInterface](#page-129-0), a [PersistencyDeploy-](#page-125-0)

For simplification reasons, the information that applies to both the [Key-Value Stor](#page-9-2)[ages](#page-9-2) and the [File Storages](#page-9-5) is collected in base classes in the manifest, namely in [PersistencyInterface](#page-129-0) for [PersistencyKeyValueStorageInterface](#page-130-0) and [PersistencyFileStorageInterface](#page-128-0), and in [PersistencyDeployment](#page-125-0) for

Likewise, the common information about keys and files is collected in [Persistency-](#page-129-1)[InterfaceElement](#page-129-1) for [PersistencyDataElement](#page-124-2) and [PersistencyFileEle](#page-127-0)[ment](#page-127-0), and in [PersistencyDeploymentElement](#page-126-0) for [PersistencyKeyValue-](#page-129-2)

And the link between application design and deployment information, represented by [PersistencyPortPrototypeToDeploymentMapping](#page-131-0), is specialized as [Persis](#page-131-1)[tencyPortPrototypeToKeyValueStorageMapping](#page-131-1) and [PersistencyPort-](#page-131-2)

Every [Key-Value Storage](#page-9-2) is represented by a [PortPrototype](#page-134-1) typed by a [Per](#page-130-0)[sistencyKeyValueStorageInterface](#page-130-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-121-1), and by a [PersistencyKeyVal](#page-130-1)[ueStorage](#page-130-1) containing deployment information. Every [Key-Value Storage](#page-9-2) can hold multiple [Key-Value Pairs](#page-9-3). [Key-Value Pairs](#page-9-3) can be added and removed at run-time by the Adaptive Application using the [Persistency](#page-9-1) API (see [8.2.5.7](#page-53-0)

24 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[Storage](#page-9-5) will be accessible as:

[ment](#page-125-0), and the [Process](#page-134-0).

**Usage of base classes in the manifest**

[Pair](#page-129-2) and [PersistencyFile](#page-127-1).

and [8.2.5.8\)](#page-53-1).

[PrototypeToFileStorageMapping](#page-131-2).

<span id="page-23-0"></span>**7.1.2 Key-Value Storages in the Manifest**

A [Key-Value Storage](#page-9-2) with predefined [Key-Value Pairs](#page-9-3) can be deployed with default data during installation or update of an Adaptive Application. This operation is (indirectly) triggered by the UCM module (see [\[6\]](#page-10-8)) during installation or update using the deployment information and data provided by the software package of

The link between application design and deployment information of a [Key-Value](#page-9-2) [Storage](#page-9-2) is represented by [PersistencyPortPrototypeToKeyValueStor](#page-131-1)[ageMapping](#page-131-1), which refers to a [PortPrototype](#page-134-1) typed by a [PersistencyKeyVal](#page-130-0)[ueStorageInterface](#page-130-0), the corresponding [PersistencyKeyValueStorage](#page-130-1), and

Every [File Storage](#page-9-5) is represented by a [PortPrototype](#page-134-1) typed by a [Persis](#page-128-0)[tencyFileStorageInterface](#page-128-0) in the application design for the respective [Adap](#page-121-1)[tiveApplicationSwComponentType](#page-121-1), and by a [PersistencyFileStorage](#page-128-1) containing deployment information. Every [File Storage](#page-9-5) can hold multiple files as described in [\[3\]](#page-10-5). Similar to the [Key-Value Pairs](#page-9-3) mentioned above, files can be created and deleted at run-time by the Adaptive Application using the [Persistency](#page-9-1)

A [File Storage](#page-9-5) with predefined files with initial content can be deployed during installation or update. This operation is also (indirectly) triggered by the UCM module. All needed deployment information and files come with the software package of the

The link between application design and deployment information of a [File Storage](#page-9-5) is represented by [PersistencyPortPrototypeToFileStorageMapping](#page-131-2), which refers to a [PortPrototype](#page-134-1) typed by a [PersistencyFileStorageInterface](#page-128-0), the

25 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

the Adaptive Application. See [section](#page-33-0) [7.6.](#page-33-0)

<span id="page-24-0"></span>**7.1.3 File Storages in the Manifest**

API (see [8.3.11.11,](#page-74-0) [8.3.11.13,](#page-80-0) and [8.3.11.5\)](#page-70-0).

Adaptive Application. See section [7.6.](#page-33-0)

corresponding [PersistencyFileStorage](#page-128-1), and a [Process](#page-134-0).

a [Process](#page-134-0).

<span id="page-25-0"></span>**7.2 Functional Cluster Lifecycle**

Adaptive Platform Foundation).

tures shall be freed.c*[\(RS\\_PER\\_00018\)](#page-21-0)*

protect itself against such eventualities.

:Deinitialize was called.c*[\(RS\\_PER\\_00018\)](#page-21-0)*

*[PER\\_00018\)](#page-21-0)*

<span id="page-25-1"></span>**7.2.1 Initialization and Shutdown of Persistency**

Using ara::core::Initialize and ara::core::Deinitialize, the application can start and shut down all functional clusters with direct ARA interfaces (i.e. the

<span id="page-25-2"></span>**[SWS\_PER\_00408]** dWhen ara::core::Initialize is called, the [Persistency](#page-9-1) shall read in the manifest information and prepare the access structures to all [Key-Value Storages](#page-9-2) and [File Storages](#page-9-5) that are defined in the manifest.c*[\(RS\\_-](#page-21-0)*

<span id="page-25-3"></span>**[SWS\_PER\_00409]** dWhen ara::core::Deinitialize is called, the [Persis](#page-9-1)[tency](#page-9-1) shall implicitly ensure that all open files of all [File Storages](#page-9-5) are persisted as though [ara::per::ReadWriteAccessor::SyncToFile](#page-95-4) was called and closed as though the [ara::per::UniqueHandle](#page-109-4)s were destructed, and that not persisted values in all [Key-Value Storages](#page-9-2) are dropped as though [ara::per::KeyVal](#page-57-4)[ueStorage::DiscardPendingChanges](#page-57-4) was called. Afterwards, all access struc-

The application is expected not to call any API of [Persistency](#page-9-1) before ara::core:- :Initialize or after ara::core::Deinitialize, but [Persistency](#page-9-1) needs to

<span id="page-25-4"></span>**[SWS\_PER\_00410]**{DRAFT} dAll functions of [Persistency](#page-9-1) and all methods of its classes shall return the error [kNotInitialized](#page-114-3) when they are called after static initialization but before ara::core::Initialize was called or after ara::core:-

<span id="page-26-0"></span>**7.3 Parallel Access to Persistent Data**

ing ara::com).

*[\(RS\\_PER\\_00001\)](#page-18-0)*

Interfaces for communication.

According to [\[7\]](#page-10-9), the persistent data is local to one [Process](#page-134-0). Therefore, [Persis](#page-9-1)[tency](#page-9-1) will never share [persistent data](#page-9-4) between two (or more) [Process](#page-134-0)es, even of the same [Executable](#page-123-0). The background of this decision is that [Persistency](#page-9-1) should not provide an additional communication path for applications besides the mechanisms provided by the functional cluster Communication Management (e.g. us-

<span id="page-26-1"></span>**[SWS\_PER\_00309]** d[Persistent data](#page-9-4) shall always be local to one [Process](#page-134-0).c

If [persistent data](#page-9-4) needs to be accessed by multiple [Process](#page-134-0)es (of the same or different applications), it is the duty of the application designer to provide Service

[Persistency](#page-9-1) is, on the other hand, prepared to handle concurrent access from multiple threads of the same application, running in the context of the same [Process](#page-134-0). To create shared access to a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5), either the [ara::per::SharedHandle](#page-105-5) returned by [ara::per::OpenKeyValueStorage](#page-45-3) and [ara::per::OpenFileStorage](#page-59-3) can be passed on (i.e. copied) to another thread, or [ara::per::OpenKeyValueStorage](#page-45-3) and [ara::per::OpenFileStorage](#page-59-3) can be called in independent threads for the same [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5), respectively. All operations of the [Key-Value Storage](#page-9-2) and [File Storage](#page-9-5) support concurrent access from multiple threads, though operations like [ara::per::Recov](#page-46-2)[erKeyValueStorage](#page-46-2) and [ara::per::ResetKeyValueStorage](#page-47-4) or [ara::per:-](#page-60-2) [:RecoverAllFiles](#page-60-2) and [ara::per::ResetAllFiles](#page-61-2) will only succeed when the

Access to single keys of a [Key-Value Storage](#page-9-2) is possible from multiple threads at the same time, because the operation of [ara::per::KeyValueStorage::Get-](#page-52-2)[Value](#page-52-2) and [ara::per::KeyValueStorage::SetValue](#page-53-4) are atomic, as are those of [ara::per::KeyValueStorage::RemoveKey](#page-54-2), [ara::per::KeyValueStor](#page-56-2)[age::RemoveAllKeys](#page-56-2), [ara::per::KeyValueStorage::SyncToStorage](#page-57-5), and

Access to single files of a [File Storage](#page-9-5) cannot be shared between multiple threads, because it would be impossible to synchronize read and write accesses and the corresponding change of the seek position in a file. Accordingly, the [ara::per::Unique-](#page-109-4)[Handle](#page-109-4) returned by the [OpenFile\\*](#page-74-2) APIs can only be moved to another thread, and trying to open an already opened file will fail. Likewise, operations like [ara::per:-](#page-70-4) [:FileStorage::DeleteFile](#page-70-4), [ara::per::FileStorage::RecoverFile](#page-71-2), and

Files are implicitly closed when their [ara::per::UniqueHandle](#page-109-4) goes out of scope,

27 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[ara::per::FileStorage::ResetFile](#page-72-2) will also not possible on open files.

corresponding [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is not opened.

[ara::per::KeyValueStorage::DiscardPendingChanges](#page-57-4).

or when the [File Storage](#page-9-5) to which they belong is closed.

<span id="page-27-0"></span>**[SWS\_PER\_00425]** dWhen a [File Storage](#page-9-5) is closed, because all related [ara::](#page-105-5) [per::SharedHandle](#page-105-5)s go out of scope, any files which are still open are also closed.c

Accessing a [ara::per::UniqueHandle](#page-109-4) of a file of a closed [File Storage](#page-9-5) will

28 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*[\(RS\\_PER\\_00001\)](#page-18-0)*

result in undefined behavior.

<span id="page-28-0"></span>**7.4 Security Concepts**

or [File Storage](#page-9-5).

*[RS\\_PER\\_00010\)](#page-20-1)*

*[RS\\_PER\\_00010\)](#page-20-1)*

*[RS\\_PER\\_00010\)](#page-20-1)*

The [Persistency](#page-9-1) supports encryption and authentication of data stored in a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5). Whether encryption and/or authentication is applied, is decided at deployment time. The application is not aware of this fact.

In general, a [Key-Value Storage](#page-9-2), a key of a [Key-Value Storage](#page-9-2), a [File](#page-9-5) [Storage](#page-9-5), or a file of a [File Storage](#page-9-5) are encrypted after the creation of the storage and when the storage is saved, and are decrypted when a storage is opened. The signed hash used for the authentication of a storage is likewise verified when opening a storage, and calculated during installation or when saving a [Key-Value Storage](#page-9-2)

In case of a read-only [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5), encryption is done only once during installation. A signed hash used for authentication of a read-only [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) (or a key or file therein) is either provided as [PersistencyDeploymentToCryptoKeySlotMapping](#page-126-1).[verifi](#page-127-2)[cationHash](#page-127-2) or [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-126-2)[.](#page-126-3)

<span id="page-28-1"></span>**[SWS\_PER\_00210]**{DRAFT} dIf a [PersistencyDeploymentToCryptoKeySlot-](#page-126-1)[Mapping](#page-126-1) or [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-126-2) exists in the manifest, and [PersistencyDeploymentToCryptoKeySlotMapping](#page-126-1)[.](#page-127-3) [keySlotUsage](#page-127-3) or [PersistencyDeploymentElementToCryptoKeySlot-](#page-126-2)[Mapping](#page-126-2).[keySlotUsage](#page-126-4) is set to [encryption](#page-123-1), the [Persistency](#page-9-1) cluster shall encrypt the related data before storing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-20-0)*

<span id="page-28-2"></span>**[SWS\_PER\_00211]**{DRAFT} dIf a [PersistencyDeploymentToCryptoKeySlot-](#page-126-1)[Mapping](#page-126-1) or [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-126-2) exists in the manifest, and [PersistencyDeploymentToCryptoKeySlotMapping](#page-126-1)[.](#page-127-3) [keySlotUsage](#page-127-3) or [PersistencyDeploymentElementToCryptoKeySlot-](#page-126-2)[Mapping](#page-126-2).[keySlotUsage](#page-126-4) is set to [encryption](#page-123-1), the [Persistency](#page-9-1) cluster shall decrypt the related data after reading it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-20-0)*

<span id="page-28-3"></span>**[SWS\_PER\_00449]**{DRAFT} dIf a [PersistencyDeploymentToCryptoKeySlot-](#page-126-1)[Mapping](#page-126-1) or [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-126-2) exists in the manifest, and [PersistencyDeploymentToCryptoKeySlotMapping](#page-126-1)[.](#page-127-3) [keySlotUsage](#page-127-3) or [PersistencyDeploymentElementToCryptoKeySlot-](#page-126-2)[Mapping](#page-126-2).[keySlotUsage](#page-126-4) is set to [verification](#page-123-2), the [Persistency](#page-9-1) cluster shall sign the related data before storing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-20-0)*

<span id="page-28-4"></span>**[SWS\_PER\_00450]**{DRAFT} dIf a [PersistencyDeploymentToCryptoKeySlot-](#page-126-1)[Mapping](#page-126-1) or [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-126-2) exists in the manifest, and [PersistencyDeploymentToCryptoKeySlotMapping](#page-126-1)[.](#page-127-3) [keySlotUsage](#page-127-3) or [PersistencyDeploymentElementToCryptoKeySlot-](#page-126-2)[Mapping](#page-126-2).[keySlotUsage](#page-126-4) is set to [verification](#page-123-2), the [Persistency](#page-9-1) cluster shall

29 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[verificationHash](#page-126-3) in the manifest, or calculated during installation.

verify the signature of the related data after reading it from persistent memory.c

<span id="page-29-0"></span>**[SWS\_PER\_00451]**{DRAFT} dIf [PersistencyDeploymentToCryptoKeySlot-](#page-126-1)[Mapping](#page-126-1).[verificationHash](#page-127-2) or [PersistencyDeploymentElementToCrypto-](#page-126-2)[KeySlotMapping](#page-126-2).[verificationHash](#page-126-3) is available, the [Persistency](#page-9-1) cluster shall

The [Persistency](#page-9-1) functional cluster shall use the services of the Crypto API for encryption and decryption and for creating and verifying signed hashes. It shall derive the algorithms and keys to be used from the [Cryp](#page-122-0)[toKeySlot](#page-122-0) referenced by [PersistencyDeploymentToCryptoKeySlotMapping](#page-126-1) or [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-126-2), and use them

30 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

use this hash to verify the related data.c*[\(RS\\_PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-20-1)*

for the access to the Crypto API (refer to [\[8\]](#page-10-10) for details).

*[\(RS\\_PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-20-1)*

<span id="page-30-0"></span>**7.5 Redundancy Concepts**

*[RS\\_PER\\_00010\)](#page-20-1)*

to the current manifest.

<span id="page-30-1"></span>**7.5.1 Redundancy Types**

sures based on superior knowledge of the final system.

to recover corrupted data if possible.c*[\(RS\\_PER\\_00009\)](#page-20-3)*

[tency](#page-9-1) will fail with [kValidationFailed](#page-114-4).

The [Persistency](#page-9-1) functional cluster shall take care of the integrity of the stored data. This can be achieved by calculating CRCs or hash values of the stored data, and by creating redundant copies. All these measures effectively create some redundancy for the stored data. The concrete measures to be taken are configurable: The application designer can use [PersistencyInterface](#page-129-0).[redundancy](#page-129-3) to request redundancy, or use [PersistencyInterface](#page-129-0).[redundancyHandling](#page-129-4) to preselect the actual measures to be taken. During deployment, the integrator can define the actual measures taken to ensure data integrity using [PersistencyDeployment](#page-125-0).[redundancyHan](#page-125-1)[dling](#page-125-1). If [PersistencyInterface](#page-129-0).[redundancyHandling](#page-129-4) is configured, the integrator shall use it as a guidance, but may also choose other, more appropriate mea-

<span id="page-30-3"></span>**[SWS\_PER\_00317]** dThe [Persistency](#page-9-1) cluster shall store redundant information for every [Key-Value Storage](#page-9-2) and every [File Storage](#page-9-5) represented by a [PortPro](#page-134-1)[totype](#page-134-1) typed by a [PersistencyInterface](#page-129-0) where [PersistencyInterface](#page-129-0).[re](#page-129-3)[dundancy](#page-129-3) is set to [redundant](#page-132-0) or [redundantPerElement](#page-132-1), or where [Persisten](#page-129-0)[cyInterface](#page-129-0).[redundancyHandling](#page-129-4) is configured (see also [\[SWS\\_PER\\_00318\]](#page-31-0), [\[SWS\\_PER\\_00319\]](#page-31-1), and [\[SWS\\_PER\\_00447\]](#page-31-3)).c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_PER\\_00009,](#page-20-3)*

<span id="page-30-2"></span>**[SWS\_PER\_00221]** dThe [Persistency](#page-9-1) cluster shall use the redundant information

<span id="page-30-4"></span>**[SWS\_PER\_00222]** dThe [Persistency](#page-9-1) cluster shall use the redundant information

If data is corrupted that cannot be restored using the redundant information, [Persis-](#page-9-1)

The application can then choose to use [ara::per::RecoverKeyValueStor](#page-46-2)[age](#page-46-2), [ara::per::KeyValueStorage::RecoverKey](#page-54-3), [ara::per::RecoverAll-](#page-60-2)[Files](#page-60-2), or [ara::per::FileStorage::RecoverFile](#page-71-2) to recover as much as possible and set the corresponding [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) again into a consistent state. Of course the application has to validate the restored data in this case. Or it can use [ara::per::ResetKeyValueStorage](#page-47-4), [ara::per::-](#page-55-2) [KeyValueStorage::ResetKey](#page-55-2), [ara::per::ResetAllFiles](#page-61-2), or [ara::per::-](#page-72-2) [FileStorage::ResetFile](#page-72-2) to reset the corrupted item to the initial state according

The type of redundancy that is applied by the [Persistency](#page-9-1) functional cluster is defined by the set of [PersistencyRedundancyHandling](#page-133-0) classes aggregated as [PersistencyDeployment](#page-125-0).[redundancyHandling](#page-125-1). The level to which redundancy [i](#page-133-1)s applied is defined by the possible values of the [PersistencyRedundancyHan-](#page-133-1)

31 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

to detect data corruption in the persistent memory.c*[\(RS\\_PER\\_00008\)](#page-20-2)*

[dlingScopeEnum](#page-133-1), which are [persistencyRedundancyHandlingScopeStorage](#page-133-2) and [persistencyRedundancyHandlingScopeElement](#page-133-3) for a [Key-Value Stor-](#page-9-2)

<span id="page-31-0"></span>**[SWS\_PER\_00318]** dIn case a [PersistencyRedundancyHandling](#page-133-0) aggregated as [PersistencyDeployment](#page-125-0).[redundancyHandling](#page-125-1) is derived as [Persisten](#page-132-2)[cyRedundancyCrc](#page-132-2), the [Persistency](#page-9-1) cluster shall calculate a CRC value when persisting the [Key-Value Storage](#page-9-2), a key in the [Key-Value Storage](#page-9-2), the [File](#page-9-5) [Storage](#page-9-5), or a file in the [File Storage](#page-9-5) (depending on [PersistencyDeployment](#page-125-0)[.](#page-125-1) [redundancyHandling](#page-125-1).[scope](#page-133-4)), and shall use this CRC to check the [Key-Value](#page-9-2) [Storage](#page-9-2), the key in the [Key-Value Storage](#page-9-2), the [File Storage](#page-9-5), or the file in the [File Storage](#page-9-5) when it is read back.c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_-](#page-20-1)*

<span id="page-31-2"></span>**[SWS\_PER\_00439]** d[Persistency](#page-9-1) shall calculate the CRC value using the algorithm defined by [PersistencyRedundancyCrc](#page-132-2).[algorithmFamily](#page-132-3) with the bit width defined by [PersistencyRedundancyCrc](#page-132-2).[length](#page-132-4).c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_-](#page-20-3)*

<span id="page-31-1"></span>**[SWS\_PER\_00319]** dIn case a [PersistencyRedundancyHandling](#page-133-0) aggregated as [PersistencyDeployment](#page-125-0).[redundancyHandling](#page-125-1) is derived as [Persisten](#page-133-5)[cyRedundancyMOutOfN](#page-133-5), the [Persistency](#page-9-1) cluster shall store N copies when persisting the [Key-Value Storage](#page-9-2), a key in the [Key-Value Storage](#page-9-2), the [File](#page-9-5) [Storage](#page-9-5), or a file in the [File Storage](#page-9-5) (depending on [PersistencyDeployment](#page-125-0)[.](#page-125-1) [redundancyHandling](#page-125-1).[scope](#page-133-4)), and shall check that at least M of the N copies of the [Key-Value Storage](#page-9-2), the key in the [Key-Value Storage](#page-9-2), the [File Storage](#page-9-5), or the file in the [File Storage](#page-9-5) are identical when it is read back. N is defined by [n](#page-134-2), and

<span id="page-31-3"></span>**[SWS\_PER\_00447]**{DRAFT} dIn case a [PersistencyRedundancyHandling](#page-133-0) aggregated as [PersistencyDeployment](#page-125-0).[redundancyHandling](#page-125-1) is derived as [Per](#page-133-6)[sistencyRedundancyHash](#page-133-6), the [Persistency](#page-9-1) cluster shall calculate a hash value when persisting the [Key-Value Storage](#page-9-2), a key in the [Key-Value Storage](#page-9-2), the [File Storage](#page-9-5), or a file in the [File Storage](#page-9-5) (depending on [PersistencyDe](#page-125-0)[ployment](#page-125-0).[redundancyHandling](#page-125-1).[scope](#page-133-4)), and shall use this hash value to check the [Key-Value Storage](#page-9-2), the key in the [Key-Value Storage](#page-9-2), the [File Stor](#page-9-5)[age](#page-9-5), or the file in the [File Storage](#page-9-5) when it is read back.c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_-](#page-20-3)*

<span id="page-31-4"></span>**[SWS\_PER\_00448]**{DRAFT} d[Persistency](#page-9-1) shall calculate the hash value using the algorithm defined by [PersistencyRedundancyHash](#page-133-6).[algorithmFamily](#page-132-3) with the bit width defined by [PersistencyRedundancyHash](#page-133-6).[length](#page-132-4). If [Persisten](#page-133-6)[cyRedundancyHash](#page-133-6).[initializationVectorLength](#page-133-7) is configured, an initialization vector of this length shall be calculated containing random data and passed to the

A possible approach to calculate the hash value and the random data would be to use the Crypto API (see [\[8\]](#page-10-10)). The integration will have to take care that the con-

32 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

M is defined by [m](#page-134-3).c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010\)](#page-20-1)*

hash algorithm.c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010\)](#page-20-1)*

[age](#page-9-2) and its keys, or a [File Storage](#page-9-5) and its files, respectively.

*[00010\)](#page-20-1)*

*[PER\\_00009,](#page-20-3) [RS\\_PER\\_00010\)](#page-20-1)*

*[PER\\_00009,](#page-20-3) [RS\\_PER\\_00010\)](#page-20-1)*

figured [PersistencyRedundancyHash](#page-133-6).[length](#page-132-4) and [PersistencyRedundancy-](#page-133-6)[Hash](#page-133-6).[initializationVectorLength](#page-133-7) are supported by the configured [Persis-](#page-133-6)

33 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[tencyRedundancyHash](#page-133-6).[algorithmFamily](#page-132-3).

<span id="page-33-0"></span>**7.6 Installation and Update of Persistent Data**

• Finalization of updated software after the update succeeded

• Roll-back of updated software after the update failed

tive Applications with the following phases:

• Update of already installed software

• Installation of new software

• Removal of installed software

*[RS\\_PER\\_00014\)](#page-21-2)*

[\[SWS\\_PER\\_00396\]](#page-40-4)).

the last might be arbitrary.

[ageInterface](#page-128-0).

The Update and Configuration Management handles the life cycle of Adap-

For all these phases, [persistent data](#page-9-4) needs to be handled alongside the application. The Adaptive Application may trigger this handling explicitly by calling [ara::per::UpdatePersistency](#page-100-2) during the verification phase that follows the installation or update, or rely on the [Persistency](#page-9-1) cluster to do this implicitly when [per](#page-9-4)[sistent data](#page-9-4) is accessed ([ara::per::OpenKeyValueStorage](#page-45-3)/[ara::per::-](#page-59-3) [OpenFileStorage](#page-59-3)). In both cases, the [Persistency](#page-9-1) cluster will compare the stored manifest version against the current manifest version, and perform the required action.

<span id="page-33-1"></span>**[SWS\_PER\_00378]** d[Persistency](#page-9-1) shall extract the [Executable](#page-123-0).[version](#page-123-3) and the [SoftwareCluster](#page-136-1).[version](#page-138-0) of the SoftwareCluster that contains the Persistency deployment data from the manifest, and store them persistently alongside the [Key-Value Storages](#page-9-2) and [File Storages](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013,](#page-21-1)*

The [Executable](#page-123-0).[version](#page-123-3) is used by [Persistency](#page-9-1) to detect a change of the application (see [\[SWS\\_PER\\_00387\]](#page-37-2)), while the [SoftwareCluster](#page-136-1).[version](#page-138-0) is used to detect a change of the deployed [persistent data](#page-9-4) (see [\[SWS\\_PER\\_00386\]](#page-37-1) and

According to [SWS\_UCM\_CONSTR\_00001], the [SoftwareCluster](#page-136-1).[version](#page-138-0) is al-

The [SoftwareCluster](#page-136-1).[version](#page-138-0) and [Executable](#page-123-0).[version](#page-123-3) are [StrongRevi](#page-139-0)[sionLabelString](#page-139-0)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and additional labels for pre-release version and build metadata. It is assumed that the first three will be incremented when the version is changed, while

After installation of the Adaptive Application, the [Persistency](#page-9-1) cluster will install pre-defined [persistent data](#page-9-4) from the manifest. There are different possibili-

• [Persistent data](#page-9-4) can be defined by an application designer within [PersistencyKeyValueStorageInterface](#page-130-0) or [PersistencyFileStor-](#page-128-0)

34 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

ways increased when the [Executable](#page-123-0).[version](#page-123-3) is increased.

ties how this [persistent data](#page-9-4) can be defined in the manifest:

• [Persistent data](#page-9-4) that was defined by an application designer can be changed by an integrator within [PersistencyKeyValueStorage](#page-130-1) or [Persistency-](#page-128-1)

• [Persistent data](#page-9-4) can be directly defined by an integrator within [Persisten-](#page-130-1)

<span id="page-34-1"></span>**[SWS\_PER\_00379]** dElements defined in the deployment data ([PersistencyKey-](#page-130-1)[ValueStorage](#page-130-1) and [PersistencyFileStorage](#page-128-1) and associated classes) shall always be preferred over elements defined in the application design ([Persisten](#page-130-0)[cyKeyValueStorageInterface](#page-130-0) and [PersistencyFileStorageInterface](#page-128-0) and associated classes). The latter shall only be used if the former does not exist.c

After an update of the Adaptive Application or the manifest, the [Persistency](#page-9-1) cluster will create a backup of the [persistent data](#page-9-4), and then update the existing

• Existing [persistent data](#page-9-4) is kept unchanged ([keepExisting](#page-127-4)).

• New [persistent data](#page-9-4) is added ([keepExisting](#page-127-4) and [overwrite](#page-127-5)).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) ([PersistencyCol](#page-124-3)[lectionLevelUpdateStrategyEnum](#page-124-3) – [keepExisting](#page-124-4) or [delete](#page-124-5)) and for a single key or file ([PersistencyElementLevelUpdateStrategyEnum](#page-127-7) – [keepExist-](#page-127-4)

<span id="page-34-0"></span>**[SWS\_PER\_00251]** dAn update strategy defined in the deployment data ([Persis](#page-125-0)[tencyDeployment](#page-125-0).[updateStrategy](#page-125-2), [PersistencyDeploymentElement](#page-126-0).[up](#page-126-5)[dateStrategy](#page-126-5)) shall always be preferred over the update strategy defined in the application design ([PersistencyInterface](#page-129-0).[updateStrategy](#page-129-5), [PersistencyIn](#page-129-1)[terfaceElement](#page-129-1).[updateStrategy](#page-129-6)). The latter shall only be used if the former

<span id="page-34-2"></span>**[SWS\_PER\_00380]** dAn update strategy defined for a single key or file ([Persisten](#page-126-0)[cyDeploymentElement](#page-126-0).[updateStrategy](#page-126-5), [PersistencyInterfaceElement](#page-129-1)[.](#page-129-6) [updateStrategy](#page-129-6)) shall always be preferred over the update strategy defined for the enclosing [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) ([PersistencyDeployment](#page-125-0)[.](#page-125-2) [updateStrategy](#page-125-2), [PersistencyInterface](#page-129-0).[updateStrategy](#page-129-5)). The latter shall only be used if the former does not exist.c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012,](#page-21-3) [RS\\_-](#page-21-1)*

When the update succeeded, the Update and Configuration Management will finalize the new Adaptive Application. The [Persistency](#page-9-1) cluster is not required

35 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

to do anything, though it could free the resources allocated by the last backup.

[cyKeyValueStorage](#page-130-1) or [PersistencyFileStorage](#page-128-1).

*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012,](#page-21-3) [RS\\_PER\\_00013\)](#page-21-1)*

[persistent data](#page-9-4) using one of the following strategies:

• Existing [persistent data](#page-9-4) is replaced ([overwrite](#page-127-5)).

does not exist.c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012,](#page-21-3) [RS\\_PER\\_00013\)](#page-21-1)*

• Existing [persistent data](#page-9-4) is removed ([delete](#page-127-6)).

[FileStorage](#page-128-1).

[ing](#page-127-4), [overwrite](#page-127-5), or [delete](#page-127-6)).

*[PER\\_00013\)](#page-21-1)*

When the update failed, the Update and Configuration Management will revert to the old Adaptive Application and/or manifest. The [Persistency](#page-9-1) cluster will then replace the currently used [persistent data](#page-9-4) by the backup created during the

Finally, to remove [persistent data](#page-9-4) before the Adaptive Application is removed, the Adaptive Application needs to call [ara::per::ResetPersis-](#page-100-3)

<span id="page-35-5"></span>**[SWS\_PER\_00382]** dWhen a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is opened by the application using [ara::per::OpenKeyValueStorage](#page-45-3) or [ara::per::Open-](#page-59-3)[FileStorage](#page-59-3), or when [ara::per::UpdatePersistency](#page-100-2) is called, the [Persis](#page-9-1)[tency](#page-9-1) shall check for the existence of stored data. If no [persistent data](#page-9-4) is found, the [Persistency](#page-9-1) shall initialize the [persistent data](#page-9-4).c*[\(RS\\_PER\\_00010,](#page-20-1)*

Initialization of [persistent data](#page-9-4) is described in sections [7.6.1.1](#page-35-1) and [7.6.1.2.](#page-36-0)

<span id="page-35-6"></span>**[SWS\_PER\_00383]** d[Persistency](#page-9-1) shall create a [Key-Value Storage](#page-9-2) for each [PortPrototype](#page-134-1) typed by a [PersistencyKeyValueStorageInterface](#page-130-0) that is found in the manifest of a newly installed Adaptive Application. The [Key-Value](#page-9-2) [Storage](#page-9-2) shall be identified at run-time by the [shortName](#page-136-0) path of the [PortPro](#page-134-1)[totype](#page-134-1), passed as ara::core::InstanceSpecifier to [ara::per::OpenKey-](#page-45-3)

<span id="page-35-2"></span>**[SWS\_PER\_00252]** d[Persistency](#page-9-1) shall create an entry in the [Key-Value Stor](#page-9-2)[age](#page-9-2) for each [PersistencyKeyValueStorageInterface](#page-130-0).[dataElement](#page-130-2) and [PersistencyKeyValueStorage](#page-130-1).[keyValuePair](#page-130-3) that is found in the manifest of a newly installed or updated Adaptive Application, and for which the update strat-

[Key-Value Storage](#page-9-2) entries are identified by the key. An entry with identical key might be defined both in the [PersistencyKeyValueStorageInterface](#page-130-0) and the [PersistencyKeyValueStorage](#page-130-1), in which case [\[SWS\\_PER\\_00379\]](#page-34-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-34-0) and

<span id="page-35-3"></span>**[SWS\_PER\_00253]** dEntries in the [Key-Value Storage](#page-9-2) shall use the [shortName](#page-136-0) of the [PersistencyDataElement](#page-124-2) and/or [PersistencyKeyValuePair](#page-129-2) as key.c

<span id="page-35-4"></span>**[SWS\_PER\_00254]** dEntries in the [Key-Value Storage](#page-9-2) shall be created with [t](#page-124-2)he data type defined by the [CppImplementationDataType](#page-121-2) which types the

36 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

egy is [keepExisting](#page-127-4) or [overwrite](#page-127-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

update.

[tency](#page-100-3).

*[RS\\_PER\\_00012\)](#page-21-3)*

[\[SWS\\_PER\\_00380\]](#page-34-2).

*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

<span id="page-35-0"></span>**7.6.1 Installation of Persistent Data**

<span id="page-35-1"></span>**7.6.1.1 Installation of Key-Value Storage**

[ValueStorage](#page-45-3).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

[PersistencyDataElement](#page-124-2) and/or by the [CppImplementationDataType](#page-121-2) referenced as [PersistencyKeyValuePair](#page-129-2).[valueDataType](#page-130-4).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_-](#page-21-3)*

<span id="page-36-4"></span>**[SWS\_PER\_00384]** dEntries in the [Key-Value Storage](#page-9-2) shall be created with the value taken from the [PersistencyKeyValuePair](#page-129-2).[initValue](#page-130-5) or, if that does not exist, from the [PersistencyDataRequiredComSpec](#page-125-3).[initValue](#page-125-4).c*[\(RS\\_PER\\_-](#page-20-1)*

<span id="page-36-6"></span>**[SWS\_PER\_CONSTR\_00003]** dA manifest is not valid if the value or data type of any [PersistencyKeyValuePair](#page-129-2) or [PersistencyDataElement](#page-124-2) cannot be determined, or if the determined data types are conflicting.c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_-](#page-21-3)*

<span id="page-36-5"></span>**[SWS\_PER\_00385]** d[Persistency](#page-9-1) shall create a [File Storage](#page-9-5) for each [Port-](#page-134-1)[Prototype](#page-134-1) typed by a [PersistencyFileStorageInterface](#page-128-0) that is found in the manifest of a newly installed Adaptive Application. The [File Storage](#page-9-5) shall be identified at run-time by the [shortName](#page-136-0) path of the [PortPrototype](#page-134-1), passed as ara::core::InstanceSpecifier to [ara::per::OpenFileStorage](#page-59-3).c*[\(RS\\_-](#page-20-1)*

<span id="page-36-1"></span>**[SWS\_PER\_00265]** d[Persistency](#page-9-1) shall create a file in the [File Storage](#page-9-5) for each [PersistencyFileStorageInterface](#page-128-0).[fileElement](#page-128-2) and [Persistency-](#page-128-1)[FileStorage](#page-128-1).[file](#page-128-3) that is found in the manifest of a newly installed or updated Adaptive Application, and for which the update strategy is [keepExisting](#page-127-4) or

The files within a [File Storage](#page-9-5) are identified by their name. A file with the same name might be defined both in the [PersistencyFileStorageInterface](#page-128-0) and the [PersistencyFileStorage](#page-128-1), in which case [\[SWS\\_PER\\_00379\]](#page-34-1) applies. The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-34-0) and [\[SWS\\_PER\\_00380\]](#page-34-2).

<span id="page-36-2"></span>**[SWS\_PER\_00266]** dFiles in the [File Storage](#page-9-5) shall use the name identified by [PersistencyFileElement](#page-127-0).[fileName](#page-128-4) and/or [PersistencyFile](#page-127-1).[fileName](#page-127-8).c

<span id="page-36-3"></span>**[SWS\_PER\_00267]** dFiles in the [File Storage](#page-9-5) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-138-1)) that is addressed by [PersistencyFile](#page-127-1).[contentUri](#page-127-9) or, if that does not exist, by [Persistency-](#page-127-0)[FileElement](#page-127-0).[contentUri](#page-128-5). If that does not exist either, and empty file shall be

37 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*[PER\\_00012\)](#page-21-3)*

*[00012\)](#page-21-3)*

*[00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

Invalid manifests should be rejected by the tooling.

[overwrite](#page-127-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

<span id="page-36-0"></span>**7.6.1.2 Installation of File Storage**

*[PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

created.c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

<span id="page-37-3"></span>**[SWS\_PER\_CONSTR\_00004]** dA manifest is invalid if the [shortName](#page-136-0)s of a [Per](#page-127-0)[sistencyFileElement](#page-127-0) and a [PersistencyFile](#page-127-1) with the same file name differs.c

<span id="page-37-1"></span>**[SWS\_PER\_00386]** dWhen a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is opened by the application using [ara::per::OpenKeyValueStorage](#page-45-3) or [ara::per::Open-](#page-59-3)[FileStorage](#page-59-3), or when [ara::per::UpdatePersistency](#page-100-2) is called, the [Persis](#page-9-1)[tency](#page-9-1) shall compare the [SoftwareCluster](#page-136-1).[version](#page-138-0) in the manifest against the stored version. If the version in the manifest is higher than the stored version, the [Persistency](#page-9-1) shall first create a backup of the [persistent data](#page-9-4) and then update

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-9-4) is

<span id="page-37-2"></span>**[SWS\_PER\_00387]** dWhen a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is opened by the application using [ara::per::OpenKeyValueStorage](#page-45-3) or [ara::per::Open-](#page-59-3)[FileStorage](#page-59-3), or when [ara::per::UpdatePersistency](#page-100-2) is called, the [Persis](#page-9-1)[tency](#page-9-1) shall compare the [Executable](#page-123-0).[version](#page-123-3) in the manifest against the stored version. If the version in the manifest is higher than the stored version, the [Persis](#page-9-1)[tency](#page-9-1) shall call the function registered by the application using [ara::per::Regis](#page-99-5)[terApplicationDataUpdateCallback](#page-99-5) for each [Key-Value Storage](#page-9-2) and [File](#page-9-5) [Storage](#page-9-5) that was updated according to [\[SWS\\_PER\\_00386\]](#page-37-1).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_-](#page-21-1)*

The function registered by the application using [ara::per::RegisterApplica](#page-99-5)[tionDataUpdateCallback](#page-99-5) can be used by the application to update [Key-Value](#page-9-3) [Pairs](#page-9-3) of a [Key-Value Storage](#page-9-2) or files of a [File Storage](#page-9-5) manually. The [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is identified by the ara::core::InstanceSpecifier provided to this function. The application might then, based on the [Executable](#page-123-0).[version](#page-123-3) of the stored data provided as second argument to the function, read in the stored data in the old format or with the old type, convert the data, and store it again with the new format or new type expected by the current version.

Example: Version 1 of the application stored the maximum speed in mph as uint8, but version 2 expects the maximum speed in km/h as uint16. The update callback function will then see that a [Key-Value Storage](#page-9-2) from version 1 of the [Executable](#page-123-0) has been updated to the current version, and can read in the old maximum speed by [ara::per::KeyValueStorage::GetValue](#page-52-2) as uint8, convert it, and store it as uint16 with [ara::per::KeyValueStorage::SetValue](#page-53-4) after removing the old

38 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

value with [ara::per::KeyValueStorage::RemoveKey](#page-54-2).

*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00012\)](#page-21-3)*

<span id="page-37-0"></span>**7.6.2 Update of Persistent Data**

Invalid manifests should be rejected by the tooling.

the data.c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

described in sections [7.6.2.1](#page-38-0) and [7.6.2.2.](#page-39-0)

*[PER\\_00013\)](#page-21-1)*

<span id="page-38-0"></span>**7.6.2.1 Update of Key-Value Storage**

*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

*[00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

<span id="page-38-3"></span>**[SWS\_PER\_00388]** dWhen a new [PortPrototype](#page-134-1) typed by a [PersistencyKey-](#page-130-0)[ValueStorageInterface](#page-130-0) is detected in an updated manifest, the [Persistency](#page-9-1) shall create a [Key-Value Storage](#page-9-2) as specified in [\[SWS\\_PER\\_00383\]](#page-35-6).c*[\(RS\\_PER\\_-](#page-20-1)*

<span id="page-38-4"></span>**[SWS\_PER\_00389]** dWhen a [PortPrototype](#page-134-1) typed by a [PersistencyKeyVal](#page-130-0)[ueStorageInterface](#page-130-0) is missing in an updated manifest, the [Persistency](#page-9-1) shall remove the corresponding [Key-Value Storage](#page-9-2).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

<span id="page-38-5"></span>**[SWS\_PER\_00390]** dWhen a [PersistencyKeyValueStorageInterface](#page-130-0)[.](#page-130-2) [dataElement](#page-130-2) and/or a [PersistencyKeyValueStorage](#page-130-1).[keyValuePair](#page-130-3) with a new key is detected in an updated manifest, the [Persistency](#page-9-1) shall create a new entry in the [Key-Value Storage](#page-9-2) as specified in [\[SWS\\_PER\\_00252\]](#page-35-2), [\[SWS\\_PER\\_00253\]](#page-35-3), [\[SWS\\_PER\\_00254\]](#page-35-4), and [\[SWS\\_PER\\_00384\]](#page-36-4).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

<span id="page-38-6"></span>**[SWS\_PER\_00391]** dWhen an existing key of a [Key-Value Storage](#page-9-2) cannot be associated with any [PersistencyKeyValueStorageInterface](#page-130-0).[dataElement](#page-130-2) or [PersistencyKeyValueStorage](#page-130-1).[keyValuePair](#page-130-3) in an updated manifest, and the update strategy of the [PersistencyKeyValueStorage](#page-130-1) or [PersistencyKeyVal](#page-130-0)[ueStorageInterface](#page-130-0) corresponding to the [Key-Value Storage](#page-9-2) is [delete](#page-124-5), the [Persistency](#page-9-1) shall remove the entry for that key from the [Key-Value Storage](#page-9-2).c

<span id="page-38-1"></span>**[SWS\_PER\_00275]** dWhen an existing key of a [Key-Value Storage](#page-9-2) can be associated with a [PersistencyKeyValueStorageInterface](#page-130-0).[dataElement](#page-130-2) or [Per](#page-130-1)[sistencyKeyValueStorage](#page-130-1).[keyValuePair](#page-130-3) in an updated manifest, and the update strategy is [overwrite](#page-127-5), the [Persistency](#page-9-1) shall replace the entry in the [Key-Value Storage](#page-9-2) with the new type and value as specified in [\[SWS\\_PER\\_00254\]](#page-35-4)

An entry with identical key might be defined both in the [PersistencyKeyVal](#page-130-0)[ueStorageInterface](#page-130-0) and the [PersistencyKeyValueStorage](#page-130-1), in which case [\[SWS\\_PER\\_00379\]](#page-34-1) applies. The update strategy is determined according to

<span id="page-38-2"></span>**[SWS\_PER\_00277]** dWhen an existing key of a [Key-Value Storage](#page-9-2) can be associated with a [PersistencyKeyValueStorageInterface](#page-130-0).[dataElement](#page-130-2) or [Per](#page-130-1)[sistencyKeyValueStorage](#page-130-1).[keyValuePair](#page-130-3) in an updated manifest, and the update strategy is [delete](#page-127-6), the [Persistency](#page-9-1) shall remove the entry for that key from

Updated keys with the update strategy [keepExisting](#page-127-4) will not be touched during an update. [Persistency](#page-9-1) will neither check the value nor the type of the existing entry.

39 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-34-0).

and [\[SWS\\_PER\\_00384\]](#page-36-4).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

the [Key-Value Storage](#page-9-2).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

[\[SWS\\_PER\\_00251\]](#page-34-0) and [\[SWS\\_PER\\_00380\]](#page-34-2).

<span id="page-39-0"></span>**7.6.2.2 Update of File Storage**

*[PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

[Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

[\[SWS\\_PER\\_00251\]](#page-34-0) and [\[SWS\\_PER\\_00380\]](#page-34-2).

*[PER\\_00013\)](#page-21-1)*

*[RS\\_PER\\_00013\)](#page-21-1)*

<span id="page-39-3"></span>**[SWS\_PER\_00392]** dWhen a new [PortPrototype](#page-134-1) typed by a [Persistency-](#page-128-0)[FileStorageInterface](#page-128-0) is detected in an updated manifest, the [Persistency](#page-9-1) shall create a [File Storage](#page-9-5) as specified in [\[SWS\\_PER\\_00385\]](#page-36-5).c*[\(RS\\_PER\\_00010,](#page-20-1)*

<span id="page-39-4"></span>**[SWS\_PER\_00393]** dWhen a [PortPrototype](#page-134-1) typed by a [PersistencyFileStor](#page-128-0)[ageInterface](#page-128-0) is missing in an updated manifest, the [Persistency](#page-9-1) shall remove

<span id="page-39-5"></span>**[SWS\_PER\_00394]** dWhen a [PersistencyFileStorageInterface](#page-128-0).[fileEle](#page-128-2)[ment](#page-128-2) and/or [PersistencyFileStorage](#page-128-1).[file](#page-128-3) with a new file name is detected in an updated manifest, the [Persistency](#page-9-1) shall create a new file in the [File Storage](#page-9-5) as specified in [\[SWS\\_PER\\_00265\]](#page-36-1), [\[SWS\\_PER\\_00266\]](#page-36-2), and [\[SWS\\_PER\\_00267\]](#page-36-3).c*[\(RS\\_-](#page-20-1)*

<span id="page-39-6"></span>**[SWS\_PER\_00395]** dWhen an existing file of a [File Storage](#page-9-5) cannot be associated with any [PersistencyFileStorageInterface](#page-128-0).[fileElement](#page-128-2) or [Persistency-](#page-128-1)[FileStorage](#page-128-1).[file](#page-128-3) in an updated manifest, and the update strategy of the [Persis](#page-128-1)[tencyFileStorage](#page-128-1) or [PersistencyFileStorageInterface](#page-128-0) corresponding to the [File Storage](#page-9-5) is [delete](#page-124-5), the [Persistency](#page-9-1) shall remove the file from the [File](#page-9-5)

<span id="page-39-1"></span>**[SWS\_PER\_00281]** dWhen an existing file of a [File Storage](#page-9-5) can be associated with a [PersistencyFileStorageInterface](#page-128-0).[fileElement](#page-128-2) or [Persistency-](#page-128-1)[FileStorage](#page-128-1).[file](#page-128-3) in an updated manifest, and the update strategy is [overwrite](#page-127-5), the [Persistency](#page-9-1) shall replace the content of the file in the [File Storage](#page-9-5) with the new content as specified in [\[SWS\\_PER\\_00267\]](#page-36-3).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

A file with the same name might be defined both in the [Persistency-](#page-128-0)[FileStorageInterface](#page-128-0) and the [PersistencyFileStorage](#page-128-1), in which case [\[SWS\\_PER\\_00379\]](#page-34-1) applies. The update strategy is determined according to

<span id="page-39-2"></span>**[SWS\_PER\_00283]** dWhen an existing file of a [File Storage](#page-9-5) can be associated with a [PersistencyFileStorageInterface](#page-128-0).[fileElement](#page-128-2) or [Persistency-](#page-128-1)[FileStorage](#page-128-1).[file](#page-128-3) in an updated manifest, and the update strategy is [delete](#page-127-6), the [Persistency](#page-9-1) shall remove the file from the [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_-](#page-21-1)*

Updated files with the update strategy [keepExisting](#page-127-4) will not be touched during an

40 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

update. [Persistency](#page-9-1) will not check the content of the existing file.

the corresponding [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_00013\)](#page-21-1)*

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-34-0).

<span id="page-40-0"></span>**7.6.3 Finalization of Persistent Data after Successful Update**

Update of persistent data is described in section [7.6.2.](#page-37-0)

<span id="page-40-1"></span>**7.6.4 Roll-Back of Persistent Data after Failed Update**

the [persistent data](#page-9-4) from the manifest.c*[\(RS\\_PER\\_00014\)](#page-21-2)*

<span id="page-40-2"></span>**7.6.5 Removal of Persistent Data**

*[PER\\_00015\)](#page-21-4)*

Initialization of [persistent data](#page-9-4) is described in section [7.6.1.](#page-35-0)

created during a preceding update.

*[00013\)](#page-21-1)*

After installation and update, [Persistency](#page-9-1) will usually be called with [ara::per:-](#page-100-2) [:UpdatePersistency](#page-100-2) within the verification phase of the application. When this succeeded, the application will be finalized by UCM and then started again in normal execution mode. In this case, [Persistency](#page-9-1) should remove any backups that were

<span id="page-40-3"></span>**[SWS\_PER\_00446]**{DRAFT} dWhen a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is opened by the application using [ara::per::OpenKeyValueStorage](#page-45-3) or [ara::](#page-59-3) [per::OpenFileStorage](#page-59-3), and [ara::per::UpdatePersistency](#page-100-2) has not been called since [Persistency](#page-9-1) was initialized, the [Persistency](#page-9-1) shall compare the [SoftwareCluster](#page-136-1).[version](#page-138-0) in the manifest against the stored version. If the two versions are identical, the [Persistency](#page-9-1) shall remove all backup data.c*[\(RS\\_PER\\_-](#page-21-1)*

<span id="page-40-4"></span>**[SWS\_PER\_00396]** dWhen a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is opened by the application using [ara::per::OpenKeyValueStorage](#page-45-3) or [ara::per::Open-](#page-59-3)[FileStorage](#page-59-3), or when [ara::per::UpdatePersistency](#page-100-2) is called, the [Persis](#page-9-1)[tency](#page-9-1) shall compare the [SoftwareCluster](#page-136-1).[version](#page-138-0) in the manifest against the stored version. If the version in the manifest is lower than the stored version, the [Persistency](#page-9-1) shall compare the version in the manifest against the version stored in backup data. If the versions match, the [Persistency](#page-9-1) shall restore the backup. Otherwise, it shall remove all [Key-Value Storages](#page-9-2) and [File Storages](#page-9-5), and re-install

<span id="page-40-5"></span>**[SWS\_PER\_00397]** dWhen [ara::per::ResetPersistency](#page-100-3) is called, the [Per](#page-9-1)[sistency](#page-9-1) shall remove all [Key-Value Storages](#page-9-2) and [File Storages](#page-9-5).c*[\(RS\\_-](#page-21-4)*

<span id="page-41-0"></span>**7.7 Resource Management Concepts**

[tencyInterface](#page-129-0).[minimumSustainedSize](#page-129-7).

[Deployment](#page-125-0).[maximumAllowedSize](#page-125-6).

*[00011\)](#page-21-5)*

appropriate measures.

ate measures.

*[PER\\_00010,](#page-20-1) [RS\\_PER\\_00011\)](#page-21-5)*

The [Persistency](#page-9-1) cluster supports configuration of both an upper and a lower limit

The lower limit may already be defined by the application developer using [Persis-](#page-129-0)

During deployment, the integrator may update the lower limit using [PersistencyDe](#page-125-0)[ployment](#page-125-0).[minimumSustainedSize](#page-125-5) and add an upper limit using [Persistency-](#page-125-0)

<span id="page-41-1"></span>**[SWS\_PER\_00320]** dThe [Persistency](#page-9-1) cluster shall ensure that the space configured by [PersistencyDeployment](#page-125-0).[minimumSustainedSize](#page-125-5) is always available for the [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-20-1) [RS\\_PER\\_-](#page-21-5)*

One possibility to achieve this would be to initially allocate the minimum size during deployment, and never reduce the size below this value when [persistent data](#page-9-4) is removed. But the implementation of the [Persistency](#page-9-1) cluster is free to chose other

<span id="page-41-2"></span>**[SWS\_PER\_00321]** dThe [Persistency](#page-9-1) cluster shall ensure that the space actually allocated by a [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) never surpasses the amount configured by [PersistencyDeployment](#page-125-0).[maximumAllowedSize](#page-125-6).c*[\(RS\\_-](#page-20-1)*

This could be ensured by supervising all write accesses to [persistent data](#page-9-4). But again, the implementation of the [Persistency](#page-9-1) cluster is free to chose other appropri-

The application can also poll the amount of storage currently occupied by a complete [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) by using [ara::per::GetCurrentKey-](#page-48-3)[ValueStorageSize](#page-48-3) or [ara::per::GetCurrentFileStorageSize](#page-62-4), respectively. Naturally, the returned values will not drop below a configured minimum size ([Persis](#page-125-0)[tencyDeployment](#page-125-0).[minimumSustainedSize](#page-125-5)) or rise above a configured maximum size ([PersistencyDeployment](#page-125-0).[maximumAllowedSize](#page-125-6)). In addition, the application can poll the amount of storage currently occupied by a single file using [ara::-](#page-73-4)

[per::FileStorage::GetCurrentFileSize](#page-73-4) of an open [File Storage](#page-9-5).

42 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

for the resources used by a [Key-Value Storage](#page-9-2) or a [File Storage](#page-9-5).

<span id="page-42-0"></span>**7.8 Supported Data Types in Key-Value Storages**

described in [\[9\]](#page-10-11) in a [Key-Value Storage](#page-9-2).c*[\(RS\\_PER\\_00001\)](#page-18-0)*

:core::Vector of ara::core::Byte.c*[\(RS\\_PER\\_00001\)](#page-18-0)*

This allows the application to store custom data types.

*[RS\\_PER\\_00010\)](#page-20-1)*

The [Persistency](#page-9-1) cluster supports the following classes of data types in the functions [ara::per::KeyValueStorage::GetValue](#page-52-2) (templated via [T](#page-52-3)) and [ara::per::-](#page-53-4)

<span id="page-42-1"></span>**[SWS\_PER\_00302]** dThe [Persistency](#page-9-1) cluster shall be able to store all data types

<span id="page-42-2"></span>**[SWS\_PER\_00303]** dThe [Persistency](#page-9-1) cluster shall be able to store serialized binary data in a [Key-Value Storage](#page-9-2). Serialized binary data has to be presented as ara:-

<span id="page-42-3"></span>**[SWS\_PER\_00304]** dThe [Persistency](#page-9-1) cluster shall be able to store all [CppIm](#page-121-2)[plementationDataType](#page-121-2)s referred via [PersistencyKeyValueStorageInter](#page-130-0)[face](#page-130-0).[dataTypeForSerialization](#page-130-6) or via [PersistencyKeyValueStorageIn](#page-130-0)[terface](#page-130-0).[dataElement](#page-130-2) in the application design of a [PersistencyKeyVal](#page-130-1)[ueStorage](#page-130-1) in the corresponding [Key-Value Storage](#page-9-2). See [\[3\]](#page-10-5).c*[\(RS\\_PER\\_00001,](#page-18-0)*

43 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[KeyValueStorage::SetValue](#page-53-4) (templated via [T](#page-53-5)) of a [Key-Value Storage](#page-9-2).

<span id="page-43-0"></span>**7.9 Access to Additional Information about Files**

[ationState](#page-66-8)) and last modified ([fileModificationState](#page-67-7)).

information will then only be accurate if the file is not currently open.

the application.c*[\(RS\\_PER\\_00004\)](#page-19-0)*

To gain information about stored files, the [Persistency](#page-9-1) cluster provides the method [ara::per::FileStorage::GetFileInfo](#page-74-3). This method returns information about the time the file was created ([creationTime](#page-65-4)), last modified ([modificationTime](#page-66-6)), and last accessed ([accessTime](#page-66-7)), and how and by whom it was created ([fileCre-](#page-66-8)

<span id="page-43-1"></span>**[SWS\_PER\_00440]** dThe method [ara::per::FileStorage::GetFileInfo](#page-74-3) shall gather the required information into a [ara::per::FileInfo](#page-65-5) struct and return it to

In case the [Persistency](#page-9-1) cluster uses a file system of the underlying OS, part of that information (like the creation or access time) can be obtained from the file system. This

<span id="page-44-0"></span>**8 API Specification**

common functionality.

<span id="page-44-1"></span>**8.1 ara::core Types**

are defined as noexcept.

The APIs for accessing [File Storages](#page-9-5) and [Key-Value Storage](#page-9-2) are completely separate, and therefore divided into separate sections. Additional sections describe

<span id="page-44-2"></span>**[SWS\_PER\_00002]** dAll specified classes within the [Persistency](#page-9-1) specification shall

The API of [Persistency](#page-9-1) is designed around the [ara::per::SharedHandle](#page-105-5) and [ara::per::UniqueHandle](#page-109-4), which are returned by factory functions like [ara:-](#page-45-3) [:per::OpenKeyValueStorage](#page-45-3) or [ara::per::FileStorage::OpenFileRead-](#page-74-2)[Write](#page-74-2). The classes defined in this chapter cannot be constructed directly by the Adaptive Application, and consequently the default constructors are considered

reside within the C++ namespace ara::per.c*[\(RS\\_AP\\_00115\)](#page-13-1)*

to be not publicly accessible (i.e. to be deleted, private, or protected).

The ara::per API is based heavily on the ara::core types defined in [\[2\]](#page-10-4).

ara::core::Result is used wherever possible, and because of this, most methods

Consequently, in situations where memory cannot be allocated for new objects, the [Persistency](#page-9-1) shall terminate the process by calling ara::core::Abort (see [\[2\]](#page-10-4)).

<span id="page-45-0"></span>**8.2 Key-Value Storage**

<span id="page-45-1"></span>**8.2.1 OpenKeyValueStorage**

<span id="page-45-2"></span>**[SWS\_PER\_00052]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< Key ValueStorage > >

*Header file:* #include "ara/per/key\_value\_storage.h"

KeyValueStorage, or ResetKeyValueStorage.

5

46 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Opens a Key-Value Storage.

[Storage](#page-9-2).

This section lists all functions and classes that are required to operate a [Key-Value](#page-9-2)

The following functions are used to get access to a [Key-Value Storage](#page-9-2), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to

*Syntax:* ara::core::Result<SharedHandle<KeyValueStorage> > OpenKeyValueStorage (const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

<span id="page-45-3"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

structural integrity is corrupted.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

OpenKeyValueStorage will fail with kResourceBusy when the Key-Value Storage is currently being modified by a call from another thread to UpdatePersistency, ResetPersistency, Recover

5

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

A Result containing a SharedHandle for the Key ValueStorage. In case of an error, it contains any of the errors defined below, or a vendor specific error.

match any PersistencyKeyValueStorageInterface

is currently being executed, or if RecoverKeyValue Storage or ResetKeyValueStorage is currently being executed for the same Key-Value Storage.

ara::core::Initialize or after ara::core::Deinitialize.

insufficient for the added/updated values.

get the amount of storage allocated to the [Key-Value Storage](#page-9-2).

*Symbol:* OpenKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

4

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

went out of scope.

<span id="page-46-0"></span>**8.2.2 RecoverKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

*Description:* Recovers a Key-ValueStorage.

fail.

<span id="page-46-1"></span>**[SWS\_PER\_00333]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* RecoverKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Syntax:* ara::core::Result<void> RecoverKeyValueStorage (const

ValueStorage, or ResetKeyValueStorage.

47 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

or initial value, or might be lost.

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

RecoverKeyValueStorage allows to recover a key-value storage when the redundancy checks

This method does a best-effort recovery of all keys. After recovery, keys might show outdated

It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverKey

4 Because multiple threads can access the same Key-Value Storage concurrently, the Key-Value Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same Key-Value Storage

<span id="page-46-2"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

of the errors defined below, or a vendor specific

match any PersistencyKeyValueStorageInterface

is currently being executed, or if ResetKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same

ara::core::Initialize or after ara::core::Deinitialize.

Key-Value Storage is currently in use.

insufficient for the added/updated values.

<span id="page-47-4"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

of the errors defined below, or a vendor specific

match any PersistencyKeyValueStorageInterface

is currently being executed, or if RecoverKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same

Key-Value Storage is currently in use.

insufficient for the added/updated values.

ara::core::Initialize or after ara::core::Deinitialize.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* ResetKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Syntax:* ara::core::Result<void> ResetKeyValueStorage (const

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

keys which were deployed from the manifest, with their initial values.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

48 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

ValueStorage, or ResetKeyValueStorage.

ResetKeyValueStorage allows to reset a Key-Value Storage to the initial state, containing only

It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverKey

*[00132\)](#page-17-0)*

*Errors:*

*[00132\)](#page-17-0)*

<span id="page-47-3"></span>**[SWS\_PER\_00405]** d

<span id="page-47-0"></span>**8.2.3 ResetKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Resets a Key-Value Storage to the initial state.

<span id="page-47-1"></span>**8.2.4 GetCurrentKeyValueStorageSize**

<span id="page-47-2"></span>**[SWS\_PER\_00334]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-48-3"></span>PersistencyKeyValueStorageInterface.

below, or a vendor specific error.

configured for this Executable.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this function is called before

The returned size includes all meta data and the space used for redundancy and backups. The returned size is only accurate if no other operation on the Key-Value Storage takes place at

case of an error, it contains any of the errors defined

match any PersistencyKeyValueStorageInterface

ara::core::Initialize or after ara::core::Deinitialize.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

the same time.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-48-0"></span>**8.2.5 KeyValueStorage Class**

ject obtained from a call to [8.2.1.](#page-45-1)

[DiscardPendingChanges](#page-57-4).

<span id="page-48-1"></span>**[SWS\_PER\_00339]** d

[ToStorage](#page-57-5) is called.c*[\(RS\\_PER\\_00003\)](#page-19-1)*

[age::DiscardPendingChanges](#page-57-4) affects all threads.

*Symbol:* GetCurrentKeyValueStorageSize(const ara::core::InstanceSpecifier &kvs)

*Description:* Returns the space in bytes currently occupied by a Key-Value Storage.

*Syntax:* ara::core::Result<uint64\_t> GetCurrentKeyValueStorageSize (const

ara::core::InstanceSpecifier &kvs) const noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< uint64\_t > A Result containing the occupied space in bytes. In

c*[\(RS\\_PER\\_00017,](#page-21-6) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

This section shows the methods available for a [ara::per::KeyValueStorage](#page-49-5) ob-

<span id="page-48-2"></span>**[SWS\_PER\_00331]** dOperations that modify a [Key-Value Storage](#page-9-2) shall only be executed temporarily, such that following operations are aware of the change. The actual storage shall only be updated when [ara::per::KeyValueStorage::Sync-](#page-57-5)

Therefore, if the [Key-Value Storage](#page-9-2) is just destructed (also implicitly when the [Process](#page-134-0) terminates), the [Key-Value Storage](#page-9-2) is not updated, and the next time the [Key-Value Storage](#page-9-2) is accessed, the application will see the last saved state. The last saved state can also be restored using [ara::per::KeyValueStorage::-](#page-57-4)

*Please note:* Threads that access a KVS in parallel need to be aware that changes done by other threads will become visible immediately, and that the effect of [ara:-](#page-57-5) [:per::KeyValueStorage::SyncToStorage](#page-57-5) and [ara::per::KeyValueStor-](#page-57-4)

*Kind:* class

<span id="page-49-3"></span>**[SWS\_PER\_00322]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-49-4"></span>**[SWS\_PER\_00324]** d

<span id="page-49-2"></span>**[SWS\_PER\_00323]** d

*Kind:* function

<span id="page-49-5"></span>*Symbol:* KeyValueStorage *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00122\)](#page-15-2)*

*Syntax:* class KeyValueStorage final {...}; *Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-49-0"></span>**8.2.5.1 KeyValueStorage::KeyValueStorage**

*Symbol:* KeyValueStorage(KeyValueStorage &&kvs)

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Move constructor for KeyValueStorage.

*Symbol:* KeyValueStorage(const KeyValueStorage &)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* class ara::per::KeyValueStorage

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-49-1"></span>**8.2.5.2 KeyValueStorage::operator=**

*Scope:* class ara::per::KeyValueStorage

*Description:* The Key-Value Storage contains a set of keys with associated values.

*Syntax:* KeyValueStorage (KeyValueStorage &&kvs) noexcept;

*Syntax:* KeyValueStorage (const KeyValueStorage &)=delete;

*Description:* The copy constructor for KeyValueStorage shall not be used.

*Parameters (in):* kvs The KeyValueStorage object to be moved.

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-50-3"></span>**[SWS\_PER\_00325]** d

<span id="page-50-4"></span>**[SWS\_PER\_00050]** d

<span id="page-50-2"></span>**[SWS\_PER\_00042]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ~KeyValueStorage()

*Scope:* class ara::per::KeyValueStorage *Syntax:* ~KeyValueStorage () noexcept;

<span id="page-50-1"></span>**8.2.5.4 KeyValueStorage::GetAllKeys**

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Destructor for KeyValueStorage.

*Kind:* function

*Symbol:* operator=(KeyValueStorage &&kvs) *Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* operator=(const KeyValueStorage &) *Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-50-0"></span>**8.2.5.3 KeyValueStorage::~KeyValueStorage**

*Description:* Move assignment operator for KeyValueStorage.

*Syntax:* KeyValueStorage& operator= (KeyValueStorage &&kvs) &noexcept; *Parameters (in):* kvs The KeyValueStorage object to be moved. *Return value:* KeyValueStorage & The moved KeyValueStorage object.

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-18-1)*

51 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* KeyValueStorage& operator= (const KeyValueStorage &)=delete;

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

A Result containing a list of available keys. In case of an error, it contains any of the errors defined

or false if it couldn't. In case of an error, it contains any of the errors defined below, or a vendor specific

below, or a vendor specific error.

structural integrity is corrupted.

ara::core::Deinitialize.

*Kind:* function *Symbol:* GetAllKeys()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-51-1"></span>**[SWS\_PER\_00043]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::KeyValueStorage

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-51-0"></span>**8.2.5.5 KeyValueStorage::KeyExists**

*Symbol:* KeyExists(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

noexcept;

*Description:* Returns a list of all currently available keys of this Key-Value Storage.

const noexcept;

ara::core::String > >

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllKeys ()

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

The list of keys is only accurate if no key is added or deleted at the same time.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1)*

*Syntax:* ara::core::Result<bool> KeyExists (ara::core::StringView key) const

*Return value:* ara::core::Result< bool > A Result containing true if the key could be located

5

52 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

structural integrity is corrupted.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Parameters (in):* key The key that shall be checked.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

4

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result containing the retrieved value. In case of

*Header file:* #include "ara/per/key\_value\_storage.h"

anymore.

<span id="page-52-0"></span>**8.2.5.6 KeyValueStorage::GetValue**

*Symbol:* GetValue(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

<span id="page-52-3"></span>noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

*Description:* Returns the value assigned to a key of this Key-Value Storage.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Parameters (in):* key The key to look up.

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-52-1"></span>**[SWS\_PER\_00332]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Description:* Checks if a key exists in this Key-Value Storage.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

The result is only accurate if no key is added or deleted at the same time. E.g. when a key is removed in another thread directly after this function returned "true", the result is not valid

ara::core::Result<T> GetValue (ara::core::StringView key) const

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same key.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of stored value does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

53 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-52-2"></span>an error, it contains any of the errors defined below,

or a vendor specific error.

structural integrity is corrupted.

match the templated type.

ara::core::Deinitialize.

Key-Value Storage.

ara::core::Deinitialize.

PerErrc::kNotInitialized Returned if this method is called after

<span id="page-53-4"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

does not match the templated type.

ara::core::Deinitialize.

insufficient for the added/updated value.

<span id="page-53-0"></span>**8.2.5.7 KeyValueStorage::SetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Stores a key in this Key-Value Storage.

<span id="page-53-1"></span>**8.2.5.8 KeyValueStorage::RemoveKey**

<span id="page-53-3"></span>**[SWS\_PER\_00047]** d

ResetKey for the same key.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* SetValue(ara::core::StringView key, const T &value)

<span id="page-53-5"></span>&value) noexcept;

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

value The value to store. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

ara::core::Result<void> SetValue (ara::core::StringView key, const T

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of an already stored value

If a value already exists and has the same data type as the new value, it is overwritten. If the new value has a different data type than the stored value, kDataTypeMismatch is returned. SetValue may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

54 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-53-2"></span>**[SWS\_PER\_00046]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

<span id="page-54-2"></span>of the errors defined below, or a vendor specific

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Symbol:* RemoveKey(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-54-0"></span>**8.2.5.9 KeyValueStorage::RecoverKey**

*Symbol:* RecoverKey(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

noexcept;

<span id="page-54-1"></span>**[SWS\_PER\_00427]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Syntax:* ara::core::Result<void> RemoveKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

RemoveKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<void> RecoverKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

55 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

Key-Value Storage.

ara::core::Deinitialize.

the structural integrity is corrupted.

<span id="page-54-3"></span>of the errors defined below, or a vendor specific

*Parameters (in):* key The key to be removed.

*Description:* Removes a key and the associated value from this Key-Value Storage.

ResetKey for the same key.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Parameters (in):* key The key to be reset.

4

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-55-0"></span>**8.2.5.10 KeyValueStorage::ResetKey**

*Symbol:* ResetKey(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

*Description:* Recovers a single key of this Key Value Storage.

ResetKey for the same key.

*Parameters (in):* key The key to be reset.

outdated or initial content, or might be lost.

*Errors:*

*[00132\)](#page-17-0)*

<span id="page-55-1"></span>**[SWS\_PER\_00426]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

This method allows to recover a single key when the redundancy checks fail.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> ResetKey (ara::core::StringView key) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

56 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

This method does a best-effort recovery of the key. After recovery, the key might contain

RecoverKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

Key-Value Storage.

the structural integrity is corrupted.

insufficient for the restored value.

<span id="page-55-2"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

ara::core::Deinitialize.

4

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

RemoveAllKeys may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, RemoveKey, RecoverKey, or

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

57 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-56-0"></span>**8.2.5.11 KeyValueStorage::RemoveAllKeys**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

ResetKey.

*[00132\)](#page-17-0)*

*Errors:*

<span id="page-56-1"></span>**[SWS\_PER\_00048]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* RemoveAllKeys()

*Description:* Resets a key of this Key-Value Storage to its initial value.

initial value for the key.

ResetKey for the same key.

the Key-Value Storage, it is re-created.

*Syntax:* ara::core::Result<void> RemoveAllKeys () noexcept;

*Description:* Removes all keys and associated values from this Key-Value Storage.

PerErrc::kInitValueNotAvailable Returned if no intitial value was configured for this key. PerErrc::kOutOfStorageSpace Returned if the available storage space is

This method allows to reset a single key to its initial value. If the key is currently not available in

ResetKey will fail with kInitValueNotAvailable when design and deployment do not define an

ResetKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

PerErrc::kNotInitialized Returned if this method is called after

insufficient for the restored value.

<span id="page-56-2"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

ara::core::Deinitialize.

ara::core::Deinitialize.

<span id="page-57-5"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

ara::core::Deinitialize.

insufficient for the added/updated values.

of the errors defined below, or a vendor specific

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available storage space is

SyncToStorage may be delayed by an ongoing call from another thread to RemoveAllKeys,

error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

DiscardPendingChanges, SetValue, RemoveKey, RecoverKey, or ResetKey.

*Description:* Triggers flushing of changed key-value pairs of the Key-Value Storage to the physical storage.

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

*Syntax:* ara::core::Result<void> DiscardPendingChanges () noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

<span id="page-57-4"></span>5

58 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-57-0"></span>**8.2.5.12 KeyValueStorage::SyncToStorage**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-57-1"></span>**8.2.5.13 KeyValueStorage::DiscardPendingChanges**

*Syntax:* ara::core::Result<void> SyncToStorage () noexcept;

<span id="page-57-2"></span>**[SWS\_PER\_00049]** d

*Kind:* function *Symbol:* SyncToStorage()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-57-3"></span>**[SWS\_PER\_00365]** d

*Kind:* function

*Symbol:* DiscardPendingChanges() *Scope:* class ara::per::KeyValueStorage

*Errors:*

4

*Description:* Removes all pending changes to this Key-Value Storage since the last call to SyncToStorage()

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

59 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

or since this Key-Value Storage was opened using OpenKeyValueStorage().

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

DiscardPendingChanges may be delayed by an ongoing call from another thread to RemoveAll Keys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, RemoveKey, RecoverKey,

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

structural integrity is corrupted.

ara::core::Deinitialize.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/key\_value\_storage.h"

or ResetKey.

*Errors:*

This section lists all functions and classes that are required to operate a [File Stor-](#page-9-5)

The following functions are used to get access to a [File Storage](#page-9-5), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to get the amount of storage allocated to the [File Storage](#page-9-5). In addition, operators are present to combine the [ara::per::OpenMode](#page-63-4) values passed as [mode](#page-75-1) to the

[Persistency](#page-9-1) itself does not change or interpret the content of a file when accessing it in text mode. It is assumed, though, that files in the [File Storage](#page-9-5) are encoded as UTF-8 (see [RS\_AP\_00136]; this is also in line with the constraint for [StdCppIm](#page-139-1)[plementationDataType](#page-139-1) of category STRING in [\[3\]](#page-10-5), see [constr\_1674]). It is also assumed that line endings are handled according to UNIX conventions, i.e. just LF

*Syntax:* ara::core::Result<SharedHandle<FileStorage> > OpenFileStorage (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

<span id="page-59-3"></span>PersistencyFileStorageInterface.

configured for this Executable.

structural integrity is corrupted.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

same File Storage.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

5

60 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

A Result containing a SharedHandle for the File Storage. In case of an error, it contains any of the errors defined below, or a vendor specific error.

match any PersistencyFileStorageInterface

is currently being executed, or if RecoverAllFiles or ResetAllFiles is currently being executed for the

<span id="page-59-0"></span>**8.3 File Storage**

[OpenFile\\*](#page-75-2) functions.

<span id="page-59-1"></span>**8.3.1 OpenFileStorage**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< File Storage > >

*Symbol:* OpenFileStorage(const ara::core::InstanceSpecifier &fs)

<span id="page-59-2"></span>**[SWS\_PER\_00116]** d

[age](#page-9-5).

("\n").

insufficient for the added/updated files.

<span id="page-60-2"></span>PersistencyFileStorageInterface.

configured for this Executable.

insufficient for the restored files.

of the errors defined below, or a vendor specific

match any PersistencyFileStorageInterface

is currently being executed, or if ResetAllFiles is currently being executed for the same File Storage, or a SharedHandle of the same File Storage is

ara::core::Initialize or after ara::core::Deinitialize.

ara::core::Initialize or after ara::core::Deinitialize.

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> RecoverAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

currently in use.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

5

61 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/file\_storage.h"

ResetAllFiles.

*Symbol:* RecoverAllFiles(const ara::core::InstanceSpecifier &fs)

Specifier &fs) noexcept;

*Description:* Opens a File Storage.

*[00132\)](#page-17-0)*

*Errors:*

<span id="page-60-0"></span>**8.3.2 RecoverAllFiles**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* namespace ara::per

<span id="page-60-1"></span>**[SWS\_PER\_00335]** d

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

OpenFileStorage will fail with kResourceBusy when the File Storage is currently being modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or

Because multiple threads can access the same File Storage concurrently, the File Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same File Storage went out of scope.

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_-](#page-13-2) [00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_-](#page-16-1)*

*Syntax:* ara::core::Result<void> ResetAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

currently in use.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

5

62 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

RecoverAllFiles recovers a File Storage when the redundancy checks fail.

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or ResetAll

This method does a best-effort recovery of all files. After recovery, files might show outdated or

<span id="page-61-2"></span>PersistencyFileStorageInterface.

configured for this Executable.

insufficient for the restored files.

of the errors defined below, or a vendor specific

match any PersistencyFileStorageInterface

is currently being executed, or if RecoverAllFiles is currently being executed for the same File Storage, or a SharedHandle of the same File Storage is

ara::core::Initialize or after ara::core::Deinitialize.

*Header file:* #include "ara/per/file\_storage.h"

Files.

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-61-0"></span>**8.3.3 ResetAllFiles**

<span id="page-61-1"></span>**[SWS\_PER\_00336]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Recovers a File Storage, including all files.

initial content, or might be lost.

*Symbol:* ResetAllFiles(const ara::core::InstanceSpecifier &fs)

Specifier &fs) noexcept;

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_-](#page-13-2) [00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_-](#page-16-1)*

deployed from the manifest, with their initial content.

*Symbol:* GetCurrentFileStorageSize(const ara::core::InstanceSpecifier &fs)

*Description:* Returns the space in bytes currently occupied by a File Storage.

*Syntax:* ara::core::Result<uint64\_t> GetCurrentFileStorageSize (const

ara::core::InstanceSpecifier &fs) const noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< uint64\_t > A Result containing the occupied space in bytes. In

c*[\(RS\\_PER\\_00017,](#page-21-6) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

63 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

ResetAllFiles resets a File Storage to the initial state, containing only the files which were

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or ResetAll

<span id="page-62-4"></span>PersistencyFileStorageInterface.

below, or a vendor specific error.

configured for this Executable.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this function is called before

The returned size includes all meta data and the space used for redundancy and backups. The returned size is only accurate if no other operation on the File Storage takes place at the

case of an error, it contains any of the errors defined

match any PersistencyFileStorageInterface

ara::core::Initialize or after ara::core::Deinitialize.

*Description:* Resets a File Storage, including all files.

Files.

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-62-2"></span>**[SWS\_PER\_00406]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

<span id="page-62-1"></span>**8.3.5 OpenMode**

<span id="page-62-3"></span>**[SWS\_PER\_00147]** d

<span id="page-62-0"></span>**8.3.4 GetCurrentFileStorageSize**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

same time.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

when the file is opened. This mode cannot be

file is opened. This mode cannot be combined with

This mode cannot be combined with kAtTheEnd.

combined with kAtTheEnd.

kAtTheBeginning or kTruncate.

*Kind:* enumeration *Symbol:* OpenMode

*Underlying type:* uint32\_t

*Values:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-63-0"></span>**8.3.6 operator| for FileStorage::OpenMode**

*Symbol:* operator|(OpenMode left, OpenMode right)

*Syntax:* constexpr OpenMode operator| (OpenMode left, OpenMode right);

*Return value:* OpenMode returns Merged OpenMode modifiers.

right Second OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-15-0)*

64 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* left First OpenMode modifiers.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00122\)](#page-15-2)*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Merges two OpenMode modifiers into one.

<span id="page-63-1"></span>**8.3.7 operator|= for FileStorage::OpenMode**

<span id="page-63-2"></span>**[SWS\_PER\_00144]** d

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-63-3"></span>**[SWS\_PER\_00434]** d

*[00121\)](#page-15-0)*

*Syntax:* enum class OpenMode : uint32\_t {...};

*Description:* This enumeration defines how a file shall be opened.

<span id="page-63-4"></span>kAtTheBeginning= 1 << 0 Sets the seek position to the beginning of the file

kAtTheEnd= 1 << 1 Sets the seek position to the end of the file when the

kTruncate= 1 << 2 Removes existing content when the file is opened.

kAppend= 1 << 3 Append to the end. Always seeks to the end of the

The values can be combined (using | and |=) as long as they do not contradict each other.

file before writing.

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-64-0"></span>**8.3.8 FileCreationState**

*Kind:* enumeration *Symbol:* FileCreationState *Scope:* namespace ara::per

*Underlying type:* uint32\_t

<span id="page-64-2"></span>**[SWS\_PER\_00435]** d

*[00121\)](#page-15-0)*

*Values:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-64-1"></span>**8.3.9 FileModificationState**

<span id="page-64-3"></span>**[SWS\_PER\_00436]** d

*Symbol:* operator|=(OpenMode &left, const OpenMode &right)

*Description:* Merges an OpenMode modifier into this OpenMode.

*Syntax:* enum class FileCreationState : uint32\_t {...};

*Description:* This enumeration describes how and when a file was created.

*Syntax:* OpenMode& operator|= (OpenMode &left, const OpenMode &right);

right Right OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-15-0)*

kCreatedDuringInstallion= 1 The file was created by Persistency after installation

kCreatedDuringUpdate= 2 The file was created by Persistency during an update. kCreatedDuringReset= 3 The file was re-created due to a call to ResetFile or ResetAllFiles.

kCreatedDuringRecovery= 4 The file was re-created by Persistency after a

kCreatedByApplication= 5 The file was created by the application.

65 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

corruption was detected.

of the application or after ResetPersistency.

*Parameters (in):* left Left OpenMode modifiers.

*Return value:* OpenMode & returns The modified OpenMode.

*Kind:* enumeration *Symbol:* FileModificationState *Scope:* namespace ara::per

*Underlying type:* uint32\_t

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

*Scope:* namespace ara::per

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-65-1"></span>**8.3.10.1 FileInfo.creationTime**

*Scope:* struct ara::per::FileInfo

*Syntax:* uint64\_t creationTime; *Header file:* #include "ara/per/file\_storage.h"

<span id="page-65-3"></span>**[SWS\_PER\_00441]** d

c*[\(RS\\_PER\\_00004\)](#page-19-0)*

<span id="page-65-4"></span>*Kind:* variable *Symbol:* creationTime

*Type:* uint64\_t

*Syntax:* struct FileInfo {...}; *Header file:* #include "ara/per/file\_storage.h"

<span id="page-65-0"></span>**8.3.10 FileInfo**

<span id="page-65-2"></span>**[SWS\_PER\_00437]** d

<span id="page-65-5"></span>*Kind:* struct *Symbol:* FileInfo

*Values:*

*Syntax:* enum class FileModificationState : uint32\_t {...};

*Description:* This enumeration describes how and when a file was last modified.

*Description:* This structure contains additional information on a file returned by GetFileInfo.

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was created.

66 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

kModifiedDuringUpdate= 2 The file was last modified by Persistency during an update. kModifiedDuringReset= 3 The file was last modified by Persistency due to a

kModifiedDuringRecovery= 4 The file was last modified by Persistency after a

kModifiedByApplication= 5 The file was last modified by the application.

call to ResetFile or ResetAllFiles.

corruption was detected.

<span id="page-66-0"></span>**8.3.10.2 FileInfo.modificationTime**

<span id="page-66-3"></span>**[SWS\_PER\_00442]** d

c*[\(RS\\_PER\\_00004\)](#page-19-0)*

<span id="page-66-4"></span>**[SWS\_PER\_00443]** d

c*[\(RS\\_PER\\_00004\)](#page-19-0)*

<span id="page-66-5"></span>**[SWS\_PER\_00444]** d

c*[\(RS\\_PER\\_00004\)](#page-19-0)*

<span id="page-66-8"></span>*Kind:* variable *Symbol:* fileCreationState *Scope:* struct ara::per::FileInfo *Type:* FileCreationState

<span id="page-66-7"></span>*Kind:* variable *Symbol:* accessTime

*Type:* uint64\_t

*Kind:* variable

*Type:* uint64\_t

<span id="page-66-6"></span>*Symbol:* modificationTime *Scope:* struct ara::per::FileInfo

<span id="page-66-1"></span>**8.3.10.3 FileInfo.accessTime**

*Scope:* struct ara::per::FileInfo

<span id="page-66-2"></span>**8.3.10.4 FileInfo.fileCreationState**

*Syntax:* FileCreationState fileCreationState;

*Description:* Information on how and by whom the file was created.

*Header file:* #include "ara/per/file\_storage.h"

*Syntax:* uint64\_t accessTime; *Header file:* #include "ara/per/file\_storage.h"

*Syntax:* uint64\_t modificationTime; *Header file:* #include "ara/per/file\_storage.h"

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last modified.

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last accessed.

<span id="page-67-0"></span>**8.3.10.5 FileInfo.fileModificationState**

*Header file:* #include "ara/per/file\_storage.h"

*Syntax:* FileModificationState fileModificationState;

*Description:* Information on how and by whom the file was last modified.

This section shows the methods available for a [ara::per::FileStorage](#page-67-6) object

<span id="page-67-5"></span>**[SWS\_PER\_00445]** d

c*[\(RS\\_PER\\_00004\)](#page-19-0)*

<span id="page-67-1"></span>**8.3.11 FileStorage Class**

obtained from a call to [8.3.1.](#page-59-1)

<span id="page-67-4"></span>**[SWS\_PER\_00340]** d

<span id="page-67-3"></span>**[SWS\_PER\_00326]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-67-6"></span>*Kind:* class *Symbol:* FileStorage

*Scope:* namespace ara::per

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-67-2"></span>**8.3.11.1 FileStorage::FileStorage**

*Symbol:* FileStorage(FileStorage &&fs) *Scope:* class ara::per::FileStorage

*Syntax:* FileStorage (FileStorage &&fs) noexcept;

*Parameters (in):* fs The FileStorage object to be moved.

5

68 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* class FileStorage final {...};

*Description:* The File Storage contains a set of files identified by their names.

*Header file:* #include "ara/per/file\_storage.h"

*Kind:* variable

<span id="page-67-7"></span>*Symbol:* fileModificationState *Scope:* struct ara::per::FileInfo *Type:* FileModificationState

4

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/file\_storage.h" *Description:* Move constructor for FileStorage.

*Symbol:* FileStorage(const FileStorage &) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-68-0"></span>**8.3.11.2 FileStorage::operator=**

*Symbol:* operator=(FileStorage &&fs) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* operator=(const FileStorage &) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120\)](#page-14-0)*

*Description:* Move assignment operator for FileStorage.

<span id="page-68-1"></span>**[SWS\_PER\_00327]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-68-2"></span>**[SWS\_PER\_00329]** d

*Kind:* function

*Syntax:* FileStorage (const FileStorage &)=delete;

*Description:* The copy constructor for FileStorage shall not be used.

*Syntax:* FileStorage& operator= (FileStorage &&fs) &noexcept;

*Syntax:* FileStorage& operator= (const FileStorage &)=delete;

*Description:* The copy assignment operator for FileStorage shall not be used.

*Parameters (in):* fs The FileStorage object to be moved. *Return value:* FileStorage & The moved FileStorage object.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

69 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-68-3"></span>**[SWS\_PER\_00328]** d

*Kind:* function

A Result containing a list of available files. In case of an error, it contains any of the errors defined below,

or a vendor specific error.

structural integrity is corrupted.

ara::core::Deinitialize.

<span id="page-69-0"></span>**8.3.11.3 FileStorage::~FileStorage**

*Scope:* class ara::per::FileStorage *Syntax:* ~FileStorage () noexcept;

*Header file:* #include "ara/per/file\_storage.h" *Description:* Destructor for FileStorage.

<span id="page-69-1"></span>**8.3.11.4 FileStorage::GetAllFileNames**

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

ara::core::String > >

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-18-1)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllFile

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

The list of files is only accurate if no file is added or deleted at the same time.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1)*

70 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

Names () const noexcept;

*Description:* Returns a list of all currently available files of this File Storage.

<span id="page-69-3"></span>**[SWS\_PER\_00330]** d

<span id="page-69-2"></span>**[SWS\_PER\_00110]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Symbol:* GetAllFileNames() *Scope:* class ara::per::FileStorage

*Kind:* function *Symbol:* ~FileStorage()

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-70-4"></span>File.fileName of a configured file.

the structural integrity is corrupted.

of the errors defined below, or a vendor specific

ResetFile with the same file name is currently being

<span id="page-70-0"></span>**8.3.11.5 FileStorage::DeleteFile**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Description:* Deletes a file from this File Storage.

<span id="page-70-1"></span>**8.3.11.6 FileStorage::FileExists**

*Scope:* class ara::per::FileStorage

*Symbol:* FileExists(ara::core::StringView fileName)

const noexcept;

<span id="page-70-3"></span>**[SWS\_PER\_00112]** d

*Kind:* function

*Symbol:* DeleteFile(ara::core::StringView fileName)

noexcept;

*Syntax:* ara::core::Result<void> DeleteFile (ara::core::StringView fileName)

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is open, or if RecoverFile or

executed. PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

ara::core::Deinitialize.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

This operation will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<bool> FileExists (ara::core::StringView fileName)

5

71 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-70-2"></span>**[SWS\_PER\_00111]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

File.fileName of a configured file.

structural integrity is corrupted.

<span id="page-71-2"></span>File.fileName of a configured file.

of the errors defined below, or a vendor specific

File with the same file name is currently being

ara::core::Deinitialize.

or false if it couldn't. In case of an error, it contains any of the errors defined below, or a vendor specific

4 *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< bool > A Result containing true if the file could be located

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-71-1"></span>**[SWS\_PER\_00337]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-71-0"></span>**8.3.11.7 FileStorage::RecoverFile**

*Scope:* class ara::per::FileStorage

*Description:* Checks if a file exists in this File Storage.

anymore.

*Symbol:* RecoverFile(ara::core::StringView fileName)

noexcept;

*Errors:*

error.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

The result is only accurate if no file is added or deleted at the same time. E.g. when a file is removed in another thread directly after this function returned "true", the result is not valid

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<void> RecoverFile (ara::core::StringView fileName)

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

72 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or Reset

executed.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

4

*Header file:* #include "ara/per/file\_storage.h" *Description:* Recovers a file of this File Storage.

<span id="page-72-0"></span>**8.3.11.8 FileStorage::ResetFile**

*Symbol:* ResetFile(ara::core::StringView fileName)

noexcept;

*Scope:* class ara::per::FileStorage

<span id="page-72-1"></span>**[SWS\_PER\_00338]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00132\)](#page-17-0)*

*Errors:*

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

This method allows to recover a single file when the redundancy checks fail.

It will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00009,](#page-20-3) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> ResetFile (ara::core::StringView fileName)

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kInitValueNotAvailable Returned if no intitial value was configured for this file. PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or

being executed.

file is restored.

ara::core::Deinitialize.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

5

73 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

or initial content, or might be lost.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

This method does a best-effort recovery of the file. After recovery, the file might show outdated

insufficient for the restored file.

<span id="page-72-2"></span>File.fileName of a configured file.

of the errors defined below, or a vendor specific

RecoverFile with the same file name is currently

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

ara::core::Deinitialize.

4

when deployment does not define an initial content for the file.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00009,](#page-20-3) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<uint64\_t> GetCurrentFileSize (ara::core::StringView

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< uint64\_t > A Result containing the occupied space in bytes. In

*Description:* Returns the space in bytes currently occupied by the content of a file of this File Storage.

c*[\(RS\\_PER\\_00017,](#page-21-6) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

74 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The returned size is only accurate if no other operation on the file takes place at the same time.

ara::core::Deinitialize.

This method allows to reset a single file to its initial content. If the file is currently not available

It will fail with kResourceBusy when the file is currently open, and with kInitValueNotAvailable

<span id="page-73-4"></span>File.fileName of a configured file.

below, or a vendor specific error.

the structural integrity is corrupted.

case of an error, it contains any of the errors defined

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-73-0"></span>**8.3.11.9 FileStorage::GetCurrentFileSize**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-73-1"></span>**8.3.11.10 FileStorage::GetFileInfo**

<span id="page-73-3"></span>**[SWS\_PER\_00438]** d

*Symbol:* GetCurrentFileSize(ara::core::StringView fileName)

fileName) const noexcept;

*[00132\)](#page-17-0)*

*Errors:*

<span id="page-73-2"></span>**[SWS\_PER\_00407]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Resets a file of this File Storage to its initial content.

in the File Storage, it is re-created.

<span id="page-74-3"></span>File.fileName of a configured file.

structural integrity is corrupted.

<span id="page-74-2"></span>File.fileName of a configured file.

below, or a vendor specific error.

read-only.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

a vendor specific error.

ara::core::Deinitialize.

error, it contains any of the errors defined below, or

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Symbol:* GetFileInfo(ara::core::StringView fileName)

Name) const noexcept;

*Description:* Returns additional information on a file of this File Storage.

are only accurate if the file is currently not open.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Errors:* PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as

5

75 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ara::core::Result<FileInfo> GetFileInfo (ara::core::StringView file

*Parameters (in):* fileName Name of the file. May correspond to the Persistency

*Return value:* ara::core::Result< FileInfo > A Result containing a FileInfo struct. In case of an

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The returned FileInfo struct contains information about the times when the file was created, last modified, and last accessed, and about how and by whom the file was created and last modified. The modificationTime, accessTime, and fileModificationState returned in the FileInfo

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-74-0"></span>**8.3.11.11 FileStorage::OpenFileReadWrite**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName)

ReadWriteAccessor > >

<span id="page-74-1"></span>**[SWS\_PER\_00375]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite

(ara::core::StringView fileName, OpenMode mode) noexcept;

<span id="page-75-1"></span>mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

5

76 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

fileName Name of the file. May correspond to the Persistency

<span id="page-75-2"></span>File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

The file is opened with the seek position set to the beginning (corresponding to kAtThe

*Header file:* #include "ara/per/file\_storage.h"

*[00132\)](#page-17-0)*

<span id="page-75-0"></span>**[SWS\_PER\_00113]** d

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

ReadWriteAccessor > >

Beginning).

*Description:* Opens a file of this File Storage for reading and writing.

If the file does not exist, it is created.

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode)

structural integrity is corrupted.

currently being executed.

file is created.

ara::core::Deinitialize.

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

4

*Description:* Opens a file of this File Storage for reading and writing with a defined mode.

If the file does not exist, it is created.

ara::core::Byte > buffer)

ReadWriteAccessor > >

the beginning (corresponding to kAtTheBeginning).

*Header file:* #include "ara/per/file\_storage.h"

*[00132\)](#page-17-0)*

<span id="page-76-0"></span>**[SWS\_PER\_00429]** d

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

ara::core::Byte > buffer) noexcept;

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileReadWrite

(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

5

77 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

fileName Name of the file. May correspond to the Persistency

buffer Memory to be used for block-wise reading/writing.

File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

currently being executed.

file is created.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is opened with the seek position set to

ara::core::Deinitialize.

combination of modes.

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

4

*Description:* Opens a file of this File Storage for reading and writing with a user provided buffer.

the beginning (corresponding to kAtTheBeginning).

If the file does not exist, it is created.

and writing to speed up multiple small accesses to the file.

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

5

78 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-77-0"></span>**8.3.11.12 FileStorage::OpenFileReadOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName)

ReadAccessor > >

*[00132\)](#page-17-0)*

<span id="page-77-1"></span>**[SWS\_PER\_00376]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

currently being executed.

file is created.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadWriteAccessor to implement block-wise reading

ara::core::Deinitialize.

combination of modes.

File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

4

*Header file:* #include "ara/per/file\_storage.h"

*[00132\)](#page-17-0)*

<span id="page-78-0"></span>**[SWS\_PER\_00114]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

ReadAccessor > >

*Description:* Opens a file of this File Storage for reading.

Beginning).

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kNotInitialized Returned if this method is called after

The file will be closed when the returned UniqueHandle goes out of scope.

(ara::core::StringView fileName, OpenMode mode) noexcept;

mode Mode with which the file shall be opened.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

5

79 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

fileName Name of the file. May correspond to the Persistency

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

ara::core::Deinitialize.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode)

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly

The file is opened with the seek position set to the beginning (corresponding to kAtThe

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

currently being executed.

ara::core::Deinitialize.

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Syntax:* ara::core::Result<UniqueHandle<ReadAccessor> > OpenFileReadOnly

ara::core::Byte > buffer) noexcept;

The file will be closed when the returned UniqueHandle goes out of scope.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise reading.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

5

80 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

fileName Name of the file. May correspond to the Persistency

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

ara::core::Deinitialize.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

*Header file:* #include "ara/per/file\_storage.h"

*[00132\)](#page-17-0)*

<span id="page-79-0"></span>**[SWS\_PER\_00430]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadAccessor > >

*Description:* Opens a file of this File Storage for reading with a defined mode.

ara::core::Byte > buffer)

the beginning (corresponding to kAtTheBeginning).

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName Name of the file. May correspond to the Persistency

> PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

5

81 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

<span id="page-80-1"></span>File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

file is created.

ara::core::Deinitialize.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

The provided buffer will be used by the ReadAccessor to implement block-wise reading to

The file will be closed when the returned UniqueHandle goes out of scope.

*Description:* Opens a file of this File Storage for reading with a user provided buffer.

speed up multiple small accesses to the file.

<span id="page-80-0"></span>**8.3.11.13 FileStorage::OpenFileWriteOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName)

ReadWriteAccessor > >

*[00132\)](#page-17-0)*

*Errors:*

<span id="page-80-2"></span>**[SWS\_PER\_00377]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

the beginning (corresponding to kAtTheBeginning).

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly

(ara::core::StringView fileName, OpenMode mode) noexcept;

mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

5

82 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

fileName Name of the file. May correspond to the Persistency

File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

file is created.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

ara::core::Deinitialize.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

The file will be closed when the returned UniqueHandle goes out of scope.

The file is truncated (corresponding to kTruncate).

If the file does not exist, it is created.

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode)

*Description:* Opens a file of this File Storage for writing.

*[00132\)](#page-17-0)*

<span id="page-81-0"></span>**[SWS\_PER\_00115]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

ReadWriteAccessor > >

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

ara::core::Byte > buffer) noexcept;

*Syntax:* ara::core::Result<UniqueHandle<ReadWriteAccessor> > OpenFileWriteOnly

(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise writing.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

5

83 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

fileName Name of the file. May correspond to the Persistency

File.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

file is created.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

ara::core::Deinitialize.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

The file will be closed when the returned UniqueHandle goes out of scope.

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

*Description:* Opens a file of this File Storage for writing with a defined mode.

If the file does not exist, it is created.

ara::core::Byte > buffer)

ReadWriteAccessor > >

Truncate).

*[00132\)](#page-17-0)*

<span id="page-82-0"></span>**[SWS\_PER\_00431]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

4

The file will be closed when the returned UniqueHandle goes out of scope.

kBeginning= 0 Seek from the beginning of the file. kCurrent= 1 Seek from the current position.

kEnd= 2 Seek from the end of the file.

This section shows the methods available for a [ara::per::ReadAccessor](#page-83-4) object obtained from a call to [8.3.11.12,](#page-77-0) and for the inheriting [ara::per::ReadWriteAc-](#page-94-4)

<span id="page-83-4"></span>5

84 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_PER\\_00010,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The provided buffer will be used by the ReadWriteAccessor to implement block-wise writing to

*Description:* Opens a file of this File Storage for writing with a user provided buffer.

speed up multiple small accesses to the file. If the file does not exist, it is created.

Truncate).

*[00132\)](#page-17-0)*

*Values:*

<span id="page-83-0"></span>**8.3.12 Origin**

<span id="page-83-2"></span>**[SWS\_PER\_00146]** d

*Kind:* enumeration *Symbol:* Origin

*Underlying type:* uint32\_t

*Scope:* namespace ara::per

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-83-1"></span>**8.3.13 ReadAccessor Class**

<span id="page-83-3"></span>**[SWS\_PER\_00342]** d

*Kind:* class

*Symbol:* ReadAccessor *Scope:* namespace ara::per

*Syntax:* enum class Origin : uint32\_t {...};

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Specification of origin used in MovePosition.

[cessor](#page-94-4) object obtained from a call to [8.3.11.13](#page-80-0) or [8.3.11.11.](#page-74-0)

4

for checking the current size of the file (GetSize).

*Parameters (in):* ra The ReadAccessor object to be moved.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

85 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

It provides binary and text mode methods for checking or getting the current byte/character (PeekByte/PeekChar, GetByte/GetChar) methods for reading a section of a binary/text file (ReadBinary/ReadText), a method to read a line of text (ReadLine), and methods for checking and setting the current position in the file (GetPosition, SetPosition, MovePosition, IsEof) and

*Syntax:* class ReadAccessor {...}; *Header file:* #include "ara/per/read\_accessor.h" *Description:* ReadAccessor is used to read file data.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-84-3"></span>**[SWS\_PER\_00413]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-84-4"></span>**[SWS\_PER\_00415]** d

<span id="page-84-2"></span>**[SWS\_PER\_00414]** d

*Kind:* function

<span id="page-84-0"></span>**8.3.13.1 ReadAccessor::ReadAccessor**

*Symbol:* ReadAccessor(ReadAccessor &&ra) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Move constructor for ReadAccessor.

*Symbol:* ReadAccessor(const ReadAccessor &)

*Syntax:* ReadAccessor (const ReadAccessor &)=delete;

*Description:* The copy constructor for ReadAccessor shall not be used.

*Scope:* class ara::per::ReadAccessor

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-84-1"></span>**8.3.13.2 ReadAccessor::operator=**

*Header file:* #include "ara/per/read\_accessor.h"

*Syntax:* ReadAccessor (ReadAccessor &&ra) noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-85-3"></span>**[SWS\_PER\_00416]** d

<span id="page-85-4"></span>**[SWS\_PER\_00417]** d

<span id="page-85-2"></span>**[SWS\_PER\_00167]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ~ReadAccessor()

*Kind:* function

*Symbol:* operator=(ReadAccessor &&ra) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* operator=(const ReadAccessor &) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-85-0"></span>**8.3.13.3 ReadAccessor::~ReadAccessor**

*Scope:* class ara::per::ReadAccessor *Syntax:* ~ReadAccessor () noexcept;

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Destructor for ReadAccessor.

<span id="page-85-1"></span>**8.3.13.4 ReadAccessor::PeekChar**

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120\)](#page-14-0)*

*Description:* Move assignment operator for ReadAccessor.

*Syntax:* ReadAccessor& operator= (ReadAccessor &&ra) &noexcept;

*Syntax:* ReadAccessor& operator= (const ReadAccessor &)=delete;

*Description:* The copy assignment operator for ReadAccessor shall not be used.

*Parameters (in):* ra The ReadAccessor object to be moved. *Return value:* ReadAccessor & The moved ReadAccessor object.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-18-1)*

it contains any of the errors defined below, or a

contains any of the errors defined below, or a vendor

vendor specific error.

ara::core::Deinitialize.

file or if the file is empty.

*Kind:* function *Symbol:* PeekChar()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*[00132\)](#page-17-0)*

*Errors:*

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-86-0"></span>**8.3.13.5 ReadAccessor::PeekByte**

*Scope:* class ara::per::ReadAccessor

<span id="page-86-1"></span>**[SWS\_PER\_00418]** d

*Kind:* function *Symbol:* PeekByte()

*Exception Safety:* noexcept *Thread Safety:* no

*Description:* Returns the character at the current position of the file.

The current position is not changed.

*Syntax:* ara::core::Result<char> PeekChar () const noexcept;

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error,

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<ara::core::Byte> PeekByte () const noexcept; *Return value:* ara::core::Result< ara::core::Byte > A Result containing a byte. In case of an error, it

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

specific error.

ara::core::Deinitialize.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

5

87 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

it contains any of the errors defined below, or a

vendor specific error.

ara::core::Deinitialize.

file or if the file is empty.

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error,

*Description:* Returns the character at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

88 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-87-0"></span>**8.3.13.6 ReadAccessor::GetChar**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-87-1"></span>**8.3.13.7 ReadAccessor::GetByte**

<span id="page-87-3"></span>**[SWS\_PER\_00419]** d

<span id="page-87-2"></span>**[SWS\_PER\_00168]** d

*Kind:* function *Symbol:* GetChar()

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*Errors:*

*[00132\)](#page-17-0)*

*Description:* Returns the byte at the current position of the file.

The current position is not changed.

*Syntax:* ara::core::Result<char> GetChar () noexcept;

contains any of the errors defined below, or a vendor

contains any of the errors defined below, or a vendor

*Kind:* function *Symbol:* GetByte()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*[00132\)](#page-17-0)*

*Errors:*

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-88-0"></span>**8.3.13.8 ReadAccessor::ReadText**

*Scope:* class ara::per::ReadAccessor

<span id="page-88-1"></span>**[SWS\_PER\_00420]** d

*Kind:* function *Symbol:* ReadText()

*Exception Safety:* noexcept *Thread Safety:* no

*Syntax:* ara::core::Result<ara::core::Byte> GetByte () noexcept;

*Description:* Returns the byte at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

*Syntax:* ara::core::Result<ara::core::String> ReadText () noexcept;

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

*Return value:* ara::core::Result< ara::core::Byte > A Result containing a byte. In case of an error, it

specific error.

ara::core::Deinitialize.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

specific error.

ara::core::Deinitialize.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

5

89 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

contains any of the errors defined below, or a vendor

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<ara::core::String> ReadText (uint64\_t n) noexcept;

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

specific error.

ara::core::Deinitialize.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

If the end of the file is reached, the number of returned characters can be less than the

requested number, and the current position is set to the end of the file.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

90 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* n Number of characters to read.

*Description:* Reads a number of characters into a String, starting from the current position. The current position is advanced accordingly.

In case of an error, the current position is not changed.

*Description:* Reads all remaining characters into a String, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ReadText(uint64\_t n)

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-89-1"></span>**[SWS\_PER\_00165]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-89-2"></span>**[SWS\_PER\_00421]** d

<span id="page-89-0"></span>**8.3.13.9 ReadAccessor::ReadBinary**

*Errors:*

A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or

A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or

a vendor specific error.

ara::core::Deinitialize.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

5

91 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

a vendor specific error.

ara::core::Deinitialize.

file or if the file is empty.

*Kind:* function *Symbol:* ReadBinary()

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ReadBinary(uint64\_t n) *Scope:* class ara::per::ReadAccessor

*Return value:* ara::core::Result< ara::core::Vector<

ara::core::Byte > >

<span id="page-90-0"></span>**[SWS\_PER\_00422]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Errors:*

*Scope:* class ara::per::ReadAccessor

noexcept; *Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/read\_accessor.h"

ara::core::Byte > >

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> > ReadBinary ()

*Description:* Reads all remaining bytes into a Vector of Byte, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> > ReadBinary

(uint64\_t n) noexcept; *Parameters (in):* n Number of bytes to read.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

contains any of the errors defined below, or a vendor

4

If the end of the file is reached, the number of returned bytes can be less than the requested

specific error.

ara::core::Deinitialize.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

The end of the line is demarcated by the delimiter, or by "\\n" (ASCII 0x10) if that parameter is

If the end of the file is reached, the remaining characters are returned and the current position

*Description:* Reads a number of bytes into a Vector of Byte, starting from the current position. The current position is advanced accordingly.

> number, and the current position is set to the end of the file. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<ara::core::String> ReadLine (char delimiter='\n')

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

*Description:* Reads a complete line of characters into a String, advancing the current position accordingly.

omitted. The delimiter itself is not included in the returned String.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

92 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

In case of an error, the current position is not changed.

*Parameters (in):* delimiter The character that is used as delimiter.

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-91-1"></span>**[SWS\_PER\_00119]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

<span id="page-91-0"></span>**8.3.13.10 ReadAccessor::ReadLine**

*Symbol:* ReadLine(char delimiter='\n') *Scope:* class ara::per::ReadAccessor

noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

is set to the end of the file.

<span id="page-92-0"></span>**8.3.13.11 ReadAccessor::GetSize**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Returns the current size of a file in bytes.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-92-1"></span>**8.3.13.12 ReadAccessor::GetPosition**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-92-2"></span>**8.3.13.13 ReadAccessor::SetPosition**

*Syntax:* uint64\_t GetPosition () const noexcept;

*Description:* Returns the current position relative to the beginning of the file.

*Syntax:* uint64\_t GetSize () const noexcept;

*Return value:* uint64\_t The current size of the file in bytes.

c*[\(RS\\_PER\\_00017,](#page-21-6) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

*Return value:* uint64\_t The current position in the file in bytes from the

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

93 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

The returned position may be at the end of the file.

beginning of the file.

<span id="page-92-5"></span>**[SWS\_PER\_00424]** d

*Kind:* function *Symbol:* GetSize()

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-92-3"></span>**[SWS\_PER\_00162]** d

*Kind:* function *Symbol:* GetPosition()

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

<span id="page-92-4"></span>**[SWS\_PER\_00163]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-93-1"></span>**[SWS\_PER\_00164]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Symbol:* SetPosition(uint64\_t position) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-93-0"></span>**8.3.13.14 ReadAccessor::MovePosition**

*Scope:* class ara::per::ReadAccessor

*Symbol:* MovePosition(Origin origin, int64\_t offset)

offset) noexcept;

*Description:* Sets the current position relative to the beginning of the file.

*Syntax:* ara::core::Result<void> SetPosition (uint64\_t position) noexcept; *Parameters (in):* position Current position in the file in bytes from the

In case of an error, the current position is not changed.

*Syntax:* ara::core::Result<uint64\_t> MovePosition (Origin origin, int64\_t

*Parameters (in):* origin Starting point from which to move 'offset' bytes.

*Return value:* ara::core::Result< uint64\_t > A Result containing the new position in bytes from

5

94 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

beginning of the file.

ara::core::Deinitialize.

error.

PerErrc::kInvalidPosition Returned if the given position is beyond the end of the file.

offset Offset in bytes relative to 'origin'. Can be positive in

the end of the file.

specific error.

PerErrc::kInvalidPosition Returned if the resulting position is lower than zero

ara::core::Deinitialize.

or beyond the end of the file.

PerErrc::kNotInitialized Returned if this method is called after

case of kBeginning and kCurrent and negative in case of kCurrent and kEnd. In case of kCurrent, an offset of zero will not change the current position. In case of kEnd, an offset of zero will set the position to

the beginning of the file. In case of an error, it contains any of the errors defined below, or a vendor

PerErrc::kNotInitialized Returned if this method is called after

of the errors defined below, or a vendor specific

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Return value:* bool True if the current position is at the end of the file,

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

This section shows the methods available for a [ara::per::ReadWriteAccessor](#page-94-4)

<span id="page-94-4"></span>5

95 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* class ReadWriteAccessor : public ReadAccessor {...};

false otherwise.

In case of an error, the current position is not changed.

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-94-0"></span>**8.3.13.15 ReadAccessor::IsEof**

*Scope:* class ara::per::ReadAccessor

*Syntax:* bool IsEof () const noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-94-1"></span>**8.3.14 ReadWriteAccessor Class**

*Symbol:* ReadWriteAccessor *Scope:* namespace ara::per *Base class:* ReadAccessor

<span id="page-94-3"></span>**[SWS\_PER\_00343]** d

*Kind:* class

*Description:* Checks if the current position is at end of file.

object obtained from a call to [8.3.11.13](#page-80-0) or [8.3.11.11.](#page-74-0)

*Header file:* #include "ara/per/read\_write\_accessor.h"

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-94-2"></span>**[SWS\_PER\_00107]** d

*Kind:* function *Symbol:* IsEof()

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*Description:* Moves the current position in the file relative to the Origin.

of the errors defined below, or a vendor specific

insufficient for the updated file size.

ara::core::Deinitialize.

4

SyncToFile() to flush the buffer of the operating system to the storage.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00128,](#page-16-0)*

*Syntax:* ara::core::Result<void> SetFileSize (uint64\_t size) noexcept;

5

96 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* size New size of the file.

error.

<span id="page-95-4"></span>PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

It provides the WriteBinary and WriteText methods featuring a Result for controlled, unformatted writing, and the operator<< method for simple formatted writing. It also provides

*Description:* ReadWriteAccessor is used to read and write file data.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-95-2"></span>**[SWS\_PER\_00122]** d

*Kind:* function *Symbol:* SyncToFile()

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-95-3"></span>**[SWS\_PER\_00428]** d

*Kind:* function

*Errors:*

<span id="page-95-0"></span>**8.3.14.1 ReadWriteAccessor::SyncToFile**

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-95-1"></span>**8.3.14.2 ReadWriteAccessor::SetFileSize**

*Scope:* class ara::per::ReadWriteAccessor

*Symbol:* SetFileSize(uint64\_t size)

*Syntax:* ara::core::Result<void> SyncToFile () noexcept;

*Description:* Triggers flushing of the current file content to the physical storage.

of the errors defined below, or a vendor specific

of the errors defined below, or a vendor specific

insufficient for the updated file size.

ara::core::Deinitialize.

4 *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Description:* Reduces the size of the file to 'size', effectively removing the current content of the file beyond

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00128,](#page-16-0)*

*Syntax:* ara::core::Result<void> WriteText (ara::core::StringView s) noexcept; *Parameters (in):* s A StringView containing the characters to be written. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

the file otherwise. If 'size' is 0, the current file position will also be set to 0.

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/read\_write\_accessor.h"

this size.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-96-0"></span>**8.3.14.3 ReadWriteAccessor::WriteText**

*Symbol:* WriteText(ara::core::StringView s) *Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-96-1"></span>**[SWS\_PER\_00166]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Errors:*

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kInvalidSize Returned if the new size is larger than the current size.

The current file position is unchanged if it is lower than 'size', or set to the last valid position in

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

5

97 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::Deinitialize.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kNotInitialized Returned if this method is called after

of the errors defined below, or a vendor specific

insufficient for the updated file size.

ara::core::Deinitialize.

4

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

The expected state of the file for each supported error can be expected to be as follows: k PhysicalStorageFailure: The state of the file is unknown. It could have been entirely destroyed. kEncryptionFailed: The content of the file and the current position will have been updated, but could not be persisted. The persisted file will reflect an older version of the file. kOutOfStorage Space: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at the end of the file. kNotInitialized: The content of the file and the current position have not been changed.

*Description:* Writes the content of a StringView to the file.

not have changed.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-97-1"></span>**[SWS\_PER\_00423]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

<span id="page-97-0"></span>**8.3.14.4 ReadWriteAccessor::WriteBinary**

*Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a Span of Byte to the file.

not have changed.

*Symbol:* WriteBinary(ara::core::Span< const ara::core::Byte > b)

*Syntax:* ara::core::Result<void> WriteBinary (ara::core::Span< const ara::core::Byte > b) noexcept;

*Parameters (in):* b A Span of Byte containing the bytes to be written. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

File can be used to force Persistency to persist the file content.

5

98 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

The expected state of the file for each supported error can be expected to be as follows: k PhysicalStorageFailure: The state of the file is unknown. It could have been entirely destroyed. 5

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this method is called after

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ReadWriteAccessor& operator<< (ara::core::StringView s) noexcept; *Parameters (in):* s The StringView containing the characters to be

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

99 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

during this operation, it is silently ignored.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-98-1"></span>**[SWS\_PER\_00125]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-98-0"></span>**8.3.14.5 ReadWriteAccessor::operator<<**

*Symbol:* operator<<(ara::core::StringView s) *Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a StringView to the file.

4 kEncryptionFailed: The content of the file and the current position will have been updated, but could not be persisted. The persisted file will reflect an older version of the file. kOutOfStorage Space: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at the end of the file. kNotInitialized: The content of the file and the current position have not been changed.

written.

This operator is just a comfort feature for non-safety critical applications. If an error occurs

<span id="page-99-0"></span>**8.4 Update and Removal of Persistent Data**

<span id="page-99-1"></span>**8.4.1 RegisterApplicationDataUpdateCallback**

[File Storage](#page-9-5).

<span id="page-99-4"></span>**[SWS\_PER\_00356]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

<span id="page-99-2"></span>**8.4.2 UpdatePersistency**

<span id="page-99-3"></span>**[SWS\_PER\_00357]** d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

these.

The [Persistency](#page-9-1) cluster allows for updating and resetting/removing all installed [Key-Value Storages](#page-9-2) and [File Storages](#page-9-5). And the application may also register a callback function that is called after the update of any [Key-Value Storage](#page-9-2) and

*Symbol:* RegisterApplicationDataUpdateCallback(std::function< void(const ara::core::InstanceSpecifier &storage, ara::core::String version)> appDataUpdateCallback)

*Syntax:* void RegisterApplicationDataUpdateCallback (std::function< void(const

*Parameters (in):* appDataUpdateCallback The callback function to be called by Persistency

DataUpdateCallback) noexcept;

*Description:* Registers an application data update callback with Persistency.

Storage(), or OpenFileStorage().

ara::core::InstanceSpecifier &storage, ara::core::String version)> app

The provided callback function will be called by Persistency if an update of stored application

The version that last accessed Persistency is provided as an argument to the callback, as well as the InstanceSpecifier referring to the updated Key-Value Storage or File Storage. Based on this information, the application can decide which updates are actually necessary, e.g. a migration from any older version could be supported, with different steps required for each of

The provided function will be called from the context of UpdatePersistency(), OpenKeyValue

data might be necessary. This decision is based on the Executable versions.

c*[\(RS\\_PER\\_00013,](#page-21-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

100 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

was last accessed.

<span id="page-99-5"></span>after an update of persistent data took place. The function will be called with the shortName path of an updated Key-Value Storage or File Storage, and with the Executable version with which the Persistency

<span id="page-100-2"></span>of the errors defined below, or a vendor specific

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-100-0"></span>**8.4.3 ResetPersistency**

*Kind:* function

*Symbol:* ResetPersistency() *Scope:* namespace ara::per

<span id="page-100-1"></span>**[SWS\_PER\_00358]** d

*Symbol:* UpdatePersistency() *Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

installed.

phase.

*Syntax:* ara::core::Result<void> UpdatePersistency () noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails during the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored

PerErrc::kResourceBusy Returned if ResetPersistency is currently being

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kNotInitialized Returned if this function is called before

This method can be used to update the persistent data of the application during verification

error.

*Description:* Updates all Persistency File Storages and Key-Value Storages after a new manifest was

c*[\(RS\\_PER\\_00013,](#page-21-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

<span id="page-100-3"></span>5

101 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ara::core::Result<void> ResetPersistency () noexcept;

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

update operation.

structural integrity is corrupted.

data fails during the update operation.

or a File Storage is currently in use.

insufficient for the update.

executed, or if RecoverKeyValueStorage or Reset KeyValueStorage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAll Files is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage

ara::core::Initialize or after ara::core::Deinitialize.

of the errors defined below, or a vendor specific

executed, or if RecoverKeyValueStorage or Reset KeyValueStorage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAll Files is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage

ara::core::Initialize or after ara::core::Deinitialize.

or a File Storage is currently in use.

4

*Description:* Resets all File Storages and Key-Value Storages by entirely removing their content.

c*[\(RS\\_PER\\_00009,](#page-20-3) [RS\\_PER\\_00015,](#page-21-4) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1)*

102 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

KeyValueStorage is called next time.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails during the reset operation.

PerErrc::kResourceBusy Returned if UpdatePersistency is currently being

The File Storages and Key-Value Storages will be re-created when OpenFileStorage or Open

PerErrc::kNotInitialized Returned if this function is called before

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/update.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Errors:*

<span id="page-102-0"></span>**8.5 Redundancy Handling**

register the following callback function.

<span id="page-102-1"></span>**8.5.1 RecoveryReportKind**

*Kind:* enumeration *Symbol:* RecoveryReportKind *Scope:* namespace ara::per

*Underlying type:* uint32\_t

<span id="page-102-2"></span>**[SWS\_PER\_00432]** d

The [Persistency](#page-9-1) supports redundant storage of [Key-Value Storages](#page-9-2), [File](#page-9-5) [Storages](#page-9-5), and the [Key-Value Pairs](#page-9-3) and files contained in these. An error in the stored data that can be fixed using the redundantly stored data will be implicitly fixed when the [Key-Value Storage](#page-9-2) or [File Storage](#page-9-5) is accessed, an error is only returned by [Persistency](#page-9-1) when the redundancy fails. To be able to track whether storage errors have been fixed using the available redundancy, the application can

kKeyValueStorageRecoveryFailed= 1 A Key-Value Storage was corrupted, an insufficient

kKeyValueStorageRecovered= 2 A Key-Value Storage was corrupted, but a sufficient

kKeyRecoveryFailed= 3 A set of Key-Value Pairs was corrupted, an

copies. kKeyRecovered= 4 A set of Key-Value Pairs was corrupted, but a

copies. kFileStorageRecoveryFailed= 5 A File Storage was corrupted, an insufficient number

5

103 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reported Elements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reported Elements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

insufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key

sufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements is empty, reportedInstances contains the indices of the affected File Storage copies.

*Syntax:* enum class RecoveryReportKind : uint32\_t {...};

number of valid copies existed. storage contains the short-name path of the File Storage, reported Elements is empty, reportedInstances contains the indices of the affected File Storage copies.

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements contains the list of affected file names, reportedInstances contains the indices of the

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements contains the list of affected file names, reportedInstances contains the indices of the

report errors in the stored data that were corrected using the available redundancy. The function will be called with the shortName path of the affected Key-Value Storage or File Storage in storage and information on what has been corrected, placed in the parameters recoveryReportKind, reported

Elements, and reportedInstances.

affected File Storage or file copies.

affected File Storage or file copies.

4

*Symbol:* RegisterRecoveryReportCallback(std::function< void(const ara::core::InstanceSpecifier

*Syntax:* void RegisterRecoveryReportCallback (std::function< void(const

*Parameters (in):* recoveryReportCallback The callback function to be called by Persistency to

5

104 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

ReportCallback) noexcept;

&storage, ara::per::recoveryReportKind recoveryReportKind, ara::core::Vector<

ara::core::String > reportedElements, ara::core::Vector< uint8 > reportedInstances)> recovery

ara::core::InstanceSpecifier &storage, ara::per::recoveryReportKind recoveryReportKind, ara::core::Vector< ara::core::String > reported Elements, ara::core::Vector< uint8 > reportedInstances)> recovery

*Header file:* #include "ara/per/recovery.h"

<span id="page-103-0"></span>**8.5.2 RegisterRecoveryReportCallback**

ReportCallback)

c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_AP\\_00122\)](#page-15-2)*

*Scope:* namespace ara::per

<span id="page-103-1"></span>**[SWS\_PER\_00433]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/recovery.h"

*Description:* Defines the reported recovery actions.

kFileStorageRecovered= 6 A File Storage was corrupted, but a sufficient

kFileRecoveryFailed= 7 A set of files was corrupted, an insufficient number

kFileRecovered= 8 A set of files was corrupted, but a sufficient number

4

c*[\(RS\\_PER\\_00008,](#page-20-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

105 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

This callback can be used in safety-aware applications to detect actions of the Persistency that

are related to the correctness of the persisted data and the reliability of the storage.

*Description:* Register a recovery reporting callback with persistency.

<span id="page-105-0"></span>**8.6 Handle Classes**

<span id="page-105-1"></span>**8.6.1 SharedHandle Class**

<span id="page-105-4"></span>**[SWS\_PER\_00362]** d

*Kind:* class

*Symbol:* SharedHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-105-3"></span>**[SWS\_PER\_00367]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-105-2"></span>**8.6.1.1 SharedHandle::SharedHandle**

*Symbol:* SharedHandle(SharedHandle &&sh) *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Syntax:* SharedHandle (SharedHandle &&sh) noexcept;

*Parameters (in):* sh The SharedHandle object to be moved.

5

106 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* template <typename T>

*Template param:* typename T –

*Description:* Handle to a File Storage or Key-Value Storage.

*Header file:* #include "ara/per/shared\_handle.h"

This section contains the definition of the handle classes used in the API of the [Per](#page-9-1)[sistency](#page-9-1) cluster. The [ara::per::SharedHandle](#page-105-5) (templated via [typenameT](#page-105-6)) is used to provide shared access to either a [ara::per::KeyValueStorage](#page-49-5) or a [ara::per::FileStorage](#page-67-6), while the [ara::per::UniqueHandle](#page-109-4) (templated via [typenameT](#page-109-5)) is used to provide non-shared access to either a [ara::per::ReadAc-](#page-83-4)

[cessor](#page-83-4) or a [ara::per::ReadWriteAccessor](#page-94-4) to a [File Storage](#page-9-5).

<span id="page-105-6"></span><span id="page-105-5"></span>class SharedHandle final {...};

and can be passed between threads as needed.

Storage() and OpenKeyValueStorage().

A SharedHandle is returned by the functions OpenFileStorage() and OpenKeyValueStorage()

It provides the abstraction that is necessary to allow thread-safe implementation of OpenFile

4

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

The source handle object is invalidated and cannot be used anymore.

The operator bool() shall be used to check the state of a handle object before using any other

*Description:* Move constructor for SharedHandle.

*Symbol:* SharedHandle(const SharedHandle &sh)

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Copy constructor for SharedHandle.

<span id="page-106-0"></span>**8.6.1.2 SharedHandle::operator=**

*Symbol:* operator=(SharedHandle &&sh) *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Move assignment operator for SharedHandle.

operators of the handle object.

<span id="page-106-1"></span>**[SWS\_PER\_00368]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-106-2"></span>**[SWS\_PER\_00370]** d

<span id="page-106-3"></span>**[SWS\_PER\_00369]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

operators of the handle object.

*Syntax:* SharedHandle (const SharedHandle &sh) noexcept;

*Parameters (in):* sh The SharedHandle object to be copied.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* SharedHandle& operator= (SharedHandle &&sh) &noexcept;

*Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

107 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-107-3"></span>**[SWS\_PER\_00398]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Handle state.

<span id="page-107-1"></span>**8.6.1.4 SharedHandle::Operator->**

*Scope:* class ara::per::SharedHandle *Syntax:* T\* operator-> () noexcept;

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-107-2"></span>**[SWS\_PER\_00363]** d

*Kind:* function *Symbol:* operator->()

*Symbol:* operator=(const SharedHandle &sh) *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-107-0"></span>**8.6.1.3 SharedHandle::operator bool**

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Syntax:* explicit operator bool () const noexcept;

(e.g. after a move operation).

*Description:* Copy assignment operator for SharedHandle.

*Syntax:* SharedHandle& operator= (const SharedHandle &sh) &noexcept; *Parameters (in):* sh The SharedHandle object to be copied. *Return value:* SharedHandle & The moved SharedHandle object.

c*[\(RS\\_PER\\_00004,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

5

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

109 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* T \* –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant arrow operator.

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Constant arrow operator.

<span id="page-108-0"></span>**8.6.1.5 SharedHandle::Operator\***

*Scope:* class ara::per::SharedHandle *Syntax:* T& operator\* () noexcept;

*Return value:* T & –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant dereference operator.

*Syntax:* const T\* operator-> () const noexcept; *Return value:* const T \* –

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-108-1"></span>**[SWS\_PER\_00364]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-108-2"></span>**[SWS\_PER\_00402]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-108-3"></span>**[SWS\_PER\_00403]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-109-3"></span>**[SWS\_PER\_00359]** d

<span id="page-109-2"></span>**[SWS\_PER\_00371]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* class

*Symbol:* UniqueHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-109-1"></span>**8.6.2.1 UniqueHandle::UniqueHandle**

*Symbol:* UniqueHandle(UniqueHandle &&uh) *Scope:* class ara::per::UniqueHandle

*Syntax:* UniqueHandle (UniqueHandle &&uh) noexcept;

*Parameters (in):* uh The UniqueHandle object to be moved.

5

110 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* template <typename T>

*Template param:* typename T –

*Description:* Handle to a ReadAccessor or ReadWriteAccessor.

OpenFileReadWrite().

*Header file:* #include "ara/per/unique\_handle.h"

<span id="page-109-0"></span>**8.6.2 UniqueHandle Class**

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Constant dereference operator.

*Syntax:* const T& operator\* () const noexcept; *Return value:* const T & –

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

A UniqueHandle is returned by the functions OpenFileReadOnly(), OpenFileWriteOnly(), and

<span id="page-109-5"></span><span id="page-109-4"></span>class UniqueHandle final {...};

4

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

The operator bool() shall be used to check the state of a handle object before using any other

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Move constructor for UniqueHandle.

*Symbol:* UniqueHandle(const UniqueHandle &)

*Header file:* #include "ara/per/unique\_handle.h"

*Scope:* class ara::per::UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-110-0"></span>**8.6.2.2 UniqueHandle::operator=**

*Symbol:* operator=(UniqueHandle &&uh) *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Description:* Move assignment operator for UniqueHandle.

operators of the handle object.

<span id="page-110-2"></span>**[SWS\_PER\_00373]** d

<span id="page-110-1"></span>**[SWS\_PER\_00372]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-110-3"></span>**[SWS\_PER\_00374]** d

*Kind:* function

operators of the handle object.

*Syntax:* UniqueHandle (const UniqueHandle &)=delete;

*Description:* The copy constructor for UniqueHandle shall not be used.

*Syntax:* UniqueHandle& operator= (UniqueHandle &&uh) &noexcept;

*Parameters (in):* uh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

111 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Kind:* function

*Symbol:* operator=(const UniqueHandle &) *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

c*[\(RS\\_PER\\_00002,](#page-19-2) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-111-3"></span>**[SWS\_PER\_00399]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Handle state.

<span id="page-111-1"></span>**8.6.2.4 UniqueHandle::Operator->**

*Scope:* class ara::per::UniqueHandle *Syntax:* T\* operator-> () noexcept;

*Return value:* T \* –

*Header file:* #include "ara/per/unique\_handle.h"

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-111-2"></span>**[SWS\_PER\_00360]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-111-0"></span>**8.6.2.3 UniqueHandle::operator bool**

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Syntax:* explicit operator bool () const noexcept;

(e.g. after a move operation).

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

5

112 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* UniqueHandle& operator= (const UniqueHandle &)=delete;

*Description:* The copy assignment operator for UniqueHandle shall not be used.

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

113 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Non-constant arrow operator.

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Description:* Constant arrow operator.

<span id="page-112-0"></span>**8.6.2.5 UniqueHandle::Operator\***

*Scope:* class ara::per::UniqueHandle *Syntax:* T& operator\* () noexcept;

*Return value:* T & –

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant dereference operator.

*Syntax:* const T\* operator-> () const noexcept; *Return value:* const T \* –

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-112-1"></span>**[SWS\_PER\_00361]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-112-2"></span>**[SWS\_PER\_00400]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-112-3"></span>**[SWS\_PER\_00401]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Constant dereference operator.

*Syntax:* const T& operator\* () const noexcept; *Return value:* const T & –

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-2) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

The [Persistency](#page-9-1) cluster implements an error handling based on ara::core::- Result. The errors supported by the [Persistency](#page-9-1) cluster are listed in section [8.7.1.](#page-114-1)

*Syntax:* enum class PerErrc : ara::core::ErrorDomain::CodeType {...};

kStorageNotFound= 1 The requested Key-Value Storage or File Storage is

Key-Value Storage.

configured read-only.

a File Storage is corrupted.

for the whole File Storage.

initial value is available.

resource is currently busy.

after ara::core::Deinitialize().

than the current size of the file).

access rights. kIntegrityCorrupted= 5 The structural integrity of the storage could not be

<span id="page-114-4"></span>kValidationFailed= 6 The validation of redundancy measures failed for a

kEncryptionFailed= 7 The encryption or decryption failed for a single key,

kDataTypeMismatch= 8 The provided data type does not match the stored data type. kInitValueNotAvailable= 9 The operation could not be performed because no

kResourceBusy= 10 The operation could not be performed because the

<span id="page-114-3"></span>kOutOfStorageSpace= 12 The allocated storage quota was exceeded. kFileNotFound= 13 The requested file cannot be not found in the File Storage. kNotInitialized= 14 A function of Persistency or a method of one of its

kInvalidPosition= 15 SetPosition tried to move to a position that is not

5

115 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

kKeyNotFound= 2 The provided key cannot be not found in the

kPhysicalStorageFailure= 4 An error occurred when accessing the physical

kIllegalWriteAccess= 3 Opening a file for writing or changing, or

not configured in the AUTOSAR model.

synchronizing a key failed, because the storage is

storage, e.g. because of a corrupted file system or corrupted hardware, or because of insufficient

established. This can happen when the internal structure of a Key-Value Storage or the meta data of

single key, for the whole Key-Value Storage, for a single file, or for the whole File Storage.

for the whole Key-Value Storage, for a single file, or

classes was called before ara::core::Initialize() or

reachable (i.e. which is smaller than zero or greater

<span id="page-114-0"></span>**8.7 Errors**

<span id="page-114-1"></span>**8.7.1 PerErrc**

<span id="page-114-2"></span>**[SWS\_PER\_00311]** d

*Kind:* enumeration *Symbol:* PerErrc

*Scope:* namespace ara::per

*Underlying type:* ara::core::ErrorDomain::CodeType

4

is free to define additional errors starting from 256.

*Syntax:* constexpr const ara::core::ErrorDomain& GetPerDomain () noexcept;

*Return value:* const ara::core::ErrorDomain & The global PerErrorDomain object.

*Symbol:* MakeErrorCode(PerErrc code, ara::core::ErrorDomain::SupportDataType data)

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode (PerErrc code,

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

ara::core::ErrorDomain::SupportDataType data) noexcept;

5

116 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

data Vendor defined data associated with the error.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the errors for Persistency.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the global PerErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

c*[\(RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00127\)](#page-15-1)*

<span id="page-115-0"></span>**8.7.2 GetPerDomain**

<span id="page-115-3"></span>**[SWS\_PER\_00352]** d

*Kind:* function *Symbol:* GetPerDomain() *Scope:* namespace ara::per

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-115-1"></span>**8.7.3 MakeErrorCode**

*Kind:* function

*Scope:* namespace ara::per

<span id="page-115-2"></span>**[SWS\_PER\_00351]** d

kIsEof= 16 The application tried to read from the end of the file

kInvalidSize= 18 SetFileSize tried to set a new size that is bigger than the current file size.

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

kInvalidOpenMode= 17 Opening a file failed because the requested

or from an empty file.

combination of OpenModes is invalid.

4

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-116-0"></span>**8.7.4 PerException Class**

<span id="page-116-4"></span>**[SWS\_PER\_00354]** d

<span id="page-116-3"></span>**[SWS\_PER\_00355]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-116-2"></span>**8.7.5 PerErrorDomain Class**

*Kind:* class *Symbol:* PerException *Scope:* namespace ara::per *Base class:* ara::core::Exception

c*[\(RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00127\)](#page-15-1)*

<span id="page-116-1"></span>**8.7.4.1 PerException::PerException**

*Scope:* class ara::per::PerException

*Header file:* #include "ara/per/per\_error\_domain.h"

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* class PerException : public Exception {...};

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Exception type thrown by Persistency classes.

*Symbol:* PerException(ara::core::ErrorCode errorCode)

*Header file:* #include "ara/per/per\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

check the errors returned via ara::core::Result.

*Parameters (in):* errorCode The error code.

*Description:* Construct a new Persistency exception object containing an error code.

*Syntax:* explicit PerException (ara::core::ErrorCode errorCode) noexcept;

The error handling requires an ara::core::ErrorDomain, which can be used to

117 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Creates an error code.

<span id="page-117-2"></span>**[SWS\_PER\_00312]** d

*Kind:* class

*Symbol:* PerErrorDomain *Scope:* namespace ara::per *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0101

c*[\(RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00127\)](#page-15-1)*

<span id="page-117-0"></span>**8.7.5.1 PerErrorDomain::Errc**

*Kind:* type alias *Symbol:* Errc

*Derived from:* PerErrc

*Scope:* class ara::per::PerErrorDomain

*Syntax:* using Errc = PerErrc;

<span id="page-117-1"></span>**8.7.5.2 PerErrorDomain::Exception**

*Scope:* class ara::per::PerErrorDomain

*Syntax:* using Exception = PerException; *Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Alias for the exception base class.

118 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Alias for the error code value enumeration.

<span id="page-117-3"></span>**[SWS\_PER\_00411]** d

c*[\(RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-117-4"></span>**[SWS\_PER\_00412]** d

c*[\(RS\\_AP\\_00122\)](#page-15-2)*

*Kind:* type alias *Symbol:* Exception

*Derived from:* PerException

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the error domain for Persistency.

*Syntax:* class PerErrorDomain final : public ErrorDomain {...};

<span id="page-118-0"></span>**8.7.5.3 PerErrorDomain::PerErrorDomain**

*Scope:* class ara::per::PerErrorDomain *Syntax:* PerErrorDomain () noexcept;

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Creates a PerErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-118-3"></span>**[SWS\_PER\_00313]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* PerErrorDomain()

<span id="page-118-1"></span>**8.7.5.4 PerErrorDomain::Name**

*Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the name of the error domain.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* const char\* Name () const noexcept override;

*Return value:* const char \* The name of the error domain.

<span id="page-118-6"></span>**[SWS\_PER\_00353]** dPerErrorDomain::Name shall return the NUL-terminated string

5

119 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-118-4"></span>**[SWS\_PER\_00314]** d

*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

"Per".c*[\(RS\\_PER\\_00001\)](#page-18-0)*

<span id="page-118-5"></span>**[SWS\_PER\_00315]** d

*Kind:* function

<span id="page-118-2"></span>**8.7.5.5 PerErrorDomain::Message**

*Symbol:* Message(CodeType errorCode) *Scope:* class ara::per::PerErrorDomain

4

*Syntax:* const char\* Message (CodeType errorCode) const noexcept override;

*Return value:* const char \* The message associated with the error code.

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

120 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-119-1"></span>**[SWS\_PER\_00350]** d

*Kind:* function

*Return value:* None *Thread Safety:* no

c*[\(RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121\)](#page-15-0)*

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-119-0"></span>**8.7.5.6 PerErrorDomain::ThrowAsException**

*Scope:* class ara::per::PerErrorDomain

override;

*Header file:* #include "ara/per/per\_error\_domain.h"

*Description:* Returns the message associated with the error code.

<span id="page-120-0"></span>**9 Service Interfaces**

The [Persistency](#page-9-1) cluster does not provide any service interfaces via ara::com.

<span id="page-121-0"></span>**A Mentioned Class Tables**

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Class CppImplementationDataType* (abstract)

C++ language binding **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

**Tags:**

internalBehavior AdaptiveSwcInternal Behavior

namespace (ordered)

atp.Status=draft

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

atp.recommendedPackage=AdaptiveApplicationSwComponentTypes

*Note* This meta-class represents the ability to support the formal modeling of application software on the

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table A.1: AdaptiveApplicationSwComponentType**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

5

122 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

semantics.

declaration.

SymbolProps \* aggr This aggregation allows for the definition an own

Type.

**Stereotypes:** atpVariation

**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-136-2)*

*Subclasses* CustomCppImplementationDataType, [StdCppImplementationDataType](#page-139-1)

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-136-2)*, *SwComponentType*

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

<span id="page-121-1"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-121-2"></span>vh.latestBindingTime=preCompileTime

Behavior.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName, internal

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

**Tags:**vh.latestBindingTime=preCompileTime

adaptive platform.

atp.Status=draft

**Tags:**

AdaptiveApplicationSwComponentType for the AUTOSAR

4

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

<span id="page-122-0"></span>**Table A.2: CppImplementationDataType**

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

5

123 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

CppImplementationDataType is contributed to the

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

provided and larger then 0.

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

Type and cryptoAlgId.

contains "Undefined" then mSlotCapacity must be

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

0..1 ref This reference shall be defined to define a type reference

**Tags:**atp.Status=draft

of template arguments **Tags:**atp.Status=draft

language binding.

(a.k.a. typedef). **Tags:**atp.Status=draft

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

CppTemplateArgument \* aggr This aggreation allows for the specification of properties

*Class CppImplementationDataType* (abstract)

CppImplementation DataTypeElement

typeReference [CppImplementation](#page-121-2) [DataType](#page-121-2)

*Class* **CryptoKeySlot**

allocateShadow

cryptoObject Type

keySlotAllowed Modification

keySlotContent AllowedUsage

Copy

**Tags:**

atp.Status=draft

CryptoKeySlotAllowed

CryptoKeySlotContent AllowedUsage

Modification

atp.ManifestKind=MachineManifest

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-136-2) Attribute Type Mult. Kind Note*

subElement (ordered)

template Argument (ordered)

4

<span id="page-123-4"></span>**Table A.3: CryptoKeySlot**

<span id="page-123-0"></span>**Table A.4: CryptoKeySlotUsageEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

TimeValue 0..1 attr This attribute describes the minimum timer resolution

context.

0..1 attr Version of the executable.

**Table A.5: Executable**

124 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

platform implementation.

the enclosing Executable.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

0..1 attr This attribute defines whether the keySlot is exclusively

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

*Class* **CryptoKeySlot** slotType CryptoKeySlotType Enum

*Literal Description*

*Class* **Executable**

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

**Tags:**

atp.Status=draft

ExecutionState ReportingBehavior

RootSwComponent Prototype

Enum

<span id="page-123-3"></span>version [StrongRevisionLabel](#page-139-0) [String](#page-139-0)

*Enumeration* **CryptoKeySlotUsageEnum**

<span id="page-123-1"></span>encryption Key slot usage for enryption

<span id="page-123-2"></span>verification Key slot usage for verification

*Note* This enum defines the possible roles of the keySlotUsage.

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.Status=draft

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-136-2) Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

*Literal Description*

*Class* **PersistencyDataElement**

provided Interface

provided Required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-124-1"></span>*MultilanguageReferrable*, *[PortPrototype](#page-134-1)*, *[Referrable](#page-136-2)*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-124-0"></span>**Table A.6: PPortPrototype**

**Table A.7: PRPortPrototype**

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[PortPrototype](#page-134-1)*, *[Referrable](#page-136-2)*

**Stereotypes:** isOfType

PortInterface 0..1 tref This represents the PortInterface used to type the PRPort Prototype

<span id="page-124-3"></span>**Stereotypes:** isOfType

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-124-2"></span>**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.Status=draft

and provides an initial value. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

<span id="page-124-5"></span>delete The update strategy is to delete all values on the level of the respective collection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Referrable*, *[PersistencyInterfaceElement](#page-129-1)*, *[Referrable](#page-136-2)*

the context of the enclosing PersistencyKeyValueStorageInterface.

*Note* This enumeration provides possible values for the update strategy on interface/storage level.

keepExisting The update strategy is to keep the existing values on the level of the respective collection.

<span id="page-124-4"></span>**Table A.8: PersistencyCollectionLevelUpdateStrategyEnum**

*Note* This meta-class represents the ability to formally specify a piece of data that is subject to persistency in

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

5

125 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

PersistencyDataElement represents also a key-value pair of the deployed PersistencyKeyValueStorage

<span id="page-125-3"></span>4

**Table A.9: PersistencyDataElement**

*Note* This meta-class represents the ability to define port-specific attributes for supporting use cases of data

<span id="page-125-4"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

<span id="page-125-0"></span>**Table A.10: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

*Element*, *[Referrable](#page-136-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

**Table A.11: PersistencyDeployment**

126 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-125-6"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-125-5"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

Deployment.

PersistencyDeployment.

handle redundancy. **Tags:**atp.Status=draft

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

1 ref This refrence represents the PersistencyDataElement for

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

which the PersistencyDataRequiredComSpec applies.

value for the PersistencyDataElement referenced by the

allowed at deployment time for the enclosing Persistency

guaranteed at deployment time for the enclosing

of the respective PersistencyDeployment as a whole.

\* aggr This aggregation represents the chosen approaches to

1 attr This attribute shall be used to specify the update strategy

enclosing PersistencyDataRequiredComSpec

*Class* **PersistencyDataElement**

*Base ARObject*, *RPortComSpec*

[Element](#page-124-2)

*Class PersistencyDeployment* (abstract)

persistency.

maximum AllowedSize

minimum SustainedSize

<span id="page-125-1"></span>redundancy Handling

**Tags:**atp.Status=draft

[PersistencyRedundancy](#page-133-0)

<span id="page-125-2"></span>[LevelUpdateStrategy](#page-124-3)

[Handling](#page-133-0)

updateStrategy [PersistencyCollection](#page-124-3)

[Enum](#page-124-3)

*Subclasses* [PersistencyFileStorage,](#page-128-1) [PersistencyKeyValueStorage](#page-130-1) *Attribute Type Mult. Kind Note*

dataElement [PersistencyData](#page-124-2)

– – – – –

persistency on the required side.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

*Class* **PersistencyDataRequiredComSpec**

**Tags:**atp.Status=draft

<span id="page-126-0"></span>0..1 attr This attribute can be used to specify the update strategy

<span id="page-126-2"></span>of the respective PersistencyDeploymentElement.

*Class PersistencyDeploymentElement* (abstract)

**Tags:**atp.Status=draft

*Subclasses* [PersistencyFile,](#page-127-1) [PersistencyKeyValuePair](#page-129-2)

<span id="page-126-5"></span>[LevelUpdateStrategy](#page-127-7)

and a CryptoKeySlot.

atp.Status=draft

updateStrategy [PersistencyElement](#page-127-7)

[Enum](#page-127-7)

**Tags:**

keySlotUsage [CryptoKeySlotUsage](#page-123-4) [Enum](#page-123-4)

<span id="page-126-3"></span>[Element](#page-126-0)

CryptoKeySlot.

atp.Status=draft

**Tags:**

persistency Deployment Element

elements of a PersistencyDeployment.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-136-2)*

*Class* **PersistencyDeploymentElementToCryptoKeySlotMapping**

atp.recommendedPackage=FCInteractions

*Attribute Type Mult. Kind Note*

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=FCInteractions

<span id="page-126-4"></span>[PersistencyDeployment](#page-126-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

**Table A.12: PersistencyDeploymentElement**

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeploymentElement

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

cryptoKeySlot [CryptoKeySlot](#page-122-0) 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeployment and a

*Base ARElement*, *ARObject*, *CollectableElement*, *FunctionalClusterInteractsWithFunctionalClusterMapping*,

cryptoKeySlot [CryptoKeySlot](#page-122-0) 0..1 ref This reference represents the mapped CryptoKeySlot.

5

127 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-136-2)*, *UploadablePackageElement*

**Tags:**atp.Status=draft

**Table A.13: PersistencyDeploymentElementToCryptoKeySlotMapping**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-136-2)*, *UploadablePackageElement*

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-126-1"></span>case of verification.

Deployment.

0..1 attr This attribute defines the role of the keySlot assignment.

0..1 ref This reference represents the mapped Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

0..1 attr This attribute defines the role of the keySlot assignment.

4

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This enumeration provides possible values for the update strategy on element level.

<span id="page-127-6"></span>delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-126-0)*, *[Referrable](#page-136-2)*

<span id="page-127-9"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-127-8"></span>fileName String 1 attr This attribute holds filename part of the storage location

<span id="page-127-0"></span>**Table A.16: PersistencyFile**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

5

128 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

content of the PersistencyFile.

**Tags:**atp.Status=draft

for the PersistencyFile, e.g. file on the file system.

<span id="page-127-4"></span>**Tags:**atp.EnumerationLiteralIndex=2

<span id="page-127-5"></span>**Tags:**atp.EnumerationLiteralIndex=1 overwrite The update strategy is to overwrite the respective data item. **Tags:**atp.EnumerationLiteralIndex=0

atp.recommendedPackage=PersistencyFiles

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

behavior for accessing the represented file at run-time.

*Attribute Type Mult. Kind Note*

<span id="page-127-2"></span>**Table A.14: PersistencyDeploymentToCryptoKeySlotMapping**

<span id="page-127-1"></span>**Table A.15: PersistencyElementLevelUpdateStrategyEnum**

<span id="page-127-3"></span>[PersistencyDeployment](#page-125-0) 1 ref This reference represents the mapped Persistency Deployment.

**Tags:**atp.Status=draft

<span id="page-127-7"></span>case of verification.

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

**Tags:**atp.Status=draft

keySlotUsage [CryptoKeySlotUsage](#page-123-4) [Enum](#page-123-4)

*Literal Description*

*Class* **PersistencyFile**

**Tags:**

*Class* **PersistencyFileElement**

**Tags:**atp.Status=draft

atp.Status=draft

persistency Deployment

4

<span id="page-128-5"></span>contentUri UriString 1 attr This attribute represents the URI that identifies the initial

<span id="page-128-4"></span>fileName String 1 attr This attribute holds filename part of the storage location

<span id="page-128-1"></span>**Table A.17: PersistencyFileElement**

*Note* This meta-class comes with the ability to define a collection of single files (directory) that creates the

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.18: PersistencyFileStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

fileElement [PersistencyFileElement](#page-127-0) \* aggr This aggregation represents the collection of Persistency

**Table A.19: PersistencyFileStorageInterface**

129 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-129-0)*, *PortInterface*,

FileStorageInterface. **Tags:**atp.Status=draft

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

<span id="page-128-3"></span>file [PersistencyFile](#page-127-1) \* aggr This aggregation represents the collection of files

uri UriString 1 attr This attribute holds the storage location for the

deployment-side counterpart to a PortPrototype typed by a PersistencyFileStorageInterface.

*[PersistencyDeployment](#page-125-0)*, *[Referrable](#page-136-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

<span id="page-128-0"></span>system.

**Tags:**atp.Status=draft

content of the PersistencyFile.

for the PersistencyFileProxy, e.g. file on the file system.

aggregated by the PersistencyFileStorage.

PersistencyFileStorage, e.g. a directory on the file

FileStorages in the context of the enclosing Persistency

for the handling of files at run-time in the context of the

enclosing PersistencyFileStorageInterface.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[PersistencyInterfaceElement](#page-129-1)*, *[Referrable](#page-136-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

atp.recommendedPackage=PersistencyFileStorages

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyFileStorageInterfaces

*Class* **PersistencyFileElement**

*Class* **PersistencyFileStorage**

**Tags:**

atp.Status=draft

*Class* **PersistencyFileStorageInterface**

atp.Status=draft

*Attribute Type Mult. Kind Note*

<span id="page-128-2"></span>*[Referrable](#page-136-2)*

maxNumberOf Files

files. **Tags:**

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class PersistencyInterface* (abstract)

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

[PersistencyRedundancy](#page-133-0)

<span id="page-129-5"></span>[LevelUpdateStrategy](#page-124-3)

*Class PersistencyInterfaceElement* (abstract)

persistency use cases. **Tags:**atp.Status=draft

<span id="page-129-6"></span>[LevelUpdateStrategy](#page-127-7)

*Subclasses* [PersistencyDataElement,](#page-124-2) [PersistencyFileElement](#page-127-0) *Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-136-2)*

<span id="page-129-0"></span>cases.

redundancy [PersistencyRedundancy](#page-132-5) [Enum](#page-132-5)

updateStrategy [PersistencyCollection](#page-124-3)

updateStrategy [PersistencyElement](#page-127-7)

[Enum](#page-127-7)

*Class* **PersistencyKeyValuePair**

of persistency. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

[Enum](#page-124-3)

[Handling](#page-133-0)

minimum SustainedSize

<span id="page-129-4"></span>redundancy Handling

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* [PersistencyFileStorageInterface,](#page-128-0) [PersistencyKeyValueStorageInterface](#page-130-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-136-2)*

<span id="page-129-1"></span>**Table A.20: PersistencyInterface**

*Note* This meta-class provides the abstract ability to define an element of a PortInterface for the support of

<span id="page-129-2"></span>**Table A.21: PersistencyInterfaceElement**

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

5

130 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-126-0)*, *[Referrable](#page-136-2)*

<span id="page-129-7"></span><span id="page-129-3"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

Interface.

required at design time for the enclosing Persistency

0..1 attr This attribute represents a requirement towards the

\* aggr This aggregation represents the chosen approaches to handle redundancy for the various use cases

0..1 attr This attribute can be used to specify the update strategy

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyInterfaceElement.

of the respective PersistencyInterface as a whole.

redundancy of storage.

implemented by subclasses **Tags:**atp.Status=draft

value for the value side of the key-value pair. Please note that it does not make sense to configure an initial value if the PersistencyDeploymentElement.updateStrategy is set

1 ref This reference represents the data type applicable for the

\* aggr This aggregation represents the key-value-pairs owned by the enclosing PersistencyKeyValueStorage.

\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

tha aggregation of PersistencyDataElement.

KeyValueStorageInterface. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value storage in addition to the types already determined from

<span id="page-130-0"></span>PersistencyKeyValueStorage, e.g. file on the file system.

4

<span id="page-130-5"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the ability to define an initial

<span id="page-130-1"></span>**Table A.22: PersistencyKeyValuePair**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.23: PersistencyKeyValueStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table A.24: PersistencyKeyValueStorageInterface**

131 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-129-0)*, *PortInterface*,

uri UriString 0..1 attr This attribute holds the storage location for the

<span id="page-130-3"></span>*[PersistencyDeployment](#page-125-0)*, *[Referrable](#page-136-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key-value storage on deployment level.

atp.recommendedPackage=PersistencyKeyValueStorages

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyKeyValueStorageInterfaces

to the value delete. **Tags:**atp.Status=draft

value of the key-value pair. **Tags:**atp.Status=draft

*Class* **PersistencyKeyValuePair**

<span id="page-130-4"></span>valueDataType AbstractImplementation DataType

*Class* **PersistencyKeyValueStorage**

atp.Status=draft

*Class* **PersistencyKeyValueStorageInterface**

atp.Status=draft

*Attribute Type Mult. Kind Note*

AbstractImplementation

*[Referrable](#page-136-2)*

<span id="page-130-2"></span>[Element](#page-124-2)

<span id="page-130-6"></span>DataType

dataElement [PersistencyData](#page-124-2)

dataTypeFor Serialization

data. **Tags:**

*Attribute Type Mult. Kind Note*

**Tags:**

keyValuePair [PersistencyKeyValue](#page-129-2) [Pair](#page-129-2)

*Class PersistencyPortPrototypeToDeploymentMapping* (abstract)

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToFileStorageMapping**

level to a given PortPrototype.

*Element*, *UploadablePackageElement Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToKeyValueStorageMapping**

*Element*, *UploadablePackageElement Attribute Type Mult. Kind Note*

**Tags:**

storage. **Tags:**

[Storage](#page-130-1)

keyValue Storage

atp.Status=draft

[PersistencyKeyValue](#page-130-1)

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

Process, and a specific subclass of PersistencyDeployment.

*Note* This abstract bas class implements the shared functionality of all mapping between a PortPrototype, a

*Element*, *[Referrable](#page-136-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement Subclasses* [PersistencyPortPrototypeToFileStorageMapping,](#page-131-2) [PersistencyPortPrototypeToKeyValueStorageMapping](#page-131-1)

<span id="page-131-0"></span>**Tags:**atp.Status=draft

ExecutableInstanceRef

<span id="page-131-2"></span>for the mapping. **Tags:**atp.Status=draft

**InstanceRef implemented by:**PortPrototypeIn

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

portPrototype [PortPrototype](#page-134-1) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-134-0) 1 ref This reference represents the process required as context

**Table A.25: PersistencyPortPrototypeToDeploymentMapping**

*Note* This meta-class represents the ability to define a mapping between a collection of files on deployment

atp.recommendedPackage=PersistencyPortPrototypeToFileStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

fileStorage [PersistencyFileStorage](#page-128-1) 1 ref This reference represents the mapped file storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Table A.26: PersistencyPortPrototypeToFileStorageMapping**

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key-value

atp.recommendedPackage=PersistencyPortPrototypeToKeyValueStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

**Table A.27: PersistencyPortPrototypeToKeyValueStorageMapping**

132 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-131-0)*, *[Referrable](#page-136-2)*, *UploadableExclusivePackage*

1 ref This reference represents the mapped key-value storage.

**Tags:**atp.Status=draft

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-131-0)*, *[Referrable](#page-136-2)*, *UploadableExclusivePackage*

<span id="page-131-1"></span>**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Class PersistencyRedundancyChecksum* (abstract)

*Subclasses* [PersistencyRedundancyCrc,](#page-132-2) [PersistencyRedundancyHash](#page-133-6) *Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-133-0)*

*Class* **PersistencyRedundancyCrc**

**Tags:**atp.Status=draft

*Enumeration* **PersistencyRedundancyEnum**

level.

level.

decisions.

integrator decisions.

*Literal Description*

<span id="page-132-1"></span>redundantPer Element

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.Status=draft

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=2

key-value storage or on file level of a file storage.

storage level.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* Abstract class that defines the common attributes for implementations of redundancy.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-132-6)*, *[PersistencyRedundancyHandling](#page-133-0)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

<span id="page-132-3"></span>algorithmFamily String 1 attr This attribute identifies the algorithm family that is used to

<span id="page-132-4"></span>length PositiveInteger 1 attr This attribute describes the length of the CRC/Hash in the

**Table A.28: PersistencyRedundancyChecksum**

<span id="page-132-5"></span>**Table A.29: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-132-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency storage

**Table A.30: PersistencyRedundancyEnum**

133 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

The nature of the redundant persistent storage is not further qualified and subject to integrator

This value represents the requirement that redundancy measures are applied on key-value level of a

The nature of the redundancy used on the persistent storage is not further qualified and subject to

<span id="page-132-6"></span>execute the CRC/Hash.

<span id="page-132-2"></span>unit bits.

<span id="page-133-0"></span>0..1 attr This attribute controls the scope in which the redundancy

<span id="page-133-1"></span>handling is applied.

**Table A.31: PersistencyRedundancyHandling**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This meta-class provides values to control the scope of redundancy measures in the persistency

The redundancy handling shall be applied on element level (key-value pair and file).

<span id="page-133-6"></span>**Table A.32: PersistencyRedundancyHandlingScopeEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-132-6)*, *[PersistencyRedundancyHandling](#page-133-0)*

*Note* This meta-class formally describes the usage of a Hash for the implementation of redundancy.

<span id="page-133-7"></span>PositiveInteger 0..1 attr Length of the initialization vector.

<span id="page-133-5"></span>**Table A.33: PersistencyRedundancyHash**

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

5

134 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

The redundancy handling shall be applied on storage (key-value storage and file storage) level.

*Class PersistencyRedundancyHandling* (abstract)

**Tags:**atp.Status=draft

[HandlingScopeEnum](#page-133-1)

deployment

*Class* **PersistencyRedundancyHash**

**Tags:**atp.Status=draft

*Class* **PersistencyRedundancyMOutOfN**

access to the data. **Tags:**atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-133-0)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

**Tags:**atp.Status=draft

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Base ARObject*

<span id="page-133-4"></span>scope [PersistencyRedundancy](#page-133-1)

*Literal Description*

persistency Redundancy HandlingScope Element

<span id="page-133-3"></span><span id="page-133-2"></span>persistency Redundancy HandlingScope Storage

initialization VectorLength

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses [PersistencyRedundancyChecksum](#page-132-6)*, [PersistencyRedundancyMOutOfN](#page-133-5)

4

<span id="page-134-3"></span>m PositiveInteger 1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-134-2"></span>n PositiveInteger 1 attr This attribute represents the "N" coordinate in the "M out

<span id="page-134-1"></span>**Table A.34: PersistencyRedundancyMOutOfN**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-136-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-136-2)*, *UploadablePackageElement*

5

135 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**Table A.35: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

of N" scheme.

of N" scheme.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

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

<span id="page-134-0"></span>**Tags:**

atp.Status=draft

triggerPort Annotation existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

*Attribute Type Mult. Kind Note*

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

4

executable [Executable](#page-123-0) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-135-0"></span>**Table A.36: Process**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

**Table A.37: RPortPrototype**

136 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent

**Stereotypes:** isOfType

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

design ProcessDesign 0..1 ref This reference represents the identification of the

*Class* **Process**

deterministic Client

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

required Interface ModeDeclarationGroup

StateDependentStartup

*Note* Component port requiring a certain port interface.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-134-1)*, *[Referrable](#page-136-2)*

Prototype

Config

*Class* **RPortPrototype**

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

\* ref Each SoftwareCluster can reserve the usage of a given

0..1 aggr This aggregation handles conflicts. If it yields true then the SoftwareCluster shall not be installed.

**Stereotypes:** atpSplitable

definition of the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Splitkey=containedARElement

atp.Splitkey=conflictsTo atp.Status=draft

allowed to use it **Tags:**atp.Status=draft

**Tags:**

**Tags:**

5

137 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

atp.Status=draft

ARElement \* ref This reference represents the collection of model

functionGroup such that no other SoftwareCluster is

elements that cannot derive from UploadablePackage Element and that contribute to the completeness of the

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

claimed FunctionGroup

contained ARElement

*Class* **SoftwareCluster**

**Tags:**

Prototype

conflictsTo SoftwareCluster

atp.Status=draft

*Element*, *[Referrable](#page-136-2)*

ModeDeclarationGroup

DependencyFormula

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

EventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwareClusters

shall contain all software and configuration for a given purpose.

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-136-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

<span id="page-136-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, PduActivationRoutingGroup, PncMapping Ident, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, SomeipRequired

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-136-1"></span>**Table A.38: Referrable**

*Note* This meta-class represents the ability to define an uploadable software-package, i.e. the SoftwareCluster

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

4

FibexElement \* ref This allows for referencing FibexElements that need to be

**Tags:**

[Process](#page-134-0) \* ref This reference represent the processes contained in the

**Tags:**

Cluster.

**Tags:**

atp.Status=draft

**Tags:**atp.Status=draft

respective license. **Tags:**atp.Status=draft

the SoftwareCluster. **Stereotypes:** atpSplitable

atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**

design SoftwareClusterDesign \* ref This reference represents the identification of all Software

license Documentation \* ref This attribute allows for the inclusion of the the full text of

releaseNotes Documentation 0..1 ref This attribute allows for the explanations of changes since

typeApproval String 0..1 attr This attribute carries the homologation information that

5

138 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

atp.Status=draft

enclosing SoftwareCluster. **Tags:**atp.Status=draft

atp.Splitkey=dependsOn atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

**Stereotypes:** atpSplitable

atp.Splitkey=diagnosticAddress

**Tags:**atp.Status=draft

considered in the context of a SoftwareCluster.

\* ref This reference identifies model elements that are required to complete the manifest content. **Stereotypes:** atpSplitable

atp.Splitkey=containedPackageElement

0..1 aggr This aggregation can be taken to identify a dependency for the enclosing SoftwareCluster. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the collection of diagnostic addresses that apply for the SoftwareCluster.

0..1 ref This reference represents the definition of the diagnostic

\* ref This reference identifies AdaptiveModuleInstantiations

atp.Splitkey=moduleInstantiation

ClusterDesigns applicable for the enclosing Software

extract applicable to the referencing SoftwareCluster

a license of the enclosing SoftwareCluster. In many cases open source licenses require the inclusion of the full license text to any software that is released under the

that need to be included with the SoftwareCluster in order to establish infrastructure required for the installation of

the previous version. The list of changes might require

the creation of multiple paragraphs of test.

may be specific for a given country.

*Class* **SoftwareCluster**

dependsOn SoftwareCluster

UploadablePackage

DependencyFormula

SoftwareCluster DiagnosticAddress

DiagnosticContribution

AdaptiveModule Instantiation

Set

Element

containedFibex Element

contained Package Element

contained Process

diagnostic Address

diagnostic Extract

module Instantiation

4

<span id="page-138-1"></span>**Table A.39: SoftwareCluster**

AUTOSAR vendor list.

1 attr This attribute can be used to describe a version

vendor's signature. **Tags:**atp.Status=draft

1 ref This reference identifies the certificate that represents the

information for the enclosing SoftwareCluster.

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

SoftwareCluster for which the enclosing SoftwarePackage

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

for the switch between the already installed and the

**InstanceRef implemented by:**FunctionGroupStateIn

1 ref This reference identifies the certificate that represents the

PositiveInteger 1 attr This size represents the size of the compressed Software Package.

RevisionLabelString 1 attr This attribute identifies the maximum supported version of

RevisionLabelString 1 attr This attribute identifies the minimum supported version of

Boolean 1 attr Reboot the platform after the verification of the activated software.

ModeDeclaration \* iref The referenced function group states shall be established

Boolean 1 attr Reboot the platform before the switch to the activated software.

5

139 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

packager's signature. **Tags:**atp.Status=draft

activated software. **Tags:**atp.Status=draft

FunctionGroupSetInstanceRef

packagerId PositiveInteger 1 attr This attribute identifies Id of the organization that provides

vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

*Class* **SoftwareCluster**

<span id="page-138-0"></span>version [StrongRevisionLabel](#page-139-0) [String](#page-139-0)

*Class* **SoftwarePackage**

**Tags:**

actionType SoftwarePackageAction TypeEnum

[String](#page-139-0)

atp.Status=draft

*Element*, *[Referrable](#page-136-2)*

[StrongRevisionLabel](#page-139-0)

CryptoService Certificate

*Attribute Type Mult. Kind Note*

CryptoService Certificate

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

vendor Signature

compressed Software PackageSize

deltaPackage Applicable Version

maximum SupportedUcm Version

minimum SupportedUcm Version

packager Signature

postVerification Reboot

preActivate (ordered)

preActivation Reboot

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

ARElements cannot aggregate each other.

for the verification of the activated software.

**InstanceRef implemented by:**FunctionGroupStateIn

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

has to be available on the target.

FunctionGroupSetInstanceRef

PositiveInteger 1 attr This attribute gives an indication about the storage that

4

softwareCluster [SoftwareCluster](#page-136-1) 1 ref This reference identifies the SoftwareCluster that belongs

verify (ordered) ModeDeclaration \* iref The referenced function group states shall be established

<span id="page-139-1"></span>**Table A.40: SoftwarePackage**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-139-0"></span>**Table A.41: StdCppImplementationDataType**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

**Table A.42: StrongRevisionLabelString**

140 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

*TypeContextTarget*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-136-2)*

*AtpType*, *AutosarDataType*, *CollectableElement*, *[CppImplementationDataType](#page-121-2)*, *CppImplementationData*

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Class* **SoftwarePackage**

*Class* **StdCppImplementationDataType**

atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

*Primitive* **StrongRevisionLabelString**

**Tags:**

atp.Status=draft

xml.xsd.type=string

uncompressed SoftwareCluster

Size

<span id="page-140-0"></span>**B Platform Extension API (normative)**

[sistency](#page-9-1).

The [Persistency](#page-9-1) cluster does not provide a platform extension API. The latter would be required to defined a plugin interface for platform specific extensions of the [Per-](#page-9-1)

<span id="page-141-0"></span>**C Interfaces to Other Functional Clusters**

The [Persistency](#page-9-1) cluster does not provide any direct interfaces to other functional clusters. Other functional clusters may use the APIs of [Persistency](#page-9-1) just like the

142 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**(informative)**

application.

<span id="page-142-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release 17-03**

<span id="page-142-2"></span>**D.1.1 Added Traceables in 17-03**

<span id="page-142-3"></span>**D.1.2 Changed Traceables in 17-03**

<span id="page-142-4"></span>**D.1.3 Deleted Traceables in 17-03**

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-142-1"></span>**D.1 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00002\]](#page-44-2) [SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00010] [SWS\_PER\_00011] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [SWS\_PER\_00044] [SWS\_PER\_00045] [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [SWS\_PER\_00051] [\[SWS\\_PER\\_00052\]](#page-45-2) [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075] [SWS\_PER\_00076] [SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-143-0"></span>**D.2 Constraint and Specification Item History of this Document**

[SWS\_PER\_00008] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-94-2) [SWS\_PER\_00108] [SWS\_PER\_00109] [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [SWS\_PER\_00117] [SWS\_PER\_00118] [\[SWS\\_PER\\_00119\]](#page-91-1) [SWS\_PER\_00120] [SWS\_PER\_00121] [\[SWS\\_PER\\_00122\]](#page-95-2) [SWS\_PER\_00123] [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-98-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-63-2) [SWS\_PER\_00145] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154] [SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157] [SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00200] [SWS\_PER\_00201] [\[SWS\\_PER\\_00210\]](#page-28-1) [\[SWS\\_PER\\_00211\]](#page-28-2) [SWS\_PER\_00220] [\[SWS\\_PER\\_00221\]](#page-30-2) [\[SWS\\_PER\\_00222\]](#page-30-4) [SWS\_PER\_00500]

[SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00010] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076]

[SWS\_PER\_00011] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00045] [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075]

144 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 17-10**

<span id="page-143-1"></span>**D.2.1 Added Traceables in 17-10**

<span id="page-143-2"></span>**D.2.2 Changed Traceables in 17-10**

<span id="page-143-3"></span>**D.2.3 Deleted Traceables in 17-10**

[SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-144-0"></span>**D.3 Constraint and Specification Item History of this Document**

[SWS\_PER\_00080] [\[SWS\\_PER\\_00146\]](#page-83-2) [\[SWS\\_PER\\_00147\]](#page-62-3) [SWS\_PER\_00148] [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00250] [\[SWS\\_PER\\_00251\]](#page-34-0) [\[SWS\\_PER\\_00252\]](#page-35-2) [\[SWS\\_PER\\_00253\]](#page-35-3) [\[SWS\\_PER\\_00254\]](#page-35-4) [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [\[SWS\\_PER\\_00265\]](#page-36-1) [\[SWS\\_PER\\_00266\]](#page-36-2) [\[SWS\\_PER\\_00267\]](#page-36-3) [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [\[SWS\\_PER\\_00275\]](#page-38-1) [SWS\_PER\_00276] [\[SWS\\_PER\\_00277\]](#page-38-2) [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [\[SWS\\_PER\\_00281\]](#page-39-1) [SWS\_PER\_00282] [\[SWS\\_PER\\_00283\]](#page-39-2) [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [\[SWS\\_PER\\_00302\]](#page-42-1)

[SWS\_PER\_00004] [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00201]

[SWS\_PER\_00003] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00008] [SWS\_PER\_00010] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00109] [SWS\_PER\_00117] [SWS\_PER\_00118] [SWS\_PER\_00120] [SWS\_PER\_00121] [SWS\_PER\_00123] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154]

145 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 18-03**

[\[SWS\\_PER\\_00303\]](#page-42-2) [\[SWS\\_PER\\_00304\]](#page-42-3) [SWS\_PER\_UNUSED]

[SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157]

<span id="page-144-1"></span>**D.3.1 Added Traceables in 18-03**

<span id="page-144-2"></span>**D.3.2 Changed Traceables in 18-03**

[SWS\_PER\_00220] [SWS\_PER\_00500]

<span id="page-144-3"></span>**D.3.3 Deleted Traceables in 18-03**

<span id="page-145-0"></span>**D.4 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00309\]](#page-26-1) [\[SWS\\_PER\\_00311\]](#page-114-2) [\[SWS\\_PER\\_00312\]](#page-117-2) [\[SWS\\_PER\\_00313\]](#page-118-3) [\[SWS\\_PER\\_00314\]](#page-118-4) [\[SWS\\_PER\\_00315\]](#page-118-5) [SWS\_PER\_00316] [\[SWS\\_PER\\_00317\]](#page-30-3) [\[SWS\\_PER\\_00318\]](#page-31-0) [\[SWS\\_PER\\_00319\]](#page-31-1) [\[SWS\\_PER\\_00320\]](#page-41-1) [\[SWS\\_PER\\_00321\]](#page-41-2) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00324\]](#page-49-4) [\[SWS\\_PER\\_00325\]](#page-50-3) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00328\]](#page-68-3) [\[SWS\\_PER\\_00329\]](#page-68-2) [\[SWS\\_PER\\_00330\]](#page-69-3) [\[SWS\\_PER\\_00331\]](#page-48-2) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00339\]](#page-48-1) [\[SWS\\_PER\\_00340\]](#page-67-4) [SWS\_PER\_00341] [\[SWS\\_PER\\_00342\]](#page-83-3) [\[SWS\\_PER\\_00343\]](#page-94-3) [SWS\_PER\_00344] [SWS\_PER\_00345]

[SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [\[SWS\\_PER\\_NA\]](#page-149-1)

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00050\]](#page-50-4) [\[SWS\\_PER\\_00052\]](#page-45-2) [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-94-2) [SWS\_PER\_00108] [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-98-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-63-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00147\]](#page-62-3) [SWS\_PER\_00160] [SWS\_PER\_00161] [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [\[SWS\\_PER\\_00210\]](#page-28-1) [\[SWS\\_PER\\_00211\]](#page-28-2)

[SWS\_PER\_00004] [SWS\_PER\_00041] [SWS\_PER\_00080] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00148] [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00200] [SWS\_PER\_00201] [SWS\_PER\_00220] [SWS\_PER\_00250] [SWS\_PER\_00500] [SWS\_PER\_UNUSED]

146 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 18-10**

<span id="page-145-1"></span>**D.4.1 Added Traceables in 18-10**

<span id="page-145-2"></span>**D.4.2 Changed Traceables in 18-10**

<span id="page-145-3"></span>**D.4.3 Deleted Traceables in 18-10**

<span id="page-146-0"></span>**D.5 Constraint and Specification Item History of this Document**

[SWS\_PER\_00349] [\[SWS\\_PER\\_00350\]](#page-119-1) [\[SWS\\_PER\\_00351\]](#page-115-2) [\[SWS\\_PER\\_00352\]](#page-115-3) [\[SWS\\_PER\\_00353\]](#page-118-6) [\[SWS\\_PER\\_00354\]](#page-116-4) [\[SWS\\_PER\\_00355\]](#page-116-3) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00359\]](#page-109-3) [\[SWS\\_PER\\_00360\]](#page-111-2) [\[SWS\\_PER\\_00361\]](#page-112-1) [\[SWS\\_PER\\_00362\]](#page-105-4) [\[SWS\\_PER\\_00363\]](#page-107-2) [\[SWS\\_PER\\_00364\]](#page-108-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [SWS\_PER\_00366] [\[SWS\\_PER\\_00367\]](#page-105-3) [\[SWS\\_PER\\_00368\]](#page-106-1) [\[SWS\\_PER\\_00369\]](#page-106-3) [\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00371\]](#page-109-2) [\[SWS\\_PER\\_00372\]](#page-110-1) [\[SWS\\_PER\\_00373\]](#page-110-2) [\[SWS\\_PER\\_00374\]](#page-110-3) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00378\]](#page-33-1) [\[SWS\\_PER\\_00379\]](#page-34-1) [\[SWS\\_PER\\_00380\]](#page-34-2) [SWS\_PER\_00381] [\[SWS\\_PER\\_00382\]](#page-35-5) [\[SWS\\_PER\\_00383\]](#page-35-6) [\[SWS\\_PER\\_00384\]](#page-36-4) [\[SWS\\_PER\\_00385\]](#page-36-5) [\[SWS\\_PER\\_00386\]](#page-37-1) [\[SWS\\_PER\\_00387\]](#page-37-2) [\[SWS\\_PER\\_00388\]](#page-38-3) [\[SWS\\_PER\\_00389\]](#page-38-4) [\[SWS\\_PER\\_00390\]](#page-38-5) [\[SWS\\_PER\\_00391\]](#page-38-6) [\[SWS\\_PER\\_00392\]](#page-39-3) [\[SWS\\_PER\\_00393\]](#page-39-4) [\[SWS\\_PER\\_00394\]](#page-39-5) [\[SWS\\_PER\\_00395\]](#page-39-6) [\[SWS\\_PER\\_00396\]](#page-40-4) [\[SWS\\_PER\\_00397\]](#page-40-5) [SWS\_PER\_CONSTR\_00001] [SWS\_PER\_CONSTR\_00002]

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [SWS\_PER\_00127] [SWS\_PER\_00128] [\[SWS\\_PER\\_00144\]](#page-63-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00251\]](#page-34-0) [\[SWS\\_PER\\_00252\]](#page-35-2) [\[SWS\\_PER\\_00253\]](#page-35-3) [\[SWS\\_PER\\_00254\]](#page-35-4) [\[SWS\\_PER\\_00265\]](#page-36-1) [\[SWS\\_PER\\_00266\]](#page-36-2) [\[SWS\\_PER\\_00267\]](#page-36-3) [\[SWS\\_PER\\_00275\]](#page-38-1) [\[SWS\\_PER\\_00277\]](#page-38-2) [\[SWS\\_PER\\_00281\]](#page-39-1) [\[SWS\\_PER\\_00283\]](#page-39-2) [\[SWS\\_PER\\_00304\]](#page-42-3) [\[SWS\\_PER\\_00311\]](#page-114-2) [\[SWS\\_PER\\_00312\]](#page-117-2) [\[SWS\\_PER\\_00313\]](#page-118-3) [\[SWS\\_PER\\_00314\]](#page-118-4) [\[SWS\\_PER\\_00315\]](#page-118-5) [\[SWS\\_PER\\_00322\]](#page-49-3) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00326\]](#page-67-3) [\[SWS\\_PER\\_00327\]](#page-68-1) [\[SWS\\_PER\\_00328\]](#page-68-3) [\[SWS\\_PER\\_00329\]](#page-68-2) [\[SWS\\_PER\\_00330\]](#page-69-3) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00340\]](#page-67-4)

[SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [SWS\_PER\_00276] [SWS\_PER\_00278]

147 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 19-03**

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-36-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-37-3)

<span id="page-146-1"></span>**D.5.1 Added Traceables in 19-03**

<span id="page-146-2"></span>**D.5.2 Changed Traceables in 19-03**

<span id="page-146-3"></span>**D.5.3 Deleted Traceables in 19-03**

[SWS\_PER\_00279] [SWS\_PER\_00280] [SWS\_PER\_00282] [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [SWS\_PER\_00316]

<span id="page-147-0"></span>**D.6 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00398\]](#page-107-3) [\[SWS\\_PER\\_00399\]](#page-111-3) [\[SWS\\_PER\\_00400\]](#page-112-2) [\[SWS\\_PER\\_00401\]](#page-112-3) [\[SWS\\_PER\\_00402\]](#page-108-2) [\[SWS\\_PER\\_00403\]](#page-108-3) [SWS\_PER\_00404] [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2) [\[SWS\\_PER\\_00408\]](#page-25-2) [\[SWS\\_PER\\_00409\]](#page-25-3)

[\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00144\]](#page-63-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00146\]](#page-83-2) [\[SWS\\_PER\\_00147\]](#page-62-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00303\]](#page-42-2) [\[SWS\\_PER\\_00317\]](#page-30-3) [\[SWS\\_PER\\_00318\]](#page-31-0) [\[SWS\\_PER\\_00319\]](#page-31-1) [\[SWS\\_PER\\_00323\]](#page-49-2) [\[SWS\\_PER\\_00327\]](#page-68-1) [SWS\_PER\_00345] [\[SWS\\_PER\\_00351\]](#page-115-2) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00368\]](#page-106-1)

<span id="page-147-4"></span>**D.7 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00411\]](#page-117-3) [\[SWS\\_PER\\_00412\]](#page-117-4) [\[SWS\\_PER\\_00413\]](#page-84-3) [\[SWS\\_PER\\_00414\]](#page-84-2) [\[SWS\\_PER\\_00415\]](#page-84-4) [\[SWS\\_PER\\_00416\]](#page-85-3) [\[SWS\\_PER\\_00417\]](#page-85-4) [\[SWS\\_PER\\_00418\]](#page-86-1) [\[SWS\\_PER\\_00419\]](#page-87-3) [\[SWS\\_PER\\_00420\]](#page-88-1) [\[SWS\\_PER\\_00421\]](#page-89-2) [\[SWS\\_PER\\_00422\]](#page-90-0) [\[SWS\\_PER\\_00423\]](#page-97-1) [\[SWS\\_PER\\_00424\]](#page-92-5) [\[SWS\\_PER\\_00425\]](#page-27-0) [\[SWS\\_PER\\_00426\]](#page-55-1) [\[SWS\\_PER\\_00427\]](#page-54-1) [\[SWS\\_PER\\_00428\]](#page-95-3) [\[SWS\\_PER\\_00429\]](#page-76-0) [\[SWS\\_PER\\_00430\]](#page-79-0) [\[SWS\\_PER\\_00431\]](#page-82-0) [\[SWS\\_PER\\_00432\]](#page-102-2) [\[SWS\\_PER\\_00433\]](#page-103-1) [\[SWS\\_PER\\_00434\]](#page-63-3) [\[SWS\\_PER\\_00435\]](#page-64-2) [\[SWS\\_PER\\_00436\]](#page-64-3) [\[SWS\\_PER\\_00437\]](#page-65-2) [\[SWS\\_PER\\_00438\]](#page-73-3) [\[SWS\\_PER\\_00439\]](#page-31-2) [\[SWS\\_PER\\_00440\]](#page-43-1) [\[SWS\\_PER\\_00441\]](#page-65-3) [\[SWS\\_PER\\_00442\]](#page-66-3) [\[SWS\\_PER\\_00443\]](#page-66-4) [\[SWS\\_PER\\_00444\]](#page-66-5) [\[SWS\\_PER\\_00445\]](#page-67-5) [\[SWS\\_PER\\_00446\]](#page-40-3)

148 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release R19-11**

<span id="page-147-1"></span>**D.6.1 Added Traceables in R19-11**

<span id="page-147-2"></span>**D.6.2 Changed Traceables in R19-11**

[\[SWS\\_PER\\_00370\]](#page-106-2) [\[SWS\\_PER\\_00372\]](#page-110-1)

<span id="page-147-3"></span>**D.6.3 Deleted Traceables in R19-11**

<span id="page-147-5"></span>**D.7.1 Added Traceables in R20-11**

[SWS\_PER\_00044] [SWS\_PER\_CONSTR\_00001]

**According to AUTOSAR Release R20-11**

[\[SWS\\_PER\\_00410\]](#page-25-4)

[\[SWS\\_PER\\_00447\]](#page-31-3) [\[SWS\\_PER\\_00448\]](#page-31-4) [\[SWS\\_PER\\_00449\]](#page-28-3) [\[SWS\\_PER\\_00450\]](#page-28-4)

[\[SWS\\_PER\\_00042\]](#page-50-2) [\[SWS\\_PER\\_00043\]](#page-51-1) [\[SWS\\_PER\\_00046\]](#page-53-2) [\[SWS\\_PER\\_00047\]](#page-53-3) [\[SWS\\_PER\\_00048\]](#page-56-1) [\[SWS\\_PER\\_00049\]](#page-57-2) [\[SWS\\_PER\\_00052\]](#page-45-2) [\[SWS\\_PER\\_00107\]](#page-94-2) [\[SWS\\_PER\\_00110\]](#page-69-2) [\[SWS\\_PER\\_00111\]](#page-70-2) [\[SWS\\_PER\\_00112\]](#page-70-3) [\[SWS\\_PER\\_00113\]](#page-75-0) [\[SWS\\_PER\\_00114\]](#page-78-0) [\[SWS\\_PER\\_00115\]](#page-81-0) [\[SWS\\_PER\\_00116\]](#page-59-2) [\[SWS\\_PER\\_00119\]](#page-91-1) [\[SWS\\_PER\\_00122\]](#page-95-2) [\[SWS\\_PER\\_00125\]](#page-98-1) [\[SWS\\_PER\\_00144\]](#page-63-2) [\[SWS\\_PER\\_00146\]](#page-83-2) [\[SWS\\_PER\\_00147\]](#page-62-3) [\[SWS\\_PER\\_00162\]](#page-92-3) [\[SWS\\_PER\\_00163\]](#page-92-4) [\[SWS\\_PER\\_00164\]](#page-93-1) [\[SWS\\_PER\\_00165\]](#page-89-1) [\[SWS\\_PER\\_00166\]](#page-96-1) [\[SWS\\_PER\\_00167\]](#page-85-2) [\[SWS\\_PER\\_00168\]](#page-87-2) [\[SWS\\_PER\\_00210\]](#page-28-1) [\[SWS\\_PER\\_00211\]](#page-28-2) [\[SWS\\_PER\\_00251\]](#page-34-0) [\[SWS\\_PER\\_00252\]](#page-35-2) [\[SWS\\_PER\\_00265\]](#page-36-1) [\[SWS\\_PER\\_00266\]](#page-36-2) [\[SWS\\_PER\\_00267\]](#page-36-3) [\[SWS\\_PER\\_00275\]](#page-38-1) [\[SWS\\_PER\\_00277\]](#page-38-2) [\[SWS\\_PER\\_00281\]](#page-39-1) [\[SWS\\_PER\\_00283\]](#page-39-2) [\[SWS\\_PER\\_00304\]](#page-42-3) [\[SWS\\_PER\\_00311\]](#page-114-2) [\[SWS\\_PER\\_00312\]](#page-117-2) [\[SWS\\_PER\\_00317\]](#page-30-3) [\[SWS\\_PER\\_00318\]](#page-31-0) [\[SWS\\_PER\\_00319\]](#page-31-1) [\[SWS\\_PER\\_00332\]](#page-52-1) [\[SWS\\_PER\\_00333\]](#page-46-1) [\[SWS\\_PER\\_00334\]](#page-47-2) [\[SWS\\_PER\\_00335\]](#page-60-1) [\[SWS\\_PER\\_00336\]](#page-61-1) [\[SWS\\_PER\\_00337\]](#page-71-1) [\[SWS\\_PER\\_00338\]](#page-72-1) [\[SWS\\_PER\\_00339\]](#page-48-1) [\[SWS\\_PER\\_00340\]](#page-67-4) [\[SWS\\_PER\\_00342\]](#page-83-3) [\[SWS\\_PER\\_00343\]](#page-94-3) [\[SWS\\_PER\\_00356\]](#page-99-4) [\[SWS\\_PER\\_00357\]](#page-99-3) [\[SWS\\_PER\\_00358\]](#page-100-1) [\[SWS\\_PER\\_00365\]](#page-57-3) [\[SWS\\_PER\\_00375\]](#page-74-1) [\[SWS\\_PER\\_00376\]](#page-77-1) [\[SWS\\_PER\\_00377\]](#page-80-2) [\[SWS\\_PER\\_00378\]](#page-33-1) [\[SWS\\_PER\\_00379\]](#page-34-1) [\[SWS\\_PER\\_00380\]](#page-34-2) [\[SWS\\_PER\\_00383\]](#page-35-6) [\[SWS\\_PER\\_00385\]](#page-36-5) [\[SWS\\_PER\\_00388\]](#page-38-3) [\[SWS\\_PER\\_00389\]](#page-38-4) [\[SWS\\_PER\\_00390\]](#page-38-5) [\[SWS\\_PER\\_00391\]](#page-38-6) [\[SWS\\_PER\\_00392\]](#page-39-3) [\[SWS\\_PER\\_00393\]](#page-39-4) [\[SWS\\_PER\\_00394\]](#page-39-5) [\[SWS\\_PER\\_00395\]](#page-39-6) [\[SWS\\_PER\\_00396\]](#page-40-4) [\[SWS\\_PER\\_00405\]](#page-47-3) [\[SWS\\_PER\\_00406\]](#page-62-2) [\[SWS\\_PER\\_00407\]](#page-73-2)

[SWS\_PER\_00106] [SWS\_PER\_00108] [SWS\_PER\_00124] [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [SWS\_PER\_00145] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00341] [SWS\_PER\_00344] [SWS\_PER\_00345] [SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [SWS\_PER\_00349] [SWS\_PER\_00366] [SWS\_PER\_00381] [SWS\_PER\_00404]

149 of 150 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00451\]](#page-29-0)

<span id="page-148-0"></span>**D.7.2 Changed Traceables in R20-11**

[\[SWS\\_PER\\_00409\]](#page-25-3) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-37-3)

<span id="page-148-1"></span>**D.7.3 Deleted Traceables in R20-11**

[SWS\_PER\_CONSTR\_00002]

<span id="page-149-0"></span>**E Not Applicable Requirements**

*[00130\)](#page-17-1)*

<span id="page-149-1"></span>**[SWS\_PER\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c*[\(RS\\_AP\\_00111,](#page-13-3) [RS\\_AP\\_00114,](#page-13-4) [RS\\_AP\\_00116,](#page-13-5) [RS\\_AP\\_00124,](#page-15-3) [RS\\_AP\\_-](#page-17-1)*