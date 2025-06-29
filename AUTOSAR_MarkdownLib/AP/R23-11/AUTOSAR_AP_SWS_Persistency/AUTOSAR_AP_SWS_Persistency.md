• Improved the clean up and the version

• Removed constraints regarding storage

• Formal description of dependencies to

• Fixed security and improved distribution

• Improved update scenarios, introducing

• Extended and improved error handling, splitting [kOutOfStorageSpace](#page-91-0)

• Clarified and extended specification of

• Improved configuration of storage

• Deleted move constructors/operators

• Improved handling of large data in

handling during update

• Removed local handling of [minimumSustainedSize](#page-163-0)

other Functional Clusters

of redundancy

data type migration

Key-Value Storages

Persistency behavior

location and versioning

• kNotInitialized was removed

sync

**Document Title** Specification of Persistency

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Document Identification No** 858

• Replaced POSIX based file access API and improved error handling and

redundancy by hashes using Crypto API

• Added information to application about

• Introduced reset and restore of storages

symmetry of other APIs

safety related problems

redundancy

published

functions

threads

• Full support for encryption and

• Improved installation/update and

• Improved compliance with general

• Improved naming and consistency of classes / methods / functions / constants

• Changed Document Status from Final to

• Improved naming of classes / methods /

• Support for parallel execution in multiple

• Cleaned up usage of ara::core concepts

• Introduction of ara::core types and switch to exceptionless API

• Rework of redundancy approach

• Improvements and harmonization of KeyValueStorage and FileProxy API

• Installation / update of persistent data

• Support for resource limitation

• Data types supported by KeyValueStorage API

• Reworked installation/update

• Introduced storage statistics

AUTOSAR concepts

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

2 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

• Introduction of AUTOSAR model

• Rework of FileProxy / Stream API

• Security added

• Initial release

• Redundancy added

4

3 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

AUTOSAR Release Management

AUTOSAR Release Management

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-9-0) 10

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related Documentation](#page-12-0) 13

[4 Constraints and Assumptions](#page-13-0) 14

[5 Dependencies to Other Functional Clusters](#page-15-0) 16

[6 Requirements Tracing](#page-19-0) 20

[7 Functional Specification](#page-31-0) 32

[7.1 The Architecture of Persistency](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.1 Persistency in the Manifest](#page-31-2) . . . . . . . . . . . . . . . . . . . 32 [7.1.2 Key-Value Storages in the Manifest](#page-33-0) . . . . . . . . . . . . . . 34 [7.1.3 File Storages in the Manifest](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [7.2 General Features of Persistency](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.1 Functional Cluster Lifecycle](#page-35-1) . . . . . . . . . . . . . . . . . . . 36 [7.2.1.1 Initialization and Shutdown of Persistency](#page-35-2) . . . . . . 36 [7.2.2 Error Handling](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.2.2.1 Handling of General Errors](#page-36-1) . . . . . . . . . . . . . . 37 [7.2.3 Parallel Access to Persistent Data](#page-39-0) . . . . . . . . . . . . . . . 40 [7.2.4 Security Concepts](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.5 Redundancy Concepts](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [7.2.5.1 Redundancy Types](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [7.2.6 Installation and Update of Persistent Data](#page-50-0) . . . . . . . . . . . 51 [7.2.6.1 Installation of Persistent Data](#page-53-0) . . . . . . . . . . . . . 54

> [7.2.6.1.1 Installation of Key-Value Storage](#page-54-0) . . . . . . . . 55 [7.2.6.1.2 Installation of File Storage](#page-55-0) . . . . . . . . . . . 56

> [7.2.6.2.1 Update of Key-Value Storage](#page-57-0) . . . . . . . . . . 58 [7.2.6.2.2 Update of File Storage](#page-59-0) . . . . . . . . . . . . . 60

[7.2.6.2 Update of Persistent Data](#page-56-0) . . . . . . . . . . . . . . . 57

[7.2.6.3 Finalization of Persistent Data after Successful Update](#page-60-0) 61

5 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[5.1 Provided Interfaces](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 Required Interfaces](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input Documents & Related Standards and Norms](#page-12-1) . . . . . . . . . . . 13 [3.2 Further Applicable Specifications](#page-12-2) . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Known Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Constraints on Configuration](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 Assumptions about the Implementation of Persistency](#page-13-3) . . . . . . . . . 14 [4.3.1 Library Only](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3.2 Using a Central Daemon](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [4.3.3 Based on a File System](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15 [4.3.4 Direct Access to Storage Hardware](#page-14-2) . . . . . . . . . . . . . . 15

**Contents**

[7.2.6.4 Roll-Back of Persistent Data after Failed Update](#page-60-1) . . 61 [7.2.6.5 Removal of Persistent Data](#page-60-2) . . . . . . . . . . . . . . 61 [7.2.7 Resource Management Concepts](#page-61-0) . . . . . . . . . . . . . . . 62 [7.3 Key-Value Storage specific Features](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [7.3.1 Supported Data Types in Key-Value Storages](#page-64-0) . . . . . . . . . 65 [7.4 File Storage specific Features](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [7.4.1 Access to Additional Information about Files](#page-71-0) . . . . . . . . . 72

> [8.1.4.1.1 SharedHandle::SharedHandle](#page-81-2) . . . . . . . . . 82 [8.1.4.1.2 SharedHandle::operator=](#page-82-0) . . . . . . . . . . . . 83 [8.1.4.1.3 SharedHandle::~SharedHandle](#page-83-0) . . . . . . . . 84 [8.1.4.1.4 SharedHandle::operator bool](#page-83-1) . . . . . . . . . . 84 [8.1.4.1.5 SharedHandle::Operator->](#page-84-0) . . . . . . . . . . . 85 [8.1.4.1.6 SharedHandle::Operator\\*](#page-85-0) . . . . . . . . . . . . 86

> [8.1.4.2.1 UniqueHandle::UniqueHandle](#page-86-0) . . . . . . . . . 87 [8.1.4.2.2 UniqueHandle::operator=](#page-87-0) . . . . . . . . . . . . 88 [8.1.4.2.3 UniqueHandle::~UniqueHandle](#page-87-1) . . . . . . . . 88 [8.1.4.2.4 UniqueHandle::operator bool](#page-88-0) . . . . . . . . . . 89 [8.1.4.2.5 UniqueHandle::Operator->](#page-88-1) . . . . . . . . . . . 89 [8.1.4.2.6 UniqueHandle::Operator\\*](#page-89-0) . . . . . . . . . . . . 90

> [8.1.5.4.1 PerException::PerException](#page-93-1) . . . . . . . . . . 94

[8.1.5.5.1 PerErrorDomain::Errc](#page-94-0) . . . . . . . . . . . . . . 95 [8.1.5.5.2 PerErrorDomain::Exception](#page-94-1) . . . . . . . . . . . 95 [8.1.5.5.3 PerErrorDomain::PerErrorDomain](#page-95-0) . . . . . . . 96 [8.1.5.5.4 PerErrorDomain::Name](#page-95-1) . . . . . . . . . . . . . 96 [8.1.5.5.5 PerErrorDomain::Message](#page-95-2) . . . . . . . . . . . 96

[8.1.5.5 PerErrorDomain Class](#page-93-2) . . . . . . . . . . . . . . . . . 94

6 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[8.1.4.2 UniqueHandle Class](#page-85-1) . . . . . . . . . . . . . . . . . . 86

[8.1.5 Errors](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.1.5.1 PerErrc](#page-91-2) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.1.5.2 GetPerDomain](#page-92-0) . . . . . . . . . . . . . . . . . . . . . 93 [8.1.5.3 MakeErrorCode](#page-92-1) . . . . . . . . . . . . . . . . . . . . . 93 [8.1.5.4 PerException Class](#page-93-0) . . . . . . . . . . . . . . . . . . . 94

[8 API Specification](#page-73-0) 74

[8.1 General Features of Persistency](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74 [8.1.1 ara::core Types](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.1.2 Installation and Update of Persistent Data](#page-74-0) . . . . . . . . . . . 75 [8.1.2.1 RegisterApplicationDataUpdateCallback](#page-74-1) . . . . . . . 75 [8.1.2.2 UpdatePersistency](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [8.1.2.3 CleanUpPersistency](#page-75-1) . . . . . . . . . . . . . . . . . . 76 [8.1.2.4 ResetPersistency](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [8.1.3 Redundancy Handling](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . 79 [8.1.3.1 RecoveryReportKind](#page-78-1) . . . . . . . . . . . . . . . . . . 79 [8.1.3.2 RegisterRecoveryReportCallback](#page-79-0) . . . . . . . . . . . 80 [8.1.4 Handle Classes](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.1.4.1 SharedHandle Class](#page-81-1) . . . . . . . . . . . . . . . . . . 82

[8.1.5.5.6 PerErrorDomain::ThrowAsException](#page-96-0) . . . . . . 97

[8.2 Key-Value Storage](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.2.1 OpenKeyValueStorage](#page-97-1) . . . . . . . . . . . . . . . . . . . . . 98 [8.2.2 RecoverKeyValueStorage](#page-98-0) . . . . . . . . . . . . . . . . . . . . 99 [8.2.3 ResetKeyValueStorage](#page-99-0) . . . . . . . . . . . . . . . . . . . . . 100 [8.2.4 GetCurrentKeyValueStorageSize](#page-100-0) . . . . . . . . . . . . . . . . 101 [8.2.5 KeyValueStorage Class](#page-100-1) . . . . . . . . . . . . . . . . . . . . . 101 [8.2.5.1 KeyValueStorage::KeyValueStorage](#page-101-0) . . . . . . . . . 102 [8.2.5.2 KeyValueStorage::operator=](#page-102-0) . . . . . . . . . . . . . . 103 [8.2.5.3 KeyValueStorage::~KeyValueStorage](#page-102-1) . . . . . . . . . 103 [8.2.5.4 KeyValueStorage::GetAllKeys](#page-103-0) . . . . . . . . . . . . . 104 [8.2.5.5 KeyValueStorage::KeyExists](#page-104-0) . . . . . . . . . . . . . . 105 [8.2.5.6 KeyValueStorage::GetCurrentValueSize](#page-104-1) . . . . . . . 105 [8.2.5.7 KeyValueStorage::GetValue](#page-105-0) . . . . . . . . . . . . . . 106 [8.2.5.8 KeyValueStorage::SetValue](#page-107-0) . . . . . . . . . . . . . . 108 [8.2.5.9 KeyValueStorage::RemoveKey](#page-108-0) . . . . . . . . . . . . 109 [8.2.5.10 KeyValueStorage::RecoverKey](#page-109-0) . . . . . . . . . . . . 110 [8.2.5.11 KeyValueStorage::ResetKey](#page-110-0) . . . . . . . . . . . . . . 111 [8.2.5.12 KeyValueStorage::RemoveAllKeys](#page-111-0) . . . . . . . . . . 112 [8.2.5.13 KeyValueStorage::SyncToStorage](#page-111-1) . . . . . . . . . . 112 [8.2.5.14 KeyValueStorage::DiscardPendingChanges](#page-112-0) . . . . . 113

[8.3 File Storage](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.1 OpenFileStorage](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.2 RecoverAllFiles](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.3.3 ResetAllFiles](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.4 GetCurrentFileStorageSize](#page-116-0) . . . . . . . . . . . . . . . . . . . 117 [8.3.5 OpenMode](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.6 operator| for FileStorage::OpenMode](#page-117-0) . . . . . . . . . . . . . 118 [8.3.7 operator|= for FileStorage::OpenMode](#page-117-1) . . . . . . . . . . . . . 118 [8.3.8 FileCreationState](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . 119 [8.3.9 FileModificationState](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . 119 [8.3.10 FileInfo](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.3.10.1 FileInfo.creationTime](#page-119-1) . . . . . . . . . . . . . . . . . . 120 [8.3.10.2 FileInfo.modificationTime](#page-120-0) . . . . . . . . . . . . . . . 121 [8.3.10.3 FileInfo.accessTime](#page-120-1) . . . . . . . . . . . . . . . . . . 121 [8.3.10.4 FileInfo.fileCreationState](#page-120-2) . . . . . . . . . . . . . . . . 121 [8.3.10.5 FileInfo.fileModificationState](#page-121-0) . . . . . . . . . . . . . . 122 [8.3.11 FileStorage Class](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.3.11.1 FileStorage::FileStorage](#page-121-2) . . . . . . . . . . . . . . . . 122 [8.3.11.2 FileStorage::operator=](#page-122-0) . . . . . . . . . . . . . . . . . 123 [8.3.11.3 FileStorage::~FileStorage](#page-123-0) . . . . . . . . . . . . . . . 124 [8.3.11.4 FileStorage::GetAllFileNames](#page-123-1) . . . . . . . . . . . . . 124 [8.3.11.5 FileStorage::DeleteFile](#page-124-0) . . . . . . . . . . . . . . . . . 125 [8.3.11.6 FileStorage::FileExists](#page-124-1) . . . . . . . . . . . . . . . . . 125 [8.3.11.7 FileStorage::RecoverFile](#page-125-0) . . . . . . . . . . . . . . . . 126 [8.3.11.8 FileStorage::ResetFile](#page-126-0) . . . . . . . . . . . . . . . . . 127

[8.3.11.9 FileStorage::GetCurrentFileSize](#page-127-0) . . . . . . . . . . . . 128 [8.3.11.10 FileStorage::GetFileInfo](#page-128-0) . . . . . . . . . . . . . . . . 129 [8.3.11.11 FileStorage::OpenFileReadWrite](#page-128-1) . . . . . . . . . . . 129 [8.3.11.12 FileStorage::OpenFileReadOnly](#page-131-0) . . . . . . . . . . . 132 [8.3.11.13 FileStorage::OpenFileWriteOnly](#page-134-0) . . . . . . . . . . . . 135 [8.3.12 Origin](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.3.13 ReadAccessor Class](#page-137-1) . . . . . . . . . . . . . . . . . . . . . . 138 [8.3.13.1 ReadAccessor::ReadAccessor](#page-138-0) . . . . . . . . . . . . 139 [8.3.13.2 ReadAccessor::operator=](#page-139-0) . . . . . . . . . . . . . . . 140 [8.3.13.3 ReadAccessor::~ReadAccessor](#page-139-1) . . . . . . . . . . . 140 [8.3.13.4 ReadAccessor::PeekChar](#page-140-0) . . . . . . . . . . . . . . . 141 [8.3.13.5 ReadAccessor::PeekByte](#page-140-1) . . . . . . . . . . . . . . . 141 [8.3.13.6 ReadAccessor::GetChar](#page-141-0) . . . . . . . . . . . . . . . . 142 [8.3.13.7 ReadAccessor::GetByte](#page-142-0) . . . . . . . . . . . . . . . . 143 [8.3.13.8 ReadAccessor::ReadText](#page-142-1) . . . . . . . . . . . . . . . 143 [8.3.13.9 ReadAccessor::ReadBinary](#page-144-0) . . . . . . . . . . . . . . 145 [8.3.13.10 ReadAccessor::ReadLine](#page-145-0) . . . . . . . . . . . . . . . 146 [8.3.13.11 ReadAccessor::GetSize](#page-146-0) . . . . . . . . . . . . . . . . 147 [8.3.13.12 ReadAccessor::GetPosition](#page-146-1) . . . . . . . . . . . . . . 147 [8.3.13.13 ReadAccessor::SetPosition](#page-147-0) . . . . . . . . . . . . . . 148 [8.3.13.14 ReadAccessor::MovePosition](#page-147-1) . . . . . . . . . . . . . 148 [8.3.13.15 ReadAccessor::IsEof](#page-148-0) . . . . . . . . . . . . . . . . . . 149 [8.3.14 ReadWriteAccessor Class](#page-148-1) . . . . . . . . . . . . . . . . . . . 149 [8.3.14.1 ReadWriteAccessor::ReadWriteAccessor](#page-149-0) . . . . . . 150 [8.3.14.2 ReadWriteAccessor::SyncToFile](#page-149-1) . . . . . . . . . . . 150 [8.3.14.3 ReadWriteAccessor::SetFileSize](#page-150-0) . . . . . . . . . . . 151 [8.3.14.4 ReadWriteAccessor::WriteText](#page-150-1) . . . . . . . . . . . . 151 [8.3.14.5 ReadWriteAccessor::WriteBinary](#page-151-0) . . . . . . . . . . . 152 [8.3.14.6 ReadWriteAccessor::operator<<](#page-152-0) . . . . . . . . . . . 153

[9 Service Interfaces](#page-154-0) 155

[A Mentioned Class Tables](#page-155-0) 156

[B Platform Extension API \(normative\)](#page-182-0) 183

[C Interfaces to Other Functional Clusters \(informative\)](#page-183-0) 184

[D History of Constraints and Specification Items](#page-184-0) 185

[to AUTOSAR Release 17-03](#page-184-1) . . . . . . . . . . . . . . . . . . . . . . . . 185 [D.1.1 Added Specification Items in 17-03](#page-184-2) . . . . . . . . . . . . . . 185 [D.1.2 Changed Specification Items in 17-03](#page-184-3) . . . . . . . . . . . . . 185 [D.1.3 Deleted Specification Items in 17-03](#page-184-4) . . . . . . . . . . . . . . 185

[to AUTOSAR Release 17-10](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . 186 [D.2.1 Added Specification Items in 17-10](#page-185-1) . . . . . . . . . . . . . . 186

[D.1 Constraint and Specification Item History of this Document According](#page-184-1)

[D.2 Constraint and Specification Item History of this Document According](#page-185-0)

[D.2.2 Changed Specification Items in 17-10](#page-185-2) . . . . . . . . . . . . . 186 [D.2.3 Deleted Specification Items in 17-10](#page-185-3) . . . . . . . . . . . . . . 186

[to AUTOSAR Release 18-03](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . 187 [D.3.1 Added Specification Items in 18-03](#page-186-1) . . . . . . . . . . . . . . 187 [D.3.2 Changed Specification Items in 18-03](#page-186-2) . . . . . . . . . . . . . 187 [D.3.3 Deleted Specification Items in 18-03](#page-186-3) . . . . . . . . . . . . . . 187

[to AUTOSAR Release 18-10](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . 188 [D.4.1 Added Specification Items in 18-10](#page-187-1) . . . . . . . . . . . . . . 188 [D.4.2 Changed Specification Items in 18-10](#page-187-2) . . . . . . . . . . . . . 188 [D.4.3 Deleted Specification Items in 18-10](#page-187-3) . . . . . . . . . . . . . . 188

[to AUTOSAR Release 19-03](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . 189 [D.5.1 Added Specification Items in 19-03](#page-188-1) . . . . . . . . . . . . . . 189 [D.5.2 Changed Specification Items in 19-03](#page-188-2) . . . . . . . . . . . . . 189 [D.5.3 Deleted Specification Items in 19-03](#page-188-3) . . . . . . . . . . . . . . 189

[to AUTOSAR Release R19-11](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . 190 [D.6.1 Added Specification Items in R19-11](#page-189-1) . . . . . . . . . . . . . . 190 [D.6.2 Changed Specification Items in R19-11](#page-189-2) . . . . . . . . . . . . 190 [D.6.3 Deleted Specification Items in R19-11](#page-189-3) . . . . . . . . . . . . . 190

[to AUTOSAR Release R20-11](#page-189-4) . . . . . . . . . . . . . . . . . . . . . . . 190 [D.7.1 Added Specification Items in R20-11](#page-189-5) . . . . . . . . . . . . . . 190 [D.7.2 Changed Specification Items in R20-11](#page-190-0) . . . . . . . . . . . . 191 [D.7.3 Deleted Specification Items in R20-11](#page-190-1) . . . . . . . . . . . . . 191

[to AUTOSAR Release R21-11](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . 192 [D.8.1 Added Specification Items in R21-11](#page-191-1) . . . . . . . . . . . . . . 192 [D.8.2 Changed Specification Items in R21-11](#page-191-2) . . . . . . . . . . . . 192 [D.8.3 Deleted Specification Items in R21-11](#page-192-0) . . . . . . . . . . . . . 193

[to AUTOSAR Release R22-11](#page-192-1) . . . . . . . . . . . . . . . . . . . . . . . 193 [D.9.1 Added Specification Items in R22-11](#page-192-2) . . . . . . . . . . . . . . 193 [D.9.2 Changed Specification Items in R22-11](#page-192-3) . . . . . . . . . . . . 193 [D.9.3 Deleted Specification Items in R22-11](#page-193-0) . . . . . . . . . . . . . 194

[to AUTOSAR Release R23-11](#page-193-1) . . . . . . . . . . . . . . . . . . . . . . . 194 [D.10.1 Added Specification Items in R23-11](#page-193-2) . . . . . . . . . . . . . . 194 [D.10.2 Changed Specification Items in R23-11](#page-193-3) . . . . . . . . . . . . 194 [D.10.3 Deleted Specification Items in R23-11](#page-193-4) . . . . . . . . . . . . . 194 [D.10.4 Added Constraints in R23-11](#page-194-0) . . . . . . . . . . . . . . . . . . 195 [D.10.5 Changed Constraints in R23-11](#page-194-1) . . . . . . . . . . . . . . . . 195 [D.10.6 Deleted Constraints in R23-11](#page-194-2) . . . . . . . . . . . . . . . . . 195

[D.3 Constraint and Specification Item History of this Document According](#page-186-0)

[D.4 Constraint and Specification Item History of this Document According](#page-187-0)

[D.5 Constraint and Specification Item History of this Document According](#page-188-0)

[D.6 Constraint and Specification Item History of this Document According](#page-189-0)

[D.7 Constraint and Specification Item History of this Document According](#page-189-4)

[D.8 Constraint and Specification Item History of this Document According](#page-191-0)

[D.9 Constraint and Specification Item History of this Document According](#page-192-1)

[D.10 Constraint and Specification Item History of this Document According](#page-193-1)

[E Not Applicable Requirements](#page-195-0) 196

<span id="page-9-0"></span>**1 Introduction and Functional Overview**

data is available over boot and ignition cycles.

This document is the software specification of the [Persistency](#page-10-1) [functional](#page-10-2) [cluster](#page-10-2) within the [Adaptive Platform](#page-10-3). The [Persistency](#page-10-1) [functional clus-](#page-10-2)

[Persistency](#page-10-1) offers mechanisms to [Adaptive Applications](#page-10-4) and other [func](#page-10-2)[tional clusters](#page-10-2) to store information in the non-volatile memory of a machine. The

The [Persistency](#page-10-1) will typically be implemented as a library that runs within a [Pro-](#page-172-0)

10 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[ter](#page-10-2) will be referenced as [Persistency](#page-10-1) in the remainder of this document.

[cess](#page-172-0) of an [Adaptive Application](#page-10-4), with the rights of that [Process](#page-172-0).

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

<span id="page-10-19"></span>**Abbreviation / Acronym Description** FS [File Storage](#page-10-5) KVS [Key-Value Storage](#page-10-6) MAC Message Authentication Code

**Terms Description**

[tency](#page-10-1) that are not included in the [\[1,](#page-12-3) AUTOSAR glossary].

[\[1\]](#page-12-3).

The glossary below includes acronyms and abbreviations relevant to the [Persis-](#page-10-1)

<span id="page-10-4"></span>Adaptive Application Refers to the [Adaptive Application](#page-10-4) defined in [\[1\]](#page-12-3).

<span id="page-10-7"></span><span id="page-10-3"></span>Adaptive Platform Refers to the AUTOSAR [Adaptive Platform](#page-10-3) defined in [\[1\]](#page-12-3). Adaptive Platform Foundation Refers to the [Adaptive Platform Foundation](#page-10-7) defined in

<span id="page-10-8"></span>Contract Version This version identifies the structural layout of [Persistency](#page-10-1).

<span id="page-10-10"></span>Deployment Version This version identifies the pre-installed content of [Persistency](#page-10-1).

<span id="page-10-9"></span>added, removed, or renamed. Element Refers to either a [key-value pair](#page-10-11) of a [Key-Value Storage](#page-10-6)

<span id="page-10-14"></span>File Name The [file name](#page-10-14) uniquely identifies a [file](#page-10-12) within a [File](#page-10-5)

<span id="page-10-18"></span>Integrity [Persistency](#page-10-1) distinguishes data integrity, which is ensured by

<span id="page-10-15"></span>Key The [key](#page-10-15) uniquely identifies a [key-value pair](#page-10-11) within a [Key-](#page-10-6)

<span id="page-10-11"></span>Key-Value Pair A key with an associated value, to be stored in a [Key-Value](#page-10-6)

<span id="page-10-16"></span>Metadata Additional data about a [storage](#page-11-0). This [metadata](#page-10-16) is distributed

<span id="page-10-1"></span>Persistency The [functional cluster](#page-10-2) described in this document, which

11 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-10-17"></span>[ages](#page-10-5) and [Key-Value Storages](#page-10-6). Persistent Data Data that is stored in the persistent memory that can be accessed

[Storage](#page-10-6) together with the type of the value.

<span id="page-10-13"></span><span id="page-10-12"></span>Execution Manifest Refers to the [Execution Manifest](#page-10-13) defined in [\[1\]](#page-12-3). File A binary or text [file](#page-10-12) to be stored in a [File Storage](#page-10-5).

<span id="page-10-2"></span>Functional Cluster Refers to the [Functional Cluster](#page-10-2) defined in [\[1\]](#page-12-3).

[-Value Storage](#page-10-6).

<span id="page-10-6"></span>Key-Value Storage A set of [key-value pairs](#page-10-11) that are stored persistently.

of a [Process](#page-172-0).

by one [Process](#page-172-0).

<span id="page-10-5"></span>[Storage](#page-10-5). File Storage A set of [files](#page-10-12) that are stored persistently.

[Storage](#page-10-5).

The [contract version](#page-10-8) is expected to change when [Stor](#page-11-0)[ages](#page-11-0) are added, removed, or renamed, when their access mode changes, or when the available data types of a [Key-Value](#page-10-6) [Storage](#page-10-6) or the data types of [storage](#page-11-0) [elements](#page-10-9) change.

The [deployment version](#page-10-10) is expected to change when preinstalled [elements](#page-10-9) of otherwise unchanged [storages](#page-11-0) are

or a [file](#page-10-12) of a [File Storage](#page-10-5). Used in the specification where

the configured [redundancy](#page-11-1), from structural integrity, i.e. the readability of the structure of a [Key-Value Storage](#page-10-6) or [File](#page-10-5)

over the storage location and a central location for all [storages](#page-11-0)

handles [persistent data](#page-10-17) of AUTOSAR [Adaptive Appli](#page-10-4)[cations](#page-10-4) and other [functional clusters](#page-10-2) in [File Stor-](#page-10-5)

something applies to all kinds of [storage](#page-11-0) [elements](#page-10-9).

[Persistency](#page-10-1) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-172-0)es is not supported as the data is owned exclusively by

stored. This could be a flash device that is accessed directly by [Persistency](#page-10-1), or a file system of the OS that uses an SSD.

[tegrity](#page-10-18) of stored data. It can be configured to use replication of stored data, CRCs, or Hashes. Typically, only replication will

Used in the specification where something applies to all kinds of

and [storage](#page-11-0) level. The actual [update strategy](#page-11-4) of an [el](#page-10-9)[ement](#page-10-9) is derived from [manifest](#page-10-13) parameters for the [element](#page-10-9) and the containing [storage](#page-11-0) defined during design and deploy-

**Terms Description**

one [Process](#page-172-0).

<span id="page-11-3"></span><span id="page-11-2"></span>Service Interface Refers to the [Service Interface](#page-11-2) defined in [\[1\]](#page-12-3). Software Package Refers to the [Software Package](#page-11-3) defined in [\[1\]](#page-12-3).

[storages](#page-11-0).

ment phase.

[age](#page-10-6).

<span id="page-11-6"></span>Physical Storage The actual physical memory on which [persistent data](#page-10-17) is

<span id="page-11-1"></span>Redundancy Redundancy is used by [Persistency](#page-10-1) to ensure the [in-](#page-10-18)

allow to repair corrupted data.

<span id="page-11-0"></span>Storage Refers to either a [Key-Value Storage](#page-10-6) or a [File Storage](#page-10-5).

<span id="page-11-4"></span>Update Strategy [Persistency](#page-10-1) uses update strategies configured on [element](#page-10-9)

<span id="page-11-5"></span>Value A [value](#page-11-5) of a [key-value pair](#page-10-11) stored in a [Key-Value Stor-](#page-10-6)

<span id="page-12-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

<span id="page-12-7"></span>[5] Requirements on Persistency

AUTOSAR\_AP\_RS\_Persistency

AUTOSAR\_AP\_RS\_General

<span id="page-12-11"></span>[9] Specification of Cryptography

of the [Persistency](#page-10-1).

<span id="page-12-5"></span>[3] Specification of Manifest

<span id="page-12-4"></span>[2] Specification of Adaptive Platform Core

AUTOSAR\_AP\_TPS\_ManifestSpecification

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-12-10"></span>[8] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_SWS\_Cryptography

AUTOSAR\_AP\_SWS\_PlatformTypes

<span id="page-12-2"></span>**3.2 Further Applicable Specifications**

<span id="page-12-6"></span>[4] Explanation of Adaptive Platform Software Architecture

<span id="page-12-8"></span>[6] General Requirements specific to Adaptive Platform

<span id="page-12-12"></span>[10] Specification of Platform Types for Adaptive Platform

<span id="page-12-13"></span>[11] Specification of Language Binding for modeled AP data types

AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

AUTOSAR provides a core specification [\[2\]](#page-12-4) which is also applicable for the [Persis](#page-10-1)[tency](#page-10-1). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for implementation

13 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-12-9"></span>[7] Specification of Update and Configuration Management

AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-12-3"></span>[1] Glossary

<span id="page-12-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-13-0"></span>**4 Constraints and Assumptions**

• Although a [Key-Value Storage](#page-10-6) and [File Storage](#page-10-5) can be configured as write-only, the current API always allows read access. Read access is even possible when a [file](#page-10-12) has been opened with [ara::per::FileStorage::Open-](#page-134-1)

There are several constraints on the [Persistency](#page-10-1) configuration that need to be observed by the tooling which creates/processes this part of the [Execution Manifest](#page-10-13).

[Persistency](#page-10-1) can be implemented with different internal architectures, and at the same time, [applications](#page-10-4) and other [functional clusters](#page-10-2) expect a well defined behavior that is independent of the actual implementation of [Persistency](#page-10-1). Therefore, the specification in this document needs to be sufficiently generic to cover the underlying differences. As usual in AUTOSAR Adaptive, the actual implementation is not defined by the specification and is therefore entirely up to the vendor of [Persis-](#page-10-1)

The following subsections list some of the possible implementations of [Persistency](#page-10-1).

In this scenario, [Persistency](#page-10-1) consists solely of a library. The manifest is partly used to configure the compilation of the library (design time parts) and partly transferred to

There is still some freedom regarding the storage of [metadata](#page-10-16) and actual data, and regarding the points in time when [elements](#page-10-9) of a [storage](#page-11-0) are checked regarding redundancy or authenticity or when they are decrypted. E.g. the whole [File Storage](#page-10-5) could be checked when it is opened or the single [files](#page-10-12) could be checked when they

14 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

a configuration file that is read by [Persistency](#page-10-1) at run-time (deployment parts).

<span id="page-13-3"></span>**4.3 Assumptions about the Implementation of Persistency**

<span id="page-13-1"></span>**4.1 Known Limitations**

[FileWriteOnly](#page-134-1).

<span id="page-13-2"></span>**4.2 Constraints on Configuration**

These constraints are defined in [\[3\]](#page-12-5).

[tency](#page-10-1).

<span id="page-13-4"></span>**4.3.1 Library Only**

are opened.

<span id="page-14-0"></span>**4.3.2 Using a Central Daemon**

resulting in additional potential errors.

[per::ReadWriteAccessor::SyncToFile](#page-149-2).

<span id="page-14-2"></span>**4.3.4 Direct Access to Storage Hardware**

arbitrary values on each read access.

described in any detail in this specification.

over the whole memory area.

<span id="page-14-1"></span>**4.3.3 Based on a File System**

the daemon.

In this scenario, the [Persistency](#page-10-1) library connects in the background to a daemon via some IPC mechanism. The manifest influences again the compilation of the library part and is also transferred to configuration files for the library part and possibly also

An implementer has the same freedom regarding data storage, encryption, and checks for redundancy and authenticity as in the last scenario. But an additional challenge is that the communication channel between library and daemon can be lost at any time,

Both a library and a daemon can access [storage](#page-11-0) using the file system services of the operating system. In this case, because AUTOSAR Adaptive is based on POSIX, the file systems will be mounted with specific options that are out of control of the [Persistency](#page-10-1) implementation, but influence the point in time when written data actually appears on the disc. Due to this, it is not possible to guarantee synchronous behavior for calls like [ara::per::KeyValueStorage::SyncToStorage](#page-111-2) or [ara::](#page-149-2)

Independently of whether a daemon is used or not, [Persistency](#page-10-1) can be implemented to access hardware devices like flash memory directly. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses. In the end, the cell will produce

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash driver that takes care of wear leveling, such that a typical implementation of the [Per](#page-10-1)[sistency](#page-10-1) will not have to care about the wear leveling. This use case is therefore not

> «aapFunctionalCluster» Update and Configuration Management

> > «use» «aapRequiredPort»

daemon-based

<span id="page-15-0"></span>**5 Dependencies to Other Functional Clusters**

[form](#page-10-3) is provided in [\[4,](#page-12-6) EXP SW Architecture].

«aapFunctionalCluster» Time Synchronization

«use»

daemon-based

[Clusters](#page-10-2) within the AUTOSAR [Adaptive Platform](#page-10-3).

<span id="page-15-1"></span>**5.1 Provided Interfaces**

«aapFunctionalCluster» Diagnostic Management

> «use» «aapRequiredPort»

+ DiscardPendingChanges() + GetAllKeys() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

daemon-based

This chapter provides an overview of the dependencies to other [Functional Clus](#page-10-2)[ters](#page-10-2) in the AUTOSAR [Adaptive Platform](#page-10-3). Section [5.1](#page-15-1) ["Provided Interfaces"](#page-15-1) lists the direct interfaces provided by [Persistency](#page-10-1) to other [Functional Clusters](#page-10-2).

A detailed technical architecture documentation of the AUTOSAR [Adaptive Plat-](#page-10-3)

«aapFunctionalCluster» State Management

«use» «aapRequiredPort»

daemon-based

«aapAPI,aapPortInterface» Persistency::KeyValueStorage

«aapFunctionalCluster» Persistency

<span id="page-15-2"></span>**Figure 5.1: Interfaces Provided by Persistency to Other Functional Clusters**

Figure [5.1](#page-15-2) ["Interfaces Provided by Persistency to Other Functional Clusters"](#page-15-2) shows the [Key-Value Storage](#page-10-6) interfaces provided by [Persistency](#page-10-1) to other [Functional](#page-10-2)

16 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Section [5.2](#page-17-0) ["Required Interfaces"](#page-17-0) lists the interfaces required by [Persistency](#page-10-1).

«aapFunctionalCluster» Persistency

<span id="page-16-0"></span>**Figure 5.2: Interfaces Provided by Persistency to Other Functional Clusters**

Figure [5.2](#page-16-0) ["Interfaces Provided by Persistency to Other Functional Clusters"](#page-16-0) shows the [File Storage](#page-10-5) interfaces provided by [Persistency](#page-10-1) to other [Functional Clus-](#page-10-2)

Diagnostic Management This interface is used for general persistency handling.

Diagnostic Management This interface is used to read and write data to files.

software packages.

Diagnostic Management This interface should be used to persist key-value data. State Management This interface should be used to persist information (e.g. update session). Time Synchronization Time Synchronization should use this interface to

startup.

Diagnostic Management This interface is used to read and write data to files.

[KeyValueStorage](#page-101-1) Diagnostic Management This interface should be used to persist key-value data. 5

17 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

software packages.

received software packages.

received software packages.

Update and Configuration Management should use this interface to store files, for example received

Vehicle Update and Configuration Management should use this interface to store files, for example

persist the last received timestamp to enable a faster

Update and Configuration Management should

Update and Configuration Management should use this interface to store files, for example received

Vehicle Update and Configuration Management should use this interface to store files, for example

Vehicle Update and Configuration Management should use this interface to store its internal state.

use this interface to store its internal state.

«aapAPI,aapPortInterface» Persistency::FileStorage

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

[ters](#page-10-2) within the AUTOSAR [Adaptive Platform](#page-10-3).

*Interface Functional Cluster Purpose*

Update and Configuration

Update and Configuration

Update and Configuration

Vehicle Update and Configuration

Vehicle Update and Configuration

Vehicle Update and Configuration

Management

Management

Management

Management

Management

Management

Persistency Handling Operations

FileStorage Operations

KeyValueStorage Operations

[FileStorage](#page-121-3)

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

4

Execution Management Execution Management should use this interface to

State Management This interface should be used to persist information (e.g. update session). Time Synchronization Time Synchronization should use this interface to

startup.

Diagnostic Management This interface is used to read and write data to files.

Diagnostic Management This interface is used to read and write data to files.

**Table 5.1: Interfaces provided to other Functional Clusters**

«aapFunctionalCluster» Persistency

«aapAPI,aapNativeInterf... Log and Trace::Logger

«aapFunctionalClust... Log and Trace

**Figure 5.3: Interfaces required by Persistency from other Functional Clusters**

18 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

+ IsEnabled() + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«use» «use»

software packages.

received software packages.

received software packages.

+ GetCurrentTime() + GetRateDeviation()

daemon-based

+ RegisterStatusChangeNotifier()

+ RegisterTimeLeapNotifier()

+ UnregisterTimeLeapNotifier()

downloaded packages.

read/write persistent data.

persist the last received timestamp to enable a faster

Update and Configuration Management should

Update and Configuration Management should use this interface to store files, for example received

Vehicle Update and Configuration Management should use this interface to store files, for example

This interface should be used to store files, for example

Vehicle Update and Configuration Management should use this interface to store files, for example

> «aapAPI,aapPortInterface» Time Synchronization::SynchronizedTimeBaseConsumer

«use» «aapRequiredPort»

+ GetTimeWithStatus(): SynchronizedTimeBaseStatus

+ RegisterSynchronizationStateChangeNotifier()

+ RegisterTimePrecisionMeasurementNotifier() + RegisterTimeValidationNotification() + UnregisterStatusChangeNotifier()

+ UnregisterSynchronizationStateChangeNotifier()

+ UnregisterTimePrecisionMeasurementNotifier() + UnregisterTimeValidationNotification()

> «aapFunctionalCluster» Time Synchronization

Vehicle Update and Configuration Management should use this interface to store its internal state.

use this interface to store its internal state.

*Interface Functional Cluster Purpose*

Update and Configuration

Update and Configuration

Update and Configuration

«aapAPI,aapNativeInterf... Cryptography::CryptoStack

<span id="page-17-1"></span>«aapFunctionalClust... Cryptography daemon-based

Vehicle Update and Configuration

Vehicle Update and Configuration

Vehicle Update and Configuration

Management

Management

[ReadAccessor](#page-137-2)

[ReadWriteAccessor](#page-148-2)

Management

Management

Management

Management

<span id="page-17-0"></span>**5.2 Required Interfaces**

«aapInternal» Non-volatile Storage

«use»

Operating System

Figure [5.3](#page-17-1) ["Interfaces required by Persistency from other Functional Clusters"](#page-17-1) shows the interfaces required by [Persistency](#page-10-1) from other [Functional Clusters](#page-10-2) within

Cryptography CryptoStack This interface may be used to ensure confidentiality and

Log and Trace Logger [Persistency](#page-10-1) shall use this interface to log standardized

**Table 5.2: Interfaces required from other Functional Clusters**

19 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Time Synchronization SynchronizedTimeBaseConsumer [Persistency](#page-10-1) should use this interface to determine

messages.

integrity of the persisted data.

modification timestamp.

timestamps included in the meta-information of files, e.g.,

the AUTOSAR [Adaptive Platform](#page-10-3).

*Functional Cluster Interface Purpose*

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00107\]](#page-148-3) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00144\]](#page-117-2) [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00313\]](#page-95-3) [\[SWS\\_PER\\_00314\]](#page-95-4) [\[SWS\\_PER\\_00315\]](#page-95-5) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00325\]](#page-102-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00329\]](#page-122-2) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00352\]](#page-92-3) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2) [\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00416\]](#page-139-3) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00434\]](#page-117-3) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00567\]](#page-75-3)

<span id="page-19-0"></span>**6 Requirements Tracing**

that this requirement is not fulfilled by this document.

<span id="page-19-1"></span>**Requirement Description Satisfied by [RS\_AP\_00115]** Public namespaces. [\[SWS\\_PER\\_00002\]](#page-35-3)

The following table references the requirements specified in the AUTOSAR RS Persistency [\[5\]](#page-12-7) and the AUTOSAR RS General [\[6\]](#page-12-8), and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means

5

20 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-19-2"></span>**[RS\_AP\_00119]** Return values / application errors. [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2)

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00107\]](#page-148-3) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00144\]](#page-117-2) [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00313\]](#page-95-3) [\[SWS\\_PER\\_00314\]](#page-95-4) [\[SWS\\_PER\\_00315\]](#page-95-5) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00324\]](#page-101-3) [\[SWS\\_PER\\_00325\]](#page-102-3) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00328\]](#page-122-4) [\[SWS\\_PER\\_00329\]](#page-122-2) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00350\]](#page-96-1) [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00352\]](#page-92-3) [\[SWS\\_PER\\_00355\]](#page-93-3) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00373\]](#page-86-2) [\[SWS\\_PER\\_00374\]](#page-87-3) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00415\]](#page-138-2) [\[SWS\\_PER\\_00416\]](#page-139-3) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00434\]](#page-117-3) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00459\]](#page-101-4) [\[SWS\\_PER\\_00460\]](#page-121-4) [\[SWS\\_PER\\_00461\]](#page-138-3) [\[SWS\\_PER\\_00462\]](#page-149-4) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00567\]](#page-75-3) [\[SWS\\_PER\\_00568\]](#page-83-4) [\[SWS\\_PER\\_00569\]](#page-87-4)

4

5

21 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-20-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2)

[\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00144\]](#page-117-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00315\]](#page-95-5) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00350\]](#page-96-1) [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00355\]](#page-93-3) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00434\]](#page-117-3) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00554\]](#page-104-3)

[\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00339\]](#page-101-5) [\[SWS\\_PER\\_00340\]](#page-121-5) [\[SWS\\_PER\\_00342\]](#page-137-4) [\[SWS\\_PER\\_00343\]](#page-148-4) [\[SWS\\_PER\\_00354\]](#page-93-5) [\[SWS\\_PER\\_00359\]](#page-85-4) [\[SWS\\_PER\\_00362\]](#page-81-4) [\[SWS\\_PER\\_00411\]](#page-94-2) [\[SWS\\_PER\\_00412\]](#page-94-3) [\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00435\]](#page-118-2) [\[SWS\\_PER\\_00436\]](#page-118-3)

[\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00435\]](#page-118-2) [\[SWS\\_PER\\_00436\]](#page-118-3)

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00354\]](#page-93-5) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1)

5

[\[SWS\\_PER\\_00437\]](#page-119-2)

4

<span id="page-21-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00044\]](#page-106-0)

<span id="page-21-2"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3)

<span id="page-21-3"></span>**[RS\_AP\_00125]** Enumerator and constant names. [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3)

<span id="page-21-1"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2)

5

22 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

[\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00554\]](#page-104-3)

[\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00353\]](#page-36-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00472\]](#page-36-3) [\[SWS\\_PER\\_00473\]](#page-36-4) [\[SWS\\_PER\\_00474\]](#page-36-5) [\[SWS\\_PER\\_00475\]](#page-36-6) [\[SWS\\_PER\\_00476\]](#page-36-7) [\[SWS\\_PER\\_00536\]](#page-36-8) [\[SWS\\_PER\\_00537\]](#page-37-0) [\[SWS\\_PER\\_00538\]](#page-37-1) [\[SWS\\_PER\\_00539\]](#page-37-2) [\[SWS\\_PER\\_00540\]](#page-37-3) [\[SWS\\_PER\\_00541\]](#page-38-0) [\[SWS\\_PER\\_00542\]](#page-38-1) [\[SWS\\_PER\\_00543\]](#page-38-2) [\[SWS\\_PER\\_00544\]](#page-38-3) [\[SWS\\_PER\\_00545\]](#page-39-1) [\[SWS\\_PER\\_00546\]](#page-40-0) [\[SWS\\_PER\\_00547\]](#page-45-0) [\[SWS\\_PER\\_00548\]](#page-45-1) [\[SWS\\_PER\\_00549\]](#page-71-1) [\[SWS\\_PER\\_00550\]](#page-72-0) [\[SWS\\_PER\\_00551\]](#page-67-0) [\[SWS\\_PER\\_00552\]](#page-67-1) [\[SWS\\_PER\\_00553\]](#page-67-2) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00564\]](#page-37-4)

[\[SWS\\_PER\\_00567\]](#page-75-3)

[\[SWS\\_PER\\_00567\]](#page-75-3)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2)

5

4

<span id="page-22-0"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1)

**Requirement Description Satisfied by**

<span id="page-22-1"></span>**[RS\_AP\_00129]** Public types defined by functional

memory allocation.

clusters shall be designed to allow implementation without dynamic

5

4

[\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00459\]](#page-101-4) [\[SWS\\_PER\\_00460\]](#page-121-4) [\[SWS\\_PER\\_00461\]](#page-138-3) [\[SWS\\_PER\\_00462\]](#page-149-4) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00568\]](#page-83-4)

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00107\]](#page-148-3) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00313\]](#page-95-3) [\[SWS\\_PER\\_00314\]](#page-95-4) [\[SWS\\_PER\\_00315\]](#page-95-5) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00352\]](#page-92-3) [\[SWS\\_PER\\_00355\]](#page-93-3) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2) [\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00567\]](#page-75-3) [\[SWS\\_PER\\_00568\]](#page-83-4)

[\[SWS\\_PER\\_00569\]](#page-87-4)

[\[SWS\\_PER\\_00569\]](#page-87-4)

[\[SWS\\_PER\\_00569\]](#page-87-4)

5

24 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00568\]](#page-83-4)

4

<span id="page-23-0"></span>**[RS\_AP\_00132]** noexcept behavior of API functions [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2)

**Requirement Description Satisfied by**

<span id="page-23-1"></span>**[RS\_AP\_00134]** noexcept behavior of class

destructors

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00355\]](#page-93-3) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00567\]](#page-75-3)

[\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00524\]](#page-69-0) [\[SWS\\_PER\\_CONSTR\\_00006\]](#page-69-1)

[\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00433\]](#page-79-1)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2)

5

4

<span id="page-24-1"></span>**[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2)

<span id="page-24-0"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1)

5

25 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-24-2"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-24-3"></span>**[RS\_AP\_00139]** Return type of synchronous function calls.

4

[\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00567\]](#page-75-3)

[\[SWS\\_PER\\_00340\]](#page-121-5) [\[SWS\\_PER\\_00359\]](#page-85-4)

[\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00435\]](#page-118-2)

[\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0)

[\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00324\]](#page-101-3) [\[SWS\\_PER\\_00325\]](#page-102-3) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00328\]](#page-122-4) [\[SWS\\_PER\\_00329\]](#page-122-2) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00373\]](#page-86-2) [\[SWS\\_PER\\_00374\]](#page-87-3) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00415\]](#page-138-2) [\[SWS\\_PER\\_00416\]](#page-139-3) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00568\]](#page-83-4)

[\[SWS\\_PER\\_00339\]](#page-101-5) [\[SWS\\_PER\\_00340\]](#page-121-5) [\[SWS\\_PER\\_00342\]](#page-137-4) [\[SWS\\_PER\\_00343\]](#page-148-4) [\[SWS\\_PER\\_00459\]](#page-101-4) [\[SWS\\_PER\\_00460\]](#page-121-4) [\[SWS\\_PER\\_00461\]](#page-138-3) [\[SWS\\_PER\\_00462\]](#page-149-4)

[\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00116\]](#page-113-2)

[\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00370\]](#page-83-2)

[\[SWS\\_PER\\_00362\]](#page-81-4)

[\[SWS\\_PER\\_00436\]](#page-118-3)

[\[SWS\\_PER\\_00431\]](#page-136-0)

[\[SWS\\_PER\\_00569\]](#page-87-4)

[\[SWS\\_PER\\_00372\]](#page-87-2)

4

<span id="page-25-2"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types. [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00339\]](#page-101-5)

<span id="page-25-1"></span>**[RS\_AP\_00143]** Use 32-bit integral types by default. [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3)

<span id="page-25-5"></span>**[RS\_AP\_00144]** Availability of a named constructor. [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00113\]](#page-129-0)

**Requirement Description Satisfied by**

<span id="page-25-8"></span>**[RS\_AP\_00141]** Usage of out parameters. [\[SWS\\_PER\\_00044\]](#page-106-0)

<span id="page-25-3"></span>**[RS\_AP\_00145]** Availability of special member functions.

<span id="page-25-7"></span>**[RS\_AP\_00146]** Classes whose construction requires

<span id="page-25-6"></span>**[RS\_AP\_00147]** Classes that are created with an

<span id="page-25-4"></span>**[RS\_AP\_00153]** Assignment operators should restrict "this" to lvalues

interaction by the ARA framework.

InstanceSpecifier as an argument are not copyable, but at most movable.

<span id="page-25-0"></span>**[RS\_AP\_00149]** Guidance on error handling. [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00571\]](#page-36-9)

5

[\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00144\]](#page-117-2) [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00302\]](#page-65-0) [\[SWS\\_PER\\_00303\]](#page-65-1) [\[SWS\\_PER\\_00304\]](#page-65-2) [\[SWS\\_PER\\_00309\]](#page-39-2) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2) [\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00425\]](#page-40-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00434\]](#page-117-3) [\[SWS\\_PER\\_00494\]](#page-62-1) [\[SWS\\_PER\\_00495\]](#page-63-0) [\[SWS\\_PER\\_00499\]](#page-63-1) [\[SWS\\_PER\\_00501\]](#page-63-2) [\[SWS\\_PER\\_00502\]](#page-64-1) [\[SWS\\_PER\\_00503\]](#page-64-2) [\[SWS\\_PER\\_00534\]](#page-63-3) [\[SWS\\_PER\\_00535\]](#page-64-3)

[\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00324\]](#page-101-3) [\[SWS\\_PER\\_00325\]](#page-102-3) [\[SWS\\_PER\\_00339\]](#page-101-5) [\[SWS\\_PER\\_00359\]](#page-85-4) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00362\]](#page-81-4) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00373\]](#page-86-2) [\[SWS\\_PER\\_00374\]](#page-87-3) [\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2) [\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [\[SWS\\_PER\\_00459\]](#page-101-4) [\[SWS\\_PER\\_00496\]](#page-63-4) [\[SWS\\_PER\\_00497\]](#page-63-5) [\[SWS\\_PER\\_00498\]](#page-63-6) [\[SWS\\_PER\\_00506\]](#page-62-2) [\[SWS\\_PER\\_00569\]](#page-87-4)

4

<span id="page-26-0"></span>**[RS\_PER\_00001]** Storage of Persistent Data [\[SWS\\_PER\\_00107\]](#page-148-3) [\[SWS\\_PER\\_00110\]](#page-123-2)

<span id="page-26-1"></span>**[RS\_PER\_00002]** Retrieval of Persistent Data [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4)

5

27 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3) [\[SWS\\_PER\\_00331\]](#page-62-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2) [\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00496\]](#page-63-4) [\[SWS\\_PER\\_00497\]](#page-63-5) [\[SWS\\_PER\\_00498\]](#page-63-6) [\[SWS\\_PER\\_00499\]](#page-63-1) [\[SWS\\_PER\\_00501\]](#page-63-2) [\[SWS\\_PER\\_00502\]](#page-64-1) [\[SWS\\_PER\\_00504\]](#page-64-4) [\[SWS\\_PER\\_00505\]](#page-64-5) [\[SWS\\_PER\\_00534\]](#page-63-3) [\[SWS\\_PER\\_00535\]](#page-64-3) [\[SWS\\_PER\\_00565\]](#page-64-6)

[\[SWS\\_PER\\_00566\]](#page-64-7) [\[SWS\\_PER\\_CONSTR\\_00006\]](#page-69-1)

5

[\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00144\]](#page-117-2) [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00328\]](#page-122-4) [\[SWS\\_PER\\_00329\]](#page-122-2) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00340\]](#page-121-5) [\[SWS\\_PER\\_00342\]](#page-137-4) [\[SWS\\_PER\\_00343\]](#page-148-4) [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00415\]](#page-138-2) [\[SWS\\_PER\\_00416\]](#page-139-3) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00434\]](#page-117-3) [\[SWS\\_PER\\_00435\]](#page-118-2) [\[SWS\\_PER\\_00436\]](#page-118-3) [\[SWS\\_PER\\_00437\]](#page-119-2) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00440\]](#page-72-1) [\[SWS\\_PER\\_00441\]](#page-119-3) [\[SWS\\_PER\\_00442\]](#page-120-3) [\[SWS\\_PER\\_00443\]](#page-120-4) [\[SWS\\_PER\\_00444\]](#page-120-5) [\[SWS\\_PER\\_00445\]](#page-121-6) [\[SWS\\_PER\\_00457\]](#page-68-0) [\[SWS\\_PER\\_00458\]](#page-72-2) [\[SWS\\_PER\\_00460\]](#page-121-4) [\[SWS\\_PER\\_00461\]](#page-138-3) [\[SWS\\_PER\\_00462\]](#page-149-4) [\[SWS\\_PER\\_00507\]](#page-66-1) [\[SWS\\_PER\\_00508\]](#page-66-2) [\[SWS\\_PER\\_00509\]](#page-66-3) [\[SWS\\_PER\\_00510\]](#page-66-4) [\[SWS\\_PER\\_00511\]](#page-66-5) [\[SWS\\_PER\\_00512\]](#page-67-3) [\[SWS\\_PER\\_00513\]](#page-67-4) [\[SWS\\_PER\\_00514\]](#page-68-1) [\[SWS\\_PER\\_00515\]](#page-68-2) [\[SWS\\_PER\\_00516\]](#page-68-3) [\[SWS\\_PER\\_00517\]](#page-68-4) [\[SWS\\_PER\\_00518\]](#page-68-5) [\[SWS\\_PER\\_00519\]](#page-68-6) [\[SWS\\_PER\\_00520\]](#page-69-2) [\[SWS\\_PER\\_00521\]](#page-69-3) [\[SWS\\_PER\\_00522\]](#page-69-4) [\[SWS\\_PER\\_00523\]](#page-69-5)

4

<span id="page-27-0"></span>**[RS\_PER\_00003]** Key-Value Storage [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2)

<span id="page-27-1"></span>**[RS\_PER\_00004]** File Storage [\[SWS\\_PER\\_00107\]](#page-148-3) [\[SWS\\_PER\\_00110\]](#page-123-2)

5

28 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

[\[SWS\\_PER\\_00570\]](#page-72-3) [\[SWS\\_PER\\_CONSTR\\_00006\]](#page-69-1)

[\[SWS\\_PER\\_00524\]](#page-69-0) [\[SWS\\_PER\\_00525\]](#page-69-6) [\[SWS\\_PER\\_00526\]](#page-70-0) [\[SWS\\_PER\\_00527\]](#page-70-1) [\[SWS\\_PER\\_00528\]](#page-70-2) [\[SWS\\_PER\\_00529\]](#page-70-3) [\[SWS\\_PER\\_00530\]](#page-70-4) [\[SWS\\_PER\\_00531\]](#page-70-5) [\[SWS\\_PER\\_00532\]](#page-71-2) [\[SWS\\_PER\\_00533\]](#page-71-3) [\[SWS\\_PER\\_00557\]](#page-70-6) [\[SWS\\_PER\\_00568\]](#page-83-4)

[\[SWS\\_PER\\_00464\]](#page-41-3) [\[SWS\\_PER\\_00465\]](#page-41-4) [\[SWS\\_PER\\_00559\]](#page-54-1) [\[SWS\\_PER\\_00562\]](#page-57-1)

[\[SWS\\_PER\\_00318\]](#page-48-1) [\[SWS\\_PER\\_00319\]](#page-48-2) [\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00439\]](#page-48-3) [\[SWS\\_PER\\_00447\]](#page-49-0) [\[SWS\\_PER\\_00448\]](#page-49-1) [\[SWS\\_PER\\_00480\]](#page-45-2) [\[SWS\\_PER\\_00481\]](#page-46-0) [\[SWS\\_PER\\_00482\]](#page-46-1) [\[SWS\\_PER\\_00483\]](#page-46-2) [\[SWS\\_PER\\_00484\]](#page-46-3) [\[SWS\\_PER\\_00485\]](#page-47-0) [\[SWS\\_PER\\_00486\]](#page-47-1) [\[SWS\\_PER\\_00487\]](#page-47-2) [\[SWS\\_PER\\_00488\]](#page-47-3) [\[SWS\\_PER\\_00489\]](#page-47-4) [\[SWS\\_PER\\_00490\]](#page-48-4) [\[SWS\\_PER\\_00555\]](#page-48-5) [\[SWS\\_PER\\_00558\]](#page-54-2) [\[SWS\\_PER\\_00560\]](#page-57-3) [\[SWS\\_PER\\_00561\]](#page-57-4)

[\[SWS\\_PER\\_00319\]](#page-48-2) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00439\]](#page-48-3) [\[SWS\\_PER\\_00447\]](#page-49-0) [\[SWS\\_PER\\_00448\]](#page-49-1) [\[SWS\\_PER\\_00452\]](#page-44-3) [\[SWS\\_PER\\_00453\]](#page-45-3) [\[SWS\\_PER\\_00454\]](#page-45-4) [\[SWS\\_PER\\_00455\]](#page-45-5) [\[SWS\\_PER\\_00456\]](#page-53-1) [\[SWS\\_PER\\_00477\]](#page-53-2) [\[SWS\\_PER\\_00478\]](#page-53-3) [\[SWS\\_PER\\_00479\]](#page-53-4) [\[SWS\\_PER\\_00555\]](#page-48-5) [\[SWS\\_PER\\_00556\]](#page-53-5) [\[SWS\\_PER\\_00572\]](#page-53-6)

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2) [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00252\]](#page-54-3) [\[SWS\\_PER\\_00253\]](#page-54-4) [\[SWS\\_PER\\_00254\]](#page-54-5) [\[SWS\\_PER\\_00265\]](#page-55-1) [\[SWS\\_PER\\_00266\]](#page-55-2) [\[SWS\\_PER\\_00267\]](#page-55-3) [\[SWS\\_PER\\_00275\]](#page-58-0) [\[SWS\\_PER\\_00277\]](#page-58-1) [\[SWS\\_PER\\_00281\]](#page-59-1) [\[SWS\\_PER\\_00283\]](#page-59-2) [\[SWS\\_PER\\_00304\]](#page-65-2) [\[SWS\\_PER\\_00317\]](#page-44-2) [\[SWS\\_PER\\_00318\]](#page-48-1) [\[SWS\\_PER\\_00319\]](#page-48-2) [\[SWS\\_PER\\_00321\]](#page-61-1) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00379\]](#page-52-1) [\[SWS\\_PER\\_00380\]](#page-52-2) [\[SWS\\_PER\\_00382\]](#page-53-8) [\[SWS\\_PER\\_00383\]](#page-54-6) [\[SWS\\_PER\\_00384\]](#page-55-4) [\[SWS\\_PER\\_00385\]](#page-55-5) [\[SWS\\_PER\\_00386\]](#page-56-1) [\[SWS\\_PER\\_00387\]](#page-56-2) [\[SWS\\_PER\\_00388\]](#page-57-5) [\[SWS\\_PER\\_00389\]](#page-57-6) [\[SWS\\_PER\\_00390\]](#page-57-7) [\[SWS\\_PER\\_00391\]](#page-57-8)

5

[\[SWS\\_PER\\_00563\]](#page-57-2)

[\[SWS\\_PER\\_00573\]](#page-53-7)

4

<span id="page-28-0"></span>**[RS\_PER\_00005]** Encryption and Decryption [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2)

<span id="page-28-2"></span>**[RS\_PER\_00008]** Detection of Data Corruption [\[SWS\\_PER\\_00221\]](#page-44-1) [\[SWS\\_PER\\_00317\]](#page-44-2)

<span id="page-28-3"></span>**[RS\_PER\_00009]** Recovery of Corrupted Data [\[SWS\\_PER\\_00317\]](#page-44-2) [\[SWS\\_PER\\_00318\]](#page-48-1)

5

29 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-28-1"></span>**[RS\_PER\_00010]** Configurable Layout of Persistent Data

4

[\[SWS\\_PER\\_00392\]](#page-59-3) [\[SWS\\_PER\\_00393\]](#page-59-4) [\[SWS\\_PER\\_00394\]](#page-59-5) [\[SWS\\_PER\\_00395\]](#page-59-6) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00439\]](#page-48-3) [\[SWS\\_PER\\_00447\]](#page-49-0) [\[SWS\\_PER\\_00448\]](#page-49-1) [\[SWS\\_PER\\_00449\]](#page-42-0) [\[SWS\\_PER\\_00450\]](#page-42-1) [\[SWS\\_PER\\_00451\]](#page-42-2) [\[SWS\\_PER\\_00456\]](#page-53-1) [\[SWS\\_PER\\_00463\]](#page-50-1) [\[SWS\\_PER\\_00464\]](#page-41-3) [\[SWS\\_PER\\_00465\]](#page-41-4) [\[SWS\\_PER\\_00466\]](#page-42-3) [\[SWS\\_PER\\_00467\]](#page-42-4) [\[SWS\\_PER\\_00468\]](#page-42-5) [\[SWS\\_PER\\_00469\]](#page-50-2) [\[SWS\\_PER\\_00470\]](#page-50-3) [\[SWS\\_PER\\_00471\]](#page-51-1) [\[SWS\\_PER\\_00477\]](#page-53-2) [\[SWS\\_PER\\_00478\]](#page-53-3) [\[SWS\\_PER\\_00479\]](#page-53-4) [\[SWS\\_PER\\_00555\]](#page-48-5) [\[SWS\\_PER\\_00556\]](#page-53-5) [\[SWS\\_PER\\_00558\]](#page-54-2) [\[SWS\\_PER\\_00559\]](#page-54-1) [\[SWS\\_PER\\_00560\]](#page-57-3) [\[SWS\\_PER\\_00561\]](#page-57-4) [\[SWS\\_PER\\_00562\]](#page-57-1) [\[SWS\\_PER\\_00563\]](#page-57-2) [\[SWS\\_PER\\_00572\]](#page-53-6) [\[SWS\\_PER\\_00573\]](#page-53-7) [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-51-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-51-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-55-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-56-3) [\[SWS\\_PER\\_CONSTR\\_00005\]](#page-58-2)

[\[SWS\\_PER\\_00492\]](#page-61-3) [\[SWS\\_PER\\_00493\]](#page-71-4)

[\[SWS\\_PER\\_00253\]](#page-54-4) [\[SWS\\_PER\\_00254\]](#page-54-5) [\[SWS\\_PER\\_00265\]](#page-55-1) [\[SWS\\_PER\\_00266\]](#page-55-2) [\[SWS\\_PER\\_00267\]](#page-55-3) [\[SWS\\_PER\\_00379\]](#page-52-1) [\[SWS\\_PER\\_00380\]](#page-52-2) [\[SWS\\_PER\\_00382\]](#page-53-8) [\[SWS\\_PER\\_00383\]](#page-54-6) [\[SWS\\_PER\\_00384\]](#page-55-4) [\[SWS\\_PER\\_00385\]](#page-55-5) [\[SWS\\_PER\\_00456\]](#page-53-1) [\[SWS\\_PER\\_00463\]](#page-50-1) [\[SWS\\_PER\\_00469\]](#page-50-2) [\[SWS\\_PER\\_00470\]](#page-50-3) [\[SWS\\_PER\\_00471\]](#page-51-1) [\[SWS\\_PER\\_00477\]](#page-53-2) [\[SWS\\_PER\\_00478\]](#page-53-3) [\[SWS\\_PER\\_00479\]](#page-53-4) [\[SWS\\_PER\\_00556\]](#page-53-5) [\[SWS\\_PER\\_00558\]](#page-54-2) [\[SWS\\_PER\\_00559\]](#page-54-1) [\[SWS\\_PER\\_00572\]](#page-53-6) [\[SWS\\_PER\\_00573\]](#page-53-7) [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-51-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-51-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-55-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-56-3)

[\[SWS\\_PER\\_00277\]](#page-58-1) [\[SWS\\_PER\\_00281\]](#page-59-1) [\[SWS\\_PER\\_00283\]](#page-59-2) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00379\]](#page-52-1) [\[SWS\\_PER\\_00380\]](#page-52-2) [\[SWS\\_PER\\_00386\]](#page-56-1) [\[SWS\\_PER\\_00387\]](#page-56-2) [\[SWS\\_PER\\_00388\]](#page-57-5) [\[SWS\\_PER\\_00389\]](#page-57-6) [\[SWS\\_PER\\_00390\]](#page-57-7) [\[SWS\\_PER\\_00391\]](#page-57-8) [\[SWS\\_PER\\_00392\]](#page-59-3) [\[SWS\\_PER\\_00393\]](#page-59-4) [\[SWS\\_PER\\_00394\]](#page-59-5) [\[SWS\\_PER\\_00395\]](#page-59-6) [\[SWS\\_PER\\_00463\]](#page-50-1) [\[SWS\\_PER\\_00469\]](#page-50-2) [\[SWS\\_PER\\_00470\]](#page-50-3) [\[SWS\\_PER\\_00471\]](#page-51-1) [\[SWS\\_PER\\_00560\]](#page-57-3) [\[SWS\\_PER\\_00561\]](#page-57-4) [\[SWS\\_PER\\_00562\]](#page-57-1) [\[SWS\\_PER\\_00563\]](#page-57-2) [\[SWS\\_PER\\_CONSTR\\_00005\]](#page-58-2)

[\[SWS\\_PER\\_00463\]](#page-50-1) [\[SWS\\_PER\\_00469\]](#page-50-2) [\[SWS\\_PER\\_00470\]](#page-50-3) [\[SWS\\_PER\\_00471\]](#page-51-1)

4

<span id="page-29-3"></span>**[RS\_PER\_00011]** Storage Quota [\[SWS\\_PER\\_00321\]](#page-61-1) [\[SWS\\_PER\\_00491\]](#page-61-2)

<span id="page-29-0"></span>**[RS\_PER\_00012]** Installation [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00252\]](#page-54-3)

<span id="page-29-1"></span>**[RS\_PER\_00013]** Update [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00275\]](#page-58-0)

<span id="page-29-2"></span>**[RS\_PER\_00014]** Rollback [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00396\]](#page-60-3)

5

30 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00470\]](#page-50-3) [\[SWS\\_PER\\_00471\]](#page-51-1)

[\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-146-3)

[\[SWS\\_PER\\_00451\]](#page-42-2) [\[SWS\\_PER\\_00466\]](#page-42-3) [\[SWS\\_PER\\_00467\]](#page-42-4) [\[SWS\\_PER\\_00468\]](#page-42-5)

[\[SWS\\_PER\\_00567\]](#page-75-3)

[\[SWS\\_PER\\_00554\]](#page-104-3)

[\[SWS\\_PER\\_00410\]](#page-35-6)

4

<span id="page-30-2"></span>**[RS\_PER\_00016]** Cleanup [\[SWS\\_PER\\_00446\]](#page-60-4) [\[SWS\\_PER\\_00463\]](#page-50-1)

<span id="page-30-3"></span>**[RS\_PER\_00017]** Storage Size [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2)

<span id="page-30-0"></span>**[RS\_PER\_00018]** Initialization and Shutdown [\[SWS\\_PER\\_00408\]](#page-35-4) [\[SWS\\_PER\\_00409\]](#page-35-5)

<span id="page-30-1"></span>**[RS\_PER\_00019]** Authentication [\[SWS\\_PER\\_00449\]](#page-42-0) [\[SWS\\_PER\\_00450\]](#page-42-1)

**Table 6.1: RequirementsTracing**

31 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-31-0"></span>**7 Functional Specification**

directory of a file system).

<span id="page-31-1"></span>**7.1 The Architecture of Persistency**

The [Persistency](#page-10-1) offers two different mechanisms to access persistent memory: [Key-Value Storages](#page-10-6) offer access to a set of [keys](#page-10-15) with associated [values](#page-11-5) (similar to a database), while [File Storages](#page-10-5) offer access to a set of [files](#page-10-12) (similar to a

The typical usage of the [Persistency](#page-10-1) within an [Adaptive Application](#page-10-4) is depicted in [Figure](#page-31-3) [7.1.](#page-31-3) As shown there, an [Adaptive Application](#page-10-4) can use a combination of multiple [Key-Value Storages](#page-10-6) and multiple [File Storages](#page-10-5). Of course,

> «process» Adaptive Application

«subsystem,entity» Persistency

> «entity» File Storage D

> «entity» File Storage C

+ File\_D1 + File\_D2 + File\_Dn

<span id="page-31-3"></span>**Figure 7.1: Typical usage of [Persistency](#page-10-1) within an [Adaptive Application](#page-10-4)**

[Persistency](#page-10-1) can also be used directly by other [Functional Clusters](#page-10-2) without involvement of the [application](#page-10-4). The library part of these [Functional Clusters](#page-10-2) will use dedicated deployment information of [Persistency](#page-10-1), while Daemons of [Func-](#page-10-2)

The [Persistency](#page-10-1) usage of an [Adaptive Application](#page-10-4) is modeled in the [Exe](#page-10-13)[cution Manifest](#page-10-13) (furtheron simply referred to as the "[manifest](#page-10-13)") as part of the

32 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[tional Clusters](#page-10-2) can be modeled similarly to [Adaptive Applications](#page-10-4).

+ File\_C1 + File\_C2 + File\_Cn

the same applies to other [functional clusters](#page-10-2) using [Persistency](#page-10-1).

«entity» Key-Value Storage A + Key\_A1 = Value\_A1 + Key\_A2 = Value\_A2 + Key\_An = Value\_An

«entity» Key-Value Storage B + Key\_B1 = Value\_B1 + Key\_B2 = Value\_B2 + Key\_Bn = Value\_Bn

<span id="page-31-2"></span>**7.1.1 Persistency in the Manifest**

[AdaptiveApplicationSwComponentType](#page-155-1)s of an [Executable](#page-158-0). The model has two principal parts: The application design information, aggregated by the [Persis](#page-168-0)[tencyKeyValueStorageInterface](#page-168-0) and the [PersistencyFileStorageInter](#page-166-0)[face](#page-166-0), and the deployment information, aggregated by the [PersistencyKeyVal](#page-168-1)[ueStorage](#page-168-1) and the [PersistencyFileStorage](#page-166-1). The latter is also used when the

The API specification holds the classes [ara::per::KeyValueStorage](#page-101-1) and [ara::](#page-121-3) [per::FileStorage](#page-121-3) for access to a [Key-Value Storage](#page-10-6) or a [File Storage](#page-10-5), respectively. The global functions of these classes receive either the identifier (the fully qualified [shortName](#page-174-0) path) of a [PortPrototype](#page-172-1) typed by a [PersistencyInter](#page-166-2)[face](#page-166-2), or the [shortName](#page-174-0) path of a [FunctionalClusterInteractsWithPersis](#page-159-0)[tencyDeploymentMapping](#page-159-0). Both are then used as an ara::core::Instance-Specifier input parameter (see [subsection](#page-97-1) [8.2.1](#page-97-1) and [subsection](#page-113-1) [8.3.1\)](#page-113-1). Depending on the nature of the [PortPrototype](#page-172-1) or on the value of [FunctionalCluster-](#page-159-0)[InteractsWithPersistencyDeploymentMapping](#page-159-0).[persistencyAccess](#page-159-1), the

**Read Only** if the [PortPrototype](#page-172-1) is instantiated as [RPortPrototype](#page-174-1) or [Func](#page-159-0)[tionalClusterInteractsWithPersistencyDeploymentMapping](#page-159-0)[.](#page-159-1)

**Read/Write** if the [PortPrototype](#page-172-1) is instantiated as [PRPortPrototype](#page-162-0) or

**Write Only** if the [PortPrototype](#page-172-1) is instantiated as [PPortPrototype](#page-162-1) or [Func](#page-159-0)[tionalClusterInteractsWithPersistencyDeploymentMapping](#page-159-0)[.](#page-159-1)

In case of application access to Persistency, the [manifest](#page-10-13) contains separate deployment data for each [Process](#page-172-0) that references the [Executable](#page-158-0). The [Process](#page-172-0) is bound to the deployment data by specialization of the class [PersistencyPort-](#page-169-0)[PrototypeToDeploymentMapping](#page-169-0), which refers to a [PortPrototype](#page-172-1) typed by a

For simplification reasons, the information that applies to both the [Key-Value Stor](#page-10-6)[ages](#page-10-6) and the [File Storages](#page-10-5) is collected in base classes in the [manifest](#page-10-13), namely in [PersistencyInterface](#page-166-2) for [PersistencyKeyValueStorageInterface](#page-168-0) and [PersistencyFileStorageInterface](#page-166-0), and in [PersistencyDeployment](#page-163-1) for

Likewise, the common information about [key-value pairs](#page-10-11) and [files](#page-10-12) is collected in [PersistencyInterfaceElement](#page-167-0) for [PersistencyDataElement](#page-162-2) and [Per](#page-165-0)[sistencyFileElement](#page-165-0), and in [PersistencyDeploymentElement](#page-163-2) for [Persis-](#page-167-1)

33 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[PersistencyInterface](#page-166-2), a [PersistencyDeployment](#page-163-1), and the [Process](#page-172-0).

[PersistencyKeyValueStorage](#page-168-1) and [PersistencyFileStorage](#page-166-1).

[FunctionalClusterInteractsWithPersistencyDeploymentMapping](#page-159-0)[.](#page-159-1)

[Persistency](#page-10-1) is accessed directly by another [Functional Cluster](#page-10-2).

[Key-Value Storage](#page-10-6) or [File Storage](#page-10-5) will be accessible as:

[persistencyAccess](#page-159-1) is [read](#page-159-2), or

[persistencyAccess](#page-159-1) is [write](#page-160-1).

**Usage of base classes in the manifest**

[tencyKeyValuePair](#page-167-1) and [PersistencyFile](#page-165-1).

[persistencyAccess](#page-159-1) is [readWrite](#page-160-0), or

And the link between application design and deployment information, represented by [PersistencyPortPrototypeToDeploymentMapping](#page-169-0), is specialized as [Persis](#page-169-1)[tencyPortPrototypeToKeyValueStorageMapping](#page-169-1) and [PersistencyPort-](#page-169-2)

Every [Key-Value Storage](#page-10-6) is either represented by a [PortPrototype](#page-172-1) typed by a [PersistencyKeyValueStorageInterface](#page-168-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-155-1), or by a [FunctionalClus](#page-159-0)[terInteractsWithPersistencyDeploymentMapping](#page-159-0), and in both cases by a [PersistencyKeyValueStorage](#page-168-1) containing deployment information. Every [Key-](#page-10-6) [-Value Storage](#page-10-6) can hold multiple [key-value pairs](#page-10-11). [Key-value pairs](#page-10-11) can be added and removed at run-time by the [Adaptive Application](#page-10-4) or [Functional](#page-10-2) [Cluster](#page-10-2) using the [Persistency](#page-10-1) API (see [subsubsection](#page-107-0) [8.2.5.8](#page-107-0) and [subsubsection](#page-108-0)

A [Key-Value Storage](#page-10-6) with predefined [key-value pairs](#page-10-11) can be deployed with default data during installation or update of an [Adaptive Application](#page-10-4) or [Func](#page-10-2)[tional Cluster](#page-10-2). This operation is (indirectly) triggered by the Update and Configuration Management [\[7\]](#page-12-9) during installation or update using the deployment information and data provided by the [software package](#page-11-3) of the [Adaptive Appli-](#page-10-4)

The link between application design and deployment information of a [Key-](#page-10-6) [-Value Storage](#page-10-6) is represented by [PersistencyPortPrototypeToKeyVal](#page-169-1)[ueStorageMapping](#page-169-1), which refers to a [PortPrototype](#page-172-1) typed by a [Persis](#page-168-0)[tencyKeyValueStorageInterface](#page-168-0), the corresponding [PersistencyKeyVal-](#page-168-1)

Every [File Storage](#page-10-5) is represented by a [PortPrototype](#page-172-1) typed by a [Per](#page-166-0)[sistencyFileStorageInterface](#page-166-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-155-1), or by a [FunctionalClusterInter](#page-159-0)[actsWithPersistencyDeploymentMapping](#page-159-0), and in both cases by a [Persis](#page-166-1)[tencyFileStorage](#page-166-1) containing deployment information. Every [File Storage](#page-10-5) can hold multiple [files](#page-10-12) as described in [\[3\]](#page-12-5). Similar to the [key-value pairs](#page-10-11) mentioned above, [files](#page-10-12) can be created and deleted at run-time by the [Adaptive Applica](#page-10-4)[tion](#page-10-4) or [Functional Cluster](#page-10-2) using the [Persistency](#page-10-1) API (see [subsubsection](#page-128-1)

A [File Storage](#page-10-5) with predefined [files](#page-10-12) with initial content can be deployed during installation or update. This operation is also (indirectly) triggered by the Update and Configuration Management [\[7\]](#page-12-9). All needed deployment information

34 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[PrototypeToFileStorageMapping](#page-169-2).

[8.2.5.9\)](#page-108-0).

[ueStorage](#page-168-1), and a [Process](#page-172-0).

<span id="page-33-1"></span>**7.1.3 File Storages in the Manifest**

<span id="page-33-0"></span>**7.1.2 Key-Value Storages in the Manifest**

[cation](#page-10-4) or [Functional Cluster](#page-10-2). See [subsection](#page-50-0) [7.2.6.](#page-50-0)

[8.3.11.11,](#page-128-1) [subsubsection](#page-134-0) [8.3.11.13,](#page-134-0) and [subsubsection](#page-124-0) [8.3.11.5\)](#page-124-0).

and [files](#page-10-12) come with the [software package](#page-11-3) of the [Adaptive Application](#page-10-4) or

The link between application design and deployment information of a [File Storage](#page-10-5) is represented by [PersistencyPortPrototypeToFileStorageMapping](#page-169-2), which refers to a [PortPrototype](#page-172-1) typed by a [PersistencyFileStorageInterface](#page-166-0), the

35 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[Functional Cluster](#page-10-2). See [subsection](#page-50-0) [7.2.6.](#page-50-0)

corresponding [PersistencyFileStorage](#page-166-1), and a [Process](#page-172-0).

<span id="page-35-0"></span>**7.2 General Features of Persistency**

the C++ namespace ara::per.c*[\(RS\\_AP\\_00115\)](#page-19-1)*

<span id="page-35-2"></span>**7.2.1.1 Initialization and Shutdown of Persistency**

(i.e. the [Adaptive Platform Foundation](#page-10-7)).

<span id="page-35-1"></span>**7.2.1 Functional Cluster Lifecycle**

protect itself against such eventualities.

tialize was called.c*[\(RS\\_PER\\_00018\)](#page-30-0)*

*[PER\\_00018\)](#page-30-0)*

*[00018\)](#page-30-0)*

<span id="page-35-3"></span>**[SWS\_PER\_00002]** dAll specified classes within the [Persistency](#page-10-1) shall reside within

Using ara::core::Initialize and ara::core::Deinitialize, the application initializes and de-initializes all [functional clusters](#page-10-2) with direct ARA interfaces

<span id="page-35-4"></span>**[SWS\_PER\_00408]** dWhen ara::core::Initialize is called, the [Persistency](#page-10-1) shall read in the [manifest](#page-10-13) information and prepare the access structures to all [Key-](#page-10-6) [-Value Storages](#page-10-6) and [File Storages](#page-10-5) that are defined in the [manifest](#page-10-13).c*[\(RS\\_-](#page-30-0)*

<span id="page-35-5"></span>**[SWS\_PER\_00409]** dWhen ara::core::Deinitialize is called, the [Persis](#page-10-1)[tency](#page-10-1) shall implicitly ensure that all open [files](#page-10-12) of all [File Storages](#page-10-5) are persisted as though [ara::per::ReadWriteAccessor::SyncToFile](#page-149-2) was called and closed as though the [ara::per::UniqueHandle](#page-85-5)s were destructed, and that not persisted [values](#page-11-5) in all [Key-Value Storages](#page-10-6) are dropped as though [ara::per::](#page-112-2) [KeyValueStorage::DiscardPendingChanges](#page-112-2) was called. Afterwards, [Persis](#page-10-1)[tency](#page-10-1) shall free remaining resources that are not exposed by objects held by the application, including but not limited to the configuration of [Persistency](#page-10-1).c*[\(RS\\_PER\\_-](#page-30-0)*

The [application](#page-10-4) is expected not to call any API of [Persistency](#page-10-1) (directly or indirectly through other [functional clusters](#page-10-2)) before calling ara::core::Initialize or after calling ara::core::Deinitialize, but [Persistency](#page-10-1) needs to

<span id="page-35-6"></span>**[SWS\_PER\_00410]**{DRAFT} dAll functions of [Persistency](#page-10-1) and all methods of its classes shall call ara::core::Abort when they are called after static initialization but before ara::core::Initialize was called or after ara::core::Deini-

Error handling in [Persistency](#page-10-1) is aligned with the guidelines described in [\[2\]](#page-12-4). To this end, the [Persistency](#page-10-1) has to implement a set of standard classes and APIs, which

<span id="page-36-3"></span>**[SWS\_PER\_00472]** d[Persistency](#page-10-1) shall use the error codes defined in [ara::per::](#page-91-4) [PerErrc](#page-91-4) to report problems to the calling [application](#page-10-4) via ara::core::Result. Vendors of [Persistency](#page-10-1) may add their own errors to [ara::per::PerErrc](#page-91-4), using

[ara::per::PerErrc](#page-91-4) belongs to the [ara::per::PerErrorDomain](#page-94-4), which can be

<span id="page-36-4"></span>**[SWS\_PER\_00473]** d[ara::per::GetPerDomain](#page-92-4) shall return the global [ara::](#page-94-4)

To create its own [Persistency](#page-10-1) error codes, the [application](#page-10-4) may use [ara::](#page-92-5)

<span id="page-36-5"></span>**[SWS\_PER\_00474]** d[ara::per::MakeErrorCode](#page-92-5) shall return an ara::core:: ErrorCode when called with an error code from [ara::per::PerErrc](#page-91-4).c*[\(RS\\_AP\\_-](#page-22-0)*

<span id="page-36-2"></span>**[SWS\_PER\_00353]** d[ara::per::PerErrorDomain::Name](#page-95-6) shall return the NUL-

<span id="page-36-6"></span>**[SWS\_PER\_00475]** d[ara::per::PerErrorDomain::Message](#page-95-7) shall return the error message associated with the passed ara::core::ErrorCode.c*[\(RS\\_AP\\_00128\)](#page-22-0)*

The whole [Persistency](#page-10-1) API has been designed to be exception-less. If an [ap](#page-10-4)[plication](#page-10-4) prefers to use exceptions, it may use [ara::per::PerErrorDomain::](#page-96-2) [ThrowAsException](#page-96-2), or simply ara::core::ErrorCode::ThrowAsException.

<span id="page-36-7"></span>**[SWS\_PER\_00476]** d[ara::per::PerErrorDomain::ThrowAsException](#page-96-2) shall throw an [ara::per::PerException](#page-93-6) that is created from the passed error code.c

<span id="page-36-9"></span>**[SWS\_PER\_00571]** dWhen [Persistency](#page-10-1) detects an inconsistency in the [manifest](#page-10-13) including invalid or non-existing URIs, it shall treat this situation as a violation as defined

<span id="page-36-8"></span>**[SWS\_PER\_00536]** dWhen a function or method of [Persistency](#page-10-1) encounters a problem with the hardware or the underlaying operating system services during the access to a [storage](#page-11-0) or an [element](#page-10-9) of a [storage](#page-11-0), [Persistency](#page-10-1) shall return the error

37 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-36-0"></span>**7.2.2 Error Handling**

are described in this section.

[per::MakeErrorCode](#page-92-5).

*[00128\)](#page-22-0)*

*[\(RS\\_AP\\_00128\)](#page-22-0)*

codes above 255.c*[\(RS\\_AP\\_00128\)](#page-22-0)*

used by an [application](#page-10-4) to classify returned errors.

in [\[2\]](#page-12-4) and call ara::core::Abort.c*[\(RS\\_AP\\_00149\)](#page-25-0)*

[kPhysicalStorageFailure](#page-91-5).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

<span id="page-36-1"></span>**7.2.2.1 Handling of General Errors**

[per::PerErrorDomain](#page-94-4) object.c*[\(RS\\_AP\\_00128\)](#page-22-0)*

terminated string "Per".c*[\(RS\\_AP\\_00128\)](#page-22-0)*

When [kPhysicalStorageFailure](#page-91-5) occurs, the [application](#page-10-4) cannot access the affected [storage](#page-11-0) any more. Depending on the system, a reboot might restore the

<span id="page-37-0"></span>**[SWS\_PER\_00537]** dWhen a method of [Persistency](#page-10-1) would modify the underlying [storage](#page-11-0), but the [storage](#page-11-0) is configured as read-only (the [PortPrototype](#page-172-1) that is typed by the corresponding [PersistencyInterface](#page-166-2) is instantiated as [RPortPro](#page-174-1)[totype](#page-174-1)), [Persistency](#page-10-1) shall return the error [kIllegalWriteAccess](#page-91-6).c*[\(RS\\_AP\\_-](#page-22-0)*

<span id="page-37-1"></span>**[SWS\_PER\_00538]** dWhen a function of [Persistency](#page-10-1) is called with an ara:: core::InstanceSpecifier that is not available in the [manifest](#page-10-13), [Persistency](#page-10-1)

The two previous errors ([kIllegalWriteAccess](#page-91-6) and [kStorageNotFound](#page-91-7)) occur when the configuration does not match the implemented access to a [storage](#page-11-0). An [application](#page-10-4) might be implemented to be aware of this possibility and react accordingly to the error by avoiding (write) accesses to the [storage](#page-11-0). If the [application](#page-10-4) depends on (write) access to the [storage](#page-11-0), these errors would hint at an incorrect

<span id="page-37-2"></span>**[SWS\_PER\_00539]** dWhen a function or method of [Persistency](#page-10-1) detects a fundamental problem in the structure of the [storage](#page-11-0) that prevents accessing the [storage](#page-11-0),

The [application](#page-10-4) can restore a corrupted [storage](#page-11-0) by calling [ara::per::Recov](#page-98-2)[erKeyValueStorage](#page-98-2), [ara::per::ResetKeyValueStorage](#page-99-2), [ara::per::Re](#page-114-2)[coverAllFiles](#page-114-2), or [ara::per::ResetAllFiles](#page-115-2). When the [kIntegrityCor](#page-91-8)[rupted](#page-91-8) is reported for an [element](#page-10-9) of a [storage](#page-11-0), [integrity](#page-10-18) can be restored by calling [ara::per::KeyValueStorage::RecoverKey](#page-109-2), [ara::per::KeyVal](#page-110-2)[ueStorage::ResetKey](#page-110-2), [ara::per::FileStorage::RecoverFile](#page-125-2), or [ara::](#page-126-2)

When [Persistency](#page-10-1) detects insufficient or broken redundancy, it will report [kVali-](#page-91-9)

<span id="page-37-3"></span>**[SWS\_PER\_00540]** dWhen encryption or decryption of [persistent data](#page-10-17) fails within a function or method of [Persistency](#page-10-1), [Persistency](#page-10-1) shall return the error

<span id="page-37-4"></span>**[SWS\_PER\_00564]** dWhen the calculation or verification of the [MAC](#page-10-19) of [persistent](#page-10-17) [data](#page-10-17) fails within a function or method of [Persistency](#page-10-1), [Persistency](#page-10-1) shall return

The two previous errors can occur when the configured cryptographic keys or algorithms are not available at run time, or when the [storage](#page-11-0) or the [element](#page-10-9) of a [stor](#page-11-0)[age](#page-11-0) is corrupted. The latter case could be detected or even avoided by configuring

38 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[Persistency](#page-10-1) shall return the error [kIntegrityCorrupted](#page-91-8).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

shall return the error [kStorageNotFound](#page-91-7).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

access.

*[00128\)](#page-22-0)*

configuration of the [storage](#page-11-0).

[per::FileStorage::ResetFile](#page-126-2).

[kEncryptionFailed](#page-91-10).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

[redundancy](#page-11-1).

[dationFailed](#page-91-9) as described in [\[SWS\\_PER\\_00221\]](#page-44-1).

the error [kAuthenticationFailed](#page-92-6).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

<span id="page-38-0"></span>**[SWS\_PER\_00541]** dWhen a method of [Persistency](#page-10-1) tries to read data from a [file](#page-10-12), but the position is already at the end, [Persistency](#page-10-1) shall return the error [kIsEof](#page-91-11).c

This error can typically be dealt with by the [application](#page-10-4), and can be avoided by

<span id="page-38-1"></span>**[SWS\_PER\_00542]** dWhen a function or method of [Persistency](#page-10-1) would create a [file](#page-10-12), but the number of existing [files](#page-10-12) already equals the configured [Persistency-](#page-166-0)[FileStorageInterface](#page-166-0).[maxNumberOfFiles](#page-166-3) of the corresponding [File Stor-](#page-10-5)

This error might occur when a new [file](#page-10-12) is opened for writing, or when a [File Stor](#page-10-5)[age](#page-10-5) is updated or when it is recovered after an error. An [application](#page-10-4) seeing this error might delete some [files](#page-10-12) to be able to create the new [file](#page-10-12) (or [files](#page-10-12)), or reset the [File Storage](#page-10-5) to the initial state using [ara::per::ResetAllFiles](#page-115-2) or [ara::](#page-76-2)

<span id="page-38-2"></span>**[SWS\_PER\_00543]** dWhen a function or method of [Persistency](#page-10-1) would increase the size of a [storage](#page-11-0) or an [element](#page-10-9) of a [storage](#page-11-0) such that the total storage size would exceed the configured [PersistencyDeployment](#page-163-1).[maximumAllowedSize](#page-163-3) of the [storage](#page-11-0), [Persistency](#page-10-1) shall return the error [kQuotaExceeded](#page-92-8).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

This error means that the [application](#page-10-4) tried to store data that exceeds the configured quota of a [storage](#page-11-0). The [application](#page-10-4) has to be able to deal with this situation, and either write less data to the affected [storage](#page-11-0) or remove outdated data from this [storage](#page-11-0), or reset the affected [element](#page-10-9)/[stor](#page-11-0)[age](#page-11-0) with a call to [ara::per::ResetKeyValueStorage](#page-99-2), [ara::per::ResetAll-](#page-115-2)[Files](#page-115-2), [ara::per::KeyValueStorage::ResetKey](#page-110-2), [ara::per::FileStor-](#page-126-2)

<span id="page-38-3"></span>**[SWS\_PER\_00544]** dWhen a function or method of [Persistency](#page-10-1) cannot increase the size of a [storage](#page-11-0) because the [physical storage](#page-11-6) is not sufficient (e.g. file system quoata exceeded or partition full), [Persistency](#page-10-1) shall return the error [kOut-](#page-91-0)

This error means that some other [storage](#page-11-0) or even a completely independent process occupies so much [physical storage](#page-11-6) that [Persistency](#page-10-1) cannot store additional data. This can only happen if [PersistencyDeployment](#page-163-1).[maximumAllowedSize](#page-163-3) is configured to a higher value than [PersistencyDeployment](#page-163-1).[minimumSustained-](#page-163-0)[Size](#page-163-0). The [application](#page-10-4) has to be able to deal with this situation, and either write less data to the affected [storage](#page-11-0) or remove outdated data from this or another [storage](#page-11-0), or reset this or another [element](#page-10-9)/[storage](#page-11-0) with a call to [ara::per::ResetKeyVal](#page-99-2)[ueStorage](#page-99-2), [ara::per::ResetAllFiles](#page-115-2), [ara::per::KeyValueStorage::](#page-110-2) [ResetKey](#page-110-2), [ara::per::FileStorage::ResetFile](#page-126-2), or even [ara::per::Re-](#page-76-2)

39 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[age::ResetFile](#page-126-2), or even [ara::per::ResetPersistency](#page-76-2).

[age](#page-10-5), [Persistency](#page-10-1) shall return the error [kTooManyFiles](#page-92-7).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

*[\(RS\\_AP\\_00128\)](#page-22-0)*

[per::ResetPersistency](#page-76-2).

[OfStorageSpace](#page-91-0).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

[setPersistency](#page-76-2).

using [ara::per::ReadAccessor::IsEof](#page-148-5).

<span id="page-39-0"></span>**7.2.3 Parallel Access to Persistent Data**

(e.g. using ara::com).

[Interfaces](#page-11-2) for communication.

[ara::per::ResetAllFiles](#page-115-2).

[cardPendingChanges](#page-112-2).

*[\(RS\\_PER\\_00001\)](#page-26-0)*

According to [\[8\]](#page-12-10), the [persistent data](#page-10-17) is local to one [Process](#page-172-0). Therefore, [Per](#page-10-1)[sistency](#page-10-1) will never share [persistent data](#page-10-17) between two (or more) [Process](#page-172-0)es, even of the same [Executable](#page-158-0). The background of this decision is that [Persistency](#page-10-1) should not provide an additional communication path for [applications](#page-10-4) besides the mechanisms provided by the [functional cluster](#page-10-2) Communication Management

<span id="page-39-2"></span>**[SWS\_PER\_00309]** d[Persistent data](#page-10-17) shall always be local to one [Process](#page-172-0).c

If [persistent data](#page-10-17) needs to be accessed by multiple [Process](#page-172-0)es (of the same or different [applications](#page-10-4)), it is the duty of the application designer to provide [Service](#page-11-2)

[Persistency](#page-10-1) is, on the other hand, prepared to handle concurrent access from multiple threads of the same [application](#page-10-4), running in the context of the same [Process](#page-172-0). To create shared access to a [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5), either the [ara::per::SharedHandle](#page-81-5) returned by [ara::per::OpenKeyValueStorage](#page-97-3) and [ara::per::OpenFileStorage](#page-113-3) can be passed on (i.e. copied) to another thread, or [ara::per::OpenKeyValueStorage](#page-97-3) and [ara::per::OpenFileStorage](#page-113-3) can be called in independent threads for the same [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5), respectively. All operations of the [Key-Value Storage](#page-10-6) and [File Storage](#page-10-5) support concurrent access from multiple threads, though operations like [ara::per::Recov](#page-98-2)[erKeyValueStorage](#page-98-2) and [ara::per::ResetKeyValueStorage](#page-99-2) or [ara::per::](#page-114-2) [RecoverAllFiles](#page-114-2) and [ara::per::ResetAllFiles](#page-115-2) will only succeed when the

<span id="page-39-1"></span>**[SWS\_PER\_00545]** dWhen a function of [Persistency](#page-10-1) that modifies a [storage](#page-11-0) is called while another function that modifies the same [storage](#page-11-0) is being executed,

This restriction also applies to global functions like [ara::per::UpdatePersis](#page-75-4)[tency](#page-75-4), which will only succeed if no [storage](#page-11-0) is open, and no other thread is currently modifying a [storage](#page-11-0) with functions like [ara::per::RecoverKeyValueStorage](#page-98-2) or

Access to single [key-value pairs](#page-10-11) of a [Key-Value Storage](#page-10-6) is possible from multiple threads at the same time, because the operation of [ara::per::KeyValueStorage::GetValue](#page-105-2) and [ara::per::KeyValueStor](#page-107-2)[age::SetValue](#page-107-2) are atomic, as are those of [ara::per::KeyValueStorage::Re](#page-108-2)[moveKey](#page-108-2), [ara::per::KeyValueStorage::RemoveAllKeys](#page-111-5), [ara::per::Key-](#page-111-2)[ValueStorage::SyncToStorage](#page-111-2), and [ara::per::KeyValueStorage::Dis-](#page-112-2)

Access to single [files](#page-10-12) of a [File Storage](#page-10-5) cannot be shared between multiple threads, because it would be impossible to synchronize read and write accesses and [t](#page-85-5)he corresponding change of the seek position in a [file](#page-10-12). Accordingly, the [ara::](#page-85-5)

40 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

corresponding [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5) is not opened.

[Persistency](#page-10-1) shall return the error [kResourceBusy](#page-91-12).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

[per::UniqueHandle](#page-85-5) returned by the [OpenFile\\*](#page-128-4) APIs can only be moved to another thread, and trying to open an already opened [file](#page-10-12) will fail. Likewise, operations like [ara::per::FileStorage::DeleteFile](#page-124-4), [ara::per::FileStorage::Re](#page-125-2)[coverFile](#page-125-2), and [ara::per::FileStorage::ResetFile](#page-126-2) will also not be possible

<span id="page-40-0"></span>**[SWS\_PER\_00546]** dWhen a method of [ara::per::FileStorage](#page-121-3) that opens or modifies a [file](#page-10-12) is called while the same [file](#page-10-12) is currently open or being modified by another method, [Persistency](#page-10-1) shall return the error [kResourceBusy](#page-91-12).c*[\(RS\\_AP\\_-](#page-22-0)*

[Files](#page-10-12) are implicitly closed when their [ara::per::UniqueHandle](#page-85-5) goes out of

<span id="page-40-1"></span>**[SWS\_PER\_00425]** dWhen a [File Storage](#page-10-5) is closed, because all related [ara::](#page-81-5) [per::SharedHandle](#page-81-5)s go out of scope, any [files](#page-10-12) which are still open are also

Accessing a [ara::per::UniqueHandle](#page-85-5) of a [file](#page-10-12) of a closed [File Storage](#page-10-5) will

41 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

scope, or when the [File Storage](#page-10-5) to which they belong is closed.

on open [files](#page-10-12).

closed.c*[\(RS\\_PER\\_00001\)](#page-26-0)*

result in undefined behavior.

*[00128\)](#page-22-0)*

<span id="page-41-0"></span>**7.2.4 Security Concepts**

is not aware of this fact.

can be detected.

mechanisms (like secure boot).

(like AES GCM) can be used.

The [Persistency](#page-10-1) supports protection of the authenticity and confidentiality of data stored in a [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5). Which kind of protection is applied and the used algorithms are decided at deployment time. The [application](#page-10-4)

If confidentiality of data shall be protected, a [storage](#page-11-0) or an [element](#page-10-9) of a [storage](#page-11-0) are encrypted after the creation of the [storage](#page-11-0) and when the [storage](#page-11-0) is saved, and are decrypted when a [storage](#page-11-0) is opened. Therefore, only encrypted data is stored persistently. In case of a read-only [storage](#page-11-0), encryption is done only once during

If authenticity of data shall be protected, a message authentication code ([MAC](#page-10-19)) is generated after the creation of a [storage](#page-11-0) and when the [storage](#page-11-0) is saved, and verified when the [storage](#page-11-0) is opened. Therefore, unauthorized modifications to the [storage](#page-11-0)

In case of a read-only [storage](#page-11-0), it is also possible to protect the authenticity of the [storage](#page-11-0)(or an [element](#page-10-9) therein) by calculating a hash value of the data to be protected and comparing this calculated value to a hash value provided in the [manifest](#page-10-13). This assumes that the authenticity of the processed manifest is protected using other

If authenticity and confidentiality shall be protected, authenticated encryption schemes

<span id="page-41-1"></span>**[SWS\_PER\_00210]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-164-0) exists in the [manifest](#page-10-13), and [PersistencyDeploymentToCryptoKeySlot-](#page-164-0)[Mapping](#page-164-0).[keySlotUsage](#page-164-1) is set to [encryption](#page-158-1), the [Persistency](#page-10-1) shall encrypt all data related to the [storage](#page-11-0) using the algorithm specified by [Persistency-](#page-164-0)[DeploymentToCryptoKeySlotMapping](#page-164-0).[cryptoAlgorithmString](#page-164-2) before stor-

<span id="page-41-3"></span>**[SWS\_PER\_00464]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-164-3)[Mapping](#page-164-3) exists in the [manifest](#page-10-13), and [PersistencyDeploymentElementTo-](#page-164-3)[CryptoKeySlotMapping](#page-164-3).[keySlotUsage](#page-164-4) is set to [encryption](#page-158-1), the [Persistency](#page-10-1) shall encrypt the [element](#page-10-9) data using the algorithm specified by [Persistency-](#page-164-3)[DeploymentElementToCryptoKeySlotMapping](#page-164-3).[cryptoAlgorithmString](#page-164-5) be-

<span id="page-41-2"></span>**[SWS\_PER\_00211]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-164-0) exists in the [manifest](#page-10-13), and [PersistencyDeploymentToCryptoKeySlot-](#page-164-0)[Mapping](#page-164-0).[keySlotUsage](#page-164-1) is set to [encryption](#page-158-1), the [Persistency](#page-10-1) shall decrypt all data related to the [storage](#page-11-0) using the algorithm specified by [Persistency-](#page-164-0)[DeploymentToCryptoKeySlotMapping](#page-164-0).[cryptoAlgorithmString](#page-164-2) after reading

<span id="page-41-4"></span>**[SWS\_PER\_00465]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-164-3)[Mapping](#page-164-3) exists in the [manifest](#page-10-13), and [PersistencyDeploymentElementTo-](#page-164-3)

42 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

fore storing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010\)](#page-28-1)*

installation, decryption is done every time the [storage](#page-11-0) is opened.

ing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010\)](#page-28-1)*

it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010\)](#page-28-1)*

[CryptoKeySlotMapping](#page-164-3).[keySlotUsage](#page-164-4) is set to [encryption](#page-158-1), the [Persistency](#page-10-1) shall decrypt the [element](#page-10-9) data using the algorithm specified by [Persistency-](#page-164-3)[DeploymentElementToCryptoKeySlotMapping](#page-164-3).[cryptoAlgorithmString](#page-164-5) af-

<span id="page-42-0"></span>**[SWS\_PER\_00449]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-164-0) exists in the [manifest](#page-10-13), and [PersistencyDeploymentToCryptoKeySlot-](#page-164-0)[Mapping](#page-164-0).[keySlotUsage](#page-164-1) is set to [verification](#page-158-2), the [Persistency](#page-10-1) shall create and store a message authentication code ([MAC](#page-10-19)) for all data related to the [storage](#page-11-0) using the algorithm specified by [PersistencyDeploymentToCryptoKeySlot-](#page-164-0)[Mapping](#page-164-0).[cryptoAlgorithmString](#page-164-2) when storing it to the persistent memory.c*[\(RS\\_-](#page-30-1)*

<span id="page-42-3"></span>**[SWS\_PER\_00466]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-164-3)[Mapping](#page-164-3) exists in the [manifest](#page-10-13), and [PersistencyDeploymentElementTo-](#page-164-3)[CryptoKeySlotMapping](#page-164-3).[keySlotUsage](#page-164-4) is set to [verification](#page-158-2), the [Persis](#page-10-1)[tency](#page-10-1) shall create and store a message authentication code ([MAC](#page-10-19)) for the [ele](#page-10-9)[ment](#page-10-9) data using the algorithm specified by [PersistencyDeploymentElementTo-](#page-164-3)[CryptoKeySlotMapping](#page-164-3).[cryptoAlgorithmString](#page-164-5) when storing it to the persis-

<span id="page-42-1"></span>**[SWS\_PER\_00450]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-164-0) exists in the [manifest](#page-10-13), and [PersistencyDeploymentToCryptoKeySlot-](#page-164-0)[Mapping](#page-164-0).[keySlotUsage](#page-164-1) is set to [verification](#page-158-2), the [Persistency](#page-10-1) shall verify the [MAC](#page-10-19) of all data related to the [storage](#page-11-0) using the algorithm specified by [Persistency-](#page-164-0)[DeploymentToCryptoKeySlotMapping](#page-164-0).[cryptoAlgorithmString](#page-164-2) after reading

<span id="page-42-4"></span>**[SWS\_PER\_00467]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-164-3)[Mapping](#page-164-3) exists in the [manifest](#page-10-13), and [PersistencyDeploymentElementTo-](#page-164-3)[CryptoKeySlotMapping](#page-164-3).[keySlotUsage](#page-164-4) is set to [verification](#page-158-2), the [Per](#page-10-1)[sistency](#page-10-1) shall verify the [MAC](#page-10-19) of the [element](#page-10-9) data using the algorithm specified by [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-164-3).[cryp](#page-164-5)[toAlgorithmString](#page-164-5) after reading it from persistent memory.c*[\(RS\\_PER\\_00019,](#page-30-1)*

<span id="page-42-2"></span>**[SWS\_PER\_00451]** dIf [PersistencyDeploymentToCryptoKeySlotMapping](#page-164-0)[.](#page-164-6) [verificationHash](#page-164-6) is available, the [Persistency](#page-10-1) shall calculate a hash value over all data related to the [storage](#page-11-0) using the hash algorithm specified by [Persistency-](#page-164-0)[DeploymentToCryptoKeySlotMapping](#page-164-0).[cryptoAlgorithmString](#page-164-2) and verify that the calculated hash value matches [PersistencyDeploymentToCrypto-](#page-164-0)

<span id="page-42-5"></span>**[SWS\_PER\_00468]** dIf [PersistencyDeploymentElementToCryptoKeySlot-](#page-164-3)[Mapping](#page-164-3).[verificationHash](#page-164-7) is available, the [Persistency](#page-10-1) shall calculate a hash value over the [element](#page-10-9) data using the hash algorithm specified by [Persistency-](#page-164-3)[DeploymentElementToCryptoKeySlotMapping](#page-164-3).[cryptoAlgorithmString](#page-164-5) [a](#page-164-3)nd verify that the calculated hash value matches [PersistencyDeployment-](#page-164-3)

43 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[KeySlotMapping](#page-164-0).[verificationHash](#page-164-6).c*[\(RS\\_PER\\_00019,](#page-30-1) [RS\\_PER\\_00010\)](#page-28-1)*

ter reading it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010\)](#page-28-1)*

*[PER\\_00019,](#page-30-1) [RS\\_PER\\_00010\)](#page-28-1)*

*[RS\\_PER\\_00010\)](#page-28-1)*

tent memory.c*[\(RS\\_PER\\_00019,](#page-30-1) [RS\\_PER\\_00010\)](#page-28-1)*

it from persistent memory.c*[\(RS\\_PER\\_00019,](#page-30-1) [RS\\_PER\\_00010\)](#page-28-1)*

[ElementToCryptoKeySlotMapping](#page-164-3).[verificationHash](#page-164-7).c*[\(RS\\_PER\\_00019,](#page-30-1)*

The [Persistency](#page-10-1) will use the services of the Cryptography [\[9\]](#page-12-11) for all cryptographic

44 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[RS\\_PER\\_00010\)](#page-28-1)*

operations.

<span id="page-44-0"></span>**7.2.5 Redundancy Concepts**

*[00009,](#page-28-3) [RS\\_PER\\_00010\)](#page-28-1)*

[\[SWS\\_PER\\_00447\]](#page-49-0).

The [Persistency](#page-10-1) shall take care of the integrity of the stored data, both for safety purposes and to prevent data loss. This can be achieved by calculating CRCs or hash values of the stored data, and by creating redundant copies. All these measures effectively create some [redundancy](#page-11-1) for the stored data. The concrete measures to be taken are configurable: The application designer can use [PersistencyInterface](#page-166-2)[.](#page-166-4) [redundancy](#page-166-4) to request [redundancy](#page-11-1) (by setting it to [redundant](#page-170-0) or [redundant-](#page-170-1)[PerElement](#page-170-1)), or use [PersistencyInterface](#page-166-2).[redundancyHandling](#page-167-2) to preselect the actual measures to be taken. During deployment, the integrator can define the actual measures taken to ensure data integrity using [PersistencyDeployment](#page-163-1).[re](#page-163-4)[dundancyHandling](#page-163-4). If [PersistencyInterface](#page-166-2).[redundancyHandling](#page-167-2) is configured, the integrator shall use it as a guidance, but may also choose other, more

<span id="page-44-2"></span>**[SWS\_PER\_00317]** dThe [Persistency](#page-10-1) shall store redundant information for every [storage](#page-11-0) represented by a [PersistencyDeployment](#page-163-1) where [Persisten](#page-163-1)[cyDeployment](#page-163-1).[redundancyHandling](#page-163-4) is configured.c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_-](#page-28-3)*

The actual handling of the [redundancy](#page-11-1) configured during deployment is described in the following sections, see also [\[SWS\\_PER\\_00318\]](#page-48-1), [\[SWS\\_PER\\_00319\]](#page-48-2), and

<span id="page-44-1"></span>**[SWS\_PER\_00221]** d[Persistency](#page-10-1) shall check the redundant data when accessing stored data. When the stored data is corrupted, [Persistency](#page-10-1) shall try to restore it using the available [redundancy](#page-11-1). If [Persistency](#page-10-1) is not able to recover using the

Depending on the actual implementation, [Persistency](#page-10-1) might access the stored data at different times, e.g. when ara::core::Initialize is called, when a [Key-](#page-10-6) [-Value Storage](#page-10-6) is opened, or when a [file](#page-10-12) is accessed. The question whether the [redundancy](#page-11-1) is sufficient for recovery is also implementation specific and can only

When the recovery failed, the [application](#page-10-4) can choose to use [ara::per::Recov](#page-98-2)[erKeyValueStorage](#page-98-2), [ara::per::KeyValueStorage::RecoverKey](#page-109-2), [ara::](#page-114-2) [per::RecoverAllFiles](#page-114-2), or [ara::per::FileStorage::RecoverFile](#page-125-2) to recover as much as possible and set the corresponding [Key-Value Storage](#page-10-6) or [File](#page-10-5)

<span id="page-44-3"></span>**[SWS\_PER\_00452]** dWhen [ara::per::RecoverKeyValueStorage](#page-98-2) is called, [Persistency](#page-10-1) shall restore the [Key-Value Storage](#page-10-6) to a consistent state, including [redundancy](#page-11-1). First, the infrastructure of the whole [Key-Value Storage](#page-10-6) shall be restored, then [Persistency](#page-10-1) shall try to recover all [key-value pairs](#page-10-11) available in the [Key-Value Storage](#page-10-6) as described in [\[SWS\\_PER\\_00453\]](#page-45-3). Depending on available information, the whole [Key-Value Storage](#page-10-6) might be reset to the initial state as described in [\[SWS\\_PER\\_00456\]](#page-53-1), losing all updated [values](#page-11-5) of its [key-value pairs](#page-10-11), or may contain outdated [key-value pairs](#page-10-11) after the operation.c*[\(RS\\_PER\\_00009\)](#page-28-3)*

45 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

appropriate measures based on superior knowledge of the final system.

[redundancy](#page-11-1), it shall report [kValidationFailed](#page-91-9).c*[\(RS\\_PER\\_00008\)](#page-28-2)*

be safely assumed for [PersistencyRedundancyMOutOfN](#page-172-2).

[Storage](#page-10-5) again into a consistent state.

<span id="page-45-0"></span>**[SWS\_PER\_00547]** dWhen [ara::per::KeyValueStorage::RecoverKey](#page-109-2) is called, [Persistency](#page-10-1) shall first check whether the [key-value pair](#page-10-11) is present in any instance of the [Key-Value Storage](#page-10-6), and otherwise return directly with

<span id="page-45-3"></span>**[SWS\_PER\_00453]** dWhen [ara::per::KeyValueStorage::RecoverKey](#page-109-2) is called for an existing [key-value pair](#page-10-11), [Persistency](#page-10-1) shall try to restore the given [key](#page-10-15) to a consistent state, including [redundancy](#page-11-1). Depending on available information, the [key](#page-10-15) might be removed, reset to the initial [value](#page-11-5) as described in [\[SWS\\_PER\\_00477\]](#page-53-2), or might contain an outdated [value](#page-11-5) after the operation.c

<span id="page-45-4"></span>**[SWS\_PER\_00454]** dWhen [ara::per::RecoverAllFiles](#page-114-2) is called, [Persis](#page-10-1)[tency](#page-10-1) shall restore the [File Storage](#page-10-5) to a consistent state, including [redundancy](#page-11-1). First, the infrastructure of the whole [File Storage](#page-10-5) shall be restored as described in [\[SWS\\_PER\\_00478\]](#page-53-3), then [Persistency](#page-10-1) shall try to recover all currently available [files](#page-10-12) as described in [\[SWS\\_PER\\_00455\]](#page-45-5). Depending on available information, the whole [File Storage](#page-10-5) might be reset to the initial state, losing all updated content of its [files](#page-10-12), or may contain outdated [files](#page-10-12) after the operation.c*[\(RS\\_PER\\_00009\)](#page-28-3)*

<span id="page-45-1"></span>**[SWS\_PER\_00548]** dWhen [ara::per::FileStorage::RecoverFile](#page-125-2) is called, [Persistency](#page-10-1) shall first check whether the [file](#page-10-12) is present in the [File Storage](#page-10-5),

<span id="page-45-5"></span>**[SWS\_PER\_00455]** dWhen [ara::per::FileStorage::RecoverFile](#page-125-2) is called for an existing [file](#page-10-12), [Persistency](#page-10-1) shall try to restore the given [file](#page-10-12) to a consistent state, including [redundancy](#page-11-1). Depending on available information, the [file](#page-10-12) might be removed, reset to the initial state as described in [\[SWS\\_PER\\_00479\]](#page-53-4), or might contain

Or it can use [ara::per::ResetPersistency](#page-76-2) (see [\[SWS\\_PER\\_00556\]](#page-53-5)), [ara::per::ResetKeyValueStorage](#page-99-2) (see [\[SWS\\_PER\\_00456\]](#page-53-1)), [ara::per::](#page-110-2) [KeyValueStorage::ResetKey](#page-110-2) (see [\[SWS\\_PER\\_00477\]](#page-53-2)), [ara::per::Rese](#page-115-2)[tAllFiles](#page-115-2) (see [\[SWS\\_PER\\_00478\]](#page-53-3)), or [ara::per::FileStorage::ResetFile](#page-126-2) (see [\[SWS\\_PER\\_00479\]](#page-53-4)) to reset the corrupted item to the initial state according to

The [application](#page-10-4) may want to monitor its [storages](#page-11-0) for any problem detected by [redundancy](#page-11-1), even if [Persistency](#page-10-1) is able to recover by itself. This might be required to e.g. get an early indication of hardware problems or for safety critical [applica](#page-10-4)[tions](#page-10-4). This monitoring is supported by [Persistency](#page-10-1), which will trigger a callback function of the [application](#page-10-4) in case of any problems with the [storages](#page-11-0). To activate this monitoring, the [application](#page-10-4) has to register that callback function using [ara::](#page-79-2)

<span id="page-45-2"></span>**[SWS\_PER\_00480]** dWhen [ara::per::RegisterRecoveryReportCallback](#page-79-2) is called, [Persistency](#page-10-1) shall register the provided function and enable reporting of [redundancy](#page-11-1) problems in all [storages](#page-11-0) of this [application](#page-10-4).c*[\(RS\\_PER\\_00008\)](#page-28-2)*

46 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

and otherwise return directly with [kFileNotFound](#page-91-14).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

Of course the [application](#page-10-4) has to validate the restored data in this case.

outdated content after the operation.c*[\(RS\\_PER\\_00009\)](#page-28-3)*

[per::RegisterRecoveryReportCallback](#page-79-2).

[kKeyNotFound](#page-91-13).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

*[\(RS\\_PER\\_00009\)](#page-28-3)*

the current [manifest](#page-10-13).

[Persistency](#page-10-1) may check [redundancy](#page-11-1) at different places, e.g. when ara::core:: Initialize is called, when a [storage](#page-11-0) is opened, or when [elements](#page-10-9) of the [storage](#page-11-0) are accessed. Whenever a problem is detected with [redundancy](#page-11-1), independently of the situation in which the problem appeared or whether the problem could be handled, [Persistency](#page-10-1) will inform the [application](#page-10-4) about these problems via the registered callback, stating [kKeyValueStorageRecovered](#page-78-3), [kKeyRecov](#page-78-4)[ered](#page-78-4), [kFileStorageRecovered](#page-79-3), or [kFileRecovered](#page-79-4) when recovery of a [Key-](#page-10-6) [-Value Storage](#page-10-6), a [File Storage](#page-10-5), a [key-value pair](#page-10-11), or a [file](#page-10-12) was possible, and [kKeyValueStorageRecoveryFailed](#page-78-5), [kKeyRecoveryFailed](#page-78-6), [kFileStor](#page-78-7)[ageRecoveryFailed](#page-78-7), or [kFileRecoveryFailed](#page-79-5) if not. The callback also reports the affected [storage](#page-11-0), the affected [elements](#page-10-9), and how many copies of these [ele](#page-10-9)[ments](#page-10-9) were affected (the latter only in case [PersistencyRedundancyMOutOfN](#page-172-2) is

<span id="page-46-0"></span>**[SWS\_PER\_00481]** dWhen a [Key-Value Storage](#page-10-6) is accessed, and a [redun](#page-11-1)[dancy](#page-11-1) problem affecting the whole [Key-Value Storage](#page-10-6) is detected that cannot be handled by [Persistency](#page-10-1) (i.e. [kValidationFailed](#page-91-9) is returned), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::Instance-Specifier of the [Key-Value Storage](#page-10-6), recoveryReportKind set to [kKeyVal](#page-78-5)[ueStorageRecoveryFailed](#page-78-5), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [Key-Value Storage](#page-10-6) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

<span id="page-46-1"></span>**[SWS\_PER\_00482]** dWhen a [Key-Value Storage](#page-10-6) is accessed, and a [redun](#page-11-1)[dancy](#page-11-1) problem affecting the whole [Key-Value Storage](#page-10-6) is detected that can be handled by [Persistency](#page-10-1) (i.e. the operation succeeds), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-10-6), recoveryReportKind set to [kKeyValueStorageRe](#page-78-3)[covered](#page-78-3), an empty ara::core::Vector for reportedElements, and an ara:: core::Vector with the indices of the affected redundant instances of the [Key-](#page-10-6)

<span id="page-46-2"></span>**[SWS\_PER\_00483]** dWhen a [File Storage](#page-10-5) is accessed, and a [redundancy](#page-11-1) problem affecting the whole [File Storage](#page-10-5) is detected that cannot be handled by [Per](#page-10-1)[sistency](#page-10-1) (i.e. [kValidationFailed](#page-91-9) is returned), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-10-5), recoveryReportKind set to [kFileStorageRecoveryFailed](#page-78-7), an empty ara::core::Vector for reportedElements, and an ara::core:: Vector with the indices of the affected redundant instances of the [File Storage](#page-10-5)

<span id="page-46-3"></span>**[SWS\_PER\_00484]** dWhen a [File Storage](#page-10-5) is accessed, and a [redundancy](#page-11-1) problem affecting the whole [File Storage](#page-10-5) is detected that can be handled by [Persis](#page-10-1)[tency](#page-10-1) (i.e. the operation succeeds), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-10-5), recoveryReportKind set to [kFileStorageRecovered](#page-79-3), an empty ara::core:: Vector for reportedElements, and an ara::core::Vector with the indices of

47 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[-Value Storage](#page-10-6) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

configured).

the affected redundant instances of the [File Storage](#page-10-5) in reportedInstances.c

<span id="page-47-0"></span>**[SWS\_PER\_00485]** dWhen a [Key-Value Storage](#page-10-6) or one of its [keys](#page-10-15) is accessed, and a [redundancy](#page-11-1) problem affecting a set of [keys](#page-10-15) is detected that cannot be handled by [Persistency](#page-10-1) (i.e. [kValidationFailed](#page-91-9) is returned), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-10-6), recoveryReportKind set to [kKeyRecovery-](#page-78-6)[Failed](#page-78-6), an ara::core::Vector with the affected [keys](#page-10-15) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of

<span id="page-47-1"></span>**[SWS\_PER\_00486]** dWhen a [Key-Value Storage](#page-10-6) or one of its [keys](#page-10-15) is accessed, and a [redundancy](#page-11-1) problem affecting a set of [keys](#page-10-15) is detected that can be handled by [Persistency](#page-10-1) (i.e. the operation succeeds), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-10-6), recoveryReportKind set to [kKeyRecovered](#page-78-4), an ara::core::Vector with the affected [keys](#page-10-15) in reportedElements, and an ara:: core::Vector with the indices of the affected redundant instances of the [keys](#page-10-15) in

<span id="page-47-2"></span>**[SWS\_PER\_00487]** dWhen a [redundancy](#page-11-1) problem of single [keys](#page-10-15) is reported according to [\[SWS\\_PER\\_00485\]](#page-47-0) or [\[SWS\\_PER\\_00486\]](#page-47-1), [Persistency](#page-10-1) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [key](#page-10-15) are affected, the [key](#page-10-15) may appear several times in reportedElements. As an optimization, if only one [key](#page-10-15) is affected, reportedElements may contain the affected [key](#page-10-15) as single entry, related to all entries of

<span id="page-47-3"></span>**[SWS\_PER\_00488]** dWhen a [File Storage](#page-10-5) or one of its [files](#page-10-12) is accessed, and a [redundancy](#page-11-1) problem affecting a set of [files](#page-10-12) is detected that cannot be handled by [Persistency](#page-10-1) (i.e. [kValidationFailed](#page-91-9) is returned), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-10-5), recoveryReportKind set to [kFileRecovery-](#page-79-5)[Failed](#page-79-5), an ara::core::Vector with the affected [files](#page-10-12) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of

<span id="page-47-4"></span>**[SWS\_PER\_00489]** dWhen a [File Storage](#page-10-5) or one of its [files](#page-10-12) is accessed, and a [redundancy](#page-11-1) problem affecting a set of [files](#page-10-12) is detected that can be handled by [Persistency](#page-10-1) (i.e. the operation succeeds), [Persistency](#page-10-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File](#page-10-5) [Storage](#page-10-5), recoveryReportKind set to [kFileRecovered](#page-79-4), an ara::core::Vector with the affected [files](#page-10-12) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [files](#page-10-12) in reportedIn-

48 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the [keys](#page-10-15) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

stances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

the [files](#page-10-12) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

*[\(RS\\_PER\\_00008\)](#page-28-2)*

<span id="page-48-4"></span>**[SWS\_PER\_00490]** dWhen a [redundancy](#page-11-1) problem of single [file](#page-10-12) is reported according to [\[SWS\\_PER\\_00488\]](#page-47-3) or [\[SWS\\_PER\\_00489\]](#page-47-4), [Persistency](#page-10-1) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [file](#page-10-12) are affected, the [file](#page-10-12) may appear several times in reportedElements. As an optimization, if only one [file](#page-10-12) is affected, reportedElements may contain the affected [file](#page-10-12) as single entry, related to all entries of

The type of [redundancy](#page-11-1) that is applied by the [Persistency](#page-10-1) is defined by the set of [PersistencyRedundancyHandling](#page-171-0) classes aggregated as [PersistencyDe](#page-163-1)[ployment](#page-163-1).[redundancyHandling](#page-163-4). The level to which [redundancy](#page-11-1) is applied is defined by the possible values of the [PersistencyRedundancyHandlingScopeEnum](#page-171-1), which are [persistencyRedundancyHandlingScopeStorage](#page-171-2) and [persisten](#page-171-3)[cyRedundancyHandlingScopeElement](#page-171-3) for a [Key-Value Storage](#page-10-6) and its [key-](#page-10-11)

<span id="page-48-1"></span>**[SWS\_PER\_00318]** dIn case a [PersistencyRedundancyHandling](#page-171-0) aggregated as [PersistencyDeployment](#page-163-1).[redundancyHandling](#page-163-4) is derived as [Persisten](#page-170-2)[cyRedundancyCrc](#page-170-2), the [Persistency](#page-10-1) shall calculate a CRC value when persisting the [storage](#page-11-0) or an [element](#page-10-9) of the [storage](#page-11-0) (depending on [PersistencyDeploy](#page-163-1)[ment](#page-163-1).[redundancyHandling](#page-163-4).[scope](#page-171-4)), and shall use this CRC to check the [storage](#page-11-0) or the [element](#page-10-9) when it is read back.c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_-](#page-28-1)*

<span id="page-48-3"></span>**[SWS\_PER\_00439]** d[Persistency](#page-10-1) shall calculate the CRC value using the algorithm defined by [PersistencyRedundancyCrc](#page-170-2).[algorithmFamily](#page-170-3) with the bit width defined by [PersistencyRedundancyCrc](#page-170-2).[length](#page-170-4).c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_-](#page-28-3)*

<span id="page-48-2"></span>**[SWS\_PER\_00319]** dIn case a [PersistencyRedundancyHandling](#page-171-0) aggregated as [PersistencyDeployment](#page-163-1).[redundancyHandling](#page-163-4) is derived as [Persisten](#page-172-2)[cyRedundancyMOutOfN](#page-172-2), the [Persistency](#page-10-1) shall store N copies when persisting the [storage](#page-11-0) or an [element](#page-10-9) of the [storage](#page-11-0) (depending on [PersistencyDeployment](#page-163-1)[.](#page-163-4) [redundancyHandling](#page-163-4).[scope](#page-171-4)), and shall check that at least M of the N copies of the [storage](#page-11-0) or the [element](#page-10-9) are identical when it is read back. N is defined by [n](#page-172-3), and M

It is possible to configure more than one [PersistencyDeployment](#page-163-1).[deploymen](#page-163-5)[tUri](#page-163-5) for a [storage](#page-11-0) that uses [PersistencyRedundancyMOutOfN](#page-172-2). In this case, the copies will be distributed over the different locations. The existence of multiple URIs

<span id="page-48-5"></span>**[SWS\_PER\_00555]** dIn case multiple [PersistencyDeployment](#page-163-1).[deploymentUri](#page-163-5)s [e](#page-171-2)xist, and [PersistencyDeployment](#page-163-1).[redundancyHandling](#page-163-4).[scope](#page-171-4) is [persis-](#page-171-2)

49 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

is defined by [m](#page-172-4).c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010\)](#page-28-1)*

for a single [storage](#page-11-0) is limited to this case by [constr\_10366].

[-value pairs](#page-10-11), or a [File Storage](#page-10-5) and its [files](#page-10-12), respectively.

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-28-2)*

<span id="page-48-0"></span>**7.2.5.1 Redundancy Types**

*[PER\\_00009,](#page-28-3) [RS\\_PER\\_00010\)](#page-28-1)*

*[00010\)](#page-28-1)*

[tencyRedundancyHandlingScopeStorage](#page-171-2), [Persistency](#page-10-1) shall store the copies

**2** The first location contains the main copy, the second location contains all other

**n** (== [PersistencyRedundancyMOutOfN](#page-172-2).[n](#page-172-3)) Each copy is placed in a separate lo-

<span id="page-49-0"></span>**[SWS\_PER\_00447]** dIn case a [PersistencyRedundancyHandling](#page-171-0) aggregated as [PersistencyDeployment](#page-163-1).[redundancyHandling](#page-163-4) is derived as [Persisten](#page-171-5)[cyRedundancyHash](#page-171-5), the [Persistency](#page-10-1) shall calculate a hash value when persisting the [storage](#page-11-0) or an [element](#page-10-9) of the [storage](#page-11-0) (depending on [PersistencyDeploy](#page-163-1)[ment](#page-163-1).[redundancyHandling](#page-163-4).[scope](#page-171-4)), and shall use this hash value to check the [storage](#page-11-0) or the [element](#page-10-9) when it is read back.c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3)*

<span id="page-49-1"></span>**[SWS\_PER\_00448]** d[Persistency](#page-10-1) shall calculate the hash value using the algorithm defined by [PersistencyRedundancyHash](#page-171-5).[algorithmFamily](#page-170-3) with the bit width defined by [PersistencyRedundancyHash](#page-171-5).[length](#page-170-4). If [PersistencyRedun](#page-171-5)[dancyHash](#page-171-5).[initializationVectorLength](#page-171-6) is configured, an initialization vector of this length shall be calculated containing random data and passed to the hash algo-

A possible approach to calculate the hash value and the random data would be to use the Cryptography [\[9\]](#page-12-11). The integration will have to take care that the configured [PersistencyRedundancyHash](#page-171-5).[length](#page-170-4) and [PersistencyRedundancy-](#page-171-5)[Hash](#page-171-5).[initializationVectorLength](#page-171-6) are supported by the configured [Persis-](#page-171-5)

50 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

of the [storage](#page-11-0) in the different locations as follows:

c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010\)](#page-28-1)*

rithm.c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010\)](#page-28-1)*

[tencyRedundancyHash](#page-171-5).[algorithmFamily](#page-170-3).

copies.

cation.

*[RS\\_PER\\_00010\)](#page-28-1)*

<span id="page-50-0"></span>**7.2.6 Installation and Update of Persistent Data**

[tive Applications](#page-10-4) with the following phases:

• Update of already installed software

• Installation of new software

• Removal of installed software

sion information in a central location.

*[00014,](#page-29-2) [RS\\_PER\\_00016\)](#page-30-2)*

quired action.

The Update and Configuration Management [\[7\]](#page-12-9) handles the life cycle of [Adap-](#page-10-4)

For all these phases, [persistent data](#page-10-17) needs to be handled alongside the application. The [Adaptive Application](#page-10-4) may trigger this handling explicitly by calling [ara::per::UpdatePersistency](#page-75-4) during the verification phase that follows the installation or update, or rely on the [Persistency](#page-10-1) to do this implicitly when [per](#page-10-17)[sistent data](#page-10-17) is accessed ([ara::per::OpenKeyValueStorage](#page-97-3)/[ara::per::](#page-113-3) [OpenFileStorage](#page-113-3)). In both cases, the [Persistency](#page-10-1) will compare a previously stored [contract version](#page-10-8) and [deployment version](#page-10-10) against the [contract](#page-10-8) [version](#page-10-8) and [deployment version](#page-10-10) of the current [manifest](#page-10-13), and perform the re-

[Persistency](#page-10-1) stores information about already installed [storages](#page-11-0) together with ver-

<span id="page-50-1"></span>**[SWS\_PER\_00463]** d[Persistency](#page-10-1) shall store information about the installed [Key-Value Storages](#page-10-6) and [File Storages](#page-10-5) in the location denoted by [ProcessToMachineMapping](#page-173-0).[persistencyCentralStorageURI](#page-173-1) of the [Pro](#page-173-0)[cessToMachineMapping](#page-173-0) that refers to the [Process](#page-172-0) that is referenced by [Persis](#page-169-0)[tencyPortPrototypeToDeploymentMapping](#page-169-0)s. It shall also store the [contract](#page-10-8) [version](#page-10-8) and [deployment version](#page-10-10) of the current [manifest](#page-10-13) in this location.c*[\(RS\\_-](#page-28-1) [PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014,](#page-29-2) [RS\\_PER\\_00016\)](#page-30-2)*

<span id="page-50-2"></span>**[SWS\_PER\_00469]** dWhen [ara::per::UpdatePersistency](#page-75-4) is called, the [Per](#page-10-1)[sistency](#page-10-1) shall follow [\[SWS\\_PER\\_00382\]](#page-53-8) (for installation), [\[SWS\\_PER\\_00386\]](#page-56-1) and [\[SWS\\_PER\\_00387\]](#page-56-2) (for update), or [\[SWS\\_PER\\_00396\]](#page-60-3) (for roll-back) for each [stor](#page-11-0)[age](#page-11-0) configured as [PersistencyDeployment](#page-163-1) in the deployment data.c*[\(RS\\_PER\\_-](#page-28-1)*

<span id="page-50-3"></span>**[SWS\_PER\_00470]** dWhen a [Key-Value Storage](#page-10-6) is opened by the application using [ara::per::OpenKeyValueStorage](#page-97-3), the [Persistency](#page-10-1) shall follow [\[SWS\\_PER\\_00382\]](#page-53-8) (for installation), [\[SWS\\_PER\\_00386\]](#page-56-1) and [\[SWS\\_PER\\_00387\]](#page-56-2) (for update), [\[SWS\\_PER\\_00446\]](#page-60-4) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-60-3) (for roll-back) for this [Key-Value Storage](#page-10-6) configured as [PersistencyKeyValueStorage](#page-168-1) in the deployment data.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_-](#page-29-2)*

51 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014\)](#page-29-2)*

• Finalization of updated software after the update succeeded

• Roll-back of updated software after the update failed

<span id="page-51-1"></span>**[SWS\_PER\_00471]** dWhen a [File Storage](#page-10-5) is opened by the [applica](#page-10-4)[tion](#page-10-4) using [ara::per::OpenFileStorage](#page-113-3), the [Persistency](#page-10-1) shall follow [\[SWS\\_PER\\_00382\]](#page-53-8) (for installation), [\[SWS\\_PER\\_00386\]](#page-56-1) and [\[SWS\\_PER\\_00387\]](#page-56-2) (for update), [\[SWS\\_PER\\_00446\]](#page-60-4) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-60-3) (for roll-back) for each [File Storage](#page-10-5) configured as [PersistencyFileStorage](#page-166-1) in the deployment data.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014,](#page-29-2) [RS\\_-](#page-30-2)*

<span id="page-51-0"></span>**[SWS\_PER\_00378]** d[Persistency](#page-10-1) shall extract the [contract version](#page-10-8) ([Persis](#page-166-2)[tencyInterface](#page-166-2).[contractVersion](#page-166-5) or [FunctionalClusterInteractsWith-](#page-159-0)[PersistencyDeploymentMapping](#page-159-0).[contractVersion](#page-159-3)) and the [deployment](#page-10-10) [version](#page-10-10) ([PersistencyDeployment](#page-163-1).[version](#page-163-6)) from the [manifest](#page-10-13), and store them persistently in the location denoted by [ProcessToMachineMapping](#page-173-0).[persis](#page-173-1)[tencyCentralStorageURI](#page-173-1).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014\)](#page-29-2)*

The [contract version](#page-10-8) is used by [Persistency](#page-10-1) to detect a change of the application (see [\[SWS\\_PER\\_00387\]](#page-56-2)), while the [deployment version](#page-10-10) is used to detect a change of the deployed [persistent data](#page-10-17) (see [\[SWS\\_PER\\_00386\]](#page-56-1) and

<span id="page-51-2"></span>**[SWS\_PER\_CONSTR\_00001]** dWhen the [contract version](#page-10-8) ([PersistencyIn](#page-166-2)[terface](#page-166-2).[contractVersion](#page-166-5) or [FunctionalClusterInteractsWithPersis](#page-159-0)[tencyDeploymentMapping](#page-159-0).[contractVersion](#page-159-3)) is increased, the [deployment](#page-10-10) [version](#page-10-10) ([PersistencyDeployment](#page-163-1).[version](#page-163-6)) needs to be increased, too.c*[\(RS\\_-](#page-28-1)*

The [deployment version](#page-10-10) and [contract version](#page-10-8) are [StrongRevisionLa](#page-176-0)[belString](#page-176-0)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and additional labels for pre-release versions and build information. It is assumed that at least one of the first three will be incremented when the version is

<span id="page-51-3"></span>**[SWS\_PER\_CONSTR\_00002]** dWhen the [deployment version](#page-10-10) ([Persistency-](#page-163-1)[Deployment](#page-163-1).[version](#page-163-6)) or [contract version](#page-10-8) ([PersistencyInterface](#page-166-2).[con](#page-166-5)[tractVersion](#page-166-5) or [FunctionalClusterInteractsWithPersistencyDeploy](#page-159-0)[mentMapping](#page-159-0).[contractVersion](#page-159-3)) is increased, the MajorVersion, MinorVersion, or PatchVersion have to be incremented.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_-](#page-29-0)*

After installation of the [Adaptive Application](#page-10-4), the [Persistency](#page-10-1) will install predefined [persistent data](#page-10-17) from the [manifest](#page-10-13). There are different possibilities how

• [Persistent data](#page-10-17) can be defined by an application designer within [PersistencyKeyValueStorageInterface](#page-168-0) or [PersistencyFileStor-](#page-166-0)

• [Persistent data](#page-10-17) that was defined by an application designer can be changed and fine-tuned by an integrator within [PersistencyKeyValueStorage](#page-168-1) or

52 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[PER\\_00016\)](#page-30-2)*

[\[SWS\\_PER\\_00396\]](#page-60-3)).

*[00012\)](#page-29-0)*

*[PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

[ageInterface](#page-166-0).

[PersistencyFileStorage](#page-166-1).

changed, while the additional labels might be arbitrary.

this [persistent data](#page-10-17) can be defined in the [manifest](#page-10-13):

• [Persistent data](#page-10-17) can be directly defined by an integrator within [Persisten-](#page-168-1)

<span id="page-52-1"></span>**[SWS\_PER\_00379]** d[Elements](#page-10-9) defined in the deployment data ([PersistencyDe](#page-163-2)[ploymentElement](#page-163-2)) shall always be preferred over the [elements](#page-10-9) defined in the application design ([PersistencyInterfaceElement](#page-167-0)). The latter shall only be used if

After an update of the [Adaptive Application](#page-10-4) or the [manifest](#page-10-13), the [Persis](#page-10-1)[tency](#page-10-1) will create a backup of the [persistent data](#page-10-17), and then update the existing

the former does not exist.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013\)](#page-29-1)*

• Existing [persistent data](#page-10-17) is kept unchanged ([keepExisting](#page-165-2)).

• New [persistent data](#page-10-17) is added ([keepExisting](#page-165-2) and [overwrite](#page-165-3)).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5) ([Persistency-](#page-162-3)[CollectionLevelUpdateStrategyEnum](#page-162-3) – [keepExisting](#page-162-4) or [delete](#page-162-5)) and for a single [key-value pair](#page-10-11) or [file](#page-10-12) ([PersistencyElementLevelUpdateStrate-](#page-165-5)

<span id="page-52-0"></span>**[SWS\_PER\_00251]** dAn update strategy defined in the deployment data ([Persis](#page-163-2)[tencyDeploymentElement](#page-163-2).[updateStrategy](#page-164-8)) shall always be preferred over the update strategy defined in the application design ([PersistencyInterfaceEle](#page-167-0)[ment](#page-167-0).[updateStrategy](#page-167-3)). The latter shall only be used if the former does not exist.c

[PersistencyDeployment](#page-163-1).[updateStrategy](#page-163-7) is a mandatory attribute and therefore [PersistencyInterface](#page-166-2).[updateStrategy](#page-167-4) is just a recommendation for the de-

<span id="page-52-2"></span>**[SWS\_PER\_00380]** dAn update strategy defined for a single [element](#page-10-9) ([Persisten](#page-163-2)[cyDeploymentElement](#page-163-2).[updateStrategy](#page-164-8), [PersistencyInterfaceElement](#page-167-0)[.](#page-167-3) [updateStrategy](#page-167-3)) shall always be preferred over the update strategy defined for the enclosing [storage](#page-11-0) ([PersistencyDeployment](#page-163-1).[updateStrategy](#page-163-7), [Persis](#page-166-2)[tencyInterface](#page-166-2).[updateStrategy](#page-167-4)). The latter shall only be used if the former

When the update succeeded, the Update and Configuration Management will finalize the new [Adaptive Application](#page-10-4). The [Persistency](#page-10-1) will free the resources allocated by the last backup when it is opened the first time after the update succeeded.

When the update failed, the Update and Configuration Management will revert to the old [Adaptive Application](#page-10-4) and/or [manifest](#page-10-13). The [Persistency](#page-10-1) will then replace the currently used [persistent data](#page-10-17) by the backup created during the up-

53 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

does not exist.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013\)](#page-29-1)*

[cyKeyValueStorage](#page-168-1) or [PersistencyFileStorage](#page-166-1).

[persistent data](#page-10-17) using one of the following strategies:

• Existing [persistent data](#page-10-17) is replaced ([overwrite](#page-165-3)).

• Existing [persistent data](#page-10-17) is removed ([delete](#page-165-4)).

[gyEnum](#page-165-5) – [keepExisting](#page-165-2), [overwrite](#page-165-3), or [delete](#page-165-4)).

*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013\)](#page-29-1)*

ployment and never used by [Persistency](#page-10-1).

date.

The application can always reset its [storages](#page-11-0) or single [elements](#page-10-9) of the [stor](#page-11-0)[ages](#page-11-0) to their initial state, using [ara::per::ResetPersistency](#page-76-2), [ara::per::](#page-99-2) [ResetKeyValueStorage](#page-99-2), [ara::per::KeyValueStorage::ResetKey](#page-110-2), [ara::](#page-115-2)

<span id="page-53-5"></span>**[SWS\_PER\_00556]** dWhen [ara::per::ResetPersistency](#page-76-2) is called, [Persis](#page-10-1)[tency](#page-10-1) shall reset all [Key-Value Storages](#page-10-6) and [File Storages](#page-10-5) to the state they would have after installation of the [application](#page-10-4) using the current [manifest](#page-10-13) infor-

<span id="page-53-1"></span>**[SWS\_PER\_00456]** dWhen [ara::per::ResetKeyValueStorage](#page-99-2) is called, [Per](#page-10-1)[sistency](#page-10-1) shall reset the [Key-Value Storage](#page-10-6) to the state it would have after installation of the [application](#page-10-4) using the current [manifest](#page-10-13) information.c*[\(RS\\_PER\\_-](#page-28-3)*

<span id="page-53-6"></span>**[SWS\_PER\_00572]** dWhen [ara::per::KeyValueStorage::ResetKey](#page-110-2) is called, [Persistency](#page-10-1) shall first check whether the [key-value pair](#page-10-11) is present in the [man](#page-10-13)[ifest](#page-10-13), and otherwise return directly with [kInitValueNotAvailable](#page-91-15).c*[\(RS\\_PER\\_-](#page-28-3)*

<span id="page-53-2"></span>**[SWS\_PER\_00477]** dWhen [ara::per::KeyValueStorage::ResetKey](#page-110-2) is called for a [key-value pair](#page-10-11) that is present in the [manifest](#page-10-13), [Persistency](#page-10-1) shall reset the given [key](#page-10-15) to the state it would have after installation of the [application](#page-10-4) using the current [manifest](#page-10-13) information.c*[\(RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

<span id="page-53-3"></span>**[SWS\_PER\_00478]** dWhen [ara::per::ResetAllFiles](#page-115-2) is called, [Persistency](#page-10-1) shall reset the [File Storage](#page-10-5) to the state it would have after installation of the [ap](#page-10-4)[plication](#page-10-4) using the current [manifest](#page-10-13) information.c*[\(RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_-](#page-28-1)*

<span id="page-53-7"></span>**[SWS\_PER\_00573]** dWhen [ara::per::FileStorage::ResetFile](#page-126-2) is called, [Persistency](#page-10-1) shall first check whether the [file](#page-10-12) is present in the [manifest](#page-10-13), and otherwise return directly with [kInitValueNotAvailable](#page-91-15).c*[\(RS\\_PER\\_00009,](#page-28-3) [RS\\_-](#page-28-1)*

<span id="page-53-4"></span>**[SWS\_PER\_00479]** dWhen [ara::per::FileStorage::ResetFile](#page-126-2) is called for a [file](#page-10-12) that is present in the [manifest](#page-10-13), [Persistency](#page-10-1) shall reset the given [file](#page-10-12) to the state it would have after installation of the [application](#page-10-4) using the current [manifest](#page-10-13)

Finally, when the [Adaptive Application](#page-10-4) is removed, the Update and Configuration Management is responsible to remove the related [persistent data](#page-10-17) as

<span id="page-53-8"></span>**[SWS\_PER\_00382]** dWhen a [storage](#page-11-0) is opened by the [application](#page-10-4), the [Per](#page-10-1)[sistency](#page-10-1) shall check for the existence of any [persistent data](#page-10-17) of this [Process](#page-172-0).

54 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

information.c*[\(RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

[per::ResetAllFiles](#page-115-2), or [ara::per::FileStorage::ResetFile](#page-126-2).

mation.c*[\(RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

*[00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

*[00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

*[00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

well.

*[PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

<span id="page-53-0"></span>**7.2.6.1 Installation of Persistent Data**

If no [persistent data](#page-10-17) is found, the [Persistency](#page-10-1) shall initialize the [persistent](#page-10-17)

Initialization of [persistent data](#page-10-17) is described in [paragraph](#page-54-0) [7.2.6.1.1](#page-54-0) and [paragraph](#page-55-0)

To be able to update [Persistency](#page-10-1) with changed [redundancy](#page-11-1), [Persistency](#page-10-1) stores the information about the used [redundancy](#page-11-1) measures within the [metadata](#page-10-16) of each [storage](#page-11-0). The same applies to the used keys and algorithms for encryption and au-

<span id="page-54-2"></span>**[SWS\_PER\_00558]** dWhen a new [storage](#page-11-0) is installed, [Persistency](#page-10-1) shall store the information about the used [redundancy](#page-11-1) in the [metadata](#page-10-16) of the [storage](#page-11-0).c*[\(RS\\_-](#page-28-2)*

<span id="page-54-1"></span>**[SWS\_PER\_00559]** dWhen a new [storage](#page-11-0) is installed, [Persistency](#page-10-1) shall store the information about keys and algorithms used for encryption and authentication in the [metadata](#page-10-16) of the [storage](#page-11-0).c*[\(RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

<span id="page-54-6"></span>**[SWS\_PER\_00383]** d[Persistency](#page-10-1) shall create a [Key-Value Storage](#page-10-6) for each [PortPrototype](#page-172-1) typed by a [PersistencyKeyValueStorageInterface](#page-168-0) that is found in the [manifest](#page-10-13) of a newly installed [Adaptive Application](#page-10-4).c*[\(RS\\_PER\\_-](#page-28-1)*

The [Key-Value Storages](#page-10-6) created by [\[SWS\\_PER\\_00383\]](#page-54-6) are identified at runtime by the [shortName](#page-174-0) path of the [PortPrototype](#page-172-1), passed as ara::core::In-

<span id="page-54-3"></span>**[SWS\_PER\_00252]** d[Persistency](#page-10-1) shall create an entry in the [Key-Value Stor](#page-10-6)[age](#page-10-6) for each [PersistencyKeyValueStorageInterface](#page-168-0).[dataElement](#page-168-2) and [PersistencyKeyValueStorage](#page-168-1).[keyValuePair](#page-168-3) that is found in the [manifest](#page-10-13) of a newly installed or updated [Adaptive Application](#page-10-4), and for which the update

[Key-Value Storage](#page-10-6) entries are identified by the [key](#page-10-15). An entry with identical [key](#page-10-15) might be defined both in the [PersistencyKeyValueStorageInterface](#page-168-0) as [dataElement](#page-168-2) and the [PersistencyKeyValueStorage](#page-168-1) as [keyValuePair](#page-168-3), in which case [\[SWS\\_PER\\_00379\]](#page-52-1) applies. The update strategy is determined accord-

<span id="page-54-4"></span>**[SWS\_PER\_00253]** dEntries in the [Key-Value Storage](#page-10-6) shall use the [shortName](#page-174-0) of the [PersistencyDataElement](#page-162-2) and/or [PersistencyKeyValuePair](#page-167-1) as [key](#page-10-15).c

<span id="page-54-5"></span>**[SWS\_PER\_00254]** dEntries in the [Key-Value Storage](#page-10-6) shall be created with the data type defined by the [CppImplementationDataType](#page-157-0) which types the [PersistencyDataElement](#page-162-2) and/or by the [CppImplementationDataType](#page-157-0) refer-

55 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

stanceSpecifier to [ara::per::OpenKeyValueStorage](#page-97-3).

strategy is not [delete](#page-165-4).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

ing to [\[SWS\\_PER\\_00251\]](#page-52-0) and [\[SWS\\_PER\\_00380\]](#page-52-2).

*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

[data](#page-10-17).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

*[PER\\_00008,](#page-28-2) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

<span id="page-54-0"></span>**7.2.6.1.1 Installation of Key-Value Storage**

*[00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

[7.2.6.1.2.](#page-55-0)

thentication.

enced as [PersistencyKeyValuePair](#page-167-1).[valueDataType](#page-168-4).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_-](#page-29-0)*

<span id="page-55-4"></span>**[SWS\_PER\_00384]** dEntries in the [Key-Value Storage](#page-10-6) shall be created with the value taken from the [PersistencyKeyValuePair](#page-167-1).[initValue](#page-168-5) or, if that does not exist, from the [PersistencyDataRequiredComSpec](#page-163-8).[initValue](#page-163-9).c*[\(RS\\_PER\\_-](#page-28-1)*

<span id="page-55-6"></span>**[SWS\_PER\_CONSTR\_00003]** dA [manifest](#page-10-13) is not valid if the value or data type of any [PersistencyKeyValuePair](#page-167-1) or [PersistencyDataElement](#page-162-2) cannot be determined, or if the determined data types are conflicting.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_-](#page-29-0)*

<span id="page-55-5"></span>**[SWS\_PER\_00385]** d[Persistency](#page-10-1) shall create a [File Storage](#page-10-5) for each [Port-](#page-172-1)[Prototype](#page-172-1) typed by a [PersistencyFileStorageInterface](#page-166-0) that is found in the [manifest](#page-10-13) of a newly installed [Adaptive Application](#page-10-4).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_-](#page-29-0)*

The [File Storages](#page-10-5) created by [\[SWS\\_PER\\_00385\]](#page-55-5) are identified at run-time by the [shortName](#page-174-0) path of the [PortPrototype](#page-172-1), passed as ara::core::InstanceSpec-

<span id="page-55-1"></span>**[SWS\_PER\_00265]** d[Persistency](#page-10-1) shall create a [file](#page-10-12) in the [File Storage](#page-10-5) for each [PersistencyFileStorageInterface](#page-166-0).[fileElement](#page-166-6) and [Persistency-](#page-166-1)[FileStorage](#page-166-1).[file](#page-166-7) that is found in the [manifest](#page-10-13) of a newly installed or updated [Adaptive Application](#page-10-4), and for which the update strategy is not [delete](#page-165-4).c*[\(RS\\_-](#page-28-1)*

The [files](#page-10-12) within a [File Storage](#page-10-5) are identified by their [file name](#page-10-14). A [file](#page-10-12) with the same [file name](#page-10-14) might be defined both in the [PersistencyFileStorageIn](#page-166-0)[terface](#page-166-0) as [fileElement](#page-166-6) and the [PersistencyFileStorage](#page-166-1) as [file](#page-166-7), in which case [\[SWS\\_PER\\_00379\]](#page-52-1) applies. The update strategy is determined according to

<span id="page-55-2"></span>**[SWS\_PER\_00266]** d[Files](#page-10-12) in the [File Storage](#page-10-5) shall use the [file name](#page-10-14) identified by [PersistencyFileElement](#page-165-0).[fileName](#page-165-6) and/or [PersistencyFile](#page-165-1).[file-](#page-165-7)

<span id="page-55-3"></span>**[SWS\_PER\_00267]** d[Files](#page-10-12) in the [File Storage](#page-10-5) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-175-0)) that is addressed by [PersistencyFile](#page-165-1).[contentUri](#page-165-8) or, if that does not exist, by [Persistency-](#page-165-0)[FileElement](#page-165-0).[contentUri](#page-165-9). If that does not exist either, an empty [file](#page-10-12) shall be

56 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[PER\\_00012\)](#page-29-0)*

*[00012\)](#page-29-0)*

*[PER\\_00012\)](#page-29-0)*

*[00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

Invalid [manifests](#page-10-13) should be rejected by the tooling.

<span id="page-55-0"></span>**7.2.6.1.2 Installation of File Storage**

ifier to [ara::per::OpenFileStorage](#page-113-3).

[\[SWS\\_PER\\_00251\]](#page-52-0) and [\[SWS\\_PER\\_00380\]](#page-52-2).

[Name](#page-165-7).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

created.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

*[PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

<span id="page-56-3"></span>**[SWS\_PER\_CONSTR\_00004]** dA [manifest](#page-10-13) is invalid if the [shortName](#page-174-0)s of a [Per](#page-165-0)[sistencyFileElement](#page-165-0) and a [PersistencyFile](#page-165-1) with the same [file name](#page-10-14) dif-

<span id="page-56-1"></span>**[SWS\_PER\_00386]** dWhen a [storage](#page-11-0) is opened by the [application](#page-10-4), the [Per](#page-10-1)[sistency](#page-10-1) shall compare the [deployment version](#page-10-10) ([PersistencyDeployment](#page-163-1)[.](#page-163-6) [version](#page-163-6)) in the [manifest](#page-10-13) against the stored [deployment version](#page-10-10). If the [de](#page-10-10)[ployment version](#page-10-10) in the [manifest](#page-10-13) is higher than the stored [deployment ver](#page-10-10)[sion](#page-10-10), the [Persistency](#page-10-1) shall first create a backup of all the [persistent data](#page-10-17) of

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-10-17) is

<span id="page-56-2"></span>**[SWS\_PER\_00387]** dIf the [application](#page-10-4) registered a function using [ara::per::](#page-74-3) [RegisterApplicationDataUpdateCallback](#page-74-3), and if the [Persistency](#page-10-1) had to update at least one of its [storages](#page-11-0) according to [\[SWS\\_PER\\_00386\]](#page-56-1), it shall compare the [contract version](#page-10-8) ([PersistencyInterface](#page-166-2).[contractVer](#page-166-5)[sion](#page-166-5) or [FunctionalClusterInteractsWithPersistencyDeploymentMap](#page-159-0)[ping](#page-159-0).[contractVersion](#page-159-3)) in the [manifest](#page-10-13) against the stored [contract version](#page-10-8). If the [contract version](#page-10-8) in the [manifest](#page-10-13) is higher than the stored [contract](#page-10-8) [version](#page-10-8), the [Persistency](#page-10-1) shall call the registered function for each [storage](#page-11-0) that was updated according to [\[SWS\\_PER\\_00386\]](#page-56-1).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

The function registered by the [application](#page-10-4) using [ara::per::RegisterAppli](#page-74-3)[cationDataUpdateCallback](#page-74-3) can be used by the [application](#page-10-4) to update [ele](#page-10-9)[ments](#page-10-9) of a [storage](#page-11-0) manually. The [storage](#page-11-0) is identified by the ara::core::InstanceSpecifier provided to this function. The [application](#page-10-4) might then, based on the [contract version](#page-10-8) of the stored data provided as second argument to the function, read in the stored data in the old format or with the old type, convert the data, and store it again with the new format or new type expected by the current [contract](#page-10-8)

Example: Version 1 of the [application](#page-10-4) stored the maximum speed in mph as uint8, but version 2 expects the maximum speed in km/h as uint16. The update callback function will then see that a [Key-Value Storage](#page-10-6) from version 1 of the Persistency has been updated to the current version, and can read in the old maximum speed by [ara::per::KeyValueStorage::GetValue](#page-105-2) as uint8, convert it, and store it as uint16 with [ara::per::KeyValueStorage::SetValue](#page-107-2) after removing the old

57 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

this [Process](#page-172-0) and then update the data.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

fers.c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012\)](#page-29-0)*

<span id="page-56-0"></span>**7.2.6.2 Update of Persistent Data**

[version](#page-10-8).

Invalid [manifests](#page-10-13) should be rejected by the tooling.

described in [paragraph](#page-57-0) [7.2.6.2.1](#page-57-0) and [paragraph](#page-59-0) [7.2.6.2.2.](#page-59-0)

value with [ara::per::KeyValueStorage::RemoveKey](#page-108-2).

In case the [redundancy](#page-11-1) configuration or the configuration of encryption and authentication of the updated [manifest](#page-10-13) differs from the old [manifest](#page-10-13), special care has to

<span id="page-57-3"></span>**[SWS\_PER\_00560]** dDuring the update, when the old [storage](#page-11-0) is read, [Persis](#page-10-1)[tency](#page-10-1) shall check the [redundancy](#page-11-1) according to the information stored in the [meta-](#page-10-16)

<span id="page-57-4"></span>**[SWS\_PER\_00561]** dWhen the [storage](#page-11-0) is persisted after the update, [Persistency](#page-10-1) shall use the [redundancy](#page-11-1) configured in the [manifest](#page-10-13), and store the information about the used [redundancy](#page-11-1) in the [metadata](#page-10-16) of the [storage](#page-11-0).c*[\(RS\\_PER\\_00008,](#page-28-2)*

Please note that this means that in some situations redundant information might become obsolete and can be removed, e.g. when the new [manifest](#page-10-13) has a lower [n](#page-172-3) for

<span id="page-57-1"></span>**[SWS\_PER\_00562]** dDuring the update, when the old [storage](#page-11-0) is read, [Persis](#page-10-1)[tency](#page-10-1) shall decrypt and verify the signature of the [storage](#page-11-0) or the [elements](#page-10-9) of the [storage](#page-11-0) according to the information stored in the [metadata](#page-10-16) of the [storage](#page-11-0).c*[\(RS\\_-](#page-28-0)*

<span id="page-57-2"></span>**[SWS\_PER\_00563]** dWhen the [storage](#page-11-0) is persisted after the update, [Persistency](#page-10-1) shall encrypt and sign the [storage](#page-11-0) or the [elements](#page-10-9) of the [storage](#page-11-0) as configured in the [manifest](#page-10-13), and store the information about the used keys and algorithms in the [metadata](#page-10-16) of the [storage](#page-11-0).c*[\(RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

<span id="page-57-5"></span>**[SWS\_PER\_00388]** dWhen a new [PortPrototype](#page-172-1) typed by a [PersistencyKey-](#page-168-0)[ValueStorageInterface](#page-168-0) is detected in an updated [manifest](#page-10-13), the [Persistency](#page-10-1) shall create a [Key-Value Storage](#page-10-6) as specified in [\[SWS\\_PER\\_00383\]](#page-54-6).c*[\(RS\\_PER\\_-](#page-28-1)*

<span id="page-57-6"></span>**[SWS\_PER\_00389]** dWhen a [PortPrototype](#page-172-1) typed by a [PersistencyKeyVal](#page-168-0)[ueStorageInterface](#page-168-0) is missing in an updated [manifest](#page-10-13), the [Persistency](#page-10-1) shall remove the corresponding [Key-Value Storage](#page-10-6).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_-](#page-29-1)*

<span id="page-57-7"></span>**[SWS\_PER\_00390]** dWhen a [PersistencyKeyValueStorageInterface](#page-168-0)[.](#page-168-2) [dataElement](#page-168-2) and/or a [PersistencyKeyValueStorage](#page-168-1).[keyValuePair](#page-168-3) with a new [key](#page-10-15) is detected in an updated [manifest](#page-10-13) for which the [update strategy](#page-11-4) is not [delete](#page-165-4), the [Persistency](#page-10-1) shall create a new entry in the [Key-Value Storage](#page-10-6) as specified in [\[SWS\\_PER\\_00252\]](#page-54-3), [\[SWS\\_PER\\_00253\]](#page-54-4), [\[SWS\\_PER\\_00254\]](#page-54-5), and

<span id="page-57-8"></span>**[SWS\_PER\_00391]** dWhen an existing [key-value pair](#page-10-11) cannot be associated with any [PersistencyKeyValueStorageInterface](#page-168-0).[dataElement](#page-168-2) or [Persisten](#page-168-1)[cyKeyValueStorage](#page-168-1).[keyValuePair](#page-168-3) in an updated [manifest](#page-10-13), and the update

58 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[data](#page-10-16) of the [storage](#page-11-0).c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

be taken to keep the data consistent and readable.

*[RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

[PersistencyRedundancyMOutOfN](#page-172-2).

*[PER\\_00005,](#page-28-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

<span id="page-57-0"></span>**7.2.6.2.1 Update of Key-Value Storage**

[\[SWS\\_PER\\_00384\]](#page-55-4).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

*[00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

*[00013\)](#page-29-1)*

strategy of the [PersistencyKeyValueStorage](#page-168-1) corresponding to the [Key-Value](#page-10-6) [Storage](#page-10-6) is [delete](#page-162-5), the [Persistency](#page-10-1) shall remove that [key-value pair](#page-10-11) from

<span id="page-58-0"></span>**[SWS\_PER\_00275]** dWhen an existing [key-value pair](#page-10-11) can be associated with a [PersistencyKeyValueStorageInterface](#page-168-0).[dataElement](#page-168-2) or [Persis](#page-168-1)[tencyKeyValueStorage](#page-168-1).[keyValuePair](#page-168-3) in an updated [manifest](#page-10-13), and the update strategy is [overwrite](#page-165-3), the [Persistency](#page-10-1) shall replace that [key-value pair](#page-10-11) with the new type and value as specified in [\[SWS\\_PER\\_00254\]](#page-54-5) and [\[SWS\\_PER\\_00384\]](#page-55-4).c

An entry with identical [key](#page-10-15) might be defined both in the [PersistencyKey-](#page-168-0)[ValueStorageInterface](#page-168-0) and the [PersistencyKeyValueStorage](#page-168-1), in which case [\[SWS\\_PER\\_00379\]](#page-52-1) applies. The update strategy is determined according to

<span id="page-58-1"></span>**[SWS\_PER\_00277]** dWhen an existing [key-value pair](#page-10-11) can be associated with a [PersistencyKeyValueStorageInterface](#page-168-0).[dataElement](#page-168-2) or [Persis](#page-168-1)[tencyKeyValueStorage](#page-168-1).[keyValuePair](#page-168-3) in an updated [manifest](#page-10-13), and the update strategy is [delete](#page-165-4), the [Persistency](#page-10-1) shall remove that [key-value pair](#page-10-11) from the

Updated [key-value pairs](#page-10-11) with the update strategy [keepExisting](#page-165-2) will not be touched during an update. [Persistency](#page-10-1) will neither check the [value](#page-11-5) nor the type of

To support the conversion from one [CppImplementationDataType](#page-157-0) to another (or to a different version of the same type) in the function registered using [ara::per::](#page-74-3) [RegisterApplicationDataUpdateCallback](#page-74-3), [Persistency](#page-10-1) provides the ability to read data types from a [storage](#page-11-0) that are no longer used by the [application](#page-10-4). These types are configured in the [manifest](#page-10-13) as [previousDataType](#page-167-5) of a [Persis](#page-167-6)[tencyKeyValueDataTypeMapping](#page-167-6) that references a currently used type as [cur-](#page-167-7)

1. An existing data type has been modified for the new [application](#page-10-4). The data

2. A new data type was introduced that replaces a data type that is no longer used

in the new [application](#page-10-4). The two data types have different identifiers.

<span id="page-58-2"></span>**[SWS\_PER\_CONSTR\_00005]** dIn case an existing data type is changed in a new [ap](#page-10-4)[plication](#page-10-4), [Persistency](#page-10-1) expects [PersistencyKeyValueDataTypeMapping](#page-167-6)s referring to a copy of the old data type as [previousDataType](#page-167-5) and the new data type as [currentDataType](#page-167-7). The name of the old data type shall be formed as follows:

59 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the [Key-Value Storage](#page-10-6).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

the existing entry.

[rentDataType](#page-167-7).

[\[SWS\\_PER\\_00251\]](#page-52-0) and [\[SWS\\_PER\\_00380\]](#page-52-2).

type still uses the same identifier.

[Key-Value Storage](#page-10-6).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

There are two scenarios in which such a conversion is necessary:

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-52-0).

<[PersistencyKeyValueDataTypeMapping](#page-167-6).[currentDataType](#page-167-7).[shortName](#page-174-0)>\_[<](#page-167-6) [PersistencyKeyValueDataTypeMapping](#page-167-6).[previousContractVersion](#page-167-8)>.c

<span id="page-59-3"></span>**[SWS\_PER\_00392]** dWhen a new [PortPrototype](#page-172-1) typed by a [Persistency-](#page-166-0)[FileStorageInterface](#page-166-0) is detected in an updated [manifest](#page-10-13), the [Persistency](#page-10-1) shall create a [File Storage](#page-10-5) as specified in [\[SWS\\_PER\\_00385\]](#page-55-5).c*[\(RS\\_PER\\_00010,](#page-28-1)*

<span id="page-59-4"></span>**[SWS\_PER\_00393]** dWhen a [PortPrototype](#page-172-1) typed by a [PersistencyFileStor](#page-166-0)[ageInterface](#page-166-0) is missing in an updated [manifest](#page-10-13), the [Persistency](#page-10-1) shall remove

<span id="page-59-5"></span>**[SWS\_PER\_00394]** dWhen a [PersistencyFileStorageInterface](#page-166-0).[fileEle](#page-166-6)[ment](#page-166-6) and/or [PersistencyFileStorage](#page-166-1).[file](#page-166-7) with a new [file name](#page-10-14) is detected in an updated [manifest](#page-10-13) for which the [update strategy](#page-11-4) is not [delete](#page-165-4), the [Persistency](#page-10-1) shall create a new [file](#page-10-12) in the [File Storage](#page-10-5) as specified in [\[SWS\\_PER\\_00265\]](#page-55-1), [\[SWS\\_PER\\_00266\]](#page-55-2), and [\[SWS\\_PER\\_00267\]](#page-55-3).c*[\(RS\\_PER\\_00010,](#page-28-1)*

<span id="page-59-6"></span>**[SWS\_PER\_00395]** dWhen an existing [file](#page-10-12) cannot be associated with any [Per](#page-166-0)[sistencyFileStorageInterface](#page-166-0).[fileElement](#page-166-6) or [PersistencyFileStor](#page-166-1)[age](#page-166-1).[file](#page-166-7) in an updated [manifest](#page-10-13), and the update strategy of the [Persistency-](#page-166-1)[FileStorage](#page-166-1) corresponding to the [File Storage](#page-10-5) is [delete](#page-162-5), the [Persistency](#page-10-1) shall remove that [file](#page-10-12) from the [File Storage](#page-10-5).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

<span id="page-59-1"></span>**[SWS\_PER\_00281]** dWhen an existing [file](#page-10-12) can be associated with a [Persisten](#page-166-0)[cyFileStorageInterface](#page-166-0).[fileElement](#page-166-6) or [PersistencyFileStorage](#page-166-1).[file](#page-166-7) in an updated [manifest](#page-10-13), and the update strategy is [overwrite](#page-165-3), the [Persis](#page-10-1)[tency](#page-10-1) shall replace the content of that [file](#page-10-12) with the new content as specified in

A [file](#page-10-12) with the same [file name](#page-10-14) might be defined both in the [Persisten](#page-166-0)[cyFileStorageInterface](#page-166-0) and the [PersistencyFileStorage](#page-166-1), in which case [\[SWS\\_PER\\_00379\]](#page-52-1) applies. The update strategy is determined according to

<span id="page-59-2"></span>**[SWS\_PER\_00283]** dWhen an existing [file](#page-10-12) can be associated with a [Persisten](#page-166-0)[cyFileStorageInterface](#page-166-0).[fileElement](#page-166-6) or [PersistencyFileStorage](#page-166-1).[file](#page-166-7) in an updated [manifest](#page-10-13), and the update strategy is [delete](#page-165-4), the [Persistency](#page-10-1) shall remove that [file](#page-10-12) from the [File Storage](#page-10-5).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

Updated [files](#page-10-12) with the update strategy [keepExisting](#page-165-2) will not be touched during

60 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

an update. [Persistency](#page-10-1) will not check the content of the existing [file](#page-10-12).

the corresponding [File Storage](#page-10-5).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-52-0).

[\[SWS\\_PER\\_00267\]](#page-55-3).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

[\[SWS\\_PER\\_00251\]](#page-52-0) and [\[SWS\\_PER\\_00380\]](#page-52-2).

*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013\)](#page-29-1)*

<span id="page-59-0"></span>**7.2.6.2.2 Update of File Storage**

*[RS\\_PER\\_00013\)](#page-29-1)*

*[RS\\_PER\\_00013\)](#page-29-1)*

<span id="page-60-0"></span>**7.2.6.3 Finalization of Persistent Data after Successful Update**

Update of [persistent data](#page-10-17) is described in [subsubsection](#page-56-0) [7.2.6.2.](#page-56-0)

Initialization of [persistent data](#page-10-17) is described in [subsubsection](#page-53-0) [7.2.6.1.](#page-53-0)

[sistent data](#page-10-17), and, if it has access to the locations, remove it.

<span id="page-60-1"></span>**7.2.6.4 Roll-Back of Persistent Data after Failed Update**

[Persistency](#page-76-3).

*[PER\\_00016\)](#page-30-2)*

*[00014\)](#page-29-2)*

<span id="page-60-2"></span>**7.2.6.5 Removal of Persistent Data**

After installation and update, [Persistency](#page-10-1) will usually be called with [ara::per::](#page-75-4) [UpdatePersistency](#page-75-4) within the verification phase of the [application](#page-10-4). When this succeeded, the [application](#page-10-4) will be finalized by Update and Configuration Management and then started again in normal execution mode. In this case, [Per](#page-10-1)[sistency](#page-10-1) may remove any backups that were created during a preceding update. Because [Persistency](#page-10-1) has different update strategies (all [storages](#page-11-0) with [ara::](#page-75-4) [per::UpdatePersistency](#page-75-4) or single [storages](#page-11-0) with [ara::per::OpenKeyVal](#page-97-3)[ueStorage](#page-97-3) and [ara::per::OpenFileStorage](#page-113-3)), it is also up to the [application](#page-10-4) to decide when the backup data shall be removed, by calling [ara::per::CleanUp-](#page-76-3)

<span id="page-60-4"></span>**[SWS\_PER\_00446]** dWhen [ara::per::CleanUpPersistency](#page-76-3) is called by the [ap](#page-10-4)[plication](#page-10-4), the [Persistency](#page-10-1) shall remove all backup data of the [storage](#page-11-0).c*[\(RS\\_-](#page-30-2)*

<span id="page-60-3"></span>**[SWS\_PER\_00396]** dWhen a [storage](#page-11-0) is opened by the [application](#page-10-4), the [Per](#page-10-1)[sistency](#page-10-1) shall compare the [deployment version](#page-10-10) ([PersistencyDeployment](#page-163-1)[.](#page-163-6) [version](#page-163-6)) in the [manifest](#page-10-13) against the stored [deployment version](#page-10-10). If the [de](#page-10-10)[ployment version](#page-10-10) in the [manifest](#page-10-13) is lower than the stored [deployment ver](#page-10-10)[sion](#page-10-10), the [Persistency](#page-10-1) shall compare the [deployment version](#page-10-10) in the [manifest](#page-10-13) against the [deployment version](#page-10-10) stored in backup data. If the [deployment ver](#page-10-10)[sions](#page-10-10) match, the [Persistency](#page-10-1) shall restore the backup. Otherwise, it shall remove all [storages](#page-11-0), and re-install the [persistent data](#page-10-17) from the [manifest](#page-10-13).c*[\(RS\\_PER\\_-](#page-29-2)*

[Persistency](#page-10-1) is not able to remove its own data when the Update and Configuration Management removes an [application](#page-10-4), because the [application](#page-10-4) will not be executed in this case, and therefore [Persistency](#page-10-1) does not run. On the other hand, the Update and Configuration Management may use the information in the [manifest](#page-10-13) ([ProcessToMachineMapping](#page-173-0).[persistencyCentralStorageURI](#page-173-1) and [PersistencyDeployment](#page-163-1).[deploymentUri](#page-163-5)) to obtain the locations of [per-](#page-10-17)

<span id="page-61-0"></span>**7.2.7 Resource Management Concepts**

[Executable](#page-158-0) which uses [Persistency](#page-10-1).

sometimes very difficult.

The [Persistency](#page-10-1) supports configuration of both an upper and a lower limit for the

The lower limit may already be defined by the application developer using [Persisten](#page-166-2)[cyInterface](#page-166-2).[minimumSustainedSize](#page-166-8). During deployment, the integrator may update the lower limit using [PersistencyDeployment](#page-163-1).[minimumSustainedSize](#page-163-0) and

The [Persistency](#page-10-1) will actively monitor the upper limit, while the lower limit is expected to be checked during installation of the [SoftwarePackage](#page-175-0) that contains the

<span id="page-61-1"></span>**[SWS\_PER\_00321]** dThe [Persistency](#page-10-1) shall ensure that the space actually allocated by a [storage](#page-11-0) never surpasses the amount configured by [PersistencyDeploy-](#page-163-1)

This could be ensured by supervising all write accesses to [persistent data](#page-10-17). But the implementation of the [Persistency](#page-10-1) is free to chose other appropriate measures.

The [application](#page-10-4) can also poll the amount of storage space currently occupied by a complete [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5) by using [ara::per::GetCur](#page-100-3)[rentKeyValueStorageSize](#page-100-3) or [ara::per::GetCurrentFileStorageSize](#page-116-4), respectively. Naturally, the returned values will not drop below a configured minimum size ([PersistencyDeployment](#page-163-1).[minimumSustainedSize](#page-163-0)) or rise above a config-

<span id="page-61-2"></span>**[SWS\_PER\_00491]** d[ara::per::GetCurrentKeyValueStorageSize](#page-100-3) shall return the total size of the storage space currently allocated to a [Key-Value Storage](#page-10-6), including administrative data (apart from data stored in [ProcessToMachineMap](#page-173-0)[ping](#page-173-0).[persistencyCentralStorageURI](#page-173-1)), redundant data, and backup data. The reported size may be inaccurate if the [Key-Value Storage](#page-10-6) is currently open, or if another operation is currently being executed on the same [storage](#page-11-0).c*[\(RS\\_PER\\_00011\)](#page-29-3)*

The inaccuracy is mainly due to the fact that [metadata](#page-10-16) of the [storage](#page-11-0) is only updated when the [storage](#page-11-0) is fully synchronized, and predicting the [metadata](#page-10-16) size is

<span id="page-61-3"></span>**[SWS\_PER\_00492]** d[ara::per::GetCurrentFileStorageSize](#page-116-4) shall return the total size of the storage space currently allocated to a [File Storage](#page-10-5), including administrative data (apart from data stored in [ProcessToMachineMapping](#page-173-0).[persis](#page-173-1)[tencyCentralStorageURI](#page-173-1)), all its [files](#page-10-12), redundant data, and backup data. The reported size may be inaccurate if the [File Storage](#page-10-5) is currently open, or if another

62 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

operation is currently being executed on the same [storage](#page-11-0).c*[\(RS\\_PER\\_00011\)](#page-29-3)*

ured maximum size ([PersistencyDeployment](#page-163-1).[maximumAllowedSize](#page-163-3)).

add an upper limit using [PersistencyDeployment](#page-163-1).[maximumAllowedSize](#page-163-3).

resources used by a [Key-Value Storage](#page-10-6) or a [File Storage](#page-10-5).

[ment](#page-163-1).[maximumAllowedSize](#page-163-3).c*[\(RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00011\)](#page-29-3)*

<span id="page-62-0"></span>**7.3 Key-Value Storage specific Features**

Deinitialize is called.

[\[SWS\\_PER\\_00410\]](#page-35-6) applies.

*[\(RS\\_PER\\_00002\)](#page-26-1)*

[ingChanges](#page-112-2).

*[\(RS\\_PER\\_00003\)](#page-27-0)*

sists all changes done by any thread.

within this call.c*[\(RS\\_PER\\_00001\)](#page-26-0)*

To access a [Key-Value Storage](#page-10-6), the [application](#page-10-4) has to call [ara::per::](#page-97-3) [OpenKeyValueStorage](#page-97-3) with the ara::core::InstanceSpecifier derived from the [manifest](#page-10-13) (a [shortName](#page-174-0) path from the [Executable](#page-158-0) to a [PortPrototype](#page-172-1) or a mapping derived from [FunctionalClusterInteractsWithFunctionalClus](#page-158-3)[terMapping](#page-158-3)). This call will return an [ara::per::SharedHandle](#page-81-5) of an [ara::](#page-101-1) [per::KeyValueStorage](#page-101-1). The [Key-Value Storage](#page-10-6) is closed when the [ara::](#page-81-5) [per::SharedHandle](#page-81-5) and all of its copies go out of scope, or when ara::core::

<span id="page-62-2"></span>**[SWS\_PER\_00506]** dWhen [ara::per::OpenKeyValueStorage](#page-97-3) is called, and [Persistency](#page-10-1) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-35-4), [Persis](#page-10-1)[tency](#page-10-1) shall create a temporary storage that provides access to the [Key-Value](#page-10-6) [Storage](#page-10-6) identified by the ara::core::InstanceSpecifier, and shall create and return an [ara::per::SharedHandle](#page-81-5) of an [ara::per::KeyValueStorage](#page-101-1).c

If [ara::per::OpenKeyValueStorage](#page-97-3) is called without proper initialization,

All operations on a [Key-Value Storage](#page-10-6) will be done in a temporary storage created during the call to [ara::per::OpenKeyValueStorage](#page-97-3), which the [applica](#page-10-4)[tion](#page-10-4) can persist using [ara::per::KeyValueStorage::SyncToStorage](#page-111-2), or reset to the last stored state with [ara::per::KeyValueStorage::DiscardPend-](#page-112-2)

Therefore, if the [Key-Value Storage](#page-10-6) is just destructed (also implicitly when the [Process](#page-172-0) terminates), the [Key-Value Storage](#page-10-6) is not updated, and the next time the [Key-Value Storage](#page-10-6) is accessed, the [application](#page-10-4) will see the last saved state.

<span id="page-62-3"></span>**[SWS\_PER\_00331]** dModifications of a [Key-Value Storage](#page-10-6) that have not been persisted with a call to [ara::per::KeyValueStorage::SyncToStorage](#page-111-2) shall be discarded when the [Key-Value Storage](#page-10-6) is closed or the system is restarted, just as if [ara::per::KeyValueStorage::DiscardPendingChanges](#page-112-2) had been called.c

Changes done by any thread (using a copy of the [ara::per::SharedHandle](#page-81-5)) will be immediately visible in all other threads. This also applies to [ara::per::KeyVal](#page-112-2)[ueStorage::DiscardPendingChanges](#page-112-2), which resets the [key-value pairs](#page-10-11) in all threads, and to [ara::per::KeyValueStorage::SyncToStorage](#page-111-2), which per-

<span id="page-62-1"></span>**[SWS\_PER\_00494]** dWhen [ara::per::KeyValueStorage::SyncToStorage](#page-111-2) is called, [Persistency](#page-10-1) shall store all changes permanently that have been done to the [Key-Value Storage](#page-10-6) since the last call to this method or since the [Key-Value](#page-10-6) [Storage](#page-10-6) was opened. [Persistency](#page-10-1) shall also update any configured [redundancy](#page-11-1)

Please note that depending on the implementation of [Persistency](#page-10-1), the configuration of an optionally used file system, and the capabilities of the used physical storage device, the actual storage of [key-value pairs](#page-10-11) may be delayed. So, in case of an immediate power down directly after this call, the physical data may be updated only partially or not at all. Therefore, data may be lost or, without [redundancy](#page-11-1), data may

<span id="page-63-0"></span>**[SWS\_PER\_00495]** dWhen [ara::per::KeyValueStorage::DiscardPend](#page-112-2)[ingChanges](#page-112-2) is called, [Persistency](#page-10-1) shall reset the [Key-Value Storage](#page-10-6) to the last persisted state, which is the state after the last call to [ara::per::Key-](#page-111-2)[ValueStorage::SyncToStorage](#page-111-2) or after opening the [Key-Value Storage](#page-10-6).c

Single [key-value pairs](#page-10-11) of the [Key-Value Storage](#page-10-6) are accessed using [ara::per::KeyValueStorage::GetValue](#page-105-2) and [ara::per::KeyValueStor](#page-107-2)[age::SetValue](#page-107-2). [ara::per::KeyValueStorage::SetValue](#page-107-2) may also be used

<span id="page-63-4"></span>**[SWS\_PER\_00496]** dWhen [ara::per::KeyValueStorage::GetValue](#page-105-2) is called, [Persistency](#page-10-1) shall first check whether the [key-value pair](#page-10-11) is present in the temporary storage, and otherwise return directly with [kKeyNotFound](#page-91-13).c*[\(RS\\_PER\\_00002,](#page-26-1)*

<span id="page-63-5"></span>**[SWS\_PER\_00497]** dWhen [ara::per::KeyValueStorage::GetValue](#page-105-2) is called for an existing [key-value pair](#page-10-11), [Persistency](#page-10-1) shall check whether the templated data type matches the stored data type, and otherwise return directly with

<span id="page-63-6"></span>**[SWS\_PER\_00498]** dWhen [ara::per::KeyValueStorage::GetValue](#page-105-2) is called for an existing [key-value pair](#page-10-11) with the correct templated data type, [Persistency](#page-10-1) shall return the stored [value](#page-11-5) of the [key-value pair](#page-10-11), or, if the [value](#page-11-5) was recently changed by [ara::per::KeyValueStorage::SetValue](#page-107-2) (also in another thread),

<span id="page-63-1"></span>**[SWS\_PER\_00499]** dWhen [ara::per::KeyValueStorage::SetValue](#page-107-2) is called for an existing [key-value pair](#page-10-11), [Persistency](#page-10-1) shall check whether the templated data type matches the stored data type, and otherwise return directly with

<span id="page-63-3"></span>**[SWS\_PER\_00534]** dWhen [ara::per::KeyValueStorage::SetValue](#page-107-2) is called for an existing [key-value pair](#page-10-11) with the correct templated data type, [Persistency](#page-10-1) shall store the new [value](#page-11-5) of the [key-value pair](#page-10-11) in the temporary storage.c*[\(RS\\_-](#page-26-0)*

<span id="page-63-2"></span>**[SWS\_PER\_00501]** dWhen [ara::per::KeyValueStorage::SetValue](#page-107-2) is called, and the [key-value pair](#page-10-11) does not exist in the temporary storage, [Persistency](#page-10-1) shall create the [key-value pair](#page-10-11) with the templated data type and the provided

64 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[kDataTypeMismatch](#page-91-16).c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003\)](#page-27-0)*

this new temporary [value](#page-11-5).c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003\)](#page-27-0)*

[kDataTypeMismatch](#page-91-16).c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003\)](#page-27-0)*

[value](#page-11-5) in the temporary storage.c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003\)](#page-27-0)*

The handling of [redundancy](#page-11-1) is described in detail in [subsection](#page-44-0) [7.2.5.](#page-44-0)

even be corrupted in this case.

to create a [key-value pair](#page-10-11).

*[PER\\_00001,](#page-26-0) [RS\\_PER\\_00003\)](#page-27-0)*

*[\(RS\\_PER\\_00001\)](#page-26-0)*

*[RS\\_PER\\_00003\)](#page-27-0)*

To remove a single [key-value pair](#page-10-11), the [application](#page-10-4) may use [ara::](#page-108-2) [per::KeyValueStorage::RemoveKey](#page-108-2), while [ara::per::KeyValueStorage::](#page-111-5) [RemoveAllKeys](#page-111-5) empties the [Key-Value Storage](#page-10-6). The type of a [key-value](#page-10-11) [pair](#page-10-11) may be changed by first removing it, and then creating it with the new type.

<span id="page-64-1"></span>**[SWS\_PER\_00502]** dWhen [ara::per::KeyValueStorage::RemoveKey](#page-108-2) is called, [Persistency](#page-10-1) shall first check whether the [key-value pair](#page-10-11) is present in the temporary storage, and otherwise return directly with [kKeyNotFound](#page-91-13).c

<span id="page-64-3"></span>**[SWS\_PER\_00535]** dWhen [ara::per::KeyValueStorage::RemoveKey](#page-108-2) is called for an existing [key-value pair](#page-10-11), [Persistency](#page-10-1) shall remove the [key-value pair](#page-10-11)

<span id="page-64-2"></span>**[SWS\_PER\_00503]** dWhen [ara::per::KeyValueStorage::RemoveAllKeys](#page-111-5) is called, [Persistency](#page-10-1) shall remove all [key-value pairs](#page-10-11) from the temporary stor-

Finally, the [application](#page-10-4) can check for the existence of a single [key](#page-10-15) with [ara::](#page-104-4) [per::KeyValueStorage::KeyExists](#page-104-4), check the current size of a [value](#page-11-5) using [ara::per::KeyValueStorage::GetCurrentValueSize](#page-104-5), and acquire a list of all currently available [keys](#page-10-15) using [ara::per::KeyValueStorage::GetAllKeys](#page-103-2).

<span id="page-64-4"></span>**[SWS\_PER\_00504]** d[ara::per::KeyValueStorage::KeyExists](#page-104-4) shall return true if the [key](#page-10-15) is present in the temporary storage, otherwise it shall return false.c

<span id="page-64-6"></span>**[SWS\_PER\_00565]** dWhen [ara::per::KeyValueStorage::GetCurrentVal](#page-104-5)[ueSize](#page-104-5) is called, [Persistency](#page-10-1) shall first check whether the [key-value pair](#page-10-11) is present in the temporary [storage](#page-11-0), and otherwise return directly with [kKeyNot-](#page-91-13)

<span id="page-64-7"></span>**[SWS\_PER\_00566]** dWhen [ara::per::KeyValueStorage::GetCurrentVal](#page-104-5)[ueSize](#page-104-5) is called for an existing [key-value pair](#page-10-11), [Persistency](#page-10-1) shall return the

<span id="page-64-5"></span>**[SWS\_PER\_00505]** d[ara::per::KeyValueStorage::GetAllKeys](#page-103-2) shall return an ara::core::Vector of ara::core::String, containing all the [keys](#page-10-15) that are present in the temporary storage. If the temporary storage is empty, an empty ara::

The [Persistency](#page-10-1) supports the following classes of data types in the functions [ara::per::KeyValueStorage::GetValue](#page-105-2) (templated via [T](#page-105-3)), [ara::per::Key-](#page-106-1)[ValueStorage::GetValue](#page-106-1) with out parameter (templated via [T](#page-106-2)), and [ara::per::](#page-107-2)

65 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[KeyValueStorage::SetValue](#page-107-2) (templated via [T](#page-107-3)) of a [Key-Value Storage](#page-10-6).

from the temporary storage.c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003\)](#page-27-0)*

age, resulting in an empty [Key-Value Storage](#page-10-6).c*[\(RS\\_PER\\_00001\)](#page-26-0)*

*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003\)](#page-27-0)*

*[\(RS\\_PER\\_00003\)](#page-27-0)*

[Found](#page-91-13).c*[\(RS\\_PER\\_00003\)](#page-27-0)*

current size of its [value](#page-11-5).c*[\(RS\\_PER\\_00003\)](#page-27-0)*

core::Vector shall be returned.c*[\(RS\\_PER\\_00003\)](#page-27-0)*

<span id="page-64-0"></span>**7.3.1 Supported Data Types in Key-Value Storages**

<span id="page-65-0"></span>**[SWS\_PER\_00302]** dThe [Persistency](#page-10-1) shall be able to store all data types described

<span id="page-65-1"></span>**[SWS\_PER\_00303]** dThe [Persistency](#page-10-1) shall be able to store serialized binary data in a [Key-Value Storage](#page-10-6). [Persistency](#page-10-1) shall accept serialized binary data in the form of an ara::core::Vector of ara::core::Byte or an ara::core::Span

Please note that an ara::core::Span of ara::core::Byte cannot be returned by [ara::per::KeyValueStorage::GetValue](#page-105-2). It can only be passed in to [ara::per::KeyValueStorage::SetValue](#page-107-2) and [ara::per::KeyValueStor-](#page-106-1)

<span id="page-65-2"></span>**[SWS\_PER\_00304]** dThe [Persistency](#page-10-1) shall be able to store all [CppImple](#page-157-0)[mentationDataType](#page-157-0)s referenced by [PersistencyKeyValueStorageInter](#page-168-0)[face](#page-168-0).[dataTypeForSerialization](#page-168-6) or as [PersistencyKeyValueStorageIn](#page-168-0)[terface](#page-168-0).[dataElement](#page-168-2) in the application design of a [PersistencyKeyVal](#page-168-1)[ueStorage](#page-168-1) in the corresponding [Key-Value Storage](#page-10-6).c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_-](#page-28-1)*

The definitions of these data types are generated as described in [\[11\]](#page-12-13). Typically,

66 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[Persistency](#page-10-1) will generate serializers and deserializers for these types.

in [\[10\]](#page-12-12) in a [Key-Value Storage](#page-10-6).c*[\(RS\\_PER\\_00001\)](#page-26-0)*

This allows the [application](#page-10-4) to store custom data types.

of ara::core::Byte.c*[\(RS\\_PER\\_00001\)](#page-26-0)*

[age::GetValue](#page-106-1) with out parameter.

*[PER\\_00010\)](#page-28-1)*

<span id="page-66-0"></span>**7.4 File Storage specific Features**

[dle](#page-81-5) of an [ara::per::FileStorage](#page-121-3).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

tialize is called.

*[00004\)](#page-27-1)*

*[\(RS\\_PER\\_00004\)](#page-27-1)*

[\[SWS\\_PER\\_00410\]](#page-35-6) applies.

[age::DeleteFile](#page-124-4) to remove any [file](#page-10-12).

To access a [File Storage](#page-10-5), the [application](#page-10-4) has to call [ara::per::Open-](#page-113-3)[FileStorage](#page-113-3) with the ara::core::InstanceSpecifier derived from the [man](#page-10-13)[ifest](#page-10-13) (a [shortName](#page-174-0) path from the [Executable](#page-158-0) to a [PortPrototype](#page-172-1) or a mapping derived from [FunctionalClusterInteractsWithFunctionalClus](#page-158-3)[terMapping](#page-158-3)). This call will return an [ara::per::SharedHandle](#page-81-5) of an [ara::](#page-121-3) [per::FileStorage](#page-121-3). The [File Storage](#page-10-5) is closed when the [ara::per::](#page-81-5) [SharedHandle](#page-81-5) and all of its copies go out of scope, or when ara::core::Deini-

<span id="page-66-1"></span>**[SWS\_PER\_00507]** dWhen [ara::per::OpenFileStorage](#page-113-3) is called, and [Persis](#page-10-1)[tency](#page-10-1) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-35-4), [Persistency](#page-10-1) shall create the necessary structures to access the [File Storage](#page-10-5) identified by the ara:: core::InstanceSpecifier, and create and return an [ara::per::SharedHan-](#page-81-5)

If [ara::per::OpenFileStorage](#page-113-3) is called without proper initialization,

To check for the existence of a single [file](#page-10-12), the [application](#page-10-4) may call [ara::](#page-124-5) [per::FileStorage::FileExists](#page-124-5), and [ara::per::FileStorage::GetAll-](#page-123-4)[FileNames](#page-123-4) will return a list of all currently available [files](#page-10-12) of the [File Storage](#page-10-5).

<span id="page-66-2"></span>**[SWS\_PER\_00508]** d[ara::per::FileStorage::FileExists](#page-124-5) shall return true if the [file](#page-10-12) is present in the [File Storage](#page-10-5), otherwise it shall return false.c*[\(RS\\_PER\\_-](#page-27-1)*

<span id="page-66-3"></span>**[SWS\_PER\_00509]** d[ara::per::FileStorage::GetAllFileNames](#page-123-4) shall return an ara::core::Vector of ara::core::String, containing the [file names](#page-10-14) of all the [files](#page-10-12) that are present in the [File Storage](#page-10-5). If the [File Storage](#page-10-5) is empty,

[Files](#page-10-12) may be have been installed with the [application](#page-10-4) or may have been created during an update. To create new [files](#page-10-12), the [applica](#page-10-4)[tion](#page-10-4) may use [ara::per::FileStorage::OpenFileReadWrite](#page-128-4) or [ara::per::](#page-134-1) [FileStorage::OpenFileWriteOnly](#page-134-1), and it can use [ara::per::FileStor-](#page-124-4)

<span id="page-66-4"></span>**[SWS\_PER\_00510]** dWhen [ara::per::FileStorage::DeleteFile](#page-124-4) is called, [Persistency](#page-10-1) shall first check whether the [file](#page-10-12) is present in the [File Storage](#page-10-5),

<span id="page-66-5"></span>**[SWS\_PER\_00511]** dWhen [ara::per::FileStorage::DeleteFile](#page-124-4) is called for an existing [file](#page-10-12), [Persistency](#page-10-1) shall remove the [file](#page-10-12) from the [File Storage](#page-10-5).c

To access a [file](#page-10-12) of a [File Storage](#page-10-5), the [application](#page-10-4) has to call [ara::per::](#page-128-4) [FileStorage::OpenFileReadWrite](#page-128-4), [ara::per::FileStorage::OpenFil](#page-131-2)[eReadOnly](#page-131-2), or [ara::per::FileStorage::OpenFileWriteOnly](#page-134-1) with the [file](#page-10-14)

67 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

an empty ara::core::Vector shall be returned.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

and otherwise return directly with [kFileNotFound](#page-91-14).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

[name](#page-10-14) of the [file](#page-10-12). These calls will return an [ara::per::UniqueHandle](#page-85-5) of an

<span id="page-67-0"></span>**[SWS\_PER\_00551]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-131-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-132-1) with [ara::per::OpenMode](#page-116-5) or [ara::per::FileStorage::OpenFileReadOnly](#page-133-1) with [ara::per::OpenMode](#page-116-5) and separate buffer) is called, [Persistency](#page-10-1) shall first check whether the [file](#page-10-12) is present in the [File Storage](#page-10-5), and otherwise return di-

<span id="page-67-1"></span>**[SWS\_PER\_00552]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-132-1) with [ara::per::OpenMode](#page-116-5) (or the overloaded version [ara::per::FileStorage::](#page-133-1) [OpenFileReadOnly](#page-133-1) with [ara::per::OpenMode](#page-116-5) and separate buffer) is called, [Persistency](#page-10-1) shall first check whether the provided mode consists only of either [kAtTheBeginning](#page-117-4) or [kAtTheEnd](#page-117-5), and otherwise return directly with [kInvali-](#page-91-17)

<span id="page-67-3"></span>**[SWS\_PER\_00512]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-131-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-132-1) with [ara::per::OpenMode](#page-116-5) or [ara::per::FileStorage::OpenFileReadOnly](#page-133-1) with [ara::per::OpenMode](#page-116-5) and separate buffer) is called for an existing [file](#page-10-12) and with a valid [ara::per::OpenMode](#page-116-5), [Persistency](#page-10-1) shall create the necessary structures to access the [file](#page-10-12) identified by the [file name](#page-10-14), and create and return an [ara::per::UniqueHandle](#page-85-5) of an [ara::per::ReadAccessor](#page-137-2).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

<span id="page-67-2"></span>**[SWS\_PER\_00553]** dWhen [ara::per::FileStorage::OpenFileRead-](#page-129-1)[Write](#page-129-1) with [ara::per::OpenMode](#page-116-5) or [ara::per::FileStorage::Open-](#page-135-1)[FileWriteOnly](#page-135-1) with [ara::per::OpenMode](#page-116-5) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadWrite](#page-130-1) with [ara::per::OpenMode](#page-116-5) and separate buffer or [ara::per::FileStorage::OpenFileWriteOnly](#page-136-1) with [ara::per::OpenMode](#page-116-5) and separate buffer) is called, [Persistency](#page-10-1) shall first check whether the provided mode contains either [kAtTheBeginning](#page-117-4), possibly combined with [kTruncate](#page-117-6) and [kAppend](#page-117-7), or [kAtTheEnd](#page-117-5), possibly combined with [kAppend](#page-117-7), or only [kTruncate](#page-117-6). Otherwise, the call shall return directly with [kInvalidOpenMode](#page-91-17).c

<span id="page-67-4"></span>**[SWS\_PER\_00513]** dWhen [ara::per::FileStorage::OpenFileReadWrite](#page-128-4) or [ara::per::FileStorage::OpenFileWriteOnly](#page-134-1) (or one of their overloaded versions [ara::per::FileStorage::OpenFileReadWrite](#page-129-1) with [ara::](#page-116-5) [per::OpenMode](#page-116-5), [ara::per::FileStorage::OpenFileReadWrite](#page-130-1) with [ara::per::OpenMode](#page-116-5) and separate buffer, [ara::per::FileStorage::Open-](#page-135-1)[FileWriteOnly](#page-135-1) with [ara::per::OpenMode](#page-116-5), or [ara::per::FileStorage::](#page-136-1) [OpenFileWriteOnly](#page-136-1) with [ara::per::OpenMode](#page-116-5) and separate buffer) are called with a valid [ara::per::OpenMode](#page-116-5), [Persistency](#page-10-1) shall create the necessary structures to access the [file](#page-10-12) identified by the [file name](#page-10-14), and create and return an [ara::per::UniqueHandle](#page-85-5) of an [ara::per::ReadWriteAccessor](#page-148-2).c

68 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[ara::per::ReadAccessor](#page-137-2) or [ara::per::ReadWriteAccessor](#page-148-2).

rectly with [kFileNotFound](#page-91-14).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

[dOpenMode](#page-91-17).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

*[\(RS\\_AP\\_00128\)](#page-22-0)*

*[\(RS\\_PER\\_00004\)](#page-27-1)*

The [file](#page-10-12) is closed when the [ara::per::UniqueHandle](#page-85-5) goes out of scope, or when

<span id="page-68-0"></span>**[SWS\_PER\_00457]** dWhen a [file](#page-10-12) is closed, [Persistency](#page-10-1) shall ensure that all changes to the [file](#page-10-12) are persisted. This does not need to be done immediately like when [ara::per::ReadWriteAccessor::SyncToFile](#page-149-2) is called, but may happen at a later time, latest when the [file](#page-10-12) is opened again, or ara::core::Deinitial-

Some of the overloads of the [file](#page-10-12) opening functions receive an [ara::per::Open-](#page-116-5)[Mode](#page-116-5) as an argument. OpenModes can be combined using the operators "|" and "|=".

<span id="page-68-1"></span>**[SWS\_PER\_00514]** d[ara::per::operator](#page-117-8) "|" and [ara::per::operator](#page-117-9) "|=" take two [ara::per::OpenMode](#page-116-5) arguments and return the combined [ara::per::](#page-116-5)

All [files](#page-10-12) of [Persistency](#page-10-1) are implicitly readable, even when opened as "write only", which is expressed by [ara::per::ReadWriteAccessor](#page-148-2) inheriting from [ara::](#page-137-2) [per::ReadAccessor](#page-137-2). The [ara::per::ReadAccessor](#page-137-2) class consequently also

<span id="page-68-2"></span>**[SWS\_PER\_00515]** d[ara::per::ReadAccessor::SetPosition](#page-147-4) shall set the [file](#page-10-12) position to the provided position. If the provided position is located outside of the current content of the [file](#page-10-12) (including the position at the end of the [file](#page-10-12)), [ara::](#page-147-4) [per::ReadAccessor::SetPosition](#page-147-4) shall keep the previous [file](#page-10-12) position and re-

<span id="page-68-3"></span>**[SWS\_PER\_00516]** d[ara::per::ReadAccessor::MovePosition](#page-147-5) shall move the [file](#page-10-12) position to offset bytes according to the provided origin. If the new position would be located outside of the current content of the [file](#page-10-12) (including the position at the end of the [file](#page-10-12)), [ara::per::ReadAccessor::MovePosition](#page-147-5) shall keep the previous

<span id="page-68-4"></span>**[SWS\_PER\_00517]** d[ara::per::ReadAccessor::GetPosition](#page-146-4) shall return the current read/write position in the [file](#page-10-12). In the case of an empty [file](#page-10-12), the position

<span id="page-68-5"></span>**[SWS\_PER\_00518]** d[ara::per::ReadAccessor::IsEof](#page-148-5) shall return true if the position is the last possible position in the [file](#page-10-12), otherwise false.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

[ara::per::ReadAccessor::IsEof](#page-148-5) will return true if the current position corresponds to the total [file](#page-10-12) size, which can be obtained separately using [ara::per::](#page-146-5) [ReadAccessor::GetSize](#page-146-5). In other words, true is only returned when the current position is at the position directly after the last character in the [file](#page-10-12), or if the [file](#page-10-12) is

<span id="page-68-6"></span>**[SWS\_PER\_00519]** d[ara::per::ReadAccessor::GetSize](#page-146-5) shall return the cur-

[Persistency](#page-10-1) does not care whether the content of a [file](#page-10-12) is text or some binary data, and therefore offers separate methods to access the [file](#page-10-12) content as text or as

69 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[file](#page-10-12) position and return [kInvalidPosition](#page-91-18).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

ara::core::Deinitialize is called.

ize is called.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

[OpenMode](#page-116-5).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

offers the methods related to [file](#page-10-12) positions.

turn [kInvalidPosition](#page-91-18).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

shall be returned as 0.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

rent total size of the [file](#page-10-12).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

empty.

binary data. To read content from a text [file](#page-10-12), the [application](#page-10-4) may use one of the

<span id="page-69-2"></span>**[SWS\_PER\_00520]** d[ara::per::ReadAccessor::PeekChar](#page-140-4) shall return the character at the current [file](#page-10-12) position without changing the position.c*[\(RS\\_PER\\_-](#page-27-1)*

<span id="page-69-3"></span>**[SWS\_PER\_00521]** d[ara::per::ReadAccessor::GetChar](#page-141-2) shall return the character at the current [file](#page-10-12) position and advance the position by one.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

<span id="page-69-4"></span>**[SWS\_PER\_00522]** d[ara::per::ReadAccessor::ReadText](#page-142-4) shall read the text from the current position to the end of the [file](#page-10-12) and return it as an ara::core::

<span id="page-69-5"></span>**[SWS\_PER\_00523]** d[ara::per::ReadAccessor::ReadText](#page-143-1) shall read the [n](#page-143-2) characters of text from the current position and return them as an ara::core:: String. The position shall be incremented by [n](#page-143-2). In case the end of the [file](#page-10-12) is reached during this operation, the available characters shall be returned, and the posi-

<span id="page-69-0"></span>**[SWS\_PER\_00524]** d[ara::per::ReadAccessor::ReadLine](#page-145-2) shall read all characters until the delimiter (defaulting to the newline character) or the end of the [file](#page-10-12) is reached, and return them as a ara::core::String. The delimiter shall not be included in the returned ara::core::String. The position shall be set to the character following the delimiter or the end of the [file](#page-10-12).c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00136\)](#page-24-0)*

All these methods return characters with a size of eight bits, which are just so-called code units in case of UTF-8, not code points. Therefore, these methods might return incomplete code points. [Persistency](#page-10-1) itself does not change or interpret the content of a [file](#page-10-12) when accessing it in text mode. It is assumed, though, that [files](#page-10-12) in the [File Storage](#page-10-5) are encoded as UTF-8 (see [\[RS\\_AP\\_00136\]](#page-24-0)). It is also assumed that line endings are handled according to UNIX conventions, i.e. just LF ("

<span id="page-69-1"></span>**[SWS\_PER\_CONSTR\_00006]** dIf a [CppImplementationDataType](#page-157-0) with [category](#page-161-0) equal to STRING is used as [PersistencyDataElement](#page-162-2), then the encoding of this string data type is expected to be UTF-8.c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_-](#page-24-0)*

This means that a [CppImplementationDataType](#page-157-0) can only be mapped to an [ApplicationDataType](#page-155-2) of [category](#page-161-0) STRING where attribute [swDataDefProps](#page-156-0)[.](#page-180-0) [swTextProps](#page-180-0).[baseType](#page-181-0).[baseTypeDefinition](#page-156-1).[baseTypeEncoding](#page-156-2) is set to the value UTF-8 as defined by [constr\_5035]. If a [CppImplementationDataType](#page-157-0) without an [ApplicationDataType](#page-155-2) is used there is no formal description about the UTF-

The following methods of the [ara::per::ReadAccessor](#page-137-2) class can be used by an

<span id="page-69-6"></span>**[SWS\_PER\_00525]** d[ara::per::ReadAccessor::PeekByte](#page-140-5) shall return the byte

70 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

at the current [file](#page-10-12) position without changing the position.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

String. The position shall be set to the end of the [file](#page-10-12).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

following methods of the [ara::per::ReadAccessor](#page-137-2) class:

tion shall be set to the end of the [file](#page-10-12).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

8 encoding in the [ServiceInterface](#page-174-2) description.

[application](#page-10-4) to read binary content from a file:

*[00004\)](#page-27-1)*

\n").

*[AP\\_00136\)](#page-24-0)*

<span id="page-70-0"></span>**[SWS\_PER\_00526]** d[ara::per::ReadAccessor::GetByte](#page-142-5) shall return the byte at the current [file](#page-10-12) position and advance the position by one.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

<span id="page-70-1"></span>**[SWS\_PER\_00527]** d[ara::per::ReadAccessor::ReadBinary](#page-144-3) shall read binary data from the current position to the end of the [file](#page-10-12) and return it as an ara::core:: Vector of ara::core::Byte. The position shall be set to the end of the [file](#page-10-12).c

<span id="page-70-2"></span>**[SWS\_PER\_00528]** d[ara::per::ReadAccessor::ReadBinary](#page-144-4) shall read the [n](#page-144-5) characters of text from the current position and return them as an ara::core::Vector of ara::core::Byte. The position shall be incremented by [n](#page-144-5). In case the end of the [file](#page-10-12) is reached during this operation, the available bytes shall be returned, and

To write text to [files](#page-10-12), the [application](#page-10-4) may use the [ara::per::ReadWriteAc](#page-151-2)[cessor::WriteText](#page-151-2) method or the [ara::per::ReadWriteAccessor::opera](#page-152-2)[tor](#page-152-2)<< of the [ara::per::ReadWriteAccessor](#page-148-2) class, which treat text in the same

<span id="page-70-6"></span>**[SWS\_PER\_00557]** dIf the [file](#page-10-12) was opened with [ara::per::OpenMode](#page-116-5) set to [kAppend](#page-117-7), [Persistency](#page-10-1) shall always set the current position to the end of the [file](#page-10-12) before writing data to the [file](#page-10-12) according to [\[SWS\\_PER\\_00529\]](#page-70-3), [\[SWS\\_PER\\_00530\]](#page-70-4),

<span id="page-70-3"></span>**[SWS\_PER\_00529]** d[ara::per::ReadWriteAccessor::WriteText](#page-151-2) shall write the characters provided as ara::core::StringView to the [file](#page-10-12) at the current position, possibly overwriting current content and advancing the end of the [file](#page-10-12) if necessary. The position shall be set to the character following the last character that

<span id="page-70-4"></span>**[SWS\_PER\_00530]** d[ara::per::ReadWriteAccessor::operator](#page-152-2)<< shall write the characters provided as ara::core::StringView to the [file](#page-10-12) at the current position, possibly overwriting current content and advancing the end of the [file](#page-10-12) if necessary. The position shall be set to the character following the last character that was written during this operation, or to the end of the [file](#page-10-12). If an error occurs during this operation, the [file](#page-10-12) content might be partially updated and the resulting [file](#page-10-12) position

To write binary data to a [file](#page-10-12), the [application](#page-10-4) may use the method [ara::per::](#page-151-3) [ReadWriteAccessor::WriteBinary](#page-151-3) of the [ara::per::ReadWriteAccessor](#page-148-2)

<span id="page-70-5"></span>**[SWS\_PER\_00531]** d[ara::per::ReadWriteAccessor::WriteBinary](#page-151-3) shall write the bytes provided as ara::core::Span of ara::core::Byte to the [file](#page-10-12) at the current position, possibly overwriting current content and advancing the end of the [file](#page-10-12) if necessary. The position shall be set to the byte following the last byte that was

The [application](#page-10-4) may use [ara::per::ReadWriteAccessor::SetFileSize](#page-150-4) to explicitly set the [file](#page-10-12) size to a defined value in order to truncate a [file](#page-10-12) or to empty

71 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

class. See also [\[SWS\\_PER\\_00557\]](#page-70-6) for [ara::per::OpenMode](#page-116-5) [kAppend](#page-117-7).

written during this operation, or to the end of the [file](#page-10-12).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

was written during this operation, or to the end of the [file](#page-10-12).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

way as described above for e.g. [ara::per::ReadAccessor::ReadText](#page-142-4).

the position shall be set to the end of the [file](#page-10-12).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

or [\[SWS\\_PER\\_00531\]](#page-70-5).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

might not be as expected.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

*[\(RS\\_PER\\_00004\)](#page-27-1)*

it. Enlarging [files](#page-10-12) is not supported by [ara::per::ReadWriteAccessor::Set-](#page-150-4)

<span id="page-71-2"></span>**[SWS\_PER\_00532]** d[ara::per::ReadWriteAccessor::SetFileSize](#page-150-4) shall set the [file](#page-10-12) size to the provided value. The read/write position shall be set to the end of the [file](#page-10-12) if the current position is higher than the new [file](#page-10-12) size. If the provided value is larger than the current [file](#page-10-12) size, [ara::per::ReadWriteAccessor::SetFile-](#page-150-4)

When the [application](#page-10-4) changed a [file](#page-10-12), [Persistency](#page-10-1) will ensure that these changes are persisted. This can happen at any time, and latest when the [file](#page-10-12) is closed. To trigger an additional synchronization of the [file](#page-10-12) content to the persistent storage, the [application](#page-10-4) may call [ara::per::ReadWriteAccessor::](#page-149-2)

<span id="page-71-3"></span>**[SWS\_PER\_00533]** dWhen [ara::per::ReadWriteAccessor::SyncToFile](#page-149-2) is called, [Persistency](#page-10-1) shall store the content of the [file](#page-10-12). [Persistency](#page-10-1) shall also

Please note that depending on the implementation of [Persistency](#page-10-1), the configuration of an optionally used file system, and the capabilities of the used physical storage device, the actual storage of the [file](#page-10-12) content may be delayed. So, in case of an immediate power down directly after this call, the physical data may be updated only partially or not at all. Therefore, data may be lost or, without [redundancy](#page-11-1), data may

To gain information about stored [files](#page-10-12), the [Persistency](#page-10-1) provides the methods [ara::per::FileStorage::GetCurrentFileSize](#page-127-2) and [ara::per::](#page-128-5)

The [application](#page-10-4) can poll the amount of storage space currently occupied by a single [file](#page-10-12) using [ara::per::FileStorage::GetCurrentFileSize](#page-127-2) of an open [File](#page-10-5)

<span id="page-71-1"></span>**[SWS\_PER\_00549]** dWhen [ara::per::FileStorage::GetCurrentFileSize](#page-127-2) is called, [Persistency](#page-10-1) shall first check whether the [file](#page-10-12) is present in the [File Stor-](#page-10-5)

<span id="page-71-4"></span>**[SWS\_PER\_00493]** dWhen [ara::per::FileStorage::GetCurrentFileSize](#page-127-2) is called for an existing [file](#page-10-12), [Persistency](#page-10-1) shall return the current size of the passed [file](#page-10-12). This size shall reflect only the data contained in the [file](#page-10-12). In case the [file](#page-10-12) is currently open, [Persistency](#page-10-1) shall return the current size of the [file](#page-10-12), which might differ from the size of the [file](#page-10-12) in the [storage](#page-11-0) if the last changes are not yet synchronized. Otherwise, if the [file](#page-10-12) is not open, [Persistency](#page-10-1) shall return the size of any

72 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[age](#page-10-5), and otherwise return directly with [kFileNotFound](#page-91-14).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

update any configured [redundancy](#page-11-1) within this call.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

The handling of [redundancy](#page-11-1) is described in detail in [subsection](#page-44-0) [7.2.5.](#page-44-0)

<span id="page-71-0"></span>**7.4.1 Access to Additional Information about Files**

[Size](#page-150-4) shall return [kInvalidSize](#page-92-9).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

[FileSize](#page-150-4).

[SyncToFile](#page-149-2).

even be corrupted in this case.

[FileStorage::GetFileInfo](#page-128-5).

[Storage](#page-10-5).

existing instance of the [file](#page-10-12) without checking the consistency/validity of the [file](#page-10-12).c

Please note that administrative and redundant information is not included in the [file](#page-10-12) size reported by [ara::per::FileStorage::GetCurrentFileSize](#page-127-2), while it is included in the total size of the [File Storage](#page-10-5) returned by [ara::per::GetCurrent-](#page-116-4)

Using [ara::per::FileStorage::GetFileInfo](#page-128-5), the [application](#page-10-4) can acquire information about the time the [file](#page-10-12) was created ([creationTime](#page-119-4)), last modified [\(](#page-120-6) [modificationTime](#page-120-6)), and last accessed ([accessTime](#page-120-7)), and how and by whom it was created ([fileCreationState](#page-120-8)) and last modified ([fileModificationState](#page-121-7)).

<span id="page-72-0"></span>**[SWS\_PER\_00550]** dWhen [ara::per::FileStorage::GetFileInfo](#page-128-5) is called, [Persistency](#page-10-1) shall first check whether the [file](#page-10-12) is present in the [File Storage](#page-10-5),

<span id="page-72-1"></span>**[SWS\_PER\_00440]** dWhen [ara::per::FileStorage::GetFileInfo](#page-128-5) is called for an existing but currently not opened [file](#page-10-12), [Persistency](#page-10-1) shall gather the required information from any existing instance of the [file](#page-10-12) (without checking the consistency/ validity of this [file](#page-10-12)) into a [ara::per::FileInfo](#page-119-5) struct and return it to the [appli-](#page-10-4)

<span id="page-72-3"></span>**[SWS\_PER\_00570]** dWhen [ara::per::FileStorage::GetFileInfo](#page-128-5) is called for an existing and currently opened [file](#page-10-12), [Persistency](#page-10-1) shall return the time when the [file](#page-10-12) was opened for [accessTime](#page-120-7) and [creationTime](#page-119-4) (the latter only if the [file](#page-10-12)

For the [modificationTime](#page-120-6), before the [application](#page-10-4) wrote anything to the [file](#page-10-12), [Persistency](#page-10-1) shall return the original modification time. Afterwards, [Persistency](#page-10-1) shall return the time the [file](#page-10-12) was last modified by the [application](#page-10-4) or [ara::per::](#page-149-2)

In case the [Persistency](#page-10-1) uses a file system of the underlying OS, part of that information (like the creation or access time) can be obtained from the file system. Please note that the time stamps returned by [ara::per::FileStorage::GetFileInfo](#page-128-5) on a closed [file](#page-10-12) might be later than the ones returned by [Persistency](#page-10-1) while the [file](#page-10-12) was still opened, because [Persistency](#page-10-1) has no control over the actual point in

<span id="page-72-2"></span>**[SWS\_PER\_00458]** dIf [creationTime](#page-119-4), [modificationTime](#page-120-6), or [accessTime](#page-120-7) are

As an example, the [accessTime](#page-120-7) is not available for a read-only [File Storage](#page-10-5), and

73 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[ReadWriteAccessor::SyncToFile](#page-149-2) was last called.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

time at which a file system (if used) updates these time stamps.

not available, they shall be set to 0.c*[\(RS\\_PER\\_00004\)](#page-27-1)*

would therefore be reported as "midnight 1970-01-01".

and otherwise return directly with [kFileNotFound](#page-91-14).c*[\(RS\\_AP\\_00128\)](#page-22-0)*

*[\(RS\\_PER\\_00011\)](#page-29-3)*

[cation](#page-10-4).c*[\(RS\\_PER\\_00004\)](#page-27-1)*

was also created at the same time).

[FileStorageSize](#page-116-4) (see [\[SWS\\_PER\\_00492\]](#page-61-3)).

<span id="page-73-0"></span>**8 API Specification**

common functionality.

<span id="page-73-2"></span>**8.1.1 ara::core Types**

are defined as noexcept.

The APIs for accessing [File Storages](#page-10-5) and [Key-Value Storage](#page-10-6) are completely separate, and therefore divided into separate sections. Additional sections describe

The API of [Persistency](#page-10-1) is designed around the [ara::per::SharedHandle](#page-81-5) and [ara::per::UniqueHandle](#page-85-5), which are returned by factory functions like [ara::](#page-97-3) [per::OpenKeyValueStorage](#page-97-3) or [ara::per::FileStorage::OpenFileRead-](#page-128-4)[Write](#page-128-4). The classes defined in this chapter cannot be constructed directly by the [Adaptive Application](#page-10-4), and consequently the default constructors are considered

to be not publicly accessible (i.e. to be deleted, private, or protected).

The ara::per API is based heavily on the ara::core types defined in [\[2\]](#page-12-4).

ara::core::Result is used wherever possible, and because of this, most methods

Consequently, in situations where memory cannot be allocated for new objects, the [Persistency](#page-10-1) shall terminate the process by calling ara::core::Abort (see [\[2\]](#page-12-4)).

74 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-73-1"></span>**8.1 General Features of Persistency**

<span id="page-74-0"></span>**8.1.2 Installation and Update of Persistent Data**

<span id="page-74-1"></span>**8.1.2.1 RegisterApplicationDataUpdateCallback**

[sistency](#page-76-2).

**UpdateCallback** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137\)](#page-24-2)*

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

The [Persistency](#page-10-1) installs/updates its [Key-Value Storages](#page-10-6) and [File Storages](#page-10-5) either during the validation of a freshly installed/updated [application](#page-10-4) in the [ara::](#page-75-4) [per::UpdatePersistency](#page-75-4) call, or when the [storages](#page-11-0) are opened for the first time. It allows to monitor these operations with a callback function installed with [ara::per::RegisterApplicationDataUpdateCallback](#page-74-3). The [application](#page-10-4) may also restore the [Persistency](#page-10-1) to the initial state (i.e. the state that it would have if it was installed with the current [manifest](#page-10-13)) with a call to [ara::per::ResetPer-](#page-76-2)

<span id="page-74-2"></span>**[SWS\_PER\_00356] Definition of API function ara::per::RegisterApplicationData**

*Symbol:* RegisterApplicationDataUpdateCallback(std::function< void(const ara::core::InstanceSpecifier &storage, ara::core::String contractVersion)> appDataUpdateCallback) *Syntax:* void RegisterApplicationDataUpdateCallback (std::function< void(const

*Parameters (in):* appDataUpdateCallback The callback function to be called by Persistency after an update of

accessed.

data might be necessary. This decision is based on the contract versions.

c*[\(RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0)*

75 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Version)> appDataUpdateCallback) noexcept;

*Description:* Registers an application data update callback with Persistency.

Storage(), or OpenFileStorage().

each of these.

ara::core::InstanceSpecifier &storage, ara::core::String contract

The provided callback function will be called by Persistency if an update of stored application

The contract version that last accessed Persistency is provided as an argument to the callback, as well as the InstanceSpecifier referring to the updated Key-Value Storage or File Storage. Based on this information, the application can decide which updates are actually necessary, e.g. a migration from any older contract version could be supported, with different steps required for

The provided function will be called from the context of UpdatePersistency(), OpenKeyValue

<span id="page-74-3"></span>persistent data took place. The function will be called with the short Name path of an updated Key-Value Storage or File Storage, and with the contract version with which the Persistency was last

<span id="page-75-0"></span>**8.1.2.2 UpdatePersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per *Symbol:* UpdatePersistency()

> PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

PerErrc::kQuota Exceeded

Failed

Failed

Space

Failed

installed.

phase.

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-75-1"></span>**8.1.2.3 CleanUpPersistency**

*Kind:* function

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

<span id="page-75-2"></span>**[SWS\_PER\_00357] Definition of API function ara::per::UpdatePersistency** d

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

integrity is corrupted.

the update operation.

Storage is currently in use.

the update.

*Description:* Updates all Persistency Key-Value Storages and File Storages after a new manifest was

c*[\(RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0)*

<span id="page-75-3"></span>**[SWS\_PER\_00567] Definition of API function ara::per::CleanUpPersistency** d

5

76 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

PerErrc::kResourceBusy Returned if CleanUpPersistency or ResetPersistency is currently

PerErrc::kTooManyFiles Returned if the files added during the update of any File Storage

This method can be used to update the persistent data of the application during verification

would exceed the configured maxNumberOfFiles.

<span id="page-75-4"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails during the update

Returned if the encryption or decryption of stored data fails during

being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAllFiles is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage or a File

Returned if the available physical storage space is insufficient for

Returned if the update would exceed the configured maximum AllowedSize of any Key-Value Storage or File Storage.

Returned if calculating or checking the MAC of stored data fails.

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

*Syntax:* ara::core::Result< void > UpdatePersistency () noexcept;

<span id="page-76-3"></span>4

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

*Description:* Removes backup data and other unused data of all Persistency Key-Value Storages and File

c*[\(RS\\_PER\\_00016,](#page-30-2) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0)*

<span id="page-76-1"></span>**[SWS\_PER\_00358] Definition of API function ara::per::ResetPersistency** d

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

5

77 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-76-2"></span>defined below, or a vendor specific error.

PerErrc::kResourceBusy Returned if UpdatePersistency or CleanUpPersistency is currently

Storage is currently in use.

Returned if access to the physical storage fails during the reset

being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAllFiles is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage or a File

*Syntax:* ara::core::Result< void > ResetPersistency () noexcept;

integrity is corrupted.

the update operation.

Storage is currently in use.

PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency is currently

defined below, or a vendor specific error.

Returned if access to the physical storage fails during the update

Returned if the encryption or decryption of stored data fails during

being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAllFiles is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage or a File

Returned if calculating or checking the MAC of stored data fails.

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

*Syntax:* ara::core::Result< void > CleanUpPersistency () noexcept;

*Symbol:* CleanUpPersistency()

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

Storages.

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-76-0"></span>**8.1.2.4 ResetPersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per *Symbol:* ResetPersistency()

> PerErrc::kPhysical StorageFailure

*Errors:*

4

c*[\(RS\\_PER\\_00009,](#page-28-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0)*

78 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The Key-Value Storages and File Storages will be re-created when OpenFileStorage or Open

*Description:* Resets all Key-Value Storages and File Storages by entirely removing their content.

KeyValueStorage is called next time.

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-78-8"></span><span id="page-78-5"></span>A Key-Value Storage was corrupted, an insufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

A Key-Value Storage was corrupted, but a sufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

<span id="page-78-6"></span>valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reported Instances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported

valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reported Instances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported

A File Storage was corrupted, an insufficient number of valid copies existed. storage contains the short-name path of the File Storage, reportedElements is empty, reportedInstances contains the indices

<span id="page-78-4"></span>Elements may be provided containing just this key.

Elements may be provided containing just this key.

kKeyRecoveryFailed= 3 A set of key-value pairs was corrupted, an insufficient number of

kKeyRecovered= 4 A set of key-value pairs was corrupted, but a sufficient number of

of the affected File Storage copies.

5

79 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-78-0"></span>**8.1.3 Redundancy Handling**

<span id="page-78-1"></span>**8.1.3.1 RecoveryReportKind**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Values:*

can register the following callback function.

*Header file:* #include "ara/per/recovery.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

*Scope:* namespace ara::per *Symbol:* RecoveryReportKind

The [Persistency](#page-10-1) supports redundant storage of [Key-Value Storages](#page-10-6), [File](#page-10-5) [Storages](#page-10-5), and the [key-value pairs](#page-10-11) and [files](#page-10-12) contained in these. An error in the stored data that can be fixed using the redundantly stored data will be implicitly fixed when the [Key-Value Storage](#page-10-6) or [File Storage](#page-10-5) is accessed, an error is only returned by [Persistency](#page-10-1) when the redundancy fails. To be able to track whether [storage](#page-11-0) errors have been fixed using the available redundancy, the [application](#page-10-4)

<span id="page-78-2"></span>**[SWS\_PER\_00432] Definition of API enum ara::per::RecoveryReportKind** d

*Syntax:* enum class RecoveryReportKind : std::uint32\_t {...};

kKeyValueStorage RecoveryFailed= 1

<span id="page-78-3"></span>kKeyValueStorage Recovered= 2

kFileStorageRecovery

<span id="page-78-7"></span>Failed= 5

A File Storage was corrupted, but a sufficient number of valid copies existed. storage contains the short-name path of the File Storage, reportedElements is empty, reportedInstances contains

existed. storage contains the short-name path of the File Storage, reportedElements contains the list of affected file names, reported Instances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reportedElements may be provided

existed. storage contains the short-name path of the File Storage, reportedElements contains the list of affected file names, reported Instances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reportedElements may be provided

<span id="page-79-5"></span>the indices of the affected File Storage copies.

kFileRecoveryFailed= 7 A set of files was corrupted, an insufficient number of valid copies

<span id="page-79-4"></span>containing just this file name.

containing just this file name.

<span id="page-79-1"></span>**[SWS\_PER\_00433] Definition of API function ara::per::RegisterRecoveryReport**

&storage, ara::per::RecoveryReportKind recoveryReportKind, ara::core::Vector<

ara::core::String > reportedElements, ara::core::Vector< std::uint8\_t > reportedInstances)>

ara::core::InstanceSpecifier &storage, [ara::per::RecoveryReportKind](#page-78-8) recoveryReportKind, ara::core::Vector< ara::core::String > reported Elements, ara::core::Vector< std::uint8\_t > reportedInstances)>

> <span id="page-79-2"></span>the stored data that were corrected using the available redundancy. The function will be called with the shortName path of the affected Key-Value Storage or File Storage in storage and information on what has been corrected, placed in the parameters recoveryReport

Kind, reportedElements, and reportedInstances.

*Symbol:* RegisterRecoveryReportCallback(std::function< void(const ara::core::InstanceSpecifier

*Syntax:* void RegisterRecoveryReportCallback (std::function< void(const

*Parameters (in):* recoveryReportCallback The callback function to be called by Persistency to report errors in

5

80 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

recoveryReportCallback) noexcept;

kFileRecovered= 8 A set of files was corrupted, but a sufficient number of valid copies

4

kFileStorageRecovered=

<span id="page-79-3"></span>6

*Description:* Defines the reported recovery actions.

<span id="page-79-0"></span>**8.1.3.2 RegisterRecoveryReportCallback**

*Header file:* #include "ara/per/recovery.h"

recoveryReportCallback)

*Scope:* namespace ara::per

**Callback** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143\)](#page-25-1)*

4

c*[\(RS\\_PER\\_00008,](#page-28-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0)*

81 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

This callback can be used in safety-aware applications to detect actions of the Persistency that

are related to the correctness of the persisted data and the reliability of the storage.

*Description:* Register a recovery reporting callback with Persistency.

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137\)](#page-24-2)*

<span id="page-81-0"></span>**8.1.4 Handle Classes**

<span id="page-81-1"></span>**8.1.4.1 SharedHandle Class**

*Scope:* namespace ara::per *Symbol:* SharedHandle

*Syntax:* template <typename T>

*Template param:* typename T –

<span id="page-81-2"></span>**8.1.4.1.1 SharedHandle::SharedHandle**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5) *Symbol:* SharedHandle(SharedHandle &&sh)

*Syntax:* SharedHandle (SharedHandle &&sh) noexcept;

*Parameters (in):* sh The SharedHandle object to be moved.

*Description:* Handle to a File Storage or Key-Value Storage.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140\)](#page-25-2)*

*Header file:* #include "ara/per/shared\_handle.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

*Kind:* class

**Handle** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

This section contains the definition of the handle classes used in the API of the [Per](#page-10-1)[sistency](#page-10-1). The [ara::per::SharedHandle](#page-81-5) (templated via [typenameT](#page-81-6)) is used to provide shared access to either a [ara::per::KeyValueStorage](#page-101-1) or a [ara::per::](#page-121-3) [FileStorage](#page-121-3), while the [ara::per::UniqueHandle](#page-85-5) (templated via [typenameT](#page-85-6)) is used to provide non-shared access to either a [ara::per::ReadAccessor](#page-137-2) or a

[ara::per::ReadWriteAccessor](#page-148-2) to a [File Storage](#page-10-5).

<span id="page-81-4"></span>**[SWS\_PER\_00362] Definition of API class ara::per::SharedHandle** d

<span id="page-81-6"></span><span id="page-81-5"></span>class SharedHandle final {...};

Storage() and OpenKeyValueStorage().

and can be passed between threads as needed.

<span id="page-81-3"></span>**[SWS\_PER\_00367] Definition of API function ara::per::SharedHandle::Shared**

5

82 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

A SharedHandle is returned by the functions OpenFileStorage() and OpenKeyValueStorage()

It provides the abstraction that is necessary to allow thread-safe implementation of OpenFile

4

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-82-2"></span>**[SWS\_PER\_00369] Definition of API function ara::per::SharedHandle::Shared**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-82-1"></span>**[SWS\_PER\_00368] Definition of API function ara::per::SharedHandle::operator=**

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0)*

83 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Syntax:* [SharedHandle](#page-81-5) & operator= [\(SharedHandle](#page-81-5) &&sh) & noexcept; *Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

The operator bool() shall be used to check the state of a handle object before using any other

*Description:* Move constructor for SharedHandle.

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Description:* Copy constructor for SharedHandle.

*Symbol:* SharedHandle(const SharedHandle &sh)

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00145\)](#page-25-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00145\)](#page-25-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-82-0"></span>**8.1.4.1.2 SharedHandle::operator=**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5) *Symbol:* operator=(SharedHandle &&sh)

*Description:* Move assignment operator for SharedHandle.

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00145,](#page-25-3) [RS\\_AP\\_00153\)](#page-25-4)*

operators of the handle object.

**Handle** d

d

operators of the handle object.

*Syntax:* SharedHandle (const SharedHandle &sh) noexcept; *Parameters (in):* sh The SharedHandle object to be copied.

<span id="page-83-2"></span>**[SWS\_PER\_00370] Definition of API function ara::per::SharedHandle::operator=**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-83-4"></span>**[SWS\_PER\_00568] Definition of API function ara::per::SharedHandle::~Shared**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00134,](#page-23-1)*

<span id="page-83-3"></span>**[SWS\_PER\_00398] Definition of API function ara::per::SharedHandle::operator**

5

84 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* [SharedHandle](#page-81-5) & operator= (const [SharedHandle](#page-81-5) &sh) & noexcept;

*Parameters (in):* sh The SharedHandle object to be copied. *Return value:* SharedHandle & The copied SharedHandle object.

d

**Handle** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Symbol:* operator bool()

*[RS\\_AP\\_00145\)](#page-25-3)*

**bool** d

*Symbol:* ~SharedHandle()

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5) *Symbol:* operator=(const SharedHandle &sh)

*Description:* Copy assignment operator for SharedHandle.

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00145,](#page-25-3) [RS\\_AP\\_00153\)](#page-25-4)*

<span id="page-83-0"></span>**8.1.4.1.3 SharedHandle::~SharedHandle**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Syntax:* ~SharedHandle () noexcept;

*Description:* Destructor for SharedHandle.

<span id="page-83-1"></span>**8.1.4.1.4 SharedHandle::operator bool**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Syntax:* explicit operator bool () const noexcept;

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

<span id="page-84-1"></span>**[SWS\_PER\_00363] Definition of API function ara::per::SharedHandle::operator->**

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

<span id="page-84-2"></span>**[SWS\_PER\_00364] Definition of API function ara::per::SharedHandle::operator->**

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

85 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

(e.g. after a move operation).

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

*Exception Safety:* noexcept *Thread Safety:* re-entrant *Description:* Handle state.

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* function

*Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* function

*Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

d

d

<span id="page-84-0"></span>**8.1.4.1.5 SharedHandle::Operator->**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Syntax:* T \* operator-> () noexcept; *Return value:* T \* –

*Description:* Non-constant arrow operator.

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Return value:* const T \* –

*Description:* Constant arrow operator.

*Syntax:* const T \* operator-> () const noexcept;

<span id="page-85-0"></span>**8.1.4.1.6 SharedHandle::Operator\***

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Syntax:* T & operator\* () noexcept; *Return value:* T & –

*Description:* Non-constant dereference operator.

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-81-5)

*Return value:* const T & –

*Description:* Constant dereference operator.

*Header file:* #include "ara/per/unique\_handle.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

*Syntax:* const T & operator\* () const noexcept;

*Kind:* function

*Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* function

*Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* class

<span id="page-85-1"></span>**8.1.4.2 UniqueHandle Class**

*Scope:* namespace ara::per *Symbol:* UniqueHandle

*Syntax:* template <typename T>

*Template param:* typename T –

d

d

<span id="page-85-2"></span>**[SWS\_PER\_00402] Definition of API function ara::per::SharedHandle::operator\***

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

<span id="page-85-3"></span>**[SWS\_PER\_00403] Definition of API function ara::per::SharedHandle::operator\***

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

5

86 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-85-4"></span>**[SWS\_PER\_00359] Definition of API class ara::per::UniqueHandle** d

<span id="page-85-6"></span><span id="page-85-5"></span>class UniqueHandle final {...};

4

<span id="page-86-1"></span>**[SWS\_PER\_00371] Definition of API function ara::per::UniqueHandle::Unique**

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-86-2"></span>**[SWS\_PER\_00373] Definition of API function ara::per::UniqueHandle::Unique**

87 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

A UniqueHandle is returned by the functions OpenFileReadOnly(), OpenFileWriteOnly(), and

*Description:* Handle to a ReadAccessor or ReadWriteAccessor.

OpenFileReadWrite().

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140\)](#page-25-2)*

<span id="page-86-0"></span>**8.1.4.2.1 UniqueHandle::UniqueHandle**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5) *Symbol:* UniqueHandle(UniqueHandle &&uh)

*Description:* Move constructor for UniqueHandle.

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Symbol:* UniqueHandle(const UniqueHandle &)

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

*Syntax:* UniqueHandle (UniqueHandle &&uh) noexcept;

operators of the handle object.

*Syntax:* UniqueHandle (const UniqueHandle &)=delete; *Description:* The copy constructor for UniqueHandle shall not be used.

*Parameters (in):* uh The UniqueHandle object to be moved.

**Handle** d

**Handle** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00145\)](#page-25-3)*

*Kind:* function

<span id="page-87-0"></span>**8.1.4.2.2 UniqueHandle::operator=**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5) *Symbol:* operator=(UniqueHandle &&uh)

*Description:* Move assignment operator for UniqueHandle.

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00145,](#page-25-3) [RS\\_AP\\_00153\)](#page-25-4)*

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5) *Symbol:* operator=(const UniqueHandle &)

<span id="page-87-1"></span>**8.1.4.2.3 UniqueHandle::~UniqueHandle**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Syntax:* ~UniqueHandle () noexcept;

*Description:* Destructor for UniqueHandle.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

operators of the handle object.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* ~UniqueHandle()

d

d

**Handle** d

<span id="page-87-2"></span>**[SWS\_PER\_00372] Definition of API function ara::per::UniqueHandle::operator=**

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-87-3"></span>**[SWS\_PER\_00374] Definition of API function ara::per::UniqueHandle::operator=**

<span id="page-87-4"></span>**[SWS\_PER\_00569] Definition of API function ara::per::UniqueHandle::~Unique**

88 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Syntax:* [UniqueHandle](#page-85-5) & operator= [\(UniqueHandle](#page-85-5) &&uh) & noexcept;

*Syntax:* [UniqueHandle](#page-85-5) & operator= (const [UniqueHandle](#page-85-5) &)=delete; *Description:* The copy assignment operator for UniqueHandle shall not be used.

*Parameters (in):* uh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00134,](#page-23-1)*

<span id="page-88-3"></span>**[SWS\_PER\_00399] Definition of API function ara::per::UniqueHandle::operator**

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

<span id="page-88-2"></span>**[SWS\_PER\_00360] Definition of API function ara::per::UniqueHandle::operator->**

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

89 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[RS\\_AP\\_00145\)](#page-25-3)*

*Kind:* function

*Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant *Description:* Handle state.

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* function

*Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

<span id="page-88-1"></span>**8.1.4.2.5 UniqueHandle::Operator->**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Syntax:* T \* operator-> () noexcept; *Return value:* T \* –

*Description:* Non-constant arrow operator.

**bool** d

d

<span id="page-88-0"></span>**8.1.4.2.4 UniqueHandle::operator bool**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Syntax:* explicit operator bool () const noexcept;

(e.g. after a move operation).

<span id="page-89-1"></span>**[SWS\_PER\_00361] Definition of API function ara::per::UniqueHandle::operator->**

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

<span id="page-89-2"></span>**[SWS\_PER\_00400] Definition of API function ara::per::UniqueHandle::operator\***

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

<span id="page-89-3"></span>**[SWS\_PER\_00401] Definition of API function ara::per::UniqueHandle::operator\***

90 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

d

d

d

*Kind:* function

*Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* function

*Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

*Kind:* function

*Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Return value:* const T \* –

*Description:* Constant arrow operator.

<span id="page-89-0"></span>**8.1.4.2.6 UniqueHandle::Operator\***

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Syntax:* T & operator\* () noexcept; *Return value:* T & –

*Description:* Non-constant dereference operator.

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-85-5)

*Return value:* const T & –

*Description:* Constant dereference operator.

*Syntax:* const T & operator\* () const noexcept;

*Syntax:* const T \* operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-22-1)*

91 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

The [Persistency](#page-10-1) implements an error handling based on ara::core::Result.

The errors supported by the [Persistency](#page-10-1) are listed in [subsubsection](#page-91-2) [8.1.5.1.](#page-91-2)

*Syntax:* enum class PerErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-91-4"></span>kStorageNotFound= 1 The requested Key-Value Storage or File Storage is not configured

<span id="page-91-6"></span>opening a file of the File Storage for writing or changing failed, because the Key-Value Storage or File Storage is configured

An error occurred when accessing the physical storage, e.g. because of a corrupted file system or corrupted hardware, or

<span id="page-91-8"></span>could not be established. This can happen when the internal structure of a Key-Value Storage or the metadata of a File Storage

pair, for the whole Key-Value Storage, for a single file, or for the

the whole Key-Value Storage, for a single file, or for the whole File

The operation could not be performed because no initial value is

<span id="page-91-18"></span>which is smaller than zero or greater than the current size of the

kKeyNotFound= 2 The provided key cannot be not found in the Key-Value Storage. kIllegalWriteAccess= 3 Synchronizing a Key-Value Pair of the Key-Value Storage failed, or

because of insufficient access rights. kIntegrityCorrupted= 5 The structural integrity of the Key-Value Storage or File Storage

kValidationFailed= 6 The validation of redundancy measures failed for a single key-value

kEncryptionFailed= 7 The encryption or decryption failed for a single key-value pair, for

kDataTypeMismatch= 8 The provided data type does not match the stored data type.

kResourceBusy= 10 The operation could not be performed because the resource is

kFileNotFound= 13 The requested file name cannot be not found in the File Storage. kInvalidPosition= 15 SetPosition tried to move to a position that is not reachable (i.e.

<span id="page-91-11"></span>kIsEof= 16 The application tried to read from the end of the file or from an

kInvalidOpenMode= 17 Opening a file failed because the requested combination of Open

<span id="page-91-14"></span>The physical storage space was exceeded.

<span id="page-91-13"></span><span id="page-91-7"></span>in the AUTOSAR model.

read-only.

<span id="page-91-9"></span>is corrupted.

<span id="page-91-16"></span>Storage.

<span id="page-91-12"></span>available.

file).

<span id="page-91-17"></span>empty file.

92 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Modes is invalid. 5

currently busy.

<span id="page-91-10"></span>whole File Storage.

<span id="page-91-3"></span>**[SWS\_PER\_00311] Definition of API enum ara::per::PerErrc** d

<span id="page-91-1"></span>**8.1.5 Errors**

<span id="page-91-2"></span>**8.1.5.1 PerErrc**

*Values:*

*Kind:* enumeration

*Symbol:* PerErrc

*Header file:* #include "ara/per/per\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-91-5"></span>kPhysicalStorage Failure= 4

kInitValueNotAvailable=

kOutOfStorageSpace=

<span id="page-91-15"></span>9

<span id="page-91-0"></span>12

*Forwarding header file:* #include "ara/per/per\_fwd.h"

*Scope:* namespace ara::per

4

kTooManyFiles= 19 The maximum number of files was exceeded. kQuotaExceeded= 20 The allocated storage quota was exceeded.

whole File Storage.

<span id="page-92-9"></span><span id="page-92-7"></span>size.

is free to define additional errors starting from 256.

<span id="page-92-3"></span>**[SWS\_PER\_00352] Definition of API function ara::per::GetPerDomain** d

*Syntax:* constexpr const ara::core::ErrorDomain & GetPerDomain () noexcept;

<span id="page-92-2"></span>**[SWS\_PER\_00351] Definition of API function ara::per::MakeErrorCode** d

*Symbol:* MakeErrorCode(PerErrc code, ara::core::ErrorDomain::SupportDataType data) *Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(PerErrc](#page-91-4) code,

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

93 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

c*[\(RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00149\)](#page-25-0)*

kAuthenticationFailed=

<span id="page-92-6"></span>21

*Description:* Defines the errors for Persistency.

*Header file:* #include "ara/per/per\_error\_domain.h"

Domain &

*Description:* Returns the global PerErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132\)](#page-23-0)*

*Header file:* #include "ara/per/per\_error\_domain.h"

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

<span id="page-92-0"></span>**8.1.5.2 GetPerDomain**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-92-1"></span>**8.1.5.3 MakeErrorCode**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* namespace ara::per

*Description:* Creates an error code.

*Scope:* namespace ara::per *Symbol:* GetPerDomain()

*Return value:* const ara::core::Error

kInvalidSize= 18 SetFileSize tried to set a new size that is bigger than the current file

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

<span id="page-92-5"></span><span id="page-92-4"></span>The global PerErrorDomain object.

<span id="page-92-8"></span>Calculating or checking of the MAC failed for a single key-value pair, for the whole Key-Value Storage, for a single file, or for the

c*[\(RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135\)](#page-24-1)*

<span id="page-93-5"></span>**[SWS\_PER\_00354] Definition of API class ara::per::PerException** d

*Syntax:* class PerException : public ara::core::Exception {...};

<span id="page-93-3"></span>**[SWS\_PER\_00355] Definition of API function ara::per::PerException::PerExcep-**

*Syntax:* explicit PerException (ara::core::ErrorCode errorCode) noexcept;

The error handling requires an ara::core::ErrorDomain, which can be used to

5

94 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-93-4"></span>**[SWS\_PER\_00312] Definition of API class ara::per::PerErrorDomain** d

*Description:* Construct a new Persistency exception object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135\)](#page-24-1)*

<span id="page-93-0"></span>**8.1.5.4 PerException Class**

*Header file:* #include "ara/per/per\_error\_domain.h"

*Description:* Exception type thrown by Persistency.

<span id="page-93-1"></span>**8.1.5.4.1 PerException::PerException**

*Header file:* #include "ara/per/per\_error\_domain.h"

*Symbol:* PerException(ara::core::ErrorCode errorCode)

*Parameters (in):* errorCode The error code.

check the errors returned via ara::core::Result.

*Header file:* #include "ara/per/per\_error\_domain.h"

*Forwarding header file:* #include "ara/per/per\_fwd.h"

*Scope:* [class ara::per::PerException](#page-93-6)

*Forwarding header file:* #include "ara/per/per\_fwd.h"

<span id="page-93-6"></span>*Scope:* namespace ara::per *Symbol:* PerException *Base class:* ara::core::Exception

c*[\(RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00127\)](#page-21-1)*

*Kind:* function

*Exception Safety:* noexcept

<span id="page-93-2"></span>**8.1.5.5 PerErrorDomain Class**

*Kind:* class

**tion** d

*Kind:* class

<span id="page-94-4"></span>4

*Syntax:* class PerErrorDomain final : public ara::core::ErrorDomain {...};

<span id="page-94-2"></span>**[SWS\_PER\_00411] Definition of API type ara::per::PerErrorDomain::Errc** d

<span id="page-94-3"></span>**[SWS\_PER\_00412] Definition of API type ara::per::PerErrorDomain::Exception** d

95 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Scope:* namespace ara::per *Symbol:* PerErrorDomain *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0101

<span id="page-94-0"></span>**8.1.5.5.1 PerErrorDomain::Errc**

*Kind:* type alias

*Kind:* type alias

*Symbol:* Exception

*Symbol:* Errc

c*[\(RS\\_AP\\_00122\)](#page-21-2)*

c*[\(RS\\_AP\\_00122\)](#page-21-2)*

*Description:* Defines the error domain for Persistency.

c*[\(RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00140\)](#page-25-2)*

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-94-4)

*Description:* Alias for the error code value enumeration.

*Syntax:* using Errc = PerErrc;

<span id="page-94-1"></span>**8.1.5.5.2 PerErrorDomain::Exception**

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-94-4)

*Syntax:* using Exception = PerException; *Description:* Alias for the exception base class.

<span id="page-95-0"></span>**8.1.5.5.3 PerErrorDomain::PerErrorDomain**

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-94-4)

*Syntax:* PerErrorDomain () noexcept;

*Description:* Creates a PerErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132\)](#page-23-0)*

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-94-4)

*Description:* Returns the name of the error domain.

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-94-4) *Symbol:* Message(CodeType errorCode)

*Parameters (in):* errorCode The error code number.

<span id="page-95-2"></span>**8.1.5.5.5 PerErrorDomain::Message**

c*[\(RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132\)](#page-23-0)*

*Syntax:* const char \* Name () const noexcept override; *Return value:* const char \* The name of the error domain.

**Domain** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

<span id="page-95-6"></span>*Symbol:* Name()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**main::Message** d

*Kind:* function

*Symbol:* PerErrorDomain()

<span id="page-95-1"></span>**8.1.5.5.4 PerErrorDomain::Name**

<span id="page-95-3"></span>**[SWS\_PER\_00313] Definition of API function ara::per::PerErrorDomain::PerError**

<span id="page-95-4"></span>**[SWS\_PER\_00314] Definition of API function ara::per::PerErrorDomain::Name** d

<span id="page-95-5"></span>**[SWS\_PER\_00315] Definition of API function ara::per::PerErrorDo-**

*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-95-7"></span>5

96 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Return value:* const char \* The message associated with the error code.

<span id="page-96-2"></span>4

<span id="page-96-1"></span>**[SWS\_PER\_00350] Definition of API function ara::per::PerErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

97 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Exception Safety:* noexcept *Thread Safety:* no

**AsException** d

*Kind:* function

*Return value:* None

*Thread Safety:* no

*Exception Safety:* not exception safe

c*[\(RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121\)](#page-21-0)*

*Description:* Returns the message associated with the error code.

<span id="page-96-0"></span>**8.1.5.5.6 PerErrorDomain::ThrowAsException**

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-94-4)

override; *Parameters (in):* errorCode The error to throw.

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Description:* Throws the exception associated with the error code.

c*[\(RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132\)](#page-23-0)*

<span id="page-97-0"></span>**8.2 Key-Value Storage**

<span id="page-97-1"></span>**8.2.1 OpenKeyValueStorage**

*Scope:* namespace ara::per

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Header file:* #include "ara/per/key\_value\_storage.h"

SharedHandle< Key ValueStorage > >

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

PerErrc::kQuota Exceeded

Found

Failed

Failed

Space

Failed

*Symbol:* OpenKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Kind:* function

[Storage](#page-10-6).

This section lists all functions and classes that are required to operate a [Key-Value](#page-10-6)

The following functions are used to get access to a [Key-Value Storage](#page-10-6), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to

<span id="page-97-2"></span>**[SWS\_PER\_00052] Definition of API function ara::per::OpenKeyValueStorage** d

*Syntax:* ara::core::Result< [SharedHandle<](#page-81-5) [KeyValueStorage](#page-101-1) > > OpenKeyValue

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

Executable.

Storage (const ara::core::InstanceSpecifier &kvs) noexcept;

<span id="page-97-3"></span>ValueStorageInterface.

vendor specific error.

integrity is corrupted.

A Result containing a SharedHandle for the KeyValueStorage. In case of an error, it contains any of the errors defined below, or a

Returned if the passed InstanceSpecifier does not match any PersistencyKeyValueStorageInterface configured for this

Returned if stored data cannot be read because the structural

Persistency is currently being executed, or if RecoverKeyValue Storage or ResetKeyValueStorage is currently being executed for

Returned if the available physical storage space is insufficient for the values that are added/updated during an implicit update of the

Returned if the values that are added/updated during an implicit update of the Key-Value Storage would exceed the configured

Returned if checking the MAC of stored data fails.

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if UpdatePersistency, CleanUpPersistency, or Reset

the same Key-Value Storage.

Key-Value Storage.

maximumAllowedSize.

5

98 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

get the amount of storage space allocated to the [Key-Value Storage](#page-10-6).

4

Persistency, RecoverKeyValueStorage, or ResetKeyValueStorage.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_-](#page-24-2)*

<span id="page-98-1"></span>**[SWS\_PER\_00333] Definition of API function ara::per::RecoverKeyValueStorage**

OpenKeyValueStorage will fail with kResourceBusy when the Key-Value Storage is currently being modified by a call from another thread to UpdatePersistency, CleanUpPersistency, Reset

Because multiple threads can access the same Key-Value Storage concurrently, the Key-Value Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same Key-Value Storage

*Description:* Opens a Key-Value Storage.

<span id="page-98-0"></span>**8.2.2 RecoverKeyValueStorage**

*Scope:* namespace ara::per

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

d

*Errors:*

went out of scope.

*Header file:* #include "ara/per/key\_value\_storage.h"

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

PerErrc::kQuota Exceeded

Found

Failed

Space

Failed

*[AP\\_00137,](#page-24-2) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144,](#page-25-5) [RS\\_AP\\_00147\)](#page-25-6)*

*Symbol:* RecoverKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Syntax:* ara::core::Result< void > RecoverKeyValueStorage (const

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Executable.

currently in use.

5

99 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the recovered values.

<span id="page-98-2"></span>ValueStorageInterface.

defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the encryption of stored data fails.

maximumAllowedSize of the Key-Value Storage.

Returned if calculating the MAC of stored data fails.

PerErrc::kResourceBusy Returned if UpdatePersistency, CleanUpPersistency, or Reset

Returned if the passed InstanceSpecifier does not match any PersistencyKeyValueStorageInterface configured for this

Persistency is currently being executed, or if ResetKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same Key-Value Storage is

Returned if the available physical storage space is insufficient for

Returned if the recovered values would exceed the configured

4

Persistency, RecoverKeyValueStorage, or ResetKeyValueStorage.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-99-1"></span>**[SWS\_PER\_00334] Definition of API function ara::per::ResetKeyValueStorage** d

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Executable.

currently in use.

the initial values.

5

100 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-99-2"></span>ValueStorageInterface.

defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the encryption of stored data fails.

PerErrc::kResourceBusy Returned if UpdatePersistency, CleanUpPersistency, or Reset

Returned if the passed InstanceSpecifier does not match any PersistencyKeyValueStorageInterface configured for this

Persistency is currently being executed, or if RecoverKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same Key-Value Storage is

Returned if the available physical storage space is insufficient for

Returned if calculating the MAC of stored data fails.

outdated or initial value, or might be lost.

*Symbol:* ResetKeyValueStorage(const ara::core::InstanceSpecifier &kvs) *Syntax:* ara::core::Result< void > ResetKeyValueStorage (const

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

Found

Failed

Space

Failed

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_AP\\_00139\)](#page-24-3)*

*Header file:* #include "ara/per/key\_value\_storage.h"

RecoverKeyValueStorage allows to recover a Key-Value Storage when the redundancy checks

This method does a best-effort recovery of all key-value pairs. After recovery, keys might show

It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, Reset

*Description:* Recovers a Key-ValueStorage.

fail.

<span id="page-99-0"></span>**8.2.3 ResetKeyValueStorage**

*Scope:* namespace ara::per

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

4

Persistency, RecoverKeyValueStorage, or ResetKeyValueStorage.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-100-2"></span>**[SWS\_PER\_00405] Definition of API function ara::per::GetCurrentKeyValueStor-**

*Symbol:* GetCurrentKeyValueStorageSize(const ara::core::InstanceSpecifier &kvs)

*Description:* Returns the space in bytes currently occupied by a Key-Value Storage.

ject obtained from a call to [ara::per::OpenKeyValueStorage](#page-97-3).

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentKeyValueStorageSize

(const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

specific error.

Executable.

no other operation on the Key-Value Storage takes place at the same time.

c*[\(RS\\_PER\\_00017,](#page-30-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_-](#page-24-3)*

This section shows the methods available for a [ara::per::KeyValueStorage](#page-101-1) ob-

101 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-100-3"></span>ValueStorageInterface.

A Result containing the occupied space in bytes. In case of an error, it contains any of the errors defined below, or a vendor

Returned if the passed InstanceSpecifier does not match any PersistencyKeyValueStorageInterface configured for this

Returned if access to the physical storage fails.

The returned size includes all metadata and the space used for redundancy and backups. The returned size is only guaranteed to be accurate if the Key-Value Storage is not opened and

ResetKeyValueStorage allows to reset a Key-Value Storage to the initial state, containing only key-value pairs which were deployed from the manifest, with their initial values. Afterwards, the

Key-Value Storage will appear as if it was newly installed from the current manifest. It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, Reset

*Description:* Resets a Key-Value Storage to the initial state.

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-100-0"></span>**8.2.4 GetCurrentKeyValueStorageSize**

*Header file:* #include "ara/per/key\_value\_storage.h"

std::uint64\_t >

Found

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

**ageSize** d

*Errors:*

*[AP\\_00139\)](#page-24-3)*

*Kind:* function

*Scope:* namespace ara::per

*Return value:* ara::core::Result<

<span id="page-100-1"></span>**8.2.5 KeyValueStorage Class**

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-101-5"></span>**[SWS\_PER\_00339] Definition of API class ara::per::KeyValueStorage** d

*Description:* The Key-Value Storage contains a set of keys with associated values.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140,](#page-25-2) [RS\\_AP\\_00146\)](#page-25-7)*

*Description:* The default constructor for KeyValueStorage shall not be used.

*Syntax:* KeyValueStorage (KeyValueStorage &&kvs)=delete; *Description:* The move constructor for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146\)](#page-25-7)*

<span id="page-101-4"></span>**[SWS\_PER\_00459] Definition of API function ara::per::KeyValueStorage::Key**

<span id="page-101-2"></span>**[SWS\_PER\_00322] Definition of API function ara::per::KeyValueStorage::Key**

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-101-3"></span>**[SWS\_PER\_00324] Definition of API function ara::per::KeyValueStorage::Key**

5

102 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Kind:* class

**ValueStorage** d

**ValueStorage** d

*[RS\\_AP\\_00145\)](#page-25-3)*

**ValueStorage** d

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* KeyValueStorage()

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-101-0"></span>**8.2.5.1 KeyValueStorage::KeyValueStorage**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Syntax:* KeyValueStorage ()=delete;

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Symbol:* KeyValueStorage(const KeyValueStorage &)

*Symbol:* KeyValueStorage(KeyValueStorage &&kvs)

*Syntax:* class KeyValueStorage final {...};

*Forwarding header file:* #include "ara/per/per\_fwd.h"

<span id="page-101-1"></span>*Scope:* namespace ara::per *Symbol:* KeyValueStorage

4

<span id="page-102-2"></span>**[SWS\_PER\_00323] Definition of API function ara::per::KeyValueStor-**

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-102-3"></span>**[SWS\_PER\_00325] Definition of API function ara::per::KeyValueStor-**

<span id="page-102-4"></span>**[SWS\_PER\_00050] Definition of API function ara::per::KeyValueStorage::~Key**

5

103 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* [KeyValueStorage](#page-101-1) & operator= [\(KeyValueStorage](#page-101-1) &&kvs)=delete;

*Syntax:* [KeyValueStorage](#page-101-1) & operator= (const [KeyValueStorage](#page-101-1) &)=delete;

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

*Description:* The move assignment operator for KeyValueStorage shall not be used.

*Syntax:* KeyValueStorage (const KeyValueStorage &)=delete; *Description:* The copy constructor for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* operator=(KeyValueStorage &&kvs)

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* operator=(const KeyValueStorage &)

<span id="page-102-1"></span>**8.2.5.3 KeyValueStorage::~KeyValueStorage**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Syntax:* ~KeyValueStorage () noexcept;

<span id="page-102-0"></span>**8.2.5.2 KeyValueStorage::operator=**

**age::operator=** d

*[RS\\_AP\\_00145\)](#page-25-3)*

**age::operator=** d

**ValueStorage** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* ~KeyValueStorage()

*Kind:* function

*Kind:* function

4

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00134,](#page-23-1)*

<span id="page-103-1"></span>**[SWS\_PER\_00042] Definition of API function ara::per::KeyValueStorage::GetAll**

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::String > > GetAllKeys

integrity is corrupted.

The list of keys is only accurate if no key-value pair is added or deleted at the same time.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1)*

104 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

A Result containing a list of available keys. In case of an error, it contains any of the errors defined below, or a vendor specific error.

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

*Thread Safety:* re-entrant

*Kind:* function

*Symbol:* GetAllKeys()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Return value:* ara::core::Result<

*[RS\\_AP\\_00145\)](#page-25-3)*

**Keys** d

*Errors:*

*Description:* Destructor for KeyValueStorage.

<span id="page-103-0"></span>**8.2.5.4 KeyValueStorage::GetAllKeys**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

<span id="page-103-2"></span>() const noexcept;

ara::core::Vector< ara::core::String > >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

*Description:* Returns a list of all currently available keys of this Key-Value Storage.

Failed

Failed

Failed

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-104-4"></span>couldn't. In case of an error, it contains any of the errors defined

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

<span id="page-104-0"></span>**8.2.5.5 KeyValueStorage::KeyExists**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* KeyExists(ara::core::StringView key)

noexcept;

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

is not valid anymore.

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-104-1"></span>**8.2.5.6 KeyValueStorage::GetCurrentValueSize**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Symbol:* GetCurrentValueSize(ara::core::StringView key)

*Parameters (in):* key The key to look up.

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentValueSize

(ara::core::StringView key) const noexcept;

<span id="page-104-5"></span>5

105 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

PerErrc::kAuthentication

*Description:* Checks if a key-value pair exists in this Key-Value Storage.

Failed

Failed

Failed

*Parameters (in):* key The key that shall be checked.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**ists** d

*Errors:*

**rentValueSize** d

*Kind:* function

<span id="page-104-2"></span>**[SWS\_PER\_00043] Definition of API function ara::per::KeyValueStorage::KeyEx-**

*Syntax:* ara::core::Result< bool > KeyExists (ara::core::StringView key) const

*Return value:* ara::core::Result< bool > A Result containing true if the key could be located or false if it

below, or a vendor specific error.

integrity is corrupted.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1)*

<span id="page-104-3"></span>**[SWS\_PER\_00554] Definition of API function ara::per::KeyValueStorage::GetCur-**

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

The result is only accurate if no key-value pair is added or deleted at the same time. E.g. when a key-value pair is removed in another thread directly after this function returned "true", the result

Returned if checking the MAC of stored data fails.

A Result containing the size of the value in bytes. In case of an error, it contains any of the errors defined below, or a vendor

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

4

specific error.

Storage.

*Description:* Returns the size (in bytes) of the value assigned to a key of this Key-Value Storage.

c*[\(RS\\_PER\\_00017,](#page-30-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1)*

<span id="page-105-1"></span>**[SWS\_PER\_00332] Definition of API function ara::per::KeyValueStorage::Get**

ara::core::Result< T > GetValue (ara::core::StringView key) const

PerErrc::kKeyNotFound Returned if the provided key does not exist in the Key-Value

integrity is corrupted.

Returned if access to the physical storage fails.

<span id="page-105-2"></span>contains any of the errors defined below, or a vendor specific error.

Returned if stored data cannot be read because the structural

*[RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

PerErrc::kKeyNotFound Returned if the provided key does not exist in the Key-Value

integrity is corrupted.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

GetCurrentValueSize may be delayed by an ongoing call from another thread to RemoveAllKeys or DiscardPendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same

Returned if checking the MAC of stored data fails.

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

**Value** d

*Errors:*

std::uint64\_t >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

<span id="page-105-0"></span>**8.2.5.7 KeyValueStorage::GetValue**

*Syntax:* template <class T>

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* GetValue(ara::core::StringView key)

<span id="page-105-3"></span>noexcept;

*Parameters (in):* key The key to look up.

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result containing the retrieved value. In case of an error, it

Storage.

5

106 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

key-value pair.

Returned if the validity of stored data cannot be ensured.

Returned if the data type of stored value does not match the

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same key-value

ara::core::Result< void > GetValue (ara::core::StringView key, T

<span id="page-106-1"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

Returned if the data type of stored value does not match the

PerErrc::kKeyNotFound Returned if the provided key does not exist in the Key-Value

integrity is corrupted.

templated type.

5

107 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

templated type.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_-](#page-24-0)*

<span id="page-106-0"></span>**[SWS\_PER\_00044] Definition of API function ara::per::KeyValueStorage::Get**

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Storage.

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kDataType Mismatch

PerErrc::kAuthentication

*Description:* Returns the value assigned to a key of this Key-Value Storage.

Failed

Failed

Failed

pair.

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Syntax:* template <class T>

*Symbol:* GetValue(ara::core::StringView key, T &value)

*Parameters (in):* key The key to look up. *Parameters (out):* value The retrieved value.

> PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kDataType Mismatch

PerErrc::kAuthentication

Failed

Failed

Failed

<span id="page-106-2"></span>&value) const noexcept;

*Template param:* T The type of the value that shall be retrieved.

*[AP\\_00136,](#page-24-0) [RS\\_AP\\_00139\)](#page-24-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**Value** d

*Errors:*

4

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_-](#page-24-0)*

<span id="page-107-1"></span>**[SWS\_PER\_00046] Definition of API function ara::per::KeyValueStorage::Set**

This method should only be used to access very large values repeatedly.

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same key-value

ara::core::Result< void > SetValue (ara::core::StringView key, const T

<span id="page-107-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

AllowedSize of the Key-Value Storage.

Returned if the Key-Value Storage is configured as read-only.

Returned if stored data cannot be written because the structural

Returned if the data type of an already stored value does not match

Returned if the available physical storage space is insufficient for

Returned if the new value would exceed the configured maximum

Returned if calculating or checking the MAC of stored data fails.

Returned if the encryption or decryption of stored data fails.

*Description:* Returns the value assigned to a key of this KeyValueStorage.

pair.

*[AP\\_00136,](#page-24-0) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00141\)](#page-25-8)*

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Symbol:* SetValue(ara::core::StringView key, const T &value)

<span id="page-107-3"></span>&value) noexcept;

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kDataType Mismatch

PerErrc::kQuota Exceeded

PerErrc::kOutOfStorage

PerErrc::kAuthentication

Access

Failed

Space

Failed

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

value The value to store.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

integrity is corrupted.

the templated type.

the new value.

5

108 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-107-0"></span>**8.2.5.8 KeyValueStorage::SetValue**

*Syntax:* template <class T>

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**Value** d

*Errors:*

4

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_-](#page-24-0)*

<span id="page-108-1"></span>**[SWS\_PER\_00047] Definition of API function ara::per::KeyValueStor-**

*Syntax:* ara::core::Result< void > RemoveKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Storage.

<span id="page-108-2"></span>defined below, or a vendor specific error.

Returned if the Key-Value Storage is configured as read-only.

Returned if stored data cannot be written because the structural

Returned if calculating or checking the MAC of stored data fails.

Returned if the encryption or decryption of stored data fails.

Returned if access to the physical storage fails.

RemoveKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

PerErrc::kKeyNotFound Returned if the provided key does not exist in the Key-Value

integrity is corrupted.

Key, RecoverKey, or ResetKey for the same key-value pair.

If a value already exists and has the same data type as the new value, it is overwritten. If the new value has a different data type than the stored value, kDataTypeMismatch is returned. SetValue may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

*Description:* Stores a key-value pair in this Key-Value Storage.

*[AP\\_00136,](#page-24-0) [RS\\_AP\\_00139\)](#page-24-3)*

**age::RemoveKey** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[AP\\_00139\)](#page-24-3)*

<span id="page-108-0"></span>**8.2.5.9 KeyValueStorage::RemoveKey**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* RemoveKey(ara::core::StringView key)

noexcept;

*Parameters (in):* key The key to be removed.

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kAuthentication

*Description:* Removes a key and the associated value from this Key-Value Storage.

Key, RecoverKey, or ResetKey for the same key-value pair.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_-](#page-24-3)*

109 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Access

Failed

Failed

<span id="page-109-0"></span>**8.2.5.10 KeyValueStorage::RecoverKey**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* RecoverKey(ara::core::StringView key)

noexcept;

*Parameters (in):* key The key to be recovered.

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kQuota Exceeded

PerErrc::kOutOfStorage

PerErrc::kAuthentication

*Description:* Recovers a single key-value pair of this Key Value Storage.

might contain outdated or initial content, or might be lost.

Key, RecoverKey, or ResetKey for the same key-value pair.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

110 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed

Space

Failed

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

**age::RecoverKey** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

<span id="page-109-1"></span>**[SWS\_PER\_00427] Definition of API function ara::per::KeyValueStor-**

*Syntax:* ara::core::Result< void > RecoverKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Storage.

<span id="page-109-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

maximumAllowedSize of the Key-Value Storage.

Returned if stored data cannot be written because the structural

Returned if the available physical storage space is insufficient for

Returned if the encryption or decryption of stored data fails.

Returned if the recovered value would exceed the configured

Returned if calculating or checking the MAC of stored data fails.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the Key-Value

integrity is corrupted.

the recovered value.

This method allows to recover a single key-value pair when the redundancy checks fail.

This method does a best-effort recovery of the key-value pair. After recovery, the key-value pair

RecoverKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

<span id="page-110-0"></span>**8.2.5.11 KeyValueStorage::ResetKey**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* ResetKey(ara::core::StringView key)

noexcept; *Parameters (in):* key The key to be reset.

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kInitValueNot

PerErrc::kOutOfStorage

PerErrc::kAuthentication

initial value for the key.

*Description:* Resets a key of this Key-Value Storage to its initial value.

it was newly installed from the current manifest.

Key, RecoverKey, or ResetKey for the same key-value pair.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

111 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

PerErrc::kQuota Exceeded

Access

Failed

Available

Space

Failed

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

**Key** d

*Errors:*

<span id="page-110-1"></span>**[SWS\_PER\_00426] Definition of API function ara::per::KeyValueStorage::Reset**

*Syntax:* ara::core::Result< void > ResetKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

integrity is corrupted.

the initial value.

<span id="page-110-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the Key-Value Storage is configured as read-only.

Returned if stored data cannot be written because the structural

Returned if the available physical storage space is insufficient for

Returned if the initial value would exceed the configured maximum

Returned if calculating or checking the MAC of stored data fails.

Returned if the encryption or decryption of stored data fails.

Returned if no intitial value was configured for this key.

AllowedSize of the Key-Value Storage.

ResetKey allows to reset a single key to its initial value. If the key is currently not available in the Key-Value Storage, it is re-created. Afterwards, the key-value pair will appear in both cases as if

ResetKey will fail with kInitValueNotAvailable when neither design nor deployment define an

ResetKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

<span id="page-111-0"></span>**8.2.5.12 KeyValueStorage::RemoveAllKeys**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kAuthentication

Key, RecoverKey, or ResetKey.

*Syntax:* ara::core::Result< void > SyncToStorage () noexcept;

*Description:* Removes all key-value pairs and associated values from this Key-Value Storage.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1)*

<span id="page-111-4"></span>**[SWS\_PER\_00049] Definition of API function ara::per::KeyValueStorage::SyncTo**

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

5

112 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-111-2"></span>defined below, or a vendor specific error.

Returned if the Key-Value Storage is configured as read-only.

*[RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

Access

Failed

Failed

<span id="page-111-1"></span>**8.2.5.13 KeyValueStorage::SyncToStorage**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1)

*Syntax:* ara::core::Result< void > RemoveAllKeys () noexcept;

**age::RemoveAllKeys** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

**Storage** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* SyncToStorage()

*Errors:* PerErrc::kIllegalWrite

Access

*Symbol:* RemoveAllKeys()

<span id="page-111-3"></span>**[SWS\_PER\_00048] Definition of API function ara::per::KeyValueStor-**

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

integrity is corrupted.

RemoveAllKeys may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, GetCurrentValueSize, Remove

<span id="page-111-5"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the Key-Value Storage is configured as read-only.

Returned if stored data cannot be written because the structural

Returned if calculating or checking the MAC of stored data fails.

Returned if the encryption or decryption of stored data fails.

4

*Description:* Flushes changed key-value pairs of the Key-Value Storage to the physical storage.

integrity is corrupted.

the added/changed values.

SyncToStorage may be delayed by an ongoing call from another thread to RemoveAllKeys,

<span id="page-112-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

DiscardPendingChanges may be delayed by an ongoing call from another thread to RemoveAll Keys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, GetCurrentValueSize,

Returned if checking the MAC of stored data fails.

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

DiscardPendingChanges, SetValue, RemoveKey, RecoverKey, or ResetKey.

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0)*

<span id="page-112-1"></span>**[SWS\_PER\_00365] Definition of API function ara::per::KeyValueStorage::Discard**

*Syntax:* ara::core::Result< void > DiscardPendingChanges () noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

*Description:* Removes all pending changes to this Key-Value Storage since the last call to SyncToStorage()

c*[\(RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0)*

113 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

or since this Key-Value Storage was opened using OpenKeyValueStorage().

integrity is corrupted.

Returned if access to the physical storage fails.

Returned if the encryption of stored data fails.

maximumAllowedSize of the Key-Value Storage.

Returned if calculating the MAC of stored data fails.

Returned if stored data cannot be written because the structural

Returned if the available physical storage space is insufficient for

Returned if the added/changed values would exceed the configured

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kQuota Exceeded

PerErrc::kOutOfStorage

PerErrc::kAuthentication

<span id="page-112-0"></span>**8.2.5.14 KeyValueStorage::DiscardPendingChanges**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-101-1) *Symbol:* DiscardPendingChanges()

> PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

RemoveKey, RecoverKey, or ResetKey.

*[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

Failed

Failed

Failed

*[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

Failed

Space

Failed

**PendingChanges** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

This section lists all functions and classes that are required to operate a [File Stor-](#page-10-5)

The following functions are used to get access to a [File Storage](#page-10-5), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to get the amount of storage space allocated to the [File Storage](#page-10-5). In addition, operators are present to combine the [ara::per::OpenMode](#page-116-5) values passed as [mode](#page-129-2) to the

<span id="page-113-2"></span>**[SWS\_PER\_00116] Definition of API function ara::per::OpenFileStorage** d

*Syntax:* ara::core::Result< [SharedHandle<](#page-81-5) [FileStorage](#page-121-3) > > OpenFileStorage (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

specific error.

integrity is corrupted.

Storage.

AllowedSize.

5

114 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-113-3"></span>A Result containing a SharedHandle for the File Storage. In case of an error, it contains any of the errors defined below, or a vendor

Returned if the passed InstanceSpecifier does not match any PersistencyFileStorageInterface configured for this Executable.

Returned if stored data cannot be read because the structural

Persistency is currently being executed, or if RecoverAllFiles or ResetAllFiles is currently being executed for the same File Storage.

Returned if the available physical storage space is insufficient for the files that are added/updated during an implicit update of the File

File Storage would exceed the configured maxNumberOfFiles.

Returned if the files that are added/updated during an implicit update of the File Storage would exceed the configured maximum

Returned if checking the MAC of stored data fails.

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if UpdatePersistency, CleanUpPersistency, or Reset

PerErrc::kTooManyFiles Returned if the files that are added during an implicit update of the

<span id="page-113-0"></span>**8.3 File Storage**

[OpenFile\\*](#page-129-1) functions.

<span id="page-113-1"></span>**8.3.1 OpenFileStorage**

*Kind:* function

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* OpenFileStorage(const ara::core::InstanceSpecifier &fs)

SharedHandle< File Storage > >

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

PerErrc::kQuota Exceeded

Found

Failed

Failed

Space

Failed

*Scope:* namespace ara::per

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

[age](#page-10-5).

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0) [00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144,](#page-25-5) [RS\\_AP\\_-](#page-25-6)*

<span id="page-114-1"></span>**[SWS\_PER\_00335] Definition of API function ara::per::RecoverAllFiles** d

*Syntax:* ara::core::Result< void > RecoverAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

<span id="page-114-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the encryption of stored data fails.

PerErrc::kResourceBusy Returned if UpdatePersistency, CleanUpPersistency, or Reset

the recovered files.

5

115 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Returned if the passed InstanceSpecifier does not match any PersistencyFileStorageInterface configured for this Executable.

Persistency is currently being executed, or if ResetAllFiles is currently being executed for the same File Storage, or a Shared

Returned if the recovered files would exceed the configured

Returned if the available physical storage space is insufficient for

Handle of the same File Storage is currently in use.

Returned if calculating the MAC of stored data fails.

maximumAllowedSize of the File Storage.

RecoverAllFiles, or ResetAllFiles.

OpenFileStorage will fail with kResourceBusy when the File Storage is currently being modified by a call from another thread to UpdatePersistency, CleanUpPersistency, ResetPersistency,

Because multiple threads can access the same File Storage concurrently, the File Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be

closed when all SharedHandles that refer to the same File Storage went out of scope.

*Description:* Opens a File Storage.

*[00147\)](#page-25-6)*

*Errors:*

<span id="page-114-0"></span>**8.3.2 RecoverAllFiles**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* RecoverAllFiles(const ara::core::InstanceSpecifier &fs)

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

PerErrc::kQuota Exceeded

Found

Failed

Space

Failed

Specifier &fs) noexcept;

*Scope:* namespace ara::per

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_-](#page-19-2) [00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_-](#page-22-1)*

RecoverAllFiles recovers a File Storage when the redundancy checks fail.

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, ResetPersistency,

This method does a best-effort recovery of all files. After recovery, files might show outdated or

<span id="page-115-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the encryption of stored data fails.

Handle of the same File Storage is currently in use.

Returned if calculating the MAC of stored data fails.

PerErrc::kResourceBusy Returned if UpdatePersistency, CleanUpPersistency, or Reset

ResetAllFiles resets a File Storage to the initial state, containing only the files which were deployed from the manifest, with their initial content. Afterwards, the File Storage will appear as

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, ResetPersistency,

the initial files.

116 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

if it was newly installed from the current manifest.

Returned if the passed InstanceSpecifier does not match any PersistencyFileStorageInterface configured for this Executable.

Persistency is currently being executed, or if RecoverAllFiles is currently being executed for the same File Storage, or a Shared

Returned if the available physical storage space is insufficient for

*Description:* Recovers a File Storage, including all files.

<span id="page-115-0"></span>**8.3.3 ResetAllFiles**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* ResetAllFiles(const ara::core::InstanceSpecifier &fs)

PerErrc::kStorageNot

PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

RecoverAllFiles, or ResetAllFiles.

Found

Failed

Space

Failed

*Description:* Resets a File Storage, including all files.

Specifier &fs) noexcept;

*Scope:* namespace ara::per

RecoverAllFiles, or ResetAllFiles.

*[00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-115-1"></span>**[SWS\_PER\_00336] Definition of API function ara::per::ResetAllFiles** d

*Syntax:* ara::core::Result< void > ResetAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

initial content, or might be lost.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_-](#page-19-2) [00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_-](#page-22-1)*

<span id="page-116-2"></span>**[SWS\_PER\_00406] Definition of API function ara::per::GetCurrentFileStorage**

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentFileStorageSize (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

specific error.

other operation on the File Storage takes place at the same time.

c*[\(RS\\_PER\\_00017,](#page-30-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_-](#page-24-3)*

<span id="page-116-5"></span>5

117 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-116-4"></span>A Result containing the occupied space in bytes. In case of an error, it contains any of the errors defined below, or a vendor

Returned if the passed InstanceSpecifier does not match any PersistencyFileStorageInterface configured for this Executable.

Returned if access to the physical storage fails.

The returned size includes all metadata and the space used for redundancy and backups. The returned size is only guaranteed to be accurate if the File Storage is not opened and no

*[00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00137,](#page-24-2) [RS\\_AP\\_00139\)](#page-24-3)*

*Symbol:* GetCurrentFileStorageSize(const ara::core::InstanceSpecifier &fs)

<span id="page-116-0"></span>**8.3.4 GetCurrentFileStorageSize**

*Scope:* namespace ara::per

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

std::uint64\_t >

Found

PerErrc::kStorageNot

*Description:* Returns the space in bytes currently occupied by a File Storage.

<span id="page-116-3"></span>**[SWS\_PER\_00147] Definition of API enum ara::per::OpenMode** d

*Syntax:* enum class OpenMode : std::uint32\_t {...};

PerErrc::kPhysical StorageFailure

*Kind:* function

**Size** d

*Errors:*

*[AP\\_00139\)](#page-24-3)*

<span id="page-116-1"></span>**8.3.5 OpenMode**

*Kind:* enumeration

*Symbol:* OpenMode *Underlying type:* std::uint32\_t

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

Sets the seek position to the beginning of the file when the file is opened. This mode cannot be combined with kAtTheEnd.

<span id="page-117-6"></span><span id="page-117-5"></span>This mode cannot be combined with kAtTheBeginning or kTruncate.

kAtTheEnd= 1 << 1 Sets the seek position to the end of the file when the file is opened.

kTruncate= 1 << 2 Removes existing content when the file is opened. This mode cannot be combined with kAtTheEnd.

kAppend= 1 << 3 Append to the end. Always seeks to the end of the file before

The values can be combined (using | and |=) as long as they do not contradict each other.

4

<span id="page-117-7"></span>writing.

kAtTheBeginning= 1 <<

*Description:* This enumeration defines how a file shall be opened.

<span id="page-117-0"></span>**8.3.6 operator| for FileStorage::OpenMode**

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* operator|(OpenMode left, OpenMode right)

*Description:* Merges two OpenMode modifiers into one.

<span id="page-117-1"></span>**8.3.7 operator|= for FileStorage::OpenMode**

*Symbol:* operator|=(OpenMode &left, const OpenMode &right)

*Parameters (in):* left Left OpenMode modifiers.

*Return value:* OpenMode & returns The modified OpenMode.

*Header file:* #include "ara/per/file\_storage.h"

*Scope:* namespace ara::per

*Exception Safety:* not exception safe

*Parameters (in):* left First OpenMode modifiers.

*Return value:* OpenMode returns Merged OpenMode modifiers.

<span id="page-117-3"></span>**[SWS\_PER\_00434] Definition of API function ara::per::operator|=** d

*Syntax:* [OpenMode](#page-116-5) & operator|= [\(OpenMode](#page-116-5) &left, const [OpenMode](#page-116-5) &right);

right Right OpenMode modifiers.

<span id="page-117-9"></span>5

118 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Scope:* namespace ara::per

*Exception Safety:* not exception safe

*Thread Safety:* re-entrant

*Kind:* function

*Kind:* function

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143\)](#page-25-1)*

<span id="page-117-2"></span>**[SWS\_PER\_00144] Definition of API function ara::per::operator|** d

*Syntax:* constexpr [OpenMode](#page-116-5) operator| [\(OpenMode](#page-116-5) left, [OpenMode](#page-116-5) right);

<span id="page-117-8"></span>right Second OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121\)](#page-21-0)*

<span id="page-117-4"></span>0

*Values:*

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121\)](#page-21-0)*

<span id="page-118-4"></span>The file was created by Persistency after installation of the

The file was re-created by Persistency after a corruption was

<span id="page-118-5"></span>The file was last modified by Persistency due to a call to ResetFile

The file was created by Persistency during an update.

application or after ResetPersistency.

kCreatedDuringReset= 3 The file was re-created due to a call to ResetFile or ResetAllFiles.

The file was created by the application.

detected.

<span id="page-118-3"></span>**[SWS\_PER\_00436] Definition of API enum ara::per::FileModificationState** d

*Syntax:* enum class FileModificationState : std::uint32\_t {...};

*Values:* The file was last modified by Persistency during an update.

or ResetAllFiles. 5

119 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

kModifiedDuringUpdate=

kModifiedDuringReset=

<span id="page-118-2"></span>**[SWS\_PER\_00435] Definition of API enum ara::per::FileCreationState** d

*Syntax:* enum class FileCreationState : std::uint32\_t {...};

*Thread Safety:* re-entrant

<span id="page-118-0"></span>**8.3.8 FileCreationState**

*Values:*

*Kind:* enumeration

*Scope:* namespace ara::per *Symbol:* FileCreationState *Underlying type:* std::uint32\_t

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

2

5

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

2

3

<span id="page-118-1"></span>**8.3.9 FileModificationState**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Scope:* namespace ara::per *Symbol:* FileModificationState

kCreatedDuring Installation= 1

kCreatedDuring Recovery= 4

kCreatedDuringUpdate=

kCreatedByApplication=

*Description:* This enumeration describes how and when a file was created.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143\)](#page-25-1)*

*Description:* Merges an OpenMode modifier into this OpenMode.

The file was last modified by Persistency after a corruption was

The file was last modified by the application.

4

detected.

kModifiedDuring Recovery= 4

5

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

*Syntax:* struct FileInfo {...};

*Header file:* #include "ara/per/file\_storage.h"

*Syntax:* std::uint64\_t creationTime;

*Scope:* [struct ara::per::FileInfo](#page-119-5)

*Scope:* namespace ara::per

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122\)](#page-21-2)*

<span id="page-119-1"></span>**8.3.10.1 FileInfo.creationTime**

*Kind:* variable

c*[\(RS\\_PER\\_00004\)](#page-27-1)*

<span id="page-119-4"></span>*Symbol:* creationTime *Type:* std::uint64\_t

<span id="page-119-0"></span>**8.3.10 FileInfo**

*Kind:* struct

<span id="page-119-5"></span>*Symbol:* FileInfo

kModifiedByApplication=

*Description:* This enumeration describes how and when a file was last modified.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143\)](#page-25-1)*

<span id="page-119-2"></span>**[SWS\_PER\_00437] Definition of API class ara::per::FileInfo** d

*Description:* This structure contains additional information on a file returned by GetFileInfo.

<span id="page-119-3"></span>**[SWS\_PER\_00441] Definition of API variable ara::per::FileInfo::creationTime** d

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was created.

<span id="page-120-0"></span>**8.3.10.2 FileInfo.modificationTime**

*Header file:* #include "ara/per/file\_storage.h"

*Header file:* #include "ara/per/file\_storage.h"

*Syntax:* std::uint64\_t accessTime;

*Scope:* [struct ara::per::FileInfo](#page-119-5)

<span id="page-120-2"></span>**8.3.10.4 FileInfo.fileCreationState**

*Header file:* #include "ara/per/file\_storage.h"

*Syntax:* FileCreationState fileCreationState; *Description:* Information on how and by whom the file was created.

<span id="page-120-8"></span>*Scope:* [struct ara::per::FileInfo](#page-119-5) *Symbol:* fileCreationState *Type:* [FileCreationState](#page-118-4)

*Kind:* variable

c*[\(RS\\_PER\\_00004\)](#page-27-1)*

*Syntax:* std::uint64\_t modificationTime;

<span id="page-120-6"></span>*Scope:* [struct ara::per::FileInfo](#page-119-5) *Symbol:* modificationTime *Type:* std::uint64\_t

<span id="page-120-1"></span>**8.3.10.3 FileInfo.accessTime**

*Kind:* variable

<span id="page-120-7"></span>*Symbol:* accessTime *Type:* std::uint64\_t

c*[\(RS\\_PER\\_00004\)](#page-27-1)*

d

*Kind:* variable

c*[\(RS\\_PER\\_00004\)](#page-27-1)*

d

<span id="page-120-3"></span>**[SWS\_PER\_00442] Definition of API variable ara::per::FileInfo::modificationTime**

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last modified.

<span id="page-120-4"></span>**[SWS\_PER\_00443] Definition of API variable ara::per::FileInfo::accessTime** d

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last accessed.

<span id="page-120-5"></span>**[SWS\_PER\_00444] Definition of API variable ara::per::FileInfo::fileCreationState**

<span id="page-121-0"></span>**8.3.10.5 FileInfo.fileModificationState**

*Header file:* #include "ara/per/file\_storage.h"

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

*Syntax:* class FileStorage final {...};

*Scope:* namespace ara::per

<span id="page-121-2"></span>**8.3.11.1 FileStorage::FileStorage**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Syntax:* FileStorage ()=delete;

*Description:* The default constructor for FileStorage shall not be used.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146\)](#page-25-7)*

*Kind:* function

*Symbol:* FileStorage()

<span id="page-121-3"></span>*Symbol:* FileStorage

*Syntax:* FileModificationState fileModificationState; *Description:* Information on how and by whom the file was last modified.

obtained from a call to [ara::per::OpenFileStorage](#page-113-3).

<span id="page-121-5"></span>**[SWS\_PER\_00340] Definition of API class ara::per::FileStorage** d

*Description:* The File Storage contains a set of files identified by their file names.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140,](#page-25-2) [RS\\_AP\\_00146\)](#page-25-7)*

<span id="page-121-7"></span>*Scope:* [struct ara::per::FileInfo](#page-119-5) *Symbol:* fileModificationState *Type:* [FileModificationState](#page-118-5)

*Kind:* variable

c*[\(RS\\_PER\\_00004\)](#page-27-1)*

<span id="page-121-1"></span>**8.3.11 FileStorage Class**

*Kind:* class

**State** d

<span id="page-121-6"></span>**[SWS\_PER\_00445] Definition of API variable ara::per::FileInfo::fileModification**

This section shows the methods available for a [ara::per::FileStorage](#page-121-3) object

<span id="page-121-4"></span>**[SWS\_PER\_00460] Definition of API function ara::per::FileStorage::FileStorage** d

<span id="page-122-3"></span>**[SWS\_PER\_00326] Definition of API function ara::per::FileStorage::FileStorage** d

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-122-4"></span>**[SWS\_PER\_00328] Definition of API function ara::per::FileStorage::FileStorage** d

<span id="page-122-1"></span>**[SWS\_PER\_00327] Definition of API function ara::per::FileStorage::operator=** d

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-122-2"></span>**[SWS\_PER\_00329] Definition of API function ara::per::FileStorage::operator=** d

123 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Kind:* function

*Kind:* function

*[RS\\_AP\\_00145\)](#page-25-3)*

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3) *Symbol:* FileStorage(FileStorage &&fs)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3) *Symbol:* FileStorage(const FileStorage &)

<span id="page-122-0"></span>**8.3.11.2 FileStorage::operator=**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3) *Symbol:* operator=(FileStorage &&fs)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3) *Symbol:* operator=(const FileStorage &)

*Kind:* function

*Kind:* function

*[RS\\_AP\\_00145\)](#page-25-3)*

*Syntax:* FileStorage (FileStorage &&fs)=delete; *Description:* The move constructor for FileStorage shall not be used.

*Syntax:* FileStorage (const FileStorage &)=delete; *Description:* The copy constructor for FileStorage shall not be used.

*Syntax:* [FileStorage](#page-121-3) & operator= [\(FileStorage](#page-121-3) &&fs)=delete; *Description:* The move assignment operator for FileStorage shall not be used.

*Syntax:* [FileStorage](#page-121-3) & operator= (const [FileStorage](#page-121-3) &)=delete; *Description:* The copy assignment operator for FileStorage shall not be used.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

<span id="page-123-0"></span>**8.3.11.3 FileStorage::~FileStorage**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Syntax:* ~FileStorage () noexcept;

*Description:* Destructor for FileStorage.

<span id="page-123-1"></span>**8.3.11.4 FileStorage::GetAllFileNames**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3) *Symbol:* GetAllFileNames()

*Kind:* function

*Symbol:* ~FileStorage()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00145\)](#page-25-3)*

**Names** d

*Errors:*

d

<span id="page-123-3"></span>**[SWS\_PER\_00330] Definition of API function ara::per::FileStorage::~FileStorage**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00134,](#page-23-1)*

<span id="page-123-2"></span>**[SWS\_PER\_00110] Definition of API function ara::per::FileStorage::GetAllFile**

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::String > > GetAllFile

specific error.

integrity is corrupted.

The list of file names is only accurate if no file is added or deleted at the same time.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1)*

124 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-123-4"></span>A Result containing a list of available file names. In case of an error, it contains any of the errors defined below, or a vendor

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

Names () const noexcept;

ara::core::Vector< ara::core::String > >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

*Description:* Returns a list of all currently available file names of this File Storage.

*[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

Failed

Failed

Failed

<span id="page-124-0"></span>**8.3.11.5 FileStorage::DeleteFile**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* DeleteFile(ara::core::StringView fileName)

noexcept;

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

PerErrc::kAuthentication

Access

Failed

Failed

*Description:* Deletes a file from this File Storage.

<span id="page-124-1"></span>**8.3.11.6 FileStorage::FileExists**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* FileExists(ara::core::StringView fileName)

const noexcept;

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[AP\\_00139\)](#page-24-3)*

<span id="page-124-2"></span>**[SWS\_PER\_00111] Definition of API function ara::per::FileStorage::DeleteFile** d

*Syntax:* ara::core::Result< void > DeleteFile (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

<span id="page-124-4"></span>Name of a configured file.

integrity is corrupted.

This operation will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_-](#page-24-3)*

<span id="page-124-3"></span>**[SWS\_PER\_00112] Definition of API function ara::per::FileStorage::FileExists** d

*Syntax:* ara::core::Result< bool > FileExists (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

5

125 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-124-5"></span>Name of a configured file.

defined below, or a vendor specific error.

Returned if the File Storage is configured as read-only.

Returned if stored data cannot be written because the structural

Returned if calculating or checking the MAC of stored data fails.

Returned if the encryption or decryption of stored data fails.

Returned if access to the physical storage fails.

PerErrc::kResourceBusy Returned if the file is open, or if RecoverFile or ResetFile with the same file name is currently being executed.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

couldn't. In case of an error, it contains any of the errors defined

Returned if stored data cannot be read because the structural

Returned if the validity of stored data cannot be ensured.

4 *Return value:* ara::core::Result< bool > A Result containing true if the file could be located or false if it

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

d

*Errors:*

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

Failed

Failed

Failed

*Description:* Checks if a file exists in this File Storage.

anymore.

<span id="page-125-0"></span>**8.3.11.7 FileStorage::RecoverFile**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* RecoverFile(ara::core::StringView fileName)

PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kOutOfStorage

Failed

Space

noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant below, or a vendor specific error.

integrity is corrupted.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-125-1"></span>**[SWS\_PER\_00337] Definition of API function ara::per::FileStorage::RecoverFile**

*Syntax:* ara::core::Result< void > RecoverFile (ara::core::StringView fileName)

<span id="page-125-2"></span>Name of a configured file.

defined below, or a vendor specific error.

PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or ResetFile with the same file name is currently being executed.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

the recovered file.

5

126 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Returned if access to the physical storage fails.

Returned if the encryption or decryption of stored data fails.

Returned if the available physical storage space is insufficient for

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

The result is only accurate if no file is added or deleted at the same time. E.g. when a file is removed in another thread directly after this function returned "true", the result is not valid

Returned if checking the MAC of stored data fails.

Returned if the recovered file would exceed the configured

Returned if calculating or checking the MAC of stored data fails.

maximumAllowedSize of the File Storage.

This method does a best-effort recovery of the file. After recovery, the file might show outdated

4

This method allows to recover a single file when the redundancy checks fail.

It will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-126-1"></span>**[SWS\_PER\_00338] Definition of API function ara::per::FileStorage::ResetFile** d

*Syntax:* ara::core::Result< void > ResetFile (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

the initial file.

5

127 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-126-2"></span>Name of a configured file.

defined below, or a vendor specific error.

PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or RecoverFile with the same file name is currently being executed.

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is restored.

AllowedSize of the File Storage.

Returned if access to the physical storage fails.

Returned if the encryption or decryption of stored data fails.

Returned if the available physical storage space is insufficient for

Returned if the initial file would exceed the configured maximum

Returned if calculating or checking the MAC of stored data fails.

Returned if no intitial value was configured for this file.

PerErrc::kQuota Exceeded

Failed

*Description:* Recovers a file of this File Storage.

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* ResetFile(ara::core::StringView fileName)

noexcept;

PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kInitValueNot

PerErrc::kOutOfStorage

PerErrc::kAuthentication

PerErrc::kQuota Exceeded

Failed

Available

Space

Failed

<span id="page-126-0"></span>**8.3.11.8 FileStorage::ResetFile**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

PerErrc::kAuthentication

or initial content, or might be lost.

4

when neither design nor deployment define an initial content for the file.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-127-1"></span>**[SWS\_PER\_00407] Definition of API function ara::per::FileStorage::GetCurrent**

(ara::core::StringView fileName) const noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

specific error.

integrity is corrupted.

*Description:* Returns the space in bytes currently occupied by the content of a file of this File Storage.

*[RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

c*[\(RS\\_PER\\_00017,](#page-30-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1)*

128 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

operation on the file takes place at the same time.

<span id="page-127-2"></span>Name of a configured file.

A Result containing the occupied space in bytes. In case of an error, it contains any of the errors defined below, or a vendor

Returned if stored data cannot be read because the structural

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The returned size might be inaccurate if any of the instances of a file is invalid or if another

ResetFile allows to reset a single file to its initial content. If the file is currently not available in the File Storage, it is re-created. Afterwards, the file will appear in both cases as if it was newly

It will fail with kResourceBusy when the file is currently open, and with kInitValueNotAvailable

*Description:* Resets a file of this File Storage to its initial content.

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

**FileSize** d

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-127-0"></span>**8.3.11.9 FileStorage::GetCurrentFileSize**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* GetCurrentFileSize(ara::core::StringView fileName)

std::uint64\_t >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

Failed

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentFileSize

installed from the current manifest.

<span id="page-128-0"></span>**8.3.11.10 FileStorage::GetFileInfo**

*Return value:* ara::core::Result< File

Info >

Failed

<span id="page-128-1"></span>**8.3.11.11 FileStorage::OpenFileReadWrite**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName)

UniqueHandle< Read WriteAccessor > >

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

*Symbol:* GetFileInfo(ara::core::StringView fileName)

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kEncryption

*Description:* Returns additional information on a file of this File Storage.

accurate if the file is currently not open.

Name) const noexcept;

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

**ReadWrite** d

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

<span id="page-128-3"></span>**[SWS\_PER\_00438] Definition of API function ara::per::FileStorage::GetFileInfo** d

*Syntax:* ara::core::Result< [FileInfo](#page-119-5) > GetFileInfo (ara::core::StringView file

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

<span id="page-128-5"></span>Name of a configured file.

integrity is corrupted.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1)*

<span id="page-128-2"></span>**[SWS\_PER\_00375] Definition of API function ara::per::FileStorage::OpenFile**

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadWriteAccessor](#page-148-2) > > OpenFileRead Write (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

error.

5

129 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-128-4"></span>Name of a configured file.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

*[RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

A Result containing a FileInfo struct. In case of an error, it contains any of the errors defined below, or a vendor specific error.

Returned if stored data cannot be read because the structural

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The returned FileInfo struct contains information about the times when the file was created, last modified, and last accessed, and about how and by whom the file was created and last modified. The modificationTime, accessTime, and fileModificationState returned in the FileInfo are only

4

new file.

integrity is corrupted.

Returned if the File Storage is configured as read-only.

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the available physical storage space is insufficient for a

<span id="page-129-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if access to the physical storage fails.

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is created.

The file is opened with the seek position set to the beginning (corresponding to kAtThe

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-129-0"></span>**[SWS\_PER\_00113] Definition of API function ara::per::FileStorage::OpenFile**

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadWriteAccessor](#page-148-2) > > OpenFileRead

error.

5

130 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Errors:* Returned if the File Storage is configured as read-only.

<span id="page-129-2"></span>mode Mode with which the file shall be opened.

Write (ara::core::StringView fileName, [OpenMode](#page-116-5) mode) noexcept; fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Returned if checking the MAC of stored data fails.

*Thread Safety:* re-entrant

*Errors:*

**ReadWrite** d

*Parameters (in):*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

*Description:* Opens a file of this File Storage for reading and writing.

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

UniqueHandle< Read WriteAccessor > >

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

Access

If the file does not exist, it is created.

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode)

Access

Failed

Failed

Space

Failed

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

Beginning).

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the available physical storage space is insufficient for a

Returned if the passed mode contains an invalid combination of

Returned if the validity of stored data cannot be ensured.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is created.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

Write (ara::core::StringView fileName, [OpenMode](#page-116-5) mode, ara::core::Span<

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the File Storage is configured as read-only.

Returned if stored data cannot be read because the structural

Returned if access to the physical storage fails.

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Returned if checking the MAC of stored data fails.

4

new file.

modes.

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-130-0"></span>**[SWS\_PER\_00429] Definition of API function ara::per::FileStorage::OpenFile**

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

ara::core::Byte > buffer) noexcept;

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadWriteAccessor](#page-148-2) > > OpenFileRead

mode Mode with which the file shall be opened.

error.

buffer Memory to be used for block-wise reading/writing.

integrity is corrupted.

5

131 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Description:* Opens a file of this File Storage for reading and writing with a defined mode.

If the file does not exist, it is created.

the beginning (corresponding to kAtTheBeginning).

integrity is corrupted.

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kInvalidOpen

PerErrc::kAuthentication

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

<span id="page-130-1"></span>ara::core::Byte > buffer)

UniqueHandle< Read WriteAccessor > >

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

Access

Failed

Failed

Space

Mode

Failed

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

**ReadWrite** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

Returned if the validity of stored data cannot be ensured.

ResetFile with the same file name is currently being executed.

Returned if the available physical storage space is insufficient for a

Returned if the passed mode contains an invalid combination of

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is created.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadWriteAccessor to implement block-wise reading

Returned if checking the MAC of stored data fails.

4

new file.

modes.

*Description:* Opens a file of this File Storage for reading and writing with a user provided buffer.

the beginning (corresponding to kAtTheBeginning).

If the file does not exist, it is created.

and writing to speed up multiple small accesses to the file.

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-131-1"></span>**[SWS\_PER\_00376] Definition of API function ara::per::FileStorage::OpenFile**

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadAccessor](#page-137-2) > > OpenFileReadOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

error.

*Errors:* Returned if access to the physical storage fails.

<span id="page-131-2"></span>Name of a configured file.

integrity is corrupted.

5

132 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if stored data cannot be read because the structural

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kInvalidOpen

PerErrc::kAuthentication

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName)

UniqueHandle< Read Accessor > >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

<span id="page-131-0"></span>**8.3.11.12 FileStorage::OpenFileReadOnly**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

**ReadOnly** d

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

Failed

Failed

Space

Mode

Failed

Returned if the validity of stored data cannot be ensured.

ResetFile with the same file name is currently being executed.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The file is opened with the seek position set to the beginning (corresponding to kAtThe

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-132-0"></span>**[SWS\_PER\_00114] Definition of API function ara::per::FileStorage::OpenFile**

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadAccessor](#page-137-2) > > OpenFileReadOnly

(ara::core::StringView fileName, [OpenMode](#page-116-5) mode) noexcept;

integrity is corrupted.

mode Mode with which the file shall be opened.

error.

modes.

5

133 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

<span id="page-132-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the passed mode contains an invalid combination of

Returned if the validity of stored data cannot be ensured.

4

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

UniqueHandle< Read Accessor > >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kInvalidOpen

PerErrc::kAuthentication

Failed

Failed

Mode

Failed

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode)

Failed

Failed

Failed

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

**ReadOnly** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Opens a file of this File Storage for reading.

Beginning).

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-133-0"></span>**[SWS\_PER\_00430] Definition of API function ara::per::FileStorage::OpenFile**

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadAccessor](#page-137-2) > > OpenFileReadOnly

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise reading.

integrity is corrupted.

error.

modes.

The file will be closed when the returned UniqueHandle goes out of scope.

134 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

ara::core::Byte > buffer) noexcept;

(ara::core::StringView fileName, [OpenMode](#page-116-5) mode, ara::core::Span<

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadAccessor to implement block-wise reading to speed

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the passed mode contains an invalid combination of

Returned if the validity of stored data cannot be ensured.

The file will be closed when the returned UniqueHandle goes out of scope.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

*Description:* Opens a file of this File Storage for reading with a defined mode.

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

<span id="page-133-1"></span>ara::core::Byte > buffer)

UniqueHandle< Read Accessor > >

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kInvalidOpen

PerErrc::kAuthentication

*Description:* Opens a file of this File Storage for reading with a user provided buffer.

up multiple small accesses to the file.

the beginning (corresponding to kAtTheBeginning).

Failed

Failed

Mode

Failed

**ReadOnly** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

the beginning (corresponding to kAtTheBeginning).

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

<span id="page-134-2"></span>**[SWS\_PER\_00377] Definition of API function ara::per::FileStorage::OpenFile**

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadWriteAccessor](#page-148-2) > > OpenFileWrite Only (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

error.

<span id="page-134-1"></span>Name of a configured file.

integrity is corrupted.

new file.

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

135 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The file is truncated (corresponding to kTruncate).

If the file does not exist, it is created.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the File Storage is configured as read-only.

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the available physical storage space is insufficient for a

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is created.

Returned if checking the MAC of stored data fails.

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName)

UniqueHandle< Read WriteAccessor > >

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kAuthentication

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

Access

Failed

Failed

Space

Failed

*Description:* Opens a file of this File Storage for writing.

<span id="page-134-0"></span>**8.3.11.13 FileStorage::OpenFileWriteOnly**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

**WriteOnly** d

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-135-0"></span>**[SWS\_PER\_00115] Definition of API function ara::per::FileStorage::OpenFile**

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadWriteAccessor](#page-148-2) > > OpenFileWrite

error.

mode Mode with which the file shall be opened.

integrity is corrupted.

new file.

modes.

Only (ara::core::StringView fileName, [OpenMode](#page-116-5) mode) noexcept; fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

> <span id="page-135-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the File Storage is configured as read-only.

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the available physical storage space is insufficient for a

Returned if the passed mode contains an invalid combination of

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is created.

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

136 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Returned if checking the MAC of stored data fails.

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode)

UniqueHandle< Read WriteAccessor > >

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kInvalidOpen

PerErrc::kAuthentication

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

*Description:* Opens a file of this File Storage for writing with a defined mode.

If the file does not exist, it is created.

Access

Failed

Failed

Space

Mode

Failed

Truncate).

**WriteOnly** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

<span id="page-136-0"></span>**[SWS\_PER\_00431] Definition of API function ara::per::FileStorage::OpenFile**

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

ara::core::Byte > buffer) noexcept;

*Syntax:* ara::core::Result< [UniqueHandle<](#page-85-5) [ReadWriteAccessor](#page-148-2) > > OpenFileWrite

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise writing.

integrity is corrupted.

new file.

modes.

error.

Only (ara::core::StringView fileName, [OpenMode](#page-116-5) mode, ara::core::Span<

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

> A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the File Storage is configured as read-only.

Returned if stored data cannot be read because the structural

ResetFile with the same file name is currently being executed.

Returned if the available physical storage space is insufficient for a

Returned if the passed mode contains an invalid combination of

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile, RecoverFile, or

PerErrc::kTooManyFiles Returned if the number of files would get larger than the configured maxNumberOfFiles when the file is created.

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_-](#page-20-0) [00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-0)*

137 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The provided buffer will be used by the ReadWriteAccessor to implement block-wise writing to

Returned if checking the MAC of stored data fails.

**WriteOnly** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-121-3)

<span id="page-136-1"></span>ara::core::Byte > buffer)

UniqueHandle< Read WriteAccessor > >

PerErrc::kIllegalWrite

PerErrc::kPhysical StorageFailure

PerErrc::kIntegrity Corrupted

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kOutOfStorage

PerErrc::kInvalidOpen

PerErrc::kAuthentication

*[00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139,](#page-24-3) [RS\\_AP\\_00144\)](#page-25-5)*

*Description:* Opens a file of this File Storage for writing with a user provided buffer.

speed up multiple small accesses to the file. If the file does not exist, it is created.

Access

Failed

Failed

Space

Mode

Failed

Truncate).

<span id="page-137-0"></span>**8.3.12 Origin**

*Values:*

*Kind:* enumeration

<span id="page-137-1"></span>**8.3.13 ReadAccessor Class**

[age::OpenFileReadWrite](#page-128-4).

*Scope:* namespace ara::per *Symbol:* ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

*Syntax:* class ReadAccessor {...}; *Description:* ReadAccessor is used to read file data.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00146\)](#page-25-7)*

*Kind:* class

*Symbol:* Origin *Underlying type:* std::uint32\_t

*Scope:* namespace ara::per

*Header file:* #include "ara/per/read\_accessor.h" *Forwarding header file:* #include "ara/per/per\_fwd.h"

<span id="page-137-3"></span>**[SWS\_PER\_00146] Definition of API enum ara::per::Origin** d

*Syntax:* enum class Origin : std::uint32\_t {...};

*Description:* Specification of origin used in MovePosition.

<span id="page-137-5"></span>kBeginning= 0 Seek from the beginning of the file. kCurrent= 1 Seek from the current position.

This section shows the methods available for a [ara::per::ReadAccessor](#page-137-2) object obtained from a call to [ara::per::FileStorage::OpenFileReadOnly](#page-131-2), and for the inheriting [ara::per::ReadWriteAccessor](#page-148-2) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-134-1) or [ara::per::FileStor-](#page-128-4)

> <span id="page-137-2"></span>It provides binary and text mode methods for checking or getting the current byte/character (PeekByte/PeekChar, GetByte/GetChar) methods for reading a section of a binary/text file (Read Binary/ReadText), a method to read a line of text (ReadLine), and methods for checking and setting the current position in the file (GetPosition, SetPosition, MovePosition, IsEof) and for

kEnd= 2 Seek from the end of the file.

c*[\(RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143\)](#page-25-1)*

<span id="page-137-4"></span>**[SWS\_PER\_00342] Definition of API class ara::per::ReadAccessor** d

checking the current size of the file (GetSize).

<span id="page-138-0"></span>**8.3.13.1 ReadAccessor::ReadAccessor**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Syntax:* ReadAccessor ()=delete;

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* ReadAccessor(ReadAccessor &&ra)

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Symbol:* ReadAccessor(const ReadAccessor &)

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

*Syntax:* ReadAccessor (const ReadAccessor &)=delete; *Description:* The copy constructor for ReadAccessor shall not be used.

*Description:* The default constructor for ReadAccessor shall not be used.

*Syntax:* ReadAccessor (ReadAccessor &&ra)=delete; *Description:* The move constructor for ReadAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146\)](#page-25-7)*

**cessor** d

**cessor** d

*[RS\\_AP\\_00145\)](#page-25-3)*

**cessor** d

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* ReadAccessor()

<span id="page-138-3"></span>**[SWS\_PER\_00461] Definition of API function ara::per::ReadAccessor::ReadAc-**

<span id="page-138-1"></span>**[SWS\_PER\_00413] Definition of API function ara::per::ReadAccessor::ReadAc-**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-138-2"></span>**[SWS\_PER\_00415] Definition of API function ara::per::ReadAccessor::ReadAc-**

<span id="page-139-0"></span>**8.3.13.2 ReadAccessor::operator=**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* operator=(ReadAccessor &&ra)

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* operator=(const ReadAccessor &)

<span id="page-139-1"></span>**8.3.13.3 ReadAccessor::~ReadAccessor**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Syntax:* ~ReadAccessor () noexcept;

*Description:* Destructor for ReadAccessor.

*Kind:* function

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00145\)](#page-25-3)*

*Symbol:* ~ReadAccessor()

*[RS\\_AP\\_00145\)](#page-25-3)*

d

d

**cessor** d

<span id="page-139-2"></span>**[SWS\_PER\_00414] Definition of API function ara::per::ReadAccessor::operator=**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-139-3"></span>**[SWS\_PER\_00416] Definition of API function ara::per::ReadAccessor::operator=**

<span id="page-139-4"></span>**[SWS\_PER\_00417] Definition of API function ara::per::ReadAccessor::~ReadAc-**

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00134,](#page-23-1)*

140 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* [ReadAccessor](#page-137-2) & operator= [\(ReadAccessor](#page-137-2) &&ra)=delete; *Description:* The move assignment operator for ReadAccessor shall not be used.

*Syntax:* [ReadAccessor](#page-137-2) & operator= (const [ReadAccessor](#page-137-2) &)=delete; *Description:* The copy assignment operator for ReadAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145\)](#page-25-3)*

<span id="page-140-0"></span>**8.3.13.4 ReadAccessor::PeekChar**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

> PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

*Description:* Returns the character at the current position of the file.

The current position is not changed.

Failed

Failed

Failed

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Kind:* function

*Symbol:* PeekByte()

*Exception Safety:* noexcept *Thread Safety:* no

*Return value:* ara::core::Result<

<span id="page-140-1"></span>**8.3.13.5 ReadAccessor::PeekByte**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

<span id="page-140-5"></span>ara::core::Byte >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

Failed

*Kind:* function

*Symbol:* PeekChar()

*Exception Safety:* noexcept *Thread Safety:* no

d

*Errors:*

d

<span id="page-140-2"></span>**[SWS\_PER\_00167] Definition of API function ara::per::ReadAccessor::PeekChar**

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error, it contains any

empty.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-140-3"></span>**[SWS\_PER\_00418] Definition of API function ara::per::ReadAccessor::PeekByte**

*Syntax:* ara::core::Result< ara::core::Byte > PeekByte () const noexcept;

5

141 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Errors:* Returned if access to the physical storage fails.

<span id="page-140-4"></span>of the errors defined below, or a vendor specific error.

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

A Result containing a byte. In case of an error, it contains any of

the errors defined below, or a vendor specific error.

Returned if the validity of stored data cannot be ensured.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

*Syntax:* ara::core::Result< char > PeekChar () const noexcept;

4

empty.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-141-1"></span>**[SWS\_PER\_00168] Definition of API function ara::per::ReadAccessor::GetChar** d

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error, it contains any

empty.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132,](#page-23-0)*

142 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Description:* Returns the character at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

<span id="page-141-2"></span>of the errors defined below, or a vendor specific error.

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

PerErrc::kEncryption

PerErrc::kAuthentication

The current position is not changed.

*Syntax:* ara::core::Result< char > GetChar () noexcept;

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Description:* Returns the byte at the current position of the file.

Failed

Failed

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Kind:* function

*Symbol:* GetChar()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

<span id="page-141-0"></span>**8.3.13.6 ReadAccessor::GetChar**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

A Result containing a byte. In case of an error, it contains any of

the errors defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

A Result containing a String. In case of an error, it contains any of

the errors defined below, or a vendor specific error.

Returned if the validity of stored data cannot be ensured.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

Returned if the validity of stored data cannot be ensured.

<span id="page-142-0"></span>**8.3.13.7 ReadAccessor::GetByte**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

<span id="page-142-5"></span>ara::core::Byte >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

*[RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Kind:* function

*Symbol:* ReadText()

*Exception Safety:* noexcept *Thread Safety:* no

*Return value:* ara::core::Result<

<span id="page-142-1"></span>**8.3.13.8 ReadAccessor::ReadText**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

<span id="page-142-4"></span>ara::core::String >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

Failed

*Kind:* function

*Symbol:* GetByte()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

d

*Return value:* ara::core::Result<

<span id="page-142-2"></span>**[SWS\_PER\_00419] Definition of API function ara::per::ReadAccessor::GetByte** d

empty.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132,](#page-23-0)*

<span id="page-142-3"></span>**[SWS\_PER\_00420] Definition of API function ara::per::ReadAccessor::ReadText**

5

143 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* ara::core::Result< ara::core::String > ReadText () noexcept;

*Errors:* Returned if access to the physical storage fails.

*Description:* Returns the byte at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

*Syntax:* ara::core::Result< ara::core::Byte > GetByte () noexcept;

4

empty.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-143-0"></span>**[SWS\_PER\_00165] Definition of API function ara::per::ReadAccessor::ReadText**

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00136,](#page-24-0) [RS\\_AP\\_00139\)](#page-24-3)*

*Syntax:* ara::core::Result< ara::core::String > ReadText (std::uint64\_t n)

empty.

requested number, and the current position is set to the end of the file.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

144 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00136,](#page-24-0) [RS\\_AP\\_00139\)](#page-24-3)*

*Description:* Reads a number of characters into a String, starting from the current position.

The current position is advanced accordingly.

In case of an error, the current position is not changed.

*Description:* Reads all remaining characters into a String, starting from the current position.

position is in the middle of a code point. The current position is set to the end of the file. In case of an error, the current position is not changed.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

<span id="page-143-1"></span>A Result containing a String. In case of an error, it contains any of

the errors defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

The returned string may start and/or end with incomplete Unicode code points in case the current read position and/or the last read character (code unit) is in the middle of a code point.

If the end of the file is reached, the number of returned characters can be less than the

Returned if the validity of stored data cannot be ensured.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

The returned string may start with an incomplete Unicode code point in case the current read

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* ReadText(std::uint64\_t n)

<span id="page-143-2"></span>noexcept;

ara::core::String >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

*Parameters (in):* n Number of characters to read.

d

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* no

A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or a vendor specific error.

<span id="page-144-4"></span>A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or a vendor specific error.

Returned if the validity of stored data cannot be ensured.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

Returned if the validity of stored data cannot be ensured.

<span id="page-144-0"></span>**8.3.13.9 ReadAccessor::ReadBinary**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

<span id="page-144-3"></span>() noexcept;

ara::core::Vector< ara::core::Byte > >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-144-5"></span>(std::uint64\_t n) noexcept;

*Errors:* Returned if access to the physical storage fails.

*Parameters (in):* n Number of bytes to read.

ara::core::Vector< ara::core::Byte > >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

Failed

Failed

Failed

Failed

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* ReadBinary(std::uint64\_t n)

*Kind:* function

*Symbol:* ReadBinary()

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* no

*Return value:* ara::core::Result<

**nary** d

*Errors:*

**nary** d

<span id="page-144-1"></span>**[SWS\_PER\_00421] Definition of API function ara::per::ReadAccessor::ReadBi-**

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::Byte > > ReadBinary

empty.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-144-2"></span>**[SWS\_PER\_00422] Definition of API function ara::per::ReadAccessor::ReadBi-**

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::Byte > > ReadBinary

5

145 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Description:* Reads all remaining bytes into a Vector of Byte, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

4

empty.

*Description:* Reads a number of bytes into a Vector of Byte, starting from the current position. The current position is advanced accordingly.

> number, and the current position is set to the end of the file. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-145-1"></span>**[SWS\_PER\_00119] Definition of API function ara::per::ReadAccessor::ReadLine**

*Syntax:* ara::core::Result< ara::core::String > ReadLine (char delimiter='\n')

empty.

5

146 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

<span id="page-145-2"></span>A Result containing a String. In case of an error, it contains any of

the errors defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the decryption of stored data fails.

Returned if checking the MAC of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

Returned if the validity of stored data cannot be ensured.

PerErrc::kIsEof Returned if the current position is at the end of the file or if the file is

If the end of the file is reached, the number of returned bytes can be less than the requested

PerErrc::kEncryption

PerErrc::kAuthentication

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Parameters (in):* delimiter The character that is used as delimiter.

Failed

Failed

<span id="page-145-0"></span>**8.3.13.10 ReadAccessor::ReadLine**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* ReadLine(char delimiter='\n')

noexcept;

ara::core::String >

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept *Thread Safety:* no

d

*Errors:*

4 *Description:* Reads a complete line of characters into a String, advancing the current position accordingly.

omitted. The delimiter itself is not included in the returned String.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00136,](#page-24-0) [RS\\_-](#page-24-3)*

<span id="page-146-3"></span>**[SWS\_PER\_00424] Definition of API function ara::per::ReadAccessor::GetSize** d

c*[\(RS\\_PER\\_00017,](#page-30-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1)*

<span id="page-146-2"></span>**[SWS\_PER\_00162] Definition of API function ara::per::ReadAccessor::GetPosi-**

*Return value:* std::uint64\_t The current position in the file in bytes from the beginning of the file.

147 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

In case of an error, the current position is not changed.

position is in the middle of a code point.

set to the end of the file.

<span id="page-146-0"></span>**8.3.13.11 ReadAccessor::GetSize**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Description:* Returns the current size of a file in bytes.

*[RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132\)](#page-23-0)*

<span id="page-146-1"></span>**8.3.13.12 ReadAccessor::GetPosition**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Syntax:* std::uint64\_t GetPosition () const noexcept;

*Description:* Returns the current position relative to the beginning of the file.

<span id="page-146-4"></span>The returned position may be at the end of the file.

*Syntax:* std::uint64\_t GetSize () const noexcept;

*Return value:* std::uint64\_t The current size of the file in bytes.

*Kind:* function

<span id="page-146-5"></span>*Symbol:* GetSize()

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Symbol:* GetPosition()

*Exception Safety:* noexcept *Thread Safety:* no

*[AP\\_00139\)](#page-24-3)*

**tion** d

The end of the line is demarcated by the delimiter, or by "\\n" (ASCII 0x0a) if that parameter is

If the end of the file is reached, the remaining characters are returned and the current position is

Only Unicode code points with one character (code unit) can be used as delimiters. The returned string may start with an incomplete Unicode code point in case the current read

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00132\)](#page-23-0)*

<span id="page-147-2"></span>**[SWS\_PER\_00163] Definition of API function ara::per::ReadAccessor::SetPosi-**

*Syntax:* ara::core::Result< void > SetPosition (std::uint64\_t position)

*Errors:* PerErrc::kInvalidPosition Returned if the given position is beyond the end of the file.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-147-3"></span>**[SWS\_PER\_00164] Definition of API function ara::per::ReadAccessor::MovePo-**

offset Offset in bytes relative to 'origin'. Can be positive in case of k

position to the end of the file.

below, or a vendor specific error.

5

148 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-147-5"></span>Beginning and kCurrent and negative in case of kCurrent and k End. In case of kCurrent, an offset of zero will not change the current position. In case of kEnd, an offset of zero will set the

A Result containing the new position in bytes from the beginning of the file. In case of an error, it contains any of the errors defined

*Syntax:* ara::core::Result< std::uint64\_t > MovePosition [\(Origin](#page-137-5) origin,

std::int64\_t offset) noexcept; *Parameters (in):* origin Starting point from which to move 'offset' bytes.

In case of an error, the current position is not changed.

*Parameters (in):* position Current position in the file in bytes from the beginning of the file. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

<span id="page-147-4"></span>defined below, or a vendor specific error.

<span id="page-147-0"></span>**8.3.13.13 ReadAccessor::SetPosition**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2) *Symbol:* SetPosition(std::uint64\_t position)

noexcept;

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-147-1"></span>**8.3.13.14 ReadAccessor::MovePosition**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Symbol:* MovePosition(Origin origin, std::int64\_t offset)

std::uint64\_t >

*Description:* Sets the current position relative to the beginning of the file.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* noexcept

**tion** d

**sition** d

4

*Errors:* PerErrc::kInvalidPosition Returned if the resulting position is lower than zero or beyond the end of the file.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-148-3"></span>**[SWS\_PER\_00107] Definition of API function ara::per::ReadAccessor::IsEof** d

*Return value:* bool True if the current position is at the end of the file, false otherwise.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_-](#page-23-0)*

This section shows the methods available for a [ara::per::ReadWriteAccessor](#page-148-2) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-134-1)

<span id="page-148-2"></span>5

149 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-148-4"></span>**[SWS\_PER\_00343] Definition of API class ara::per::ReadWriteAccessor** d

*Syntax:* class ReadWriteAccessor : public ReadAccessor {...};

In case of an error, the current position is not changed.

*Description:* Moves the current position in the file relative to the Origin.

*[RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-137-2)

*Syntax:* bool IsEof () const noexcept;

*Description:* Checks if the current position is at end of file.

or [ara::per::FileStorage::OpenFileReadWrite](#page-128-4).

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Forwarding header file:* #include "ara/per/per\_fwd.h"

*Scope:* namespace ara::per *Symbol:* ReadWriteAccessor *Base class:* ReadAccessor

<span id="page-148-0"></span>**8.3.13.15 ReadAccessor::IsEof**

*Kind:* function

<span id="page-148-5"></span>*Symbol:* IsEof()

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* class

<span id="page-148-1"></span>**8.3.14 ReadWriteAccessor Class**

*[00132\)](#page-23-0)*

*Thread Safety:* no

4

flush the buffer of the operating system to the physical storage.

<span id="page-149-4"></span>**[SWS\_PER\_00462] Definition of API function ara::per::ReadWriteAcces-**

<span id="page-149-3"></span>**[SWS\_PER\_00122] Definition of API function ara::per::ReadWriteAccessor::Sync**

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

the changed file.

5

150 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

AllowedSize of the File Storage.

<span id="page-149-2"></span>defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the encryption of stored data fails.

Returned if calculating the MAC of stored data fails.

Returned if the available physical storage space is insufficient for

Returned if the changed file would exceed the configured maximum

It provides the WriteBinary and WriteText methods featuring a Result for controlled, unformatted writing, and the operator<< method for simple formatted writing. It also provides SyncToFile() to

*Description:* ReadWriteAccessor is used to read and write file data.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00146\)](#page-25-7)*

<span id="page-149-0"></span>**8.3.14.1 ReadWriteAccessor::ReadWriteAccessor**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-148-2)

*Syntax:* ReadWriteAccessor ()=delete;

<span id="page-149-1"></span>**8.3.14.2 ReadWriteAccessor::SyncToFile**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-148-2)

> PerErrc::kPhysical StorageFailure

PerErrc::kEncryption

PerErrc::kQuota Exceeded

PerErrc::kOutOfStorage

PerErrc::kAuthentication

Failed

Space

Failed

*Description:* The default constructor for ReadWriteAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146\)](#page-25-7)*

*Syntax:* ara::core::Result< void > SyncToFile () noexcept;

**sor::ReadWriteAccessor** d

*Kind:* function

*Kind:* function

*Symbol:* SyncToFile()

*Exception Safety:* noexcept *Thread Safety:* no

**ToFile** d

*Errors:*

*Symbol:* ReadWriteAccessor()

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00128,](#page-22-0)*

<span id="page-150-3"></span>**[SWS\_PER\_00428] Definition of API function ara::per::ReadWriteAccessor::Set**

*Syntax:* ara::core::Result< void > SetFileSize (std::uint64\_t size) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

*Description:* Reduces the size of the file to 'size', effectively removing the current content of the file beyond

the file otherwise. If 'size' is 0, the current file position will also be set to 0.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00128,](#page-22-0)*

<span id="page-150-2"></span>**[SWS\_PER\_00166] Definition of API function ara::per::ReadWriteAcces-**

5

151 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

<span id="page-150-4"></span>defined below, or a vendor specific error.

PerErrc::kInvalidSize Returned if the new size is larger than the current size.

The current file position is unchanged if it is lower than 'size', or set to the last valid position in

Returned if access to the physical storage fails.

Returned if the validity of stored data cannot be ensured.

Returned if the encryption or decryption of stored data fails.

Returned if calculating or checking the MAC of stored data fails.

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Description:* Flushes the current file content to the physical storage.

<span id="page-150-0"></span>**8.3.14.3 ReadWriteAccessor::SetFileSize**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-148-2) *Symbol:* SetFileSize(std::uint64\_t size)

*Parameters (in):* size New size of the file.

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kAuthentication

Failed

Failed

Failed

<span id="page-150-1"></span>**8.3.14.4 ReadWriteAccessor::WriteText**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-148-2)

this size.

**FileSize** d

*Errors:*

**sor::WriteText** d

*Kind:* function

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-151-2"></span>4

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

the changed file.

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-151-1"></span>**[SWS\_PER\_00423] Definition of API function ara::per::ReadWriteAcces-**

<span id="page-151-3"></span>5

152 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* ara::core::Result< void > WriteBinary (ara::core::Span< const

*Parameters (in):* b A Span of Byte containing the bytes to be written.

ara::core::Byte > b) noexcept;

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00136,](#page-24-0) [RS\\_AP\\_00139\)](#page-24-3)*

AllowedSize of the File Storage.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

• kEncryptionFailed: The content of the file and the current position will have been updated, but

The expected state of the file for each supported error can be expected to be as follows: • kPhysicalStorageFailure: The state of the file is unknown. It could have been entirely

could not be persisted. The persisted file will reflect an older version of the file. • kOutOfStorageSpace: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at

defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the validity of stored data cannot be ensured.

Returned if the encryption or decryption of stored data fails.

Returned if the available physical storage space is insufficient for

Returned if the changed file would exceed the configured maximum

Returned if calculating or checking the MAC of stored data fails.

*Syntax:* ara::core::Result< void > WriteText (ara::core::StringView s)

*Parameters (in):* s A StringView containing the characters to be written.

*Symbol:* WriteText(ara::core::StringView s)

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

noexcept;

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kQuota Exceeded

*Description:* Writes the content of a StringView to the file.

not have changed.

destroyed.

<span id="page-151-0"></span>**8.3.14.5 ReadWriteAccessor::WriteBinary**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-148-2)

*Symbol:* WriteBinary(ara::core::Span< const ara::core::Byte > b)

**sor::WriteBinary** d

*Kind:* function

the end of the file.

PerErrc::kOutOfStorage

PerErrc::kAuthentication

Failed

Failed

Space

Failed

4 *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

the changed file.

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

<span id="page-152-1"></span>**[SWS\_PER\_00125] Definition of API function ara::per::ReadWriteAcces-**

*Syntax:* [ReadWriteAccessor](#page-148-2) & operator<< (ara::core::StringView s) noexcept; *Parameters (in):* s The StringView containing the characters to be written.

<span id="page-152-2"></span>5

153 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

AllowedSize of the File Storage.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

• kEncryptionFailed: The content of the file and the current position will have been updated, but

The expected state of the file for each supported error can be expected to be as follows: • kPhysicalStorageFailure: The state of the file is unknown. It could have been entirely

could not be persisted. The persisted file will reflect an older version of the file. • kOutOfStorageSpace: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

PerErrc::kPhysical StorageFailure

PerErrc::kValidation

PerErrc::kEncryption

PerErrc::kQuota Exceeded

*Description:* Writes the content of a Span of Byte to the file.

not have changed.

destroyed.

<span id="page-152-0"></span>**8.3.14.6 ReadWriteAccessor::operator<<**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-148-2) *Symbol:* operator<<(ara::core::StringView s)

**sor::operator<<** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

the end of the file.

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132,](#page-23-0) [RS\\_AP\\_00135,](#page-24-1) [RS\\_AP\\_00139\)](#page-24-3)*

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

PerErrc::kOutOfStorage

PerErrc::kAuthentication

Failed

Failed

Space

Failed

defined below, or a vendor specific error.

Returned if access to the physical storage fails.

Returned if the validity of stored data cannot be ensured.

Returned if the encryption or decryption of stored data fails.

Returned if the available physical storage space is insufficient for

Returned if the changed file would exceed the configured maximum

Returned if calculating or checking the MAC of stored data fails.

4

c*[\(RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0)*

154 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

This operator is just a comfort feature for non-safety critical applications. If an error occurs

*Description:* Writes the content of a StringView to the file.

*[RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00132\)](#page-23-0)*

during this operation, it is silently ignored.

<span id="page-154-0"></span>**9 Service Interfaces**

The [Persistency](#page-10-1) does not provide any service interfaces via ara::com.

<span id="page-155-0"></span>**A Mentioned Class Tables**

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

internalBehavior AdaptiveSwcInternal Behavior

*Class ApplicationDataType* (abstract)

Types only.

*Class AutosarDataType* (abstract)

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Referrable*, *PackageableElement*, *[Referrable](#page-174-3)*

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-155-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Note* This meta-class represents the ability to support the formal modeling of application software on the

**Tags:** atp.recommendedPackage=AdaptiveApplicationSwComponentTypes *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

**Tags:**

<span id="page-155-2"></span>**Table A.1: AdaptiveApplicationSwComponentType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-155-3)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*

<span id="page-155-3"></span>**Table A.2: ApplicationDataType**

5

156 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-160-2)*, *Multilanguage*

<span id="page-155-1"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalBehavior.shortName, internal

AdaptiveApplicationSwComponentType for the AUTOSAR

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*, *SwComponentType*

4

[SwDataDefProps](#page-177-0) 0..1 aggr The properties of this AutosarDataType.

<span id="page-156-3"></span>**Table A.3: AutosarDataType**

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

**Table A.4: BaseType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

5

157 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

container in bits.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

*Note* This abstract meta-class represents the ability to specify a platform dependent base type. *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

*Class AutosarDataType* (abstract)

*Class BaseType* (abstract)

*Subclasses* SwBaseType *Aggregated by* ARPackage.element

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by [BaseType](#page-156-3)*[.baseTypeDefinition](#page-156-1)

String

BaseTypeEncoding

*Element*, *[Referrable](#page-174-3)*

*Attribute Type Mult. Kind Note*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

<span id="page-156-0"></span>swDataDef Props

<span id="page-156-1"></span>baseType Definition

<span id="page-156-2"></span>baseType Encoding

*Attribute Type Mult. Kind Note*

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

0..1 ref This reference shall be defined to define a type reference

**Tags:** vh.latestBindingTime=preCompileTime

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

BaseType with shortName: "MyUnsignedInt" native

4

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

<span id="page-157-0"></span>**Table A.5: BaseTypeDirectDefinition**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-155-3)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.6: CppImplementationDataType**

158 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

semantics.

declaration.

SymbolProps \* aggr This aggregation allows for the definition an own

Type.

CppTemplateArgument \* aggr This aggregation allows for the specification of properties

of template arguments

language binding.

(a.k.a. typedef).

**Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*

*Subclasses* CustomCppImplementationDataType, StdCppImplementationDataType

MCM systems.

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

*Class* **BaseTypeDirectDefinition**

*Class CppImplementationDataType* (abstract)

C++ language binding

CppImplementation DataTypeElement

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

typeReference [CppImplementation](#page-157-0) [DataType](#page-157-0)

namespace (ordered)

subElement (ordered)

template Argument (ordered)

native Declaration

*Enumeration* **CryptoKeySlotUsageEnum**

<span id="page-158-1"></span>encryption Key slot usage for encryption

<span id="page-158-2"></span>verification Key slot usage for verification

*Literal Description*

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

ExecutionState ReportingBehavior

TraceSwitch Configuration

version [StrongRevisionLabel](#page-176-0) [String](#page-176-0)

RootSwComponent Prototype

Enum

ImplementationProps

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

traceSwitch Configuration

*Note* This enum defines the possible roles of the keySlotUsage.

<span id="page-158-4"></span>[CryptoKeySlotMapping](#page-164-0)[.keySlotUsage](#page-164-1)

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.recommendedPackage=Executables

*Note* This meta-class represents an executable program.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Aggregated by* [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-164-3)[.keySlotUsage,](#page-164-4) [PersistencyDeploymentTo](#page-164-0)

<span id="page-158-0"></span>**Table A.7: CryptoKeySlotUsageEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*,

*PackageableElement*, *[Referrable](#page-174-3)*, *UploadableDesignElement*, *UploadablePackageElement*

TimeValue 0..1 attr This attribute describes the minimum timer resolution

<span id="page-158-3"></span>context.

0..1 attr Version of the executable.

**Table A.8: Executable**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::FunctionalClusterInteractsWithFunctionalClusterMapping *Note* This meta-class identifies a relation between functional clusters on the adaptive platform such one

159 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *UploadablePackageElement* 5

*Class FunctionalClusterInteractsWithFunctionalClusterMapping* (abstract)

functional cluster can call APIs of the other functional cluster.

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

\* aggr Configuration of the MsgId based trace switch **Tags:** atp.Status=draft

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

4

**Table A.9: FunctionalClusterInteractsWithFunctionalClusterMapping**

*Note* This meta-class represents the ability to define a mapping between any functional cluster modeled as a

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-158-3)*,

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*, *UploadableDeployment*

0..1 attr This attribute represents the contract version that is used

0..1 ref This reference identifies the client functional cluster that

0..1 attr This attribute represents the definition of the persistency

<span id="page-159-4"></span>PersistencyDeploymentMapping.

check for data type compatibility.

wants to use persistency.

DeploymentMapping.

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

[PersistencyDeployment](#page-163-1) 0..1 ref This reference identifies the applicable Persistency Deployment.

process [Process](#page-172-0) 0..1 ref "This reference identifies the applicable process.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by* [FunctionalClusterInteractsWithPersistencyDeploymentMapping](#page-159-0)[.persistencyAccess](#page-159-1)

<span id="page-159-2"></span>read Functional Cluster wants to access persistency with a read semantics.

**Table A.10: FunctionalClusterInteractsWithPersistencyDeploymentMapping**

*Note* This meta-class provides possible values about how functional clusters may use persistency with

5

160 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-159-0"></span>to determine whether the Persistency configuration experienced structural changes and is also used for the

for the handling of files at run-time in the context of the enclosing FunctionalClusterInteractsWithPersistency

access of all kinds of persisted data at run-time in the context of the enclosing FunctionalClusterInteractsWith

CryptoKeySlotMapping, ComSecOcToCryptoKeySlotMapping, [FunctionalClusterInteractsWithPersistency](#page-159-0) [DeploymentMapping,](#page-159-0) FunctionalClusterToSecurityEventDefinitionMapping, NmInteractsWithSmMapping, [PersistencyDeploymentElementToCryptoKeySlotMapping,](#page-164-3) [PersistencyDeploymentToCryptoKeySlot](#page-164-0) [Mapping,](#page-164-0) PersistencyDeploymentToDltLogSinkMapping, SmInteractsWithNmMapping, TimeBase

*Subclasses* ArtifactChecksumToCryptoProviderMapping, ComCertificateToCryptoCertificateMapping, ComKeyTo

ProviderToPersistencyMapping, UcmToTimeBaseResourceMapping

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

subclass of NonOsModuleInstantiation and a PersistencyDeployment.

*Class FunctionalClusterInteractsWithFunctionalClusterMapping* (abstract)

*Class* **FunctionalClusterInteractsWithPersistencyDeploymentMapping**

**Tags:** atp.recommendedPackage=FCInteractions

<span id="page-159-3"></span>*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

contractVersion [StrongRevisionLabel](#page-176-0) [String](#page-176-0)

> NonOsModule Instantiation

[FunctionalCluster](#page-159-4) [PersistencyAccess](#page-159-4)

*Enumeration* **FunctionalClusterPersistencyAccessEnum**

respect to the direction of access.

**Tags:** atp.EnumerationLiteralIndex=0

[Enum](#page-159-4)

*Literal Description*

functional Cluster

maxNumberOf Files

<span id="page-159-1"></span>persistency Access

persistency Deployment

4

<span id="page-160-2"></span>**Table A.11: FunctionalClusterPersistencyAccessEnum**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

161 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariable Instance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContent Conditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagement Mapping, *CommConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, Crypto Certificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp RoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtection Props, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722Tp AcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignal Triggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, Mac MulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *[PersistencyDeploymentElement](#page-163-2)*, *[PersistencyInterfaceElement](#page-167-0)*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ProcessTo](#page-173-0) [MachineMapping,](#page-173-0) Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing* 5

<span id="page-160-0"></span>readWrite Functional Cluster wants to access persistency with a read and write semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Enumeration* **FunctionalClusterPersistencyAccessEnum**

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-174-3)*

*Class Identifiable* (abstract)

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=1

<span id="page-160-1"></span>write Functional Cluster wants to access persistency with a write semantics.

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-161-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.12: Identifiable**

162 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

uuid String 0..1 attr The purpose of this attribute is to provide a globally

4 *Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Attribute Type Mult. Kind Note*

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

*Literal Description*

*Class* **PersistencyDataElement**

and provides an initial value.

*Attribute Type Mult. Kind Note* – – – – –

provided Interface

provided Required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-162-1"></span>*MultilanguageReferrable*, *[PortPrototype](#page-172-1)*, *[Referrable](#page-174-3)*

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-160-2)*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-162-0"></span>**Table A.13: PPortPrototype**

**Table A.14: PRPortPrototype**

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[PortPrototype](#page-172-1)*, *[Referrable](#page-174-3)*

**Stereotypes:** isOfType

PortInterface 0..1 tref This represents the PortInterface used to type the PRPort Prototype

<span id="page-162-3"></span>**Stereotypes:** isOfType

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

**Tags:** atp.EnumerationLiteralIndex=1

<span id="page-162-2"></span>**Tags:** atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by [PersistencyDeployment](#page-163-1)*[.updateStrategy,](#page-163-7) *[PersistencyInterface](#page-166-2)*[.updateStrategy](#page-167-4)

<span id="page-162-5"></span>delete The update strategy is to delete all values on the level of the respective collection.

*Note* This enumeration provides possible values for the update strategy on interface/storage level.

keepExisting The update strategy is to keep the existing values on the level of the respective collection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

the context of the enclosing PersistencyKeyValueStorageInterface.

*Referrable*, *[PersistencyInterfaceElement](#page-167-0)*, *[Referrable](#page-174-3) Aggregated by AtpClassifier*.atpFeature, [PersistencyKeyValueStorageInterface](#page-168-0)[.dataElement](#page-168-2)

<span id="page-162-4"></span>**Table A.15: PersistencyCollectionLevelUpdateStrategyEnum**

*Note* This meta-class represents the ability to formally specify a piece of data that is subject to persistency in

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-160-2)*, *Multilanguage*

**Table A.16: PersistencyDataElement**

163 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

PersistencyDataElement represents also a key-value pair of the deployed PersistencyKeyValueStorage

<span id="page-163-8"></span>0..1 ref This refrence represents the PersistencyDataElement for

\* aggr This aggregation represents the collection of URIs

enclosing PersistencyDeployment.

\* aggr This aggregation represents the chosen approaches to

0..1 attr This attribute shall be used to specify the update strategy

PersistencyDeployment.

handle redundancy.

<span id="page-163-2"></span>0..1 attr The attribute represents the version of the [PersistencyFileStorage](#page-166-1) or [PersistencyKeyValueStorage](#page-168-1).

relevant for the enclosing PersistencyDeployment.

(unit: bytes) guaranteed at deployment time for the

of the respective PersistencyDeployment as a whole.

(unit: bytes) allowed at deployment time for the enclosing

which the PersistencyDataRequiredComSpec applies.

value for the PersistencyDataElement referenced by the

enclosing PersistencyDataRequiredComSpec

*Class* **PersistencyDataRequiredComSpec**

*Base ARObject*, *RPortComSpec*

[Element](#page-162-2)

*Class PersistencyDeployment* (abstract)

persistency.

*Aggregated by* ARPackage.element

Uri

<span id="page-163-7"></span>[Handling](#page-171-0)

updateStrategy [PersistencyCollection](#page-162-3)

<span id="page-163-6"></span>version [StrongRevisionLabel](#page-176-0) [String](#page-176-0)

[Enum](#page-162-3)

deploymentUri (ordered)

maximum AllowedSize

minimum SustainedSize

<span id="page-163-4"></span>redundancy Handling

*UploadablePackageElement Subclasses* [PersistencyFileStorage,](#page-166-1) [PersistencyKeyValueStorage](#page-168-1)

*Attribute Type Mult. Kind Note*

<span id="page-163-5"></span>PersistencyDeployment

[PersistencyRedundancy](#page-171-0)

[LevelUpdateStrategy](#page-162-3)

*Class PersistencyDeploymentElement* (abstract)

*Subclasses* [PersistencyFile,](#page-165-1) [PersistencyKeyValuePair](#page-167-1)

*Attribute Type Mult. Kind Note*

elements of a [PersistencyDeployment](#page-163-1). *Base ARObject*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[Referrable](#page-174-3)*

dataElement [PersistencyData](#page-162-2)

persistency on the required side.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

*Note* This meta-class represents the ability to define port-specific attributes for supporting use cases of data

<span id="page-163-9"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

<span id="page-163-1"></span>**Table A.17: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

*Element*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *UploadableExclusivePackageElement*,

<span id="page-163-3"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-163-0"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

**Table A.18: PersistencyDeployment**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

5

164 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

*Aggregated by AbstractRequiredPortPrototype*.requiredComSpec, PortPrototypeBlueprint.requiredComSpec

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

0..1 attr This attribute can be used to specify the update strategy

<span id="page-164-3"></span>of the respective PersistencyDeploymentElement.

hashing, encryption, decryption, signature/MAC

hashing, encryption, decryption, signature/MAC

verification, or MAC generation.

0..1 attr This attribute defines the role of the keySlot assignment.

verification, or MAC generation.

0..1 ref This reference represents the mapped Persistency

0..1 attr This attribute defines the role of the keySlot assignment.

4

**Table A.19: PersistencyDeploymentElement**

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeploymentElement

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-158-3)*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeployment and a

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-158-3)*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

**Table A.21: PersistencyDeploymentToCryptoKeySlotMapping**

165 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*, *UploadableDeployment*

String 0..1 attr This attribute defines the cryptographic algorithm used for

<span id="page-164-6"></span><span id="page-164-1"></span>[PersistencyDeployment](#page-163-1) 0..1 ref This reference represents the mapped Persistency Deployment.

case of verification.

**Table A.20: PersistencyDeploymentElementToCryptoKeySlotMapping**

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*, *UploadableDeployment*

String 0..1 attr This attribute defines the cryptographic algorithm used for

Deployment.

<span id="page-164-0"></span>case of verification.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Class PersistencyDeploymentElement* (abstract)

*Class* **PersistencyDeploymentElementToCryptoKeySlotMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

<span id="page-164-4"></span>[PersistencyDeployment](#page-163-2)

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=FCInteractions

**Tags:** atp.recommendedPackage=FCInteractions

<span id="page-164-8"></span>[LevelUpdateStrategy](#page-165-5)

and a CryptoKeySlot.

updateStrategy [PersistencyElement](#page-165-5)

*Aggregated by* ARPackage.element

keySlotUsage [CryptoKeySlotUsage](#page-158-4) [Enum](#page-158-4)

<span id="page-164-7"></span>[Element](#page-163-2)

CryptoKeySlot.

*Aggregated by* ARPackage.element

keySlotUsage [CryptoKeySlotUsage](#page-158-4) [Enum](#page-158-4)

<span id="page-164-2"></span>cryptoAlgorithm String

persistency Deployment

<span id="page-164-5"></span>cryptoAlgorithm String

persistency Deployment Element

[Enum](#page-165-5)

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

<span id="page-165-4"></span>delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARObject*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-163-2)*, *[Referrable](#page-174-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Base ARObject*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[PersistencyInterfaceElement](#page-167-0)*, *[Referrable](#page-174-3)*

behavior for accessing the represented file at run-time.

<span id="page-165-8"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-165-7"></span>fileName String 0..1 attr This attribute holds filename part of the storage location

<span id="page-165-0"></span>**Table A.23: PersistencyFile**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-165-9"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

**Table A.24: PersistencyFileElement**

166 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-165-6"></span>fileName String 0..1 attr This attribute holds the filename part of the storage

content of the PersistencyFile.

content of the PersistencyFile.

location, e.g. file on the file system.

for the PersistencyFile, e.g. file on the file system.

**Tags:** atp.recommendedPackage=PersistencyFiles

*Attribute Type Mult. Kind Note*

<span id="page-165-5"></span><span id="page-165-2"></span>**Tags:** atp.EnumerationLiteralIndex=2

<span id="page-165-3"></span>**Tags:** atp.EnumerationLiteralIndex=1 overwrite The update strategy is to overwrite the respective data item. **Tags:** atp.EnumerationLiteralIndex=0

*Literal Description*

*Class* **PersistencyFile**

*Aggregated by* [PersistencyFileStorage](#page-166-1)[.file](#page-166-7)

*Class* **PersistencyFileElement**

*Aggregated by* [PersistencyFileStorageInterface](#page-166-0)[.fileElement](#page-166-6)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency *Note* This enumeration provides possible values for the update strategy on element level.

*Aggregated by [PersistencyDeploymentElement](#page-163-2)*[.updateStrategy,](#page-164-8) *[PersistencyInterfaceElement](#page-167-0)*[.updateStrategy](#page-167-3)

<span id="page-165-1"></span>**Table A.22: PersistencyElementLevelUpdateStrategyEnum**

*Class* **PersistencyFileStorage**

*Aggregated by* ARPackage.element

*Class* **PersistencyFileStorageInterface**

files.

*Aggregated by* ARPackage.element

<span id="page-166-3"></span>maxNumberOf Files

minimum SustainedSize *[Referrable](#page-174-3)*

*Class PersistencyInterface* (abstract)

cases.

*Aggregated by* ARPackage.element

contractVersion [StrongRevisionLabel](#page-176-0) [String](#page-176-0)

<span id="page-166-4"></span>redundancy [PersistencyRedundancy](#page-170-5) [Enum](#page-170-5)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

<span id="page-166-1"></span>deployment-side counterpart to a [PortPrototype](#page-172-1) typed by a

**Tags:** atp.recommendedPackage=PersistencyFileStorages

[PersistencyFileStorageInterface](#page-166-0).

*PackageElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* This meta-class comes with the ability to define a collection of single files (directory) that creates the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

<span id="page-166-7"></span>file [PersistencyFile](#page-165-1) \* aggr This aggregation represents the collection of files

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:** atp.recommendedPackage=PersistencyFileStorageInterfaces

**Table A.25: PersistencyFileStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-166-2)*, *PortInterface*,

FileStorageInterface.

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-166-6"></span>fileElement [PersistencyFileElement](#page-165-0) \* aggr This aggregation represents the collection of Persistency

<span id="page-166-2"></span>**Table A.26: PersistencyFileStorageInterface**

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

5

167 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-174-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Subclasses* [PersistencyFileStorageInterface,](#page-166-0) [PersistencyKeyValueStorageInterface](#page-168-0)

*Attribute Type Mult. Kind Note*

*Element*, *[PersistencyDeployment](#page-163-1)*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *UploadableExclusive*

<span id="page-166-0"></span>aggregated by the PersistencyFileStorage.

FileStorages in the context of the enclosing Persistency

for the handling of files at run-time in the context of the

enclosing PersistencyFileStorageInterface.

0..1 attr This attribute represents the contract version that is used

check for data type compatibility.

0..1 attr This attribute represents a requirement towards the

PersistencyInterface.

redundancy of storage.

<span id="page-166-8"></span><span id="page-166-5"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

to determine whether the Persistency configuration experienced structural changes and is also used for the

(unit: bytes) required at design time for the enclosing

\* aggr This aggregation represents the chosen approaches to handle redundancy for the various use cases

0..1 attr This attribute can be used to specify the update strategy

<span id="page-167-6"></span>0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyInterfaceElement.

existing key-value-pair in the context of the enclosing

key-value-pair existing in the context of the enclosing

PersistencyKeyValueStorageInterface.

0..1 attr This attribute identifies the contract version in which the previousDataType was used.

PersistencyKeyValueStorageInterface.

of the respective PersistencyInterface as a whole.

implemented by subclasses

4

<span id="page-167-0"></span>**Table A.27: PersistencyInterface**

*Note* This meta-class provides the abstract ability to define an element of a PortInterface for the support of

**Table A.28: PersistencyInterfaceElement**

key-value-storage stored by a previous version to a new data type used on application software level in

[AutosarDataType](#page-155-3) 0..1 ref This reference identifies the current data type for an

[AutosarDataType](#page-155-3) 0..1 ref This reference identifies the previous data type in a

<span id="page-167-1"></span>**Table A.29: PersistencyKeyValueDataTypeMapping**

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

5

168 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-163-2)*, *[Referrable](#page-174-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency *Note* This meta-class represents the ability to define a mapping between an existing data type in a

*Class PersistencyInterface* (abstract)

[Handling](#page-171-0)

updateStrategy [PersistencyCollection](#page-162-3)

updateStrategy [PersistencyElement](#page-165-5)

[Enum](#page-165-5)

*Base ARObject*, *Describable*

<span id="page-167-8"></span>[String](#page-176-0)

*Class* **PersistencyKeyValuePair**

of persistency.

*Aggregated by* [PersistencyKeyValueStorage.](#page-168-1)[keyValuePair](#page-168-3)

*Attribute Type Mult. Kind Note*

<span id="page-167-7"></span>currentData Type

previous ContractVersion

<span id="page-167-5"></span>previousData Type

[Enum](#page-162-3)

[PersistencyRedundancy](#page-171-0)

<span id="page-167-4"></span>[LevelUpdateStrategy](#page-162-3)

*Class PersistencyInterfaceElement* (abstract)

persistency use cases.

<span id="page-167-3"></span>[LevelUpdateStrategy](#page-165-5)

*Class* **PersistencyKeyValueDataTypeMapping**

the current version.

[StrongRevisionLabel](#page-176-0)

*Aggregated by* [PersistencyKeyValueStorageInterface.](#page-168-0)[dataTypeMapping](#page-168-7) *Attribute Type Mult. Kind Note*

*Subclasses* [PersistencyDataElement,](#page-162-2) [PersistencyFileElement](#page-165-0) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[Referrable](#page-174-3)*

<span id="page-167-2"></span>redundancy Handling

value for the value side of the key-value pair. Please note that it does not make sense to configure an initial value if

the [PersistencyDeploymentElement](#page-163-2)[.](#page-164-8) [updateStrategy](#page-164-8) is set to the value [delete](#page-165-4).

<span id="page-168-1"></span>0..1 ref This reference represents the data type applicable for the

\* aggr This aggregation represents the key-value-pairs owned

\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

0..1 aggr This aggregation provides a collection of replacement

PersistencyKeyValueStorageInterface.

tha aggregation of PersistencyDataElement.

KeyValueStorageInterface.

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value storage in addition to the types already determined from

rules for data types used in the context of the enclosing

<span id="page-168-0"></span>by the enclosing [PersistencyKeyValueStorage](#page-168-1).

value of the key-value pair.

4

<span id="page-168-5"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the ability to define an initial

**Table A.30: PersistencyKeyValuePair**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key-value storage on deployment level. **Tags:** atp.recommendedPackage=PersistencyKeyValueStorages

*PackageElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

AbstractImplementation

[PersistencyKeyValue](#page-167-6) [DataTypeMapping](#page-167-6)

*Class* **PersistencyKeyValueStorageInterface**

cases for data.

*[Referrable](#page-174-3)*

<span id="page-168-2"></span>[Element](#page-162-2)

<span id="page-168-6"></span>DataType

*Aggregated by* ARPackage.element

dataElement [PersistencyData](#page-162-2)

dataTypeFor Serialization

<span id="page-168-7"></span>dataType Mapping

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

**Table A.31: PersistencyKeyValueStorage**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:** atp.recommendedPackage=PersistencyKeyValueStorageInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use

**Table A.32: PersistencyKeyValueStorageInterface**

169 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-166-2)*, *PortInterface*,

*Element*, *[PersistencyDeployment](#page-163-1)*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *UploadableExclusive*

*Class* **PersistencyKeyValuePair**

<span id="page-168-4"></span>valueDataType AbstractImplementation DataType

*Class* **PersistencyKeyValueStorage**

*Aggregated by* ARPackage.element

<span id="page-168-3"></span>keyValuePair [PersistencyKeyValue](#page-167-1) [Pair](#page-167-1)

<span id="page-169-0"></span>**InstanceRef implemented by:** PortPrototypeIn

ExecutableInstanceRef

<span id="page-169-2"></span>for the mapping.

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-169-0)*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*,

*Class PersistencyPortPrototypeToDeploymentMapping* (abstract)

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToFileStorageMapping**

level to a given [PortPrototype](#page-172-1).

*Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToKeyValueStorageMapping**

*Attribute Type Mult. Kind Note*

[PersistencyKeyValue](#page-168-1)

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

storage.

[Storage](#page-168-1)

*Aggregated by* ARPackage.element

keyValue Storage

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

a [Process](#page-172-0), and a specific subclass of [PersistencyDeployment](#page-163-1). *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

*Note* This abstract bas class implements the shared functionality of all mapping between a [PortPrototype](#page-172-1),

*Subclasses* [PersistencyPortPrototypeToFileStorageMapping,](#page-169-2) [PersistencyPortPrototypeToKeyValueStorageMapping](#page-169-1)

portPrototype [PortPrototype](#page-172-1) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-172-0) 0..1 ref This reference represents the process required as context

**Table A.33: PersistencyPortPrototypeToDeploymentMapping**

*Note* This meta-class represents the ability to define a mapping between a collection of files on deployment

**Tags:** atp.recommendedPackage=PersistencyPortPrototypeToFileStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

fileStorage [PersistencyFileStorage](#page-166-1) 0..1 ref This reference represents the mapped file storage.

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key-value

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable*

**Tags:** atp.recommendedPackage=PersistencyPortPrototypeToKeyValueStorageMappings

**Table A.35: PersistencyPortPrototypeToKeyValueStorageMapping**

170 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-169-0)*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*,

<span id="page-169-1"></span>0..1 ref This reference represents the mapped key-value storage.

**Table A.34: PersistencyPortPrototypeToFileStorageMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*UploadableExclusivePackageElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*UploadableExclusivePackageElement*, *UploadablePackageElement*

*Element*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *UploadableExclusivePackageElement*,

*Class PersistencyRedundancyChecksum* (abstract)

*Base ARObject*, *[PersistencyRedundancyHandling](#page-171-0)*

*Class* **PersistencyRedundancyCrc**

*Enumeration* **PersistencyRedundancyEnum**

level. *Aggregated by [PersistencyInterface](#page-166-2)*[.redundancy](#page-166-4)

level.

decisions.

integrator decisions.

storage level.

*Literal Description*

<span id="page-170-1"></span>redundantPer Element

*Subclasses* [PersistencyRedundancyCrc,](#page-170-2) [PersistencyRedundancyHash](#page-171-5)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* Abstract class that defines the common attributes for implementations of redundancy.

*Aggregated by [PersistencyDeployment](#page-163-1)*[.redundancyHandling,](#page-163-4) *[PersistencyInterface](#page-166-2)*[.redundancyHandling](#page-167-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-170-6)*, *[PersistencyRedundancyHandling](#page-171-0) Aggregated by [PersistencyDeployment](#page-163-1)*[.redundancyHandling,](#page-163-4) *[PersistencyInterface](#page-166-2)*[.redundancyHandling](#page-167-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=2

key-value storage or on file level of a file storage.

<span id="page-170-3"></span>algorithmFamily String 0..1 attr This attribute identifies the algorithm family that is used to

<span id="page-170-4"></span>length PositiveInteger 0..1 attr This attribute describes the length of the CRC/Hash in the

**Table A.36: PersistencyRedundancyChecksum**

<span id="page-170-5"></span>**Table A.37: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-170-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency storage

**Table A.38: PersistencyRedundancyEnum**

171 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The nature of the redundant persistent storage is not further qualified and subject to integrator

This value represents the requirement that redundancy measures are applied on key-value level of a

The nature of the redundancy used on the persistent storage is not further qualified and subject to

<span id="page-170-6"></span>execute the CRC/Hash.

<span id="page-170-2"></span>unit bits.

<span id="page-171-0"></span>0..1 attr This attribute controls the scope in which the redundancy

<span id="page-171-1"></span>handling is applied.

*Class PersistencyRedundancyHandling* (abstract)

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

[HandlingScopeEnum](#page-171-1)

deployment *Aggregated by [PersistencyRedundancyHandling](#page-171-0)*[.scope](#page-171-4)

*Class* **PersistencyRedundancyHash**

*Attribute Type Mult. Kind Note*

*Base ARObject*

<span id="page-171-4"></span>scope [PersistencyRedundancy](#page-171-1)

*Literal Description*

persistency Redundancy HandlingScope Element

<span id="page-171-3"></span><span id="page-171-2"></span>persistency Redundancy HandlingScope Storage

initialization VectorLength

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by [PersistencyDeployment](#page-163-1)*[.redundancyHandling,](#page-163-4) *[PersistencyInterface](#page-166-2)*[.redundancyHandling](#page-167-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This meta-class provides values to control the scope of redundancy measures in the persistency

The redundancy handling shall be applied on element level (key-value pair and file).

<span id="page-171-5"></span>**Table A.40: PersistencyRedundancyHandlingScopeEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-170-6)*, *[PersistencyRedundancyHandling](#page-171-0) Aggregated by [PersistencyDeployment](#page-163-1)*[.redundancyHandling,](#page-163-4) *[PersistencyInterface](#page-166-2)*[.redundancyHandling](#page-167-2)

*Note* This meta-class formally describes the usage of a Hash for the implementation of redundancy.

<span id="page-171-6"></span>PositiveInteger 0..1 attr Length of the initialization vector.

**Table A.41: PersistencyRedundancyHash**

172 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The redundancy handling shall be applied on storage (key-value storage and file storage) level.

**Table A.39: PersistencyRedundancyHandling**

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses [PersistencyRedundancyChecksum](#page-170-6)*, [PersistencyRedundancyMOutOfN](#page-172-2)

*Class* **PersistencyRedundancyMOutOfN**

access to the data. *Base ARObject*, *[PersistencyRedundancyHandling](#page-171-0)*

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

<span id="page-172-0"></span>**Tags:** atp.recommendedPackage=Processes

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by [PersistencyDeployment](#page-163-1)*[.redundancyHandling,](#page-163-4) *[PersistencyInterface](#page-166-2)*[.redundancyHandling](#page-167-2)

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-172-4"></span>m PositiveInteger 0..1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-172-3"></span>n PositiveInteger 0..1 attr This attribute represents the "N" coordinate in the "M out

<span id="page-172-1"></span>**Table A.42: PersistencyRedundancyMOutOfN**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[Referrable](#page-174-3)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Note* This meta-class provides information required to execute the referenced [Executable](#page-158-0).

**Table A.43: PortPrototype**

5

173 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

<span id="page-172-2"></span>of N" scheme.

of N" scheme.

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

communication.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

4

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

0..1 ref This reference represents the identification of the

ProcessToMachineMapping.

ProcessToMachineMapping.

0..1 ref This supports the optional case that the process represents a platform module.

Mapping that owns the reference.

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

that can be reported by the Process. **Stereotypes:** atpSplitable; atpUriDef

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-160-2)*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-173-0"></span>**Table A.44: Process**

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

machine Machine 0..1 ref This reference identifies the Machine in the context of the

process [Process](#page-172-0) 0..1 ref This reference identifies the Process in the context of the

5

174 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

executable [Executable](#page-158-0) \* ref Reference to executable that is executed in the process.

*Class* **Process**

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

nonOsModule Instantiation

persistency CentralStorage

<span id="page-173-1"></span>URI

*Aggregated by* ARPackage.element

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest

of further properties, e.g. timeouts. *Base ARObject*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *[Referrable](#page-174-3) Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

MachineDesignMapping

NonOsModule Instantiation

Prototype

Config

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

the mapped process shall not be executing.

the mapped process shall be executing.

**Stereotypes:** isOfType

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

4

shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-174-1"></span>**Table A.45: ProcessToMachineMapping**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-160-2)*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-174-3"></span>**Table A.46: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-174-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-174-2"></span>**Table A.47: Referrable**

5

175 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-172-1)*, *[Referrable](#page-174-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Class* **ProcessToMachineMapping**

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

required Interface

shortName Fragment

*Class* **ServiceInterface**

4

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-174-3)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-175-0"></span>**Table A.48: ServiceInterface**

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-160-2)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-174-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

5

176 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Tags:**

Label

**Tags:**

Label

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

*Attribute Type Mult. Kind Note*

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take for its transfer, processing and activation when updated standalone (not within an update campaign)

0..1 attr This attribute governs the action to be taken after the

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

the packager generating the SoftwarePackage.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

0..1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

has to be available on the target.

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

packager's signature.

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

softwareCluster SoftwareCluster 0..1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-176-0"></span>**Table A.49: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

**Table A.50: StrongRevisionLabelString**

177 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

4

*Class* **SoftwarePackage** actionType SoftwarePackageAction TypeEnum

activationAction SoftwarePackage

[String](#page-176-0)

compressed Software PackageSize

deltaPackage Applicable Version

estimated DurationOf Operation

minimum SupportedUcm Version

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

ActivationActionEnum

[StrongRevisionLabel](#page-176-0)

CryptoService Certificate

*Primitive* **StrongRevisionLabelString**

**Tags:**

xml.xsd.type=string

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

*Attribute Type Mult. Kind Note*

Value

*Base ARObject*

additionalNative TypeQualifier

SwDataDefProps covers various aspects:

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

*Aggregated by [AutosarDataType](#page-155-3)*[.swDataDefProps,](#page-156-0) CompositeNetworkRepresentation.networkRepresentation, *Data*

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

5

178 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Prototype*.swDataDefProps, DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, Dlt Argument.networkRepresentation, FlatInstanceDescriptor.swDataDefProps, ImplementationDataType Element.swDataDefProps, InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTargetProps.swDataDef Props, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, SystemSignal.physicalProps

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

<span id="page-177-0"></span>consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

4

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

system.

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

type directly

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

5

179 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

*Class* <<atpVariation>> **SwDataDefProps**

DisplayPresentation

AbstractImplementation

Enum

DataType

display Presentation

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

SwCalibrationAccess

Enum

implementation DataType

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

Note: This atpSplitable property has no atp.Splitkey due

4

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

5

180 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

MCD system).

**Tags:** xml.sequenceOffset=200

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

to atpVariation (PropertySetPattern).

another data object.

**Stereotypes:** atpSplitable **Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

swIntendedResolution.

xml.sequenceOffset=220 xml.typeElement=false

*Class* <<atpVariation>> **SwDataDefProps**

swData Dependency

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

swTextProps [SwTextProps](#page-180-1) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-180-0"></span>Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-180-1"></span>**Table A.51: SwDataDefProps**

5

181 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

Numerical \* attr This attribute is used to specify the dimensions of a value

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

*Class* <<atpVariation>> **SwDataDefProps**

swRefresh Timing

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type

ApplicationPrimitive

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-177-0)[swTextProps](#page-180-0)

DataType

*Class* **SwTextProps**

*Base ARObject*

4

<span id="page-181-0"></span>baseType SwBaseType 0..1 ref This is the base type of one character in the string. In

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

**Table A.52: SwTextProps**

182 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

DataType.

SAE J1939.

filler character.

Semantics.

**Tags:**

Type.

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

maximum length swMaxTextSize.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

*Class* **SwTextProps**

Enum

ArraySizeSemantics

arraySize Semantics

<span id="page-182-0"></span>**B Platform Extension API (normative)**

[sistency](#page-10-1).

The [Persistency](#page-10-1) cluster does not provide a platform extension API. The latter would be required to defined a plugin interface for platform specific extensions of the [Per-](#page-10-1)

<span id="page-183-0"></span>**C Interfaces to Other Functional Clusters**

The [Persistency](#page-10-1) cluster does not provide any direct interfaces to other functional clusters. Other functional clusters may use the APIs of [Persistency](#page-10-1) just like the

184 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**(informative)**

application.

<span id="page-184-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release 17-03**

<span id="page-184-2"></span>**D.1.1 Added Specification Items in 17-03**

<span id="page-184-3"></span>**D.1.2 Changed Specification Items in 17-03**

<span id="page-184-4"></span>**D.1.3 Deleted Specification Items in 17-03**

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-184-1"></span>**D.1 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00002\]](#page-35-3) [SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00010] [SWS\_PER\_00011] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00044\]](#page-106-0) [SWS\_PER\_00045] [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [SWS\_PER\_00051] [\[SWS\\_PER\\_00052\]](#page-97-2) [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075] [SWS\_PER\_00076] [SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-185-0"></span>**D.2 Constraint and Specification Item History of this Document**

[SWS\_PER\_00008] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-148-3) [SWS\_PER\_00108] [SWS\_PER\_00109] [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [SWS\_PER\_00117] [SWS\_PER\_00118] [\[SWS\\_PER\\_00119\]](#page-145-1) [SWS\_PER\_00120] [SWS\_PER\_00121] [\[SWS\\_PER\\_00122\]](#page-149-3) [SWS\_PER\_00123] [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-152-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-117-2) [SWS\_PER\_00145] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154] [SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157] [SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00200] [SWS\_PER\_00201] [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2) [SWS\_PER\_00220] [\[SWS\\_PER\\_00221\]](#page-44-1) [SWS\_PER\_00222] [SWS\_PER\_00500]

[SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00010] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076]

[SWS\_PER\_00011] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00045] [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075]

186 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release 17-10**

<span id="page-185-1"></span>**D.2.1 Added Specification Items in 17-10**

<span id="page-185-2"></span>**D.2.2 Changed Specification Items in 17-10**

<span id="page-185-3"></span>**D.2.3 Deleted Specification Items in 17-10**

[SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-186-0"></span>**D.3 Constraint and Specification Item History of this Document**

[SWS\_PER\_00080] [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3) [SWS\_PER\_00148] [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00250] [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00252\]](#page-54-3) [\[SWS\\_PER\\_00253\]](#page-54-4) [\[SWS\\_PER\\_00254\]](#page-54-5) [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [\[SWS\\_PER\\_00265\]](#page-55-1) [\[SWS\\_PER\\_00266\]](#page-55-2) [\[SWS\\_PER\\_00267\]](#page-55-3) [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [\[SWS\\_PER\\_00275\]](#page-58-0) [SWS\_PER\_00276] [\[SWS\\_PER\\_00277\]](#page-58-1) [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [\[SWS\\_PER\\_00281\]](#page-59-1) [SWS\_PER\_00282] [\[SWS\\_PER\\_00283\]](#page-59-2) [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [\[SWS\\_PER\\_00302\]](#page-65-0)

[SWS\_PER\_00004] [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00201]

[SWS\_PER\_00003] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00008] [SWS\_PER\_00010] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00109] [SWS\_PER\_00117] [SWS\_PER\_00118] [SWS\_PER\_00120] [SWS\_PER\_00121] [SWS\_PER\_00123] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154]

187 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release 18-03**

[\[SWS\\_PER\\_00303\]](#page-65-1) [\[SWS\\_PER\\_00304\]](#page-65-2) [SWS\_PER\_UNUSED]

[SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157]

<span id="page-186-2"></span>**D.3.2 Changed Specification Items in 18-03**

[SWS\_PER\_00220] [SWS\_PER\_00500]

<span id="page-186-3"></span>**D.3.3 Deleted Specification Items in 18-03**

<span id="page-186-1"></span>**D.3.1 Added Specification Items in 18-03**

<span id="page-187-0"></span>**D.4 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00309\]](#page-39-2) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00313\]](#page-95-3) [\[SWS\\_PER\\_00314\]](#page-95-4) [\[SWS\\_PER\\_00315\]](#page-95-5) [SWS\_PER\_00316] [\[SWS\\_PER\\_00317\]](#page-44-2) [\[SWS\\_PER\\_00318\]](#page-48-1) [\[SWS\\_PER\\_00319\]](#page-48-2) [SWS\_PER\_00320] [\[SWS\\_PER\\_00321\]](#page-61-1) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00324\]](#page-101-3) [\[SWS\\_PER\\_00325\]](#page-102-3) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00328\]](#page-122-4) [\[SWS\\_PER\\_00329\]](#page-122-2) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00331\]](#page-62-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00339\]](#page-101-5) [\[SWS\\_PER\\_00340\]](#page-121-5) [SWS\_PER\_00341] [\[SWS\\_PER\\_00342\]](#page-137-4) [\[SWS\\_PER\\_00343\]](#page-148-4) [SWS\_PER\_00344] [SWS\_PER\_00345]

[SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [\[SWS\\_PER\\_NA\]](#page-195-1)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-148-3) [SWS\_PER\_00108] [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-152-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-117-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00147\]](#page-116-3) [SWS\_PER\_00160] [SWS\_PER\_00161] [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2)

[SWS\_PER\_00004] [SWS\_PER\_00041] [SWS\_PER\_00080] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00148] [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00200] [SWS\_PER\_00201] [SWS\_PER\_00220] [SWS\_PER\_00250] [SWS\_PER\_00500] [SWS\_PER\_UNUSED]

188 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release 18-10**

<span id="page-187-1"></span>**D.4.1 Added Specification Items in 18-10**

<span id="page-187-2"></span>**D.4.2 Changed Specification Items in 18-10**

<span id="page-187-3"></span>**D.4.3 Deleted Specification Items in 18-10**

<span id="page-188-0"></span>**D.5 Constraint and Specification Item History of this Document**

[SWS\_PER\_00349] [\[SWS\\_PER\\_00350\]](#page-96-1) [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00352\]](#page-92-3) [\[SWS\\_PER\\_00353\]](#page-36-2) [\[SWS\\_PER\\_00354\]](#page-93-5) [\[SWS\\_PER\\_00355\]](#page-93-3) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00359\]](#page-85-4) [\[SWS\\_PER\\_00360\]](#page-88-2) [\[SWS\\_PER\\_00361\]](#page-89-1) [\[SWS\\_PER\\_00362\]](#page-81-4) [\[SWS\\_PER\\_00363\]](#page-84-1) [\[SWS\\_PER\\_00364\]](#page-84-2) [\[SWS\\_PER\\_00365\]](#page-112-1) [SWS\_PER\_00366] [\[SWS\\_PER\\_00367\]](#page-81-3) [\[SWS\\_PER\\_00368\]](#page-82-1) [\[SWS\\_PER\\_00369\]](#page-82-2) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00371\]](#page-86-1) [\[SWS\\_PER\\_00372\]](#page-87-2) [\[SWS\\_PER\\_00373\]](#page-86-2) [\[SWS\\_PER\\_00374\]](#page-87-3) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00379\]](#page-52-1) [\[SWS\\_PER\\_00380\]](#page-52-2) [SWS\_PER\_00381] [\[SWS\\_PER\\_00382\]](#page-53-8) [\[SWS\\_PER\\_00383\]](#page-54-6) [\[SWS\\_PER\\_00384\]](#page-55-4) [\[SWS\\_PER\\_00385\]](#page-55-5) [\[SWS\\_PER\\_00386\]](#page-56-1) [\[SWS\\_PER\\_00387\]](#page-56-2) [\[SWS\\_PER\\_00388\]](#page-57-5) [\[SWS\\_PER\\_00389\]](#page-57-6) [\[SWS\\_PER\\_00390\]](#page-57-7) [\[SWS\\_PER\\_00391\]](#page-57-8) [\[SWS\\_PER\\_00392\]](#page-59-3) [\[SWS\\_PER\\_00393\]](#page-59-4) [\[SWS\\_PER\\_00394\]](#page-59-5) [\[SWS\\_PER\\_00395\]](#page-59-6) [\[SWS\\_PER\\_00396\]](#page-60-3) [SWS\_PER\_00397] [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-51-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-51-3)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [SWS\_PER\_00127] [SWS\_PER\_00128] [\[SWS\\_PER\\_00144\]](#page-117-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00252\]](#page-54-3) [\[SWS\\_PER\\_00253\]](#page-54-4) [\[SWS\\_PER\\_00254\]](#page-54-5) [\[SWS\\_PER\\_00265\]](#page-55-1) [\[SWS\\_PER\\_00266\]](#page-55-2) [\[SWS\\_PER\\_00267\]](#page-55-3) [\[SWS\\_PER\\_00275\]](#page-58-0) [\[SWS\\_PER\\_00277\]](#page-58-1) [\[SWS\\_PER\\_00281\]](#page-59-1) [\[SWS\\_PER\\_00283\]](#page-59-2) [\[SWS\\_PER\\_00304\]](#page-65-2) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00313\]](#page-95-3) [\[SWS\\_PER\\_00314\]](#page-95-4) [\[SWS\\_PER\\_00315\]](#page-95-5) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00328\]](#page-122-4) [\[SWS\\_PER\\_00329\]](#page-122-2) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00340\]](#page-121-5)

[SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [SWS\_PER\_00276] [SWS\_PER\_00278]

189 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release 19-03**

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-55-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-56-3)

<span id="page-188-2"></span>**D.5.2 Changed Specification Items in 19-03**

<span id="page-188-3"></span>**D.5.3 Deleted Specification Items in 19-03**

<span id="page-188-1"></span>**D.5.1 Added Specification Items in 19-03**

[SWS\_PER\_00279] [SWS\_PER\_00280] [SWS\_PER\_00282] [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [SWS\_PER\_00316]

<span id="page-189-0"></span>**D.6 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00398\]](#page-83-3) [\[SWS\\_PER\\_00399\]](#page-88-3) [\[SWS\\_PER\\_00400\]](#page-89-2) [\[SWS\\_PER\\_00401\]](#page-89-3) [\[SWS\\_PER\\_00402\]](#page-85-2) [\[SWS\\_PER\\_00403\]](#page-85-3) [SWS\_PER\_00404] [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00408\]](#page-35-4) [\[SWS\\_PER\\_00409\]](#page-35-5)

[\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00144\]](#page-117-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00303\]](#page-65-1) [\[SWS\\_PER\\_00317\]](#page-44-2) [\[SWS\\_PER\\_00318\]](#page-48-1) [\[SWS\\_PER\\_00319\]](#page-48-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00327\]](#page-122-1) [SWS\_PER\_00345] [\[SWS\\_PER\\_00351\]](#page-92-2) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00368\]](#page-82-1)

<span id="page-189-4"></span>**D.7 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00411\]](#page-94-2) [\[SWS\\_PER\\_00412\]](#page-94-3) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00415\]](#page-138-2) [\[SWS\\_PER\\_00416\]](#page-139-3) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00424\]](#page-146-3) [\[SWS\\_PER\\_00425\]](#page-40-1) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00434\]](#page-117-3) [\[SWS\\_PER\\_00435\]](#page-118-2) [\[SWS\\_PER\\_00436\]](#page-118-3) [\[SWS\\_PER\\_00437\]](#page-119-2) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00439\]](#page-48-3) [\[SWS\\_PER\\_00440\]](#page-72-1) [\[SWS\\_PER\\_00441\]](#page-119-3) [\[SWS\\_PER\\_00442\]](#page-120-3) [\[SWS\\_PER\\_00443\]](#page-120-4) [\[SWS\\_PER\\_00444\]](#page-120-5) [\[SWS\\_PER\\_00445\]](#page-121-6) [\[SWS\\_PER\\_00446\]](#page-60-4)

190 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release R19-11**

<span id="page-189-1"></span>**D.6.1 Added Specification Items in R19-11**

<span id="page-189-2"></span>**D.6.2 Changed Specification Items in R19-11**

[\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00372\]](#page-87-2)

<span id="page-189-3"></span>**D.6.3 Deleted Specification Items in R19-11**

<span id="page-189-5"></span>**D.7.1 Added Specification Items in R20-11**

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-51-2)

**According to AUTOSAR Release R20-11**

[\[SWS\\_PER\\_00410\]](#page-35-6)

[\[SWS\\_PER\\_00447\]](#page-49-0) [\[SWS\\_PER\\_00448\]](#page-49-1) [\[SWS\\_PER\\_00449\]](#page-42-0) [\[SWS\\_PER\\_00450\]](#page-42-1)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00107\]](#page-148-3) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00125\]](#page-152-1) [\[SWS\\_PER\\_00144\]](#page-117-2) [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3) [\[SWS\\_PER\\_00162\]](#page-146-2) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2) [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00252\]](#page-54-3) [\[SWS\\_PER\\_00265\]](#page-55-1) [\[SWS\\_PER\\_00266\]](#page-55-2) [\[SWS\\_PER\\_00267\]](#page-55-3) [\[SWS\\_PER\\_00275\]](#page-58-0) [\[SWS\\_PER\\_00277\]](#page-58-1) [\[SWS\\_PER\\_00281\]](#page-59-1) [\[SWS\\_PER\\_00283\]](#page-59-2) [\[SWS\\_PER\\_00304\]](#page-65-2) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00317\]](#page-44-2) [\[SWS\\_PER\\_00318\]](#page-48-1) [\[SWS\\_PER\\_00319\]](#page-48-2) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00339\]](#page-101-5) [\[SWS\\_PER\\_00340\]](#page-121-5) [\[SWS\\_PER\\_00342\]](#page-137-4) [\[SWS\\_PER\\_00343\]](#page-148-4) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00379\]](#page-52-1) [\[SWS\\_PER\\_00380\]](#page-52-2) [\[SWS\\_PER\\_00383\]](#page-54-6) [\[SWS\\_PER\\_00385\]](#page-55-5) [\[SWS\\_PER\\_00388\]](#page-57-5) [\[SWS\\_PER\\_00389\]](#page-57-6) [\[SWS\\_PER\\_00390\]](#page-57-7) [\[SWS\\_PER\\_00391\]](#page-57-8) [\[SWS\\_PER\\_00392\]](#page-59-3) [\[SWS\\_PER\\_00393\]](#page-59-4) [\[SWS\\_PER\\_00394\]](#page-59-5) [\[SWS\\_PER\\_00395\]](#page-59-6) [\[SWS\\_PER\\_00396\]](#page-60-3) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1)

[SWS\_PER\_00106] [SWS\_PER\_00108] [SWS\_PER\_00124] [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [SWS\_PER\_00145] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00341] [SWS\_PER\_00344] [SWS\_PER\_00345] [SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [SWS\_PER\_00349] [SWS\_PER\_00366] [SWS\_PER\_00381] [SWS\_PER\_00404]

191 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00451\]](#page-42-2)

<span id="page-190-0"></span>**D.7.2 Changed Specification Items in R20-11**

[\[SWS\\_PER\\_00409\]](#page-35-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-56-3)

<span id="page-190-1"></span>**D.7.3 Deleted Specification Items in R20-11**

[\[SWS\\_PER\\_CONSTR\\_00002\]](#page-51-3)

<span id="page-191-0"></span>**D.8 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00452\]](#page-44-3) [\[SWS\\_PER\\_00453\]](#page-45-3) [\[SWS\\_PER\\_00454\]](#page-45-4) [\[SWS\\_PER\\_00455\]](#page-45-5) [\[SWS\\_PER\\_00456\]](#page-53-1) [\[SWS\\_PER\\_00457\]](#page-68-0) [\[SWS\\_PER\\_00458\]](#page-72-2) [\[SWS\\_PER\\_00459\]](#page-101-4) [\[SWS\\_PER\\_00460\]](#page-121-4) [\[SWS\\_PER\\_00461\]](#page-138-3) [\[SWS\\_PER\\_00462\]](#page-149-4) [\[SWS\\_PER\\_00463\]](#page-50-1) [\[SWS\\_PER\\_00464\]](#page-41-3) [\[SWS\\_PER\\_00465\]](#page-41-4) [\[SWS\\_PER\\_00466\]](#page-42-3) [\[SWS\\_PER\\_00467\]](#page-42-4) [\[SWS\\_PER\\_00468\]](#page-42-5) [\[SWS\\_PER\\_00469\]](#page-50-2) [\[SWS\\_PER\\_00470\]](#page-50-3) [\[SWS\\_PER\\_00471\]](#page-51-1) [\[SWS\\_PER\\_00472\]](#page-36-3) [\[SWS\\_PER\\_00473\]](#page-36-4) [\[SWS\\_PER\\_00474\]](#page-36-5) [\[SWS\\_PER\\_00475\]](#page-36-6) [\[SWS\\_PER\\_00476\]](#page-36-7) [\[SWS\\_PER\\_00477\]](#page-53-2) [\[SWS\\_PER\\_00478\]](#page-53-3) [\[SWS\\_PER\\_00479\]](#page-53-4) [\[SWS\\_PER\\_00480\]](#page-45-2) [\[SWS\\_PER\\_00481\]](#page-46-0) [\[SWS\\_PER\\_00482\]](#page-46-1) [\[SWS\\_PER\\_00483\]](#page-46-2) [\[SWS\\_PER\\_00484\]](#page-46-3) [\[SWS\\_PER\\_00485\]](#page-47-0) [\[SWS\\_PER\\_00486\]](#page-47-1) [\[SWS\\_PER\\_00487\]](#page-47-2) [\[SWS\\_PER\\_00488\]](#page-47-3) [\[SWS\\_PER\\_00489\]](#page-47-4) [\[SWS\\_PER\\_00490\]](#page-48-4) [\[SWS\\_PER\\_00491\]](#page-61-2) [\[SWS\\_PER\\_00492\]](#page-61-3) [\[SWS\\_PER\\_00493\]](#page-71-4) [\[SWS\\_PER\\_00494\]](#page-62-1) [\[SWS\\_PER\\_00495\]](#page-63-0) [\[SWS\\_PER\\_00496\]](#page-63-4) [\[SWS\\_PER\\_00497\]](#page-63-5) [\[SWS\\_PER\\_00498\]](#page-63-6) [\[SWS\\_PER\\_00499\]](#page-63-1) [\[SWS\\_PER\\_00501\]](#page-63-2) [\[SWS\\_PER\\_00502\]](#page-64-1) [\[SWS\\_PER\\_00503\]](#page-64-2) [\[SWS\\_PER\\_00504\]](#page-64-4) [\[SWS\\_PER\\_00505\]](#page-64-5) [\[SWS\\_PER\\_00506\]](#page-62-2) [\[SWS\\_PER\\_00507\]](#page-66-1) [\[SWS\\_PER\\_00508\]](#page-66-2) [\[SWS\\_PER\\_00509\]](#page-66-3) [\[SWS\\_PER\\_00510\]](#page-66-4) [\[SWS\\_PER\\_00511\]](#page-66-5) [\[SWS\\_PER\\_00512\]](#page-67-3) [\[SWS\\_PER\\_00513\]](#page-67-4) [\[SWS\\_PER\\_00514\]](#page-68-1) [\[SWS\\_PER\\_00515\]](#page-68-2) [\[SWS\\_PER\\_00516\]](#page-68-3) [\[SWS\\_PER\\_00517\]](#page-68-4) [\[SWS\\_PER\\_00518\]](#page-68-5) [\[SWS\\_PER\\_00519\]](#page-68-6) [\[SWS\\_PER\\_00520\]](#page-69-2) [\[SWS\\_PER\\_00521\]](#page-69-3) [\[SWS\\_PER\\_00522\]](#page-69-4) [\[SWS\\_PER\\_00523\]](#page-69-5) [\[SWS\\_PER\\_00524\]](#page-69-0) [\[SWS\\_PER\\_00525\]](#page-69-6) [\[SWS\\_PER\\_00526\]](#page-70-0) [\[SWS\\_PER\\_00527\]](#page-70-1) [\[SWS\\_PER\\_00528\]](#page-70-2) [\[SWS\\_PER\\_00529\]](#page-70-3) [\[SWS\\_PER\\_00530\]](#page-70-4) [\[SWS\\_PER\\_00531\]](#page-70-5) [\[SWS\\_PER\\_00532\]](#page-71-2) [\[SWS\\_PER\\_00533\]](#page-71-3) [\[SWS\\_PER\\_00534\]](#page-63-3) [\[SWS\\_PER\\_00535\]](#page-64-3) [\[SWS\\_PER\\_CONSTR\\_-](#page-51-2)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00163\]](#page-147-2) [\[SWS\\_PER\\_00164\]](#page-147-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2) [\[SWS\\_PER\\_00221\]](#page-44-1) [\[SWS\\_PER\\_00251\]](#page-52-0) [\[SWS\\_PER\\_00252\]](#page-54-3) [\[SWS\\_PER\\_00265\]](#page-55-1) [\[SWS\\_PER\\_00275\]](#page-58-0) [\[SWS\\_PER\\_00277\]](#page-58-1) [\[SWS\\_PER\\_00281\]](#page-59-1) [\[SWS\\_PER\\_00283\]](#page-59-2) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00317\]](#page-44-2) [\[SWS\\_PER\\_00318\]](#page-48-1) [\[SWS\\_PER\\_00319\]](#page-48-2) [SWS\_PER\_00320] [\[SWS\\_PER\\_00321\]](#page-61-1) [\[SWS\\_PER\\_00322\]](#page-101-2) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00326\]](#page-122-3) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00331\]](#page-62-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00379\]](#page-52-1) [\[SWS\\_PER\\_00380\]](#page-52-2) [\[SWS\\_PER\\_00382\]](#page-53-8)

192 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release R21-11**

<span id="page-191-1"></span>**D.8.1 Added Specification Items in R21-11**

[00001\]](#page-51-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-51-3)

<span id="page-191-2"></span>**D.8.2 Changed Specification Items in R21-11**

[\[SWS\\_PER\\_00383\]](#page-54-6) [\[SWS\\_PER\\_00385\]](#page-55-5) [\[SWS\\_PER\\_00386\]](#page-56-1) [\[SWS\\_PER\\_00387\]](#page-56-2) [\[SWS\\_PER\\_00391\]](#page-57-8) [\[SWS\\_PER\\_00395\]](#page-59-6) [\[SWS\\_PER\\_00396\]](#page-60-3) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00410\]](#page-35-6) [\[SWS\\_PER\\_00413\]](#page-138-1) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00418\]](#page-140-3) [\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00433\]](#page-79-1) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00446\]](#page-60-4) [\[SWS\\_PER\\_00447\]](#page-49-0) [\[SWS\\_PER\\_00449\]](#page-42-0) [\[SWS\\_PER\\_00450\]](#page-42-1)

<span id="page-192-1"></span>**D.9 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00044\]](#page-106-0) [\[SWS\\_PER\\_00536\]](#page-36-8) [\[SWS\\_PER\\_00537\]](#page-37-0) [\[SWS\\_PER\\_00538\]](#page-37-1) [\[SWS\\_PER\\_00539\]](#page-37-2) [\[SWS\\_PER\\_00540\]](#page-37-3) [\[SWS\\_PER\\_00541\]](#page-38-0) [\[SWS\\_PER\\_00542\]](#page-38-1) [\[SWS\\_PER\\_00543\]](#page-38-2) [\[SWS\\_PER\\_00544\]](#page-38-3) [\[SWS\\_PER\\_00545\]](#page-39-1) [\[SWS\\_PER\\_00546\]](#page-40-0) [\[SWS\\_PER\\_00547\]](#page-45-0) [\[SWS\\_PER\\_00548\]](#page-45-1) [\[SWS\\_PER\\_00549\]](#page-71-1) [\[SWS\\_PER\\_00550\]](#page-72-0) [\[SWS\\_PER\\_00551\]](#page-67-0) [\[SWS\\_PER\\_00552\]](#page-67-1) [\[SWS\\_PER\\_00553\]](#page-67-2) [\[SWS\\_PER\\_00554\]](#page-104-3) [\[SWS\\_PER\\_00555\]](#page-48-5) [\[SWS\\_PER\\_00556\]](#page-53-5) [\[SWS\\_PER\\_00557\]](#page-70-6) [\[SWS\\_PER\\_00558\]](#page-54-2) [\[SWS\\_PER\\_00559\]](#page-54-1) [\[SWS\\_PER\\_00560\]](#page-57-3) [\[SWS\\_PER\\_00561\]](#page-57-4) [\[SWS\\_PER\\_00562\]](#page-57-1) [\[SWS\\_PER\\_00563\]](#page-57-2) [\[SWS\\_PER\\_00564\]](#page-37-4) [\[SWS\\_PER\\_00565\]](#page-64-6) [\[SWS\\_PER\\_00566\]](#page-64-7)

[\[SWS\\_PER\\_00042\]](#page-103-1) [\[SWS\\_PER\\_00043\]](#page-104-2) [\[SWS\\_PER\\_00046\]](#page-107-1) [\[SWS\\_PER\\_00047\]](#page-108-1) [\[SWS\\_PER\\_00048\]](#page-111-3) [\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00110\]](#page-123-2) [\[SWS\\_PER\\_00111\]](#page-124-2) [\[SWS\\_PER\\_00112\]](#page-124-3) [\[SWS\\_PER\\_00113\]](#page-129-0) [\[SWS\\_PER\\_00114\]](#page-132-0) [\[SWS\\_PER\\_00115\]](#page-135-0) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00119\]](#page-145-1) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00165\]](#page-143-0) [\[SWS\\_PER\\_00166\]](#page-150-2) [\[SWS\\_PER\\_00167\]](#page-140-2) [\[SWS\\_PER\\_00168\]](#page-141-1) [\[SWS\\_PER\\_00210\]](#page-41-1) [\[SWS\\_PER\\_00211\]](#page-41-2) [\[SWS\\_PER\\_00303\]](#page-65-1) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00332\]](#page-105-1) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00337\]](#page-125-1) [\[SWS\\_PER\\_00338\]](#page-126-1) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00365\]](#page-112-1) [\[SWS\\_PER\\_00370\]](#page-83-2) [\[SWS\\_PER\\_00375\]](#page-128-2) [\[SWS\\_PER\\_00376\]](#page-131-1) [\[SWS\\_PER\\_00377\]](#page-134-2) [\[SWS\\_PER\\_00390\]](#page-57-7) [\[SWS\\_PER\\_00394\]](#page-59-5) [\[SWS\\_PER\\_00405\]](#page-100-2) [\[SWS\\_PER\\_00406\]](#page-116-2) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00418\]](#page-140-3)

193 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release R22-11**

[\[SWS\\_PER\\_CONSTR\\_00005\]](#page-58-2) [\[SWS\\_PER\\_CONSTR\\_00006\]](#page-69-1)

<span id="page-192-3"></span>**D.9.2 Changed Specification Items in R22-11**

[\[SWS\\_PER\\_00451\]](#page-42-2)

<span id="page-192-0"></span>**D.8.3 Deleted Specification Items in R21-11**

<span id="page-192-2"></span>**D.9.1 Added Specification Items in R22-11**

[SWS\_PER\_00222] [SWS\_PER\_00397]

[\[SWS\\_PER\\_00419\]](#page-142-2) [\[SWS\\_PER\\_00420\]](#page-142-3) [\[SWS\\_PER\\_00421\]](#page-144-1) [\[SWS\\_PER\\_00422\]](#page-144-2) [\[SWS\\_PER\\_00423\]](#page-151-1) [\[SWS\\_PER\\_00426\]](#page-110-1) [\[SWS\\_PER\\_00427\]](#page-109-1) [\[SWS\\_PER\\_00428\]](#page-150-3) [\[SWS\\_PER\\_00429\]](#page-130-0) [\[SWS\\_PER\\_00430\]](#page-133-0) [\[SWS\\_PER\\_00431\]](#page-136-0) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00440\]](#page-72-1) [\[SWS\\_PER\\_00449\]](#page-42-0) [\[SWS\\_PER\\_00450\]](#page-42-1) [\[SWS\\_PER\\_00451\]](#page-42-2) [\[SWS\\_PER\\_00453\]](#page-45-3) [\[SWS\\_PER\\_00455\]](#page-45-5) [\[SWS\\_PER\\_00464\]](#page-41-3) [\[SWS\\_PER\\_00465\]](#page-41-4) [\[SWS\\_PER\\_00466\]](#page-42-3) [\[SWS\\_PER\\_00467\]](#page-42-4) [\[SWS\\_PER\\_00468\]](#page-42-5) [\[SWS\\_PER\\_00491\]](#page-61-2) [\[SWS\\_PER\\_00492\]](#page-61-3) [\[SWS\\_PER\\_00493\]](#page-71-4) [\[SWS\\_PER\\_00512\]](#page-67-3) [\[SWS\\_PER\\_00513\]](#page-67-4)

[\[SWS\\_PER\\_00529\]](#page-70-3) [\[SWS\\_PER\\_00530\]](#page-70-4) [\[SWS\\_PER\\_00531\]](#page-70-5) [\[SWS\\_PER\\_NA\]](#page-195-1)

<span id="page-193-1"></span>**D.10 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00567\]](#page-75-3) [\[SWS\\_PER\\_00568\]](#page-83-4) [\[SWS\\_PER\\_00569\]](#page-87-4) [\[SWS\\_PER\\_00570\]](#page-72-3)

[\[SWS\\_PER\\_00049\]](#page-111-4) [\[SWS\\_PER\\_00050\]](#page-102-4) [\[SWS\\_PER\\_00052\]](#page-97-2) [\[SWS\\_PER\\_00116\]](#page-113-2) [\[SWS\\_PER\\_00122\]](#page-149-3) [\[SWS\\_PER\\_00146\]](#page-137-3) [\[SWS\\_PER\\_00147\]](#page-116-3) [\[SWS\\_PER\\_00311\]](#page-91-3) [\[SWS\\_PER\\_00312\]](#page-93-4) [\[SWS\\_PER\\_00323\]](#page-102-2) [\[SWS\\_PER\\_00327\]](#page-122-1) [\[SWS\\_PER\\_00330\]](#page-123-3) [\[SWS\\_PER\\_00333\]](#page-98-1) [\[SWS\\_PER\\_00334\]](#page-99-1) [\[SWS\\_PER\\_00335\]](#page-114-1) [\[SWS\\_PER\\_00336\]](#page-115-1) [\[SWS\\_PER\\_00339\]](#page-101-5) [\[SWS\\_PER\\_00340\]](#page-121-5) [\[SWS\\_PER\\_00342\]](#page-137-4) [\[SWS\\_PER\\_00343\]](#page-148-4) [\[SWS\\_PER\\_00354\]](#page-93-5) [\[SWS\\_PER\\_00356\]](#page-74-2) [\[SWS\\_PER\\_00357\]](#page-75-2) [\[SWS\\_PER\\_00358\]](#page-76-1) [\[SWS\\_PER\\_00359\]](#page-85-4) [\[SWS\\_PER\\_00362\]](#page-81-4) [\[SWS\\_PER\\_00378\]](#page-51-0) [\[SWS\\_PER\\_00386\]](#page-56-1) [\[SWS\\_PER\\_00387\]](#page-56-2) [\[SWS\\_PER\\_00396\]](#page-60-3) [\[SWS\\_PER\\_00407\]](#page-127-1) [\[SWS\\_PER\\_00409\]](#page-35-5) [\[SWS\\_PER\\_00411\]](#page-94-2) [\[SWS\\_PER\\_00412\]](#page-94-3) [\[SWS\\_PER\\_00414\]](#page-139-2) [\[SWS\\_PER\\_00417\]](#page-139-4) [\[SWS\\_PER\\_00432\]](#page-78-2) [\[SWS\\_PER\\_00435\]](#page-118-2) [\[SWS\\_PER\\_00436\]](#page-118-3) [\[SWS\\_PER\\_00437\]](#page-119-2) [\[SWS\\_PER\\_00438\]](#page-128-3) [\[SWS\\_PER\\_00440\]](#page-72-1) [\[SWS\\_PER\\_00441\]](#page-119-3) [\[SWS\\_PER\\_00442\]](#page-120-3) [\[SWS\\_PER\\_00443\]](#page-120-4) [\[SWS\\_PER\\_00444\]](#page-120-5) [\[SWS\\_PER\\_00445\]](#page-121-6) [\[SWS\\_PER\\_00446\]](#page-60-4) [\[SWS\\_PER\\_00447\]](#page-49-0) [\[SWS\\_PER\\_00448\]](#page-49-1) [\[SWS\\_PER\\_00463\]](#page-50-1) [\[SWS\\_PER\\_00477\]](#page-53-2)

194 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**According to AUTOSAR Release R23-11**

[\[SWS\\_PER\\_00571\]](#page-36-9) [\[SWS\\_PER\\_00572\]](#page-53-6) [\[SWS\\_PER\\_00573\]](#page-53-7)

[\[SWS\\_PER\\_00479\]](#page-53-4) [\[SWS\\_PER\\_00518\]](#page-68-5) [\[SWS\\_PER\\_00533\]](#page-71-3)

<span id="page-193-4"></span>**D.10.3 Deleted Specification Items in R23-11**

[SWS\_PER\_00320]

<span id="page-193-0"></span>**D.9.3 Deleted Specification Items in R22-11**

<span id="page-193-2"></span>**D.10.1 Added Specification Items in R23-11**

<span id="page-193-3"></span>**D.10.2 Changed Specification Items in R23-11**

none

<span id="page-194-0"></span>**D.10.4 Added Constraints in R23-11**

<span id="page-194-1"></span>**D.10.5 Changed Constraints in R23-11**

<span id="page-194-2"></span>**D.10.6 Deleted Constraints in R23-11**

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-51-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-51-3) [\[SWS\\_PER\\_CON-](#page-58-2)

195 of 196 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

none

none

[STR\\_00005\]](#page-58-2)

<span id="page-195-0"></span>**E Not Applicable Requirements**

*00156)*

<span id="page-195-1"></span>**[SWS\_PER\_NA]** dThese requirements are not applicable to this specification.c*(RS\_- PER\_NA, RS\_AP\_00111, RS\_AP\_00114, RS\_AP\_00116, RS\_AP\_00124, RS\_AP\_- 00130, RS\_AP\_00133, RS\_AP\_00138, RS\_AP\_00142, RS\_AP\_00148, RS\_AP\_- 00150, RS\_AP\_00151, RS\_AP\_00152, RS\_AP\_00154, RS\_AP\_00155, RS\_AP\_-*