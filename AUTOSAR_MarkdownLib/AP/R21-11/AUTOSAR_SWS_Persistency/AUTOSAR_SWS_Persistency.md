• Clarified and extended specification

• Improved configuration of storage

• Deleted move constructors/operators

redundancy by hashes using Crypto

• Added information to application about safety related problems • Improved installation/update and

• Introduced reset and restore of

• Improved compliance with general

• Changed Document Status from

• Improved naming and consistency of classes / methods / functions /

• Introduced storage statistics

AUTOSAR concepts

Final to published

• Replaced POSIX based file access API and improved error handling and

of Persistency behavior

location and versioning • kNotInitialized was removed

symmetry of other APIs • Full support for encryption and

API

redundancy

storages

constants

1 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**Document Title** Specification of Persistency

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

• Improved naming of classes /

• Reworked installation/update • Support for parallel execution in

• Cleaned up usage of ara::core

• Introduction of ara::core types and switch to exceptionless API • Rework of redundancy approach • Support for resource limitation

• Improvements and harmonization of KeyValueStorage and FileProxy API

• Installation / update of persistent

• Introduction of AUTOSAR model

• Rework of FileProxy / Stream API

• Data types supported by KeyValueStorage API

• Security added • Redundancy added

• Initial release

2 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

methods / functions

multiple threads

concepts

data

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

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

