**Document Title** Specification of Persistency

**Document Change History**

• Fixed security and improved distribution of redundancy • Improved update scenarios,

Key-Value Storages

handling, splitting kOutOfStorageSpace

introducing data type migration • Improved handling of large data in

• Clarified and extended specification

• Improved configuration of storage

• Deleted move constructors/operators

redundancy by hashes using Crypto

• Added information to application about safety related problems • Improved installation/update and

• Replaced POSIX based file access API and improved error handling and

• Extended and improved error

of Persistency behavior

location and versioning • kNotInitialized was removed

symmetry of other APIs • Full support for encryption and

API

1 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

redundancy

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

• Introduced reset and restore of

• Improved compliance with general

• Changed Document Status from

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

2 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

• Improved naming and consistency of classes / methods / functions /

• Introduced storage statistics

AUTOSAR concepts

Final to published

methods / functions

multiple threads

concepts

data

storages

constants

2019-11-28 R19-11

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

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related Documentation](#page-11-0) 12

[4 Constraints and Assumptions](#page-12-0) 13

[5 Dependencies to Other Functional Clusters](#page-13-0) 14

[6 Requirements Tracing](#page-14-0) 15

[7 Functional Specification](#page-27-0) 28

[7.1 The Architecture of Persistency](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.1 Persistency in the Manifest](#page-27-2) . . . . . . . . . . . . . . . . . . . 28 [7.1.2 Key-Value Storages in the Manifest](#page-29-0) . . . . . . . . . . . . . . 30 [7.1.3 File Storages in the Manifest](#page-29-1) . . . . . . . . . . . . . . . . . . 30 [7.2 General Features of Persistency](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.2.1 Functional Cluster Lifecycle](#page-31-1) . . . . . . . . . . . . . . . . . . . 32 [7.2.1.1 Initialization and Shutdown of Persistency](#page-31-2) . . . . . . 32 [7.2.2 Error Handling](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.2.2.1 Handling of General Errors](#page-32-1) . . . . . . . . . . . . . . 33 [7.2.3 Parallel Access to Persistent Data](#page-35-0) . . . . . . . . . . . . . . . 36 [7.2.4 Security Concepts](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.2.5 Redundancy Concepts](#page-40-0) . . . . . . . . . . . . . . . . . . . . . 41 [7.2.5.1 Redundancy Types](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [7.2.6 Installation and Update of Persistent Data](#page-47-0) . . . . . . . . . . . 48 [7.2.6.1 Installation of Persistent Data](#page-50-0) . . . . . . . . . . . . . 51

> [7.2.6.1.1 Installation of Key-Value Storage](#page-50-1) . . . . . . . . 51 [7.2.6.1.2 Installation of File Storage](#page-51-0) . . . . . . . . . . . 52

> [7.2.6.2.1 Update of Key-Value Storage](#page-53-0) . . . . . . . . . . 54 [7.2.6.2.2 Update of File Storage](#page-55-0) . . . . . . . . . . . . . 56

[7.2.6.2 Update of Persistent Data](#page-52-0) . . . . . . . . . . . . . . . 53

[7.2.6.3 Finalization of Persistent Data after Successful Update](#page-56-0) 57 [7.2.6.4 Roll-Back of Persistent Data after Failed Update](#page-56-1) . . 57 [7.2.6.5 Removal of Persistent Data](#page-56-2) . . . . . . . . . . . . . . 57 [7.2.7 Resource Management Concepts](#page-58-0) . . . . . . . . . . . . . . . 59 [7.3 Key-Value Storage specific Features](#page-60-0) . . . . . . . . . . . . . . . . . . . 61 [7.3.1 Supported Data Types in Key-Value Storages](#page-62-0) . . . . . . . . . 63

4 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[5.1 Protocol Layer Dependencies](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input Documents & Related Standards and Norms](#page-11-1) . . . . . . . . . . . 12 [3.2 Further Applicable Specifications](#page-11-2) . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Known Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Constraints on Configuration](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Direct Access to Storage Hardware](#page-12-3) . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.4 File Storage specific Features](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . 65 [7.4.1 Access to Additional Information about Files](#page-69-0) . . . . . . . . . 70

[8.1 General Features of Persistency](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . 72 [8.1.1 ara::core Types](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.1.2 Installation and Update of Persistent Data](#page-72-0) . . . . . . . . . . . 73 [8.1.2.1 RegisterApplicationDataUpdateCallback](#page-72-1) . . . . . . . 73 [8.1.2.2 UpdatePersistency](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [8.1.2.3 ResetPersistency](#page-74-0) . . . . . . . . . . . . . . . . . . . . 75 [8.1.3 Redundancy Handling](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [8.1.3.1 RecoveryReportKind](#page-75-1) . . . . . . . . . . . . . . . . . . 76 [8.1.3.2 RegisterRecoveryReportCallback](#page-76-0) . . . . . . . . . . . 77 [8.1.4 Handle Classes](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.1.4.1 SharedHandle Class](#page-78-1) . . . . . . . . . . . . . . . . . . 79

> [8.1.4.1.1 SharedHandle::SharedHandle](#page-78-2) . . . . . . . . . 79 [8.1.4.1.2 SharedHandle::operator=](#page-79-0) . . . . . . . . . . . . 80 [8.1.4.1.3 SharedHandle::operator bool](#page-80-0) . . . . . . . . . . 81 [8.1.4.1.4 SharedHandle::Operator->](#page-80-1) . . . . . . . . . . . 81 [8.1.4.1.5 SharedHandle::Operator\\*](#page-81-0) . . . . . . . . . . . . 82

> [8.1.4.2.1 UniqueHandle::UniqueHandle](#page-82-1) . . . . . . . . . 83 [8.1.4.2.2 UniqueHandle::operator=](#page-83-0) . . . . . . . . . . . . 84 [8.1.4.2.3 UniqueHandle::operator bool](#page-84-0) . . . . . . . . . . 85 [8.1.4.2.4 UniqueHandle::Operator->](#page-84-1) . . . . . . . . . . . 85 [8.1.4.2.5 UniqueHandle::Operator\\*](#page-85-0) . . . . . . . . . . . . 86

> [8.1.5.4.1 PerException::PerException](#page-88-1) . . . . . . . . . . 89

[8.1.5.5.1 PerErrorDomain::Errc](#page-89-0) . . . . . . . . . . . . . . 90 [8.1.5.5.2 PerErrorDomain::Exception](#page-89-1) . . . . . . . . . . . 90 [8.1.5.5.3 PerErrorDomain::PerErrorDomain](#page-90-0) . . . . . . . 91 [8.1.5.5.4 PerErrorDomain::Name](#page-90-1) . . . . . . . . . . . . . 91 [8.1.5.5.5 PerErrorDomain::Message](#page-90-2) . . . . . . . . . . . 91 [8.1.5.5.6 PerErrorDomain::ThrowAsException](#page-91-0) . . . . . . 92

[8.1.5.5 PerErrorDomain Class](#page-88-2) . . . . . . . . . . . . . . . . . 89

[8.2 Key-Value Storage](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [8.2.1 OpenKeyValueStorage](#page-92-1) . . . . . . . . . . . . . . . . . . . . . 93 [8.2.2 RecoverKeyValueStorage](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.2.3 ResetKeyValueStorage](#page-94-0) . . . . . . . . . . . . . . . . . . . . . 95 [8.2.4 GetCurrentKeyValueStorageSize](#page-95-0) . . . . . . . . . . . . . . . . 96 [8.2.5 KeyValueStorage Class](#page-95-1) . . . . . . . . . . . . . . . . . . . . . 96 [8.2.5.1 KeyValueStorage::KeyValueStorage](#page-96-0) . . . . . . . . . 97

5 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[8.1.4.2 UniqueHandle Class](#page-82-0) . . . . . . . . . . . . . . . . . . 83

[8.1.5 Errors](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.1.5.1 PerErrc](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.1.5.2 GetPerDomain](#page-87-0) . . . . . . . . . . . . . . . . . . . . . 88 [8.1.5.3 MakeErrorCode](#page-87-1) . . . . . . . . . . . . . . . . . . . . . 88 [8.1.5.4 PerException Class](#page-88-0) . . . . . . . . . . . . . . . . . . . 89

[8 API Specification](#page-71-0) 72

[8.2.5.2 KeyValueStorage::operator=](#page-97-0) . . . . . . . . . . . . . . 98 [8.2.5.3 KeyValueStorage::~KeyValueStorage](#page-97-1) . . . . . . . . . 98 [8.2.5.4 KeyValueStorage::GetAllKeys](#page-98-0) . . . . . . . . . . . . . 99 [8.2.5.5 KeyValueStorage::KeyExists](#page-98-1) . . . . . . . . . . . . . . 99 [8.2.5.6 KeyValueStorage::GetCurrentValueSize](#page-99-0) . . . . . . . 100 [8.2.5.7 KeyValueStorage::GetValue](#page-100-0) . . . . . . . . . . . . . . 101 [8.2.5.8 KeyValueStorage::SetValue](#page-101-0) . . . . . . . . . . . . . . 102 [8.2.5.9 KeyValueStorage::RemoveKey](#page-102-0) . . . . . . . . . . . . 103 [8.2.5.10 KeyValueStorage::RecoverKey](#page-103-0) . . . . . . . . . . . . 104 [8.2.5.11 KeyValueStorage::ResetKey](#page-104-0) . . . . . . . . . . . . . . 105 [8.2.5.12 KeyValueStorage::RemoveAllKeys](#page-105-0) . . . . . . . . . . 106 [8.2.5.13 KeyValueStorage::SyncToStorage](#page-106-0) . . . . . . . . . . 107 [8.2.5.14 KeyValueStorage::DiscardPendingChanges](#page-106-1) . . . . . 107

[8.3 File Storage](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.3.1 OpenFileStorage](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.3.2 RecoverAllFiles](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . 110 [8.3.3 ResetAllFiles](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.3.4 GetCurrentFileStorageSize](#page-111-0) . . . . . . . . . . . . . . . . . . . 112 [8.3.5 OpenMode](#page-111-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 112 [8.3.6 operator| for FileStorage::OpenMode](#page-112-0) . . . . . . . . . . . . . 113 [8.3.7 operator|= for FileStorage::OpenMode](#page-112-1) . . . . . . . . . . . . . 113 [8.3.8 FileCreationState](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.9 FileModificationState](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . 114 [8.3.10 FileInfo](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [8.3.10.1 FileInfo.creationTime](#page-114-1) . . . . . . . . . . . . . . . . . . 115 [8.3.10.2 FileInfo.modificationTime](#page-114-2) . . . . . . . . . . . . . . . 115 [8.3.10.3 FileInfo.accessTime](#page-115-0) . . . . . . . . . . . . . . . . . . 116 [8.3.10.4 FileInfo.fileCreationState](#page-115-1) . . . . . . . . . . . . . . . . 116 [8.3.10.5 FileInfo.fileModificationState](#page-115-2) . . . . . . . . . . . . . . 116 [8.3.11 FileStorage Class](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.11.1 FileStorage::FileStorage](#page-116-1) . . . . . . . . . . . . . . . . 117 [8.3.11.2 FileStorage::operator=](#page-117-0) . . . . . . . . . . . . . . . . . 118 [8.3.11.3 FileStorage::~FileStorage](#page-117-1) . . . . . . . . . . . . . . . 118 [8.3.11.4 FileStorage::GetAllFileNames](#page-118-0) . . . . . . . . . . . . . 119 [8.3.11.5 FileStorage::DeleteFile](#page-118-1) . . . . . . . . . . . . . . . . . 119 [8.3.11.6 FileStorage::FileExists](#page-119-0) . . . . . . . . . . . . . . . . . 120 [8.3.11.7 FileStorage::RecoverFile](#page-120-0) . . . . . . . . . . . . . . . . 121 [8.3.11.8 FileStorage::ResetFile](#page-121-0) . . . . . . . . . . . . . . . . . 122 [8.3.11.9 FileStorage::GetCurrentFileSize](#page-122-0) . . . . . . . . . . . . 123 [8.3.11.10 FileStorage::GetFileInfo](#page-122-1) . . . . . . . . . . . . . . . . 123 [8.3.11.11 FileStorage::OpenFileReadWrite](#page-123-0) . . . . . . . . . . . 124 [8.3.11.12 FileStorage::OpenFileReadOnly](#page-126-0) . . . . . . . . . . . 127 [8.3.11.13 FileStorage::OpenFileWriteOnly](#page-128-0) . . . . . . . . . . . . 129 [8.3.12 Origin](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [8.3.13 ReadAccessor Class](#page-131-1) . . . . . . . . . . . . . . . . . . . . . . 132 [8.3.13.1 ReadAccessor::ReadAccessor](#page-132-0) . . . . . . . . . . . . 133

[8.3.13.2 ReadAccessor::operator=](#page-133-0) . . . . . . . . . . . . . . . 134 [8.3.13.3 ReadAccessor::~ReadAccessor](#page-133-1) . . . . . . . . . . . 134 [8.3.13.4 ReadAccessor::PeekChar](#page-134-0) . . . . . . . . . . . . . . . 135 [8.3.13.5 ReadAccessor::PeekByte](#page-134-1) . . . . . . . . . . . . . . . 135 [8.3.13.6 ReadAccessor::GetChar](#page-135-0) . . . . . . . . . . . . . . . . 136 [8.3.13.7 ReadAccessor::GetByte](#page-135-1) . . . . . . . . . . . . . . . . 136 [8.3.13.8 ReadAccessor::ReadText](#page-136-0) . . . . . . . . . . . . . . . 137 [8.3.13.9 ReadAccessor::ReadBinary](#page-137-0) . . . . . . . . . . . . . . 138 [8.3.13.10 ReadAccessor::ReadLine](#page-139-0) . . . . . . . . . . . . . . . 140 [8.3.13.11 ReadAccessor::GetSize](#page-139-1) . . . . . . . . . . . . . . . . 140 [8.3.13.12 ReadAccessor::GetPosition](#page-140-0) . . . . . . . . . . . . . . 141 [8.3.13.13 ReadAccessor::SetPosition](#page-140-1) . . . . . . . . . . . . . . 141 [8.3.13.14 ReadAccessor::MovePosition](#page-141-0) . . . . . . . . . . . . . 142 [8.3.13.15 ReadAccessor::IsEof](#page-141-1) . . . . . . . . . . . . . . . . . . 142 [8.3.14 ReadWriteAccessor Class](#page-142-0) . . . . . . . . . . . . . . . . . . . 143 [8.3.14.1 ReadWriteAccessor::ReadWriteAccessor](#page-142-1) . . . . . . 143 [8.3.14.2 ReadWriteAccessor::SyncToFile](#page-142-2) . . . . . . . . . . . 143 [8.3.14.3 ReadWriteAccessor::SetFileSize](#page-143-0) . . . . . . . . . . . 144 [8.3.14.4 ReadWriteAccessor::WriteText](#page-144-0) . . . . . . . . . . . . 145 [8.3.14.5 ReadWriteAccessor::WriteBinary](#page-145-0) . . . . . . . . . . . 146 [8.3.14.6 ReadWriteAccessor::operator<<](#page-145-1) . . . . . . . . . . . 146

[9 Service Interfaces](#page-147-0) 148

[A Mentioned Class Tables](#page-148-0) 149

[B Platform Extension API \(normative\)](#page-175-0) 176

[C Interfaces to Other Functional Clusters \(informative\)](#page-176-0) 177

[D History of Constraints and Specification Items](#page-177-0) 178

[to AUTOSAR Release 17-03](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . 178 [D.1.1 Added Traceables in 17-03](#page-177-2) . . . . . . . . . . . . . . . . . . . 178 [D.1.2 Changed Traceables in 17-03](#page-177-3) . . . . . . . . . . . . . . . . . . 178 [D.1.3 Deleted Traceables in 17-03](#page-177-4) . . . . . . . . . . . . . . . . . . 178

[to AUTOSAR Release 17-10](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . 179 [D.2.1 Added Traceables in 17-10](#page-178-1) . . . . . . . . . . . . . . . . . . . 179 [D.2.2 Changed Traceables in 17-10](#page-178-2) . . . . . . . . . . . . . . . . . . 179 [D.2.3 Deleted Traceables in 17-10](#page-178-3) . . . . . . . . . . . . . . . . . . 179

[to AUTOSAR Release 18-03](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . . . 180 [D.3.1 Added Traceables in 18-03](#page-179-1) . . . . . . . . . . . . . . . . . . . 180 [D.3.2 Changed Traceables in 18-03](#page-179-2) . . . . . . . . . . . . . . . . . . 180 [D.3.3 Deleted Traceables in 18-03](#page-179-3) . . . . . . . . . . . . . . . . . . 180

[D.1 Constraint and Specification Item History of this Document According](#page-177-1)

[D.2 Constraint and Specification Item History of this Document According](#page-178-0)

[D.3 Constraint and Specification Item History of this Document According](#page-179-0)

[D.4 Constraint and Specification Item History of this Document According](#page-180-0)

[D.5 Constraint and Specification Item History of this Document According](#page-181-0)

[D.6 Constraint and Specification Item History of this Document According](#page-182-0)

[D.7 Constraint and Specification Item History of this Document According](#page-182-4)

[D.8 Constraint and Specification Item History of this Document According](#page-184-0)

[D.9 Constraint and Specification Item History of this Document According](#page-185-1)

[E Not Applicable Requirements](#page-187-0) 188

8 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[to AUTOSAR Release 18-10](#page-180-0) . . . . . . . . . . . . . . . . . . . . . . . . 181 [D.4.1 Added Traceables in 18-10](#page-180-1) . . . . . . . . . . . . . . . . . . . 181 [D.4.2 Changed Traceables in 18-10](#page-180-2) . . . . . . . . . . . . . . . . . . 181 [D.4.3 Deleted Traceables in 18-10](#page-180-3) . . . . . . . . . . . . . . . . . . 181

[to AUTOSAR Release 19-03](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . 182 [D.5.1 Added Traceables in 19-03](#page-181-1) . . . . . . . . . . . . . . . . . . . 182 [D.5.2 Changed Traceables in 19-03](#page-181-2) . . . . . . . . . . . . . . . . . . 182 [D.5.3 Deleted Traceables in 19-03](#page-181-3) . . . . . . . . . . . . . . . . . . 182

[to AUTOSAR Release R19-11](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . 183 [D.6.1 Added Traceables in R19-11](#page-182-1) . . . . . . . . . . . . . . . . . . 183 [D.6.2 Changed Traceables in R19-11](#page-182-2) . . . . . . . . . . . . . . . . . 183 [D.6.3 Deleted Traceables in R19-11](#page-182-3) . . . . . . . . . . . . . . . . . 183

[to AUTOSAR Release R20-11](#page-182-4) . . . . . . . . . . . . . . . . . . . . . . . 183 [D.7.1 Added Traceables in R20-11](#page-182-5) . . . . . . . . . . . . . . . . . . 183 [D.7.2 Changed Traceables in R20-11](#page-183-0) . . . . . . . . . . . . . . . . . 184 [D.7.3 Deleted Traceables in R20-11](#page-183-1) . . . . . . . . . . . . . . . . . 184

[to AUTOSAR Release R21-11](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . 185 [D.8.1 Added Traceables in R21-11](#page-184-1) . . . . . . . . . . . . . . . . . . 185 [D.8.2 Changed Traceables in R21-11](#page-184-2) . . . . . . . . . . . . . . . . . 185 [D.8.3 Deleted Traceables in R21-11](#page-185-0) . . . . . . . . . . . . . . . . . 186

[to AUTOSAR Release R22-11](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . 186 [D.9.1 Added Traceables in R22-11](#page-185-2) . . . . . . . . . . . . . . . . . . 186 [D.9.2 Changed Traceables in R22-11](#page-185-3) . . . . . . . . . . . . . . . . . 186 [D.9.3 Deleted Traceables in R22-11](#page-186-0) . . . . . . . . . . . . . . . . . 187

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

data is available over boot and ignition cycles.

This document is the software specification of the [Persistency](#page-9-1) [functional](#page-9-2) [cluster](#page-9-2) within the [Adaptive Platform](#page-9-3). The [Persistency](#page-9-1) [functional clus-](#page-9-2)

[Persistency](#page-9-1) offers mechanisms to [Adaptive Applications](#page-9-4) and other [func](#page-9-2)[tional clusters](#page-9-2) to store information in the non-volatile memory of a machine. The

The [Persistency](#page-9-1) will typically be implemented as a library that runs within a [Pro-](#page-165-0)

9 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[ter](#page-9-2) will be referenced as [Persistency](#page-9-1) in the remainder of this document.

[cess](#page-165-0) of an [Adaptive Application](#page-9-4), with the rights of that [Process](#page-165-0).

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

<span id="page-9-18"></span>**Abbreviation / Acronym Description** FS [File Storage](#page-9-5) KVS [Key-Value Storage](#page-9-6) MAC Message Authentication Code

**Terms Description**

[tency](#page-9-1) that are not included in the [\[1,](#page-11-3) AUTOSAR glossary].

[\[1\]](#page-11-3).

The glossary below includes acronyms and abbreviations relevant to the [Persis-](#page-9-1)

<span id="page-9-4"></span>Adaptive Application Refers to the [Adaptive Application](#page-9-4) defined in [\[1\]](#page-11-3).

<span id="page-9-11"></span><span id="page-9-9"></span>Execution Manifest Refers to the [Execution Manifest](#page-9-11) defined in [\[1\]](#page-11-3). File A binary or text [file](#page-9-9) to be stored in a [File Storage](#page-9-5).

<span id="page-9-2"></span>Functional Cluster Refers to the [Functional Cluster](#page-9-2) defined in [\[1\]](#page-11-3).

[-Value Storage](#page-9-6).

<span id="page-9-6"></span>Key-Value Storage A set of [key-value pairs](#page-9-8) that are stored persistently.

of a [Process](#page-165-0).

by one [Process](#page-165-0).

one [Process](#page-165-0).

<span id="page-9-5"></span>[Storage](#page-9-5). File Storage A set of [files](#page-9-9) that are stored persistently.

[Storage](#page-9-5).

<span id="page-9-7"></span><span id="page-9-3"></span>Adaptive Platform Refers to the AUTOSAR [Adaptive Platform](#page-9-3) defined in [\[1\]](#page-11-3). Adaptive Platform Foundation Refers to the [Adaptive Platform Foundation](#page-9-7) defined in

<span id="page-9-10"></span>Element Refers to either a [key-value pair](#page-9-8) of a [Key-Value Storage](#page-9-6)

<span id="page-9-12"></span>File Name The [file name](#page-9-12) uniquely identifies a [file](#page-9-9) within a [File](#page-9-5)

<span id="page-9-17"></span>Integrity [Persistency](#page-9-1) distinguishes data integrity, which is ensured by

<span id="page-9-14"></span>Key The [key](#page-9-14) uniquely identifies a [key-value pair](#page-9-8) within a [Key-](#page-9-6)

<span id="page-9-8"></span>Key-Value Pair A key with an associated value, to be stored in a [Key-Value](#page-9-6)

<span id="page-9-15"></span>Meta Data Additional data about a [storage](#page-10-0). This [meta data](#page-9-15) is distributed

<span id="page-9-1"></span>Persistency The [functional cluster](#page-9-2) described in this document, which

<span id="page-9-19"></span>Physical Storage The actual physical memory on which [persistent data](#page-9-16) is

<span id="page-9-13"></span>Redundancy Redundancy is used by [Persistency](#page-9-1) to ensure the [in-](#page-9-17)

allow to repair corrupted data.

10 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-9-16"></span>[ages](#page-9-5) and [Key-Value Storages](#page-9-6). Persistent Data Data that is stored in the persistent memory that can be accessed

[Storage](#page-9-6) together with the type of the value.

or a [file](#page-9-9) of a [File Storage](#page-9-5). Used in the specification where

the configured [redundancy](#page-9-13), from structural integrity, i.e. the readability of the structure of a [Key-Value Storage](#page-9-6) or [File](#page-9-5)

over the storage location and a central location for all [storages](#page-10-0)

handles [persistent data](#page-9-16) of AUTOSAR [Adaptive Appli](#page-9-4)[cations](#page-9-4) and other [functional clusters](#page-9-2) in [File Stor-](#page-9-5)

[Persistency](#page-9-1) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-165-0)es is not supported as the data is owned exclusively by

stored. This could be a flash device that is accessed directly by [Persistency](#page-9-1), or a file system of the OS that uses an SSD.

[tegrity](#page-9-17) of stored data. It can be configured to use replication of stored data, CRCs, or Hashes. Typically, only replication will

something applies to all kinds of [storage](#page-10-0) [elements](#page-9-10).

**Terms Description**

<span id="page-10-2"></span><span id="page-10-1"></span>Service Interface Refers to the [Service Interface](#page-10-1) defined in [\[1\]](#page-11-3). Software Package Refers to the [Software Package](#page-10-2) defined in [\[1\]](#page-11-3).

[storages](#page-10-0).

ment phase.

[age](#page-9-6).

<span id="page-10-0"></span>Storage Refers to either a [Key-Value Storage](#page-9-6) or a [File Storage](#page-9-5).

<span id="page-10-3"></span>Update Strategy [Persistency](#page-9-1) uses update strategies configured on [element](#page-9-10)

<span id="page-10-4"></span>Value A [value](#page-10-4) of a [key-value pair](#page-9-8) stored in a [Key-Value Stor-](#page-9-6)

11 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

Used in the specification where something applies to all kinds of

and [storage](#page-10-0) level. The actual [update strategy](#page-10-3) of an [el](#page-9-10)[ement](#page-9-10) is derived from [manifest](#page-9-11) parameters for the [element](#page-9-10) and the containing [storage](#page-10-0) defined during design and deploy-

<span id="page-11-0"></span>**3 Related Documentation**

<span id="page-11-4"></span>[2] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-11-8"></span>[6] Specification of Update and Configuration Management AUTOSAR\_SWS\_UpdateAndConfigurationManagement

<span id="page-11-10"></span>[8] General Requirements specific to Adaptive Platform

<span id="page-11-12"></span>[10] Specification of Platform Types for Adaptive Platform

<span id="page-11-13"></span>[11] Specification of Language Binding for modeled AP data types AUTOSAR\_SWS\_LanguageBindingForModeledAPdatatypes

AUTOSAR provides a core specification [\[2\]](#page-11-4) which is also applicable for the [Persis](#page-9-1)[tency](#page-9-1). The chapter "General requirements for all FunctionalClusters" of this specification shall be considered as an additional and required specification for implementation

12 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-11-2"></span>**3.2 Further Applicable Specifications**

<span id="page-11-6"></span>[4] Specification of Execution Management

AUTOSAR\_TR\_Glossary

<span id="page-11-5"></span>[3] Specification of Manifest

<span id="page-11-7"></span>[5] Specification of Cryptography

<span id="page-11-9"></span>[7] Requirements on Persistency AUTOSAR\_RS\_Persistency

AUTOSAR\_RS\_General

of the [Persistency](#page-9-1).

<span id="page-11-11"></span>[9] Explanation of Adaptive Platform Design AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_SWS\_Cryptography

<span id="page-11-3"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-12-0"></span>**4 Constraints and Assumptions**

• Although a [Key-Value Storage](#page-9-6) and [File Storage](#page-9-5) can be configured as write-only, the current API always allows read access. Read access is even possible when a [file](#page-9-9) has been opened with [ara::per::FileStorage::Open-](#page-128-1)

There are several constraints on the [Persistency](#page-9-1) configuration that need to be observed by the tooling which creates/processes this part of the [Execution Manifest](#page-9-11).

Modern embedded controllers use flash memory and similar hardware to store data. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses.

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash driver that takes care of wear leveling, such that a typical implementation of the [Per](#page-9-1)[sistency](#page-9-1) will not have to care about the wear leveling. This use case is therefore not

13 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

In the end, the cell will produce arbitrary values on each read access.

<span id="page-12-1"></span>**4.1 Known Limitations**

[FileWriteOnly](#page-128-1).

<span id="page-12-2"></span>**4.2 Constraints on Configuration**

<span id="page-12-3"></span>**4.3 Direct Access to Storage Hardware**

These constraints are defined in [\[3\]](#page-11-5).

over the whole memory area.

described in any detail in this specification.

<span id="page-13-0"></span>**5 Dependencies to Other Functional Clusters**

creates an implicit dependency on the Execution Management [\[4\]](#page-11-6).

with the Update and Configuration Management [\[6\]](#page-11-8).

The [Persistency](#page-9-1) is (at least partially) compiled as part of an [Executable](#page-151-0) of an [Adaptive Application](#page-9-4), and therefore also executed as part of a [Process](#page-165-0), which

For the implementation of redundancy and security purposes, the [Persistency](#page-9-1) ac-

For the installation, update, and deletion of persisted data, the [Persistency](#page-9-1) interacts

14 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-13-1"></span>**5.1 Protocol Layer Dependencies**

cesses services of the Cryptography [\[5\]](#page-11-7).

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-3"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive

<span id="page-14-4"></span>**[RS\_AP\_00114]** C++ interface shall be

<span id="page-14-2"></span>**[RS\_AP\_00119]** Return values / application errors.

that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Adaptive applications.

compatible with C++14.

Platform shall support source code portability for AUTOSAR

<span id="page-14-5"></span><span id="page-14-1"></span>**[RS\_AP\_00115]** Public namespaces. [\[SWS\\_PER\\_00002\]](#page-31-3) **[RS\_AP\_00116]** Header file name. [\[SWS\\_PER\\_NA\]](#page-187-1)

The following table references the requirements specified in the AUTOSAR RS Persistency [\[7\]](#page-11-9) and the AUTOSAR RS General [\[8\]](#page-11-10), and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means

15 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00107\]](#page-141-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00144\]](#page-112-2) [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00313\]](#page-90-3) [\[SWS\\_PER\\_00314\]](#page-90-4) [\[SWS\\_PER\\_00315\]](#page-90-5) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00325\]](#page-97-3) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00329\]](#page-117-3) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00352\]](#page-87-3) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00416\]](#page-133-3) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0)

[\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00434\]](#page-112-3) [\[SWS\\_PER\\_00438\]](#page-122-3)

[\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00107\]](#page-141-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00144\]](#page-112-2) [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00313\]](#page-90-3) [\[SWS\\_PER\\_00314\]](#page-90-4) [\[SWS\\_PER\\_00315\]](#page-90-5) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00324\]](#page-96-2) [\[SWS\\_PER\\_00325\]](#page-97-3) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00328\]](#page-116-3) [\[SWS\\_PER\\_00329\]](#page-117-3) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00350\]](#page-91-1) [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00352\]](#page-87-3) [\[SWS\\_PER\\_00355\]](#page-88-3) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00373\]](#page-83-2) [\[SWS\\_PER\\_00374\]](#page-84-4) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00415\]](#page-132-2) [\[SWS\\_PER\\_00416\]](#page-133-3) [\[SWS\\_PER\\_00417\]](#page-133-4) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00434\]](#page-112-3) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00459\]](#page-96-3) [\[SWS\\_PER\\_00460\]](#page-116-4) [\[SWS\\_PER\\_00461\]](#page-132-3) [\[SWS\\_PER\\_00462\]](#page-142-4)

[\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_00554\]](#page-99-1)

16 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[RS\_AP\_00120]** Method and Function names. [\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3)

[\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00144\]](#page-112-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00315\]](#page-90-5) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00350\]](#page-91-1) [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00355\]](#page-88-3) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00434\]](#page-112-3) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-89-2) [\[SWS\\_PER\\_00339\]](#page-96-4) [\[SWS\\_PER\\_00340\]](#page-116-5) [\[SWS\\_PER\\_00342\]](#page-132-4) [\[SWS\\_PER\\_00343\]](#page-142-5) [\[SWS\\_PER\\_00354\]](#page-88-4) [\[SWS\\_PER\\_00359\]](#page-82-4) [\[SWS\\_PER\\_00362\]](#page-78-4) [\[SWS\\_PER\\_00411\]](#page-89-3) [\[SWS\\_PER\\_00412\]](#page-89-4) [\[SWS\\_PER\\_00432\]](#page-75-2) [\[SWS\\_PER\\_00435\]](#page-113-2) [\[SWS\\_PER\\_00436\]](#page-113-3)

[\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00432\]](#page-75-2) [\[SWS\\_PER\\_00435\]](#page-113-2) [\[SWS\\_PER\\_00436\]](#page-113-3)

[\[SWS\\_PER\\_00437\]](#page-114-3)

**Requirement Description Satisfied by**

<span id="page-16-0"></span>**[RS\_AP\_00121]** Parameter names. [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1)

<span id="page-16-1"></span>**[RS\_AP\_00122]** Type names. [\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3)

17 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-16-3"></span>**[RS\_AP\_00124]** Variable names. [\[SWS\\_PER\\_NA\]](#page-187-1)

<span id="page-16-2"></span>**[RS\_AP\_00125]** Enumerator and constant names.

[\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-89-2) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00354\]](#page-88-4) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00353\]](#page-32-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00472\]](#page-32-3) [\[SWS\\_PER\\_00473\]](#page-32-4) [\[SWS\\_PER\\_00474\]](#page-32-5) [\[SWS\\_PER\\_00475\]](#page-32-6) [\[SWS\\_PER\\_00476\]](#page-32-7) [\[SWS\\_PER\\_00536\]](#page-32-8) [\[SWS\\_PER\\_00537\]](#page-33-0) [\[SWS\\_PER\\_00538\]](#page-33-1) [\[SWS\\_PER\\_00539\]](#page-33-2) [\[SWS\\_PER\\_00540\]](#page-33-3) [\[SWS\\_PER\\_00541\]](#page-33-4)

**Requirement Description Satisfied by**

<span id="page-17-1"></span>**[RS\_AP\_00127]** Usage of ara::core types. [\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3)

<span id="page-17-0"></span>**[RS\_AP\_00128]** Error reporting. [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1)

[\[SWS\\_PER\\_00542\]](#page-34-0) [\[SWS\\_PER\\_00543\]](#page-34-1) [\[SWS\\_PER\\_00544\]](#page-34-2) [\[SWS\\_PER\\_00545\]](#page-35-1) [\[SWS\\_PER\\_00546\]](#page-36-0) [\[SWS\\_PER\\_00547\]](#page-41-0) [\[SWS\\_PER\\_00548\]](#page-41-1) [\[SWS\\_PER\\_00549\]](#page-69-1) [\[SWS\\_PER\\_00550\]](#page-70-0) [\[SWS\\_PER\\_00551\]](#page-65-0) [\[SWS\\_PER\\_00552\]](#page-65-1) [\[SWS\\_PER\\_00553\]](#page-65-2) [\[SWS\\_PER\\_00554\]](#page-99-1) [\[SWS\\_PER\\_00564\]](#page-33-5)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00417\]](#page-133-4) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00459\]](#page-96-3) [\[SWS\\_PER\\_00460\]](#page-116-4) [\[SWS\\_PER\\_00461\]](#page-132-3) [\[SWS\\_PER\\_00462\]](#page-142-4)

[\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00107\]](#page-141-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

**Requirement Description Satisfied by**

functional clusters shall be

implementation without dynamic

designed to allow

memory allocation.

<span id="page-18-1"></span>**[RS\_AP\_00129]** Public types defined by

<span id="page-18-2"></span>**[RS\_AP\_00130]** AUTOSAR Adaptive Platform

<span id="page-18-0"></span>**[RS\_AP\_00132]** noexcept behavior of API

environment.

functions

shall represent a rich and modern programming

[\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00313\]](#page-90-3) [\[SWS\\_PER\\_00314\]](#page-90-4) [\[SWS\\_PER\\_00315\]](#page-90-5) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00352\]](#page-87-3) [\[SWS\\_PER\\_00355\]](#page-88-3) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00417\]](#page-133-4) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_00417\]](#page-133-4)

[\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00330\]](#page-117-4)

[\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00332\]](#page-100-2)

**Requirement Description Satisfied by**

<span id="page-19-2"></span>**[RS\_AP\_00133]** noexcept behavior of move and

destructors

<span id="page-19-1"></span>**[RS\_AP\_00134]** noexcept behavior of class

swap operations

<span id="page-19-0"></span>**[RS\_AP\_00135]** Avoidance of shared ownership. [\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3)

[\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00355\]](#page-88-3) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00438\]](#page-122-3)

[\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00524\]](#page-67-0)

[\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00433\]](#page-76-1)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00332\]](#page-100-2)

[\[SWS\\_PER\\_CONSTR\\_00006\]](#page-67-1)

<span id="page-20-0"></span>**[RS\_AP\_00136]** Usage of string types. [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1)

21 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**Requirement Description Satisfied by**

<span id="page-20-1"></span>**[RS\_AP\_00137]** Connecting run-time interface with model.

<span id="page-20-3"></span>**[RS\_AP\_00138]** Return type of asynchronous

<span id="page-20-2"></span>**[RS\_AP\_00139]** Return type of synchronous

function calls.

function calls.

[\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00438\]](#page-122-3)

[\[SWS\\_PER\\_00312\]](#page-89-2) [\[SWS\\_PER\\_00339\]](#page-96-4) [\[SWS\\_PER\\_00340\]](#page-116-5) [\[SWS\\_PER\\_00359\]](#page-82-4)

[\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3) [\[SWS\\_PER\\_00432\]](#page-75-2) [\[SWS\\_PER\\_00435\]](#page-113-2)

[\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1)

[\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00324\]](#page-96-2) [\[SWS\\_PER\\_00325\]](#page-97-3) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00328\]](#page-116-3) [\[SWS\\_PER\\_00329\]](#page-117-3) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00373\]](#page-83-2) [\[SWS\\_PER\\_00374\]](#page-84-4) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00415\]](#page-132-2) [\[SWS\\_PER\\_00416\]](#page-133-3)

[\[SWS\\_PER\\_00339\]](#page-96-4) [\[SWS\\_PER\\_00340\]](#page-116-5) [\[SWS\\_PER\\_00342\]](#page-132-4) [\[SWS\\_PER\\_00343\]](#page-142-5) [\[SWS\\_PER\\_00459\]](#page-96-3) [\[SWS\\_PER\\_00460\]](#page-116-4) [\[SWS\\_PER\\_00461\]](#page-132-3) [\[SWS\\_PER\\_00462\]](#page-142-4)

[\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00116\]](#page-108-2)

[\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_00362\]](#page-78-4)

[\[SWS\\_PER\\_00436\]](#page-113-3)

[\[SWS\\_PER\\_00431\]](#page-130-0)

[\[SWS\\_PER\\_00417\]](#page-133-4)

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

**Requirement Description Satisfied by**

<span id="page-21-7"></span>**[RS\_AP\_00141]** Usage of out parameters. [\[SWS\\_PER\\_00044\]](#page-100-1)

<span id="page-21-1"></span>**[RS\_AP\_00140]** Usage of "final specifier" in ara types.

operations.

constructor.

<span id="page-21-2"></span>**[RS\_AP\_00145]** Availability of special member functions.

<span id="page-21-6"></span>**[RS\_AP\_00146]** Classes whose construction

<span id="page-21-9"></span>**[RS\_AP\_00148]** Default arguments are not

framework.

<span id="page-21-5"></span>**[RS\_AP\_00147]** Classes which are created by an

requires interaction by the ARA

InstanceSpecifer shall not be copyable, but at most movable.

allowed in virtual functions.

<span id="page-21-3"></span>**[RS\_AP\_00149]** Guidance on error handling. [\[SWS\\_PER\\_00311\]](#page-86-2)

22 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-21-8"></span>**[RS\_AP\_00142]** Handling of unsuccessful

<span id="page-21-0"></span>**[RS\_AP\_00143]** Use 32-bit integral types by default.

<span id="page-21-4"></span>**[RS\_AP\_00144]** Availability of a named

[\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00370\]](#page-80-3)

[\[SWS\\_PER\\_00107\]](#page-141-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00144\]](#page-112-2) [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00302\]](#page-62-1) [\[SWS\\_PER\\_00303\]](#page-62-2) [\[SWS\\_PER\\_00304\]](#page-63-0) [\[SWS\\_PER\\_00309\]](#page-35-2) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00425\]](#page-36-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00434\]](#page-112-3) [\[SWS\\_PER\\_00494\]](#page-60-1) [\[SWS\\_PER\\_00495\]](#page-61-0) [\[SWS\\_PER\\_00499\]](#page-61-1) [\[SWS\\_PER\\_00501\]](#page-61-2) [\[SWS\\_PER\\_00502\]](#page-61-3) [\[SWS\\_PER\\_00503\]](#page-62-3) [\[SWS\\_PER\\_00534\]](#page-61-4) [\[SWS\\_PER\\_00535\]](#page-62-4)

[\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00324\]](#page-96-2) [\[SWS\\_PER\\_00325\]](#page-97-3) [\[SWS\\_PER\\_00339\]](#page-96-4) [\[SWS\\_PER\\_00359\]](#page-82-4) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00362\]](#page-78-4) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00373\]](#page-83-2) [\[SWS\\_PER\\_00374\]](#page-84-4) [\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2)

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_00372\]](#page-83-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_NA\]](#page-187-1)

**Requirement Description Satisfied by**

intended to be used by AUTOSAR applications and other Functional Clusters.

restrict "this" to lvalues

initialization functions.

storage of persistent data

<span id="page-22-5"></span><span id="page-22-4"></span>**[RS\_AP\_00151]** C++ Core Guidelines. [\[SWS\\_PER\\_NA\]](#page-187-1) **[RS\_AP\_00152]** Faults inside constructor. [\[SWS\\_PER\\_NA\]](#page-187-1)

<span id="page-22-6"></span>**[RS\_AP\_00154]** Internal namespaces. [\[SWS\\_PER\\_NA\]](#page-187-1)

<span id="page-22-3"></span>**[RS\_AP\_00150]** Provide only interfaces that are

<span id="page-22-2"></span>**[RS\_AP\_00153]** Assignment operators should

<span id="page-22-7"></span>**[RS\_AP\_00155]** Avoidance of cluster-specific

<span id="page-22-8"></span>**[RS\_AP\_00156]** Naming conventions for L&T Context ID.

<span id="page-22-0"></span>**[RS\_PER\_00001]** Persistency shall support

<span id="page-22-1"></span>**[RS\_PER\_00002]** Persistency shall support to

instance

retrieve data that has been persistently stored on a platform

[\[SWS\\_PER\\_00459\]](#page-96-3) [\[SWS\\_PER\\_00496\]](#page-61-5) [\[SWS\\_PER\\_00497\]](#page-61-6) [\[SWS\\_PER\\_00498\]](#page-61-7)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3) [\[SWS\\_PER\\_00331\]](#page-60-3) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00496\]](#page-61-5) [\[SWS\\_PER\\_00497\]](#page-61-6) [\[SWS\\_PER\\_00498\]](#page-61-7) [\[SWS\\_PER\\_00499\]](#page-61-1) [\[SWS\\_PER\\_00501\]](#page-61-2) [\[SWS\\_PER\\_00502\]](#page-61-3) [\[SWS\\_PER\\_00504\]](#page-62-5) [\[SWS\\_PER\\_00505\]](#page-62-6) [\[SWS\\_PER\\_00534\]](#page-61-4) [\[SWS\\_PER\\_00535\]](#page-62-4) [\[SWS\\_PER\\_00565\]](#page-62-7)

[\[SWS\\_PER\\_00506\]](#page-60-2)

[\[SWS\\_PER\\_00566\]](#page-62-8)

[\[SWS\\_PER\\_CONSTR\\_00006\]](#page-67-1)

[\[SWS\\_PER\\_00107\]](#page-141-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00144\]](#page-112-2) [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00328\]](#page-116-3) [\[SWS\\_PER\\_00329\]](#page-117-3) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00340\]](#page-116-5) [\[SWS\\_PER\\_00342\]](#page-132-4) [\[SWS\\_PER\\_00343\]](#page-142-5) [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00415\]](#page-132-2) [\[SWS\\_PER\\_00416\]](#page-133-3) [\[SWS\\_PER\\_00417\]](#page-133-4) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0)

**Requirement Description Satisfied by**

identification of data using a

unique identifier

<span id="page-23-1"></span>**[RS\_PER\_00004]** Persistency shall support access

to file-like structures

24 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-23-0"></span>**[RS\_PER\_00003]** Persistency shall support

[\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00434\]](#page-112-3) [\[SWS\\_PER\\_00435\]](#page-113-2) [\[SWS\\_PER\\_00436\]](#page-113-3) [\[SWS\\_PER\\_00437\]](#page-114-3) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00440\]](#page-70-1) [\[SWS\\_PER\\_00441\]](#page-114-4) [\[SWS\\_PER\\_00442\]](#page-114-5) [\[SWS\\_PER\\_00443\]](#page-115-3) [\[SWS\\_PER\\_00444\]](#page-115-4) [\[SWS\\_PER\\_00445\]](#page-115-5) [\[SWS\\_PER\\_00457\]](#page-66-0) [\[SWS\\_PER\\_00458\]](#page-70-2) [\[SWS\\_PER\\_00460\]](#page-116-4) [\[SWS\\_PER\\_00461\]](#page-132-3) [\[SWS\\_PER\\_00462\]](#page-142-4) [\[SWS\\_PER\\_00507\]](#page-64-1) [\[SWS\\_PER\\_00508\]](#page-64-2) [\[SWS\\_PER\\_00509\]](#page-64-3) [\[SWS\\_PER\\_00510\]](#page-64-4) [\[SWS\\_PER\\_00511\]](#page-64-5) [\[SWS\\_PER\\_00512\]](#page-65-3) [\[SWS\\_PER\\_00513\]](#page-65-4) [\[SWS\\_PER\\_00514\]](#page-66-1) [\[SWS\\_PER\\_00515\]](#page-66-2) [\[SWS\\_PER\\_00516\]](#page-66-3) [\[SWS\\_PER\\_00517\]](#page-66-4) [\[SWS\\_PER\\_00518\]](#page-66-5) [\[SWS\\_PER\\_00519\]](#page-66-6) [\[SWS\\_PER\\_00520\]](#page-67-2) [\[SWS\\_PER\\_00521\]](#page-67-3) [\[SWS\\_PER\\_00522\]](#page-67-4) [\[SWS\\_PER\\_00523\]](#page-67-5) [\[SWS\\_PER\\_00524\]](#page-67-0) [\[SWS\\_PER\\_00525\]](#page-67-6) [\[SWS\\_PER\\_00526\]](#page-68-0) [\[SWS\\_PER\\_00527\]](#page-68-1) [\[SWS\\_PER\\_00528\]](#page-68-2) [\[SWS\\_PER\\_00529\]](#page-68-3) [\[SWS\\_PER\\_00530\]](#page-68-4) [\[SWS\\_PER\\_00531\]](#page-68-5) [\[SWS\\_PER\\_00532\]](#page-69-2) [\[SWS\\_PER\\_00533\]](#page-69-3)

[\[SWS\\_PER\\_00557\]](#page-68-6)

[\[SWS\\_PER\\_00563\]](#page-53-2)

[\[SWS\\_PER\\_CONSTR\\_00006\]](#page-67-1)

[\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2) [\[SWS\\_PER\\_00449\]](#page-38-0) [\[SWS\\_PER\\_00450\]](#page-38-1) [\[SWS\\_PER\\_00451\]](#page-38-2) [\[SWS\\_PER\\_00464\]](#page-37-3) [\[SWS\\_PER\\_00465\]](#page-37-4) [\[SWS\\_PER\\_00466\]](#page-38-3) [\[SWS\\_PER\\_00467\]](#page-38-4) [\[SWS\\_PER\\_00468\]](#page-38-5) [\[SWS\\_PER\\_00559\]](#page-50-2) [\[SWS\\_PER\\_00562\]](#page-53-1)

[\[SWS\\_PER\\_00221\]](#page-40-1) [\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00432\]](#page-75-2) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00439\]](#page-45-1) [\[SWS\\_PER\\_00447\]](#page-45-2) [\[SWS\\_PER\\_00448\]](#page-45-3) [\[SWS\\_PER\\_00480\]](#page-42-0) [\[SWS\\_PER\\_00481\]](#page-42-1) [\[SWS\\_PER\\_00482\]](#page-42-2) [\[SWS\\_PER\\_00483\]](#page-43-0) [\[SWS\\_PER\\_00484\]](#page-43-1) [\[SWS\\_PER\\_00485\]](#page-43-2) [\[SWS\\_PER\\_00486\]](#page-43-3) [\[SWS\\_PER\\_00487\]](#page-43-4) [\[SWS\\_PER\\_00488\]](#page-44-2) [\[SWS\\_PER\\_00489\]](#page-44-3) [\[SWS\\_PER\\_00490\]](#page-44-4) [\[SWS\\_PER\\_00555\]](#page-45-4) [\[SWS\\_PER\\_00558\]](#page-50-3) [\[SWS\\_PER\\_00560\]](#page-53-3) [\[SWS\\_PER\\_00561\]](#page-53-4)

**Requirement Description Satisfied by**

<span id="page-24-0"></span>**[RS\_PER\_00005]** Persistency shall support

<span id="page-24-1"></span>**[RS\_PER\_00008]** Persistency shall support

encryption/decryption of

detection of data corruption in

25 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

persistent data

persistent memory

[\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00439\]](#page-45-1) [\[SWS\\_PER\\_00447\]](#page-45-2) [\[SWS\\_PER\\_00448\]](#page-45-3) [\[SWS\\_PER\\_00452\]](#page-40-3) [\[SWS\\_PER\\_00453\]](#page-41-2) [\[SWS\\_PER\\_00454\]](#page-41-3) [\[SWS\\_PER\\_00455\]](#page-41-4) [\[SWS\\_PER\\_00456\]](#page-41-5) [\[SWS\\_PER\\_00477\]](#page-41-6) [\[SWS\\_PER\\_00478\]](#page-42-3) [\[SWS\\_PER\\_00479\]](#page-42-4) [\[SWS\\_PER\\_00555\]](#page-45-4)

[\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2) [\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00252\]](#page-50-4) [\[SWS\\_PER\\_00253\]](#page-51-1) [\[SWS\\_PER\\_00254\]](#page-51-2) [\[SWS\\_PER\\_00265\]](#page-51-3) [\[SWS\\_PER\\_00266\]](#page-52-1) [\[SWS\\_PER\\_00267\]](#page-52-2) [\[SWS\\_PER\\_00275\]](#page-54-0) [\[SWS\\_PER\\_00277\]](#page-54-1) [\[SWS\\_PER\\_00281\]](#page-55-1) [\[SWS\\_PER\\_00283\]](#page-56-3) [\[SWS\\_PER\\_00304\]](#page-63-0) [\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00320\]](#page-58-1) [\[SWS\\_PER\\_00321\]](#page-58-2) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00378\]](#page-48-0) [\[SWS\\_PER\\_00379\]](#page-48-1) [\[SWS\\_PER\\_00380\]](#page-49-1) [\[SWS\\_PER\\_00382\]](#page-50-5) [\[SWS\\_PER\\_00383\]](#page-50-6) [\[SWS\\_PER\\_00384\]](#page-51-4) [\[SWS\\_PER\\_00385\]](#page-51-5) [\[SWS\\_PER\\_00386\]](#page-52-3) [\[SWS\\_PER\\_00387\]](#page-52-4) [\[SWS\\_PER\\_00388\]](#page-53-5) [\[SWS\\_PER\\_00389\]](#page-53-6) [\[SWS\\_PER\\_00390\]](#page-54-2) [\[SWS\\_PER\\_00391\]](#page-54-3) [\[SWS\\_PER\\_00392\]](#page-55-2) [\[SWS\\_PER\\_00393\]](#page-55-3) [\[SWS\\_PER\\_00394\]](#page-55-4) [\[SWS\\_PER\\_00395\]](#page-55-5) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00439\]](#page-45-1) [\[SWS\\_PER\\_00447\]](#page-45-2) [\[SWS\\_PER\\_00448\]](#page-45-3) [\[SWS\\_PER\\_00449\]](#page-38-0) [\[SWS\\_PER\\_00450\]](#page-38-1) [\[SWS\\_PER\\_00451\]](#page-38-2) [\[SWS\\_PER\\_00463\]](#page-47-1) [\[SWS\\_PER\\_00464\]](#page-37-3) [\[SWS\\_PER\\_00465\]](#page-37-4) [\[SWS\\_PER\\_00466\]](#page-38-3) [\[SWS\\_PER\\_00467\]](#page-38-4) [\[SWS\\_PER\\_00468\]](#page-38-5) [\[SWS\\_PER\\_00469\]](#page-47-2) [\[SWS\\_PER\\_00470\]](#page-47-3)

**Requirement Description Satisfied by**

recovery mechanisms if persistent data was corrupted

shall be configurable

26 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-25-1"></span>**[RS\_PER\_00009]** Persistency shall support data

<span id="page-25-0"></span>**[RS\_PER\_00010]** The layout of persistent data

[\[SWS\\_PER\\_00471\]](#page-47-4) [\[SWS\\_PER\\_00555\]](#page-45-4) [\[SWS\\_PER\\_00556\]](#page-50-7) [\[SWS\\_PER\\_00558\]](#page-50-3) [\[SWS\\_PER\\_00559\]](#page-50-2) [\[SWS\\_PER\\_00560\]](#page-53-3) [\[SWS\\_PER\\_00561\]](#page-53-4) [\[SWS\\_PER\\_00562\]](#page-53-1)

[\[SWS\\_PER\\_00320\]](#page-58-1) [\[SWS\\_PER\\_00321\]](#page-58-2) [\[SWS\\_PER\\_00491\]](#page-58-3) [\[SWS\\_PER\\_00492\]](#page-58-4)

[\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00252\]](#page-50-4) [\[SWS\\_PER\\_00253\]](#page-51-1) [\[SWS\\_PER\\_00254\]](#page-51-2) [\[SWS\\_PER\\_00265\]](#page-51-3) [\[SWS\\_PER\\_00266\]](#page-52-1) [\[SWS\\_PER\\_00267\]](#page-52-2) [\[SWS\\_PER\\_00379\]](#page-48-1) [\[SWS\\_PER\\_00380\]](#page-49-1) [\[SWS\\_PER\\_00382\]](#page-50-5) [\[SWS\\_PER\\_00383\]](#page-50-6) [\[SWS\\_PER\\_00384\]](#page-51-4) [\[SWS\\_PER\\_00385\]](#page-51-5) [\[SWS\\_PER\\_00463\]](#page-47-1) [\[SWS\\_PER\\_00469\]](#page-47-2) [\[SWS\\_PER\\_00470\]](#page-47-3) [\[SWS\\_PER\\_00471\]](#page-47-4) [\[SWS\\_PER\\_00556\]](#page-50-7) [\[SWS\\_PER\\_00558\]](#page-50-3) [\[SWS\\_PER\\_00559\]](#page-50-2)

[\[SWS\\_PER\\_00563\]](#page-53-2)

[\[SWS\\_PER\\_00493\]](#page-69-4)

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-48-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-48-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-51-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-52-5) [\[SWS\\_PER\\_CONSTR\\_00005\]](#page-55-6)

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-48-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-48-3) [\[SWS\\_PER\\_CONSTR\\_00003\]](#page-51-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-52-5)

[\[SWS\\_PER\\_CONSTR\\_00005\]](#page-55-6)

[\[SWS\\_PER\\_00554\]](#page-99-1)

[\[SWS\\_PER\\_00410\]](#page-31-6)

[\[SWS\\_PER\\_00378\]](#page-48-0) [\[SWS\\_PER\\_00396\]](#page-56-4) [\[SWS\\_PER\\_00463\]](#page-47-1) [\[SWS\\_PER\\_00469\]](#page-47-2) [\[SWS\\_PER\\_00470\]](#page-47-3) [\[SWS\\_PER\\_00471\]](#page-47-4)

[\[SWS\\_PER\\_00446\]](#page-56-5) [\[SWS\\_PER\\_00463\]](#page-47-1) [\[SWS\\_PER\\_00470\]](#page-47-3) [\[SWS\\_PER\\_00471\]](#page-47-4)

[\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00424\]](#page-139-3)

[\[SWS\\_PER\\_00408\]](#page-31-4) [\[SWS\\_PER\\_00409\]](#page-31-5)

[\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00275\]](#page-54-0) [\[SWS\\_PER\\_00277\]](#page-54-1) [\[SWS\\_PER\\_00281\]](#page-55-1) [\[SWS\\_PER\\_00283\]](#page-56-3) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00378\]](#page-48-0) [\[SWS\\_PER\\_00379\]](#page-48-1) [\[SWS\\_PER\\_00380\]](#page-49-1) [\[SWS\\_PER\\_00386\]](#page-52-3) [\[SWS\\_PER\\_00387\]](#page-52-4) [\[SWS\\_PER\\_00388\]](#page-53-5) [\[SWS\\_PER\\_00389\]](#page-53-6) [\[SWS\\_PER\\_00390\]](#page-54-2) [\[SWS\\_PER\\_00391\]](#page-54-3) [\[SWS\\_PER\\_00392\]](#page-55-2) [\[SWS\\_PER\\_00393\]](#page-55-3) [\[SWS\\_PER\\_00394\]](#page-55-4) [\[SWS\\_PER\\_00395\]](#page-55-5) [\[SWS\\_PER\\_00463\]](#page-47-1) [\[SWS\\_PER\\_00469\]](#page-47-2) [\[SWS\\_PER\\_00470\]](#page-47-3) [\[SWS\\_PER\\_00471\]](#page-47-4) [\[SWS\\_PER\\_00560\]](#page-53-3) [\[SWS\\_PER\\_00561\]](#page-53-4) [\[SWS\\_PER\\_00562\]](#page-53-1) [\[SWS\\_PER\\_00563\]](#page-53-2)

**Requirement Description Satisfied by**

ensure and limit the amount of storage used by persisted data

installation of persistent data

<span id="page-26-5"></span>**[RS\_PER\_00011]** Persistency shall be able to

<span id="page-26-1"></span>**[RS\_PER\_00012]** Persistency shall support

<span id="page-26-2"></span>**[RS\_PER\_00013]** Persistency shall support update

<span id="page-26-3"></span>**[RS\_PER\_00014]** Persistency shall support

<span id="page-26-4"></span>**[RS\_PER\_00016]** Persistency shall support

<span id="page-26-6"></span>**[RS\_PER\_00017]** Persistency shall be able to

of persistent data

roll-back of persistent data

finalization of an update of

initialization and shutdown

<span id="page-26-7"></span>**[RS\_PER\_NA]** [\[SWS\\_PER\\_NA\]](#page-187-1)

27 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

report the amount of currently

persistent data

used storage

<span id="page-26-0"></span>**[RS\_PER\_00018]** Persistency shall support central

<span id="page-27-0"></span>**7 Functional Specification**

directory of a file system).

<span id="page-27-1"></span>**7.1 The Architecture of Persistency**

The [Persistency](#page-9-1) offers two different mechanisms to access persistent memory: [Key-Value Storages](#page-9-6) offer access to a set of [keys](#page-9-14) with associated [values](#page-10-4) (similar to a database), while [File Storages](#page-9-5) offer access to a set of [files](#page-9-9) (similar to a

The typical usage of the [Persistency](#page-9-1) within an [Adaptive Application](#page-9-4) is depicted in [Figure](#page-27-3) [7.1.](#page-27-3) As shown there, an [Adaptive Application](#page-9-4) can use a combination of multiple [Key-Value Storages](#page-9-6) and multiple [File Storages](#page-9-5). Of course,

> «process» Adaptive Application

«subsystem,entity» Persistency

> «entity» File Storage D

> «entity» File Storage C

+ File\_D1 + File\_D2 + File\_Dn

<span id="page-27-3"></span>**Figure 7.1: Typical usage of [Persistency](#page-9-1) within an [Adaptive Application](#page-9-4)**

[Persistency](#page-9-1) can also be used directly by other [Functional Clusters](#page-9-2) without involvement of the [application](#page-9-4). The library part of these [Functional Clusters](#page-9-2) will use dedicated deployment information of [Persistency](#page-9-1), while Daemons of [Func-](#page-9-2)

The [Persistency](#page-9-1) usage of an [Adaptive Application](#page-9-4) is modeled in the [Exe](#page-9-11)[cution Manifest](#page-9-11) (furtheron simply referred to as the "[manifest](#page-9-11)") as part of the

28 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[tional Clusters](#page-9-2) can be modeled similarly to [Adaptive Applications](#page-9-4).

+ File\_C1 + File\_C2 + File\_Cn

the same applies to other [functional clusters](#page-9-2) using [Persistency](#page-9-1).

«entity» Key-Value Storage A + Key\_A1 = Value\_A1 + Key\_A2 = Value\_A2 + Key\_An = Value\_An

«entity» Key-Value Storage B + Key\_B1 = Value\_B1 + Key\_B2 = Value\_B2 + Key\_Bn = Value\_Bn

<span id="page-27-2"></span>**7.1.1 Persistency in the Manifest**

[AdaptiveApplicationSwComponentType](#page-148-1)s of an [Executable](#page-151-0). The model has two principal parts: The application design information, aggregated by the [Persis](#page-161-0)[tencyKeyValueStorageInterface](#page-161-0) and the [PersistencyFileStorageInter](#page-159-0)[face](#page-159-0), and the deployment information, aggregated by the [PersistencyKeyVal](#page-161-1)[ueStorage](#page-161-1) and the [PersistencyFileStorage](#page-159-1). The latter is also used when the

The API specification holds the classes [ara::per::KeyValueStorage](#page-96-5) and [ara:-](#page-116-6) [:per::FileStorage](#page-116-6) for access to a [Key-Value Storage](#page-9-6) or a [File Storage](#page-9-5), respectively. The global functions of these classes receive either the identifier (the fully qualified [shortName](#page-167-0) path) of a [PortPrototype](#page-165-1) typed by a [PersistencyInter](#page-159-2)[face](#page-159-2), or the [shortName](#page-167-0) path of a [FunctionalClusterInteractsWithPersis](#page-152-0)[tencyDeploymentMapping](#page-152-0). Both are then used as an ara::core::Instance-Specifier input parameter (see [subsection](#page-92-1) [8.2.1](#page-92-1) and [subsection](#page-108-1) [8.3.1\)](#page-108-1). Depending on the nature of the [PortPrototype](#page-165-1) or on the value of [FunctionalCluster-](#page-152-0)[InteractsWithPersistencyDeploymentMapping](#page-152-0).[persistencyAccess](#page-152-1), the

**Read Only** if the [PortPrototype](#page-165-1) is instantiated as [RPortPrototype](#page-166-0) or [Func](#page-152-0)[tionalClusterInteractsWithPersistencyDeploymentMapping](#page-152-0)[.](#page-152-1)

**Read/Write** if the [PortPrototype](#page-165-1) is instantiated as [PRPortPrototype](#page-155-0) or

**Write Only** if the [PortPrototype](#page-165-1) is instantiated as [PPortPrototype](#page-154-0) or [Func](#page-152-0)[tionalClusterInteractsWithPersistencyDeploymentMapping](#page-152-0)[.](#page-152-1)

In case of application access to Persistency, the [manifest](#page-9-11) contains separate deployment data for each [Process](#page-165-0) that references the [Executable](#page-151-0). The [Process](#page-165-0) is bound to the deployment data by specialization of the class [PersistencyPort-](#page-161-2)[PrototypeToDeploymentMapping](#page-161-2), which refers to a [PortPrototype](#page-165-1) typed by a

For simplification reasons, the information that applies to both the [Key-Value Stor](#page-9-6)[ages](#page-9-6) and the [File Storages](#page-9-5) is collected in base classes in the [manifest](#page-9-11), namely in [PersistencyInterface](#page-159-2) for [PersistencyKeyValueStorageInterface](#page-161-0) and [PersistencyFileStorageInterface](#page-159-0), and in [PersistencyDeployment](#page-156-0) for

Likewise, the common information about [key-value pairs](#page-9-8) and [files](#page-9-9) is collected in [PersistencyInterfaceElement](#page-160-0) for [PersistencyDataElement](#page-155-1) and [Per](#page-158-0)[sistencyFileElement](#page-158-0), and in [PersistencyDeploymentElement](#page-156-1) for [Persis-](#page-160-1)

29 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[PersistencyInterface](#page-159-2), a [PersistencyDeployment](#page-156-0), and the [Process](#page-165-0).

[PersistencyKeyValueStorage](#page-161-1) and [PersistencyFileStorage](#page-159-1).

[FunctionalClusterInteractsWithPersistencyDeploymentMapping](#page-152-0)[.](#page-152-1)

[Persistency](#page-9-1) is accessed directly by another [Functional Cluster](#page-9-2).

[Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) will be accessible as:

[persistencyAccess](#page-152-1) is [read](#page-152-2), or

[persistencyAccess](#page-152-1) is [write](#page-152-4).

**Usage of base classes in the manifest**

[tencyKeyValuePair](#page-160-1) and [PersistencyFile](#page-158-1).

[persistencyAccess](#page-152-1) is [readWrite](#page-152-3), or

And the link between application design and deployment information, represented by [PersistencyPortPrototypeToDeploymentMapping](#page-161-2), is specialized as [Persis](#page-162-0)[tencyPortPrototypeToKeyValueStorageMapping](#page-162-0) and [PersistencyPort-](#page-162-1)

Every [Key-Value Storage](#page-9-6) is either represented by a [PortPrototype](#page-165-1) typed by a [PersistencyKeyValueStorageInterface](#page-161-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-148-1), or by a [FunctionalClus](#page-152-0)[terInteractsWithPersistencyDeploymentMapping](#page-152-0), and in both cases by a [PersistencyKeyValueStorage](#page-161-1) containing deployment information. Every [Key-](#page-9-6) [-Value Storage](#page-9-6) can hold multiple [key-value pairs](#page-9-8). [Key-value pairs](#page-9-8) can be added and removed at run-time by the [Adaptive Application](#page-9-4) or [Functional](#page-9-2) [Cluster](#page-9-2) using the [Persistency](#page-9-1) API (see [subsubsection](#page-101-0) [8.2.5.8](#page-101-0) and [subsubsection](#page-102-0)

A [Key-Value Storage](#page-9-6) with predefined [key-value pairs](#page-9-8) can be deployed with default data during installation or update of an [Adaptive Application](#page-9-4) or [Func](#page-9-2)[tional Cluster](#page-9-2). This operation is (indirectly) triggered by the Update and Configuration Management [\[6\]](#page-11-8) during installation or update using the deployment information and data provided by the [software package](#page-10-2) of the [Adaptive Appli-](#page-9-4)

The link between application design and deployment information of a [Key-](#page-9-6) [-Value Storage](#page-9-6) is represented by [PersistencyPortPrototypeToKeyVal](#page-162-0)[ueStorageMapping](#page-162-0), which refers to a [PortPrototype](#page-165-1) typed by a [Persis](#page-161-0)[tencyKeyValueStorageInterface](#page-161-0), the corresponding [PersistencyKeyVal-](#page-161-1)

Every [File Storage](#page-9-5) is represented by a [PortPrototype](#page-165-1) typed by a [Per](#page-159-0)[sistencyFileStorageInterface](#page-159-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-148-1), or by a [FunctionalClusterInter](#page-152-0)[actsWithPersistencyDeploymentMapping](#page-152-0), and in both cases by a [Persis](#page-159-1)[tencyFileStorage](#page-159-1) containing deployment information. Every [File Storage](#page-9-5) can hold multiple [files](#page-9-9) as described in [\[3\]](#page-11-5). Similar to the [key-value pairs](#page-9-8) mentioned above, [files](#page-9-9) can be created and deleted at run-time by the [Adaptive Applica](#page-9-4)[tion](#page-9-4) or [Functional Cluster](#page-9-2) using the [Persistency](#page-9-1) API (see [subsubsection](#page-123-0)

A [File Storage](#page-9-5) with predefined [files](#page-9-9) with initial content can be deployed during installation or update. This operation is also (indirectly) triggered by the Update and Configuration Management [\[6\]](#page-11-8). All needed deployment information

30 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[PrototypeToFileStorageMapping](#page-162-1).

[8.2.5.9\)](#page-102-0).

[ueStorage](#page-161-1), and a [Process](#page-165-0).

<span id="page-29-1"></span>**7.1.3 File Storages in the Manifest**

<span id="page-29-0"></span>**7.1.2 Key-Value Storages in the Manifest**

[cation](#page-9-4) or [Functional Cluster](#page-9-2). See [subsection](#page-47-0) [7.2.6.](#page-47-0)

[8.3.11.11,](#page-123-0) [subsubsection](#page-128-0) [8.3.11.13,](#page-128-0) and [subsubsection](#page-118-1) [8.3.11.5\)](#page-118-1).

and [files](#page-9-9) come with the [software package](#page-10-2) of the [Adaptive Application](#page-9-4) or

The link between application design and deployment information of a [File Storage](#page-9-5) is represented by [PersistencyPortPrototypeToFileStorageMapping](#page-162-1), which refers to a [PortPrototype](#page-165-1) typed by a [PersistencyFileStorageInterface](#page-159-0), the

31 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[Functional Cluster](#page-9-2). See [subsection](#page-47-0) [7.2.6.](#page-47-0)

corresponding [PersistencyFileStorage](#page-159-1), and a [Process](#page-165-0).

<span id="page-31-0"></span>**7.2 General Features of Persistency**

the C++ namespace ara::per.c*[\(RS\\_AP\\_00115\)](#page-14-1)*

<span id="page-31-2"></span>**7.2.1.1 Initialization and Shutdown of Persistency**

(i.e. the [Adaptive Platform Foundation](#page-9-7)).

<span id="page-31-1"></span>**7.2.1 Functional Cluster Lifecycle**

tures shall be freed.c*[\(RS\\_PER\\_00018\)](#page-26-0)*

tialize was called.c*[\(RS\\_PER\\_00018\)](#page-26-0)*

*[PER\\_00018\)](#page-26-0)*

such eventualities.

<span id="page-31-3"></span>**[SWS\_PER\_00002]** dAll specified classes within the [Persistency](#page-9-1) shall reside within

Using ara::core::Initialize and ara::core::Deinitialize, the application can start and shut down all [functional clusters](#page-9-2) with direct ARA interfaces

<span id="page-31-4"></span>**[SWS\_PER\_00408]** dWhen ara::core::Initialize is called, the [Persistency](#page-9-1) shall read in the [manifest](#page-9-11) information and prepare the access structures to all [Key-](#page-9-6) [-Value Storages](#page-9-6) and [File Storages](#page-9-5) that are defined in the [manifest](#page-9-11).c*[\(RS\\_-](#page-26-0)*

<span id="page-31-5"></span>**[SWS\_PER\_00409]** dWhen ara::core::Deinitialize is called, the [Persis](#page-9-1)[tency](#page-9-1) shall implicitly ensure that all open [files](#page-9-9) of all [File Storages](#page-9-5) are persisted as though [ara::per::ReadWriteAccessor::SyncToFile](#page-142-6) was called and closed as though the [ara::per::UniqueHandle](#page-82-5)s were destructed, and that not persisted [values](#page-10-4) in all [Key-Value Storages](#page-9-6) are dropped as though [ara::per::KeyVal](#page-106-4)[ueStorage::DiscardPendingChanges](#page-106-4) was called. Afterwards, all access struc-

The [application](#page-9-4) is expected not to call any API of [Persistency](#page-9-1) (directly or indirectly through other [functional clusters](#page-9-2)) before ara::core::Initialize or after ara::core::Deinitialize, but [Persistency](#page-9-1) needs to protect itself against

<span id="page-31-6"></span>**[SWS\_PER\_00410]**{DRAFT} dAll functions of [Persistency](#page-9-1) and all methods of its classes shall call ara::core::Abort when they are called after static initialization but before ara::core::Initialize was called or after ara::core::Deini-

Error handling in [Persistency](#page-9-1) is aligned with the guidelines described in [\[2\]](#page-11-4). To this end, the [Persistency](#page-9-1) has to implement a set of standard classes and APIs, which

<span id="page-32-3"></span>**[SWS\_PER\_00472]** d[Persistency](#page-9-1) shall use the error codes defined in [ara::per:-](#page-86-3) [:PerErrc](#page-86-3) to report problems to the calling [application](#page-9-4) via ara::core::Result. Vendors of [Persistency](#page-9-1) may add their own errors to [ara::per::PerErrc](#page-86-3), using

[ara::per::PerErrc](#page-86-3) belongs to the [ara::per::PerErrorDomain](#page-89-5), which can be

<span id="page-32-4"></span>**[SWS\_PER\_00473]** d[ara::per::GetPerDomain](#page-87-4) shall return the global [ara::-](#page-89-5)

To create its own [Persistency](#page-9-1) error codes, the [application](#page-9-4) may use [ara::-](#page-87-5)

<span id="page-32-5"></span>**[SWS\_PER\_00474]** d[ara::per::MakeErrorCode](#page-87-5) shall return an ara::core::- ErrorCode when called with an error code from [ara::per::PerErrc](#page-86-3).c*[\(RS\\_AP\\_-](#page-17-0)*

<span id="page-32-2"></span>**[SWS\_PER\_00353]** d[ara::per::PerErrorDomain::Name](#page-90-6) shall return the NUL-

<span id="page-32-6"></span>**[SWS\_PER\_00475]** d[ara::per::PerErrorDomain::Message](#page-90-7) shall return the error message associated with the passed ara::core::ErrorCode.c*[\(RS\\_AP\\_00128\)](#page-17-0)*

The whole [Persistency](#page-9-1) API has been designed to be exception-less. If an [ap](#page-9-4)[plication](#page-9-4) prefers to use exceptions, it may use [ara::per::PerErrorDomain:-](#page-91-2) [:ThrowAsException](#page-91-2), or simply ara::core::ErrorCode::ThrowAsException.

<span id="page-32-7"></span>**[SWS\_PER\_00476]** d[ara::per::PerErrorDomain::ThrowAsException](#page-91-2) shall throw an [ara::per::PerException](#page-88-5) that is created from the passed error code.c

<span id="page-32-8"></span>**[SWS\_PER\_00536]** dWhen a function or method of [Persistency](#page-9-1) encounters a problem with the hardware or the underlaying operating system services during the access to a [storage](#page-10-0) or an [element](#page-9-10) of a [storage](#page-10-0), [Persistency](#page-9-1) shall return the error

When [kPhysicalStorageFailure](#page-86-4) occurs, the [application](#page-9-4) cannot access the affected [storage](#page-10-0) any more. Depending on the system, a reboot might restore the

33 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-32-0"></span>**7.2.2 Error Handling**

are described in this section.

[per::MakeErrorCode](#page-87-5).

*[00128\)](#page-17-0)*

*[\(RS\\_AP\\_00128\)](#page-17-0)*

access.

codes above 255.c*[\(RS\\_AP\\_00128\)](#page-17-0)*

used by an [application](#page-9-4) to classify returned errors.

[per::PerErrorDomain](#page-89-5) object.c*[\(RS\\_AP\\_00128\)](#page-17-0)*

terminated string "Per".c*[\(RS\\_AP\\_00128\)](#page-17-0)*

<span id="page-32-1"></span>**7.2.2.1 Handling of General Errors**

[kPhysicalStorageFailure](#page-86-4).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

<span id="page-33-0"></span>**[SWS\_PER\_00537]** dWhen a method of [Persistency](#page-9-1) would modify the underlying [storage](#page-10-0), but the [storage](#page-10-0) is configured as read-only (the [PortPrototype](#page-165-1) that is typed by the corresponding [PersistencyInterface](#page-159-2) is instantiated as [RPortPro](#page-166-0)[totype](#page-166-0)), [Persistency](#page-9-1) shall return the error [kIllegalWriteAccess](#page-86-5).c*[\(RS\\_AP\\_-](#page-17-0)*

<span id="page-33-1"></span>**[SWS\_PER\_00538]** dWhen a function of [Persistency](#page-9-1) is called with an ara:: core::InstanceSpecifier that is not available in the [manifest](#page-9-11), [Persistency](#page-9-1)

The two previous errors ([kIllegalWriteAccess](#page-86-5) and [kStorageNotFound](#page-86-6)) occur when the configuration does not match the implemented access to a [storage](#page-10-0). An [application](#page-9-4) might be implemented to be aware of this possibility and react accordingly to the error by avoiding (write) accesses to the [storage](#page-10-0). If the [application](#page-9-4) depends on (write) access to the [storage](#page-10-0), these errors would hint at an incorrect

<span id="page-33-2"></span>**[SWS\_PER\_00539]** dWhen a function or method of [Persistency](#page-9-1) detects a fundamental problem in the structure of the [storage](#page-10-0) that prevents accessing the [storage](#page-10-0),

The [application](#page-9-4) can restore a corrupted [storage](#page-10-0) by calling [ara::per::Re](#page-93-2)[coverKeyValueStorage](#page-93-2), [ara::per::ResetKeyValueStorage](#page-94-2), [ara::per::-](#page-109-2) [RecoverAllFiles](#page-109-2), or [ara::per::ResetAllFiles](#page-110-2). When the [kIntegrityCor](#page-86-7)[rupted](#page-86-7) is reported for an [element](#page-9-10) of a [storage](#page-10-0), [integrity](#page-9-17) can be restored by calling [ara::per::KeyValueStorage::RecoverKey](#page-103-2), [ara::per::KeyVal](#page-104-2)[ueStorage::ResetKey](#page-104-2), [ara::per::FileStorage::RecoverFile](#page-120-2), or [ara::-](#page-121-2)

When [Persistency](#page-9-1) detects insufficient or broken redundancy, it will report [kVali-](#page-86-8)

<span id="page-33-3"></span>**[SWS\_PER\_00540]** dWhen encryption or decryption of [persistent data](#page-9-16) fails within a function or method of [Persistency](#page-9-1), [Persistency](#page-9-1) shall return the error

<span id="page-33-5"></span>**[SWS\_PER\_00564]** dWhen the calculation or verification of the [MAC](#page-9-18) of [persistent](#page-9-16) [data](#page-9-16) fails within a function or method of [Persistency](#page-9-1), [Persistency](#page-9-1) shall return

The two previous errors can occur when the configured cryptographic keys or algorithms are not available at run time, or when the [storage](#page-10-0) or the [element](#page-9-10) of a [stor](#page-10-0)[age](#page-10-0) is corrupted. The latter case could be detected or even avoided by configuring

<span id="page-33-4"></span>**[SWS\_PER\_00541]** dWhen a method of [Persistency](#page-9-1) tries to read data from a [file](#page-9-9), but the position is already at the end, [Persistency](#page-9-1) shall return the error [kIsEof](#page-86-10).c

This error can typically be dealt with by the [application](#page-9-4), and can be avoided by

34 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[Persistency](#page-9-1) shall return the error [kIntegrityCorrupted](#page-86-7).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

shall return the error [kStorageNotFound](#page-86-6).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

*[00128\)](#page-17-0)*

configuration of the [storage](#page-10-0).

[per::FileStorage::ResetFile](#page-121-2).

[kEncryptionFailed](#page-86-9).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

using [ara::per::ReadAccessor::IsEof](#page-141-4).

[redundancy](#page-9-13).

*[\(RS\\_AP\\_00128\)](#page-17-0)*

[dationFailed](#page-86-8) as described in [\[SWS\\_PER\\_00221\]](#page-40-1).

the error [kAuthenticationFailed](#page-87-6).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

<span id="page-34-0"></span>**[SWS\_PER\_00542]** dWhen a function or method of [Persistency](#page-9-1) would create a [file](#page-9-9), but the number of existing [files](#page-9-9) already equals the configured [Persistency-](#page-159-0)[FileStorageInterface](#page-159-0).[maxNumberOfFiles](#page-159-3) of the corresponding [File Stor-](#page-9-5)

This error might occur when a new [file](#page-9-9) is opened for writing, or when a [File Stor](#page-9-5)[age](#page-9-5) is updated or when it is recovered after an error. An [application](#page-9-4) seeing this error might delete some [files](#page-9-9) to be able to create the new [file](#page-9-9) (or [files](#page-9-9)), or reset the [File Storage](#page-9-5) to the initial state using [ara::per::ResetAllFiles](#page-110-2) or

<span id="page-34-1"></span>**[SWS\_PER\_00543]** dWhen a function or method of [Persistency](#page-9-1) would increase the size of a [storage](#page-10-0) or an [element](#page-9-10) of a [storage](#page-10-0) such that the total storage size would exceed the configured [PersistencyDeployment](#page-156-0).[maximumAllowedSize](#page-156-2) of the [storage](#page-10-0), [Persistency](#page-9-1) shall return the error [kQuotaExceeded](#page-87-8).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

This error means that the [application](#page-9-4) tried to store data that exceeds the configured quota of a [storage](#page-10-0). The [application](#page-9-4) has to be able to deal with this situation, and either write less data to the affected [storage](#page-10-0) or remove outdated data from this [storage](#page-10-0), or reset the affected [element](#page-9-10)/[stor](#page-10-0)[age](#page-10-0) with a call to [ara::per::ResetKeyValueStorage](#page-94-2), [ara::per::ResetAll-](#page-110-2)[Files](#page-110-2), [ara::per::KeyValueStorage::ResetKey](#page-104-2), [ara::per::FileStor-](#page-121-2)

<span id="page-34-2"></span>**[SWS\_PER\_00544]** dWhen a function or method of [Persistency](#page-9-1) cannot increase the size of a [storage](#page-10-0) because the [physical storage](#page-9-19) is not sufficient (e.g. file system quoata exceeded or partition full), [Persistency](#page-9-1) shall return the error [kOut-](#page-86-11)

This error means that some other [storage](#page-10-0) or even a completely independent process occupies so much [physical storage](#page-9-19) that [Persistency](#page-9-1) cannot store additional data. This can only happen if [PersistencyDeployment](#page-156-0).[maximumAllowedSize](#page-156-2) is configured to a higher value than [PersistencyDeployment](#page-156-0).[minimumSustained-](#page-156-3)[Size](#page-156-3). The [application](#page-9-4) has to be able to deal with this situation, and either write less data to the affected [storage](#page-10-0) or remove outdated data from this or another [storage](#page-10-0), or reset this or another [element](#page-9-10)/[storage](#page-10-0) with a call to [ara::per::ResetKeyVal](#page-94-2)[ueStorage](#page-94-2), [ara::per::ResetAllFiles](#page-110-2), [ara::per::KeyValueStorage::-](#page-104-2) [ResetKey](#page-104-2), [ara::per::FileStorage::ResetFile](#page-121-2), or even [ara::per::Re-](#page-74-2)

35 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[age::ResetFile](#page-121-2), or even [ara::per::ResetPersistency](#page-74-2).

[age](#page-9-5), [Persistency](#page-9-1) shall return the error [kTooManyFiles](#page-87-7).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

[ara::per::ResetPersistency](#page-74-2).

[OfStorageSpace](#page-86-11).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

[setPersistency](#page-74-2).

<span id="page-35-0"></span>**7.2.3 Parallel Access to Persistent Data**

(e.g. using ara::com).

[Interfaces](#page-10-1) for communication.

[ara::per::ResetAllFiles](#page-110-2).

[cardPendingChanges](#page-106-4).

*[\(RS\\_PER\\_00001\)](#page-22-0)*

According to [\[9\]](#page-11-11), the [persistent data](#page-9-16) is local to one [Process](#page-165-0). Therefore, [Per](#page-9-1)[sistency](#page-9-1) will never share [persistent data](#page-9-16) between two (or more) [Process](#page-165-0)es, even of the same [Executable](#page-151-0). The background of this decision is that [Persistency](#page-9-1) should not provide an additional communication path for [applications](#page-9-4) besides the mechanisms provided by the [functional cluster](#page-9-2) Communication Management

<span id="page-35-2"></span>**[SWS\_PER\_00309]** d[Persistent data](#page-9-16) shall always be local to one [Process](#page-165-0).c

If [persistent data](#page-9-16) needs to be accessed by multiple [Process](#page-165-0)es (of the same or different [applications](#page-9-4)), it is the duty of the application designer to provide [Service](#page-10-1)

[Persistency](#page-9-1) is, on the other hand, prepared to handle concurrent access from multiple threads of the same [application](#page-9-4), running in the context of the same [Process](#page-165-0). To create shared access to a [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5), either the [ara::per::SharedHandle](#page-78-5) returned by [ara::per::OpenKeyValueStorage](#page-92-3) and [ara::per::OpenFileStorage](#page-108-3) can be passed on (i.e. copied) to another thread, or [ara::per::OpenKeyValueStorage](#page-92-3) and [ara::per::OpenFileStorage](#page-108-3) can be called in independent threads for the same [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5), respectively. All operations of the [Key-Value Storage](#page-9-6) and [File Storage](#page-9-5) support concurrent access from multiple threads, though operations like [ara::per::Recov](#page-93-2)[erKeyValueStorage](#page-93-2) and [ara::per::ResetKeyValueStorage](#page-94-2) or [ara::per:-](#page-109-2) [:RecoverAllFiles](#page-109-2) and [ara::per::ResetAllFiles](#page-110-2) will only succeed when the

<span id="page-35-1"></span>**[SWS\_PER\_00545]** dWhen a function of [Persistency](#page-9-1) that modifies a [storage](#page-10-0) is called while another function that modifies the same [storage](#page-10-0) is being executed,

This restriction also applies to global functions like [ara::per::UpdatePersis](#page-73-2)[tency](#page-73-2), which will only succeed if no [storage](#page-10-0) is open, and no other thread is currently modifying a [storage](#page-10-0) with functions like [ara::per::RecoverKeyValueStorage](#page-93-2) or

Access to single [key-value pairs](#page-9-8) of a [Key-Value Storage](#page-9-6) is possible from multiple threads at the same time, because the operation of [ara::](#page-100-3) [per::KeyValueStorage::GetValue](#page-100-3) and [ara::per::KeyValueStorage::-](#page-101-2) [SetValue](#page-101-2) are atomic, as are those of [ara::per::KeyValueStorage::Re](#page-102-2)[moveKey](#page-102-2), [ara::per::KeyValueStorage::RemoveAllKeys](#page-105-2), [ara::per::Key-](#page-106-5)[ValueStorage::SyncToStorage](#page-106-5), and [ara::per::KeyValueStorage::Dis-](#page-106-4)

Access to single [files](#page-9-9) of a [File Storage](#page-9-5) cannot be shared between multiple threads, because it would be impossible to synchronize read and write accesses and [t](#page-82-5)he corresponding change of the seek position in a [file](#page-9-9). Accordingly, the [ara::-](#page-82-5)

36 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

corresponding [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) is not opened.

[Persistency](#page-9-1) shall return the error [kResourceBusy](#page-86-12).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

[per::UniqueHandle](#page-82-5) returned by the [OpenFile\\*](#page-123-2) APIs can only be moved to another thread, and trying to open an already opened [file](#page-9-9) will fail. Likewise, operations like [ara::per::FileStorage::DeleteFile](#page-118-4), [ara::per::FileStorage::Re](#page-120-2)[coverFile](#page-120-2), and [ara::per::FileStorage::ResetFile](#page-121-2) will also not be possible

<span id="page-36-0"></span>**[SWS\_PER\_00546]** dWhen a method of [ara::per::FileStorage](#page-116-6) that opens or modifies a [file](#page-9-9) is called while the same [file](#page-9-9) is currently open or being modified by another method, [Persistency](#page-9-1) shall return the error [kResourceBusy](#page-86-12).c*[\(RS\\_AP\\_-](#page-17-0)*

[Files](#page-9-9) are implicitly closed when their [ara::per::UniqueHandle](#page-82-5) goes out of

<span id="page-36-1"></span>**[SWS\_PER\_00425]** dWhen a [File Storage](#page-9-5) is closed, because all related [ara:-](#page-78-5) [:per::SharedHandle](#page-78-5)s go out of scope, any [files](#page-9-9) which are still open are also

Accessing a [ara::per::UniqueHandle](#page-82-5) of a [file](#page-9-9) of a closed [File Storage](#page-9-5) will

37 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

scope, or when the [File Storage](#page-9-5) to which they belong is closed.

on open [files](#page-9-9).

closed.c*[\(RS\\_PER\\_00001\)](#page-22-0)*

result in undefined behavior.

*[00128\)](#page-17-0)*

<span id="page-37-0"></span>**7.2.4 Security Concepts**

is not aware of this fact.

can be detected.

mechanisms (like secure boot).

(like AES GCM) can be used.

The [Persistency](#page-9-1) supports protection of the authenticity and confidentiality of data stored in a [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5). Which kind of protection is applied and the used algorithms are decided at deployment time. The [application](#page-9-4)

If confidentiality of data shall be protected, a [storage](#page-10-0) or an [element](#page-9-10) of a [storage](#page-10-0) are encrypted after the creation of the [storage](#page-10-0) and when the [storage](#page-10-0) is saved, and are decrypted when a [storage](#page-10-0) is opened. Therefore, only encrypted data is stored persistently. In case of a read-only [storage](#page-10-0), encryption is done only once during

If authenticity of data shall be protected, a message authentication code ([MAC](#page-9-18)) is generated after the creation of a [storage](#page-10-0) and when the [storage](#page-10-0) is saved, and verified when the [storage](#page-10-0) is opened. Therefore, unauthorized modifications to the [storage](#page-10-0)

In case of a read-only [storage](#page-10-0), it is also possible to protect the authenticity of the [storage](#page-10-0)(or an [element](#page-9-10) therein) by calculating a hash value of the data to be protected and comparing this calculated value to a hash value provided in the [manifest](#page-9-11). This assumes that the authenticity of the processed manifest is protected using other

If authenticity and confidentiality shall be protected, authenticated encryption schemes

<span id="page-37-1"></span>**[SWS\_PER\_00210]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-157-0) exists in the [manifest](#page-9-11), and [PersistencyDeploymentToCryptoKeySlot-](#page-157-0)[Mapping](#page-157-0).[keySlotUsage](#page-157-1) is set to [encryption](#page-151-1), the [Persistency](#page-9-1) shall encrypt all data related to the [storage](#page-10-0) using the algorithm specified by [Persistency-](#page-157-0)[DeploymentToCryptoKeySlotMapping](#page-157-0).[cryptoAlgorithmString](#page-157-2) before stor-

<span id="page-37-3"></span>**[SWS\_PER\_00464]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-157-3)[Mapping](#page-157-3) exists in the [manifest](#page-9-11), and [PersistencyDeploymentElementTo-](#page-157-3)[CryptoKeySlotMapping](#page-157-3).[keySlotUsage](#page-157-4) is set to [encryption](#page-151-1), the [Persistency](#page-9-1) shall encrypt the [element](#page-9-10) data using the algorithm specified by [Persistency-](#page-157-3)[DeploymentElementToCryptoKeySlotMapping](#page-157-3).[cryptoAlgorithmString](#page-157-5) be-

<span id="page-37-2"></span>**[SWS\_PER\_00211]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-157-0) exists in the [manifest](#page-9-11), and [PersistencyDeploymentToCryptoKeySlot-](#page-157-0)[Mapping](#page-157-0).[keySlotUsage](#page-157-1) is set to [encryption](#page-151-1), the [Persistency](#page-9-1) shall decrypt all data related to the [storage](#page-10-0) using the algorithm specified by [Persistency-](#page-157-0)[DeploymentToCryptoKeySlotMapping](#page-157-0).[cryptoAlgorithmString](#page-157-2) after reading

<span id="page-37-4"></span>**[SWS\_PER\_00465]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-157-3)[Mapping](#page-157-3) exists in the [manifest](#page-9-11), and [PersistencyDeploymentElementTo-](#page-157-3)

38 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

fore storing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

installation, decryption is done every time the [storage](#page-10-0) is opened.

ing it to the persistent memory.c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

[CryptoKeySlotMapping](#page-157-3).[keySlotUsage](#page-157-4) is set to [encryption](#page-151-1), the [Persistency](#page-9-1) shall decrypt the [element](#page-9-10) data using the algorithm specified by [Persistency-](#page-157-3)[DeploymentElementToCryptoKeySlotMapping](#page-157-3).[cryptoAlgorithmString](#page-157-5) af-

<span id="page-38-0"></span>**[SWS\_PER\_00449]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-157-0) exists in the [manifest](#page-9-11), and [PersistencyDeploymentToCryptoKeySlot-](#page-157-0)[Mapping](#page-157-0).[keySlotUsage](#page-157-1) is set to [verification](#page-151-2), the [Persistency](#page-9-1) shall create and store a message authentication code ([MAC](#page-9-18)) for all data related to the [storage](#page-10-0) using the algorithm specified by [PersistencyDeploymentToCryptoKeySlot-](#page-157-0)[Mapping](#page-157-0).[cryptoAlgorithmString](#page-157-2) when storing it to the persistent memory.c*[\(RS\\_-](#page-24-0)*

<span id="page-38-3"></span>**[SWS\_PER\_00466]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-157-3)[Mapping](#page-157-3) exists in the [manifest](#page-9-11), and [PersistencyDeploymentElementTo-](#page-157-3)[CryptoKeySlotMapping](#page-157-3).[keySlotUsage](#page-157-4) is set to [verification](#page-151-2), the [Persis](#page-9-1)[tency](#page-9-1) shall create and store a message authentication code ([MAC](#page-9-18)) for the [ele](#page-9-10)[ment](#page-9-10) data using the algorithm specified by [PersistencyDeploymentElementTo-](#page-157-3)[CryptoKeySlotMapping](#page-157-3).[cryptoAlgorithmString](#page-157-5) when storing it to the persis-

<span id="page-38-1"></span>**[SWS\_PER\_00450]** dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-157-0) exists in the [manifest](#page-9-11), and [PersistencyDeploymentToCryptoKeySlot-](#page-157-0)[Mapping](#page-157-0).[keySlotUsage](#page-157-1) is set to [verification](#page-151-2), the [Persistency](#page-9-1) shall verify the [MAC](#page-9-18) of all data related to the [storage](#page-10-0) using the algorithm specified by [Persistency-](#page-157-0)[DeploymentToCryptoKeySlotMapping](#page-157-0).[cryptoAlgorithmString](#page-157-2) after reading

<span id="page-38-4"></span>**[SWS\_PER\_00467]** dIf a [PersistencyDeploymentElementToCryptoKeySlot-](#page-157-3)[Mapping](#page-157-3) exists in the [manifest](#page-9-11), and [PersistencyDeploymentElementTo-](#page-157-3)[CryptoKeySlotMapping](#page-157-3).[keySlotUsage](#page-157-4) is set to [verification](#page-151-2), the [Per](#page-9-1)[sistency](#page-9-1) shall verify the [MAC](#page-9-18) of the [element](#page-9-10) data using the algorithm specified by [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-157-3).[cryp](#page-157-5)[toAlgorithmString](#page-157-5) after reading it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-24-0)*

<span id="page-38-2"></span>**[SWS\_PER\_00451]** dIf [PersistencyDeploymentToCryptoKeySlotMapping](#page-157-0)[.](#page-157-6) [verificationHash](#page-157-6) is available, the [Persistency](#page-9-1) shall calculate a hash value over all data related to the [storage](#page-10-0) using the hash algorithm specified by [Persistency-](#page-157-0)[DeploymentToCryptoKeySlotMapping](#page-157-0).[cryptoAlgorithmString](#page-157-2) and verify that the calculated hash value matches [PersistencyDeploymentToCrypto-](#page-157-0)

<span id="page-38-5"></span>**[SWS\_PER\_00468]** dIf [PersistencyDeploymentElementToCryptoKeySlot-](#page-157-3)[Mapping](#page-157-3).[verificationHash](#page-157-7) is available, the [Persistency](#page-9-1) shall calculate a hash value over the [element](#page-9-10) data using the hash algorithm specified by [Persistency-](#page-157-3)[DeploymentElementToCryptoKeySlotMapping](#page-157-3).[cryptoAlgorithmString](#page-157-5) [a](#page-157-3)nd verify that the calculated hash value matches [PersistencyDeployment-](#page-157-3)

39 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[KeySlotMapping](#page-157-0).[verificationHash](#page-157-6).c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

ter reading it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

*[PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

*[RS\\_PER\\_00010\)](#page-25-0)*

tent memory.c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

it from persistent memory.c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010\)](#page-25-0)*

[ElementToCryptoKeySlotMapping](#page-157-3).[verificationHash](#page-157-7).c*[\(RS\\_PER\\_00005,](#page-24-0)*

The [Persistency](#page-9-1) will use the services of the Cryptography [\[5\]](#page-11-7) for all cryptographic

40 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_PER\\_00010\)](#page-25-0)*

operations.

<span id="page-40-0"></span>**7.2.5 Redundancy Concepts**

*[00009,](#page-25-1) [RS\\_PER\\_00010\)](#page-25-0)*

[\[SWS\\_PER\\_00447\]](#page-45-2).

The [Persistency](#page-9-1) shall take care of the integrity of the stored data, both for safety purposes and to prevent data loss. This can be achieved by calculating CRCs or hash values of the stored data, and by creating redundant copies. All these measures effectively create some [redundancy](#page-9-13) for the stored data. The concrete measures to be taken are configurable: The application designer can use [PersistencyInterface](#page-159-2)[.](#page-159-4) [redundancy](#page-159-4) to request [redundancy](#page-9-13) (by setting it to [redundant](#page-163-0) or [redundant-](#page-163-1)[PerElement](#page-163-1)), or use [PersistencyInterface](#page-159-2).[redundancyHandling](#page-159-5) to preselect the actual measures to be taken. During deployment, the integrator can define the actual measures taken to ensure data integrity using [PersistencyDeployment](#page-156-0).[re](#page-156-4)[dundancyHandling](#page-156-4). If [PersistencyInterface](#page-159-2).[redundancyHandling](#page-159-5) is configured, the integrator shall use it as a guidance, but may also choose other, more

<span id="page-40-2"></span>**[SWS\_PER\_00317]** dThe [Persistency](#page-9-1) shall store redundant information for every [storage](#page-10-0) represented by a [PersistencyDeployment](#page-156-0) where [Persisten](#page-156-0)[cyDeployment](#page-156-0).[redundancyHandling](#page-156-4) is configured.c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_PER\\_-](#page-25-1)*

The actual handling of the [redundancy](#page-9-13) configured during deployment is described in the following sections, see also [\[SWS\\_PER\\_00318\]](#page-44-1), [\[SWS\\_PER\\_00319\]](#page-45-0), and

<span id="page-40-1"></span>**[SWS\_PER\_00221]** d[Persistency](#page-9-1) shall check the redundant data when accessing stored data. When the stored data is corrupted, [Persistency](#page-9-1) shall try to restore it using the available [redundancy](#page-9-13). If [Persistency](#page-9-1) is not able to recover using the

Depending on the actual implementation, [Persistency](#page-9-1) might access the stored data at different times, e.g. when ara::core::Initialize is called, when a [Key-](#page-9-6) [-Value Storage](#page-9-6) is opened, or when a [file](#page-9-9) is accessed. The question whether the [redundancy](#page-9-13) is sufficient for recovery is also implementation specific and can only

When the recovery failed, the [application](#page-9-4) can choose to use [ara::per::Recov](#page-93-2)[erKeyValueStorage](#page-93-2), [ara::per::KeyValueStorage::RecoverKey](#page-103-2), [ara::](#page-109-2) [per::RecoverAllFiles](#page-109-2), or [ara::per::FileStorage::RecoverFile](#page-120-2) to recover as much as possible and set the corresponding [Key-Value Storage](#page-9-6) or [File](#page-9-5)

<span id="page-40-3"></span>**[SWS\_PER\_00452]** dWhen [ara::per::RecoverKeyValueStorage](#page-93-2) is called, [Persistency](#page-9-1) shall restore the [Key-Value Storage](#page-9-6) to a consistent state, including [redundancy](#page-9-13). First, the infrastructure of the whole [Key-Value Storage](#page-9-6) shall be restored, then [Persistency](#page-9-1) shall try to recover all [key-value pairs](#page-9-8) available in the [Key-Value Storage](#page-9-6) as described in [\[SWS\\_PER\\_00453\]](#page-41-2). Depending on available information, the whole [Key-Value Storage](#page-9-6) might be reset to the initial state as described in [\[SWS\\_PER\\_00456\]](#page-41-5), losing all updated [values](#page-10-4) of its [key-value pairs](#page-9-8), or may contain outdated [key-value pairs](#page-9-8) after the operation.c*[\(RS\\_PER\\_00009\)](#page-25-1)*

41 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

appropriate measures based on superior knowledge of the final system.

[redundancy](#page-9-13), it shall report [kValidationFailed](#page-86-8).c*[\(RS\\_PER\\_00008\)](#page-24-1)*

be safely assumed for [PersistencyRedundancyMOutOfN](#page-164-0).

[Storage](#page-9-5) again into a consistent state.

<span id="page-41-0"></span>**[SWS\_PER\_00547]** dWhen [ara::per::KeyValueStorage::RecoverKey](#page-103-2) is called, [Persistency](#page-9-1) shall first check whether the [key-value pair](#page-9-8) is present in any instance of the [Key-Value Storage](#page-9-6), and otherwise return directly with

<span id="page-41-2"></span>**[SWS\_PER\_00453]** dWhen [ara::per::KeyValueStorage::RecoverKey](#page-103-2) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall try to restore the given [key](#page-9-14) to a consistent state, including [redundancy](#page-9-13). Depending on available information, the [key](#page-9-14) might be removed, reset to the initial [value](#page-10-4) as described in [\[SWS\\_PER\\_00477\]](#page-41-6), or might contain an outdated [value](#page-10-4) after the operation.c

<span id="page-41-3"></span>**[SWS\_PER\_00454]** dWhen [ara::per::RecoverAllFiles](#page-109-2) is called, [Persis](#page-9-1)[tency](#page-9-1) shall restore the [File Storage](#page-9-5) to a consistent state, including [redundancy](#page-9-13). First, the infrastructure of the whole [File Storage](#page-9-5) shall be restored as described in [\[SWS\\_PER\\_00478\]](#page-42-3), then [Persistency](#page-9-1) shall try to recover all currently available [files](#page-9-9) as described in [\[SWS\\_PER\\_00455\]](#page-41-4). Depending on available information, the whole [File Storage](#page-9-5) might be reset to the initial state, losing all updated content of its [files](#page-9-9), or may contain outdated [files](#page-9-9) after the operation.c*[\(RS\\_PER\\_00009\)](#page-25-1)*

<span id="page-41-1"></span>**[SWS\_PER\_00548]** dWhen [ara::per::FileStorage::RecoverFile](#page-120-2) is called, [Persistency](#page-9-1) shall first check whether the [file](#page-9-9) is present in the [File Storage](#page-9-5),

<span id="page-41-4"></span>**[SWS\_PER\_00455]** dWhen [ara::per::FileStorage::RecoverFile](#page-120-2) is called for an existing [file](#page-9-9), [Persistency](#page-9-1) shall try to restore the given [file](#page-9-9) to a consistent state, including [redundancy](#page-9-13). Depending on available information, the [file](#page-9-9) might be removed, reset to the initial state as described in [\[SWS\\_PER\\_00479\]](#page-42-4), or might contain

Or it can use [ara::per::ResetPersistency](#page-74-2) (see [\[SWS\\_PER\\_00556\]](#page-50-7)), [ara:-](#page-94-2) [:per::ResetKeyValueStorage](#page-94-2), [ara::per::KeyValueStorage::ResetKey](#page-104-2), [ara::per::ResetAllFiles](#page-110-2), or [ara::per::FileStorage::ResetFile](#page-121-2) to re-

<span id="page-41-5"></span>**[SWS\_PER\_00456]** dWhen [ara::per::ResetKeyValueStorage](#page-94-2) is called, [Per](#page-9-1)[sistency](#page-9-1) shall reset the [Key-Value Storage](#page-9-6) to the state it would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-11) information.c*[\(RS\\_PER\\_-](#page-25-1)*

<span id="page-41-6"></span>**[SWS\_PER\_00477]** dWhen [ara::per::KeyValueStorage::ResetKey](#page-104-2) is called, [Persistency](#page-9-1) shall reset the given [key](#page-9-14) to the state it would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-11) information. If the [key](#page-9-14) is not available in the [manifest](#page-9-11), the call shall fail with [kInitValueNotAvailable](#page-86-15).c*[\(RS\\_PER\\_-](#page-25-1)*

42 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

and otherwise return directly with [kFileNotFound](#page-86-14).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

Of course the [application](#page-9-4) has to validate the restored data in this case.

set the corrupted item to the initial state according to the current [manifest](#page-9-11).

outdated content after the operation.c*[\(RS\\_PER\\_00009\)](#page-25-1)*

[kKeyNotFound](#page-86-13).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

*[\(RS\\_PER\\_00009\)](#page-25-1)*

*[00009\)](#page-25-1)*

*[00009\)](#page-25-1)*

<span id="page-42-3"></span>**[SWS\_PER\_00478]** dWhen [ara::per::ResetAllFiles](#page-110-2) is called, [Persistency](#page-9-1) shall reset the [File Storage](#page-9-5) to the state it would have after installation of the [ap-](#page-9-4)

<span id="page-42-4"></span>**[SWS\_PER\_00479]** dWhen [ara::per::FileStorage::ResetFile](#page-121-2) is called, [Persistency](#page-9-1) shall reset the given [file](#page-9-9) to the state it would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-11) information. If the [file](#page-9-9) is not available in the [manifest](#page-9-11), the call shall fail with [kInitValueNotAvailable](#page-86-15).c

The [application](#page-9-4) may want to monitor its [storages](#page-10-0) for any problem detected by [redundancy](#page-9-13), even if [Persistency](#page-9-1) is able to recover by itself. This might be required to e.g. get an early indication of hardware problems or for safety critical [applica](#page-9-4)[tions](#page-9-4). This monitoring is supported by [Persistency](#page-9-1), which will trigger a callback function of the [application](#page-9-4) in case of any problems with the [storages](#page-10-0). To activate this monitoring, the [application](#page-9-4) has to register that callback function using

<span id="page-42-0"></span>**[SWS\_PER\_00480]** dWhen [ara::per::RegisterRecoveryReportCallback](#page-76-2) is called, [Persistency](#page-9-1) shall register the provided function and enable reporting of [redundancy](#page-9-13) problems in all [storages](#page-10-0) of this [application](#page-9-4).c*[\(RS\\_PER\\_00008\)](#page-24-1)*

[Persistency](#page-9-1) may check [redundancy](#page-9-13) at different places, e.g. when ara::core:- :Initialize is called, when a [storage](#page-10-0) is opened, or when [elements](#page-9-10) of the [storage](#page-10-0) are accessed. Whenever a problem is detected with [redundancy](#page-9-13), independently of the situation in which the problem appeared or whether the problem could be handled, [Persistency](#page-9-1) will inform the [application](#page-9-4) about these problems via the registered callback, stating [kKeyValueStorageRecovered](#page-75-3), [kKeyRecov](#page-75-4)[ered](#page-75-4), [kFileStorageRecovered](#page-76-3), or [kFileRecovered](#page-76-4) when recovery of a [Key-](#page-9-6) [-Value Storage](#page-9-6), a [File Storage](#page-9-5), a [key-value pair](#page-9-8), or a [file](#page-9-9) was possible, and [kKeyValueStorageRecoveryFailed](#page-75-5), [kKeyRecoveryFailed](#page-75-6), [kFileStor](#page-76-5)[ageRecoveryFailed](#page-76-5), or [kFileRecoveryFailed](#page-76-6) if not. The callback also reports the affected [storage](#page-10-0), the affected [elements](#page-9-10), and how many copies of these [ele](#page-9-10)[ments](#page-9-10) were affected (the latter only in case [PersistencyRedundancyMOutOfN](#page-164-0) is

<span id="page-42-1"></span>**[SWS\_PER\_00481]** dWhen a [Key-Value Storage](#page-9-6) is accessed, and a [redun](#page-9-13)[dancy](#page-9-13) problem affecting the whole [Key-Value Storage](#page-9-6) is detected that cannot be handled by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-86-8) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::Instance-Specifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyVal](#page-75-5)[ueStorageRecoveryFailed](#page-75-5), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [Key-Value Storage](#page-9-6) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

<span id="page-42-2"></span>**[SWS\_PER\_00482]** dWhen a [Key-Value Storage](#page-9-6) is accessed, and a [redundancy](#page-9-13) problem affecting the whole [Key-Value Storage](#page-9-6) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered [c](#page-9-6)allback with storage set to the ara::core::InstanceSpecifier of the [Key-](#page-9-6)

43 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[plication](#page-9-4) using the current [manifest](#page-9-11) information.c*[\(RS\\_PER\\_00009\)](#page-25-1)*

[ara::per::RegisterRecoveryReportCallback](#page-76-2).

*[\(RS\\_PER\\_00009\)](#page-25-1)*

configured).

[-Value Storage](#page-9-6), recoveryReportKind set to [kKeyValueStorageRecovered](#page-75-3), an empty ara::core::Vector for reportedElements, and an ara::core:- :Vector with the indices of the affected redundant instances of the [Key-Value](#page-9-6)

<span id="page-43-0"></span>**[SWS\_PER\_00483]** dWhen a [File Storage](#page-9-5) is accessed, and a [redundancy](#page-9-13) problem affecting the whole [File Storage](#page-9-5) is detected that cannot be handled by [Per](#page-9-1)[sistency](#page-9-1) (i.e. [kValidationFailed](#page-86-8) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileStorageRecoveryFailed](#page-76-5), an empty ara::core::Vector for reportedElements, and an ara::core::- Vector with the indices of the affected redundant instances of the [File Storage](#page-9-5) in

<span id="page-43-1"></span>**[SWS\_PER\_00484]** dWhen a [File Storage](#page-9-5) is accessed, and a [redundancy](#page-9-13) problem affecting the whole [File Storage](#page-9-5) is detected that can be handled by [Persis](#page-9-1)[tency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileStorageRecovered](#page-76-3), an empty ara::core:- :Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [File Storage](#page-9-5) in reportedInstances.c

<span id="page-43-2"></span>**[SWS\_PER\_00485]** dWhen a [Key-Value Storage](#page-9-6) or one of its [keys](#page-9-14) is accessed, and a [redundancy](#page-9-13) problem affecting a set of [keys](#page-9-14) is detected that cannot be handled by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-86-8) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyRecovery-](#page-75-6)[Failed](#page-75-6), an ara::core::Vector with the affected [keys](#page-9-14) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of

<span id="page-43-3"></span>**[SWS\_PER\_00486]** dWhen a [Key-Value Storage](#page-9-6) or one of its [keys](#page-9-14) is accessed, and a [redundancy](#page-9-13) problem affecting a set of [keys](#page-9-14) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-9-6), recoveryReportKind set to [kKeyRecovered](#page-75-4), an ara:- :core::Vector with the affected [keys](#page-9-14) in reportedElements, and an ara:: core::Vector with the indices of the affected redundant instances of the [keys](#page-9-14) in

<span id="page-43-4"></span>**[SWS\_PER\_00487]** dWhen a [redundancy](#page-9-13) problem of single [keys](#page-9-14) is reported according to [\[SWS\\_PER\\_00485\]](#page-43-2) or [\[SWS\\_PER\\_00486\]](#page-43-3), [Persistency](#page-9-1) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [key](#page-9-14) are affected, the [key](#page-9-14) may appear several times in reportedElements. As an optimization, if only one [key](#page-9-14) is affected, report-

44 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[Storage](#page-9-6) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

the [keys](#page-9-14) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

*[\(RS\\_PER\\_00008\)](#page-24-1)*

edElements may contain the affected [key](#page-9-14) as single entry, related to all entries of

<span id="page-44-2"></span>**[SWS\_PER\_00488]** dWhen a [File Storage](#page-9-5) or one of its [files](#page-9-9) is accessed, and a [redundancy](#page-9-13) problem affecting a set of [files](#page-9-9) is detected that cannot be handled by [Persistency](#page-9-1) (i.e. [kValidationFailed](#page-86-8) is returned), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-9-5), recoveryReportKind set to [kFileRecovery-](#page-76-6)[Failed](#page-76-6), an ara::core::Vector with the affected [files](#page-9-9) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of

<span id="page-44-3"></span>**[SWS\_PER\_00489]** dWhen a [File Storage](#page-9-5) or one of its [files](#page-9-9) is accessed, and a [redundancy](#page-9-13) problem affecting a set of [files](#page-9-9) is detected that can be handled by [Persistency](#page-9-1) (i.e. the operation succeeds), [Persistency](#page-9-1) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File](#page-9-5) [Storage](#page-9-5), recoveryReportKind set to [kFileRecovered](#page-76-4), an ara::core::Vector with the affected [files](#page-9-9) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [files](#page-9-9) in reportedIn-

<span id="page-44-4"></span>**[SWS\_PER\_00490]** dWhen a [redundancy](#page-9-13) problem of single [file](#page-9-9) is reported according to [\[SWS\\_PER\\_00488\]](#page-44-2) or [\[SWS\\_PER\\_00489\]](#page-44-3), [Persistency](#page-9-1) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [file](#page-9-9) are affected, the [file](#page-9-9) may appear several times in reportedElements. As an optimization, if only one [file](#page-9-9) is affected, reportedElements may contain the affected [file](#page-9-9) as single entry, related to all entries of

The type of [redundancy](#page-9-13) that is applied by the [Persistency](#page-9-1) is defined by the set of [PersistencyRedundancyHandling](#page-163-2) classes aggregated as [PersistencyDe](#page-156-0)[ployment](#page-156-0).[redundancyHandling](#page-156-4). The level to which [redundancy](#page-9-13) is applied is defined by the possible values of the [PersistencyRedundancyHandlingScopeEnum](#page-164-1), which are [persistencyRedundancyHandlingScopeStorage](#page-164-2) and [persisten](#page-164-3)[cyRedundancyHandlingScopeElement](#page-164-3) for a [Key-Value Storage](#page-9-6) and its [key-](#page-9-8)

<span id="page-44-1"></span>**[SWS\_PER\_00318]** dIn case a [PersistencyRedundancyHandling](#page-163-2) aggregated as [PersistencyDeployment](#page-156-0).[redundancyHandling](#page-156-4) is derived as [Persisten](#page-163-3)[cyRedundancyCrc](#page-163-3), the [Persistency](#page-9-1) shall calculate a CRC value when persisting the [storage](#page-10-0) or an [element](#page-9-10) of the [storage](#page-10-0) (depending on [PersistencyDeploy](#page-156-0)[ment](#page-156-0).[redundancyHandling](#page-156-4).[scope](#page-164-4)), and shall use this CRC to check the [storage](#page-10-0) or the [element](#page-9-10) when it is read back.c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_-](#page-25-0)*

45 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[-value pairs](#page-9-8), or a [File Storage](#page-9-5) and its [files](#page-9-9), respectively.

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

stances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

<span id="page-44-0"></span>**7.2.5.1 Redundancy Types**

*[00010\)](#page-25-0)*

reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

the [files](#page-9-9) in reportedInstances.c*[\(RS\\_PER\\_00008\)](#page-24-1)*

<span id="page-45-1"></span>**[SWS\_PER\_00439]** d[Persistency](#page-9-1) shall calculate the CRC value using the algorithm defined by [PersistencyRedundancyCrc](#page-163-3).[algorithmFamily](#page-163-4) with the bit width defined by [PersistencyRedundancyCrc](#page-163-3).[length](#page-163-5).c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_-](#page-25-1)*

<span id="page-45-0"></span>**[SWS\_PER\_00319]** dIn case a [PersistencyRedundancyHandling](#page-163-2) aggregated as [PersistencyDeployment](#page-156-0).[redundancyHandling](#page-156-4) is derived as [Persisten](#page-164-0)[cyRedundancyMOutOfN](#page-164-0), the [Persistency](#page-9-1) shall store N copies when persisting the [storage](#page-10-0) or an [element](#page-9-10) of the [storage](#page-10-0) (depending on [PersistencyDeployment](#page-156-0)[.](#page-156-4) [redundancyHandling](#page-156-4).[scope](#page-164-4)), and shall check that at least M of the N copies of the [storage](#page-10-0) or the [element](#page-9-10) are identical when it is read back. N is defined by [n](#page-164-5), and M

It is possible to configure more than one [PersistencyDeployment](#page-156-0).[deploymen](#page-156-5)[tUri](#page-156-5) for a [storage](#page-10-0) that uses [PersistencyRedundancyMOutOfN](#page-164-0). In this case, the copies will be distributed over the different locations. The existence of multiple URIs

<span id="page-45-4"></span>**[SWS\_PER\_00555]** dIn case multiple [PersistencyDeployment](#page-156-0).[deploymentUri](#page-156-5)s exist, and [PersistencyDeployment](#page-156-0).[redundancyHandling](#page-156-4).[scope](#page-164-4) is [persis](#page-164-2)[tencyRedundancyHandlingScopeStorage](#page-164-2), [Persistency](#page-9-1) shall store the copies

**2** The first location contains the main copy, the second location contains all other

**n** (== [PersistencyRedundancyMOutOfN](#page-164-0).[n](#page-164-5)) Each copy is placed in a separate lo-

<span id="page-45-2"></span>**[SWS\_PER\_00447]**{DRAFT} dIn case a [PersistencyRedundancyHandling](#page-163-2) aggregated as [PersistencyDeployment](#page-156-0).[redundancyHandling](#page-156-4) is derived as [Per](#page-164-7)[sistencyRedundancyHash](#page-164-7), the [Persistency](#page-9-1) shall calculate a hash value when persisting the [storage](#page-10-0) or an [element](#page-9-10) of the [storage](#page-10-0) (depending on [Persis](#page-156-0)[tencyDeployment](#page-156-0).[redundancyHandling](#page-156-4).[scope](#page-164-4)), and shall use this hash value to check the [storage](#page-10-0) or the [element](#page-9-10) when it is read back.c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_-](#page-25-1)*

<span id="page-45-3"></span>**[SWS\_PER\_00448]**{DRAFT} d[Persistency](#page-9-1) shall calculate the hash value using the algorithm defined by [PersistencyRedundancyHash](#page-164-7).[algorithmFamily](#page-163-4) with the bit width defined by [PersistencyRedundancyHash](#page-164-7).[length](#page-163-5). If [Persisten](#page-164-7)[cyRedundancyHash](#page-164-7).[initializationVectorLength](#page-164-8) is configured, an initialization vector of this length shall be calculated containing random data and passed to the

A possible approach to calculate the hash value and the random data would be to use the Cryptography [\[5\]](#page-11-7). The integration will have to take care that the con[f](#page-164-7)igured [PersistencyRedundancyHash](#page-164-7).[length](#page-163-5) and [PersistencyRedundancy-](#page-164-7)

46 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

hash algorithm.c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010\)](#page-25-0)*

is defined by [m](#page-164-6).c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010\)](#page-25-0)*

for a single [storage](#page-10-0) is limited to this case by [constr\_10366].

of the [storage](#page-10-0) in the different locations as follows:

c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010\)](#page-25-0)*

*[PER\\_00009,](#page-25-1) [RS\\_PER\\_00010\)](#page-25-0)*

copies.

cation.

*[PER\\_00009,](#page-25-1) [RS\\_PER\\_00010\)](#page-25-0)*

[Hash](#page-164-7).[initializationVectorLength](#page-164-8) are supported by the configured [Persis-](#page-164-7)

47 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[tencyRedundancyHash](#page-164-7).[algorithmFamily](#page-163-4).

<span id="page-47-0"></span>**7.2.6 Installation and Update of Persistent Data**

[tive Applications](#page-9-4) with the following phases:

• Update of already installed software

• Installation of new software

• Removal of installed software

sion information in a central location.

*[00013,](#page-26-2) [RS\\_PER\\_00014,](#page-26-3) [RS\\_PER\\_00016\)](#page-26-4)*

*[00014,](#page-26-3) [RS\\_PER\\_00016\)](#page-26-4)*

*[00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_00013,](#page-26-2) [RS\\_PER\\_00014\)](#page-26-3)*

The Update and Configuration Management [\[6\]](#page-11-8) handles the life cycle of [Adap-](#page-9-4)

For all these phases, [persistent data](#page-9-16) needs to be handled alongside the application. The [Adaptive Application](#page-9-4) may trigger this handling explicitly by calling [ara::per::UpdatePersistency](#page-73-2) during the verification phase that follows the installation or update, or rely on the [Persistency](#page-9-1) to do this implicitly when [per](#page-9-16)[sistent data](#page-9-16) is accessed ([ara::per::OpenKeyValueStorage](#page-92-3)/[ara::per::-](#page-108-3) [OpenFileStorage](#page-108-3)). In both cases, the [Persistency](#page-9-1) will compare the stored [man](#page-9-11)[ifest](#page-9-11) version against the current [manifest](#page-9-11) version, and perform the required action.

[Persistency](#page-9-1) stores information about already installed [storages](#page-10-0) together with ver-

<span id="page-47-1"></span>**[SWS\_PER\_00463]**{DRAFT} d[Persistency](#page-9-1) shall store information about the installed [Key-Value Storages](#page-9-6) and [File Storages](#page-9-5) in the location denoted by [ProcessToMachineMapping](#page-166-1).[persistencyCentralStorageURI](#page-166-2) of the [Pro](#page-166-1)[cessToMachineMapping](#page-166-1) that refers to the [Process](#page-165-0) that is referenced by [Persis](#page-161-2)[tencyPortPrototypeToDeploymentMapping](#page-161-2)s. It shall also store the current [manifest](#page-9-11) version in this location.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_-](#page-26-2)*

<span id="page-47-2"></span>**[SWS\_PER\_00469]** dWhen [ara::per::UpdatePersistency](#page-73-2) is called, the [Per](#page-9-1)[sistency](#page-9-1) shall follow [\[SWS\\_PER\\_00382\]](#page-50-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-52-3) and [\[SWS\\_PER\\_00387\]](#page-52-4) (for update), or [\[SWS\\_PER\\_00396\]](#page-56-4) (for roll-back) for each [stor](#page-10-0)[age](#page-10-0) configured as [PersistencyDeployment](#page-156-0) in the deployment data.c*[\(RS\\_PER\\_-](#page-25-0)*

<span id="page-47-3"></span>**[SWS\_PER\_00470]** dWhen a [Key-Value Storage](#page-9-6) is opened by the application using [ara::per::OpenKeyValueStorage](#page-92-3), the [Persistency](#page-9-1) shall follow [\[SWS\\_PER\\_00382\]](#page-50-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-52-3) and [\[SWS\\_PER\\_00387\]](#page-52-4) (for update), [\[SWS\\_PER\\_00446\]](#page-56-5) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-56-4) (for roll-back) for this [Key-Value Storage](#page-9-6) configured as [PersistencyKeyValueStorage](#page-161-1) in the deployment data.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_00013,](#page-26-2) [RS\\_PER\\_-](#page-26-3)*

<span id="page-47-4"></span>**[SWS\_PER\_00471]** dWhen a [File Storage](#page-9-5) is opened by the [applica](#page-9-4)[tion](#page-9-4) using [ara::per::OpenFileStorage](#page-108-3), the [Persistency](#page-9-1) shall follow [\[SWS\\_PER\\_00382\]](#page-50-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-52-3) and [\[SWS\\_PER\\_00387\]](#page-52-4) (for

48 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

• Finalization of updated software after the update succeeded

• Roll-back of updated software after the update failed

update), [\[SWS\\_PER\\_00446\]](#page-56-5) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-56-4) (for roll-back) for each [File Storage](#page-9-5) configured as [PersistencyFileStorage](#page-159-1) in the deployment data.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_00013,](#page-26-2) [RS\\_PER\\_00014,](#page-26-3)*

<span id="page-48-0"></span>**[SWS\_PER\_00378]** d[Persistency](#page-9-1) shall extract the [Executable](#page-151-0).[version](#page-151-3) and the [PersistencyDeployment](#page-156-0).[version](#page-156-6) from the [manifest](#page-9-11), and store them persistently in the location denoted by [ProcessToMachineMapping](#page-166-1).[persistencyCen-](#page-166-2)

The [Executable](#page-151-0).[version](#page-151-3) is used by [Persistency](#page-9-1) to detect a change of the application (see [\[SWS\\_PER\\_00387\]](#page-52-4)), while the [PersistencyDeployment](#page-156-0).[version](#page-156-6) is used to detect a change of the deployed [persistent data](#page-9-16) (see [\[SWS\\_PER\\_00386\]](#page-52-3)

<span id="page-48-2"></span>**[SWS\_PER\_CONSTR\_00001]**{DRAFT} dWhen the [Executable](#page-151-0).[version](#page-151-3) is increased, the [PersistencyDeployment](#page-156-0).[version](#page-156-6) needs to be increased, too.c*[\(RS\\_-](#page-25-0)*

The [PersistencyDeployment](#page-156-0).[version](#page-156-6) and [Executable](#page-151-0).[version](#page-151-3) are [Stron](#page-169-0)[gRevisionLabelString](#page-169-0)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and additional labels for pre-release versions and build information. It is assumed that at least one of the first three will be incremented

<span id="page-48-3"></span>**[SWS\_PER\_CONSTR\_00002]**{DRAFT} dWhen the [PersistencyDeployment](#page-156-0)[.](#page-156-6) [version](#page-156-6) or [Executable](#page-151-0).[version](#page-151-3) is increased, the MajorVersion, MinorVersion, or PatchVersion have to be incremented.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_-](#page-26-1)*

After installation of the [Adaptive Application](#page-9-4), the [Persistency](#page-9-1) will install predefined [persistent data](#page-9-16) from the [manifest](#page-9-11). There are different possibilities how

• [Persistent data](#page-9-16) can be defined by an application designer within [PersistencyKeyValueStorageInterface](#page-161-0) or [PersistencyFileStor-](#page-159-0)

• [Persistent data](#page-9-16) that was defined by an application designer can be changed and fine-tuned by an integrator within [PersistencyKeyValueStorage](#page-161-1) or

• [Persistent data](#page-9-16) can be directly defined by an integrator within [Persisten-](#page-161-1)

<span id="page-48-1"></span>**[SWS\_PER\_00379]** d[Elements](#page-9-10) defined in the deployment data ([PersistencyDe](#page-156-1)[ploymentElement](#page-156-1)) shall always be preferred over the [elements](#page-9-10) defined in the application design ([PersistencyInterfaceElement](#page-160-0)). The latter shall only be used if

49 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

the former does not exist.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_00013\)](#page-26-2)*

[tralStorageURI](#page-166-2).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013,](#page-26-2) [RS\\_PER\\_00014\)](#page-26-3)*

when the version is changed, while the additional labels might be arbitrary.

this [persistent data](#page-9-16) can be defined in the [manifest](#page-9-11):

[cyKeyValueStorage](#page-161-1) or [PersistencyFileStorage](#page-159-1).

*[RS\\_PER\\_00016\)](#page-26-4)*

and [\[SWS\\_PER\\_00396\]](#page-56-4)).

*[00012\)](#page-26-1)*

*[PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

[ageInterface](#page-159-0).

[PersistencyFileStorage](#page-159-1).

After an update of the [Adaptive Application](#page-9-4) or the [manifest](#page-9-11), the [Persis](#page-9-1)[tency](#page-9-1) will create a backup of the [persistent data](#page-9-16), and then update the existing

• Existing [persistent data](#page-9-16) is kept unchanged ([keepExisting](#page-158-2)).

• New [persistent data](#page-9-16) is added ([keepExisting](#page-158-2) and [overwrite](#page-158-3)).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) ([Persistency-](#page-155-2)[CollectionLevelUpdateStrategyEnum](#page-155-2) – [keepExisting](#page-155-3) or [delete](#page-155-4)) and for a single [key-value pair](#page-9-8) or [file](#page-9-9) ([PersistencyElementLevelUpdateStrate-](#page-157-8)

<span id="page-49-0"></span>**[SWS\_PER\_00251]** dAn update strategy defined in the deployment data ([Persis](#page-156-1)[tencyDeploymentElement](#page-156-1).[updateStrategy](#page-156-7)) shall always be preferred over the update strategy defined in the application design ([PersistencyInterfaceEle](#page-160-0)[ment](#page-160-0).[updateStrategy](#page-160-2)). The latter shall only be used if the former does not exist.c

[PersistencyDeployment](#page-156-0).[updateStrategy](#page-156-8) is a mandatory attribute and therefore [PersistencyInterface](#page-159-2).[updateStrategy](#page-160-3) is just a recommendation for the de-

<span id="page-49-1"></span>**[SWS\_PER\_00380]** dAn update strategy defined for a single [element](#page-9-10) ([Persisten](#page-156-1)[cyDeploymentElement](#page-156-1).[updateStrategy](#page-156-7), [PersistencyInterfaceElement](#page-160-0)[.](#page-160-2) [updateStrategy](#page-160-2)) shall always be preferred over the update strategy defined for the enclosing [storage](#page-10-0) ([PersistencyDeployment](#page-156-0).[updateStrategy](#page-156-8), [Persis](#page-159-2)[tencyInterface](#page-159-2).[updateStrategy](#page-160-3)). The latter shall only be used if the former

When the update succeeded, the Update and Configuration Management will finalize the new [Adaptive Application](#page-9-4). The [Persistency](#page-9-1) will free the resources allocated by the last backup when it is opened the first time after the update succeeded.

When the update failed, the Update and Configuration Management will revert to the old [Adaptive Application](#page-9-4) and/or [manifest](#page-9-11). The [Persistency](#page-9-1) will then replace the currently used [persistent data](#page-9-16) by the backup created during the up-

The application can always reset its [storages](#page-10-0) or [elements](#page-9-10) of the [stor](#page-10-0)[ages](#page-10-0) to their initial state, using [ara::per::ResetPersistency](#page-74-2), [ara:-](#page-94-2) [:per::ResetKeyValueStorage](#page-94-2) (see [\[SWS\\_PER\\_00456\]](#page-41-5)), [ara::per::Key-](#page-104-2)[ValueStorage::ResetKey](#page-104-2) (see [\[SWS\\_PER\\_00477\]](#page-41-6)), [ara::per::ResetAll-](#page-110-2)[Files](#page-110-2) (see [\[SWS\\_PER\\_00478\]](#page-42-3)), or [ara::per::FileStorage::ResetFile](#page-121-2) (see

50 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

does not exist.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_00013\)](#page-26-2)*

[persistent data](#page-9-16) using one of the following strategies:

• Existing [persistent data](#page-9-16) is replaced ([overwrite](#page-158-3)).

• Existing [persistent data](#page-9-16) is removed ([delete](#page-158-4)).

[gyEnum](#page-157-8) – [keepExisting](#page-158-2), [overwrite](#page-158-3), or [delete](#page-158-4)).

*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012,](#page-26-1) [RS\\_PER\\_00013\)](#page-26-2)*

ployment and never used by [Persistency](#page-9-1).

date.

[\[SWS\\_PER\\_00479\]](#page-42-4)).

<span id="page-50-7"></span>**[SWS\_PER\_00556]** dWhen [ara::per::ResetPersistency](#page-74-2) is called, [Persis](#page-9-1)[tency](#page-9-1) shall reset all [Key-Value Storages](#page-9-6) and [File Storages](#page-9-5) to the state they would have after installation of the [application](#page-9-4) using the current [manifest](#page-9-11) infor-

Finally, when the [Adaptive Application](#page-9-4) is removed, the Update and Configuration Management is responsible to remove the related [persistent data](#page-9-16) as

<span id="page-50-5"></span>**[SWS\_PER\_00382]** dWhen a [storage](#page-10-0) is opened by the [application](#page-9-4), the [Per](#page-9-1)[sistency](#page-9-1) shall check for the existence of any [persistent data](#page-9-16) of this [Process](#page-165-0). If no [persistent data](#page-9-16) is found, the [Persistency](#page-9-1) shall initialize the [persistent](#page-9-16)

Initialization of [persistent data](#page-9-16) is described in [paragraph](#page-50-1) [7.2.6.1.1](#page-50-1) and [paragraph](#page-51-0)

To be able to update [Persistency](#page-9-1) with changed [redundancy](#page-9-13), [Persistency](#page-9-1) stores the information about the used [redundancy](#page-9-13) measures within the [meta data](#page-9-15) of each [storage](#page-10-0). The same applies to the used keys and algorithms for encryption and au-

<span id="page-50-3"></span>**[SWS\_PER\_00558]** dWhen a new [storage](#page-10-0) is installed, [Persistency](#page-9-1) shall store the information about the used [redundancy](#page-9-13) in the [meta data](#page-9-15) of the [storage](#page-10-0).c*[\(RS\\_-](#page-24-1)*

<span id="page-50-2"></span>**[SWS\_PER\_00559]** dWhen a new [storage](#page-10-0) is installed, [Persistency](#page-9-1) shall store the information about keys and algorithms used for encryption and authentication in the [meta data](#page-9-15) of the [storage](#page-10-0).c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

<span id="page-50-6"></span>**[SWS\_PER\_00383]** d[Persistency](#page-9-1) shall create a [Key-Value Storage](#page-9-6) for each [PortPrototype](#page-165-1) typed by a [PersistencyKeyValueStorageInterface](#page-161-0) that is found in the [manifest](#page-9-11) of a newly installed [Adaptive Application](#page-9-4).c*[\(RS\\_PER\\_-](#page-25-0)*

The [Key-Value Storages](#page-9-6) created by [\[SWS\\_PER\\_00383\]](#page-50-6) are identified at runtime by the [shortName](#page-167-0) path of the [PortPrototype](#page-165-1), passed as ara::core::In-

<span id="page-50-4"></span>**[SWS\_PER\_00252]** d[Persistency](#page-9-1) shall create an entry in the [Key-Value Stor](#page-9-6)[age](#page-9-6) for each [PersistencyKeyValueStorageInterface](#page-161-0).[dataElement](#page-161-3) and [PersistencyKeyValueStorage](#page-161-1).[keyValuePair](#page-161-4) that is found in the [manifest](#page-9-11) of

51 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

stanceSpecifier to [ara::per::OpenKeyValueStorage](#page-92-3).

mation.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

<span id="page-50-0"></span>**7.2.6.1 Installation of Persistent Data**

[data](#page-9-16).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

*[PER\\_00008,](#page-24-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

<span id="page-50-1"></span>**7.2.6.1.1 Installation of Key-Value Storage**

*[00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

well.

[7.2.6.1.2.](#page-51-0)

thentication.

a newly installed or updated [Adaptive Application](#page-9-4), and for which the update

[Key-Value Storage](#page-9-6) entries are identified by the [key](#page-9-14). An entry with identical [key](#page-9-14) might be defined both in the [PersistencyKeyValueStorageInterface](#page-161-0) as [dataElement](#page-161-3) and the [PersistencyKeyValueStorage](#page-161-1) as [keyValuePair](#page-161-4), in which case [\[SWS\\_PER\\_00379\]](#page-48-1) applies. The update strategy is determined accord-

<span id="page-51-1"></span>**[SWS\_PER\_00253]** dEntries in the [Key-Value Storage](#page-9-6) shall use the [shortName](#page-167-0) of the [PersistencyDataElement](#page-155-1) and/or [PersistencyKeyValuePair](#page-160-1) as [key](#page-9-14).c

<span id="page-51-2"></span>**[SWS\_PER\_00254]** dEntries in the [Key-Value Storage](#page-9-6) shall be created with the data type defined by the [CppImplementationDataType](#page-150-0) which types the [PersistencyDataElement](#page-155-1) and/or by the [CppImplementationDataType](#page-150-0) referenced as [PersistencyKeyValuePair](#page-160-1).[valueDataType](#page-161-5).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_-](#page-26-1)*

<span id="page-51-4"></span>**[SWS\_PER\_00384]** dEntries in the [Key-Value Storage](#page-9-6) shall be created with the value taken from the [PersistencyKeyValuePair](#page-160-1).[initValue](#page-161-6) or, if that does not exist, from the [PersistencyDataRequiredComSpec](#page-155-5).[initValue](#page-156-9).c*[\(RS\\_PER\\_-](#page-25-0)*

<span id="page-51-6"></span>**[SWS\_PER\_CONSTR\_00003]** dA [manifest](#page-9-11) is not valid if the value or data type of any [PersistencyKeyValuePair](#page-160-1) or [PersistencyDataElement](#page-155-1) cannot be determined, or if the determined data types are conflicting.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_-](#page-26-1)*

<span id="page-51-5"></span>**[SWS\_PER\_00385]** d[Persistency](#page-9-1) shall create a [File Storage](#page-9-5) for each [Port-](#page-165-1)[Prototype](#page-165-1) typed by a [PersistencyFileStorageInterface](#page-159-0) that is found in the [manifest](#page-9-11) of a newly installed [Adaptive Application](#page-9-4).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_-](#page-26-1)*

The [File Storages](#page-9-5) created by [\[SWS\\_PER\\_00385\]](#page-51-5) are identified at run-time by the [shortName](#page-167-0) path of the [PortPrototype](#page-165-1), passed as ara::core::InstanceSpec-

<span id="page-51-3"></span>**[SWS\_PER\_00265]** d[Persistency](#page-9-1) shall create a [file](#page-9-9) in the [File Storage](#page-9-5) for each [PersistencyFileStorageInterface](#page-159-0).[fileElement](#page-159-6) and [Persistency-](#page-159-1)[FileStorage](#page-159-1).[file](#page-159-7) that is found in the [manifest](#page-9-11) of a newly installed or updated [Adaptive Application](#page-9-4), and for which the update strategy is not [delete](#page-158-4).c*[\(RS\\_-](#page-25-0)*

52 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

strategy is not [delete](#page-158-4).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

ing to [\[SWS\\_PER\\_00251\]](#page-49-0) and [\[SWS\\_PER\\_00380\]](#page-49-1).

Invalid [manifests](#page-9-11) should be rejected by the tooling.

<span id="page-51-0"></span>**7.2.6.1.2 Installation of File Storage**

ifier to [ara::per::OpenFileStorage](#page-108-3).

*[PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

*[PER\\_00012\)](#page-26-1)*

*[00012\)](#page-26-1)*

*[PER\\_00012\)](#page-26-1)*

*[00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

The [files](#page-9-9) within a [File Storage](#page-9-5) are identified by their [file name](#page-9-12). A [file](#page-9-9) with the same [file name](#page-9-12) might be defined both in the [PersistencyFileStorageIn](#page-159-0)[terface](#page-159-0) as [fileElement](#page-159-6) and the [PersistencyFileStorage](#page-159-1) as [file](#page-159-7), in which case [\[SWS\\_PER\\_00379\]](#page-48-1) applies. The update strategy is determined according to

<span id="page-52-1"></span>**[SWS\_PER\_00266]** d[Files](#page-9-9) in the [File Storage](#page-9-5) shall use the [file name](#page-9-12) identified by [PersistencyFileElement](#page-158-0).[fileName](#page-158-5) and/or [PersistencyFile](#page-158-1).[file-](#page-158-6)

<span id="page-52-2"></span>**[SWS\_PER\_00267]** d[Files](#page-9-9) in the [File Storage](#page-9-5) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-168-0)) that is addressed by [PersistencyFile](#page-158-1).[contentUri](#page-158-7) or, if that does not exist, by [Persistency-](#page-158-0)[FileElement](#page-158-0).[contentUri](#page-158-8). If that does not exist either, an empty [file](#page-9-9) shall be

<span id="page-52-5"></span>**[SWS\_PER\_CONSTR\_00004]** dA [manifest](#page-9-11) is invalid if the [shortName](#page-167-0)s of a [Per](#page-158-0)[sistencyFileElement](#page-158-0) and a [PersistencyFile](#page-158-1) with the same [file name](#page-9-12) dif-

<span id="page-52-3"></span>**[SWS\_PER\_00386]** dWhen a [storage](#page-10-0) is opened by the [application](#page-9-4), the [Per](#page-9-1)[sistency](#page-9-1) shall compare the [PersistencyDeployment](#page-156-0).[version](#page-156-6) in the [manifest](#page-9-11) against the stored version. If the version in the [manifest](#page-9-11) is higher than the stored version, the [Persistency](#page-9-1) shall first create a backup of all the [persistent data](#page-9-16) of

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-9-16) is

<span id="page-52-4"></span>**[SWS\_PER\_00387]** dIf the [application](#page-9-4) registered a function using [ara::per:-](#page-72-3) [:RegisterApplicationDataUpdateCallback](#page-72-3), and if the [Persistency](#page-9-1) had to update at least one of its [storages](#page-10-0) according to [\[SWS\\_PER\\_00386\]](#page-52-3), it shall compare the [Executable](#page-151-0).[version](#page-151-3) in the [manifest](#page-9-11) against the stored version. If the version in the [manifest](#page-9-11) is higher than the stored version, the [Persistency](#page-9-1) shall call the registered function for each [storage](#page-10-0) that was updated according to [\[SWS\\_PER\\_00386\]](#page-52-3).c

The function registered by the [application](#page-9-4) using [ara::per::RegisterAppli](#page-72-3)[cationDataUpdateCallback](#page-72-3) can be used by the [application](#page-9-4) to update [ele](#page-9-10)[ments](#page-9-10) of a [storage](#page-10-0) manually. The [storage](#page-10-0) is identified by the ara::core::InstanceSpecifier provided to this function. The [application](#page-9-4) might then, based on the [Executable](#page-151-0).[version](#page-151-3) of the stored data provided as second argument to the

53 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

this [Process](#page-165-0) and then update the data.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

[\[SWS\\_PER\\_00251\]](#page-49-0) and [\[SWS\\_PER\\_00380\]](#page-49-1).

[Name](#page-158-6).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

created.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

fers.c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00012\)](#page-26-1)*

<span id="page-52-0"></span>**7.2.6.2 Update of Persistent Data**

*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

Invalid [manifests](#page-9-11) should be rejected by the tooling.

described in [paragraph](#page-53-0) [7.2.6.2.1](#page-53-0) and [paragraph](#page-55-0) [7.2.6.2.2.](#page-55-0)

function, read in the stored data in the old format or with the old type, convert the data, and store it again with the new format or new type expected by the current version.

Example: Version 1 of the [application](#page-9-4) stored the maximum speed in mph as uint8, but version 2 expects the maximum speed in km/h as uint16. The update callback function will then see that a [Key-Value Storage](#page-9-6) from version 1 of the [Executable](#page-151-0) has been updated to the current version, and can read in the old maximum speed by [ara::per::KeyValueStorage::GetValue](#page-100-3) as uint8, convert it, and store it as uint16 with [ara::per::KeyValueStorage::SetValue](#page-101-2) after removing the old

In case the [redundancy](#page-9-13) configuration or the configuration of encryption and authentication of the updated [manifest](#page-9-11) differs from the old [manifest](#page-9-11), special care has to

<span id="page-53-3"></span>**[SWS\_PER\_00560]** dDuring the update, when the old [storage](#page-10-0) is read, [Persis](#page-9-1)[tency](#page-9-1) shall check the [redundancy](#page-9-13) according to the information stored in the [meta](#page-9-15)

<span id="page-53-4"></span>**[SWS\_PER\_00561]** dWhen the [storage](#page-10-0) is persisted after the update, [Persistency](#page-9-1) shall use the [redundancy](#page-9-13) configured in the [manifest](#page-9-11), and store the information about the used [redundancy](#page-9-13) in the [meta data](#page-9-15) of the [storage](#page-10-0).c*[\(RS\\_PER\\_00008,](#page-24-1)*

Please note that this means that in some situations redundant information might become obsolete and can be removed, e.g. when the new [manifest](#page-9-11) has a lower [n](#page-164-5) for

<span id="page-53-1"></span>**[SWS\_PER\_00562]** dDuring the update, when the old [storage](#page-10-0) is read, [Persis](#page-9-1)[tency](#page-9-1) shall decrypt and verify the signature of the [storage](#page-10-0) or the [elements](#page-9-10) of the [storage](#page-10-0) according to the information stored in the [meta data](#page-9-15) of the [storage](#page-10-0).c

<span id="page-53-2"></span>**[SWS\_PER\_00563]** dWhen the [storage](#page-10-0) is persisted after the update, [Persistency](#page-9-1) shall encrypt and sign the [storage](#page-10-0) or the [elements](#page-9-10) of the [storage](#page-10-0) as configured in the [manifest](#page-9-11), and store the information about the used keys and algorithms in the [meta data](#page-9-15) of the [storage](#page-10-0).c*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

<span id="page-53-5"></span>**[SWS\_PER\_00388]** dWhen a new [PortPrototype](#page-165-1) typed by a [PersistencyKey-](#page-161-0)[ValueStorageInterface](#page-161-0) is detected in an updated [manifest](#page-9-11), the [Persistency](#page-9-1) shall create a [Key-Value Storage](#page-9-6) as specified in [\[SWS\\_PER\\_00383\]](#page-50-6).c*[\(RS\\_PER\\_-](#page-25-0)*

<span id="page-53-6"></span>**[SWS\_PER\_00389]** dWhen a [PortPrototype](#page-165-1) typed by a [PersistencyKeyVal](#page-161-0)[ueStorageInterface](#page-161-0) is missing in an updated [manifest](#page-9-11), the [Persistency](#page-9-1) shall remove the corresponding [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_-](#page-26-2)*

54 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[data](#page-9-15) of the [storage](#page-10-0).c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

value with [ara::per::KeyValueStorage::RemoveKey](#page-102-2).

be taken to keep the data consistent and readable.

*[RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

[PersistencyRedundancyMOutOfN](#page-164-0).

<span id="page-53-0"></span>**7.2.6.2.1 Update of Key-Value Storage**

*[00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

*[00013\)](#page-26-2)*

*[\(RS\\_PER\\_00005,](#page-24-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

<span id="page-54-2"></span>**[SWS\_PER\_00390]** dWhen a [PersistencyKeyValueStorageInterface](#page-161-0)[.](#page-161-3) [dataElement](#page-161-3) and/or a [PersistencyKeyValueStorage](#page-161-1).[keyValuePair](#page-161-4) with a new [key](#page-9-14) is detected in an updated [manifest](#page-9-11) for which the [update strategy](#page-10-3) is not [delete](#page-158-4), the [Persistency](#page-9-1) shall create a new entry in the [Key-Value Storage](#page-9-6) as specified in [\[SWS\\_PER\\_00252\]](#page-50-4), [\[SWS\\_PER\\_00253\]](#page-51-1), [\[SWS\\_PER\\_00254\]](#page-51-2), and

<span id="page-54-3"></span>**[SWS\_PER\_00391]** dWhen an existing [key-value pair](#page-9-8) cannot be associated with any [PersistencyKeyValueStorageInterface](#page-161-0).[dataElement](#page-161-3) or [Persisten](#page-161-1)[cyKeyValueStorage](#page-161-1).[keyValuePair](#page-161-4) in an updated [manifest](#page-9-11), and the update strategy of the [PersistencyKeyValueStorage](#page-161-1) corresponding to the [Key-Value](#page-9-6) [Storage](#page-9-6) is [delete](#page-155-4), the [Persistency](#page-9-1) shall remove that [key-value pair](#page-9-8) from

<span id="page-54-0"></span>**[SWS\_PER\_00275]** dWhen an existing [key-value pair](#page-9-8) can be associated with a [PersistencyKeyValueStorageInterface](#page-161-0).[dataElement](#page-161-3) or [Persis](#page-161-1)[tencyKeyValueStorage](#page-161-1).[keyValuePair](#page-161-4) in an updated [manifest](#page-9-11), and the update strategy is [overwrite](#page-158-3), the [Persistency](#page-9-1) shall replace that [key-value pair](#page-9-8) with the new type and value as specified in [\[SWS\\_PER\\_00254\]](#page-51-2) and [\[SWS\\_PER\\_00384\]](#page-51-4).c

An entry with identical [key](#page-9-14) might be defined both in the [PersistencyKey-](#page-161-0)[ValueStorageInterface](#page-161-0) and the [PersistencyKeyValueStorage](#page-161-1), in which case [\[SWS\\_PER\\_00379\]](#page-48-1) applies. The update strategy is determined according to

<span id="page-54-1"></span>**[SWS\_PER\_00277]** dWhen an existing [key-value pair](#page-9-8) can be associated with a [PersistencyKeyValueStorageInterface](#page-161-0).[dataElement](#page-161-3) or [Persis](#page-161-1)[tencyKeyValueStorage](#page-161-1).[keyValuePair](#page-161-4) in an updated [manifest](#page-9-11), and the update strategy is [delete](#page-158-4), the [Persistency](#page-9-1) shall remove that [key-value pair](#page-9-8) from the

Updated [key-value pairs](#page-9-8) with the update strategy [keepExisting](#page-158-2) will not be touched during an update. [Persistency](#page-9-1) will neither check the [value](#page-10-4) nor the type of

To support the conversion from one [CppImplementationDataType](#page-150-0) to another (or to a different version of the same type) in the function registered using [ara::per::-](#page-72-3) [RegisterApplicationDataUpdateCallback](#page-72-3), [Persistency](#page-9-1) provides the ability to read data types from a [storage](#page-10-0) that are no longer used by the [application](#page-9-4). These types are configured in the [manifest](#page-9-11) as [previousDataType](#page-160-4) of a [Persis](#page-160-5)[tencyKeyValueDataTypeMapping](#page-160-5) that references a currently used type as [cur-](#page-160-6)

1. An existing data type has been modified for the new [application](#page-9-4). The data

55 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00384\]](#page-51-4).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

the [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

the existing entry.

[rentDataType](#page-160-6).

[\[SWS\\_PER\\_00251\]](#page-49-0) and [\[SWS\\_PER\\_00380\]](#page-49-1).

type still uses the same identifier.

[Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

There are two scenarios in which such a conversion is necessary:

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-49-0).

2. A new data type was introduced that replaces a data type that is no longer used

in the new [application](#page-9-4). The two data types have different identifiers.

<span id="page-55-6"></span>**[SWS\_PER\_CONSTR\_00005]** dIn case an existing data type is changed in a new [ap](#page-9-4)[plication](#page-9-4), [Persistency](#page-9-1) expects [PersistencyKeyValueDataTypeMapping](#page-160-5)s referring to a copy of the old data type as [previousDataType](#page-160-4) and the new data type as [currentDataType](#page-160-6). The name of the old data type shall be formed as follows:

<[PersistencyKeyValueDataTypeMapping](#page-160-5).[currentDataType](#page-160-6).[shortName](#page-167-0)>\_[<](#page-160-5) [PersistencyKeyValueDataTypeMapping](#page-160-5).[previousExecutableVersion](#page-160-7)>.c

<span id="page-55-2"></span>**[SWS\_PER\_00392]** dWhen a new [PortPrototype](#page-165-1) typed by a [Persistency-](#page-159-0)[FileStorageInterface](#page-159-0) is detected in an updated [manifest](#page-9-11), the [Persistency](#page-9-1) shall create a [File Storage](#page-9-5) as specified in [\[SWS\\_PER\\_00385\]](#page-51-5).c*[\(RS\\_PER\\_00010,](#page-25-0)*

<span id="page-55-3"></span>**[SWS\_PER\_00393]** dWhen a [PortPrototype](#page-165-1) typed by a [PersistencyFileStor](#page-159-0)[ageInterface](#page-159-0) is missing in an updated [manifest](#page-9-11), the [Persistency](#page-9-1) shall remove

<span id="page-55-4"></span>**[SWS\_PER\_00394]** dWhen a [PersistencyFileStorageInterface](#page-159-0).[fileEle](#page-159-6)[ment](#page-159-6) and/or [PersistencyFileStorage](#page-159-1).[file](#page-159-7) with a new [file name](#page-9-12) is detected in an updated [manifest](#page-9-11) for which the [update strategy](#page-10-3) is not [delete](#page-158-4), the [Persistency](#page-9-1) shall create a new [file](#page-9-9) in the [File Storage](#page-9-5) as specified in [\[SWS\\_PER\\_00265\]](#page-51-3), [\[SWS\\_PER\\_00266\]](#page-52-1), and [\[SWS\\_PER\\_00267\]](#page-52-2).c*[\(RS\\_PER\\_00010,](#page-25-0)*

<span id="page-55-5"></span>**[SWS\_PER\_00395]** dWhen an existing [file](#page-9-9) cannot be associated with any [Per](#page-159-0)[sistencyFileStorageInterface](#page-159-0).[fileElement](#page-159-6) or [PersistencyFileStor](#page-159-1)[age](#page-159-1).[file](#page-159-7) in an updated [manifest](#page-9-11), and the update strategy of the [Persistency-](#page-159-1)[FileStorage](#page-159-1) corresponding to the [File Storage](#page-9-5) is [delete](#page-155-4), the [Persistency](#page-9-1) shall remove that [file](#page-9-9) from the [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

<span id="page-55-1"></span>**[SWS\_PER\_00281]** dWhen an existing [file](#page-9-9) can be associated with a [Persisten](#page-159-0)[cyFileStorageInterface](#page-159-0).[fileElement](#page-159-6) or [PersistencyFileStorage](#page-159-1).[file](#page-159-7) in an updated [manifest](#page-9-11), and the update strategy is [overwrite](#page-158-3), the [Persis](#page-9-1)[tency](#page-9-1) shall replace the content of that [file](#page-9-9) with the new content as specified in

A [file](#page-9-9) with the same [file name](#page-9-12) might be defined both in the [Persisten](#page-159-0)[cyFileStorageInterface](#page-159-0) and the [PersistencyFileStorage](#page-159-1), in which case [\[SWS\\_PER\\_00379\]](#page-48-1) applies. The update strategy is determined according to

56 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

the corresponding [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-49-0).

[\[SWS\\_PER\\_00267\]](#page-52-2).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

[\[SWS\\_PER\\_00251\]](#page-49-0) and [\[SWS\\_PER\\_00380\]](#page-49-1).

*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

<span id="page-55-0"></span>**7.2.6.2.2 Update of File Storage**

*[RS\\_PER\\_00013\)](#page-26-2)*

*[RS\\_PER\\_00013\)](#page-26-2)*

<span id="page-56-3"></span>**[SWS\_PER\_00283]** dWhen an existing [file](#page-9-9) can be associated with a [Persisten](#page-159-0)[cyFileStorageInterface](#page-159-0).[fileElement](#page-159-6) or [PersistencyFileStorage](#page-159-1).[file](#page-159-7) in an updated [manifest](#page-9-11), and the update strategy is [delete](#page-158-4), the [Persistency](#page-9-1) shall remove that [file](#page-9-9) from the [File Storage](#page-9-5).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00013\)](#page-26-2)*

Updated [files](#page-9-9) with the update strategy [keepExisting](#page-158-2) will not be touched during

After installation and update, [Persistency](#page-9-1) will usually be called with [ara::per::-](#page-73-2) [UpdatePersistency](#page-73-2) within the verification phase of the [application](#page-9-4). When this succeeded, the [application](#page-9-4) will be finalized by Update and Configuration Management and then started again in normal execution mode. In this case, [Per](#page-9-1)[sistency](#page-9-1) should remove any backups that were created during a preceding update.

<span id="page-56-5"></span>**[SWS\_PER\_00446]** dWhen a [storage](#page-10-0) is opened by the [application](#page-9-4), and [ara:-](#page-73-2) [:per::UpdatePersistency](#page-73-2) has not been called since [Persistency](#page-9-1) was initialized, the [Persistency](#page-9-1) shall compare the [PersistencyDeployment](#page-156-0).[version](#page-156-6) in the [manifest](#page-9-11) against the stored version. If the two versions are identical, the [Per-](#page-9-1)

<span id="page-56-4"></span>**[SWS\_PER\_00396]** dWhen a [storage](#page-10-0) is opened by the [application](#page-9-4), the [Per](#page-9-1)[sistency](#page-9-1) shall compare the [PersistencyDeployment](#page-156-0).[version](#page-156-6) in the [manifest](#page-9-11) against the stored version. If the version in the [manifest](#page-9-11) is lower than the stored version, the [Persistency](#page-9-1) shall compare the version in the [manifest](#page-9-11) against the version stored in backup data. If the versions match, the [Persistency](#page-9-1) shall restore the backup. Otherwise, it shall remove all [storages](#page-10-0), and re-install the [persistent](#page-9-16)

[Persistency](#page-9-1) is not able to remove its own data when the Update and Configuration Management removes an [application](#page-9-4), because the [application](#page-9-4) will not be executed in this case, and therefore [Persistency](#page-9-1) does not run. On the other hand, the Update and Configuration Management may use the information in the [manifest](#page-9-11) ([ProcessToMachineMapping](#page-166-1).[persistencyCentralStorageURI](#page-166-2)

57 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[sistency](#page-9-1) shall remove all backup data of the [storage](#page-10-0).c*[\(RS\\_PER\\_00016\)](#page-26-4)*

Initialization of [persistent data](#page-9-16) is described in [subsubsection](#page-50-0) [7.2.6.1.](#page-50-0)

Update of [persistent data](#page-9-16) is described in [subsubsection](#page-52-0) [7.2.6.2.](#page-52-0)

<span id="page-56-1"></span>**7.2.6.4 Roll-Back of Persistent Data after Failed Update**

[data](#page-9-16) from the [manifest](#page-9-11).c*[\(RS\\_PER\\_00014\)](#page-26-3)*

<span id="page-56-2"></span>**7.2.6.5 Removal of Persistent Data**

an update. [Persistency](#page-9-1) will not check the content of the existing [file](#page-9-9).

<span id="page-56-0"></span>**7.2.6.3 Finalization of Persistent Data after Successful Update**

and [PersistencyDeployment](#page-156-0).[deploymentUri](#page-156-5)) to obtain the locations of [per-](#page-9-16)

58 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[sistent data](#page-9-16), and, if it has access to the locations, remove it.

<span id="page-58-0"></span>**7.2.7 Resource Management Concepts**

[tencyInterface](#page-159-2).[minimumSustainedSize](#page-159-8).

[storage](#page-10-0).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00011\)](#page-26-5)*

[Deployment](#page-156-0).[maximumAllowedSize](#page-156-2).

priate measures.

measures.

sometimes very difficult.

The [Persistency](#page-9-1) supports configuration of both an upper and a lower limit for the

The lower limit may already be defined by the application developer using [Persis-](#page-159-2)

During deployment, the integrator may update the lower limit using [PersistencyDe](#page-156-0)[ployment](#page-156-0).[minimumSustainedSize](#page-156-3) and add an upper limit using [Persistency-](#page-156-0)

<span id="page-58-1"></span>**[SWS\_PER\_00320]** dThe [Persistency](#page-9-1) shall ensure that the space configured by [PersistencyDeployment](#page-156-0).[minimumSustainedSize](#page-156-3) is always available for the

One possibility to achieve this would be to initially allocate the minimum size during deployment, and never reduce the size below this value when [persistent data](#page-9-16) is removed. But the implementation of the [Persistency](#page-9-1) is free to chose other appro-

<span id="page-58-2"></span>**[SWS\_PER\_00321]** dThe [Persistency](#page-9-1) shall ensure that the space actually allocated by a [storage](#page-10-0) never surpasses the amount configured by [PersistencyDeploy-](#page-156-0)

This could be ensured by supervising all write accesses to [persistent data](#page-9-16). But again, the implementation of the [Persistency](#page-9-1) is free to chose other appropriate

The [application](#page-9-4) can also poll the amount of storage space currently occupied by a complete [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) by using [ara::per::GetCur](#page-95-3)[rentKeyValueStorageSize](#page-95-3) or [ara::per::GetCurrentFileStorageSize](#page-111-4), respectively. Naturally, the returned values will not drop below a configured minimum size ([PersistencyDeployment](#page-156-0).[minimumSustainedSize](#page-156-3)) or rise above a config-

<span id="page-58-3"></span>**[SWS\_PER\_00491]** d[ara::per::GetCurrentKeyValueStorageSize](#page-95-3) shall return the total size of the storage space currently allocated to a [Key-Value Storage](#page-9-6), including administrative data (apart from data stored in [ProcessToMachineMap](#page-166-1)[ping](#page-166-1).[persistencyCentralStorageURI](#page-166-2)), redundant data, and backup data. The reported size may be inaccurate if the [Key-Value Storage](#page-9-6) is currently open, or if another operation is currently being executed on the same [storage](#page-10-0).c*[\(RS\\_PER\\_00011\)](#page-26-5)*

The inaccuracy is mainly due to the fact that [meta data](#page-9-15) of the [storage](#page-10-0) is only updated when the [storage](#page-10-0) is fully synchronized, and predicting the [meta data](#page-9-15) size is

<span id="page-58-4"></span>**[SWS\_PER\_00492]** d[ara::per::GetCurrentFileStorageSize](#page-111-4) shall return the total size of the storage space currently allocated to a [File Storage](#page-9-5), including administrative data (apart from data stored in [ProcessToMachineMapping](#page-166-1).[persis](#page-166-2)[tencyCentralStorageURI](#page-166-2)), all its [files](#page-9-9), redundant data, and backup data. The

59 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

ured maximum size ([PersistencyDeployment](#page-156-0).[maximumAllowedSize](#page-156-2)).

[ment](#page-156-0).[maximumAllowedSize](#page-156-2).c*[\(RS\\_PER\\_00010,](#page-25-0) [RS\\_PER\\_00011\)](#page-26-5)*

resources used by a [Key-Value Storage](#page-9-6) or a [File Storage](#page-9-5).

reported size may be inaccurate if the [File Storage](#page-9-5) is currently open, or if another

60 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

operation is currently being executed on the same [storage](#page-10-0).c*[\(RS\\_PER\\_00011\)](#page-26-5)*

<span id="page-60-0"></span>**7.3 Key-Value Storage specific Features**

Deinitialize is called.

[\[SWS\\_PER\\_00410\]](#page-31-6) applies.

*[\(RS\\_PER\\_00002\)](#page-22-1)*

[ingChanges](#page-106-4).

*[\(RS\\_PER\\_00003\)](#page-23-0)*

sists all changes done by any thread.

within this call.c*[\(RS\\_PER\\_00001\)](#page-22-0)*

To access a [Key-Value Storage](#page-9-6), the [application](#page-9-4) has to call [ara::per::-](#page-92-3) [OpenKeyValueStorage](#page-92-3) with the ara::core::InstanceSpecifier derived from the [manifest](#page-9-11) (a [shortName](#page-167-0) path from the [Executable](#page-151-0) to a [PortPrototype](#page-165-1) or a mapping derived from [FunctionalClusterInteractsWithFunctionalClus](#page-151-4)[terMapping](#page-151-4)). This call will return an [ara::per::SharedHandle](#page-78-5) of an [ara::](#page-96-5) [per::KeyValueStorage](#page-96-5). The [Key-Value Storage](#page-9-6) is closed when the [ara::](#page-78-5) [per::SharedHandle](#page-78-5) and all of its copies go out of scope, or when ara::core::-

<span id="page-60-2"></span>**[SWS\_PER\_00506]** dWhen [ara::per::OpenKeyValueStorage](#page-92-3) is called, and [Persistency](#page-9-1) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-31-4), [Persis](#page-9-1)[tency](#page-9-1) shall create a temporary storage that provides access to the [Key-Value](#page-9-6) [Storage](#page-9-6) identified by the ara::core::InstanceSpecifier, and shall create and return an [ara::per::SharedHandle](#page-78-5) of an [ara::per::KeyValueStorage](#page-96-5).c

If [ara::per::OpenKeyValueStorage](#page-92-3) is called without proper initialization,

All operations on a [Key-Value Storage](#page-9-6) will be done in a temporary storage created during the call to [ara::per::OpenKeyValueStorage](#page-92-3), which the [applica](#page-9-4)[tion](#page-9-4) can persist using [ara::per::KeyValueStorage::SyncToStorage](#page-106-5), or reset to the last stored state with [ara::per::KeyValueStorage::DiscardPend-](#page-106-4)

Therefore, if the [Key-Value Storage](#page-9-6) is just destructed (also implicitly when the [Process](#page-165-0) terminates), the [Key-Value Storage](#page-9-6) is not updated, and the next time the [Key-Value Storage](#page-9-6) is accessed, the [application](#page-9-4) will see the last saved state.

<span id="page-60-3"></span>**[SWS\_PER\_00331]** dModifications of a [Key-Value Storage](#page-9-6) that have not been persisted with a call to [ara::per::KeyValueStorage::SyncToStorage](#page-106-5) shall be discarded when the [Key-Value Storage](#page-9-6) is closed or the system is restarted, just as if [ara::per::KeyValueStorage::DiscardPendingChanges](#page-106-4) had been called.c

Changes done by any thread (using a copy of the [ara::per::SharedHandle](#page-78-5)) will be immediately visible in all other threads. This also applies to [ara::per::KeyVal](#page-106-4)[ueStorage::DiscardPendingChanges](#page-106-4), which resets the [key-value pairs](#page-9-8) in all threads, and to [ara::per::KeyValueStorage::SyncToStorage](#page-106-5), which per-

<span id="page-60-1"></span>**[SWS\_PER\_00494]** dWhen [ara::per::KeyValueStorage::SyncToStorage](#page-106-5) is called, [Persistency](#page-9-1) shall store all changes permanently that have been done to the [Key-Value Storage](#page-9-6) since the last call to this method or since the [Key-Value](#page-9-6) [Storage](#page-9-6) was opened. [Persistency](#page-9-1) shall also update any configured [redundancy](#page-9-13)

61 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The handling of [redundancy](#page-9-13) is described in detail in [subsection](#page-40-0) [7.2.5.](#page-40-0)

<span id="page-61-0"></span>**[SWS\_PER\_00495]** dWhen [ara::per::KeyValueStorage::DiscardPend](#page-106-4)[ingChanges](#page-106-4) is called, [Persistency](#page-9-1) shall reset the [Key-Value Storage](#page-9-6) to the last persisted state, which is the state after the last call to [ara::per::Key-](#page-106-5)[ValueStorage::SyncToStorage](#page-106-5) or after opening the [Key-Value Storage](#page-9-6).c

Single [key-value pairs](#page-9-8) of the [Key-Value Storage](#page-9-6) are accessed using [ara:-](#page-100-3) [:per::KeyValueStorage::GetValue](#page-100-3) and [ara::per::KeyValueStorage::-](#page-101-2) [SetValue](#page-101-2). [ara::per::KeyValueStorage::SetValue](#page-101-2) may also be used to cre-

<span id="page-61-5"></span>**[SWS\_PER\_00496]** dWhen [ara::per::KeyValueStorage::GetValue](#page-100-3) is called, [Persistency](#page-9-1) shall first check whether the [key-value pair](#page-9-8) is present in the temporary storage, and otherwise return directly with [kKeyNotFound](#page-86-13).c*[\(RS\\_PER\\_00002,](#page-22-1)*

<span id="page-61-6"></span>**[SWS\_PER\_00497]** dWhen [ara::per::KeyValueStorage::GetValue](#page-100-3) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall check whether the templated data type matches the stored data type, and otherwise return directly with

<span id="page-61-7"></span>**[SWS\_PER\_00498]** dWhen [ara::per::KeyValueStorage::GetValue](#page-100-3) is called for an existing [key-value pair](#page-9-8) with the correct templated data type, [Persistency](#page-9-1) shall return the stored [value](#page-10-4) of the [key-value pair](#page-9-8), or, if the [value](#page-10-4) was recently changed by [ara::per::KeyValueStorage::SetValue](#page-101-2) (also in another thread),

<span id="page-61-1"></span>**[SWS\_PER\_00499]** dWhen [ara::per::KeyValueStorage::SetValue](#page-101-2) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall check whether the templated data type matches the stored data type, and otherwise return directly with

<span id="page-61-4"></span>**[SWS\_PER\_00534]** dWhen [ara::per::KeyValueStorage::SetValue](#page-101-2) is called for an existing [key-value pair](#page-9-8) with the correct templated data type, [Persistency](#page-9-1) shall store the new [value](#page-10-4) of the [key-value pair](#page-9-8) in the temporary storage.c*[\(RS\\_-](#page-22-0)*

<span id="page-61-2"></span>**[SWS\_PER\_00501]** dWhen [ara::per::KeyValueStorage::SetValue](#page-101-2) is called, and the [key-value pair](#page-9-8) does not exist in the temporary storage, [Persistency](#page-9-1) shall create the [key-value pair](#page-9-8) with the templated data type and the provided

To remove a single [key-value pair](#page-9-8), the [application](#page-9-4) may use [ara::per:-](#page-102-2) [:KeyValueStorage::RemoveKey](#page-102-2), while [ara::per::KeyValueStorage::Re](#page-105-2)[moveAllKeys](#page-105-2) empties the [Key-Value Storage](#page-9-6). The type of a [key-value pair](#page-9-8)

<span id="page-61-3"></span>**[SWS\_PER\_00502]** dWhen [ara::per::KeyValueStorage::RemoveKey](#page-102-2) is called, [Persistency](#page-9-1) shall first check whether the [key-value pair](#page-9-8) is present

62 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[kDataTypeMismatch](#page-86-16).c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003\)](#page-23-0)*

this new temporary [value](#page-10-4).c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003\)](#page-23-0)*

[kDataTypeMismatch](#page-86-16).c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00003\)](#page-23-0)*

[value](#page-10-4) in the temporary storage.c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00003\)](#page-23-0)*

may be changed by first removing it, and then creating it with the new type.

*[\(RS\\_PER\\_00001\)](#page-22-0)*

*[RS\\_PER\\_00003\)](#page-23-0)*

ate a [key-value pair](#page-9-8).

*[PER\\_00001,](#page-22-0) [RS\\_PER\\_00003\)](#page-23-0)*

in the temporary storage, and otherwise return directly with [kKeyNotFound](#page-86-13).c

<span id="page-62-4"></span>**[SWS\_PER\_00535]** dWhen [ara::per::KeyValueStorage::RemoveKey](#page-102-2) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall remove the [key-value pair](#page-9-8)

<span id="page-62-3"></span>**[SWS\_PER\_00503]** dWhen [ara::per::KeyValueStorage::RemoveAllKeys](#page-105-2) is called, [Persistency](#page-9-1) shall remove all [key-value pairs](#page-9-8) from the temporary stor-

Finally, the [application](#page-9-4) can check for the existence of a single [key](#page-9-14) with [ara::](#page-98-4) [per::KeyValueStorage::KeyExists](#page-98-4), check the current size of a [value](#page-10-4) using [ara::per::KeyValueStorage::GetCurrentValueSize](#page-99-2), and acquire a list of all currently available [keys](#page-9-14) using [ara::per::KeyValueStorage::GetAllKeys](#page-98-5).

<span id="page-62-5"></span>**[SWS\_PER\_00504]** d[ara::per::KeyValueStorage::KeyExists](#page-98-4) shall return true if the [key](#page-9-14) is present in the temporary storage, otherwise it shall return false.c

<span id="page-62-7"></span>**[SWS\_PER\_00565]** dWhen [ara::per::KeyValueStorage::GetCurrentVal](#page-99-2)[ueSize](#page-99-2) is called, [Persistency](#page-9-1) shall first check whether the [key-value pair](#page-9-8) is present in the temporary [storage](#page-10-0), and otherwise return directly with [kKeyNot-](#page-86-13)

<span id="page-62-8"></span>**[SWS\_PER\_00566]** dWhen [ara::per::KeyValueStorage::GetCurrentVal](#page-99-2)[ueSize](#page-99-2) is called for an existing [key-value pair](#page-9-8), [Persistency](#page-9-1) shall return the

<span id="page-62-6"></span>**[SWS\_PER\_00505]** d[ara::per::KeyValueStorage::GetAllKeys](#page-98-5) shall return an ara::core::Vector of ara::core::String, containing all the [keys](#page-9-14) that are present in the temporary storage. If the temporary storage is empty, an empty ara:-

The [Persistency](#page-9-1) supports the following classes of data types in the functions [ara:-](#page-100-3) [:per::KeyValueStorage::GetValue](#page-100-3) (templated via [T](#page-100-4)), [ara::per::KeyVal](#page-100-5)[ueStorage::GetValue](#page-100-5) with out parameter (templated via [T](#page-100-6)), and [ara::per::-](#page-101-2)

<span id="page-62-1"></span>**[SWS\_PER\_00302]** dThe [Persistency](#page-9-1) shall be able to store all data types described

<span id="page-62-2"></span>**[SWS\_PER\_00303]** dThe [Persistency](#page-9-1) shall be able to store serialized binary data in a [Key-Value Storage](#page-9-6). [Persistency](#page-9-1) shall accept serialized binary data in the form of an ara::core::Vector of ara::core::Byte or an ara::core::Span

63 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[KeyValueStorage::SetValue](#page-101-2) (templated via [T](#page-101-3)) of a [Key-Value Storage](#page-9-6).

from the temporary storage.c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00003\)](#page-23-0)*

age, resulting in an empty [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00001\)](#page-22-0)*

*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00003\)](#page-23-0)*

*[\(RS\\_PER\\_00003\)](#page-23-0)*

[Found](#page-86-13).c*[\(RS\\_PER\\_00003\)](#page-23-0)*

current size of its [value](#page-10-4).c*[\(RS\\_PER\\_00003\)](#page-23-0)*

:core::Vector shall be returned.c*[\(RS\\_PER\\_00003\)](#page-23-0)*

<span id="page-62-0"></span>**7.3.1 Supported Data Types in Key-Value Storages**

in [\[10\]](#page-11-12) in a [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00001\)](#page-22-0)*

of ara::core::Byte.c*[\(RS\\_PER\\_00001\)](#page-22-0)*

This allows the [application](#page-9-4) to store custom data types.

[GetValue](#page-100-5) with out parameter.

*[PER\\_00010\)](#page-25-0)*

Please note that an ara::core::Span of ara::core::Byte cannot be returned by [ara::per::KeyValueStorage::GetValue](#page-100-3). It can only be passed in to [ara:-](#page-101-2) [:per::KeyValueStorage::SetValue](#page-101-2) and [ara::per::KeyValueStorage::-](#page-100-5)

<span id="page-63-0"></span>**[SWS\_PER\_00304]** dThe [Persistency](#page-9-1) shall be able to store all [CppImple](#page-150-0)[mentationDataType](#page-150-0)s referenced by [PersistencyKeyValueStorageInter](#page-161-0)[face](#page-161-0).[dataTypeForSerialization](#page-161-7) or as [PersistencyKeyValueStorageIn](#page-161-0)[terface](#page-161-0).[dataElement](#page-161-3) in the application design of a [PersistencyKeyVal](#page-161-1)[ueStorage](#page-161-1) in the corresponding [Key-Value Storage](#page-9-6).c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_-](#page-25-0)*

The definitions of these data types are generated as described in [\[11\]](#page-11-13). Typically,

64 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[Persistency](#page-9-1) will generate serializers and deserializers for these types.

<span id="page-64-0"></span>**7.4 File Storage specific Features**

[dle](#page-78-5) of an [ara::per::FileStorage](#page-116-6).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

tialize is called.

*[00004\)](#page-23-1)*

remove any [file](#page-9-9).

*[\(RS\\_PER\\_00004\)](#page-23-1)*

[\[SWS\\_PER\\_00410\]](#page-31-6) applies.

To access a [File Storage](#page-9-5), the [application](#page-9-4) has to call [ara::per::Open-](#page-108-3)[FileStorage](#page-108-3) with the ara::core::InstanceSpecifier derived from the [man](#page-9-11)[ifest](#page-9-11) (a [shortName](#page-167-0) path from the [Executable](#page-151-0) to a [PortPrototype](#page-165-1) or a mapping derived from [FunctionalClusterInteractsWithFunctionalClus](#page-151-4)[terMapping](#page-151-4)). This call will return an [ara::per::SharedHandle](#page-78-5) of an [ara:-](#page-116-6) [:per::FileStorage](#page-116-6). The [File Storage](#page-9-5) is closed when the [ara::per::-](#page-78-5) [SharedHandle](#page-78-5) and all of its copies go out of scope, or when ara::core::Deini-

<span id="page-64-1"></span>**[SWS\_PER\_00507]** dWhen [ara::per::OpenFileStorage](#page-108-3) is called, and [Persis](#page-9-1)[tency](#page-9-1) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-31-4), [Persistency](#page-9-1) shall create the necessary structures to access the [File Storage](#page-9-5) identified by the ara:- :core::InstanceSpecifier, and create and return an [ara::per::SharedHan-](#page-78-5)

If [ara::per::OpenFileStorage](#page-108-3) is called without proper initialization,

To check for the existence of a single [file](#page-9-9), the [application](#page-9-4) may call [ara:-](#page-119-2) [:per::FileStorage::FileExists](#page-119-2), and [ara::per::FileStorage::GetAll-](#page-118-5)[FileNames](#page-118-5) will return a list of all currently available [files](#page-9-9) of the [File Storage](#page-9-5).

<span id="page-64-2"></span>**[SWS\_PER\_00508]** d[ara::per::FileStorage::FileExists](#page-119-2) shall return true if the [file](#page-9-9) is present in the [File Storage](#page-9-5), otherwise it shall return false.c*[\(RS\\_PER\\_-](#page-23-1)*

<span id="page-64-3"></span>**[SWS\_PER\_00509]** d[ara::per::FileStorage::GetAllFileNames](#page-118-5) shall return an ara::core::Vector of ara::core::String, containing the [file names](#page-9-12) of all the [files](#page-9-9) that are present in the [File Storage](#page-9-5). If the [File Storage](#page-9-5) is empty,

[Files](#page-9-9) may be have been installed with the [application](#page-9-4) or may have been created during an update. To create new [files](#page-9-9), the [application](#page-9-4) may use [ara:-](#page-123-2) [:per::FileStorage::OpenFileReadWrite](#page-123-2) or [ara::per::FileStorage::-](#page-128-1) [OpenFileWriteOnly](#page-128-1), and it can use [ara::per::FileStorage::DeleteFile](#page-118-4) to

<span id="page-64-4"></span>**[SWS\_PER\_00510]** dWhen [ara::per::FileStorage::DeleteFile](#page-118-4) is called, [Persistency](#page-9-1) shall first check whether the [file](#page-9-9) is present in the [File Storage](#page-9-5),

<span id="page-64-5"></span>**[SWS\_PER\_00511]** dWhen [ara::per::FileStorage::DeleteFile](#page-118-4) is called for an existing [file](#page-9-9), [Persistency](#page-9-1) shall remove the [file](#page-9-9) from the [File Storage](#page-9-5).c

To access a [file](#page-9-9) of a [File Storage](#page-9-5), the [application](#page-9-4) has to call [ara::per:-](#page-123-2) [:FileStorage::OpenFileReadWrite](#page-123-2), [ara::per::FileStorage::OpenFil](#page-126-2)[eReadOnly](#page-126-2), or [ara::per::FileStorage::OpenFileWriteOnly](#page-128-1) with the [file](#page-9-12)

65 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

an empty ara::core::Vector shall be returned.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

and otherwise return directly with [kFileNotFound](#page-86-14).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

[name](#page-9-12) of the [file](#page-9-9). These calls will return an [ara::per::UniqueHandle](#page-82-5) of an

<span id="page-65-0"></span>**[SWS\_PER\_00551]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-126-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-127-2) with [ara::per::OpenMode](#page-111-5) or [ara::per::FileStorage::OpenFileReadOnly](#page-127-3) with [ara::per::OpenMode](#page-111-5) and separate buffer) is called, [Persistency](#page-9-1) shall first check whether the [file](#page-9-9) is present in the [File Storage](#page-9-5), and otherwise return di-

<span id="page-65-1"></span>**[SWS\_PER\_00552]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-127-2) with [ara::per::OpenMode](#page-111-5) (or the overloaded version [ara::per::FileStorage::-](#page-127-3) [OpenFileReadOnly](#page-127-3) with [ara::per::OpenMode](#page-111-5) and separate buffer) is called, [Persistency](#page-9-1) shall first check whether the provided mode consists only of either [kAtTheBeginning](#page-111-6) or [kAtTheEnd](#page-112-4), and otherwise return directly with [kInvali-](#page-87-9)

<span id="page-65-3"></span>**[SWS\_PER\_00512]** dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-126-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-127-2) with [ara::per::OpenMode](#page-111-5) or [ara::per::FileStorage::OpenFileReadOnly](#page-127-3) with [ara::per::OpenMode](#page-111-5) and separate buffer) is called for an existing [file](#page-9-9) and with a valid [ara::per::OpenMode](#page-111-5), [Persistency](#page-9-1) shall create the necessary structures to access the [file](#page-9-9) identified by the [file name](#page-9-12), and create and return an [ara::per::UniqueHandle](#page-82-5) of an [ara::per::ReadAccessor](#page-132-5).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-65-2"></span>**[SWS\_PER\_00553]** dWhen [ara::per::FileStorage::OpenFileRead-](#page-124-1)[Write](#page-124-1) with [ara::per::OpenMode](#page-111-5) or [ara::per::FileStorage::Open-](#page-129-1)[FileWriteOnly](#page-129-1) with [ara::per::OpenMode](#page-111-5) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadWrite](#page-125-1) with [ara::per::OpenMode](#page-111-5) and separate buffer or [ara::per::FileStorage::OpenFileWriteOnly](#page-130-1) with [ara::per::OpenMode](#page-111-5) and separate buffer) is called, [Persistency](#page-9-1) shall first check whether the provided mode contains either [kAtTheBeginning](#page-111-6), possibly combined with [kTruncate](#page-112-5) and [kAppend](#page-112-6), or [kAtTheEnd](#page-112-4), possibly combined with [kAppend](#page-112-6), or only [kTruncate](#page-112-5). Otherwise, the call shall return directly with [kInvalidOpenMode](#page-87-9).c

<span id="page-65-4"></span>**[SWS\_PER\_00513]** dWhen [ara::per::FileStorage::OpenFileReadWrite](#page-123-2) or [ara::per::FileStorage::OpenFileWriteOnly](#page-128-1) (or one of their overloaded versions [ara::per::FileStorage::OpenFileReadWrite](#page-124-1) with [ara:-](#page-111-5) [:per::OpenMode](#page-111-5), [ara::per::FileStorage::OpenFileReadWrite](#page-125-1) with [ara::per::OpenMode](#page-111-5) and separate buffer, [ara::per::FileStorage::Open-](#page-129-1)[FileWriteOnly](#page-129-1) with [ara::per::OpenMode](#page-111-5), or [ara::per::FileStorage::-](#page-130-1) [OpenFileWriteOnly](#page-130-1) with [ara::per::OpenMode](#page-111-5) and separate buffer) are called with a valid [ara::per::OpenMode](#page-111-5), [Persistency](#page-9-1) shall create the necessary structures to access the [file](#page-9-9) identified by the [file name](#page-9-12), and create and return an [ara::per::UniqueHandle](#page-82-5) of an [ara::per::ReadWriteAccessor](#page-142-7).c

66 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[ara::per::ReadAccessor](#page-132-5) or [ara::per::ReadWriteAccessor](#page-142-7).

rectly with [kFileNotFound](#page-86-14).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

[dOpenMode](#page-87-9).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

*[\(RS\\_AP\\_00128\)](#page-17-0)*

*[\(RS\\_PER\\_00004\)](#page-23-1)*

The [file](#page-9-9) is closed when the [ara::per::UniqueHandle](#page-82-5) goes out of scope, or when

<span id="page-66-0"></span>**[SWS\_PER\_00457]** dWhen a [file](#page-9-9) is closed, [Persistency](#page-9-1) shall ensure that all changes to the [file](#page-9-9) are persisted. This does not need to be done immediately like when [ara::per::ReadWriteAccessor::SyncToFile](#page-142-6) is called, but may happen at a later time, latest when the [file](#page-9-9) is opened again, or ara::core::Deinitial-

Some of the overloads of the [file](#page-9-9) opening functions receive an [ara::per::Open-](#page-111-5)[Mode](#page-111-5) as an argument. OpenModes can be combined using the operators "|" and "|=".

<span id="page-66-1"></span>**[SWS\_PER\_00514]** d[ara::per::operator](#page-112-7) "|" and [ara::per::operator](#page-112-8) "|=" take two [ara::per::OpenMode](#page-111-5) arguments and return the combined [ara::per:-](#page-111-5)

All [files](#page-9-9) of [Persistency](#page-9-1) are implicitly readable, even when opened as "write only", which is expressed by [ara::per::ReadWriteAccessor](#page-142-7) inheriting from [ara::](#page-132-5) [per::ReadAccessor](#page-132-5). The [ara::per::ReadAccessor](#page-132-5) class consequently also

<span id="page-66-2"></span>**[SWS\_PER\_00515]** d[ara::per::ReadAccessor::SetPosition](#page-140-4) shall set the [file](#page-9-9) position to the provided position. If the provided position is located outside of the current content of the [file](#page-9-9) (including the position at the end of the [file](#page-9-9)), [ara:-](#page-140-4) [:per::ReadAccessor::SetPosition](#page-140-4) shall keep the previous [file](#page-9-9) position and

<span id="page-66-3"></span>**[SWS\_PER\_00516]** d[ara::per::ReadAccessor::MovePosition](#page-141-5) shall move the [file](#page-9-9) position to offset bytes according to the provided origin. If the new position would be located outside of the current content of the [file](#page-9-9) (including the position at the end of the [file](#page-9-9)), [ara::per::ReadAccessor::MovePosition](#page-141-5) shall keep the previous

<span id="page-66-4"></span>**[SWS\_PER\_00517]** d[ara::per::ReadAccessor::GetPosition](#page-140-5) shall return the current read/write position in the [file](#page-9-9). In the case of an empty [file](#page-9-9), the position

<span id="page-66-5"></span>**[SWS\_PER\_00518]** d[ara::per::ReadAccessor::IsEof](#page-141-4) shall return true if the position is the last possible position in the [file](#page-9-9), i.e. the position directly after the

[ara::per::ReadAccessor::IsEof](#page-141-4) will return true if the current position corresponds to the total [file](#page-9-9) size, which can be obtained separately using [ara::per::-](#page-139-4)

<span id="page-66-6"></span>**[SWS\_PER\_00519]** d[ara::per::ReadAccessor::GetSize](#page-139-4) shall return the cur-

[Persistency](#page-9-1) does not care whether the content of a [file](#page-9-9) is text or some binary data, and therefore offers separate methods to access the [file](#page-9-9) content as text or as

67 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

last character in the [file](#page-9-9), or 0 in case the [file](#page-9-9) is empty.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

[file](#page-9-9) position and return [kInvalidPosition](#page-86-17).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

ara::core::Deinitialize is called.

ize is called.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

[:OpenMode](#page-111-5).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

offers the methods related to [file](#page-9-9) positions.

return [kInvalidPosition](#page-86-17).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

shall be returned as 0.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

rent total size of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

[ReadAccessor::GetSize](#page-139-4).

binary data. To read content from a text [file](#page-9-9), the [application](#page-9-4) may use one of the

<span id="page-67-2"></span>**[SWS\_PER\_00520]** d[ara::per::ReadAccessor::PeekChar](#page-134-4) shall return the character at the current [file](#page-9-9) position without changing the position.c*[\(RS\\_PER\\_-](#page-23-1)*

<span id="page-67-3"></span>**[SWS\_PER\_00521]** d[ara::per::ReadAccessor::GetChar](#page-135-4) shall return the character at the current [file](#page-9-9) position and advance the position by one.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-67-4"></span>**[SWS\_PER\_00522]** d[ara::per::ReadAccessor::ReadText](#page-136-2) shall read the text from the current position to the end of the [file](#page-9-9) and return it as an ara::core:-

<span id="page-67-5"></span>**[SWS\_PER\_00523]** d[ara::per::ReadAccessor::ReadText](#page-137-3) shall read the [n](#page-137-4) characters of text from the current position and return them as an ara::core::- String. The position shall be incremented by [n](#page-137-4). In case the end of the [file](#page-9-9) is reached during this operation, the available characters shall be returned, and the posi-

<span id="page-67-0"></span>**[SWS\_PER\_00524]** d[ara::per::ReadAccessor::ReadLine](#page-139-5) shall read all characters until the delimiter (defaulting to the newline character) or the end of the [file](#page-9-9) is reached, and return them as a ara::core::String. The delimiter shall not be included in the returned ara::core::String. The position shall be set to the character following the delimiter or the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00136\)](#page-20-0)*

All these methods return characters with a size of eight bits, which are just so-called code units in case of UTF-8, not code points. Therefore, these methods might return incomplete code points. [Persistency](#page-9-1) itself does not change or interpret the content of a [file](#page-9-9) when accessing it in text mode. It is assumed, though, that [files](#page-9-9) in the [File Storage](#page-9-5) are encoded as UTF-8 (see [\[RS\\_AP\\_00136\]](#page-20-0)). It is also assumed that line endings are handled according to UNIX conventions, i.e. just LF

<span id="page-67-1"></span>**[SWS\_PER\_CONSTR\_00006]** dIf a [CppImplementationDataType](#page-150-0) with [category](#page-154-1) equal to STRING is used as [PersistencyDataElement](#page-155-1), then the encoding of this string data type is expected to be UTF-8.c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_-](#page-20-0)*

This means that a [CppImplementationDataType](#page-150-0) can only be mapped to an [ApplicationDataType](#page-148-2) of [category](#page-154-1) STRING where attribute [swDataDefProps](#page-149-0)[.](#page-172-0) [swTextProps](#page-172-0).[baseType](#page-173-0).[baseTypeDefinition](#page-149-1).[baseTypeEncoding](#page-149-2) is set to the value UTF-8 as defined by [constr\_5035]. If a [CppImplementationDataType](#page-150-0) without an [ApplicationDataType](#page-148-2) is used there is no formal description about the UTF-

The following methods of the [ara::per::ReadAccessor](#page-132-5) class can be used by an

<span id="page-67-6"></span>**[SWS\_PER\_00525]** d[ara::per::ReadAccessor::PeekByte](#page-134-5) shall return the byte

68 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

at the current [file](#page-9-9) position without changing the position.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

:String. The position shall be set to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

following methods of the [ara::per::ReadAccessor](#page-132-5) class:

tion shall be set to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

8 encoding in the [ServiceInterface](#page-167-1) description.

[application](#page-9-4) to read binary content from a file:

*[00004\)](#page-23-1)*

("\n").

*[AP\\_00136\)](#page-20-0)*

<span id="page-68-0"></span>**[SWS\_PER\_00526]** d[ara::per::ReadAccessor::GetByte](#page-135-5) shall return the byte at the current [file](#page-9-9) position and advance the position by one.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-68-1"></span>**[SWS\_PER\_00527]** d[ara::per::ReadAccessor::ReadBinary](#page-137-5) shall read binary data from the current position to the end of the [file](#page-9-9) and return it as an ara::core:- :Vector of ara::core::Byte. The position shall be set to the end of the [file](#page-9-9).c

<span id="page-68-2"></span>**[SWS\_PER\_00528]** d[ara::per::ReadAccessor::ReadBinary](#page-138-1) shall read the [n](#page-138-2) characters of text from the current position and return them as an ara::core::- Vector of ara::core::Byte. The position shall be incremented by [n](#page-138-2). In case the end of the [file](#page-9-9) is reached during this operation, the available bytes shall be returned,

To write text to [files](#page-9-9), the [application](#page-9-4) may use the [ara::per::ReadWriteAc](#page-144-2)[cessor::WriteText](#page-144-2) method or the [ara::per::ReadWriteAccessor::opera](#page-145-4)[tor](#page-145-4)<< of the [ara::per::ReadWriteAccessor](#page-142-7) class, which treat text in the same

<span id="page-68-6"></span>**[SWS\_PER\_00557]** dIf the [file](#page-9-9) was opened with [ara::per::OpenMode](#page-111-5) set to [kAppend](#page-112-6), [Persistency](#page-9-1) shall always set the current position to the end of the [file](#page-9-9) before writing data to the [file](#page-9-9) according to [\[SWS\\_PER\\_00529\]](#page-68-3), [\[SWS\\_PER\\_00530\]](#page-68-4),

<span id="page-68-3"></span>**[SWS\_PER\_00529]** d[ara::per::ReadWriteAccessor::WriteText](#page-144-2) shall write the characters provided as ara::core::StringView to the [file](#page-9-9) at the current position, possibly overwriting current content and advancing the end of the [file](#page-9-9) if necessary. The position shall be set to the character following the last character that

<span id="page-68-4"></span>**[SWS\_PER\_00530]** d[ara::per::ReadWriteAccessor::operator](#page-145-4)<< shall write the characters provided as ara::core::StringView to the [file](#page-9-9) at the current position, possibly overwriting current content and advancing the end of the [file](#page-9-9) if necessary. The position shall be set to the character following the last character that was written during this operation, or to the end of the [file](#page-9-9). If an error occurs during this operation, the [file](#page-9-9) content might be partially updated and the resulting [file](#page-9-9) position

To write binary data to a [file](#page-9-9), the [application](#page-9-4) may use the method [ara::per:-](#page-145-5) [:ReadWriteAccessor::WriteBinary](#page-145-5) of the [ara::per::ReadWriteAccessor](#page-142-7)

<span id="page-68-5"></span>**[SWS\_PER\_00531]** d[ara::per::ReadWriteAccessor::WriteBinary](#page-145-5) shall write the bytes provided as ara::core::Span of ara::core::Byte to the [file](#page-9-9) at the current position, possibly overwriting current content and advancing the end of the [file](#page-9-9) if necessary. The position shall be set to the byte following the last byte that was

The [application](#page-9-4) may use [ara::per::ReadWriteAccessor::SetFileSize](#page-143-2) to explicitly set the [file](#page-9-9) size to a defined value in order to truncate a [file](#page-9-9) or to empty

69 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

class. See also [\[SWS\\_PER\\_00557\]](#page-68-6) for [ara::per::OpenMode](#page-111-5) [kAppend](#page-112-6).

written during this operation, or to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

was written during this operation, or to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

and the position shall be set to the end of the [file](#page-9-9).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

or [\[SWS\\_PER\\_00531\]](#page-68-5).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

might not be as expected.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

way as described above for e.g. [ara::per::ReadAccessor::ReadText](#page-136-2).

*[\(RS\\_PER\\_00004\)](#page-23-1)*

it. Enlarging [files](#page-9-9) is not supported by [ara::per::ReadWriteAccessor::Set-](#page-143-2)

<span id="page-69-2"></span>**[SWS\_PER\_00532]** d[ara::per::ReadWriteAccessor::SetFileSize](#page-143-2) shall set the [file](#page-9-9) size to the provided value. The read/write position shall be set to the end of the [file](#page-9-9) if the current position is higher than the new [file](#page-9-9) size. If the provided value is larger than the current [file](#page-9-9) size, [ara::per::ReadWriteAccessor::-](#page-143-2)

When the [application](#page-9-4) changed a [file](#page-9-9), [Persistency](#page-9-1) will ensure that these changes are persisted. This can happen at any time, and latest when the [file](#page-9-9) is closed. To trigger an additional synchronization of the [file](#page-9-9) content to the persistent storage, the [application](#page-9-4) may call [ara::per::ReadWriteAccessor::-](#page-142-6)

<span id="page-69-3"></span>**[SWS\_PER\_00533]** dWhen [ara::per::ReadWriteAccessor::SyncToFile](#page-142-6) is called, [Persistency](#page-9-1) shall start writing the content of the [file](#page-9-9) to the persistent storage. The actual update of the persistent storage may still be ongoing or may not even

To gain information about stored [files](#page-9-9), the [Persistency](#page-9-1) provides the methods [ara::per::FileStorage::GetCurrentFileSize](#page-122-4) and [ara::per::-](#page-122-5)

The [application](#page-9-4) can poll the amount of storage space currently occupied by a single [file](#page-9-9) using [ara::per::FileStorage::GetCurrentFileSize](#page-122-4) of an open [File](#page-9-5)

<span id="page-69-1"></span>**[SWS\_PER\_00549]** dWhen [ara::per::FileStorage::GetCurrentFileSize](#page-122-4) is called, [Persistency](#page-9-1) shall first check whether the [file](#page-9-9) is present in the [File Stor-](#page-9-5)

<span id="page-69-4"></span>**[SWS\_PER\_00493]** dWhen [ara::per::FileStorage::GetCurrentFileSize](#page-122-4) is called for an existing [file](#page-9-9), [Persistency](#page-9-1) shall return the current size of the passed [file](#page-9-9). This size shall reflect only the data contained in the [file](#page-9-9). In case the [file](#page-9-9) is currently open, [Persistency](#page-9-1) shall return the current size of the [file](#page-9-9), which might differ from the size of the [file](#page-9-9) in the [storage](#page-10-0) if the last changes are not yet synchronized. Otherwise, if the [file](#page-9-9) is not open, [Persistency](#page-9-1) shall return the size of any existing instance of the [file](#page-9-9) without checking the consistency/validity of the [file](#page-9-9).c

Please note that administrative and redundant information is not included in the [file](#page-9-9) size reported by [ara::per::FileStorage::GetCurrentFileSize](#page-122-4), while it is included in the total size of the [File Storage](#page-9-5) returned by [ara::per::GetCurrent-](#page-111-4)

70 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[age](#page-9-5), and otherwise return directly with [kFileNotFound](#page-86-14).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

[SetFileSize](#page-143-2) shall return [kInvalidSize](#page-87-10).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

have started when this call returns.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-69-0"></span>**7.4.1 Access to Additional Information about Files**

[FileStorage::GetFileInfo](#page-122-5).

[FileSize](#page-143-2).

[SyncToFile](#page-142-6).

[Storage](#page-9-5).

*[\(RS\\_PER\\_00011\)](#page-26-5)*

[FileStorageSize](#page-111-4) (see [\[SWS\\_PER\\_00492\]](#page-58-4)).

Using [ara::per::FileStorage::GetFileInfo](#page-122-5), the [application](#page-9-4) can acquire information about the time the [file](#page-9-9) was created ([creationTime](#page-114-6)), last modified [\(](#page-114-7) [modificationTime](#page-114-7)), and last accessed ([accessTime](#page-115-6)), and how and by whom it was created ([fileCreationState](#page-115-7)) and last modified ([fileModificationState](#page-115-8)).

<span id="page-70-0"></span>**[SWS\_PER\_00550]** dWhen [ara::per::FileStorage::GetFileInfo](#page-122-5) is called, [Persistency](#page-9-1) shall first check whether the [file](#page-9-9) is present in the [File Storage](#page-9-5),

<span id="page-70-1"></span>**[SWS\_PER\_00440]** dWhen [ara::per::FileStorage::GetFileInfo](#page-122-5) is called for an existing file, [Persistency](#page-9-1) shall gather the required information into a [ara::-](#page-114-8)

In case the [Persistency](#page-9-1) uses a file system of the underlying OS, part of that information (like the creation or access time) can be obtained from the file system. This

<span id="page-70-2"></span>**[SWS\_PER\_00458]** dIf [creationTime](#page-114-6), [modificationTime](#page-114-7), or [accessTime](#page-115-6) are

As an example, the [accessTime](#page-115-6) is not available for a read-only [File Storage](#page-9-5), and

71 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[per::FileInfo](#page-114-8) struct and return it to the [application](#page-9-4).c*[\(RS\\_PER\\_00004\)](#page-23-1)*

and otherwise return directly with [kFileNotFound](#page-86-14).c*[\(RS\\_AP\\_00128\)](#page-17-0)*

information might not be accurate if the [file](#page-9-9) is currently open.

not available, they shall be set to 0.c*[\(RS\\_PER\\_00004\)](#page-23-1)*

would therefore be reported as "midnight 1970-01-01".

<span id="page-71-0"></span>**8 API Specification**

common functionality.

<span id="page-71-2"></span>**8.1.1 ara::core Types**

are defined as noexcept.

The APIs for accessing [File Storages](#page-9-5) and [Key-Value Storage](#page-9-6) are completely separate, and therefore divided into separate sections. Additional sections describe

The API of [Persistency](#page-9-1) is designed around the [ara::per::SharedHandle](#page-78-5) and [ara::per::UniqueHandle](#page-82-5), which are returned by factory functions like [ara:-](#page-92-3) [:per::OpenKeyValueStorage](#page-92-3) or [ara::per::FileStorage::OpenFileRead-](#page-123-2)[Write](#page-123-2). The classes defined in this chapter cannot be constructed directly by the [Adaptive Application](#page-9-4), and consequently the default constructors are considered

to be not publicly accessible (i.e. to be deleted, private, or protected).

The ara::per API is based heavily on the ara::core types defined in [\[2\]](#page-11-4).

ara::core::Result is used wherever possible, and because of this, most methods

Consequently, in situations where memory cannot be allocated for new objects, the [Persistency](#page-9-1) shall terminate the process by calling ara::core::Abort (see [\[2\]](#page-11-4)).

72 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-71-1"></span>**8.1 General Features of Persistency**

<span id="page-72-0"></span>**8.1.2 Installation and Update of Persistent Data**

<span id="page-72-1"></span>**8.1.2.1 RegisterApplicationDataUpdateCallback**

[tency](#page-74-2).

<span id="page-72-2"></span>**[SWS\_PER\_00356]** d

*Kind:* function

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

these.

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137\)](#page-20-1)*

*Description:* Registers an application data update callback with Persistency.

Storage(), or OpenFileStorage().

The [Persistency](#page-9-1) installs/updates its [Key-Value Storages](#page-9-6) and [File Storages](#page-9-5) either during the validation of a freshly installed/updated [application](#page-9-4) in the [ara:-](#page-73-2) [:per::UpdatePersistency](#page-73-2) call, or when the [storages](#page-10-0) are opened for the first time. It allows to monitor these operations with a callback function installed with [ara:-](#page-72-3) [:per::RegisterApplicationDataUpdateCallback](#page-72-3). The [application](#page-9-4) may also restore the [Persistency](#page-9-1) to the initial state (i.e. the state that it would have if it was installed with the current [manifest](#page-9-11)) with a call to [ara::per::ResetPersis-](#page-74-2)

*Symbol:* RegisterApplicationDataUpdateCallback(std::function< void(const ara::core::InstanceSpecifier &storage, ara::core::String version)> appDataUpdateCallback)

*Syntax:* void ara::per::RegisterApplicationDataUpdateCallback (std::function<

version)> appDataUpdateCallback) noexcept; *Parameters (in):* appDataUpdateCallback The callback function to be called by Persistency

void(const ara::core::InstanceSpecifier &storage, ara::core::String

The provided callback function will be called by Persistency if an update of stored application

The version that last accessed Persistency is provided as an argument to the callback, as well as the InstanceSpecifier referring to the updated Key-Value Storage or File Storage. Based on this information, the application can decide which updates are actually necessary, e.g. a migration from any older version could be supported, with different steps required for each of

The provided function will be called from the context of UpdatePersistency(), OpenKeyValue

data might be necessary. This decision is based on the Executable versions.

c*[\(RS\\_PER\\_00013,](#page-26-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0)*

73 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

was last accessed.

<span id="page-72-3"></span>after an update of persistent data took place. The function will be called with the shortName path of an updated Key-Value Storage or File Storage, and with the Executable version with which the Persistency

<span id="page-73-2"></span>of the errors defined below, or a vendor specific

<span id="page-73-0"></span>**8.1.2.2 UpdatePersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Symbol:* UpdatePersistency() *Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

installed.

phase.

*[RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result<void> ara::per::UpdatePersistency () noexcept; *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored

PerErrc::kResourceBusy Returned if ResetPersistency is currently being

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kTooManyFiles Returned if the files added during the update of any

NumberOfFiles. PerErrc::kQuotaExceeded Returned if the update would exceed the configured

File Storage.

stored data fails.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

This method can be used to update the persistent data of the application during verification

*Description:* Updates all Persistency Key-Value Storages and File Storages after a new manifest was

c*[\(RS\\_PER\\_00013,](#page-26-2) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0)*

74 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

during the update operation.

structural integrity is corrupted.

data fails during the update operation.

or a File Storage is currently in use.

insufficient for the update.

executed, or if RecoverKeyValueStorage or Reset KeyValueStorage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAll Files is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage

File Storage would exceed the configured max

maximumAllowedSize of any Key-Value Storage or

<span id="page-73-1"></span>**[SWS\_PER\_00357]** d

<span id="page-74-2"></span>of the errors defined below, or a vendor specific

executed, or if RecoverKeyValueStorage or Reset KeyValueStorage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAll Files is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage

<span id="page-74-0"></span>**8.1.2.3 ResetPersistency**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Symbol:* ResetPersistency() *Scope:* namespace ara::per

*Header file:* #include "ara/per/update.h"

*[RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result<void> ara::per::ResetPersistency () noexcept;

*Description:* Resets all Key-Value Storages and File Storages by entirely removing their content.

c*[\(RS\\_PER\\_00009,](#page-25-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0)*

75 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

KeyValueStorage is called next time.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails

PerErrc::kResourceBusy Returned if UpdatePersistency is currently being

The Key-Value Storages and File Storages will be re-created when OpenFileStorage or Open

during the reset operation.

or a File Storage is currently in use.

<span id="page-74-1"></span>**[SWS\_PER\_00358]** d

<span id="page-75-0"></span>**8.1.3 Redundancy Handling**

<span id="page-75-1"></span>**8.1.3.1 RecoveryReportKind**

*Kind:* enumeration *Symbol:* RecoveryReportKind *Scope:* namespace ara::per *Underlying type:* std::uint32\_t

<span id="page-75-2"></span>**[SWS\_PER\_00432]** d

*Values:*

can register the following callback function.

The [Persistency](#page-9-1) supports redundant storage of [Key-Value Storages](#page-9-6), [File](#page-9-5) [Storages](#page-9-5), and the [key-value pairs](#page-9-8) and [files](#page-9-9) contained in these. An error in the stored data that can be fixed using the redundantly stored data will be implicitly fixed when the [Key-Value Storage](#page-9-6) or [File Storage](#page-9-5) is accessed, an error is only returned by [Persistency](#page-9-1) when the redundancy fails. To be able to track whether [storage](#page-10-0) errors have been fixed using the available redundancy, the [application](#page-9-4)

*Syntax:* enum class RecoveryReportKind : std::uint32\_t {...};

<span id="page-75-7"></span>kKeyValueStorageRecoveryFailed= 1 A Key-Value Storage was corrupted, an insufficient

kKeyValueStorageRecovered= 2 A Key-Value Storage was corrupted, but a sufficient

kKeyRecoveryFailed= 3 A set of key-value pairs was corrupted, an

<span id="page-75-4"></span>kKeyRecovered= 4 A set of key-value pairs was corrupted, but a

5

76 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-75-5"></span>number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reported Elements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

<span id="page-75-3"></span>number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reported Elements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

<span id="page-75-6"></span>insufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reportedInstances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported Elements may be provided containing just this key.

sufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reportedInstances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported Elements may be provided containing just this key.

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements is empty, reportedInstances contains the indices of the affected File Storage copies.

<span id="page-76-6"></span>of valid copies existed. storage contains the short-name path of the File Storage, reported Elements contains the list of affected file names, reportedInstances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reported Elements may be provided containing just this file

of valid copies existed. storage contains the short-name path of the File Storage, reported Elements contains the list of affected file names, reportedInstances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reported Elements may be provided containing just this file

<span id="page-76-3"></span>number of valid copies existed. storage contains the short-name path of the File Storage, reported Elements is empty, reportedInstances contains the indices of the affected File Storage copies.

<span id="page-76-5"></span>4

kFileStorageRecoveryFailed= 5 A File Storage was corrupted, an insufficient number

kFileStorageRecovered= 6 A File Storage was corrupted, but a sufficient

kFileRecoveryFailed= 7 A set of files was corrupted, an insufficient number

<span id="page-76-4"></span>name. kFileRecovered= 8 A set of files was corrupted, but a sufficient number

name.

*Header file:* #include "ara/per/recovery.h"

*Description:* Defines the reported recovery actions.

<span id="page-76-0"></span>**8.1.3.2 RegisterRecoveryReportCallback**

<span id="page-76-1"></span>**[SWS\_PER\_00433]** d

*Kind:* function

*Scope:* namespace ara::per

c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00125,](#page-16-2) [RS\\_AP\\_00143\)](#page-21-0)*

<span id="page-76-2"></span>recoveryReportCallback)

*Symbol:* RegisterRecoveryReportCallback(std::function< void(const ara::core::InstanceSpecifier

*Syntax:* void ara::per::RegisterRecoveryReportCallback (std::function<

Instances)> recoveryReportCallback) noexcept; 5

77 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

&storage, ara::per::RecoveryReportKind recoveryReportKind, ara::core::Vector<

reportedElements, ara::core::Vector< std::uint8\_t > reported

ara::core::String > reportedElements, ara::core::Vector< std::uint8\_t > reportedInstances)>

void(const ara::core::InstanceSpecifier &storage, [ara::per::Recovery](#page-75-7) [ReportKind](#page-75-7) recoveryReportKind, ara::core::Vector< ara::core::String >

report errors in the stored data that were corrected using the available redundancy. The function will be called with the shortName path of the affected Key-Value Storage or File Storage in storage and information on what has been corrected, placed in the parameters recoveryReportKind, reported

Elements, and reportedInstances.

This callback can be used in safety-aware applications to detect actions of the Persistency that

are related to the correctness of the persisted data and the reliability of the storage.

c*[\(RS\\_PER\\_00008,](#page-24-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0)*

78 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

4 *Parameters (in):* recoveryReportCallback The callback function to be called by Persistency to

*Return value:* None *Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137\)](#page-20-1)*

*Header file:* #include "ara/per/recovery.h"

*Description:* Register a recovery reporting callback with Persistency.

<span id="page-78-0"></span>**8.1.4 Handle Classes**

<span id="page-78-1"></span>**8.1.4.1 SharedHandle Class**

*Symbol:* SharedHandle *Scope:* namespace ara::per

*Syntax:* template <typename T>

*Template param:* typename T –

*Description:* Handle to a File Storage or Key-Value Storage.

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00140\)](#page-21-1)*

<span id="page-78-2"></span>**8.1.4.1.1 SharedHandle::SharedHandle**

*Symbol:* SharedHandle(SharedHandle &&sh) *Scope:* [class ara::per::SharedHandle](#page-78-5)

*Header file:* #include "ara/per/shared\_handle.h"

noexcept;

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-78-4"></span>**[SWS\_PER\_00362]** d

<span id="page-78-3"></span>**[SWS\_PER\_00367]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* class

This section contains the definition of the handle classes used in the API of the [Per](#page-9-1)[sistency](#page-9-1). The [ara::per::SharedHandle](#page-78-5) (templated via [typenameT](#page-78-6)) is used to provide shared access to either a [ara::per::KeyValueStorage](#page-96-5) or a [ara::per:-](#page-116-6) [:FileStorage](#page-116-6), while the [ara::per::UniqueHandle](#page-82-5) (templated via [typenameT](#page-82-6)) is used to provide non-shared access to either a [ara::per::ReadAccessor](#page-132-5) or a

<span id="page-78-6"></span><span id="page-78-5"></span>class ara::per::SharedHandle final {...};

and can be passed between threads as needed.

*Syntax:* ara::per::SharedHandle< T >::SharedHandle (SharedHandle &&sh)

*Parameters (in):* sh The SharedHandle object to be moved.

5

79 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

Storage() and OpenKeyValueStorage().

A SharedHandle is returned by the functions OpenFileStorage() and OpenKeyValueStorage()

It provides the abstraction that is necessary to allow thread-safe implementation of OpenFile

[ara::per::ReadWriteAccessor](#page-142-7) to a [File Storage](#page-9-5).

4

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::per::SharedHandle< T >::SharedHandle (const SharedHandle &sh)

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* [SharedHandle&](#page-78-5) ara::per::SharedHandle< T >::operator= [\(SharedHandle](#page-78-5)

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0)*

80 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

*Parameters (in):* sh The SharedHandle object to be copied.

The source handle object is invalidated and cannot be used anymore.

The operator bool() shall be used to check the state of a handle object before using any other

*Description:* Move constructor for SharedHandle.

*Symbol:* SharedHandle(const SharedHandle &sh)

noexcept;

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Copy constructor for SharedHandle.

*Scope:* [class ara::per::SharedHandle](#page-78-5)

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-79-2"></span>**[SWS\_PER\_00369]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-79-1"></span>**[SWS\_PER\_00368]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-79-0"></span>**8.1.4.1.2 SharedHandle::operator=**

*Symbol:* operator=(SharedHandle &&sh) *Scope:* [class ara::per::SharedHandle](#page-78-5)

*Header file:* #include "ara/per/shared\_handle.h"

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00145,](#page-21-2) [RS\\_AP\\_00153\)](#page-22-2)*

*Description:* Move assignment operator for SharedHandle.

operators of the handle object.

&&sh) & noexcept;

operators of the handle object.

<span id="page-80-3"></span>**[SWS\_PER\_00370]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-80-4"></span>**[SWS\_PER\_00398]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Handle state.

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-80-2"></span>**[SWS\_PER\_00363]** d

*Kind:* function *Symbol:* operator->()

*Symbol:* operator=(const SharedHandle &sh) *Scope:* [class ara::per::SharedHandle](#page-78-5)

*Header file:* #include "ara/per/shared\_handle.h"

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00145,](#page-21-2) [RS\\_AP\\_00153\)](#page-22-2)*

<span id="page-80-0"></span>**8.1.4.1.3 SharedHandle::operator bool**

*Scope:* [class ara::per::SharedHandle](#page-78-5)

*Header file:* #include "ara/per/shared\_handle.h"

<span id="page-80-1"></span>**8.1.4.1.4 SharedHandle::Operator->**

*Scope:* [class ara::per::SharedHandle](#page-78-5)

(e.g. after a move operation).

*Syntax:* T\* ara::per::SharedHandle< T >::operator-> () noexcept;

*Description:* Copy assignment operator for SharedHandle.

[Handle](#page-78-5) &sh) & noexcept;

*Syntax:* [SharedHandle&](#page-78-5) ara::per::SharedHandle< T >::operator= (const [Shared](#page-78-5)

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* explicit ara::per::SharedHandle< T >::operator bool () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

5

81 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

*Parameters (in):* sh The SharedHandle object to be copied. *Return value:* SharedHandle & The copied SharedHandle object.

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

*Syntax:* const T\* ara::per::SharedHandle< T >::operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

82 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* T& ara::per::SharedHandle< T >::operator\* () noexcept;

*Return value:* T \* –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant arrow operator.

*Scope:* [class ara::per::SharedHandle](#page-78-5)

*Return value:* const T \* –

*Header file:* #include "ara/per/shared\_handle.h"

*Description:* Constant arrow operator.

<span id="page-81-0"></span>**8.1.4.1.5 SharedHandle::Operator\***

*Scope:* [class ara::per::SharedHandle](#page-78-5)

*Return value:* T & –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Non-constant dereference operator.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-81-1"></span>**[SWS\_PER\_00364]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-81-2"></span>**[SWS\_PER\_00402]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-82-2"></span>**[SWS\_PER\_00403]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-82-4"></span>**[SWS\_PER\_00359]** d

<span id="page-82-3"></span>**[SWS\_PER\_00371]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* class

<span id="page-82-0"></span>**8.1.4.2 UniqueHandle Class**

*Symbol:* UniqueHandle *Scope:* namespace ara::per

*Syntax:* template <typename T>

*Template param:* typename T –

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00140\)](#page-21-1)*

*Description:* Handle to a ReadAccessor or ReadWriteAccessor.

OpenFileReadWrite().

*Header file:* #include "ara/per/unique\_handle.h"

<span id="page-82-1"></span>**8.1.4.2.1 UniqueHandle::UniqueHandle**

*Symbol:* UniqueHandle(UniqueHandle &&uh) *Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Header file:* #include "ara/per/unique\_handle.h"

noexcept;

*Scope:* [class ara::per::SharedHandle](#page-78-5)

*Return value:* const T & –

*Header file:* #include "ara/per/shared\_handle.h" *Description:* Constant dereference operator.

*Syntax:* const T& ara::per::SharedHandle< T >::operator\* () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

<span id="page-82-6"></span><span id="page-82-5"></span>class ara::per::UniqueHandle final {...};

*Syntax:* ara::per::UniqueHandle< T >::UniqueHandle (UniqueHandle &&uh)

*Parameters (in):* uh The UniqueHandle object to be moved.

5

83 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

A UniqueHandle is returned by the functions OpenFileReadOnly(), OpenFileWriteOnly(), and

4

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::per::UniqueHandle< T >::UniqueHandle (const UniqueHandle

*Syntax:* [UniqueHandle&](#page-82-5) ara::per::UniqueHandle< T >::operator= [\(UniqueHandle](#page-82-5)

The source handle object is invalidated and cannot be used anymore.

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0)*

84 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Parameters (in):* uh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

The source handle object is invalidated and cannot be used anymore.

The operator bool() shall be used to check the state of a handle object before using any other

*Description:* Move constructor for UniqueHandle.

*Symbol:* UniqueHandle(const UniqueHandle &)

&)=delete; *Header file:* #include "ara/per/unique\_handle.h"

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

*Description:* The copy constructor for UniqueHandle shall not be used.

&&uh) & noexcept;

*Scope:* [class ara::per::UniqueHandle](#page-82-5)

<span id="page-83-0"></span>**8.1.4.2.2 UniqueHandle::operator=**

*Symbol:* operator=(UniqueHandle &&uh) *Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Header file:* #include "ara/per/unique\_handle.h"

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00145,](#page-21-2) [RS\\_AP\\_00153\)](#page-22-2)*

*Description:* Move assignment operator for UniqueHandle.

operators of the handle object.

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-83-2"></span>**[SWS\_PER\_00373]** d

<span id="page-83-1"></span>**[SWS\_PER\_00372]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Kind:* function

operators of the handle object.

<span id="page-84-4"></span>**[SWS\_PER\_00374]** d

<span id="page-84-3"></span>**[SWS\_PER\_00399]** d

*Kind:* function *Symbol:* operator bool()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Handle state.

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-84-2"></span>**[SWS\_PER\_00360]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

*Kind:* function

*Symbol:* operator=(const UniqueHandle &) *Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Header file:* #include "ara/per/unique\_handle.h"

<span id="page-84-0"></span>**8.1.4.2.3 UniqueHandle::operator bool**

*Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Header file:* #include "ara/per/unique\_handle.h"

<span id="page-84-1"></span>**8.1.4.2.4 UniqueHandle::Operator->**

*Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Return value:* T \* –

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant arrow operator.

(e.g. after a move operation).

*Syntax:* T\* ara::per::UniqueHandle< T >::operator-> () noexcept;

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

[Handle](#page-82-5) &)=delete;

*Description:* The copy assignment operator for UniqueHandle shall not be used.

*Syntax:* [UniqueHandle&](#page-82-5) ara::per::UniqueHandle< T >::operator= (const [Unique](#page-82-5)

*Syntax:* explicit ara::per::UniqueHandle< T >::operator bool () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

85 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

<span id="page-85-1"></span>**[SWS\_PER\_00361]** d

*Kind:* function *Symbol:* operator->()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-85-2"></span>**[SWS\_PER\_00400]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-85-3"></span>**[SWS\_PER\_00401]** d

*Kind:* function *Symbol:* operator\*()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

*Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Return value:* const T \* –

*Header file:* #include "ara/per/unique\_handle.h"

*Description:* Constant arrow operator.

<span id="page-85-0"></span>**8.1.4.2.5 UniqueHandle::Operator\***

*Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Return value:* T & –

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Non-constant dereference operator.

*Scope:* [class ara::per::UniqueHandle](#page-82-5)

*Return value:* const T & –

*Header file:* #include "ara/per/unique\_handle.h" *Description:* Constant dereference operator.

*Syntax:* const T\* ara::per::UniqueHandle< T >::operator-> () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

*Syntax:* const T& ara::per::UniqueHandle< T >::operator\* () const noexcept;

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00002,](#page-22-1) [RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-18-1)*

86 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Syntax:* T& ara::per::UniqueHandle< T >::operator\* () noexcept;

The [Persistency](#page-9-1) implements an error handling based on ara::core::Result.

The errors supported by the [Persistency](#page-9-1) are listed in [subsubsection](#page-86-1) [8.1.5.1.](#page-86-1)

*Syntax:* enum class PerErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-86-3"></span>kStorageNotFound= 1 The requested Key-Value Storage or File Storage is

<span id="page-86-5"></span>Key-Value Storage.

<span id="page-86-13"></span>kKeyNotFound= 2 The provided key cannot be not found in the

kIllegalWriteAccess= 3 Synchronizing a Key-Value Pair of the Key-Value

kPhysicalStorageFailure= 4 An error occurred when accessing the physical

access rights. kIntegrityCorrupted= 5 The structural integrity of the Key-Value Storage or

<span id="page-86-8"></span>corrupted. kValidationFailed= 6 The validation of redundancy measures failed for a

<span id="page-86-9"></span>Storage. kEncryptionFailed= 7 The encryption or decryption failed for a single

kDataTypeMismatch= 8 The provided data type does not match the stored data type. kInitValueNotAvailable= 9 The operation could not be performed because no

<span id="page-86-12"></span>kResourceBusy= 10 The operation could not be performed because the

<span id="page-86-14"></span>kFileNotFound= 13 The requested file name cannot be not found in the File Storage. kInvalidPosition= 15 SetPosition tried to move to a position that is not

<span id="page-86-10"></span>kIsEof= 16 The application tried to read from the end of the file

<span id="page-86-17"></span>5

87 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

kOutOfStorageSpace= 12 The physical storage space was exceeded.

<span id="page-86-15"></span>initial value is available.

<span id="page-86-11"></span>resource is currently busy.

than the current size of the file).

or from an empty file.

<span id="page-86-6"></span>not configured in the AUTOSAR model.

Storage failed, or opening a file of the File Storage for writing or changing failed, because the Key-Value Storage or File Storage is configured read-only.

<span id="page-86-4"></span>storage, e.g. because of a corrupted file system or corrupted hardware, or because of insufficient

<span id="page-86-7"></span>File Storage could not be established. This can happen when the internal structure of a Key-Value Storage or the meta data of a File Storage is

single key-value pair, for the whole Key-Value Storage, for a single file, or for the whole File

<span id="page-86-16"></span>key-value pair, for the whole Key-Value Storage, for a single file, or for the whole File Storage.

reachable (i.e. which is smaller than zero or greater

<span id="page-86-0"></span>**8.1.5 Errors**

<span id="page-86-1"></span>**8.1.5.1 PerErrc**

*Values:*

<span id="page-86-2"></span>**[SWS\_PER\_00311]** d

*Kind:* enumeration *Symbol:* PerErrc

*Scope:* namespace ara::per

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-87-9"></span>4

is free to define additional errors starting from 256.

*Syntax:* constexpr const ara::core::ErrorDomain& ara::per::GetPerDomain ()

*Return value:* const ara::core::ErrorDomain & The global PerErrorDomain object.

*Symbol:* MakeErrorCode(PerErrc code, ara::core::ErrorDomain::SupportDataType data)

*Parameters (in):* code Error code number.

*Syntax:* constexpr ara::core::ErrorCode ara::per::MakeErrorCode [\(PerErrc](#page-86-3) code,

<span id="page-87-5"></span>5

88 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

c*[\(RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00125,](#page-16-2) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00149\)](#page-21-3)*

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the errors for Persistency.

<span id="page-87-4"></span>noexcept;

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the global PerErrorDomain object.

c*[\(RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-87-0"></span>**8.1.5.2 GetPerDomain**

*Kind:* function *Symbol:* GetPerDomain() *Scope:* namespace ara::per

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-87-1"></span>**8.1.5.3 MakeErrorCode**

*Kind:* function

*Scope:* namespace ara::per

<span id="page-87-2"></span>**[SWS\_PER\_00351]** d

<span id="page-87-3"></span>**[SWS\_PER\_00352]** d

kInvalidOpenMode= 17 Opening a file failed because the requested

<span id="page-87-8"></span><span id="page-87-7"></span>kTooManyFiles= 19 The maximum number of files was exceeded. kQuotaExceeded= 20 The allocated storage quota was exceeded. kAuthenticationFailed= 21 Calculating or checking of the MAC failed for a

<span id="page-87-10"></span>kInvalidSize= 18 SetFileSize tried to set a new size that is bigger than the current file size.

Storage.

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

combination of OpenModes is invalid.

<span id="page-87-6"></span>single key-value pair, for the whole Key-Value Storage, for a single file, or for the whole File

4

c*[\(RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135\)](#page-19-0)*

*Syntax:* class ara::per::PerException : public ara::core::Exception {...};

*Syntax:* explicit ara::per::PerException::PerException (ara::core::ErrorCode

The error handling requires an ara::core::ErrorDomain, which can be used to

89 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* ara::core::ErrorCode An ErrorCode object.

*Header file:* #include "ara/per/per\_error\_domain.h"

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Exception type thrown by Persistency.

*Description:* Creates an error code.

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-88-0"></span>**8.1.5.4 PerException Class**

c*[\(RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00127\)](#page-17-1)*

<span id="page-88-1"></span>**8.1.5.4.1 PerException::PerException**

*Scope:* [class ara::per::PerException](#page-88-5)

*Symbol:* PerException(ara::core::ErrorCode errorCode)

*Header file:* #include "ara/per/per\_error\_domain.h"

check the errors returned via ara::core::Result.

errorCode) noexcept; *Parameters (in):* errorCode The error code.

*Description:* Construct a new Persistency exception object containing an error code.

c*[\(RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135\)](#page-19-0)*

<span id="page-88-4"></span>**[SWS\_PER\_00354]** d

<span id="page-88-3"></span>**[SWS\_PER\_00355]** d

*Kind:* function

*Exception Safety:* noexcept

<span id="page-88-2"></span>**8.1.5.5 PerErrorDomain Class**

<span id="page-88-5"></span>*Kind:* class *Symbol:* PerException *Scope:* namespace ara::per *Base class:* ara::core::Exception

<span id="page-89-2"></span>**[SWS\_PER\_00312]** d

*Kind:* class

*Symbol:* PerErrorDomain *Scope:* namespace ara::per *Base class:* ara::core::ErrorDomain

*Unique ID:* 0x8000'0000'0000'0101

<span id="page-89-0"></span>**8.1.5.5.1 PerErrorDomain::Errc**

*Scope:* [class ara::per::PerErrorDomain](#page-89-5)

<span id="page-89-1"></span>**8.1.5.5.2 PerErrorDomain::Exception**

*Scope:* [class ara::per::PerErrorDomain](#page-89-5)

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Alias for the exception base class.

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Alias for the error code value enumeration.

*Syntax:* using ara::per::PerErrorDomain::Errc = PerErrc;

*Syntax:* using ara::per::PerErrorDomain::Exception = PerException;

90 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-89-3"></span>**[SWS\_PER\_00411]** d

c*[\(RS\\_AP\\_00122\)](#page-16-1)*

<span id="page-89-4"></span>**[SWS\_PER\_00412]** d

c*[\(RS\\_AP\\_00122\)](#page-16-1)*

*Kind:* type alias *Symbol:* Exception

*Derived from:* PerException

*Kind:* type alias *Symbol:* Errc

*Derived from:* PerErrc

<span id="page-89-5"></span>{...};

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Defines the error domain for Persistency.

c*[\(RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00140\)](#page-21-1)*

*Syntax:* class ara::per::PerErrorDomain final : public ara::core::ErrorDomain

<span id="page-90-0"></span>**8.1.5.5.3 PerErrorDomain::PerErrorDomain**

<span id="page-90-3"></span>**[SWS\_PER\_00313]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* PerErrorDomain()

<span id="page-90-1"></span>**8.1.5.5.4 PerErrorDomain::Name**

*Scope:* [class ara::per::PerErrorDomain](#page-89-5)

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Returns the name of the error domain.

c*[\(RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-90-2"></span>**8.1.5.5.5 PerErrorDomain::Message**

*Symbol:* Message(CodeType errorCode) *Scope:* [class ara::per::PerErrorDomain](#page-89-5)

<span id="page-90-4"></span>**[SWS\_PER\_00314]** d

<span id="page-90-6"></span>*Kind:* function *Symbol:* Name()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-90-5"></span>**[SWS\_PER\_00315]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Scope:* [class ara::per::PerErrorDomain](#page-89-5)

*Header file:* #include "ara/per/per\_error\_domain.h" *Description:* Creates a PerErrorDomain instance.

c*[\(RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132\)](#page-18-0)*

*Syntax:* ara::per::PerErrorDomain::PerErrorDomain () noexcept;

*Syntax:* const char\* ara::per::PerErrorDomain::Name () const noexcept override;

*Syntax:* const char\* ara::per::PerErrorDomain::Message (CodeType errorCode)

*Return value:* const char \* The message associated with the error code.

<span id="page-90-7"></span>5

91 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

const noexcept override; *Parameters (in):* errorCode The error code number.

*Return value:* const char \* The name of the error domain.

<span id="page-91-2"></span>4

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-91-0"></span>**8.1.5.5.6 PerErrorDomain::ThrowAsException**

*Scope:* [class ara::per::PerErrorDomain](#page-89-5)

*Header file:* #include "ara/per/per\_error\_domain.h"

<span id="page-91-1"></span>**[SWS\_PER\_00350]** d

*Kind:* function

*Return value:* None *Thread Safety:* no

c*[\(RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121\)](#page-16-0)*

*Description:* Returns the message associated with the error code.

c*[\(RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132\)](#page-18-0)*

*Symbol:* ThrowAsException(const ara::core::ErrorCode &errorCode)

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

*Syntax:* void ara::per::PerErrorDomain::ThrowAsException (const

ara::core::ErrorCode &errorCode) const override;

<span id="page-92-0"></span>**8.2 Key-Value Storage**

<span id="page-92-1"></span>**8.2.1 OpenKeyValueStorage**

<span id="page-92-2"></span>**[SWS\_PER\_00052]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< Key ValueStorage > >

*Header file:* #include "ara/per/key\_value\_storage.h"

[Storage](#page-9-6).

This section lists all functions and classes that are required to operate a [Key-Value](#page-9-6)

The following functions are used to get access to a [Key-Value Storage](#page-9-6), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to

*Syntax:* ara::core::Result[<SharedHandle](#page-78-5)[<KeyValueStorage>](#page-96-5) > ara::per::OpenKey

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a

ValueStorage (const ara::core::InstanceSpecifier &kvs) noexcept;

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the values that are added/updated

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

5

93 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-92-3"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

structural integrity is corrupted.

A Result containing a SharedHandle for the Key ValueStorage. In case of an error, it contains any of the errors defined below, or a vendor specific error.

match any PersistencyKeyValueStorageInterface

is currently being executed, or if RecoverKeyValue Storage or ResetKeyValueStorage is currently being executed for the same Key-Value Storage.

insufficient for the values that are added/updated during an implicit update of the Key-Value Storage.

during an implicit update of the Key-Value Storage would exceed the configured maximumAllowedSize.

get the amount of storage space allocated to the [Key-Value Storage](#page-9-6).

*Symbol:* OpenKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

4

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_-](#page-20-1)*

KeyValueStorage, or ResetKeyValueStorage.

OpenKeyValueStorage will fail with kResourceBusy when the Key-Value Storage is currently being modified by a call from another thread to UpdatePersistency, ResetPersistency, Recover

Because multiple threads can access the same Key-Value Storage concurrently, the Key-Value Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same Key-Value Storage

<span id="page-93-2"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

of the errors defined below, or a vendor specific

match any PersistencyKeyValueStorageInterface

is currently being executed, or if ResetKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same

configured maximumAllowedSize of the Key-Value

Key-Value Storage is currently in use.

insufficient for the recovered values.

*Description:* Opens a Key-Value Storage.

<span id="page-93-0"></span>**8.2.2 RecoverKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-93-1"></span>**[SWS\_PER\_00333]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

went out of scope.

*[AP\\_00137,](#page-20-1) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144,](#page-21-4) [RS\\_AP\\_00147\)](#page-21-5)*

*Symbol:* RecoverKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Syntax:* ara::core::Result<void> ara::per::RecoverKeyValueStorage (const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

94 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the recovered values would exceed the

Storage.

PerErrc::kAuthenticationFailed Returned if calculating the MAC of stored data fails.

4

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

ValueStorage, or ResetKeyValueStorage.

outdated or initial value, or might be lost.

*Symbol:* ResetKeyValueStorage(const ara::core::InstanceSpecifier &kvs)

*Syntax:* ara::core::Result<void> ara::per::ResetKeyValueStorage (const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

95 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kAuthenticationFailed Returned if calculating the MAC of stored data fails.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_AP\\_00139\)](#page-20-2)*

RecoverKeyValueStorage allows to recover a Key-Value Storage when the redundancy checks

This method does a best-effort recovery of all key-value pairs. After recovery, keys might show

<span id="page-94-2"></span>PersistencyKeyValueStorageInterface.

configured for this Executable.

of the errors defined below, or a vendor specific

match any PersistencyKeyValueStorageInterface

is currently being executed, or if RecoverKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same

Key-Value Storage is currently in use.

insufficient for the initial values.

It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverKey

*Description:* Recovers a Key-ValueStorage.

fail.

<span id="page-94-0"></span>**8.2.3 ResetKeyValueStorage**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-94-1"></span>**[SWS\_PER\_00334]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

ResetKeyValueStorage allows to reset a Key-Value Storage to the initial state, containing only key-value pairs which were deployed from the manifest, with their initial values. Afterwards, the

Key-Value Storage will appear as if it was newly installed from the current manifest. It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverKey

*Description:* Resets a Key-Value Storage to the initial state.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-95-0"></span>**8.2.4 GetCurrentKeyValueStorageSize**

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-95-2"></span>**[SWS\_PER\_00405]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-95-1"></span>**8.2.5 KeyValueStorage Class**

*Errors:*

*[AP\\_00139\)](#page-20-2)*

*Scope:* namespace ara::per

ValueStorage, or ResetKeyValueStorage.

*Symbol:* GetCurrentKeyValueStorageSize(const ara::core::InstanceSpecifier &kvs)

*Description:* Returns the space in bytes currently occupied by a Key-Value Storage.

ject obtained from a call to [ara::per::OpenKeyValueStorage](#page-92-3).

*Syntax:* ara::core::Result<std::uint64\_t> ara::per::GetCurrentKeyValueStorage

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the occupied space in bytes. In

Size (const ara::core::InstanceSpecifier &kvs) noexcept;

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails.

The returned size includes all meta data and the space used for redundancy and backups. The returned size is only guaranteed to be accurate if the Key-Value Storage is not opened and

no other operation on the Key-Value Storage takes place at the same time.

c*[\(RS\\_PER\\_00017,](#page-26-6) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_-](#page-20-2)*

This section shows the methods available for a [ara::per::KeyValueStorage](#page-96-5) ob-

96 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-95-3"></span>PersistencyKeyValueStorageInterface.

below, or a vendor specific error.

configured for this Executable.

case of an error, it contains any of the errors defined

match any PersistencyKeyValueStorageInterface

<span id="page-96-4"></span>**[SWS\_PER\_00339]** d

<span id="page-96-3"></span>**[SWS\_PER\_00459]** d

<span id="page-96-1"></span>**[SWS\_PER\_00322]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-96-2"></span>**[SWS\_PER\_00324]** d

*Kind:* function

*Kind:* function

*Kind:* function

*Symbol:* KeyValueStorage()

*Kind:* class

<span id="page-96-5"></span>*Symbol:* KeyValueStorage *Scope:* namespace ara::per

*Syntax:* class ara::per::KeyValueStorage final {...};

*Description:* The Key-Value Storage contains a set of keys with associated values.

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00140,](#page-21-1) [RS\\_AP\\_00146\)](#page-21-6)*

*Syntax:* ara::per::KeyValueStorage::KeyValueStorage ()=delete;

*Description:* The default constructor for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00146\)](#page-21-6)*

*Syntax:* ara::per::KeyValueStorage::KeyValueStorage (KeyValueStorage

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::per::KeyValueStorage::KeyValueStorage (const KeyValueStorage

97 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-96-0"></span>**8.2.5.1 KeyValueStorage::KeyValueStorage**

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* KeyValueStorage(KeyValueStorage &&kvs)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* KeyValueStorage(const KeyValueStorage &)

&)=delete; *Header file:* #include "ara/per/key\_value\_storage.h"

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

&&kvs)=delete;

*Description:* The move constructor for KeyValueStorage shall not be used.

*Description:* The copy constructor for KeyValueStorage shall not be used.

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

<span id="page-97-0"></span>**8.2.5.2 KeyValueStorage::operator=**

*Symbol:* operator=(KeyValueStorage &&kvs) *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Symbol:* operator=(const KeyValueStorage &) *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-97-1"></span>**8.2.5.3 KeyValueStorage::~KeyValueStorage**

&&kvs) & =delete;

[Storage](#page-96-5) &)=delete;

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

*Syntax:* ara::per::KeyValueStorage::~KeyValueStorage () noexcept;

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00134,](#page-19-1)*

98 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The move assignment operator for KeyValueStorage shall not be used.

*Syntax:* [KeyValueStorage&](#page-96-5) ara::per::KeyValueStorage::operator= [\(KeyValueStorage](#page-96-5)

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* [KeyValueStorage&](#page-96-5) ara::per::KeyValueStorage::operator= (const [KeyValue](#page-96-5)

<span id="page-97-2"></span>**[SWS\_PER\_00323]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-97-3"></span>**[SWS\_PER\_00325]** d

<span id="page-97-4"></span>**[SWS\_PER\_00050]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ~KeyValueStorage()

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h" *Description:* Destructor for KeyValueStorage.

*Kind:* function

*Kind:* function

A Result containing a list of available keys. In case of an error, it contains any of the errors defined

<span id="page-98-4"></span>or false if it couldn't. In case of an error, it contains any of the errors defined below, or a vendor specific

below, or a vendor specific error.

structural integrity is corrupted.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The list of keys is only accurate if no key-value pair is added or deleted at the same time.

error.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

structural integrity is corrupted.

<span id="page-98-0"></span>**8.2.5.4 KeyValueStorage::GetAllKeys**

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/key\_value\_storage.h"

*[RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Symbol:* KeyExists(ara::core::StringView key) *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

<span id="page-98-1"></span>**8.2.5.5 KeyValueStorage::KeyExists**

<span id="page-98-3"></span>**[SWS\_PER\_00043]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Description:* Returns a list of all currently available keys of this Key-Value Storage.

<span id="page-98-5"></span>ara::core::String > >

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> > ara::per::Key ValueStorage::GetAllKeys () const noexcept;

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00129,](#page-18-1)*

*Syntax:* ara::core::Result<bool> ara::per::KeyValueStorage::KeyExists ( ara::core::StringView key) const noexcept;

*Return value:* ara::core::Result< bool > A Result containing true if the key could be located

*Errors:* PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails.

5

99 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* key The key that shall be checked.

<span id="page-98-2"></span>**[SWS\_PER\_00042]** d

*Kind:* function *Symbol:* GetAllKeys()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-99-2"></span>case of an error, it contains any of the errors defined

below, or a vendor specific error.

structural integrity is corrupted.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

GetCurrentValueSize may be delayed by an ongoing call from another thread to RemoveAll Keys or DiscardPendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the

Key-Value Storage.

4

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1)*

*Syntax:* ara::core::Result<std::uint64\_t> ara::per::KeyValueStorage::GetCurrent ValueSize (ara::core::StringView key) const noexcept;

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the size of the value in bytes. In

*Description:* Returns the size (in bytes) of the value assigned to a key of this Key-Value Storage.

c*[\(RS\\_PER\\_00017,](#page-26-6) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

100 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/key\_value\_storage.h"

*[RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-99-0"></span>**8.2.5.6 KeyValueStorage::GetCurrentValueSize**

*Symbol:* GetCurrentValueSize(ara::core::StringView key)

*Parameters (in):* key The key to look up.

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h"

same key-value pair.

<span id="page-99-1"></span>**[SWS\_PER\_00554]**{DRAFT} d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Description:* Checks if a key-value pair exists in this Key-Value Storage.

result is not valid anymore.

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The result is only accurate if no key-value pair is added or deleted at the same time. E.g. when a key-value pair is removed in another thread directly after this function returned "true", the

<span id="page-100-3"></span>an error, it contains any of the errors defined below,

or a vendor specific error.

structural integrity is corrupted.

match the templated type.

Key-Value Storage.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of stored value does not

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same

ara::core::Result<void> ara::per::KeyValueStorage::GetValue (

<span id="page-100-6"></span>ara::core::StringView key, T &value) const noexcept;

<span id="page-100-5"></span>5

101 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Template param:* T The type of the value that shall be retrieved.

<span id="page-100-0"></span>**8.2.5.7 KeyValueStorage::GetValue**

*Symbol:* GetValue(ara::core::StringView key) *Scope:* [class ara::per::KeyValueStorage](#page-96-5) *Syntax:* template <class T>

*Header file:* #include "ara/per/key\_value\_storage.h"

key-value pair.

*Symbol:* GetValue(ara::core::StringView key, T &value)

*Parameters (in):* key The key to look up. *Parameters (out):* value The retrieved value.

*Scope:* [class ara::per::KeyValueStorage](#page-96-5) *Syntax:* template <class T>

*Description:* Returns the value assigned to a key of this Key-Value Storage.

<span id="page-100-4"></span>ara::core::Result<T> ara::per::KeyValueStorage::GetValue (

ara::core::StringView key) const noexcept; *Template param:* T The type of the value that shall be retrieved.

*Return value:* ara::core::Result< T > A Result containing the retrieved value. In case of

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_-](#page-20-0)*

*Parameters (in):* key The key to look up.

<span id="page-100-2"></span>**[SWS\_PER\_00332]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*[AP\\_00136,](#page-20-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Kind:* function

<span id="page-100-1"></span>**[SWS\_PER\_00044]**{DRAFT} d

of the errors defined below, or a vendor specific

4 *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Header file:* #include "ara/per/key\_value\_storage.h"

key-value pair.

*Symbol:* SetValue(ara::core::StringView key, const T &value)

*[AP\\_00136,](#page-20-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00141\)](#page-21-7)*

*Scope:* [class ara::per::KeyValueStorage](#page-96-5) *Syntax:* template <class T>

<span id="page-101-0"></span>**8.2.5.8 KeyValueStorage::SetValue**

<span id="page-101-1"></span>**[SWS\_PER\_00046]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Description:* Returns the value assigned to a key of this KeyValueStorage.

*Errors:*

error.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of stored value does not

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same

This method should only be used to access very large values repeatedly.

ara::core::Result<void> ara::per::KeyValueStorage::SetValue (

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails.

<span id="page-101-2"></span>of the errors defined below, or a vendor specific

<span id="page-101-3"></span>ara::core::StringView key, const T &value) noexcept;

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

value The value to store. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

102 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_-](#page-20-0)*

Key-Value Storage.

structural integrity is corrupted.

match the templated type.

4

Key, RecoverKey, or ResetKey for the same key-value pair.

*Syntax:* ara::core::Result<void> ara::per::KeyValueStorage::RemoveKey ( ara::core::StringView key) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

103 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

Key-Value Storage.

the structural integrity is corrupted.

*Parameters (in):* key The key to be removed.

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_-](#page-20-0)*

*Header file:* #include "ara/per/key\_value\_storage.h"

*[AP\\_00136,](#page-20-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

<span id="page-102-1"></span>**[SWS\_PER\_00047]** d

<span id="page-102-0"></span>**8.2.5.9 KeyValueStorage::RemoveKey**

*Symbol:* RemoveKey(ara::core::StringView key) *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Description:* Stores a key-value pair in this Key-Value Storage.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kDataTypeMismatch Returned if the data type of an already stored value

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

Storage. PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

If a value already exists and has the same data type as the new value, it is overwritten. If the new value has a different data type than the stored value, kDataTypeMismatch is returned. SetValue may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

stored data fails.

PerErrc::kQuotaExceeded Returned if the new value would exceed the

the structural integrity is corrupted.

does not match the templated type.

configured maximumAllowedSize of the Key-Value

<span id="page-102-2"></span>of the errors defined below, or a vendor specific

insufficient for the new value.

<span id="page-103-2"></span>of the errors defined below, or a vendor specific

4

Key, RecoverKey, or ResetKey for the same key-value pair.

*Syntax:* ara::core::Result<void> ara::per::KeyValueStorage::RecoverKey ( ara::core::StringView key) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kKeyNotFound Returned if the provided key does not exist in the

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the recovered value would exceed the

Storage.

stored data fails.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

5

104 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

Key-Value Storage.

the structural integrity is corrupted.

insufficient for the recovered value.

configured maximumAllowedSize of the Key-Value

*Parameters (in):* key The key to be recovered.

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_-](#page-20-2)*

*Description:* Removes a key and the associated value from this Key-Value Storage.

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-103-0"></span>**8.2.5.10 KeyValueStorage::RecoverKey**

*Symbol:* RecoverKey(ara::core::StringView key) *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h"

*[AP\\_00139\)](#page-20-2)*

*Errors:*

<span id="page-103-1"></span>**[SWS\_PER\_00427]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

stored data fails.

RemoveKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

<span id="page-104-2"></span>of the errors defined below, or a vendor specific

the structural integrity is corrupted.

insufficient for the initial value.

configured maximumAllowedSize of the Key-Value

4

might contain outdated or initial content, or might be lost.

Key, RecoverKey, or ResetKey for the same key-value pair.

*Syntax:* ara::core::Result<void> ara::per::KeyValueStorage::ResetKey ( ara::core::StringView key) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kInitValueNotAvailable Returned if no intitial value was configured for this key. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the initial value would exceed the

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

5

105 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

Storage.

stored data fails.

*Parameters (in):* key The key to be reset.

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

This method allows to recover a single key-value pair when the redundancy checks fail.

This method does a best-effort recovery of the key-value pair. After recovery, the key-value pair

RecoverKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

*Description:* Recovers a single key-value pair of this Key Value Storage.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-104-0"></span>**8.2.5.11 KeyValueStorage::ResetKey**

*Symbol:* ResetKey(ara::core::StringView key) *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-104-1"></span>**[SWS\_PER\_00426]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

of the errors defined below, or a vendor specific

the structural integrity is corrupted.

4

it was newly installed from the current manifest.

Key, RecoverKey, or ResetKey for the same key-value pair.

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Syntax:* ara::core::Result<void> ara::per::KeyValueStorage::RemoveAllKeys ()

*Description:* Removes all key-value pairs and associated values from this Key-Value Storage.

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1)*

106 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

Key, RecoverKey, or ResetKey.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails.

stored data fails.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

RemoveAllKeys may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, GetCurrentValueSize, Remove

ResetKey allows to reset a single key to its initial value. If the key is currently not available in the Key-Value Storage, it is re-created. Afterwards, the key-value pair will appear in both cases as if

ResetKey will fail with kInitValueNotAvailable when neither design nor deployment define an

ResetKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

*Description:* Resets a key of this Key-Value Storage to its initial value.

initial value for the key.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-105-1"></span>**[SWS\_PER\_00048]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Symbol:* RemoveAllKeys()

<span id="page-105-0"></span>**8.2.5.12 KeyValueStorage::RemoveAllKeys**

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

<span id="page-105-2"></span>noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

of the errors defined below, or a vendor specific

the structural integrity is corrupted.

insufficient for the added/changed values.

exceed the configured maximumAllowedSize of the

<span id="page-106-4"></span>of the errors defined below, or a vendor specific

<span id="page-106-0"></span>**8.2.5.13 KeyValueStorage::SyncToStorage**

*Scope:* [class ara::per::KeyValueStorage](#page-96-5)

<span id="page-106-5"></span>noexcept;

*Header file:* #include "ara/per/key\_value\_storage.h"

*Syntax:* ara::core::Result<void> ara::per::KeyValueStorage::SyncToStorage ()

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Description:* Triggers flushing of changed key-value pairs of the Key-Value Storage to the physical storage.

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0)*

*Syntax:* ara::core::Result<void> ara::per::KeyValueStorage::DiscardPending

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Errors:* PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. 5

107 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-106-1"></span>**8.2.5.14 KeyValueStorage::DiscardPendingChanges**

Changes () noexcept;

DiscardPendingChanges, SetValue, RemoveKey, RecoverKey, or ResetKey.

error.

PerErrc::kIllegalWriteAccess Returned if the Key-Value Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the added/changed values would

PerErrc::kAuthenticationFailed Returned if calculating the MAC of stored data fails.

SyncToStorage may be delayed by an ongoing call from another thread to RemoveAllKeys,

error.

Key-Value Storage.

<span id="page-106-2"></span>**[SWS\_PER\_00049]** d

*Kind:* function *Symbol:* SyncToStorage()

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-106-3"></span>**[SWS\_PER\_00365]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* DiscardPendingChanges() *Scope:* [class ara::per::KeyValueStorage](#page-96-5)

4

*Description:* Removes all pending changes to this Key-Value Storage since the last call to SyncToStorage()

c*[\(RS\\_PER\\_00002,](#page-22-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0)*

108 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

RemoveKey, RecoverKey, or ResetKey.

*[RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

or since this Key-Value Storage was opened using OpenKeyValueStorage().

*Header file:* #include "ara/per/key\_value\_storage.h"

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

DiscardPendingChanges may be delayed by an ongoing call from another thread to RemoveAll Keys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, GetCurrentValueSize,

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

structural integrity is corrupted.

This section lists all functions and classes that are required to operate a [File Stor-](#page-9-5)

The following functions are used to get access to a [File Storage](#page-9-5), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to get the amount of storage space allocated to the [File Storage](#page-9-5). In addition, operators are present to combine the [ara::per::OpenMode](#page-111-5) values passed as [mode](#page-124-2) to the

*Syntax:* ara::core::Result[<SharedHandle](#page-78-5)[<FileStorage>](#page-116-6) > ara::per::OpenFile

*Parameters (in):* fs The shortName path of a PortPrototype typed by a

Storage (const ara::core::InstanceSpecifier &fs) noexcept;

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kTooManyFiles Returned if the files that are added during an implicit

PerErrc::kQuotaExceeded Returned if the files that are added/updated during

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

5

109 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-108-3"></span>PersistencyFileStorageInterface.

configured for this Executable.

structural integrity is corrupted.

same File Storage.

A Result containing a SharedHandle for the File Storage. In case of an error, it contains any of the errors defined below, or a vendor specific error.

match any PersistencyFileStorageInterface

is currently being executed, or if RecoverAllFiles or ResetAllFiles is currently being executed for the

insufficient for the files that are added/updated during an implicit update of the File Storage.

update of the File Storage would exceed the

an implicit update of the File Storage would exceed

configured maxNumberOfFiles.

the configured maximumAllowedSize.

<span id="page-108-0"></span>**8.3 File Storage**

[OpenFile\\*](#page-124-1) functions.

<span id="page-108-1"></span>**8.3.1 OpenFileStorage**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Return value:* ara::core::Result< SharedHandle< File Storage > >

*Symbol:* OpenFileStorage(const ara::core::InstanceSpecifier &fs)

<span id="page-108-2"></span>**[SWS\_PER\_00116]** d

[age](#page-9-5).

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0) [00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144,](#page-21-4) [RS\\_AP\\_-](#page-21-5)*

OpenFileStorage will fail with kResourceBusy when the File Storage is currently being modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or

<span id="page-109-2"></span>PersistencyFileStorageInterface.

configured for this Executable.

insufficient for the recovered files.

of the errors defined below, or a vendor specific

match any PersistencyFileStorageInterface

is currently being executed, or if ResetAllFiles is currently being executed for the same File Storage, or a SharedHandle of the same File Storage is

configured maximumAllowedSize of the File

Because multiple threads can access the same File Storage concurrently, the File Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same File Storage went out of scope.

*Header file:* #include "ara/per/file\_storage.h"

ResetAllFiles.

*Symbol:* RecoverAllFiles(const ara::core::InstanceSpecifier &fs)

*Syntax:* ara::core::Result<void> ara::per::RecoverAllFiles (const

ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

110 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

currently in use.

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the recovered files would exceed the

Storage.

PerErrc::kAuthenticationFailed Returned if calculating the MAC of stored data fails.

*Description:* Opens a File Storage.

*[00147\)](#page-21-5)*

*Errors:*

<span id="page-109-0"></span>**8.3.2 RecoverAllFiles**

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-109-1"></span>**[SWS\_PER\_00335]** d

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_-](#page-14-2) [00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_-](#page-18-1)*

RecoverAllFiles recovers a File Storage when the redundancy checks fail.

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or ResetAll

This method does a best-effort recovery of all files. After recovery, files might show outdated or

<span id="page-110-2"></span>PersistencyFileStorageInterface.

configured for this Executable.

insufficient for the initial files.

of the errors defined below, or a vendor specific

match any PersistencyFileStorageInterface

is currently being executed, or if RecoverAllFiles is currently being executed for the same File Storage, or a SharedHandle of the same File Storage is

*Description:* Recovers a File Storage, including all files.

initial content, or might be lost.

*Symbol:* ResetAllFiles(const ara::core::InstanceSpecifier &fs)

*[00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result<void> ara::per::ResetAllFiles (const

if it was newly installed from the current manifest.

111 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kResourceBusy Returned if UpdatePersistency or ResetPersistency

currently in use.

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kAuthenticationFailed Returned if calculating the MAC of stored data fails.

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, ResetPersistency, RecoverAllFiles, or ResetAll

ResetAllFiles resets a File Storage to the initial state, containing only the files which were deployed from the manifest, with their initial content. Afterwards, the File Storage will appear as

Files.

<span id="page-110-0"></span>**8.3.3 ResetAllFiles**

<span id="page-110-1"></span>**[SWS\_PER\_00336]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

Files.

*Description:* Resets a File Storage, including all files.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_-](#page-14-2) [00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_-](#page-18-1)*

*Syntax:* ara::core::Result<std::uint64\_t> ara::per::GetCurrentFileStorageSize (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the occupied space in bytes. In

other operation on the File Storage takes place at the same time.

c*[\(RS\\_PER\\_00017,](#page-26-6) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_-](#page-20-2)*

*Values:* kAtTheBeginning= 1 << 0 Sets the seek position to the beginning of the file

<span id="page-111-6"></span><span id="page-111-5"></span>5

112 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-111-4"></span>PersistencyFileStorageInterface.

below, or a vendor specific error.

configured for this Executable.

PerErrc::kStorageNotFound Returned if the passed InstanceSpecifier does not

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails.

The returned size includes all meta data and the space used for redundancy and backups. The returned size is only guaranteed to be accurate if the File Storage is not opened and no

case of an error, it contains any of the errors defined

match any PersistencyFileStorageInterface

when the file is opened. This mode cannot be

combined with kAtTheEnd.

*[00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00137,](#page-20-1) [RS\\_AP\\_00139\)](#page-20-2)*

*Symbol:* GetCurrentFileStorageSize(const ara::core::InstanceSpecifier &fs)

*Description:* Returns the space in bytes currently occupied by a File Storage.

*Syntax:* enum class OpenMode : std::uint32\_t {...};

<span id="page-111-0"></span>**8.3.4 GetCurrentFileStorageSize**

*Scope:* namespace ara::per

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-111-2"></span>**[SWS\_PER\_00406]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[AP\\_00139\)](#page-20-2)*

<span id="page-111-1"></span>**8.3.5 OpenMode**

<span id="page-111-3"></span>**[SWS\_PER\_00147]** d

*Kind:* enumeration *Symbol:* OpenMode

*Scope:* namespace ara::per *Underlying type:* std::uint32\_t

file is opened. This mode cannot be combined with

This mode cannot be combined with kAtTheEnd.

kAtTheBeginning or kTruncate.

<span id="page-112-4"></span>4

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-112-0"></span>**8.3.6 operator| for FileStorage::OpenMode**

*Symbol:* operator|(OpenMode left, OpenMode right)

<span id="page-112-7"></span>right);

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Merges two OpenMode modifiers into one.

<span id="page-112-1"></span>**8.3.7 operator|= for FileStorage::OpenMode**

&right);

*Symbol:* operator|=(OpenMode &left, const OpenMode &right)

<span id="page-112-2"></span>**[SWS\_PER\_00144]** d

*Kind:* function

*Thread Safety:* re-entrant

<span id="page-112-3"></span>**[SWS\_PER\_00434]** d

*Kind:* function

*Thread Safety:* re-entrant

*Scope:* namespace ara::per

*Scope:* namespace ara::per

*Description:* This enumeration defines how a file shall be opened.

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00125,](#page-16-2) [RS\\_AP\\_00143\)](#page-21-0)*

*Syntax:* constexpr [OpenMode](#page-111-5) ara::per::operator| [\(OpenMode](#page-111-5) left, [OpenMode](#page-111-5)

*Return value:* OpenMode returns Merged OpenMode modifiers.

right Second OpenMode modifiers.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121\)](#page-16-0)*

*Syntax:* [OpenMode&](#page-111-5) ara::per::operator|= [\(OpenMode](#page-111-5) &left, const [OpenMode](#page-111-5)

right Right OpenMode modifiers.

<span id="page-112-8"></span>5

113 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* left Left OpenMode modifiers.

*Return value:* OpenMode & returns The modified OpenMode.

*Parameters (in):* left First OpenMode modifiers.

kAtTheEnd= 1 << 1 Sets the seek position to the end of the file when the

<span id="page-112-5"></span>kTruncate= 1 << 2 Removes existing content when the file is opened.

<span id="page-112-6"></span>kAppend= 1 << 3 Append to the end. Always seeks to the end of the

The values can be combined (using | and |=) as long as they do not contradict each other.

file before writing.

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121\)](#page-16-0)*

<span id="page-113-4"></span>kCreatedDuringInstallion= 1 The file was created by Persistency after installation

kCreatedDuringUpdate= 2 The file was created by Persistency during an update. kCreatedDuringReset= 3 The file was re-created due to a call to ResetFile or ResetAllFiles.

kCreatedDuringRecovery= 4 The file was re-created by Persistency after a

<span id="page-113-5"></span>kModifiedDuringUpdate= 2 The file was last modified by Persistency during an update. kModifiedDuringReset= 3 The file was last modified by Persistency due to a

kModifiedDuringRecovery= 4 The file was last modified by Persistency after a

kModifiedByApplication= 5 The file was last modified by the application.

114 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

call to ResetFile or ResetAllFiles.

corruption was detected.

kCreatedByApplication= 5 The file was created by the application.

corruption was detected.

of the application or after ResetPersistency.

*Header file:* #include "ara/per/file\_storage.h"

*Header file:* #include "ara/per/file\_storage.h"

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-113-1"></span>**8.3.9 FileModificationState**

*Kind:* enumeration *Symbol:* FileModificationState *Scope:* namespace ara::per *Underlying type:* std::uint32\_t

<span id="page-113-3"></span>**[SWS\_PER\_00436]** d

*Values:*

<span id="page-113-0"></span>**8.3.8 FileCreationState**

*Kind:* enumeration *Symbol:* FileCreationState *Scope:* namespace ara::per *Underlying type:* std::uint32\_t

<span id="page-113-2"></span>**[SWS\_PER\_00435]** d

*Values:*

*Description:* Merges an OpenMode modifier into this OpenMode.

*Syntax:* enum class FileCreationState : std::uint32\_t {...};

*Description:* This enumeration describes how and when a file was created.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00125,](#page-16-2) [RS\\_AP\\_00143\)](#page-21-0)*

*Syntax:* enum class FileModificationState : std::uint32\_t {...};

*Description:* This enumeration describes how and when a file was last modified.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00125,](#page-16-2) [RS\\_AP\\_00143\)](#page-21-0)*

*Description:* This structure contains additional information on a file returned by GetFileInfo.

*Syntax:* std::uint64\_t ara::per::FileInfo::creationTime;

*Syntax:* std::uint64\_t ara::per::FileInfo::modificationTime;

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last modified.

115 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was created.

<span id="page-114-0"></span>**8.3.10 FileInfo**

<span id="page-114-3"></span>**[SWS\_PER\_00437]** d

<span id="page-114-8"></span>*Kind:* struct *Symbol:* FileInfo

*Scope:* namespace ara::per

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00122\)](#page-16-1)*

<span id="page-114-1"></span>**8.3.10.1 FileInfo.creationTime**

*Scope:* [struct ara::per::FileInfo](#page-114-8)

<span id="page-114-2"></span>**8.3.10.2 FileInfo.modificationTime**

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-114-4"></span>**[SWS\_PER\_00441]** d

c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-114-5"></span>**[SWS\_PER\_00442]** d

c*[\(RS\\_PER\\_00004\)](#page-23-1)*

*Kind:* variable

<span id="page-114-7"></span>*Symbol:* modificationTime *Scope:* [struct ara::per::FileInfo](#page-114-8)

*Header file:* #include "ara/per/file\_storage.h"

*Type:* std::uint64\_t

<span id="page-114-6"></span>*Kind:* variable *Symbol:* creationTime

*Type:* std::uint64\_t

*Syntax:* struct ara::per::FileInfo {...};

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-115-0"></span>**8.3.10.3 FileInfo.accessTime**

*Scope:* [struct ara::per::FileInfo](#page-114-8)

<span id="page-115-1"></span>**8.3.10.4 FileInfo.fileCreationState**

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-115-2"></span>**8.3.10.5 FileInfo.fileModificationState**

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Information on how and by whom the file was created.

*Description:* Information on how and by whom the file was last modified.

*Header file:* #include "ara/per/file\_storage.h"

*Syntax:* std::uint64\_t ara::per::FileInfo::accessTime;

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last accessed.

*Syntax:* FileCreationState ara::per::FileInfo::fileCreationState;

*Syntax:* FileModificationState ara::per::FileInfo::fileModificationState;

116 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-115-3"></span>**[SWS\_PER\_00443]** d

c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-115-4"></span>**[SWS\_PER\_00444]** d

c*[\(RS\\_PER\\_00004\)](#page-23-1)*

<span id="page-115-5"></span>**[SWS\_PER\_00445]** d

c*[\(RS\\_PER\\_00004\)](#page-23-1)*

*Kind:* variable

<span id="page-115-8"></span>*Symbol:* fileModificationState *Scope:* [struct ara::per::FileInfo](#page-114-8) *Type:* [FileModificationState](#page-113-5)

<span id="page-115-7"></span>*Kind:* variable *Symbol:* fileCreationState *Scope:* [struct ara::per::FileInfo](#page-114-8) *Type:* [FileCreationState](#page-113-4)

<span id="page-115-6"></span>*Kind:* variable *Symbol:* accessTime

*Type:* std::uint64\_t

<span id="page-116-0"></span>**8.3.11 FileStorage Class**

<span id="page-116-5"></span>**[SWS\_PER\_00340]** d

<span id="page-116-4"></span>**[SWS\_PER\_00460]** d

<span id="page-116-2"></span>**[SWS\_PER\_00326]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-116-3"></span>**[SWS\_PER\_00328]** d

*Kind:* function

*Kind:* function

*Kind:* function *Symbol:* FileStorage()

<span id="page-116-6"></span>*Kind:* class *Symbol:* FileStorage

*Scope:* namespace ara::per

<span id="page-116-1"></span>**8.3.11.1 FileStorage::FileStorage**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* FileStorage(FileStorage &&fs) *Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* FileStorage(const FileStorage &) *Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

This section shows the methods available for a [ara::per::FileStorage](#page-116-6) object

obtained from a call to [ara::per::OpenFileStorage](#page-108-3).

*Syntax:* class ara::per::FileStorage final {...};

*Description:* The File Storage contains a set of files identified by their file names.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00140,](#page-21-1) [RS\\_AP\\_00146\)](#page-21-6)*

*Syntax:* ara::per::FileStorage::FileStorage ()=delete;

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00146\)](#page-21-6)*

*Syntax:* ara::per::FileStorage::FileStorage (FileStorage &&fs)=delete;

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::per::FileStorage::FileStorage (const FileStorage &)=delete; 5

117 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The default constructor for FileStorage shall not be used.

*Description:* The move constructor for FileStorage shall not be used.

4

*Syntax:* [FileStorage&](#page-116-6) ara::per::FileStorage::operator= [\(FileStorage](#page-116-6) &&fs) &

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* [FileStorage&](#page-116-6) ara::per::FileStorage::operator= (const [FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-117-0"></span>**8.3.11.2 FileStorage::operator=**

*Symbol:* operator=(FileStorage &&fs) *Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* operator=(const FileStorage &) *Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-117-1"></span>**8.3.11.3 FileStorage::~FileStorage**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h" *Description:* Destructor for FileStorage.

&)=delete;

=delete;

*Description:* The move assignment operator for FileStorage shall not be used.

*Description:* The copy assignment operator for FileStorage shall not be used.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

*Syntax:* ara::per::FileStorage::~FileStorage () noexcept;

118 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-117-2"></span>**[SWS\_PER\_00327]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-117-3"></span>**[SWS\_PER\_00329]** d

<span id="page-117-4"></span>**[SWS\_PER\_00330]** d

*Kind:* function *Symbol:* ~FileStorage()

*Exception Safety:* noexcept *Thread Safety:* no

*Kind:* function

*Kind:* function

*Description:* The copy constructor for FileStorage shall not be used.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

A Result containing a list of available file names. In case of an error, it contains any of the errors defined

below, or a vendor specific error.

structural integrity is corrupted.

<span id="page-118-4"></span>PersistencyFile.fileName of a configured file.

of the errors defined below, or a vendor specific

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00134,](#page-19-1)*

<span id="page-118-5"></span>ara::per::FileStorage::GetAllFileNames () const noexcept;

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The list of file names is only accurate if no file is added or deleted at the same time.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00127,](#page-17-1)*

*Syntax:* ara::core::Result<void> ara::per::FileStorage::DeleteFile ( ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

119 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::String> >

*Description:* Returns a list of all currently available file names of this File Storage.

*[RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-118-2"></span>**[SWS\_PER\_00110]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Symbol:* GetAllFileNames() *Scope:* [class ara::per::FileStorage](#page-116-6)

<span id="page-118-0"></span>**8.3.11.4 FileStorage::GetAllFileNames**

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-118-1"></span>**8.3.11.5 FileStorage::DeleteFile**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Symbol:* DeleteFile(ara::core::StringView fileName)

<span id="page-118-3"></span>**[SWS\_PER\_00111]** d

*Kind:* function

*Exception Safety:* noexcept

ara::core::String > >

4

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be written because

PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is open, or if RecoverFile or

executed. PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

stored data fails.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

This operation will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_-](#page-20-2)*

*Syntax:* ara::core::Result<bool> ara::per::FileStorage::FileExists (

ara::core::StringView fileName) const noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

*Return value:* ara::core::Result< bool > A Result containing true if the file could be located

5

120 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

the structural integrity is corrupted.

ResetFile with the same file name is currently being

<span id="page-119-2"></span>PersistencyFile.fileName of a configured file.

structural integrity is corrupted.

or false if it couldn't. In case of an error, it contains any of the errors defined below, or a vendor specific

*Thread Safety:* re-entrant

*Header file:* #include "ara/per/file\_storage.h" *Description:* Deletes a file from this File Storage.

<span id="page-119-0"></span>**8.3.11.6 FileStorage::FileExists**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* FileExists(ara::core::StringView fileName)

<span id="page-119-1"></span>**[SWS\_PER\_00112]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Errors:*

*[AP\\_00139\)](#page-20-2)*

<span id="page-120-2"></span>PersistencyFile.fileName of a configured file.

of the errors defined below, or a vendor specific

File with the same file name is currently being

configured maximumAllowedSize of the File

insufficient for the recovered file.

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

*Syntax:* ara::core::Result<void> ara::per::FileStorage::RecoverFile ( ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or Reset

executed. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage. PerErrc::kQuotaExceeded Returned if the recovered file would exceed the

Storage.

This method does a best-effort recovery of the file. After recovery, the file might show outdated

stored data fails.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

This method allows to recover a single file when the redundancy checks fail.

It will fail with kResourceBusy when the file is currently open.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

121 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

or initial content, or might be lost.

The result is only accurate if no file is added or deleted at the same time. E.g. when a file is removed in another thread directly after this function returned "true", the result is not valid

*Description:* Checks if a file exists in this File Storage.

anymore.

*Symbol:* RecoverFile(ara::core::StringView fileName)

<span id="page-120-0"></span>**8.3.11.7 FileStorage::RecoverFile**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h" *Description:* Recovers a file of this File Storage.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-120-1"></span>**[SWS\_PER\_00337]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-121-2"></span>PersistencyFile.fileName of a configured file.

of the errors defined below, or a vendor specific

RecoverFile with the same file name is currently

the configured maxNumberOfFiles when the file is

configured maximumAllowedSize of the File

<span id="page-121-0"></span>**8.3.11.8 FileStorage::ResetFile**

*Symbol:* ResetFile(ara::core::StringView fileName)

*Syntax:* ara::core::Result<void> ara::per::FileStorage::ResetFile ( ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kInitValueNotAvailable Returned if no intitial value was configured for this file. PerErrc::kResourceBusy Returned if the file is open, or if DeleteFile or

being executed.

insufficient for the initial file.

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kTooManyFiles Returned if the number of files would get larger than

restored.

Storage.

ResetFile allows to reset a single file to its initial content. If the file is currently not available in the File Storage, it is re-created. Afterwards, the file will appear in both cases as if it was newly

It will fail with kResourceBusy when the file is currently open, and with kInitValueNotAvailable

when neither design nor deployment define an initial content for the file.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00009,](#page-25-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

122 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

stored data fails.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

PerErrc::kQuotaExceeded Returned if the initial file would exceed the

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Description:* Resets a file of this File Storage to its initial content.

installed from the current manifest.

<span id="page-121-1"></span>**[SWS\_PER\_00338]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-122-4"></span>PersistencyFile.fileName of a configured file.

<span id="page-122-5"></span>PersistencyFile.fileName of a configured file.

a vendor specific error.

structural integrity is corrupted.

PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

error, it contains any of the errors defined below, or

below, or a vendor specific error.

structural integrity is corrupted.

case of an error, it contains any of the errors defined

<span id="page-122-0"></span>**8.3.11.9 FileStorage::GetCurrentFileSize**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-122-1"></span>**8.3.11.10 FileStorage::GetFileInfo**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Symbol:* GetFileInfo(ara::core::StringView fileName)

<span id="page-122-3"></span>**[SWS\_PER\_00438]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Symbol:* GetCurrentFileSize(ara::core::StringView fileName)

*Syntax:* ara::core::Result<std::uint64\_t> ara::per::FileStorage::GetCurrentFile Size (ara::core::StringView fileName) const noexcept;

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the occupied space in bytes. In

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

The returned size might be inaccurate if any of the instances of a file is invalid or if another

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

*Parameters (in):* fileName File name of the file. May correspond to the

*Description:* Returns the space in bytes currently occupied by the content of a file of this File Storage.

c*[\(RS\\_PER\\_00017,](#page-26-6) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result[<FileInfo>](#page-114-8) ara::per::FileStorage::GetFileInfo ( ara::core::StringView fileName) const noexcept; *Parameters (in):* fileName File name of the file. May correspond to the

*Return value:* ara::core::Result< FileInfo > A Result containing a FileInfo struct. In case of an

*Errors:* PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails.

5

123 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

operation on the file takes place at the same time.

<span id="page-122-2"></span>**[SWS\_PER\_00407]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

4

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadWriteAccessor>](#page-142-7) > ara::per::File

*Parameters (in):* fileName File name of the file. May correspond to the

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-123-0"></span>**8.3.11.11 FileStorage::OpenFileReadWrite**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName)

ReadWriteAccessor > >

<span id="page-123-1"></span>**[SWS\_PER\_00375]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

*Description:* Returns additional information on a file of this File Storage.

are only accurate if the file is currently not open.

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

The returned FileInfo struct contains information about the times when the file was created, last modified, and last accessed, and about how and by whom the file was created and last modified. The modificationTime, accessTime, and fileModificationState returned in the FileInfo

Storage::OpenFileReadWrite (ara::core::StringView fileName) noexcept;

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kTooManyFiles Returned if the number of files would get larger than

created.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

5

124 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-123-2"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

insufficient for a new file.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

the configured maxNumberOfFiles when the file is

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadWriteAccessor>](#page-142-7) > ara::per::File

The file is opened with the seek position set to the beginning (corresponding to kAtThe

Storage::OpenFileReadWrite (ara::core::StringView fileName, [OpenMode](#page-111-5)

<span id="page-124-1"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

insufficient for a new file.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

the configured maxNumberOfFiles when the file is

fileName File name of the file. May correspond to the

<span id="page-124-2"></span>mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kTooManyFiles Returned if the number of files would get larger than

created.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

5

125 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The file will be closed when the returned UniqueHandle goes out of scope.

*Description:* Opens a file of this File Storage for reading and writing.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

mode) noexcept;

ReadWriteAccessor > >

<span id="page-124-0"></span>**[SWS\_PER\_00113]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

If the file does not exist, it is created.

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode)

Beginning).

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Symbol:* OpenFileReadWrite(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadWriteAccessor>](#page-142-7) > ara::per::File

The file will be closed when the returned UniqueHandle goes out of scope.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

Storage::OpenFileReadWrite (ara::core::StringView fileName, [OpenMode](#page-111-5)

buffer Memory to be used for block-wise reading/writing.

PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

insufficient for a new file.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

the configured maxNumberOfFiles when the file is

mode, ara::core::Span< ara::core::Byte > buffer) noexcept; fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kTooManyFiles Returned if the number of files would get larger than

created.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

5

126 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* Opens a file of this File Storage for reading and writing with a defined mode.

If the file does not exist, it is created.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

<span id="page-125-1"></span>ara::core::Byte > buffer)

ReadWriteAccessor > >

<span id="page-125-0"></span>**[SWS\_PER\_00429]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

the beginning (corresponding to kAtTheBeginning).

4

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadWriteAccessor to implement block-wise reading

Storage::OpenFileReadOnly (ara::core::StringView fileName) noexcept;

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The file is opened with the seek position set to the beginning (corresponding to kAtThe

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

127 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-126-2"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

*Description:* Opens a file of this File Storage for reading and writing with a user provided buffer.

the beginning (corresponding to kAtTheBeginning).

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadAccessor>](#page-132-5) > ara::per::File

*Parameters (in):* fileName File name of the file. May correspond to the

If the file does not exist, it is created.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName)

ReadAccessor > >

<span id="page-126-0"></span>**8.3.11.12 FileStorage::OpenFileReadOnly**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file of this File Storage for reading.

Beginning).

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

<span id="page-126-1"></span>**[SWS\_PER\_00376]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

and writing to speed up multiple small accesses to the file.

<span id="page-127-2"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

combination of modes.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

<span id="page-127-0"></span>**[SWS\_PER\_00114]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

<span id="page-127-1"></span>**[SWS\_PER\_00430]** d

*Parameters (in):*

*Kind:* function

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file of this File Storage for reading with a defined mode.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

<span id="page-127-3"></span>ara::core::Byte > buffer)

the beginning (corresponding to kAtTheBeginning).

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode)

mode) noexcept;

ReadAccessor > >

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadAccessor>](#page-132-5) > ara::per::File

Storage::OpenFileReadOnly (ara::core::StringView fileName, [OpenMode](#page-111-5)

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage. PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

Storage::OpenFileReadOnly (ara::core::StringView fileName, [OpenMode](#page-111-5)

PersistencyFile.fileName of a configured file.

mode, ara::core::Span< ara::core::Byte > buffer) noexcept; fileName File name of the file. May correspond to the

5

128 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

mode Mode with which the file shall be opened.

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Symbol:* OpenFileReadOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadAccessor>](#page-132-5) > ara::per::File

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

combination of modes.

4

*Return value:* ara::core::Result< UniqueHandle<

*Header file:* #include "ara/per/file\_storage.h"

*Description:* Opens a file of this File Storage for reading with a user provided buffer.

speed up multiple small accesses to the file.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName)

ReadWriteAccessor > >

<span id="page-128-0"></span>**8.3.11.13 FileStorage::OpenFileWriteOnly**

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

<span id="page-128-2"></span>**[SWS\_PER\_00377]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

the beginning (corresponding to kAtTheBeginning).

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Errors:*

ReadAccessor > >

buffer Memory to be used for block-wise reading.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kFileNotFound Returned if the provided file does not exist in the File Storage. PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

Storage::OpenFileWriteOnly (ara::core::StringView fileName) noexcept;

<span id="page-128-1"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

The provided buffer will be used by the ReadAccessor to implement block-wise reading to

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadWriteAccessor>](#page-142-7) > ara::per::File

5

129 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Parameters (in):* fileName File name of the file. May correspond to the

4

*Errors:*

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-129-0"></span>**[SWS\_PER\_00115]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

*Description:* Opens a file of this File Storage for writing.

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

mode) noexcept;

ReadWriteAccessor > >

The file is truncated (corresponding to kTruncate).

If the file does not exist, it is created.

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode)

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kTooManyFiles Returned if the number of files would get larger than

created.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

Storage::OpenFileWriteOnly (ara::core::StringView fileName, [OpenMode](#page-111-5)

fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured.

PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

5

130 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadWriteAccessor>](#page-142-7) > ara::per::File

structural integrity is corrupted.

currently being executed.

insufficient for a new file.

RecoverFile, or ResetFile with the same file name is

the configured maxNumberOfFiles when the file is

<span id="page-129-1"></span>PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

the configured maxNumberOfFiles when the file is

PersistencyFile.fileName of a configured file.

below, or a vendor specific error.

structural integrity is corrupted.

currently being executed.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined

RecoverFile, or ResetFile with the same file name is

4

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-130-0"></span>**[SWS\_PER\_00431]** d

*Parameters (in):*

*Errors:*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* re-entrant

*Scope:* [class ara::per::FileStorage](#page-116-6)

*Return value:* ara::core::Result< UniqueHandle<

Truncate).

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

<span id="page-130-1"></span>ara::core::Byte > buffer)

ReadWriteAccessor > >

*Description:* Opens a file of this File Storage for writing with a defined mode.

If the file does not exist, it is created.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kTooManyFiles Returned if the number of files would get larger than

created. PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

Storage::OpenFileWriteOnly (ara::core::StringView fileName, [OpenMode](#page-111-5)

mode, ara::core::Span< ara::core::Byte > buffer) noexcept; fileName File name of the file. May correspond to the

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise writing.

PerErrc::kIllegalWriteAccess Returned if the File Storage is configured as read-only. PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kIntegrityCorrupted Returned if stored data cannot be read because the

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kResourceBusy Returned if the file is already open, or if DeleteFile,

5

131 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The file will be closed when the returned UniqueHandle goes out of scope.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

*Symbol:* OpenFileWriteOnly(ara::core::StringView fileName, OpenMode mode, ara::core::Span<

*Syntax:* ara::core::Result[<UniqueHandle](#page-82-5)[<ReadWriteAccessor>](#page-142-7) > ara::per::File

currently being executed.

insufficient for a new file.

combination of modes.

4

*Description:* Opens a file of this File Storage for writing with a user provided buffer.

speed up multiple small accesses to the file. If the file does not exist, it is created.

*Header file:* #include "ara/per/file\_storage.h"

<span id="page-131-0"></span>**8.3.12 Origin**

*Values:*

<span id="page-131-2"></span>**[SWS\_PER\_00146]** d

*Kind:* enumeration *Symbol:* Origin

<span id="page-131-1"></span>**8.3.13 ReadAccessor Class**

[age::OpenFileReadWrite](#page-123-2).

*Scope:* namespace ara::per *Underlying type:* std::uint32\_t

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Specification of origin used in MovePosition.

Truncate).

*[00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139,](#page-20-2) [RS\\_AP\\_00144\)](#page-21-4)*

*Syntax:* enum class Origin : std::uint32\_t {...};

c*[\(RS\\_PER\\_00003,](#page-23-0) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00125,](#page-16-2) [RS\\_AP\\_00143\)](#page-21-0)*

PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kInvalidOpenMode Returned if the passed mode contains an invalid

PerErrc::kTooManyFiles Returned if the number of files would get larger than

created. PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-131-3"></span>kBeginning= 0 Seek from the beginning of the file. kCurrent= 1 Seek from the current position.

kEnd= 2 Seek from the end of the file.

This section shows the methods available for a [ara::per::ReadAccessor](#page-132-5) object obtained from a call to [ara::per::FileStorage::OpenFileReadOnly](#page-126-2), and for the inheriting [ara::per::ReadWriteAccessor](#page-142-7) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-128-1) or [ara::per::FileStor-](#page-123-2)

132 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_PER\\_00010,](#page-25-0) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_-](#page-15-0) [00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_-](#page-18-0)*

The provided buffer will be used by the ReadWriteAccessor to implement block-wise writing to

insufficient for a new file.

combination of modes.

the configured maxNumberOfFiles when the file is

<span id="page-132-4"></span>**[SWS\_PER\_00342]** d

<span id="page-132-3"></span>**[SWS\_PER\_00461]** d

<span id="page-132-1"></span>**[SWS\_PER\_00413]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-132-2"></span>**[SWS\_PER\_00415]** d

*Kind:* function

*Kind:* function

*Kind:* function *Symbol:* ReadAccessor()

*Kind:* class

*Symbol:* ReadAccessor *Scope:* namespace ara::per

*Syntax:* class ara::per::ReadAccessor {...};

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00146\)](#page-21-6)*

<span id="page-132-0"></span>**8.3.13.1 ReadAccessor::ReadAccessor**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* ReadAccessor(ReadAccessor &&ra) *Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* ReadAccessor(const ReadAccessor &)

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

for checking the current size of the file (GetSize).

*Syntax:* ara::per::ReadAccessor::ReadAccessor ()=delete;

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00146\)](#page-21-6)*

*Syntax:* ara::per::ReadAccessor::ReadAccessor (ReadAccessor &&ra)=delete;

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::per::ReadAccessor::ReadAccessor (const ReadAccessor &)=delete;

133 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The default constructor for ReadAccessor shall not be used.

*Description:* The move constructor for ReadAccessor shall not be used.

*Description:* The copy constructor for ReadAccessor shall not be used.

<span id="page-132-5"></span>It provides binary and text mode methods for checking or getting the current byte/character (PeekByte/PeekChar, GetByte/GetChar) methods for reading a section of a binary/text file (ReadBinary/ReadText), a method to read a line of text (ReadLine), and methods for checking and setting the current position in the file (GetPosition, SetPosition, MovePosition, IsEof) and

*Header file:* #include "ara/per/read\_accessor.h" *Description:* ReadAccessor is used to read file data.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-133-0"></span>**8.3.13.2 ReadAccessor::operator=**

*Symbol:* operator=(ReadAccessor &&ra) *Scope:* [class ara::per::ReadAccessor](#page-132-5)

=delete; *Header file:* #include "ara/per/read\_accessor.h"

*Symbol:* operator=(const ReadAccessor &) *Scope:* [class ara::per::ReadAccessor](#page-132-5)

<span id="page-133-1"></span>**8.3.13.3 ReadAccessor::~ReadAccessor**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Destructor for ReadAccessor.

&)=delete; *Header file:* #include "ara/per/read\_accessor.h"

*Syntax:* [ReadAccessor&](#page-132-5) ara::per::ReadAccessor::operator= [\(ReadAccessor](#page-132-5) &&ra) &

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* [ReadAccessor&](#page-132-5) ara::per::ReadAccessor::operator= (const [ReadAccessor](#page-132-5)

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00134,](#page-19-1)*

134 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The move assignment operator for ReadAccessor shall not be used.

*Description:* The copy assignment operator for ReadAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00145\)](#page-21-2)*

*Syntax:* ara::per::ReadAccessor::~ReadAccessor () noexcept;

<span id="page-133-2"></span>**[SWS\_PER\_00414]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

<span id="page-133-3"></span>**[SWS\_PER\_00416]** d

<span id="page-133-4"></span>**[SWS\_PER\_00417]** d

*[RS\\_AP\\_00145\)](#page-21-2)*

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Symbol:* ~ReadAccessor()

*Kind:* function

*Kind:* function

it contains any of the errors defined below, or a

contains any of the errors defined below, or a vendor

vendor specific error.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

specific error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails.

PerErrc::kIsEof Returned if the current position is at the end of the

file or if the file is empty.

<span id="page-134-0"></span>**8.3.13.4 ReadAccessor::PeekChar**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

<span id="page-134-4"></span>noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Returns the character at the current position of the file.

The current position is not changed.

*Syntax:* ara::core::Result<char> ara::per::ReadAccessor::PeekChar () const

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error,

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::core::Result<ara::core::Byte> ara::per::ReadAccessor::PeekByte ()

5

135 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* ara::core::Result< ara::core::Byte > A Result containing a byte. In case of an error, it

<span id="page-134-2"></span>**[SWS\_PER\_00167]** d

*Kind:* function *Symbol:* PeekChar()

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-134-3"></span>**[SWS\_PER\_00418]** d

*Kind:* function *Symbol:* PeekByte()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

<span id="page-134-1"></span>**8.3.13.5 ReadAccessor::PeekByte**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

<span id="page-134-5"></span>const noexcept;

it contains any of the errors defined below, or a

vendor specific error.

file or if the file is empty.

<span id="page-135-4"></span>PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::core::Result<char> ara::per::ReadAccessor::GetChar () noexcept; *Return value:* ara::core::Result< char > A Result containing a character. In case of an error,

*Description:* Returns the character at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::core::Result<ara::core::Byte> ara::per::ReadAccessor::GetByte ()

5

136 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-135-2"></span>**[SWS\_PER\_00168]** d

*Kind:* function *Symbol:* GetChar()

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-135-3"></span>**[SWS\_PER\_00419]** d

*Kind:* function *Symbol:* GetByte()

<span id="page-135-1"></span>**8.3.13.7 ReadAccessor::GetByte**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

<span id="page-135-5"></span>noexcept;

*Errors:*

<span id="page-135-0"></span>**8.3.13.6 ReadAccessor::GetChar**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Returns the byte at the current position of the file.

The current position is not changed.

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

contains any of the errors defined below, or a vendor

contains any of the errors defined below, or a vendor

4 *Return value:* ara::core::Result< ara::core::Byte > A Result containing a byte. In case of an error, it

*Description:* Returns the byte at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132,](#page-18-0)*

*Syntax:* ara::core::Result<ara::core::String> ara::per::ReadAccessor::ReadText

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

*Description:* Reads all remaining characters into a String, starting from the current position.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

137 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00136,](#page-20-0) [RS\\_AP\\_00139\)](#page-20-2)*

position is in the middle of a code point. The current position is set to the end of the file. In case of an error, the current position is not changed.

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-136-1"></span>**[SWS\_PER\_00420]** d

*Kind:* function *Symbol:* ReadText()

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

<span id="page-136-0"></span>**8.3.13.8 ReadAccessor::ReadText**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-136-2"></span>() noexcept;

*Header file:* #include "ara/per/read\_accessor.h"

*Errors:*

specific error.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

specific error.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The returned string may start with an incomplete Unicode code point in case the current read

<span id="page-137-3"></span>contains any of the errors defined below, or a vendor

A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or

a vendor specific error.

<span id="page-137-1"></span>**[SWS\_PER\_00165]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Symbol:* ReadText(std::uint64\_t n) *Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-137-0"></span>**8.3.13.9 ReadAccessor::ReadBinary**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Return value:* ara::core::Result< ara::core::Vector<

ara::core::Byte > >

<span id="page-137-2"></span>**[SWS\_PER\_00421]** d

*Kind:* function *Symbol:* ReadBinary()

*Exception Safety:* noexcept *Thread Safety:* no

*Syntax:* ara::core::Result<ara::core::String> ara::per::ReadAccessor::ReadText

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

specific error.

file or if the file is empty.

<span id="page-137-4"></span>PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The returned string may start and/or end with incomplete Unicode code points in case the current read position and/or the last read character (code unit) is in the middle of a code point.

If the end of the file is reached, the number of returned characters can be less than the

requested number, and the current position is set to the end of the file.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> > ara::per::Read

*Errors:* PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. 5

138 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-137-5"></span>Accessor::ReadBinary () noexcept;

(std::uint64\_t n) noexcept; *Parameters (in):* n Number of characters to read.

*Description:* Reads a number of characters into a String, starting from the current position.

The current position is advanced accordingly.

In case of an error, the current position is not changed.

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00136,](#page-20-0) [RS\\_AP\\_00139\)](#page-20-2)*

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

*Syntax:* ara::core::Result<ara::core::Vector<ara::core::Byte> > ara::per::Read Accessor::ReadBinary (std::uint64\_t n) noexcept;

*Description:* Reads all remaining bytes into a Vector of Byte, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Parameters (in):* n Number of bytes to read.

*Description:* Reads a number of bytes into a Vector of Byte, starting from the current position. The current position is advanced accordingly.

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

number, and the current position is set to the end of the file. In case of an error, the current position is not changed.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

139 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-138-0"></span>**[SWS\_PER\_00422]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Symbol:* ReadBinary(std::uint64\_t n) *Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Return value:* ara::core::Result< ara::core::Vector<

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-138-2"></span>ara::core::Byte > >

PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

file or if the file is empty.

<span id="page-138-1"></span>A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or

a vendor specific error.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

If the end of the file is reached, the number of returned bytes can be less than the requested

<span id="page-139-5"></span>contains any of the errors defined below, or a vendor

<span id="page-139-0"></span>**8.3.13.10 ReadAccessor::ReadLine**

*Symbol:* ReadLine(char delimiter='\n') *Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-139-1"></span>**8.3.13.11 ReadAccessor::GetSize**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Syntax:* ara::core::Result<ara::core::String> ara::per::ReadAccessor::ReadLine

*Return value:* ara::core::Result< ara::core::String > A Result containing a String. In case of an error, it

*Description:* Reads a complete line of characters into a String, advancing the current position accordingly.

omitted. The delimiter itself is not included in the returned String.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00136,](#page-20-0) [RS\\_-](#page-20-2)*

In case of an error, the current position is not changed.

*Syntax:* std::uint64\_t ara::per::ReadAccessor::GetSize () const noexcept;

<span id="page-139-4"></span>5

140 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Return value:* std::uint64\_t The current size of the file in bytes.

position is in the middle of a code point.

is set to the end of the file.

specific error.

file or if the file is empty.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the decryption of stored data fails. PerErrc::kIsEof Returned if the current position is at the end of the

PerErrc::kAuthenticationFailed Returned if checking the MAC of stored data fails.

The end of the line is demarcated by the delimiter, or by "\\n" (ASCII 0x0a) if that parameter is

If the end of the file is reached, the remaining characters are returned and the current position

Only Unicode code points with one character (code unit) can be used as delimiters. The returned string may start with an incomplete Unicode code point in case the current read

(char delimiter='\n') noexcept;

*Parameters (in):* delimiter The character that is used as delimiter.

<span id="page-139-2"></span>**[SWS\_PER\_00119]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*[AP\\_00139\)](#page-20-2)*

<span id="page-139-3"></span>**[SWS\_PER\_00424]** d

*Kind:* function *Symbol:* GetSize()

*Exception Safety:* noexcept *Thread Safety:* no

4

c*[\(RS\\_PER\\_00017,](#page-26-6) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0) [RS\\_AP\\_00127,](#page-17-1)*

*Syntax:* std::uint64\_t ara::per::ReadAccessor::GetPosition () const noexcept; *Return value:* std::uint64\_t The current position in the file in bytes from the

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-140-5"></span>beginning of the file.

<span id="page-140-4"></span>beginning of the file.

error.

the file.

of the errors defined below, or a vendor specific

*Header file:* #include "ara/per/read\_accessor.h" *Description:* Returns the current size of a file in bytes.

*[RS\\_AP\\_00128,](#page-17-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132\)](#page-18-0)*

<span id="page-140-0"></span>**8.3.13.12 ReadAccessor::GetPosition**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

<span id="page-140-1"></span>**8.3.13.13 ReadAccessor::SetPosition**

*Symbol:* SetPosition(std::uint64\_t position) *Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Sets the current position relative to the beginning of the file.

*Description:* Returns the current position relative to the beginning of the file.

The returned position may be at the end of the file.

*Syntax:* ara::core::Result<void> ara::per::ReadAccessor::SetPosition (std::uint64\_t position) noexcept;

*Parameters (in):* position Current position in the file in bytes from the

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

*Errors:* PerErrc::kInvalidPosition Returned if the given position is beyond the end of

141 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

In case of an error, the current position is not changed.

<span id="page-140-2"></span>**[SWS\_PER\_00162]** d

*Kind:* function *Symbol:* GetPosition()

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-140-3"></span>**[SWS\_PER\_00163]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

*Syntax:* ara::core::Result<std::uint64\_t> ara::per::ReadAccessor::MovePosition [\(Origin](#page-131-3) origin, std::int64\_t offset) noexcept; *Parameters (in):* origin Starting point from which to move 'offset' bytes.

*Return value:* ara::core::Result< std::uint64\_t > A Result containing the new position in bytes from

*Errors:* PerErrc::kInvalidPosition Returned if the resulting position is lower than zero

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

In case of an error, the current position is not changed.

*Syntax:* bool ara::per::ReadAccessor::IsEof () const noexcept;

*Return value:* bool True if the current position is at the end of the file,

142 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

offset Offset in bytes relative to 'origin'. Can be positive in

the end of the file.

specific error.

false otherwise.

or beyond the end of the file.

<span id="page-141-5"></span>case of kBeginning and kCurrent and negative in case of kCurrent and kEnd. In case of kCurrent, an offset of zero will not change the current position. In case of kEnd, an offset of zero will set the position to

the beginning of the file. In case of an error, it contains any of the errors defined below, or a vendor

*[RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Symbol:* MovePosition(Origin origin, std::int64\_t offset)

<span id="page-141-0"></span>**8.3.13.14 ReadAccessor::MovePosition**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

*[RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

<span id="page-141-1"></span>**8.3.13.15 ReadAccessor::IsEof**

*Scope:* [class ara::per::ReadAccessor](#page-132-5)

*Header file:* #include "ara/per/read\_accessor.h"

*Description:* Checks if the current position is at end of file.

<span id="page-141-2"></span>**[SWS\_PER\_00107]** d

<span id="page-141-4"></span>*Kind:* function *Symbol:* IsEof()

*Exception Safety:* noexcept *Thread Safety:* no

*Description:* Moves the current position in the file relative to the Origin.

<span id="page-141-3"></span>**[SWS\_PER\_00164]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_-](#page-18-0)*

This section shows the methods available for a [ara::per::ReadWriteAccessor](#page-142-7) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-128-1)

*Syntax:* class ara::per::ReadWriteAccessor : public ReadAccessor {...};

*Syntax:* ara::per::ReadWriteAccessor::ReadWriteAccessor ()=delete;

<span id="page-142-6"></span>5

143 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Description:* The default constructor for ReadWriteAccessor shall not be used.

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00146\)](#page-21-6)*

<span id="page-142-7"></span>It provides the WriteBinary and WriteText methods featuring a Result for controlled, unformatted writing, and the operator<< method for simple formatted writing. It also provides

SyncToFile() to flush the buffer of the operating system to the physical storage.

*[00132\)](#page-18-0)*

<span id="page-142-0"></span>**8.3.14 ReadWriteAccessor Class**

*Symbol:* ReadWriteAccessor *Scope:* namespace ara::per *Base class:* ReadAccessor

<span id="page-142-5"></span>**[SWS\_PER\_00343]** d

<span id="page-142-4"></span>**[SWS\_PER\_00462]** d

<span id="page-142-3"></span>**[SWS\_PER\_00122]** d

*Kind:* function *Symbol:* SyncToFile()

*Kind:* function

*Symbol:* ReadWriteAccessor()

*Scope:* [class ara::per::ReadWriteAccessor](#page-142-7)

<span id="page-142-2"></span>**8.3.14.2 ReadWriteAccessor::SyncToFile**

*Scope:* [class ara::per::ReadWriteAccessor](#page-142-7)

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Kind:* class

or [ara::per::FileStorage::OpenFileReadWrite](#page-123-2).

*Header file:* #include "ara/per/read\_write\_accessor.h"

c*[\(RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00122,](#page-16-1) [RS\\_AP\\_00146\)](#page-21-6)*

<span id="page-142-1"></span>**8.3.14.1 ReadWriteAccessor::ReadWriteAccessor**

*Description:* ReadWriteAccessor is used to read and write file data.

of the errors defined below, or a vendor specific

insufficient for the changed file.

configured maximumAllowedSize of the File

<span id="page-143-2"></span>of the errors defined below, or a vendor specific

4 *Syntax:* ara::core::Result<void> ara::per::ReadWriteAccessor::SyncToFile ()

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00128,](#page-17-0)*

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result<void> ara::per::ReadWriteAccessor::SetFileSize

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

5

144 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kInvalidSize Returned if the new size is larger than the current size.

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

stored data fails.

(std::uint64\_t size) noexcept; *Parameters (in):* size New size of the file.

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kEncryptionFailed Returned if the encryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the changed file would exceed the

Storage.

PerErrc::kAuthenticationFailed Returned if calculating the MAC of stored data fails.

noexcept;

*Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-143-0"></span>**8.3.14.3 ReadWriteAccessor::SetFileSize**

*Symbol:* SetFileSize(std::uint64\_t size) *Scope:* [class ara::per::ReadWriteAccessor](#page-142-7)

*Header file:* #include "ara/per/read\_write\_accessor.h"

<span id="page-143-1"></span>**[SWS\_PER\_00428]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

*Errors:*

*Description:* Triggers flushing of the current file content to the physical storage.

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-144-2"></span>of the errors defined below, or a vendor specific

insufficient for the changed file.

configured maximumAllowedSize of the File

4 *Description:* Reduces the size of the file to 'size', effectively removing the current content of the file beyond

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00128,](#page-17-0)*

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00129,](#page-18-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Syntax:* ara::core::Result<void> ara::per::ReadWriteAccessor::WriteText (

*Parameters (in):* s A StringView containing the characters to be written. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

145 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00136,](#page-20-0) [RS\\_AP\\_00139\)](#page-20-2)*

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the changed file would exceed the

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

Storage.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

The expected state of the file for each supported error can be expected to be as follows: k PhysicalStorageFailure: The state of the file is unknown. It could have been entirely destroyed. kEncryptionFailed: The content of the file and the current position will have been updated, but could not be persisted. The persisted file will reflect an older version of the file. kOutOfStorage Space: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at the end of the file.

stored data fails.

ara::core::StringView s) noexcept;

the file otherwise. If 'size' is 0, the current file position will also be set to 0.

The current file position is unchanged if it is lower than 'size', or set to the last valid position in

this size.

<span id="page-144-0"></span>**8.3.14.4 ReadWriteAccessor::WriteText**

*Symbol:* WriteText(ara::core::StringView s) *Scope:* [class ara::per::ReadWriteAccessor](#page-142-7)

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a StringView to the file.

not have changed.

<span id="page-144-1"></span>**[SWS\_PER\_00166]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

<span id="page-145-5"></span>of the errors defined below, or a vendor specific

insufficient for the changed file.

configured maximumAllowedSize of the File

<span id="page-145-0"></span>**8.3.14.5 ReadWriteAccessor::WriteBinary**

*Scope:* [class ara::per::ReadWriteAccessor](#page-142-7)

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a Span of Byte to the file.

<span id="page-145-1"></span>**8.3.14.6 ReadWriteAccessor::operator<<**

*Symbol:* operator<<(ara::core::StringView s) *Scope:* [class ara::per::ReadWriteAccessor](#page-142-7)

<span id="page-145-2"></span>**[SWS\_PER\_00125]** d

*Kind:* function

not have changed.

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132,](#page-18-0) [RS\\_AP\\_00135,](#page-19-0) [RS\\_AP\\_00139\)](#page-20-2)*

*Symbol:* WriteBinary(ara::core::Span< const ara::core::Byte > b)

*Syntax:* ara::core::Result<void> ara::per::ReadWriteAccessor::WriteBinary (

*Parameters (in):* b A Span of Byte containing the bytes to be written. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any

File can be used to force Persistency to persist the file content.

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

<span id="page-145-4"></span>5

146 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

ara::core::Span< const ara::core::Byte > b) noexcept;

error.

PerErrc::kPhysicalStorageFailure Returned if access to the physical storage fails. PerErrc::kValidationFailed Returned if the validity of stored data cannot be ensured. PerErrc::kEncryptionFailed Returned if the encryption or decryption of stored data fails. PerErrc::kOutOfStorageSpace Returned if the available physical storage space is

PerErrc::kQuotaExceeded Returned if the changed file would exceed the

PerErrc::kAuthenticationFailed Returned if calculating or checking the MAC of

Storage.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

The expected state of the file for each supported error can be expected to be as follows: k PhysicalStorageFailure: The state of the file is unknown. It could have been entirely destroyed. kEncryptionFailed: The content of the file and the current position will have been updated, but could not be persisted. The persisted file will reflect an older version of the file. kOutOfStorage Space: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at the end of the file.

stored data fails.

<span id="page-145-3"></span>**[SWS\_PER\_00423]** d

*Kind:* function

*Exception Safety:* noexcept *Thread Safety:* no

4

c*[\(RS\\_PER\\_00001,](#page-22-0) [RS\\_PER\\_00004,](#page-23-1) [RS\\_AP\\_00119,](#page-14-2) [RS\\_AP\\_00120,](#page-15-0) [RS\\_AP\\_00121,](#page-16-0)*

147 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

written.

This operator is just a comfort feature for non-safety critical applications. If an error occurs

*Parameters (in):* s The StringView containing the characters to be

*Syntax:* [ReadWriteAccessor&](#page-142-7) ara::per::ReadWriteAccessor::operator<< ( ara::core::StringView s) noexcept;

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

during this operation, it is silently ignored.

*Exception Safety:* noexcept *Thread Safety:* no

*[RS\\_AP\\_00127,](#page-17-1) [RS\\_AP\\_00132\)](#page-18-0)*

*Header file:* #include "ara/per/read\_write\_accessor.h" *Description:* Writes the content of a StringView to the file.

<span id="page-147-0"></span>**9 Service Interfaces**

The [Persistency](#page-9-1) does not provide any service interfaces via ara::com.

<span id="page-148-0"></span>**A Mentioned Class Tables**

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

*Referrable*, *PackageableElement*, *[Referrable](#page-167-2)*

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-148-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Note* This meta-class represents the ability to support the formal modeling of application software on the

**Tags:**atp.recommendedPackage=AdaptiveApplicationSwComponentTypes *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

adaptive platform.

**Tags:**

<span id="page-148-2"></span>**Table A.1: AdaptiveApplicationSwComponentType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-148-3)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*

<span id="page-148-3"></span>**Table A.2: ApplicationDataType**

5

149 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-153-0)*, *Multilanguage*

<span id="page-148-1"></span>0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalBehavior.shortName, internal

AdaptiveApplicationSwComponentType for the AUTOSAR

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*, *SwComponentType*

4

[SwDataDefProps](#page-169-1) 0..1 aggr The properties of this AutosarDataType.

<span id="page-149-3"></span>**Table A.3: AutosarDataType**

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

**Table A.4: BaseType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

5

150 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 attr This specifies, how an object of the current BaseType is

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:**xml.sequenceOffset=100

container in bits.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

*Note* This abstract meta-class represents the ability to specify a platform dependent base type. *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=swDataDefProps

*Class AutosarDataType* (abstract)

*Class BaseType* (abstract)

*Subclasses* SwBaseType *Aggregated by* ARPackage.element

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by [BaseType](#page-149-3)*[.baseTypeDefinition](#page-149-1)

String

BaseTypeEncoding

*Element*, *[Referrable](#page-167-2)*

*Attribute Type Mult. Kind Note*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

<span id="page-149-0"></span>swDataDef Props

<span id="page-149-1"></span>baseType Definition

<span id="page-149-2"></span>baseType Encoding

*Attribute Type Mult. Kind Note*

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

0..1 ref This reference shall be defined to define a type reference

**Tags:**vh.latestBindingTime=preCompileTime

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

BaseType with shortName: "MyUnsignedInt" native

4

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

<span id="page-150-0"></span>**Table A.5: BaseTypeDirectDefinition**

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-148-3)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.6: CppImplementationDataType**

151 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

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

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*

*Subclasses* CustomCppImplementationDataType, StdCppImplementationDataType

MCM systems.

a header file. For example

Declaration: "unsigned short"

**Tags:**xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

*Class* **BaseTypeDirectDefinition**

*Class CppImplementationDataType* (abstract)

C++ language binding

CppImplementation DataTypeElement

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

typeReference [CppImplementation](#page-150-0) [DataType](#page-150-0)

namespace (ordered)

subElement (ordered)

template Argument (ordered)

native Declaration

*Enumeration* **CryptoKeySlotUsageEnum**

<span id="page-151-1"></span>encryption Key slot usage for encryption

<span id="page-151-2"></span>verification Key slot usage for verification

*Literal Description*

*Class* **Executable**

*Aggregated by* ARPackage.element

Executable

ExecutionState ReportingBehavior

RootSwComponent Prototype

Enum

<span id="page-151-3"></span>version [StrongRevisionLabel](#page-169-0) [String](#page-169-0)

ImplementationProps

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

*Note* This enum defines the possible roles of the keySlotUsage.

<span id="page-151-5"></span>[CryptoKeySlotMapping](#page-157-0)[.keySlotUsage](#page-157-1)

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.recommendedPackage=Executables

*Note* This meta-class represents an executable program.

*PackageableElement*, *[Referrable](#page-167-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Aggregated by* [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-157-3)[.keySlotUsage,](#page-157-4) [PersistencyDeploymentTo](#page-157-0)

<span id="page-151-0"></span>**Table A.7: CryptoKeySlotUsageEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*,

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

TimeValue 0..1 attr This attribute describes the minimum timer resolution

<span id="page-151-4"></span>context.

0..1 attr Version of the executable.

**Table A.8: Executable**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::FunctionalClusterInteractsWithFunctionalClusterMapping *Note* This meta-class identifies a relation between functional clusters on the adaptive platform such one

5

152 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

*Class FunctionalClusterInteractsWithFunctionalClusterMapping* (abstract)

*Element*, *[Referrable](#page-167-2)*, *UploadablePackageElement*

functional cluster can call APIs of the other functional cluster.

platform implementation.

\* aggr This aggregation contains the collection of

build the enclosing Executable.

0..1 attr this attribute controls the execution state reporting behavior of the enclosing Executable.

0..1 aggr This represents the root SwCompositionPrototype of the

implementation-specific properties necessary to properly

(TimeValue of one tick) that is required by the Executable.

Executable. This aggregation is required (in contrast to a direct reference of a SwComponentType) in order to support the definition of instanceRefs in Executable

4

**Table A.9: FunctionalClusterInteractsWithFunctionalClusterMapping**

*Note* This meta-class represents the ability to define a mapping between any functional cluster modeled as a

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-151-4)*,

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*, *UploadablePackageElement*

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

[PersistencyDeployment](#page-156-0) 0..1 ref This reference identifies the applicable Persistency Deployment.

process [Process](#page-165-0) 0..1 ref "This reference identifies the applicable process.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by* [FunctionalClusterInteractsWithPersistencyDeploymentMapping](#page-152-0)[.persistencyAccess](#page-152-1)

<span id="page-152-3"></span>readWrite Functional Cluster wants to access persistency with a read and write semantics.

<span id="page-152-2"></span>read Functional Cluster wants to access persistency with a read semantics.

<span id="page-152-4"></span>write Functional Cluster wants to access persistency with a write semantics.

**Table A.10: FunctionalClusterInteractsWithPersistencyDeploymentMapping**

*Note* This meta-class provides possible values about how functional clusters may use persistency with

**Table A.11: FunctionalClusterPersistencyAccessEnum**

153 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

0..1 ref This reference identifies the client functional cluster that

0..1 attr This attribute represents the definition of the persistency

<span id="page-152-5"></span>PersistencyDeploymentMapping.

for the handling of files at run-time in the context of the enclosing FunctionalClusterInteractsWithPersistency

access of all kinds of persisted data at run-time in the context of the enclosing FunctionalClusterInteractsWith

<span id="page-152-0"></span>wants to use persistency.

DeploymentMapping.

CryptoKeySlotMapping, ComSecOcToCryptoKeySlotMapping, DeterministicSyncMasterToTimeBase ConsumerMapping, [FunctionalClusterInteractsWithPersistencyDeploymentMapping,](#page-152-0) [Persistency](#page-157-3) [DeploymentElementToCryptoKeySlotMapping,](#page-157-3) [PersistencyDeploymentToCryptoKeySlotMapping,](#page-157-0) PersistencyDeploymentToDltLogSinkMapping, TimeBaseProviderToPersistencyMapping, UcmToTime

*Subclasses* ArtifactChecksumToCryptoProviderMapping, ComCertificateToCryptoCertificateMapping, ComKeyTo

*Class FunctionalClusterInteractsWithFunctionalClusterMapping* (abstract)

*Class* **FunctionalClusterInteractsWithPersistencyDeploymentMapping**

**Tags:**atp.recommendedPackage=FCInteractions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

subclass of NonOsModuleInstantiation and a PersistencyDeployment.

BaseResourceMapping

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

*Enumeration* **FunctionalClusterPersistencyAccessEnum**

respect to the direction of access.

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=2

**Tags:**atp.EnumerationLiteralIndex=1

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

NonOsModule Instantiation

[FunctionalCluster](#page-152-5) [PersistencyAccess](#page-152-5)

[Enum](#page-152-5)

*Literal Description*

functional Cluster

maxNumberOf Files

<span id="page-152-1"></span>persistency Access

persistency Deployment

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-167-2)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

154 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

<span id="page-153-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2 EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeup SleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeature Relation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, I SignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticast Group, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, *[PersistencyDeploymentElement](#page-156-1)*, *[PersistencyInterfaceElement](#page-160-0)*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, [ProcessTo](#page-166-1) [MachineMapping,](#page-166-1) Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

**Stereotypes:** isOfType

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-154-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-154-0"></span>**Table A.12: Identifiable**

*Base ARObject*, *AbstractProvidedPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-153-0)*,

PortInterface 0..1 tref The interface that this port provides.

**Table A.13: PPortPrototype**

155 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-165-1)*, *[Referrable](#page-167-2)*

*Note* Component port providing a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class* **PPortPrototype**

provided Interface

*Class* **PRPortPrototype**

*Literal Description*

*Class* **PersistencyDataElement**

provided Required Interface

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-155-1"></span>**Tags:**atp.EnumerationLiteralIndex=0

and provides an initial value.

*Attribute Type Mult. Kind Note* – – – – –

persistency on the required side.

*Attribute Type Mult. Kind Note*

*Class* **PersistencyDataRequiredComSpec**

*Base ARObject*, *RPortComSpec*

[Element](#page-155-1)

dataElement [PersistencyData](#page-155-1)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by [PersistencyDeployment](#page-156-0)*[.updateStrategy,](#page-156-8) *[PersistencyInterface](#page-159-2)*[.updateStrategy](#page-160-3)

<span id="page-155-4"></span>delete The update strategy is to delete all values on the level of the respective collection.

*Note* This enumeration provides possible values for the update strategy on interface/storage level.

keepExisting The update strategy is to keep the existing values on the level of the respective collection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

the context of the enclosing PersistencyKeyValueStorageInterface.

*Referrable*, *[PersistencyInterfaceElement](#page-160-0)*, *[Referrable](#page-167-2) Aggregated by AtpClassifier*.atpFeature, [PersistencyKeyValueStorageInterface](#page-161-0)[.dataElement](#page-161-3)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

<span id="page-155-3"></span>**Table A.15: PersistencyCollectionLevelUpdateStrategyEnum**

*Note* This meta-class represents the ability to formally specify a piece of data that is subject to persistency in

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-153-0)*, *Multilanguage*

<span id="page-155-5"></span>**Table A.16: PersistencyDataElement**

*Note* This meta-class represents the ability to define port-specific attributes for supporting use cases of data

5

156 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Aggregated by AbstractRequiredPortPrototype*.requiredComSpec, PortPrototypeBlueprint.requiredComSpec

PersistencyDataElement represents also a key-value pair of the deployed PersistencyKeyValueStorage

0..1 ref This refrence represents the PersistencyDataElement for

which the PersistencyDataRequiredComSpec applies.

*Note* This kind of PortPrototype can take the role of both a required and a provided PortPrototype. *Base ARObject*, *AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *Atp Feature*, *AtpPrototype*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[PortPrototype](#page-165-1)*, *[Referrable](#page-167-2)*

> <span id="page-155-0"></span>PortInterface 0..1 tref This represents the PortInterface used to type the PRPort Prototype

> > **Table A.14: PRPortPrototype**

<span id="page-155-2"></span>**Stereotypes:** isOfType

value for the PersistencyDataElement referenced by the

enclosing PersistencyDataRequiredComSpec

\* aggr This aggregation represents the collection of URIs

enclosing PersistencyDeployment.

\* aggr This aggregation represents the chosen approaches to

0..1 attr This attribute shall be used to specify the update strategy

<span id="page-156-1"></span>0..1 attr The attribute represents the version of the PersistencyFile Storage or PersistencyKeyValueStorage.

0..1 attr This attribute can be used to specify the update strategy

of the respective PersistencyDeploymentElement.

PersistencyDeployment.

handle redundancy.

relevant for the enclosing PersistencyDeployment.

(unit: bytes) guaranteed at deployment time for the

of the respective PersistencyDeployment as a whole.

(unit: bytes) allowed at deployment time for the enclosing

4

<span id="page-156-0"></span>**Table A.17: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

*Element*, *[Referrable](#page-167-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

<span id="page-156-2"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-156-3"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

**Table A.18: PersistencyDeployment**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

**Table A.19: PersistencyDeploymentElement**

157 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

<span id="page-156-9"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Class* **PersistencyDataRequiredComSpec**

*Class PersistencyDeployment* (abstract)

persistency.

*Aggregated by* ARPackage.element

Uri

<span id="page-156-8"></span>[Handling](#page-163-2)

updateStrategy [PersistencyCollection](#page-155-2)

<span id="page-156-6"></span>version [StrongRevisionLabel](#page-169-0) [String](#page-169-0)

updateStrategy [PersistencyElement](#page-157-8)

[Enum](#page-157-8)

[Enum](#page-155-2)

deploymentUri (ordered)

maximum AllowedSize

minimum SustainedSize

<span id="page-156-4"></span>redundancy Handling

*Subclasses* [PersistencyFileStorage,](#page-159-1) [PersistencyKeyValueStorage](#page-161-1)

*Attribute Type Mult. Kind Note*

<span id="page-156-5"></span>PersistencyDeployment

[PersistencyRedundancy](#page-163-2)

[LevelUpdateStrategy](#page-155-2)

*Class PersistencyDeploymentElement* (abstract)

*Subclasses* [PersistencyFile,](#page-158-1) [PersistencyKeyValuePair](#page-160-1)

<span id="page-156-7"></span>[LevelUpdateStrategy](#page-157-8)

elements of a PersistencyDeployment. *Base ARObject*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[Referrable](#page-167-2)*

*Attribute Type Mult. Kind Note*

*Class* **PersistencyDeploymentElementToCryptoKeySlotMapping**

**Tags:**atp.recommendedPackage=FCInteractions

and a CryptoKeySlot.

*Attribute Type Mult. Kind Note*

<span id="page-157-4"></span>[PersistencyDeployment](#page-156-1)

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

**Tags:**atp.recommendedPackage=FCInteractions

*Aggregated by* ARPackage.element

keySlotUsage [CryptoKeySlotUsage](#page-151-5) [Enum](#page-151-5)

<span id="page-157-7"></span>[Element](#page-156-1)

CryptoKeySlot.

*Aggregated by* ARPackage.element

keySlotUsage [CryptoKeySlotUsage](#page-151-5) [Enum](#page-151-5)

*Literal Description*

<span id="page-157-2"></span>cryptoAlgorithm String

persistency Deployment

<span id="page-157-5"></span>cryptoAlgorithm String

persistency Deployment Element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeploymentElement

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-151-4)*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeployment and a

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-151-4)*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency *Note* This enumeration provides possible values for the update strategy on element level.

*Aggregated by [PersistencyDeploymentElement](#page-156-1)*[.updateStrategy,](#page-156-7) *[PersistencyInterfaceElement](#page-160-0)*[.updateStrategy](#page-160-2)

5

158 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**Table A.21: PersistencyDeploymentToCryptoKeySlotMapping**

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*, *UploadablePackageElement*

String 0..1 attr This attribute defines the cryptographic algorithm used for

<span id="page-157-6"></span><span id="page-157-1"></span>[PersistencyDeployment](#page-156-0) 0..1 ref This reference represents the mapped Persistency Deployment.

<span id="page-157-8"></span>case of verification.

**Table A.20: PersistencyDeploymentElementToCryptoKeySlotMapping**

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*, *UploadablePackageElement*

String 0..1 attr This attribute defines the cryptographic algorithm used for

Deployment.

<span id="page-157-0"></span>case of verification.

<span id="page-157-3"></span>hashing, encryption, decryption, signature/MAC

hashing, encryption, decryption, signature/MAC

verification, or MAC generation.

0..1 attr This attribute defines the role of the keySlot assignment.

verification, or MAC generation.

0..1 ref This reference represents the mapped Persistency

0..1 attr This attribute defines the role of the keySlot assignment.

4

<span id="page-158-1"></span>**Table A.22: PersistencyElementLevelUpdateStrategyEnum**

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

*Class* **PersistencyFile**

*Aggregated by* [PersistencyFileStorage](#page-159-1)[.file](#page-159-7)

*Class* **PersistencyFileElement**

*Aggregated by* [PersistencyFileStorageInterface](#page-159-0)[.fileElement](#page-159-6)

*Attribute Type Mult. Kind Note*

<span id="page-158-4"></span>delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARObject*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-156-1)*, *[Referrable](#page-167-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Base ARObject*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[PersistencyInterfaceElement](#page-160-0)*, *[Referrable](#page-167-2)*

behavior for accessing the represented file at run-time.

<span id="page-158-7"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-158-6"></span>fileName String 0..1 attr This attribute holds filename part of the storage location

<span id="page-158-0"></span>**Table A.23: PersistencyFile**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-158-8"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

**Table A.24: PersistencyFileElement**

159 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-158-5"></span>fileName String 0..1 attr This attribute holds the filename part of the storage

content of the PersistencyFile.

content of the PersistencyFile.

location, e.g. file on the file system.

for the PersistencyFile, e.g. file on the file system.

**Tags:**atp.recommendedPackage=PersistencyFiles

*Attribute Type Mult. Kind Note*

<span id="page-158-2"></span>**Tags:**atp.EnumerationLiteralIndex=2

<span id="page-158-3"></span>**Tags:**atp.EnumerationLiteralIndex=1 overwrite The update strategy is to overwrite the respective data item. **Tags:**atp.EnumerationLiteralIndex=0

*Class* **PersistencyFileStorage**

*Aggregated by* ARPackage.element

*Class* **PersistencyFileStorageInterface**

files.

*Aggregated by* ARPackage.element

<span id="page-159-3"></span>maxNumberOf Files

minimum SustainedSize

<span id="page-159-5"></span>redundancy Handling

*[Referrable](#page-167-2)*

*Class PersistencyInterface* (abstract)

cases.

*Aggregated by* ARPackage.element

redundancy [PersistencyRedundancy](#page-163-6) [Enum](#page-163-6)

[Handling](#page-163-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:**atp.recommendedPackage=PersistencyFileStorages

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* This meta-class comes with the ability to define a collection of single files (directory) that creates the

<span id="page-159-7"></span>file [PersistencyFile](#page-158-1) \* aggr This aggregation represents the collection of files

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:**atp.recommendedPackage=PersistencyFileStorageInterfaces

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.25: PersistencyFileStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-159-2)*, *PortInterface*,

FileStorageInterface.

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

<span id="page-159-8"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

PersistencyInterface.

redundancy of storage.

implemented by subclasses

0..1 attr This attribute represents a requirement towards the

\* aggr This aggregation represents the chosen approaches to handle redundancy for the various use cases

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-159-6"></span>fileElement [PersistencyFileElement](#page-158-0) \* aggr This aggregation represents the collection of Persistency

<span id="page-159-2"></span>**Table A.26: PersistencyFileStorageInterface**

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

5

160 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-167-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Subclasses* [PersistencyFileStorageInterface,](#page-159-0) [PersistencyKeyValueStorageInterface](#page-161-0)

*Attribute Type Mult. Kind Note*

<span id="page-159-4"></span>[PersistencyRedundancy](#page-163-2)

<span id="page-159-1"></span>deployment-side counterpart to a PortPrototype typed by a PersistencyFileStorageInterface.

*[PersistencyDeployment](#page-156-0)*, *[Referrable](#page-167-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

<span id="page-159-0"></span>aggregated by the PersistencyFileStorage.

FileStorages in the context of the enclosing Persistency

for the handling of files at run-time in the context of the

(unit: bytes) required at design time for the enclosing

enclosing PersistencyFileStorageInterface.

0..1 attr This attribute can be used to specify the update strategy

<span id="page-160-5"></span>0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyInterfaceElement.

existing key-value-pair in the context of the enclosing

key-value-pair existing in the context of the enclosing

PersistencyKeyValueStorageInterface.

PersistencyKeyValueStorageInterface.

<span id="page-160-1"></span>0..1 attr This attribute identifies the version of the Executable in which the previousDataType was used.

of the respective PersistencyInterface as a whole.

4

<span id="page-160-0"></span>**Table A.27: PersistencyInterface**

*Note* This meta-class provides the abstract ability to define an element of a PortInterface for the support of

**Table A.28: PersistencyInterfaceElement**

key-value-storage stored by a previous version to a new data type used on application software level in

[AutosarDataType](#page-148-3) 0..1 ref This reference identifies the current data type for an

[AutosarDataType](#page-148-3) 0..1 ref This reference identifies the previous data type in a

**Table A.29: PersistencyKeyValueDataTypeMapping**

*Note* This meta-class represents the ability to formally model a key-value pair in the context of the deployment

5

161 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-156-1)*, *[Referrable](#page-167-2)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency *Note* This meta-class represents the ability to define a mapping between an existing data type in a

*Class PersistencyInterface* (abstract)

<span id="page-160-3"></span>[LevelUpdateStrategy](#page-155-2)

*Class PersistencyInterfaceElement* (abstract)

persistency use cases.

<span id="page-160-2"></span>[LevelUpdateStrategy](#page-157-8)

*Class* **PersistencyKeyValueDataTypeMapping**

the current version.

[StrongRevisionLabel](#page-169-0)

[String](#page-169-0)

*Class* **PersistencyKeyValuePair**

of persistency.

*Aggregated by* [PersistencyKeyValueStorage.](#page-161-1)[keyValuePair](#page-161-4)

*Attribute Type Mult. Kind Note*

*Aggregated by* [PersistencyKeyValueStorageInterface.](#page-161-0)[dataTypeMapping](#page-161-8) *Attribute Type Mult. Kind Note*

*Subclasses* [PersistencyDataElement,](#page-155-1) [PersistencyFileElement](#page-158-0) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[Referrable](#page-167-2)*

updateStrategy [PersistencyCollection](#page-155-2)

updateStrategy [PersistencyElement](#page-157-8)

[Enum](#page-157-8)

*Base ARObject*, *Describable*

<span id="page-160-6"></span>currentData Type

<span id="page-160-4"></span>previousData Type

<span id="page-160-7"></span>previous Executable Version

[Enum](#page-155-2)

value for the value side of the key-value pair. Please note that it does not make sense to configure an initial value if the PersistencyDeploymentElement.updateStrategy is set

4

<span id="page-161-6"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the ability to define an initial

**Table A.30: PersistencyKeyValuePair**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*,

**Table A.31: PersistencyKeyValueStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

**Table A.32: PersistencyKeyValueStorageInterface**

*Note* This abstract bas class implements the shared functionality of all mapping between a PortPrototype, a

5

162 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-159-2)*, *PortInterface*,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:**atp.recommendedPackage=PersistencyKeyValueStorageInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*[PersistencyDeployment](#page-156-0)*, *[Referrable](#page-167-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to model a key-value storage on deployment level. **Tags:**atp.recommendedPackage=PersistencyKeyValueStorages

to the value delete.

value of the key-value pair.

<span id="page-161-1"></span>0..1 ref This reference represents the data type applicable for the

<span id="page-161-0"></span>\* aggr This aggregation represents the key-value-pairs owned by the enclosing PersistencyKeyValueStorage.

\* aggr This aggregation represents the collection of Persistency

\* ref This reference identifies the AbstractImplementationData

0..1 aggr This aggregation provides a collection of replacement

<span id="page-161-2"></span>PersistencyKeyValueStorageInterface.

tha aggregation of PersistencyDataElement.

KeyValueStorageInterface.

DataElements in the context of the enclosing Persistency

Types that shall be supported for storing in a key-value storage in addition to the types already determined from

rules for data types used in the context of the enclosing

*Class* **PersistencyKeyValuePair**

<span id="page-161-5"></span>valueDataType AbstractImplementation DataType

*Class* **PersistencyKeyValueStorage**

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Class PersistencyPortPrototypeToDeploymentMapping* (abstract)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

Process, and a specific subclass of PersistencyDeployment.

AbstractImplementation

[PersistencyKeyValue](#page-160-5) [DataTypeMapping](#page-160-5)

*Class* **PersistencyKeyValueStorageInterface**

*Aggregated by* ARPackage.element

<span id="page-161-4"></span>keyValuePair [PersistencyKeyValue](#page-160-1) [Pair](#page-160-1)

data.

*Aggregated by* ARPackage.element

dataElement [PersistencyData](#page-155-1)

dataTypeFor Serialization

<span id="page-161-8"></span>dataType Mapping

*[Referrable](#page-167-2)*

<span id="page-161-3"></span>[Element](#page-155-1)

<span id="page-161-7"></span>DataType

**InstanceRef implemented by:**PortPrototypeIn

ExecutableInstanceRef

<span id="page-162-1"></span>for the mapping.

4

*Element*, *[Referrable](#page-167-2)*, *UploadableExclusivePackageElement*, *UploadablePackageElement Subclasses* [PersistencyPortPrototypeToFileStorageMapping,](#page-162-1) [PersistencyPortPrototypeToKeyValueStorageMapping](#page-162-0)

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

portPrototype [PortPrototype](#page-165-1) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-165-0) 0..1 ref This reference represents the process required as context

**Table A.33: PersistencyPortPrototypeToDeploymentMapping**

*Note* This meta-class represents the ability to define a mapping between a collection of files on deployment

**Tags:**atp.recommendedPackage=PersistencyPortPrototypeToFileStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

fileStorage [PersistencyFileStorage](#page-159-1) 0..1 ref This reference represents the mapped file storage.

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key-value

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

**Tags:**atp.recommendedPackage=PersistencyPortPrototypeToKeyValueStorageMappings

**Table A.35: PersistencyPortPrototypeToKeyValueStorageMapping**

5

163 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-161-2)*, *[Referrable](#page-167-2)*, *UploadableExclusivePackage*

<span id="page-162-2"></span><span id="page-162-0"></span>0..1 ref This reference represents the mapped key-value storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* Abstract class that defines the common attributes for implementations of redundancy.

**Table A.34: PersistencyPortPrototypeToFileStorageMapping**

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-161-2)*, *[Referrable](#page-167-2)*, *UploadableExclusivePackage*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Class PersistencyPortPrototypeToDeploymentMapping* (abstract)

*Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToFileStorageMapping**

level to a given PortPrototype.

*Element*, *UploadablePackageElement*

*Class* **PersistencyPortPrototypeToKeyValueStorageMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class PersistencyRedundancyChecksum* (abstract)

*Base ARObject*, *[PersistencyRedundancyHandling](#page-163-2)*

*Subclasses* [PersistencyRedundancyCrc,](#page-163-3) [PersistencyRedundancyHash](#page-164-7)

[PersistencyKeyValue](#page-161-1)

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

storage.

[Storage](#page-161-1)

*Aggregated by* ARPackage.element

keyValue Storage

4

<span id="page-163-4"></span>algorithmFamily String 0..1 attr This attribute identifies the algorithm family that is used to

<span id="page-163-5"></span>length PositiveInteger 0..1 attr This attribute describes the length of the CRC/Hash in the

**Table A.36: PersistencyRedundancyChecksum**

<span id="page-163-6"></span>**Table A.37: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-163-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency storage

**Table A.38: PersistencyRedundancyEnum**

<span id="page-163-2"></span>5

164 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

The nature of the redundant persistent storage is not further qualified and subject to integrator

This value represents the requirement that redundancy measures are applied on key-value level of a

The nature of the redundancy used on the persistent storage is not further qualified and subject to

execute the CRC/Hash.

<span id="page-163-3"></span>unit bits.

*Aggregated by [PersistencyDeployment](#page-156-0)*[.redundancyHandling,](#page-156-4) *[PersistencyInterface](#page-159-2)*[.redundancyHandling](#page-159-5)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-162-2)*, *[PersistencyRedundancyHandling](#page-163-2) Aggregated by [PersistencyDeployment](#page-156-0)*[.redundancyHandling,](#page-156-4) *[PersistencyInterface](#page-159-2)*[.redundancyHandling](#page-159-5)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

**Tags:**atp.EnumerationLiteralIndex=1

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=2

key-value storage or on file level of a file storage.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by [PersistencyDeployment](#page-156-0)*[.redundancyHandling,](#page-156-4) *[PersistencyInterface](#page-159-2)*[.redundancyHandling](#page-159-5)

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses [PersistencyRedundancyChecksum](#page-162-2)*, [PersistencyRedundancyMOutOfN](#page-164-0)

*Class PersistencyRedundancyChecksum* (abstract)

*Class* **PersistencyRedundancyCrc**

*Enumeration* **PersistencyRedundancyEnum**

level. *Aggregated by [PersistencyInterface](#page-159-2)*[.redundancy](#page-159-4)

level.

decisions.

integrator decisions.

*Class PersistencyRedundancyHandling* (abstract)

storage level.

*Literal Description*

<span id="page-163-1"></span>redundantPer Element

*Base ARObject*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

0..1 attr This attribute controls the scope in which the redundancy

<span id="page-164-1"></span>handling is applied.

4

**Table A.39: PersistencyRedundancyHandling**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This meta-class provides values to control the scope of redundancy measures in the persistency

The redundancy handling shall be applied on element level (key-value pair and file).

<span id="page-164-7"></span>**Table A.40: PersistencyRedundancyHandlingScopeEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by [PersistencyDeployment](#page-156-0)*[.redundancyHandling,](#page-156-4) *[PersistencyInterface](#page-159-2)*[.redundancyHandling](#page-159-5)

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-162-2)*, *[PersistencyRedundancyHandling](#page-163-2) Aggregated by [PersistencyDeployment](#page-156-0)*[.redundancyHandling,](#page-156-4) *[PersistencyInterface](#page-159-2)*[.redundancyHandling](#page-159-5)

*Note* This meta-class formally describes the usage of a Hash for the implementation of redundancy.

<span id="page-164-8"></span>PositiveInteger 0..1 attr Length of the initialization vector.

<span id="page-164-0"></span>**Table A.41: PersistencyRedundancyHash**

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-164-6"></span>m PositiveInteger 0..1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-164-5"></span>n PositiveInteger 0..1 attr This attribute represents the "N" coordinate in the "M out

**Table A.42: PersistencyRedundancyMOutOfN**

165 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

of N" scheme.

of N" scheme.

The redundancy handling shall be applied on storage (key-value storage and file storage) level.

*Class PersistencyRedundancyHandling* (abstract) *Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

**Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Attribute Type Mult. Kind Note*

[HandlingScopeEnum](#page-164-1)

deployment *Aggregated by [PersistencyRedundancyHandling](#page-163-2)*[.scope](#page-164-4)

*Class* **PersistencyRedundancyHash**

*Class* **PersistencyRedundancyMOutOfN**

access to the data. *Base ARObject*, *[PersistencyRedundancyHandling](#page-163-2)*

*Attribute Type Mult. Kind Note*

<span id="page-164-4"></span>scope [PersistencyRedundancy](#page-164-1)

*Literal Description*

persistency Redundancy HandlingScope Element

<span id="page-164-3"></span><span id="page-164-2"></span>persistency Redundancy HandlingScope Storage

initialization VectorLength

*Class PortPrototype* (abstract)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

functionCluster Affiliation

numberOf RestartAttempts

*Class* **Process**

*Aggregated by* ARPackage.element

triggerPort Annotation existence of ports.

DelegatedPort Annotation

ParameterPort Annotation

SenderReceiver Annotation

Annotation

IoHwAbstractionServer

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *AbstractRequiredPortPrototype*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-165-0"></span>**Tags:**atp.recommendedPackage=Processes

*Attribute Type Mult. Kind Note*

*Note* This meta-class provides information required to execute the referenced executable.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

<span id="page-165-1"></span>The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

qualification of the semantics of a PortPrototype.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

numberOfRestartAttempts = "1", start a second time

\* aggr Collection of annotations of this ports sender/receiver

0..1 aggr Annotations on this delegated port.

\* aggr Annotations on this parameter port.

**Tags:**atp.Status=draft

communication.

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[Referrable](#page-167-2)*

ModePortAnnotation \* aggr Annotations on this mode port.

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-153-0)*,

design ProcessDesign 0..1 ref This reference represents the identification of the

executable [Executable](#page-151-0) \* ref Reference to executable that is executed in the process.

5

166 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-167-2)*, *UploadablePackageElement*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

process is affiliated with.

restarted if the start fails.

**Table A.43: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

4

securityEvent SecurityEventDefinition \* ref The reference identifies the collection of SecurityEvents

<span id="page-166-1"></span>**Table A.44: Process**

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

machine Machine 0..1 ref This reference identifies the Machine in the context of the

process [Process](#page-165-0) 0..1 ref This reference identifies the Process in the context of the

shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-166-0"></span>**Table A.45: ProcessToMachineMapping**

*Base ARObject*, *AbstractRequiredPortPrototype*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-153-0)*,

PortInterface 0..1 tref The interface that this port requires.

**Table A.46: RPortPrototype**

167 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

**Tags:**

preloaded into the memory.

atp.Splitkey=securityEvent atp.Status=candidate

0..1 ref This reference represents the identification of the

ProcessToMachineMapping.

ProcessToMachineMapping.

**Stereotypes:** isOfType

the mapped process shall not be executing.

the mapped process shall be executing.

0..1 ref This supports the optional case that the process represents a platform module.

Mapping that owns the reference.

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

**Stereotypes:** atpSplitable; atpUriDef

that can be reported by the enclosing SoftwareCluster.

preMapping Boolean 0..1 attr This attribute describes whether the executable is

*Class* **Process**

ModeDeclarationGroup

StateDependentStartup

*Package* M2::AUTOSARTemplates::AdaptivePlatform::MachineManifest

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-165-1)*, *[Referrable](#page-167-2)*

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

of further properties, e.g. timeouts. *Base ARObject*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *[Referrable](#page-167-2) Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

MachineDesignMapping

NonOsModule Instantiation

Prototype

Config

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

*Class* **RPortPrototype**

processState Machine

stateDependent StartupConfig

nonOsModule Instantiation

persistency CentralStorage

<span id="page-166-2"></span>URI

required Interface

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

context of a ServiceInterface.

xml.sequenceOffset=30

xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=10

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-167-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-167-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-167-1"></span>**Table A.47: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-167-2)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

5

168 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

**Tags:**

Label

**Tags:**

Label

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:**atp.recommendedPackage=ServiceInterfaces

4

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-168-0"></span>**Table A.48: ServiceInterface**

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

**Tags:**atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-153-0)*, *MultilanguageReferrable*, *Packageable*

**Tags:**

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

Point.shortLabel

xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=20

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

SoftwareCluster for which the enclosing SoftwarePackage

operation of the SoftwarePackage is going to take.

the packager generating the SoftwarePackage.

0..1 ref This reference identifies the certificate that represents the

description of the purpose of the update.

0..1 attr This attribute governs the action to be taken after the

0..1 attr This attribute identifies the version of the included

can be used as a delta update

the UCM for this SoftwarePackage.

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

packager's signature.

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

5

169 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

*Class* **ServiceInterface**

*Class* **SoftwarePackage**

*Aggregated by* ARPackage.element

activationAction SoftwarePackage

compressed Software PackageSize

deltaPackage Applicable Version

estimated DurationOf Operation

minimum SupportedUcm Version

packager Signature

purposeOf Update

actionType SoftwarePackageAction TypeEnum

[String](#page-169-0)

*Element*, *[Referrable](#page-167-2)*

ActivationActionEnum

[StrongRevisionLabel](#page-169-0)

CryptoService Certificate

*Attribute Type Mult. Kind Note*

to the SoftwarePackage. The nature of this relation is actually more like an aggregation than a reference. But the relation is still modelled as a reference because two

ARElements cannot aggregate each other.

has to be available on the target.

4

softwareCluster SoftwareCluster 0..1 ref This reference identifies the SoftwareCluster that belongs

<span id="page-169-0"></span>**Table A.49: SoftwarePackage**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-169-1"></span>**Table A.50: StrongRevisionLabelString**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

objects of all classes in which SwDataDefProps is aggregated.

like swRecordLayout and swCalprmAxisSet

• Code generation policy provided by swRecordLayout

**Tags:**vh.latestBindingTime=codeGenerationTime

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the Data Types in the programming language (or in AUTOSAR). This is mainly expressed by properties

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, sw AddrMethod, swPointerTagetProps, baseType, implementationDataType and additionalNative

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr,

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

170 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

*Class* **SoftwarePackage**

*Primitive* **StrongRevisionLabelString**

**Tags:**

xml.xsd.type=string

*Class* <<atpVariation>> **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

TypeQualifier

invalidValue

*Base ARObject*

SwDataDefProps covers various aspects:

uncompressed SoftwareCluster

Size

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

4

*Prototype*.swDataDefProps, DataPrototypeTransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, DiagnosticEnvDataElementCondition.swDataDefProps, Dlt Argument.networkRepresentation, FlatInstanceDescriptor.swDataDefProps, ImplementationDataType Element.swDataDefProps, InstantiationDataDefProps.swDataDefProps, ISignal.networkRepresentation Props, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.sw DataDefProps, *ReceiverComSpec*.networkRepresentation, *SenderComSpec*.networkRepresentation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTargetProps.swDataDef Props, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, SystemSignal.physicalProps

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:**xml.sequenceOffset=235

**Tags:**xml.sequenceOffset=50

**Tags:**xml.sequenceOffset=180

**Tags:**xml.sequenceOffset=190

**Tags:**xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

0..1 ref This association denotes the ImplementationDataType of

referring to a base type. Especially

a base type directly

**Tags:**xml.sequenceOffset=215

refer to a base type directly

e.g. in documents or in a measurement and calibration

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to

• the data type of an SwServiceArg, if it does not

...) related to the current data object.

*Aggregated by [AutosarDataType](#page-148-3)*[.swDataDefProps,](#page-149-0) CompositeNetworkRepresentation.networkRepresentation, *Data*

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

171 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Class* <<atpVariation>> **SwDataDefProps**

additionalNative TypeQualifier

display Presentation

implementation DataType

*Attribute Type Mult. Kind Note*

DisplayPresentation

AbstractImplementation

Enum

DataType

4

element.

section itself.

AddrMethod.

SwBitRepresentation 0..1 aggr Description of the binary representation in case of a bit variable.

data object.

parameters.

SwCalprmAxisSet 0..1 aggr This specifies the properties of the axes in case of a

SwVariableRefProxy \* aggr Variables used for comparison in an MCD process. **Tags:**

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

objects. **Tags:**

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

5

172 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

MCD system).

**Tags:**xml.sequenceOffset=255

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=33

**Tags:**xml.sequenceOffset=60

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=200

xml.sequenceOffset=220 xml.typeElement=false

**Tags:**xml.sequenceOffset=230

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

host-variable for a bit variable. Only applicable to bit

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

*Class* <<atpVariation>> **SwDataDefProps**

SwCalibrationAccess

Enum

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

implicitly in the conversion formula).

according to the property "unit". **Tags:**xml.sequenceOffset=240

**Tags:**xml.sequenceOffset=250

have a swDataDependency . **Tags:**xml.sequenceOffset=260

**Tags:**xml.sequenceOffset=280

**Tags:**xml.sequenceOffset=290

**Tags:**xml.sequenceOffset=300

**Tags:**xml.sequenceOffset=120

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpVariation

xml.sequenceOffset=80

another data object.

swIntendedResolution.

4

Numerical 0..1 attr The purpose of this element is to describe the requested

process.

Identifier 0..1 attr This is a keyword identifying the mathematical method to

invoked.

SwPointerTargetProps 0..1 aggr Specifies that the containing data object is a pointer to

MultidimensionalTime 0..1 aggr This element specifies the frequency in which the object

the MCD system.

refresh timing.

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual objects

SwRecordLayout 0..1 ref Record layout for this data object.

swTextProps [SwTextProps](#page-173-1) 0..1 aggr the specific properties if the data object is a text object.

<span id="page-172-0"></span>Numerical 0..1 attr This represents the size of a Value Block

5

173 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**Tags:**

*Class* <<atpVariation>> **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

swValueBlock Size

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:**vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:**xml.sequenceOffset=355

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:**xml.sequenceOffset=30

DataType.

SAE J1939.

Type.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

4

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-173-1"></span>**Table A.51: SwDataDefProps**

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

<span id="page-173-0"></span>baseType SwBaseType 0..1 ref This is the base type of one character in the string. In

5

174 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

Numerical \* attr This attribute is used to specify the dimensions of a value

on.

more than one dimension.

**Stereotypes:** atpVariation

**Tags:**xml.sequenceOffset=350

*Class* <<atpVariation>> **SwDataDefProps**

ApplicationPrimitive

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-169-1)[swTextProps](#page-172-0)

Enum

ArraySizeSemantics

DataType

*Class* **SwTextProps**

*Base ARObject*

arraySize Semantics

swValueBlock SizeMult (ordered)

valueAxisData Type

4

swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

**Table A.52: SwTextProps**

175 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

maximum length swMaxTextSize.

**Tags:**xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

filler character.

Semantics.

**Tags:**

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

*Class* **SwTextProps**

<span id="page-175-0"></span>**B Platform Extension API (normative)**

[sistency](#page-9-1).

The [Persistency](#page-9-1) cluster does not provide a platform extension API. The latter would be required to defined a plugin interface for platform specific extensions of the [Per-](#page-9-1)

<span id="page-176-0"></span>**C Interfaces to Other Functional Clusters**

The [Persistency](#page-9-1) cluster does not provide any direct interfaces to other functional clusters. Other functional clusters may use the APIs of [Persistency](#page-9-1) just like the

177 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**(informative)**

application.

<span id="page-177-0"></span>**D History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release 17-03**

<span id="page-177-2"></span>**D.1.1 Added Traceables in 17-03**

<span id="page-177-3"></span>**D.1.2 Changed Traceables in 17-03**

<span id="page-177-4"></span>**D.1.3 Deleted Traceables in 17-03**

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-177-1"></span>**D.1 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00002\]](#page-31-3) [SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00010] [SWS\_PER\_00011] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [SWS\_PER\_00045] [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [SWS\_PER\_00051] [\[SWS\\_PER\\_00052\]](#page-92-2) [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075] [SWS\_PER\_00076] [SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-178-0"></span>**D.2 Constraint and Specification Item History of this Document**

[SWS\_PER\_00008] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-141-2) [SWS\_PER\_00108] [SWS\_PER\_00109] [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [SWS\_PER\_00117] [SWS\_PER\_00118] [\[SWS\\_PER\\_00119\]](#page-139-2) [SWS\_PER\_00120] [SWS\_PER\_00121] [\[SWS\\_PER\\_00122\]](#page-142-3) [SWS\_PER\_00123] [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-145-2) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-112-2) [SWS\_PER\_00145] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154] [SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157] [SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00200] [SWS\_PER\_00201] [\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2) [SWS\_PER\_00220] [\[SWS\\_PER\\_00221\]](#page-40-1) [SWS\_PER\_00222] [SWS\_PER\_00500]

[SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00010] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076]

[SWS\_PER\_00011] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00045] [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075]

179 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 17-10**

<span id="page-178-1"></span>**D.2.1 Added Traceables in 17-10**

<span id="page-178-2"></span>**D.2.2 Changed Traceables in 17-10**

<span id="page-178-3"></span>**D.2.3 Deleted Traceables in 17-10**

[SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-179-0"></span>**D.3 Constraint and Specification Item History of this Document**

[SWS\_PER\_00080] [\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3) [SWS\_PER\_00148] [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00250] [\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00252\]](#page-50-4) [\[SWS\\_PER\\_00253\]](#page-51-1) [\[SWS\\_PER\\_00254\]](#page-51-2) [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [\[SWS\\_PER\\_00265\]](#page-51-3) [\[SWS\\_PER\\_00266\]](#page-52-1) [\[SWS\\_PER\\_00267\]](#page-52-2) [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [\[SWS\\_PER\\_00275\]](#page-54-0) [SWS\_PER\_00276] [\[SWS\\_PER\\_00277\]](#page-54-1) [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [\[SWS\\_PER\\_00281\]](#page-55-1) [SWS\_PER\_00282] [\[SWS\\_PER\\_00283\]](#page-56-3) [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [\[SWS\\_PER\\_00302\]](#page-62-1)

[SWS\_PER\_00004] [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00201]

[SWS\_PER\_00003] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00008] [SWS\_PER\_00010] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00109] [SWS\_PER\_00117] [SWS\_PER\_00118] [SWS\_PER\_00120] [SWS\_PER\_00121] [SWS\_PER\_00123] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154]

180 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 18-03**

[\[SWS\\_PER\\_00303\]](#page-62-2) [\[SWS\\_PER\\_00304\]](#page-63-0) [SWS\_PER\_UNUSED]

[SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157]

<span id="page-179-1"></span>**D.3.1 Added Traceables in 18-03**

<span id="page-179-2"></span>**D.3.2 Changed Traceables in 18-03**

[SWS\_PER\_00220] [SWS\_PER\_00500]

<span id="page-179-3"></span>**D.3.3 Deleted Traceables in 18-03**

<span id="page-180-0"></span>**D.4 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00309\]](#page-35-2) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-89-2) [\[SWS\\_PER\\_00313\]](#page-90-3) [\[SWS\\_PER\\_00314\]](#page-90-4) [\[SWS\\_PER\\_00315\]](#page-90-5) [SWS\_PER\_00316] [\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00320\]](#page-58-1) [\[SWS\\_PER\\_00321\]](#page-58-2) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00324\]](#page-96-2) [\[SWS\\_PER\\_00325\]](#page-97-3) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00328\]](#page-116-3) [\[SWS\\_PER\\_00329\]](#page-117-3) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00331\]](#page-60-3) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00339\]](#page-96-4) [\[SWS\\_PER\\_00340\]](#page-116-5) [SWS\_PER\_00341] [\[SWS\\_PER\\_00342\]](#page-132-4) [\[SWS\\_PER\\_00343\]](#page-142-5) [SWS\_PER\_00344] [SWS\_PER\_00345]

[SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [\[SWS\\_PER\\_NA\]](#page-187-1)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00050\]](#page-97-4) [\[SWS\\_PER\\_00052\]](#page-92-2) [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-141-2) [SWS\_PER\_00108] [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-145-2) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-112-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00147\]](#page-111-3) [SWS\_PER\_00160] [SWS\_PER\_00161] [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2)

[SWS\_PER\_00004] [SWS\_PER\_00041] [SWS\_PER\_00080] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00148] [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00200] [SWS\_PER\_00201] [SWS\_PER\_00220] [SWS\_PER\_00250] [SWS\_PER\_00500] [SWS\_PER\_UNUSED]

181 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 18-10**

<span id="page-180-1"></span>**D.4.1 Added Traceables in 18-10**

<span id="page-180-2"></span>**D.4.2 Changed Traceables in 18-10**

<span id="page-180-3"></span>**D.4.3 Deleted Traceables in 18-10**

<span id="page-181-0"></span>**D.5 Constraint and Specification Item History of this Document**

[SWS\_PER\_00349] [\[SWS\\_PER\\_00350\]](#page-91-1) [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00352\]](#page-87-3) [\[SWS\\_PER\\_00353\]](#page-32-2) [\[SWS\\_PER\\_00354\]](#page-88-4) [\[SWS\\_PER\\_00355\]](#page-88-3) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00359\]](#page-82-4) [\[SWS\\_PER\\_00360\]](#page-84-2) [\[SWS\\_PER\\_00361\]](#page-85-1) [\[SWS\\_PER\\_00362\]](#page-78-4) [\[SWS\\_PER\\_00363\]](#page-80-2) [\[SWS\\_PER\\_00364\]](#page-81-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [SWS\_PER\_00366] [\[SWS\\_PER\\_00367\]](#page-78-3) [\[SWS\\_PER\\_00368\]](#page-79-1) [\[SWS\\_PER\\_00369\]](#page-79-2) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00371\]](#page-82-3) [\[SWS\\_PER\\_00372\]](#page-83-1) [\[SWS\\_PER\\_00373\]](#page-83-2) [\[SWS\\_PER\\_00374\]](#page-84-4) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00378\]](#page-48-0) [\[SWS\\_PER\\_00379\]](#page-48-1) [\[SWS\\_PER\\_00380\]](#page-49-1) [SWS\_PER\_00381] [\[SWS\\_PER\\_00382\]](#page-50-5) [\[SWS\\_PER\\_00383\]](#page-50-6) [\[SWS\\_PER\\_00384\]](#page-51-4) [\[SWS\\_PER\\_00385\]](#page-51-5) [\[SWS\\_PER\\_00386\]](#page-52-3) [\[SWS\\_PER\\_00387\]](#page-52-4) [\[SWS\\_PER\\_00388\]](#page-53-5) [\[SWS\\_PER\\_00389\]](#page-53-6) [\[SWS\\_PER\\_00390\]](#page-54-2) [\[SWS\\_PER\\_00391\]](#page-54-3) [\[SWS\\_PER\\_00392\]](#page-55-2) [\[SWS\\_PER\\_00393\]](#page-55-3) [\[SWS\\_PER\\_00394\]](#page-55-4) [\[SWS\\_PER\\_00395\]](#page-55-5) [\[SWS\\_PER\\_00396\]](#page-56-4) [SWS\_PER\_00397] [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-48-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-48-3)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [SWS\_PER\_00127] [SWS\_PER\_00128] [\[SWS\\_PER\\_00144\]](#page-112-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00252\]](#page-50-4) [\[SWS\\_PER\\_00253\]](#page-51-1) [\[SWS\\_PER\\_00254\]](#page-51-2) [\[SWS\\_PER\\_00265\]](#page-51-3) [\[SWS\\_PER\\_00266\]](#page-52-1) [\[SWS\\_PER\\_00267\]](#page-52-2) [\[SWS\\_PER\\_00275\]](#page-54-0) [\[SWS\\_PER\\_00277\]](#page-54-1) [\[SWS\\_PER\\_00281\]](#page-55-1) [\[SWS\\_PER\\_00283\]](#page-56-3) [\[SWS\\_PER\\_00304\]](#page-63-0) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-89-2) [\[SWS\\_PER\\_00313\]](#page-90-3) [\[SWS\\_PER\\_00314\]](#page-90-4) [\[SWS\\_PER\\_00315\]](#page-90-5) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00328\]](#page-116-3) [\[SWS\\_PER\\_00329\]](#page-117-3) [\[SWS\\_PER\\_00330\]](#page-117-4) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00340\]](#page-116-5)

[SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [SWS\_PER\_00276] [SWS\_PER\_00278]

182 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release 19-03**

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-51-6) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-52-5)

<span id="page-181-1"></span>**D.5.1 Added Traceables in 19-03**

<span id="page-181-2"></span>**D.5.2 Changed Traceables in 19-03**

<span id="page-181-3"></span>**D.5.3 Deleted Traceables in 19-03**

[SWS\_PER\_00279] [SWS\_PER\_00280] [SWS\_PER\_00282] [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [SWS\_PER\_00316]

<span id="page-182-0"></span>**D.6 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00398\]](#page-80-4) [\[SWS\\_PER\\_00399\]](#page-84-3) [\[SWS\\_PER\\_00400\]](#page-85-2) [\[SWS\\_PER\\_00401\]](#page-85-3) [\[SWS\\_PER\\_00402\]](#page-81-2) [\[SWS\\_PER\\_00403\]](#page-82-2) [SWS\_PER\_00404] [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00408\]](#page-31-4) [\[SWS\\_PER\\_00409\]](#page-31-5)

[\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00144\]](#page-112-2) [SWS\_PER\_00145] [\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00303\]](#page-62-2) [\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [SWS\_PER\_00345] [\[SWS\\_PER\\_00351\]](#page-87-2) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00368\]](#page-79-1)

<span id="page-182-4"></span>**D.7 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00411\]](#page-89-3) [\[SWS\\_PER\\_00412\]](#page-89-4) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00415\]](#page-132-2) [\[SWS\\_PER\\_00416\]](#page-133-3) [\[SWS\\_PER\\_00417\]](#page-133-4) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00424\]](#page-139-3) [\[SWS\\_PER\\_00425\]](#page-36-1) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00432\]](#page-75-2) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00434\]](#page-112-3) [\[SWS\\_PER\\_00435\]](#page-113-2) [\[SWS\\_PER\\_00436\]](#page-113-3) [\[SWS\\_PER\\_00437\]](#page-114-3) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00439\]](#page-45-1) [\[SWS\\_PER\\_00440\]](#page-70-1) [\[SWS\\_PER\\_00441\]](#page-114-4) [\[SWS\\_PER\\_00442\]](#page-114-5) [\[SWS\\_PER\\_00443\]](#page-115-3) [\[SWS\\_PER\\_00444\]](#page-115-4) [\[SWS\\_PER\\_00445\]](#page-115-5) [\[SWS\\_PER\\_00446\]](#page-56-5)

183 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release R19-11**

<span id="page-182-1"></span>**D.6.1 Added Traceables in R19-11**

<span id="page-182-2"></span>**D.6.2 Changed Traceables in R19-11**

[\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00372\]](#page-83-1)

<span id="page-182-3"></span>**D.6.3 Deleted Traceables in R19-11**

<span id="page-182-5"></span>**D.7.1 Added Traceables in R20-11**

[\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-48-2)

**According to AUTOSAR Release R20-11**

[\[SWS\\_PER\\_00410\]](#page-31-6)

[\[SWS\\_PER\\_00447\]](#page-45-2) [\[SWS\\_PER\\_00448\]](#page-45-3) [\[SWS\\_PER\\_00449\]](#page-38-0) [\[SWS\\_PER\\_00450\]](#page-38-1)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00107\]](#page-141-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00125\]](#page-145-2) [\[SWS\\_PER\\_00144\]](#page-112-2) [\[SWS\\_PER\\_00146\]](#page-131-2) [\[SWS\\_PER\\_00147\]](#page-111-3) [\[SWS\\_PER\\_00162\]](#page-140-2) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2) [\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00252\]](#page-50-4) [\[SWS\\_PER\\_00265\]](#page-51-3) [\[SWS\\_PER\\_00266\]](#page-52-1) [\[SWS\\_PER\\_00267\]](#page-52-2) [\[SWS\\_PER\\_00275\]](#page-54-0) [\[SWS\\_PER\\_00277\]](#page-54-1) [\[SWS\\_PER\\_00281\]](#page-55-1) [\[SWS\\_PER\\_00283\]](#page-56-3) [\[SWS\\_PER\\_00304\]](#page-63-0) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00312\]](#page-89-2) [\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00339\]](#page-96-4) [\[SWS\\_PER\\_00340\]](#page-116-5) [\[SWS\\_PER\\_00342\]](#page-132-4) [\[SWS\\_PER\\_00343\]](#page-142-5) [\[SWS\\_PER\\_00356\]](#page-72-2) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00378\]](#page-48-0) [\[SWS\\_PER\\_00379\]](#page-48-1) [\[SWS\\_PER\\_00380\]](#page-49-1) [\[SWS\\_PER\\_00383\]](#page-50-6) [\[SWS\\_PER\\_00385\]](#page-51-5) [\[SWS\\_PER\\_00388\]](#page-53-5) [\[SWS\\_PER\\_00389\]](#page-53-6) [\[SWS\\_PER\\_00390\]](#page-54-2) [\[SWS\\_PER\\_00391\]](#page-54-3) [\[SWS\\_PER\\_00392\]](#page-55-2) [\[SWS\\_PER\\_00393\]](#page-55-3) [\[SWS\\_PER\\_00394\]](#page-55-4) [\[SWS\\_PER\\_00395\]](#page-55-5) [\[SWS\\_PER\\_00396\]](#page-56-4) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2)

[SWS\_PER\_00106] [SWS\_PER\_00108] [SWS\_PER\_00124] [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [SWS\_PER\_00145] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00341] [SWS\_PER\_00344] [SWS\_PER\_00345] [SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [SWS\_PER\_00349] [SWS\_PER\_00366] [SWS\_PER\_00381] [SWS\_PER\_00404]

184 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

[\[SWS\\_PER\\_00451\]](#page-38-2)

<span id="page-183-0"></span>**D.7.2 Changed Traceables in R20-11**

[\[SWS\\_PER\\_00409\]](#page-31-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-52-5)

<span id="page-183-1"></span>**D.7.3 Deleted Traceables in R20-11**

[\[SWS\\_PER\\_CONSTR\\_00002\]](#page-48-3)

<span id="page-184-0"></span>**D.8 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00452\]](#page-40-3) [\[SWS\\_PER\\_00453\]](#page-41-2) [\[SWS\\_PER\\_00454\]](#page-41-3) [\[SWS\\_PER\\_00455\]](#page-41-4) [\[SWS\\_PER\\_00456\]](#page-41-5) [\[SWS\\_PER\\_00457\]](#page-66-0) [\[SWS\\_PER\\_00458\]](#page-70-2) [\[SWS\\_PER\\_00459\]](#page-96-3) [\[SWS\\_PER\\_00460\]](#page-116-4) [\[SWS\\_PER\\_00461\]](#page-132-3) [\[SWS\\_PER\\_00462\]](#page-142-4) [\[SWS\\_PER\\_00463\]](#page-47-1) [\[SWS\\_PER\\_00464\]](#page-37-3) [\[SWS\\_PER\\_00465\]](#page-37-4) [\[SWS\\_PER\\_00466\]](#page-38-3) [\[SWS\\_PER\\_00467\]](#page-38-4) [\[SWS\\_PER\\_00468\]](#page-38-5) [\[SWS\\_PER\\_00469\]](#page-47-2) [\[SWS\\_PER\\_00470\]](#page-47-3) [\[SWS\\_PER\\_00471\]](#page-47-4) [\[SWS\\_PER\\_00472\]](#page-32-3) [\[SWS\\_PER\\_00473\]](#page-32-4) [\[SWS\\_PER\\_00474\]](#page-32-5) [\[SWS\\_PER\\_00475\]](#page-32-6) [\[SWS\\_PER\\_00476\]](#page-32-7) [\[SWS\\_PER\\_00477\]](#page-41-6) [\[SWS\\_PER\\_00478\]](#page-42-3) [\[SWS\\_PER\\_00479\]](#page-42-4) [\[SWS\\_PER\\_00480\]](#page-42-0) [\[SWS\\_PER\\_00481\]](#page-42-1) [\[SWS\\_PER\\_00482\]](#page-42-2) [\[SWS\\_PER\\_00483\]](#page-43-0) [\[SWS\\_PER\\_00484\]](#page-43-1) [\[SWS\\_PER\\_00485\]](#page-43-2) [\[SWS\\_PER\\_00486\]](#page-43-3) [\[SWS\\_PER\\_00487\]](#page-43-4) [\[SWS\\_PER\\_00488\]](#page-44-2) [\[SWS\\_PER\\_00489\]](#page-44-3) [\[SWS\\_PER\\_00490\]](#page-44-4) [\[SWS\\_PER\\_00491\]](#page-58-3) [\[SWS\\_PER\\_00492\]](#page-58-4) [\[SWS\\_PER\\_00493\]](#page-69-4) [\[SWS\\_PER\\_00494\]](#page-60-1) [\[SWS\\_PER\\_00495\]](#page-61-0) [\[SWS\\_PER\\_00496\]](#page-61-5) [\[SWS\\_PER\\_00497\]](#page-61-6) [\[SWS\\_PER\\_00498\]](#page-61-7) [\[SWS\\_PER\\_00499\]](#page-61-1) [\[SWS\\_PER\\_00501\]](#page-61-2) [\[SWS\\_PER\\_00502\]](#page-61-3) [\[SWS\\_PER\\_00503\]](#page-62-3) [\[SWS\\_PER\\_00504\]](#page-62-5) [\[SWS\\_PER\\_00505\]](#page-62-6) [\[SWS\\_PER\\_00506\]](#page-60-2) [\[SWS\\_PER\\_00507\]](#page-64-1) [\[SWS\\_PER\\_00508\]](#page-64-2) [\[SWS\\_PER\\_00509\]](#page-64-3) [\[SWS\\_PER\\_00510\]](#page-64-4) [\[SWS\\_PER\\_00511\]](#page-64-5) [\[SWS\\_PER\\_00512\]](#page-65-3) [\[SWS\\_PER\\_00513\]](#page-65-4) [\[SWS\\_PER\\_00514\]](#page-66-1) [\[SWS\\_PER\\_00515\]](#page-66-2) [\[SWS\\_PER\\_00516\]](#page-66-3) [\[SWS\\_PER\\_00517\]](#page-66-4) [\[SWS\\_PER\\_00518\]](#page-66-5) [\[SWS\\_PER\\_00519\]](#page-66-6) [\[SWS\\_PER\\_00520\]](#page-67-2) [\[SWS\\_PER\\_00521\]](#page-67-3) [\[SWS\\_PER\\_00522\]](#page-67-4) [\[SWS\\_PER\\_00523\]](#page-67-5) [\[SWS\\_PER\\_00524\]](#page-67-0) [\[SWS\\_PER\\_00525\]](#page-67-6) [\[SWS\\_PER\\_00526\]](#page-68-0) [\[SWS\\_PER\\_00527\]](#page-68-1) [\[SWS\\_PER\\_00528\]](#page-68-2) [\[SWS\\_PER\\_00529\]](#page-68-3) [\[SWS\\_PER\\_00530\]](#page-68-4) [\[SWS\\_PER\\_00531\]](#page-68-5) [\[SWS\\_PER\\_00532\]](#page-69-2) [\[SWS\\_PER\\_00533\]](#page-69-3) [\[SWS\\_PER\\_00534\]](#page-61-4) [\[SWS\\_PER\\_00535\]](#page-62-4) [\[SWS\\_PER\\_CONSTR\\_-](#page-48-2)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00163\]](#page-140-3) [\[SWS\\_PER\\_00164\]](#page-141-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2) [\[SWS\\_PER\\_00221\]](#page-40-1) [\[SWS\\_PER\\_00251\]](#page-49-0) [\[SWS\\_PER\\_00252\]](#page-50-4) [\[SWS\\_PER\\_00265\]](#page-51-3) [\[SWS\\_PER\\_00275\]](#page-54-0) [\[SWS\\_PER\\_00277\]](#page-54-1) [\[SWS\\_PER\\_00281\]](#page-55-1) [\[SWS\\_PER\\_00283\]](#page-56-3) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00317\]](#page-40-2) [\[SWS\\_PER\\_00318\]](#page-44-1) [\[SWS\\_PER\\_00319\]](#page-45-0) [\[SWS\\_PER\\_00320\]](#page-58-1) [\[SWS\\_PER\\_00321\]](#page-58-2) [\[SWS\\_PER\\_00322\]](#page-96-1) [\[SWS\\_PER\\_00323\]](#page-97-2) [\[SWS\\_PER\\_00326\]](#page-116-2) [\[SWS\\_PER\\_00327\]](#page-117-2) [\[SWS\\_PER\\_00331\]](#page-60-3) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00378\]](#page-48-0) [\[SWS\\_PER\\_00379\]](#page-48-1) [\[SWS\\_PER\\_00380\]](#page-49-1) [\[SWS\\_PER\\_00382\]](#page-50-5)

185 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release R21-11**

<span id="page-184-1"></span>**D.8.1 Added Traceables in R21-11**

[00001\]](#page-48-2) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-48-3)

<span id="page-184-2"></span>**D.8.2 Changed Traceables in R21-11**

[\[SWS\\_PER\\_00383\]](#page-50-6) [\[SWS\\_PER\\_00385\]](#page-51-5) [\[SWS\\_PER\\_00386\]](#page-52-3) [\[SWS\\_PER\\_00387\]](#page-52-4) [\[SWS\\_PER\\_00391\]](#page-54-3) [\[SWS\\_PER\\_00395\]](#page-55-5) [\[SWS\\_PER\\_00396\]](#page-56-4) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00410\]](#page-31-6) [\[SWS\\_PER\\_00413\]](#page-132-1) [\[SWS\\_PER\\_00414\]](#page-133-2) [\[SWS\\_PER\\_00418\]](#page-134-3) [\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00432\]](#page-75-2) [\[SWS\\_PER\\_00433\]](#page-76-1) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00446\]](#page-56-5) [\[SWS\\_PER\\_00447\]](#page-45-2) [\[SWS\\_PER\\_00449\]](#page-38-0) [\[SWS\\_PER\\_00450\]](#page-38-1)

<span id="page-185-1"></span>**D.9 Constraint and Specification Item History of this Document**

[\[SWS\\_PER\\_00044\]](#page-100-1) [\[SWS\\_PER\\_00536\]](#page-32-8) [\[SWS\\_PER\\_00537\]](#page-33-0) [\[SWS\\_PER\\_00538\]](#page-33-1) [\[SWS\\_PER\\_00539\]](#page-33-2) [\[SWS\\_PER\\_00540\]](#page-33-3) [\[SWS\\_PER\\_00541\]](#page-33-4) [\[SWS\\_PER\\_00542\]](#page-34-0) [\[SWS\\_PER\\_00543\]](#page-34-1) [\[SWS\\_PER\\_00544\]](#page-34-2) [\[SWS\\_PER\\_00545\]](#page-35-1) [\[SWS\\_PER\\_00546\]](#page-36-0) [\[SWS\\_PER\\_00547\]](#page-41-0) [\[SWS\\_PER\\_00548\]](#page-41-1) [\[SWS\\_PER\\_00549\]](#page-69-1) [\[SWS\\_PER\\_00550\]](#page-70-0) [\[SWS\\_PER\\_00551\]](#page-65-0) [\[SWS\\_PER\\_00552\]](#page-65-1) [\[SWS\\_PER\\_00553\]](#page-65-2) [\[SWS\\_PER\\_00554\]](#page-99-1) [\[SWS\\_PER\\_00555\]](#page-45-4) [\[SWS\\_PER\\_00556\]](#page-50-7) [\[SWS\\_PER\\_00557\]](#page-68-6) [\[SWS\\_PER\\_00558\]](#page-50-3) [\[SWS\\_PER\\_00559\]](#page-50-2) [\[SWS\\_PER\\_00560\]](#page-53-3) [\[SWS\\_PER\\_00561\]](#page-53-4) [\[SWS\\_PER\\_00562\]](#page-53-1) [\[SWS\\_PER\\_00563\]](#page-53-2) [\[SWS\\_PER\\_00564\]](#page-33-5) [\[SWS\\_PER\\_00565\]](#page-62-7) [\[SWS\\_PER\\_00566\]](#page-62-8)

[\[SWS\\_PER\\_00042\]](#page-98-2) [\[SWS\\_PER\\_00043\]](#page-98-3) [\[SWS\\_PER\\_00046\]](#page-101-1) [\[SWS\\_PER\\_00047\]](#page-102-1) [\[SWS\\_PER\\_00048\]](#page-105-1) [\[SWS\\_PER\\_00049\]](#page-106-2) [\[SWS\\_PER\\_00052\]](#page-92-2) [\[SWS\\_PER\\_00110\]](#page-118-2) [\[SWS\\_PER\\_00111\]](#page-118-3) [\[SWS\\_PER\\_00112\]](#page-119-1) [\[SWS\\_PER\\_00113\]](#page-124-0) [\[SWS\\_PER\\_00114\]](#page-127-0) [\[SWS\\_PER\\_00115\]](#page-129-0) [\[SWS\\_PER\\_00116\]](#page-108-2) [\[SWS\\_PER\\_00119\]](#page-139-2) [\[SWS\\_PER\\_00122\]](#page-142-3) [\[SWS\\_PER\\_00165\]](#page-137-1) [\[SWS\\_PER\\_00166\]](#page-144-1) [\[SWS\\_PER\\_00167\]](#page-134-2) [\[SWS\\_PER\\_00168\]](#page-135-2) [\[SWS\\_PER\\_00210\]](#page-37-1) [\[SWS\\_PER\\_00211\]](#page-37-2) [\[SWS\\_PER\\_00303\]](#page-62-2) [\[SWS\\_PER\\_00311\]](#page-86-2) [\[SWS\\_PER\\_00332\]](#page-100-2) [\[SWS\\_PER\\_00333\]](#page-93-1) [\[SWS\\_PER\\_00334\]](#page-94-1) [\[SWS\\_PER\\_00335\]](#page-109-1) [\[SWS\\_PER\\_00336\]](#page-110-1) [\[SWS\\_PER\\_00337\]](#page-120-1) [\[SWS\\_PER\\_00338\]](#page-121-1) [\[SWS\\_PER\\_00357\]](#page-73-1) [\[SWS\\_PER\\_00358\]](#page-74-1) [\[SWS\\_PER\\_00365\]](#page-106-3) [\[SWS\\_PER\\_00370\]](#page-80-3) [\[SWS\\_PER\\_00375\]](#page-123-1) [\[SWS\\_PER\\_00376\]](#page-126-1) [\[SWS\\_PER\\_00377\]](#page-128-2) [\[SWS\\_PER\\_00390\]](#page-54-2) [\[SWS\\_PER\\_00394\]](#page-55-4) [\[SWS\\_PER\\_00405\]](#page-95-2) [\[SWS\\_PER\\_00406\]](#page-111-2) [\[SWS\\_PER\\_00407\]](#page-122-2) [\[SWS\\_PER\\_00418\]](#page-134-3)

186 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

**According to AUTOSAR Release R22-11**

[\[SWS\\_PER\\_CONSTR\\_00005\]](#page-55-6) [\[SWS\\_PER\\_CONSTR\\_00006\]](#page-67-1)

[\[SWS\\_PER\\_00451\]](#page-38-2)

<span id="page-185-0"></span>**D.8.3 Deleted Traceables in R21-11**

[SWS\_PER\_00222] [SWS\_PER\_00397]

<span id="page-185-2"></span>**D.9.1 Added Traceables in R22-11**

<span id="page-185-3"></span>**D.9.2 Changed Traceables in R22-11**

[\[SWS\\_PER\\_00419\]](#page-135-3) [\[SWS\\_PER\\_00420\]](#page-136-1) [\[SWS\\_PER\\_00421\]](#page-137-2) [\[SWS\\_PER\\_00422\]](#page-138-0) [\[SWS\\_PER\\_00423\]](#page-145-3) [\[SWS\\_PER\\_00426\]](#page-104-1) [\[SWS\\_PER\\_00427\]](#page-103-1) [\[SWS\\_PER\\_00428\]](#page-143-1) [\[SWS\\_PER\\_00429\]](#page-125-0) [\[SWS\\_PER\\_00430\]](#page-127-1) [\[SWS\\_PER\\_00431\]](#page-130-0) [\[SWS\\_PER\\_00438\]](#page-122-3) [\[SWS\\_PER\\_00440\]](#page-70-1) [\[SWS\\_PER\\_00449\]](#page-38-0) [\[SWS\\_PER\\_00450\]](#page-38-1) [\[SWS\\_PER\\_00451\]](#page-38-2) [\[SWS\\_PER\\_00453\]](#page-41-2) [\[SWS\\_PER\\_00455\]](#page-41-4) [\[SWS\\_PER\\_00464\]](#page-37-3) [\[SWS\\_PER\\_00465\]](#page-37-4) [\[SWS\\_PER\\_00466\]](#page-38-3) [\[SWS\\_PER\\_00467\]](#page-38-4) [\[SWS\\_PER\\_00468\]](#page-38-5) [\[SWS\\_PER\\_00491\]](#page-58-3) [\[SWS\\_PER\\_00492\]](#page-58-4) [\[SWS\\_PER\\_00493\]](#page-69-4) [\[SWS\\_PER\\_00512\]](#page-65-3) [\[SWS\\_PER\\_00513\]](#page-65-4)

[\[SWS\\_PER\\_00529\]](#page-68-3) [\[SWS\\_PER\\_00530\]](#page-68-4) [\[SWS\\_PER\\_00531\]](#page-68-5) [\[SWS\\_PER\\_NA\]](#page-187-1)

187 of 188 Document ID 858: AUTOSAR\_SWS\_Persistency

<span id="page-186-0"></span>**D.9.3 Deleted Traceables in R22-11**

none

<span id="page-187-0"></span>**E Not Applicable Requirements**

*[00156\)](#page-22-8)*

<span id="page-187-1"></span>**[SWS\_PER\_NA]** dThese requirements are not applicable to this specification.c*[\(RS\\_-](#page-26-7) [PER\\_NA,](#page-26-7) [RS\\_AP\\_00111,](#page-14-3) [RS\\_AP\\_00114,](#page-14-4) [RS\\_AP\\_00116,](#page-14-5) [RS\\_AP\\_00124,](#page-16-3) [RS\\_AP\\_-](#page-18-2) [00130,](#page-18-2) [RS\\_AP\\_00133,](#page-19-2) [RS\\_AP\\_00138,](#page-20-3) [RS\\_AP\\_00142,](#page-21-8) [RS\\_AP\\_00148,](#page-21-9) [RS\\_AP\\_-](#page-22-3) [00150,](#page-22-3) [RS\\_AP\\_00151,](#page-22-4) [RS\\_AP\\_00152,](#page-22-5) [RS\\_AP\\_00154,](#page-22-6) [RS\\_AP\\_00155,](#page-22-7) [RS\\_AP\\_-](#page-22-8)*