[7 Functional Specification](#page-24-0) 25

[7.1 The Architecture of Persistency](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Persistency in the Manifest](#page-24-2) . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Key-Value Storages in the Manifest](#page-25-0) . . . . . . . . . . . . . . 26 [7.1.3 File Storages in the Manifest](#page-26-0) . . . . . . . . . . . . . . . . . . 27 [7.2 General Features of Persistency](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.1 Functional Cluster Lifecycle](#page-27-1) . . . . . . . . . . . . . . . . . . . 28 [7.2.1.1 Initialization and Shutdown of Persistency](#page-27-2) . . . . . . 28 [7.2.2 Error Handling](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.2.3 Parallel Access to Persistent Data](#page-29-0) . . . . . . . . . . . . . . . 30 [7.2.4 Security Concepts](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.2.5 Redundancy Concepts](#page-33-0) . . . . . . . . . . . . . . . . . . . . . 34 [7.2.5.1 Redundancy Types](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.2.6 Installation and Update of Persistent Data](#page-39-0) . . . . . . . . . . . 40 [7.2.6.1 Installation of Persistent Data](#page-42-0) . . . . . . . . . . . . . 43

> [7.2.6.1.1 Installation of Key-Value Storage](#page-42-1) . . . . . . . . 43 [7.2.6.1.2 Installation of File Storage](#page-43-0) . . . . . . . . . . . 44

> [7.2.6.2.1 Update of Key-Value Storage](#page-44-1) . . . . . . . . . . 45 [7.2.6.2.2 Update of File Storage](#page-45-0) . . . . . . . . . . . . . 46

[7.2.6.2 Update of Persistent Data](#page-44-0) . . . . . . . . . . . . . . . 45

[7.2.6.3 Finalization of Persistent Data after Successful Update](#page-46-0) 47 [7.2.6.4 Roll-Back of Persistent Data after Failed Update](#page-47-0) . . 48 [7.2.6.5 Removal of Persistent Data](#page-47-1) . . . . . . . . . . . . . . 48 [7.2.7 Resource Management Concepts](#page-48-0) . . . . . . . . . . . . . . . 49 [7.3 Key-Value Storage specific Features](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [7.3.1 Supported Data Types in Key-Value Storages](#page-52-0) . . . . . . . . . 53 [7.4 File Storage specific Features](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54

4 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[5.1 Protocol Layer Dependencies](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input Documents & Related Standards and Norms](#page-10-1) . . . . . . . . . . . 11 [3.2 Further Applicable Specifications](#page-10-2) . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Known Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Constraints on Configuration](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Direct Access to Storage Hardware](#page-11-3) . . . . . . . . . . . . . . . . . . . . 12

[7.4.1 Access to Additional Information about Files](#page-57-0) . . . . . . . . . 58

[8.1.4.1.1 SharedHandle::SharedHandle](#page-65-2) . . . . . . . . . 66 [8.1.4.1.2 SharedHandle::operator=](#page-66-0) . . . . . . . . . . . . 67 [8.1.4.1.3 SharedHandle::operator bool](#page-67-0) . . . . . . . . . . 68 [8.1.4.1.4 SharedHandle::Operator->](#page-67-1) . . . . . . . . . . . 68 [8.1.4.1.5 SharedHandle::Operator\\*](#page-68-0) . . . . . . . . . . . . 69

[8.1.4.2.1 UniqueHandle::UniqueHandle](#page-69-1) . . . . . . . . . 70 [8.1.4.2.2 UniqueHandle::operator=](#page-70-0) . . . . . . . . . . . . 71 [8.1.4.2.3 UniqueHandle::operator bool](#page-70-1) . . . . . . . . . . 71 [8.1.4.2.4 UniqueHandle::Operator->](#page-71-0) . . . . . . . . . . . 72 [8.1.4.2.5 UniqueHandle::Operator\\*](#page-71-1) . . . . . . . . . . . . 72

[8.1.5.4.1 PerException::PerException](#page-75-1) . . . . . . . . . . 76

[8.1.5.5.1 PerErrorDomain::Errc](#page-76-0) . . . . . . . . . . . . . . 77 [8.1.5.5.2 PerErrorDomain::Exception](#page-76-1) . . . . . . . . . . . 77 [8.1.5.5.3 PerErrorDomain::PerErrorDomain](#page-76-2) . . . . . . . 77 [8.1.5.5.4 PerErrorDomain::Name](#page-77-0) . . . . . . . . . . . . . 78 [8.1.5.5.5 PerErrorDomain::Message](#page-77-1) . . . . . . . . . . . 78 [8.1.5.5.6 PerErrorDomain::ThrowAsException](#page-78-0) . . . . . . 79

[8.1.5.5 PerErrorDomain Class](#page-75-2) . . . . . . . . . . . . . . . . . 76

[8.2 Key-Value Storage](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.2.1 OpenKeyValueStorage](#page-79-1) . . . . . . . . . . . . . . . . . . . . . 80 [8.2.2 RecoverKeyValueStorage](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [8.2.3 ResetKeyValueStorage](#page-80-1) . . . . . . . . . . . . . . . . . . . . . 81 [8.2.4 GetCurrentKeyValueStorageSize](#page-81-0) . . . . . . . . . . . . . . . . 82 [8.2.5 KeyValueStorage Class](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [8.2.5.1 KeyValueStorage::KeyValueStorage](#page-82-1) . . . . . . . . . 83 [8.2.5.2 KeyValueStorage::operator=](#page-83-0) . . . . . . . . . . . . . . 84

5 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[8.1.4.2 UniqueHandle Class](#page-69-0) . . . . . . . . . . . . . . . . . . 70

[8.1.5 Errors](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.1.5.1 PerErrc](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.1.5.2 GetPerDomain](#page-74-0) . . . . . . . . . . . . . . . . . . . . . 75 [8.1.5.3 MakeErrorCode](#page-74-1) . . . . . . . . . . . . . . . . . . . . . 75 [8.1.5.4 PerException Class](#page-75-0) . . . . . . . . . . . . . . . . . . . 76

[8 API Specification](#page-58-0) 59

[8.1 General Features of Persistency](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.1 ara::core Types](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.2 Update and Removal of Persistent Data](#page-59-0) . . . . . . . . . . . . 60 [8.1.2.1 RegisterApplicationDataUpdateCallback](#page-59-1) . . . . . . . 60 [8.1.2.2 UpdatePersistency](#page-59-2) . . . . . . . . . . . . . . . . . . . 60 [8.1.2.3 ResetPersistency](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [8.1.3 Redundancy Handling](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . 63 [8.1.3.1 RecoveryReportKind](#page-62-1) . . . . . . . . . . . . . . . . . . 63 [8.1.3.2 RegisterRecoveryReportCallback](#page-63-0) . . . . . . . . . . . 64 [8.1.4 Handle Classes](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.1.4.1 SharedHandle Class](#page-65-1) . . . . . . . . . . . . . . . . . . 66

[8.2.5.3 KeyValueStorage::~KeyValueStorage](#page-84-0) . . . . . . . . . 85 [8.2.5.4 KeyValueStorage::GetAllKeys](#page-84-1) . . . . . . . . . . . . . 85 [8.2.5.5 KeyValueStorage::KeyExists](#page-84-2) . . . . . . . . . . . . . . 85 [8.2.5.6 KeyValueStorage::GetValue](#page-85-0) . . . . . . . . . . . . . . 86 [8.2.5.7 KeyValueStorage::SetValue](#page-86-0) . . . . . . . . . . . . . . 87 [8.2.5.8 KeyValueStorage::RemoveKey](#page-87-0) . . . . . . . . . . . . 88 [8.2.5.9 KeyValueStorage::RecoverKey](#page-87-1) . . . . . . . . . . . . 88 [8.2.5.10 KeyValueStorage::ResetKey](#page-88-0) . . . . . . . . . . . . . . 89 [8.2.5.11 KeyValueStorage::RemoveAllKeys](#page-89-0) . . . . . . . . . . 90 [8.2.5.12 KeyValueStorage::SyncToStorage](#page-90-0) . . . . . . . . . . 91 [8.2.5.13 KeyValueStorage::DiscardPendingChanges](#page-90-1) . . . . . 91

[8.3 File Storage](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.3.1 OpenFileStorage](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.3.2 RecoverAllFiles](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.3.3 ResetAllFiles](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.3.4 GetCurrentFileStorageSize](#page-94-0) . . . . . . . . . . . . . . . . . . . 95 [8.3.5 OpenMode](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.3.6 operator| for FileStorage::OpenMode](#page-95-1) . . . . . . . . . . . . . 96 [8.3.7 operator|= for FileStorage::OpenMode](#page-96-0) . . . . . . . . . . . . . 97 [8.3.8 FileCreationState](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.3.9 FileModificationState](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.10 FileInfo](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.3.10.1 FileInfo.creationTime](#page-98-0) . . . . . . . . . . . . . . . . . . 99 [8.3.10.2 FileInfo.modificationTime](#page-98-1) . . . . . . . . . . . . . . . 99 [8.3.10.3 FileInfo.accessTime](#page-98-2) . . . . . . . . . . . . . . . . . . 99 [8.3.10.4 FileInfo.fileCreationState](#page-99-0) . . . . . . . . . . . . . . . . 100 [8.3.10.5 FileInfo.fileModificationState](#page-99-1) . . . . . . . . . . . . . . 100 [8.3.11 FileStorage Class](#page-99-2) . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.3.11.1 FileStorage::FileStorage](#page-100-0) . . . . . . . . . . . . . . . . 101 [8.3.11.2 FileStorage::operator=](#page-100-1) . . . . . . . . . . . . . . . . . 101 [8.3.11.3 FileStorage::~FileStorage](#page-101-0) . . . . . . . . . . . . . . . 102 [8.3.11.4 FileStorage::GetAllFileNames](#page-101-1) . . . . . . . . . . . . . 102 [8.3.11.5 FileStorage::DeleteFile](#page-102-0) . . . . . . . . . . . . . . . . . 103 [8.3.11.6 FileStorage::FileExists](#page-103-0) . . . . . . . . . . . . . . . . . 104 [8.3.11.7 FileStorage::RecoverFile](#page-103-1) . . . . . . . . . . . . . . . . 104 [8.3.11.8 FileStorage::ResetFile](#page-104-0) . . . . . . . . . . . . . . . . . 105 [8.3.11.9 FileStorage::GetCurrentFileSize](#page-105-0) . . . . . . . . . . . . 106 [8.3.11.10 FileStorage::GetFileInfo](#page-106-0) . . . . . . . . . . . . . . . . 107 [8.3.11.11 FileStorage::OpenFileReadWrite](#page-106-1) . . . . . . . . . . . 107 [8.3.11.12 FileStorage::OpenFileReadOnly](#page-109-0) . . . . . . . . . . . 110 [8.3.11.13 FileStorage::OpenFileWriteOnly](#page-111-0) . . . . . . . . . . . . 112 [8.3.12 Origin](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.3.13 ReadAccessor Class](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . 116 [8.3.13.1 ReadAccessor::ReadAccessor](#page-115-1) . . . . . . . . . . . . 116 [8.3.13.2 ReadAccessor::operator=](#page-116-0) . . . . . . . . . . . . . . . 117 [8.3.13.3 ReadAccessor::~ReadAccessor](#page-116-1) . . . . . . . . . . . 117

[8.3.13.4 ReadAccessor::PeekChar](#page-117-0) . . . . . . . . . . . . . . . 118 [8.3.13.5 ReadAccessor::PeekByte](#page-117-1) . . . . . . . . . . . . . . . 118 [8.3.13.6 ReadAccessor::GetChar](#page-118-0) . . . . . . . . . . . . . . . . 119 [8.3.13.7 ReadAccessor::GetByte](#page-118-1) . . . . . . . . . . . . . . . . 119 [8.3.13.8 ReadAccessor::ReadText](#page-119-0) . . . . . . . . . . . . . . . 120 [8.3.13.9 ReadAccessor::ReadBinary](#page-120-0) . . . . . . . . . . . . . . 121 [8.3.13.10 ReadAccessor::ReadLine](#page-121-0) . . . . . . . . . . . . . . . 122 [8.3.13.11 ReadAccessor::GetSize](#page-122-0) . . . . . . . . . . . . . . . . 123 [8.3.13.12 ReadAccessor::GetPosition](#page-123-0) . . . . . . . . . . . . . . 124 [8.3.13.13 ReadAccessor::SetPosition](#page-123-1) . . . . . . . . . . . . . . 124 [8.3.13.14 ReadAccessor::MovePosition](#page-123-2) . . . . . . . . . . . . . 124 [8.3.13.15 ReadAccessor::IsEof](#page-124-0) . . . . . . . . . . . . . . . . . . 125 [8.3.14 ReadWriteAccessor Class](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [8.3.14.1 ReadWriteAccessor::ReadWriteAccessor](#page-125-1) . . . . . . 126 [8.3.14.2 ReadWriteAccessor::SyncToFile](#page-125-2) . . . . . . . . . . . 126 [8.3.14.3 ReadWriteAccessor::SetFileSize](#page-126-0) . . . . . . . . . . . 127 [8.3.14.4 ReadWriteAccessor::WriteText](#page-126-1) . . . . . . . . . . . . 127 [8.3.14.5 ReadWriteAccessor::WriteBinary](#page-127-0) . . . . . . . . . . . 128 [8.3.14.6 ReadWriteAccessor::operator<<](#page-128-0) . . . . . . . . . . . 129

[9 Service Interfaces](#page-129-0) 130

[A Mentioned Class Tables](#page-130-0) 131

[B Platform Extension API \(normative\)](#page-149-0) 150

[C Interfaces to Other Functional Clusters \(informative\)](#page-150-0) 151

[D History of Constraints and Specification Items](#page-151-0) 152

[to AUTOSAR Release 17-03](#page-151-1) . . . . . . . . . . . . . . . . . . . . . . . . 152 [D.1.1 Added Traceables in 17-03](#page-151-2) . . . . . . . . . . . . . . . . . . . 152 [D.1.2 Changed Traceables in 17-03](#page-151-3) . . . . . . . . . . . . . . . . . . 152 [D.1.3 Deleted Traceables in 17-03](#page-151-4) . . . . . . . . . . . . . . . . . . 152

[to AUTOSAR Release 17-10](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . . . 153 [D.2.1 Added Traceables in 17-10](#page-152-1) . . . . . . . . . . . . . . . . . . . 153 [D.2.2 Changed Traceables in 17-10](#page-152-2) . . . . . . . . . . . . . . . . . . 153 [D.2.3 Deleted Traceables in 17-10](#page-152-3) . . . . . . . . . . . . . . . . . . 153

[to AUTOSAR Release 18-03](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . . 154 [D.3.1 Added Traceables in 18-03](#page-153-1) . . . . . . . . . . . . . . . . . . . 154 [D.3.2 Changed Traceables in 18-03](#page-153-2) . . . . . . . . . . . . . . . . . . 154 [D.3.3 Deleted Traceables in 18-03](#page-153-3) . . . . . . . . . . . . . . . . . . 154

[to AUTOSAR Release 18-10](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . 155 [D.4.1 Added Traceables in 18-10](#page-154-1) . . . . . . . . . . . . . . . . . . . 155

[D.1 Constraint and Specification Item History of this Document According](#page-151-1)

[D.2 Constraint and Specification Item History of this Document According](#page-152-0)

[D.3 Constraint and Specification Item History of this Document According](#page-153-0)

[D.4 Constraint and Specification Item History of this Document According](#page-154-0)

[D.4.2 Changed Traceables in 18-10](#page-154-2) . . . . . . . . . . . . . . . . . . 155 [D.4.3 Deleted Traceables in 18-10](#page-154-3) . . . . . . . . . . . . . . . . . . 155

[to AUTOSAR Release 19-03](#page-155-0) . . . . . . . . . . . . . . . . . . . . . . . . 156 [D.5.1 Added Traceables in 19-03](#page-155-1) . . . . . . . . . . . . . . . . . . . 156 [D.5.2 Changed Traceables in 19-03](#page-155-2) . . . . . . . . . . . . . . . . . . 156 [D.5.3 Deleted Traceables in 19-03](#page-155-3) . . . . . . . . . . . . . . . . . . 156

[to AUTOSAR Release R19-11](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . 157 [D.6.1 Added Traceables in R19-11](#page-156-1) . . . . . . . . . . . . . . . . . . 157 [D.6.2 Changed Traceables in R19-11](#page-156-2) . . . . . . . . . . . . . . . . . 157 [D.6.3 Deleted Traceables in R19-11](#page-156-3) . . . . . . . . . . . . . . . . . 157

[to AUTOSAR Release R20-11](#page-156-4) . . . . . . . . . . . . . . . . . . . . . . . 157 [D.7.1 Added Traceables in R20-11](#page-156-5) . . . . . . . . . . . . . . . . . . 157 [D.7.2 Changed Traceables in R20-11](#page-157-0) . . . . . . . . . . . . . . . . . 158 [D.7.3 Deleted Traceables in R20-11](#page-157-1) . . . . . . . . . . . . . . . . . 158

[to AUTOSAR Release R21-11](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . 159 [D.8.1 Added Traceables in R21-11](#page-158-1) . . . . . . . . . . . . . . . . . . 159 [D.8.2 Changed Traceables in R21-11](#page-158-2) . . . . . . . . . . . . . . . . . 159 [D.8.3 Deleted Traceables in R21-11](#page-159-0) . . . . . . . . . . . . . . . . . 160

[D.5 Constraint and Specification Item History of this Document According](#page-155-0)

[D.6 Constraint and Specification Item History of this Document According](#page-156-0)

[D.7 Constraint and Specification Item History of this Document According](#page-156-4)

[D.8 Constraint and Specification Item History of this Document According](#page-158-0)

[E Not Applicable Requirements](#page-160-0) 161

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

data is available over boot and ignition cycles.

This document is the software specification of the [Persistency](#page-9-1) [functional](#page-9-2) [cluster](#page-9-2) within the [Adaptive Platform](#page-9-3). The [Persistency](#page-9-1) [functional clus-](#page-9-2)

[Persistency](#page-9-1) offers mechanisms to [Adaptive Applications](#page-9-4) and other [func](#page-9-2)[tional clusters](#page-9-2) to store information in the non-volatile memory of a machine. The

The [Persistency](#page-9-1) will typically be implemented as a library that runs within a [Pro-](#page-145-0)

9 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[ter](#page-9-2) will be referenced as [Persistency](#page-9-1) in the remainder of this document.

[cess](#page-145-0) of an [Adaptive Application](#page-9-4), with the rights of that [Process](#page-145-0).

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym Description** FS [File Storage](#page-9-5) KVS [Key-Value Storage](#page-9-6)

**Terms Description**

[tency](#page-9-1) that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

[\[1\]](#page-10-3).

The glossary below includes acronyms and abbreviations relevant to the [Persis-](#page-9-1)

<span id="page-9-4"></span>Adaptive Application Refers to the [Adaptive Application](#page-9-4) defined in [\[1\]](#page-10-3).

<span id="page-9-12"></span><span id="page-9-9"></span>Execution Manifest Refers to the [Execution Manifest](#page-9-12) defined in [\[1\]](#page-10-3). File A binary or text [file](#page-9-9) to be stored in a [File Storage](#page-9-5).

<span id="page-9-2"></span>Functional Cluster Refers to the [Functional Cluster](#page-9-2) defined in [\[1\]](#page-10-3).

[-Value Storage](#page-9-6).

<span id="page-9-6"></span>Key-Value Storage A set of [key-value pairs](#page-9-8) that are stored persistently.

by one [Process](#page-145-0).

one [Process](#page-145-0).

<span id="page-9-19"></span><span id="page-9-18"></span>Service Interface Refers to the [Service Interface](#page-9-18) defined in [\[1\]](#page-10-3). Software Package Refers to the [Software Package](#page-9-19) defined in [\[1\]](#page-10-3).

[storages](#page-9-10).

[age](#page-9-6).

<span id="page-9-5"></span>[Storage](#page-9-5). File Storage A set of [files](#page-9-9) that are stored persistently.

[Storage](#page-9-5).

<span id="page-9-7"></span><span id="page-9-3"></span>Adaptive Platform Refers to the AUTOSAR [Adaptive Platform](#page-9-3) defined in [\[1\]](#page-10-3). Adaptive Platform Foundation Refers to the [Adaptive Platform Foundation](#page-9-7) defined in

<span id="page-9-11"></span>Element Refers to either a [key-value pair](#page-9-8) of a [Key-Value Storage](#page-9-6)

<span id="page-9-13"></span>File Name The [file name](#page-9-13) uniquely identifies a [file](#page-9-9) within a [File](#page-9-5)

<span id="page-9-17"></span>Integrity [Persistency](#page-9-1) distinguishes data integrity, which is ensured by

<span id="page-9-15"></span>Key The [key](#page-9-15) uniquely identifies a [key-value pair](#page-9-8) within a [Key-](#page-9-6)

<span id="page-9-8"></span>Key-Value Pair A key with an associated value, to be stored in a [Key-Value](#page-9-6)

<span id="page-9-1"></span>Persistency The [functional cluster](#page-9-2) described in this document, which

<span id="page-9-14"></span>Redundancy Redundancy is used by [Persistency](#page-9-1) to ensure the [in-](#page-9-17)

allow to repair corrupted data.

<span id="page-9-10"></span>Storage Refers to either a [Key-Value Storage](#page-9-6) or a [File Storage](#page-9-5).

<span id="page-9-20"></span>Value A [value](#page-9-20) of a [key-value pair](#page-9-8) stored in a [Key-Value Stor-](#page-9-6)

10 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-9-16"></span>[ages](#page-9-5) and [Key-Value Storages](#page-9-6). Persistent Data Data that is stored in the persistent memory that can be accessed

[Storage](#page-9-6) together with the type of the value.

or a [file](#page-9-9) of a [File Storage](#page-9-5). Used in the specification where

the configured [redundancy](#page-9-14), from structural integrity, i.e. the readability of the structure of a [Key-Value Storage](#page-9-6) or [File](#page-9-5)

handles [persistent data](#page-9-16) of AUTOSAR [Adaptive Appli](#page-9-4)[cations](#page-9-4) and other [functional clusters](#page-9-2) in [File Stor-](#page-9-5)

[Persistency](#page-9-1) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-145-0)es is not supported as the data is owned exclusively by

[tegrity](#page-9-17) of stored data. It can be configured to use replication of stored data, CRCs, or Hashes. Typically, only replication will

Used in the specification where something applies to all kinds of

something applies to all kinds of [storage](#page-9-10) [elements](#page-9-11).

<span id="page-10-0"></span>**3 Related Documentation**

<span id="page-10-4"></span>[2] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-10-8"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-10-10"></span>[8] General Requirements specific to Adaptive Platform

<span id="page-10-12"></span>[10] Specification of Platform Types for Adaptive Platform

AUTOSAR provides a core specification [\[2\]](#page-10-4) which is also applicable for the [Persis](#page-9-1)[tency](#page-9-1). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for implementation

11 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-10-2"></span>**3.2 Further Applicable Specifications**

<span id="page-10-6"></span>[4] Specification of Execution Management

AUTOSAR\_TR\_Glossary

<span id="page-10-5"></span>[3] Specification of Manifest

<span id="page-10-7"></span>[5] Specification of Cryptography

<span id="page-10-9"></span>[7] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

of the [Persistency](#page-9-1).

<span id="page-10-11"></span>[9] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_SWS\_Cryptography

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-11-0"></span>**4 Constraints and Assumptions**

• Although a [Key-Value Storage](#page-9-6) and [File Storage](#page-9-5) can be configured as write-only, the current API always allows read access. Read access is even possible when a [file](#page-9-9) has been opened with [ara::per::FileStorage::Open-](#page-112-0)

There are several constraints on the [Persistency](#page-9-1) configuration that need to be observed by the tooling which creates/processes this part of the [Execution Manifest](#page-9-12).

Modern embedded controllers use flash memory and similar hardware to store data. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses.

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash driver that takes care of wear leveling, such that a typical implementation of the [Per](#page-9-1)[sistency](#page-9-1) will not have to care about the wear leveling. This use case is therefore not

12 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

In the end, the cell will produce arbitrary values on each read access.

<span id="page-11-1"></span>**4.1 Known Limitations**

[FileWriteOnly](#page-112-0).

<span id="page-11-2"></span>**4.2 Constraints on Configuration**

<span id="page-11-3"></span>**4.3 Direct Access to Storage Hardware**

These constraints are defined in [\[3\]](#page-10-5).

over the whole memory area.

described in any detail in this specification.

<span id="page-12-0"></span>**5 Dependencies to Other Functional Clusters**

creates an implicit dependency on the Execution Management [\[4\]](#page-10-6).

with the Update and Configuration Management [\[6\]](#page-10-8).

The [Persistency](#page-9-1) is (at least partially) compiled as part of an [Executable](#page-132-0) of an [Adaptive Application](#page-9-4), and therefore also executed as part of a [Process](#page-145-0), which

For the implementation of redundancy and security purposes, the [Persistency](#page-9-1) ac-

For the installation, update, and deletion of persisted data, the [Persistency](#page-9-1) interacts

13 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-12-1"></span>**5.1 Protocol Layer Dependencies**

cesses services of the Cryptography [\[5\]](#page-10-7).

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-3"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-13-4"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-13-2"></span>**[RS\_AP\_00119]** Return values / application errors.

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

compatible with C++14.

Platform shall support source code portability for AUTOSAR

<span id="page-13-5"></span><span id="page-13-1"></span>**[RS\_AP\_00115]** Public namespaces. [\[SWS\\_PER\\_00002\]](#page-27-3) **[RS\_AP\_00116]** Header file name. [\[SWS\\_PER\\_NA\]](#page-160-1)

The following table references the requirements specified in the AUTOSAR RS Persistency [\[7\]](#page-10-9) and the AUTOSAR RS General [\[8\]](#page-10-10), and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means

14 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_NA\]](#page-160-1)

[\[SWS\\_PER\\_NA\]](#page-160-1)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00313\]](#page-76-3) [\[SWS\\_PER\\_00314\]](#page-77-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00325\]](#page-83-2) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00329\]](#page-101-3) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00352\]](#page-74-3) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00416\]](#page-116-3) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1)

[\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00434\]](#page-96-2)

[\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00313\]](#page-76-3) [\[SWS\\_PER\\_00314\]](#page-77-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00324\]](#page-83-3) [\[SWS\\_PER\\_00325\]](#page-83-2) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00328\]](#page-100-4) [\[SWS\\_PER\\_00329\]](#page-101-3) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00350\]](#page-78-1) [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00352\]](#page-74-3) [\[SWS\\_PER\\_00355\]](#page-75-3) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00373\]](#page-69-3) [\[SWS\\_PER\\_00374\]](#page-70-4) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00415\]](#page-116-4) [\[SWS\\_PER\\_00416\]](#page-116-3) [\[SWS\\_PER\\_00417\]](#page-116-5) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00434\]](#page-96-2) [\[SWS\\_PER\\_00438\]](#page-106-3) [\[SWS\\_PER\\_00459\]](#page-82-3) [\[SWS\\_PER\\_00460\]](#page-100-5) [\[SWS\\_PER\\_00461\]](#page-115-3)

[\[SWS\\_PER\\_00438\]](#page-106-3)

[\[SWS\\_PER\\_00462\]](#page-125-4)

15 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**Requirement Description Satisfied by**

<span id="page-14-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4)

[\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00350\]](#page-78-1) [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00355\]](#page-75-3) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00434\]](#page-96-2) [\[SWS\\_PER\\_00438\]](#page-106-3)

[\[SWS\\_PER\\_00311\]](#page-73-2) [\[SWS\\_PER\\_00312\]](#page-75-4) [\[SWS\\_PER\\_00339\]](#page-82-4) [\[SWS\\_PER\\_00340\]](#page-99-3) [\[SWS\\_PER\\_00342\]](#page-115-4) [\[SWS\\_PER\\_00343\]](#page-125-5) [\[SWS\\_PER\\_00354\]](#page-75-5) [\[SWS\\_PER\\_00359\]](#page-69-4) [\[SWS\\_PER\\_00362\]](#page-65-4) [\[SWS\\_PER\\_00411\]](#page-76-4) [\[SWS\\_PER\\_00412\]](#page-76-5) [\[SWS\\_PER\\_00432\]](#page-62-2) [\[SWS\\_PER\\_00435\]](#page-96-3) [\[SWS\\_PER\\_00436\]](#page-97-2)

[\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00311\]](#page-73-2) [\[SWS\\_PER\\_00312\]](#page-75-4) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3)

[\[SWS\\_PER\\_00437\]](#page-97-3)

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-84-4) [\[SWS\\_PER\\_00046\]](#page-86-1)

<span id="page-15-2"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-114-1) [\[SWS\\_PER\\_00147\]](#page-95-3)

<span id="page-15-1"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4)

16 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-15-3"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_PER\\_NA\]](#page-160-1)

[\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00354\]](#page-75-5) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00438\]](#page-106-3)

[\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00353\]](#page-28-1) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00438\]](#page-106-3) [\[SWS\\_PER\\_00472\]](#page-28-2) [\[SWS\\_PER\\_00473\]](#page-28-3) [\[SWS\\_PER\\_00474\]](#page-28-4) [\[SWS\\_PER\\_00475\]](#page-28-5)

[\[SWS\\_PER\\_00476\]](#page-28-6)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3)

**Requirement Description Satisfied by**

<span id="page-16-1"></span>**[RS\_AP\_00129]** Public types defined by

functional clusters shall be

implementation without dynamic

17 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

designed to allow

memory allocation.

<span id="page-16-0"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2)

[\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00417\]](#page-116-5) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00438\]](#page-106-3) [\[SWS\\_PER\\_00459\]](#page-82-3) [\[SWS\\_PER\\_00460\]](#page-100-5) [\[SWS\\_PER\\_00461\]](#page-115-3)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00313\]](#page-76-3) [\[SWS\\_PER\\_00314\]](#page-77-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00352\]](#page-74-3) [\[SWS\\_PER\\_00355\]](#page-75-3) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00360\]](#page-71-2)

[\[SWS\\_PER\\_00462\]](#page-125-4)

[\[SWS\\_PER\\_NA\]](#page-160-1)

**Requirement Description Satisfied by**

<span id="page-17-1"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-17-0"></span>**[RS\_AP\_00132]** noexcept behavior of API

environment.

functions

shall represent a rich and modern programming

[\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00417\]](#page-116-5) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00438\]](#page-106-3)

[\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00330\]](#page-101-4)

[\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2)

[\[SWS\\_PER\\_00339\]](#page-82-4) [\[SWS\\_PER\\_00340\]](#page-99-3) [\[SWS\\_PER\\_00342\]](#page-115-4) [\[SWS\\_PER\\_00343\]](#page-125-5) [\[SWS\\_PER\\_00459\]](#page-82-3) [\[SWS\\_PER\\_00460\]](#page-100-5) [\[SWS\\_PER\\_00461\]](#page-115-3) [\[SWS\\_PER\\_00462\]](#page-125-4)

[\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00302\]](#page-52-1) [\[SWS\\_PER\\_00303\]](#page-52-2) [\[SWS\\_PER\\_00304\]](#page-52-3) [\[SWS\\_PER\\_00309\]](#page-29-1) [\[SWS\\_PER\\_00335\]](#page-93-2)

[\[SWS\\_PER\\_00417\]](#page-116-5)

[\[SWS\\_PER\\_00431\]](#page-113-0)

**Requirement Description Satisfied by**

<span id="page-18-3"></span>**[RS\_AP\_00134]** noexcept behavior of class

<span id="page-18-2"></span>**[RS\_AP\_00146]** Classes whose construction

<span id="page-18-0"></span>**[RS\_PER\_00001]** Persistency shall support

<span id="page-18-1"></span>**[RS\_AP\_00144]** Availability of a named

destructors

constructor.

framework.

requires interaction by the ARA

19 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

storage of persistent data

[\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00425\]](#page-30-0) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00434\]](#page-96-2) [\[SWS\\_PER\\_00494\]](#page-50-1) [\[SWS\\_PER\\_00495\]](#page-51-0) [\[SWS\\_PER\\_00499\]](#page-51-1) [\[SWS\\_PER\\_00501\]](#page-51-2) [\[SWS\\_PER\\_00502\]](#page-51-3) [\[SWS\\_PER\\_00503\]](#page-52-4) [\[SWS\\_PER\\_00534\]](#page-51-4) [\[SWS\\_PER\\_00535\]](#page-52-5)

[\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00324\]](#page-83-3) [\[SWS\\_PER\\_00325\]](#page-83-2) [\[SWS\\_PER\\_00339\]](#page-82-4) [\[SWS\\_PER\\_00359\]](#page-69-4) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00362\]](#page-65-4) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00373\]](#page-69-3) [\[SWS\\_PER\\_00374\]](#page-70-4) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00459\]](#page-82-3) [\[SWS\\_PER\\_00496\]](#page-51-5) [\[SWS\\_PER\\_00497\]](#page-51-6) [\[SWS\\_PER\\_00498\]](#page-51-7)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00146\]](#page-114-1) [\[SWS\\_PER\\_00147\]](#page-95-3) [\[SWS\\_PER\\_00331\]](#page-50-3) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00496\]](#page-51-5) [\[SWS\\_PER\\_00497\]](#page-51-6) [\[SWS\\_PER\\_00498\]](#page-51-7) [\[SWS\\_PER\\_00499\]](#page-51-1) [\[SWS\\_PER\\_00501\]](#page-51-2) [\[SWS\\_PER\\_00502\]](#page-51-3) [\[SWS\\_PER\\_00504\]](#page-52-6) [\[SWS\\_PER\\_00505\]](#page-52-7) [\[SWS\\_PER\\_00534\]](#page-51-4) [\[SWS\\_PER\\_00535\]](#page-52-5)

[\[SWS\\_PER\\_00506\]](#page-50-2)

**Requirement Description Satisfied by**

<span id="page-19-0"></span>**[RS\_PER\_00002]** Persistency shall support to

<span id="page-19-1"></span>**[RS\_PER\_00003]** Persistency shall support

instance

retrieve data that has been persistently stored on a platform

identification of data using a

20 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

unique identifier

[\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00328\]](#page-100-4) [\[SWS\\_PER\\_00329\]](#page-101-3) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00340\]](#page-99-3) [\[SWS\\_PER\\_00342\]](#page-115-4) [\[SWS\\_PER\\_00343\]](#page-125-5) [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00415\]](#page-116-4) [\[SWS\\_PER\\_00416\]](#page-116-3) [\[SWS\\_PER\\_00417\]](#page-116-5) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00434\]](#page-96-2) [\[SWS\\_PER\\_00435\]](#page-96-3) [\[SWS\\_PER\\_00436\]](#page-97-2) [\[SWS\\_PER\\_00437\]](#page-97-3) [\[SWS\\_PER\\_00438\]](#page-106-3) [\[SWS\\_PER\\_00440\]](#page-57-1) [\[SWS\\_PER\\_00441\]](#page-98-3) [\[SWS\\_PER\\_00442\]](#page-98-4) [\[SWS\\_PER\\_00443\]](#page-98-5) [\[SWS\\_PER\\_00444\]](#page-99-4) [\[SWS\\_PER\\_00445\]](#page-99-5) [\[SWS\\_PER\\_00457\]](#page-54-0) [\[SWS\\_PER\\_00458\]](#page-57-2) [\[SWS\\_PER\\_00460\]](#page-100-5) [\[SWS\\_PER\\_00461\]](#page-115-3) [\[SWS\\_PER\\_00462\]](#page-125-4) [\[SWS\\_PER\\_00507\]](#page-53-1) [\[SWS\\_PER\\_00508\]](#page-53-2) [\[SWS\\_PER\\_00509\]](#page-53-3) [\[SWS\\_PER\\_00510\]](#page-53-4) [\[SWS\\_PER\\_00511\]](#page-53-5) [\[SWS\\_PER\\_00512\]](#page-54-1) [\[SWS\\_PER\\_00513\]](#page-54-2) [\[SWS\\_PER\\_00514\]](#page-54-3) [\[SWS\\_PER\\_00515\]](#page-54-4) [\[SWS\\_PER\\_00516\]](#page-55-0) [\[SWS\\_PER\\_00517\]](#page-55-1) [\[SWS\\_PER\\_00518\]](#page-55-2) [\[SWS\\_PER\\_00519\]](#page-55-3) [\[SWS\\_PER\\_00520\]](#page-55-4) [\[SWS\\_PER\\_00521\]](#page-55-5) [\[SWS\\_PER\\_00522\]](#page-55-6) [\[SWS\\_PER\\_00523\]](#page-55-7) [\[SWS\\_PER\\_00524\]](#page-55-8) [\[SWS\\_PER\\_00525\]](#page-56-0) [\[SWS\\_PER\\_00526\]](#page-56-1) [\[SWS\\_PER\\_00527\]](#page-56-2) [\[SWS\\_PER\\_00528\]](#page-56-3) [\[SWS\\_PER\\_00529\]](#page-56-4) [\[SWS\\_PER\\_00530\]](#page-56-5) [\[SWS\\_PER\\_00531\]](#page-56-6) [\[SWS\\_PER\\_00532\]](#page-57-3) [\[SWS\\_PER\\_00533\]](#page-57-4)

[\[SWS\\_PER\\_00210\]](#page-31-1) [\[SWS\\_PER\\_00211\]](#page-31-2) [\[SWS\\_PER\\_00449\]](#page-31-3) [\[SWS\\_PER\\_00450\]](#page-32-0) [\[SWS\\_PER\\_00451\]](#page-32-1) [\[SWS\\_PER\\_00464\]](#page-31-4) [\[SWS\\_PER\\_00465\]](#page-31-5) [\[SWS\\_PER\\_00466\]](#page-32-2) [\[SWS\\_PER\\_00467\]](#page-32-3) [\[SWS\\_PER\\_00468\]](#page-32-4)

**Requirement Description Satisfied by**

to file-like structures

<span id="page-20-1"></span>**[RS\_PER\_00004]** Persistency shall support access

<span id="page-20-0"></span>**[RS\_PER\_00005]** Persistency shall support

encryption/decryption of

21 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

persistent data

[\[SWS\\_PER\\_00221\]](#page-33-1) [\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00432\]](#page-62-2) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00439\]](#page-37-2) [\[SWS\\_PER\\_00447\]](#page-38-1) [\[SWS\\_PER\\_00448\]](#page-38-2) [\[SWS\\_PER\\_00480\]](#page-35-0) [\[SWS\\_PER\\_00481\]](#page-35-1) [\[SWS\\_PER\\_00482\]](#page-35-2) [\[SWS\\_PER\\_00483\]](#page-35-3) [\[SWS\\_PER\\_00484\]](#page-36-0) [\[SWS\\_PER\\_00485\]](#page-36-1) [\[SWS\\_PER\\_00486\]](#page-36-2) [\[SWS\\_PER\\_00487\]](#page-36-3) [\[SWS\\_PER\\_00488\]](#page-36-4) [\[SWS\\_PER\\_00489\]](#page-37-3) [\[SWS\\_PER\\_00490\]](#page-37-4)

[\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00439\]](#page-37-2) [\[SWS\\_PER\\_00447\]](#page-38-1) [\[SWS\\_PER\\_00448\]](#page-38-2) [\[SWS\\_PER\\_00452\]](#page-33-3) [\[SWS\\_PER\\_00453\]](#page-34-0) [\[SWS\\_PER\\_00454\]](#page-34-1) [\[SWS\\_PER\\_00455\]](#page-34-2) [\[SWS\\_PER\\_00456\]](#page-34-3) [\[SWS\\_PER\\_00477\]](#page-34-4) [\[SWS\\_PER\\_00478\]](#page-34-5)

[\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00210\]](#page-31-1) [\[SWS\\_PER\\_00211\]](#page-31-2) [\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00252\]](#page-42-2) [\[SWS\\_PER\\_00253\]](#page-42-3) [\[SWS\\_PER\\_00254\]](#page-42-4) [\[SWS\\_PER\\_00265\]](#page-43-1) [\[SWS\\_PER\\_00266\]](#page-43-2) [\[SWS\\_PER\\_00267\]](#page-43-3) [\[SWS\\_PER\\_00275\]](#page-45-1) [\[SWS\\_PER\\_00277\]](#page-45-2) [\[SWS\\_PER\\_00281\]](#page-46-1) [\[SWS\\_PER\\_00283\]](#page-46-2) [\[SWS\\_PER\\_00304\]](#page-52-3) [\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00320\]](#page-48-1) [\[SWS\\_PER\\_00321\]](#page-48-2) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00378\]](#page-40-0) [\[SWS\\_PER\\_00379\]](#page-40-1) [\[SWS\\_PER\\_00380\]](#page-41-1) [\[SWS\\_PER\\_00382\]](#page-42-5) [\[SWS\\_PER\\_00383\]](#page-42-6) [\[SWS\\_PER\\_00384\]](#page-42-7) [\[SWS\\_PER\\_00385\]](#page-43-4) [\[SWS\\_PER\\_00386\]](#page-44-2) [\[SWS\\_PER\\_00387\]](#page-44-3) [\[SWS\\_PER\\_00388\]](#page-44-4) [\[SWS\\_PER\\_00389\]](#page-44-5) [\[SWS\\_PER\\_00390\]](#page-45-3) [\[SWS\\_PER\\_00391\]](#page-45-4)

[\[SWS\\_PER\\_00479\]](#page-34-6)

**Requirement Description Satisfied by**

recovery mechanisms if persistent data was corrupted

shall be configurable

22 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

persistent memory

detection of data corruption in

<span id="page-21-1"></span>**[RS\_PER\_00008]** Persistency shall support

<span id="page-21-2"></span>**[RS\_PER\_00009]** Persistency shall support data

<span id="page-21-0"></span>**[RS\_PER\_00010]** The layout of persistent data

[\[SWS\\_PER\\_00392\]](#page-45-5) [\[SWS\\_PER\\_00393\]](#page-45-6) [\[SWS\\_PER\\_00394\]](#page-46-3) [\[SWS\\_PER\\_00395\]](#page-46-4) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00439\]](#page-37-2) [\[SWS\\_PER\\_00447\]](#page-38-1) [\[SWS\\_PER\\_00448\]](#page-38-2) [\[SWS\\_PER\\_00449\]](#page-31-3) [\[SWS\\_PER\\_00450\]](#page-32-0) [\[SWS\\_PER\\_00451\]](#page-32-1) [\[SWS\\_PER\\_00463\]](#page-39-1) [\[SWS\\_PER\\_00464\]](#page-31-4) [\[SWS\\_PER\\_00465\]](#page-31-5) [\[SWS\\_PER\\_00466\]](#page-32-2) [\[SWS\\_PER\\_00467\]](#page-32-3) [\[SWS\\_PER\\_00468\]](#page-32-4) [\[SWS\\_PER\\_00469\]](#page-39-2) [\[SWS\\_PER\\_00470\]](#page-39-3) [\[SWS\\_PER\\_00471\]](#page-39-4)

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-40-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-40-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-43-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-43-6)

[\[SWS\\_PER\\_00493\]](#page-49-0)

[\[SWS\\_PER\\_00471\]](#page-39-4)

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-40-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-40-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-43-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-43-6)

[\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00275\]](#page-45-1) [\[SWS\\_PER\\_00277\]](#page-45-2) [\[SWS\\_PER\\_00281\]](#page-46-1) [\[SWS\\_PER\\_00283\]](#page-46-2) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00378\]](#page-40-0) [\[SWS\\_PER\\_00379\]](#page-40-1) [\[SWS\\_PER\\_00380\]](#page-41-1) [\[SWS\\_PER\\_00386\]](#page-44-2) [\[SWS\\_PER\\_00387\]](#page-44-3) [\[SWS\\_PER\\_00388\]](#page-44-4) [\[SWS\\_PER\\_00389\]](#page-44-5) [\[SWS\\_PER\\_00390\]](#page-45-3) [\[SWS\\_PER\\_00391\]](#page-45-4) [\[SWS\\_PER\\_00392\]](#page-45-5) [\[SWS\\_PER\\_00393\]](#page-45-6) [\[SWS\\_PER\\_00394\]](#page-46-3) [\[SWS\\_PER\\_00395\]](#page-46-4) [\[SWS\\_PER\\_00463\]](#page-39-1) [\[SWS\\_PER\\_00469\]](#page-39-2) [\[SWS\\_PER\\_00470\]](#page-39-3) [\[SWS\\_PER\\_00471\]](#page-39-4)

[\[SWS\\_PER\\_00378\]](#page-40-0) [\[SWS\\_PER\\_00396\]](#page-47-2) [\[SWS\\_PER\\_00463\]](#page-39-1) [\[SWS\\_PER\\_00469\]](#page-39-2) [\[SWS\\_PER\\_00470\]](#page-39-3) [\[SWS\\_PER\\_00471\]](#page-39-4)

[\[SWS\\_PER\\_00446\]](#page-46-5) [\[SWS\\_PER\\_00463\]](#page-39-1) [\[SWS\\_PER\\_00470\]](#page-39-3) [\[SWS\\_PER\\_00471\]](#page-39-4)

[\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00424\]](#page-122-1)

[\[SWS\\_PER\\_00320\]](#page-48-1) [\[SWS\\_PER\\_00321\]](#page-48-2) [\[SWS\\_PER\\_00491\]](#page-48-3) [\[SWS\\_PER\\_00492\]](#page-48-4)

[\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00252\]](#page-42-2) [\[SWS\\_PER\\_00253\]](#page-42-3) [\[SWS\\_PER\\_00254\]](#page-42-4) [\[SWS\\_PER\\_00265\]](#page-43-1) [\[SWS\\_PER\\_00266\]](#page-43-2) [\[SWS\\_PER\\_00267\]](#page-43-3) [\[SWS\\_PER\\_00379\]](#page-40-1) [\[SWS\\_PER\\_00380\]](#page-41-1) [\[SWS\\_PER\\_00382\]](#page-42-5) [\[SWS\\_PER\\_00383\]](#page-42-6) [\[SWS\\_PER\\_00384\]](#page-42-7) [\[SWS\\_PER\\_00385\]](#page-43-4) [\[SWS\\_PER\\_00463\]](#page-39-1) [\[SWS\\_PER\\_00469\]](#page-39-2) [\[SWS\\_PER\\_00470\]](#page-39-3)

**Requirement Description Satisfied by**

ensure and limit the amount of storage used by persisted data

installation of persistent data

<span id="page-22-4"></span>**[RS\_PER\_00011]** Persistency shall be able to

<span id="page-22-0"></span>**[RS\_PER\_00012]** Persistency shall support

<span id="page-22-1"></span>**[RS\_PER\_00013]** Persistency shall support update

<span id="page-22-2"></span>**[RS\_PER\_00014]** Persistency shall support

<span id="page-22-3"></span>**[RS\_PER\_00016]** Persistency shall support

<span id="page-22-5"></span>**[RS\_PER\_00017]** Persistency shall be able to

of persistent data

roll-back of persistent data

finalization of an update of

report the amount of currently

23 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

persistent data

used storage

[\[SWS\\_PER\\_00408\]](#page-27-4) [\[SWS\\_PER\\_00409\]](#page-27-5)

[\[SWS\\_PER\\_00410\]](#page-27-6)

**Requirement Description Satisfied by**

initialization and shutdown

24 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-23-0"></span>**[RS\_PER\_00018]** Persistency shall support central

<span id="page-24-0"></span>**7 Functional Specification**

directory of a file system).

<span id="page-24-1"></span>**7.1 The Architecture of Persistency**

The [Persistency](#page-9-1) offers two different mechanisms to access persistent memory: [Key-Value Storages](#page-9-6) offer access to a set of [keys](#page-9-15) with associated [values](#page-9-20) (similar to a database), while [File Storages](#page-9-5) offer access to a set of [files](#page-9-9) (similar to a

The typical usage of the [Persistency](#page-9-1) within an [Adaptive Application](#page-9-4) is depicted in [Figure](#page-24-3) [7.1.](#page-24-3) As shown there, an [Adaptive Application](#page-9-4) can use a combination of multiple [Key-Value Storages](#page-9-6) and multiple [File Storages](#page-9-5). Of course,

> «process» Adaptive Application

«subsystem,entity» Persistency

> «entity» File Storage D

> «entity» File Storage C

+ File\_D1 + File\_D2 + File\_Dn

<span id="page-24-3"></span>**Figure 7.1: Typical usage of [Persistency](#page-9-1) within an [Adaptive Application](#page-9-4)**

The [Persistency](#page-9-1) usage of an [Adaptive Application](#page-9-4) is modeled in the [Exe](#page-9-12)[cution Manifest](#page-9-12) (furtheron simply referred to as the "[manifest](#page-9-12)") as part of the [AdaptiveApplicationSwComponentType](#page-130-1)s of an [Executable](#page-132-0). The model has two principal parts: The application design information, aggregated by the [Persis](#page-140-0)[tencyKeyValueStorageInterface](#page-140-0) and the [PersistencyFileStorageInter](#page-138-0)[face](#page-138-0), and the deployment information, aggregated by the [PersistencyKeyVal-](#page-140-1)

25 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

+ File\_C1 + File\_C2 + File\_Cn

the same applies to other [functional clusters](#page-9-2) using [Persistency](#page-9-1).

«entity» Key-Value Storage A + Key\_A1 = Value\_A1 + Key\_A2 = Value\_A2 + Key\_An = Value\_An

«entity» Key-Value Storage B + Key\_B1 = Value\_B1 + Key\_B2 = Value\_B2 + Key\_Bn = Value\_Bn

<span id="page-24-2"></span>**7.1.1 Persistency in the Manifest**

[ueStorage](#page-140-1) and the [PersistencyFileStorage](#page-138-1).

The API specification holds the classes [ara::per::KeyValueStorage](#page-82-5) and [ara:-](#page-99-6) [:per::FileStorage](#page-99-6) for access to a [Key-Value Storage](#page-9-6) or a [File Storage](#page-9-5), respectively. The global functions of these classes receive the identifier (the fully qualified [shortName](#page-147-0) path) of a [PortPrototype](#page-144-0) typed by a [PersistencyInterface](#page-139-0) as an ara::core::InstanceSpecifier input parameter (see [subsection](#page-79-1) [8.2.1](#page-79-1) and [subsection](#page-92-1) [8.3.1\)](#page-92-1). Depending on the nature of the [PortPrototype](#page-144-0), the [Key-Value](#page-9-6)

**Read Only** if the [PortPrototype](#page-144-0) is instantiated as [RPortPrototype](#page-146-0), or

**Write Only** if the [PortPrototype](#page-144-0) is instantiated as [PPortPrototype](#page-133-1).

[PersistencyKeyValueStorage](#page-140-1) and [PersistencyFileStorage](#page-138-1).

**Read/Write** if the [PortPrototype](#page-144-0) is instantiated as [PRPortPrototype](#page-133-0), or

The [manifest](#page-9-12) contains separate deployment data for each [Process](#page-145-0) that references the [Executable](#page-132-0). The [Process](#page-145-0) is bound to the deployment data by specialization of the class [PersistencyPortPrototypeToDeploymentMapping](#page-141-0), which refers to a [PortPrototype](#page-144-0) typed by a [PersistencyInterface](#page-139-0), a [PersistencyDeploy-](#page-135-0)

For simplification reasons, the information that applies to both the [Key-Value Stor](#page-9-6)[ages](#page-9-6) and the [File Storages](#page-9-5) is collected in base classes in the [manifest](#page-9-12), namely in [PersistencyInterface](#page-139-0) for [PersistencyKeyValueStorageInterface](#page-140-0) and [PersistencyFileStorageInterface](#page-138-0), and in [PersistencyDeployment](#page-135-0) for

Likewise, the common information about [key-value pairs](#page-9-8) and [files](#page-9-9) is collected in [PersistencyInterfaceElement](#page-139-1) for [PersistencyDataElement](#page-134-0) and [Per](#page-137-0)[sistencyFileElement](#page-137-0), and in [PersistencyDeploymentElement](#page-135-1) for [Persis-](#page-139-2)

And the link between application design and deployment information, represented by [PersistencyPortPrototypeToDeploymentMapping](#page-141-0), is specialized as [Persis](#page-141-1)[tencyPortPrototypeToKeyValueStorageMapping](#page-141-1) and [PersistencyPort-](#page-141-2)

Every [Key-Value Storage](#page-9-6) is represented by a [PortPrototype](#page-144-0) typed by a [Per](#page-140-0)[sistencyKeyValueStorageInterface](#page-140-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-130-1), and by a [PersistencyKeyVal](#page-140-1)[ueStorage](#page-140-1) containing deployment information. Every [Key-Value Storage](#page-9-6) can hold multiple [key-value pairs](#page-9-8). [Key-value pairs](#page-9-8) can be added and removed at run-time by the [Adaptive Application](#page-9-4) using the [Persistency](#page-9-1) API (see [sub-](#page-86-0)

26 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[Storage](#page-9-6) or [File Storage](#page-9-5) will be accessible as:

[ment](#page-135-0), and the [Process](#page-145-0).

**Usage of base classes in the manifest**

[tencyKeyValuePair](#page-139-2) and [PersistencyFile](#page-137-1).

[PrototypeToFileStorageMapping](#page-141-2).

<span id="page-25-0"></span>**7.1.2 Key-Value Storages in the Manifest**

[subsection](#page-86-0) [8.2.5.7](#page-86-0) and [subsubsection](#page-87-0) [8.2.5.8\)](#page-87-0).

A [Key-Value Storage](#page-9-6) with predefined [key-value pairs](#page-9-8) can be deployed with default data during installation or update of an [Adaptive Application](#page-9-4). This operation is (indirectly) triggered by the Update and Configuration Management [\[6\]](#page-10-8) during installation or update using the deployment information and data provided by the [software package](#page-9-19) of the [Adaptive Application](#page-9-4). See [subsection](#page-39-0) [7.2.6.](#page-39-0)

The link between application design and deployment information of a [Key-](#page-9-6) [-Value Storage](#page-9-6) is represented by [PersistencyPortPrototypeToKeyVal](#page-141-1)[ueStorageMapping](#page-141-1), which refers to a [PortPrototype](#page-144-0) typed by a [Persis](#page-140-0)[tencyKeyValueStorageInterface](#page-140-0), the corresponding [PersistencyKeyVal-](#page-140-1)

Every [File Storage](#page-9-5) is represented by a [PortPrototype](#page-144-0) typed by a [Persis](#page-138-0)[tencyFileStorageInterface](#page-138-0) in the application design for the respective [Adap](#page-130-1)[tiveApplicationSwComponentType](#page-130-1), and by a [PersistencyFileStorage](#page-138-1) containing deployment information. Every [File Storage](#page-9-5) can hold multiple [files](#page-9-9) as described in [\[3\]](#page-10-5). Similar to the [key-value pairs](#page-9-8) mentioned above, [files](#page-9-9) can be created and deleted at run-time by the [Adaptive Application](#page-9-4) using the [Persis](#page-9-1)[tency](#page-9-1) API (see [subsubsection](#page-106-1) [8.3.11.11,](#page-106-1) [subsubsection](#page-111-0) [8.3.11.13,](#page-111-0) and [subsubsec-](#page-102-0)

A [File Storage](#page-9-5) with predefined [files](#page-9-9) with initial content can be deployed during installation or update. This operation is also (indirectly) triggered by the Update and Configuration Management [\[6\]](#page-10-8). All needed deployment information and [files](#page-9-9) come with the [software package](#page-9-19) of the [Adaptive Application](#page-9-4). See [subsec-](#page-39-0)

The link between application design and deployment information of a [File Storage](#page-9-5) is represented by [PersistencyPortPrototypeToFileStorageMapping](#page-141-2), which refers to a [PortPrototype](#page-144-0) typed by a [PersistencyFileStorageInterface](#page-138-0), the

27 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

corresponding [PersistencyFileStorage](#page-138-1), and a [Process](#page-145-0).

[ueStorage](#page-140-1), and a [Process](#page-145-0).

[tion](#page-102-0) [8.3.11.5\)](#page-102-0).

[tion](#page-39-0) [7.2.6.](#page-39-0)

<span id="page-26-0"></span>**7.1.3 File Storages in the Manifest**

<span id="page-27-0"></span>**7.2 General Features of Persistency**

the C++ namespace ara::per.c*[\(RS\\_AP\\_00115\)](#page-13-1)*

<span id="page-27-2"></span>**7.2.1.1 Initialization and Shutdown of Persistency**

(i.e. the [Adaptive Platform Foundation](#page-9-7)).

<span id="page-27-1"></span>**7.2.1 Functional Cluster Lifecycle**

tures shall be freed.c*[\(RS\\_PER\\_00018\)](#page-23-0)*

tialize was called.c*[\(RS\\_PER\\_00018\)](#page-23-0)*

*[PER\\_00018\)](#page-23-0)*

such eventualities.

<span id="page-27-3"></span>**[SWS\_PER\_00002]** dAll specified classes within the [Persistency](#page-9-1) shall reside within

Using ara::core::Initialize and ara::core::Deinitialize, the application can start and shut down all [functional clusters](#page-9-2) with direct ARA interfaces

<span id="page-27-4"></span>**[SWS\_PER\_00408]** dWhen ara::core::Initialize is called, the [Persistency](#page-9-1) shall read in the [manifest](#page-9-12) information and prepare the access structures to all [Key-](#page-9-6) [-Value Storages](#page-9-6) and [File Storages](#page-9-5) that are defined in the [manifest](#page-9-12).c*[\(RS\\_-](#page-23-0)*

<span id="page-27-5"></span>**[SWS\_PER\_00409]** dWhen ara::core::Deinitialize is called, the [Persis](#page-9-1)[tency](#page-9-1) shall implicitly ensure that all open [files](#page-9-9) of all [File Storages](#page-9-5) are persisted as though [ara::per::ReadWriteAccessor::SyncToFile](#page-125-6) was called and closed as though the [ara::per::UniqueHandle](#page-69-5)s were destructed, and that not persisted [values](#page-9-20) in all [Key-Value Storages](#page-9-6) are dropped as though [ara::per::KeyVal](#page-90-4)[ueStorage::DiscardPendingChanges](#page-90-4) was called. Afterwards, all access struc-

The [application](#page-9-4) is expected not to call any API of [Persistency](#page-9-1) (directly or indirectly through other [functional clusters](#page-9-2)) before ara::core::Initialize or after ara::core::Deinitialize, but [Persistency](#page-9-1) needs to protect itself against

<span id="page-27-6"></span>**[SWS\_PER\_00410]**{DRAFT} dAll functions of [Persistency](#page-9-1) and all methods of its classes shall call ara::core::Abort when they are called after static initialization but before ara::core::Initialize was called or after ara::core::Deini-

Error handling in [Persistency](#page-9-1) is aligned with the guidelines described in [\[2\]](#page-10-4). To this end, the [Persistency](#page-9-1) has to implement a set of standard classes and APIs, which

<span id="page-28-2"></span>**[SWS\_PER\_00472]** d[Persistency](#page-9-1) shall use the error codes defined in [ara::per:-](#page-73-3) [:PerErrc](#page-73-3) to report problems to the calling [application](#page-9-4) via ara::core::Result. Vendors of [Persistency](#page-9-1) may add their own errors to [ara::per::PerErrc](#page-73-3), using

[ara::per::PerErrc](#page-73-3) belongs to the [ara::per::PerErrorDomain](#page-76-6), which can be

<span id="page-28-3"></span>**[SWS\_PER\_00473]** d[ara::per::GetPerDomain](#page-74-4) shall return the global [ara::-](#page-76-6)

To create its own [Persistency](#page-9-1) error codes, the [application](#page-9-4) may use [ara::-](#page-74-5)

<span id="page-28-4"></span>**[SWS\_PER\_00474]** d[ara::per::MakeErrorCode](#page-74-5) shall return an ara::core::- ErrorCode when called with an error code from [ara::per::PerErrc](#page-73-3).c*[\(RS\\_AP\\_-](#page-16-0)*

<span id="page-28-1"></span>**[SWS\_PER\_00353]** d[ara::per::PerErrorDomain::Name](#page-77-4) shall return the NUL-

<span id="page-28-5"></span>**[SWS\_PER\_00475]** d[ara::per::PerErrorDomain::Message](#page-77-5) shall return the error message associated with the passed ara::core::ErrorCode.c*[\(RS\\_AP\\_00128\)](#page-16-0)*

The whole [Persistency](#page-9-1) API has been designed to be exception-less. If an [ap](#page-9-4)[plication](#page-9-4) prefers to use exceptions, it may use [ara::per::PerErrorDomain:-](#page-78-2) [:ThrowAsException](#page-78-2), or simply ara::core::ErrorCode::ThrowAsException.

<span id="page-28-6"></span>**[SWS\_PER\_00476]** d[ara::per::PerErrorDomain::ThrowAsException](#page-78-2) shall throw an [ara::per::PerException](#page-75-6) that is created from the passed error code.c

29 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-28-0"></span>**7.2.2 Error Handling**

are described in this section.

[per::MakeErrorCode](#page-74-5).

*[00128\)](#page-16-0)*

*[\(RS\\_AP\\_00128\)](#page-16-0)*

codes above 255.c*[\(RS\\_AP\\_00128\)](#page-16-0)*

used by an [application](#page-9-4) to classify returned errors.

[per::PerErrorDomain](#page-76-6) object.c*[\(RS\\_AP\\_00128\)](#page-16-0)*

terminated string "Per".c*[\(RS\\_AP\\_00128\)](#page-16-0)*

<span id="page-29-0"></span>**7.2.3 Parallel Access to Persistent Data**

(e.g. using ara::com).

[Interfaces](#page-9-18) for communication.

[cardPendingChanges](#page-90-4).

on open [files](#page-9-9).

*[\(RS\\_PER\\_00001\)](#page-18-0)*

According to [\[9\]](#page-10-11), the [persistent data](#page-9-16) is local to one [Process](#page-145-0). Therefore, [Per](#page-9-1)[sistency](#page-9-1) will never share [persistent data](#page-9-16) between two (or more) [Process](#page-145-0)es, even of the same [Executable](#page-132-0). The background of this decision is that [Persistency](#page-9-1) should not provide an additional communication path for [applications](#page-9-4) besides the mechanisms provided by the [functional cluster](#page-9-2) Communication Management

<span id="page-29-1"></span>**[SWS\_PER\_00309]** d[Persistent data](#page-9-16) shall always be local to one [Process](#page-145-0).c

If [persistent data](#page-9-16) needs to be accessed by multiple [Process](#page-145-0)es (of the same or different [applications](#page-9-4)), it is the duty of the application designer to provide [Service](#page-9-18)

[Persistency](#page-9-1) is, on the other hand, prepared to handle concurrent access from multiple threads of the same [application](#page-9-4), running in the context of the same [Process](#page-145-0). To create shared access to a [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5), either the [ara::per::SharedHandle](#page-65-5) returned by [ara::per::OpenKeyValueStorage](#page-79-3) and [ara::per::OpenFileStorage](#page-92-3) can be passed on (i.e. copied) to another thread, or [ara::per::OpenKeyValueStorage](#page-79-3) and [ara::per::OpenFileStorage](#page-92-3) can be called in independent threads for the same [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5), respectively. All operations of the [Key-Value Storage](#page-9-6) and [File Storage](#page-9-5) support concurrent access from multiple threads, though operations like [ara::per::Recov](#page-80-4)[erKeyValueStorage](#page-80-4) and [ara::per::ResetKeyValueStorage](#page-80-5) or [ara::per:-](#page-93-4) [:RecoverAllFiles](#page-93-4) and [ara::per::ResetAllFiles](#page-94-2) will only succeed when the

Access to single [key-value pairs](#page-9-8) of a [Key-Value Storage](#page-9-6) is possible from multiple threads at the same time, because the operation of [ara::](#page-85-2) [per::KeyValueStorage::GetValue](#page-85-2) and [ara::per::KeyValueStorage::-](#page-86-2) [SetValue](#page-86-2) are atomic, as are those of [ara::per::KeyValueStorage::Re](#page-87-4)[moveKey](#page-87-4), [ara::per::KeyValueStorage::RemoveAllKeys](#page-89-2), [ara::per::Key-](#page-90-5)[ValueStorage::SyncToStorage](#page-90-5), and [ara::per::KeyValueStorage::Dis-](#page-90-4)

Access to single [files](#page-9-9) of a [File Storage](#page-9-5) cannot be shared between multiple threads, because it would be impossible to synchronize read and write accesses and the corresponding change of the seek position in a [file](#page-9-9). Accordingly, the [ara::](#page-69-5) [per::UniqueHandle](#page-69-5) returned by the [OpenFile\\*](#page-106-4) APIs can only be moved to another thread, and trying to open an already opened [file](#page-9-9) will fail. Likewise, operations like [ara::per::FileStorage::DeleteFile](#page-102-2), [ara::per::FileStorage::Re](#page-104-2)[coverFile](#page-104-2), and [ara::per::FileStorage::ResetFile](#page-104-3) will also not be possible

[Files](#page-9-9) are implicitly closed when their [ara::per::UniqueHandle](#page-69-5) goes out of

30 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

scope, or when the [File Storage](#page-9-5) to which they belong is closed.

corresponding [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) is not opened.

<span id="page-30-0"></span>**[SWS\_PER\_00425]** dWhen a [File Storage](#page-9-5) is closed, because all related [ara:-](#page-65-5) [:per::SharedHandle](#page-65-5)s go out of scope, any [files](#page-9-9) which are still open are also

Accessing a [ara::per::UniqueHandle](#page-69-5) of a [file](#page-9-9) of a closed [File Storage](#page-9-5) will

31 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

closed.c*[\(RS\\_PER\\_00001\)](#page-18-0)*

result in undefined behavior.

<span id="page-31-0"></span>**7.2.4 Security Concepts**

[storage](#page-9-10).

stallation.

*[00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

*[00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

*[00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

*[00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

*[RS\\_PER\\_00010\)](#page-21-0)*

The [Persistency](#page-9-1) supports encryption and authentication of data stored in a [Key-](#page-9-6) [-Value Storage](#page-9-6) or [File Storage](#page-9-5). Whether encryption and/or authentication is applied, is decided at deployment time. The [application](#page-9-4) is not aware of this fact.

In general, a [storage](#page-9-10) or an [element](#page-9-11) of a [storage](#page-9-10) are encrypted after the creation of the [storage](#page-9-10) and when the [storage](#page-9-10) is saved, and are decrypted when a [storage](#page-9-10) is opened. The signed hash used for the authentication of a [storage](#page-9-10) is likewise verified when opening a [storage](#page-9-10), and calculated during installation or when saving a

In case of a read-only [storage](#page-9-10), encryption is done only once during installation. A signed hash used for authentication of a read-only [storage](#page-9-10) (or an [ele](#page-9-11)[ment](#page-9-11) therein) is either provided as [PersistencyDeploymentToCryptoKeySlot-](#page-136-0)[Mapping](#page-136-0).[verificationHash](#page-136-1) (or [PersistencyDeploymentElementToCrypto-](#page-136-2)[KeySlotMapping](#page-136-2).[verificationHash](#page-136-3)) in the [manifest](#page-9-12), or calculated during in-

<span id="page-31-1"></span>**[SWS\_PER\_00210]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-136-0) exists in the [manifest](#page-9-12), and [PersistencyDeploymentToCryptoKeySlot-](#page-136-0)[Mapping](#page-136-0).[keySlotUsage](#page-136-4) is set to [encryption](#page-132-1), the [Persistency](#page-9-1) shall encrypt all data related to the [storage](#page-9-10) before storing it to the persistent memory.c*[\(RS\\_PER\\_-](#page-20-0)*

<span id="page-31-4"></span>**[SWS\_PER\_00464]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-136-2)[Mapping](#page-136-2) exists in the [manifest](#page-9-12), and [PersistencyDeploymentElementTo-](#page-136-2)[CryptoKeySlotMapping](#page-136-2).[keySlotUsage](#page-136-5) is set to [encryption](#page-132-1), the [Persistency](#page-9-1) shall encrypt the [element](#page-9-11) data before storing it to the persistent memory.c*[\(RS\\_PER\\_-](#page-20-0)*

<span id="page-31-2"></span>**[SWS\_PER\_00211]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-136-0) exists in the [manifest](#page-9-12), and [PersistencyDeploymentToCryptoKeySlot-](#page-136-0)[Mapping](#page-136-0).[keySlotUsage](#page-136-4) is set to [encryption](#page-132-1), the [Persistency](#page-9-1) shall decrypt all data related to the [storage](#page-9-10) after reading it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-20-0)*

<span id="page-31-5"></span>**[SWS\_PER\_00465]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-136-2)[Mapping](#page-136-2) exists in the [manifest](#page-9-12), and [PersistencyDeploymentElementTo-](#page-136-2)[CryptoKeySlotMapping](#page-136-2).[keySlotUsage](#page-136-5) is set to [encryption](#page-132-1), the [Persistency](#page-9-1) shall decrypt the [element](#page-9-11) data after reading it from persistent memory.c*[\(RS\\_PER\\_-](#page-20-0)*

<span id="page-31-3"></span>**[SWS\_PER\_00449]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-136-0) exists in the [manifest](#page-9-12), and [PersistencyDeploymentToCryptoKeySlot-](#page-136-0)[Mapping](#page-136-0).[keySlotUsage](#page-136-4) is set to [verification](#page-132-2), the [Persistency](#page-9-1) shall sign all data related to the [storage](#page-9-10) before storing it to the persistent memory.c*[\(RS\\_PER\\_-](#page-20-0)*

<span id="page-32-2"></span>**[SWS\_PER\_00466]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-136-2)[Mapping](#page-136-2) exists in the [manifest](#page-9-12), and [PersistencyDeploymentElementTo-](#page-136-2)[CryptoKeySlotMapping](#page-136-2).[keySlotUsage](#page-136-5) is set to [verification](#page-132-2), the [Persis](#page-9-1)[tency](#page-9-1) shall sign the [element](#page-9-11) data before storing it to the persistent memory.c*[\(RS\\_-](#page-20-0)*

<span id="page-32-0"></span>**[SWS\_PER\_00450]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-136-0) exists in the [manifest](#page-9-12), and [PersistencyDeploymentToCryptoKeySlot-](#page-136-0)[Mapping](#page-136-0).[keySlotUsage](#page-136-4) is set to [verification](#page-132-2), the [Persistency](#page-9-1) shall verify the signature of all data related to the [storage](#page-9-10) after reading it from persistent memory.c

<span id="page-32-3"></span>**[SWS\_PER\_00467]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-136-2)[Mapping](#page-136-2) exists in the [manifest](#page-9-12), and [PersistencyDeploymentElementTo-](#page-136-2)[CryptoKeySlotMapping](#page-136-2).[keySlotUsage](#page-136-5) is set to [verification](#page-132-2), the [Persis](#page-9-1)[tency](#page-9-1) shall verify the signature of the [element](#page-9-11) data after reading it from persistent

<span id="page-32-1"></span>**[SWS\_PER\_00451]** dIf [PersistencyDeploymentToCryptoKeySlotMapping](#page-136-0)[.](#page-136-1) [verificationHash](#page-136-1) is available, the [Persistency](#page-9-1) shall use this hash to verify all

<span id="page-32-4"></span>**[SWS\_PER\_00468]** dIf [PersistencyDeploymentElementToCryptoKeySlot-](#page-136-2)[Mapping](#page-136-2).[verificationHash](#page-136-3) is available, the [Persistency](#page-9-1) shall use this hash to

The [Persistency](#page-9-1) will use the services of the Cryptography [\[5\]](#page-10-7) for encryption and decryption and for creating and verifying signed hashes. It will derive the algorithms and keys to be used from the [CryptoKeySlot](#page-131-0) referenced by [Persistency-](#page-136-0)[DeploymentToCryptoKeySlotMapping](#page-136-0) or [PersistencyDeploymentElement-](#page-136-2)[ToCryptoKeySlotMapping](#page-136-2), and will use them for the access to the Cryptogra-

33 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

data related to the [storage](#page-9-10).c*[\(RS\\_PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

verify the [element](#page-9-11) data.c*[\(RS\\_PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

*[PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

*[\(RS\\_PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

phy.

memory.c*[\(RS\\_PER\\_00005,](#page-20-0) [RS\\_PER\\_00010\)](#page-21-0)*

<span id="page-33-0"></span>**7.2.5 Redundancy Concepts**

*[00009,](#page-21-2) [RS\\_PER\\_00010\)](#page-21-0)*

be safely assumed for M out of N.

[Storage](#page-9-5) again into a consistent state.

[\[SWS\\_PER\\_00447\]](#page-38-1).

The [Persistency](#page-9-1) shall take care of the integrity of the stored data, both for safety purposes and to prevent data loss. This can be achieved by calculating CRCs or hash values of the stored data, and by creating redundant copies. All these measures effectively create some [redundancy](#page-9-14) for the stored data. The concrete measures to be taken are configurable: The application designer can use [PersistencyInterface](#page-139-0)[.](#page-139-3) [redundancy](#page-139-3) to request [redundancy](#page-9-14) (by setting it to [redundant](#page-142-0) or [redundant-](#page-143-0)[PerElement](#page-143-0)), or use [PersistencyInterface](#page-139-0).[redundancyHandling](#page-139-4) to preselect the actual measures to be taken. During deployment, the integrator can define the actual measures taken to ensure data integrity using [PersistencyDeployment](#page-135-0).[re](#page-135-2)[dundancyHandling](#page-135-2). If [PersistencyInterface](#page-139-0).[redundancyHandling](#page-139-4) is configured, the integrator shall use it as a guidance, but may also choose other, more

<span id="page-33-2"></span>**[SWS\_PER\_00317]** dThe [Persistency](#page-9-1) shall store redundant information for every [storage](#page-9-10) represented by a [PersistencyDeployment](#page-135-0) where [Persisten](#page-135-0)[cyDeployment](#page-135-0).[redundancyHandling](#page-135-2) is configured.c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_PER\\_-](#page-21-2)*

The actual handling of the [redundancy](#page-9-14) configured during deployment is described in the following sections, see also [\[SWS\\_PER\\_00318\]](#page-37-1), [\[SWS\\_PER\\_00319\]](#page-38-0), and

<span id="page-33-1"></span>**[SWS\_PER\_00221]** d[Persistency](#page-9-1) shall check the redundant data when accessing stored data. When the stored data is corrupted, [Persistency](#page-9-1) shall try to restore it using the available [redundancy](#page-9-14). If [Persistency](#page-9-1) is not able to recover using the

Depending on the actual implementation, [Persistency](#page-9-1) might access the stored data at different times, e.g. when ara::core::Initialize is called, when a [Key-](#page-9-6) [-Value Storage](#page-9-6) is opened, or when a [file](#page-9-9) is accessed. The question whether the [redundancy](#page-9-14) is sufficient for recovery is also implementation specific and can only

When the recovery failed, the [application](#page-9-4) can choose to use [ara::per::Recov](#page-80-4)[erKeyValueStorage](#page-80-4), [ara::per::KeyValueStorage::RecoverKey](#page-88-2), [ara::](#page-93-4) [per::RecoverAllFiles](#page-93-4), or [ara::per::FileStorage::RecoverFile](#page-104-2) to recover as much as possible and set the corresponding [Key-Value Storage](#page-9-6) or [File](#page-9-5)

<span id="page-33-3"></span>**[SWS\_PER\_00452]** dWhen [ara::per::RecoverKeyValueStorage](#page-80-4) is called, [Persistency](#page-9-1) shall restore the [Key-Value Storage](#page-9-6) to a consistent state, including [redundancy](#page-9-14). First, the infrastructure of the whole [Key-Value Storage](#page-9-6) shall be restored, then [Persistency](#page-9-1) shall try to recover all [key-value pairs](#page-9-8) available in the [Key-Value Storage](#page-9-6) as described in [\[SWS\\_PER\\_00453\]](#page-34-0). Depending on available information, the whole [Key-Value Storage](#page-9-6) might be reset to the initial state as described in [\[SWS\\_PER\\_00456\]](#page-34-3), losing all updated [values](#page-9-20) of its [key-value pairs](#page-9-8), or may contain outdated [key-value pairs](#page-9-8) after the operation.c*[\(RS\\_PER\\_00009\)](#page-21-2)*

34 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

appropriate measures based on superior knowledge of the final system.

[redundancy](#page-9-14), it shall report [kValidationFailed](#page-73-4).c*[\(RS\\_PER\\_00008\)](#page-21-1)*

<span id="page-34-0"></span>**[SWS\_PER\_00453]** dWhen [ara::per::KeyValueStorage::RecoverKey](#page-88-2) is called, [Persistency](#page-9-1) shall try to restore the given [key](#page-9-15) to a consistent state, including [redundancy](#page-9-14). Depending on available information, the [key](#page-9-15) might be removed, reset to the initial [value](#page-9-20) as described in [\[SWS\\_PER\\_00477\]](#page-34-4), or might contain an outdated

<span id="page-34-1"></span>**[SWS\_PER\_00454]**{DRAFT} dWhen [ara::per::RecoverAllFiles](#page-93-4) is called, [Persistency](#page-9-1) shall restore the [File Storage](#page-9-5) to a consistent state, including [re](#page-9-14)[dundancy](#page-9-14). First, the infrastructure of the whole [File Storage](#page-9-5) shall be restored as described in [\[SWS\\_PER\\_00478\]](#page-34-5), then [Persistency](#page-9-1) shall try to recover all currently available [files](#page-9-9) as described in [\[SWS\\_PER\\_00455\]](#page-34-2). Depending on available information, the whole [File Storage](#page-9-5) might be reset to the initial state, losing all updated content of its [files](#page-9-9), or may contain outdated [files](#page-9-9) after the operation.c*[\(RS\\_PER\\_-](#page-21-2)*

<span id="page-34-2"></span>**[SWS\_PER\_00455]**{DRAFT} dWhen [ara::per::FileStorage::RecoverFile](#page-104-2) is called, [Persistency](#page-9-1) shall try to restore the given [file](#page-9-9) to a consistent state, including [redundancy](#page-9-14). Depending on available information, the [file](#page-9-9) might be removed, reset to the initial state as described in [\[SWS\\_PER\\_00479\]](#page-34-6), or might contain outdated

Or it can use [ara::per::ResetKeyValueStorage](#page-80-5), [ara::per::KeyVal](#page-88-3)[ueStorage::ResetKey](#page-88-3), [ara::per::ResetAllFiles](#page-94-2), or [ara::per::-](#page-104-3) [FileStorage::ResetFile](#page-104-3) to reset the corrupted item to the initial state according

<span id="page-34-3"></span>**[SWS\_PER\_00456]** dWhen [ara::per::ResetKeyValueStorage](#page-80-5) is called, [Per](#page-9-1)[sistency](#page-9-1) shall reset the [Key-Value Storage](#page-9-6) to the state it would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-12) information.c*[\(RS\\_PER\\_-](#page-21-2)*

<span id="page-34-4"></span>**[SWS\_PER\_00477]** dWhen [ara::per::KeyValueStorage::ResetKey](#page-88-3) is called, [Persistency](#page-9-1) shall reset the given [key](#page-9-15) to the state it would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-12) information. If the [key](#page-9-15) is not available in the [manifest](#page-9-12), the call shall fail with [kInitValueNotAvailable](#page-73-5).c*[\(RS\\_PER\\_-](#page-21-2)*

<span id="page-34-5"></span>**[SWS\_PER\_00478]** dWhen [ara::per::ResetAllFiles](#page-94-2) is called, [Persistency](#page-9-1) shall reset the [File Storage](#page-9-5) to the state it would have after installation of the [ap-](#page-9-4)

<span id="page-34-6"></span>**[SWS\_PER\_00479]** dWhen [ara::per::FileStorage::ResetFile](#page-104-3) is called, [Persistency](#page-9-1) shall reset the given [file](#page-9-9) to the state it would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-12) information. If the [file](#page-9-9) is not available in the [manifest](#page-9-12), the call shall fail with [kInitValueNotAvailable](#page-73-5).c

35 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[plication](#page-9-4) using the current [manifest](#page-9-12) information.c*[\(RS\\_PER\\_00009\)](#page-21-2)*

Of course the [application](#page-9-4) has to validate the restored data in this case.

[value](#page-9-20) after the operation.c*[\(RS\\_PER\\_00009\)](#page-21-2)*

content after the operation.c*[\(RS\\_PER\\_00009\)](#page-21-2)*

to the current [manifest](#page-9-12).

*[00009\)](#page-21-2)*

*[00009\)](#page-21-2)*

*[00009\)](#page-21-2)*

*[\(RS\\_PER\\_00009\)](#page-21-2)*

The [application](#page-9-4) may want to monitor its [storages](#page-9-10) for any problem detected by [redundancy](#page-9-14), even if [Persistency](#page-9-1) is able to recover by itself. This might be required to e.g. get an early indication of hardware problems or for safety critical [applica](#page-9-4)[tions](#page-9-4). This monitoring is supported by [Persistency](#page-9-1), which will trigger a callback function of the [application](#page-9-4) in case of any problems with the [storages](#page-9-10). To activate this monitoring, the [application](#page-9-4) has to register that callback function using

<span id="page-35-0"></span>**[SWS\_PER\_00480]**{DRAFT} dWhen [ara::per::RegisterRecoveryReport-](#page-63-2)[Callback](#page-63-2) is called, [Persistency](#page-9-1) shall register the provided function and enable reporting of [redundancy](#page-9-14) problems in all [storages](#page-9-10) of this [application](#page-9-4).c*[\(RS\\_PER\\_-](#page-21-1)*

[Persistency](#page-9-1) may check [redundancy](#page-9-14) at different places, e.g. when ara::core:- :Initialize is called, when a [storage](#page-9-10) is opened, or when [elements](#page-9-11) of the [storage](#page-9-10) are accessed. Whenever a problem is detected with [redundancy](#page-9-14), independently of the situation in which the problem appeared or whether the problem could be handled, [Persistency](#page-9-1) will inform the [application](#page-9-4) about these problems via the registered callback, stating [kKeyValueStorageRecovered](#page-62-3), [kKeyRecov](#page-62-4)[ered](#page-62-4), [kFileStorageRecovered](#page-63-3), or [kFileRecovered](#page-63-4) when recovery of a [Key-](#page-9-6) [-Value Storage](#page-9-6), a [File Storage](#page-9-5), a [key-value pair](#page-9-8), or a [file](#page-9-9) was possible, and [kKeyValueStorageRecoveryFailed](#page-62-5), [kKeyRecoveryFailed](#page-62-6), [kFileStor](#page-63-5)[ageRecoveryFailed](#page-63-5), or [kFileRecoveryFailed](#page-63-6) if not. The callback also reports the affected [storage](#page-9-10), the affected [elements](#page-9-11), and how many copies of these [ele](#page-9-11)[ments](#page-9-11) were affected (the latter only in case [PersistencyRedundancyMOutOfN](#page-144-1) is

<span id="page-35-1"></span>**[SWS\_PER\_00481]**{DRAFT} dWhen a [Key-Value Storage](#page-9-6) is accessed, and a [redundancy](#page-9-14) problem affecting the whole [Key-Value Storage](#page-9-6) is detected that cannot be handled by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-73-4) is returned), [Per](#page-9-1)[sistency](#page-9-1) shall call the registered callback with storage set to the ara::core:- :InstanceSpecifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyValueStorageRecoveryFailed](#page-62-5), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [Key-Value Storage](#page-9-6) in reportedInstances.c*[\(RS\\_-](#page-21-1)*

<span id="page-35-2"></span>**[SWS\_PER\_00482]**{DRAFT} dWhen a [Key-Value Storage](#page-9-6) is accessed, and a [redundancy](#page-9-14) problem affecting the whole [Key-Value Storage](#page-9-6) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::Instance-Specifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyVal](#page-62-3)[ueStorageRecovered](#page-62-3), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of

<span id="page-35-3"></span>**[SWS\_PER\_00483]**{DRAFT} dWhen a [File Storage](#page-9-5) is accessed, and a [redun](#page-9-14)[dancy](#page-9-14) problem affecting the whole [File Storage](#page-9-5) is detected that cannot be handled

36 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

the [Key-Value Storage](#page-9-6) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

[ara::per::RegisterRecoveryReportCallback](#page-63-2).

*[00008\)](#page-21-1)*

configured).

*[PER\\_00008\)](#page-21-1)*

by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-73-4) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileStorageRecovery-](#page-63-5)[Failed](#page-63-5), an empty ara::core::Vector for reportedElements, and an ara:- :core::Vector with the indices of the affected redundant instances of the [File](#page-9-5)

<span id="page-36-0"></span>**[SWS\_PER\_00484]**{DRAFT} dWhen a [File Storage](#page-9-5) is accessed, and a [redun](#page-9-14)[dancy](#page-9-14) problem affecting the whole [File Storage](#page-9-5) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileStorageRecovered](#page-63-3), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [File Storage](#page-9-5) in

<span id="page-36-1"></span>**[SWS\_PER\_00485]**{DRAFT} dWhen a [Key-Value Storage](#page-9-6) or one of its [keys](#page-9-15) is accessed, and a [redundancy](#page-9-14) problem affecting a set of [keys](#page-9-15) is detected that cannot be handled by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-73-4) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::Instance-Specifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyRe](#page-62-6)[coveryFailed](#page-62-6), an ara::core::Vector with the affected [keys](#page-9-15) in reportedElements, and an ara::core::Vector with the indices of the affected redundant in-

<span id="page-36-2"></span>**[SWS\_PER\_00486]**{DRAFT} dWhen a [Key-Value Storage](#page-9-6) or one of its [keys](#page-9-15) is accessed, and a [redundancy](#page-9-14) problem affecting a set of [keys](#page-9-15) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyRecovered](#page-62-4), an ara::core::Vector with the affected [keys](#page-9-15) in reportedElements, and an ara:- :core::Vector with the indices of the affected redundant instances of the [keys](#page-9-15) in

<span id="page-36-3"></span>**[SWS\_PER\_00487]**{DRAFT} dWhen a [redundancy](#page-9-14) problem of single [keys](#page-9-15) is reported according to [\[SWS\\_PER\\_00485\]](#page-36-1) or [\[SWS\\_PER\\_00486\]](#page-36-2), [Persistency](#page-9-1) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [key](#page-9-15) are affected, the [key](#page-9-15) may appear several times in reportedElements. As an optimization, if only one [key](#page-9-15) is affected, reportedElements may contain the affected [key](#page-9-15) as single entry, related to all entries

<span id="page-36-4"></span>**[SWS\_PER\_00488]**{DRAFT} dWhen a [File Storage](#page-9-5) or one of its [files](#page-9-9) is accessed, and a [redundancy](#page-9-14) problem affecting a set of [files](#page-9-9) is detected that cannot be handled by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-73-4) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::Instance-[S](#page-63-6)pecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileRecov-](#page-63-6)

37 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

stances of the [keys](#page-9-15) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

[Storage](#page-9-5) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

of reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

[eryFailed](#page-63-6), an ara::core::Vector with the affected [files](#page-9-9) in reportedElements, and an ara::core::Vector with the indices of the affected redundant in-

<span id="page-37-3"></span>**[SWS\_PER\_00489]**{DRAFT} dWhen a [File Storage](#page-9-5) or one of its [files](#page-9-9) is accessed, and a [redundancy](#page-9-14) problem affecting a set of [files](#page-9-9) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileRecovered](#page-63-4), an ara:- :core::Vector with the affected [files](#page-9-9) in reportedElements, and an ara:: core::Vector with the indices of the affected redundant instances of the [files](#page-9-9) in

<span id="page-37-4"></span>**[SWS\_PER\_00490]**{DRAFT} dWhen a [redundancy](#page-9-14) problem of single [file](#page-9-9) is reported according to [\[SWS\\_PER\\_00488\]](#page-36-4) or [\[SWS\\_PER\\_00489\]](#page-37-3), [Persistency](#page-9-1) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [file](#page-9-9) are affected, the [file](#page-9-9) may appear several times in reportedElements. As an optimization, if only one [file](#page-9-9) is affected, reportedElements may contain the affected [file](#page-9-9) as single entry, related to all en-

The type of [redundancy](#page-9-14) that is applied by the [Persistency](#page-9-1) is defined by the set of [PersistencyRedundancyHandling](#page-143-1) classes aggregated as [PersistencyDe](#page-135-0)[ployment](#page-135-0).[redundancyHandling](#page-135-2). The level to which [redundancy](#page-9-14) is applied is defined by the possible values of the [PersistencyRedundancyHandlingScopeEnum](#page-143-2), which are [persistencyRedundancyHandlingScopeStorage](#page-143-3) and [persisten](#page-143-4)[cyRedundancyHandlingScopeElement](#page-143-4) for a [Key-Value Storage](#page-9-6) and its [key-](#page-9-8)

<span id="page-37-1"></span>**[SWS\_PER\_00318]** dIn case a [PersistencyRedundancyHandling](#page-143-1) aggregated as [PersistencyDeployment](#page-135-0).[redundancyHandling](#page-135-2) is derived as [Persisten](#page-142-1)[cyRedundancyCrc](#page-142-1), the [Persistency](#page-9-1) shall calculate a CRC value when persisting the [storage](#page-9-10) or an [element](#page-9-11) of the [storage](#page-9-10) (depending on [PersistencyDeploy](#page-135-0)[ment](#page-135-0).[redundancyHandling](#page-135-2).[scope](#page-143-5)), and shall use this CRC to check the [storage](#page-9-10) or the [element](#page-9-11) when it is read back.c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_-](#page-21-0)*

<span id="page-37-2"></span>**[SWS\_PER\_00439]** d[Persistency](#page-9-1) shall calculate the CRC value using the algorithm defined by [PersistencyRedundancyCrc](#page-142-1).[algorithmFamily](#page-142-2) with the bit width defined by [PersistencyRedundancyCrc](#page-142-1).[length](#page-142-3).c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_-](#page-21-2)*

38 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[-value pairs](#page-9-8), or a [File Storage](#page-9-5) and its [files](#page-9-9), respectively.

stances of the [files](#page-9-9) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

tries of reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-21-1)*

<span id="page-37-0"></span>**7.2.5.1 Redundancy Types**

*[PER\\_00009,](#page-21-2) [RS\\_PER\\_00010\)](#page-21-0)*

*[00010\)](#page-21-0)*

<span id="page-38-0"></span>**[SWS\_PER\_00319]** dIn case a [PersistencyRedundancyHandling](#page-143-1) aggregated as [PersistencyDeployment](#page-135-0).[redundancyHandling](#page-135-2) is derived as [Persisten](#page-144-1)[cyRedundancyMOutOfN](#page-144-1), the [Persistency](#page-9-1) shall store N copies when persisting the [storage](#page-9-10) or an [element](#page-9-11) of the [storage](#page-9-10) (depending on [PersistencyDeployment](#page-135-0)[.](#page-135-2) [redundancyHandling](#page-135-2).[scope](#page-143-5)), and shall check that at least M of the N copies of the [storage](#page-9-10) or the [element](#page-9-11) are identical when it is read back. N is defined by [n](#page-144-2), and M

<span id="page-38-1"></span>**[SWS\_PER\_00447]**{DRAFT} dIn case a [PersistencyRedundancyHandling](#page-143-1) aggregated as [PersistencyDeployment](#page-135-0).[redundancyHandling](#page-135-2) is derived as [Per](#page-143-6)[sistencyRedundancyHash](#page-143-6), the [Persistency](#page-9-1) shall calculate a hash value when persisting the [storage](#page-9-10) or an [element](#page-9-11) of the [storage](#page-9-10) (depending on [Persis](#page-135-0)[tencyDeployment](#page-135-0).[redundancyHandling](#page-135-2).[scope](#page-143-5)), and shall use this hash value to check the [storage](#page-9-10) or the [element](#page-9-11) when it is read back.c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_-](#page-21-2)*

<span id="page-38-2"></span>**[SWS\_PER\_00448]**{DRAFT} d[Persistency](#page-9-1) shall calculate the hash value using the algorithm defined by [PersistencyRedundancyHash](#page-143-6).[algorithmFamily](#page-142-2) with the bit width defined by [PersistencyRedundancyHash](#page-143-6).[length](#page-142-3). If [Persisten](#page-143-6)[cyRedundancyHash](#page-143-6).[initializationVectorLength](#page-144-4) is configured, an initialization vector of this length shall be calculated containing random data and passed to the

A possible approach to calculate the hash value and the random data would be to use the Cryptography [\[5\]](#page-10-7). The integration will have to take care that the configured [PersistencyRedundancyHash](#page-143-6).[length](#page-142-3) and [PersistencyRedundancy-](#page-143-6)[Hash](#page-143-6).[initializationVectorLength](#page-144-4) are supported by the configured [Persis-](#page-143-6)

39 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

is defined by [m](#page-144-3).c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010\)](#page-21-0)*

hash algorithm.c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010\)](#page-21-0)*

[tencyRedundancyHash](#page-143-6).[algorithmFamily](#page-142-2).

*[PER\\_00009,](#page-21-2) [RS\\_PER\\_00010\)](#page-21-0)*

<span id="page-39-0"></span>**7.2.6 Installation and Update of Persistent Data**

[tive Applications](#page-9-4) with the following phases:

• Update of already installed software

• Installation of new software

• Removal of installed software

sion information in a central location.

*[00013,](#page-22-1) [RS\\_PER\\_00014,](#page-22-2) [RS\\_PER\\_00016\)](#page-22-3)*

*[00014,](#page-22-2) [RS\\_PER\\_00016\)](#page-22-3)*

*[00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_00013,](#page-22-1) [RS\\_PER\\_00014\)](#page-22-2)*

The Update and Configuration Management [\[6\]](#page-10-8) handles the life cycle of [Adap-](#page-9-4)

For all these phases, [persistent data](#page-9-16) needs to be handled alongside the application. The [Adaptive Application](#page-9-4) may trigger this handling explicitly by calling [ara::per::UpdatePersistency](#page-59-5) during the verification phase that follows the installation or update, or rely on the [Persistency](#page-9-1) to do this implicitly when [per](#page-9-16)[sistent data](#page-9-16) is accessed ([ara::per::OpenKeyValueStorage](#page-79-3)/[ara::per::-](#page-92-3) [OpenFileStorage](#page-92-3)). In both cases, the [Persistency](#page-9-1) will compare the stored [man](#page-9-12)[ifest](#page-9-12) version against the current [manifest](#page-9-12) version, and perform the required action.

[Persistency](#page-9-1) stores information about already installed [storages](#page-9-10) together with ver-

<span id="page-39-1"></span>**[SWS\_PER\_00463]**{DRAFT} d[Persistency](#page-9-1) shall store information about the installed [Key-Value Storages](#page-9-6) and [File Storages](#page-9-5) in the location denoted by [ProcessToMachineMapping](#page-146-1).[persistencyCentralStorageURI](#page-146-2) of the [Pro](#page-146-1)[cessToMachineMapping](#page-146-1) that refers to the [Process](#page-145-0) that is referenced by [Persis](#page-141-0)[tencyPortPrototypeToDeploymentMapping](#page-141-0)s. It shall also store the current [manifest](#page-9-12) version in this location.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_-](#page-22-1)*

<span id="page-39-2"></span>**[SWS\_PER\_00469]** dWhen [ara::per::UpdatePersistency](#page-59-5) is called, the [Per](#page-9-1)[sistency](#page-9-1) shall follow [\[SWS\\_PER\\_00382\]](#page-42-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-44-2) and [\[SWS\\_PER\\_00387\]](#page-44-3) (for update), or [\[SWS\\_PER\\_00396\]](#page-47-2) (for roll-back) for each [stor](#page-9-10)[age](#page-9-10) configured as [PersistencyDeployment](#page-135-0) in the deployment data.c*[\(RS\\_PER\\_-](#page-21-0)*

<span id="page-39-3"></span>**[SWS\_PER\_00470]** dWhen a [Key-Value Storage](#page-9-6) is opened by the application using [ara::per::OpenKeyValueStorage](#page-79-3), the [Persistency](#page-9-1) shall follow [\[SWS\\_PER\\_00382\]](#page-42-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-44-2) and [\[SWS\\_PER\\_00387\]](#page-44-3) (for update), [\[SWS\\_PER\\_00446\]](#page-46-5) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-47-2) (for roll-back) for this [Key-Value Storage](#page-9-6) configured as [PersistencyKeyValueStorage](#page-140-1) in the deployment data.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_00013,](#page-22-1) [RS\\_PER\\_-](#page-22-2)*

<span id="page-39-4"></span>**[SWS\_PER\_00471]** dWhen a [File Storage](#page-9-5) is opened by the [applica](#page-9-4)[tion](#page-9-4) using [ara::per::OpenFileStorage](#page-92-3), the [Persistency](#page-9-1) shall follow [\[SWS\\_PER\\_00382\]](#page-42-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-44-2) and [\[SWS\\_PER\\_00387\]](#page-44-3) (for

40 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

• Finalization of updated software after the update succeeded

• Roll-back of updated software after the update failed

update), [\[SWS\\_PER\\_00446\]](#page-46-5) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-47-2) (for roll-back) for each [File Storage](#page-9-5) configured as [PersistencyFileStorage](#page-138-1) in the deployment data.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_00013,](#page-22-1) [RS\\_PER\\_00014,](#page-22-2)*

<span id="page-40-0"></span>**[SWS\_PER\_00378]** d[Persistency](#page-9-1) shall extract the [Executable](#page-132-0).[version](#page-133-2) and the [PersistencyDeployment](#page-135-0).[version](#page-135-3) from the [manifest](#page-9-12), and store them persistently in the location denoted by [ProcessToMachineMapping](#page-146-1).[persistencyCen-](#page-146-2)

The [Executable](#page-132-0).[version](#page-133-2) is used by [Persistency](#page-9-1) to detect a change of the application (see [\[SWS\\_PER\\_00387\]](#page-44-3)), while the [PersistencyDeployment](#page-135-0).[version](#page-135-3) is used to detect a change of the deployed [persistent data](#page-9-16) (see [\[SWS\\_PER\\_00386\]](#page-44-2)

<span id="page-40-2"></span>**[SWS\_PER\_CONSTR\_00001]**{DRAFT} dWhen the [Executable](#page-132-0).[version](#page-133-2) is increased, the [PersistencyDeployment](#page-135-0).[version](#page-135-3) needs to be increased, too.c*[\(RS\\_-](#page-21-0)*

The [PersistencyDeployment](#page-135-0).[version](#page-135-3) and [Executable](#page-132-0).[version](#page-133-2) are [Stron](#page-148-0)[gRevisionLabelString](#page-148-0)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and additional labels for pre-release version and build metadata. It is assumed that at least one of the first three will be incremented

<span id="page-40-3"></span>**[SWS\_PER\_CONSTR\_00002]**{DRAFT} dWhen the [PersistencyDeployment](#page-135-0)[.](#page-135-3) [version](#page-135-3) or [Executable](#page-132-0).[version](#page-133-2) is increased, the MajorVersion, MinorVersion, or PatchVersion have to be incremented.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_-](#page-22-0)*

After installation of the [Adaptive Application](#page-9-4), the [Persistency](#page-9-1) will install predefined [persistent data](#page-9-16) from the [manifest](#page-9-12). There are different possibilities how

• [Persistent data](#page-9-16) can be defined by an application designer within [PersistencyKeyValueStorageInterface](#page-140-0) or [PersistencyFileStor-](#page-138-0)

• [Persistent data](#page-9-16) that was defined by an application designer can be changed and fine-tuned by an integrator within [PersistencyKeyValueStorage](#page-140-1) or

• [Persistent data](#page-9-16) can be directly defined by an integrator within [Persisten-](#page-140-1)

<span id="page-40-1"></span>**[SWS\_PER\_00379]** d[Elements](#page-9-11) defined in the deployment data ([PersistencyDe](#page-135-1)[ploymentElement](#page-135-1)) shall always be preferred over the [elements](#page-9-11) defined in the application design ([PersistencyInterfaceElement](#page-139-1)). The latter shall only be used if

41 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

the former does not exist.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_00013\)](#page-22-1)*

[tralStorageURI](#page-146-2).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013,](#page-22-1) [RS\\_PER\\_00014\)](#page-22-2)*

when the version is changed, while the additional labels might be arbitrary.

this [persistent data](#page-9-16) can be defined in the [manifest](#page-9-12):

[cyKeyValueStorage](#page-140-1) or [PersistencyFileStorage](#page-138-1).

*[RS\\_PER\\_00016\)](#page-22-3)*

and [\[SWS\\_PER\\_00396\]](#page-47-2)).

*[00012\)](#page-22-0)*

*[PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

[ageInterface](#page-138-0).

[PersistencyFileStorage](#page-138-1).

After an update of the [Adaptive Application](#page-9-4) or the [manifest](#page-9-12), the [Persis](#page-9-1)[tency](#page-9-1) will create a backup of the [persistent data](#page-9-16), and then update the existing

• Existing [persistent data](#page-9-16) is kept unchanged ([keepExisting](#page-137-2)).

• New [persistent data](#page-9-16) is added ([keepExisting](#page-137-2) and [overwrite](#page-137-3)).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) ([Persistency-](#page-134-1)[CollectionLevelUpdateStrategyEnum](#page-134-1) – [keepExisting](#page-134-2) or [delete](#page-134-3)) and for a single [key-value pair](#page-9-8) or [file](#page-9-9) ([PersistencyElementLevelUpdateStrate-](#page-137-5)

<span id="page-41-0"></span>**[SWS\_PER\_00251]** dAn update strategy defined in the deployment data ([Persis](#page-135-1)[tencyDeploymentElement](#page-135-1).[updateStrategy](#page-135-4)) shall always be preferred over the update strategy defined in the application design ([PersistencyInterfaceEle](#page-139-1)[ment](#page-139-1).[updateStrategy](#page-139-5)). The latter shall only be used if the former does not exist.c

[PersistencyDeployment](#page-135-0).[updateStrategy](#page-135-5) is a mandatory attribute and therefore [PersistencyInterface](#page-139-0).[updateStrategy](#page-139-6) is just a recommendation for the de-

<span id="page-41-1"></span>**[SWS\_PER\_00380]** dAn update strategy defined for a single [element](#page-9-11) ([Persisten](#page-135-1)[cyDeploymentElement](#page-135-1).[updateStrategy](#page-135-4), [PersistencyInterfaceElement](#page-139-1)[.](#page-139-5) [updateStrategy](#page-139-5)) shall always be preferred over the update strategy defined for the enclosing [storage](#page-9-10) ([PersistencyDeployment](#page-135-0).[updateStrategy](#page-135-5), [Persis](#page-139-0)[tencyInterface](#page-139-0).[updateStrategy](#page-139-6)). The latter shall only be used if the former

When the update succeeded, the Update and Configuration Management will finalize the new [Adaptive Application](#page-9-4). The [Persistency](#page-9-1) will free the resources allocated by the last backup when it is opened the first time after the update succeeded.

When the update failed, the Update and Configuration Management will revert to the old [Adaptive Application](#page-9-4) and/or [manifest](#page-9-12). The [Persistency](#page-9-1) will then replace the currently used [persistent data](#page-9-16) by the backup created during the up-

Finally, when the [Adaptive Application](#page-9-4) is removed, the Update and Configuration Management is responsible to remove the related [persistent data](#page-9-16) as

42 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

does not exist.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_00013\)](#page-22-1)*

[persistent data](#page-9-16) using one of the following strategies:

• Existing [persistent data](#page-9-16) is replaced ([overwrite](#page-137-3)).

• Existing [persistent data](#page-9-16) is removed ([delete](#page-137-4)).

[gyEnum](#page-137-5) – [keepExisting](#page-137-2), [overwrite](#page-137-3), or [delete](#page-137-4)).

*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012,](#page-22-0) [RS\\_PER\\_00013\)](#page-22-1)*

ployment and never used by [Persistency](#page-9-1).

date.

well.

<span id="page-42-0"></span>**7.2.6.1 Installation of Persistent Data**

[data](#page-9-16).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

<span id="page-42-1"></span>**7.2.6.1.1 Installation of Key-Value Storage**

[7.2.6.1.2.](#page-43-0)

*[00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

<span id="page-42-5"></span>**[SWS\_PER\_00382]** dWhen a [storage](#page-9-10) is opened by the [application](#page-9-4), the [Per](#page-9-1)[sistency](#page-9-1) shall check for the existence of any [persistent data](#page-9-16) of this [Process](#page-145-0). If no [persistent data](#page-9-16) is found, the [Persistency](#page-9-1) shall initialize the [persistent](#page-9-16)

Initialization of [persistent data](#page-9-16) is described in [paragraph](#page-42-1) [7.2.6.1.1](#page-42-1) and [paragraph](#page-43-0)

<span id="page-42-6"></span>**[SWS\_PER\_00383]** d[Persistency](#page-9-1) shall create a [Key-Value Storage](#page-9-6) for each [PortPrototype](#page-144-0) typed by a [PersistencyKeyValueStorageInterface](#page-140-0) that is found in the [manifest](#page-9-12) of a newly installed [Adaptive Application](#page-9-4).c*[\(RS\\_PER\\_-](#page-21-0)*

The [Key-Value Storages](#page-9-6) created by [\[SWS\\_PER\\_00383\]](#page-42-6) are identified at runtime by the [shortName](#page-147-0) path of the [PortPrototype](#page-144-0), passed as ara::core::In-

<span id="page-42-2"></span>**[SWS\_PER\_00252]** d[Persistency](#page-9-1) shall create an entry in the [Key-Value Stor](#page-9-6)[age](#page-9-6) for each [PersistencyKeyValueStorageInterface](#page-140-0).[dataElement](#page-140-2) and [PersistencyKeyValueStorage](#page-140-1).[keyValuePair](#page-140-3) that is found in the [manifest](#page-9-12) of a newly installed or updated [Adaptive Application](#page-9-4), and for which the update

[Key-Value Storage](#page-9-6) entries are identified by the [key](#page-9-15). An entry with identical [key](#page-9-15) might be defined both in the [PersistencyKeyValueStorageInterface](#page-140-0) as [dataElement](#page-140-2) and the [PersistencyKeyValueStorage](#page-140-1) as [keyValuePair](#page-140-3), in which case [\[SWS\\_PER\\_00379\]](#page-40-1) applies. The update strategy is determined accord-

<span id="page-42-3"></span>**[SWS\_PER\_00253]** dEntries in the [Key-Value Storage](#page-9-6) shall use the [shortName](#page-147-0) of the [PersistencyDataElement](#page-134-0) and/or [PersistencyKeyValuePair](#page-139-2) as [key](#page-9-15).c

<span id="page-42-4"></span>**[SWS\_PER\_00254]** dEntries in the [Key-Value Storage](#page-9-6) shall be created with the data type defined by the [CppImplementationDataType](#page-130-2) which types the [PersistencyDataElement](#page-134-0) and/or by the [CppImplementationDataType](#page-130-2) referenced as [PersistencyKeyValuePair](#page-139-2).[valueDataType](#page-140-4).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_-](#page-22-0)*

<span id="page-42-7"></span>**[SWS\_PER\_00384]** dEntries in the [Key-Value Storage](#page-9-6) shall be created with the value taken from the [PersistencyKeyValuePair](#page-139-2).[initValue](#page-140-5) or, if that does not exist, from the [PersistencyDataRequiredComSpec](#page-134-4).[initValue](#page-135-6).c*[\(RS\\_PER\\_-](#page-21-0)*

43 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

stanceSpecifier to [ara::per::OpenKeyValueStorage](#page-79-3).

strategy is not [delete](#page-137-4).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

ing to [\[SWS\\_PER\\_00251\]](#page-41-0) and [\[SWS\\_PER\\_00380\]](#page-41-1).

*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

*[PER\\_00012\)](#page-22-0)*

*[00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

<span id="page-43-5"></span>**[SWS\_PER\_CONSTR\_00003]** dA [manifest](#page-9-12) is not valid if the value or data type of any [PersistencyKeyValuePair](#page-139-2) or [PersistencyDataElement](#page-134-0) cannot be determined, or if the determined data types are conflicting.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_-](#page-22-0)*

<span id="page-43-4"></span>**[SWS\_PER\_00385]** d[Persistency](#page-9-1) shall create a [File Storage](#page-9-5) for each [Port-](#page-144-0)[Prototype](#page-144-0) typed by a [PersistencyFileStorageInterface](#page-138-0) that is found in the [manifest](#page-9-12) of a newly installed [Adaptive Application](#page-9-4).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_-](#page-22-0)*

The [File Storages](#page-9-5) created by [\[SWS\\_PER\\_00385\]](#page-43-4) are identified at run-time by the [shortName](#page-147-0) path of the [PortPrototype](#page-144-0), passed as ara::core::InstanceSpec-

<span id="page-43-1"></span>**[SWS\_PER\_00265]** d[Persistency](#page-9-1) shall create a [file](#page-9-9) in the [File Storage](#page-9-5) for each [PersistencyFileStorageInterface](#page-138-0).[fileElement](#page-138-2) and [Persistency-](#page-138-1)[FileStorage](#page-138-1).[file](#page-138-3) that is found in the [manifest](#page-9-12) of a newly installed or updated [Adaptive Application](#page-9-4), and for which the update strategy is not [delete](#page-137-4).c*[\(RS\\_-](#page-21-0)*

The [files](#page-9-9) within a [File Storage](#page-9-5) are identified by their [file name](#page-9-13). A [file](#page-9-9) with the same [file name](#page-9-13) might be defined both in the [PersistencyFileStorageIn](#page-138-0)[terface](#page-138-0) as [fileElement](#page-138-2) and the [PersistencyFileStorage](#page-138-1) as [file](#page-138-3), in which case [\[SWS\\_PER\\_00379\]](#page-40-1) applies. The update strategy is determined according to

<span id="page-43-2"></span>**[SWS\_PER\_00266]** d[Files](#page-9-9) in the [File Storage](#page-9-5) shall use the [file name](#page-9-13) identified by [PersistencyFileElement](#page-137-0).[fileName](#page-138-4) and/or [PersistencyFile](#page-137-1).[file-](#page-137-6)

<span id="page-43-3"></span>**[SWS\_PER\_00267]** d[Files](#page-9-9) in the [File Storage](#page-9-5) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-147-1)) that is addressed by [PersistencyFile](#page-137-1).[contentUri](#page-137-7) or, if that does not exist, by [Persistency-](#page-137-0)[FileElement](#page-137-0).[contentUri](#page-137-8). If that does not exist either, an empty [file](#page-9-9) shall be

<span id="page-43-6"></span>**[SWS\_PER\_CONSTR\_00004]** dA [manifest](#page-9-12) is invalid if the [shortName](#page-147-0)s of a [Per](#page-137-0)[sistencyFileElement](#page-137-0) and a [PersistencyFile](#page-137-1) with the same [file name](#page-9-13) dif-

44 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

Invalid [manifests](#page-9-12) should be rejected by the tooling.

<span id="page-43-0"></span>**7.2.6.1.2 Installation of File Storage**

ifier to [ara::per::OpenFileStorage](#page-92-3).

[\[SWS\\_PER\\_00251\]](#page-41-0) and [\[SWS\\_PER\\_00380\]](#page-41-1).

[Name](#page-137-6).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

created.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

fers.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

Invalid [manifests](#page-9-12) should be rejected by the tooling.

*[PER\\_00010,](#page-21-0) [RS\\_PER\\_00012\)](#page-22-0)*

*[00012\)](#page-22-0)*

*[PER\\_00012\)](#page-22-0)*

<span id="page-44-0"></span>**7.2.6.2 Update of Persistent Data**

*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

<span id="page-44-2"></span>**[SWS\_PER\_00386]** dWhen a [storage](#page-9-10) is opened by the [application](#page-9-4), the [Per](#page-9-1)[sistency](#page-9-1) shall compare the [PersistencyDeployment](#page-135-0).[version](#page-135-3) in the [manifest](#page-9-12) against the stored version. If the version in the [manifest](#page-9-12) is higher than the stored version, the [Persistency](#page-9-1) shall first create a backup of all the [persistent data](#page-9-16) of

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-9-16) is

<span id="page-44-3"></span>**[SWS\_PER\_00387]** dIf the [application](#page-9-4) registered a function using [ara::per:-](#page-59-6) [:RegisterApplicationDataUpdateCallback](#page-59-6), and if the [Persistency](#page-9-1) had to update at least one of its [storages](#page-9-10) according to [\[SWS\\_PER\\_00386\]](#page-44-2), it shall compare the [Executable](#page-132-0).[version](#page-133-2) in the [manifest](#page-9-12) against the stored version. If the version in the [manifest](#page-9-12) is higher than the stored version, the [Persistency](#page-9-1) shall call the registered function for each [storage](#page-9-10) that was updated according to [\[SWS\\_PER\\_00386\]](#page-44-2).c

The function registered by the [application](#page-9-4) using [ara::per::RegisterAppli](#page-59-6)[cationDataUpdateCallback](#page-59-6) can be used by the [application](#page-9-4) to update [ele](#page-9-11)[ments](#page-9-11) of a [storage](#page-9-10) manually. The [storage](#page-9-10) is identified by the ara::core::InstanceSpecifier provided to this function. The [application](#page-9-4) might then, based on the [Executable](#page-132-0).[version](#page-133-2) of the stored data provided as second argument to the function, read in the stored data in the old format or with the old type, convert the data, and store it again with the new format or new type expected by the current version.

Example: Version 1 of the [application](#page-9-4) stored the maximum speed in mph as uint8, but version 2 expects the maximum speed in km/h as uint16. The update callback function will then see that a [Key-Value Storage](#page-9-6) from version 1 of the [Executable](#page-132-0) has been updated to the current version, and can read in the old maximum speed by [ara::per::KeyValueStorage::GetValue](#page-85-2) as uint8, convert it, and store it as uint16 with [ara::per::KeyValueStorage::SetValue](#page-86-2) after removing the old

<span id="page-44-4"></span>**[SWS\_PER\_00388]** dWhen a new [PortPrototype](#page-144-0) typed by a [PersistencyKey-](#page-140-0)[ValueStorageInterface](#page-140-0) is detected in an updated [manifest](#page-9-12), the [Persistency](#page-9-1) shall create a [Key-Value Storage](#page-9-6) as specified in [\[SWS\\_PER\\_00383\]](#page-42-6).c*[\(RS\\_PER\\_-](#page-21-0)*

<span id="page-44-5"></span>**[SWS\_PER\_00389]** dWhen a [PortPrototype](#page-144-0) typed by a [PersistencyKeyVal](#page-140-0)[ueStorageInterface](#page-140-0) is missing in an updated [manifest](#page-9-12), the [Persistency](#page-9-1) shall remove the corresponding [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_-](#page-22-1)*

45 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

this [Process](#page-145-0) and then update the data.c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

described in [paragraph](#page-44-1) [7.2.6.2.1](#page-44-1) and [paragraph](#page-45-0) [7.2.6.2.2.](#page-45-0)

value with [ara::per::KeyValueStorage::RemoveKey](#page-87-4).

<span id="page-44-1"></span>**7.2.6.2.1 Update of Key-Value Storage**

*[00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

*[00013\)](#page-22-1)*

<span id="page-45-3"></span>**[SWS\_PER\_00390]** dWhen a [PersistencyKeyValueStorageInterface](#page-140-0)[.](#page-140-2) [dataElement](#page-140-2) and/or a [PersistencyKeyValueStorage](#page-140-1).[keyValuePair](#page-140-3) with a new [key](#page-9-15) is detected in an updated [manifest](#page-9-12), the [Persistency](#page-9-1) shall create a new entry in the [Key-Value Storage](#page-9-6) as specified in [\[SWS\\_PER\\_00252\]](#page-42-2), [\[SWS\\_PER\\_00253\]](#page-42-3), [\[SWS\\_PER\\_00254\]](#page-42-4), and [\[SWS\\_PER\\_00384\]](#page-42-7).c*[\(RS\\_PER\\_00010,](#page-21-0)*

<span id="page-45-4"></span>**[SWS\_PER\_00391]** dWhen an existing [key-value pair](#page-9-8) cannot be associated with any [PersistencyKeyValueStorageInterface](#page-140-0).[dataElement](#page-140-2) or [Persisten](#page-140-1)[cyKeyValueStorage](#page-140-1).[keyValuePair](#page-140-3) in an updated [manifest](#page-9-12), and the update strategy of the [PersistencyKeyValueStorage](#page-140-1) corresponding to the [Key-Value](#page-9-6) [Storage](#page-9-6) is [delete](#page-134-3), the [Persistency](#page-9-1) shall remove that [key-value pair](#page-9-8) from

<span id="page-45-1"></span>**[SWS\_PER\_00275]** dWhen an existing [key-value pair](#page-9-8) can be associated with a [PersistencyKeyValueStorageInterface](#page-140-0).[dataElement](#page-140-2) or [Persis](#page-140-1)[tencyKeyValueStorage](#page-140-1).[keyValuePair](#page-140-3) in an updated [manifest](#page-9-12), and the update strategy is [overwrite](#page-137-3), the [Persistency](#page-9-1) shall replace that [key-value pair](#page-9-8) with the new type and value as specified in [\[SWS\\_PER\\_00254\]](#page-42-4) and [\[SWS\\_PER\\_00384\]](#page-42-7).c

An entry with identical [key](#page-9-15) might be defined both in the [PersistencyKey-](#page-140-0)[ValueStorageInterface](#page-140-0) and the [PersistencyKeyValueStorage](#page-140-1), in which case [\[SWS\\_PER\\_00379\]](#page-40-1) applies. The update strategy is determined according to

<span id="page-45-2"></span>**[SWS\_PER\_00277]** dWhen an existing [key-value pair](#page-9-8) can be associated with a [PersistencyKeyValueStorageInterface](#page-140-0).[dataElement](#page-140-2) or [Persis](#page-140-1)[tencyKeyValueStorage](#page-140-1).[keyValuePair](#page-140-3) in an updated [manifest](#page-9-12), and the update strategy is [delete](#page-137-4), the [Persistency](#page-9-1) shall remove that [key-value pair](#page-9-8) from the

Updated [key-value pairs](#page-9-8) with the update strategy [keepExisting](#page-137-2) will not be touched during an update. [Persistency](#page-9-1) will neither check the [value](#page-9-20) nor the type of

<span id="page-45-5"></span>**[SWS\_PER\_00392]** dWhen a new [PortPrototype](#page-144-0) typed by a [Persistency-](#page-138-0)[FileStorageInterface](#page-138-0) is detected in an updated [manifest](#page-9-12), the [Persistency](#page-9-1) shall create a [File Storage](#page-9-5) as specified in [\[SWS\\_PER\\_00385\]](#page-43-4).c*[\(RS\\_PER\\_00010,](#page-21-0)*

<span id="page-45-6"></span>**[SWS\_PER\_00393]** dWhen a [PortPrototype](#page-144-0) typed by a [PersistencyFileStor](#page-138-0)[ageInterface](#page-138-0) is missing in an updated [manifest](#page-9-12), the [Persistency](#page-9-1) shall remove

46 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

the corresponding [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

the [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-41-0).

*[RS\\_PER\\_00013\)](#page-22-1)*

the existing entry.

*[RS\\_PER\\_00013\)](#page-22-1)*

*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

<span id="page-45-0"></span>**7.2.6.2.2 Update of File Storage**

[\[SWS\\_PER\\_00251\]](#page-41-0) and [\[SWS\\_PER\\_00380\]](#page-41-1).

[Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

<span id="page-46-3"></span>**[SWS\_PER\_00394]** dWhen a [PersistencyFileStorageInterface](#page-138-0).[fileEle](#page-138-2)[ment](#page-138-2) and/or [PersistencyFileStorage](#page-138-1).[file](#page-138-3) with a new [file name](#page-9-13) is detected in an updated [manifest](#page-9-12), the [Persistency](#page-9-1) shall create a new [file](#page-9-9) in the [File Storage](#page-9-5) as specified in [\[SWS\\_PER\\_00265\]](#page-43-1), [\[SWS\\_PER\\_00266\]](#page-43-2), and

<span id="page-46-4"></span>**[SWS\_PER\_00395]** dWhen an existing [file](#page-9-9) cannot be associated with any [Per](#page-138-0)[sistencyFileStorageInterface](#page-138-0).[fileElement](#page-138-2) or [PersistencyFileStor](#page-138-1)[age](#page-138-1).[file](#page-138-3) in an updated [manifest](#page-9-12), and the update strategy of the [Persistency-](#page-138-1)[FileStorage](#page-138-1) corresponding to the [File Storage](#page-9-5) is [delete](#page-134-3), the [Persistency](#page-9-1) shall remove that [file](#page-9-9) from the [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

<span id="page-46-1"></span>**[SWS\_PER\_00281]** dWhen an existing [file](#page-9-9) can be associated with a [Persisten](#page-138-0)[cyFileStorageInterface](#page-138-0).[fileElement](#page-138-2) or [PersistencyFileStorage](#page-138-1).[file](#page-138-3) in an updated [manifest](#page-9-12), and the update strategy is [overwrite](#page-137-3), the [Persis](#page-9-1)[tency](#page-9-1) shall replace the content of that [file](#page-9-9) with the new content as specified in

A [file](#page-9-9) with the same [file name](#page-9-13) might be defined both in the [Persisten](#page-138-0)[cyFileStorageInterface](#page-138-0) and the [PersistencyFileStorage](#page-138-1), in which case [\[SWS\\_PER\\_00379\]](#page-40-1) applies. The update strategy is determined according to

<span id="page-46-2"></span>**[SWS\_PER\_00283]** dWhen an existing [file](#page-9-9) can be associated with a [Persisten](#page-138-0)[cyFileStorageInterface](#page-138-0).[fileElement](#page-138-2) or [PersistencyFileStorage](#page-138-1).[file](#page-138-3) in an updated [manifest](#page-9-12), and the update strategy is [delete](#page-137-4), the [Persistency](#page-9-1) shall remove that [file](#page-9-9) from the [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

Updated [files](#page-9-9) with the update strategy [keepExisting](#page-137-2) will not be touched during

After installation and update, [Persistency](#page-9-1) will usually be called with [ara::per::-](#page-59-5) [UpdatePersistency](#page-59-5) within the verification phase of the [application](#page-9-4). When this succeeded, the [application](#page-9-4) will be finalized by Update and Configuration Management and then started again in normal execution mode. In this case, [Per](#page-9-1)[sistency](#page-9-1) should remove any backups that were created during a preceding update.

<span id="page-46-5"></span>**[SWS\_PER\_00446]** dWhen a [storage](#page-9-10) is opened by the [application](#page-9-4), and [ara:-](#page-59-5) [:per::UpdatePersistency](#page-59-5) has not been called since [Persistency](#page-9-1) was initialized, the [Persistency](#page-9-1) shall compare the [PersistencyDeployment](#page-135-0).[version](#page-135-3) in the [manifest](#page-9-12) against the stored version. If the two versions are identical, the [Per-](#page-9-1)

47 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[sistency](#page-9-1) shall remove all backup data of the [storage](#page-9-10).c*[\(RS\\_PER\\_00016\)](#page-22-3)*

Update of [persistent data](#page-9-16) is described in [subsubsection](#page-44-0) [7.2.6.2.](#page-44-0)

an update. [Persistency](#page-9-1) will not check the content of the existing [file](#page-9-9).

<span id="page-46-0"></span>**7.2.6.3 Finalization of Persistent Data after Successful Update**

[\[SWS\\_PER\\_00267\]](#page-43-3).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

[\[SWS\\_PER\\_00267\]](#page-43-3).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00013\)](#page-22-1)*

[\[SWS\\_PER\\_00251\]](#page-41-0) and [\[SWS\\_PER\\_00380\]](#page-41-1).

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-41-0).

<span id="page-47-0"></span>**7.2.6.4 Roll-Back of Persistent Data after Failed Update**

[data](#page-9-16) from the [manifest](#page-9-12).c*[\(RS\\_PER\\_00014\)](#page-22-2)*

<span id="page-47-1"></span>**7.2.6.5 Removal of Persistent Data**

to the locations, remove it.

<span id="page-47-2"></span>**[SWS\_PER\_00396]** dWhen a [storage](#page-9-10) is opened by the [application](#page-9-4), the [Per](#page-9-1)[sistency](#page-9-1) shall compare the [PersistencyDeployment](#page-135-0).[version](#page-135-3) in the [manifest](#page-9-12) against the stored version. If the version in the [manifest](#page-9-12) is lower than the stored version, the [Persistency](#page-9-1) shall compare the version in the [manifest](#page-9-12) against the version stored in backup data. If the versions match, the [Persistency](#page-9-1) shall restore the backup. Otherwise, it shall remove all [storages](#page-9-10), and re-install the [persistent](#page-9-16)

[Persistency](#page-9-1) is not able to remove its own data when the Update and Configuration Management removes an [application](#page-9-4), because the [applica](#page-9-4)[tion](#page-9-4) will not be executed in this case, and therefore [Persistency](#page-9-1) does not run. On the other hand, the Update and Configuration Management may use the information in the [manifest](#page-9-12) ([ProcessToMachineMapping](#page-146-1).[persistencyCen](#page-146-2)[tralStorageURI](#page-146-2), [PersistencyFileStorage](#page-138-1).[uri](#page-138-5), and [PersistencyKeyVal](#page-140-1)[ueStorage](#page-140-1).[uri](#page-140-6)) to obtain the locations of [persistent data](#page-9-16), and, if it has access

48 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

Initialization of [persistent data](#page-9-16) is described in [subsubsection](#page-42-0) [7.2.6.1.](#page-42-0)

<span id="page-48-0"></span>**7.2.7 Resource Management Concepts**

[tencyInterface](#page-139-0).[minimumSustainedSize](#page-139-7).

[storage](#page-9-10).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00011\)](#page-22-4)*

[Deployment](#page-135-0).[maximumAllowedSize](#page-135-8).

priate measures.

measures.

data.c*[\(RS\\_PER\\_00011\)](#page-22-4)*

open [File Storage](#page-9-5).

*[PER\\_00011\)](#page-22-4)*

The [Persistency](#page-9-1) supports configuration of both an upper and a lower limit for the

The lower limit may already be defined by the application developer using [Persis-](#page-139-0)

During deployment, the integrator may update the lower limit using [PersistencyDe](#page-135-0)[ployment](#page-135-0).[minimumSustainedSize](#page-135-7) and add an upper limit using [Persistency-](#page-135-0)

<span id="page-48-1"></span>**[SWS\_PER\_00320]** dThe [Persistency](#page-9-1) shall ensure that the space configured by [PersistencyDeployment](#page-135-0).[minimumSustainedSize](#page-135-7) is always available for the

One possibility to achieve this would be to initially allocate the minimum size during deployment, and never reduce the size below this value when [persistent data](#page-9-16) is removed. But the implementation of the [Persistency](#page-9-1) is free to chose other appro-

<span id="page-48-2"></span>**[SWS\_PER\_00321]** dThe [Persistency](#page-9-1) shall ensure that the space actually allocated by a [storage](#page-9-10) never surpasses the amount configured by [PersistencyDeploy-](#page-135-0)

This could be ensured by supervising all write accesses to [persistent data](#page-9-16). But again, the implementation of the [Persistency](#page-9-1) is free to chose other appropriate

The [application](#page-9-4) can also poll the amount of storage space currently occupied by a complete [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) by using [ara::per::GetCur](#page-81-2)[rentKeyValueStorageSize](#page-81-2) or [ara::per::GetCurrentFileStorageSize](#page-94-3), respectively. Naturally, the returned values will not drop below a configured minimum size ([PersistencyDeployment](#page-135-0).[minimumSustainedSize](#page-135-7)) or rise above a config-

<span id="page-48-3"></span>**[SWS\_PER\_00491]**{DRAFT} d[ara::per::GetCurrentKeyValueStorageSize](#page-81-2) shall return the total size of the storage space currently allocated to a [Key-Value](#page-9-6) [Storage](#page-9-6), including administrative data (apart from data stored in [ProcessToMa](#page-146-1)[chineMapping](#page-146-1).[persistencyCentralStorageURI](#page-146-2)), redundant data, and backup

<span id="page-48-4"></span>**[SWS\_PER\_00492]** d[ara::per::GetCurrentFileStorageSize](#page-94-3) shall return the total size of the storage space currently allocated to a [File Storage](#page-9-5), including administrative data (apart from data stored in [ProcessToMachineMapping](#page-146-1).[persis](#page-146-2)[tencyCentralStorageURI](#page-146-2)), all its [files](#page-9-9), redundant data, and backup data.c*[\(RS\\_-](#page-22-4)*

In addition, the [application](#page-9-4) can poll the amount of storage space currently occupied by a single [file](#page-9-9) using [ara::per::FileStorage::GetCurrentFileSize](#page-105-2) of an

49 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

ured maximum size ([PersistencyDeployment](#page-135-0).[maximumAllowedSize](#page-135-8)).

[ment](#page-135-0).[maximumAllowedSize](#page-135-8).c*[\(RS\\_PER\\_00010,](#page-21-0) [RS\\_PER\\_00011\)](#page-22-4)*

resources used by a [Key-Value Storage](#page-9-6) or a [File Storage](#page-9-5).

<span id="page-49-0"></span>**[SWS\_PER\_00493]**{DRAFT} d[ara::per::FileStorage::GetCurrentFile-](#page-105-2)[Size](#page-105-2) shall return the current size of the the passed [file](#page-9-9). This size shall reflect only the data contained in the [file](#page-9-9). In case several redundant instances of the [file](#page-9-9) exist,

50 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

the size of the currently accessed instance shall be returned.c*[\(RS\\_PER\\_00011\)](#page-22-4)*

<span id="page-50-0"></span>**7.3 Key-Value Storage specific Features**

Deinitialize is called.

[\[SWS\\_PER\\_00410\]](#page-27-6) applies.

*[\(RS\\_PER\\_00002\)](#page-19-0)*

[ingChanges](#page-90-4).

*[\(RS\\_PER\\_00003\)](#page-19-1)*

sists all changes done by any thread.

within this call.c*[\(RS\\_PER\\_00001\)](#page-18-0)*

To access a [Key-Value Storage](#page-9-6), the [application](#page-9-4) has to call [ara::per::-](#page-79-3) [OpenKeyValueStorage](#page-79-3) with the ara::core::InstanceSpecifier derived from the [manifest](#page-9-12) (a [shortName](#page-147-0) path from the [Executable](#page-132-0) to a [PortPrototype](#page-144-0) or a mapping derived from [FunctionalClusterInteractsWithFunctionalClus](#page-133-3)[terMapping](#page-133-3)). This call will return an [ara::per::SharedHandle](#page-65-5) of an [ara::](#page-82-5) [per::KeyValueStorage](#page-82-5). The [Key-Value Storage](#page-9-6) is closed when the [ara::](#page-65-5) [per::SharedHandle](#page-65-5) and all of its copies go out of scope, or when ara::core::-

<span id="page-50-2"></span>**[SWS\_PER\_00506]** dWhen [ara::per::OpenKeyValueStorage](#page-79-3) is called, and [Persistency](#page-9-1) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-27-4), [Persis](#page-9-1)[tency](#page-9-1) shall create a temporary storage that provides access to the [Key-Value](#page-9-6) [Storage](#page-9-6) identified by the ara::core::InstanceSpecifier, and shall create and return an [ara::per::SharedHandle](#page-65-5) of an [ara::per::KeyValueStorage](#page-82-5).c

If [ara::per::OpenKeyValueStorage](#page-79-3) is called without proper initialization,

All operations on a [Key-Value Storage](#page-9-6) will be done in a temporary storage created during the call to [ara::per::OpenKeyValueStorage](#page-79-3), which the [applica](#page-9-4)[tion](#page-9-4) can persist using [ara::per::KeyValueStorage::SyncToStorage](#page-90-5), or reset to the last stored state with [ara::per::KeyValueStorage::DiscardPend-](#page-90-4)

Therefore, if the [Key-Value Storage](#page-9-6) is just destructed (also implicitly when the [Process](#page-145-0) terminates), the [Key-Value Storage](#page-9-6) is not updated, and the next time the [Key-Value Storage](#page-9-6) is accessed, the [application](#page-9-4) will see the last saved state.

<span id="page-50-3"></span>**[SWS\_PER\_00331]** dModifications of a [Key-Value Storage](#page-9-6) that have not been persisted with a call to [ara::per::KeyValueStorage::SyncToStorage](#page-90-5) shall be discarded when the [Key-Value Storage](#page-9-6) is closed or the system is restarted, just as if [ara::per::KeyValueStorage::DiscardPendingChanges](#page-90-4) had been called.c

Changes done by any thread (using a copy of the [ara::per::SharedHandle](#page-65-5)) will be immediately visible in all other threads. This also applies to [ara::per::KeyVal](#page-90-4)[ueStorage::DiscardPendingChanges](#page-90-4), which resets the [key-value pairs](#page-9-8) in all threads, and to [ara::per::KeyValueStorage::SyncToStorage](#page-90-5), which per-

<span id="page-50-1"></span>**[SWS\_PER\_00494]** dWhen [ara::per::KeyValueStorage::SyncToStorage](#page-90-5) is called, [Persistency](#page-9-1) shall store all changes permanently that have been done to the [Key-Value Storage](#page-9-6) since the last call to this method or since the [Key-Value](#page-9-6) [Storage](#page-9-6) was opened. [Persistency](#page-9-1) shall also update any configured [redundancy](#page-9-14)

51 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

The handling of [redundancy](#page-9-14) is described in detail in [subsection](#page-33-0) [7.2.5.](#page-33-0)

<span id="page-51-0"></span>**[SWS\_PER\_00495]** dWhen [ara::per::KeyValueStorage::DiscardPend](#page-90-4)[ingChanges](#page-90-4) is called, [Persistency](#page-9-1) shall reset the [Key-Value Storage](#page-9-6) to the last persisted state, which is the state after the last call to [ara::per::Key-](#page-90-5)[ValueStorage::SyncToStorage](#page-90-5) or after opening the [Key-Value Storage](#page-9-6).c

Single [key-value pairs](#page-9-8) of the [Key-Value Storage](#page-9-6) are accessed using [ara:-](#page-85-2) [:per::KeyValueStorage::GetValue](#page-85-2) and [ara::per::KeyValueStorage::-](#page-86-2) [SetValue](#page-86-2). [ara::per::KeyValueStorage::SetValue](#page-86-2) may also be used to cre-

<span id="page-51-5"></span>**[SWS\_PER\_00496]** dWhen [ara::per::KeyValueStorage::GetValue](#page-85-2) is called, [Persistency](#page-9-1) shall first check whether the [key-value pair](#page-9-8) is present in the temporary storage, and otherwise return directly with [kKeyNotFound](#page-73-6).c*[\(RS\\_PER\\_00002,](#page-19-0)*

<span id="page-51-6"></span>**[SWS\_PER\_00497]** dWhen [ara::per::KeyValueStorage::GetValue](#page-85-2) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall check whether the templated data type matches the stored data type, and otherwise return directly with

<span id="page-51-7"></span>**[SWS\_PER\_00498]** dWhen [ara::per::KeyValueStorage::GetValue](#page-85-2) is called for an existing [key-value pair](#page-9-8) with the correct templated data type, [Persistency](#page-9-1) shall return the stored [value](#page-9-20) of the [key-value pair](#page-9-8), or, if the [value](#page-9-20) was recently changed by [ara::per::KeyValueStorage::SetValue](#page-86-2) (also in another thread),

<span id="page-51-1"></span>**[SWS\_PER\_00499]** dWhen [ara::per::KeyValueStorage::SetValue](#page-86-2) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall check whether the templated data type matches the stored data type, and otherwise return directly with

<span id="page-51-4"></span>**[SWS\_PER\_00534]** dWhen [ara::per::KeyValueStorage::SetValue](#page-86-2) is called for an existing [key-value pair](#page-9-8) with the correct templated data type, [Persistency](#page-9-1) shall store the new [value](#page-9-20) of the [key-value pair](#page-9-8) in the temporary storage.c*[\(RS\\_-](#page-18-0)*

<span id="page-51-2"></span>**[SWS\_PER\_00501]** dWhen [ara::per::KeyValueStorage::SetValue](#page-86-2) is called, and the [key-value pair](#page-9-8) does not exist in the temporary storage, [Persistency](#page-9-1) shall create the [key-value pair](#page-9-8) with the templated data type and the provided

To remove a single [key-value pair](#page-9-8), the [application](#page-9-4) may use [ara::per:-](#page-87-4) [:KeyValueStorage::RemoveKey](#page-87-4), while [ara::per::KeyValueStorage::Re](#page-89-2)[moveAllKeys](#page-89-2) empties the [Key-Value Storage](#page-9-6). The type of a [key-value pair](#page-9-8)

<span id="page-51-3"></span>**[SWS\_PER\_00502]**{DRAFT} dWhen [ara::per::KeyValueStorage::Re](#page-87-4)[moveKey](#page-87-4) is called, [Persistency](#page-9-1) shall first check whether the [key-value pair](#page-9-8) is

52 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[kDataTypeMismatch](#page-73-7).c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003\)](#page-19-1)*

this new temporary [value](#page-9-20).c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003\)](#page-19-1)*

[kDataTypeMismatch](#page-73-7).c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00003\)](#page-19-1)*

[value](#page-9-20) in the temporary storage.c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00003\)](#page-19-1)*

may be changed by first removing it, and then creating it with the new type.

*[\(RS\\_PER\\_00001\)](#page-18-0)*

*[RS\\_PER\\_00003\)](#page-19-1)*

ate a [key-value pair](#page-9-8).

*[PER\\_00001,](#page-18-0) [RS\\_PER\\_00003\)](#page-19-1)*

present in the temporary storage, and otherwise return directly with [kKeyNotFound](#page-73-6).c

<span id="page-52-5"></span>**[SWS\_PER\_00535]** dWhen [ara::per::KeyValueStorage::RemoveKey](#page-87-4) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall remove the [key-value pair](#page-9-8)

<span id="page-52-4"></span>**[SWS\_PER\_00503]** dWhen [ara::per::KeyValueStorage::RemoveAllKeys](#page-89-2) is called, [Persistency](#page-9-1) shall remove all [key-value pairs](#page-9-8) from the temporary stor-

Finally, the [application](#page-9-4) can check for the existence of a single [key](#page-9-15) with [ara::](#page-85-3) [per::KeyValueStorage::KeyExists](#page-85-3), and acquire a list of all currently available

<span id="page-52-6"></span>**[SWS\_PER\_00504]** d[ara::per::KeyValueStorage::KeyExists](#page-85-3) shall return true if the [key](#page-9-15) is present in the temporary storage, otherwise it shall return false.c

<span id="page-52-7"></span>**[SWS\_PER\_00505]** d[ara::per::KeyValueStorage::GetAllKeys](#page-84-6) shall return an ara::core::Vector of ara::core::String, containing all the [keys](#page-9-15) that are present in the temporary storage. If the temporary storage is empty, an empty ara:-

The [Persistency](#page-9-1) supports the following classes of data types in the functions [ara:-](#page-85-2) [:per::KeyValueStorage::GetValue](#page-85-2) (templated via [T](#page-85-4)) and [ara::per::Key-](#page-86-2)

<span id="page-52-1"></span>**[SWS\_PER\_00302]** dThe [Persistency](#page-9-1) shall be able to store all data types described

<span id="page-52-2"></span>**[SWS\_PER\_00303]** dThe [Persistency](#page-9-1) shall be able to store serialized binary data in a [Key-Value Storage](#page-9-6). Serialized binary data has to be presented as ara::-

<span id="page-52-3"></span>**[SWS\_PER\_00304]** dThe [Persistency](#page-9-1) shall be able to store all [CppImple](#page-130-2)[mentationDataType](#page-130-2)s referred via [PersistencyKeyValueStorageInterface](#page-140-0)[.](#page-140-7) [dataTypeForSerialization](#page-140-7) or via [PersistencyKeyValueStorageInter](#page-140-0)[face](#page-140-0).[dataElement](#page-140-2) in the application design of a [PersistencyKeyValueStorage](#page-140-1) in the corresponding [Key-Value Storage](#page-9-6). See [\[3\]](#page-10-5).c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_-](#page-21-0)*

53 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[ValueStorage::SetValue](#page-86-2) (templated via [T](#page-86-3)) of a [Key-Value Storage](#page-9-6).

from the temporary storage.c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00003\)](#page-19-1)*

[keys](#page-9-15) using [ara::per::KeyValueStorage::GetAllKeys](#page-84-6).

:core::Vector shall be returned.c*[\(RS\\_PER\\_00003\)](#page-19-1)*

<span id="page-52-0"></span>**7.3.1 Supported Data Types in Key-Value Storages**

in [\[10\]](#page-10-12) in a [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00001\)](#page-18-0)*

core::Vector of ara::core::Byte.c*[\(RS\\_PER\\_00001\)](#page-18-0)*

This allows the [application](#page-9-4) to store custom data types.

age, resulting in an empty [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00001\)](#page-18-0)*

*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00003\)](#page-19-1)*

*[\(RS\\_PER\\_00003\)](#page-19-1)*

*[00010\)](#page-21-0)*

<span id="page-53-0"></span>**7.4 File Storage specific Features**

[dle](#page-65-5) of an [ara::per::FileStorage](#page-99-6).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

tialize is called.

*[00004\)](#page-20-1)*

remove any [file](#page-9-9).

*[\(RS\\_PER\\_00004\)](#page-20-1)*

[\[SWS\\_PER\\_00410\]](#page-27-6) applies.

To access a [File Storage](#page-9-5), the [application](#page-9-4) has to call [ara::per::Open-](#page-92-3)[FileStorage](#page-92-3) with the ara::core::InstanceSpecifier derived from the [man](#page-9-12)[ifest](#page-9-12) (a [shortName](#page-147-0) path from the [Executable](#page-132-0) to a [PortPrototype](#page-144-0) or a mapping derived from [FunctionalClusterInteractsWithFunctionalClus](#page-133-3)[terMapping](#page-133-3)). This call will return an [ara::per::SharedHandle](#page-65-5) of an [ara:-](#page-99-6) [:per::FileStorage](#page-99-6). The [File Storage](#page-9-5) is closed when the [ara::per::-](#page-65-5) [SharedHandle](#page-65-5) and all of its copies go out of scope, or when ara::core::Deini-

<span id="page-53-1"></span>**[SWS\_PER\_00507]** dWhen [ara::per::OpenFileStorage](#page-92-3) is called, and [Persis](#page-9-1)[tency](#page-9-1) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-27-4), [Persistency](#page-9-1) shall create the necessary structures to access the [File Storage](#page-9-5) identified by the ara:- :core::InstanceSpecifier, and create and return an [ara::per::SharedHan-](#page-65-5)

If [ara::per::OpenFileStorage](#page-92-3) is called without proper initialization,

To check for the existence of a single [file](#page-9-9), the [application](#page-9-4) may call [ara:-](#page-103-4) [:per::FileStorage::FileExists](#page-103-4), and [ara::per::FileStorage::GetAll-](#page-101-5)[FileNames](#page-101-5) will return a list of all currently available [files](#page-9-9) of the [File Storage](#page-9-5).

<span id="page-53-2"></span>**[SWS\_PER\_00508]** d[ara::per::FileStorage::FileExists](#page-103-4) shall return true if the [file](#page-9-9) is present in the [File Storage](#page-9-5), otherwise it shall return false.c*[\(RS\\_PER\\_-](#page-20-1)*

<span id="page-53-3"></span>**[SWS\_PER\_00509]** d[ara::per::FileStorage::GetAllFileNames](#page-101-5) shall return an ara::core::Vector of ara::core::String, containing the [file names](#page-9-13) of all the [files](#page-9-9) that are present in the [File Storage](#page-9-5). If the [File Storage](#page-9-5) is empty,

[Files](#page-9-9) may be have been installed with the [application](#page-9-4) or may have been created during an update. To create new [files](#page-9-9), the [application](#page-9-4) may use [ara:-](#page-106-4) [:per::FileStorage::OpenFileReadWrite](#page-106-4) or [ara::per::FileStorage::-](#page-112-0) [OpenFileWriteOnly](#page-112-0), and it can use [ara::per::FileStorage::DeleteFile](#page-102-2) to

<span id="page-53-4"></span>**[SWS\_PER\_00510]**{DRAFT} dWhen [ara::per::FileStorage::DeleteFile](#page-102-2) is called, [Persistency](#page-9-1) shall first check whether the [file](#page-9-9) is present in the [File Stor-](#page-9-5)

<span id="page-53-5"></span>**[SWS\_PER\_00511]** dWhen [ara::per::FileStorage::DeleteFile](#page-102-2) is called for an existing [file](#page-9-9), [Persistency](#page-9-1) shall remove the [file](#page-9-9) from the [File Storage](#page-9-5).c

To access a [file](#page-9-9) of a [File Storage](#page-9-5), the [application](#page-9-4) has to call [ara::per:-](#page-106-4) [:FileStorage::OpenFileReadWrite](#page-106-4), [ara::per::FileStorage::OpenFil](#page-109-2)[eReadOnly](#page-109-2), or [ara::per::FileStorage::OpenFileWriteOnly](#page-112-0) with the [file](#page-9-13)

54 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[age](#page-9-5), and otherwise return directly with [kFileNotFound](#page-73-8).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

an empty ara::core::Vector shall be returned.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[name](#page-9-13) of the [file](#page-9-9). These calls will return an [ara::per::UniqueHandle](#page-69-5) of an

<span id="page-54-1"></span>**[SWS\_PER\_00512]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-109-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-110-1) with [ara::per::OpenMode](#page-95-4) or [ara::per::FileStorage::OpenFileReadOnly](#page-111-3) with [ara::per::OpenMode](#page-95-4) and separate buffer) is called, [Persistency](#page-9-1) shall create the necessary structures to access the [file](#page-9-9) identified by the [file name](#page-9-13), and create and return an [ara::per::UniqueHandle](#page-69-5) of an [ara::per::ReadAcces-](#page-115-5)

<span id="page-54-2"></span>**[SWS\_PER\_00513]** dWhen [ara::per::FileStorage::OpenFileReadWrite](#page-106-4) or [ara::per::FileStorage::OpenFileWriteOnly](#page-112-0) (or one of their overloaded versions [ara::per::FileStorage::OpenFileReadWrite](#page-107-1) with [ara:-](#page-95-4) [:per::OpenMode](#page-95-4), [ara::per::FileStorage::OpenFileReadWrite](#page-108-1) with [ara::per::OpenMode](#page-95-4) and separate buffer, [ara::per::FileStorage::Open-](#page-112-2)[FileWriteOnly](#page-112-2) with [ara::per::OpenMode](#page-95-4), or [ara::per::FileStorage::-](#page-113-1) [OpenFileWriteOnly](#page-113-1) with [ara::per::OpenMode](#page-95-4) and separate buffer) are called, [Persistency](#page-9-1) shall create the necessary structures to access the [file](#page-9-9) identified by the [file name](#page-9-13), and create and return an [ara::per::UniqueHandle](#page-69-5) of an

The [file](#page-9-9) is closed when the [ara::per::UniqueHandle](#page-69-5) goes out of scope, or when

<span id="page-54-0"></span>**[SWS\_PER\_00457]** dWhen a [file](#page-9-9) is closed, [Persistency](#page-9-1) shall ensure that all changes to the [file](#page-9-9) are persisted. This does not need to be done immediately like when [ara::per::ReadWriteAccessor::SyncToFile](#page-125-6) is called, but may happen at a later time, latest when the [file](#page-9-9) is opened again, or ara::core::Deinitial-

Some of the overloads of the [file](#page-9-9) opening functions receive an [ara::per::Open-](#page-95-4)[Mode](#page-95-4) as an argument. OpenModes can be combined using the operators "|" and "|=".

<span id="page-54-3"></span>**[SWS\_PER\_00514]** d[ara::per::operator](#page-96-4) "|" and [ara::per::operator](#page-96-5) "|=" take two [ara::per::OpenMode](#page-95-4) arguments and return the combined [ara::per:-](#page-95-4)

All [files](#page-9-9) of [Persistency](#page-9-1) are implicitly readable, even when opened as "write only", which is expressed by [ara::per::ReadWriteAccessor](#page-125-7) inheriting from [ara::](#page-115-5) [per::ReadAccessor](#page-115-5). The [ara::per::ReadAccessor](#page-115-5) class consequently also

<span id="page-54-4"></span>**[SWS\_PER\_00515]**{DRAFT} d[ara::per::ReadAccessor::SetPosition](#page-123-6) shall set the [file](#page-9-9) position to the provided position. If the provided position is located outside of the current content of the [file](#page-9-9) (including the position at the end of the [file](#page-9-9)), [ara::per::ReadAccessor::SetPosition](#page-123-6) shall keep the previous [file](#page-9-9) position

55 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[ara::per::ReadAccessor](#page-115-5) or [ara::per::ReadWriteAccessor](#page-125-7).

[ara::per::ReadWriteAccessor](#page-125-7).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

ara::core::Deinitialize is called.

ize is called.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[:OpenMode](#page-95-4).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

offers the methods related to [file](#page-9-9) positions.

and return [kInvalidPosition](#page-73-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[sor](#page-115-5).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-55-0"></span>**[SWS\_PER\_00516]**{DRAFT} d[ara::per::ReadAccessor::MovePosition](#page-124-2) shall move the [file](#page-9-9) position to offset bytes according to the provided origin. If the new position would be located outside of the current content of the [file](#page-9-9) (including the position at the end of the [file](#page-9-9)), [ara::per::ReadAccessor::MovePosition](#page-124-2) shall keep the previous [file](#page-9-9) position and return [kInvalidPosition](#page-73-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-55-1"></span>**[SWS\_PER\_00517]** d[ara::per::ReadAccessor::GetPosition](#page-123-7) shall return the current read/write position in the [file](#page-9-9). In the case of an empty [file](#page-9-9), the position

<span id="page-55-2"></span>**[SWS\_PER\_00518]**{DRAFT} d[ara::per::ReadAccessor::IsEof](#page-124-3) shall return true if the position is the last possible position in the [file](#page-9-9), i.e. the position directly after the last character in the [file](#page-9-9), or 0 in case the [file](#page-9-9) is empty.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[ara::per::ReadAccessor::IsEof](#page-124-3) will return true if the current position corresponds to the total [file](#page-9-9) size, which can be obtained separately using [ara::per::-](#page-122-2)

<span id="page-55-3"></span>**[SWS\_PER\_00519]**{DRAFT} d[ara::per::ReadAccessor::GetSize](#page-122-2) shall return

[Persistency](#page-9-1) does not care whether the content of a [file](#page-9-9) is text or some binary data, and therefore offers separate methods to access the [file](#page-9-9) content as text or as binary data. To read content from a text [file](#page-9-9), the [application](#page-9-4) may use one of the

<span id="page-55-4"></span>**[SWS\_PER\_00520]** d[ara::per::ReadAccessor::PeekChar](#page-117-4) shall return the character at the current [file](#page-9-9) position without changing the position.c*[\(RS\\_PER\\_-](#page-20-1)*

<span id="page-55-5"></span>**[SWS\_PER\_00521]** d[ara::per::ReadAccessor::GetChar](#page-118-4) shall return the character at the current [file](#page-9-9) position and advance the position by one.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-55-6"></span>**[SWS\_PER\_00522]** d[ara::per::ReadAccessor::ReadText](#page-119-2) shall read the text from the current position to the end of the [file](#page-9-9) and return it as an ara::core:-

<span id="page-55-7"></span>**[SWS\_PER\_00523]** d[ara::per::ReadAccessor::ReadText](#page-120-3) shall read the [n](#page-120-4) characters of text from the current position and return them as an ara::core::- String. The position shall be incremented by [n](#page-120-4). In case the end of the [file](#page-9-9) is reached during this operation, the available characters shall be returned, and the posi-

<span id="page-55-8"></span>**[SWS\_PER\_00524]** d[ara::per::ReadAccessor::ReadLine](#page-122-3) shall read all characters until the delimiter (defaulting to the newline character) or the end of the [file](#page-9-9) is reached, and return them as a ara::core::String. The delimiter shall not be included in the returned ara::core::String. The position shall be set to the char-

All these functions return characters with a size of eight bits, which are just so-called code units in case of UTF-8, not code points. [Persistency](#page-9-1) itself does not change or

56 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

:String. The position shall be set to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

shall be returned as 0.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

the current total size of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

following methods of the [ara::per::ReadAccessor](#page-115-5) class:

tion shall be set to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

acter following the delimiter or the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[ReadAccessor::GetSize](#page-122-2).

*[00004\)](#page-20-1)*

interpret the content of a [file](#page-9-9) when accessing it in text mode. It is assumed, though, that [files](#page-9-9) in the [File Storage](#page-9-5) are encoded as UTF-8 (see [RS\_AP\_00136]; this is also in line with the constraint for [StdCppImplementationDataType](#page-148-1) of category STRING in [\[3\]](#page-10-5), see [constr\_1674]). It is also assumed that line endings are handled

The following methods of the [ara::per::ReadAccessor](#page-115-5) class can be used by an

<span id="page-56-0"></span>**[SWS\_PER\_00525]** d[ara::per::ReadAccessor::PeekByte](#page-117-5) shall return the byte

<span id="page-56-1"></span>**[SWS\_PER\_00526]** d[ara::per::ReadAccessor::GetByte](#page-119-3) shall return the byte at the current [file](#page-9-9) position and advance the position by one.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-56-2"></span>**[SWS\_PER\_00527]** d[ara::per::ReadAccessor::ReadBinary](#page-120-5) shall read binary data from the current position to the end of the [file](#page-9-9) and return it as an ara::core:- :Vector of ara::core::Byte. The position shall be set to the end of the [file](#page-9-9).c

<span id="page-56-3"></span>**[SWS\_PER\_00528]** d[ara::per::ReadAccessor::ReadBinary](#page-121-3) shall read the [n](#page-121-4) characters of text from the current position and return them as an ara::core::- Vector of ara::core::Byte. The position shall be incremented by [n](#page-121-4). In case the end of the [file](#page-9-9) is reached during this operation, the available bytes shall be returned,

To write text to [files](#page-9-9), the [application](#page-9-4) may use the [ara::per::ReadWriteAc](#page-127-2)[cessor::WriteText](#page-127-2) method or the [ara::per::ReadWriteAccessor::opera](#page-128-2)[tor](#page-128-2) "«" of the [ara::per::ReadWriteAccessor](#page-125-7) class, which treat text in the same

<span id="page-56-4"></span>**[SWS\_PER\_00529]**{DRAFT} d[ara::per::ReadWriteAccessor::WriteText](#page-127-2) shall write the characters provided as ara::core::StringView to the [file](#page-9-9), overwriting current content and advancing the end of the [file](#page-9-9) if necessary. The position shall be set to character following the last character that was written during

<span id="page-56-5"></span>**[SWS\_PER\_00530]**{DRAFT} d[ara::per::ReadWriteAccessor::operator](#page-128-2) "«" shall write the characters provided as ara::core::StringView to the [file](#page-9-9), overwriting current content and advancing the end of the [file](#page-9-9) if necessary. The position shall be set to character following the last character that was written during this operation, or to the end of the [file](#page-9-9). If an error occurs during this operation, the [file](#page-9-9) content might be partially updated and the resulting [file](#page-9-9) position might not be as

To write binary data to a [file](#page-9-9), the [application](#page-9-4) may use the method [ara::per:-](#page-127-3) [:ReadWriteAccessor::WriteBinary](#page-127-3) of the [ara::per::ReadWriteAccessor](#page-125-7)

<span id="page-56-6"></span>**[SWS\_PER\_00531]**{DRAFT} d[ara::per::ReadWriteAccessor::WriteBinary](#page-127-3) [s](#page-9-9)hall write the bytes provided as ara::core::Span of ara::core::Byte to the

57 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

and the position shall be set to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

this operation, or to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

way as described above for e.g. [ara::per::ReadAccessor::ReadText](#page-119-2).

at the current [file](#page-9-9) position without changing the position.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

according to UNIX conventions, i.e. just LF ("\n").

[application](#page-9-4) to read binary content from a file:

*[\(RS\\_PER\\_00004\)](#page-20-1)*

expected.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

class.

[file](#page-9-9), overwriting current content and advancing the end of the [file](#page-9-9) if necessary. The position shall be set to byte following the last byte that was written during this

The [application](#page-9-4) may use [ara::per::ReadWriteAccessor::SetFileSize](#page-126-4) to explicitly set the [file](#page-9-9) size to a defined value in order to truncate a [file](#page-9-9) or to empty it. Enlarging [files](#page-9-9) is not supported by [ara::per::ReadWriteAccessor::Set-](#page-126-4)

<span id="page-57-3"></span>**[SWS\_PER\_00532]**{DRAFT} d[ara::per::ReadWriteAccessor::SetFileSize](#page-126-4) shall set the [file](#page-9-9) size to the provided value. The read/write position shall be set to the end of the [file](#page-9-9) if the current position is higher than the new [file](#page-9-9) size. If the provided value is larger than the current [file](#page-9-9) size, [ara::per::ReadWriteAccessor::-](#page-126-4)

When the [application](#page-9-4) changed a [file](#page-9-9), [Persistency](#page-9-1) will ensure that these changes are persisted. This can happen at any time, and latest when the [file](#page-9-9) is closed. To trigger an additional synchronization of the [file](#page-9-9) content to the persistent storage, the [application](#page-9-4) may call [ara::per::ReadWriteAccessor::-](#page-125-6)

<span id="page-57-4"></span>**[SWS\_PER\_00533]** dWhen [ara::per::ReadWriteAccessor::SyncToFile](#page-125-6) is called, [Persistency](#page-9-1) shall start writing the content of the [file](#page-9-9) to the persistent storage. The actual update of the persistent storage may still be ongoing or may not even

To gain information about stored [files](#page-9-9), the [Persistency](#page-9-1) provides the method [ara::per::FileStorage::GetFileInfo](#page-106-5). This method returns information about the time the [file](#page-9-9) was created ([creationTime](#page-98-6)), last modified ([modification-](#page-98-7)[Time](#page-98-7)), and last accessed ([accessTime](#page-98-8)), and how and by whom it was created [\(](#page-99-7)

<span id="page-57-1"></span>**[SWS\_PER\_00440]** dThe method [ara::per::FileStorage::GetFileInfo](#page-106-5) shall gather the required information into a [ara::per::FileInfo](#page-97-4) struct and return it to

In case the [Persistency](#page-9-1) uses a file system of the underlying OS, part of that information (like the creation or access time) can be obtained from the file system. This

<span id="page-57-2"></span>**[SWS\_PER\_00458]**{DRAFT} dIf [creationTime](#page-98-6), [modificationTime](#page-98-7), or [ac-](#page-98-8)

As an example, the [accessTime](#page-98-8) is not available for a read-only [File Storage](#page-9-5), and

58 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[fileCreationState](#page-99-7)) and last modified ([fileModificationState](#page-99-8)).

information might not be accurate if the [file](#page-9-9) is currently open.

would therefore be reported as "midnight 1970-01-01".

[cessTime](#page-98-8) are not available, they shall be set to 0.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

operation, or to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[SetFileSize](#page-126-4) shall return [kInvalidSize](#page-74-6).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

have started when this call returns.c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-57-0"></span>**7.4.1 Access to Additional Information about Files**

the [application](#page-9-4).c*[\(RS\\_PER\\_00004\)](#page-20-1)*

[FileSize](#page-126-4).

[SyncToFile](#page-125-6).

<span id="page-58-0"></span>**8 API Specification**

common functionality.

<span id="page-58-2"></span>**8.1.1 ara::core Types**

are defined as noexcept.

The APIs for accessing [File Storages](#page-9-5) and [Key-Value Storage](#page-9-6) are completely separate, and therefore divided into separate sections. Additional sections describe

The API of [Persistency](#page-9-1) is designed around the [ara::per::SharedHandle](#page-65-5) and [ara::per::UniqueHandle](#page-69-5), which are returned by factory functions like [ara:-](#page-79-3) [:per::OpenKeyValueStorage](#page-79-3) or [ara::per::FileStorage::OpenFileRead-](#page-106-4)[Write](#page-106-4). The classes defined in this chapter cannot be constructed directly by the [Adaptive Application](#page-9-4), and consequently the default constructors are considered

to be not publicly accessible (i.e. to be deleted, private, or protected).

The ara::per API is based heavily on the ara::core types defined in [\[2\]](#page-10-4).

ara::core::Result is used wherever possible, and because of this, most methods

Consequently, in situations where memory cannot be allocated for new objects, the [Persistency](#page-9-1) shall terminate the process by calling ara::core::Abort (see [\[2\]](#page-10-4)).

59 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-58-1"></span>**8.1 General Features of Persistency**

<span id="page-59-0"></span>**8.1.2 Update and Removal of Persistent Data**

<span id="page-59-1"></span>**8.1.2.1 RegisterApplicationDataUpdateCallback**

[File Storage](#page-9-5).

<span id="page-59-4"></span>**[SWS\_PER\_00356]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

<span id="page-59-2"></span>**8.1.2.2 UpdatePersistency**

*Kind:* function

*Symbol:* UpdatePersistency()

<span id="page-59-3"></span>**[SWS\_PER\_00357]** d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

these.

The [Persistency](#page-9-1) allows for updating and resetting/removing all installed [Key-](#page-9-6) [-Value Storages](#page-9-6) and [File Storages](#page-9-5). And the [application](#page-9-4) may also register a callback function that is called after the update of any [Key-Value Storage](#page-9-6) and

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

c*[\(RS\\_PER\\_00013,](#page-22-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-59-5"></span>5

60 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

was last accessed.

<span id="page-59-6"></span>after an update of persistent data took place. The function will be called with the shortName path of an updated Key-Value Storage or File Storage, and with the Executable version with which the Persistency

of the errors defined below, or a vendor specific

4

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails during the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored

PerErrc::kResourceBusy Returned if ResetPersistency is currently being

PerErrc::kOutOfStorageSpace Returned if the available storage space is

This method can be used to update the persistent data of the application during verification

error.

reset operation.

*Description:* Updates all Persistency File Storages and Key-Value Storages after a new manifest was

c*[\(RS\\_PER\\_00013,](#page-22-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Errors:* PerErrc::kPhysicalStorageFailure Returned if access to the storage fails during the

5

61 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ara::core::Result<void> ResetPersistency () noexcept;

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

update operation.

structural integrity is corrupted.

data fails during the update operation.

or a File Storage is currently in use.

insufficient for the update.

executed, or if RecoverKeyValueStorage or Reset KeyValueStorage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAll Files is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage

of the errors defined below, or a vendor specific

*Syntax:* ara::core::Result<void> UpdatePersistency () noexcept;

*Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

installed.

phase.

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-60-0"></span>**8.1.2.3 ResetPersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ResetPersistency() *Scope:* namespace ara::per

<span id="page-60-1"></span>**[SWS\_PER\_00358]** d

executed, or if RecoverKeyValueStorage or Reset KeyValueStorage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAll Files is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage

or a File Storage is currently in use.

4

*Description:* Resets all File Storages and Key-Value Storages by entirely removing their content.

c*[\(RS\\_PER\\_00009,](#page-21-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

62 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

KeyValueStorage is called next time.

*Header file:* #include "ara/per/update.h"

*[RS\\_AP\\_00132\)](#page-17-0)*

PerErrc::kResourceBusy Returned if UpdatePersistency is currently being

The File Storages and Key-Value Storages will be re-created when OpenFileStorage or Open

<span id="page-62-0"></span>**8.1.3 Redundancy Handling**

<span id="page-62-1"></span>**8.1.3.1 RecoveryReportKind**

*Kind:* enumeration *Symbol:* RecoveryReportKind *Scope:* namespace ara::per *Underlying type:* std::uint32\_t

<span id="page-62-2"></span>**[SWS\_PER\_00432]** d

*Values:*

can register the following callback function.

The [Persistency](#page-9-1) supports redundant storage of [Key-Value Storages](#page-9-6), [File](#page-9-5) [Storages](#page-9-5), and the [key-value pairs](#page-9-8) and [files](#page-9-9) contained in these. An error in the stored data that can be fixed using the redundantly stored data will be implicitly fixed when the [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) is accessed, an error is only returned by [Persistency](#page-9-1) when the redundancy fails. To be able to track whether [storage](#page-9-10) errors have been fixed using the available redundancy, the [application](#page-9-4)

*Syntax:* enum class RecoveryReportKind : std::uint32\_t {...};

<span id="page-62-7"></span>kKeyValueStorageRecoveryFailed= 1 A Key-Value Storage was corrupted, an insufficient

kKeyValueStorageRecovered= 2 A Key-Value Storage was corrupted, but a sufficient

kKeyRecoveryFailed= 3 A set of key-value pairs was corrupted, an

<span id="page-62-4"></span>kKeyRecovered= 4 A set of key-value pairs was corrupted, but a

5

63 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-62-5"></span>number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reported Elements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

<span id="page-62-3"></span>number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reported Elements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

<span id="page-62-6"></span>insufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reportedInstances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported Elements may be provided containing just this key.

sufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reportedInstances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported Elements may be provided containing just this key.

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements is empty, reportedInstances contains the indices of the affected File Storage copies.

<span id="page-63-6"></span>of valid copies existed. storage contains the short-name path of the File Storage, reported Elements contains the list of affected file names, reportedInstances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reported Elements may be provided containing just this file

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements contains the list of affected file names, reportedInstances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reported Elements may be provided containing just this file

<span id="page-63-3"></span>number of valid copies existed. storage contains the short-name path of the File Storage, reported Elements is empty, reportedInstances contains the indices of the affected File Storage copies.

<span id="page-63-5"></span>4

kFileStorageRecoveryFailed= 5 A File Storage was corrupted, an insufficient number

kFileStorageRecovered= 6 A File Storage was corrupted, but a sufficient

kFileRecoveryFailed= 7 A set of files was corrupted, an insufficient number

<span id="page-63-4"></span>name. kFileRecovered= 8 A set of files was corrupted, but a sufficient number

name.

*Symbol:* RegisterRecoveryReportCallback(std::function< void(const ara::core::InstanceSpecifier

*Syntax:* void RegisterRecoveryReportCallback (std::function< void(const

<span id="page-63-2"></span>5

64 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

recoveryReportCallback) noexcept;

&storage, ara::per::RecoveryReportKind recoveryReportKind, ara::core::Vector<

ara::core::String > reportedElements, ara::core::Vector< std::uint8\_t > reportedInstances)>

ara::core::InstanceSpecifier &storage, [ara::per::RecoveryReportKind](#page-62-7) recoveryReportKind, ara::core::Vector< ara::core::String > reported Elements, ara::core::Vector< std::uint8\_t > reportedInstances)>

*Header file:* #include "ara/per/recovery.h"

c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_AP\\_00122\)](#page-15-2)*

*Scope:* namespace ara::per

<span id="page-63-1"></span>**[SWS\_PER\_00433]** d

*Kind:* function

*Description:* Defines the reported recovery actions.

<span id="page-63-0"></span>**8.1.3.2 RegisterRecoveryReportCallback**

recoveryReportCallback)

report errors in the stored data that were corrected using the available redundancy. The function will be called with the shortName path of the affected Key-Value Storage or File Storage in storage and information on what has been corrected, placed in the parameters recoveryReportKind, reported

Elements, and reportedInstances.

This callback can be used in safety-aware applications to detect actions of the Persistency that

are related to the correctness of the persisted data and the reliability of the storage.

c*[\(RS\\_PER\\_00008,](#page-21-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

65 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

4 *Parameters (in):* recoveryReportCallback The callback function to be called by Persistency to

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/recovery.h"

*Description:* Register a recovery reporting callback with Persistency.

<span id="page-65-0"></span>**8.1.4 Handle Classes**

<span id="page-65-1"></span>**8.1.4.1 SharedHandle Class**

*Symbol:* SharedHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-65-3"></span>**[SWS\_PER\_00367]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-65-2"></span>**8.1.4.1.1 SharedHandle::SharedHandle**

*Symbol:* SharedHandle(SharedHandle &&sh) *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Move constructor for SharedHandle.

*Syntax:* [SharedHandle](#page-65-5) [\(SharedHandle](#page-65-5) &&sh) noexcept;

operators of the handle object.

*Parameters (in):* sh The SharedHandle object to be moved.

The source handle object is invalidated and cannot be used anymore.

66 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Syntax:* template <typename T>

*Template param:* typename T –

*Description:* Handle to a File Storage or Key-Value Storage.

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-65-4"></span>**[SWS\_PER\_00362]** d

*Kind:* class

This section contains the definition of the handle classes used in the API of the [Per](#page-9-1)[sistency](#page-9-1). The [ara::per::SharedHandle](#page-65-5) (templated via [typenameT](#page-65-6)) is used to provide shared access to either a [ara::per::KeyValueStorage](#page-82-5) or a [ara::per:-](#page-99-6) [:FileStorage](#page-99-6), while the [ara::per::UniqueHandle](#page-69-5) (templated via [typenameT](#page-69-6)) is used to provide non-shared access to either a [ara::per::ReadAccessor](#page-115-5) or a

[ara::per::ReadWriteAccessor](#page-125-7) to a [File Storage](#page-9-5).

<span id="page-65-6"></span><span id="page-65-5"></span>class SharedHandle final {...};

and can be passed between threads as needed.

Storage() and OpenKeyValueStorage().

A SharedHandle is returned by the functions OpenFileStorage() and OpenKeyValueStorage()

It provides the abstraction that is necessary to allow thread-safe implementation of OpenFile

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-66-3"></span>**[SWS\_PER\_00369]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-66-1"></span>**[SWS\_PER\_00368]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-66-2"></span>**[SWS\_PER\_00370]** d

*Kind:* function

*Exception Safety:* noexcept

*Symbol:* SharedHandle(const SharedHandle &sh)

*Syntax:* [SharedHandle](#page-65-5) (const [SharedHandle](#page-65-5) &sh) noexcept;

*Parameters (in):* sh The SharedHandle object to be copied.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* [SharedHandle&](#page-65-5) operator= [\(SharedHandle](#page-65-5) &&sh) &noexcept;

*Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

5

67 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* [SharedHandle&](#page-65-5) operator= (const [SharedHandle](#page-65-5) &sh) &noexcept; *Parameters (in):* sh The SharedHandle object to be copied. *Return value:* SharedHandle & The moved SharedHandle object.

The operator bool() shall be used to check the state of a handle object before using any other

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Copy constructor for SharedHandle.

<span id="page-66-0"></span>**8.1.4.1.2 SharedHandle::operator=**

*Symbol:* operator=(SharedHandle &&sh) *Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Symbol:* operator=(const SharedHandle &sh) *Scope:* class ara::per::SharedHandle

*Description:* Move assignment operator for SharedHandle.

operators of the handle object.

4

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

68 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Thread Safety:* re-entrant

<span id="page-67-4"></span>**[SWS\_PER\_00398]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Handle state.

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-67-2"></span>**[SWS\_PER\_00363]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-67-3"></span>**[SWS\_PER\_00364]** d

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-67-0"></span>**8.1.4.1.3 SharedHandle::operator bool**

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-67-1"></span>**8.1.4.1.4 SharedHandle::Operator->**

*Scope:* class ara::per::SharedHandle *Syntax:* T\* operator-> () noexcept;

*Return value:* T \* –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant arrow operator.

*Syntax:* explicit operator bool () const noexcept;

(e.g. after a move operation).

*Description:* Copy assignment operator for SharedHandle.

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-68-1"></span>**[SWS\_PER\_00402]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-68-2"></span>**[SWS\_PER\_00403]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Constant arrow operator.

<span id="page-68-0"></span>**8.1.4.1.5 SharedHandle::Operator\***

*Scope:* class ara::per::SharedHandle *Syntax:* T& operator\* () noexcept;

*Return value:* T & –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant dereference operator.

*Scope:* class ara::per::SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Constant dereference operator.

*Syntax:* const T& operator\* () const noexcept; *Return value:* const T & –

*Syntax:* const T\* operator-> () const noexcept; *Return value:* const T \* –

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

<span id="page-69-0"></span>**8.1.4.2 UniqueHandle Class**

*Symbol:* UniqueHandle *Scope:* namespace ara::per

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-69-1"></span>**8.1.4.2.1 UniqueHandle::UniqueHandle**

*Symbol:* UniqueHandle(UniqueHandle &&uh) *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Move constructor for UniqueHandle.

*Symbol:* UniqueHandle(const UniqueHandle &)

*Header file:* #include "ara/per/unique\_handle.h"

*Scope:* class ara::per::UniqueHandle

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120\)](#page-14-0)*

*Syntax:* [UniqueHandle](#page-69-5) [\(UniqueHandle](#page-69-5) &&uh) noexcept;

operators of the handle object.

*Syntax:* [UniqueHandle](#page-69-5) (const [UniqueHandle](#page-69-5) &)=delete;

*Description:* The copy constructor for UniqueHandle shall not be used.

*Parameters (in):* uh The UniqueHandle object to be moved.

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

70 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Syntax:* template <typename T>

*Template param:* typename T –

*Description:* Handle to a ReadAccessor or ReadWriteAccessor.

OpenFileReadWrite().

*Header file:* #include "ara/per/unique\_handle.h"

<span id="page-69-6"></span><span id="page-69-5"></span>class UniqueHandle final {...};

A UniqueHandle is returned by the functions OpenFileReadOnly(), OpenFileWriteOnly(), and

<span id="page-69-4"></span>**[SWS\_PER\_00359]** d

<span id="page-69-2"></span>**[SWS\_PER\_00371]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-69-3"></span>**[SWS\_PER\_00373]** d

*Kind:* function

*Kind:* class

<span id="page-70-0"></span>**8.1.4.2.2 UniqueHandle::operator=**

*Symbol:* operator=(UniqueHandle &&uh) *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Symbol:* operator=(const UniqueHandle &) *Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-70-1"></span>**8.1.4.2.3 UniqueHandle::operator bool**

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Syntax:* explicit operator bool () const noexcept;

*Description:* Move assignment operator for UniqueHandle.

operators of the handle object.

*Syntax:* [UniqueHandle&](#page-69-5) operator= (const [UniqueHandle](#page-69-5) &)=delete;

*Description:* The copy assignment operator for UniqueHandle shall not be used.

*Syntax:* [UniqueHandle&](#page-69-5) operator= [\(UniqueHandle](#page-69-5) &&uh) &noexcept;

*Parameters (in):* uh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

5

71 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

<span id="page-70-2"></span>**[SWS\_PER\_00372]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-70-4"></span>**[SWS\_PER\_00374]** d

<span id="page-70-3"></span>**[SWS\_PER\_00399]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

72 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

(e.g. after a move operation).

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

*Description:* Handle state.

<span id="page-71-0"></span>**8.1.4.2.4 UniqueHandle::Operator->**

*Scope:* class ara::per::UniqueHandle *Syntax:* T\* operator-> () noexcept;

*Return value:* T \* –

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant arrow operator.

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h"

*Description:* Constant arrow operator.

<span id="page-71-1"></span>**8.1.4.2.5 UniqueHandle::Operator\***

*Syntax:* const T\* operator-> () const noexcept; *Return value:* const T \* –

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-71-2"></span>**[SWS\_PER\_00360]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-71-3"></span>**[SWS\_PER\_00361]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-71-4"></span>**[SWS\_PER\_00400]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-72-0"></span>**[SWS\_PER\_00401]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Scope:* class ara::per::UniqueHandle *Syntax:* T& operator\* () noexcept;

*Return value:* T & –

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00002,](#page-19-0) [RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-16-1)*

73 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant dereference operator.

*Scope:* class ara::per::UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Constant dereference operator.

*Syntax:* const T& operator\* () const noexcept; *Return value:* const T & –

The [Persistency](#page-9-1) implements an error handling based on ara::core::Result.

The errors supported by the [Persistency](#page-9-1) are listed in [subsubsection](#page-73-1) [8.1.5.1.](#page-73-1)

*Syntax:* enum class PerErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-73-3"></span>kStorageNotFound= 1 The requested Key-Value Storage or File Storage is

Key-Value Storage.

<span id="page-73-6"></span>kKeyNotFound= 2 The provided key cannot be not found in the

kPhysicalStorageFailure= 4 An error occurred when accessing the physical

access rights. kIntegrityCorrupted= 5 The structural integrity of the storage could not be

<span id="page-73-4"></span>kValidationFailed= 6 The validation of redundancy measures failed for a

Storage. kEncryptionFailed= 7 The encryption or decryption failed for a single

kDataTypeMismatch= 8 The provided data type does not match the stored data type. kInitValueNotAvailable= 9 The operation could not be performed because no

kResourceBusy= 10 The operation could not be performed because the

kIsEof= 16 The application tried to read from the end of the file

<span id="page-73-9"></span>5

74 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-73-8"></span>kOutOfStorageSpace= 12 The allocated storage quota was exceeded. kFileNotFound= 13 The requested file name cannot be not found in the File Storage. kInvalidPosition= 15 SetPosition tried to move to a position that is not

kIllegalWriteAccess= 3 Opening a file for writing or changing, or

not configured in the AUTOSAR model.

storage is configured read-only.

a File Storage is corrupted.

<span id="page-73-5"></span>initial value is available.

resource is currently busy.

than the current size of the file).

or from an empty file.

synchronizing a key-value pair failed, because the

storage, e.g. because of a corrupted file system or corrupted hardware, or because of insufficient

established. This can happen when the internal structure of a Key-Value Storage or the meta data of

single key-value pair, for the whole Key-Value Storage, for a single file, or for the whole File

<span id="page-73-7"></span>key-value pair, for the whole Key-Value Storage, for a single file, or for the whole File Storage.

reachable (i.e. which is smaller than zero or greater

<span id="page-73-0"></span>**8.1.5 Errors**

<span id="page-73-1"></span>**8.1.5.1 PerErrc**

*Values:*

<span id="page-73-2"></span>**[SWS\_PER\_00311]** d

*Kind:* enumeration *Symbol:* PerErrc

*Scope:* namespace ara::per

*Underlying type:* ara::core::ErrorDomain::CodeType

4

<span id="page-74-4"></span>is free to define additional errors starting from 256.

*Syntax:* constexpr const ara::core::ErrorDomain& GetPerDomain () noexcept;

*Return value:* const ara::core::ErrorDomain & The global PerErrorDomain object.

*Symbol:* MakeErrorCode(PerErrc code, ara::core::ErrorDomain::SupportDataType data)

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(PerErrc](#page-73-3) code,

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

ara::core::ErrorDomain::SupportDataType data) noexcept;

<span id="page-74-5"></span>5

75 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

data Vendor defined data associated with the error.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the errors for Persistency.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the global PerErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Header file:* #include "ara/per/per\_error\_domain.h"

c*[\(RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00127\)](#page-15-1)*

<span id="page-74-0"></span>**8.1.5.2 GetPerDomain**

*Kind:* function *Symbol:* GetPerDomain() *Scope:* namespace ara::per

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-74-1"></span>**8.1.5.3 MakeErrorCode**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* namespace ara::per

<span id="page-74-2"></span>**[SWS\_PER\_00351]** d

<span id="page-74-3"></span>**[SWS\_PER\_00352]** d

kInvalidOpenMode= 17 Opening a file failed because the requested

<span id="page-74-6"></span>kInvalidSize= 18 SetFileSize tried to set a new size that is bigger than the current file size.

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

combination of OpenModes is invalid.

4

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* class PerException : public Exception {...};

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Exception type thrown by Persistency.

*Description:* Creates an error code.

<span id="page-75-0"></span>**8.1.5.4 PerException Class**

c*[\(RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00127\)](#page-15-1)*

<span id="page-75-1"></span>**8.1.5.4.1 PerException::PerException**

*Scope:* class ara::per::PerException

*Symbol:* PerException(ara::core::ErrorCode errorCode)

*Header file:* #include "ara/per/per\_error\_domain.h"

c*[\(RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

check the errors returned via ara::core::Result.

*Parameters (in):* errorCode The error code.

*Description:* Construct a new Persistency exception object containing an error code.

*Syntax:* explicit PerException (ara::core::ErrorCode errorCode) noexcept;

The error handling requires an ara::core::ErrorDomain, which can be used to

76 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-75-5"></span>**[SWS\_PER\_00354]** d

<span id="page-75-3"></span>**[SWS\_PER\_00355]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-75-2"></span>**8.1.5.5 PerErrorDomain Class**

<span id="page-75-4"></span>**[SWS\_PER\_00312]** d

<span id="page-75-6"></span>*Kind:* class *Symbol:* PerException *Scope:* namespace ara::per *Base class:* ara::core::Exception

*Kind:* class

<span id="page-76-6"></span>*Symbol:* PerErrorDomain *Scope:* namespace ara::per *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0101

c*[\(RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00127\)](#page-15-1)*

<span id="page-76-0"></span>**8.1.5.5.1 PerErrorDomain::Errc**

*Scope:* class ara::per::PerErrorDomain

*Syntax:* using Errc = PerErrc;

<span id="page-76-1"></span>**8.1.5.5.2 PerErrorDomain::Exception**

*Scope:* class ara::per::PerErrorDomain

*Syntax:* using Exception = PerException; *Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Alias for the exception base class.

<span id="page-76-2"></span>**8.1.5.5.3 PerErrorDomain::PerErrorDomain**

77 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Alias for the error code value enumeration.

<span id="page-76-4"></span>**[SWS\_PER\_00411]** d

c*[\(RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-76-5"></span>**[SWS\_PER\_00412]** d

c*[\(RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-76-3"></span>**[SWS\_PER\_00313]** d

*Kind:* type alias *Symbol:* Exception

*Derived from:* PerException

*Kind:* type alias *Symbol:* Errc

*Derived from:* PerErrc

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the error domain for Persistency.

*Syntax:* class PerErrorDomain final : public ErrorDomain {...};

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* PerErrorDomain()

<span id="page-77-0"></span>**8.1.5.5.4 PerErrorDomain::Name**

*Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the name of the error domain.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-77-1"></span>**8.1.5.5.5 PerErrorDomain::Message**

<span id="page-77-5"></span>*Symbol:* Message(CodeType errorCode) *Scope:* class ara::per::PerErrorDomain

*Header file:* #include "ara/per/per\_error\_domain.h"

*Description:* Returns the message associated with the error code.

*Syntax:* const char\* Name () const noexcept override;

*Return value:* const char \* The name of the error domain.

*Syntax:* const char\* Message (CodeType errorCode) const noexcept override;

*Return value:* const char \* The message associated with the error code.

78 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* errorCode The error code number.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-77-2"></span>**[SWS\_PER\_00314]** d

<span id="page-77-4"></span>*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-77-3"></span>**[SWS\_PER\_00315]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Scope:* class ara::per::PerErrorDomain *Syntax:* PerErrorDomain () noexcept;

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Creates a PerErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-78-0"></span>**8.1.5.5.6 PerErrorDomain::ThrowAsException**

<span id="page-78-2"></span>override;

*Header file:* #include "ara/per/per\_error\_domain.h"

*Scope:* class ara::per::PerErrorDomain

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

79 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-78-1"></span>**[SWS\_PER\_00350]** d

*Kind:* function

*Return value:* None *Thread Safety:* no

c*[\(RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121\)](#page-15-0)*

<span id="page-79-0"></span>**8.2 Key-Value Storage**

<span id="page-79-1"></span>**8.2.1 OpenKeyValueStorage**

<span id="page-79-2"></span>**[SWS\_PER\_00052]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< Key ValueStorage > >

*Header file:* #include "ara/per/key\_value\_storage.h"

went out of scope.

KeyValueStorage, or ResetKeyValueStorage.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

80 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

*Description:* Opens a Key-Value Storage.

[Storage](#page-9-6).

This section lists all functions and classes that are required to operate a [Key-Value](#page-9-6)

The following functions are used to get access to a [Key-Value Storage](#page-9-6), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to

*Syntax:* ara::core::Result[<SharedHandle](#page-65-5)[<KeyValueStorage>](#page-82-5) > OpenKeyValueStorage (const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

<span id="page-79-3"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

structural integrity is corrupted.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

OpenKeyValueStorage will fail with kResourceBusy when the Key-Value Storage is currently being modified by a call from another thread to UpdatePersistency, ResetPersistency, Recover

Because multiple threads can access the same Key-Value Storage concurrently, the Key-Value Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same Key-Value Storage

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

A Result containing a SharedHandle for the Key ValueStorage. In case of an error, it contains any of the errors defined below, or a vendor specific error.

match any PersistencyKeyValueStorageInterface

is currently being executed, or if RecoverKeyValue Storage or ResetKeyValueStorage is currently being executed for the same Key-Value Storage.

insufficient for the added/updated values.

get the amount of storage space allocated to the [Key-Value Storage](#page-9-6).

*Symbol:* OpenKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

<span id="page-80-4"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

of the errors defined below, or a vendor specific

match any PersistencyKeyValueStorageInterface

is currently being executed, or if ResetKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same

Key-Value Storage is currently in use.

insufficient for the added/updated values.

<span id="page-80-0"></span>**8.2.2 RecoverKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

*Description:* Recovers a Key-ValueStorage.

fail.

<span id="page-80-1"></span>**8.2.3 ResetKeyValueStorage**

*Scope:* namespace ara::per

<span id="page-80-3"></span>**[SWS\_PER\_00334]** d

*Kind:* function

*Symbol:* RecoverKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Syntax:* ara::core::Result<void> RecoverKeyValueStorage (const

ValueStorage, or ResetKeyValueStorage.

outdated or initial value, or might be lost.

*Symbol:* ResetKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

<span id="page-80-5"></span>5

81 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

RecoverKeyValueStorage allows to recover a Key-Value Storage when the redundancy checks

This method does a best-effort recovery of all key-value pairs. After recovery, keys might show

It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverKey

<span id="page-80-2"></span>**[SWS\_PER\_00333]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[00132\)](#page-17-0)*

PersistencyKeyValueStorageInterface.

configured for this Executable.

of the errors defined below, or a vendor specific

match any PersistencyKeyValueStorageInterface

is currently being executed, or if RecoverKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same

Key-Value Storage is currently in use.

insufficient for the added/updated values.

<span id="page-81-2"></span>PersistencyKeyValueStorageInterface.

below, or a vendor specific error.

case of an error, it contains any of the errors defined

4

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

Key-Value Storage will appear as if it was newly installed from the current manifest. It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverKey

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<std::uint64\_t> GetCurrentKeyValueStorageSize (const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the occupied space in bytes. In

5

82 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

ResetKeyValueStorage allows to reset a Key-Value Storage to the initial state, containing only key-value pairs which were deployed from the manifest, with their initial values. Afterwards, the

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Syntax:* ara::core::Result<void> ResetKeyValueStorage (const

ValueStorage, or ResetKeyValueStorage.

*Symbol:* GetCurrentKeyValueStorageSize(const ara::core::InstanceSpecifier &kvs)

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Resets a Key-Value Storage to the initial state.

<span id="page-81-0"></span>**8.2.4 GetCurrentKeyValueStorageSize**

*Errors:*

*[00132\)](#page-17-0)*

<span id="page-81-1"></span>**[SWS\_PER\_00405]** d

*Kind:* function

*Exception Safety:* noexcept

*Scope:* namespace ara::per

match any PersistencyKeyValueStorageInterface

configured for this Executable.

4

c*[\(RS\\_PER\\_00017,](#page-22-5) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

This section shows the methods available for a [ara::per::KeyValueStorage](#page-82-5) ob-

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

The returned size includes all meta data and the space used for redundancy and backups. The returned size is only accurate if no other operation on the Key-Value Storage takes place at

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Thread Safety:* re-entrant

*Header file:* #include "ara/per/key\_value\_storage.h"

the same time.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* class KeyValueStorage final {...}; *Header file:* #include "ara/per/key\_value\_storage.h"

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00146\)](#page-18-2)*

<span id="page-82-1"></span>**8.2.5.1 KeyValueStorage::KeyValueStorage**

*Scope:* class ara::per::KeyValueStorage *Syntax:* KeyValueStorage ()=delete; *Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-82-0"></span>**8.2.5 KeyValueStorage Class**

<span id="page-82-4"></span>**[SWS\_PER\_00339]** d

*Kind:* class

<span id="page-82-5"></span>*Symbol:* KeyValueStorage *Scope:* namespace ara::per

<span id="page-82-3"></span>**[SWS\_PER\_00459]**{DRAFT} d

*Symbol:* KeyValueStorage()

*Kind:* function

<span id="page-82-2"></span>**[SWS\_PER\_00322]** d

*Description:* Returns the space in bytes currently occupied by a Key-Value Storage.

ject obtained from a call to [ara::per::OpenKeyValueStorage](#page-79-3).

*Description:* The Key-Value Storage contains a set of keys with associated values.

*Description:* The default constructor for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00146\)](#page-18-2)*

83 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Errors:*

*Kind:* function

<span id="page-83-3"></span>**[SWS\_PER\_00324]** d

<span id="page-83-1"></span>**[SWS\_PER\_00323]** d

<span id="page-83-2"></span>**[SWS\_PER\_00325]** d

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* KeyValueStorage(KeyValueStorage &&kvs)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* KeyValueStorage(const KeyValueStorage &)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* class ara::per::KeyValueStorage

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-83-0"></span>**8.2.5.2 KeyValueStorage::operator=**

*Symbol:* operator=(KeyValueStorage &&kvs) *Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* operator=(const KeyValueStorage &) *Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120\)](#page-14-0)*

*Syntax:* [KeyValueStorage](#page-82-5) [\(KeyValueStorage](#page-82-5) &&kvs)=delete;

*Description:* The move constructor for KeyValueStorage shall not be used.

*Syntax:* [KeyValueStorage](#page-82-5) (const [KeyValueStorage](#page-82-5) &)=delete;

*Syntax:* [KeyValueStorage&](#page-82-5) operator= [\(KeyValueStorage](#page-82-5) &&kvs) &=delete;

*Syntax:* [KeyValueStorage&](#page-82-5) operator= (const [KeyValueStorage](#page-82-5) &)=delete;

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

84 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The move assignment operator for KeyValueStorage shall not be used.

*Description:* The copy constructor for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Scope:* class ara::per::KeyValueStorage

A Result containing a list of available keys. In case of an error, it contains any of the errors defined

below, or a vendor specific error.

structural integrity is corrupted.

<span id="page-84-0"></span>**8.2.5.3 KeyValueStorage::~KeyValueStorage**

<span id="page-84-5"></span>**[SWS\_PER\_00050]** d

<span id="page-84-3"></span>**[SWS\_PER\_00042]** d

*Kind:* function *Symbol:* GetAllKeys()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-84-4"></span>**[SWS\_PER\_00043]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ~KeyValueStorage()

*Scope:* class ara::per::KeyValueStorage *Syntax:* ~KeyValueStorage () noexcept;

<span id="page-84-1"></span>**8.2.5.4 KeyValueStorage::GetAllKeys**

*Scope:* class ara::per::KeyValueStorage

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-84-2"></span>**8.2.5.5 KeyValueStorage::KeyExists**

*Description:* Returns a list of all currently available keys of this Key-Value Storage.

<span id="page-84-6"></span>const noexcept;

ara::core::String > >

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Destructor for KeyValueStorage.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-18-3)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllKeys ()

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1)*

85 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

The list of keys is only accurate if no key-value pair is added or deleted at the same time.

<span id="page-85-3"></span>or false if it couldn't. In case of an error, it contains any of the errors defined below, or a vendor specific

<span id="page-85-2"></span>an error, it contains any of the errors defined below,

or a vendor specific error.

Key-Value Storage.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-85-1"></span>**[SWS\_PER\_00332]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Symbol:* KeyExists(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-85-0"></span>**8.2.5.6 KeyValueStorage::GetValue**

*Symbol:* GetValue(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

<span id="page-85-4"></span>noexcept;

*Parameters (in):* key The key to look up.

*Description:* Checks if a key-value pair exists in this Key-Value Storage.

result is not valid anymore.

*Syntax:* ara::core::Result<bool> KeyExists (ara::core::StringView key) const

*Return value:* ara::core::Result< bool > A Result containing true if the key could be located

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

*Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result containing the retrieved value. In case of

5

86 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

The result is only accurate if no key-value pair is added or deleted at the same time. E.g. when a key-value pair is removed in another thread directly after this function returned "true", the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

ara::core::Result<T> GetValue (ara::core::StringView key) const

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

structural integrity is corrupted.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Parameters (in):* key The key that shall be checked.

4

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Header file:* #include "ara/per/key\_value\_storage.h"

key-value pair.

<span id="page-86-0"></span>**8.2.5.7 KeyValueStorage::SetValue**

*Scope:* class ara::per::KeyValueStorage *Syntax:* template <class T>

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-86-1"></span>**[SWS\_PER\_00046]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Description:* Returns the value assigned to a key of this Key-Value Storage.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* SetValue(ara::core::StringView key, const T &value)

<span id="page-86-3"></span>&value) noexcept;

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

value The value to store. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same

ara::core::Result<void> SetValue (ara::core::StringView key, const T

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of an already stored value

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

5

87 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-86-2"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

does not match the templated type.

insufficient for the added/updated value.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of stored value does not

structural integrity is corrupted.

match the templated type.

<span id="page-87-4"></span>of the errors defined below, or a vendor specific

4

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<void> RemoveKey (ara::core::StringView key)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

88 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

RemoveKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

Key-Value Storage.

the structural integrity is corrupted.

*Parameters (in):* key The key to be removed.

*Description:* Removes a key and the associated value from this Key-Value Storage.

ResetKey for the same key-value pair.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

If a value already exists and has the same data type as the new value, it is overwritten. If the new value has a different data type than the stored value, kDataTypeMismatch is returned. SetValue may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

*Description:* Stores a key-value pair in this Key-Value Storage.

<span id="page-87-0"></span>**8.2.5.8 KeyValueStorage::RemoveKey**

*Symbol:* RemoveKey(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-87-1"></span>**8.2.5.9 KeyValueStorage::RecoverKey**

<span id="page-87-3"></span>**[SWS\_PER\_00427]** d

<span id="page-87-2"></span>**[SWS\_PER\_00047]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

ResetKey for the same key-value pair.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-88-2"></span>of the errors defined below, or a vendor specific

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[00132\)](#page-17-0)*

<span id="page-88-1"></span>**[SWS\_PER\_00426]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* RecoverKey(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-88-0"></span>**8.2.5.10 KeyValueStorage::ResetKey**

*Symbol:* ResetKey(ara::core::StringView key) *Scope:* class ara::per::KeyValueStorage

*Description:* Recovers a single key-value pair of this Key Value Storage.

ResetKey for the same key-value pair.

*Parameters (in):* key The key to be reset.

*Syntax:* ara::core::Result<void> RecoverKey (ara::core::StringView key)

might contain outdated or initial content, or might be lost.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> ResetKey (ara::core::StringView key) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

89 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

This method allows to recover a single key-value pair when the redundancy checks fail.

This method does a best-effort recovery of the key-value pair. After recovery, the key-value pair

RecoverKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

Key-Value Storage.

the structural integrity is corrupted.

insufficient for the restored value.

<span id="page-88-3"></span>of the errors defined below, or a vendor specific

*Parameters (in):* key The key to be recovered.

4

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-89-0"></span>**8.2.5.11 KeyValueStorage::RemoveAllKeys**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

*Description:* Resets a key of this Key-Value Storage to its initial value.

initial value for the key.

it was newly installed from the current manifest.

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

90 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

ResetKey for the same key-value pair.

*Syntax:* ara::core::Result<void> RemoveAllKeys () noexcept;

*Errors:*

*[00132\)](#page-17-0)*

*Errors:*

<span id="page-89-1"></span>**[SWS\_PER\_00048]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* RemoveAllKeys()

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kInitValueNotAvailable Returned if no intitial value was configured for this key.

ResetKey allows to reset a single key to its initial value. If the key is currently not available in the Key-Value Storage, it is re-created. Afterwards, the key-value pair will appear in both cases as if

ResetKey will fail with kInitValueNotAvailable when neither design nor deployment define an

ResetKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, RemoveKey, RecoverKey, or

the structural integrity is corrupted.

insufficient for the restored value.

<span id="page-89-2"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

<span id="page-90-5"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

insufficient for the added/updated values.

4

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1)*

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Description:* Triggers flushing of changed key-value pairs of the Key-Value Storage to the physical storage.

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

<span id="page-90-4"></span>5

91 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

DiscardPendingChanges, SetValue, RemoveKey, RecoverKey, or ResetKey.

RemoveAllKeys may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, RemoveKey, RecoverKey, or

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption of stored data fails.

SyncToStorage may be delayed by an ongoing call from another thread to RemoveAllKeys,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Description:* Removes all key-value pairs and associated values from this Key-Value Storage.

ResetKey.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-90-0"></span>**8.2.5.12 KeyValueStorage::SyncToStorage**

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-90-1"></span>**8.2.5.13 KeyValueStorage::DiscardPendingChanges**

*Syntax:* ara::core::Result<void> SyncToStorage () noexcept;

<span id="page-90-2"></span>**[SWS\_PER\_00049]** d

*Kind:* function *Symbol:* SyncToStorage()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-90-3"></span>**[SWS\_PER\_00365]** d

*Kind:* function

*Symbol:* DiscardPendingChanges()

*Errors:*

of the errors defined below, or a vendor specific

4

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Description:* Removes all pending changes to this Key-Value Storage since the last call to SyncToStorage()

c*[\(RS\\_PER\\_00002,](#page-19-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0)*

92 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

or since this Key-Value Storage was opened using OpenKeyValueStorage().

error.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

DiscardPendingChanges may be delayed by an ongoing call from another thread to RemoveAll Keys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, RemoveKey, RecoverKey,

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

structural integrity is corrupted.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Syntax:* ara::core::Result<void> DiscardPendingChanges () noexcept;

*Scope:* class ara::per::KeyValueStorage

*Header file:* #include "ara/per/key\_value\_storage.h"

or ResetKey.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Errors:*

This section lists all functions and classes that are required to operate a [File Stor-](#page-9-5)

The following functions are used to get access to a [File Storage](#page-9-5), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to get the amount of storage space allocated to the [File Storage](#page-9-5). In addition, operators are present to combine the [ara::per::OpenMode](#page-95-4) values passed as [mode](#page-107-2) to the

*Syntax:* ara::core::Result[<SharedHandle](#page-65-5)[<FileStorage>](#page-99-6) > OpenFileStorage (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

<span id="page-92-3"></span>PersistencyFileStorageInterface.

configured for this Executable.

structural integrity is corrupted.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

same File Storage.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

OpenFileStorage will fail with kResourceBusy when the File Storage is currently being modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or

Because multiple threads can access the same File Storage concurrently, the File Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same File Storage went out of scope.

93 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

A Result containing a SharedHandle for the File Storage. In case of an error, it contains any of the errors defined below, or a vendor specific error.

match any PersistencyFileStorageInterface

is currently being executed, or if RecoverAllFiles or ResetAllFiles is currently being executed for the

insufficient for the added/updated files.

<span id="page-92-0"></span>**8.3 File Storage**

[OpenFile\\*](#page-107-1) functions.

<span id="page-92-1"></span>**8.3.1 OpenFileStorage**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< File Storage > >

*Header file:* #include "ara/per/file\_storage.h"

ResetAllFiles.

*Description:* Opens a File Storage.

*Symbol:* OpenFileStorage(const ara::core::InstanceSpecifier &fs)

<span id="page-92-2"></span>**[SWS\_PER\_00116]** d

[age](#page-9-5).

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> RecoverAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

currently in use.

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or ResetAll

This method does a best-effort recovery of all files. After recovery, files might show outdated or

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

RecoverAllFiles recovers a File Storage when the redundancy checks fail.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_-](#page-13-2) [00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_-](#page-16-1)*

94 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-93-4"></span>PersistencyFileStorageInterface.

configured for this Executable.

insufficient for the restored files.

of the errors defined below, or a vendor specific

match any PersistencyFileStorageInterface

is currently being executed, or if ResetAllFiles is currently being executed for the same File Storage, or a SharedHandle of the same File Storage is

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-93-0"></span>**8.3.2 RecoverAllFiles**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-93-1"></span>**8.3.3 ResetAllFiles**

<span id="page-93-3"></span>**[SWS\_PER\_00336]** d

*Errors:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

Files.

*Description:* Recovers a File Storage, including all files.

initial content, or might be lost.

*Symbol:* RecoverAllFiles(const ara::core::InstanceSpecifier &fs)

Specifier &fs) noexcept;

<span id="page-93-2"></span>**[SWS\_PER\_00335]** d

<span id="page-94-2"></span>PersistencyFileStorageInterface.

configured for this Executable.

insufficient for the restored files.

<span id="page-94-3"></span>PersistencyFileStorageInterface.

of the errors defined below, or a vendor specific

match any PersistencyFileStorageInterface

is currently being executed, or if RecoverAllFiles is currently being executed for the same File Storage, or a SharedHandle of the same File Storage is

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

Files.

*[00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-94-1"></span>**[SWS\_PER\_00406]** d

*Kind:* function

<span id="page-94-0"></span>**8.3.4 GetCurrentFileStorageSize**

*Scope:* namespace ara::per

*Description:* Resets a File Storage, including all files.

*Symbol:* ResetAllFiles(const ara::core::InstanceSpecifier &fs)

Specifier &fs) noexcept;

*Syntax:* ara::core::Result<void> ResetAllFiles (const ara::core::Instance

if it was newly installed from the current manifest.

*Symbol:* GetCurrentFileStorageSize(const ara::core::InstanceSpecifier &fs)

*Syntax:* ara::core::Result<std::uint64\_t> GetCurrentFileStorageSize (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

5

95 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_-](#page-13-2) [00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_-](#page-16-1)*

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

currently in use.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available storage space is

ResetAllFiles resets a File Storage to the initial state, containing only the files which were deployed from the manifest, with their initial content. Afterwards, the File Storage will appear as

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or ResetAll

case of an error, it contains any of the errors defined

match any PersistencyFileStorageInterface

when the file is opened. This mode cannot be

file is opened. This mode cannot be combined with

This mode cannot be combined with kAtTheEnd.

combined with kAtTheEnd.

kAtTheBeginning or kTruncate.

below, or a vendor specific error.

configured for this Executable.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

The returned size includes all meta data and the space used for redundancy and backups. The returned size is only accurate if no other operation on the File Storage takes place at the

<span id="page-95-4"></span>kAtTheBeginning= 1 << 0 Sets the seek position to the beginning of the file

kAtTheEnd= 1 << 1 Sets the seek position to the end of the file when the

kTruncate= 1 << 2 Removes existing content when the file is opened.

kAppend= 1 << 3 Append to the end. Always seeks to the end of the

The values can be combined (using | and |=) as long as they do not contradict each other.

96 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

file before writing.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

4 *Return value:* ara::core::Result< std::uint64\_t > A Result containing the occupied space in bytes. In

c*[\(RS\\_PER\\_00017,](#page-22-5) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-95-0"></span>**8.3.5 OpenMode**

*Values:*

<span id="page-95-3"></span>**[SWS\_PER\_00147]** d

*Kind:* enumeration *Symbol:* OpenMode

*Scope:* namespace ara::per *Underlying type:* std::uint32\_t

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-95-1"></span>**8.3.6 operator| for FileStorage::OpenMode**

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-95-2"></span>**[SWS\_PER\_00144]** d

*Header file:* #include "ara/per/file\_storage.h"

same time.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Description:* Returns the space in bytes currently occupied by a File Storage.

*Syntax:* enum class OpenMode : std::uint32\_t {...};

*Description:* This enumeration defines how a file shall be opened.

*Errors:*

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-96-2"></span>**[SWS\_PER\_00434]** d

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-96-1"></span>**8.3.8 FileCreationState**

*Kind:* enumeration *Symbol:* FileCreationState *Scope:* namespace ara::per *Underlying type:* std::uint32\_t

<span id="page-96-3"></span>**[SWS\_PER\_00435]** d

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Merges two OpenMode modifiers into one.

<span id="page-96-0"></span>**8.3.7 operator|= for FileStorage::OpenMode**

*Symbol:* operator|=(OpenMode &left, const OpenMode &right)

*Description:* Merges an OpenMode modifier into this OpenMode.

*Symbol:* operator|(OpenMode left, OpenMode right)

*Syntax:* constexpr [OpenMode](#page-95-4) operator| [\(OpenMode](#page-95-4) left, [OpenMode](#page-95-4) right);

*Return value:* OpenMode returns Merged OpenMode modifiers.

*Syntax:* [OpenMode&](#page-95-4) operator|= [\(OpenMode](#page-95-4) &left, const [OpenMode](#page-95-4) &right);

<span id="page-96-5"></span>right Right OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121\)](#page-15-0)*

*Values:* kCreatedDuringInstallion= 1 The file was created by Persistency after installation

5

97 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

of the application or after ResetPersistency.

*Parameters (in):* left Left OpenMode modifiers.

*Syntax:* enum class FileCreationState : std::uint32\_t {...};

*Return value:* OpenMode & returns The modified OpenMode.

<span id="page-96-4"></span>right Second OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121\)](#page-15-0)*

*Parameters (in):* left First OpenMode modifiers.

4

*Header file:* #include "ara/per/file\_storage.h"

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00122\)](#page-15-2)*

*Scope:* namespace ara::per

*Syntax:* struct FileInfo {...}; *Header file:* #include "ara/per/file\_storage.h"

<span id="page-97-1"></span>**8.3.10 FileInfo**

<span id="page-97-3"></span>**[SWS\_PER\_00437]** d

<span id="page-97-4"></span>*Kind:* struct *Symbol:* FileInfo

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-97-0"></span>**8.3.9 FileModificationState**

*Kind:* enumeration *Symbol:* FileModificationState *Scope:* namespace ara::per *Underlying type:* std::uint32\_t

<span id="page-97-2"></span>**[SWS\_PER\_00436]** d

*Values:*

*Description:* This enumeration describes how and when a file was created.

*Syntax:* enum class FileModificationState : std::uint32\_t {...};

*Description:* This enumeration describes how and when a file was last modified.

*Description:* This structure contains additional information on a file returned by GetFileInfo.

98 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

kCreatedDuringUpdate= 2 The file was created by Persistency during an update. kCreatedDuringReset= 3 The file was re-created due to a call to ResetFile or ResetAllFiles.

kCreatedDuringRecovery= 4 The file was re-created by Persistency after a

kModifiedDuringUpdate= 2 The file was last modified by Persistency during an update. kModifiedDuringReset= 3 The file was last modified by Persistency due to a

kModifiedDuringRecovery= 4 The file was last modified by Persistency after a

kModifiedByApplication= 5 The file was last modified by the application.

call to ResetFile or ResetAllFiles.

corruption was detected.

kCreatedByApplication= 5 The file was created by the application.

corruption was detected.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00122\)](#page-15-2)*

<span id="page-98-0"></span>**8.3.10.1 FileInfo.creationTime**

*Scope:* struct ara::per::FileInfo

<span id="page-98-1"></span>**8.3.10.2 FileInfo.modificationTime**

*Syntax:* std::uint64\_t creationTime; *Header file:* #include "ara/per/file\_storage.h"

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was created.

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last modified.

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last accessed.

99 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-98-3"></span>**[SWS\_PER\_00441]** d

c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-98-4"></span>**[SWS\_PER\_00442]** d

c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-98-5"></span>**[SWS\_PER\_00443]** d

<span id="page-98-8"></span>*Kind:* variable *Symbol:* accessTime

*Type:* std::uint64\_t

*Kind:* variable

<span id="page-98-7"></span>*Symbol:* modificationTime *Scope:* struct ara::per::FileInfo

*Syntax:* std::uint64\_t modificationTime;

*Header file:* #include "ara/per/file\_storage.h"

*Type:* std::uint64\_t

<span id="page-98-2"></span>**8.3.10.3 FileInfo.accessTime**

*Scope:* struct ara::per::FileInfo

*Syntax:* std::uint64\_t accessTime; *Header file:* #include "ara/per/file\_storage.h"

<span id="page-98-6"></span>*Kind:* variable *Symbol:* creationTime

*Type:* std::uint64\_t

c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-99-4"></span>**[SWS\_PER\_00444]** d

c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-99-5"></span>**[SWS\_PER\_00445]** d

c*[\(RS\\_PER\\_00004\)](#page-20-1)*

<span id="page-99-2"></span>**8.3.11 FileStorage Class**

<span id="page-99-3"></span>**[SWS\_PER\_00340]** d

*Kind:* class *Symbol:* FileStorage

*Scope:* namespace ara::per

*Kind:* variable

<span id="page-99-8"></span>*Symbol:* fileModificationState *Scope:* struct ara::per::FileInfo *Type:* FileModificationState

<span id="page-99-7"></span>*Kind:* variable *Symbol:* fileCreationState *Scope:* struct ara::per::FileInfo *Type:* FileCreationState

<span id="page-99-0"></span>**8.3.10.4 FileInfo.fileCreationState**

*Syntax:* FileCreationState fileCreationState;

*Description:* Information on how and by whom the file was created.

*Syntax:* FileModificationState fileModificationState;

*Description:* Information on how and by whom the file was last modified.

obtained from a call to [ara::per::OpenFileStorage](#page-92-3).

*Syntax:* class FileStorage final {...};

This section shows the methods available for a [ara::per::FileStorage](#page-99-6) object

<span id="page-99-6"></span>5

100 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-99-1"></span>**8.3.10.5 FileInfo.fileModificationState**

*Header file:* #include "ara/per/file\_storage.h"

4

*Description:* The File Storage contains a set of files identified by their file names.

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-100-0"></span>**8.3.11.1 FileStorage::FileStorage**

*Scope:* class ara::per::FileStorage *Syntax:* FileStorage ()=delete; *Header file:* #include "ara/per/file\_storage.h"

*Symbol:* FileStorage(FileStorage &&fs) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* FileStorage(const FileStorage &) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-100-1"></span>**8.3.11.2 FileStorage::operator=**

<span id="page-100-2"></span>**[SWS\_PER\_00327]** d

<span id="page-100-5"></span>**[SWS\_PER\_00460]**{DRAFT} d

*Kind:* function *Symbol:* FileStorage()

<span id="page-100-3"></span>**[SWS\_PER\_00326]** d

<span id="page-100-4"></span>**[SWS\_PER\_00328]** d

*Kind:* function

*Kind:* function

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00146\)](#page-18-2)*

*Description:* The default constructor for FileStorage shall not be used.

*Syntax:* [FileStorage](#page-99-6) [\(FileStorage](#page-99-6) &&fs)=delete;

*Description:* The move constructor for FileStorage shall not be used.

*Syntax:* [FileStorage](#page-99-6) (const [FileStorage](#page-99-6) &)=delete;

*Description:* The copy constructor for FileStorage shall not be used.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

101 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00146\)](#page-18-2)*

*Kind:* function

<span id="page-101-3"></span>**[SWS\_PER\_00329]** d

<span id="page-101-4"></span>**[SWS\_PER\_00330]** d

<span id="page-101-2"></span>**[SWS\_PER\_00110]** d

*Kind:* function

*Symbol:* GetAllFileNames()

*Kind:* function *Symbol:* ~FileStorage()

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Symbol:* operator=(FileStorage &&fs) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* operator=(const FileStorage &) *Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-101-0"></span>**8.3.11.3 FileStorage::~FileStorage**

*Scope:* class ara::per::FileStorage *Syntax:* ~FileStorage () noexcept;

*Header file:* #include "ara/per/file\_storage.h" *Description:* Destructor for FileStorage.

<span id="page-101-1"></span>**8.3.11.4 FileStorage::GetAllFileNames**

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120\)](#page-14-0)*

*Syntax:* [FileStorage&](#page-99-6) operator= [\(FileStorage](#page-99-6) &&fs) &=delete;

*Syntax:* [FileStorage&](#page-99-6) operator= (const [FileStorage](#page-99-6) &)=delete;

*Description:* The copy assignment operator for FileStorage shall not be used.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-18-3)*

<span id="page-101-5"></span>5

102 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The move assignment operator for FileStorage shall not be used.

A Result containing a list of available file names. In case of an error, it contains any of the errors defined

below, or a vendor specific error.

structural integrity is corrupted.

<span id="page-102-2"></span>PersistencyFile.fileName of a configured file.

the structural integrity is corrupted.

of the errors defined below, or a vendor specific

ResetFile with the same file name is currently being

4

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

The list of file names is only accurate if no file is added or deleted at the same time.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00127,](#page-15-1)*

*Syntax:* ara::core::Result<void> DeleteFile (ara::core::StringView fileName)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

103 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

executed.

PerErrc::kResourceBusy Returned if the file is open, or if RecoverFile or

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Parameters (in):* fileName File name of the file. May correspond to the

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > GetAllFile

Names () const noexcept;

*Description:* Returns a list of all currently available file names of this File Storage.

*Scope:* class ara::per::FileStorage

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-102-0"></span>**8.3.11.5 FileStorage::DeleteFile**

*Scope:* class ara::per::FileStorage

*Symbol:* DeleteFile(ara::core::StringView fileName)

noexcept;

<span id="page-102-1"></span>**[SWS\_PER\_00111]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Errors:*

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/file\_storage.h"

ara::core::String > >

<span id="page-103-4"></span>PersistencyFile.fileName of a configured file.

or false if it couldn't. In case of an error, it contains any of the errors defined below, or a vendor specific

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<bool> FileExists (ara::core::StringView fileName)

*Return value:* ara::core::Result< bool > A Result containing true if the file could be located

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

104 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

The result is only accurate if no file is added or deleted at the same time. E.g. when a file is removed in another thread directly after this function returned "true", the result is not valid

structural integrity is corrupted.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Parameters (in):* fileName File name of the file. May correspond to the

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

This operation will fail with kResourceBusy when the file is currently open.

*Header file:* #include "ara/per/file\_storage.h" *Description:* Deletes a file from this File Storage.

<span id="page-103-0"></span>**8.3.11.6 FileStorage::FileExists**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Checks if a file exists in this File Storage.

anymore.

*Symbol:* FileExists(ara::core::StringView fileName)

const noexcept;

<span id="page-103-2"></span>**[SWS\_PER\_00112]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-103-3"></span>**[SWS\_PER\_00337]** d

<span id="page-103-1"></span>**8.3.11.7 FileStorage::RecoverFile**

*Errors:*

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

<span id="page-104-2"></span>PersistencyFile.fileName of a configured file.

of the errors defined below, or a vendor specific

File with the same file name is currently being

<span id="page-104-3"></span>PersistencyFile.fileName of a configured file.

of the errors defined below, or a vendor specific

insufficient for the restored file.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[00132\)](#page-17-0)*

*Symbol:* RecoverFile(ara::core::StringView fileName)

noexcept;

*Syntax:* ara::core::Result<void> RecoverFile (ara::core::StringView fileName)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or Reset

executed.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

This method does a best-effort recovery of the file. After recovery, the file might show outdated

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

This method allows to recover a single file when the redundancy checks fail.

It will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<void> ResetFile (ara::core::StringView fileName)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

105 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

*Parameters (in):* fileName File name of the file. May correspond to the

or initial content, or might be lost.

*Parameters (in):* fileName File name of the file. May correspond to the

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Description:* Recovers a file of this File Storage.

<span id="page-104-0"></span>**8.3.11.8 FileStorage::ResetFile**

*Symbol:* ResetFile(ara::core::StringView fileName)

noexcept;

*Scope:* class ara::per::FileStorage

<span id="page-104-1"></span>**[SWS\_PER\_00338]** d

*Kind:* function

*Exception Safety:* noexcept

RecoverFile with the same file name is currently

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

<span id="page-105-2"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

case of an error, it contains any of the errors defined

4

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kOutOfStorageSpace Returned if the available storage space is

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kInitValueNotAvailable Returned if no intitial value was configured for this file. PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or

being executed.

file is restored.

ResetFile allows to reset a single file to its initial content. If the file is currently not available in the File Storage, it is re-created. Afterwards, the file will appear in both cases as if it was newly

It will fail with kResourceBusy when the file is currently open, and with kInitValueNotAvailable

when neither design nor deployment define an initial content for the file.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00009,](#page-21-2) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result<std::uint64\_t> GetCurrentFileSize (ara::core::String

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the occupied space in bytes. In

5

106 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

*Parameters (in):* fileName File name of the file. May correspond to the

*Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-105-0"></span>**8.3.11.9 FileStorage::GetCurrentFileSize**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* GetCurrentFileSize(ara::core::StringView fileName)

View fileName) const noexcept;

*Description:* Resets a file of this File Storage to its initial content.

installed from the current manifest.

*Errors:*

*[00132\)](#page-17-0)*

*Errors:*

<span id="page-105-1"></span>**[SWS\_PER\_00407]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-106-5"></span>PersistencyFile.fileName of a configured file.

a vendor specific error.

structural integrity is corrupted.

error, it contains any of the errors defined below, or

4 *Description:* Returns the space in bytes currently occupied by the content of a file of this File Storage.

c*[\(RS\\_PER\\_00017,](#page-22-5) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

*Syntax:* ara::core::Result[<FileInfo>](#page-97-4) GetFileInfo (ara::core::StringView file

*Return value:* ara::core::Result< FileInfo > A Result containing a FileInfo struct. In case of an

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The returned FileInfo struct contains information about the times when the file was created, last modified, and last accessed, and about how and by whom the file was created and last modified. The modificationTime, accessTime, and fileModificationState returned in the FileInfo

*Parameters (in):* fileName File name of the file. May correspond to the

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* GetFileInfo(ara::core::StringView fileName)

Name) const noexcept;

*Description:* Returns additional information on a file of this File Storage.

are only accurate if the file is currently not open.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

<span id="page-106-4"></span>5

107 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-106-0"></span>**8.3.11.10 FileStorage::GetFileInfo**

*Scope:* class ara::per::FileStorage

*Header file:* #include "ara/per/file\_storage.h"

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-106-1"></span>**8.3.11.11 FileStorage::OpenFileReadWrite**

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName)

<span id="page-106-2"></span>**[SWS\_PER\_00375]** d

*Kind:* function

<span id="page-106-3"></span>**[SWS\_PER\_00438]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

The returned size is only accurate if no other operation on the file takes place at the same time.

PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

file is created.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

<span id="page-107-1"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

4

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadWriteAccessor>](#page-125-7) > OpenFileReadWrite (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

> PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

The file is opened with the seek position set to the beginning (corresponding to kAtThe

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadWriteAccessor>](#page-125-7) > OpenFileReadWrite

5

108 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

(ara::core::StringView fileName, [OpenMode](#page-95-4) mode) noexcept;

fileName File name of the file. May correspond to the

<span id="page-107-2"></span>mode Mode with which the file shall be opened.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Scope:* class ara::per::FileStorage

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-107-0"></span>**[SWS\_PER\_00113]** d

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

ReadWriteAccessor > >

Beginning).

*Description:* Opens a file of this File Storage for reading and writing.

If the file does not exist, it is created.

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode)

ReadWriteAccessor > >

4

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

structural integrity is corrupted.

currently being executed.

combination of modes.

file is created.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

ara::core::Byte > buffer) noexcept;

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadWriteAccessor>](#page-125-7) > OpenFileReadWrite

(ara::core::StringView fileName, [OpenMode](#page-95-4) mode, ara::core::Span<

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

5

109 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

buffer Memory to be used for block-wise reading/writing.

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-108-0"></span>**[SWS\_PER\_00429]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Description:* Opens a file of this File Storage for reading and writing with a defined mode.

If the file does not exist, it is created.

<span id="page-108-1"></span>ara::core::Byte > buffer)

ReadWriteAccessor > >

the beginning (corresponding to kAtTheBeginning).

*Errors:*

4

*Description:* Opens a file of this File Storage for reading and writing with a user provided buffer.

the beginning (corresponding to kAtTheBeginning).

If the file does not exist, it is created.

and writing to speed up multiple small accesses to the file.

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadAccessor>](#page-115-5) > OpenFileReadOnly ( ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

5

110 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-109-0"></span>**8.3.11.12 FileStorage::OpenFileReadOnly**

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName)

ReadAccessor > >

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-109-1"></span>**[SWS\_PER\_00376]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

structural integrity is corrupted.

currently being executed.

combination of modes.

file is created. PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadWriteAccessor to implement block-wise reading

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

<span id="page-109-2"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

<span id="page-110-1"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

4

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-110-0"></span>**[SWS\_PER\_00114]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file of this File Storage for reading with a defined mode.

the beginning (corresponding to kAtTheBeginning).

ReadAccessor > >

*Description:* Opens a file of this File Storage for reading.

Beginning).

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

The file is opened with the seek position set to the beginning (corresponding to kAtThe

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadAccessor>](#page-115-5) > OpenFileReadOnly (

ara::core::StringView fileName, [OpenMode](#page-95-4) mode) noexcept;

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The file will be closed when the returned UniqueHandle goes out of scope.

111 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode)

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

currently being executed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadAccessor>](#page-115-5) > OpenFileReadOnly (

ara::core::Byte > buffer) noexcept;

*Description:* Opens a file of this File Storage for reading with a user provided buffer.

speed up multiple small accesses to the file.

the beginning (corresponding to kAtTheBeginning).

ara::core::StringView fileName, [OpenMode](#page-95-4) mode, ara::core::Span<

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise reading.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadAccessor to implement block-wise reading to

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

112 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

<span id="page-111-3"></span>ara::core::Byte > buffer)

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-111-2"></span>**[SWS\_PER\_00430]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-111-1"></span>**[SWS\_PER\_00377]** d

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-111-0"></span>**8.3.11.13 FileStorage::OpenFileWriteOnly**

ReadAccessor > >

<span id="page-112-0"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

file is created.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

<span id="page-112-2"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-112-1"></span>**[SWS\_PER\_00115]** d

*Parameters (in):*

*Kind:* function

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

ReadWriteAccessor > >

*Description:* Opens a file of this File Storage for writing.

The file is truncated (corresponding to kTruncate).

If the file does not exist, it is created.

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode)

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName)

ReadWriteAccessor > >

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadWriteAccessor>](#page-125-7) > OpenFileWriteOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

> PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadWriteAccessor>](#page-125-7) > OpenFileWriteOnly

5

113 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

(ara::core::StringView fileName, [OpenMode](#page-95-4) mode) noexcept;

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

4

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

structural integrity is corrupted.

currently being executed.

combination of modes.

file is created.

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Errors:* PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as

5

114 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::Byte > buffer) noexcept;

*Syntax:* ara::core::Result[<UniqueHandle](#page-69-5)[<ReadWriteAccessor>](#page-125-7) > OpenFileWriteOnly

(ara::core::StringView fileName, [OpenMode](#page-95-4) mode, ara::core::Span<

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise writing.

read-only.

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-113-0"></span>**[SWS\_PER\_00431]** d

*Parameters (in):*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* class ara::per::FileStorage

*Return value:* ara::core::Result< UniqueHandle<

Truncate).

*Description:* Opens a file of this File Storage for writing with a defined mode.

If the file does not exist, it is created.

<span id="page-113-1"></span>ara::core::Byte > buffer)

ReadWriteAccessor > >

*Errors:*

4

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-17-0) [RS\\_AP\\_00144\)](#page-18-1)*

<span id="page-114-1"></span>**[SWS\_PER\_00146]** d

*Kind:* enumeration *Symbol:* Origin

*Scope:* namespace ara::per *Underlying type:* std::uint32\_t

c*[\(RS\\_PER\\_00003,](#page-19-1) [RS\\_AP\\_00122\)](#page-15-2)*

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Specification of origin used in MovePosition.

*Syntax:* enum class Origin : std::uint32\_t {...};

<span id="page-114-0"></span>**8.3.12 Origin**

*Values:*

Truncate).

*Description:* Opens a file of this File Storage for writing with a user provided buffer.

speed up multiple small accesses to the file. If the file does not exist, it is created.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available storage space is

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-114-2"></span>kBeginning= 0 Seek from the beginning of the file. kCurrent= 1 Seek from the current position.

kEnd= 2 Seek from the end of the file.

115 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_PER\\_00010,](#page-21-0) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_-](#page-14-0) [00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_-](#page-17-0)*

The provided buffer will be used by the ReadWriteAccessor to implement block-wise writing to

structural integrity is corrupted.

currently being executed.

combination of modes.

file is created. PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

RecoverFile, or ResetFile with the same file name is

insufficient or the number of files would get larger than the configured maxNumberOfFiles when the

<span id="page-115-0"></span>**8.3.13 ReadAccessor Class**

[age::OpenFileReadWrite](#page-106-4).

*Symbol:* ReadAccessor *Scope:* namespace ara::per

*Syntax:* class ReadAccessor {...}; *Header file:* #include "ara/per/read\_accessor.h" *Description:* ReadAccessor is used to read file data.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00146\)](#page-18-2)*

*Description:* The default constructor for ReadAccessor shall not be used.

*Syntax:* [ReadAccessor](#page-115-5) [\(ReadAccessor](#page-115-5) &&ra)=delete;

*Description:* The move constructor for ReadAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

116 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00146\)](#page-18-2)*

<span id="page-115-1"></span>**8.3.13.1 ReadAccessor::ReadAccessor**

*Scope:* class ara::per::ReadAccessor *Syntax:* ReadAccessor ()=delete; *Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* ReadAccessor(ReadAccessor &&ra) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-115-3"></span>**[SWS\_PER\_00461]**{DRAFT} d

*Kind:* function *Symbol:* ReadAccessor()

<span id="page-115-2"></span>**[SWS\_PER\_00413]** d

*Kind:* function

<span id="page-115-4"></span>**[SWS\_PER\_00342]** d

*Kind:* class

This section shows the methods available for a [ara::per::ReadAccessor](#page-115-5) object obtained from a call to [ara::per::FileStorage::OpenFileReadOnly](#page-109-2), and for the inheriting [ara::per::ReadWriteAccessor](#page-125-7) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-112-0) or [ara::per::FileStor-](#page-106-4)

for checking the current size of the file (GetSize).

<span id="page-115-5"></span>It provides binary and text mode methods for checking or getting the current byte/character (PeekByte/PeekChar, GetByte/GetChar) methods for reading a section of a binary/text file (ReadBinary/ReadText), a method to read a line of text (ReadLine), and methods for checking and setting the current position in the file (GetPosition, SetPosition, MovePosition, IsEof) and

<span id="page-116-4"></span>**[SWS\_PER\_00415]** d

<span id="page-116-2"></span>**[SWS\_PER\_00414]** d

<span id="page-116-3"></span>**[SWS\_PER\_00416]** d

<span id="page-116-5"></span>**[SWS\_PER\_00417]** d

*Kind:* function

*Symbol:* ~ReadAccessor()

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* ReadAccessor(const ReadAccessor &)

*Syntax:* [ReadAccessor](#page-115-5) (const [ReadAccessor](#page-115-5) &)=delete;

*Description:* The copy constructor for ReadAccessor shall not be used.

*Syntax:* [ReadAccessor&](#page-115-5) operator= [\(ReadAccessor](#page-115-5) &&ra) &=delete;

*Syntax:* [ReadAccessor&](#page-115-5) operator= (const [ReadAccessor](#page-115-5) &)=delete;

*Description:* The copy assignment operator for ReadAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00132\)](#page-17-0)*

5

117 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The move assignment operator for ReadAccessor shall not be used.

*Scope:* class ara::per::ReadAccessor

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120\)](#page-14-0)*

<span id="page-116-0"></span>**8.3.13.2 ReadAccessor::operator=**

*Symbol:* operator=(ReadAccessor &&ra) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* operator=(const ReadAccessor &) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-116-1"></span>**8.3.13.3 ReadAccessor::~ReadAccessor**

*Scope:* class ara::per::ReadAccessor

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120\)](#page-14-0)*

*Header file:* #include "ara/per/read\_accessor.h"

it contains any of the errors defined below, or a

vendor specific error.

file or if the file is empty.

4

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132,](#page-17-0) [RS\\_AP\\_00134\)](#page-18-3)*

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error,

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* ara::core::Result<ara::core::Byte> PeekByte () const noexcept;

<span id="page-117-5"></span>5

118 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-117-4"></span>PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

*Syntax:* ara::core::Result<char> PeekChar () const noexcept;

*Syntax:* ~ReadAccessor () noexcept;

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Destructor for ReadAccessor.

<span id="page-117-0"></span>**8.3.13.4 ReadAccessor::PeekChar**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-117-1"></span>**8.3.13.5 ReadAccessor::PeekByte**

*Scope:* class ara::per::ReadAccessor

<span id="page-117-3"></span>**[SWS\_PER\_00418]** d

*Kind:* function *Symbol:* PeekByte()

*Description:* Returns the character at the current position of the file.

The current position is not changed.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-117-2"></span>**[SWS\_PER\_00167]** d

*Kind:* function *Symbol:* PeekChar()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

contains any of the errors defined below, or a vendor

it contains any of the errors defined below, or a

vendor specific error.

file or if the file is empty.

4 *Return value:* ara::core::Result< ara::core::Byte > A Result containing a byte. In case of an error, it

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error,

*Description:* Returns the character at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

119 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-118-4"></span>PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

*Exception Safety:* noexcept *Thread Safety:* no

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-118-0"></span>**8.3.13.6 ReadAccessor::GetChar**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-118-1"></span>**8.3.13.7 ReadAccessor::GetByte**

<span id="page-118-3"></span>**[SWS\_PER\_00419]** d

<span id="page-118-2"></span>**[SWS\_PER\_00168]** d

*Kind:* function *Symbol:* GetChar()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Description:* Returns the byte at the current position of the file.

The current position is not changed.

*Syntax:* ara::core::Result<char> GetChar () noexcept;

*Errors:*

specific error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

file or if the file is empty.

contains any of the errors defined below, or a vendor

contains any of the errors defined below, or a vendor

*Kind:* function *Symbol:* GetByte()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-119-0"></span>**8.3.13.8 ReadAccessor::ReadText**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-119-1"></span>**[SWS\_PER\_00420]** d

*Kind:* function *Symbol:* ReadText()

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Errors:*

*Syntax:* ara::core::Result<ara::core::Byte> GetByte () noexcept;

*Description:* Returns the byte at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

*Syntax:* ara::core::Result<ara::core::String> ReadText () noexcept;

*Description:* Reads all remaining characters into a String, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

120 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Return value:* ara::core::Result< ara::core::Byte > A Result containing a byte. In case of an error, it

specific error.

<span id="page-119-3"></span>PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

specific error.

<span id="page-119-2"></span>PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

file or if the file is empty.

file or if the file is empty.

contains any of the errors defined below, or a vendor

A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or

a vendor specific error.

<span id="page-120-1"></span>**[SWS\_PER\_00165]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-120-2"></span>**[SWS\_PER\_00421]** d

*Kind:* function *Symbol:* ReadBinary()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

<span id="page-120-0"></span>**8.3.13.9 ReadAccessor::ReadBinary**

*Scope:* class ara::per::ReadAccessor

noexcept; *Return value:* ara::core::Result< ara::core::Vector<

<span id="page-120-5"></span>ara::core::Byte > >

*Errors:*

*Symbol:* ReadText(std::uint64\_t n) *Scope:* class ara::per::ReadAccessor

<span id="page-120-4"></span><span id="page-120-3"></span>noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Syntax:* ara::core::Result<ara::core::String> ReadText (std::uint64\_t n)

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

specific error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

If the end of the file is reached, the number of returned characters can be less than the

requested number, and the current position is set to the end of the file.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> > ReadBinary ()

5

121 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

file or if the file is empty.

*Parameters (in):* n Number of characters to read.

*Description:* Reads a number of characters into a String, starting from the current position. The current position is advanced accordingly.

In case of an error, the current position is not changed.

<span id="page-121-3"></span>A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or

a vendor specific error.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

If the end of the file is reached, the number of returned bytes can be less than the requested

4

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> > ReadBinary

*Description:* Reads a number of bytes into a Vector of Byte, starting from the current position. The current position is advanced accordingly.

> number, and the current position is set to the end of the file. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

122 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

(std::uint64\_t n) noexcept; *Parameters (in):* n Number of bytes to read.

*Description:* Reads all remaining bytes into a Vector of Byte, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

*Symbol:* ReadBinary(std::uint64\_t n) *Scope:* class ara::per::ReadAccessor

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-121-4"></span>ara::core::Byte > >

<span id="page-121-2"></span>**[SWS\_PER\_00422]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-121-1"></span>**[SWS\_PER\_00119]** d

<span id="page-121-0"></span>**8.3.13.10 ReadAccessor::ReadLine**

*Errors:*

PerErrc::kIsEof Returned if the current position is at the end of the

file or if the file is empty.

<span id="page-122-3"></span>contains any of the errors defined below, or a vendor

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Symbol:* ReadLine(char delimiter='\n') *Scope:* class ara::per::ReadAccessor

noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-122-0"></span>**8.3.13.11 ReadAccessor::GetSize**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Returns the current size of a file in bytes.

*[RS\\_AP\\_00128,](#page-16-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-122-1"></span>**[SWS\_PER\_00424]** d

<span id="page-122-2"></span>*Kind:* function *Symbol:* GetSize()

*Exception Safety:* noexcept *Thread Safety:* no

is set to the end of the file.

*Syntax:* std::uint64\_t GetSize () const noexcept;

*Return value:* std::uint64\_t The current size of the file in bytes.

c*[\(RS\\_PER\\_00017,](#page-22-5) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0) [RS\\_AP\\_00127,](#page-15-1)*

123 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* ara::core::Result<ara::core::String> ReadLine (char delimiter='\n')

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

*Description:* Reads a complete line of characters into a String, advancing the current position accordingly.

omitted. The delimiter itself is not included in the returned String.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

In case of an error, the current position is not changed.

specific error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

The end of the line is demarcated by the delimiter, or by "\\n" (ASCII 0x0a) if that parameter is

If the end of the file is reached, the remaining characters are returned and the current position

file or if the file is empty.

*Parameters (in):* delimiter The character that is used as delimiter.

<span id="page-123-0"></span>**8.3.13.12 ReadAccessor::GetPosition**

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-123-1"></span>**8.3.13.13 ReadAccessor::SetPosition**

*Symbol:* SetPosition(std::uint64\_t position) *Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-123-2"></span>**8.3.13.14 ReadAccessor::MovePosition**

*Description:* Sets the current position relative to the beginning of the file.

*Syntax:* std::uint64\_t GetPosition () const noexcept;

*Description:* Returns the current position relative to the beginning of the file.

*Return value:* std::uint64\_t The current position in the file in bytes from the

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00132\)](#page-17-0)*

*Syntax:* ara::core::Result<void> SetPosition (std::uint64\_t position) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Errors:* PerErrc::kInvalidPosition Returned if the given position is beyond the end of

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

124 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

In case of an error, the current position is not changed.

*Parameters (in):* position Current position in the file in bytes from the

The returned position may be at the end of the file.

<span id="page-123-7"></span>beginning of the file.

<span id="page-123-6"></span>beginning of the file.

error.

the file.

of the errors defined below, or a vendor specific

<span id="page-123-3"></span>**[SWS\_PER\_00162]** d

*Kind:* function *Symbol:* GetPosition()

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-123-4"></span>**[SWS\_PER\_00163]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-123-5"></span>**[SWS\_PER\_00164]** d

<span id="page-124-2"></span>case of kBeginning and kCurrent and negative in case of kCurrent and kEnd. In case of kCurrent, an offset of zero will not change the current position. In case of kEnd, an offset of zero will set the position to

the beginning of the file. In case of an error, it contains any of the errors defined below, or a vendor

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-124-0"></span>**8.3.13.15 ReadAccessor::IsEof**

*Scope:* class ara::per::ReadAccessor

*Syntax:* bool IsEof () const noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Checks if the current position is at end of file.

*[RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-124-1"></span>**[SWS\_PER\_00107]** d

<span id="page-124-3"></span>*Kind:* function *Symbol:* IsEof()

*Exception Safety:* noexcept *Thread Safety:* no

*[00132\)](#page-17-0)*

*Symbol:* MovePosition(Origin origin, std::int64\_t offset)

*Syntax:* ara::core::Result<std::uint64\_t> MovePosition [\(Origin](#page-114-2) origin,

*Parameters (in):* origin Starting point from which to move 'offset' bytes.

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the new position in bytes from

*Errors:* PerErrc::kInvalidPosition Returned if the resulting position is lower than zero

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Return value:* bool True if the current position is at the end of the file,

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_-](#page-17-0)*

125 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

In case of an error, the current position is not changed.

offset Offset in bytes relative to 'origin'. Can be positive in

the end of the file.

specific error.

false otherwise.

or beyond the end of the file.

std::int64\_t offset) noexcept;

*Scope:* class ara::per::ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Moves the current position in the file relative to the Origin.

<span id="page-125-0"></span>**8.3.14 ReadWriteAccessor Class**

*Symbol:* ReadWriteAccessor *Scope:* namespace ara::per *Base class:* ReadAccessor

<span id="page-125-4"></span>**[SWS\_PER\_00462]**{DRAFT} d

*Symbol:* ReadWriteAccessor()

*Scope:* class ara::per::ReadWriteAccessor *Syntax:* ReadWriteAccessor ()=delete; *Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-125-2"></span>**8.3.14.2 ReadWriteAccessor::SyncToFile**

*Scope:* class ara::per::ReadWriteAccessor

*Kind:* function

<span id="page-125-3"></span>**[SWS\_PER\_00122]** d

*Kind:* function *Symbol:* SyncToFile()

<span id="page-125-5"></span>**[SWS\_PER\_00343]** d

*Kind:* class

or [ara::per::FileStorage::OpenFileReadWrite](#page-106-4).

*Header file:* #include "ara/per/read\_write\_accessor.h"

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00122,](#page-15-2) [RS\\_AP\\_00146\)](#page-18-2)*

<span id="page-125-1"></span>**8.3.14.1 ReadWriteAccessor::ReadWriteAccessor**

*Description:* The default constructor for ReadWriteAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00146\)](#page-18-2)*

*Syntax:* ara::core::Result<void> SyncToFile () noexcept;

<span id="page-125-6"></span>5

126 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* ReadWriteAccessor is used to read and write file data.

*Syntax:* class ReadWriteAccessor : public ReadAccessor {...};

This section shows the methods available for a [ara::per::ReadWriteAccessor](#page-125-7) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-112-0)

> <span id="page-125-7"></span>It provides the WriteBinary and WriteText methods featuring a Result for controlled, unformatted writing, and the operator<< method for simple formatted writing. It also provides

SyncToFile() to flush the buffer of the operating system to the storage.

of the errors defined below, or a vendor specific

<span id="page-126-4"></span>of the errors defined below, or a vendor specific

insufficient for the updated file size.

4 *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00128,](#page-16-0)*

*Syntax:* ara::core::Result<void> SetFileSize (std::uint64\_t size) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Description:* Reduces the size of the file to 'size', effectively removing the current content of the file beyond

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00128,](#page-16-0)*

127 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

the file otherwise. If 'size' is 0, the current file position will also be set to 0.

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

PerErrc::kInvalidSize Returned if the new size is larger than the current size.

The current file position is unchanged if it is lower than 'size', or set to the last valid position in

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-126-3"></span>**[SWS\_PER\_00428]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Header file:* #include "ara/per/read\_write\_accessor.h"

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-126-0"></span>**8.3.14.3 ReadWriteAccessor::SetFileSize**

*Symbol:* SetFileSize(std::uint64\_t size) *Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h"

this size.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00129,](#page-16-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-126-1"></span>**8.3.14.4 ReadWriteAccessor::WriteText**

<span id="page-126-2"></span>**[SWS\_PER\_00166]** d

*Description:* Triggers flushing of the current file content to the physical storage.

*Parameters (in):* size New size of the file.

*Errors:*

error.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails.

<span id="page-127-2"></span>of the errors defined below, or a vendor specific

<span id="page-127-3"></span>of the errors defined below, or a vendor specific

insufficient for the updated file size.

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-127-1"></span>**[SWS\_PER\_00423]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-127-0"></span>**8.3.14.5 ReadWriteAccessor::WriteBinary**

*Scope:* class ara::per::ReadWriteAccessor

*Symbol:* WriteBinary(ara::core::Span< const ara::core::Byte > b)

*Syntax:* ara::core::Result<void> WriteBinary (ara::core::Span< const ara::core::Byte > b) noexcept;

*Errors:* PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

*Parameters (in):* b A Span of Byte containing the bytes to be written. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

128 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

*Errors:*

*Symbol:* WriteText(ara::core::StringView s) *Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a StringView to the file.

not have changed.

*Syntax:* ara::core::Result<void> WriteText (ara::core::StringView s) noexcept; *Parameters (in):* s A StringView containing the characters to be written. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

error.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

The expected state of the file for each supported error can be expected to be as follows: k PhysicalStorageFailure: The state of the file is unknown. It could have been entirely destroyed. kEncryptionFailed: The content of the file and the current position will have been updated, but could not be persisted. The persisted file will reflect an older version of the file. kOutOfStorage Space: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at the end of the file.

PerErrc::kPhysicalStorageFailure Returned if access to the storage fails.

4

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

*Syntax:* [ReadWriteAccessor&](#page-125-7) operator<< (ara::core::StringView s) noexcept; *Parameters (in):* s The StringView containing the characters to be

c*[\(RS\\_PER\\_00001,](#page-18-0) [RS\\_PER\\_00004,](#page-20-1) [RS\\_AP\\_00119,](#page-13-2) [RS\\_AP\\_00120,](#page-14-0) [RS\\_AP\\_00121,](#page-15-0)*

129 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

during this operation, it is silently ignored.

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a Span of Byte to the file.

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-128-1"></span>**[SWS\_PER\_00125]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-15-1) [RS\\_AP\\_00132\)](#page-17-0)*

<span id="page-128-0"></span>**8.3.14.6 ReadWriteAccessor::operator<<**

*Symbol:* operator<<(ara::core::StringView s) *Scope:* class ara::per::ReadWriteAccessor

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a StringView to the file.

not have changed.

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

The expected state of the file for each supported error can be expected to be as follows: k PhysicalStorageFailure: The state of the file is unknown. It could have been entirely destroyed. kEncryptionFailed: The content of the file and the current position will have been updated, but could not be persisted. The persisted file will reflect an older version of the file. kOutOfStorage Space: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at the end of the file.

<span id="page-128-2"></span>written.

This operator is just a comfort feature for non-safety critical applications. If an error occurs

insufficient for the updated file size.

<span id="page-129-0"></span>**9 Service Interfaces**

The [Persistency](#page-9-1) does not provide any service interfaces via ara::com.

<span id="page-130-0"></span>**A Mentioned Class Tables**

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

131 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

semantics.

atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

declaration.

**Tags:**

SymbolProps \* aggr This aggregation allows for the definition an own

Type.

**Stereotypes:** atpVariation

vh.latestBindingTime=preCompileTime

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-146-3)*

*Subclasses* CustomCppImplementationDataType, [StdCppImplementationDataType](#page-148-1)

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-146-3)*, *SwComponentType*

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

<span id="page-130-1"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

<span id="page-130-2"></span>vh.latestBindingTime=preCompileTime

Behavior.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName, internal

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

adaptive platform.

atp.Status=draft

**Tags:**

AdaptiveApplicationSwComponentType for the AUTOSAR

4

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

<span id="page-131-0"></span>**Table A.2: CppImplementationDataType**

cryptoAlgId String 0..1 attr This attribute defines a crypto algorithm restriction (kAlgId

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class represents the ability to define a concrete key to be used for a crypto operation.

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

CppImplementationDataType is contributed to the

Slot shall be allocated to enable rollback of a failed Key Slot update campaign (see interface BeginTransaction).

Any means without restriction). The algorithm can be specified partially: family & length, mode, padding. Future Crypto Providers can support some crypto algorithms that are not well known/ standardized today, therefore AUTOSAR doesn't provide a concrete list of crypto algorithms' identifiers and doesn't suppose usage of numerical identifiers. Instead of this a provider supplier should provide string names of supported algorithms in accompanying documentation. The name of a crypto algorithm shall follow the rules defined in the specification

of cryptography for Adaptive Platform.

\* aggr Restriction of allowed usage of a key stored to the slot.

contains "Undefined" then mSlotCapacity must be

0..1 ref This reference shall be defined to define a type reference

**Tags:**atp.Status=draft

of template arguments **Tags:**atp.Status=draft

language binding. **Tags:**atp.Status=draft

(a.k.a. typedef). **Tags:**atp.Status=draft

Boolean 0..1 attr This attribute defines whether a shadow copy of this Key

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 aggr Restricts how this keySlot may be used **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

provided and larger then 0. **Tags:**atp.Status=draft

CryptoObjectTypeEnum 0..1 attr Object type that can be stored in the slot. If this field

5

132 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

CppTemplateArgument \* aggr This aggregation allows for the specification of properties

*Class CppImplementationDataType* (abstract)

CppImplementation DataTypeElement

typeReference [CppImplementation](#page-130-2) [DataType](#page-130-2)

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

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-146-3) Attribute Type Mult. Kind Note*

subElement (ordered)

template Argument (ordered)

vendor. One use case is to define this value in case that the cryptoObjectType is undefined and the slot size can not be deduced from cryptoObjectType and cryptoAlgId. "0" means slot size can be deduced from cryptoObject

used by the Application; or whether it is used by Stack Services and managed by a Key Manager Application.

Type and cryptoAlgId. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr This attribute defines whether the keySlot is exclusively

4

slotCapacity PositiveInteger 0..1 attr Capacity of the slot in bytes to be reserved by the stack

<span id="page-132-3"></span>**Table A.3: CryptoKeySlot**

<span id="page-132-0"></span>**Table A.4: CryptoKeySlotUsageEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

loggingBehavior LoggingBehaviorEnum 0..1 attr This attribute indicates the intended logging behavior of

5

133 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

TimeValue 0..1 attr This attribute describes the minimum timer resolution

platform implementation. **Tags:**atp.Status=draft

the enclosing Executable. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

(TimeValue of one tick) that is required by the Executable.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Class* **CryptoKeySlot**

slotType CryptoKeySlotType Enum

*Literal Description*

*Class* **Executable**

minimumTimer Granularity

**Tags:**

atp.Status=draft

*Enumeration* **CryptoKeySlotUsageEnum**

<span id="page-132-1"></span>encryption Key slot usage for encryption **Tags:**

<span id="page-132-2"></span>verification Key slot usage for verification **Tags:**

*Note* This enum defines the possible roles of the keySlotUsage.

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

**Tags:**atp.Status=draft

atp.Status=draft

atp.Status=draft

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-146-3) Attribute Type Mult. Kind Note*

atp.recommendedPackage=Executables

4

**Table A.5: Executable**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment *Note* This meta-class identifies a relation between functional clusters on the adaptive platform such one

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Subclasses* ArtifactChecksumToCryptoProviderMapping, ComCertificateToCryptoCertificateMapping, ComKeyTo

**Table A.6: FunctionalClusterInteractsWithFunctionalClusterMapping**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port provides.

<span id="page-133-0"></span>**Table A.7: PPortPrototype**

5

134 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[PortPrototype](#page-144-0)*, *[Referrable](#page-146-3)*

*Class FunctionalClusterInteractsWithFunctionalClusterMapping* (abstract)

*Element*, *[Referrable](#page-146-3)*, *UploadablePackageElement*

Mapping, TimeBaseProviderToPersistencyMapping

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-133-1"></span>*MultilanguageReferrable*, *[PortPrototype](#page-144-0)*, *[Referrable](#page-146-3)*

functional cluster can call APIs of the other functional cluster.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-133-3"></span>**Tags:**atp.Status=draft

context.

0..1 attr Version of the executable.

CryptoKeySlotMapping, ComSecOcToCryptoKeySlotMapping, [PersistencyDeploymentElementToCrypto](#page-136-2) [KeySlotMapping,](#page-136-2) [PersistencyDeploymentToCryptoKeySlotMapping,](#page-136-0) PersistencyDeploymentToDltLogSink

**Stereotypes:** isOfType

*Class* **Executable**

ExecutionState ReportingBehavior

RootSwComponent Prototype

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

*Note* Component port providing a certain port interface.

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

Enum

<span id="page-133-2"></span>version [StrongRevisionLabel](#page-148-0) [String](#page-148-0)

*Class* **PPortPrototype**

*Class* **PRPortPrototype**

provided Interface

reporting Behavior

rootSw Component Prototype

4

**Table A.8: PRPortPrototype**

PortInterface 0..1 tref This represents the PortInterface used to type the PRPort Prototype

<span id="page-134-1"></span>**Stereotypes:** isOfType

*Class* **PRPortPrototype**

*Literal Description*

**Tags:**

**Tags:**

*Class* **PersistencyDataElement**

<span id="page-134-2"></span>atp.Status=draft

<span id="page-134-0"></span>atp.Status=draft

and provides an initial value. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

persistency on the required side.

*Attribute Type Mult. Kind Note*

*Class* **PersistencyDataRequiredComSpec**

**Tags:**atp.Status=draft

*Base ARObject*, *RPortComSpec*

[Element](#page-134-0)

dataElement [PersistencyData](#page-134-0)

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

<span id="page-134-3"></span>delete The update strategy is to delete all values on the level of the respective collection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Referrable*, *[PersistencyInterfaceElement](#page-139-1)*, *[Referrable](#page-146-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

the context of the enclosing PersistencyKeyValueStorageInterface.

*Note* This enumeration provides possible values for the update strategy on interface/storage level.

keepExisting The update strategy is to keep the existing values on the level of the respective collection.

**Table A.9: PersistencyCollectionLevelUpdateStrategyEnum**

*Note* This meta-class represents the ability to formally specify a piece of data that is subject to persistency in

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *Identifiable*, *Multilanguage*

<span id="page-134-4"></span>**Table A.10: PersistencyDataElement**

*Note* This meta-class represents the ability to define port-specific attributes for supporting use cases of data

5

135 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

PersistencyDataElement represents also a key-value pair of the deployed PersistencyKeyValueStorage

1 ref This refrence represents the PersistencyDataElement for

**Tags:**atp.Status=draft

which the PersistencyDataRequiredComSpec applies.

provided Required Interface

value for the PersistencyDataElement referenced by the

allowed at deployment time for the enclosing Persistency

guaranteed at deployment time for the enclosing

\* aggr This aggregation represents the chosen approaches to

1 attr This attribute shall be used to specify the update strategy

0..1 attr The attribute represents the version of the PersistencyFile Storage or PersistencyKeyValueStorage.

0..1 attr This attribute can be used to specify the update strategy

**Tags:**atp.Status=draft

of the respective PersistencyDeploymentElement.

of the respective PersistencyDeployment as a whole.

enclosing PersistencyDataRequiredComSpec

**Tags:**atp.Status=draft

4

<span id="page-135-0"></span>**Table A.11: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

*Element*, *[Referrable](#page-146-3)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

<span id="page-135-8"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-135-7"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

Deployment.

**Tags:**atp.Status=draft

PersistencyDeployment. **Tags:**atp.Status=draft

handle redundancy. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-135-1"></span>**Tags:**atp.Status=draft

**Table A.12: PersistencyDeployment**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

**Table A.13: PersistencyDeploymentElement**

136 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

<span id="page-135-6"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

*Class* **PersistencyDataRequiredComSpec**

*Class PersistencyDeployment* (abstract)

persistency.

maximum AllowedSize

minimum SustainedSize

<span id="page-135-2"></span>redundancy Handling

**Tags:**atp.Status=draft

[PersistencyRedundancy](#page-143-1)

<span id="page-135-5"></span>[LevelUpdateStrategy](#page-134-1)

*Class PersistencyDeploymentElement* (abstract)

**Tags:**atp.Status=draft

*Subclasses* [PersistencyFile,](#page-137-1) [PersistencyKeyValuePair](#page-139-2)

<span id="page-135-4"></span>[LevelUpdateStrategy](#page-137-5)

elements of a PersistencyDeployment.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-146-3)*

*Attribute Type Mult. Kind Note*

[Handling](#page-143-1)

updateStrategy [PersistencyCollection](#page-134-1)

<span id="page-135-3"></span>version [StrongRevisionLabel](#page-148-0) [String](#page-148-0)

updateStrategy [PersistencyElement](#page-137-5)

[Enum](#page-137-5)

[Enum](#page-134-1)

*Subclasses* [PersistencyFileStorage,](#page-138-1) [PersistencyKeyValueStorage](#page-140-1) *Attribute Type Mult. Kind Note*

*Class* **PersistencyDeploymentElementToCryptoKeySlotMapping**

atp.recommendedPackage=FCInteractions

*Attribute Type Mult. Kind Note*

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Attribute Type Mult. Kind Note*

atp.recommendedPackage=FCInteractions

CryptoKeySlot.

atp.Status=draft

**Tags:**

keySlotUsage [CryptoKeySlotUsage](#page-132-3) [Enum](#page-132-3)

persistency Deployment <span id="page-136-5"></span>[PersistencyDeployment](#page-135-1)

and a CryptoKeySlot.

atp.Status=draft

**Tags:**

keySlotUsage [CryptoKeySlotUsage](#page-132-3) [Enum](#page-132-3)

<span id="page-136-3"></span>[Element](#page-135-1)

persistency Deployment Element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeploymentElement

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-133-3)*,

cryptoKeySlot [CryptoKeySlot](#page-131-0) 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeployment and a

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-133-3)*,

cryptoKeySlot [CryptoKeySlot](#page-131-0) 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

**Table A.15: PersistencyDeploymentToCryptoKeySlotMapping**

137 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-146-3)*, *UploadablePackageElement*

<span id="page-136-4"></span><span id="page-136-1"></span>[PersistencyDeployment](#page-135-0) 1 ref This reference represents the mapped Persistency Deployment.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

case of verification. **Tags:**atp.Status=draft

0..1 attr This attribute defines the role of the keySlot assignment.

**Table A.14: PersistencyDeploymentElementToCryptoKeySlotMapping**

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-146-3)*, *UploadablePackageElement*

<span id="page-136-2"></span>**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

<span id="page-136-0"></span>case of verification. **Tags:**atp.Status=draft

Deployment.

0..1 attr This attribute defines the role of the keySlot assignment.

0..1 ref This reference represents the mapped Persistency

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

<span id="page-137-5"></span>**Tags:**atp.Status=draft

atp.EnumerationLiteralIndex=2

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

<span id="page-137-3"></span>overwrite The update strategy is to overwrite the respective data item.

atp.recommendedPackage=PersistencyFiles

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

behavior for accessing the represented file at run-time.

*Attribute Type Mult. Kind Note*

*Literal Description*

*Class* **PersistencyFile**

**Tags:**

*Class* **PersistencyFileElement**

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

atp.Status=draft

**Tags:**

**Tags:**

**Tags:**

<span id="page-137-2"></span>atp.Status=draft

atp.Status=draft

<span id="page-137-1"></span>atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This enumeration provides possible values for the update strategy on element level.

<span id="page-137-4"></span>delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-135-1)*, *[Referrable](#page-146-3)*

<span id="page-137-7"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-137-6"></span>fileName String 1 attr This attribute holds filename part of the storage location

<span id="page-137-0"></span>**Table A.17: PersistencyFile**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-137-8"></span>contentUri UriString 1 attr This attribute represents the URI that identifies the initial

5

138 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[PersistencyInterfaceElement](#page-139-1)*, *[Referrable](#page-146-3)*

content of the PersistencyFile.

content of the PersistencyFile.

**Tags:**atp.Status=draft

for the PersistencyFile, e.g. file on the file system.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Table A.16: PersistencyElementLevelUpdateStrategyEnum**

for the PersistencyFileProxy, e.g. file on the file system.

aggregated by the PersistencyFileStorage.

PersistencyFileStorage, e.g. a directory on the file

FileStorages in the context of the enclosing Persistency

for the handling of files at run-time in the context of the

enclosing PersistencyFileStorageInterface.

**Tags:**atp.Status=draft

4

<span id="page-138-4"></span>fileName String 1 attr This attribute holds filename part of the storage location

<span id="page-138-1"></span>**Table A.18: PersistencyFileElement**

*Note* This meta-class comes with the ability to define a collection of single files (directory) that creates the

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.19: PersistencyFileStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

fileElement [PersistencyFileElement](#page-137-0) \* aggr This aggregation represents the collection of Persistency

**Table A.20: PersistencyFileStorageInterface**

139 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-139-0)*, *PortInterface*,

<span id="page-138-3"></span>file [PersistencyFile](#page-137-1) \* aggr This aggregation represents the collection of files

<span id="page-138-5"></span>uri UriString 1 attr This attribute holds the storage location for the

deployment-side counterpart to a PortPrototype typed by a PersistencyFileStorageInterface.

*[PersistencyDeployment](#page-135-0)*, *[Referrable](#page-146-3)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

system.

**Tags:**atp.Status=draft

<span id="page-138-0"></span>**Tags:**atp.Status=draft

FileStorageInterface. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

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

<span id="page-138-2"></span>*[Referrable](#page-146-3)*

maxNumberOf Files

files. **Tags:**

*Attribute Type Mult. Kind Note*

*Class PersistencyInterface* (abstract)

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

[PersistencyRedundancy](#page-143-1)

<span id="page-139-6"></span>[LevelUpdateStrategy](#page-134-1)

*Class PersistencyInterfaceElement* (abstract)

persistency use cases. **Tags:**atp.Status=draft

<span id="page-139-5"></span>[LevelUpdateStrategy](#page-137-5)

*Subclasses* [PersistencyDataElement,](#page-134-0) [PersistencyFileElement](#page-137-0) *Attribute Type Mult. Kind Note*

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-146-3)*

<span id="page-139-0"></span>cases.

<span id="page-139-3"></span>redundancy [PersistencyRedundancy](#page-142-4) [Enum](#page-142-4)

[Handling](#page-143-1)

updateStrategy [PersistencyCollection](#page-134-1)

updateStrategy [PersistencyElement](#page-137-5)

[Enum](#page-137-5)

*Class* **PersistencyKeyValuePair**

of persistency. **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

[Enum](#page-134-1)

minimum SustainedSize

<span id="page-139-4"></span>redundancy Handling

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Subclasses* [PersistencyFileStorageInterface,](#page-138-0) [PersistencyKeyValueStorageInterface](#page-140-0)

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-146-3)*

<span id="page-139-1"></span>**Table A.21: PersistencyInterface**

*Note* This meta-class provides the abstract ability to define an element of a PortInterface for the support of

<span id="page-139-2"></span>**Table A.22: PersistencyInterfaceElement**

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

5

140 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-135-1)*, *[Referrable](#page-146-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

<span id="page-139-7"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

Interface.

**Tags:**atp.Status=draft

redundancy of storage. **Tags:**atp.Status=draft

implemented by subclasses **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr This attribute represents a requirement towards the

\* aggr This aggregation represents the chosen approaches to handle redundancy for the various use cases

0..1 attr This attribute can be used to specify the update strategy

0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyInterfaceElement.

**Tags:**atp.Status=draft

of the respective PersistencyInterface as a whole.

required at design time for the enclosing Persistency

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

PersistencyKeyValueStorage, e.g. file on the file system.

4

<span id="page-140-5"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the ability to define an initial

<span id="page-140-1"></span>**Table A.23: PersistencyKeyValuePair**

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.24: PersistencyKeyValueStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

**Table A.25: PersistencyKeyValueStorageInterface**

141 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-139-0)*, *PortInterface*,

<span id="page-140-6"></span>uri UriString 0..1 attr This attribute holds the storage location for the

<span id="page-140-3"></span>*[PersistencyDeployment](#page-135-0)*, *[Referrable](#page-146-3)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

**Tags:**atp.Status=draft

<span id="page-140-0"></span>**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key-value storage on deployment level.

atp.recommendedPackage=PersistencyKeyValueStorages

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=PersistencyKeyValueStorageInterfaces

to the value delete. **Tags:**atp.Status=draft

value of the key-value pair. **Tags:**atp.Status=draft

*Class* **PersistencyKeyValuePair**

<span id="page-140-4"></span>valueDataType AbstractImplementation DataType

*Class* **PersistencyKeyValueStorage**

atp.Status=draft

*Class* **PersistencyKeyValueStorageInterface**

atp.Status=draft

*Attribute Type Mult. Kind Note*

<span id="page-140-7"></span>AbstractImplementation

*[Referrable](#page-146-3)*

<span id="page-140-2"></span>[Element](#page-134-0)

DataType

dataElement [PersistencyData](#page-134-0)

dataTypeFor Serialization

data. **Tags:**

*Attribute Type Mult. Kind Note*

**Tags:**

keyValuePair [PersistencyKeyValue](#page-139-2) [Pair](#page-139-2)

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

[Storage](#page-140-1)

keyValue Storage

atp.Status=draft

[PersistencyKeyValue](#page-140-1)

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

Process, and a specific subclass of PersistencyDeployment.

*Note* This abstract bas class implements the shared functionality of all mapping between a PortPrototype, a

*Element*, *[Referrable](#page-146-3)*, *UploadableExclusivePackageElement*, *UploadablePackageElement Subclasses* [PersistencyPortPrototypeToFileStorageMapping,](#page-141-2) [PersistencyPortPrototypeToKeyValueStorageMapping](#page-141-1)

<span id="page-141-0"></span>**Tags:**atp.Status=draft

ExecutableInstanceRef

<span id="page-141-2"></span>for the mapping. **Tags:**atp.Status=draft

**InstanceRef implemented by:**PortPrototypeIn

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

portPrototype [PortPrototype](#page-144-0) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-145-0) 1 ref This reference represents the process required as context

**Table A.26: PersistencyPortPrototypeToDeploymentMapping**

*Note* This meta-class represents the ability to define a mapping between a collection of files on deployment

atp.recommendedPackage=PersistencyPortPrototypeToFileStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

fileStorage [PersistencyFileStorage](#page-138-1) 1 ref This reference represents the mapped file storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Table A.27: PersistencyPortPrototypeToFileStorageMapping**

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key-value

atp.recommendedPackage=PersistencyPortPrototypeToKeyValueStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

**Table A.28: PersistencyPortPrototypeToKeyValueStorageMapping**

142 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-141-0)*, *[Referrable](#page-146-3)*, *UploadableExclusivePackage*

1 ref This reference represents the mapped key-value storage.

**Tags:**atp.Status=draft

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-141-0)*, *[Referrable](#page-146-3)*, *UploadableExclusivePackage*

<span id="page-141-1"></span>**Tags:**atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Class PersistencyRedundancyChecksum* (abstract)

*Subclasses* [PersistencyRedundancyCrc,](#page-142-1) [PersistencyRedundancyHash](#page-143-6) *Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-143-1)*

*Class* **PersistencyRedundancyCrc**

**Tags:**atp.Status=draft

*Enumeration* **PersistencyRedundancyEnum**

level.

level.

decisions. **Tags:**

*Literal Description*

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**atp.Status=draft

atp.EnumerationLiteralIndex=1

atp.EnumerationLiteralIndex=0

storage level. **Tags:**

atp.Status=draft

atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* Abstract class that defines the common attributes for implementations of redundancy.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-142-5)*, *[PersistencyRedundancyHandling](#page-143-1)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

<span id="page-142-2"></span>algorithmFamily String 1 attr This attribute identifies the algorithm family that is used to

<span id="page-142-3"></span>length PositiveInteger 1 attr This attribute describes the length of the CRC/Hash in the

**Table A.29: PersistencyRedundancyChecksum**

<span id="page-142-4"></span>**Table A.30: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-142-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency storage

5

143 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

The nature of the redundant persistent storage is not further qualified and subject to integrator

unit bits.

<span id="page-142-5"></span>execute the CRC/Hash. **Tags:**atp.Status=draft

<span id="page-142-1"></span>**Tags:**atp.Status=draft

4

<span id="page-143-1"></span>**Table A.31: PersistencyRedundancyEnum**

**Table A.32: PersistencyRedundancyHandling**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This meta-class provides values to control the scope of redundancy measures in the persistency

The redundancy handling shall be applied on element level (key-value pair and file).

**Table A.33: PersistencyRedundancyHandlingScopeEnum**

<span id="page-143-6"></span>5

144 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-142-5)*, *[PersistencyRedundancyHandling](#page-143-1)*

*Note* This meta-class formally describes the usage of a Hash for the implementation of redundancy.

The redundancy handling shall be applied on storage (key-value storage and file storage) level.

key-value storage or on file level of a file storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses [PersistencyRedundancyChecksum](#page-142-5)*, [PersistencyRedundancyMOutOfN](#page-144-1)

This value represents the requirement that redundancy measures are applied on key-value level of a

The nature of the redundancy used on the persistent storage is not further qualified and subject to

0..1 attr This attribute controls the scope in which the redundancy

<span id="page-143-2"></span>handling is applied. **Tags:**atp.Status=draft

*Enumeration* **PersistencyRedundancyEnum**

**Tags:**

integrator decisions.

atp.Status=draft

*Class PersistencyRedundancyHandling* (abstract)

**Tags:**atp.Status=draft

[HandlingScopeEnum](#page-143-2)

deployment

**Tags:**

**Tags:**

*Class* **PersistencyRedundancyHash**

atp.Status=draft

atp.Status=draft

**Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

**Tags:**atp.Status=draft

atp.EnumerationLiteralIndex=0

atp.EnumerationLiteralIndex=1

*Base ARObject*

<span id="page-143-5"></span>scope [PersistencyRedundancy](#page-143-2)

*Literal Description*

persistency Redundancy HandlingScope Element

<span id="page-143-4"></span><span id="page-143-3"></span>persistency Redundancy HandlingScope Storage

atp.EnumerationLiteralIndex=2

<span id="page-143-0"></span>redundantPer Element

4

**Table A.34: PersistencyRedundancyHash**

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-144-3"></span>m PositiveInteger 1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-144-2"></span>n PositiveInteger 1 attr This attribute represents the "N" coordinate in the "M out

<span id="page-144-0"></span>**Table A.35: PersistencyRedundancyMOutOfN**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-146-3)*

ModePortAnnotation \* aggr Annotations on this mode port.

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

5

145 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-144-1"></span>**Tags:**atp.Status=draft

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

of N" scheme. **Tags:**atp.Status=draft

of N" scheme. **Tags:**atp.Status=draft

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

**Tags:**atp.Status=draft

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 ref Reference to a collection of Log or Trace messages that will be used by the application.

qualification of the semantics of a PortPrototype.

0..1 aggr Annotations on this delegated port.

<span id="page-144-4"></span>PositiveInteger 0..1 attr Length of the initialization vector.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Class* **PersistencyRedundancyHash**

*Class* **PersistencyRedundancyMOutOfN**

access to the data. **Tags:**atp.Status=draft *Base ARObject*, *[PersistencyRedundancyHandling](#page-143-1) Attribute Type Mult. Kind Note*

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

Annotation

IoHwAbstractionServer

LogAndTraceMessage CollectionSet

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Attribute Type Mult. Kind Note*

initialization VectorLength

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

logAndTrace Message CollectionSet

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

4

**Table A.36: PortPrototype**

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *Identifiable*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable [Executable](#page-132-0) 0..1 ref Reference to executable that is executed in the process.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

**Table A.37: Process**

146 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-146-3)*, *UploadablePackageElement*

reference.

DeterministicClient 0..1 ref This reference adds further execution characteristics for

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Tags:**

**Tags:**atp.Status=draft

deterministic clients. **Tags:**atp.Status=draft

**Stereotypes:** atpUriDef **Tags:**atp.Status=draft

process is affiliated with. **Tags:**atp.Status=draft

restarted if the start fails.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

atp.Splitkey=securityEvent

atp.Status=draft

\* aggr Applicable startup configurations. **Tags:**atp.Status=draft

preloaded into the memory. **Tags:**atp.Status=draft

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

\* aggr Collection of annotations of this ports sender/receiver

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

that can be reported by the enclosing SoftwareCluster.

communication.

*Class PortPrototype* (abstract)

<span id="page-145-0"></span>**Tags:**

atp.Status=draft

SenderReceiver Annotation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Note* This meta-class provides information required to execute the referenced executable.

senderReceiver Annotation

*Class* **Process**

triggerPort Annotation

deterministic Client

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

nonOsModule Instantiation

persistency CentralStorage

<span id="page-146-2"></span>URI

required Interface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest

of further properties, e.g. timeouts.

*Base ARObject*, *Identifiable*, *MultilanguageReferrable*, *[Referrable](#page-146-3) Attribute Type Mult. Kind Note*

**Tags:**atp.Status=draft

MachineDesignMapping

NonOsModule Instantiation

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

machine Machine 0..1 ref This reference identifies the Machine in the context of the

process [Process](#page-145-0) 1 ref This reference identifies the Process in the context of the

shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-146-0"></span>**Table A.38: ProcessToMachineMapping**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *Identifiable*,

PortInterface 0..1 tref The interface that this port requires.

<span id="page-146-3"></span>**Table A.39: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

147 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-144-0)*, *[Referrable](#page-146-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Component port requiring a certain port interface.

*Attribute Type Mult. Kind Note*

<span id="page-146-1"></span>0..1 ref This reference represents the identification of the

ProcessToMachineMapping. **Tags:**atp.Status=draft

0..1 ref This supports the optional case that the process represents a platform module.

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Stereotypes:** isOfType

ProcessToMachineMapping. **Tags:**atp.Status=draft

the mapped process shall not be executing.

the mapped process shall be executing.

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

Mapping that owns the reference.

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take.

the packager generating the SoftwarePackage.

0..1 attr This attribute governs the action to be taken after the

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

PositiveInteger 1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 1 attr This attribute identifies the minimum supported version of

packagerId PositiveInteger 1 attr This attribute identifies Id of the organization that provides

5

148 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

4

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-147-1"></span>**Table A.40: Referrable**

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-147-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Class Referrable* (abstract)

*Class* **SoftwarePackage**

**Tags:**

actionType SoftwarePackageAction TypeEnum

activationAction SoftwarePackage

compressed Software PackageSize

deltaPackage Applicable Version

estimated DurationOf Operation

minimum SupportedUcm Version

atp.Status=draft

*Element*, *[Referrable](#page-146-3)*

ActivationActionEnum

[StrongRevisionLabel](#page-148-0)

[String](#page-148-0)

*Attribute Type Mult. Kind Note*

shortName Fragment

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *Identifiable*, *MultilanguageReferrable*, *Packageable*

1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

ARElements cannot aggregate each other.

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

packager's signature. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

has to be available on the target.

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 1 attr This attribute gives an indication about the storage that

4

softwareCluster SoftwareCluster 1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-148-1"></span>**Table A.41: SoftwarePackage**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

<span id="page-148-0"></span>**Table A.42: StdCppImplementationDataType**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

**Table A.43: StrongRevisionLabelString**

149 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

*TypeContextTarget*, *Identifiable*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-146-3)*

*AtpType*, *AutosarDataType*, *CollectableElement*, *[CppImplementationDataType](#page-130-2)*, *CppImplementationData*

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

*Class* **SoftwarePackage**

CryptoService Certificate

*Class* **StdCppImplementationDataType**

atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

*Primitive* **StrongRevisionLabelString**

**Tags:**

atp.Status=draft

xml.xsd.type=string

packager Signature

purposeOf Update

uncompressed SoftwareCluster

Size

<span id="page-149-0"></span>**B Platform Extension API (normative)**

[sistency](#page-9-1).

The [Persistency](#page-9-1) cluster does not provide a platform extension API. The latter would be required to defined a plugin interface for platform specific extensions of the [Per-](#page-9-1)

<span id="page-150-0"></span>**C Interfaces to Other Functional Clusters**

The [Persistency](#page-9-1) cluster does not provide any direct interfaces to other functional clusters. Other functional clusters may use the APIs of [Persistency](#page-9-1) just like the

151 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**(informative)**

application.

<span id="page-151-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release 17-03**

<span id="page-151-2"></span>**D.1.1 Added Traceables in 17-03**

<span id="page-151-3"></span>**D.1.2 Changed Traceables in 17-03**

<span id="page-151-4"></span>**D.1.3 Deleted Traceables in 17-03**

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-151-1"></span>**D.1 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00002\]](#page-27-3) [SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00010] [SWS\_PER\_00011] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [SWS\_PER\_00044] [SWS\_PER\_00045] [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [SWS\_PER\_00051] [\[SWS\\_PER\\_00052\]](#page-79-2) [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075] [SWS\_PER\_00076] [SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-152-0"></span>**D.2 Constraint and Specification Item History of this Document**

[SWS\_PER\_00008] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-124-1) [SWS\_PER\_00108] [SWS\_PER\_00109] [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [SWS\_PER\_00117] [SWS\_PER\_00118] [\[SWS\\_PER\\_00119\]](#page-121-1) [SWS\_PER\_00120] [SWS\_PER\_00121] [\[SWS\\_PER\\_00122\]](#page-125-3) [SWS\_PER\_00123] [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-128-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-95-2) [SWS\_PER\_00145] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154] [SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157] [SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00200] [SWS\_PER\_00201] [\[SWS\\_PER\\_00210\]](#page-31-1) [\[SWS\\_PER\\_00211\]](#page-31-2) [SWS\_PER\_00220] [\[SWS\\_PER\\_00221\]](#page-33-1) [SWS\_PER\_00222] [SWS\_PER\_00500]

[SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00010] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076]

[SWS\_PER\_00011] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00045] [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075]

153 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 17-10**

<span id="page-152-1"></span>**D.2.1 Added Traceables in 17-10**

<span id="page-152-2"></span>**D.2.2 Changed Traceables in 17-10**

<span id="page-152-3"></span>**D.2.3 Deleted Traceables in 17-10**

[SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-153-0"></span>**D.3 Constraint and Specification Item History of this Document**

[SWS\_PER\_00080] [\[SWS\\_PER\\_00146\]](#page-114-1) [\[SWS\\_PER\\_00147\]](#page-95-3) [SWS\_PER\_00148] [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00250] [\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00252\]](#page-42-2) [\[SWS\\_PER\\_00253\]](#page-42-3) [\[SWS\\_PER\\_00254\]](#page-42-4) [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [\[SWS\\_PER\\_00265\]](#page-43-1) [\[SWS\\_PER\\_00266\]](#page-43-2) [\[SWS\\_PER\\_00267\]](#page-43-3) [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [\[SWS\\_PER\\_00275\]](#page-45-1) [SWS\_PER\_00276] [\[SWS\\_PER\\_00277\]](#page-45-2) [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [\[SWS\\_PER\\_00281\]](#page-46-1) [SWS\_PER\_00282] [\[SWS\\_PER\\_00283\]](#page-46-2) [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [\[SWS\\_PER\\_00302\]](#page-52-1)

[SWS\_PER\_00004] [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00201]

[SWS\_PER\_00003] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00008] [SWS\_PER\_00010] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00109] [SWS\_PER\_00117] [SWS\_PER\_00118] [SWS\_PER\_00120] [SWS\_PER\_00121] [SWS\_PER\_00123] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154]

154 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 18-03**

[\[SWS\\_PER\\_00303\]](#page-52-2) [\[SWS\\_PER\\_00304\]](#page-52-3) [SWS\_PER\_UNUSED]

[SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157]

<span id="page-153-1"></span>**D.3.1 Added Traceables in 18-03**

<span id="page-153-2"></span>**D.3.2 Changed Traceables in 18-03**

[SWS\_PER\_00220] [SWS\_PER\_00500]

<span id="page-153-3"></span>**D.3.3 Deleted Traceables in 18-03**

<span id="page-154-0"></span>**D.4 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00309\]](#page-29-1) [\[SWS\\_PER\\_00311\]](#page-73-2) [\[SWS\\_PER\\_00312\]](#page-75-4) [\[SWS\\_PER\\_00313\]](#page-76-3) [\[SWS\\_PER\\_00314\]](#page-77-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [SWS\_PER\_00316] [\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00320\]](#page-48-1) [\[SWS\\_PER\\_00321\]](#page-48-2) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00324\]](#page-83-3) [\[SWS\\_PER\\_00325\]](#page-83-2) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00328\]](#page-100-4) [\[SWS\\_PER\\_00329\]](#page-101-3) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00331\]](#page-50-3) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00339\]](#page-82-4) [\[SWS\\_PER\\_00340\]](#page-99-3) [SWS\_PER\_00341] [\[SWS\\_PER\\_00342\]](#page-115-4) [\[SWS\\_PER\\_00343\]](#page-125-5) [SWS\_PER\_00344] [SWS\_PER\_00345]

[SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [\[SWS\\_PER\\_NA\]](#page-160-1)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00052\]](#page-79-2) [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-124-1) [SWS\_PER\_00108] [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-128-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-95-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00147\]](#page-95-3) [SWS\_PER\_00160] [SWS\_PER\_00161] [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [\[SWS\\_PER\\_00210\]](#page-31-1) [\[SWS\\_PER\\_00211\]](#page-31-2)

[SWS\_PER\_00004] [SWS\_PER\_00041] [SWS\_PER\_00080] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00148] [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00200] [SWS\_PER\_00201] [SWS\_PER\_00220] [SWS\_PER\_00250] [SWS\_PER\_00500] [SWS\_PER\_UNUSED]

155 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 18-10**

<span id="page-154-1"></span>**D.4.1 Added Traceables in 18-10**

<span id="page-154-2"></span>**D.4.2 Changed Traceables in 18-10**

<span id="page-154-3"></span>**D.4.3 Deleted Traceables in 18-10**

<span id="page-155-0"></span>**D.5 Constraint and Specification Item History of this Document**

[SWS\_PER\_00349] [\[SWS\\_PER\\_00350\]](#page-78-1) [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00352\]](#page-74-3) [\[SWS\\_PER\\_00353\]](#page-28-1) [\[SWS\\_PER\\_00354\]](#page-75-5) [\[SWS\\_PER\\_00355\]](#page-75-3) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00359\]](#page-69-4) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00362\]](#page-65-4) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00365\]](#page-90-3) [SWS\_PER\_00366] [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00373\]](#page-69-3) [\[SWS\\_PER\\_00374\]](#page-70-4) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00378\]](#page-40-0) [\[SWS\\_PER\\_00379\]](#page-40-1) [\[SWS\\_PER\\_00380\]](#page-41-1) [SWS\_PER\_00381] [\[SWS\\_PER\\_00382\]](#page-42-5) [\[SWS\\_PER\\_00383\]](#page-42-6) [\[SWS\\_PER\\_00384\]](#page-42-7) [\[SWS\\_PER\\_00385\]](#page-43-4) [\[SWS\\_PER\\_00386\]](#page-44-2) [\[SWS\\_PER\\_00387\]](#page-44-3) [\[SWS\\_PER\\_00388\]](#page-44-4) [\[SWS\\_PER\\_00389\]](#page-44-5) [\[SWS\\_PER\\_00390\]](#page-45-3) [\[SWS\\_PER\\_00391\]](#page-45-4) [\[SWS\\_PER\\_00392\]](#page-45-5) [\[SWS\\_PER\\_00393\]](#page-45-6) [\[SWS\\_PER\\_00394\]](#page-46-3) [\[SWS\\_PER\\_00395\]](#page-46-4) [\[SWS\\_PER\\_00396\]](#page-47-2) [SWS\_PER\_00397] [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-40-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-40-3)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [SWS\_PER\_00044] [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [SWS\_PER\_00127] [SWS\_PER\_00128] [\[SWS\\_PER\\_00144\]](#page-95-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00252\]](#page-42-2) [\[SWS\\_PER\\_00253\]](#page-42-3) [\[SWS\\_PER\\_00254\]](#page-42-4) [\[SWS\\_PER\\_00265\]](#page-43-1) [\[SWS\\_PER\\_00266\]](#page-43-2) [\[SWS\\_PER\\_00267\]](#page-43-3) [\[SWS\\_PER\\_00275\]](#page-45-1) [\[SWS\\_PER\\_00277\]](#page-45-2) [\[SWS\\_PER\\_00281\]](#page-46-1) [\[SWS\\_PER\\_00283\]](#page-46-2) [\[SWS\\_PER\\_00304\]](#page-52-3) [\[SWS\\_PER\\_00311\]](#page-73-2) [\[SWS\\_PER\\_00312\]](#page-75-4) [\[SWS\\_PER\\_00313\]](#page-76-3) [\[SWS\\_PER\\_00314\]](#page-77-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00328\]](#page-100-4) [\[SWS\\_PER\\_00329\]](#page-101-3) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00340\]](#page-99-3)

[SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [SWS\_PER\_00276] [SWS\_PER\_00278]

156 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 19-03**

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-43-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-43-6)

<span id="page-155-1"></span>**D.5.1 Added Traceables in 19-03**

<span id="page-155-2"></span>**D.5.2 Changed Traceables in 19-03**

<span id="page-155-3"></span>**D.5.3 Deleted Traceables in 19-03**

[SWS\_PER\_00279] [SWS\_PER\_00280] [SWS\_PER\_00282] [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [SWS\_PER\_00316]

<span id="page-156-0"></span>**D.6 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [SWS\_PER\_00404] [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00408\]](#page-27-4) [\[SWS\\_PER\\_00409\]](#page-27-5)

[\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00146\]](#page-114-1) [\[SWS\\_PER\\_00147\]](#page-95-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00303\]](#page-52-2) [\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00327\]](#page-100-2) [SWS\_PER\_00345] [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00368\]](#page-66-1)

<span id="page-156-4"></span>**D.7 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00411\]](#page-76-4) [\[SWS\\_PER\\_00412\]](#page-76-5) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00415\]](#page-116-4) [\[SWS\\_PER\\_00416\]](#page-116-3) [\[SWS\\_PER\\_00417\]](#page-116-5) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00425\]](#page-30-0) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00432\]](#page-62-2) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00434\]](#page-96-2) [\[SWS\\_PER\\_00435\]](#page-96-3) [\[SWS\\_PER\\_00436\]](#page-97-2) [\[SWS\\_PER\\_00437\]](#page-97-3) [\[SWS\\_PER\\_00438\]](#page-106-3) [\[SWS\\_PER\\_00439\]](#page-37-2) [\[SWS\\_PER\\_00440\]](#page-57-1) [\[SWS\\_PER\\_00441\]](#page-98-3) [\[SWS\\_PER\\_00442\]](#page-98-4) [\[SWS\\_PER\\_00443\]](#page-98-5) [\[SWS\\_PER\\_00444\]](#page-99-4) [\[SWS\\_PER\\_00445\]](#page-99-5) [\[SWS\\_PER\\_00446\]](#page-46-5)

157 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release R19-11**

<span id="page-156-1"></span>**D.6.1 Added Traceables in R19-11**

<span id="page-156-2"></span>**D.6.2 Changed Traceables in R19-11**

[\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00372\]](#page-70-2)

<span id="page-156-3"></span>**D.6.3 Deleted Traceables in R19-11**

<span id="page-156-5"></span>**D.7.1 Added Traceables in R20-11**

[SWS\_PER\_00044] [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-40-2)

**According to AUTOSAR Release R20-11**

[\[SWS\\_PER\\_00410\]](#page-27-6)

[\[SWS\\_PER\\_00447\]](#page-38-1) [\[SWS\\_PER\\_00448\]](#page-38-2) [\[SWS\\_PER\\_00449\]](#page-31-3) [\[SWS\\_PER\\_00450\]](#page-32-0)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00146\]](#page-114-1) [\[SWS\\_PER\\_00147\]](#page-95-3) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00210\]](#page-31-1) [\[SWS\\_PER\\_00211\]](#page-31-2) [\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00252\]](#page-42-2) [\[SWS\\_PER\\_00265\]](#page-43-1) [\[SWS\\_PER\\_00266\]](#page-43-2) [\[SWS\\_PER\\_00267\]](#page-43-3) [\[SWS\\_PER\\_00275\]](#page-45-1) [\[SWS\\_PER\\_00277\]](#page-45-2) [\[SWS\\_PER\\_00281\]](#page-46-1) [\[SWS\\_PER\\_00283\]](#page-46-2) [\[SWS\\_PER\\_00304\]](#page-52-3) [\[SWS\\_PER\\_00311\]](#page-73-2) [\[SWS\\_PER\\_00312\]](#page-75-4) [\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00332\]](#page-85-1) [\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00339\]](#page-82-4) [\[SWS\\_PER\\_00340\]](#page-99-3) [\[SWS\\_PER\\_00342\]](#page-115-4) [\[SWS\\_PER\\_00343\]](#page-125-5) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00378\]](#page-40-0) [\[SWS\\_PER\\_00379\]](#page-40-1) [\[SWS\\_PER\\_00380\]](#page-41-1) [\[SWS\\_PER\\_00383\]](#page-42-6) [\[SWS\\_PER\\_00385\]](#page-43-4) [\[SWS\\_PER\\_00388\]](#page-44-4) [\[SWS\\_PER\\_00389\]](#page-44-5) [\[SWS\\_PER\\_00390\]](#page-45-3) [\[SWS\\_PER\\_00391\]](#page-45-4) [\[SWS\\_PER\\_00392\]](#page-45-5) [\[SWS\\_PER\\_00393\]](#page-45-6) [\[SWS\\_PER\\_00394\]](#page-46-3) [\[SWS\\_PER\\_00395\]](#page-46-4) [\[SWS\\_PER\\_00396\]](#page-47-2) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1)

[SWS\_PER\_00106] [SWS\_PER\_00108] [SWS\_PER\_00124] [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [SWS\_PER\_00145] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00341] [SWS\_PER\_00344] [SWS\_PER\_00345] [SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [SWS\_PER\_00349] [SWS\_PER\_00366] [SWS\_PER\_00381] [SWS\_PER\_00404]

158 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00451\]](#page-32-1)

<span id="page-157-0"></span>**D.7.2 Changed Traceables in R20-11**

[\[SWS\\_PER\\_00409\]](#page-27-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-43-6)

<span id="page-157-1"></span>**D.7.3 Deleted Traceables in R20-11**

[\[SWS\\_PER\\_CONSTR\\_00002\]](#page-40-3)

<span id="page-158-0"></span>**D.8 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00452\]](#page-33-3) [\[SWS\\_PER\\_00453\]](#page-34-0) [\[SWS\\_PER\\_00454\]](#page-34-1) [\[SWS\\_PER\\_00455\]](#page-34-2) [\[SWS\\_PER\\_00456\]](#page-34-3) [\[SWS\\_PER\\_00457\]](#page-54-0) [\[SWS\\_PER\\_00458\]](#page-57-2) [\[SWS\\_PER\\_00459\]](#page-82-3) [\[SWS\\_PER\\_00460\]](#page-100-5) [\[SWS\\_PER\\_00461\]](#page-115-3) [\[SWS\\_PER\\_00462\]](#page-125-4) [\[SWS\\_PER\\_00463\]](#page-39-1) [\[SWS\\_PER\\_00464\]](#page-31-4) [\[SWS\\_PER\\_00465\]](#page-31-5) [\[SWS\\_PER\\_00466\]](#page-32-2) [\[SWS\\_PER\\_00467\]](#page-32-3) [\[SWS\\_PER\\_00468\]](#page-32-4) [\[SWS\\_PER\\_00469\]](#page-39-2) [\[SWS\\_PER\\_00470\]](#page-39-3) [\[SWS\\_PER\\_00471\]](#page-39-4) [\[SWS\\_PER\\_00472\]](#page-28-2) [\[SWS\\_PER\\_00473\]](#page-28-3) [\[SWS\\_PER\\_00474\]](#page-28-4) [\[SWS\\_PER\\_00475\]](#page-28-5) [\[SWS\\_PER\\_00476\]](#page-28-6) [\[SWS\\_PER\\_00477\]](#page-34-4) [\[SWS\\_PER\\_00478\]](#page-34-5) [\[SWS\\_PER\\_00479\]](#page-34-6) [\[SWS\\_PER\\_00480\]](#page-35-0) [\[SWS\\_PER\\_00481\]](#page-35-1) [\[SWS\\_PER\\_00482\]](#page-35-2) [\[SWS\\_PER\\_00483\]](#page-35-3) [\[SWS\\_PER\\_00484\]](#page-36-0) [\[SWS\\_PER\\_00485\]](#page-36-1) [\[SWS\\_PER\\_00486\]](#page-36-2) [\[SWS\\_PER\\_00487\]](#page-36-3) [\[SWS\\_PER\\_00488\]](#page-36-4) [\[SWS\\_PER\\_00489\]](#page-37-3) [\[SWS\\_PER\\_00490\]](#page-37-4) [\[SWS\\_PER\\_00491\]](#page-48-3) [\[SWS\\_PER\\_00492\]](#page-48-4) [\[SWS\\_PER\\_00493\]](#page-49-0) [\[SWS\\_PER\\_00494\]](#page-50-1) [\[SWS\\_PER\\_00495\]](#page-51-0) [\[SWS\\_PER\\_00496\]](#page-51-5) [\[SWS\\_PER\\_00497\]](#page-51-6) [\[SWS\\_PER\\_00498\]](#page-51-7) [\[SWS\\_PER\\_00499\]](#page-51-1) [\[SWS\\_PER\\_00501\]](#page-51-2) [\[SWS\\_PER\\_00502\]](#page-51-3) [\[SWS\\_PER\\_00503\]](#page-52-4) [\[SWS\\_PER\\_00504\]](#page-52-6) [\[SWS\\_PER\\_00505\]](#page-52-7) [\[SWS\\_PER\\_00506\]](#page-50-2) [\[SWS\\_PER\\_00507\]](#page-53-1) [\[SWS\\_PER\\_00508\]](#page-53-2) [\[SWS\\_PER\\_00509\]](#page-53-3) [\[SWS\\_PER\\_00510\]](#page-53-4) [\[SWS\\_PER\\_00511\]](#page-53-5) [\[SWS\\_PER\\_00512\]](#page-54-1) [\[SWS\\_PER\\_00513\]](#page-54-2) [\[SWS\\_PER\\_00514\]](#page-54-3) [\[SWS\\_PER\\_00515\]](#page-54-4) [\[SWS\\_PER\\_00516\]](#page-55-0) [\[SWS\\_PER\\_00517\]](#page-55-1) [\[SWS\\_PER\\_00518\]](#page-55-2) [\[SWS\\_PER\\_00519\]](#page-55-3) [\[SWS\\_PER\\_00520\]](#page-55-4) [\[SWS\\_PER\\_00521\]](#page-55-5) [\[SWS\\_PER\\_00522\]](#page-55-6) [\[SWS\\_PER\\_00523\]](#page-55-7) [\[SWS\\_PER\\_00524\]](#page-55-8) [\[SWS\\_PER\\_00525\]](#page-56-0) [\[SWS\\_PER\\_00526\]](#page-56-1) [\[SWS\\_PER\\_00527\]](#page-56-2) [\[SWS\\_PER\\_00528\]](#page-56-3) [\[SWS\\_PER\\_00529\]](#page-56-4) [\[SWS\\_PER\\_00530\]](#page-56-5) [\[SWS\\_PER\\_00531\]](#page-56-6) [\[SWS\\_PER\\_00532\]](#page-57-3) [\[SWS\\_PER\\_00533\]](#page-57-4) [\[SWS\\_PER\\_00534\]](#page-51-4) [\[SWS\\_PER\\_00535\]](#page-52-5) [\[SWS\\_PER\\_CONSTR\\_-](#page-40-2)

[\[SWS\\_PER\\_00042\]](#page-84-3) [\[SWS\\_PER\\_00043\]](#page-84-4) [\[SWS\\_PER\\_00046\]](#page-86-1) [\[SWS\\_PER\\_00047\]](#page-87-2) [\[SWS\\_PER\\_00048\]](#page-89-1) [\[SWS\\_PER\\_00049\]](#page-90-2) [\[SWS\\_PER\\_00050\]](#page-84-5) [\[SWS\\_PER\\_00052\]](#page-79-2) [\[SWS\\_PER\\_00107\]](#page-124-1) [\[SWS\\_PER\\_00110\]](#page-101-2) [\[SWS\\_PER\\_00111\]](#page-102-1) [\[SWS\\_PER\\_00112\]](#page-103-2) [\[SWS\\_PER\\_00113\]](#page-107-0) [\[SWS\\_PER\\_00114\]](#page-110-0) [\[SWS\\_PER\\_00115\]](#page-112-1) [\[SWS\\_PER\\_00116\]](#page-92-2) [\[SWS\\_PER\\_00119\]](#page-121-1) [\[SWS\\_PER\\_00122\]](#page-125-3) [\[SWS\\_PER\\_00125\]](#page-128-1) [\[SWS\\_PER\\_00144\]](#page-95-2) [\[SWS\\_PER\\_00146\]](#page-114-1) [\[SWS\\_PER\\_00147\]](#page-95-3) [\[SWS\\_PER\\_00162\]](#page-123-3) [\[SWS\\_PER\\_00163\]](#page-123-4) [\[SWS\\_PER\\_00164\]](#page-123-5) [\[SWS\\_PER\\_00165\]](#page-120-1) [\[SWS\\_PER\\_00166\]](#page-126-2) [\[SWS\\_PER\\_00167\]](#page-117-2) [\[SWS\\_PER\\_00168\]](#page-118-2) [\[SWS\\_PER\\_00210\]](#page-31-1) [\[SWS\\_PER\\_00211\]](#page-31-2) [\[SWS\\_PER\\_00221\]](#page-33-1) [\[SWS\\_PER\\_00251\]](#page-41-0) [\[SWS\\_PER\\_00252\]](#page-42-2) [\[SWS\\_PER\\_00265\]](#page-43-1) [\[SWS\\_PER\\_00275\]](#page-45-1) [\[SWS\\_PER\\_00277\]](#page-45-2) [\[SWS\\_PER\\_00281\]](#page-46-1) [\[SWS\\_PER\\_00283\]](#page-46-2) [\[SWS\\_PER\\_00311\]](#page-73-2) [\[SWS\\_PER\\_00312\]](#page-75-4) [\[SWS\\_PER\\_00313\]](#page-76-3) [\[SWS\\_PER\\_00314\]](#page-77-2) [\[SWS\\_PER\\_00315\]](#page-77-3) [\[SWS\\_PER\\_00317\]](#page-33-2) [\[SWS\\_PER\\_00318\]](#page-37-1) [\[SWS\\_PER\\_00319\]](#page-38-0) [\[SWS\\_PER\\_00320\]](#page-48-1) [\[SWS\\_PER\\_00321\]](#page-48-2) [\[SWS\\_PER\\_00322\]](#page-82-2) [\[SWS\\_PER\\_00323\]](#page-83-1) [\[SWS\\_PER\\_00324\]](#page-83-3) [\[SWS\\_PER\\_00325\]](#page-83-2) [\[SWS\\_PER\\_00326\]](#page-100-3) [\[SWS\\_PER\\_00327\]](#page-100-2) [\[SWS\\_PER\\_00328\]](#page-100-4) [\[SWS\\_PER\\_00329\]](#page-101-3) [\[SWS\\_PER\\_00330\]](#page-101-4) [\[SWS\\_PER\\_00331\]](#page-50-3) [\[SWS\\_PER\\_00332\]](#page-85-1)

159 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release R21-11**

<span id="page-158-1"></span>**D.8.1 Added Traceables in R21-11**

[00001\]](#page-40-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-40-3)

<span id="page-158-2"></span>**D.8.2 Changed Traceables in R21-11**

[\[SWS\\_PER\\_00333\]](#page-80-2) [\[SWS\\_PER\\_00334\]](#page-80-3) [\[SWS\\_PER\\_00335\]](#page-93-2) [\[SWS\\_PER\\_00336\]](#page-93-3) [\[SWS\\_PER\\_00337\]](#page-103-3) [\[SWS\\_PER\\_00338\]](#page-104-1) [\[SWS\\_PER\\_00339\]](#page-82-4) [\[SWS\\_PER\\_00340\]](#page-99-3) [\[SWS\\_PER\\_00342\]](#page-115-4) [\[SWS\\_PER\\_00343\]](#page-125-5) [\[SWS\\_PER\\_00350\]](#page-78-1) [\[SWS\\_PER\\_00351\]](#page-74-2) [\[SWS\\_PER\\_00352\]](#page-74-3) [\[SWS\\_PER\\_00354\]](#page-75-5) [\[SWS\\_PER\\_00355\]](#page-75-3) [\[SWS\\_PER\\_00356\]](#page-59-4) [\[SWS\\_PER\\_00357\]](#page-59-3) [\[SWS\\_PER\\_00358\]](#page-60-1) [\[SWS\\_PER\\_00359\]](#page-69-4) [\[SWS\\_PER\\_00360\]](#page-71-2) [\[SWS\\_PER\\_00361\]](#page-71-3) [\[SWS\\_PER\\_00362\]](#page-65-4) [\[SWS\\_PER\\_00363\]](#page-67-2) [\[SWS\\_PER\\_00364\]](#page-67-3) [\[SWS\\_PER\\_00365\]](#page-90-3) [\[SWS\\_PER\\_00367\]](#page-65-3) [\[SWS\\_PER\\_00368\]](#page-66-1) [\[SWS\\_PER\\_00369\]](#page-66-3) [\[SWS\\_PER\\_00370\]](#page-66-2) [\[SWS\\_PER\\_00371\]](#page-69-2) [\[SWS\\_PER\\_00372\]](#page-70-2) [\[SWS\\_PER\\_00373\]](#page-69-3) [\[SWS\\_PER\\_00374\]](#page-70-4) [\[SWS\\_PER\\_00375\]](#page-106-2) [\[SWS\\_PER\\_00376\]](#page-109-1) [\[SWS\\_PER\\_00377\]](#page-111-1) [\[SWS\\_PER\\_00378\]](#page-40-0) [\[SWS\\_PER\\_00379\]](#page-40-1) [\[SWS\\_PER\\_00380\]](#page-41-1) [\[SWS\\_PER\\_00382\]](#page-42-5) [\[SWS\\_PER\\_00383\]](#page-42-6) [\[SWS\\_PER\\_00385\]](#page-43-4) [\[SWS\\_PER\\_00386\]](#page-44-2) [\[SWS\\_PER\\_00387\]](#page-44-3) [\[SWS\\_PER\\_00391\]](#page-45-4) [\[SWS\\_PER\\_00395\]](#page-46-4) [\[SWS\\_PER\\_00396\]](#page-47-2) [\[SWS\\_PER\\_00398\]](#page-67-4) [\[SWS\\_PER\\_00399\]](#page-70-3) [\[SWS\\_PER\\_00400\]](#page-71-4) [\[SWS\\_PER\\_00401\]](#page-72-0) [\[SWS\\_PER\\_00402\]](#page-68-1) [\[SWS\\_PER\\_00403\]](#page-68-2) [\[SWS\\_PER\\_00405\]](#page-81-1) [\[SWS\\_PER\\_00406\]](#page-94-1) [\[SWS\\_PER\\_00407\]](#page-105-1) [\[SWS\\_PER\\_00410\]](#page-27-6) [\[SWS\\_PER\\_00411\]](#page-76-4) [\[SWS\\_PER\\_00412\]](#page-76-5) [\[SWS\\_PER\\_00413\]](#page-115-2) [\[SWS\\_PER\\_00414\]](#page-116-2) [\[SWS\\_PER\\_00415\]](#page-116-4) [\[SWS\\_PER\\_00416\]](#page-116-3) [\[SWS\\_PER\\_00417\]](#page-116-5) [\[SWS\\_PER\\_00418\]](#page-117-3) [\[SWS\\_PER\\_00419\]](#page-118-3) [\[SWS\\_PER\\_00420\]](#page-119-1) [\[SWS\\_PER\\_00421\]](#page-120-2) [\[SWS\\_PER\\_00422\]](#page-121-2) [\[SWS\\_PER\\_00423\]](#page-127-1) [\[SWS\\_PER\\_00424\]](#page-122-1) [\[SWS\\_PER\\_00426\]](#page-88-1) [\[SWS\\_PER\\_00427\]](#page-87-3) [\[SWS\\_PER\\_00428\]](#page-126-3) [\[SWS\\_PER\\_00429\]](#page-108-0) [\[SWS\\_PER\\_00430\]](#page-111-2) [\[SWS\\_PER\\_00431\]](#page-113-0) [\[SWS\\_PER\\_00432\]](#page-62-2) [\[SWS\\_PER\\_00433\]](#page-63-1) [\[SWS\\_PER\\_00434\]](#page-96-2) [\[SWS\\_PER\\_00435\]](#page-96-3) [\[SWS\\_PER\\_00436\]](#page-97-2) [\[SWS\\_PER\\_00437\]](#page-97-3) [\[SWS\\_PER\\_00438\]](#page-106-3) [\[SWS\\_PER\\_00441\]](#page-98-3) [\[SWS\\_PER\\_00442\]](#page-98-4) [\[SWS\\_PER\\_00443\]](#page-98-5) [\[SWS\\_PER\\_00444\]](#page-99-4) [\[SWS\\_PER\\_00445\]](#page-99-5) [\[SWS\\_PER\\_00446\]](#page-46-5) [\[SWS\\_PER\\_00447\]](#page-38-1) [\[SWS\\_PER\\_00449\]](#page-31-3)

160 of 161 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00450\]](#page-32-0) [\[SWS\\_PER\\_00451\]](#page-32-1)

<span id="page-159-0"></span>**D.8.3 Deleted Traceables in R21-11**

[SWS\_PER\_00222] [SWS\_PER\_00397]

<span id="page-160-0"></span>**E Not Applicable Requirements**

*[00130\)](#page-17-1)*

<span id="page-160-1"></span>**[SWS\_PER\_NA]**{DRAFT} dThese requirements are not applicable to this specification.c*[\(RS\\_AP\\_00111,](#page-13-3) [RS\\_AP\\_00114,](#page-13-4) [RS\\_AP\\_00116,](#page-13-5) [RS\\_AP\\_00124,](#page-15-3) [RS\\_AP\\_-](#page-17-1)*