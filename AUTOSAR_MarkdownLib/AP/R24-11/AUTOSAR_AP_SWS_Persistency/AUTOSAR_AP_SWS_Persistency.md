• Improved update sequence, allowing for independent updates of configuration

• Renamed error kIsEof as [kEof](#page-143-0), added production errors and log messages

• Clarified synchronous behavior of [ara::per::KeyValueStorage::](#page-166-0) [SyncToStorage](#page-166-0) and [ara::per::](#page-213-0) [ReadWriteAccessor::SyncToFile](#page-213-0)

• [ara::per::ReadWriteAccessor](#page-212-0)

• Improved the clean up and the version

• Removed constraints regarding storage

• Formal description of dependencies to

changed to "final"

sync

5

1 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

handling during update

• Removed local handling of [minimumSustainedSize](#page-229-0)

other Functional Clusters

• Storage access type no longer dependent on port type

<span id="page-0-0"></span>**Document Title** Specification of Persistency

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 858

• Fixed security and improved distribution

• Improved update scenarios, introducing

• Extended and improved error handling, splitting [kOutOfStorageSpace](#page-142-0)

• Clarified and extended specification of

• Improved configuration of storage

• Deleted move constructors/operators

• Replaced POSIX based file access API and improved error handling and

redundancy by hashes using Crypto API

• Added information to application about

• Introduced reset and restore of storages

• Improved handling of large data in

of redundancy

data type migration

Key-Value Storages

Persistency behavior

location and versioning

symmetry of other APIs

safety related problems

redundancy

published

5

2 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

• Full support for encryption and

• Improved installation/update and

• Improved compliance with general

• Improved naming and consistency of classes / methods / functions / constants

• Changed Document Status from Final to

• Introduced storage statistics

AUTOSAR concepts

• kNotInitialized was removed

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

• Improved naming of classes / methods /

• Support for parallel execution in multiple

• Cleaned up usage of ara::core concepts

• Introduction of ara::core types and switch to exceptionless API

• Rework of redundancy approach

• Improvements and harmonization of KeyValueStorage and FileProxy API

• Installation / update of persistent data

• Introduction of AUTOSAR model

• Rework of FileProxy / Stream API

• Support for resource limitation

• Data types supported by KeyValueStorage API

• Security added

• Initial release

3 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

• Redundancy added

• Reworked installation/update

4

functions

threads

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related Documentation](#page-13-0) 14

[4 Constraints and Assumptions](#page-14-0) 15

[5 Dependencies to Other Functional Clusters](#page-16-0) 17

[6 Requirements Tracing](#page-19-0) 20

[7 Functional Specification](#page-31-0) 32

[7.1 The Architecture of Persistency](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.1 Persistency in the Manifest](#page-32-0) . . . . . . . . . . . . . . . . . . . 33 [7.1.2 Key-Value Storages in the Manifest](#page-33-0) . . . . . . . . . . . . . . 34 [7.1.3 File Storages in the Manifest](#page-33-1) . . . . . . . . . . . . . . . . . . 34 [7.2 General Features of Persistency](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.1 Error Handling](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.1.1 Handling of General Errors](#page-36-0) . . . . . . . . . . . . . . 37 [7.2.2 Parallel Access to Persistent Data](#page-40-0) . . . . . . . . . . . . . . . 41 [7.2.3 Security Concepts](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.2.4 Redundancy Concepts](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [7.2.4.1 Redundancy Types](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [7.2.5 Installation and Update of Persistent Data](#page-53-0) . . . . . . . . . . . 54 [7.2.5.1 Installation of Persistent Data](#page-58-0) . . . . . . . . . . . . . 59

> [7.2.5.1.1 Installation of Key-Value Storage](#page-59-0) . . . . . . . . 60 [7.2.5.1.2 Installation of File Storage](#page-60-0) . . . . . . . . . . . 61

> [7.2.5.2.1 Update of Key-Value Storage](#page-63-0) . . . . . . . . . . 64 [7.2.5.2.2 Update of File Storage](#page-65-0) . . . . . . . . . . . . . 66

[7.2.5.2 Update of Persistent Data](#page-61-0) . . . . . . . . . . . . . . . 62

[7.2.5.3 Finalization of Persistent Data after Successful Update](#page-67-0) 68 [7.2.5.4 Roll-Back of Persistent Data after Failed Update](#page-67-1) . . 68 [7.2.5.5 Removal of Persistent Data](#page-68-0) . . . . . . . . . . . . . . 69

5 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[5.1 Provided Interfaces](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Required Interfaces](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.3 Persistency Specifics](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input Documents & Related Standards and Norms](#page-13-1) . . . . . . . . . . . 14 [3.2 Further Applicable Specifications](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Known Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Assumptions about the Implementation of Persistency](#page-14-2) . . . . . . . . . 15 [4.2.1 Library Only](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2.2 Using a Central Daemon](#page-14-4) . . . . . . . . . . . . . . . . . . . . 15 [4.2.3 Based on a File System](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [4.2.4 Direct Access to Storage Hardware](#page-15-1) . . . . . . . . . . . . . . 16

**Contents**

[7.2.6 Resource Management Concepts](#page-69-0) . . . . . . . . . . . . . . . 70 [7.3 Key-Value Storage specific Features](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [7.3.1 Supported Data Types in Key-Value Storages](#page-75-0) . . . . . . . . . 76 [7.4 File Storage specific Features](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . 78 [7.4.1 Access to Additional Information about Files](#page-85-0) . . . . . . . . . 86 [7.5 Functional Cluster Life-Cycle](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [7.5.1 Startup](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.5.2 Shutdown](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [7.6 Reporting](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [7.6.1 Security Events](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . 90 [7.6.2 Log Messages](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [7.6.2.1 Log Messages with Details for all Reported Errors](#page-89-3) . 90 [7.6.2.2 Log Messages for Reported Redundancy Loss](#page-96-0) . . . 97 [7.6.2.3 Log Messages for Potentially Unexpected Behavior](#page-99-0) . 100 [7.6.2.4 Log Messages for State Changes](#page-101-0) . . . . . . . . . . . 102 [7.6.2.5 Log Messages for Storage Access](#page-102-0) . . . . . . . . . . 103 [7.6.2.6 Log Messages for Synchronization](#page-110-0) . . . . . . . . . . 111 [7.6.2.7 Log Messages for Information about Updates](#page-111-0) . . . . 112 [7.6.3 Violation Messages](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116 [7.6.3.1 OutOfMemory](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . 116 [7.6.3.2 CalledWhileUnititialized](#page-116-0) . . . . . . . . . . . . . . . . 117 [7.6.3.3 InvalidConfiguration](#page-116-1) . . . . . . . . . . . . . . . . . . 117 [7.6.4 Production Errors](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . 118 [7.6.4.1 PER\\_E\\_HARDWARE](#page-117-1) . . . . . . . . . . . . . . . . . 118 [7.6.4.2 PER\\_E\\_INTEGRITY\\_FAILED](#page-117-2) . . . . . . . . . . . . . 118 [7.6.4.3 PER\\_E\\_LOSS\\_OF\\_REDUNDANCY](#page-118-0) . . . . . . . . . 119

[8 API Specification](#page-119-0) 120

6 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[8.1 General Features of Persistency](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . 121 [8.1.1 ara::core Types](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [8.1.2 Installation and Update of Persistent Data](#page-121-0) . . . . . . . . . . . 122 [8.1.2.1 RegisterDataUpdateIndication](#page-121-1) . . . . . . . . . . . . . 122 [8.1.2.2 RegisterApplicationDataUpdateCallback](#page-122-0) . . . . . . . 123 [8.1.2.3 UpdatePersistency](#page-123-0) . . . . . . . . . . . . . . . . . . . 124 [8.1.2.4 CleanUpPersistency](#page-124-0) . . . . . . . . . . . . . . . . . . 125 [8.1.2.5 ResetPersistency](#page-125-0) . . . . . . . . . . . . . . . . . . . . 126 [8.1.2.6 CheckForManifestUpdate](#page-125-1) . . . . . . . . . . . . . . . 126 [8.1.2.7 ReloadPersistencyManifest](#page-126-0) . . . . . . . . . . . . . . 127 [8.1.3 Redundancy Handling](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [8.1.3.1 RecoveryReportKind](#page-128-1) . . . . . . . . . . . . . . . . . . 129 [8.1.3.2 RegisterRecoveryReportCallback](#page-129-0) . . . . . . . . . . . 130 [8.1.4 Handle Classes](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . 132 [8.1.4.1 SharedHandle Class](#page-131-1) . . . . . . . . . . . . . . . . . . 132

> [8.1.4.1.1 SharedHandle::SharedHandle](#page-132-0) . . . . . . . . . 133 [8.1.4.1.2 SharedHandle::operator=](#page-133-0) . . . . . . . . . . . . 134 [8.1.4.1.3 SharedHandle::~SharedHandle](#page-134-0) . . . . . . . . 135

[8.1.4.1.4 SharedHandle::operator bool](#page-134-1) . . . . . . . . . . 135 [8.1.4.1.5 SharedHandle::Operator->](#page-135-0) . . . . . . . . . . . 136 [8.1.4.1.6 SharedHandle::Operator\\*](#page-136-0) . . . . . . . . . . . . 137

[8.1.4.2.1 UniqueHandle::UniqueHandle](#page-137-1) . . . . . . . . . 138 [8.1.4.2.2 UniqueHandle::operator=](#page-138-0) . . . . . . . . . . . . 139 [8.1.4.2.3 UniqueHandle::~UniqueHandle](#page-139-0) . . . . . . . . 140 [8.1.4.2.4 UniqueHandle::operator bool](#page-139-1) . . . . . . . . . . 140 [8.1.4.2.5 UniqueHandle::Operator->](#page-140-0) . . . . . . . . . . . 141 [8.1.4.2.6 UniqueHandle::Operator\\*](#page-141-0) . . . . . . . . . . . . 142

[8.1.5.4.1 PerException::PerException](#page-145-0) . . . . . . . . . . 146

[8.1.5.5.1 PerErrorDomain::Errc](#page-146-0) . . . . . . . . . . . . . . 147 [8.1.5.5.2 PerErrorDomain::Exception](#page-146-1) . . . . . . . . . . . 147 [8.1.5.5.3 PerErrorDomain::PerErrorDomain](#page-147-0) . . . . . . . 148 [8.1.5.5.4 PerErrorDomain::Name](#page-147-1) . . . . . . . . . . . . . 148 [8.1.5.5.5 PerErrorDomain::Message](#page-148-0) . . . . . . . . . . . 149 [8.1.5.5.6 PerErrorDomain::ThrowAsException](#page-148-1) . . . . . . 149

[8.1.5.5 PerErrorDomain Class](#page-145-1) . . . . . . . . . . . . . . . . . 146

[8.2 Key-Value Storage](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [8.2.1 OpenKeyValueStorage](#page-149-1) . . . . . . . . . . . . . . . . . . . . . 150 [8.2.2 RecoverKeyValueStorage](#page-150-0) . . . . . . . . . . . . . . . . . . . . 151 [8.2.3 ResetKeyValueStorage](#page-151-0) . . . . . . . . . . . . . . . . . . . . . 152 [8.2.4 GetCurrentKeyValueStorageSize](#page-153-0) . . . . . . . . . . . . . . . . 154 [8.2.5 KeyValueStorage Class](#page-153-1) . . . . . . . . . . . . . . . . . . . . . 154 [8.2.5.1 KeyValueStorage::KeyValueStorage](#page-154-0) . . . . . . . . . 155 [8.2.5.2 KeyValueStorage::operator=](#page-155-0) . . . . . . . . . . . . . . 156 [8.2.5.3 KeyValueStorage::~KeyValueStorage](#page-156-0) . . . . . . . . . 157 [8.2.5.4 KeyValueStorage::GetAllKeys](#page-156-1) . . . . . . . . . . . . . 157 [8.2.5.5 KeyValueStorage::KeyExists](#page-157-0) . . . . . . . . . . . . . . 158 [8.2.5.6 KeyValueStorage::GetCurrentValueSize](#page-158-0) . . . . . . . 159 [8.2.5.7 KeyValueStorage::GetValue](#page-159-0) . . . . . . . . . . . . . . 160 [8.2.5.8 KeyValueStorage::SetValue](#page-161-0) . . . . . . . . . . . . . . 162 [8.2.5.9 KeyValueStorage::RemoveKey](#page-162-0) . . . . . . . . . . . . 163 [8.2.5.10 KeyValueStorage::RecoverKey](#page-163-0) . . . . . . . . . . . . 164 [8.2.5.11 KeyValueStorage::ResetKey](#page-164-0) . . . . . . . . . . . . . . 165 [8.2.5.12 KeyValueStorage::RemoveAllKeys](#page-165-0) . . . . . . . . . . 166 [8.2.5.13 KeyValueStorage::SyncToStorage](#page-166-1) . . . . . . . . . . 167 [8.2.5.14 KeyValueStorage::DiscardPendingChanges](#page-167-0) . . . . . 168

[8.3 File Storage](#page-168-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 169 [8.3.1 OpenFileStorage](#page-168-1) . . . . . . . . . . . . . . . . . . . . . . . . . 169 [8.3.2 RecoverAllFiles](#page-169-0) . . . . . . . . . . . . . . . . . . . . . . . . . 170

7 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[8.1.4.2 UniqueHandle Class](#page-137-0) . . . . . . . . . . . . . . . . . . 138

[8.1.5 Errors](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.1.5.1 PerErrc](#page-142-2) . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.1.5.2 GetPerDomain](#page-143-1) . . . . . . . . . . . . . . . . . . . . . 144 [8.1.5.3 MakeErrorCode](#page-144-0) . . . . . . . . . . . . . . . . . . . . . 145 [8.1.5.4 PerException Class](#page-144-1) . . . . . . . . . . . . . . . . . . . 145

[8.3.3 ResetAllFiles](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [8.3.4 GetCurrentFileStorageSize](#page-172-0) . . . . . . . . . . . . . . . . . . . 173 [8.3.5 OpenMode](#page-172-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 173 [8.3.6 operator| for FileStorage::OpenMode](#page-173-0) . . . . . . . . . . . . . 174 [8.3.7 operator|= for FileStorage::OpenMode](#page-174-0) . . . . . . . . . . . . . 175 [8.3.8 FileCreationState](#page-174-1) . . . . . . . . . . . . . . . . . . . . . . . . 175 [8.3.9 FileModificationState](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . 176 [8.3.10 FileInfo](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 [8.3.10.1 FileInfo.creationTime](#page-176-0) . . . . . . . . . . . . . . . . . . 177 [8.3.10.2 FileInfo.modificationTime](#page-176-1) . . . . . . . . . . . . . . . 177 [8.3.10.3 FileInfo.accessTime](#page-177-0) . . . . . . . . . . . . . . . . . . 178 [8.3.10.4 FileInfo.fileCreationState](#page-177-1) . . . . . . . . . . . . . . . . 178 [8.3.10.5 FileInfo.fileModificationState](#page-178-0) . . . . . . . . . . . . . . 179 [8.3.11 FileStorage Class](#page-178-1) . . . . . . . . . . . . . . . . . . . . . . . . 179 [8.3.11.1 FileStorage::FileStorage](#page-179-0) . . . . . . . . . . . . . . . . 180 [8.3.11.2 FileStorage::operator=](#page-180-0) . . . . . . . . . . . . . . . . . 181 [8.3.11.3 FileStorage::~FileStorage](#page-180-1) . . . . . . . . . . . . . . . 181 [8.3.11.4 FileStorage::GetAllFileNames](#page-181-0) . . . . . . . . . . . . . 182 [8.3.11.5 FileStorage::DeleteFile](#page-182-0) . . . . . . . . . . . . . . . . . 183 [8.3.11.6 FileStorage::FileExists](#page-183-0) . . . . . . . . . . . . . . . . . 184 [8.3.11.7 FileStorage::RecoverFile](#page-184-0) . . . . . . . . . . . . . . . . 185 [8.3.11.8 FileStorage::ResetFile](#page-185-0) . . . . . . . . . . . . . . . . . 186 [8.3.11.9 FileStorage::GetCurrentFileSize](#page-186-0) . . . . . . . . . . . . 187 [8.3.11.10 FileStorage::GetFileInfo](#page-187-0) . . . . . . . . . . . . . . . . 188 [8.3.11.11 FileStorage::OpenFileReadWrite](#page-188-0) . . . . . . . . . . . 189 [8.3.11.12 FileStorage::OpenFileReadOnly](#page-191-0) . . . . . . . . . . . 192 [8.3.11.13 FileStorage::OpenFileWriteOnly](#page-195-0) . . . . . . . . . . . . 196 [8.3.12 Origin](#page-198-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 199 [8.3.13 ReadAccessor Class](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . 200 [8.3.13.1 ReadAccessor::ReadAccessor](#page-199-1) . . . . . . . . . . . . 200 [8.3.13.2 ReadAccessor::operator=](#page-200-0) . . . . . . . . . . . . . . . 201 [8.3.13.3 ReadAccessor::~ReadAccessor](#page-201-0) . . . . . . . . . . . 202 [8.3.13.4 ReadAccessor::PeekChar](#page-202-0) . . . . . . . . . . . . . . . 203 [8.3.13.5 ReadAccessor::PeekByte](#page-202-1) . . . . . . . . . . . . . . . 203 [8.3.13.6 ReadAccessor::GetChar](#page-203-0) . . . . . . . . . . . . . . . . 204 [8.3.13.7 ReadAccessor::GetByte](#page-204-0) . . . . . . . . . . . . . . . . 205 [8.3.13.8 ReadAccessor::ReadText](#page-205-0) . . . . . . . . . . . . . . . 206 [8.3.13.9 ReadAccessor::ReadBinary](#page-206-0) . . . . . . . . . . . . . . 207 [8.3.13.10 ReadAccessor::ReadLine](#page-208-0) . . . . . . . . . . . . . . . 209 [8.3.13.11 ReadAccessor::GetSize](#page-209-0) . . . . . . . . . . . . . . . . 210 [8.3.13.12 ReadAccessor::GetPosition](#page-210-0) . . . . . . . . . . . . . . 211 [8.3.13.13 ReadAccessor::SetPosition](#page-210-1) . . . . . . . . . . . . . . 211 [8.3.13.14 ReadAccessor::MovePosition](#page-211-0) . . . . . . . . . . . . . 212 [8.3.13.15 ReadAccessor::IsEof](#page-211-1) . . . . . . . . . . . . . . . . . . 212 [8.3.14 ReadWriteAccessor Class](#page-212-1) . . . . . . . . . . . . . . . . . . . 213 [8.3.14.1 ReadWriteAccessor::ReadWriteAccessor](#page-212-2) . . . . . . 213

8 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[8.3.14.2 ReadWriteAccessor::SyncToFile](#page-213-1) . . . . . . . . . . . 214 [8.3.14.3 ReadWriteAccessor::SetFileSize](#page-214-0) . . . . . . . . . . . 215 [8.3.14.4 ReadWriteAccessor::WriteText](#page-215-0) . . . . . . . . . . . . 216 [8.3.14.5 ReadWriteAccessor::WriteBinary](#page-216-0) . . . . . . . . . . . 217 [8.3.14.6 ReadWriteAccessor::operator<<](#page-217-0) . . . . . . . . . . . 218

[9 Service Interfaces](#page-218-0) 219

[10 Configuration](#page-219-0) 220

[A Mentioned Manifest Elements](#page-220-0) 221

[B Demands and Constraints on Base Software \(normative\)](#page-249-0) 250

[C Platform Extension Interfaces \(normative\)](#page-251-0) 252

[D Not Implemented Requirements](#page-252-0) 253

[E Change History of AUTOSAR Traceable Items](#page-253-0) 254

[lease R24-11](#page-253-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 254 [E.1.1 Added Specification Items in R24-11](#page-253-2) . . . . . . . . . . . . . . 254 [E.1.2 Changed Specification Items in R24-11](#page-253-3) . . . . . . . . . . . . 254 [E.1.3 Deleted Specification Items in R24-11](#page-254-0) . . . . . . . . . . . . . 255 [E.1.4 Added Constraints in R24-11](#page-254-1) . . . . . . . . . . . . . . . . . . 255 [E.1.5 Changed Constraints in R24-11](#page-254-2) . . . . . . . . . . . . . . . . 255 [E.1.6 Deleted Constraints in R24-11](#page-254-3) . . . . . . . . . . . . . . . . . 255

[lease R23-11](#page-254-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 255 [E.2.1 Added Specification Items in R23-11](#page-254-5) . . . . . . . . . . . . . . 255 [E.2.2 Changed Specification Items in R23-11](#page-254-6) . . . . . . . . . . . . 255 [E.2.3 Deleted Specification Items in R23-11](#page-255-0) . . . . . . . . . . . . . 256 [E.2.4 Added Constraints in R23-11](#page-255-1) . . . . . . . . . . . . . . . . . . 256 [E.2.5 Changed Constraints in R23-11](#page-255-2) . . . . . . . . . . . . . . . . 256 [E.2.6 Deleted Constraints in R23-11](#page-255-3) . . . . . . . . . . . . . . . . . 256

[lease R22-11](#page-255-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 256 [E.3.1 Added Specification Items in R22-11](#page-255-5) . . . . . . . . . . . . . . 256 [E.3.2 Changed Specification Items in R22-11](#page-256-0) . . . . . . . . . . . . 257 [E.3.3 Deleted Specification Items in R22-11](#page-256-1) . . . . . . . . . . . . . 257

[lease R21-11](#page-256-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 257 [E.4.1 Added Specification Items in R21-11](#page-256-3) . . . . . . . . . . . . . . 257

[E.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-253-1)

[E.2 Traceable Item History of this Document According to AUTOSAR Re-](#page-254-4)

[E.3 Traceable Item History of this Document According to AUTOSAR Re-](#page-255-4)

[E.4 Traceable Item History of this Document According to AUTOSAR Re-](#page-256-2)

9 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[B.1 Based on a File System](#page-249-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 250 [B.2 Direct Access to Storage Hardware](#page-250-0) . . . . . . . . . . . . . . . . . . . . 251

[10.1 Default Values](#page-219-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 220 [10.2 Semantic Constraints](#page-219-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 220

[E.4.2 Changed Specification Items in R21-11](#page-257-0) . . . . . . . . . . . . 258 [E.4.3 Deleted Specification Items in R21-11](#page-257-1) . . . . . . . . . . . . . 258

[lease R20-11](#page-258-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 259 [E.5.1 Added Specification Items in R20-11](#page-258-1) . . . . . . . . . . . . . . 259 [E.5.2 Changed Specification Items in R20-11](#page-258-2) . . . . . . . . . . . . 259 [E.5.3 Deleted Specification Items in R20-11](#page-259-0) . . . . . . . . . . . . . 260

[lease R19-11](#page-259-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 260 [E.6.1 Added Specification Items in R19-11](#page-259-2) . . . . . . . . . . . . . . 260 [E.6.2 Changed Specification Items in R19-11](#page-259-3) . . . . . . . . . . . . 260 [E.6.3 Deleted Specification Items in R19-11](#page-259-4) . . . . . . . . . . . . . 260

[lease 19-03](#page-259-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 260 [E.7.1 Added Specification Items in 19-03](#page-259-6) . . . . . . . . . . . . . . 260 [E.7.2 Changed Specification Items in 19-03](#page-260-0) . . . . . . . . . . . . . 261 [E.7.3 Deleted Specification Items in 19-03](#page-260-1) . . . . . . . . . . . . . . 261

[lease 18-10](#page-261-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 262 [E.8.1 Added Specification Items in 18-10](#page-261-1) . . . . . . . . . . . . . . 262 [E.8.2 Changed Specification Items in 18-10](#page-261-2) . . . . . . . . . . . . . 262 [E.8.3 Deleted Specification Items in 18-10](#page-261-3) . . . . . . . . . . . . . . 262

[lease 18-03](#page-262-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 263 [E.9.1 Added Specification Items in 18-03](#page-262-1) . . . . . . . . . . . . . . 263 [E.9.2 Changed Specification Items in 18-03](#page-262-2) . . . . . . . . . . . . . 263 [E.9.3 Deleted Specification Items in 18-03](#page-262-3) . . . . . . . . . . . . . . 263

[lease 17-10](#page-263-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 264 [E.10.1 Added Specification Items in 17-10](#page-263-1) . . . . . . . . . . . . . . 264 [E.10.2 Changed Specification Items in 17-10](#page-263-2) . . . . . . . . . . . . . 264 [E.10.3 Deleted Specification Items in 17-10](#page-263-3) . . . . . . . . . . . . . . 264

[lease 17-03](#page-264-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 265 [E.11.1 Added Specification Items in 17-03](#page-264-1) . . . . . . . . . . . . . . 265 [E.11.2 Changed Specification Items in 17-03](#page-264-2) . . . . . . . . . . . . . 265 [E.11.3 Deleted Specification Items in 17-03](#page-264-3) . . . . . . . . . . . . . . 265

[E.5 Traceable Item History of this Document According to AUTOSAR Re-](#page-258-0)

[E.6 Traceable Item History of this Document According to AUTOSAR Re-](#page-259-1)

[E.7 Traceable Item History of this Document According to AUTOSAR Re-](#page-259-5)

[E.8 Traceable Item History of this Document According to AUTOSAR Re-](#page-261-0)

[E.9 Traceable Item History of this Document According to AUTOSAR Re-](#page-262-0)

[E.10 Traceable Item History of this Document According to AUTOSAR Re-](#page-263-0)

[E.11 Traceable Item History of this Document According to AUTOSAR Re-](#page-264-0)

10 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-10-0"></span>**1 Introduction and Functional Overview**

[tional Cluster](#page-11-1) [Persistency](#page-11-2).

data is available over boot and ignition cycles.

ilarly to an [Adaptive Application](#page-11-3).

the remainder of this document.

This specification describes the functionality, API and the configuration for the [Func-](#page-11-1)

The [Persistency](#page-11-2) [Functional Cluster](#page-11-1) will be referenced as [Persistency](#page-11-2) in

[Persistency](#page-11-2) offers mechanisms to [Adaptive Applications](#page-11-3) and other [Func](#page-11-1)[tional Clusters](#page-11-1) to store information in the non-volatile memory of a machine. The

The [Persistency](#page-11-2) will typically be implemented as a library that runs within a [Pro-](#page-239-0)

To avoid redundancy in the specification, in the remainder of this document, [Adaptive](#page-11-3) [Applications](#page-11-3) and [Functional Clusters](#page-11-1) that use [Persistency](#page-11-2) will be called [Persistency users](#page-11-4), while the term [Adaptive Application](#page-11-3) will be also be used to denote a [Functional Cluster](#page-11-1) implemented as a [Daemon](#page-11-5), which is handled sim-

11 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[cess](#page-239-0) of an [Adaptive Application](#page-11-3), with the rights of that [Process](#page-239-0).

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym Description** FS [File Storage](#page-11-6) KVS [Key-Value Storage](#page-11-7) MAC Message Authentication Code

**Term Description**

The glossary below includes acronyms and abbreviations that are only relevant within

<span id="page-11-21"></span>**Table 2.1: Acronyms and Abbreviations used in the Scope of this Document**

<span id="page-11-3"></span>Adaptive Application Refers to the [Adaptive Application](#page-11-3) defined in [\[1\]](#page-13-3), or to a [Functional](#page-11-1) [Cluster](#page-11-1) implemented as a [Daemon](#page-11-5).

<span id="page-11-10"></span>Contract Version This version identifies the structural layout of [Persistency](#page-11-2). The [contract](#page-11-10)

<span id="page-11-11"></span>Element Refers to either a [key-value pair](#page-11-13) of a [Key-Value Storage](#page-11-7) or a [file](#page-11-14) of a

<span id="page-11-20"></span>Integrity [Persistency](#page-11-2) distinguishes data integrity, which is ensured by the configured

<span id="page-11-18"></span>Metadata Additional data about a [storage](#page-12-0). This [metadata](#page-11-18) is distributed over the storage

<span id="page-11-17"></span><span id="page-11-13"></span>[Key-Value Storage](#page-11-7) or [File Storage](#page-11-6). Key The [key](#page-11-17) uniquely identifies a [key-value pair](#page-11-13) within a [Key-Value Storage](#page-11-7). Key-Value Pair A key with an associated value, to be stored in a [Key-Value Storage](#page-11-7) together

[version](#page-11-10) is expected to change when [Storages](#page-12-0) are added, removed, or renamed, when their access mode changes, or when the available data types of a [Key-Value Storage](#page-11-7) or the data types of [storage](#page-12-0) [elements](#page-11-11) change.

[deployment version](#page-11-12) is expected to change when pre-installed [elements](#page-11-11) of

[File Storage](#page-11-6). Used in the specification where something applies to all kinds

[redundancy](#page-12-1), from structural integrity, i.e. the readability of the structure of a

location and a central location for all [storages](#page-12-0) of a [Process](#page-239-0).

as the data is owned exclusively by one [Process](#page-239-0).

[persistent data](#page-11-19) of AUTOSAR [Adaptive Applications](#page-11-3) and other [functional clusters](#page-11-1) in [File Storages](#page-11-6) and [Key-Value Storages](#page-11-7).

[Persistency](#page-11-2) supports different mechanisms to access data in persistent memory. Concurrent access to the data by several [Process](#page-239-0)es is not supported

otherwise unchanged [storages](#page-12-0) are added, removed, or renamed.

<span id="page-11-9"></span><span id="page-11-8"></span>Adaptive Platform Refers to the AUTOSAR [Adaptive Platform](#page-11-8) defined in [\[1\]](#page-13-3). Adaptive Platform Foundation Refers to the [Adaptive Platform Foundation](#page-11-9) defined in [\[1\]](#page-13-3).

<span id="page-11-12"></span><span id="page-11-5"></span>Daemon Refers to a [Functional Cluster](#page-11-1) implemented as a [Daemon](#page-11-5). Deployment Version This version identifies the pre-installed content of [Persistency](#page-11-2). The

of [storage](#page-12-0) [elements](#page-11-11).

<span id="page-11-16"></span>File Name The [file name](#page-11-16) uniquely identifies a [file](#page-11-14) within a [File Storage](#page-11-6).

with the type of the value.

<span id="page-11-2"></span>Persistency The [functional cluster](#page-11-1) described in this document, which handles

<span id="page-11-19"></span>Persistent Data Data that is stored in the persistent memory that can be accessed by one

<span id="page-11-4"></span>Persistency User An [Adaptive Application](#page-11-3) or another [Functional Cluster](#page-11-1) that uses

5

12 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-11-15"></span><span id="page-11-14"></span>Execution Manifest Refers to the [Execution Manifest](#page-11-15) defined in [\[1\]](#page-13-3). File A binary or text [file](#page-11-14) to be stored in a [File Storage](#page-11-6).

<span id="page-11-1"></span>Functional Cluster Refers to the [Functional Cluster](#page-11-1) defined in [\[1\]](#page-13-3).

<span id="page-11-7"></span>Key-Value Storage A set of [key-value pairs](#page-11-13) that are stored persistently.

[Process](#page-239-0).

[Persistency](#page-11-2).

<span id="page-11-6"></span>File Storage A set of [files](#page-11-14) that are stored persistently.

this specification. A general list of acronyms and abbreviations is available in [\[1\]](#page-13-3).

<span id="page-12-6"></span>4 Physical Storage The actual physical memory on which [persistent data](#page-11-19) is stored. This could

<span id="page-12-1"></span>Redundancy Redundancy is used by [Persistency](#page-11-2) to ensure the [integrity](#page-11-20) of stored data.

<span id="page-12-0"></span>Storage Refers to either a [Key-Value Storage](#page-11-7) or a [File Storage](#page-11-6). Used in the

<span id="page-12-4"></span>Update Strategy [Persistency](#page-11-2) uses update strategies configured on [element](#page-11-11) and [storage](#page-12-0)

**Table 2.2: Terms used in the Scope of this Document**

13 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-12-5"></span>and deployment phase. Value A [value](#page-12-5) of a [key-value pair](#page-11-13) stored in a [Key-Value Storage](#page-11-7).

only replication will allow to repair corrupted data.

specification where something applies to all kinds of [storages](#page-12-0).

the OS that uses an SSD.

<span id="page-12-3"></span><span id="page-12-2"></span>Service Interface Refers to the [Service Interface](#page-12-2) defined in [\[1\]](#page-13-3). Software Package Refers to the [Software Package](#page-12-3) defined in [\[1\]](#page-13-3).

be a flash device that is accessed directly by [Persistency](#page-11-2), or a file system of

It can be configured to use replication of stored data, CRCs, or Hashes. Typically,

level. The actual [update strategy](#page-12-4) of an [element](#page-11-11) is derived from [manifest](#page-11-15) parameters for the [element](#page-11-11) and the containing [storage](#page-12-0) defined during design

<span id="page-13-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_AP\_SWS\_Core

<span id="page-13-7"></span>[5] Requirements on Persistency

AUTOSAR\_AP\_RS\_Persistency

AUTOSAR\_AP\_RS\_General

<span id="page-13-10"></span>[8] Specification of Manifest

<span id="page-13-12"></span>[10] Specification of Cryptography

cluster.

<span id="page-13-4"></span>[2] Specification of Adaptive Platform Core

AUTOSAR\_AP\_EXP\_SWArchitecture

<span id="page-13-6"></span>[4] Specification of Execution Management

<span id="page-13-3"></span>[1] Glossary

<span id="page-13-1"></span>**3.1 Input Documents & Related Standards and Norms**

<span id="page-13-5"></span>[3] Explanation of Adaptive Platform Software Architecture

AUTOSAR\_AP\_SWS\_ExecutionManagement

<span id="page-13-8"></span>[6] General Requirements specific to Adaptive Platform

AUTOSAR\_AP\_TPS\_ManifestSpecification

<span id="page-13-13"></span>[11] Specification of Platform Types for Adaptive Platform

<span id="page-13-14"></span>[12] Specification of Language Binding for modeled AP data types

AUTOSAR\_AP\_SWS\_LanguageBindingForModeledAPdatatypes

AUTOSAR provides a core specification [\[2\]](#page-13-4) which is also applicable for this functional cluster. The chapter "General requirements for all Functional Clusters" of [\[2\]](#page-13-4) shall be considered an additional and required specification for implementing this functional

14 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-13-11"></span>[9] Explanation of Adaptive Platform Design AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_SWS\_Cryptography

AUTOSAR\_AP\_SWS\_PlatformTypes

<span id="page-13-2"></span>**3.2 Further Applicable Specifications**

<span id="page-13-9"></span>[7] Specification of Update and Configuration Management

AUTOSAR\_AP\_SWS\_UpdateAndConfigurationManagement

<span id="page-14-0"></span>**4 Constraints and Assumptions**

Although a [Key-Value Storage](#page-11-7) and [File Storage](#page-11-6) can be configured as writeonly, the current API always allows read access. Read access is even possible when a [file](#page-11-14) has been opened with [ara::per::FileStorage::OpenFileWriteOnly](#page-195-1).

[Persistency](#page-11-2) can be implemented with different internal architectures, and at the same time, [Persistency users](#page-11-4) expect a well defined behavior that is independent of the actual implementation of [Persistency](#page-11-2). Therefore, the specification in this document needs to be sufficiently generic to cover the underlying differences. As usual in AUTOSAR Adaptive, the actual implementation is not defined by the specification

The following subsections list some of the possible implementations of [Persistency](#page-11-2).

In this scenario, [Persistency](#page-11-2) consists solely of a library. The manifest is partly used to configure the compilation of the library (design time parts) and partly transferred to

There is still some freedom regarding the storage of [metadata](#page-11-18) and actual data, and regarding the points in time when [elements](#page-11-11) of a [storage](#page-12-0) are checked regarding redundancy or authenticity or when they are decrypted. E.g. the whole [File Storage](#page-11-6) could be checked when it is opened or the single [files](#page-11-14) could be checked when they

In this scenario, the [Persistency](#page-11-2) library connects in the background to a [daemon](#page-11-5) via some IPC mechanism. The manifest influences again the compilation of the library part and is also transferred to configuration files for the library part and possibly also

An implementer has the same freedom regarding data storage, encryption, and checks for redundancy and authenticity as in the last scenario. But an additional challenge is that the communication channel between library and [daemon](#page-11-5) can be lost at any time,

15 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

a configuration file that is read by [Persistency](#page-11-2) at run-time (deployment parts).

<span id="page-14-2"></span>**4.2 Assumptions about the Implementation of Persistency**

and is therefore entirely up to the vendor of [Persistency](#page-11-2).

<span id="page-14-1"></span>**4.1 Known Limitations**

<span id="page-14-3"></span>**4.2.1 Library Only**

are opened.

the [daemon](#page-11-5).

<span id="page-14-4"></span>**4.2.2 Using a Central Daemon**

resulting in additional potential errors.

<span id="page-15-0"></span>**4.2.3 Based on a File System**

[ReadWriteAccessor::SyncToFile](#page-213-0).

arbitrary values on each read access.

described in any detail in this specification.

over the whole memory area.

<span id="page-15-1"></span>**4.2.4 Direct Access to Storage Hardware**

Both a library and a [daemon](#page-11-5) can access [storage](#page-12-0) using the file system services of the operating system. In this case, because AUTOSAR Adaptive is based on POSIX, the file systems will be mounted with specific options that are out of control of the [Persistency](#page-11-2) implementation, but influence the point in time when written data actually appears on the disc. These are further detailed in [Appendix](#page-249-0) [B.](#page-249-0) Without following these advices, it might not be possible to guarantee synchronous behavior for calls like [ara::per::KeyValueStorage::SyncToStorage](#page-166-0) or [ara::per::](#page-213-0)

Independently of whether a [daemon](#page-11-5) is used or not, [Persistency](#page-11-2) can be implemented to access hardware devices like flash memory directly. These devices have the intrinsic problem that the signal that can be read from each memory cell is reduced over time, mainly influenced by the number of write accesses. In the end, the cell will produce

Unfortunately, the distribution of write accesses in typical systems is very uneven. Some parameters might be updated a few times a second, while some code may stay untouched for the whole life time of the ECU. To avoid early read errors, wear leveling should be deployed, such that frequent updates of single data elements are distributed

On the other hand, most operating systems include a file system or at least a flash driver that takes care of wear leveling, such that a typical implementation of the [Per](#page-11-2)[sistency](#page-11-2) will not have to care about the wear leveling. This use case is therefore not

16 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-16-0"></span>**5 Dependencies to Other Functional Clusters**

of the overall AUTOSAR Adaptive Platform is provided in [\[3\]](#page-13-5).

«aapFunctionalCluster» Time Synchronization

> «use» «aapRequiredPort»

daemon-based

<span id="page-16-1"></span>**5.1 Provided Interfaces**

cluster towards other functional clusters.

daemon-based

«aapFunctionalCluster» Diagnostic Management

+ DiscardPendingChanges() + GetAllKeys() + GetCurrentValueSize() + GetValue() + KeyExists() + RecoverKey() + RemoveAllKeys() + RemoveKey() + ResetKey() + SetValue() + SyncToStorage()

«use» «aapRequiredPort»

This chapter defines the dependencies of this functional cluster to other functional clusters. AUTOSAR decided not to standardize interfaces which are exclusively used between functional clusters to allow efficient implementations which might depend e.g., on the used operating system. The goal of this chapter is to provide an informative guideline for the interactions between functional clusters without specifying syntactical details. This ensures compatibility between documents specifying different functional clusters and supports parallel implementation of different functional clusters. Details of internal interfaces are up to the platform provider. Additional internal interfaces, parameters, and return values can be added. A detailed technical architecture documentation

This section provides an overview of the public interfaces provided by this functional

«aapFunctionalCluster» State Management

«aapAPI,aapPortInterface» KeyValueStorage

«use» «aapRequiredPort»

«aapFunctionalCluster» Update and Configuration Management

> «use» «aapRequiredPort»

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

daemon-based

daemon-based

«aapFunctionalCluster» Persistency

<span id="page-16-2"></span>**Figure 5.1: Interfaces Provided by Persistency to Other Functional Clusters**

[Figure](#page-16-2) [5.1](#page-16-2) shows the [Key-Value Storage](#page-11-7) interfaces provided by [Persistency](#page-11-2) to

17 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

other [Functional Clusters](#page-11-1) within the AUTOSAR [Adaptive Platform](#page-11-8).

«aapFunctionalCluster» Vehicle Update and Configuration Management

> «use» «aapRequiredPort»

daemon-based

«aapFunctionalCluster» Persistency

<span id="page-17-1"></span>**Figure 5.2: Interfaces Provided by Persistency to Other Functional Clusters**

[Figure](#page-17-1) [5.2](#page-17-1) shows the [File Storage](#page-11-6) interfaces provided by [Persistency](#page-11-2) to other

[Table](#page-0-0) [5.1](#page-0-0) lists the interfaces provided to other [Functional Clusters](#page-11-1) within the

**Table 5.1: Interfaces provided to other Functional Clusters**

This section provides an overview of the public interfaces required by this functional

18 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Diagnostic Management Used to store associated data of diagnostic trouble codes (e.g., freeze frames).

Diagnostic Management Used to store properties of diagnostic trouble codes and diagnostic sessions. State Management Used to store the internal state of State Management. Time Synchronization Used to store the last received timestamp to enable a faster startup.

Used to store files of received software packages.

Used to store files of received vehicle packages.

Used to store the internal state of Update and

Used to store the internal state of Vehicle Update and

Configuration Management.

Configuration Management.

[Functional Clusters](#page-11-1) within the AUTOSAR [Adaptive Platform](#page-11-8).

AUTOSAR [Adaptive Platform](#page-11-8) and provides a rationale.

*Interface Functional Cluster Purpose*

Management

Management

Management

Management

<span id="page-17-0"></span>**5.2 Required Interfaces**

cluster from other functional clusters.

[FileStorage](#page-178-2)

[KeyValueStorage](#page-154-1)

Update and Configuration

Update and Configuration

Vehicle Update and Configuration

Vehicle Update and Configuration

«aapAPI,aapPortInterface» FileStorage

«aapFunctionalCluster» Update and Configuration Management daemon-based

> «use» «aapRequiredPort»

«aapFunctionalClust... Diagnostic Management daemon-based

> «use» «aapRequiredPort»

+ DeleteFile() + FileExists() + GetAllFileNames() + GetCurrentFileSize() + GetFileInfo()

+ RecoverFile() + ResetFile()

+ OpenFileReadOnly(): ReadAccessor + OpenFileReadWrite(): ReadWriteAccessor + OpenFileWriteOnly(): ReadWriteAccessor

«aapFunctionalCluster» Persistency

«use» «use»

<span id="page-18-1"></span>**Figure 5.3: Interfaces required by Persistency from other Functional Clusters**

[Figure](#page-18-1) [5.3](#page-18-1) shows the interfaces required by [Persistency](#page-11-2) from other [Functional](#page-11-1)

[Table](#page-0-0) [5.2](#page-0-0) lists the interfaces required from other [Functional Clusters](#page-11-1) within the

Cryptography CryptoStack Used to ensure confidentiality and integrity of the persisted

**Table 5.2: Interfaces required from other Functional Clusters**

The [Persistency](#page-11-2) is (at least partially) compiled as part of an [Executable](#page-223-0) of an [Adaptive Application](#page-11-3), and therefore also executed as part of a [Process](#page-239-0), which creates an implicit dependency on the Execution Management (see [\[4,](#page-13-6) SWS Exe-

19 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Log and Trace Logger Used to provide information about errors and internal

data.

states and actions of [Persistency](#page-11-2).

«aapAPI,aapNativeInterf... Logger + IsEnabled(): bool + Log(MsgId, Params) + LogDebug(): LogStream + LogError(): LogStream + LogFatal(): LogStream + LogInfo(): LogStream + LogVerbose(): LogStream + LogWarn(): LogStream + WithLevel(): LogStream

«aapFunctionalClust... Log and Trace

«aapAPI,aapNativeInterf... CryptoStack

«aapFunctionalClust... Cryptography daemon-based

[Clusters](#page-11-1) within the AUTOSAR [Adaptive Platform](#page-11-8).

*Functional Cluster Interface Purpose*

<span id="page-18-0"></span>**5.3 Persistency Specifics**

cution Management]).

AUTOSAR [Adaptive Platform](#page-11-8) and provides a rationale.

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00107\]](#page-211-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00144\]](#page-173-1) [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00313\]](#page-147-2) [\[SWS\\_PER\\_00314\]](#page-147-3) [\[SWS\\_PER\\_00315\]](#page-148-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00325\]](#page-155-2) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00329\]](#page-180-3) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00352\]](#page-143-2) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00416\]](#page-201-1) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00434\]](#page-174-2) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1)

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-1"></span>**Requirement Description Satisfied by [RS\_AP\_00115]** Public namespaces [\[SWS\\_PER\\_00002\]](#page-35-2)

not fulfilled by this document.

The following tables reference the requirements specified in the [\[5,](#page-13-7) RS Persistency] and the [\[6,](#page-13-8) RS General], and links to the fulfillments of these. Please note that if column "Satisfied by" is empty for a specific requirement, this means that this requirement is

5

20 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-19-2"></span>**[RS\_AP\_00119]** Return values / application errors [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1)

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00107\]](#page-211-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00144\]](#page-173-1) [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00313\]](#page-147-2) [\[SWS\\_PER\\_00314\]](#page-147-3) [\[SWS\\_PER\\_00315\]](#page-148-2) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00324\]](#page-155-3) [\[SWS\\_PER\\_00325\]](#page-155-2) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00328\]](#page-179-2) [\[SWS\\_PER\\_00329\]](#page-180-3) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00350\]](#page-148-3) [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00352\]](#page-143-2) [\[SWS\\_PER\\_00355\]](#page-145-2) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00373\]](#page-138-2) [\[SWS\\_PER\\_00374\]](#page-138-3) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00415\]](#page-200-3) [\[SWS\\_PER\\_00416\]](#page-201-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00434\]](#page-174-2) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00459\]](#page-154-3) [\[SWS\\_PER\\_00460\]](#page-179-3) [\[SWS\\_PER\\_00461\]](#page-199-2) [\[SWS\\_PER\\_00462\]](#page-212-3) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00568\]](#page-134-3) [\[SWS\\_PER\\_00569\]](#page-139-3) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1)

[\[SWS\\_PER\\_00578\]](#page-121-2)

5

21 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

<span id="page-20-0"></span>**[RS\_AP\_00120]** Method and Function names [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1)

[\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00144\]](#page-173-1) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00315\]](#page-148-2) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00350\]](#page-148-3) [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00355\]](#page-145-2) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00434\]](#page-174-2) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00554\]](#page-158-1)

[\[SWS\\_PER\\_00578\]](#page-121-2)

[\[SWS\\_PER\\_00437\]](#page-175-3)

[\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00339\]](#page-154-4) [\[SWS\\_PER\\_00340\]](#page-178-3) [\[SWS\\_PER\\_00342\]](#page-199-3) [\[SWS\\_PER\\_00343\]](#page-212-4) [\[SWS\\_PER\\_00354\]](#page-144-3) [\[SWS\\_PER\\_00359\]](#page-137-3) [\[SWS\\_PER\\_00362\]](#page-131-2) [\[SWS\\_PER\\_00411\]](#page-146-2) [\[SWS\\_PER\\_00412\]](#page-146-3) [\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00435\]](#page-174-3) [\[SWS\\_PER\\_00436\]](#page-175-2)

[\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00435\]](#page-174-3) [\[SWS\\_PER\\_00436\]](#page-175-2)

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00354\]](#page-144-3) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1)

5

4

<span id="page-21-0"></span>**[RS\_AP\_00121]** Parameter names [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00044\]](#page-160-0)

<span id="page-21-2"></span>**[RS\_AP\_00122]** Type names [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3)

<span id="page-21-3"></span>**[RS\_AP\_00125]** Enumerator and constant names [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3)

<span id="page-21-1"></span>**[RS\_AP\_00127]** Usage of ara::core types [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1)

5

22 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

[\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1) [\[SWS\\_PER\\_00578\]](#page-121-2)

[\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00353\]](#page-36-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00472\]](#page-35-3) [\[SWS\\_PER\\_00473\]](#page-35-4) [\[SWS\\_PER\\_00474\]](#page-35-5) [\[SWS\\_PER\\_00475\]](#page-36-2) [\[SWS\\_PER\\_00476\]](#page-36-3) [\[SWS\\_PER\\_00536\]](#page-36-4) [\[SWS\\_PER\\_00537\]](#page-37-0) [\[SWS\\_PER\\_00538\]](#page-37-1) [\[SWS\\_PER\\_00539\]](#page-37-2) [\[SWS\\_PER\\_00540\]](#page-37-3) [\[SWS\\_PER\\_00541\]](#page-38-0) [\[SWS\\_PER\\_00542\]](#page-38-1) [\[SWS\\_PER\\_00543\]](#page-38-2) [\[SWS\\_PER\\_00544\]](#page-39-0) [\[SWS\\_PER\\_00545\]](#page-40-1) [\[SWS\\_PER\\_00546\]](#page-41-0) [\[SWS\\_PER\\_00547\]](#page-46-0) [\[SWS\\_PER\\_00548\]](#page-46-1) [\[SWS\\_PER\\_00549\]](#page-85-1) [\[SWS\\_PER\\_00550\]](#page-85-2) [\[SWS\\_PER\\_00551\]](#page-78-0) [\[SWS\\_PER\\_00552\]](#page-78-1) [\[SWS\\_PER\\_00553\]](#page-79-0) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00564\]](#page-38-3) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00576\]](#page-125-3)

[\[SWS\\_PER\\_00577\]](#page-126-1)

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00371\]](#page-137-2)

5

4

<span id="page-22-0"></span>**[RS\_AP\_00128]** Error reporting [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1)

**Requirement Description Satisfied by**

<span id="page-22-1"></span>**[RS\_AP\_00129]** Public types defined by functional

memory allocation

clusters shall be designed to allow implementation without dynamic

5

23 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

[\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00459\]](#page-154-3) [\[SWS\\_PER\\_00460\]](#page-179-3) [\[SWS\\_PER\\_00461\]](#page-199-2) [\[SWS\\_PER\\_00462\]](#page-212-3) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00568\]](#page-134-3)

[\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00568\]](#page-134-3)

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00355\]](#page-145-2) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1)

[\[SWS\\_PER\\_00569\]](#page-139-3)

[\[SWS\\_PER\\_00569\]](#page-139-3)

[\[SWS\\_PER\\_00578\]](#page-121-2)

[\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00524\]](#page-81-0)

4

<span id="page-23-1"></span>**[RS\_AP\_00135]** Avoidance of shared ownership [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1)

<span id="page-23-0"></span>**[RS\_AP\_00136]** Usage of string types [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1)

5

24 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Requirement Description Satisfied by**

<span id="page-23-2"></span>**[RS\_AP\_00134]** noexcept behavior of class

destructors

[\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00433\]](#page-129-1)

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1)

[\[SWS\\_PER\\_00340\]](#page-178-3) [\[SWS\\_PER\\_00359\]](#page-137-3)

[\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00435\]](#page-174-3)

[\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0)

[\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00324\]](#page-155-3) [\[SWS\\_PER\\_00325\]](#page-155-2) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00328\]](#page-179-2) [\[SWS\\_PER\\_00329\]](#page-180-3) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00373\]](#page-138-2) [\[SWS\\_PER\\_00374\]](#page-138-3) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00415\]](#page-200-3) [\[SWS\\_PER\\_00416\]](#page-201-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00568\]](#page-134-3)

[\[SWS\\_PER\\_00362\]](#page-131-2)

[\[SWS\\_PER\\_00436\]](#page-175-2)

[\[SWS\\_PER\\_00431\]](#page-197-0)

[\[SWS\\_PER\\_00569\]](#page-139-3)

[\[SWS\\_PER\\_00578\]](#page-121-2)

4

<span id="page-24-3"></span>**[RS\_AP\_00140]** Usage of "final specifier" [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00339\]](#page-154-4)

<span id="page-24-2"></span>**[RS\_AP\_00143]** Use 32-bit integral types by default [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3)

<span id="page-24-5"></span>**[RS\_AP\_00144]** Availability of a named constructor [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00113\]](#page-189-0)

5

25 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-24-6"></span>**[RS\_AP\_00141]** Usage of out parameters [\[SWS\\_PER\\_00044\]](#page-160-0)

<span id="page-24-4"></span>**[RS\_AP\_00145]** Availability of special member functions

**Requirement Description Satisfied by**

<span id="page-24-0"></span>**[RS\_AP\_00137]** Connecting run-time interface with model

<span id="page-24-1"></span>**[RS\_AP\_00139]** Return type of synchronous function calls

[\[SWS\\_PER\\_00339\]](#page-154-4) [\[SWS\\_PER\\_00340\]](#page-178-3) [\[SWS\\_PER\\_00342\]](#page-199-3) [\[SWS\\_PER\\_00343\]](#page-212-4) [\[SWS\\_PER\\_00459\]](#page-154-3) [\[SWS\\_PER\\_00460\]](#page-179-3) [\[SWS\\_PER\\_00461\]](#page-199-2) [\[SWS\\_PER\\_00462\]](#page-212-3)

[\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00116\]](#page-168-2)

[\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00571\]](#page-36-5)

[\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00370\]](#page-133-2)

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00107\]](#page-211-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00313\]](#page-147-2) [\[SWS\\_PER\\_00314\]](#page-147-3) [\[SWS\\_PER\\_00315\]](#page-148-2) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00352\]](#page-143-2) [\[SWS\\_PER\\_00355\]](#page-145-2) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00568\]](#page-134-3) [\[SWS\\_PER\\_00569\]](#page-139-3) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1) [\[SWS\\_PER\\_00578\]](#page-121-2)

[\[SWS\\_PER\\_00372\]](#page-138-1)

4

**Requirement Description Satisfied by**

interaction by the ARA framework

InstanceSpecifier as an argument are not copyable, but at most movable.

<span id="page-25-1"></span>**[RS\_AP\_00159]** usage of "noexcept" specifier [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1)

5

26 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-25-4"></span>**[RS\_AP\_00146]** Classes whose construction requires

<span id="page-25-3"></span>**[RS\_AP\_00147]** Classes that are created with an

<span id="page-25-0"></span>**[RS\_AP\_00149]** Error handling for non-initialized

<span id="page-25-2"></span>**[RS\_AP\_00153]** Assignment operators should restrict "this" to lvalues

Functional Cluster

[\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00144\]](#page-173-1) [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00302\]](#page-75-1) [\[SWS\\_PER\\_00303\]](#page-75-2) [\[SWS\\_PER\\_00304\]](#page-75-3) [\[SWS\\_PER\\_00309\]](#page-40-2) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00425\]](#page-41-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00434\]](#page-174-2) [\[SWS\\_PER\\_00494\]](#page-72-0) [\[SWS\\_PER\\_00495\]](#page-72-1) [\[SWS\\_PER\\_00499\]](#page-73-0) [\[SWS\\_PER\\_00501\]](#page-73-1) [\[SWS\\_PER\\_00502\]](#page-74-0) [\[SWS\\_PER\\_00503\]](#page-74-1) [\[SWS\\_PER\\_00534\]](#page-73-2) [\[SWS\\_PER\\_00535\]](#page-74-2)

[\[SWS\\_PER\\_00582\]](#page-131-3)

[\[SWS\\_PER\\_00582\]](#page-131-3)

[\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00324\]](#page-155-3) [\[SWS\\_PER\\_00325\]](#page-155-2) [\[SWS\\_PER\\_00339\]](#page-154-4) [\[SWS\\_PER\\_00359\]](#page-137-3) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00362\]](#page-131-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00373\]](#page-138-2) [\[SWS\\_PER\\_00374\]](#page-138-3) [\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [\[SWS\\_PER\\_00459\]](#page-154-3) [\[SWS\\_PER\\_00496\]](#page-72-2) [\[SWS\\_PER\\_00497\]](#page-73-3) [\[SWS\\_PER\\_00498\]](#page-73-4) [\[SWS\\_PER\\_00506\]](#page-71-1) [\[SWS\\_PER\\_00569\]](#page-139-3)

4

<span id="page-26-0"></span>**[RS\_PER\_00001]** Storage of Persistent Data [\[SWS\\_PER\\_00107\]](#page-211-2) [\[SWS\\_PER\\_00110\]](#page-181-1)

<span id="page-26-1"></span>**[RS\_PER\_00002]** Retrieval of Persistent Data [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3)

5

27 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3) [\[SWS\\_PER\\_00331\]](#page-71-2) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00496\]](#page-72-2) [\[SWS\\_PER\\_00497\]](#page-73-3) [\[SWS\\_PER\\_00498\]](#page-73-4) [\[SWS\\_PER\\_00499\]](#page-73-0) [\[SWS\\_PER\\_00501\]](#page-73-1) [\[SWS\\_PER\\_00502\]](#page-74-0) [\[SWS\\_PER\\_00504\]](#page-74-3) [\[SWS\\_PER\\_00505\]](#page-75-4) [\[SWS\\_PER\\_00534\]](#page-73-2) [\[SWS\\_PER\\_00535\]](#page-74-2) [\[SWS\\_PER\\_00565\]](#page-74-4)

[\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00144\]](#page-173-1) [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00328\]](#page-179-2) [\[SWS\\_PER\\_00329\]](#page-180-3) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00340\]](#page-178-3) [\[SWS\\_PER\\_00342\]](#page-199-3) [\[SWS\\_PER\\_00343\]](#page-212-4) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00415\]](#page-200-3) [\[SWS\\_PER\\_00416\]](#page-201-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00434\]](#page-174-2) [\[SWS\\_PER\\_00435\]](#page-174-3) [\[SWS\\_PER\\_00436\]](#page-175-2) [\[SWS\\_PER\\_00437\]](#page-175-3) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00440\]](#page-86-0) [\[SWS\\_PER\\_00441\]](#page-176-2) [\[SWS\\_PER\\_00442\]](#page-176-3) [\[SWS\\_PER\\_00443\]](#page-177-2) [\[SWS\\_PER\\_00444\]](#page-177-3) [\[SWS\\_PER\\_00445\]](#page-178-4) [\[SWS\\_PER\\_00457\]](#page-79-1) [\[SWS\\_PER\\_00458\]](#page-86-1) [\[SWS\\_PER\\_00460\]](#page-179-3) [\[SWS\\_PER\\_00461\]](#page-199-2) [\[SWS\\_PER\\_00462\]](#page-212-3) [\[SWS\\_PER\\_00507\]](#page-77-1) [\[SWS\\_PER\\_00508\]](#page-77-2) [\[SWS\\_PER\\_00509\]](#page-77-3) [\[SWS\\_PER\\_00510\]](#page-78-2) [\[SWS\\_PER\\_00511\]](#page-78-3) [\[SWS\\_PER\\_00512\]](#page-78-4) [\[SWS\\_PER\\_00513\]](#page-79-2) [\[SWS\\_PER\\_00514\]](#page-80-0) [\[SWS\\_PER\\_00515\]](#page-80-1) [\[SWS\\_PER\\_00516\]](#page-80-2) [\[SWS\\_PER\\_00517\]](#page-80-3) [\[SWS\\_PER\\_00518\]](#page-80-4) [\[SWS\\_PER\\_00519\]](#page-81-1) [\[SWS\\_PER\\_00520\]](#page-81-2) [\[SWS\\_PER\\_00521\]](#page-81-3) [\[SWS\\_PER\\_00522\]](#page-81-4) [\[SWS\\_PER\\_00523\]](#page-81-5)

5

[\[SWS\\_PER\\_00566\]](#page-74-5)

4

<span id="page-27-0"></span>**[RS\_PER\_00003]** Key-Value Storage [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1)

<span id="page-27-1"></span>**[RS\_PER\_00004]** File Storage [\[SWS\\_PER\\_00107\]](#page-211-2) [\[SWS\\_PER\\_00110\]](#page-181-1)

5

28 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

[\[SWS\\_PER\\_00524\]](#page-81-0) [\[SWS\\_PER\\_00525\]](#page-82-0) [\[SWS\\_PER\\_00526\]](#page-82-1) [\[SWS\\_PER\\_00527\]](#page-82-2) [\[SWS\\_PER\\_00528\]](#page-82-3) [\[SWS\\_PER\\_00529\]](#page-83-0) [\[SWS\\_PER\\_00530\]](#page-83-1) [\[SWS\\_PER\\_00531\]](#page-83-2) [\[SWS\\_PER\\_00532\]](#page-84-0) [\[SWS\\_PER\\_00533\]](#page-84-1) [\[SWS\\_PER\\_00557\]](#page-83-3) [\[SWS\\_PER\\_00568\]](#page-134-3)

[\[SWS\\_PER\\_00464\]](#page-42-2) [\[SWS\\_PER\\_00465\]](#page-43-1) [\[SWS\\_PER\\_00559\]](#page-59-1) [\[SWS\\_PER\\_00562\]](#page-63-1)

[\[SWS\\_PER\\_00318\]](#page-50-1) [\[SWS\\_PER\\_00319\]](#page-51-0) [\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00439\]](#page-51-1) [\[SWS\\_PER\\_00447\]](#page-51-2) [\[SWS\\_PER\\_00448\]](#page-52-0) [\[SWS\\_PER\\_00480\]](#page-47-0) [\[SWS\\_PER\\_00481\]](#page-48-0) [\[SWS\\_PER\\_00482\]](#page-48-1) [\[SWS\\_PER\\_00483\]](#page-48-2) [\[SWS\\_PER\\_00484\]](#page-48-3) [\[SWS\\_PER\\_00485\]](#page-49-0) [\[SWS\\_PER\\_00486\]](#page-49-1) [\[SWS\\_PER\\_00487\]](#page-49-2) [\[SWS\\_PER\\_00488\]](#page-49-3) [\[SWS\\_PER\\_00489\]](#page-50-2) [\[SWS\\_PER\\_00490\]](#page-50-3) [\[SWS\\_PER\\_00555\]](#page-51-3) [\[SWS\\_PER\\_00558\]](#page-59-2) [\[SWS\\_PER\\_00560\]](#page-63-3) [\[SWS\\_PER\\_00561\]](#page-63-4)

[\[SWS\\_PER\\_00319\]](#page-51-0) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00439\]](#page-51-1) [\[SWS\\_PER\\_00447\]](#page-51-2) [\[SWS\\_PER\\_00448\]](#page-52-0) [\[SWS\\_PER\\_00452\]](#page-46-2) [\[SWS\\_PER\\_00453\]](#page-46-3) [\[SWS\\_PER\\_00454\]](#page-46-4) [\[SWS\\_PER\\_00455\]](#page-47-1) [\[SWS\\_PER\\_00456\]](#page-57-0) [\[SWS\\_PER\\_00477\]](#page-58-1) [\[SWS\\_PER\\_00478\]](#page-58-2) [\[SWS\\_PER\\_00479\]](#page-58-3) [\[SWS\\_PER\\_00555\]](#page-51-3) [\[SWS\\_PER\\_00556\]](#page-57-1) [\[SWS\\_PER\\_00572\]](#page-57-2)

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0) [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00252\]](#page-59-3) [\[SWS\\_PER\\_00253\]](#page-60-1) [\[SWS\\_PER\\_00254\]](#page-60-2) [\[SWS\\_PER\\_00265\]](#page-61-1) [\[SWS\\_PER\\_00266\]](#page-61-2) [\[SWS\\_PER\\_00267\]](#page-61-3) [\[SWS\\_PER\\_00275\]](#page-64-0) [\[SWS\\_PER\\_00277\]](#page-65-1) [\[SWS\\_PER\\_00281\]](#page-66-0) [\[SWS\\_PER\\_00283\]](#page-67-2) [\[SWS\\_PER\\_00304\]](#page-75-3) [\[SWS\\_PER\\_00317\]](#page-45-2) [\[SWS\\_PER\\_00318\]](#page-50-1) [\[SWS\\_PER\\_00319\]](#page-51-0) [\[SWS\\_PER\\_00321\]](#page-69-1) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00379\]](#page-56-1) [\[SWS\\_PER\\_00380\]](#page-57-3) [\[SWS\\_PER\\_00382\]](#page-58-5) [\[SWS\\_PER\\_00383\]](#page-59-4) [\[SWS\\_PER\\_00384\]](#page-60-3) [\[SWS\\_PER\\_00385\]](#page-60-4) [\[SWS\\_PER\\_00386\]](#page-61-4) [\[SWS\\_PER\\_00387\]](#page-62-0) [\[SWS\\_PER\\_00388\]](#page-63-5) [\[SWS\\_PER\\_00389\]](#page-64-1) [\[SWS\\_PER\\_00390\]](#page-64-2) [\[SWS\\_PER\\_00391\]](#page-64-3)

5

[\[SWS\\_PER\\_00570\]](#page-86-2)

[\[SWS\\_PER\\_00563\]](#page-63-2)

[\[SWS\\_PER\\_00573\]](#page-58-4)

4

<span id="page-28-0"></span>**[RS\_PER\_00005]** Encryption and Decryption [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0)

<span id="page-28-2"></span>**[RS\_PER\_00008]** Detection of Data Corruption [\[SWS\\_PER\\_00221\]](#page-45-1) [\[SWS\\_PER\\_00317\]](#page-45-2)

<span id="page-28-3"></span>**[RS\_PER\_00009]** Recovery of Corrupted Data [\[SWS\\_PER\\_00317\]](#page-45-2) [\[SWS\\_PER\\_00318\]](#page-50-1)

5

29 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-28-1"></span>**[RS\_PER\_00010]** Configurable Layout of Persistent Data

4

[\[SWS\\_PER\\_00392\]](#page-65-2) [\[SWS\\_PER\\_00393\]](#page-66-1) [\[SWS\\_PER\\_00394\]](#page-66-2) [\[SWS\\_PER\\_00395\]](#page-66-3) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00439\]](#page-51-1) [\[SWS\\_PER\\_00447\]](#page-51-2) [\[SWS\\_PER\\_00448\]](#page-52-0) [\[SWS\\_PER\\_00449\]](#page-43-2) [\[SWS\\_PER\\_00450\]](#page-43-3) [\[SWS\\_PER\\_00451\]](#page-44-0) [\[SWS\\_PER\\_00456\]](#page-57-0) [\[SWS\\_PER\\_00463\]](#page-53-1) [\[SWS\\_PER\\_00464\]](#page-42-2) [\[SWS\\_PER\\_00465\]](#page-43-1) [\[SWS\\_PER\\_00466\]](#page-43-4) [\[SWS\\_PER\\_00467\]](#page-44-1) [\[SWS\\_PER\\_00468\]](#page-44-2) [\[SWS\\_PER\\_00469\]](#page-54-0) [\[SWS\\_PER\\_00470\]](#page-54-1) [\[SWS\\_PER\\_00471\]](#page-54-2) [\[SWS\\_PER\\_00477\]](#page-58-1) [\[SWS\\_PER\\_00478\]](#page-58-2) [\[SWS\\_PER\\_00479\]](#page-58-3) [\[SWS\\_PER\\_00555\]](#page-51-3) [\[SWS\\_PER\\_00556\]](#page-57-1) [\[SWS\\_PER\\_00558\]](#page-59-2) [\[SWS\\_PER\\_00559\]](#page-59-1) [\[SWS\\_PER\\_00560\]](#page-63-3) [\[SWS\\_PER\\_00561\]](#page-63-4) [\[SWS\\_PER\\_00562\]](#page-63-1) [\[SWS\\_PER\\_00563\]](#page-63-2) [\[SWS\\_PER\\_00572\]](#page-57-2) [\[SWS\\_PER\\_00573\]](#page-58-4) [\[SWS\\_PER\\_00580\]](#page-54-3) [\[SWS\\_PER\\_00581\]](#page-54-4)

[\[SWS\\_PER\\_00492\]](#page-70-0) [\[SWS\\_PER\\_00493\]](#page-85-3)

[\[SWS\\_PER\\_00253\]](#page-60-1) [\[SWS\\_PER\\_00254\]](#page-60-2) [\[SWS\\_PER\\_00265\]](#page-61-1) [\[SWS\\_PER\\_00266\]](#page-61-2) [\[SWS\\_PER\\_00267\]](#page-61-3) [\[SWS\\_PER\\_00379\]](#page-56-1) [\[SWS\\_PER\\_00380\]](#page-57-3) [\[SWS\\_PER\\_00382\]](#page-58-5) [\[SWS\\_PER\\_00383\]](#page-59-4) [\[SWS\\_PER\\_00384\]](#page-60-3) [\[SWS\\_PER\\_00385\]](#page-60-4) [\[SWS\\_PER\\_00456\]](#page-57-0) [\[SWS\\_PER\\_00463\]](#page-53-1) [\[SWS\\_PER\\_00469\]](#page-54-0) [\[SWS\\_PER\\_00470\]](#page-54-1) [\[SWS\\_PER\\_00471\]](#page-54-2) [\[SWS\\_PER\\_00477\]](#page-58-1) [\[SWS\\_PER\\_00478\]](#page-58-2) [\[SWS\\_PER\\_00479\]](#page-58-3) [\[SWS\\_PER\\_00556\]](#page-57-1) [\[SWS\\_PER\\_00558\]](#page-59-2) [\[SWS\\_PER\\_00559\]](#page-59-1) [\[SWS\\_PER\\_00572\]](#page-57-2) [\[SWS\\_PER\\_00573\]](#page-58-4)

[\[SWS\\_PER\\_00277\]](#page-65-1) [\[SWS\\_PER\\_00281\]](#page-66-0) [\[SWS\\_PER\\_00283\]](#page-67-2) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00379\]](#page-56-1) [\[SWS\\_PER\\_00380\]](#page-57-3) [\[SWS\\_PER\\_00386\]](#page-61-4) [\[SWS\\_PER\\_00387\]](#page-62-0) [\[SWS\\_PER\\_00388\]](#page-63-5) [\[SWS\\_PER\\_00389\]](#page-64-1) [\[SWS\\_PER\\_00390\]](#page-64-2) [\[SWS\\_PER\\_00391\]](#page-64-3) [\[SWS\\_PER\\_00392\]](#page-65-2) [\[SWS\\_PER\\_00393\]](#page-66-1) [\[SWS\\_PER\\_00394\]](#page-66-2) [\[SWS\\_PER\\_00395\]](#page-66-3) [\[SWS\\_PER\\_00463\]](#page-53-1) [\[SWS\\_PER\\_00469\]](#page-54-0) [\[SWS\\_PER\\_00470\]](#page-54-1) [\[SWS\\_PER\\_00471\]](#page-54-2) [\[SWS\\_PER\\_00560\]](#page-63-3) [\[SWS\\_PER\\_00561\]](#page-63-4) [\[SWS\\_PER\\_00562\]](#page-63-1) [\[SWS\\_PER\\_00563\]](#page-63-2) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1) [\[SWS\\_PER\\_00578\]](#page-121-2) [\[SWS\\_PER\\_00579\]](#page-62-1) [\[SWS\\_PER\\_00580\]](#page-54-3) [\[SWS\\_PER\\_00581\]](#page-54-4)

[\[SWS\\_PER\\_00463\]](#page-53-1) [\[SWS\\_PER\\_00469\]](#page-54-0) [\[SWS\\_PER\\_00470\]](#page-54-1) [\[SWS\\_PER\\_00471\]](#page-54-2)

[\[SWS\\_PER\\_00470\]](#page-54-1) [\[SWS\\_PER\\_00471\]](#page-54-2)

[\[SWS\\_PER\\_00567\]](#page-124-1)

4

<span id="page-29-4"></span>**[RS\_PER\_00011]** Storage Quota [\[SWS\\_PER\\_00321\]](#page-69-1) [\[SWS\\_PER\\_00491\]](#page-69-2)

<span id="page-29-0"></span>**[RS\_PER\_00012]** Installation [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00252\]](#page-59-3)

<span id="page-29-1"></span>**[RS\_PER\_00013]** Update [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00275\]](#page-64-0)

<span id="page-29-2"></span>**[RS\_PER\_00014]** Rollback [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00396\]](#page-67-3)

<span id="page-29-3"></span>**[RS\_PER\_00016]** Cleanup [\[SWS\\_PER\\_00446\]](#page-67-4) [\[SWS\\_PER\\_00463\]](#page-53-1)

5

30 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00424\]](#page-209-1)

[\[SWS\\_PER\\_00451\]](#page-44-0) [\[SWS\\_PER\\_00466\]](#page-43-4) [\[SWS\\_PER\\_00467\]](#page-44-1) [\[SWS\\_PER\\_00468\]](#page-44-2)

[\[SWS\\_PER\\_00554\]](#page-158-1)

[\[SWS\\_PER\\_00574\]](#page-87-3)

4

**Table 6.1: Requirements Tracing**

31 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-30-2"></span>**[RS\_PER\_00017]** Storage Size [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2)

<span id="page-30-1"></span>**[RS\_PER\_00018]** Initialization and Shutdown [\[SWS\\_PER\\_00408\]](#page-87-2) [\[SWS\\_PER\\_00409\]](#page-88-1)

<span id="page-30-0"></span>**[RS\_PER\_00019]** Authentication [\[SWS\\_PER\\_00449\]](#page-43-2) [\[SWS\\_PER\\_00450\]](#page-43-3)

<span id="page-31-0"></span>**7 Functional Specification**

directory of a file system).

[tions](#page-11-3).

<span id="page-31-1"></span>**7.1 The Architecture of Persistency**

The [Persistency](#page-11-2) offers two different mechanisms to access persistent memory: [Key-Value Storages](#page-11-7) offer access to a set of [keys](#page-11-17) with associated [values](#page-12-5) (similar to a database), while [File Storages](#page-11-6) offer access to a set of [files](#page-11-14) (similar to a

The typical usage of the [Persistency](#page-11-2) within an [Adaptive Application](#page-11-3) is depicted in [Figure](#page-31-2) [7.1.](#page-31-2) As shown there, an [Adaptive Application](#page-11-3) can use a combination of multiple [Key-Value Storages](#page-11-7) and multiple [File Storages](#page-11-6). Of course,

> «process» Adaptive Application

«subsystem,entity» Persistency

<span id="page-31-2"></span>**Figure 7.1: Typical usage of [Persistency](#page-11-2) within an [Adaptive Application](#page-11-3)**

[Persistency](#page-11-2) can also be used directly by other [Functional Clusters](#page-11-1) without involvement of the [Adaptive Application](#page-11-3). The library part of these [Functional](#page-11-1) [Clusters](#page-11-1) will use dedicated deployment information of [Persistency](#page-11-2), while [Dae](#page-11-5)[mons](#page-11-5) of [Functional Clusters](#page-11-1) can be modeled similarly to [Adaptive Applica-](#page-11-3)

32 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

«entity» File Storage D

«entity» File Storage C

+ File\_D1 + File\_D2 + File\_Dn

+ File\_C1 + File\_C2 + File\_Cn

the same applies to other [Functional Clusters](#page-11-1) using [Persistency](#page-11-2).

«entity» Key-Value Storage A + Key\_A1 = Value\_A1 + Key\_A2 = Value\_A2 + Key\_An = Value\_An

«entity» Key-Value Storage B + Key\_B1 = Value\_B1 + Key\_B2 = Value\_B2 + Key\_Bn = Value\_Bn

<span id="page-32-0"></span>**7.1.1 Persistency in the Manifest**

will be accessible as:

[read](#page-225-1), or

[cess](#page-225-0) is [readWrite](#page-225-2), or

on write only [Storages](#page-12-0).

[ployment](#page-229-1), and to the [Process](#page-239-0).

**Usage of base classes in the manifest**

The [Persistency](#page-11-2) usage of an [Adaptive Application](#page-11-3) is modeled in the [Exe](#page-11-15)[cution Manifest](#page-11-15) (furtheron simply referred to as the "[manifest](#page-11-15)") as part of the [AdaptiveApplicationSwComponentType](#page-220-1)s of an [Executable](#page-223-0). The model has two principal parts: The application design information, aggregated by the [Persis](#page-234-0)[tencyKeyValueStorageInterface](#page-234-0) and the [PersistencyFileStorageInter](#page-232-0)[face](#page-232-0), and the deployment information, aggregated by the [PersistencyKeyVal](#page-234-1)[ueStorage](#page-234-1) and the [PersistencyFileStorage](#page-232-1). The latter is also used when the

The API specification holds the classes [ara::per::KeyValueStorage](#page-154-1) and [ara::](#page-178-2) [per::FileStorage](#page-178-2) for access to a [Key-Value Storage](#page-11-7) or a [File Stor](#page-11-6)[age](#page-11-6), respectively. The global functions of these classes receive either the identifier (the fully qualified [shortName](#page-241-0) path) of an [RPortPrototype](#page-240-0) typed by a [PersistencyInterface](#page-232-2), or the [shortName](#page-241-0) path of a [FunctionalCluster-](#page-224-0)[InteractsWithPersistencyDeploymentMapping](#page-224-0). Both are then used as an ara::core::InstanceSpecifier input parameter (see [Section](#page-149-1) [8.2.1](#page-149-1) and [Sec](#page-168-1)[tion](#page-168-1) [8.3.1\)](#page-168-1). Depending on the [RPortPrototype](#page-240-0).[requiredComSpec](#page-220-2).[accessMode](#page-220-3) or on the value of [FunctionalClusterInteractsWithPersistencyDeploy](#page-224-0)[mentMapping](#page-224-0).[persistencyAccess](#page-225-0), the [Key-Value Storage](#page-11-7) or [File Storage](#page-11-6)

**Read Only** if the [PersistencyAccessEnum](#page-228-0) is [read](#page-228-1) or [FunctionalClusterIn](#page-224-0)[teractsWithPersistencyDeploymentMapping](#page-224-0).[persistencyAccess](#page-225-0) is

**Read/Write** if the [PersistencyAccessEnum](#page-228-0) is [readWrite](#page-228-2) or [FunctionalClus](#page-224-0)[terInteractsWithPersistencyDeploymentMapping](#page-224-0).[persistencyAc-](#page-225-0)

**Write Only** if the [PersistencyAccessEnum](#page-228-0) is [write](#page-228-3) or [FunctionalClusterIn](#page-224-0)[teractsWithPersistencyDeploymentMapping](#page-224-0).[persistencyAccess](#page-225-0) is [write](#page-225-3). Please note that currently read access is not technically constrained

In case of access to [Persistency](#page-11-2) from an [Adaptive Application](#page-11-3), the [mani](#page-11-15)[fest](#page-11-15) contains separate deployment data for each [Process](#page-239-0) that references the [Ex](#page-223-0)[ecutable](#page-223-0). The [Process](#page-239-0) is bound to the deployment data by specialization of the class [PersistencyPortPrototypeToDeploymentMapping](#page-235-0), which refers to the [RPortPrototype](#page-240-0) typed by a [PersistencyInterface](#page-232-2), to the [PersistencyDe-](#page-229-1)

For simplification reasons, the information that applies to both the [Key-Value Stor](#page-11-7)[ages](#page-11-7) and the [File Storages](#page-11-6) is collected in base classes in the [manifest](#page-11-15), namely in [PersistencyInterface](#page-232-2) for [PersistencyKeyValueStorageInterface](#page-234-0) and

33 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[Persistency](#page-11-2) is accessed directly by another [Functional Cluster](#page-11-1).

[PersistencyFileStorageInterface](#page-232-0), and in [PersistencyDeployment](#page-229-1) for

Likewise, the common information about [key-value pairs](#page-11-13) and [files](#page-11-14) is collected in [PersistencyInterfaceElement](#page-233-0) for [PersistencyDataElement](#page-228-4) and [Per](#page-231-0)[sistencyFileElement](#page-231-0), and in [PersistencyDeploymentElement](#page-229-2) for [Persis-](#page-233-1)

And the link between application design and deployment information, represented by [PersistencyPortPrototypeToDeploymentMapping](#page-235-0), is specialized as [Persis](#page-235-1)[tencyPortPrototypeToKeyValueStorageMapping](#page-235-1) and [PersistencyPort-](#page-235-2)

In case of access to [Persistency](#page-11-2) from the library part of a [Functional Clus](#page-11-1)[ter](#page-11-1), only the deployment data exists, without a mapping to an [RPortPrototype](#page-240-0). Instead, the [Functional Cluster](#page-11-1) (represented by a [NonOsModuleInstantia](#page-227-0)[tion](#page-227-0)) is linked to the [PersistencyDeployment](#page-229-1) with a [FunctionalClusterIn](#page-224-0)[teractsWithPersistencyDeploymentMapping](#page-224-0), which also refers to a [Process](#page-239-0).

Every [Key-Value Storage](#page-11-7) is either represented by an [RPortPrototype](#page-240-0) typed by a [PersistencyKeyValueStorageInterface](#page-234-0) in the application design for the respective [AdaptiveApplicationSwComponentType](#page-220-1), or by a [FunctionalClus](#page-224-0)[terInteractsWithPersistencyDeploymentMapping](#page-224-0), and in both cases by a [PersistencyKeyValueStorage](#page-234-1) containing deployment information. Every [Key-](#page-11-7) [-Value Storage](#page-11-7) can hold multiple [key-value pairs](#page-11-13). [Key-value pairs](#page-11-13) can be added and removed at run-time by the [Persistency user](#page-11-4) using the [Persis-](#page-11-2)

A [Key-Value Storage](#page-11-7) with predefined [key-value pairs](#page-11-13) can be deployed with default data during installation or update of an [Adaptive Application](#page-11-3). This operation is (indirectly) triggered by the Update and Configuration Management [\[7\]](#page-13-9) during installation or update using the deployment information and data provided by

The link between application design and deployment information of a [Key-](#page-11-7) [-Value Storage](#page-11-7) is represented by [PersistencyPortPrototypeToKeyVal](#page-235-1)[ueStorageMapping](#page-235-1), which refers to an [RPortPrototype](#page-240-0) typed by a [Persis](#page-234-0)[tencyKeyValueStorageInterface](#page-234-0), the corresponding [PersistencyKeyVal-](#page-234-1)

Every [File Storage](#page-11-6) is represented by an [RPortPrototype](#page-240-0) typed by a [Per](#page-232-0)[sistencyFileStorageInterface](#page-232-0) in the application design for the respective

34 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the [software package](#page-12-3) of the [Adaptive Application](#page-11-3). See [Section](#page-53-0) [7.2.5.](#page-53-0)

[PersistencyKeyValueStorage](#page-234-1) and [PersistencyFileStorage](#page-232-1).

[tencyKeyValuePair](#page-233-1) and [PersistencyFile](#page-231-1).

[PrototypeToFileStorageMapping](#page-235-2).

<span id="page-33-0"></span>**7.1.2 Key-Value Storages in the Manifest**

[tency](#page-11-2) API (see [Section](#page-161-0) [8.2.5.8](#page-161-0) and [Section](#page-162-0) [8.2.5.9\)](#page-162-0).

[ueStorage](#page-234-1), and a [Process](#page-239-0).

<span id="page-33-1"></span>**7.1.3 File Storages in the Manifest**

[AdaptiveApplicationSwComponentType](#page-220-1), or by a [FunctionalClusterInter](#page-224-0)[actsWithPersistencyDeploymentMapping](#page-224-0), and in both cases by a [Persis](#page-232-1)[tencyFileStorage](#page-232-1) containing deployment information. Every [File Storage](#page-11-6) can hold multiple [files](#page-11-14) as described in [\[8\]](#page-13-10). Similar to the [key-value pairs](#page-11-13) mentioned above, [files](#page-11-14) can be created and deleted at run-time by the [Persistency user](#page-11-4) using the [Persistency](#page-11-2) API (see [Section](#page-188-0) [8.3.11.11,](#page-188-0) [Section](#page-195-0) [8.3.11.13,](#page-195-0) and [Section](#page-182-0)

A [File Storage](#page-11-6) with predefined [files](#page-11-14) with initial content can be deployed during installation or update. This operation is also (indirectly) triggered by the Update and Configuration Management [\[7\]](#page-13-9). All needed deployment information and [files](#page-11-14) come with the [software package](#page-12-3) of the [Adaptive Application](#page-11-3). See [Section](#page-53-0)

The link between application design and deployment information of a [File Storage](#page-11-6) is represented by [PersistencyPortPrototypeToFileStorageMapping](#page-235-2), which refers to an [RPortPrototype](#page-240-0) typed by a [PersistencyFileStorageInterface](#page-232-0),

35 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the corresponding [PersistencyFileStorage](#page-232-1), and a [Process](#page-239-0).

[8.3.11.5\)](#page-182-0).

[7.2.5.](#page-53-0)

<span id="page-35-0"></span>**7.2 General Features of Persistency**

dAll specified classes within the [Persistency](#page-11-2) shall reside within the C++ namespace

Error handling in [Persistency](#page-11-2) is aligned with the guidelines described in [\[2\]](#page-13-4). To this end, the [Persistency](#page-11-2) has to implement a set of standard classes and APIs, which

d[Persistency](#page-11-2) shall use the error codes defined in [ara::per::PerErrc](#page-142-4) to report problems to the calling [Persistency user](#page-11-4) via ara::core::Result. Vendors of [Persistency](#page-11-2) may add their own errors to [ara::per::PerErrc](#page-142-4), using codes above

[ara::per::PerErrc](#page-142-4) belongs to the [ara::per::PerErrorDomain](#page-145-4), which can be

d[ara::per::GetPerDomain](#page-143-3) shall return the global [ara::per::PerErrorDomain](#page-145-4)

To create its own [Persistency](#page-11-2) error codes, the [Persistency user](#page-11-4) may use

d[ara::per::MakeErrorCode](#page-144-4) shall return an ara::core::ErrorCode when

36 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

used by a [Persistency user](#page-11-4) to classify returned errors.

called with an error code from [ara::per::PerErrc](#page-142-4).c

*Upstream requirements:* [RS\\_AP\\_00115](#page-19-1)

<span id="page-35-2"></span>**[SWS\_PER\_00002]**

<span id="page-35-1"></span>**7.2.1 Error Handling**

<span id="page-35-3"></span>**[SWS\_PER\_00472]**

<span id="page-35-4"></span>**[SWS\_PER\_00473]**

<span id="page-35-5"></span>**[SWS\_PER\_00474]**

255.c

object.c

are described in this section.

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

[ara::per::MakeErrorCode](#page-144-4).

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

ara::per.c

<span id="page-36-1"></span>**[SWS\_PER\_00353]**

<span id="page-36-2"></span>**[SWS\_PER\_00475]**

<span id="page-36-3"></span>**[SWS\_PER\_00476]**

<span id="page-36-5"></span>**[SWS\_PER\_00571]**

ara::core::Abort.c

<span id="page-36-4"></span>**[SWS\_PER\_00536]**

[ageFailure](#page-142-5).c

store the access.

"Per".c

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00149](#page-25-0)

<span id="page-36-0"></span>**7.2.1.1 Handling of General Errors**

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

ated with the passed ara::core::ErrorCode.c

d[ara::per::PerErrorDomain::Name](#page-147-4) shall return the NUL-terminated string

d[ara::per::PerErrorDomain::Message](#page-148-4) shall return the error message associ-

The whole [Persistency](#page-11-2) API has been designed to be exception-less. If a [Per](#page-11-4)[sistency user](#page-11-4) prefers to use exceptions, it may use [ara::per::PerErrorDo](#page-148-5)[main::ThrowAsException](#page-148-5), or simply ara::core::ErrorDomain::ThrowAs-

d[ara::per::PerErrorDomain::ThrowAsException](#page-148-5) shall throw an [ara::](#page-144-5)

dWhen [Persistency](#page-11-2) detects an inconsistency in the [manifest](#page-11-15) including invalid or non-existing URIs, it shall treat this situation as a violation as defined in [\[2\]](#page-13-4) and call

dWhen a function or method of [Persistency](#page-11-2) encounters a problem with the hardware or the underlaying operating system services during the access to a [storage](#page-12-0) or an [element](#page-11-11) of a [storage](#page-12-0), [Persistency](#page-11-2) shall return the error [kPhysicalStor-](#page-142-5)

When [kPhysicalStorageFailure](#page-142-5) occurs, the [Persistency user](#page-11-4) cannot access the affected [storage](#page-12-0) any more. Depending on the system, a reboot might re-

37 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Exception or ara::core::ErrorCode::ThrowAsException.

[per::PerException](#page-144-5) that is created from the passed error code.c

<span id="page-37-0"></span>**[SWS\_PER\_00537]**

[WriteAccess](#page-142-6).c

<span id="page-37-1"></span>**[SWS\_PER\_00538]**

[kStorageNotFound](#page-142-7).c

<span id="page-37-2"></span>**[SWS\_PER\_00539]**

<span id="page-37-3"></span>**[SWS\_PER\_00540]**

[Failed](#page-142-10).c

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

an incorrect configuration of the [storage](#page-12-0).

return the error [kIntegrityCorrupted](#page-142-8).c

[ara::per::FileStorage::ResetFile](#page-185-2).

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

[dationFailed](#page-142-9) as described in [\[SWS\\_PER\\_00221\]](#page-45-1).

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

dWhen a method of [Persistency](#page-11-2) would modify the underlying [storage](#page-12-0), but the [storage](#page-12-0) is configured as read-only, [Persistency](#page-11-2) shall return the error [kIllegal-](#page-142-6)

dWhen a function of [Persistency](#page-11-2) is called with an ara::core::InstanceSpecifier that is not available in the [manifest](#page-11-15), [Persistency](#page-11-2) shall return the error

The two previous errors ([kIllegalWriteAccess](#page-142-6) and [kStorageNotFound](#page-142-7)) occur when the configuration does not match the implemented access to a [storage](#page-12-0). A [Persistency user](#page-11-4) might be implemented to be aware of this possibility and react accordingly to the error by avoiding (write) accesses to the [storage](#page-12-0). If the [Persis](#page-11-4)[tency user](#page-11-4) depends on (write) access to the [storage](#page-12-0), these errors would hint at

dWhen a function or method of [Persistency](#page-11-2) detects a fundamental problem in the structure of the [storage](#page-12-0) that prevents accessing the [storage](#page-12-0), [Persistency](#page-11-2) shall

The [Persistency user](#page-11-4) can restore a corrupted [storage](#page-12-0) by calling [ara::per::](#page-150-2) [RecoverKeyValueStorage](#page-150-2), [ara::per::ResetKeyValueStorage](#page-152-0), [ara::](#page-169-2) [per::RecoverAllFiles](#page-169-2), or [ara::per::ResetAllFiles](#page-171-2). When the [kIn](#page-142-8)[tegrityCorrupted](#page-142-8) is reported for an [element](#page-11-11) of a [storage](#page-12-0), [integrity](#page-11-20) can be restored by calling [ara::per::KeyValueStorage::RecoverKey](#page-163-2), [ara::per::](#page-164-2) [KeyValueStorage::ResetKey](#page-164-2), [ara::per::FileStorage::RecoverFile](#page-184-2), or

When [Persistency](#page-11-2) detects insufficient or broken redundancy, it will report [kVali-](#page-142-9)

dWhen encryption or decryption of [persistent data](#page-11-19) fails within a function or method of [Persistency](#page-11-2), [Persistency](#page-11-2) shall return the error [kEncryption-](#page-142-10)

38 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-38-3"></span>**[SWS\_PER\_00564]**

[ticationFailed](#page-143-4).c

[redundancy](#page-12-1).

<span id="page-38-0"></span>**[SWS\_PER\_00541]**

<span id="page-38-1"></span>**[SWS\_PER\_00542]**

<span id="page-38-2"></span>**[SWS\_PER\_00543]**

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

shall return the error [kTooManyFiles](#page-143-5).c

[ara::per::ResetPersistency](#page-125-4).

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

shall return the error [kQuotaExceeded](#page-143-6).c

by using [ara::per::ReadAccessor::IsEof](#page-211-4).

dWhen the calculation or verification of the [MAC](#page-11-21) of [persistent data](#page-11-19) fails within a function or method of [Persistency](#page-11-2), [Persistency](#page-11-2) shall return the error [kAuthen-](#page-143-4)

The two previous errors can occur when the configured cryptographic keys or algorithms are not available at run time, or when the [storage](#page-12-0) or the [element](#page-11-11) of a [stor](#page-12-0)[age](#page-12-0) is corrupted. The latter case could be detected or even avoided by configuring

dWhen a method of [Persistency](#page-11-2) tries to read data from a [file](#page-11-14), but the position is

This error can typically be dealt with by the [Persistency user](#page-11-4), and can be avoided

dWhen a function or method of [Persistency](#page-11-2) would create a [file](#page-11-14), but the number of existing [files](#page-11-14) already equals the configured [PersistencyFileStorageIn](#page-232-0)[terface](#page-232-0).[maxNumberOfFiles](#page-232-3) of the corresponding [File Storage](#page-11-6), [Persistency](#page-11-2)

This error might occur when a new [file](#page-11-14) is opened for writing, or when a [File Stor](#page-11-6)[age](#page-11-6) is updated or when it is recovered after an error. A [Persistency user](#page-11-4) seeing this error might delete some [files](#page-11-14) to be able to create the new [file](#page-11-14) (or [files](#page-11-14)), or reset the [File Storage](#page-11-6) to the initial state using [ara::per::ResetAllFiles](#page-171-2) or

dWhen a function or method of [Persistency](#page-11-2) would increase the size of a [storage](#page-12-0) or an [element](#page-11-11) of a [storage](#page-12-0) such that the total storage size would exceed the configured [PersistencyDeployment](#page-229-1).[maximumAllowedSize](#page-229-3) of the [storage](#page-12-0), [Persistency](#page-11-2)

This error means that the [Persistency user](#page-11-4) tried to store data that exceeds the configured quota of a [storage](#page-12-0). The [Persistency user](#page-11-4) has to be able

39 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

already at the end, [Persistency](#page-11-2) shall return the error [kEof](#page-143-0).c

to deal with this situation, and either write less data to the affected [storage](#page-12-0) or remove outdated data from this [storage](#page-12-0), or reset the affected [element](#page-11-11)/[stor](#page-12-0)[age](#page-12-0) with a call to [ara::per::ResetKeyValueStorage](#page-152-0), [ara::per::ResetAll-](#page-171-2)[Files](#page-171-2), [ara::per::KeyValueStorage::ResetKey](#page-164-2), [ara::per::FileStor-](#page-185-2)

dWhen a function or method of [Persistency](#page-11-2) cannot increase the size of a [storage](#page-12-0) because the [physical storage](#page-12-6) is not sufficient (e.g. file system quoata exceeded

This error means that some other [storage](#page-12-0) or even a completely independent process occupies so much [physical storage](#page-12-6) that [Persistency](#page-11-2) cannot store additional data. This can only happen if [PersistencyDeployment](#page-229-1).[maximumAl](#page-229-3)[lowedSize](#page-229-3) is configured to a higher value than [PersistencyDeployment](#page-229-1).[min](#page-229-0)[imumSustainedSize](#page-229-0). The [Persistency user](#page-11-4) has to be able to deal with this situation, and either write less data to the affected [storage](#page-12-0) or remove outdated data from this or another [storage](#page-12-0), or reset this or another [element](#page-11-11)/[stor](#page-12-0)[age](#page-12-0) with a call to [ara::per::ResetKeyValueStorage](#page-152-0), [ara::per::ResetAll-](#page-171-2)[Files](#page-171-2), [ara::per::KeyValueStorage::ResetKey](#page-164-2), [ara::per::FileStor-](#page-185-2)

40 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

or partition full), [Persistency](#page-11-2) shall return the error [kOutOfStorageSpace](#page-142-0).c

[age::ResetFile](#page-185-2), or even [ara::per::ResetPersistency](#page-125-4).

[age::ResetFile](#page-185-2), or even [ara::per::ResetPersistency](#page-125-4).

<span id="page-39-0"></span>**[SWS\_PER\_00544]**

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

<span id="page-40-0"></span>**7.2.2 Parallel Access to Persistent Data**

nication Management (e.g. using ara::com).

d[Persistent data](#page-11-19) shall always be local to one [Process](#page-239-0).c

provide [Service Interfaces](#page-12-2) for communication.

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

<span id="page-40-2"></span>**[SWS\_PER\_00309]**

[Storage](#page-11-6) is not opened.

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

turn the error [kResourceBusy](#page-142-11).c

[ara::per::ResetAllFiles](#page-171-2).

<span id="page-40-1"></span>**[SWS\_PER\_00545]**

According to [\[9\]](#page-13-11), the [persistent data](#page-11-19) is local to one [Process](#page-239-0). Therefore, [Per](#page-11-2)[sistency](#page-11-2) will never share [persistent data](#page-11-19) between two (or more) [Process](#page-239-0)es, even of the same [Executable](#page-223-0). The background of this decision is that [Persis](#page-11-2)[tency](#page-11-2) should not provide an additional communication path for [Adaptive Appli](#page-11-3)[cations](#page-11-3) besides the mechanisms provided by the [Functional Cluster](#page-11-1) Commu-

If [persistent data](#page-11-19) needs to be accessed by multiple [Process](#page-239-0)es (of the same or different [Adaptive Applications](#page-11-3)), it is the duty of the application designer to

[Persistency](#page-11-2) is, on the other hand, prepared to handle concurrent access from multiple threads of the same [Adaptive Application](#page-11-3), running in the context of the same [Process](#page-239-0). To create shared access to a [Key-Value Storage](#page-11-7) or [File Stor](#page-11-6)[age](#page-11-6), either the [ara::per::SharedHandle](#page-131-4) returned by [ara::per::OpenKeyVal](#page-149-3)[ueStorage](#page-149-3) and [ara::per::OpenFileStorage](#page-168-3) can be passed on (i.e. copied) to another thread, or [ara::per::OpenKeyValueStorage](#page-149-3) and [ara::per::Open-](#page-168-3)[FileStorage](#page-168-3) can be called in independent threads for the same [Key-Value Stor](#page-11-7)[age](#page-11-7) or [File Storage](#page-11-6), respectively. All operations of the [Key-Value Storage](#page-11-7) and [File Storage](#page-11-6) support concurrent access from multiple threads, though operations like [ara::per::RecoverKeyValueStorage](#page-150-2) and [ara::per::ResetKey-](#page-152-0)[ValueStorage](#page-152-0) or [ara::per::RecoverAllFiles](#page-169-2) and [ara::per::ResetAll-](#page-171-2)[Files](#page-171-2) will only succeed when the corresponding [Key-Value Storage](#page-11-7) or [File](#page-11-6)

dWhen a function of [Persistency](#page-11-2) that modifies a [storage](#page-12-0) is called while another function that modifies the same [storage](#page-12-0) is being executed, [Persistency](#page-11-2) shall re-

This restriction also applies to global functions like [ara::per::UpdatePersis](#page-123-2)[tency](#page-123-2), which will only succeed if no [storage](#page-12-0) is open, and no other thread is currently modifying a [storage](#page-12-0) with functions like [ara::per::RecoverKeyValueStorage](#page-150-2) or

Access to single [key-value pairs](#page-11-13) of a [Key-Value Storage](#page-11-7) is possi[b](#page-159-2)le from multiple threads at the same time, because the operation of

41 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[ara::per::KeyValueStorage::GetValue](#page-159-2) and [ara::per::KeyValueStor](#page-161-2)[age::SetValue](#page-161-2) are atomic, as are those of [ara::per::KeyValueStorage::Re](#page-162-2)[moveKey](#page-162-2), [ara::per::KeyValueStorage::RemoveAllKeys](#page-165-2), [ara::per::Key-](#page-166-0)[ValueStorage::SyncToStorage](#page-166-0), and [ara::per::KeyValueStorage::Dis-](#page-167-2)

Access to single [files](#page-11-14) of a [File Storage](#page-11-6) cannot be shared between multiple threads, because it would be impossible to synchronize read and write accesses and the corresponding change of the seek position in a [file](#page-11-14). Accordingly, the [ara::](#page-137-4) [per::UniqueHandle](#page-137-4) returned by the [OpenFile\\*](#page-188-2) APIs can only be moved to another thread, and trying to open an already opened [file](#page-11-14) will fail. Likewise, operations like [ara::per::FileStorage::DeleteFile](#page-182-2), [ara::per::FileStorage::Re](#page-184-2)[coverFile](#page-184-2), and [ara::per::FileStorage::ResetFile](#page-185-2) will also not be possible

dWhen a method of [ara::per::FileStorage](#page-178-2) that opens or modifies a [file](#page-11-14) is called while the same [file](#page-11-14) is currently open or being modified by another method,

[Files](#page-11-14) are implicitly closed when their [ara::per::UniqueHandle](#page-137-4) goes out of

dWhen a [File Storage](#page-11-6) is closed, because all related [ara::per::SharedHan-](#page-131-4)

Accessing a [ara::per::UniqueHandle](#page-137-4) of a [file](#page-11-14) of a closed [File Storage](#page-11-6) will

42 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[cardPendingChanges](#page-167-2).

on open [files](#page-11-14).

<span id="page-41-0"></span>**[SWS\_PER\_00546]**

<span id="page-41-1"></span>**[SWS\_PER\_00425]**

result in undefined behavior.

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

[Persistency](#page-11-2) shall return the error [kResourceBusy](#page-142-11).c

scope, or when the [File Storage](#page-11-6) to which they belong is closed.

[dle](#page-131-4)s go out of scope, any [files](#page-11-14) which are still open are also closed.c

<span id="page-42-0"></span>**7.2.3 Security Concepts**

[user](#page-11-4) is not aware of this fact.

mechanisms (like secure boot).

(like AES GCM) can be used.

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010](#page-28-1)

<span id="page-42-1"></span>**[SWS\_PER\_00210]**

tent memory.c

tent memory.c

<span id="page-42-2"></span>**[SWS\_PER\_00464]**

can be detected.

The [Persistency](#page-11-2) supports protection of the authenticity and confidentiality of data stored in a [Key-Value Storage](#page-11-7) or [File Storage](#page-11-6). Which kind of protection is applied and the used algorithms are decided at deployment time. The [Persistency](#page-11-4)

If confidentiality of data shall be protected, a [storage](#page-12-0) or an [element](#page-11-11) of a [storage](#page-12-0) are encrypted after the creation of the [storage](#page-12-0) and when the [storage](#page-12-0) is saved, and are decrypted when a [storage](#page-12-0) is opened. Therefore, only encrypted data is stored persistently. In case of a read-only [storage](#page-12-0), encryption is done only once during

If authenticity of data shall be protected, a message authentication code ([MAC](#page-11-21)) is generated after the creation of a [storage](#page-12-0) and when the [storage](#page-12-0) is saved, and verified when the [storage](#page-12-0) is opened. Therefore, unauthorized modifications to the [storage](#page-12-0)

In case of a read-only [storage](#page-12-0), it is also possible to protect the authenticity of the [storage](#page-12-0)(or an [element](#page-11-11) therein) by calculating a hash value of the data to be protected and comparing this calculated value to a hash value provided in the [manifest](#page-11-15). This assumes that the authenticity of the processed manifest is protected using other

If authenticity and confidentiality shall be protected, authenticated encryption schemes

dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0) exists in the [manifest](#page-11-15), and [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[keySlo](#page-230-1)[tUsage](#page-230-1) is set to [encryption](#page-223-1), the [Persistency](#page-11-2) shall encrypt all data related to the [storage](#page-12-0) using the algorithm specified by [PersistencyDeploymentTo-](#page-230-0)[CryptoKeySlotMapping](#page-230-0).[cryptoAlgorithmString](#page-230-2) before storing it to the persis-

dIf a [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3) exists in the [manifest](#page-11-15), and [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3)[.](#page-230-4) [keySlotUsage](#page-230-4) is set to [encryption](#page-223-1), the [Persistency](#page-11-2) shall encrypt the [ele](#page-11-11)[ment](#page-11-11) data using the algorithm specified by [PersistencyDeploymentElementTo-](#page-230-3)[CryptoKeySlotMapping](#page-230-3).[cryptoAlgorithmString](#page-230-5) before storing it to the persis-

43 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

installation, decryption is done every time the [storage](#page-12-0) is opened.

<span id="page-43-0"></span>**[SWS\_PER\_00211]**

<span id="page-43-1"></span>**[SWS\_PER\_00465]**

tent memory.c

<span id="page-43-2"></span>**[SWS\_PER\_00449]**

<span id="page-43-4"></span>**[SWS\_PER\_00466]**

<span id="page-43-3"></span>**[SWS\_PER\_00450]**

ory.c

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00019,](#page-30-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00019,](#page-30-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00019,](#page-30-0) [RS\\_PER\\_00010](#page-28-1)

[toAlgorithmString](#page-230-2) when storing it to the persistent memory.c

dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0) exists in the [manifest](#page-11-15), and [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[keySlo](#page-230-1)[tUsage](#page-230-1) is set to [encryption](#page-223-1), the [Persistency](#page-11-2) shall decrypt all data related to the [storage](#page-12-0) using the algorithm specified by [PersistencyDeploymentToCrypto-](#page-230-0)[KeySlotMapping](#page-230-0).[cryptoAlgorithmString](#page-230-2) after reading it from persistent mem-

dIf a [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3) exists in the [manifest](#page-11-15), and [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3)[.](#page-230-4) [keySlotUsage](#page-230-4) is set to [encryption](#page-223-1), the [Persistency](#page-11-2) shall decrypt the [ele](#page-11-11)[ment](#page-11-11) data using the algorithm specified by [PersistencyDeploymentElementTo-](#page-230-3)[CryptoKeySlotMapping](#page-230-3).[cryptoAlgorithmString](#page-230-5) after reading it from persis-

dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0) exists in the [manifest](#page-11-15), and [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[keySlo](#page-230-1)[tUsage](#page-230-1) is set to [verification](#page-223-2), the [Persistency](#page-11-2) shall create and store a message authentication code ([MAC](#page-11-21)) for all data related to the [storage](#page-12-0) using the algorithm specified by [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[cryp-](#page-230-2)

dIf a [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3) exists in the [manifest](#page-11-15), and [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3)[.](#page-230-4) [keySlotUsage](#page-230-4) is set to [verification](#page-223-2), the [Persistency](#page-11-2) shall create and store a message authentication code ([MAC](#page-11-21)) for the [element](#page-11-11) data using the algorithm specified by [PersistencyDeploymentElementToCryptoKeySlot-](#page-230-3)[Mapping](#page-230-3).[cryptoAlgorithmString](#page-230-5) when storing it to the persistent memory.c

dIf a [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0) exists in the [manifest](#page-11-15), and [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[keySlo](#page-230-1)[tUsage](#page-230-1) is set to [verification](#page-223-2), the [Persistency](#page-11-2) shall verify the [MAC](#page-11-21) of all data

44 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

related to the [storage](#page-12-0) using the algorithm specified by [PersistencyDeployment-](#page-230-0)[ToCryptoKeySlotMapping](#page-230-0).[cryptoAlgorithmString](#page-230-2) after reading it from per-

dIf a [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3) exists in the [manifest](#page-11-15), and [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3)[.](#page-230-4) [keySlotUsage](#page-230-4) is set to [verification](#page-223-2), the [Persistency](#page-11-2) shall verify the [MAC](#page-11-21) of the [element](#page-11-11) data using the algorithm specified by [PersistencyDeployment-](#page-230-3)[ElementToCryptoKeySlotMapping](#page-230-3).[cryptoAlgorithmString](#page-230-5) after reading it

dIf [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[verificationHash](#page-230-6) is available, the [Persistency](#page-11-2) shall calculate a hash value over all data related to the [storage](#page-12-0) using the hash algorithm specified by [PersistencyDeploymentTo-](#page-230-0)[CryptoKeySlotMapping](#page-230-0).[cryptoAlgorithmString](#page-230-2) and verify that the calculated hash value matches [PersistencyDeploymentToCryptoKeySlotMapping](#page-230-0).[ver-](#page-230-6)

dIf [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3).[verifica](#page-230-7)[tionHash](#page-230-7) is available, the [Persistency](#page-11-2) shall calculate a hash value over the [element](#page-11-11) data using the hash algorithm specified by [PersistencyDeployment-](#page-230-3)[ElementToCryptoKeySlotMapping](#page-230-3).[cryptoAlgorithmString](#page-230-5) and verify that the calculated hash value matches [PersistencyDeploymentElementToCrypto-](#page-230-3)

The [Persistency](#page-11-2) will use the services of the Cryptography [\[10\]](#page-13-12) for all crypto-

45 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

sistent memory.c

<span id="page-44-1"></span>**[SWS\_PER\_00467]**

from persistent memory.c

<span id="page-44-0"></span>**[SWS\_PER\_00451]**

[ificationHash](#page-230-6).c

<span id="page-44-2"></span>**[SWS\_PER\_00468]**

graphic operations.

*Upstream requirements:* [RS\\_PER\\_00019,](#page-30-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00019,](#page-30-0) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00019,](#page-30-0) [RS\\_PER\\_00010](#page-28-1)

[KeySlotMapping](#page-230-3).[verificationHash](#page-230-7).c

<span id="page-45-0"></span>**7.2.4 Redundancy Concepts**

<span id="page-45-2"></span>**[SWS\_PER\_00317]**

[\[SWS\\_PER\\_00447\]](#page-51-2).

<span id="page-45-1"></span>**[SWS\_PER\_00221]**

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

report [kValidationFailed](#page-142-9).c

[Handling](#page-229-4) is configured.c

The [Persistency](#page-11-2) shall take care of the integrity of the stored data, both for safety purposes and to prevent data loss. This can be achieved by calculating CRCs or hash values of the stored data, and by creating redundant copies. All these measures effectively create some [redundancy](#page-12-1) for the stored data. The concrete measures to be taken are configurable: The application designer can use [PersistencyInterface](#page-232-2)[.](#page-232-4) [redundancy](#page-232-4) to request [redundancy](#page-12-1) (by setting it to [redundant](#page-236-0) or [redundant-](#page-236-1)[PerElement](#page-236-1)), or use [PersistencyInterface](#page-232-2).[redundancyHandling](#page-233-2) to preselect the actual measures to be taken. During deployment, the integrator can define the actual measures taken to ensure data integrity using [PersistencyDeployment](#page-229-1).[re](#page-229-4)[dundancyHandling](#page-229-4). If [PersistencyInterface](#page-232-2).[redundancyHandling](#page-233-2) is configured, the integrator shall use it as a guidance, but may also choose other, more

dThe [Persistency](#page-11-2) shall store redundant information for every [storage](#page-12-0) represented by a [PersistencyDeployment](#page-229-1) where [PersistencyDeployment](#page-229-1).[redundancy-](#page-229-4)

The actual handling of the [redundancy](#page-12-1) configured during deployment is described in the following sections, see also [\[SWS\\_PER\\_00318\]](#page-50-1), [\[SWS\\_PER\\_00319\]](#page-51-0), and

d[Persistency](#page-11-2) shall check the redundant data when accessing stored data. When the stored data is corrupted, [Persistency](#page-11-2) shall try to restore it using the available [redundancy](#page-12-1). If [Persistency](#page-11-2) is not able to recover using the [redundancy](#page-12-1), it shall

Depending on the actual implementation, [Persistency](#page-11-2) might access the stored data at different times, e.g. when ara::core::Initialize is called, when a [Key-](#page-11-7) [-Value Storage](#page-11-7) is opened, or when a [file](#page-11-14) is accessed. The question whether the [redundancy](#page-12-1) is sufficient for recovery is also implementation specific and can only

When the recovery failed, the [Persistency user](#page-11-4) can choose to use [ara::per::](#page-150-2) [RecoverKeyValueStorage](#page-150-2), [ara::per::KeyValueStorage::RecoverKey](#page-163-2), [ara::per::RecoverAllFiles](#page-169-2), or [ara::per::FileStorage::RecoverFile](#page-184-2) to recover as much as possible and set the corresponding [Key-Value Storage](#page-11-7) or

46 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

be safely assumed for [PersistencyRedundancyMOutOfN](#page-238-0).

[File Storage](#page-11-6) again into a consistent state.

appropriate measures based on superior knowledge of the final system.

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

<span id="page-46-2"></span>**[SWS\_PER\_00452]**

<span id="page-46-0"></span>**[SWS\_PER\_00547]**

<span id="page-46-3"></span>**[SWS\_PER\_00453]**

<span id="page-46-4"></span>**[SWS\_PER\_00454]**

<span id="page-46-1"></span>**[SWS\_PER\_00548]**

*Upstream requirements:* [RS\\_PER\\_00009](#page-28-3)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_PER\\_00009](#page-28-3)

tain an outdated [value](#page-12-5) after the operation.c

*Upstream requirements:* [RS\\_PER\\_00009](#page-28-3)

outdated [files](#page-11-14) after the operation.c

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

directly with [kFileNotFound](#page-142-13).c

tain outdated [key-value pairs](#page-11-13) after the operation.c

dWhen [ara::per::RecoverKeyValueStorage](#page-150-2) is called, [Persistency](#page-11-2) shall restore the [Key-Value Storage](#page-11-7) to a consistent state, including [redundancy](#page-12-1). First, the infrastructure of the whole [Key-Value Storage](#page-11-7) shall be restored, then [Per](#page-11-2)[sistency](#page-11-2) shall try to recover all [key-value pairs](#page-11-13) available in the [Key-Value](#page-11-7) [Storage](#page-11-7) as described in [\[SWS\\_PER\\_00453\]](#page-46-3). Depending on available information, the whole [Key-Value Storage](#page-11-7) might be reset to the initial state as described in [\[SWS\\_PER\\_00456\]](#page-57-0), losing all updated [values](#page-12-5) of its [key-value pairs](#page-11-13), or may con-

dWhen [ara::per::KeyValueStorage::RecoverKey](#page-163-2) is called, [Persistency](#page-11-2) shall first check whether the [key-value pair](#page-11-13) is present in any instance of the [Key-](#page-11-7)

dWhen [ara::per::KeyValueStorage::RecoverKey](#page-163-2) is called for an existing [key-value pair](#page-11-13), [Persistency](#page-11-2) shall try to restore the given [key](#page-11-17) to a consistent state, including [redundancy](#page-12-1). Depending on available information, the [key](#page-11-17) might be removed, reset to the initial [value](#page-12-5) as described in [\[SWS\\_PER\\_00477\]](#page-58-1), or might con-

dWhen [ara::per::RecoverAllFiles](#page-169-2) is called, [Persistency](#page-11-2) shall restore the [File Storage](#page-11-6) to a consistent state, including [redundancy](#page-12-1). First, the infrastructure of the whole [File Storage](#page-11-6) shall be restored as described in [\[SWS\\_PER\\_00478\]](#page-58-2), then [Persistency](#page-11-2) shall try to recover all currently available [files](#page-11-14) as described in [\[SWS\\_PER\\_00455\]](#page-47-1). Depending on available information, the whole [File Storage](#page-11-6) might be reset to the initial state, losing all updated content of its [files](#page-11-14), or may contain

dWhen [ara::per::FileStorage::RecoverFile](#page-184-2) is called, [Persistency](#page-11-2) shall first check whether the [file](#page-11-14) is present in the [File Storage](#page-11-6), and otherwise return

47 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[-Value Storage](#page-11-7), and otherwise return directly with [kKeyNotFound](#page-142-12).c

<span id="page-47-1"></span>**[SWS\_PER\_00455]**

after the operation.c

the current [manifest](#page-11-15).

[eryReportCallback](#page-129-2).

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

lems in all [storages](#page-12-0) of this [Persistency user](#page-11-4).c

<span id="page-47-0"></span>**[SWS\_PER\_00480]**

configured).

*Upstream requirements:* [RS\\_PER\\_00009](#page-28-3)

dWhen [ara::per::FileStorage::RecoverFile](#page-184-2) is called for an existing [file](#page-11-14), [Persistency](#page-11-2) shall try to restore the given [file](#page-11-14) to a consistent state, including [re](#page-12-1)[dundancy](#page-12-1). Depending on available information, the [file](#page-11-14) might be removed, reset to the initial state as described in [\[SWS\\_PER\\_00479\]](#page-58-3), or might contain outdated content

Of course the [Persistency user](#page-11-4) has to validate the restored data in this case.

Or it can use [ara::per::ResetPersistency](#page-125-4) (see [\[SWS\\_PER\\_00556\]](#page-57-1)), [ara::per::ResetKeyValueStorage](#page-152-0) (see [\[SWS\\_PER\\_00456\]](#page-57-0)), [ara::per::](#page-164-2) [KeyValueStorage::ResetKey](#page-164-2) (see [\[SWS\\_PER\\_00477\]](#page-58-1)), [ara::per::Rese](#page-171-2)[tAllFiles](#page-171-2) (see [\[SWS\\_PER\\_00478\]](#page-58-2)), or [ara::per::FileStorage::ResetFile](#page-185-2) (see [\[SWS\\_PER\\_00479\]](#page-58-3)) to reset the corrupted item to the initial state according to

The [Adaptive Application](#page-11-3) may want to monitor its [storages](#page-12-0) for any problem detected by [redundancy](#page-12-1), even if [Persistency](#page-11-2) is able to recover by itself. This might be required to e.g. get an early indication of hardware problems or for safety critical [Adaptive Applications](#page-11-3). This monitoring is supported by [Persistency](#page-11-2), which will trigger a callback function of the [Adaptive Application](#page-11-3) in case of any problems with the [storages](#page-12-0). To activate this monitoring, the [Adaptive Appli](#page-11-3)[cation](#page-11-3) has to register that callback function using [ara::per::RegisterRecov-](#page-129-2)

dWhen [ara::per::RegisterRecoveryReportCallback](#page-129-2) is called, [Persis](#page-11-2)[tency](#page-11-2) shall register the provided function and enable reporting of [redundancy](#page-12-1) prob-

[Persistency](#page-11-2) may check [redundancy](#page-12-1) at different places, e.g. when ara::core:: Initialize is called, when a [storage](#page-12-0) is opened, or when [elements](#page-11-11) of the [stor](#page-12-0)[age](#page-12-0) are accessed. Whenever a problem is detected with [redundancy](#page-12-1), independently of the situation in which the problem appeared or whether the problem could be handled, [Persistency](#page-11-2) will inform the [Adaptive Application](#page-11-3) about these problems via the registered callback, stating [kKeyValueStorageRecovered](#page-128-3), [kKeyRecov](#page-128-4)[ered](#page-128-4), [kFileStorageRecovered](#page-129-3), or [kFileRecovered](#page-129-4) when recovery of a [Key-](#page-11-7) [-Value Storage](#page-11-7), a [File Storage](#page-11-6), a [key-value pair](#page-11-13), or a [file](#page-11-14) was possible, and [kKeyValueStorageRecoveryFailed](#page-128-5), [kKeyRecoveryFailed](#page-128-6), [kFileStor](#page-129-5)[ageRecoveryFailed](#page-129-5), or [kFileRecoveryFailed](#page-129-6) if not. The callback also reports the affected [storage](#page-12-0), the affected [elements](#page-11-11), and how many copies of these [ele](#page-11-11)[ments](#page-11-11) were affected (the latter only in case [PersistencyRedundancyMOutOfN](#page-238-0) is

48 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-48-0"></span>**[SWS\_PER\_00481]**

<span id="page-48-1"></span>**[SWS\_PER\_00482]**

portedInstances.c

<span id="page-48-2"></span>**[SWS\_PER\_00483]**

stances.c

<span id="page-48-3"></span>**[SWS\_PER\_00484]**

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

[Key-Value Storage](#page-11-7) in reportedInstances.c

dWhen a [Key-Value Storage](#page-11-7) is accessed, and a [redundancy](#page-12-1) problem affecting the whole [Key-Value Storage](#page-11-7) is detected that cannot be handled by [Per](#page-11-2)[sistency](#page-11-2) (i.e. [kValidationFailed](#page-142-9) is returned), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-11-7), recoveryReportKind set to [kKeyValueStorageRe](#page-128-5)[coveryFailed](#page-128-5), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the

dWhen a [Key-Value Storage](#page-11-7) is accessed, and a [redundancy](#page-12-1) problem affecting the whole [Key-Value Storage](#page-11-7) is detected that can be handled by [Persis](#page-11-2)[tency](#page-11-2) (i.e. the operation succeeds), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value](#page-11-7) [Storage](#page-11-7), recoveryReportKind set to [kKeyValueStorageRecovered](#page-128-3), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [Key-Value Storage](#page-11-7) in re-

dWhen a [File Storage](#page-11-6) is accessed, and a [redundancy](#page-12-1) problem affecting the whole [File Storage](#page-11-6) is detected that cannot be handled by [Persistency](#page-11-2) (i.e. [kValidationFailed](#page-142-9) is returned), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-11-6), recoveryReportKind set to [kFileStorageRecoveryFailed](#page-129-5), an empty ara:: core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [File Storage](#page-11-6) in reportedIn-

dWhen a [File Storage](#page-11-6) is accessed, and a [redundancy](#page-12-1) problem affecting the whole [File Storage](#page-11-6) is detected that can be handled by [Persistency](#page-11-2) (i.e. the operation succeeds), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-11-6), recoveryReportKind set to [kFileStorageRecovered](#page-129-3), an empty ara::core::Vector for reportedElements, and an ara::core::Vector with the indices of the affected

49 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

redundant instances of the [File Storage](#page-11-6) in reportedInstances.c

<span id="page-49-0"></span>**[SWS\_PER\_00485]**

stances.c

<span id="page-49-1"></span>**[SWS\_PER\_00486]**

<span id="page-49-2"></span>**[SWS\_PER\_00487]**

<span id="page-49-3"></span>**[SWS\_PER\_00488]**

in reportedInstances.c

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

dWhen a [Key-Value Storage](#page-11-7) or one of its [keys](#page-11-17) is accessed, and a [redundancy](#page-12-1) problem affecting a set of [keys](#page-11-17) is detected that cannot be handled by [Persistency](#page-11-2) (i.e. [kValidationFailed](#page-142-9) is returned), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value](#page-11-7) [Storage](#page-11-7), recoveryReportKind set to [kKeyRecoveryFailed](#page-128-6), an ara::core:: Vector with the affected [keys](#page-11-17) in reportedElements, and an ara::core::Vector with the indices of the affected redundant instances of the [keys](#page-11-17) in reportedIn-

dWhen a [Key-Value Storage](#page-11-7) or one of its [keys](#page-11-17) is accessed, and a [redundancy](#page-12-1) problem affecting a set of [keys](#page-11-17) is detected that can be handled by [Persistency](#page-11-2) (i.e. the operation succeeds), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [Key-Value Storage](#page-11-7), recoveryReportKind set to [kKeyRecovered](#page-128-4), an ara::core::Vector with the affected [keys](#page-11-17) in reportedElements, and an ara::core::Vector with the indices

dWhen a [redundancy](#page-12-1) problem of single [keys](#page-11-17) is reported according to [\[SWS\\_PER\\_00485\]](#page-49-0) or [\[SWS\\_PER\\_00486\]](#page-49-1), [Persistency](#page-11-2) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [key](#page-11-17) are affected, the [key](#page-11-17) may appear several times in reportedElements. As an optimization, if only one [key](#page-11-17) is affected, reportedElements may contain the affected [key](#page-11-17) as single entry, related to all entries of reportedInstances.c

dWhen a [File Storage](#page-11-6) or one of its [files](#page-11-14) is accessed, and a [redundancy](#page-12-1) problem affecting a set of [files](#page-11-14) is detected that cannot be handled by [Persis](#page-11-2)[tency](#page-11-2) (i.e. [kValidationFailed](#page-142-9) is returned), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-11-6), recoveryReportKind set to [kFileRecoveryFailed](#page-129-6), an ara:: core::Vector with the affected [files](#page-11-14) in reportedElements, and an ara:: core::Vector with the indices of the affected redundant instances of the [files](#page-11-14)

50 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

of the affected redundant instances of the [keys](#page-11-17) in reportedInstances.c

<span id="page-50-2"></span>**[SWS\_PER\_00489]**

<span id="page-50-3"></span>**[SWS\_PER\_00490]**

stances.c

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

*Upstream requirements:* [RS\\_PER\\_00008](#page-28-2)

<span id="page-50-0"></span>**7.2.4.1 Redundancy Types**

<span id="page-50-1"></span>**[SWS\_PER\_00318]**

when it is read back.c

dWhen a [File Storage](#page-11-6) or one of its [files](#page-11-14) is accessed, and a [redundancy](#page-12-1) problem affecting a set of [files](#page-11-14) is detected that can be handled by [Persistency](#page-11-2) (i.e. the operation succeeds), [Persistency](#page-11-2) shall call the registered callback with storage set to the ara::core::InstanceSpecifier of the [File Storage](#page-11-6), recoveryReportKind set to [kFileRecovered](#page-129-4), an ara::core::Vector with the affected [files](#page-11-14) in reportedElements, and an ara::core::Vector with the indices

dWhen a [redundancy](#page-12-1) problem of single [file](#page-11-14) is reported according to [\[SWS\\_PER\\_00488\]](#page-49-3) or [\[SWS\\_PER\\_00489\]](#page-50-2), [Persistency](#page-11-2) shall in general ensure that each entry in reportedElements matches an entry in reportedInstances at the same positions, the two ara::core::Vectors shall have the same size. If several instances of a [file](#page-11-14) are affected, the [file](#page-11-14) may appear several times in reportedElements. As an optimization, if only one [file](#page-11-14) is affected, reportedElements may contain the affected [file](#page-11-14) as single entry, related to all entries of reportedIn-

The type of [redundancy](#page-12-1) that is applied by the [Persistency](#page-11-2) is defined by the set of [PersistencyRedundancyHandling](#page-237-0) classes aggregated as [PersistencyDe](#page-229-1)[ployment](#page-229-1).[redundancyHandling](#page-229-4). The level to which [redundancy](#page-12-1) is applied is defined by the possible values of the [PersistencyRedundancyHandlingScopeEnum](#page-237-1), which are [persistencyRedundancyHandlingScopeStorage](#page-237-2) and [persisten](#page-237-3)[cyRedundancyHandlingScopeElement](#page-237-3) for a [Key-Value Storage](#page-11-7) and its [key-](#page-11-13)

dIn case a [PersistencyRedundancyHandling](#page-237-0) aggregated as [Persistency-](#page-229-1)[Deployment](#page-229-1).[redundancyHandling](#page-229-4) is derived as [PersistencyRedundancyCrc](#page-236-2), the [Persistency](#page-11-2) shall calculate a CRC value when persisting the [storage](#page-12-0) or an [element](#page-11-11) of the [storage](#page-12-0) (depending on [PersistencyDeployment](#page-229-1).[redundancy-](#page-229-4)[Handling](#page-229-4).[scope](#page-237-4)), and shall use this CRC to check the [storage](#page-12-0) or the [element](#page-11-11)

51 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[-value pairs](#page-11-13), or a [File Storage](#page-11-6) and its [files](#page-11-14), respectively.

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

of the affected redundant instances of the [files](#page-11-14) in reportedInstances.c

<span id="page-51-1"></span>**[SWS\_PER\_00439]**

<span id="page-51-0"></span>**[SWS\_PER\_00319]**

<span id="page-51-3"></span>**[SWS\_PER\_00555]**

copies.

cation.

<span id="page-51-2"></span>**[SWS\_PER\_00447]**

[ment](#page-11-11) when it is read back.c

c

the different locations as follows:

[m](#page-238-2).c

[sistencyRedundancyCrc](#page-236-2).[length](#page-236-4).c

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

for a single [storage](#page-12-0) is limited to this case by [constr\_10366].

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

d[Persistency](#page-11-2) shall calculate the CRC value using the algorithm defined by [Per](#page-236-2)[sistencyRedundancyCrc](#page-236-2).[algorithmFamily](#page-236-3) with the bit width defined by [Per-](#page-236-2)

dIn case a [PersistencyRedundancyHandling](#page-237-0) aggregated as [PersistencyDe](#page-229-1)[ployment](#page-229-1).[redundancyHandling](#page-229-4) is derived as [PersistencyRedundancyMOut-](#page-238-0)[OfN](#page-238-0), the [Persistency](#page-11-2) shall store N copies when persisting the [storage](#page-12-0) or an [element](#page-11-11) of the [storage](#page-12-0) (depending on [PersistencyDeployment](#page-229-1).[redundancy-](#page-229-4)[Handling](#page-229-4).[scope](#page-237-4)), and shall check that at least M of the N copies of the [storage](#page-12-0) or the [element](#page-11-11) are identical when it is read back. N is defined by [n](#page-238-1), and M is defined by

It is possible to configure more than one [PersistencyDeployment](#page-229-1).[deploymen](#page-229-5)[tUri](#page-229-5) for a [storage](#page-12-0) that uses [PersistencyRedundancyMOutOfN](#page-238-0). In this case, the copies will be distributed over the different locations. The existence of multiple URIs

dIn case multiple [PersistencyDeployment](#page-229-1).[deploymentUri](#page-229-5)s exist, and [Persis](#page-229-1)[tencyDeployment](#page-229-1).[redundancyHandling](#page-229-4).[scope](#page-237-4) is [persistencyRedundancy-](#page-237-2)[HandlingScopeStorage](#page-237-2), [Persistency](#page-11-2) shall store the copies of the [storage](#page-12-0) in

**2** The first location contains the main copy, the second location contains all other

**n** (== [PersistencyRedundancyMOutOfN](#page-238-0).[n](#page-238-1)) Each copy is placed in a separate lo-

dIn case a [PersistencyRedundancyHandling](#page-237-0) aggregated as [PersistencyDe](#page-229-1)[ployment](#page-229-1).[redundancyHandling](#page-229-4) is derived as [PersistencyRedundancyHash](#page-237-5), the [Persistency](#page-11-2) shall calculate a hash value when persisting the [storage](#page-12-0) or an [element](#page-11-11) of the [storage](#page-12-0) (depending on [PersistencyDeployment](#page-229-1).[redundancy-](#page-229-4)[Handling](#page-229-4).[scope](#page-237-4)), and shall use this hash value to check the [storage](#page-12-0) or the [ele-](#page-11-11)

52 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-52-0"></span>**[SWS\_PER\_00448]**

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010](#page-28-1)

calculated containing random data and passed to the hash algorithm.c

[tencyRedundancyHash](#page-237-5).[algorithmFamily](#page-236-3).

d[Persistency](#page-11-2) shall calculate the hash value using the algorithm defined by [Persis](#page-237-5)[tencyRedundancyHash](#page-237-5).[algorithmFamily](#page-236-3) with the bit width defined by [Persis](#page-237-5)[tencyRedundancyHash](#page-237-5).[length](#page-236-4). If [PersistencyRedundancyHash](#page-237-5).[initial](#page-237-6)[izationVectorLength](#page-237-6) is configured, an initialization vector of this length shall be

A possible approach to calculate the hash value and the random data would be to use the Cryptography [\[10\]](#page-13-12). The integration will have to take care that the configured [PersistencyRedundancyHash](#page-237-5).[length](#page-236-4) and [PersistencyRedundancy-](#page-237-5)[Hash](#page-237-5).[initializationVectorLength](#page-237-6) are supported by the configured [Persis-](#page-237-5)

53 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-53-0"></span>**7.2.5 Installation and Update of Persistent Data**

[tive Applications](#page-11-3) with the following phases:

• Update of already installed software

• Installation of new software

• Removal of installed software

sion information in a central location.

the required action.

<span id="page-53-1"></span>**[SWS\_PER\_00463]**

The Update and Configuration Management [\[7\]](#page-13-9) handles the life cycle of [Adap-](#page-11-3)

For all these phases, [persistent data](#page-11-19) needs to be handled alongside the [Adap](#page-11-3)[tive Application](#page-11-3). The [Adaptive Application](#page-11-3) may trigger this handling explicitly by calling [ara::per::UpdatePersistency](#page-123-2) during the verification phase that follows the installation or update, or rely on the [Persistency](#page-11-2) to do this implicitly when [persistent data](#page-11-19) is accessed ([ara::per::OpenKeyValueStorage](#page-149-3)[/](#page-168-3) [ara::per::OpenFileStorage](#page-168-3)). In both cases, the [Persistency](#page-11-2) will compare a previously stored [contract version](#page-11-10) and [deployment version](#page-11-12) against the [con](#page-11-10)[tract version](#page-11-10) and [deployment version](#page-11-12) of the current [manifest](#page-11-15), and perform

[Persistency](#page-11-2) stores information about already installed [storages](#page-12-0) together with ver-

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014,](#page-29-2)

d[Persistency](#page-11-2) shall store information about the installed [Key-Value Storages](#page-11-7) and [File Storages](#page-11-6) in the location denoted by [ProcessToMachineMapping](#page-240-1).[per](#page-240-2)[sistencyCentralStorageURI](#page-240-2) of the [ProcessToMachineMapping](#page-240-1) that refers to the [Process](#page-239-0) that is referenced by [PersistencyPortPrototypeToDeploy](#page-235-0)[mentMapping](#page-235-0)s. It shall also store the [contract version](#page-11-10) and [deployment ver-](#page-11-12)

The Update and Configuration Management can also deploy independent updates of configuration data, if [SoftwarePackage](#page-242-0).[actionType](#page-242-1) is set to [updateCon](#page-243-0)[figuration](#page-243-0). Such a configuration update can also include [Persistency](#page-11-2) [manifest](#page-11-15) data. To detect this situation, an [Adaptive Application](#page-11-3) can poll for updates of the

54 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

• Finalization of updated software after the update succeeded

• Roll-back of updated software after the update failed

[RS\\_PER\\_00016](#page-29-3)

manifest using [ara::per::CheckForManifestUpdate](#page-125-5).

[sion](#page-11-12) of the current [manifest](#page-11-15) in this location.c

<span id="page-54-3"></span>**[SWS\_PER\_00580] Check for Manifest Update**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

[ManifestUpdate](#page-125-5) shall return true, otherwise false.c

<span id="page-54-4"></span>**[SWS\_PER\_00581] Reload Persistency Manifest** *Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

[sistencyDeployment](#page-229-1) in the deployment data.c

[RS\\_PER\\_00016](#page-29-3)

[RS\\_PER\\_00016](#page-29-3)

[version](#page-11-12) was incremented.c

<span id="page-54-0"></span>**[SWS\_PER\_00469]**

<span id="page-54-1"></span>**[SWS\_PER\_00470]**

deployment data.c

<span id="page-54-2"></span>**[SWS\_PER\_00471]**

all storages, or simply close and re-open each storage individually.

dWhen [ara::per::CheckForManifestUpdate](#page-125-5) is called, [Persistency](#page-11-2) shall compare the [deployment version](#page-11-12) of the stored [manifest](#page-11-15) against the version that was read during initialization. If the stored version is higher, [ara::per::CheckFor-](#page-125-5)

When an update is reported, the [Adaptive Application](#page-11-3) can use [ara::per::](#page-126-2) [ReloadPersistencyManifest](#page-126-2) to initiate a re-read of the manifest data, and after that it may trigger an update using [ara::per::UpdatePersistency](#page-123-2) after closing

dWhen [ara::per::ReloadPersistencyManifest](#page-126-2) is called, [Persistency](#page-11-2) shall reload the [manifest](#page-11-15) data and flag all [storages](#page-12-0) for an update if the [deployment](#page-11-12)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014](#page-29-2)

dWhen [ara::per::UpdatePersistency](#page-123-2) is called, the [Persistency](#page-11-2) shall follow [\[SWS\\_PER\\_00382\]](#page-58-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-61-4) and [\[SWS\\_PER\\_00387\]](#page-62-0) (for update), or [\[SWS\\_PER\\_00396\]](#page-67-3) (for roll-back) for each [storage](#page-12-0) configured as [Per-](#page-229-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014,](#page-29-2)

dWhen a [Key-Value Storage](#page-11-7) is opened by the [Persistency user](#page-11-4) using [ara::](#page-149-3) [per::OpenKeyValueStorage](#page-149-3), the [Persistency](#page-11-2) shall follow [\[SWS\\_PER\\_00382\]](#page-58-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-61-4) and [\[SWS\\_PER\\_00387\]](#page-62-0) (for update), [\[SWS\\_PER\\_00446\]](#page-67-4) (for finalization), or [\[SWS\\_PER\\_00396\]](#page-67-3) (for roll-back) for this [Key-Value Storage](#page-11-7) configured as [PersistencyKeyValueStorage](#page-234-1) in the

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014,](#page-29-2)

dWhen a [File Storage](#page-11-6) is opened by the [Persistency user](#page-11-4) using [ara::per::](#page-168-3) [OpenFileStorage](#page-168-3), the [Persistency](#page-11-2) shall follow [\[SWS\\_PER\\_00382\]](#page-58-5) (for installation), [\[SWS\\_PER\\_00386\]](#page-61-4) and [\[SWS\\_PER\\_00387\]](#page-62-0) (for update), [\[SWS\\_PER\\_00446\]](#page-67-4)

55 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

(for finalization), or [\[SWS\\_PER\\_00396\]](#page-67-3) (for roll-back) for each [File Storage](#page-11-6) config-

d[Persistency](#page-11-2) shall extract the [contract version](#page-11-10) ([PersistencyInterface](#page-232-2)[.](#page-232-5) [contractVersion](#page-232-5) or [FunctionalClusterInteractsWithPersistencyDe](#page-224-0)[ploymentMapping](#page-224-0).[contractVersion](#page-225-4)) and the [deployment version](#page-11-12) ([Persis](#page-229-1)[tencyDeployment](#page-229-1).[version](#page-229-6)) from the [manifest](#page-11-15), and store them persistently in the location denoted by [ProcessToMachineMapping](#page-240-1).[persistencyCentral-](#page-240-2)

The [contract version](#page-11-10) is used by [Persistency](#page-11-2) to detect a change of the [Adap](#page-11-3)[tive Application](#page-11-3) (see [\[SWS\\_PER\\_00387\]](#page-62-0)), while the [deployment version](#page-11-12) is used to detect a change of the deployed [persistent data](#page-11-19) (see [\[SWS\\_PER\\_00386\]](#page-61-4)

<span id="page-55-1"></span>**[SWS\_PER\_CONSTR\_00001]** dWhen the [contract version](#page-11-10) ([PersistencyIn](#page-232-2)[terface](#page-232-2).[contractVersion](#page-232-5) or [FunctionalClusterInteractsWithPersis](#page-224-0)[tencyDeploymentMapping](#page-224-0).[contractVersion](#page-225-4)) is increased, the [deployment](#page-11-12)

The [deployment version](#page-11-12) and [contract version](#page-11-10) are [StrongRevisionLa](#page-243-1)[belString](#page-243-1)s. These strings consists of a MajorVersion, a MinorVersion, a PatchVersion, and additional labels for pre-release versions and build information. It is assumed that at least one of the first three will be incremented when the version is

<span id="page-55-2"></span>**[SWS\_PER\_CONSTR\_00002]** dWhen the [deployment version](#page-11-12) ([Persistency-](#page-229-1)[Deployment](#page-229-1).[version](#page-229-6)) or [contract version](#page-11-10) ([PersistencyInterface](#page-232-2).[con](#page-232-5)[tractVersion](#page-232-5) or [FunctionalClusterInteractsWithPersistencyDeploy](#page-224-0)[mentMapping](#page-224-0).[contractVersion](#page-225-4)) is increased, the MajorVersion, MinorVer-

After installation of the [Adaptive Application](#page-11-3), the [Persistency](#page-11-2) will install predefined [persistent data](#page-11-19) from the [manifest](#page-11-15). There are different possibilities how

• [Persistent data](#page-11-19) can be defined by an application designer within [PersistencyKeyValueStorageInterface](#page-234-0) or [PersistencyFileStor-](#page-232-0)

56 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[version](#page-11-12) ([PersistencyDeployment](#page-229-1).[version](#page-229-6)) needs to be increased, too.c

changed, while the additional labels might be arbitrary.

sion, or PatchVersion have to be incremented.c

this [persistent data](#page-11-19) can be defined in the [manifest](#page-11-15):

ured as [PersistencyFileStorage](#page-232-1) in the deployment data.c

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013,](#page-29-1) [RS\\_PER\\_00014](#page-29-2)

<span id="page-55-0"></span>**[SWS\_PER\_00378]**

[StorageURI](#page-240-2).c

and [\[SWS\\_PER\\_00396\]](#page-67-3)).

[ageInterface](#page-232-0).

• [Persistent data](#page-11-19) that was defined by an application designer can be changed and fine-tuned by an integrator within [PersistencyKeyValueStorage](#page-234-1) or

• [Persistent data](#page-11-19) can be directly defined by an integrator within [Persisten-](#page-234-1)

d[Elements](#page-11-11) defined in the deployment data ([PersistencyDeploymentElement](#page-229-2)) shall always be preferred over the [elements](#page-11-11) defined in the application design ([Per](#page-233-0)[sistencyInterfaceElement](#page-233-0)). The latter shall only be used if the former does not

After an update of the [Adaptive Application](#page-11-3) or the [manifest](#page-11-15), the [Persis](#page-11-2)[tency](#page-11-2) will create a backup of the [persistent data](#page-11-19), and then update the existing

• Existing [persistent data](#page-11-19) is kept unchanged ([keepExisting](#page-231-2)).

• New [persistent data](#page-11-19) is added ([keepExisting](#page-231-2) and [overwrite](#page-231-3)).

The update strategy can be set during application design or deployment, and can be defined for the whole [Key-Value Storage](#page-11-7) or [File Storage](#page-11-6) ([Persistency-](#page-228-5)[CollectionLevelUpdateStrategyEnum](#page-228-5) – [keepExisting](#page-228-6) or [delete](#page-228-7)) and for a single [key-value pair](#page-11-13) or [file](#page-11-14) ([PersistencyElementLevelUpdateStrate-](#page-231-5)

dAn update strategy defined in the deployment data ([PersistencyDeploymentEle](#page-229-2)[ment](#page-229-2).[updateStrategy](#page-230-8)) shall always be preferred over the update strategy defined in the application design ([PersistencyInterfaceElement](#page-233-0).[updateStrategy](#page-233-3)). The

[PersistencyDeployment](#page-229-1).[updateStrategy](#page-229-7) is a mandatory attribute and therefore [PersistencyInterface](#page-232-2).[updateStrategy](#page-233-4) is just a recommendation for the de-

57 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[cyKeyValueStorage](#page-234-1) or [PersistencyFileStorage](#page-232-1).

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013](#page-29-1)

[persistent data](#page-11-19) using one of the following strategies:

• Existing [persistent data](#page-11-19) is replaced ([overwrite](#page-231-3)).

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013](#page-29-1)

• Existing [persistent data](#page-11-19) is removed ([delete](#page-231-4)).

[gyEnum](#page-231-5) – [keepExisting](#page-231-2), [overwrite](#page-231-3), or [delete](#page-231-4)).

latter shall only be used if the former does not exist.c

ployment and never used by [Persistency](#page-11-2).

[PersistencyFileStorage](#page-232-1).

<span id="page-56-1"></span>**[SWS\_PER\_00379]**

<span id="page-56-0"></span>**[SWS\_PER\_00251]**

exist.c

<span id="page-57-3"></span>**[SWS\_PER\_00380]**

exist.c

date.

<span id="page-57-1"></span>**[SWS\_PER\_00556]**

<span id="page-57-0"></span>**[SWS\_PER\_00456]**

<span id="page-57-2"></span>**[SWS\_PER\_00572]**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012,](#page-29-0) [RS\\_PER\\_00013](#page-29-1)

dAn update strategy defined for a single [element](#page-11-11) ([PersistencyDeploy](#page-229-2)[mentElement](#page-229-2).[updateStrategy](#page-230-8), [PersistencyInterfaceElement](#page-233-0).[updateS](#page-233-3)[trategy](#page-233-3)) shall always be preferred over the update strategy defined for the enclosing [storage](#page-12-0) ([PersistencyDeployment](#page-229-1).[updateStrategy](#page-229-7), [Persistency-](#page-232-2)[Interface](#page-232-2).[updateStrategy](#page-233-4)). The latter shall only be used if the former does not

When the update succeeded, the Update and Configuration Management will finalize the new [Adaptive Application](#page-11-3). The [Persistency](#page-11-2) will free the resources allocated by the last backup when it is opened the first time after the update succeeded.

When the update failed, the Update and Configuration Management will revert to the old [Adaptive Application](#page-11-3) and/or [manifest](#page-11-15). The [Persistency](#page-11-2) will then replace the currently used [persistent data](#page-11-19) by the backup created during the up-

The [Adaptive Application](#page-11-3) can always reset its [storages](#page-12-0) or single [elements](#page-11-11) of the [storages](#page-12-0) to their initial state, using [ara::per::ResetPersistency](#page-125-4), [ara::](#page-152-0) [per::ResetKeyValueStorage](#page-152-0), [ara::per::KeyValueStorage::ResetKey](#page-164-2), [ara::per::ResetAllFiles](#page-171-2), or [ara::per::FileStorage::ResetFile](#page-185-2).

dWhen [ara::per::ResetPersistency](#page-125-4) is called, [Persistency](#page-11-2) shall reset all [Key-Value Storages](#page-11-7) and [File Storages](#page-11-6) to the state they would have after installation of the [Adaptive Application](#page-11-3) using the current [manifest](#page-11-15) information.c

dWhen [ara::per::ResetKeyValueStorage](#page-152-0) is called, [Persistency](#page-11-2) shall reset the [Key-Value Storage](#page-11-7) to the state it would have after installation of the [Adaptive](#page-11-3)

dWhen [ara::per::KeyValueStorage::ResetKey](#page-164-2) is called, [Persistency](#page-11-2) shall first check whether the [key-value pair](#page-11-13) is present in the [manifest](#page-11-15), and otherwise

58 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

[Application](#page-11-3) using the current [manifest](#page-11-15) information.c

return directly with [kInitValueNotAvailable](#page-142-14).c

<span id="page-58-1"></span>**[SWS\_PER\_00477]**

<span id="page-58-2"></span>**[SWS\_PER\_00478]**

<span id="page-58-4"></span>**[SWS\_PER\_00573]**

<span id="page-58-3"></span>**[SWS\_PER\_00479]**

<span id="page-58-5"></span>**[SWS\_PER\_00382]**

[7.2.5.1.2.](#page-60-0)

mation.c

well.

current [manifest](#page-11-15) information.c

[kInitValueNotAvailable](#page-142-14).c

using the current [manifest](#page-11-15) information.c

<span id="page-58-0"></span>**7.2.5.1 Installation of Persistent Data**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

dWhen [ara::per::KeyValueStorage::ResetKey](#page-164-2) is called for a [key-value](#page-11-13) [pair](#page-11-13) that is present in the [manifest](#page-11-15), [Persistency](#page-11-2) shall reset the given [key](#page-11-17) to the state it would have after installation of the [Adaptive Application](#page-11-3) using the

dWhen [ara::per::ResetAllFiles](#page-171-2) is called, [Persistency](#page-11-2) shall reset the [File](#page-11-6) [Storage](#page-11-6) to the state it would have after installation of the [Adaptive Application](#page-11-3)

dWhen [ara::per::FileStorage::ResetFile](#page-185-2) is called, [Persistency](#page-11-2) shall first check whether the [file](#page-11-14) is present in the [manifest](#page-11-15), and otherwise return directly with

dWhen [ara::per::FileStorage::ResetFile](#page-185-2) is called for a [file](#page-11-14) that is present in the [manifest](#page-11-15), [Persistency](#page-11-2) shall reset the given [file](#page-11-14) to the state it would have after installation of the [Adaptive Application](#page-11-3) using the current [manifest](#page-11-15) infor-

Finally, when the [Adaptive Application](#page-11-3) is removed, the Update and Configuration Management is responsible to remove the related [persistent data](#page-11-19) as

dWhen a [storage](#page-12-0) is opened by the [Persistency user](#page-11-4), the [Persistency](#page-11-2) shall check for the existence of any [persistent data](#page-11-19) of this [Process](#page-239-0). If no [persis](#page-11-19)[tent data](#page-11-19) is found, the [Persistency](#page-11-2) shall initialize the [persistent data](#page-11-19).c

Initialization of [persistent data](#page-11-19) is described in [Section](#page-59-0) [7.2.5.1.1](#page-59-0) and [Section](#page-60-0)

59 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

To be able to update [Persistency](#page-11-2) with changed [redundancy](#page-12-1), [Persistency](#page-11-2) stores the information about the used [redundancy](#page-12-1) measures within the [metadata](#page-11-18) of each [storage](#page-12-0). The same applies to the used keys and algorithms for encryption and au-

dWhen a new [storage](#page-12-0) is installed, [Persistency](#page-11-2) shall store the information about

dWhen a new [storage](#page-12-0) is installed, [Persistency](#page-11-2) shall store the information about keys and algorithms used for encryption and authentication in the [metadata](#page-11-18) of the

d[Persistency](#page-11-2) shall create a [Key-Value Storage](#page-11-7) for each [RPortPrototype](#page-240-0) typed by a [PersistencyKeyValueStorageInterface](#page-234-0) that is found in the [man-](#page-11-15)

The [Key-Value Storages](#page-11-7) created by [\[SWS\\_PER\\_00383\]](#page-59-4) are identified at run-time by the [shortName](#page-241-0) path of the [RPortPrototype](#page-240-0), passed as ara::core::In-

d[Persistency](#page-11-2) shall create an entry in the [Key-Value Storage](#page-11-7) for each [Persis](#page-234-0)[tencyKeyValueStorageInterface](#page-234-0).[dataElement](#page-234-2) and [PersistencyKeyVal](#page-234-1)[ueStorage](#page-234-1).[keyValuePair](#page-234-3) that is found in the [manifest](#page-11-15) of a newly installed or updated [Adaptive Application](#page-11-3), and for which the update strategy is not [delete](#page-231-4).c

[Key-Value Storage](#page-11-7) entries are identified by the [key](#page-11-17). An entry with identical [key](#page-11-17) might be defined both in the [PersistencyKeyValueStorageInterface](#page-234-0) as [dataElement](#page-234-2) and the [PersistencyKeyValueStorage](#page-234-1) as [keyValuePair](#page-234-3), in

60 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

the used [redundancy](#page-12-1) in the [metadata](#page-11-18) of the [storage](#page-12-0).c

<span id="page-59-0"></span>**7.2.5.1.1 Installation of Key-Value Storage**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

[ifest](#page-11-15) of a newly installed [Adaptive Application](#page-11-3).c

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

stanceSpecifier to [ara::per::OpenKeyValueStorage](#page-149-3).

thentication.

<span id="page-59-2"></span>**[SWS\_PER\_00558]**

<span id="page-59-1"></span>**[SWS\_PER\_00559]**

<span id="page-59-4"></span>**[SWS\_PER\_00383]**

<span id="page-59-3"></span>**[SWS\_PER\_00252]**

[storage](#page-12-0).c

which case [\[SWS\\_PER\\_00379\]](#page-56-1) applies. The update strategy is determined accord-

dEntries in the [Key-Value Storage](#page-11-7) shall use the [shortName](#page-241-0) of the [Persisten-](#page-228-4)

dEntries in the [Key-Value Storage](#page-11-7) shall be created with the data type defined by the [CppImplementationDataType](#page-223-3) which types the [PersistencyDataElement](#page-228-4) and/or by the [CppImplementationDataType](#page-223-3) referenced as [PersistencyKey-](#page-233-1)

dEntries in the [Key-Value Storage](#page-11-7) shall be created with the value taken from the [PersistencyKeyValuePair](#page-233-1).[initValue](#page-234-5) or, if that does not exist, from the [Per-](#page-229-8)

<span id="page-60-5"></span>**[SWS\_PER\_CONSTR\_00003]** dA [manifest](#page-11-15) is not valid if the value or data type of any [PersistencyKeyValuePair](#page-233-1) or [PersistencyDataElement](#page-228-4) cannot be deter-

d[Persistency](#page-11-2) shall create a [File Storage](#page-11-6) for each [RPortPrototype](#page-240-0) typed by a [PersistencyFileStorageInterface](#page-232-0) that is found in the [manifest](#page-11-15) of a newly

The [File Storages](#page-11-6) created by [\[SWS\\_PER\\_00385\]](#page-60-4) are identified at run-time by the [shortName](#page-241-0) path of the [RPortPrototype](#page-240-0), passed as ara::core::Instance-

61 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

ing to [\[SWS\\_PER\\_00251\]](#page-56-0) and [\[SWS\\_PER\\_00380\]](#page-57-3).

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

[sistencyDataRequiredComSpec](#page-229-8).[initValue](#page-229-9).c

mined, or if the determined data types are conflicting.c

Invalid [manifests](#page-11-15) should be rejected by the tooling.

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

Specifier to [ara::per::OpenFileStorage](#page-168-3).

<span id="page-60-0"></span>**7.2.5.1.2 Installation of File Storage**

installed [Adaptive Application](#page-11-3).c

[cyDataElement](#page-228-4) and/or [PersistencyKeyValuePair](#page-233-1) as [key](#page-11-17).c

<span id="page-60-1"></span>**[SWS\_PER\_00253]**

<span id="page-60-2"></span>**[SWS\_PER\_00254]**

<span id="page-60-3"></span>**[SWS\_PER\_00384]**

<span id="page-60-4"></span>**[SWS\_PER\_00385]**

[ValuePair](#page-233-1).[valueDataType](#page-234-4).c

<span id="page-61-1"></span>**[SWS\_PER\_00265]**

<span id="page-61-2"></span>**[SWS\_PER\_00266]**

<span id="page-61-3"></span>**[SWS\_PER\_00267]**

fers.c

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

[\[SWS\\_PER\\_00251\]](#page-56-0) and [\[SWS\\_PER\\_00380\]](#page-57-3).

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00012](#page-29-0)

Invalid [manifests](#page-11-15) should be rejected by the tooling.

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

<span id="page-61-0"></span>**7.2.5.2 Update of Persistent Data**

<span id="page-61-4"></span>**[SWS\_PER\_00386]**

[plication](#page-11-3), and for which the update strategy is not [delete](#page-231-4).c

d[Persistency](#page-11-2) shall create a [file](#page-11-14) in the [File Storage](#page-11-6) for each [Persis](#page-232-0)[tencyFileStorageInterface](#page-232-0).[fileElement](#page-232-6) and [PersistencyFileStorage](#page-232-1)[.](#page-232-7) [file](#page-232-7) that is found in the [manifest](#page-11-15) of a newly installed or updated [Adaptive Ap-](#page-11-3)

The [files](#page-11-14) within a [File Storage](#page-11-6) are identified by their [file name](#page-11-16). A [file](#page-11-14) with the same [file name](#page-11-16) might be defined both in the [PersistencyFileStorageIn](#page-232-0)[terface](#page-232-0) as [fileElement](#page-232-6) and the [PersistencyFileStorage](#page-232-1) as [file](#page-232-7), in which case [\[SWS\\_PER\\_00379\]](#page-56-1) applies. The update strategy is determined according to

d[Files](#page-11-14) in the [File Storage](#page-11-6) shall use the [file name](#page-11-16) identified by [Persisten-](#page-231-0)

d[Files](#page-11-14) in the [File Storage](#page-11-6) shall be created with the content taken from the resource (within the installed [SoftwarePackage](#page-242-0)) that is addressed by [Persistency-](#page-231-1)[File](#page-231-1).[contentUri](#page-231-8) or, if that does not exist, by [PersistencyFileElement](#page-231-0).[con-](#page-231-9)

<span id="page-61-5"></span>**[SWS\_PER\_CONSTR\_00004]** dA [manifest](#page-11-15) is invalid if the [shortName](#page-241-0)s of a [Per](#page-231-0)[sistencyFileElement](#page-231-0) and a [PersistencyFile](#page-231-1) with the same [file name](#page-11-16) dif-

dWhen a [storage](#page-12-0) is opened by the [Persistency user](#page-11-4), the [Persistency](#page-11-2) shall compare the [deployment version](#page-11-12) ([PersistencyDeployment](#page-229-1).[version](#page-229-6)) in the [manifest](#page-11-15) against the stored [deployment version](#page-11-12). If the [deployment version](#page-11-12) in the [manifest](#page-11-15) is higher than the stored [deployment version](#page-11-12), the [Persistency](#page-11-2)

62 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[cyFileElement](#page-231-0).[fileName](#page-231-6) and/or [PersistencyFile](#page-231-1).[fileName](#page-231-7).c

[tentUri](#page-231-9). If that does not exist either, an empty [file](#page-11-14) shall be created.c

shall first create a backup of all the [persistent data](#page-11-19) of this [Process](#page-239-0) and then

Only one set of backup data needs to be kept at any time. When a new update is performed, old backup data could be overwritten. Update of [persistent data](#page-11-19) is

dIf the [Adaptive Application](#page-11-3) registered a function using [ara::per::Regis](#page-121-3)[terDataUpdateIndication](#page-121-3), and if the [Persistency](#page-11-2) had to update at least one of its [storages](#page-12-0) according to [\[SWS\\_PER\\_00386\]](#page-61-4), it shall call the registered function for each updated [element](#page-11-11) of each [storage](#page-12-0) that was updated according to [\[SWS\\_PER\\_00386\]](#page-61-4), subject to the registered monitored [storages](#page-12-0) and [elements](#page-11-11).c

dIf the [Adaptive Application](#page-11-3) registered a function using [ara::per::Reg](#page-122-2)[isterApplicationDataUpdateCallback](#page-122-2), and if the [Persistency](#page-11-2) had to update at least one of its [storages](#page-12-0) according to [\[SWS\\_PER\\_00386\]](#page-61-4), it shall compare the [contract version](#page-11-10) ([PersistencyInterface](#page-232-2).[contractVer](#page-232-5)[sion](#page-232-5) or [FunctionalClusterInteractsWithPersistencyDeploymentMap](#page-224-0)[ping](#page-224-0).[contractVersion](#page-225-4)) in the [manifest](#page-11-15) against the stored [contract version](#page-11-10). If the [contract version](#page-11-10) in the [manifest](#page-11-15) is higher than the stored [contract](#page-11-10) [version](#page-11-10), the [Persistency](#page-11-2) shall call the registered function for each [storage](#page-12-0) that

The function registered by the [Adaptive Application](#page-11-3) using [ara::per::Regis](#page-122-2)[terApplicationDataUpdateCallback](#page-122-2) can be used by the [Adaptive Appli](#page-11-3)[cation](#page-11-3) to update [elements](#page-11-11) of a [storage](#page-12-0) manually. The [storage](#page-12-0) is identified by the ara::core::InstanceSpecifier provided to this function. The [Adaptive](#page-11-3) [Application](#page-11-3) might then, based on the [contract version](#page-11-10) of the stored data provided as second argument to the function, read in the stored data in the old format or with the old type, convert the data, and store it again with the new format or new type

Example: Version 1 of the [Adaptive Application](#page-11-3) stored the maximum speed in mph as uint8, but version 2 expects the maximum speed in km/h as uint16. The update callback function will then see that a [Key-Value Storage](#page-11-7) from version 1 of the Persistency has been updated to the current version, and can read in the old maximum speed by [ara::per::KeyValueStorage::GetValue](#page-159-2) as uint8, convert it, and store it as uint16 with [ara::per::KeyValueStorage::SetValue](#page-161-2) after re-

63 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

moving the old value with [ara::per::KeyValueStorage::RemoveKey](#page-162-2).

described in [Section](#page-63-0) [7.2.5.2.1](#page-63-0) and [Section](#page-65-0) [7.2.5.2.2.](#page-65-0)

<span id="page-62-1"></span>**[SWS\_PER\_00579] Register Data Update Indication**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

was updated according to [\[SWS\\_PER\\_00386\]](#page-61-4).c

expected by the current [contract version](#page-11-10).

*Upstream requirements:* [RS\\_PER\\_00013](#page-29-1)

update the data.c

<span id="page-62-0"></span>**[SWS\_PER\_00387]**

In case the [redundancy](#page-12-1) configuration or the configuration of encryption and authentication of the updated [manifest](#page-11-15) differs from the old [manifest](#page-11-15), special care has to

dDuring the update, when the old [storage](#page-12-0) is read, [Persistency](#page-11-2) shall check the [redundancy](#page-12-1) according to the information stored in the [metadata](#page-11-18) of the [storage](#page-12-0).c

dWhen the [storage](#page-12-0) is persisted after the update, [Persistency](#page-11-2) shall use the [re](#page-12-1)[dundancy](#page-12-1) configured in the [manifest](#page-11-15), and store the information about the used

Please note that this means that in some situations redundant information might become obsolete and can be removed, e.g. when the new [manifest](#page-11-15) has a lower [n](#page-238-1) for

dDuring the update, when the old [storage](#page-12-0) is read, [Persistency](#page-11-2) shall decrypt and verify the signature of the [storage](#page-12-0) or the [elements](#page-11-11) of the [storage](#page-12-0) according to the

dWhen the [storage](#page-12-0) is persisted after the update, [Persistency](#page-11-2) shall encrypt and sign the [storage](#page-12-0) or the [elements](#page-11-11) of the [storage](#page-12-0) as configured in the [manifest](#page-11-15), and store the information about the used keys and algorithms in the [metadata](#page-11-18) of the

dWhen a new [RPortPrototype](#page-240-0) typed by a [PersistencyKeyValueStorageIn](#page-234-0)[terface](#page-234-0) is detected in an updated [manifest](#page-11-15), the [Persistency](#page-11-2) shall create a

64 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

be taken to keep the data consistent and readable.

[redundancy](#page-12-1) in the [metadata](#page-11-18) of the [storage](#page-12-0).c

information stored in the [metadata](#page-11-18) of the [storage](#page-12-0).c

[PersistencyRedundancyMOutOfN](#page-238-0).

<span id="page-63-0"></span>**7.2.5.2.1 Update of Key-Value Storage**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

[Key-Value Storage](#page-11-7) as specified in [\[SWS\\_PER\\_00383\]](#page-59-4).c

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00005,](#page-28-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

<span id="page-63-3"></span>**[SWS\_PER\_00560]**

<span id="page-63-4"></span>**[SWS\_PER\_00561]**

<span id="page-63-1"></span>**[SWS\_PER\_00562]**

<span id="page-63-2"></span>**[SWS\_PER\_00563]**

<span id="page-63-5"></span>**[SWS\_PER\_00388]**

[storage](#page-12-0).c

<span id="page-64-1"></span>**[SWS\_PER\_00389]**

<span id="page-64-2"></span>**[SWS\_PER\_00390]**

[\[SWS\\_PER\\_00384\]](#page-60-3).c

<span id="page-64-3"></span>**[SWS\_PER\_00391]**

[-Value Storage](#page-11-7).c

<span id="page-64-0"></span>**[SWS\_PER\_00275]**

sponding [Key-Value Storage](#page-11-7).c

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

[\[SWS\\_PER\\_00251\]](#page-56-0) and [\[SWS\\_PER\\_00380\]](#page-57-3).

as specified in [\[SWS\\_PER\\_00254\]](#page-60-2) and [\[SWS\\_PER\\_00384\]](#page-60-3).c

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-56-0).

dWhen an [RPortPrototype](#page-240-0) typed by a [PersistencyKeyValueStorageInter](#page-234-0)[face](#page-234-0) is missing in an updated [manifest](#page-11-15), the [Persistency](#page-11-2) shall remove the corre-

dWhen a [PersistencyKeyValueStorageInterface](#page-234-0).[dataElement](#page-234-2) and/or a [PersistencyKeyValueStorage](#page-234-1).[keyValuePair](#page-234-3) with a new [key](#page-11-17) is detected in an updated [manifest](#page-11-15) for which the [update strategy](#page-12-4) is not [delete](#page-231-4), the [Persistency](#page-11-2) shall create a new entry in the [Key-Value Storage](#page-11-7) as specified in [\[SWS\\_PER\\_00252\]](#page-59-3), [\[SWS\\_PER\\_00253\]](#page-60-1), [\[SWS\\_PER\\_00254\]](#page-60-2), and

dWhen an existing [key-value pair](#page-11-13) cannot be associated with any [Persis](#page-234-0)[tencyKeyValueStorageInterface](#page-234-0).[dataElement](#page-234-2) or [PersistencyKeyVal](#page-234-1)[ueStorage](#page-234-1).[keyValuePair](#page-234-3) in an updated [manifest](#page-11-15), and the update strategy of the [PersistencyKeyValueStorage](#page-234-1) corresponding to the [Key-Value Storage](#page-11-7) is [delete](#page-228-7), the [Persistency](#page-11-2) shall remove that [key-value pair](#page-11-13) from the [Key-](#page-11-7)

dWhen an existing [key-value pair](#page-11-13) can be associated with a [PersistencyKey-](#page-234-0)[ValueStorageInterface](#page-234-0).[dataElement](#page-234-2) or [PersistencyKeyValueStorage](#page-234-1)[.](#page-234-3) [keyValuePair](#page-234-3) in an updated [manifest](#page-11-15), and the update strategy is [overwrite](#page-231-3), the [Persistency](#page-11-2) shall replace that [key-value pair](#page-11-13) with the new type and value

An entry with identical [key](#page-11-17) might be defined both in the [PersistencyKey-](#page-234-0)[ValueStorageInterface](#page-234-0) and the [PersistencyKeyValueStorage](#page-234-1), in which case [\[SWS\\_PER\\_00379\]](#page-56-1) applies. The update strategy is determined according to

65 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-65-1"></span>**[SWS\_PER\_00277]**

the existing entry.

[currentDataType](#page-233-7).

formed as follows:

<span id="page-65-2"></span>**[SWS\_PER\_00392]**

<span id="page-65-0"></span>**7.2.5.2.2 Update of File Storage**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

dWhen an existing [key-value pair](#page-11-13) can be associated with a [PersistencyKey-](#page-234-0)[ValueStorageInterface](#page-234-0).[dataElement](#page-234-2) or [PersistencyKeyValueStorage](#page-234-1)[.](#page-234-3) [keyValuePair](#page-234-3) in an updated [manifest](#page-11-15), and the update strategy is [delete](#page-231-4), the [Persistency](#page-11-2) shall remove that [key-value pair](#page-11-13) from the [Key-Value Storage](#page-11-7).c

Updated [key-value pairs](#page-11-13) with the update strategy [keepExisting](#page-231-2) will not be touched during an update. [Persistency](#page-11-2) will neither check the [value](#page-12-5) nor the type of

To support the conversion from one [CppImplementationDataType](#page-223-3) to another (or to a different version of the same type) in the function registered using [ara::per::](#page-122-2) [RegisterApplicationDataUpdateCallback](#page-122-2), [Persistency](#page-11-2) provides the ability to read data types from a [storage](#page-12-0) that are no longer used by the [Adaptive Appli](#page-11-3)[cation](#page-11-3). These types are configured in the [manifest](#page-11-15) as [previousDataType](#page-233-5) of a [PersistencyKeyValueDataTypeMapping](#page-233-6) that references a currently used type as

1. An existing data type has been modified for the new [Adaptive Application](#page-11-3).

2. A new data type was introduced that replaces a data type that is no longer used in the new [Adaptive Application](#page-11-3). The two data types have different identifiers.

<span id="page-65-3"></span>**[SWS\_PER\_CONSTR\_00005]** dIn case an existing data type is changed in a new [Adaptive Application](#page-11-3), [Persistency](#page-11-2) expects [PersistencyKeyValue-](#page-233-6)[DataTypeMapping](#page-233-6)s referring to a copy of the old data type as [previousDataType](#page-233-5) and the new data type as [currentDataType](#page-233-7). The name of the old data type shall be

<[PersistencyKeyValueDataTypeMapping](#page-233-6).[currentDataType](#page-233-7).[shortName](#page-241-0)>\_[<](#page-233-6) [PersistencyKeyValueDataTypeMapping](#page-233-6).[previousContractVersion](#page-233-8)>.c

dWhen a new [RPortPrototype](#page-240-0) typed by a [PersistencyFileStorageInter](#page-232-0)[face](#page-232-0) is detected in an updated [manifest](#page-11-15), the [Persistency](#page-11-2) shall create a [File](#page-11-6)

66 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

There are two scenarios in which such a conversion is necessary:

The data type still uses the same identifier.

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

[Storage](#page-11-6) as specified in [\[SWS\\_PER\\_00385\]](#page-60-4).c

<span id="page-66-1"></span>**[SWS\_PER\_00393]**

[File Storage](#page-11-6).c

<span id="page-66-2"></span>**[SWS\_PER\_00394]**

<span id="page-66-3"></span>**[SWS\_PER\_00395]**

the [File Storage](#page-11-6).c

<span id="page-66-0"></span>**[SWS\_PER\_00281]**

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

[\[SWS\\_PER\\_00251\]](#page-56-0) and [\[SWS\\_PER\\_00380\]](#page-57-3).

The update strategy is determined according to [\[SWS\\_PER\\_00251\]](#page-56-0).

[\[SWS\\_PER\\_00266\]](#page-61-2), and [\[SWS\\_PER\\_00267\]](#page-61-3).c

dWhen an [RPortPrototype](#page-240-0) typed by a [PersistencyFileStorageInterface](#page-232-0) is missing in an updated [manifest](#page-11-15), the [Persistency](#page-11-2) shall remove the corresponding

dWhen a [PersistencyFileStorageInterface](#page-232-0).[fileElement](#page-232-6) and/or [Persis](#page-232-1)[tencyFileStorage](#page-232-1).[file](#page-232-7) with a new [file name](#page-11-16) is detected in an updated [man](#page-11-15)[ifest](#page-11-15) for which the [update strategy](#page-12-4) is not [delete](#page-231-4), the [Persistency](#page-11-2) shall create a new [file](#page-11-14) in the [File Storage](#page-11-6) as specified in [\[SWS\\_PER\\_00265\]](#page-61-1),

dWhen an existing [file](#page-11-14) cannot be associated with any [PersistencyFileStor](#page-232-0)[ageInterface](#page-232-0).[fileElement](#page-232-6) or [PersistencyFileStorage](#page-232-1).[file](#page-232-7) in an updated [manifest](#page-11-15), and the update strategy of the [PersistencyFileStorage](#page-232-1) corresponding to the [File Storage](#page-11-6) is [delete](#page-228-7), the [Persistency](#page-11-2) shall remove that [file](#page-11-14) from

dWhen an existing [file](#page-11-14) can be associated with a [PersistencyFileStorageIn](#page-232-0)[terface](#page-232-0).[fileElement](#page-232-6) or [PersistencyFileStorage](#page-232-1).[file](#page-232-7) in an updated [man](#page-11-15)[ifest](#page-11-15), and the update strategy is [overwrite](#page-231-3), the [Persistency](#page-11-2) shall replace the

A [file](#page-11-14) with the same [file name](#page-11-16) might be defined both in the [Persisten](#page-232-0)[cyFileStorageInterface](#page-232-0) and the [PersistencyFileStorage](#page-232-1), in which case [\[SWS\\_PER\\_00379\]](#page-56-1) applies. The update strategy is determined according to

67 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

content of that [file](#page-11-14) with the new content as specified in [\[SWS\\_PER\\_00267\]](#page-61-3).c

<span id="page-67-2"></span>**[SWS\_PER\_00283]**

<span id="page-67-4"></span>**[SWS\_PER\_00446]**

<span id="page-67-3"></span>**[SWS\_PER\_00396]**

from the [File Storage](#page-11-6).c

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00013](#page-29-1)

by calling [ara::per::CleanUpPersistency](#page-124-2).

*Upstream requirements:* [RS\\_PER\\_00016](#page-29-3)

*Upstream requirements:* [RS\\_PER\\_00014](#page-29-2)

dWhen an existing [file](#page-11-14) can be associated with a [PersistencyFileStorageIn](#page-232-0)[terface](#page-232-0).[fileElement](#page-232-6) or [PersistencyFileStorage](#page-232-1).[file](#page-232-7) in an updated [mani](#page-11-15)[fest](#page-11-15), and the update strategy is [delete](#page-231-4), the [Persistency](#page-11-2) shall remove that [file](#page-11-14)

Updated [files](#page-11-14) with the update strategy [keepExisting](#page-231-2) will not be touched during

After installation and update, [Persistency](#page-11-2) will usually be called with [ara::per::](#page-123-2) [UpdatePersistency](#page-123-2) within the verification phase of the [Adaptive Applica](#page-11-3)[tion](#page-11-3). When this succeeded, the [Adaptive Application](#page-11-3) will be finalized by Update and Configuration Management and then started again in normal execution mode. In this case, [Persistency](#page-11-2) may remove any backups that were created during a preceding update. Because [Persistency](#page-11-2) has different update strategies (all [storages](#page-12-0) with [ara::per::UpdatePersistency](#page-123-2) or single [storages](#page-12-0) with [ara::](#page-149-3) [per::OpenKeyValueStorage](#page-149-3) and [ara::per::OpenFileStorage](#page-168-3)), it is also up to the [Adaptive Application](#page-11-3) to decide when the backup data shall be removed,

dWhen [ara::per::CleanUpPersistency](#page-124-2) is called by the [Adaptive Applica-](#page-11-3)

dWhen a [storage](#page-12-0) is opened by the [Persistency user](#page-11-4), the [Persistency](#page-11-2) shall compare the [deployment version](#page-11-12) ([PersistencyDeployment](#page-229-1).[version](#page-229-6)) in the [manifest](#page-11-15) against the stored [deployment version](#page-11-12). If the [deployment version](#page-11-12) in the [manifest](#page-11-15) is lower than the stored [deployment version](#page-11-12), the [Persistency](#page-11-2) [s](#page-11-12)hall compare the [deployment version](#page-11-12) in the [manifest](#page-11-15) against the [deployment](#page-11-12)

68 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[tion](#page-11-3), the [Persistency](#page-11-2) shall remove all backup data of the [storage](#page-12-0).c

Update of [persistent data](#page-11-19) is described in [Section](#page-61-0) [7.2.5.2.](#page-61-0)

<span id="page-67-1"></span>**7.2.5.4 Roll-Back of Persistent Data after Failed Update**

an update. [Persistency](#page-11-2) will not check the content of the existing [file](#page-11-14).

<span id="page-67-0"></span>**7.2.5.3 Finalization of Persistent Data after Successful Update**

[version](#page-11-12) stored in backup data. If the [deployment versions](#page-11-12) match, the [Persis](#page-11-2)[tency](#page-11-2) shall restore the backup. Otherwise, it shall remove all [storages](#page-12-0), and re-install

[Persistency](#page-11-2) is not able to remove its own data when the Update and Configuration Management removes an [Adaptive Application](#page-11-3), because the [Adap](#page-11-3)[tive Application](#page-11-3) will not be executed in this case, and therefore [Persistency](#page-11-2) does not run. On the other hand, the Update and Configuration Management may use the information in the [manifest](#page-11-15) ([ProcessToMachineMapping](#page-240-1).[persis](#page-240-2)[tencyCentralStorageURI](#page-240-2) and [PersistencyDeployment](#page-229-1).[deploymentUri](#page-229-5)) to obtain the locations of [persistent data](#page-11-19), and, if it has access to the locations, re-

69 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the [persistent data](#page-11-19) from the [manifest](#page-11-15).c

<span id="page-68-0"></span>**7.2.5.5 Removal of Persistent Data**

move it.

Initialization of [persistent data](#page-11-19) is described in [Section](#page-58-0) [7.2.5.1.](#page-58-0)

<span id="page-69-0"></span>**7.2.6 Resource Management Concepts**

[Executable](#page-223-0) which uses [Persistency](#page-11-2).

*Upstream requirements:* [RS\\_PER\\_00010,](#page-28-1) [RS\\_PER\\_00011](#page-29-4)

<span id="page-69-1"></span>**[SWS\_PER\_00321]**

<span id="page-69-2"></span>**[SWS\_PER\_00491]**

sometimes very difficult.

*Upstream requirements:* [RS\\_PER\\_00011](#page-29-4)

currently being executed on the same [storage](#page-12-0).c

[lowedSize](#page-229-3).c

The [Persistency](#page-11-2) supports configuration of both an upper and a lower limit for the

The lower limit may already be defined by the application developer using [Persisten](#page-232-2)[cyInterface](#page-232-2).[minimumSustainedSize](#page-232-8). During deployment, the integrator may update the lower limit using [PersistencyDeployment](#page-229-1).[minimumSustainedSize](#page-229-0) and

The [Persistency](#page-11-2) will actively monitor the upper limit, while the lower limit is expected to be checked during installation of the [SoftwarePackage](#page-242-0) that contains the

dThe [Persistency](#page-11-2) shall ensure that the space actually allocated by a [storage](#page-12-0) never surpasses the amount configured by [PersistencyDeployment](#page-229-1).[maximumAl-](#page-229-3)

This could be ensured by supervising all write accesses to [persistent data](#page-11-19). But the implementation of the [Persistency](#page-11-2) is free to chose other appropriate measures.

The [Persistency user](#page-11-4) can also poll the amount of storage space currently occupied by a complete [Key-Value Storage](#page-11-7) or [File Storage](#page-11-6) by using [ara::per::](#page-153-3) [GetCurrentKeyValueStorageSize](#page-153-3) or [ara::per::GetCurrentFileStorage-](#page-172-4)[Size](#page-172-4), respectively. Naturally, the returned values will not drop below a configured minimum size ([PersistencyDeployment](#page-229-1).[minimumSustainedSize](#page-229-0)) or rise above a configured maximum size ([PersistencyDeployment](#page-229-1).[maximumAllowedSize](#page-229-3)).

d[ara::per::GetCurrentKeyValueStorageSize](#page-153-3) shall return the total size of the storage space currently allocated to a [Key-Value Storage](#page-11-7), including administrative data (apart from data stored in [ProcessToMachineMapping](#page-240-1).[persistency-](#page-240-2)[CentralStorageURI](#page-240-2)), redundant data, and backup data. The reported size may be inaccurate if the [Key-Value Storage](#page-11-7) is currently open, or if another operation is

The inaccuracy is mainly due to the fact that [metadata](#page-11-18) of the [storage](#page-12-0) is only updated when the [storage](#page-12-0) is fully synchronized, and predicting the [metadata](#page-11-18) size is

70 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

add an upper limit using [PersistencyDeployment](#page-229-1).[maximumAllowedSize](#page-229-3).

resources used by a [Key-Value Storage](#page-11-7) or a [File Storage](#page-11-6).

<span id="page-70-0"></span>**[SWS\_PER\_00492]**

*Upstream requirements:* [RS\\_PER\\_00011](#page-29-4)

currently being executed on the same [storage](#page-12-0).c

d[ara::per::GetCurrentFileStorageSize](#page-172-4) shall return the total size of the storage space currently allocated to a [File Storage](#page-11-6), including administrative data (apart from data stored in [ProcessToMachineMapping](#page-240-1).[persistencyCentral-](#page-240-2)[StorageURI](#page-240-2)), all its [files](#page-11-14), redundant data, and backup data. The reported size may be inaccurate if the [File Storage](#page-11-6) is currently open, or if another operation is

71 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-71-0"></span>**7.3 Key-Value Storage specific Features**

[SharedHandle](#page-131-4) of an [ara::per::KeyValueStorage](#page-154-1).c

core::Deinitialize is called.

*Upstream requirements:* [RS\\_PER\\_00002](#page-26-1)

<span id="page-71-1"></span>**[SWS\_PER\_00506]**

[\[SWS\\_PER\\_00574\]](#page-87-3) applies.

[ingChanges](#page-167-2).

<span id="page-71-2"></span>**[SWS\_PER\_00331]**

*Upstream requirements:* [RS\\_PER\\_00003](#page-27-0)

state.

To access a [Key-Value Storage](#page-11-7), the [Persistency user](#page-11-4) has to call [ara::](#page-149-3) [per::OpenKeyValueStorage](#page-149-3) with the ara::core::InstanceSpecifier derived from the [manifest](#page-11-15) (a [shortName](#page-241-0) path from the [Executable](#page-223-0) to a [PortProto](#page-238-3)[type](#page-238-3) or a mapping derived from [FunctionalClusterInteractsWithFunction](#page-224-1)[alClusterMapping](#page-224-1)). This call will return an [ara::per::SharedHandle](#page-131-4) of an [ara::per::KeyValueStorage](#page-154-1). The [Key-Value Storage](#page-11-7) is closed when the [ara::per::SharedHandle](#page-131-4) and all of its copies go out of scope, or when ara::

dWhen [ara::per::OpenKeyValueStorage](#page-149-3) is called, and [Persistency](#page-11-2) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-87-2), [Persistency](#page-11-2) shall create a temporary storage that provides access to the [Key-Value Storage](#page-11-7) identified by the ara::core::InstanceSpecifier, and shall create and return an [ara::per::](#page-131-4)

If [ara::per::OpenKeyValueStorage](#page-149-3) is called without proper initialization,

All operations on a [Key-Value Storage](#page-11-7) will be done in a temporary storage created during the call to [ara::per::OpenKeyValueStorage](#page-149-3), which the [Persistency](#page-11-4) [user](#page-11-4) can persist using [ara::per::KeyValueStorage::SyncToStorage](#page-166-0), or reset to the last stored state with [ara::per::KeyValueStorage::DiscardPend-](#page-167-2)

Therefore, if the [Key-Value Storage](#page-11-7) is just destructed (also implicitly when the [Process](#page-239-0) terminates), the [Key-Value Storage](#page-11-7) is not updated, and the next time the [Key-Value Storage](#page-11-7) is accessed, the [Persistency user](#page-11-4) will see the last saved

dModifications of a [Key-Value Storage](#page-11-7) that have not been persisted with a call to [ara::per::KeyValueStorage::SyncToStorage](#page-166-0) shall be discarded when the [Key-Value Storage](#page-11-7) is closed or the system is restarted, just as if [ara::per::](#page-167-2)

Changes done by any thread (using a copy of the [ara::per::SharedHandle](#page-131-4)) will be immediately visible in all other threads. This also applies to [ara::per::KeyVal](#page-167-2)[ueStorage::DiscardPendingChanges](#page-167-2), which resets the [key-value pairs](#page-11-13) in

72 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[KeyValueStorage::DiscardPendingChanges](#page-167-2) had been called.c

all threads, and to [ara::per::KeyValueStorage::SyncToStorage](#page-166-0), which per-

dWhen [ara::per::KeyValueStorage::SyncToStorage](#page-166-0) is called, [Persis](#page-11-2)[tency](#page-11-2) shall store all changes permanently that have been done to the [Key-Value](#page-11-7) [Storage](#page-11-7) since the last call to this method or since the [Key-Value Storage](#page-11-7) was opened. [Persistency](#page-11-2) shall also update any configured [redundancy](#page-12-1) within this

Please note that depending on the implementation of [Persistency](#page-11-2), the configuration of an optionally used file system, and the capabilities of the used physical storage device, the actual storage of [key-value pairs](#page-11-13) may be delayed. So, in case of an immediate power down directly after this call, the physical data may be updated only partially or not at all. Therefore, data may be lost or, without [redundancy](#page-12-1), data may

dWhen [ara::per::KeyValueStorage::DiscardPendingChanges](#page-167-2) is called, [Persistency](#page-11-2) shall reset the [Key-Value Storage](#page-11-7) to the last persisted state, which is the state after the last call to [ara::per::KeyValueStorage::SyncToStorage](#page-166-0)

Single [key-value pairs](#page-11-13) of the [Key-Value Storage](#page-11-7) are accessed using [ara::per::KeyValueStorage::GetValue](#page-159-2) and [ara::per::KeyValueStor](#page-161-2)[age::SetValue](#page-161-2). [ara::per::KeyValueStorage::SetValue](#page-161-2) may also be used

dWhen [ara::per::KeyValueStorage::GetValue](#page-159-2) is called, [Persistency](#page-11-2) shall first check whether the [key-value pair](#page-11-13) is present in the temporary storage, and

73 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The handling of [redundancy](#page-12-1) is described in detail in [Section](#page-45-0) [7.2.4.](#page-45-0)

sists all changes done by any thread.

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

even be corrupted in this case.

to create a [key-value pair](#page-11-13).

<span id="page-72-2"></span>**[SWS\_PER\_00496]**

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

or after opening the [Key-Value Storage](#page-11-7).c

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003](#page-27-0)

otherwise return directly with [kKeyNotFound](#page-142-12).c

<span id="page-72-1"></span>**[SWS\_PER\_00495]**

<span id="page-72-0"></span>**[SWS\_PER\_00494]**

call.c

<span id="page-73-3"></span>**[SWS\_PER\_00497]**

<span id="page-73-4"></span>**[SWS\_PER\_00498]**

porary [value](#page-12-5).c

<span id="page-73-0"></span>**[SWS\_PER\_00499]**

<span id="page-73-2"></span>**[SWS\_PER\_00534]**

<span id="page-73-1"></span>**[SWS\_PER\_00501]**

storage.c

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003](#page-27-0)

[value](#page-12-5) of the [key-value pair](#page-11-13) in the temporary storage.c

dWhen [ara::per::KeyValueStorage::GetValue](#page-159-2) is called for an existing [key-](#page-11-13) [-value pair](#page-11-13), [Persistency](#page-11-2) shall check whether the templated data type matches

dWhen [ara::per::KeyValueStorage::GetValue](#page-159-2) is called for an existing [key-](#page-11-13) [-value pair](#page-11-13) with the correct templated data type, [Persistency](#page-11-2) shall return the stored [value](#page-12-5) of the [key-value pair](#page-11-13), or, if the [value](#page-12-5) was recently changed by [ara::per::KeyValueStorage::SetValue](#page-161-2) (also in another thread), this new tem-

dWhen [ara::per::KeyValueStorage::SetValue](#page-161-2) is called for an existing [key-](#page-11-13) [-value pair](#page-11-13), [Persistency](#page-11-2) shall check whether the templated data type matches

dWhen [ara::per::KeyValueStorage::SetValue](#page-161-2) is called for an existing [key-](#page-11-13) [-value pair](#page-11-13) with the correct templated data type, [Persistency](#page-11-2) shall store the new

dWhen [ara::per::KeyValueStorage::SetValue](#page-161-2) is called, and the [key-value](#page-11-13) [pair](#page-11-13) does not exist in the temporary storage, [Persistency](#page-11-2) shall create the [key-](#page-11-13) [-value pair](#page-11-13) with the templated data type and the provided [value](#page-12-5) in the temporary

To remove a single [key-value pair](#page-11-13), the [Persistency user](#page-11-4) may use [ara::](#page-162-2) [per::KeyValueStorage::RemoveKey](#page-162-2), while [ara::per::KeyValueStorage::](#page-165-2) [RemoveAllKeys](#page-165-2) empties the [Key-Value Storage](#page-11-7). The type of a [key-value](#page-11-13) [pair](#page-11-13) may be changed by first removing it, and then creating it with the new type.

74 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the stored data type, and otherwise return directly with [kDataTypeMismatch](#page-142-15).c

the stored data type, and otherwise return directly with [kDataTypeMismatch](#page-142-15).c

<span id="page-74-0"></span>**[SWS\_PER\_00502]**

<span id="page-74-2"></span>**[SWS\_PER\_00535]**

<span id="page-74-1"></span>**[SWS\_PER\_00503]**

<span id="page-74-3"></span>**[SWS\_PER\_00504]**

<span id="page-74-4"></span>**[SWS\_PER\_00565]**

<span id="page-74-5"></span>**[SWS\_PER\_00566]**

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

*Upstream requirements:* [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00003](#page-27-0)

an empty [Key-Value Storage](#page-11-7).c

rary storage.c

[lKeys](#page-156-4).

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003](#page-27-0)

and otherwise return directly with [kKeyNotFound](#page-142-12).c

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00003](#page-27-0)

dWhen [ara::per::KeyValueStorage::RemoveKey](#page-162-2) is called, [Persistency](#page-11-2) shall first check whether the [key-value pair](#page-11-13) is present in the temporary storage,

dWhen [ara::per::KeyValueStorage::RemoveKey](#page-162-2) is called for an existing [key-](#page-11-13) [-value pair](#page-11-13), [Persistency](#page-11-2) shall remove the [key-value pair](#page-11-13) from the tempo-

dWhen [ara::per::KeyValueStorage::RemoveAllKeys](#page-165-2) is called, [Persis](#page-11-2)[tency](#page-11-2) shall remove all [key-value pairs](#page-11-13) from the temporary storage, resulting in

Finally, the [Persistency user](#page-11-4) can check for the existence of a single [key](#page-11-17) with [ara::per::KeyValueStorage::KeyExists](#page-157-2), check the current size of a [value](#page-12-5) using [ara::per::KeyValueStorage::GetCurrentValueSize](#page-158-2), and acquire a list of all currently available [keys](#page-11-17) using [ara::per::KeyValueStorage::GetAl-](#page-156-4)

d[ara::per::KeyValueStorage::KeyExists](#page-157-2) shall return true if the [key](#page-11-17) is

dWhen [ara::per::KeyValueStorage::GetCurrentValueSize](#page-158-2) is called, [Per](#page-11-2)[sistency](#page-11-2) shall first check whether the [key-value pair](#page-11-13) is present in the temporary

dWhen [ara::per::KeyValueStorage::GetCurrentValueSize](#page-158-2) is called for an existing [key-value pair](#page-11-13), [Persistency](#page-11-2) shall return the current size of its [value](#page-12-5).c

75 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

present in the temporary storage, otherwise it shall return false.c

[storage](#page-12-0), and otherwise return directly with [kKeyNotFound](#page-142-12).c

<span id="page-75-4"></span>**[SWS\_PER\_00505]**

shall be returned.c

<span id="page-75-1"></span>**[SWS\_PER\_00302]**

[-Value Storage](#page-11-7).c

<span id="page-75-2"></span>**[SWS\_PER\_00303]**

<span id="page-75-3"></span>**[SWS\_PER\_00304]**

[-Value Storage](#page-11-7).c

Byte.c

*Upstream requirements:* [RS\\_PER\\_00003](#page-27-0)

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

*Upstream requirements:* [RS\\_PER\\_00001](#page-26-0)

[age::GetValue](#page-160-1) with out parameter.

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00010](#page-28-1)

<span id="page-75-0"></span>**7.3.1 Supported Data Types in Key-Value Storages**

d[ara::per::KeyValueStorage::GetAllKeys](#page-156-4) shall return an ara::core:: Vector of ara::core::String, containing all the [keys](#page-11-17) that are present in the temporary storage. If the temporary storage is empty, an empty ara::core::Vector

The [Persistency](#page-11-2) supports the following classes of data types in the functions [ara::per::KeyValueStorage::GetValue](#page-159-2) (templated via [T](#page-159-3)), [ara::per::Key-](#page-160-1)[ValueStorage::GetValue](#page-160-1) with out parameter (templated via [T](#page-160-2)), and [ara::per::](#page-161-2)

dThe [Persistency](#page-11-2) shall be able to store all data types described in [\[11\]](#page-13-13) in a [Key-](#page-11-7)

dThe [Persistency](#page-11-2) shall be able to store serialized binary data in a [Key-Value](#page-11-7) [Storage](#page-11-7). [Persistency](#page-11-2) shall accept serialized binary data in the form of an ara:: core::Vector of ara::core::Byte or an ara::core::Span of ara::core::

Please note that an ara::core::Span of ara::core::Byte cannot be returned by [ara::per::KeyValueStorage::GetValue](#page-159-2). It can only be passed in to [ara::per::KeyValueStorage::SetValue](#page-161-2) and [ara::per::KeyValueStor-](#page-160-1)

dThe [Persistency](#page-11-2) shall be able to store all [CppImplementationDataType](#page-223-3)s referenced by [PersistencyKeyValueStorageInterface](#page-234-0).[dataTypeForSerial](#page-234-6)[ization](#page-234-6) or as [PersistencyKeyValueStorageInterface](#page-234-0).[dataElement](#page-234-2) in the application design of a [PersistencyKeyValueStorage](#page-234-1) in the corresponding [Key-](#page-11-7)

76 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

This allows the [Adaptive Application](#page-11-3) to store custom data types.

[KeyValueStorage::SetValue](#page-161-2) (templated via [T](#page-161-3)) of a [Key-Value Storage](#page-11-7).

The definitions of these data types are generated as described in [\[12\]](#page-13-14). Typically,

77 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[Persistency](#page-11-2) will generate serializers and deserializers for these types.

<span id="page-77-0"></span>**7.4 File Storage specific Features**

tialize is called.

<span id="page-77-1"></span>**[SWS\_PER\_00507]**

[per::FileStorage](#page-178-2).c

<span id="page-77-2"></span>**[SWS\_PER\_00508]**

<span id="page-77-3"></span>**[SWS\_PER\_00509]**

[\[SWS\\_PER\\_00574\]](#page-87-3) applies.

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

core::Vector shall be returned.c

[age::DeleteFile](#page-182-2) to remove any [file](#page-11-14).

in the [File Storage](#page-11-6), otherwise it shall return false.c

To access a [File Storage](#page-11-6), the [Persistency user](#page-11-4) has to call [ara::per::](#page-168-3) [OpenFileStorage](#page-168-3) with the ara::core::InstanceSpecifier derived from the [manifest](#page-11-15) (a [shortName](#page-241-0) path from the [Executable](#page-223-0) to an [RPortPrototype](#page-240-0) or a mapping derived from [FunctionalClusterInteractsWithFunctional-](#page-224-1)[ClusterMapping](#page-224-1)). This call will return an [ara::per::SharedHandle](#page-131-4) of an [ara::per::FileStorage](#page-178-2). The [File Storage](#page-11-6) is closed when the [ara::per::](#page-131-4) [SharedHandle](#page-131-4) and all of its copies go out of scope, or when ara::core::Deini-

dWhen [ara::per::OpenFileStorage](#page-168-3) is called, and [Persistency](#page-11-2) is properly initialized as described in [\[SWS\\_PER\\_00408\]](#page-87-2), [Persistency](#page-11-2) shall create the necessary structures to access the [File Storage](#page-11-6) identified by the ara::core::Instance-Specifier, and create and return an [ara::per::SharedHandle](#page-131-4) of an [ara::](#page-178-2)

If [ara::per::OpenFileStorage](#page-168-3) is called without proper initialization,

To check for the existence of a single [file](#page-11-14), the [Persistency user](#page-11-4) may call [ara::](#page-183-2) [per::FileStorage::FileExists](#page-183-2), and [ara::per::FileStorage::GetAll-](#page-181-2)[FileNames](#page-181-2) will return a list of all currently available [files](#page-11-14) of the [File Storage](#page-11-6).

d[ara::per::FileStorage::FileExists](#page-183-2) shall return true if the [file](#page-11-14) is present

d[ara::per::FileStorage::GetAllFileNames](#page-181-2) shall return an ara::core:: Vector of ara::core::String, containing the [file names](#page-11-16) of all the [files](#page-11-14) that are present in the [File Storage](#page-11-6). If the [File Storage](#page-11-6) is empty, an empty ara::

[Files](#page-11-14) may be have been installed with the [Adaptive Application](#page-11-3) or may have been created during an update. To create new [files](#page-11-14), the [Persistency](#page-11-4) [user](#page-11-4) may use [ara::per::FileStorage::OpenFileReadWrite](#page-188-2) or [ara::per::](#page-195-1) [FileStorage::OpenFileWriteOnly](#page-195-1), and it can use [ara::per::FileStor-](#page-182-2)

78 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-78-2"></span>**[SWS\_PER\_00510]**

<span id="page-78-3"></span>**[SWS\_PER\_00511]**

<span id="page-78-0"></span>**[SWS\_PER\_00551]**

[kFileNotFound](#page-142-13).c

<span id="page-78-1"></span>**[SWS\_PER\_00552]**

[dOpenMode](#page-143-7).c

<span id="page-78-4"></span>**[SWS\_PER\_00512]**

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

directly with [kFileNotFound](#page-142-13).c

dWhen [ara::per::FileStorage::DeleteFile](#page-182-2) is called, [Persistency](#page-11-2) shall first check whether the [file](#page-11-14) is present in the [File Storage](#page-11-6), and otherwise return

dWhen [ara::per::FileStorage::DeleteFile](#page-182-2) is called for an existing [file](#page-11-14),

To access a [file](#page-11-14) of a [File Storage](#page-11-6), the [Persistency user](#page-11-4) has to call [ara::](#page-188-2) [per::FileStorage::OpenFileReadWrite](#page-188-2), [ara::per::FileStorage::](#page-191-2) [OpenFileReadOnly](#page-191-2), or [ara::per::FileStorage::OpenFileWriteOnly](#page-195-1) with the [file name](#page-11-16) of the [file](#page-11-14). These calls will return an [ara::per::UniqueHandle](#page-137-4)

dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-191-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-192-1) with [ara::](#page-172-5) [per::OpenMode](#page-172-5) or [ara::per::FileStorage::OpenFileReadOnly](#page-193-1) with [ara::](#page-172-5) [per::OpenMode](#page-172-5) and separate buffer) is called, [Persistency](#page-11-2) shall first check whether the [file](#page-11-14) is present in the [File Storage](#page-11-6), and otherwise return directly with

dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-192-1) with [ara::per::](#page-172-5) [OpenMode](#page-172-5) (or the overloaded version [ara::per::FileStorage::OpenFil](#page-193-1)[eReadOnly](#page-193-1) with [ara::per::OpenMode](#page-172-5) and separate buffer) is called, [Per](#page-11-2)[sistency](#page-11-2) shall first check whether the provided mode consists only of either [kAtTheBeginning](#page-173-2) or [kAtTheEnd](#page-173-3), and otherwise return directly with [kInvali-](#page-143-7)

dWhen [ara::per::FileStorage::OpenFileReadOnly](#page-191-2) (or one of the overloaded versions [ara::per::FileStorage::OpenFileReadOnly](#page-192-1) with [ara::](#page-172-5) [per::OpenMode](#page-172-5) or [ara::per::FileStorage::OpenFileReadOnly](#page-193-1) with [ara::](#page-172-5) [per::OpenMode](#page-172-5) and separate buffer) is called for an existing [file](#page-11-14) and with a valid

79 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

of an [ara::per::ReadAccessor](#page-199-4) or [ara::per::ReadWriteAccessor](#page-212-0).

[Persistency](#page-11-2) shall remove the [file](#page-11-14) from the [File Storage](#page-11-6).c

[ara::per::OpenMode](#page-172-5), [Persistency](#page-11-2) shall create the necessary structures to access the [file](#page-11-14) identified by the [file name](#page-11-16), and create and return an [ara::per::](#page-137-4)

dWhen [ara::per::FileStorage::OpenFileReadWrite](#page-189-1) with [ara::per::](#page-172-5) [OpenMode](#page-172-5) or [ara::per::FileStorage::OpenFileWriteOnly](#page-196-1) with [ara::](#page-172-5) [per::OpenMode](#page-172-5) (or one of the overloaded versions [ara::per::FileStorage::](#page-190-1) [OpenFileReadWrite](#page-190-1) with [ara::per::OpenMode](#page-172-5) and separate buffer or [ara::](#page-197-1) [per::FileStorage::OpenFileWriteOnly](#page-197-1) with [ara::per::OpenMode](#page-172-5) and separate buffer) is called, [Persistency](#page-11-2) shall first check whether the provided mode contains either [kAtTheBeginning](#page-173-2), possibly combined with [kTruncate](#page-173-4) and [kAppend](#page-173-5), or [kAtTheEnd](#page-173-3), possibly combined with [kAppend](#page-173-5), or only [kTruncate](#page-173-4).

dWhen [ara::per::FileStorage::OpenFileReadWrite](#page-188-2) or [ara::per::](#page-195-1) [FileStorage::OpenFileWriteOnly](#page-195-1) (or one of their overloaded versions [ara::](#page-189-1) [per::FileStorage::OpenFileReadWrite](#page-189-1) with [ara::per::OpenMode](#page-172-5), [ara::](#page-190-1) [per::FileStorage::OpenFileReadWrite](#page-190-1) with [ara::per::OpenMode](#page-172-5) and separate buffer, [ara::per::FileStorage::OpenFileWriteOnly](#page-196-1) with [ara::](#page-172-5) [per::OpenMode](#page-172-5), or [ara::per::FileStorage::OpenFileWriteOnly](#page-197-1) with [ara::per::OpenMode](#page-172-5) and separate buffer) are called with a valid [ara::per::](#page-172-5) [OpenMode](#page-172-5), [Persistency](#page-11-2) shall create the necessary structures to access the [file](#page-11-14) identified by the [file name](#page-11-16), and create and return an [ara::per::UniqueHandle](#page-137-4)

The [file](#page-11-14) is closed when the [ara::per::UniqueHandle](#page-137-4) goes out of scope, or when

dWhen a [file](#page-11-14) is closed, [Persistency](#page-11-2) shall ensure that all changes to the [file](#page-11-14) are persisted. This does not need to be done immediately like when [ara::per::](#page-213-0) [ReadWriteAccessor::SyncToFile](#page-213-0) is called, but may happen at a later time, latest

Some of the overloads of the [file](#page-11-14) opening functions receive an [ara::per::Open-](#page-172-5)[Mode](#page-172-5) as an argument. OpenModes can be combined using the operators "|" and "|=".

80 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

when the [file](#page-11-14) is opened again, or ara::core::Deinitialize is called.c

[UniqueHandle](#page-137-4) of an [ara::per::ReadAccessor](#page-199-4).c

Otherwise, the call shall return directly with [kInvalidOpenMode](#page-143-7).c

<span id="page-79-0"></span>**[SWS\_PER\_00553]**

<span id="page-79-2"></span>**[SWS\_PER\_00513]**

<span id="page-79-1"></span>**[SWS\_PER\_00457]**

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

of an [ara::per::ReadWriteAccessor](#page-212-0).c

ara::core::Deinitialize is called.

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

<span id="page-80-0"></span>**[SWS\_PER\_00514]**

<span id="page-80-1"></span>**[SWS\_PER\_00515]**

<span id="page-80-2"></span>**[SWS\_PER\_00516]**

<span id="page-80-3"></span>**[SWS\_PER\_00517]**

<span id="page-80-4"></span>**[SWS\_PER\_00518]**

empty.

[sition](#page-142-16).c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

offers the methods related to [file](#page-11-14) positions.

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

sible position in the [file](#page-11-14), otherwise false.c

return [kInvalidPosition](#page-142-16).c

d[ara::per::operator](#page-173-6) "|" and [ara::per::operator](#page-174-4) "|=" take two [ara::per::](#page-172-5)

All [files](#page-11-14) of [Persistency](#page-11-2) are implicitly readable, even when opened as "write only", which is expressed by [ara::per::ReadWriteAccessor](#page-212-0) inheriting from [ara::](#page-199-4) [per::ReadAccessor](#page-199-4). The [ara::per::ReadAccessor](#page-199-4) class consequently also

d[ara::per::ReadAccessor::SetPosition](#page-210-4) shall set the [file](#page-11-14) position to the provided position. If the provided position is located outside of the current content of the [file](#page-11-14) (including the position at the end of the [file](#page-11-14)), [ara::per::ReadAcces](#page-210-4)[sor::SetPosition](#page-210-4) shall keep the previous [file](#page-11-14) position and return [kInvalidPo-](#page-142-16)

d[ara::per::ReadAccessor::MovePosition](#page-211-5) shall move the [file](#page-11-14) position to offset bytes according to the provided origin. If the new position would be located outside of the current content of the [file](#page-11-14) (including the position at the end of the [file](#page-11-14)), [ara::](#page-211-5) [per::ReadAccessor::MovePosition](#page-211-5) shall keep the previous [file](#page-11-14) position and

d[ara::per::ReadAccessor::GetPosition](#page-210-5) shall return the current read/write position in the [file](#page-11-14). In the case of an empty [file](#page-11-14), the position shall be returned as 0.c

d[ara::per::ReadAccessor::IsEof](#page-211-4) shall return true if the position is the last pos-

[ara::per::ReadAccessor::IsEof](#page-211-4) will return true if the current position corresponds to the total [file](#page-11-14) size, which can be obtained separately using [ara::per::](#page-209-2) [ReadAccessor::GetSize](#page-209-2). In other words, true is only returned when the current position is at the position directly after the last character in the [file](#page-11-14), or if the [file](#page-11-14) is

81 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[OpenMode](#page-172-5) arguments and return the combined [ara::per::OpenMode](#page-172-5).c

<span id="page-81-1"></span>**[SWS\_PER\_00519]**

<span id="page-81-2"></span>**[SWS\_PER\_00520]**

<span id="page-81-3"></span>**[SWS\_PER\_00521]**

<span id="page-81-4"></span>**[SWS\_PER\_00522]**

<span id="page-81-5"></span>**[SWS\_PER\_00523]**

<span id="page-81-0"></span>**[SWS\_PER\_00524]**

the end of the [file](#page-11-14).c

[file](#page-11-14).c

[file](#page-11-14).c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

shall be set to the end of the [file](#page-11-14).c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00136](#page-23-0)

[file](#page-11-14) position without changing the position.c

[file](#page-11-14) position and advance the position by one.c

d[ara::per::ReadAccessor::GetSize](#page-209-2) shall return the current total size of the

[Persistency](#page-11-2) does not care whether the content of a [file](#page-11-14) is text or some binary data, and therefore offers separate methods to access the [file](#page-11-14) content as text or as binary data. To read content from a text [file](#page-11-14), the [Persistency user](#page-11-4) may use one

d[ara::per::ReadAccessor::PeekChar](#page-202-4) shall return the character at the current

d[ara::per::ReadAccessor::GetChar](#page-203-2) shall return the character at the current

d[ara::per::ReadAccessor::ReadText](#page-205-3) shall read the text from the current position to the end of the [file](#page-11-14) and return it as an ara::core::String. The position

d[ara::per::ReadAccessor::ReadText](#page-205-4) shall read the [n](#page-206-2) characters of text from the current position and return them as an ara::core::String. The position shall be incremented by [n](#page-206-2). In case the end of the [file](#page-11-14) is reached during this operation, the available characters shall be returned, and the position shall be set to the end of the

d[ara::per::ReadAccessor::ReadLine](#page-208-2) shall read all characters until the delimiter (defaulting to the newline character) or the end of the [file](#page-11-14) is reached, and return them as a ara::core::String. The delimiter shall not be included in the returned ara:: core::String. The position shall be set to the character following the delimiter or

82 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

of the following methods of the [ara::per::ReadAccessor](#page-199-4) class:

All these methods return characters with a size of eight bits, which are just so-called code units in case of UTF-8, not code points. Therefore, these methods might return incomplete code points. [Persistency](#page-11-2) itself does not change or interpret the content of a [file](#page-11-14) when accessing it in text mode. It is assumed, though, that [files](#page-11-14) in the [File Storage](#page-11-6) are encoded as UTF-8 (see [\[RS\\_AP\\_00136\]](#page-23-0)). It is also assumed that line endings are handled according to UNIX conventions, i.e. just LF ("

<span id="page-82-4"></span>**[SWS\_PER\_CONSTR\_00006]** dIf a [CppImplementationDataType](#page-223-3) with [category](#page-227-1) equal to STRING is used as [PersistencyDataElement](#page-228-4), then the encoding of this

This means that a [CppImplementationDataType](#page-223-3) can only be mapped to an [ApplicationDataType](#page-221-0) of [category](#page-227-1) STRING where attribute [swDataDefProps](#page-221-1)[.](#page-246-0) [swTextProps](#page-246-0).[baseType](#page-247-0).[baseTypeDefinition](#page-222-0).[baseTypeEncoding](#page-222-1) is set to the value UTF-8 as defined by [constr\_5035]. If a [CppImplementationDataType](#page-223-3) without an [ApplicationDataType](#page-221-0) is used there is no formal description about the UTF-

The following methods of the [ara::per::ReadAccessor](#page-199-4) class can be used by a

d[ara::per::ReadAccessor::PeekByte](#page-202-5) shall return the byte at the current [file](#page-11-14)

d[ara::per::ReadAccessor::GetByte](#page-204-2) shall return the byte at the current [file](#page-11-14)

d[ara::per::ReadAccessor::ReadBinary](#page-206-3) shall read binary data from the current position to the end of the [file](#page-11-14) and return it as an ara::core::Vector of ara::

d[ara::per::ReadAccessor::ReadBinary](#page-207-1) shall read the [n](#page-207-2) characters of text from the current position and return them as an ara::core::Vector of ara::core::

83 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

core::Byte. The position shall be set to the end of the [file](#page-11-14).c

string data type is expected to be UTF-8.c

8 encoding in the [ServiceInterface](#page-241-1) description.

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

position without changing the position.c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

position and advance the position by one.c

[Persistency user](#page-11-4) to read binary content from a file:

\n").

<span id="page-82-0"></span>**[SWS\_PER\_00525]**

<span id="page-82-1"></span>**[SWS\_PER\_00526]**

<span id="page-82-2"></span>**[SWS\_PER\_00527]**

<span id="page-82-3"></span>**[SWS\_PER\_00528]**

Byte. The position shall be incremented by [n](#page-207-2). In case the end of the [file](#page-11-14) is reached during this operation, the available bytes shall be returned, and the position shall be

To write text to [files](#page-11-14), the [Persistency user](#page-11-4) may use the [ara::per::](#page-215-2) [ReadWriteAccessor::WriteText](#page-215-2) method or the [ara::per::ReadWriteAc](#page-217-2)[cessor::operator](#page-217-2)<< of the [ara::per::ReadWriteAccessor](#page-212-0) class, which treat text in the same way as described above for e.g. [ara::per::ReadAccessor::](#page-205-3)

dIf the [file](#page-11-14) was opened with [ara::per::OpenMode](#page-172-5) set to [kAppend](#page-173-5), [Persistency](#page-11-2) shall always set the current position to the end of the [file](#page-11-14) before writing data to the [file](#page-11-14) according to [\[SWS\\_PER\\_00529\]](#page-83-0), [\[SWS\\_PER\\_00530\]](#page-83-1), or [\[SWS\\_PER\\_00531\]](#page-83-2).c

d[ara::per::ReadWriteAccessor::WriteText](#page-215-2) shall write the characters provided as ara::core::StringView to the [file](#page-11-14) at the current position, possibly overwriting current content and advancing the end of the [file](#page-11-14) if necessary. The position shall be set to the character following the last character that was written during

d[ara::per::ReadWriteAccessor::operator](#page-217-2)<< shall write the characters provided as ara::core::StringView to the [file](#page-11-14) at the current position, possibly overwriting current content and advancing the end of the [file](#page-11-14) if necessary. The position shall be set to the character following the last character that was written during this operation, or to the end of the [file](#page-11-14). If an error occurs during this operation, the [file](#page-11-14) content might be partially updated and the resulting [file](#page-11-14) position might not be

To write binary data to a [file](#page-11-14), the [Persistency user](#page-11-4) may use the method [ara::](#page-216-2) [per::ReadWriteAccessor::WriteBinary](#page-216-2) of the [ara::per::ReadWriteAc](#page-212-0)[cessor](#page-212-0) class. See also [\[SWS\\_PER\\_00557\]](#page-83-3) for [ara::per::OpenMode](#page-172-5) [kAppend](#page-173-5).

d[ara::per::ReadWriteAccessor::WriteBinary](#page-216-2) shall write the bytes provided as ara::core::Span of ara::core::Byte to the [file](#page-11-14) at the current position,

84 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

set to the end of the [file](#page-11-14).c

[ReadText](#page-205-3).

<span id="page-83-3"></span>**[SWS\_PER\_00557]**

<span id="page-83-0"></span>**[SWS\_PER\_00529]**

<span id="page-83-1"></span>**[SWS\_PER\_00530]**

as expected.c

<span id="page-83-2"></span>**[SWS\_PER\_00531]**

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

this operation, or to the end of the [file](#page-11-14).c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

possibly overwriting current content and advancing the end of the [file](#page-11-14) if necessary. The position shall be set to the byte following the last byte that was written during this

The [Persistency user](#page-11-4) may use [ara::per::ReadWriteAccessor::SetFile-](#page-214-2)[Size](#page-214-2) to explicitly set the [file](#page-11-14) size to a defined value in order to truncate a [file](#page-11-14) or to empty it. Enlarging [files](#page-11-14) is not supported by [ara::per::ReadWriteAccessor::](#page-214-2)

d[ara::per::ReadWriteAccessor::SetFileSize](#page-214-2) shall set the [file](#page-11-14) size to the provided value. The read/write position shall be set to the end of the [file](#page-11-14) if the current position is higher than the new [file](#page-11-14) size. If the provided value is larger than the current [file](#page-11-14) size, [ara::per::ReadWriteAccessor::SetFileSize](#page-214-2) shall return

When a [Persistency user](#page-11-4) changed a [file](#page-11-14), [Persistency](#page-11-2) will ensure that these changes are persisted. This can happen at any time, and latest when the [file](#page-11-14) is closed. To trigger an additional synchronization of the [file](#page-11-14) content to the persistent storage, the [Persistency user](#page-11-4) may call [ara::per::ReadWriteAcces-](#page-213-0)

dWhen [ara::per::ReadWriteAccessor::SyncToFile](#page-213-0) is called, [Persistency](#page-11-2) shall store the content of the [file](#page-11-14). [Persistency](#page-11-2) shall also update any configured

Please note that depending on the implementation of [Persistency](#page-11-2), the configuration of an optionally used file system, and the capabilities of the used physical storage device, the actual storage of the [file](#page-11-14) content may be delayed. So, in case of an immediate power down directly after this call, the physical data may be updated only partially or not at all. Therefore, data may be lost or, without [redundancy](#page-12-1), data may

85 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The handling of [redundancy](#page-12-1) is described in detail in [Section](#page-45-0) [7.2.4.](#page-45-0)

operation, or to the end of the [file](#page-11-14).c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

[redundancy](#page-12-1) within this call.c

even be corrupted in this case.

[SetFileSize](#page-214-2).

<span id="page-84-0"></span>**[SWS\_PER\_00532]**

[kInvalidSize](#page-143-8).c

[sor::SyncToFile](#page-213-0).

<span id="page-84-1"></span>**[SWS\_PER\_00533]**

<span id="page-85-0"></span>**7.4.1 Access to Additional Information about Files**

[FileStorage::GetFileInfo](#page-187-2).

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

*Upstream requirements:* [RS\\_PER\\_00011](#page-29-4)

erwise return directly with [kFileNotFound](#page-142-13).c

[FileStorageSize](#page-172-4) (see [\[SWS\\_PER\\_00492\]](#page-70-0)).

open [File Storage](#page-11-6).

<span id="page-85-1"></span>**[SWS\_PER\_00549]**

<span id="page-85-3"></span>**[SWS\_PER\_00493]**

<span id="page-85-2"></span>**[SWS\_PER\_00550]**

*Upstream requirements:* [RS\\_AP\\_00128](#page-22-0)

directly with [kFileNotFound](#page-142-13).c

To gain information about stored [files](#page-11-14), the [Persistency](#page-11-2) provides the methods [ara::per::FileStorage::GetCurrentFileSize](#page-186-2) and [ara::per::](#page-187-2)

The [Persistency user](#page-11-4) can poll the amount of storage space currently occupied by a single [file](#page-11-14) using [ara::per::FileStorage::GetCurrentFileSize](#page-186-2) of an

dWhen [ara::per::FileStorage::GetCurrentFileSize](#page-186-2) is called, [Persis](#page-11-2)[tency](#page-11-2) shall first check whether the [file](#page-11-14) is present in the [File Storage](#page-11-6), and oth-

dWhen [ara::per::FileStorage::GetCurrentFileSize](#page-186-2) is called for an existing [file](#page-11-14), [Persistency](#page-11-2) shall return the current size of the passed [file](#page-11-14). This size shall reflect only the data contained in the [file](#page-11-14). In case the [file](#page-11-14) is currently open, [Persistency](#page-11-2) shall return the current size of the [file](#page-11-14), which might differ from the size of the [file](#page-11-14) in the [storage](#page-12-0) if the last changes are not yet synchronized. Otherwise, if the [file](#page-11-14) is not open, [Persistency](#page-11-2) shall return the size of any existing instance of

Please note that administrative and redundant information is not included in the [file](#page-11-14) size reported by [ara::per::FileStorage::GetCurrentFileSize](#page-186-2), while it is included in the total size of the [File Storage](#page-11-6) returned by [ara::per::GetCurrent-](#page-172-4)

Using [ara::per::FileStorage::GetFileInfo](#page-187-2), a [Persistency user](#page-11-4) can acquire information about the time the [file](#page-11-14) was created ([creationTime](#page-176-4)), last modified ([modificationTime](#page-176-5)), and last accessed ([accessTime](#page-177-4)), and how and by whom it was created ([fileCreationState](#page-177-5)) and last modified ([fileModificationState](#page-178-5)).

dWhen [ara::per::FileStorage::GetFileInfo](#page-187-2) is called, [Persistency](#page-11-2) shall first check whether the [file](#page-11-14) is present in the [File Storage](#page-11-6), and otherwise return

86 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the [file](#page-11-14) without checking the consistency/validity of the [file](#page-11-14).c

<span id="page-86-0"></span>**[SWS\_PER\_00440]**

<span id="page-86-2"></span>**[SWS\_PER\_00570]**

the same time).

<span id="page-86-1"></span>**[SWS\_PER\_00458]**

shall be set to 0.c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

dWhen [ara::per::FileStorage::GetFileInfo](#page-187-2) is called for an existing but currently not opened [file](#page-11-14), [Persistency](#page-11-2) shall gather the required information from any existing instance of the [file](#page-11-14) (without checking the consistency/validity of this [file](#page-11-14))

dWhen [ara::per::FileStorage::GetFileInfo](#page-187-2) is called for an existing and currently opened [file](#page-11-14), [Persistency](#page-11-2) shall return the time when the [file](#page-11-14) was opened for [accessTime](#page-177-4) and [creationTime](#page-176-4) (the latter only if the [file](#page-11-14) was also created at

For the [modificationTime](#page-176-5), before the [Persistency user](#page-11-4) wrote anything to the [file](#page-11-14), [Persistency](#page-11-2) shall return the original modification time. Afterwards, [Persis](#page-11-2)[tency](#page-11-2) shall return the time the [file](#page-11-14) was last modified by the [Persistency user](#page-11-4)

In case the [Persistency](#page-11-2) uses a file system of the underlying OS, part of that information (like the creation or access time) can be obtained from the file system. Please note that the time stamps returned by [ara::per::FileStorage::GetFileInfo](#page-187-2) on a closed [file](#page-11-14) might be later than the ones returned by [Persistency](#page-11-2) while the [file](#page-11-14) was still opened, because [Persistency](#page-11-2) has no control over the actual point in

dIf [creationTime](#page-176-4), [modificationTime](#page-176-5), or [accessTime](#page-177-4) are not available, they

As an example, the [accessTime](#page-177-4) is not available for a read-only [File Storage](#page-11-6), and

87 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

or [ara::per::ReadWriteAccessor::SyncToFile](#page-213-0) was last called.c

time at which a file system (if used) updates these time stamps.

would therefore be reported as "midnight 1970-01-01".

into a [ara::per::FileInfo](#page-175-4) struct and return it to the [Persistency user](#page-11-4).c

<span id="page-87-0"></span>**7.5 Functional Cluster Life-Cycle**

<span id="page-87-3"></span>**[SWS\_PER\_00574] Check for Initialization**

*Upstream requirements:* [RS\\_PER\\_00018](#page-30-1)

*Upstream requirements:* [RS\\_PER\\_00018](#page-30-1)

[Foundation](#page-11-9)).

00021].c

<span id="page-87-1"></span>**7.5.1 Startup**

<span id="page-87-2"></span>**[SWS\_PER\_00408]**

Using ara::core::Initialize and ara::core::Deinitialize defined in [\[2,](#page-13-4) SWS Core], the [Adaptive Application](#page-11-3) initializes and de-initializes all [Func](#page-11-1)[tional Clusters](#page-11-1) with direct ARA interfaces (i.e. the [Adaptive Platform](#page-11-9)

The [Persistency user](#page-11-4) is expected not to call any API of [Persistency](#page-11-2) (directly or indirectly through other [Functional Clusters](#page-11-1)) before initialization with ara:: core::Initialize or after de-initialization with ara::core::Deinitialize, but

[ara::per::OpenKeyValueStorage](#page-149-3) and [ara::per::OpenFileStorage](#page-168-3) as well as other global functions that have the ara::core::InstanceSpecifier as an input parameter will check whether they are called before ara::core::Initialize was called or after ara::core::Deinitialize was called by the [Adaptive](#page-11-3) [Application](#page-11-3) (see [SWS\_CORE\_90021]). In this case, it is handled as violation according to [SWS\_CORE\_00021]. All other functions/methods are unprotected, and will

d[ara::per::UpdatePersistency](#page-123-2), [ara::per::ResetPersistency](#page-125-4), [ara::](#page-149-3) [per::OpenKeyValueStorage](#page-149-3), [ara::per::RecoverKeyValueStorage](#page-150-2), [ara::](#page-152-0) [per::ResetKeyValueStorage](#page-152-0), [ara::per::GetCurrentKeyValueStorage-](#page-153-3)[Size](#page-153-3), [ara::per::OpenFileStorage](#page-168-3), [ara::per::RecoverAllFiles](#page-169-2), [ara::](#page-171-2) [per::ResetAllFiles](#page-171-2), and [ara::per::GetCurrentFileStorageSize](#page-172-4) shall check whether they are called before ara::core::Initialize was called or after ara::core::Deinitialize was called by the [Adaptive Application](#page-11-3). If not, [Persistency](#page-11-2) shall handle this situation as a violation according to [SWS\_CORE\_-

dWhen ara::core::Initialize is called, the [Persistency](#page-11-2) shall read in the [manifest](#page-11-15) information and prepare the access structures to all [Key-Value Stor-](#page-11-7)

88 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[ages](#page-11-7) and [File Storages](#page-11-6) that are defined in the [manifest](#page-11-15).c

[Persistency](#page-11-2) needs to protect itself against such eventualities.

therefore result in undefined behavior according to [SWS\_CORE\_90022].

<span id="page-88-0"></span>**7.5.2 Shutdown**

<span id="page-88-1"></span>**[SWS\_PER\_00409]**

*Upstream requirements:* [RS\\_PER\\_00018](#page-30-1)

but not limited to the configuration of [Persistency](#page-11-2).c

dWhen ara::core::Deinitialize is called, the [Persistency](#page-11-2) shall implicitly ensure that all open [files](#page-11-14) of all [File Storages](#page-11-6) are persisted as though [ara::per::](#page-213-0) [ReadWriteAccessor::SyncToFile](#page-213-0) was called and closed as though the [ara::](#page-137-4) [per::UniqueHandle](#page-137-4)s were destructed, and that not persisted [values](#page-12-5) in all [Key-](#page-11-7) [-Value Storages](#page-11-7) are dropped as though [ara::per::KeyValueStorage::Dis](#page-167-2)[cardPendingChanges](#page-167-2) was called. Afterwards, [Persistency](#page-11-2) shall free remaining resources that are not exposed by objects held by the [Persistency user](#page-11-4), including

89 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-89-0"></span>**7.6 Reporting**

<span id="page-89-1"></span>**7.6.1 Security Events**

<span id="page-89-2"></span>**7.6.2 Log Messages**

by this functional cluster.

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* KeyNotFound

*MessageId* 0x80008001

*Info*

c

d

*Dlt-Message* StorageNotFound

DLT\_LOG\_ERROR

<span id="page-89-5"></span>**[SWS\_PER\_20002] LogMessage KeyNotFound**

DLT\_LOG\_INFO

*Description* The provided key cannot be not found in the Key-Value Storage.

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

*MessageId* 0x80008000

d

This functional cluster does not define any security events.

<span id="page-89-3"></span>**7.6.2.1 Log Messages with Details for all Reported Errors**

<span id="page-89-4"></span>**[SWS\_PER\_20001] LogMessage StorageNotFound**

This section lists all non-verbose log messages (i.e., modelled DLT messages) defined

*Description* The requested Key-Value Storage or File Storage is not configured in the AUTOSAR model.

StorageName Affected storage uint8 [encoding UTF-8]

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

90 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-90-0"></span>**[SWS\_PER\_20003] LogMessage IllegalWriteAccess**

*Description* Synchronizing a Key-Value Pair of the Key-Value Storage failed, or opening a file of the File Storage for

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* An error occurred when accessing the physical storage, e.g. because of a corrupted file system or

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* The structural integrity of the Key-Value Storage or File Storage could not be established. This can

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

91 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

happen when the internal structure of a Key-Value Storage or the metadata of a File Storage is

uint8 [encoding UTF-8]

uint8 [encoding UTF-8]

corrupted hardware, or because of insufficient access rights.

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

<span id="page-90-1"></span>**[SWS\_PER\_20004] LogMessage PhysicalStorageFailure**

writing or changing failed, because the Key-Value Storage or File Storage is configured read-only.

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* IntegrityCorrupted

*MessageId* 0x80008004

corrupted.

DLT\_LOG\_ERROR

StorageLocation Location of the storage in the file system or the address in a flash device

*Info*

c

d

*Dlt-Message* PhysicalStorageFailure

DLT\_LOG\_ERROR

StorageLocation Location of the storage in the file system or the address in a flash device

<span id="page-90-2"></span>**[SWS\_PER\_20005] LogMessage IntegrityCorrupted**

*MessageId* 0x80008003

*Info*

c

d

*Dlt-Message* IllegalWriteAccess

DLT\_LOG\_ERROR

*MessageId* 0x80008002

<span id="page-91-0"></span>**[SWS\_PER\_20006] LogMessage ValidationFailed**

<span id="page-91-1"></span>**[SWS\_PER\_20007] LogMessage EncryptionFailed**

single file, or for the whole File Storage.

<span id="page-91-2"></span>**[SWS\_PER\_20008] LogMessage DataTypeMismatch**

*Description* The provided data type does not match the stored data type.

DLT\_LOG\_ERROR

DLT\_LOG\_WARN

DLT\_LOG\_WARN

*Description* The validation of redundancy measures failed for a single key-value pair, for the whole Key-Value

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* The encryption or decryption failed for a single key-value pair, for the whole Key-Value Storage, for a

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

92 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] ElementName Affected storage element (Key-Value Pair or file) uint8 [encoding UTF-8] KeySlotName Affected key slot uint8 [encoding UTF-8] AlgorithmName Applied algorithm uint8 [encoding UTF-8]

Storage, for a single file, or for the whole File Storage.

StorageName Affected storage uint8 [encoding UTF-8] ElementName Affected storage element (Key-Value Pair or file) uint8 [encoding UTF-8]

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

*Dlt-Message* DataTypeMismatch

*MessageId* 0x80008007

*Info*

c

d

*Dlt-Message* EncryptionFailed

*MessageId* 0x80008006

*Info*

c

d

*Dlt-Message* ValidationFailed

*MessageId* 0x80008005

uint8 [encoding UTF-8]

4

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

93 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

StoredType Data type of the stored Key-Value Pair uint8 [encoding UTF-8]

*Description* The operation could not be performed because no initial value is available.

StorageName Affected storage uint8 [encoding UTF-8] ElementName Affected storage element (Key-Value Pair or file) uint8 [encoding UTF-8]

*Description* The operation could not be performed because the resource is currently busy.

StorageName Affected storage uint8 [encoding UTF-8] FunctionName Affected function or method of the Persistency API uint8 [encoding UTF-8]

ProvidedType Data type used by the adaptive application to access

<span id="page-92-0"></span>**[SWS\_PER\_20009] LogMessage InitValueNotAvailable**

the Key-Value Pair

c

d

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* ResourceBusy

*MessageId* 0x80008009

*Info*

c

d

*Dlt-Message* InitValueNotAvailable

DLT\_LOG\_INFO

DLT\_LOG\_INFO

<span id="page-92-1"></span>**[SWS\_PER\_20010] LogMessage ResourceBusy**

*MessageId* 0x80008008

<span id="page-93-0"></span>**[SWS\_PER\_20011] LogMessage OutOfStorageSpace**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* SetPosition tried to move to a position that is not reachable (i.e. which is smaller than zero or greater

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

94 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

Position Read/write position in the file uint64

StorageName Affected storage uint8 [encoding UTF-8]

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* InvalidPosition

*MessageId* 0x8000800c

*Info*

c

d

*Dlt-Message* FileNotFound

*MessageId* 0x8000800b

*Info*

c

d

*Dlt-Message* OutOfStorageSpace

*MessageId* 0x8000800a

*Description* The physical storage space was exceeded.

<span id="page-93-1"></span>**[SWS\_PER\_20012] LogMessage FileNotFound**

<span id="page-93-2"></span>**[SWS\_PER\_20013] LogMessage InvalidPosition**

than the current size of the file).

DLT\_LOG\_INFO

*Description* The requested file name cannot be not found in the File Storage.

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

DLT\_LOG\_INFO

DLT\_LOG\_INFO

<span id="page-94-0"></span>**[SWS\_PER\_20014] LogMessage Eof**

DLT\_LOG\_INFO

*Description* The Persistency user tried to read from the end of the file or from an empty file.

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

*Description* Opening a file failed because the requested combination of Open Modes is invalid.

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

*Description* SetFileSize tried to set a new size that is bigger than the current file size.

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

FileSize Current size of the file uint64

OpenMode Requested Open Mode for the file uint8

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

95 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Position Read/write position in the file uint64

<span id="page-94-1"></span>**[SWS\_PER\_20015] LogMessage InvalidOpenMode**

DLT\_LOG\_ERROR

<span id="page-94-2"></span>**[SWS\_PER\_20016] LogMessage InvalidSize**

DLT\_LOG\_INFO

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Status:* DRAFT

*Dlt-Message* Eof

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* InvalidSize

*MessageId* 0x8000800f

*Info*

c

d

*Dlt-Message* InvalidOpenMode

*MessageId* 0x8000800e

*Info*

c

d

*MessageId* 0x8000800d

<span id="page-95-0"></span>**[SWS\_PER\_20017] LogMessage TooManyFiles**

*Description* The maximum number of files was exceeded.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* Calculating or checking of the MAC failed for a single key-value pair, for the whole Key-Value Storage,

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

96 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

Quota Maximum allowed size of the storage uint64

<span id="page-95-2"></span>**[SWS\_PER\_20019] LogMessage AuthenticationFailed**

for a single file, or for the whole File Storage.

StorageName Affected storage uint8 [encoding UTF-8] ElementName Affected storage element (Key-Value Pair or file) uint8 [encoding UTF-8] KeySlotName Affected key slot uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

FileNumber Maximum allowed number of files uint32

<span id="page-95-1"></span>**[SWS\_PER\_20018] LogMessage QuotaExceeded**

*Description* The allocated storage quota was exceeded.

DLT\_LOG\_INFO

DLT\_LOG\_INFO

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

*Dlt-Message* AuthenticationFailed

DLT\_LOG\_WARN

*MessageId* 0x80008012

*Info*

c

d

*Dlt-Message* QuotaExceeded

*MessageId* 0x80008011

*Info*

c

d

*Dlt-Message* TooManyFiles

*MessageId* 0x80008010

4

*Description* A Key-Value Storage was corrupted, an insufficient number of valid copies existed. storage contains the

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* A Key-Value Storage was corrupted, but a sufficient number of valid copies existed. storage contains the

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

97 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

short-name path of the Key-Value Storage, reportedElements is empty, reportedInstances contains the

short-name path of the Key-Value Storage, reportedElements is empty, reportedInstances contains the

AlgorithmName Applied algorithm uint8 [encoding UTF-8]

<span id="page-96-1"></span>**[SWS\_PER\_20020] LogMessage KeyValueStorageRecoveryFailed**

indices of the affected Key-Value Storage copies.

InstanceIndices Set of affected instances uint8 [42]

<span id="page-96-2"></span>**[SWS\_PER\_20021] LogMessage KeyValueStorageRecovered**

indices of the affected Key-Value Storage copies.

InstanceIndices Set of affected instances uint8 [42]

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

<span id="page-96-0"></span>**7.6.2.2 Log Messages for Reported Redundancy Loss**

c

d

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Info*

c

d

*MessageId* 0x80008013

*Dlt-Message* KeyValueStorageRecoveryFailed

DLT\_LOG\_WARN

*Dlt-Message* KeyValueStorageRecovered

DLT\_LOG\_INFO

*MessageId* 0x80008014

<span id="page-97-0"></span>**[SWS\_PER\_20022] LogMessage KeyRecoveryFailed**

*Description* A set of key-value pairs was corrupted, an insufficient number of valid copies existed. storage contains

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* A set of key-value pairs was corrupted, but a sufficient number of valid copies existed. storage contains

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

98 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reported Instances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected,

reported Elements may be provided containing just this key.

StorageName Affected storage uint8 [encoding UTF-8] KeyNames Set of affected Key-Value Pairs uint8 [42, encoding

reported Elements may be provided containing just this key.

StorageName Affected storage uint8 [encoding UTF-8] KeyNames Set of affected Key-Value Pairs uint8 [42, encoding

InstanceIndices Set of affected instances uint8 [42]

InstanceIndices Set of affected instances uint8 [42]

<span id="page-97-1"></span>**[SWS\_PER\_20023] LogMessage KeyRecovered**

the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reported Instances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected,

UTF-8]

UTF-8]

*Status:* DRAFT

*Dlt-Message* KeyRecoveryFailed

*MessageId* 0x80008015

DLT\_LOG\_WARN

*MessageType*

*Status:* DRAFT

*Dlt-Message* KeyRecovered

*MessageId* 0x80008016

DLT\_LOG\_INFO

*MessageType*

*Info*

c

*Info*

c

d

<span id="page-98-0"></span>**[SWS\_PER\_20024] LogMessage FileStorageRecoveryFailed**

of the affected File Storage copies.

*Description* A File Storage was corrupted, an insufficient number of valid copies existed. storage contains the

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* A File Storage was corrupted, but a sufficient number of valid copies existed. storage contains the

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* A set of files was corrupted, an insufficient number of valid copies existed. storage contains the

5

99 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

InstanceIndices Set of affected instances uint8 [42]

<span id="page-98-2"></span>**[SWS\_PER\_20026] LogMessage FileRecoveryFailed**

provided containing just this file name.

DLT\_LOG\_WARN

StorageName Affected storage uint8 [encoding UTF-8]

InstanceIndices Set of affected instances uint8 [42]

<span id="page-98-1"></span>**[SWS\_PER\_20025] LogMessage FileStorageRecovered**

of the affected File Storage copies.

DLT\_LOG\_INFO

short-name path of the File Storage, reportedElements is empty, reportedInstances contains the indices

short-name path of the File Storage, reportedElements is empty, reportedInstances contains the indices

short-name path of the File Storage, reportedElements contains the list of affected file names, reported Instances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reportedElements may be

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*Dlt-Message* FileRecoveryFailed

*MessageId* 0x80008019

*MessageType*

*Info*

*Info*

c

d

*Dlt-Message* FileStorageRecovered

*MessageId* 0x80008018

*Info*

c

d

*Dlt-Message* FileStorageRecoveryFailed

DLT\_LOG\_WARN

*MessageId* 0x80008017

4 *Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* A set of files was corrupted, but a sufficient number of valid copies existed. storage contains the

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

100 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] FileNames Set of affected files uint8 [42, encoding

short-name path of the File Storage, reportedElements contains the list of affected file names, reported Instances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reportedElements may be

UTF-8]

UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] FileNames Set of affected files uint8 [42, encoding

InstanceIndices Set of affected instances uint8 [42]

<span id="page-99-1"></span>**[SWS\_PER\_20027] LogMessage FileRecovered**

provided containing just this file name.

InstanceIndices Set of affected instances uint8 [42]

<span id="page-99-0"></span>**7.6.2.3 Log Messages for Potentially Unexpected Behavior**

<span id="page-99-2"></span>**[SWS\_PER\_20031] LogMessage KeyImplicitlyDeleted**

*Description* A Key-Value Pair was deleted during recovery.

DLT\_LOG\_WARN

DLT\_LOG\_INFO

c

d

*Status:* DRAFT

*Dlt-Message* FileRecovered

*MessageId* 0x8000801a

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

*Dlt-Message* KeyImplicitlyDeleted

*MessageId* 0x8000801b

*Info*

c

4

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

101 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

<span id="page-100-0"></span>**[SWS\_PER\_20032] LogMessage KeyImplicitlyReset**

*Description* A Key-Value Pair was set to its initial value during recovery.

<span id="page-100-1"></span>**[SWS\_PER\_20033] LogMessage FileImplicitlyDeleted**

<span id="page-100-2"></span>**[SWS\_PER\_20034] LogMessage FileImplicitlyReset**

*Description* A file was set to its initial value during recovery.

DLT\_LOG\_WARN

DLT\_LOG\_WARN

c

d

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

*Dlt-Message* FileImplicitlyReset

*MessageId* 0x8000801e

*Info*

c

d

*Dlt-Message* FileImplicitlyDeleted

*MessageId* 0x8000801d

*Description* A file was deleted during recovery.

DLT\_LOG\_WARN

*Info*

c

d

*Dlt-Message* KeyImplicitlyReset

*MessageId* 0x8000801c

4 *Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

102 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

<span id="page-101-0"></span>**7.6.2.4 Log Messages for State Changes**

*Description* Persistency was initialized via ara::core::Initialize.

DLT\_LOG\_INFO

<span id="page-101-1"></span>**[SWS\_PER\_20035] LogMessage PersistencyInitialized**

<span id="page-101-2"></span>**[SWS\_PER\_20036] LogMessage PersistencyDeInitialized**

*Description* Persistency was de-initialized via ara::core::Deinitialize.

c

d

*Status:* DRAFT

*MessageType*

*Info*

c

d

*Dlt-Message* PersistencyInitialized

*Dlt-Message* PersistencyDeInitialized

DLT\_LOG\_INFO

*MessageId* 0x80008020

No Dlt-arguments available

*MessageId* 0x8000801f

No Dlt-arguments available

*Status:* DRAFT

*MessageType*

*Info*

c

<span id="page-102-0"></span>**7.6.2.5 Log Messages for Storage Access**

*Description* The Persistency configuration was accessed.

ConfigLocation Location of the configuration in the file system or the address in a flash device

Deployment version of Persistency in the

CheckSum Checksum of the configuration, 0 if not available uint64

<span id="page-102-2"></span>**[SWS\_PER\_20038] LogMessage KvsConfigAccessed**

*Description* A Key-Value Storage configuration was accessed.

DLT\_LOG\_VERBOSE

HasPortAccess The storage was configured for access by an adaptive application

DLT\_LOG\_DEBUG

configuration

*Status:* DRAFT

*MessageType*

Deployment Version

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* KvsConfigAccessed

*MessageId* 0x80008022

*Info*

c

d

*Dlt-Message* ConfigAccessed

*MessageId* 0x80008021

d

<span id="page-102-1"></span>**[SWS\_PER\_20037] LogMessage ConfigAccessed**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

103 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

IsWriteable The storage is writable boolean Copies Number of configured copies of the storage uint8 HasCRC The storage uses a CRC boolean HasHash The storage uses a Hash boolean IsEncrypted The storage is encrypted boolean IsAuthenticated The storage uses MAC based authentication boolean

ContractVersion Contract version of Persistency in the configuration uint8 [encoding UTF-8]

uint8 [encoding UTF-8]

uint8 [encoding UTF-8]

boolean

<span id="page-103-1"></span>**[SWS\_PER\_20039] LogMessage FsConfigAccessed**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Stored deployment version of Persistency uint8 [encoding UTF-8]

104 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

ContractVersion Stored contract version of Persistency uint8 [encoding UTF-8]

boolean

uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

IsWriteable The storage is writable boolean Copies Number of configured copies of the storage uint8 HasCRC The storage uses a CRC boolean HasHash The storage uses a Hash boolean IsEncrypted The storage is encrypted boolean IsAuthenticated The storage uses MAC based authentication boolean

<span id="page-103-2"></span>**[SWS\_PER\_20040] LogMessage CentralLocationAccessed**

*Description* The central storage location of Persistency was accessed.

*Description* A File Storage configuration was accessed.

DLT\_LOG\_VERBOSE

HasPortAccess The storage was configured for access by an adaptive application

*Status:* DRAFT

*MessageType*

*Info*

c

d

*Status:* DRAFT

*MessageType*

Deployment Version

*Info*

c

*Dlt-Message* CentralLocationAccessed

<span id="page-103-0"></span>DLT\_LOG\_DEBUG

Location Location of the central storage in the file system or the address in a flash device

*MessageId* 0x80008024

*Dlt-Message* FsConfigAccessed

*MessageId* 0x80008023

<span id="page-104-1"></span>**[SWS\_PER\_20041] LogMessage KvsLocationAccessed**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

105 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

uint8 [42, encoding

UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* KvsAccessFinished

*MessageId* 0x80008027

*Description* A Key-Value Storage was closed.

DLT\_LOG\_DEBUG

*Info*

c

d

*Dlt-Message* KvsAccessShared

*MessageId* 0x80008026

*Info*

c

d

*Dlt-Message* KvsLocationAccessed

*MessageId* 0x80008025

*Description* A Key-Value Storage location was accessed.

KvsLocations Set of locations of copies of the storage in the file

system or the addresses in a flash device

StorageSize Current size of the storage uint64 Keys Current number of Key-Value Pairs in the storage uint32

<span id="page-104-2"></span>**[SWS\_PER\_20042] LogMessage KvsAccessShared**

<span id="page-104-3"></span>**[SWS\_PER\_20043] LogMessage KvsAccessFinished**

*Description* A handle to a Key-Value Storage was shared.

DLT\_LOG\_DEBUG

<span id="page-104-0"></span>DLT\_LOG\_DEBUG

<span id="page-105-3"></span>**[SWS\_PER\_20044] LogMessage ValueChanged**

*Description* The value of a Key-Value Pair changed.

<span id="page-105-0"></span>DLT\_LOG\_VERBOSE

<span id="page-105-4"></span>**[SWS\_PER\_20045] LogMessage KeyCreated**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

106 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* KeyDeleted

*MessageId* 0x8000802a

*Description* A Key-Value Pair was deleted.

<span id="page-105-2"></span>DLT\_LOG\_DEBUG

*Info*

c

d

*Dlt-Message* KeyCreated

*MessageId* 0x80008029

*Description* A Key-Value Pair was created.

<span id="page-105-1"></span>DLT\_LOG\_DEBUG

<span id="page-105-5"></span>**[SWS\_PER\_20046] LogMessage KeyDeleted**

*Info*

c

d

*Dlt-Message* ValueChanged

*MessageId* 0x80008028

<span id="page-106-1"></span>**[SWS\_PER\_20047] LogMessage KeyAccessed**

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* FsAccessShared

*MessageId* 0x8000802d

*Description* A handle to a File Storage was shared.

DLT\_LOG\_DEBUG

*Info*

c

d

*Dlt-Message* FsLocationAccessed

*MessageId* 0x8000802c

*Description* A File Storage location was accessed.

<span id="page-106-0"></span>DLT\_LOG\_DEBUG

FsLocations Set of locations of copies of the storage in the file

system or the addresses in a flash device

StorageSize Current size of the storage uint64 Files Current number of files in the storage uint32

<span id="page-106-3"></span>**[SWS\_PER\_20049] LogMessage FsAccessShared**

*Info*

c

d

*Dlt-Message* KeyAccessed

*MessageId* 0x8000802b

*Description* A Key-Value Pair was accessed.

DLT\_LOG\_VERBOSE

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

107 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8]

uint8 [42, encoding

UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

<span id="page-106-2"></span>**[SWS\_PER\_20048] LogMessage FsLocationAccessed**

<span id="page-107-1"></span>**[SWS\_PER\_20050] LogMessage FsAccessFinished**

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

108 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

OpenMode Requested Open Mode for the file uint8 FileSize Current size of the file uint64

StorageName Affected storage uint8 [encoding UTF-8]

StorageSize Current size of the storage uint64 Files Current number of files in the storage uint32

<span id="page-107-2"></span>**[SWS\_PER\_20051] LogMessage FileLocationAccessed**

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* FileCreated *Description* A file was created. *MessageId* 0x80008030

*Info*

c

d

*Dlt-Message* FileLocationAccessed *Description* A file location was accessed.

<span id="page-107-0"></span>DLT\_LOG\_VERBOSE

<span id="page-107-3"></span>**[SWS\_PER\_20052] LogMessage FileCreated**

DLT\_LOG\_DEBUG

*MessageId* 0x8000802f

*Info*

c

d

*Dlt-Message* FsAccessFinished

*MessageId* 0x8000802e

*Description* A File Storage was closed.

DLT\_LOG\_DEBUG

<span id="page-108-1"></span>**[SWS\_PER\_20053] LogMessage FileDeleted**

<span id="page-108-0"></span>DLT\_LOG\_DEBUG

<span id="page-108-2"></span>**[SWS\_PER\_20054] LogMessage FileResized**

DLT\_LOG\_VERBOSE

<span id="page-108-3"></span>**[SWS\_PER\_20055] LogMessage FileRead**

DLT\_LOG\_VERBOSE

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

*Description* A file was resized, either explicitly by a call to SetFileSize or implicitly while writing to a file.

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

FileSize Current size of the file uint64

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

109 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

Position Read/write position in the file uint64 BytesRead Bytes of data actually read from the file uint64

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

*Dlt-Message* FileRead

*MessageId* 0x80008033

*Description* Data was read from a file.

*Info*

c

d

*Dlt-Message* FileResized

*MessageId* 0x80008032

*Info*

c

d

*Dlt-Message* FileDeleted *Description* A file was deleted. *MessageId* 0x80008031

4

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

110 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

Position Read/write position in the file uint64

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

Position Read/write position in the file uint64 BytesWritten Bytes of data actually written to the file uint64 IsBinary Binary access used boolean

IsBinary Binary access used boolean

<span id="page-109-1"></span>**[SWS\_PER\_20056] LogMessage FileWritten**

<span id="page-109-0"></span>DLT\_LOG\_VERBOSE

<span id="page-109-2"></span>**[SWS\_PER\_20057] LogMessage FilePosition**

*Description* The current position of a file was changed.

DLT\_LOG\_VERBOSE

c

d

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* FilePosition

*MessageId* 0x80008035

*Info*

c

d

*Dlt-Message* FileWritten

*MessageId* 0x80008034

*Description* Data was written to a file.

<span id="page-110-0"></span>**7.6.2.6 Log Messages for Synchronization**

<span id="page-110-1"></span>**[SWS\_PER\_20058] LogMessage SyncToFile**

DLT\_LOG\_VERBOSE

<span id="page-110-2"></span>**[SWS\_PER\_20059] LogMessage SyncToStorage**

DLT\_LOG\_VERBOSE

*Description* A Key-Value Storage was synchronized to the physical device.

StorageSize Current size of the storage uint64 Keys Current number of Key-Value Pairs in the storage uint32

<span id="page-110-3"></span>**[SWS\_PER\_20060] LogMessage DiscardPendingChanges**

*Description* Unsynchronized changes of a Key-Value Storage were reverted. Note: Also reported by

5

111 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Description* A file was synchronized to the physical device. Note: Also reported by ara:core::Deinitialize.

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] SyncedKeys Set of updated Key-Value Pairs uint8 [42, encoding

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

*Dlt-Message* DiscardPendingChanges

*MessageId* 0x80008038

ara:core::Deinitialize.

DLT\_LOG\_VERBOSE

*Info*

c

d

*Dlt-Message* SyncToStorage

*MessageId* 0x80008037

*Info*

c

d

*Dlt-Message* SyncToFile

*MessageId* 0x80008036

4 *Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

112 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] DiscardedKeys Set of changed Key-Value Pairs that were reverted uint8 [42, encoding

<span id="page-111-0"></span>**7.6.2.7 Log Messages for Information about Updates**

<span id="page-111-1"></span>**[SWS\_PER\_20061] LogMessage PersistencyInstalled**

*Description* An adaptive application using Persistency was installed.

<span id="page-111-2"></span>**[SWS\_PER\_20062] LogMessage PersistencyUpdated**

*Description* The Persistency configuration of an adaptive application was updated.

DLT\_LOG\_INFO

c

d

*Status:* DRAFT

*MessageType*

*Info*

c

d

*Dlt-Message* PersistencyInstalled

*Dlt-Message* PersistencyUpdated

DLT\_LOG\_INFO

*MessageId* 0x8000803a

No Dlt-arguments available

*MessageId* 0x80008039

No Dlt-arguments available

*Status:* DRAFT

*MessageType*

*Info*

c

<span id="page-112-0"></span>**[SWS\_PER\_20063] LogMessage PersistencyRolledBack**

*Description* The Persistency of an adaptive application was rolled back.

<span id="page-112-1"></span>**[SWS\_PER\_20064] LogMessage PersistencyReset**

*Description* All Persistency storages of an adaptive application were reset.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Description* A Key-Value Storage was added during installation or update of an adaptive application.

StorageName Affected storage uint8 [encoding UTF-8]

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

113 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Status:* DRAFT

*MessageType*

*Info*

c

d

*Dlt-Message* PersistencyRolledBack

DLT\_LOG\_INFO

DLT\_LOG\_INFO

<span id="page-112-2"></span>**[SWS\_PER\_20065] LogMessage KvsInstalled**

DLT\_LOG\_INFO

*MessageId* 0x8000803b

No Dlt-arguments available

*Status:* DRAFT

*MessageType*

*Info*

c

d

*Dlt-Message* PersistencyReset

*MessageId* 0x8000803c

No Dlt-arguments available

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* KvsInstalled

*MessageId* 0x8000803d

<span id="page-113-0"></span>**[SWS\_PER\_20066] LogMessage KvsRemoved**

DLT\_LOG\_INFO

<span id="page-113-1"></span>**[SWS\_PER\_20067] LogMessage KvsReset**

*Description* A Key-Value Storage was reset.

DLT\_LOG\_DEBUG

<span id="page-113-2"></span>**[SWS\_PER\_20068] LogMessage KeyReset**

DLT\_LOG\_DEBUG

*Description* A Key-Value Storage was removed during update of an adaptive application.

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8] KeyName Affected Key-Value Pair uint8 [encoding UTF-8]

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

114 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* KeyReset

*MessageId* 0x80008040

*Description* A Key-Value Pair was reset.

*Info*

c

d

*Dlt-Message* KvsReset

*MessageId* 0x8000803f

*Info*

c

d

*Dlt-Message* KvsRemoved

*MessageId* 0x8000803e

<span id="page-114-0"></span>**[SWS\_PER\_20069] LogMessage FsInstalled**

DLT\_LOG\_INFO

<span id="page-114-1"></span>**[SWS\_PER\_20070] LogMessage FsRemoved**

DLT\_LOG\_INFO

<span id="page-114-2"></span>**[SWS\_PER\_20071] LogMessage FsReset**

DLT\_LOG\_DEBUG

*Description* A File Storage was added during installation or update of an adaptive application.

StorageName Affected storage uint8 [encoding UTF-8]

*Description* A File Storage was removed during update of an adaptive application.

StorageName Affected storage uint8 [encoding UTF-8]

StorageName Affected storage uint8 [encoding UTF-8]

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

115 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* FsReset

*MessageId* 0x80008043

*Description* A File Storage was reset.

*Info*

c

d

*Dlt-Message* FsRemoved

*MessageId* 0x80008042

*Info*

c

d

*Dlt-Message* FsInstalled

*MessageId* 0x80008041

<span id="page-115-2"></span>**[SWS\_PER\_20072] LogMessage FileReset**

DLT\_LOG\_DEBUG

[FileDeleted](#page-108-0), [FileWritten](#page-109-0).

<span id="page-115-0"></span>**7.6.3 Violation Messages**

<span id="page-115-1"></span>**7.6.3.1 OutOfMemory**

*Dlt-Message* OutOfMemoryViolation

DLT\_LOG\_FATAL

processIdentifier Meta-model identifier of the process that caused the

*MessageId* 0x80008fff

*Status:* DRAFT

*MessageType*

*Info*

d

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

Some of the log messages that are logged during ordinary access to [Persistency](#page-11-2) (see [Section](#page-102-0) [7.6.2.5\)](#page-102-0) are also logged during installation or update of [Persistency](#page-11-2), namely [CentralLocationAccessed](#page-103-0), [KvsLocationAccessed](#page-104-0), [ValueChanged](#page-105-0), [KeyCreated](#page-105-1), [KeyDeleted](#page-105-2), [FsLocationAccessed](#page-106-0), [FileLocationAccessed](#page-107-0),

This section lists all violation messages (i.e., DLT messages logged for Violations ac-

*Description* Memory allocation failed. String format: "Violation detected in {processIdentifier} at {location} where the memory allocation of the affected {VariableName} with size of {Size} failed.".

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

5

116 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

uint8 [encoding UTF-8] NoUnit

StorageName Affected storage uint8 [encoding UTF-8] FileName Affected file uint8 [encoding UTF-8]

cording to [SWS\_CORE\_00021]) defined by this functional cluster.

**[SWS\_PER\_20028] ViolationMessage OutOfMemoryViolation**

violation, i.e. short name path with '/' as a separator.

*Status:* DRAFT

*MessageType*

*Info*

c

*Dlt-Message* FileReset *Description* A file was reset. *MessageId* 0x80008044

uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

4

location An implementation-defined identifier of the location

\\\{filename}:\\\{linenumber}.

<span id="page-116-0"></span>**7.6.3.2 CalledWhileUnititialized**

*Dlt-Message* CalledWhileUnititializedViolation

DLT\_LOG\_FATAL

Name} of the Persistency API.".

processIdentifier Meta-model identifier of the process that caused the

location An implementation-defined identifier of the location

\\\{filename}:\\\{linenumber}.

violation, i.e. short name path with '/' as a separator.

FunctionName Affected function or method of the Persistency API uint8 [encoding UTF-8]

**[SWS\_PER\_20030] ViolationMessage InvalidConfigurationViolation**

detected in {processIdentifier} at {location}:"

*Description* The installed Persistency configuration is unreadable, most likely it is corrupted. String format: "Violation

5

117 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

where the violation was detected, for example

*Status:* DRAFT

*MessageType*

*Info*

c

d

*MessageId* 0x80008ffe

<span id="page-116-1"></span>**7.6.3.3 InvalidConfiguration**

*Dlt-Message* InvalidConfigurationViolation

*Status:* DRAFT

*MessageId* 0x80008ffd

c

d

where the violation was detected, for example

Size Size of the variable uint64

VariableName Affected variable uint8 [encoding UTF-8]

**[SWS\_PER\_20029] ViolationMessage CalledWhileUnititializedViolation**

*Description* A named constructor or global function of the Persistency API was called before ara::core::Initialize.

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

String format: "Violation detected in {processIdentifier} at {location} in function or method {Function

uint8 [encoding UTF-8] NoUnit

uint8 [encoding UTF-8] NoUnit

4

*Dlt-Argument ArgumentDescription ArgumentType ArgumentUnit*

This section lists all production errors (i.e., Diagnostic Events) defined by this functional

<span id="page-117-3"></span>**[SWS\_PER\_10001] Diagnostic Event: Reading from or writing to the Storage**

*Failed condition* Persistency returns kPhysicalStorageFailure from any executed function or method, or a daemon has problems accessing the stored data.

<span id="page-117-4"></span>**[SWS\_PER\_10002] Diagnostic Event: The structure of the Storage was destroyed**

*Failed condition* Persistency returns kIntegrityCorrupted from any executed function or method, or a

5

118 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

daemon detects a structural corruption in the stored data.

StorageFailure, or a daemon accessed the stored data successfully.

*Passed condition* Persistency executes a function or method successfully that can report kPhysical

*MessageType*

<span id="page-117-0"></span>**7.6.4 Production Errors**

<span id="page-117-1"></span>**7.6.4.1 PER\_E\_HARDWARE**

*Diagnostic Event (Error Name)* PER\_E\_HARDWARE

<span id="page-117-2"></span>**7.6.4.2 PER\_E\_INTEGRITY\_FAILED**

*Diagnostic Event (Error Name)* PER\_E\_INTEGRITY\_FAILED

*Description* The structure of the Storage was destroyed

*Description* Reading from or writing to the Storage failed

DLT\_LOG\_FATAL

processIdentifier Meta-model identifier of the process that caused the

location An implementation-defined identifier of the location

\\\{filename}:\\\{linenumber}.

violation, i.e. short name path with '/' as a separator.

where the violation was detected, for example

*Info*

c

cluster.

**failed** d

c

4 *Passed condition* Persistency executes a function or method successfully that can report kIntegrity

<span id="page-118-1"></span>**[SWS\_PER\_10003] Diagnostic Event: Redundancy of the Storage was lost** d

*Failed condition* Persistency returns kValidationFailed from any executed function or method, or a

*Passed condition* Persistency executes a function or method successfully that can report kValidation

119 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

daemon detects loss of redundancy of the stored data.

Failed, or a daemon accessed the stored data successfully.

<span id="page-118-0"></span>**7.6.4.3 PER\_E\_LOSS\_OF\_REDUNDANCY**

*Diagnostic Event (Error Name)* PER\_E\_LOSS\_OF\_REDUNDANCY *Description* Redundancy of the Storage was lost

c

c

Corrupted, or a daemon accessed the stored data successfully.

<span id="page-119-0"></span>**8 API Specification**

is described in such an API table.

*Forwarding Header*

*Symbol:* Entity name

*Syntax:* Description of C++ syntax *Template Param:* Template parameter

*Parameters (in):* Parameter declaration

*Parameters (out):* Parameter declaration

(0..\*)

(0..\*)

(0..\*)

*Description:* Brief description of the function

common functionality.

*File:*

supported:

• class (Declaration of a class)

• struct (Declaration of a structure) • type alias (Declaration of a type alias) • enumeration (Declaration of an enumeration)

• variable (Declaration of a variable) *Header File:* Defines the header file to be included according to [SWS\_CORE\_90001]

class declaration (in case of a member)

*Return Value:* Return type Type of the value that the function returns

*Exceptions:* List of exceptions that may be thrown from the function

not publicly accessible (i.e. to be deleted, private, or protected).

*Violations:* List of violations that may occur in the function

This chapter provides a reference of the APIs defined by this functional cluster. The API is described in the following chapters in tables. Table [8.1](#page-0-0) explains the content that

*Kind:* Defines the kind of the declaration that this API table describes. The following values are

• function (Declaration of a member or non-member function)

*Scope:* Defines the scope that may be a namespace (in case of a class or non-member function) or a

*Exception Safety:* Defines whether a function is exception-safe, not exception safe or conditionally exception safe

*Errors:* Error type (0..\*) List of defined error codes that may be returned by the function with

**Table 8.1: Explanation of an API table**

The APIs for accessing [File Storages](#page-11-6) and [Key-Value Storage](#page-11-7) are completely separate, and therefore divided into separate sections. Additional sections describe

The API of [Persistency](#page-11-2) is designed around the [ara::per::SharedHandle](#page-131-4) and [ara::per::UniqueHandle](#page-137-4), which are returned by factory functions like [ara::](#page-149-3) [per::OpenKeyValueStorage](#page-149-3) or [ara::per::FileStorage::OpenFileRead-](#page-188-2)[Write](#page-188-2). The classes defined in this chapter cannot be constructed directly by the [Persistency user](#page-11-4), and consequently the default constructors are considered to be

120 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Thread Safety:* Defines whether a function is thread-safe, not thread-safe, or conditional according to [SWS\_CORE\_13200] and [SWS\_CORE\_13202]

Defines the forwarding header file to be included according to [SWS\_CORE\_90001]

Template parameter(s) used to parametrize the template

their recoverability class defined in [RS\_AP\_00160]. APIs can be extended with vendor-specific error codes. These are not part of

Parameter(s) that are passed to the function

Parameter(s) that are returned to the caller

the AUTOSAR SWS specifications

<span id="page-120-0"></span>**8.1 General Features of Persistency**

The ara::per API is based heavily on the ara::core types defined in [\[2\]](#page-13-4).

ara::core::Result is used wherever possible, and because of this, most methods

Consequently, in situations where memory cannot be allocated for new objects, the [Persistency](#page-11-2) shall terminate the process by calling ara::core::Abort (see [\[2\]](#page-13-4)).

121 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-120-1"></span>**8.1.1 ara::core Types**

are defined as noexcept.

<span id="page-121-0"></span>**8.1.2 Installation and Update of Persistent Data**

[RegisterApplicationDataUpdateCallback](#page-122-2).

call to [ara::per::ResetPersistency](#page-125-4).

<span id="page-121-1"></span>**8.1.2.1 RegisterDataUpdateIndication**

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

**cation**

*Parameters (in):*

d

The [Persistency](#page-11-2) installs/updates its [Key-Value Storages](#page-11-7) and [File Storages](#page-11-6) either during the validation of a freshly installed/updated [Adaptive Application](#page-11-3) in the [ara::per::UpdatePersistency](#page-123-2) call, or when the [storages](#page-12-0) are opened for the first time. It allows to monitor these operations with the callback functions installed with [ara::per::RegisterDataUpdateIndication](#page-121-3) and [ara::per::](#page-122-2)

The [Adaptive Application](#page-11-3) can also monitor the [manifest](#page-11-15) for an independent update using [ara::per::CheckForManifestUpdate](#page-125-5) and then tell [Persistency](#page-11-2) to re-read the [manifest](#page-11-15) with [ara::per::ReloadPersistencyManifest](#page-126-2). The

The [Adaptive Application](#page-11-3) may also restore the [Persistency](#page-11-2) to the initial state (i.e. the state that it would have if it was installed with the current [manifest](#page-11-15)) with a

<span id="page-121-2"></span>**[SWS\_PER\_00578] Definition of API function ara::per::RegisterDataUpdateIndi-**

*Upstream requirements:* [RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00159](#page-25-1)

reported.

5

122 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

ara::core::InstanceSpecifier &updatedStorage, ara::core::StringView updatedElement)> dataUpdateIndication, ara::core::InstanceSpecifier monitoredStorage, ara::core::Vector< ara::core::String > monitored

dataUpdateIndication The callback function to be called by Persistency after an update of

monitoredStorage A Key-Value Storage or File Storage for which updates shall be

monitoredElements A set of elements for which updates shall be reported.

with the the updated elements of the storage.

<span id="page-121-3"></span>persistent data took place. The function will be called with the short Name path of an updated Key-Value Storage or File Storage, and

*Syntax:* void RegisterDataUpdateIndication (std::function< void(const

Elements) noexcept;

actual update will then happen when a [Storage](#page-12-0) is closed and re-openend.

4

<span id="page-122-1"></span>**[SWS\_PER\_00356] Definition of API function ara::per::RegisterApplicationData**

*Upstream requirements:* [RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* void RegisterApplicationDataUpdateCallback (std::function< void(const

*Parameters (in):* appDataUpdateCallback The callback function to be called by Persistency after an update of

accessed.

data might be necessary. This decision is based on the contract versions.

123 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Version)> appDataUpdateCallback) noexcept;

*Description:* Registers an application data update callback with Persistency.

steps required for each of these.

Storage(), or OpenFileStorage().

ara::core::InstanceSpecifier &storage, ara::core::String contract

The provided callback function will be called by Persistency if an update of stored application

The contract version that last accessed Persistency is provided as an argument to the callback, as well as the InstanceSpecifier referring to the updated Key-Value Storage or File Storage. Based on this information, the Adaptive Application can decide which updates are actually necessary, e.g. a migration from any older contract version could be supported, with different

The provided function will be called from the context of UpdatePersistency(), OpenKeyValue

<span id="page-122-2"></span>persistent data took place. The function will be called with the short Name path of an updated Key-Value Storage or File Storage, and with the contract version with which the Persistency was last

The provided callback function will be called by Persistency when an update of stored data happened. It will be called from the context of UpdatePersistency(), OpenKeyValueStorage(), or

*Description:* Registers a data update indication callback with Persistency.

OpenFileStorage().

<span id="page-122-0"></span>**8.1.2.2 RegisterApplicationDataUpdateCallback**

c

d

c

**UpdateCallback**

*Kind:* function

*Return value:* None

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

<span id="page-123-0"></span>**8.1.2.3 UpdatePersistency**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

d

*Errors:*

<span id="page-123-1"></span>**[SWS\_PER\_00357] Definition of API function ara::per::UpdatePersistency**

*Syntax:* ara::core::Result< void > UpdatePersistency () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Upstream requirements:* [RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

<span id="page-123-2"></span>defined below, or a vendor specific error.

StorageFailure Returned if access to the physical storage fails during the update

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the encryption or decryption of stored data fails during

Returned if CleanUpPersistency or ResetPersistency is currently being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAllFiles is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage or a File

Returned if the files added during the update of any File Storage

would exceed the configured maxNumberOfFiles.

AllowedSize of any Key-Value Storage or File Storage.

Failed Returned if the validity of stored data cannot be ensured.

integrity is corrupted.

the update operation.

Storage is currently in use.

the update.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the update would exceed the configured maximum

Failed Returned if calculating or checking the MAC of stored data fails.

rollback\_semantics

5

124 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

4

This method can be used to update the persistent data of the Adaptive Application during

*Description:* Updates all Persistency Key-Value Storages and File Storages after a new manifest was

<span id="page-124-1"></span>**[SWS\_PER\_00567] Definition of API function ara::per::CleanUpPersistency**

*Syntax:* ara::core::Result< void > CleanUpPersistency () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kAuthentication

Storages.

*Upstream requirements:* [RS\\_PER\\_00016,](#page-29-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

<span id="page-124-2"></span>defined below, or a vendor specific error.

StorageFailure Returned if access to the physical storage fails during the update

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the encryption or decryption of stored data fails during

Returned if UpdatePersistency or ResetPersistency is currently being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAllFiles is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage or a File

Failed Returned if the validity of stored data cannot be ensured.

integrity is corrupted.

the update operation.

Storage is currently in use. rollback\_semantics

*Description:* Removes backup data and other unused data of all Persistency Key-Value Storages and File

125 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating or checking the MAC of stored data fails.

installed.

<span id="page-124-0"></span>**8.1.2.4 CleanUpPersistency**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

c

d

*Errors:*

c

verification phase.

<span id="page-125-0"></span>**8.1.2.5 ResetPersistency**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-125-1"></span>**8.1.2.6 CheckForManifestUpdate**

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

*Kind:* function

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

d

*Errors:*

c

d

<span id="page-125-2"></span>**[SWS\_PER\_00358] Definition of API function ara::per::ResetPersistency**

*Syntax:* ara::core::Result< void > ResetPersistency () noexcept;

PerErrc::kPhysical rollback\_semantics

*Description:* Resets all Key-Value Storages and File Storages by entirely removing their content.

KeyValueStorage is called next time.

PerErrc::kResourceBusy

*Upstream requirements:* [RS\\_PER\\_00009,](#page-28-3) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

<span id="page-125-3"></span>**[SWS\_PER\_00576] Definition of API function ara::per::CheckForManifestUpdate** *Upstream requirements:* [RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

<span id="page-125-5"></span>5

126 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* ara::core::Result< bool > CheckForManifestUpdate () noexcept;

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

rollback\_semantics

Storage is currently in use.

The Key-Value Storages and File Storages will be re-created when OpenFileStorage or Open

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

<span id="page-125-4"></span>defined below, or a vendor specific error.

Returned if UpdatePersistency or CleanUpPersistency is currently being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for any Key-Value Storage, or if RecoverAllFiles or ResetAllFiles is currently being executed for any File Storage, or a SharedHandle of a Key-Value Storage or a File

StorageFailure Returned if access to the physical storage fails during the reset

unchanged since the last time the manifest was read. In case of an error, it contains any of the errors defined below, or a vendor

4 *Return value:* ara::core::Result< bool > A Result containing true if the manifest was updated or false if it is

specific error.

operation.

Adaptive Application needs to call ReloadPersistencyManifest.

<span id="page-126-1"></span>**[SWS\_PER\_00577] Definition of API function ara::per::ReloadPersistencyMani-**

*Upstream requirements:* [RS\\_PER\\_00013,](#page-29-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

*Syntax:* ara::core::Result< void > ReloadPersistencyManifest () noexcept; *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

operation.

5

127 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

rollback\_semantics

integrity is corrupted.

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

<span id="page-126-2"></span>defined below, or a vendor specific error.

StorageFailure Returned if access to the physical storage fails during the read

Corrupted Returned if stored data cannot be read because the structural

rollback\_semantics

integrity is corrupted.

StorageFailure Returned if access to the physical storage fails during the checking

Corrupted Returned if stored data cannot be read because the structural

This method can be used to detect configuration updates that are installed by UCM while the Adaptive Application that uses Persistency is running. To re-read the updated manifest, the

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity

*Description:* Checks for updates of the Persistency manifest.

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-126-0"></span>**8.1.2.7 ReloadPersistencyManifest**

*Header file:* #include "ara/per/update.h" *Scope:* namespace ara::per

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Errors:*

c

**fest**

d

*Errors:*

4

128 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

opened again or by an explicit call to UpdatePersistency.

This method can be used to prepare for updates of the Key-Value Storages and File Storages of Persistency after a new manifest was installed by UCM while the Adaptive Application that uses Persistency is running. Storages are only updated after closing them, either when they are

*Description:* Re-reads the manifest.

c

<span id="page-128-7"></span><span id="page-128-5"></span>A Key-Value Storage was corrupted, an insufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

A Key-Value Storage was corrupted, but a sufficient number of valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements is empty, reportedInstances contains the indices of the affected Key-Value Storage copies.

<span id="page-128-6"></span>valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reported Instances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported

valid copies existed. storage contains the short-name path of the Key-Value Storage, reportedElements contains the list of affected keys, reportedInstances contains the indices of the affected Key-Value Storage or key-value pair copies. In general, the nth key in reportedElements corresponds to the nth index in reported Instances, i.e. a key may be reported several times if several copies are broken. In case only one key-value pair is affected, reported

<span id="page-128-4"></span>Elements may be provided containing just this key.

Elements may be provided containing just this key.

kKeyRecoveryFailed= 3 A set of key-value pairs was corrupted, an insufficient number of

kKeyRecovered= 4 A set of key-value pairs was corrupted, but a sufficient number of

5

129 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-128-0"></span>**8.1.3 Redundancy Handling**

<span id="page-128-1"></span>**8.1.3.1 RecoveryReportKind**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Header file:* #include "ara/per/recovery.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per *Symbol:* RecoveryReportKind

d

*Values:*

[plication](#page-11-3) can register the following callback function.

The [Persistency](#page-11-2) supports redundant storage of [Key-Value Storages](#page-11-7), [File](#page-11-6) [Storages](#page-11-6), and the [key-value pairs](#page-11-13) and [files](#page-11-14) contained in these. An error in the stored data that can be fixed using the redundantly stored data will be implicitly fixed when the [Key-Value Storage](#page-11-7) or [File Storage](#page-11-6) is accessed, an error is only returned by [Persistency](#page-11-2) when the redundancy fails. To be able to track whether [storage](#page-12-0) errors have been fixed using the available redundancy, the [Adaptive Ap-](#page-11-3)

<span id="page-128-2"></span>**[SWS\_PER\_00432] Definition of API enum ara::per::RecoveryReportKind** *Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143](#page-24-2)

*Syntax:* enum class RecoveryReportKind : std::uint32\_t {...};

kKeyValueStorage RecoveryFailed= 1

<span id="page-128-3"></span>kKeyValueStorage Recovered= 2

A File Storage was corrupted, an insufficient number of valid copies existed. storage contains the short-name path of the File Storage, reportedElements is empty, reportedInstances contains the indices

A File Storage was corrupted, but a sufficient number of valid copies existed. storage contains the short-name path of the File Storage, reportedElements is empty, reportedInstances contains

existed. storage contains the short-name path of the File Storage, reportedElements contains the list of affected file names, reported Instances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reportedElements may be provided

existed. storage contains the short-name path of the File Storage, reportedElements contains the list of affected file names, reported Instances contains the indices of the affected File Storage or file copies. In general, the nth file name in reportedElements corresponds to the nth index in reportedInstances, i.e. a file name may be reported several times if several copies are broken. In case only one file is affected, reportedElements may be provided

4

of the affected File Storage copies.

kFileRecoveryFailed= 7 A set of files was corrupted, an insufficient number of valid copies

<span id="page-129-4"></span>containing just this file name.

containing just this file name.

ara::core::InstanceSpecifier &storage, [ara::per::RecoveryReportKind](#page-128-7) recoveryReportKind, ara::core::Vector< ara::core::String > reported Elements, ara::core::Vector< std::uint8\_t > reportedInstances)>

<span id="page-129-1"></span>**[SWS\_PER\_00433] Definition of API function ara::per::RegisterRecoveryReport**

*Upstream requirements:* [RS\\_PER\\_00008,](#page-28-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00159](#page-25-1)

<span id="page-129-2"></span>5

130 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* void RegisterRecoveryReportCallback (std::function< void(const

recoveryReportCallback) noexcept;

kFileRecovered= 8 A set of files was corrupted, but a sufficient number of valid copies

<span id="page-129-6"></span>the indices of the affected File Storage copies.

kFileStorageRecovery

kFileStorageRecovered=

<span id="page-129-5"></span>Failed= 5

*Description:* Defines the reported recovery actions.

<span id="page-129-0"></span>**8.1.3.2 RegisterRecoveryReportCallback**

*Header file:* #include "ara/per/recovery.h" *Scope:* namespace ara::per

c

**Callback**

*Kind:* function

d

<span id="page-129-3"></span>6

the stored data that were corrected using the available redundancy. The function will be called with the shortName path of the affected Key-Value Storage or File Storage in storage and information on what has been corrected, placed in the parameters recoveryReport

Kind, reportedElements, and reportedInstances.

This callback can be used in safety-aware Adaptive Applications to detect actions of the Persistency that are related to the correctness of the persisted data and the reliability of the

4 *Parameters (in):* recoveryReportCallback The callback function to be called by Persistency to report errors in

131 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Return value:* None

c

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Description:* Register a recovery reporting callback with Persistency.

storage.

<span id="page-131-0"></span>**8.1.4 Handle Classes**

<span id="page-131-1"></span>**8.1.4.1 SharedHandle Class**

*Kind:* class

*Symbol:* SharedHandle

*Header file:* #include "ara/per/shared\_handle.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

*Syntax:* template <typename T>

*Template param:* typename T --

undefined behavior or memory leaks.c

C++ shared pointer handles copying/destruction.

*Description:* Handle to a File Storage or Key-Value Storage.

d

c

This section contains the definition of the handle classes used in the API of the [Per](#page-11-2)[sistency](#page-11-2). The [ara::per::SharedHandle](#page-131-4) (templated via [typenameT](#page-131-5)) is used to provide shared access to either a [ara::per::KeyValueStorage](#page-154-1) or a [ara::per::](#page-178-2) [FileStorage](#page-178-2), while the [ara::per::UniqueHandle](#page-137-4) (templated via [typenameT](#page-137-5)) is used to provide non-shared access to either a [ara::per::ReadAccessor](#page-199-4) or a

[ara::per::ReadWriteAccessor](#page-212-0) to a [File Storage](#page-11-6).

<span id="page-131-2"></span>**[SWS\_PER\_00362] Definition of API class ara::per::SharedHandle**

<span id="page-131-5"></span><span id="page-131-4"></span>class SharedHandle final {...};

Storage() and OpenKeyValueStorage().

<span id="page-131-3"></span>**[SWS\_PER\_00582] Thread-Safety of the [SharedHandle](#page-131-4)**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002](#page-26-1)

and can be passed between threads as needed.

dThe copy assignment operator ([operator=](#page-133-3)), the move assignment operator ([oper](#page-133-4)[ator=](#page-133-4)), the copy constructor ([SharedHandle](#page-132-3)), the move constructor ([SharedHan](#page-132-4)[dle](#page-132-4)), and the destructor ([~SharedHandle](#page-134-4)) for [SharedHandle](#page-131-4) shall be implemented such that all these operations can take place at the same time in different threads without risking to lose track of the usage of the contained object, which could result in

Please note: This behavior can be achieved by protecting a counter that is used internally to keep track of the currently existing copies, so that the last one destructing the [SharedHandle](#page-131-4) can safely destruct the embedded object. This is similar to how the

132 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

A SharedHandle is returned by the functions OpenFileStorage() and OpenKeyValueStorage()

It provides the abstraction that is necessary to allow thread-safe implementation of OpenFile

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140](#page-24-3)

<span id="page-132-0"></span>**8.1.4.1.1 SharedHandle::SharedHandle**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Description:* Move constructor for SharedHandle.

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Description:* Copy constructor for SharedHandle.

*Syntax:* SharedHandle (SharedHandle &&sh) noexcept;

<span id="page-132-3"></span>operators of the handle object.

*Syntax:* SharedHandle (const SharedHandle &sh) noexcept; *Parameters (in):* sh The SharedHandle object to be copied.

*Parameters (in):* sh The SharedHandle object to be moved.

**Handle**

*Kind:* function

*Exception Safety:* exception safe

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

*Thread Safety:* implementation defined

d

c

d

c

**Handle**

<span id="page-132-1"></span>**[SWS\_PER\_00367] Definition of API function ara::per::SharedHandle::Shared**

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

<span id="page-132-4"></span>The source handle object is invalidated and cannot be used anymore.

<span id="page-132-2"></span>**[SWS\_PER\_00369] Definition of API function ara::per::SharedHandle::Shared**

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

133 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

<span id="page-133-0"></span>**8.1.4.1.2 SharedHandle::operator=**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Description:* Move assignment operator for SharedHandle.

operators of the handle object.

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Description:* Copy assignment operator for SharedHandle.

d

c

d

c

<span id="page-133-1"></span>**[SWS\_PER\_00368] Definition of API function ara::per::SharedHandle::operator=** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-23-1)

The source handle object is invalidated and cannot be used anymore.

<span id="page-133-2"></span>**[SWS\_PER\_00370] Definition of API function ara::per::SharedHandle::operator=** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-23-1)

134 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* [SharedHandle](#page-131-4) & operator= (const [SharedHandle](#page-131-4) &sh) & noexcept;

*Parameters (in):* sh The SharedHandle object to be copied. *Return value:* SharedHandle & The copied SharedHandle object.

<span id="page-133-3"></span>[AP\\_00135,](#page-23-1) [RS\\_AP\\_00145,](#page-24-4) [RS\\_AP\\_00153,](#page-25-2) [RS\\_AP\\_00159](#page-25-1)

The operator bool() shall be used to check the state of a handle object before using any other

*Syntax:* [SharedHandle](#page-131-4) & operator= [\(SharedHandle](#page-131-4) &&sh) & noexcept; *Parameters (in):* sh The SharedHandle object to be moved. *Return value:* SharedHandle & The moved SharedHandle object.

<span id="page-133-4"></span>[AP\\_00135,](#page-23-1) [RS\\_AP\\_00145,](#page-24-4) [RS\\_AP\\_00153,](#page-25-2) [RS\\_AP\\_00159](#page-25-1)

<span id="page-134-0"></span>**8.1.4.1.3 SharedHandle::~SharedHandle**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4) *Syntax:* ~SharedHandle () noexcept;

*Description:* Destructor for SharedHandle.

<span id="page-134-1"></span>**8.1.4.1.4 SharedHandle::operator bool**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Syntax:* explicit operator bool () const noexcept;

(e.g. after a move operation).

**Handle**

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe *Description:* Handle state.

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

**bool**

d

c

<span id="page-134-3"></span>**[SWS\_PER\_00568] Definition of API function ara::per::SharedHandle::~Shared**

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00134,](#page-23-2) [RS\\_-](#page-24-4)

<span id="page-134-2"></span>**[SWS\_PER\_00398] Definition of API function ara::per::SharedHandle::operator**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

135 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* bool False if the handle is empty, otherwise true.

<span id="page-134-4"></span>[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

<span id="page-135-0"></span>**8.1.4.1.5 SharedHandle::Operator->**

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4) *Syntax:* T \* operator-> () noexcept;

*Description:* Non-constant arrow operator.

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Syntax:* const T \* operator-> () const noexcept;

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Description:* Constant arrow operator.

d

c

d

c

<span id="page-135-1"></span>**[SWS\_PER\_00363] Definition of API function ara::per::SharedHandle::operator->** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

<span id="page-135-2"></span>**[SWS\_PER\_00364] Definition of API function ara::per::SharedHandle::operator->** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

136 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* const T \* A constant pointer to the SharedHandle object.

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* T \* A pointer to the SharedHandle object.

<span id="page-136-0"></span>**8.1.4.1.6 SharedHandle::Operator\***

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4) *Syntax:* T & operator\* () noexcept;

*Description:* Non-constant dereference operator.

*Header file:* #include "ara/per/shared\_handle.h" *Scope:* [class ara::per::SharedHandle](#page-131-4)

*Description:* Constant dereference operator.

*Syntax:* const T & operator\* () const noexcept;

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

<span id="page-136-1"></span>**[SWS\_PER\_00402] Definition of API function ara::per::SharedHandle::operator\*** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

<span id="page-136-2"></span>**[SWS\_PER\_00403] Definition of API function ara::per::SharedHandle::operator\*** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

137 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* T & A reference to the SharedHandle object.

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* const T & A constant reference to the SharedHandle object.

<span id="page-137-0"></span>**8.1.4.2 UniqueHandle Class**

*Kind:* class

*Symbol:* UniqueHandle

*Header file:* #include "ara/per/unique\_handle.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

*Syntax:* template <typename T>

*Template param:* typename T --

<span id="page-137-1"></span>**8.1.4.2.1 UniqueHandle::UniqueHandle**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

*Description:* Move constructor for UniqueHandle.

*Syntax:* UniqueHandle (UniqueHandle &&uh) noexcept;

operators of the handle object.

*Parameters (in):* uh The UniqueHandle object to be moved.

*Description:* Handle to a ReadAccessor or ReadWriteAccessor.

OpenFileReadWrite().

d

c

**Handle**

*Kind:* function

*Exception Safety:* exception safe

*Thread Safety:* implementation defined

d

c

<span id="page-137-3"></span>**[SWS\_PER\_00359] Definition of API class ara::per::UniqueHandle**

<span id="page-137-5"></span><span id="page-137-4"></span>class UniqueHandle final {...};

A UniqueHandle is returned by the functions OpenFileReadOnly(), OpenFileWriteOnly(), and

<span id="page-137-2"></span>**[SWS\_PER\_00371] Definition of API function ara::per::UniqueHandle::Unique**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

The source handle object is invalidated and cannot be used anymore.

138 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140](#page-24-3)

<span id="page-138-2"></span>**[SWS\_PER\_00373] Definition of API function ara::per::UniqueHandle::Unique**

<span id="page-138-1"></span>**[SWS\_PER\_00372] Definition of API function ara::per::UniqueHandle::operator=** *Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-23-1)

The source handle object is invalidated and cannot be used anymore.

<span id="page-138-3"></span>**[SWS\_PER\_00374] Definition of API function ara::per::UniqueHandle::operator=**

5

139 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The operator bool() shall be used to check the state of a handle object before using any other

*Syntax:* [UniqueHandle](#page-137-4) & operator= [\(UniqueHandle](#page-137-4) &&uh) & noexcept;

*Parameters (in):* uh The UniqueHandle object to be moved. *Return value:* UniqueHandle & The moved UniqueHandle object.

[AP\\_00135,](#page-23-1) [RS\\_AP\\_00145,](#page-24-4) [RS\\_AP\\_00153,](#page-25-2) [RS\\_AP\\_00159](#page-25-1)

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

*Syntax:* UniqueHandle (const UniqueHandle &)=delete; *Description:* The copy constructor for UniqueHandle shall not be used.

**Handle**

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Kind:* function

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

<span id="page-138-0"></span>**8.1.4.2.2 UniqueHandle::operator=**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

*Description:* Move assignment operator for UniqueHandle.

operators of the handle object.

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

d

c

d

c

4

<span id="page-139-3"></span>**[SWS\_PER\_00569] Definition of API function ara::per::UniqueHandle::~Unique**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00134,](#page-23-2) [RS\\_-](#page-24-4)

<span id="page-139-2"></span>**[SWS\_PER\_00399] Definition of API function ara::per::UniqueHandle::operator**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

5

140 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* bool False if the handle is empty, otherwise true.

*Syntax:* [UniqueHandle](#page-137-4) & operator= (const [UniqueHandle](#page-137-4) &)=delete; *Description:* The copy assignment operator for UniqueHandle shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

<span id="page-139-0"></span>**8.1.4.2.3 UniqueHandle::~UniqueHandle**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4) *Syntax:* ~UniqueHandle () noexcept;

*Description:* Destructor for UniqueHandle.

<span id="page-139-1"></span>**8.1.4.2.4 UniqueHandle::operator bool**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

*Syntax:* explicit operator bool () const noexcept;

c

**Handle**

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

**bool**

4

<span id="page-140-1"></span>**[SWS\_PER\_00360] Definition of API function ara::per::UniqueHandle::operator->** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

<span id="page-140-2"></span>**[SWS\_PER\_00361] Definition of API function ara::per::UniqueHandle::operator->** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

141 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* const T \* A constant pointer to the UniqueHandle object.

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* T \* A pointer to the UniqueHandle object.

(e.g. after a move operation).

True if the handle represents a valid object of the templated class, False if the handle is empty

Using other operators than bool() of an empty handle will result in undefined behavior.

*Description:* Handle state.

<span id="page-140-0"></span>**8.1.4.2.5 UniqueHandle::Operator->**

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4) *Syntax:* T \* operator-> () noexcept;

*Description:* Non-constant arrow operator.

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

*Syntax:* const T \* operator-> () const noexcept;

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Description:* Constant arrow operator.

c

d

c

d

c

<span id="page-141-0"></span>**8.1.4.2.6 UniqueHandle::Operator\***

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4) *Syntax:* T & operator\* () noexcept;

*Description:* Non-constant dereference operator.

*Header file:* #include "ara/per/unique\_handle.h" *Scope:* [class ara::per::UniqueHandle](#page-137-4)

*Description:* Constant dereference operator.

*Syntax:* const T & operator\* () const noexcept;

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

<span id="page-141-1"></span>**[SWS\_PER\_00400] Definition of API function ara::per::UniqueHandle::operator\*** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

<span id="page-141-2"></span>**[SWS\_PER\_00401] Definition of API function ara::per::UniqueHandle::operator\*** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00002,](#page-26-1) [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2)

142 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* T & A reference to the UniqueHandle object.

[RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* const T & A constant reference to the UniqueHandle object.

The [Persistency](#page-11-2) implements an error handling based on ara::core::Result.

The errors supported by the [Persistency](#page-11-2) are listed in [Section](#page-142-2) [8.1.5.1.](#page-142-2)

*Upstream requirements:* [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00149](#page-25-0)

*Syntax:* enum class PerErrc : ara::core::ErrorDomain::CodeType {...};

<span id="page-142-4"></span>kStorageNotFound= 1 The requested Key-Value Storage or File Storage is not configured

<span id="page-142-6"></span>opening a file of the File Storage for writing or changing failed, because the Key-Value Storage or File Storage is configured

An error occurred when accessing the physical storage, e.g. because of a corrupted file system or corrupted hardware, or

<span id="page-142-8"></span>could not be established. This can happen when the internal structure of a Key-Value Storage or the metadata of a File Storage

pair, for the whole Key-Value Storage, for a single file, or for the

the whole Key-Value Storage, for a single file, or for the whole File

The operation could not be performed because no initial value is

<span id="page-142-16"></span>which is smaller than zero or greater than the current size of the

kKeyNotFound= 2 The provided key cannot be not found in the Key-Value Storage. kIllegalWriteAccess= 3 Synchronizing a Key-Value Pair of the Key-Value Storage failed, or

because of insufficient access rights. kIntegrityCorrupted= 5 The structural integrity of the Key-Value Storage or File Storage

kValidationFailed= 6 The validation of redundancy measures failed for a single key-value

kEncryptionFailed= 7 The encryption or decryption failed for a single key-value pair, for

kDataTypeMismatch= 8 The provided data type does not match the stored data type.

kResourceBusy= 10 The operation could not be performed because the resource is

kFileNotFound= 13 The requested file name cannot be not found in the File Storage.

kInvalidPosition= 15 SetPosition tried to move to a position that is not reachable (i.e.

<span id="page-142-13"></span>The physical storage space was exceeded.

<span id="page-142-12"></span><span id="page-142-7"></span>in the AUTOSAR model.

read-only.

<span id="page-142-9"></span>is corrupted.

<span id="page-142-15"></span>Storage.

<span id="page-142-11"></span>available.

file). 5

143 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

currently busy.

<span id="page-142-10"></span>whole File Storage.

<span id="page-142-3"></span>**[SWS\_PER\_00311] Definition of API enum ara::per::PerErrc**

<span id="page-142-1"></span>**8.1.5 Errors**

<span id="page-142-2"></span>**8.1.5.1 PerErrc**

*Kind:* enumeration

*Symbol:* PerErrc

*Header file:* #include "ara/per/per\_error\_domain.h"

*Underlying type:* ara::core::ErrorDomain::CodeType

<span id="page-142-5"></span>kPhysicalStorage Failure= 4

kInitValueNotAvailable=

kOutOfStorageSpace=

<span id="page-142-14"></span>9

<span id="page-142-0"></span>12

*Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

d

*Values:*

4

<span id="page-143-5"></span>size.

is free to define additional errors starting from 256.

<span id="page-143-2"></span>**[SWS\_PER\_00352] Definition of API function ara::per::GetPerDomain**

*Syntax:* constexpr const ara::core::ErrorDomain & GetPerDomain () noexcept;

144 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00159](#page-25-1)

kAuthenticationFailed=

<span id="page-143-4"></span>21

*Description:* Defines the errors for Persistency.

*Header file:* #include "ara/per/per\_error\_domain.h"

Domain &

*Description:* Returns the global PerErrorDomain object.

*Scope:* namespace ara::per

*Return value:* const ara::core::Error

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-143-1"></span>**8.1.5.2 GetPerDomain**

*Kind:* function

c

d

c

<span id="page-143-7"></span>an empty file.

<span id="page-143-8"></span>Modes is invalid.

kTooManyFiles= 19 The maximum number of files was exceeded. kQuotaExceeded= 20 The allocated storage quota was exceeded.

whole File Storage.

<span id="page-143-0"></span>kEof= 16 The Persistency user tried to read from the end of the file or from

kInvalidOpenMode= 17 Opening a file failed because the requested combination of Open

kInvalidSize= 18 SetFileSize tried to set a new size that is bigger than the current file

The enumeration values 0 - 255 are reserved for AUTOSAR assigned errors, the stack provider

<span id="page-143-3"></span>The global PerErrorDomain object.

<span id="page-143-6"></span>Calculating or checking of the MAC failed for a single key-value pair, for the whole Key-Value Storage, for a single file, or for the

<span id="page-144-0"></span>**8.1.5.3 MakeErrorCode**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-144-1"></span>**8.1.5.4 PerException Class**

*Kind:* class

<span id="page-144-5"></span>*Symbol:* PerException *Base class:* ara::core::Exception

*Description:* Creates an error code.

d

c

d

c

<span id="page-144-2"></span>**[SWS\_PER\_00351] Definition of API function ara::per::MakeErrorCode**

*Syntax:* constexpr ara::core::ErrorCode MakeErrorCode [\(PerErrc](#page-142-4) code,

<span id="page-144-3"></span>**[SWS\_PER\_00354] Definition of API class ara::per::PerException**

*Syntax:* class PerException : public ara::core::Exception {...};

145 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[AP\\_00159](#page-25-1)

*Parameters (in):* code Error code number.

*Return value:* ara::core::ErrorCode An ErrorCode object.

*Upstream requirements:* [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00127](#page-21-1)

*Header file:* #include "ara/per/per\_error\_domain.h"

*Description:* Exception type thrown by Persistency.

*Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

*Header file:* #include "ara/per/per\_error\_domain.h"

*Scope:* namespace ara::per

*Upstream requirements:* [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_-](#page-25-1)

<span id="page-144-4"></span>ara::core::ErrorDomain::SupportDataType data) noexcept;

data Vendor defined data associated with the error.

<span id="page-145-0"></span>**8.1.5.4.1 PerException::PerException**

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerException](#page-144-5)

*Parameters (in):* errorCode The error code.

check the errors returned via ara::core::Result.

*Header file:* #include "ara/per/per\_error\_domain.h"

*Description:* Defines the error domain for Persistency.

*Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

<span id="page-145-4"></span>*Symbol:* PerErrorDomain *Base class:* ara::core::ErrorDomain

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-145-1"></span>**8.1.5.5 PerErrorDomain Class**

*Kind:* class

**tion**

d

c

d

c

<span id="page-145-2"></span>**[SWS\_PER\_00355] Definition of API function ara::per::PerException::PerExcep-**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* explicit PerException (ara::core::ErrorCode errorCode) noexcept;

The error handling requires an ara::core::ErrorDomain, which can be used to

*Syntax:* class PerErrorDomain final : public ara::core::ErrorDomain {...};

146 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Description:* Construct a new Persistency exception object containing an error code.

<span id="page-145-3"></span>**[SWS\_PER\_00312] Definition of API class ara::per::PerErrorDomain**

*Upstream requirements:* [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00140](#page-24-3)

*Unique ID:* As per [ara::per::PerErrorDomain](#page-145-4) in [SWS\_CORE\_90023]

<span id="page-146-0"></span>**8.1.5.5.1 PerErrorDomain::Errc**

*Upstream requirements:* [RS\\_AP\\_00122](#page-21-2)

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-145-4)

*Description:* Alias for the error code value enumeration.

*Syntax:* using Errc = PerErrc;

<span id="page-146-1"></span>**8.1.5.5.2 PerErrorDomain::Exception**

*Upstream requirements:* [RS\\_AP\\_00122](#page-21-2)

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-145-4)

*Syntax:* using Exception = PerException; *Description:* Alias for the exception base class.

*Kind:* type alias

*Symbol:* Exception

*Kind:* type alias

*Symbol:* Errc

d

c

d

c

<span id="page-146-2"></span>**[SWS\_PER\_00411] Definition of API type ara::per::PerErrorDomain::Errc**

<span id="page-146-3"></span>**[SWS\_PER\_00412] Definition of API type ara::per::PerErrorDomain::Exception**

147 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-147-0"></span>**8.1.5.5.3 PerErrorDomain::PerErrorDomain**

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-145-4) *Syntax:* PerErrorDomain () noexcept;

*Description:* Creates a PerErrorDomain instance.

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-145-4)

*Description:* Returns the name of the error domain.

*Upstream requirements:* [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00159](#page-25-1)

**Domain**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-147-1"></span>**8.1.5.5.4 PerErrorDomain::Name**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

<span id="page-147-2"></span>**[SWS\_PER\_00313] Definition of API function ara::per::PerErrorDomain::PerError**

<span id="page-147-3"></span>**[SWS\_PER\_00314] Definition of API function ara::per::PerErrorDomain::Name**

148 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00159](#page-25-1)

<span id="page-147-4"></span>*Syntax:* const char \* Name () const noexcept override; *Return value:* const char \* The name of the error domain.

<span id="page-148-0"></span>**8.1.5.5.5 PerErrorDomain::Message**

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-145-4)

*Parameters (in):* errorCode The error code number.

*Description:* Returns the message associated with the error code.

<span id="page-148-1"></span>**8.1.5.5.6 PerErrorDomain::ThrowAsException**

*Upstream requirements:* [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121](#page-21-0)

*Header file:* #include "ara/per/per\_error\_domain.h" *Scope:* [class ara::per::PerErrorDomain](#page-145-4)

*Parameters (in):* errorCode The error to throw.

*Description:* Throws the exception associated with the error code.

<span id="page-148-5"></span>noexcept(false) override;

**main::Message**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

c

d

c

**AsException**

*Kind:* function

*Return value:* None

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

<span id="page-148-2"></span>**[SWS\_PER\_00315] Definition of API function ara::per::PerErrorDo-**

*Upstream requirements:* [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00159](#page-25-1)

<span id="page-148-4"></span>*Syntax:* const char \* Message (CodeType errorCode) const noexcept override;

<span id="page-148-3"></span>**[SWS\_PER\_00350] Definition of API function ara::per::PerErrorDomain::Throw**

*Syntax:* void ThrowAsException (const ara::core::ErrorCode &errorCode) const

149 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

exceptions are disabled in the compiler toolchain.

As per [SWS\_CORE\_10304], this function does not participate in overload resolution when C++

*Return value:* const char \* The message associated with the error code.

<span id="page-149-0"></span>**8.2 Key-Value Storage**

<span id="page-149-1"></span>**8.2.1 OpenKeyValueStorage**

*Kind:* function

[Storage](#page-11-7).

d

*Errors:*

This section lists all functions and classes that are required to operate a [Key-Value](#page-11-7)

The following functions are used to get access to a [Key-Value Storage](#page-11-7), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to

<span id="page-149-2"></span>**[SWS\_PER\_00052] Definition of API function ara::per::OpenKeyValueStorage** *Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< [SharedHandle<](#page-131-4) [KeyValueStorage](#page-154-1) > > OpenKeyValue

PerErrc::kStorageNot rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

*Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

Executable.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

5

150 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Storage (const ara::core::InstanceSpecifier &kvs) noexcept;

<span id="page-149-3"></span>ValueStorageInterface.

vendor specific error.

Found Returned if the passed InstanceSpecifier does not match any

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-1) [00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_00147,](#page-25-3)

> A Result containing a SharedHandle for the KeyValueStorage. In case of an error, it contains any of the errors defined below, or a

PersistencyKeyValueStorageInterface configured for this

get the amount of storage space allocated to the [Key-Value Storage](#page-11-7).

[RS\\_AP\\_00159](#page-25-1)

*Header file:* #include "ara/per/key\_value\_storage.h"

SharedHandle< Key ValueStorage > >

*Scope:* namespace ara::per

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

Returned if CleanUpPersistency, or ResetPersistency is currently being executed, or if RecoverKeyValueStorage or ResetKeyValue Storage is currently being executed for the same Key-Value Storage. Also, while UpdatePersistency is currently being executed, this error is returned when OpenKeyValueStorage is called outside of the callback registered via RegisterApplicationDataUpdate Callback, or if the used InstanceSpecifier differs from the one

the values that are added/updated during an implicit update of the

update of the Key-Value Storage would exceed the configured

4

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

*Description:* Opens a Key-Value Storage.

<span id="page-150-0"></span>**8.2.2 RecoverKeyValueStorage**

*Kind:* function

*Exception Safety:* exception safe

c

d

went out of scope.

[00159](#page-25-1)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* namespace ara::per

provided by the callback.

Key-Value Storage.

maximumAllowedSize.

Failed Returned if checking the MAC of stored data fails.

Persistency, RecoverKeyValueStorage, or ResetKeyValueStorage.

<span id="page-150-1"></span>**[SWS\_PER\_00333] Definition of API function ara::per::RecoverKeyValueStorage** *Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< void > RecoverKeyValueStorage (const

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

5

151 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-150-2"></span>ValueStorageInterface.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the values that are added/updated during an implicit

OpenKeyValueStorage will fail with kResourceBusy when the Key-Value Storage is currently being modified by a call from another thread to UpdatePersistency, CleanUpPersistency, Reset

Because multiple threads can access the same Key-Value Storage concurrently, the Key-Value Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be closed when all SharedHandles that refer to the same Key-Value Storage

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

4

Executable.

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the encryption of stored data fails.

currently in use.

the recovered values.

rollback\_semantics

Persistency, RecoverKeyValueStorage, or ResetKeyValueStorage.

<span id="page-151-1"></span>**[SWS\_PER\_00334] Definition of API function ara::per::ResetKeyValueStorage** *Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

5

152 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating the MAC of stored data fails.

Found Returned if the passed InstanceSpecifier does not match any

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the recovered values would exceed the configured

RecoverKeyValueStorage allows to recover a Key-Value Storage when the redundancy checks

This method does a best-effort recovery of all key-value pairs. After recovery, keys might show

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, Reset

maximumAllowedSize of the Key-Value Storage.

PersistencyKeyValueStorageInterface configured for this

Returned if UpdatePersistency, CleanUpPersistency, or Reset Persistency is currently being executed, or if ResetKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same Key-Value Storage is

PerErrc::kStorageNot rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

outdated or initial value, or might be lost.

PerErrc::kAuthentication

*Description:* Recovers a Key-ValueStorage.

fail.

[00159](#page-25-1)

*Header file:* #include "ara/per/key\_value\_storage.h"

*Scope:* namespace ara::per

<span id="page-151-0"></span>**8.2.3 ResetKeyValueStorage**

*Kind:* function

*Thread Safety:* thread-safe

*Errors:*

c

<span id="page-152-0"></span>4

ValueStorageInterface.

defined below, or a vendor specific error.

PersistencyKeyValueStorageInterface configured for this

Returned if UpdatePersistency, CleanUpPersistency, or Reset Persistency is currently being executed, or if RecoverKeyValue Storage is currently being executed for the same Key-Value Storage, or a SharedHandle of the same Key-Value Storage is

Found Returned if the passed InstanceSpecifier does not match any

Space Returned if the available physical storage space is insufficient for

ResetKeyValueStorage allows to reset a Key-Value Storage to the initial state, containing only key-value pairs which were deployed from the manifest, with their initial values. Afterwards, the

ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Executable.

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the encryption of stored data fails.

currently in use.

the initial values. rollback\_semantics

Persistency, RecoverKeyValueStorage, or ResetKeyValueStorage.

153 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating the MAC of stored data fails.

Key-Value Storage will appear as if it was newly installed from the current manifest. It will fail with kResourceBusy when the Key-Value Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, Reset

*Syntax:* ara::core::Result< void > ResetKeyValueStorage (const

PerErrc::kStorageNot rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kAuthentication

*Description:* Resets a Key-Value Storage to the initial state.

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Errors:*

c

<span id="page-153-0"></span>**8.2.4 GetCurrentKeyValueStorageSize**

*Header file:* #include "ara/per/key\_value\_storage.h"

std::uint64\_t >

PerErrc::kPhysical

*Scope:* namespace ara::per

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-153-1"></span>**8.2.5 KeyValueStorage Class**

**ageSize**

*Errors:*

c

*Kind:* function

d

<span id="page-153-2"></span>**[SWS\_PER\_00405] Definition of API function ara::per::GetCurrentKeyValueStor-**

*Upstream requirements:* [RS\\_PER\\_00017,](#page-30-2) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

[00137,](#page-24-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentKeyValueStorageSize

PerErrc::kStorageNot rollback\_semantics

*Description:* Returns the space in bytes currently occupied by a Key-Value Storage.

ject obtained from a call to [ara::per::OpenKeyValueStorage](#page-149-3).

(const ara::core::InstanceSpecifier &kvs) noexcept; *Parameters (in):* kvs The shortName path of a PortPrototype typed by a PersistencyKey

specific error.

Executable. rollback\_semantics

StorageFailure Returned if access to the physical storage fails.

no other operation on the Key-Value Storage takes place at the same time.

This section shows the methods available for a [ara::per::KeyValueStorage](#page-154-1) ob-

154 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-153-3"></span>ValueStorageInterface.

Found Returned if the passed InstanceSpecifier does not match any

The returned size includes all metadata and the space used for redundancy and backups. The returned size is only guaranteed to be accurate if the Key-Value Storage is not opened and

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-0)

A Result containing the occupied space in bytes. In case of an error, it contains any of the errors defined below, or a vendor

PersistencyKeyValueStorageInterface configured for this

<span id="page-154-4"></span>**[SWS\_PER\_00339] Definition of API class ara::per::KeyValueStorage**

d

c

d

c

d

c

**ValueStorage**

**ValueStorage**

*Kind:* function

*Kind:* function

*Kind:* class

*Header file:* #include "ara/per/key\_value\_storage.h"

<span id="page-154-0"></span>**8.2.5.1 KeyValueStorage::KeyValueStorage**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1) *Syntax:* KeyValueStorage ()=delete;

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

*Description:* The default constructor for KeyValueStorage shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* KeyValueStorage (KeyValueStorage &&kvs)=delete; *Description:* The move constructor for KeyValueStorage shall not be used.

<span id="page-154-1"></span>*Syntax:* class KeyValueStorage final {...};

*Description:* The Key-Value Storage contains a set of keys with associated values.

*Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per *Symbol:* KeyValueStorage

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140,](#page-24-3) [RS\\_AP\\_00146](#page-25-4)

<span id="page-154-3"></span>**[SWS\_PER\_00459] Definition of API function ara::per::KeyValueStorage::Key**

<span id="page-154-2"></span>**[SWS\_PER\_00322] Definition of API function ara::per::KeyValueStorage::Key**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_-](#page-24-4)

155 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146](#page-25-4)

<span id="page-155-3"></span>**[SWS\_PER\_00324] Definition of API function ara::per::KeyValueStorage::Key**

<span id="page-155-1"></span>**[SWS\_PER\_00323] Definition of API function ara::per::KeyValueStor-**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-24-4)

<span id="page-155-2"></span>**[SWS\_PER\_00325] Definition of API function ara::per::KeyValueStor-**

156 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

*Syntax:* [KeyValueStorage](#page-154-1) & operator= (const [KeyValueStorage](#page-154-1) &)=delete;

*Description:* The copy assignment operator for KeyValueStorage shall not be used.

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

*Syntax:* KeyValueStorage (const KeyValueStorage &)=delete; *Description:* The copy constructor for KeyValueStorage shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* [KeyValueStorage](#page-154-1) & operator= [\(KeyValueStorage](#page-154-1) &&kvs)=delete;

*Description:* The move assignment operator for KeyValueStorage shall not be used.

**ValueStorage**

**age::operator=**

**age::operator=**

*Kind:* function

*Kind:* function

*Kind:* function

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-155-0"></span>**8.2.5.2 KeyValueStorage::operator=**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

d

c

d

c

d

c

<span id="page-156-0"></span>**8.2.5.3 KeyValueStorage::~KeyValueStorage**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1) *Syntax:* ~KeyValueStorage () noexcept;

*Description:* Destructor for KeyValueStorage.

<span id="page-156-1"></span>**8.2.5.4 KeyValueStorage::GetAllKeys**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

() const noexcept;

ara::core::Vector< ara::core::String > >

PerErrc::kValidation

**ValueStorage**

*Kind:* function

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

**Keys**

*Errors:*

d

<span id="page-156-3"></span>**[SWS\_PER\_00050] Definition of API function ara::per::KeyValueStorage::~Key**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00134,](#page-23-2) [RS\\_-](#page-24-4)

<span id="page-156-2"></span>**[SWS\_PER\_00042] Definition of API function ara::per::KeyValueStorage::GetAll**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-1)

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::String > > GetAllKeys

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted. rollback\_semantics

5

157 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

[AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

<span id="page-156-4"></span>A Result containing a list of available keys. In case of an error, it contains any of the errors defined below, or a vendor specific error.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

4

<span id="page-157-1"></span>**[SWS\_PER\_00043] Definition of API function ara::per::KeyValueStorage::KeyEx-**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

*Syntax:* ara::core::Result< bool > KeyExists (ara::core::StringView key) const

*Return value:* ara::core::Result< bool > A Result containing true if the key could be located or false if it

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kAuthentication

is not valid anymore.

*Description:* Checks if a key-value pair exists in this Key-Value Storage.

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

below, or a vendor specific error.

Corrupted Returned if stored data cannot be read because the structural

The result is only accurate if no key-value pair is added or deleted at the same time. E.g. when a key-value pair is removed in another thread directly after this function returned "true", the result

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

158 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

couldn't. In case of an error, it contains any of the errors defined

Failed Returned if the decryption of stored data fails.

Failed Returned if checking the MAC of stored data fails.

The list of keys is only accurate if no key-value pair is added or deleted at the same time.

PerErrc::kEncryption rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

*Description:* Returns a list of all currently available keys of this Key-Value Storage.

<span id="page-157-0"></span>**8.2.5.5 KeyValueStorage::KeyExists**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-157-2"></span>noexcept;

*Parameters (in):* key The key that shall be checked.

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

c

**ists**

d

*Errors:*

c

<span id="page-158-0"></span>**8.2.5.6 KeyValueStorage::GetCurrentValueSize**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

*Parameters (in):* key The key to look up.

std::uint64\_t >

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentValueSize

PerErrc::kKeyNotFound rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

*Description:* Returns the size (in bytes) of the value assigned to a key of this Key-Value Storage.

PerErrc::kAuthentication

key-value pair.

(ara::core::StringView key) const noexcept;

specific error.

Storage.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

159 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

Corrupted Returned if stored data cannot be read because the structural

GetCurrentValueSize may be delayed by an ongoing call from another thread to RemoveAllKeys or DiscardPendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same

Failed Returned if the validity of stored data cannot be ensured.

**rentValueSize**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

*Errors:*

c

<span id="page-158-1"></span>**[SWS\_PER\_00554] Definition of API function ara::per::KeyValueStorage::GetCur-**

*Upstream requirements:* [RS\\_PER\\_00017,](#page-30-2) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-1)

<span id="page-158-2"></span>A Result containing the size of the value in bytes. In case of an error, it contains any of the errors defined below, or a vendor

Returned if the provided key does not exist in the Key-Value

<span id="page-159-0"></span>**8.2.5.7 KeyValueStorage::GetValue**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-159-3"></span><span id="page-159-2"></span>noexcept;

*Parameters (in):* key The key to look up.

*Template param:* T The type of the value that shall be retrieved.

PerErrc::kKeyNotFound rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kDataType rollback\_semantics

PerErrc::kAuthentication

pair.

*Description:* Returns the value assigned to a key of this Key-Value Storage.

*Return value:* ara::core::Result< T > A Result containing the retrieved value. In case of an error, it

Storage.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

templated type. rollback\_semantics

160 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

Mismatch Returned if the data type of stored value does not match the

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same key-value

*Syntax:* template <class T>

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

**Value**

*Errors:*

c

d

<span id="page-159-1"></span>**[SWS\_PER\_00332] Definition of API function ara::per::KeyValueStorage::Get**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

[00135,](#page-23-1) [RS\\_AP\\_00136,](#page-23-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

ara::core::Result< T > GetValue (ara::core::StringView key) const

contains any of the errors defined below, or a vendor specific error.

Returned if the provided key does not exist in the Key-Value

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-1)

<span id="page-160-0"></span>**[SWS\_PER\_00044] Definition of API function ara::per::KeyValueStorage::Get**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Storage.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

templated type. rollback\_semantics

This method should only be used to access very large values repeatedly.

161 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

Mismatch Returned if the data type of stored value does not match the

GetValue may be delayed by an ongoing call from another thread to RemoveAllKeys or Discard PendingChanges, or to SetValue, RemoveKey, RecoverKey, or ResetKey for the same key-value

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-1) [00135,](#page-23-1) [RS\\_AP\\_00136,](#page-23-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00141,](#page-24-6) [RS\\_AP\\_00159](#page-25-1)

ara::core::Result< void > GetValue (ara::core::StringView key, T

<span id="page-160-1"></span>defined below, or a vendor specific error.

Returned if the provided key does not exist in the Key-Value

**Value**

*Errors:*

c

*Kind:* function

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-160-2"></span>&value) const noexcept;

*Parameters (in):* key The key to look up. *Parameters (out):* value The retrieved value.

*Template param:* T The type of the value that shall be retrieved.

PerErrc::kKeyNotFound rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kDataType rollback\_semantics

PerErrc::kAuthentication

pair.

*Description:* Returns the value assigned to a key of this KeyValueStorage.

*Syntax:* template <class T>

*Exception Safety:* exception safe *Thread Safety:* thread-safe

<span id="page-161-0"></span>**8.2.5.8 KeyValueStorage::SetValue**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-161-3"></span>&value) noexcept;

*Template param:* T The type of the value that shall be set. *Parameters (in):* key The key to assign the value to.

value The value to store.

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kDataType rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

*Syntax:* template <class T>

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

**Value**

*Errors:*

d

<span id="page-161-1"></span>**[SWS\_PER\_00046] Definition of API function ara::per::KeyValueStorage::Set**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

[00135,](#page-23-1) [RS\\_AP\\_00136,](#page-23-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-1)

ara::core::Result< void > SetValue (ara::core::StringView key, const T

<span id="page-161-2"></span>defined below, or a vendor specific error.

Access Returned if the Key-Value Storage is configured as read- only.

Corrupted Returned if stored data cannot be written because the structural

Mismatch Returned if the data type of an already stored value does not match

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the new value would exceed the configured maximum AllowedSize of the Key-Value Storage.

Failed Returned if calculating or checking the MAC of stored data fails.

Failed Returned if the encryption or decryption of stored data fails.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

the templated type.

rollback\_semantics

5

162 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

the new value.

4

<span id="page-162-1"></span>**[SWS\_PER\_00047] Definition of API function ara::per::KeyValueStor-**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

[00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< void > RemoveKey (ara::core::StringView key)

PerErrc::kKeyNotFound rollback\_semantics

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Storage.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

rollback\_semantics

5

163 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Key, RecoverKey, or ResetKey for the same key-value pair.

If a value already exists and has the same data type as the new value, it is overwritten. If the new value has a different data type than the stored value, kDataTypeMismatch is returned. SetValue may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-1)

defined below, or a vendor specific error.

Access Returned if the Key-Value Storage is configured as read- only.

Corrupted Returned if stored data cannot be written because the structural

Failed Returned if the encryption or decryption of stored data fails.

Failed Returned if calculating or checking the MAC of stored data fails.

Returned if the provided key does not exist in the Key-Value

*Description:* Stores a key-value pair in this Key-Value Storage.

<span id="page-162-0"></span>**8.2.5.9 KeyValueStorage::RemoveKey**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-162-2"></span>noexcept;

*Parameters (in):* key The key to be removed.

PerErrc::kAuthentication

c

d

*Errors:*

**age::RemoveKey**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

4

<span id="page-163-1"></span>**[SWS\_PER\_00427] Definition of API function ara::per::KeyValueStor-**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< void > RecoverKey (ara::core::StringView key)

PerErrc::kKeyNotFound rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

Storage.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

the recovered value.

rollback\_semantics

5

164 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

Key, RecoverKey, or ResetKey for the same key-value pair.

RemoveKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1)

defined below, or a vendor specific error.

Corrupted Returned if stored data cannot be written because the structural

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the recovered value would exceed the configured

Failed Returned if calculating or checking the MAC of stored data fails.

maximumAllowedSize of the Key-Value Storage.

Failed Returned if the encryption or decryption of stored data fails.

Returned if the provided key does not exist in the Key-Value

*Description:* Removes a key and the associated value from this Key-Value Storage.

<span id="page-163-0"></span>**8.2.5.10 KeyValueStorage::RecoverKey**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

<span id="page-163-2"></span>noexcept;

*Parameters (in):* key The key to be recovered.

c

d

*Errors:*

**age::RecoverKey**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

4

might contain outdated or initial content, or might be lost.

Key, RecoverKey, or ResetKey for the same key-value pair.

<span id="page-164-1"></span>**[SWS\_PER\_00426] Definition of API function ara::per::KeyValueStorage::Reset**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< void > ResetKey (ara::core::StringView key)

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kInitValueNot rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

[AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

This method allows to recover a single key-value pair when the redundancy checks fail.

This method does a best-effort recovery of the key-value pair. After recovery, the key-value pair

RecoverKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1)

<span id="page-164-2"></span>defined below, or a vendor specific error.

Access Returned if the Key-Value Storage is configured as read- only.

Corrupted Returned if stored data cannot be written because the structural

Space Returned if the available physical storage space is insufficient for

Failed Returned if the encryption or decryption of stored data fails.

Available Returned if no intitial value was configured for this key.

the initial value.

5

165 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

rollback\_semantics

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

*Description:* Recovers a single key-value pair of this Key Value Storage.

<span id="page-164-0"></span>**8.2.5.11 KeyValueStorage::ResetKey**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

noexcept; *Parameters (in):* key The key to be reset.

> PerErrc::kQuota Exceeded

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

c

**Key**

d

*Errors:*

Returned if the initial value would exceed the configured maximum

AllowedSize of the Key-Value Storage.

ResetKey allows to reset a single key to its initial value. If the key is currently not available in the Key-Value Storage, it is re-created. Afterwards, the key-value pair will appear in both cases as if

ResetKey will fail with kInitValueNotAvailable when neither design nor deployment define an

ResetKey may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncTo Storage, or DiscardPendingChanges, or to SetValue, GetValue, GetCurrentValueSize, Remove

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-1)

<span id="page-165-2"></span>defined below, or a vendor specific error.

Access Returned if the Key-Value Storage is configured as read- only.

Corrupted Returned if stored data cannot be written because the structural

Failed Returned if the encryption or decryption of stored data fails.

Failed Returned if calculating or checking the MAC of stored data fails.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

rollback\_semantics

5

166 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating or checking the MAC of stored data fails.

4

PerErrc::kAuthentication rollback\_semantics

it was newly installed from the current manifest.

Key, RecoverKey, or ResetKey for the same key-value pair.

<span id="page-165-1"></span>**[SWS\_PER\_00048] Definition of API function ara::per::KeyValueStor-**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-1)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< void > RemoveAllKeys () noexcept;

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kAuthentication

*Description:* Resets a key of this Key-Value Storage to its initial value.

initial value for the key.

<span id="page-165-0"></span>**8.2.5.12 KeyValueStorage::RemoveAllKeys**

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

**age::RemoveAllKeys**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

c

d

*Errors:*

4

<span id="page-166-2"></span>**[SWS\_PER\_00049] Definition of API function ara::per::KeyValueStorage::SyncTo**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

RemoveAllKeys may be delayed by an ongoing call from another thread to RemoveAllKeys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, GetCurrentValueSize, Remove

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

<span id="page-166-0"></span>defined below, or a vendor specific error.

Access Returned if the Key-Value Storage is configured as read- only.

Corrupted Returned if stored data cannot be written because the structural

Space Returned if the available physical storage space is insufficient for the added/changed values.

Exceeded Returned if the added/changed values would exceed the configured

maximumAllowedSize of the Key-Value Storage.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the encryption of stored data fails.

rollback\_semantics

5

167 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating the MAC of stored data fails.

*Description:* Removes all key-value pairs and associated values from this Key-Value Storage.

Key, RecoverKey, or ResetKey.

<span id="page-166-1"></span>**8.2.5.13 KeyValueStorage::SyncToStorage**

[00159](#page-25-1)

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

*Syntax:* ara::core::Result< void > SyncToStorage () noexcept;

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

c

**Storage**

*Errors:*

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

4

<span id="page-167-1"></span>**[SWS\_PER\_00365] Definition of API function ara::per::KeyValueStorage::Discard**

*Upstream requirements:* [RS\\_PER\\_00002,](#page-26-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0)

*Syntax:* ara::core::Result< void > DiscardPendingChanges () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

RemoveKey, RecoverKey, or ResetKey.

PerErrc::kAuthentication

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

*Description:* Removes all pending changes to this Key-Value Storage since the last call to SyncToStorage()

168 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

or since this Key-Value Storage was opened using OpenKeyValueStorage().

DiscardPendingChanges, SetValue, RemoveKey, RecoverKey, or ResetKey.

SyncToStorage may be delayed by an ongoing call from another thread to RemoveAllKeys,

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

<span id="page-167-2"></span>defined below, or a vendor specific error.

Corrupted Returned if stored data cannot be read because the structural

DiscardPendingChanges may be delayed by an ongoing call from another thread to RemoveAll Keys, SyncToStorage, DiscardPendingChanges, SetValue, GetValue, GetCurrentValueSize,

Failed Returned if the validity of stored data cannot be ensured.

*Description:* Flushes changed key-value pairs of the Key-Value Storage to the physical storage.

<span id="page-167-0"></span>**8.2.5.14 KeyValueStorage::DiscardPendingChanges**

[00159](#page-25-1)

*Header file:* #include "ara/per/key\_value\_storage.h" *Scope:* [class ara::per::KeyValueStorage](#page-154-1)

c

d

*Errors:*

c

**PendingChanges**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

This section lists all functions and classes that are required to operate a [File Stor-](#page-11-6)

The following functions are used to get access to a [File Storage](#page-11-6), to recover as much as possible after it was corrupted, to reset it to the deployed defaults, and to get the amount of storage space allocated to the [File Storage](#page-11-6). In addition, operators are present to combine the [ara::per::OpenMode](#page-172-5) values passed as [mode](#page-189-2) to the

<span id="page-168-2"></span>**[SWS\_PER\_00116] Definition of API function ara::per::OpenFileStorage**

[00144,](#page-24-5) [RS\\_AP\\_00147,](#page-25-3) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< [SharedHandle<](#page-131-4) [FileStorage](#page-178-2) > > OpenFileStorage (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

PerErrc::kStorageNot rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

specific error.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

5

169 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Found Returned if the passed InstanceSpecifier does not match any

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-24-5)

> <span id="page-168-3"></span>A Result containing a SharedHandle for the File Storage. In case of an error, it contains any of the errors defined below, or a vendor

PersistencyFileStorageInterface configured for this Executable.

<span id="page-168-0"></span>**8.3 File Storage**

[OpenFile\\*](#page-189-1) functions.

<span id="page-168-1"></span>**8.3.1 OpenFileStorage**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/per/file\_storage.h" *Scope:* namespace ara::per

> SharedHandle< File Storage > >

[age](#page-11-6).

d

*Errors:*

Returned if CleanUpPersistency, or ResetPersistency is currently being executed, or if RecoverAllFiles or ResetAllFiles is currently being executed for the same File Storage. Also, while Update Persistency is currently being executed, this error is returned when OpenFileStorage is called outside of the callback registered via RegisterApplicationDataUpdateCallback, or if the used Instance Specifier differs from the one provided by the callback.

the files that are added/updated during an implicit update of the File

Returned if the files that are added during an implicit update of the File Storage would exceed the configured maxNumberOfFiles.

update of the File Storage would exceed the configured maximum

4

Storage.

AllowedSize.

Failed Returned if checking the MAC of stored data fails.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the files that are added/updated during an implicit

OpenFileStorage will fail with kResourceBusy when the File Storage is currently being modified by a call from another thread to UpdatePersistency, CleanUpPersistency, ResetPersistency,

Because multiple threads can access the same File Storage concurrently, the File Storage might not be closed when the SharedHandle returned by this function goes out of scope. It will only be

[RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0) [AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_-](#page-24-1)

closed when all SharedHandles that refer to the same File Storage went out of scope.

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

<span id="page-169-1"></span>**[SWS\_PER\_00335] Definition of API function ara::per::RecoverAllFiles**

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

<span id="page-169-2"></span>Specifier &fs) noexcept;

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1)

*Syntax:* ara::core::Result< void > RecoverAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface. 5

170 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

RecoverAllFiles, or ResetAllFiles.

*Description:* Opens a File Storage.

<span id="page-169-0"></span>**8.3.2 RecoverAllFiles**

*Kind:* function

*Header file:* #include "ara/per/file\_storage.h" *Scope:* namespace ara::per

c

4 *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

PerErrc::kStorageNot rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

RecoverAllFiles, or ResetAllFiles.

initial content, or might be lost.

*Description:* Recovers a File Storage, including all files.

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Errors:*

c

defined below, or a vendor specific error.

PersistencyFileStorageInterface configured for this Executable.

Returned if UpdatePersistency, CleanUpPersistency, or Reset Persistency is currently being executed, or if ResetAllFiles is currently being executed for the same File Storage, or a Shared

Handle of the same File Storage is currently in use.

Space Returned if the available physical storage space is insufficient for

maximumAllowedSize of the File Storage.

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, ResetPersistency,

This method does a best-effort recovery of all files. After recovery, files might show outdated or

Exceeded Returned if the recovered files would exceed the configured

Found Returned if the passed InstanceSpecifier does not match any

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the encryption of stored data fails.

the recovered files.

rollback\_semantics

RecoverAllFiles recovers a File Storage when the redundancy checks fail.

171 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating the MAC of stored data fails.

<span id="page-171-0"></span>**8.3.3 ResetAllFiles**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/per/file\_storage.h" *Scope:* namespace ara::per

d

*Errors:*

c

<span id="page-171-1"></span>**[SWS\_PER\_00336] Definition of API function ara::per::ResetAllFiles**

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

Specifier &fs) noexcept;

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_PER\\_00010,](#page-28-1)

*Syntax:* ara::core::Result< void > ResetAllFiles (const ara::core::Instance

*Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

PerErrc::kStorageNot rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

if it was newly installed from the current manifest.

RecoverAllFiles, or ResetAllFiles.

PerErrc::kAuthentication

*Description:* Resets a File Storage, including all files.

[RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_-](#page-22-0) [AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00137,](#page-24-0) [RS\\_AP\\_-](#page-24-1)

<span id="page-171-2"></span>defined below, or a vendor specific error.

PersistencyFileStorageInterface configured for this Executable.

Returned if UpdatePersistency, CleanUpPersistency, or Reset Persistency is currently being executed, or if RecoverAllFiles is currently being executed for the same File Storage, or a Shared

Handle of the same File Storage is currently in use.

Space Returned if the available physical storage space is insufficient for

Found Returned if the passed InstanceSpecifier does not match any

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the encryption of stored data fails.

the initial files. rollback\_semantics

172 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating the MAC of stored data fails.

ResetAllFiles resets a File Storage to the initial state, containing only the files which were deployed from the manifest, with their initial content. Afterwards, the File Storage will appear as

It will fail with kResourceBusy when the File Storage is currently open, or when it is modified by a call from another thread to UpdatePersistency, CleanUpPersistency, ResetPersistency,

<span id="page-172-0"></span>**8.3.4 GetCurrentFileStorageSize**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/per/file\_storage.h" *Scope:* namespace ara::per

std::uint64\_t >

PerErrc::kPhysical

*Description:* Returns the space in bytes currently occupied by a File Storage.

<span id="page-172-3"></span>**[SWS\_PER\_00147] Definition of API enum ara::per::OpenMode**

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143](#page-24-2)

<span id="page-172-5"></span>5

173 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Size**

d

*Errors:*

c

d

<span id="page-172-1"></span>**8.3.5 OpenMode**

*Kind:* enumeration

*Symbol:* OpenMode

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

<span id="page-172-2"></span>**[SWS\_PER\_00406] Definition of API function ara::per::GetCurrentFileStorage**

*Upstream requirements:* [RS\\_PER\\_00017,](#page-30-2) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

[00137,](#page-24-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentFileStorageSize (const ara::core::InstanceSpecifier &fs) noexcept; *Parameters (in):* fs The shortName path of a PortPrototype typed by a PersistencyFile StorageInterface.

PerErrc::kStorageNot rollback\_semantics

specific error.

rollback\_semantics

StorageFailure Returned if access to the physical storage fails.

other operation on the File Storage takes place at the same time.

Found Returned if the passed InstanceSpecifier does not match any

The returned size includes all metadata and the space used for redundancy and backups. The returned size is only guaranteed to be accurate if the File Storage is not opened and no

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-0)

<span id="page-172-4"></span>A Result containing the occupied space in bytes. In case of an error, it contains any of the errors defined below, or a vendor

PersistencyFileStorageInterface configured for this Executable.

Sets the seek position to the beginning of the file when the file is opened. This mode cannot be combined with kAtTheEnd.

<span id="page-173-4"></span><span id="page-173-3"></span>This mode cannot be combined with kAtTheBeginning or kTruncate.

kAtTheEnd= 1 << 1 Sets the seek position to the end of the file when the file is opened.

kTruncate= 1 << 2 Removes existing content when the file is opened. This mode cannot be combined with kAtTheEnd.

kAppend= 1 << 3 Append to the end. Always seeks to the end of the file before

The values can be combined (using | and |=) as long as they do not contradict each other.

4

<span id="page-173-5"></span>writing.

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* constexpr [OpenMode](#page-172-5) operator| [\(OpenMode](#page-172-5) left, [OpenMode](#page-172-5) right);

right Second OpenMode modifiers.

174 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Syntax:* enum class OpenMode : std::uint32\_t {...}; kAtTheBeginning= 1 <<

*Description:* This enumeration defines how a file shall be opened.

<span id="page-173-1"></span>**[SWS\_PER\_00144] Definition of API function ara::per::operator|**

<span id="page-173-0"></span>**8.3.6 operator| for FileStorage::OpenMode**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* namespace ara::per

<span id="page-173-6"></span>[AP\\_00121](#page-21-0)

*Parameters (in):* left First OpenMode modifiers.

*Description:* Merges two OpenMode modifiers into one.

*Return value:* OpenMode returns Merged OpenMode modifiers.

*Underlying type:* std::uint32\_t

*Values:*

c

d

c

*Kind:* function

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

<span id="page-173-2"></span>0

<span id="page-174-0"></span>**8.3.7 operator|= for FileStorage::OpenMode**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* namespace ara::per

d

c

d

*Values:*

c

*Kind:* function

*Exception Safety:* not exception safe *Thread Safety:* thread-safe

<span id="page-174-1"></span>**8.3.8 FileCreationState**

*Kind:* enumeration

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per *Symbol:* FileCreationState *Underlying type:* std::uint32\_t

2

5

kCreatedDuring Installation= 1

kCreatedDuring Recovery= 4

kCreatedDuringUpdate=

kCreatedByApplication=

*Description:* This enumeration describes how and when a file was created.

<span id="page-174-4"></span>[AP\\_00121](#page-21-0)

*Parameters (in):* left Left OpenMode modifiers.

*Description:* Merges an OpenMode modifier into this OpenMode.

*Return value:* OpenMode & returns The modified OpenMode.

<span id="page-174-2"></span>**[SWS\_PER\_00434] Definition of API function ara::per::operator|=**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* [OpenMode](#page-172-5) & operator|= [\(OpenMode](#page-172-5) &left, const [OpenMode](#page-172-5) &right);

right Right OpenMode modifiers.

<span id="page-174-3"></span>**[SWS\_PER\_00435] Definition of API enum ara::per::FileCreationState**

*Syntax:* enum class FileCreationState : std::uint32\_t {...};

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143](#page-24-2)

<span id="page-174-5"></span>The file was created by Persistency after installation of the Adaptive

The file was created by Persistency during an update.

The file was re-created by Persistency after a corruption was

Application or after ResetPersistency.

kCreatedDuringReset= 3 The file was re-created due to a call to ResetFile or ResetAllFiles.

The file was created by the Persistency user.

detected.

175 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-175-5"></span>The file was last modified by Persistency during an update.

The file was last modified by Persistency due to a call to ResetFile

The file was last modified by Persistency after a corruption was

The file was last modified by the Persistency user.

<span id="page-175-0"></span>**8.3.9 FileModificationState**

*Kind:* enumeration

*Underlying type:* std::uint32\_t

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per *Symbol:* FileModificationState

2

3

5

d

*Values:*

c

d

c

<span id="page-175-1"></span>**8.3.10 FileInfo**

*Kind:* struct

<span id="page-175-4"></span>*Symbol:* FileInfo

<span id="page-175-2"></span>**[SWS\_PER\_00436] Definition of API enum ara::per::FileModificationState** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143](#page-24-2)

*Syntax:* enum class FileModificationState : std::uint32\_t {...};

or ResetAllFiles.

detected.

kModifiedDuringUpdate=

kModifiedDuringReset=

kModifiedByApplication=

*Description:* This enumeration describes how and when a file was last modified.

<span id="page-175-3"></span>**[SWS\_PER\_00437] Definition of API class ara::per::FileInfo**

*Description:* This structure contains additional information on a file returned by GetFileInfo.

176 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122](#page-21-2)

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

*Syntax:* struct FileInfo {...};

kModifiedDuring Recovery= 4

<span id="page-176-0"></span>**8.3.10.1 FileInfo.creationTime**

*Kind:* variable

<span id="page-176-4"></span>*Symbol:* creationTime *Type:* std::uint64\_t

d

c

d

c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [struct ara::per::FileInfo](#page-175-4)

*Syntax:* std::uint64\_t creationTime;

<span id="page-176-1"></span>**8.3.10.2 FileInfo.modificationTime**

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [struct ara::per::FileInfo](#page-175-4)

*Syntax:* std::uint64\_t modificationTime;

*Kind:* variable

<span id="page-176-5"></span>*Symbol:* modificationTime *Type:* std::uint64\_t

<span id="page-176-2"></span>**[SWS\_PER\_00441] Definition of API variable ara::per::FileInfo::creationTime**

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was created.

<span id="page-176-3"></span>**[SWS\_PER\_00442] Definition of API variable ara::per::FileInfo::modificationTime**

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last modified.

177 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-177-0"></span>**8.3.10.3 FileInfo.accessTime**

*Kind:* variable

<span id="page-177-4"></span>*Symbol:* accessTime *Type:* std::uint64\_t

d

c

d

c

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [struct ara::per::FileInfo](#page-175-4)

*Syntax:* std::uint64\_t accessTime;

<span id="page-177-1"></span>**8.3.10.4 FileInfo.fileCreationState**

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [struct ara::per::FileInfo](#page-175-4)

*Syntax:* FileCreationState fileCreationState; *Description:* Information on how and by whom the file was created.

*Kind:* variable

<span id="page-177-5"></span>*Symbol:* fileCreationState *Type:* [FileCreationState](#page-174-5)

<span id="page-177-2"></span>**[SWS\_PER\_00443] Definition of API variable ara::per::FileInfo::accessTime**

*Description:* Time in nanoseconds since midnight 1970-01-01 UTC at which the file was last accessed.

<span id="page-177-3"></span>**[SWS\_PER\_00444] Definition of API variable ara::per::FileInfo::fileCreationState**

178 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-178-0"></span>**8.3.10.5 FileInfo.fileModificationState**

*Upstream requirements:* [RS\\_PER\\_00004](#page-27-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [struct ara::per::FileInfo](#page-175-4)

*Syntax:* FileModificationState fileModificationState; *Description:* Information on how and by whom the file was last modified.

obtained from a call to [ara::per::OpenFileStorage](#page-168-3).

<span id="page-178-3"></span>**[SWS\_PER\_00340] Definition of API class ara::per::FileStorage**

*Description:* The File Storage contains a set of files identified by their file names.

<span id="page-178-5"></span>*Symbol:* fileModificationState *Type:* [FileModificationState](#page-175-5)

*Kind:* variable

<span id="page-178-1"></span>**8.3.11 FileStorage Class**

*Kind:* class

<span id="page-178-2"></span>*Symbol:* FileStorage

*Header file:* #include "ara/per/file\_storage.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

*Syntax:* class FileStorage final {...};

**State**

d

c

d

c

<span id="page-178-4"></span>**[SWS\_PER\_00445] Definition of API variable ara::per::FileInfo::fileModification**

This section shows the methods available for a [ara::per::FileStorage](#page-178-2) object

179 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00140,](#page-24-3) [RS\\_AP\\_00146](#page-25-4)

<span id="page-179-0"></span>**8.3.11.1 FileStorage::FileStorage**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2) *Syntax:* FileStorage ()=delete;

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

*Syntax:* FileStorage (FileStorage &&fs)=delete; *Description:* The move constructor for FileStorage shall not be used.

*Description:* The default constructor for FileStorage shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

*Syntax:* FileStorage (const FileStorage &)=delete; *Description:* The copy constructor for FileStorage shall not be used.

*Kind:* function

*Kind:* function

*Kind:* function

d

c

d

c

d

c

<span id="page-179-3"></span>**[SWS\_PER\_00460] Definition of API function ara::per::FileStorage::FileStorage**

<span id="page-179-1"></span>**[SWS\_PER\_00326] Definition of API function ara::per::FileStorage::FileStorage** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_-](#page-24-4)

<span id="page-179-2"></span>**[SWS\_PER\_00328] Definition of API function ara::per::FileStorage::FileStorage**

180 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146](#page-25-4)

<span id="page-180-0"></span>**8.3.11.2 FileStorage::operator=**

*Kind:* function

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

<span id="page-180-1"></span>**8.3.11.3 FileStorage::~FileStorage**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2) *Syntax:* ~FileStorage () noexcept;

*Description:* Destructor for FileStorage.

d

c

d

c

d

c

<span id="page-180-2"></span>**[SWS\_PER\_00327] Definition of API function ara::per::FileStorage::operator=** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-24-4)

<span id="page-180-3"></span>**[SWS\_PER\_00329] Definition of API function ara::per::FileStorage::operator=** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

<span id="page-180-4"></span>**[SWS\_PER\_00330] Definition of API function ara::per::FileStorage::~FileStorage** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00134,](#page-23-2) [RS\\_-](#page-24-4)

181 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* [FileStorage](#page-178-2) & operator= [\(FileStorage](#page-178-2) &&fs)=delete; *Description:* The move assignment operator for FileStorage shall not be used.

*Syntax:* [FileStorage](#page-178-2) & operator= (const [FileStorage](#page-178-2) &)=delete; *Description:* The copy assignment operator for FileStorage shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

<span id="page-181-0"></span>**8.3.11.4 FileStorage::GetAllFileNames**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

[00159](#page-25-1)

ara::core::Vector< ara::core::String > >

PerErrc::kAuthentication

Names () const noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

*Description:* Returns a list of all currently available file names of this File Storage.

**Names**

*Errors:*

c

d

<span id="page-181-1"></span>**[SWS\_PER\_00110] Definition of API function ara::per::FileStorage::GetAllFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-1)

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::String > > GetAllFile

specific error.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

182 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

The list of file names is only accurate if no file is added or deleted at the same time.

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

<span id="page-181-2"></span>A Result containing a list of available file names. In case of an error, it contains any of the errors defined below, or a vendor

<span id="page-182-0"></span>**8.3.11.5 FileStorage::DeleteFile**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

<span id="page-182-2"></span>noexcept;

d

*Errors:*

c

<span id="page-182-1"></span>**[SWS\_PER\_00111] Definition of API function ara::per::FileStorage::DeleteFile** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< void > DeleteFile (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kFileNotFound rollback\_semantics

PerErrc::kAuthentication

*Description:* Deletes a file from this File Storage.

Name of a configured file.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be written because the structural

same file name is currently being executed.

Failed Returned if calculating or checking the MAC of stored data fails.

Returned if the file is open, or if RecoverFile or ResetFile with the

Returned if the provided file does not exist in the File Storage.

Failed Returned if the encryption or decryption of stored data fails.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

rollback\_semantics

This operation will fail with kResourceBusy when the file is currently open.

183 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

defined below, or a vendor specific error.

[00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_-](#page-23-1)

<span id="page-183-0"></span>**8.3.11.6 FileStorage::FileExists**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

*Errors:*

c

[00159](#page-25-1)

const noexcept;

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

<span id="page-183-1"></span>**[SWS\_PER\_00112] Definition of API function ara::per::FileStorage::FileExists** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< bool > FileExists (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< bool > A Result containing true if the file could be located or false if it

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kAuthentication

*Description:* Checks if a file exists in this File Storage.

anymore.

<span id="page-183-2"></span>Name of a configured file.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

184 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

below, or a vendor specific error.

Corrupted Returned if stored data cannot be read because the structural

The result is only accurate if no file is added or deleted at the same time. E.g. when a file is removed in another thread directly after this function returned "true", the result is not valid

Failed Returned if the validity of stored data cannot be ensured.

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

couldn't. In case of an error, it contains any of the errors defined

<span id="page-184-0"></span>**8.3.11.7 FileStorage::RecoverFile**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

<span id="page-184-2"></span>noexcept;

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

*Errors:*

c

<span id="page-184-1"></span>**[SWS\_PER\_00337] Definition of API function ara::per::FileStorage::RecoverFile** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< void > RecoverFile (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kFileNotFound rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

or initial content, or might be lost.

*Description:* Recovers a file of this File Storage.

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1)

[AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

Name of a configured file.

StorageFailure Returned if access to the physical storage fails.

the recovered file.

rollback\_semantics

This method allows to recover a single file when the redundancy checks fail.

It will fail with kResourceBusy when the file is currently open.

185 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the encryption or decryption of stored data fails.

defined below, or a vendor specific error.

same file name is currently being executed.

maximumAllowedSize of the File Storage.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the recovered file would exceed the configured

Failed Returned if calculating or checking the MAC of stored data fails.

This method does a best-effort recovery of the file. After recovery, the file might show outdated

Returned if the file is open, or if DeleteFile or ResetFile with the

Returned if the provided file does not exist in the File Storage.

<span id="page-185-0"></span>**8.3.11.8 FileStorage::ResetFile**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

<span id="page-185-2"></span>noexcept;

d

*Errors:*

c

<span id="page-185-1"></span>**[SWS\_PER\_00338] Definition of API function ara::per::FileStorage::ResetFile** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00009,](#page-28-3) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< void > ResetFile (ara::core::StringView fileName)

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kInitValueNot rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Description:* Resets a file of this File Storage to its initial content.

installed from the current manifest.

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1)

[AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

Name of a configured file.

StorageFailure Returned if access to the physical storage fails.

the initial file.

rollback\_semantics

when neither design nor deployment define an initial content for the file.

186 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the encryption or decryption of stored data fails.

Available Returned if no intitial value was configured for this file.

defined below, or a vendor specific error.

same file name is currently being executed.

maxNumberOfFiles when the file is restored.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the initial file would exceed the configured maximum AllowedSize of the File Storage.

Failed Returned if calculating or checking the MAC of stored data fails.

ResetFile allows to reset a single file to its initial content. If the file is currently not available in the File Storage, it is re-created. Afterwards, the file will appear in both cases as if it was newly

It will fail with kResourceBusy when the file is currently open, and with kInitValueNotAvailable

Returned if the file is open, or if DeleteFile or RecoverFile with the

Returned if the number of files would get larger than the configured

<span id="page-186-0"></span>**8.3.11.9 FileStorage::GetCurrentFileSize**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

std::uint64\_t >

PerErrc::kFileNotFound

**FileSize**

*Errors:*

c

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

<span id="page-186-1"></span>**[SWS\_PER\_00407] Definition of API function ara::per::FileStorage::GetCurrent**

*Upstream requirements:* [RS\\_PER\\_00017,](#page-30-2) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

(ara::core::StringView fileName) const noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

specific error.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

Corrupted Returned if stored data cannot be read because the structural

The returned size might be inaccurate if any of the instances of a file is invalid or if another

<span id="page-186-2"></span>Name of a configured file.

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< std::uint64\_t > GetCurrentFileSize

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

operation on the file takes place at the same time.

*Description:* Returns the space in bytes currently occupied by the content of a file of this File Storage.

187 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-1)

A Result containing the occupied space in bytes. In case of an error, it contains any of the errors defined below, or a vendor

Returned if the provided file does not exist in the File Storage.

<span id="page-187-0"></span>**8.3.11.10 FileStorage::GetFileInfo**

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

Info >

*Return value:* ara::core::Result< File

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Kind:* function

d

*Errors:*

c

<span id="page-187-1"></span>**[SWS\_PER\_00438] Definition of API function ara::per::FileStorage::GetFileInfo** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

*Syntax:* ara::core::Result< [FileInfo](#page-175-4) > GetFileInfo (ara::core::StringView file

*Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kEncryption rollback\_semantics

<span id="page-187-2"></span>Name of a configured file.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails. rollback\_semantics

188 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Corrupted Returned if stored data cannot be read because the structural

The returned FileInfo struct contains information about the times when the file was created, last modified, and last accessed, and about how and by whom the file was created and last modified. The modificationTime, accessTime, and fileModificationState returned in the FileInfo are only

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

Name) const noexcept;

PerErrc::kFileNotFound

*Description:* Returns additional information on a file of this File Storage.

accurate if the file is currently not open.

[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-1)

A Result containing a FileInfo struct. In case of an error, it contains any of the errors defined below, or a vendor specific error.

Returned if the provided file does not exist in the File Storage.

<span id="page-188-0"></span>**8.3.11.11 FileStorage::OpenFileReadWrite**

[00159](#page-25-1)

UniqueHandle< Read WriteAccessor > >

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

**ReadWrite**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

*Errors:*

<span id="page-188-1"></span>**[SWS\_PER\_00375] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadWriteAccessor](#page-212-0) > > OpenFileRead Write (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

error.

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kAuthentication

<span id="page-188-2"></span>Name of a configured file.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be read because the structural

Space Returned if the available physical storage space is insufficient for a

maxNumberOfFiles when the file is created.

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

new file.

5

189 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the number of files would get larger than the configured

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

4

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-189-0"></span>**[SWS\_PER\_00113] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadWriteAccessor](#page-212-0) > > OpenFileRead

error.

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kInvalidOpen

Mode

<span id="page-189-2"></span>mode Mode with which the file shall be opened.

Write (ara::core::StringView fileName, [OpenMode](#page-172-5) mode) noexcept; fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be read because the structural

Space Returned if the available physical storage space is insufficient for a

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

new file.

5

190 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

rollback\_semantics

The file is opened with the seek position set to the beginning (corresponding to kAtThe

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

> <span id="page-189-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

> Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

*Description:* Opens a file of this File Storage for reading and writing.

If the file does not exist, it is created.

Beginning).

[00159](#page-25-1)

UniqueHandle< Read WriteAccessor > >

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

c

d

**ReadWrite**

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

Returned if the passed mode contains an invalid combination of

Returned if the number of files would get larger than the configured

maxNumberOfFiles when the file is created.

If not otherwise specified by the provided mode, the file is opened with the seek position set to

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

Write (ara::core::StringView fileName, [OpenMode](#page-172-5) mode, ara::core::Span<

<span id="page-190-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

4

modes.

Failed Returned if checking the MAC of stored data fails.

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-190-0"></span>**[SWS\_PER\_00429] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadWriteAccessor](#page-212-0) > > OpenFileRead

mode Mode with which the file shall be opened.

error.

buffer Memory to be used for block-wise reading/writing.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted. rollback\_semantics

5

191 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

ara::core::Byte > buffer) noexcept;

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

*Description:* Opens a file of this File Storage for reading and writing with a defined mode.

If the file does not exist, it is created.

[00159](#page-25-1)

UniqueHandle< Read WriteAccessor > >

PerErrc::kValidation

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

c

d

**ReadWrite**

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

the beginning (corresponding to kAtTheBeginning).

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the number of files would get larger than the configured

4

new file.

modes.

Failed Returned if checking the MAC of stored data fails.

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-191-1"></span>**[SWS\_PER\_00376] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadAccessor](#page-199-4) > > OpenFileReadOnly (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

<span id="page-191-2"></span>5

192 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Name of a configured file.

Failed Returned if the decryption of stored data fails.

Space Returned if the available physical storage space is insufficient for a

Mode Returned if the passed mode contains an invalid combination of

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadWriteAccessor to implement block-wise reading

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

maxNumberOfFiles when the file is created.

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kInvalidOpen rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

*Description:* Opens a file of this File Storage for reading and writing with a user provided buffer.

the beginning (corresponding to kAtTheBeginning).

If the file does not exist, it is created.

<span id="page-191-0"></span>**8.3.11.12 FileStorage::OpenFileReadOnly**

[00159](#page-25-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

c

d

**ReadOnly**

*Kind:* function

and writing to speed up multiple small accesses to the file.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the provided file does not exist in the File Storage.

4

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-192-0"></span>**[SWS\_PER\_00114] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadAccessor](#page-199-4) > > OpenFileReadOnly

(ara::core::StringView fileName, [OpenMode](#page-172-5) mode) noexcept;

mode Mode with which the file shall be opened.

error.

5

193 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

> <span id="page-192-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Failed Returned if checking the MAC of stored data fails.

The file is opened with the seek position set to the beginning (corresponding to kAtThe

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

error.

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kFileNotFound rollback\_semantics

PerErrc::kAuthentication

*Description:* Opens a file of this File Storage for reading.

[00159](#page-25-1)

UniqueHandle< Read Accessor > >

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

Beginning).

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Errors:*

c

d

**ReadOnly**

*Parameters (in):*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe

UniqueHandle< Read Accessor > >

4

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

Corrupted Returned if stored data cannot be read because the structural

Mode Returned if the passed mode contains an invalid combination of

If not otherwise specified by the provided mode, the file is opened with the seek position set to

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

(ara::core::StringView fileName, [OpenMode](#page-172-5) mode, ara::core::Span<

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the provided file does not exist in the File Storage.

Failed Returned if the validity of stored data cannot be ensured.

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kFileNotFound rollback\_semantics

PerErrc::kInvalidOpen rollback\_semantics

the beginning (corresponding to kAtTheBeginning).

PerErrc::kAuthentication

[00159](#page-25-1)

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

*Description:* Opens a file of this File Storage for reading with a defined mode.

modes.

rollback\_semantics

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-193-0"></span>**[SWS\_PER\_00430] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadAccessor](#page-199-4) > > OpenFileReadOnly

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise reading. 5

194 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-193-1"></span>ara::core::Byte > buffer) noexcept;

Failed Returned if checking the MAC of stored data fails.

*Thread Safety:* thread-safe

*Errors:*

c

d

**ReadOnly**

*Parameters (in):*

*Kind:* function

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the provided file does not exist in the File Storage.

4

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

Corrupted Returned if stored data cannot be read because the structural

Mode Returned if the passed mode contains an invalid combination of

If not otherwise specified by the provided mode, the file is opened with the seek position set to

The provided buffer will be used by the ReadAccessor to implement block-wise reading to speed

Failed Returned if the validity of stored data cannot be ensured.

error.

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kFileNotFound rollback\_semantics

PerErrc::kInvalidOpen rollback\_semantics

*Description:* Opens a file of this File Storage for reading with a user provided buffer.

up multiple small accesses to the file.

the beginning (corresponding to kAtTheBeginning).

PerErrc::kAuthentication

modes.

rollback\_semantics

The file will be closed when the returned UniqueHandle goes out of scope.

195 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if checking the MAC of stored data fails.

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

*Errors:*

c

UniqueHandle< Read Accessor > >

<span id="page-195-0"></span>**8.3.11.13 FileStorage::OpenFileWriteOnly**

[00159](#page-25-1)

UniqueHandle< Read WriteAccessor > >

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

**WriteOnly**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

d

*Errors:*

<span id="page-195-2"></span>**[SWS\_PER\_00377] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadWriteAccessor](#page-212-0) > > OpenFileWrite Only (ara::core::StringView fileName) noexcept; *Parameters (in):* fileName File name of the file. May correspond to the PersistencyFile.file

error.

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kAuthentication

<span id="page-195-1"></span>Name of a configured file.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be read because the structural

Space Returned if the available physical storage space is insufficient for a

maxNumberOfFiles when the file is created.

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

new file.

5

196 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the number of files would get larger than the configured

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

4

<span id="page-196-0"></span>**[SWS\_PER\_00115] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadWriteAccessor](#page-212-0) > > OpenFileWrite

error.

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kInvalidOpen

Mode

mode Mode with which the file shall be opened.

Only (ara::core::StringView fileName, [OpenMode](#page-172-5) mode) noexcept; fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be read because the structural

Space Returned if the available physical storage space is insufficient for a

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted.

Failed Returned if the decryption of stored data fails.

new file.

5

197 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

rollback\_semantics

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

> <span id="page-196-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

> Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

The file will be closed when the returned UniqueHandle goes out of scope.

The file is truncated (corresponding to kTruncate).

If the file does not exist, it is created.

*Description:* Opens a file of this File Storage for writing.

[00159](#page-25-1)

UniqueHandle< Read WriteAccessor > >

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

c

d

**WriteOnly**

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

Returned if the passed mode contains an invalid combination of

Returned if the number of files would get larger than the configured

maxNumberOfFiles when the file is created.

[RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_-](#page-22-1) [AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00144,](#page-24-5) [RS\\_AP\\_-](#page-25-1)

Only (ara::core::StringView fileName, [OpenMode](#page-172-5) mode, ara::core::Span<

fileName File name of the file. May correspond to the PersistencyFile.file Name of a configured file.

Access Returned if the File Storage is configured as read-only.

Corrupted Returned if stored data cannot be read because the structural

Failed Returned if the validity of stored data cannot be ensured.

StorageFailure Returned if access to the physical storage fails.

integrity is corrupted. rollback\_semantics

5

198 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-197-1"></span>A Result containing a UniqueHandle for the file. In case of an error, it contains any of the errors defined below, or a vendor specific

4

modes.

Failed Returned if checking the MAC of stored data fails.

The file will be closed when the returned UniqueHandle goes out of scope.

<span id="page-197-0"></span>**[SWS\_PER\_00431] Definition of API function ara::per::FileStorage::OpenFile**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_PER\\_00010,](#page-28-1) [RS\\_AP\\_00119,](#page-19-2)

*Syntax:* ara::core::Result< [UniqueHandle<](#page-137-4) [ReadWriteAccessor](#page-212-0) > > OpenFileWrite

mode Mode with which the file shall be opened.

buffer Memory to be used for block-wise writing.

error.

ara::core::Byte > buffer) noexcept;

PerErrc::kIllegalWrite rollback\_semantics

PerErrc::kPhysical rollback\_semantics

PerErrc::kIntegrity rollback\_semantics

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

*Description:* Opens a file of this File Storage for writing with a defined mode.

If the file does not exist, it is created.

Truncate).

[00159](#page-25-1)

UniqueHandle< Read WriteAccessor > >

PerErrc::kValidation

*Header file:* #include "ara/per/file\_storage.h" *Scope:* [class ara::per::FileStorage](#page-178-2)

c

d

**WriteOnly**

*Parameters (in):*

*Errors:*

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* thread-safe

Returned if the file is already open, or if DeleteFile, RecoverFile, or ResetFile with the same file name is currently being executed.

Returned if the number of files would get larger than the configured

4

new file.

modes.

Failed Returned if checking the MAC of stored data fails.

The file will be closed when the returned UniqueHandle goes out of scope.

If not otherwise specified by the provided mode, the file is truncated (corresponding to k

The provided buffer will be used by the ReadWriteAccessor to implement block-wise writing to

Failed Returned if the decryption of stored data fails.

Space Returned if the available physical storage space is insufficient for a

Mode Returned if the passed mode contains an invalid combination of

maxNumberOfFiles when the file is created.

PerErrc::kEncryption rollback\_semantics

PerErrc::kResourceBusy rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kInvalidOpen rollback\_semantics

PerErrc::kTooManyFiles rollback\_semantics

PerErrc::kAuthentication rollback\_semantics

*Description:* Opens a file of this File Storage for writing with a user provided buffer.

speed up multiple small accesses to the file. If the file does not exist, it is created.

<span id="page-198-1"></span>**[SWS\_PER\_00146] Definition of API enum ara::per::Origin**

*Syntax:* enum class Origin : std::uint32\_t {...};

*Description:* Specification of origin used in MovePosition.

*Upstream requirements:* [RS\\_PER\\_00003,](#page-27-0) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00125,](#page-21-3) [RS\\_AP\\_00143](#page-24-2)

<span id="page-198-2"></span>kBeginning= 0 Seek from the beginning of the file. kCurrent= 1 Seek from the current position.

199 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

kEnd= 2 Seek from the end of the file.

Truncate).

c

d

*Values:*

c

<span id="page-198-0"></span>**8.3.12 Origin**

*Kind:* enumeration

*Symbol:* Origin *Underlying type:* std::uint32\_t

*Header file:* #include "ara/per/read\_accessor.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

<span id="page-199-0"></span>**8.3.13 ReadAccessor Class**

[age::OpenFileReadWrite](#page-188-2).

*Kind:* class

*Symbol:* ReadAccessor

*Header file:* #include "ara/per/read\_accessor.h" *Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per

*Syntax:* class ReadAccessor {...}; *Description:* ReadAccessor is used to read file data.

<span id="page-199-1"></span>**8.3.13.1 ReadAccessor::ReadAccessor**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4) *Syntax:* ReadAccessor ()=delete;

*Description:* The default constructor for ReadAccessor shall not be used.

d

c

**cessor**

*Kind:* function

d

c

This section shows the methods available for a [ara::per::ReadAccessor](#page-199-4) object obtained from a call to [ara::per::FileStorage::OpenFileReadOnly](#page-191-2), and for the inheriting [ara::per::ReadWriteAccessor](#page-212-0) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-195-1) or [ara::per::FileStor-](#page-188-2)

> <span id="page-199-4"></span>It provides binary and text mode methods for checking or getting the current byte/character (PeekByte/PeekChar, GetByte/GetChar) methods for reading a section of a binary/text file (Read Binary/ReadText), a method to read a line of text (ReadLine), and methods for checking and setting the current position in the file (GetPosition, SetPosition, MovePosition, IsEof) and for

<span id="page-199-3"></span>**[SWS\_PER\_00342] Definition of API class ara::per::ReadAccessor**

checking the current size of the file (GetSize).

<span id="page-199-2"></span>**[SWS\_PER\_00461] Definition of API function ara::per::ReadAccessor::ReadAc-**

200 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146](#page-25-4)

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00146](#page-25-4)

<span id="page-200-2"></span>**[SWS\_PER\_00413] Definition of API function ara::per::ReadAccessor::ReadAc-**

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_-](#page-24-4)

<span id="page-200-3"></span>**[SWS\_PER\_00415] Definition of API function ara::per::ReadAccessor::ReadAc-**

<span id="page-200-1"></span>**[SWS\_PER\_00414] Definition of API function ara::per::ReadAccessor::operator=** *Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-24-4)

201 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* [ReadAccessor](#page-199-4) & operator= [\(ReadAccessor](#page-199-4) &&ra)=delete; *Description:* The move assignment operator for ReadAccessor shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

**cessor**

*Kind:* function

*Kind:* function

*Kind:* function

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

<span id="page-200-0"></span>**8.3.13.2 ReadAccessor::operator=**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Syntax:* ReadAccessor (ReadAccessor &&ra)=delete; *Description:* The move constructor for ReadAccessor shall not be used.

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

*Syntax:* ReadAccessor (const ReadAccessor &)=delete; *Description:* The copy constructor for ReadAccessor shall not be used.

d

c

d

c

d

c

**cessor**

<span id="page-201-1"></span>**[SWS\_PER\_00416] Definition of API function ara::per::ReadAccessor::operator=**

<span id="page-201-2"></span>**[SWS\_PER\_00417] Definition of API function ara::per::ReadAccessor::~ReadAc-**

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00134,](#page-23-2) [RS\\_-](#page-24-4)

202 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00145](#page-24-4)

*Syntax:* [ReadAccessor](#page-199-4) & operator= (const [ReadAccessor](#page-199-4) &)=delete; *Description:* The copy assignment operator for ReadAccessor shall not be used.

[AP\\_00145,](#page-24-4) [RS\\_AP\\_00159](#page-25-1)

d

c

**cessor**

d

c

*Kind:* function

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

<span id="page-201-0"></span>**8.3.13.3 ReadAccessor::~ReadAccessor**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4) *Syntax:* ~ReadAccessor () noexcept;

*Description:* Destructor for ReadAccessor.

<span id="page-202-0"></span>**8.3.13.4 ReadAccessor::PeekChar**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-202-1"></span>**8.3.13.5 ReadAccessor::PeekByte**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Kind:* function

d

*Errors:*

c

d

<span id="page-202-2"></span>**[SWS\_PER\_00167] Definition of API function ara::per::ReadAccessor::PeekChar** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error, it contains any

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

empty.

<span id="page-202-3"></span>**[SWS\_PER\_00418] Definition of API function ara::per::ReadAccessor::PeekByte** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< ara::core::Byte > PeekByte () const noexcept;

<span id="page-202-5"></span>5

203 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

<span id="page-202-4"></span>of the errors defined below, or a vendor specific error.

Returned if the current position is at the end of the file or if the file is

*Syntax:* ara::core::Result< char > PeekChar () const noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

PerErrc::kAuthentication

*Description:* Returns the character at the current position of the file.

The current position is not changed.

A Result containing a byte. In case of an error, it contains any of

Returned if the current position is at the end of the file or if the file is

the errors defined below, or a vendor specific error.

4

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

empty.

<span id="page-203-1"></span>**[SWS\_PER\_00168] Definition of API function ara::per::ReadAccessor::GetChar** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Return value:* ara::core::Result< char > A Result containing a character. In case of an error, it contains any

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

5

204 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

<span id="page-203-2"></span>of the errors defined below, or a vendor specific error.

Failed Returned if the validity of stored data cannot be ensured.

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Errors:*

c

d

*Errors:*

ara::core::Byte >

PerErrc::kAuthentication

The current position is not changed.

*Syntax:* ara::core::Result< char > GetChar () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Description:* Returns the byte at the current position of the file.

<span id="page-203-0"></span>**8.3.13.6 ReadAccessor::GetChar**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

Returned if the current position is at the end of the file or if the file is

<span id="page-204-2"></span>A Result containing a byte. In case of an error, it contains any of

Returned if the current position is at the end of the file or if the file is

the errors defined below, or a vendor specific error.

4

Failed Returned if checking the MAC of stored data fails.

empty.

<span id="page-204-1"></span>**[SWS\_PER\_00419] Definition of API function ara::per::ReadAccessor::GetByte** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-23-1) [AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< ara::core::Byte > GetByte () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Description:* Returns the byte at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

empty.

205 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

*Description:* Returns the character at the current position of the file, advancing the current position. In case of an error, the current position is not changed.

PerErrc::kAuthentication rollback\_semantics

c

d

*Errors:*

c

<span id="page-204-0"></span>**8.3.13.7 ReadAccessor::GetByte**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

ara::core::Byte >

PerErrc::kAuthentication

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-205-0"></span>**8.3.13.8 ReadAccessor::ReadText**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

ara::core::String >

PerErrc::kAuthentication

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

*Errors:*

c

d

*Kind:* function

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

<span id="page-205-4"></span>noexcept;

<span id="page-205-2"></span>**[SWS\_PER\_00420] Definition of API function ara::per::ReadAccessor::ReadText** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< ara::core::String > ReadText () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Description:* Reads all remaining characters into a String, starting from the current position.

position is in the middle of a code point. The current position is set to the end of the file. In case of an error, the current position is not changed.

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

The returned string may start with an incomplete Unicode code point in case the current read

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00136,](#page-23-0) [RS\\_AP\\_-](#page-24-1)

empty.

<span id="page-205-1"></span>**[SWS\_PER\_00165] Definition of API function ara::per::ReadAccessor::ReadText** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< ara::core::String > ReadText (std::uint64\_t n)

5

206 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00136,](#page-23-0) [RS\\_AP\\_-](#page-24-1)

<span id="page-205-3"></span>A Result containing a String. In case of an error, it contains any of

Returned if the current position is at the end of the file or if the file is

the errors defined below, or a vendor specific error.

A Result containing a String. In case of an error, it contains any of

Returned if the current position is at the end of the file or if the file is

the errors defined below, or a vendor specific error.

4

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

requested number, and the current position is set to the end of the file.

<span id="page-206-1"></span>**[SWS\_PER\_00421] Definition of API function ara::per::ReadAccessor::ReadBi-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::Byte > > ReadBinary

5

207 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

<span id="page-206-3"></span>A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or a vendor specific error.

Failed Returned if checking the MAC of stored data fails.

The returned string may start and/or end with incomplete Unicode code points in case the current read position and/or the last read character (code unit) is in the middle of a code point.

If the end of the file is reached, the number of returned characters can be less than the

empty.

Failed Returned if the validity of stored data cannot be ensured.

*Parameters (in):* n Number of characters to read.

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Description:* Reads a number of characters into a String, starting from the current position.

The current position is advanced accordingly.

In case of an error, the current position is not changed.

<span id="page-206-2"></span>ara::core::String >

PerErrc::kAuthentication

<span id="page-206-0"></span>**8.3.13.9 ReadAccessor::ReadBinary**

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe

[00159](#page-25-1)

() noexcept;

ara::core::Vector< ara::core::Byte > >

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Errors:*

c

**nary**

4

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

empty.

<span id="page-207-0"></span>**[SWS\_PER\_00422] Definition of API function ara::per::ReadAccessor::ReadBi-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< ara::core::Vector< ara::core::Byte > > ReadBinary

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

empty.

5

208 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

<span id="page-207-2"></span>(std::uint64\_t n) noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Parameters (in):* n Number of bytes to read.

PerErrc::kAuthentication

Failed

ara::core::Vector< ara::core::Byte > >

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

Failed Returned if the validity of stored data cannot be ensured.

Returned if the current position is at the end of the file or if the file is

<span id="page-207-1"></span>A Result containing a Vector of Byte. In case of an error, it contains any of the errors defined below, or a vendor specific error.

Returned if the current position is at the end of the file or if the file is

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Description:* Reads all remaining bytes into a Vector of Byte, starting from the current position. The current position is set to the end of the file. In case of an error, the current position is not changed.

PerErrc::kAuthentication

[00159](#page-25-1)

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Thread Safety:* not thread-safe

*Errors:*

c

**nary**

d

*Errors:*

4

<span id="page-208-1"></span>**[SWS\_PER\_00119] Definition of API function ara::per::ReadAccessor::ReadLine** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< ara::core::String > ReadLine (char delimiter='\n')

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the decryption of stored data fails.

rollback\_semantics

Failed Returned if checking the MAC of stored data fails.

empty.

5

209 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

[00136,](#page-23-0) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Description:* Reads a number of bytes into a Vector of Byte, starting from the current position. The current position is advanced accordingly.

c

d

*Errors:*

<span id="page-208-0"></span>**8.3.13.10 ReadAccessor::ReadLine**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

<span id="page-208-2"></span>noexcept;

ara::core::String >

PerErrc::kAuthentication

*Parameters (in):* delimiter The character that is used as delimiter.

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kEof rollback\_semantics

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

number, and the current position is set to the end of the file. In case of an error, the current position is not changed.

Returned if checking the MAC of stored data fails.

If the end of the file is reached, the number of returned bytes can be less than the requested

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-23-0)

A Result containing a String. In case of an error, it contains any of

Returned if the current position is at the end of the file or if the file is

the errors defined below, or a vendor specific error.

4 *Description:* Reads a complete line of characters into a String, advancing the current position accordingly.

omitted. The delimiter itself is not included in the returned String.

<span id="page-209-1"></span>**[SWS\_PER\_00424] Definition of API function ara::per::ReadAccessor::GetSize** *Upstream requirements:* [RS\\_PER\\_00017,](#page-30-2) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00121,](#page-21-0) [RS\\_-](#page-21-1)

210 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-209-2"></span>[AP\\_00127,](#page-21-1) [RS\\_AP\\_00128,](#page-22-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00159](#page-25-1)

In case of an error, the current position is not changed.

position is in the middle of a code point.

set to the end of the file.

<span id="page-209-0"></span>**8.3.13.11 ReadAccessor::GetSize**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

*Description:* Returns the current size of a file in bytes.

*Syntax:* std::uint64\_t GetSize () const noexcept;

*Return value:* std::uint64\_t The current size of the file in bytes.

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

c

d

c

The end of the line is demarcated by the delimiter, or by "\\n" (ASCII 0x0a) if that parameter is

If the end of the file is reached, the remaining characters are returned and the current position is

Only Unicode code points with one character (code unit) can be used as delimiters. The returned string may start with an incomplete Unicode code point in case the current read

<span id="page-210-0"></span>**8.3.13.12 ReadAccessor::GetPosition**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

<span id="page-210-1"></span>**8.3.13.13 ReadAccessor::SetPosition**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

<span id="page-210-4"></span>noexcept;

*Errors:* PerErrc::kInvalidPosition rollback\_semantics

*Description:* Sets the current position relative to the beginning of the file.

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-210-5"></span>[AP\\_00159](#page-25-1)

*Syntax:* std::uint64\_t GetPosition () const noexcept;

*Description:* Returns the current position relative to the beginning of the file.

The returned position may be at the end of the file.

**tion**

d

c

**tion**

d

c

<span id="page-210-2"></span>**[SWS\_PER\_00162] Definition of API function ara::per::ReadAccessor::GetPosi-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-25-1)

*Return value:* std::uint64\_t The current position in the file in bytes from the beginning of the file.

<span id="page-210-3"></span>**[SWS\_PER\_00163] Definition of API function ara::per::ReadAccessor::SetPosi-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< void > SetPosition (std::uint64\_t position)

In case of an error, the current position is not changed.

211 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Parameters (in):* position Current position in the file in bytes from the beginning of the file. *Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

defined below, or a vendor specific error.

Returned if the given position is beyond the end of the file.

<span id="page-211-0"></span>**8.3.13.14 ReadAccessor::MovePosition**

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4)

std::uint64\_t >

*Errors:* PerErrc::kInvalidPosition rollback\_semantics

[AP\\_00159](#page-25-1)

*Header file:* #include "ara/per/read\_accessor.h" *Scope:* [class ara::per::ReadAccessor](#page-199-4) *Syntax:* bool IsEof () const noexcept;

*Description:* Moves the current position in the file relative to the Origin.

*Kind:* function

*Return value:* ara::core::Result<

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

<span id="page-211-1"></span>**8.3.13.15 ReadAccessor::IsEof**

*Kind:* function

*Exception Safety:* exception safe

**sition**

d

c

d

<span id="page-211-3"></span>**[SWS\_PER\_00164] Definition of API function ara::per::ReadAccessor::MovePo-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< std::uint64\_t > MovePosition [\(Origin](#page-198-2) origin,

std::int64\_t offset) noexcept; *Parameters (in):* origin Starting point from which to move 'offset' bytes.

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

offset Offset in bytes relative to 'origin'. Can be positive in case of k

position to the end of the file.

below, or a vendor specific error.

end of the file.

In case of an error, the current position is not changed.

<span id="page-211-2"></span>**[SWS\_PER\_00107] Definition of API function ara::per::ReadAccessor::IsEof** *Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-25-1)

*Return value:* bool True if the current position is at the end of the file, false otherwise.

<span id="page-211-4"></span>5

212 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-211-5"></span>Beginning and kCurrent and negative in case of kCurrent and k End. In case of kCurrent, an offset of zero will not change the current position. In case of kEnd, an offset of zero will set the

A Result containing the new position in bytes from the beginning of the file. In case of an error, it contains any of the errors defined

Returned if the resulting position is lower than zero or beyond the

4

This section shows the methods available for a [ara::per::ReadWriteAccessor](#page-212-0) object obtained from a call to [ara::per::FileStorage::OpenFileWriteOnly](#page-195-1)

<span id="page-212-4"></span>**[SWS\_PER\_00343] Definition of API class ara::per::ReadWriteAccessor**

*Syntax:* class ReadWriteAccessor final : public ReadAccessor {...};

flush the buffer of the operating system to the physical storage.

<span id="page-212-3"></span>**[SWS\_PER\_00462] Definition of API function ara::per::ReadWriteAcces-**

5

213 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00120,](#page-20-0) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00146](#page-25-4)

<span id="page-212-0"></span>It provides the WriteBinary and WriteText methods featuring a Result for controlled, unformatted writing, and the operator<< method for simple formatted writing. It also provides SyncToFile() to

*Upstream requirements:* [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00122,](#page-21-2) [RS\\_AP\\_00146](#page-25-4)

*Thread Safety:* not thread-safe

<span id="page-212-1"></span>**8.3.14 ReadWriteAccessor Class**

*Kind:* class

**sor::ReadWriteAccessor**

*Kind:* function

c

d

c

d

*Description:* Checks if the current position is at end of file.

or [ara::per::FileStorage::OpenFileReadWrite](#page-188-2).

*Description:* ReadWriteAccessor is used to read and write file data.

<span id="page-212-2"></span>**8.3.14.1 ReadWriteAccessor::ReadWriteAccessor**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-212-0)

*Header file:* #include "ara/per/read\_write\_accessor.h"

*Forwarding header file:* #include "ara/per/per\_fwd.h" *Scope:* namespace ara::per *Symbol:* ReadWriteAccessor *Base class:* ReadAccessor

4

<span id="page-213-2"></span>**[SWS\_PER\_00122] Definition of API function ara::per::ReadWriteAccessor::Sync**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-22-0)

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

StorageFailure Returned if access to the physical storage fails.

Failed Returned if the encryption of stored data fails.

the changed file.

rollback\_semantics

214 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if calculating the MAC of stored data fails.

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-1)

<span id="page-213-0"></span>defined below, or a vendor specific error.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the changed file would exceed the configured maximum AllowedSize of the File Storage.

*Syntax:* ReadWriteAccessor ()=delete;

<span id="page-213-1"></span>**8.3.14.2 ReadWriteAccessor::SyncToFile**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-212-0)

c

**ToFile**

*Errors:*

c

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

*Description:* The default constructor for ReadWriteAccessor shall not be used.

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* ara::core::Result< void > SyncToFile () noexcept;

PerErrc::kPhysical rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Description:* Flushes the current file content to the physical storage.

<span id="page-214-0"></span>**8.3.14.3 ReadWriteAccessor::SetFileSize**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-212-0)

*Parameters (in):* size New size of the file.

PerErrc::kAuthentication

this size.

**FileSize**

*Errors:*

c

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

<span id="page-214-1"></span>**[SWS\_PER\_00428] Definition of API function ara::per::ReadWriteAccessor::Set**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-22-0)

*Syntax:* ara::core::Result< void > SetFileSize (std::uint64\_t size) noexcept;

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

StorageFailure Returned if access to the physical storage fails.

rollback\_semantics

the file otherwise. If 'size' is 0, the current file position will also be set to 0.

215 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Description:* Reduces the size of the file to 'size', effectively removing the current content of the file beyond

Failed Returned if the validity of stored data cannot be ensured.

Failed Returned if the encryption or decryption of stored data fails.

Failed Returned if calculating or checking the MAC of stored data fails.

The current file position is unchanged if it is lower than 'size', or set to the last valid position in

<span id="page-214-2"></span>Returned if the new size is larger than the current size.

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kInvalidSize rollback\_semantics

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

[AP\\_00128,](#page-22-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00129,](#page-22-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_-](#page-24-1)

<span id="page-215-0"></span>**8.3.14.4 ReadWriteAccessor::WriteText**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-212-0)

<span id="page-215-2"></span>noexcept;

**sor::WriteText**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

*Errors:*

c

<span id="page-215-1"></span>**[SWS\_PER\_00166] Definition of API function ara::per::ReadWriteAcces-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< void > WriteText (ara::core::StringView s)

*Parameters (in):* s A StringView containing the characters to be written.

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Description:* Writes the content of a StringView to the file.

not have changed.

destroyed.

the end of the file.

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

StorageFailure Returned if access to the physical storage fails.

the changed file.

rollback\_semantics

File can be used to force Persistency to persist the file content.

216 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

Failed Returned if the encryption or decryption of stored data fails.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the changed file would exceed the configured maximum AllowedSize of the File Storage.

Failed Returned if calculating or checking the MAC of stored data fails.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

• kEncryptionFailed: The content of the file and the current position will have been updated, but

The expected state of the file for each supported error can be expected to be as follows: • kPhysicalStorageFailure: The state of the file is unknown. It could have been entirely

could not be persisted. The persisted file will reflect an older version of the file. • kOutOfStorageSpace: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at

[00139,](#page-24-1) [RS\\_AP\\_00159](#page-25-1)

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00136,](#page-23-0) [RS\\_AP\\_-](#page-24-1)

<span id="page-216-0"></span>**8.3.14.5 ReadWriteAccessor::WriteBinary**

[00159](#page-25-1)

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-212-0)

**sor::WriteBinary**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

*Errors:*

c

<span id="page-216-1"></span>**[SWS\_PER\_00423] Definition of API function ara::per::ReadWriteAcces-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0)

*Syntax:* ara::core::Result< void > WriteBinary (ara::core::Span< const

*Return value:* ara::core::Result< void > A Result of void. In case of an error, it contains any of the errors

StorageFailure Returned if access to the physical storage fails.

the changed file.

rollback\_semantics

File can be used to force Persistency to persist the file content.

217 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Failed Returned if the validity of stored data cannot be ensured.

Failed Returned if the encryption or decryption of stored data fails.

Space Returned if the available physical storage space is insufficient for

Exceeded Returned if the changed file would exceed the configured maximum AllowedSize of the File Storage.

Failed Returned if calculating or checking the MAC of stored data fails.

The time when the content is persisted depends on the implementation of Persistency. SyncTo

In case of an error, the file content might be corrupted, and the current position might or might

• kEncryptionFailed: The content of the file and the current position will have been updated, but

The expected state of the file for each supported error can be expected to be as follows: • kPhysicalStorageFailure: The state of the file is unknown. It could have been entirely

could not be persisted. The persisted file will reflect an older version of the file. • kOutOfStorageSpace: The content of the file will have been updated, but the part of the operation that exceeded the quota will have been discarded. The current position will be at

*Parameters (in):* b A Span of Byte containing the bytes to be written.

PerErrc::kPhysical rollback\_semantics

PerErrc::kValidation rollback\_semantics

PerErrc::kEncryption rollback\_semantics

PerErrc::kOutOfStorage rollback\_semantics

PerErrc::kQuota rollback\_semantics

PerErrc::kAuthentication

*Description:* Writes the content of a Span of Byte to the file.

not have changed.

destroyed.

the end of the file.

<span id="page-216-2"></span>ara::core::Byte > b) noexcept;

[AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00135,](#page-23-1) [RS\\_AP\\_00139,](#page-24-1) [RS\\_AP\\_-](#page-25-1)

<span id="page-217-0"></span>**8.3.14.6 ReadWriteAccessor::operator<<**

*Header file:* #include "ara/per/read\_write\_accessor.h" *Scope:* [class ara::per::ReadWriteAccessor](#page-212-0)

*Description:* Writes the content of a StringView to the file.

*Return value:* ReadWriteAccessor & The ReadWriteAccessor object.

during this operation, it is silently ignored.

**sor::operator<<**

*Kind:* function

*Exception Safety:* exception safe *Thread Safety:* not thread-safe

d

c

<span id="page-217-1"></span>**[SWS\_PER\_00125] Definition of API function ara::per::ReadWriteAcces-**

*Upstream requirements:* [RS\\_PER\\_00001,](#page-26-0) [RS\\_PER\\_00004,](#page-27-1) [RS\\_AP\\_00119,](#page-19-2) [RS\\_AP\\_00120,](#page-20-0) [RS\\_-](#page-21-0) [AP\\_00121,](#page-21-0) [RS\\_AP\\_00127,](#page-21-1) [RS\\_AP\\_00159](#page-25-1)

*Syntax:* [ReadWriteAccessor](#page-212-0) & operator<< (ara::core::StringView s) noexcept; *Parameters (in):* s The StringView containing the characters to be written.

218 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-217-2"></span>This operator is just a comfort feature for non-safety critical Persistency users. If an error occurs

<span id="page-218-0"></span>**9 Service Interfaces**

This functional cluster does not define any provided or required service interfaces.

219 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-219-0"></span>**10 Configuration**

<span id="page-219-1"></span>**10.1 Default Values**

<span id="page-219-2"></span>**10.2 Semantic Constraints**

in the [\[8,](#page-13-10) TPS Manifest Specification].

[sistencyInterface](#page-232-2).[namespace](#page-238-4) shall never exist.c

The configuration model of this functional cluster is defined in [\[8\]](#page-13-10). This chapter defines the default values for attributes and semantic constraints for elements specified in [\[8\]](#page-13-10)

This functional cluster does not define any default values for attributes specified in [\[8\]](#page-13-10).

This section defines semantic constraints for the configuration elements of [Persis](#page-11-2)[tency](#page-11-2) defined in the [\[8,](#page-13-10) TPS Manifest Specification] that need to be observed by the tooling which creates/processes this part of the [Execution Manifest](#page-11-15). There are also several additional constraints on the [Persistency](#page-11-2) configuration that are defined

<span id="page-219-3"></span>**[SWS\_PER\_CONSTR\_00007] Configurable Namespace for Persistency** d[Per-](#page-232-2)

220 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

that are part of the configuration model of this functional cluster.

<span id="page-220-0"></span>**A Mentioned Manifest Elements**

*Class AbstractPersistencyRequireComSpec* (abstract)

*Attribute Type Mult. Kind Note*

*Class AbstractRequiredPortPrototype* (abstract)

*[Prototype](#page-238-3)*, *[Referrable](#page-240-3) Subclasses* PRPortPrototype, [RPortPrototype](#page-240-0)

*Class* **AdaptiveApplicationSwComponentType**

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

This chapter is generated.

*Base ARObject*, *RPortComSpec*

<span id="page-220-3"></span>accessMode [PersistencyAccess](#page-228-0) [Enum](#page-228-0)

<span id="page-220-2"></span>requiredCom Spec

directly in the scope of describing specific meta-model semantics.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec *Note* This meta-class acts as a bas-class of persistency-related ComSpec classes.

*Subclasses* [PersistencyDataRequiredComSpec,](#page-229-8) PersistencyFileRequiredComSpec

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This abstract class provides the ability to become a required PortPrototype.

*Aggregated by [AbstractRequiredPortPrototype](#page-220-4)*[.requiredComSpec,](#page-220-2) PortPrototypeBlueprint.requiredComSpec

**Table A.1: AbstractPersistencyRequireComSpec**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[Port](#page-238-3)*

RPortComSpec \* aggr Required communication attributes, one for each

AUTOSAR adaptive platform. Consequently, it shall only be used on the AUTOSAR adaptive platform.

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*, *SwComponentType*

5

221 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Table A.2: AbstractRequiredPortPrototype**

*Note* This meta-class represents the ability to support the formal modeling of application software on the

**Tags:** atp.recommendedPackage=AdaptiveApplicationSwComponentTypes *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

interface element.

**Stereotypes:** atpSplitable

<span id="page-220-1"></span>**Tags:** atp.Splitkey=requiredComSpec

<span id="page-220-5"></span><span id="page-220-4"></span>0..1 attr This attribute controls how persistent data can be

accessed.

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

0..1 aggr This aggregation represents the internal behavior of the

**Stereotypes:** atpSplitable; atpVariation

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalBehavior.shortName, internal

adaptive platform.

**Tags:**

AdaptiveApplicationSwComponentType for the AUTOSAR

4

<span id="page-221-0"></span>**Table A.3: AdaptiveApplicationSwComponentType**

*Note* ApplicationDataType defines a data type from the application point of view. Especially it should be used

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-221-2)*,

An ApplicationDataType represents a set of values as seen in the application model, such as measurement units. It does not consider implementation details such as bit-size, endianess, etc. It should be possible to model the application level aspects of a VFB system by using ApplicationData

*CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*

<span id="page-221-2"></span>**Table A.4: ApplicationDataType**

[SwDataDefProps](#page-243-2) 0..1 aggr The properties of this AutosarDataType.

<span id="page-221-3"></span>**Table A.5: AutosarDataType**

5

222 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Note* This abstract meta-class represents the ability to specify a platform dependent base type. *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=swDataDefProps

*Base ARElement*, *ARObject*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-225-5)*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes

whenever something "physical" is at stake.

*Subclasses ApplicationCompositeDataType*, ApplicationPrimitiveDataType

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::Datatypes *Note* Abstract base class for user defined AUTOSAR data types for software.

*Referrable*, *PackageableElement*, *[Referrable](#page-240-3)*

*Subclasses AbstractImplementationDataType*, *[ApplicationDataType](#page-221-0)*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Class* **AdaptiveApplicationSwComponentType**

*Class ApplicationDataType* (abstract)

Types only.

*Class AutosarDataType* (abstract)

*Aggregated by* ARPackage.element

*Class BaseType* (abstract)

*Subclasses* SwBaseType

*Package* M2::MSR::AsamHdo::BaseTypes

*Element*, *[Referrable](#page-240-3)*

<span id="page-221-1"></span>swDataDef Props

*Aggregated by* ARPackage.element

internalBehavior AdaptiveSwcInternal Behavior

4

BaseTypeDefinition 1 aggr This is the actual definition of the base type.

**Table A.6: BaseType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

**Tags:**

xml.roleElement=false xml.roleWrapperElement=false xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

**Table A.7: BaseTypeDirectDefinition**

223 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

MCM systems.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

BaseType with shortName: "MyUnsignedInt" native

*Class BaseType* (abstract) *Aggregated by* ARPackage.element

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by [BaseType](#page-221-3)*[.baseTypeDefinition](#page-222-0)

String

BaseTypeEncoding

<span id="page-222-0"></span>baseType Definition

<span id="page-222-1"></span>baseType Encoding

native Declaration

*Attribute Type Mult. Kind Note*

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

<span id="page-223-4"></span>0..1 ref This reference shall be defined to define a type reference

**Tags:** vh.latestBindingTime=preCompileTime

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

*Class CppImplementationDataType* (abstract)

<span id="page-223-3"></span>C++ language binding

CppImplementation DataTypeElement

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

typeReference [CppImplementation](#page-223-3) [DataType](#page-223-3)

*Literal Description*

*Class* **Executable**

*Enumeration* **CryptoKeySlotUsageEnum**

<span id="page-223-1"></span>encryption Key slot usage for encryption

<span id="page-223-2"></span>verification Key slot usage for verification

*Note* This enum defines the possible roles of the keySlotUsage.

[CryptoKeySlotMapping](#page-230-0)[.keySlotUsage](#page-230-1)

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.recommendedPackage=Executables

*Note* This meta-class represents an executable program.

namespace (ordered)

subElement (ordered)

template Argument (ordered)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*

*Subclasses* CustomCppImplementationDataType, StdCppImplementationDataType

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *[AutosarDataType](#page-221-2)*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.8: CppImplementationDataType**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Aggregated by* [PersistencyDeploymentElementToCryptoKeySlotMapping](#page-230-3)[.keySlotUsage,](#page-230-4) [PersistencyDeploymentTo](#page-230-0)

<span id="page-223-0"></span>**Table A.9: CryptoKeySlotUsageEnum**

5

224 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ApplicationStructure

semantics.

declaration.

SymbolProps \* aggr This aggregation allows for the definition an own

Type.

CppTemplateArgument \* aggr This aggregation allows for the specification of properties

of template arguments

language binding.

(a.k.a. typedef).

**Stereotypes:** atpVariation

4

buildType BuildTypeEnum 0..1 attr This attribute describes the buildType of a module and/or

*PackageableElement*, *[Referrable](#page-240-3)*, *UploadableDesignElement*, *UploadablePackageElement*

TimeValue 0..1 attr This attribute describes the minimum timer resolution

<span id="page-224-1"></span>context.

0..1 attr Version of the executable.

CryptoKeySlotMapping, ComSecOcToCryptoKeySlotMapping, FunctionalClusterInteractsWithDiagnostic EventMapping, [FunctionalClusterInteractsWithPersistencyDeploymentMapping,](#page-224-0) FunctionalClusterTo SecurityEventDefinitionMapping, NmInteractsWithSmMapping, [PersistencyDeploymentElementToCrypto](#page-230-3) [KeySlotMapping,](#page-230-3) [PersistencyDeploymentToCryptoKeySlotMapping,](#page-230-0) PersistencyDeploymentToDltLogSink Mapping, SmInteractsWithNmMapping, TimeBaseProviderToPersistencyMapping, UcmToTimeBase

**Table A.10: Executable**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::FunctionalClusterInteractsWithFunctionalClusterMapping *Note* This meta-class identifies a relation between functional clusters on the adaptive platform such one

**Table A.11: FunctionalClusterInteractsWithFunctionalClusterMapping**

*Note* This meta-class represents the ability to define a mapping between any functional cluster modeled as a

<span id="page-224-0"></span>5

225 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *UploadablePackageElement Subclasses* ArtifactChecksumToCryptoProviderMapping, ComCertificateToCryptoCertificateMapping, ComKeyTo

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

*Base ARElement*, *ARObject*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*,

*Class* **Executable**

implementation Props

minimumTimer Granularity

reporting Behavior

rootSw Component Prototype

traceSwitch Configuration

*Aggregated by* ARPackage.element

Executable

ExecutionState ReportingBehavior

TraceSwitch Configuration

ResourceMapping

*Attribute Type Mult. Kind Note* – – – – –

*Class* **FunctionalClusterInteractsWithPersistencyDeploymentMapping**

**Tags:** atp.recommendedPackage=FCInteractions

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

subclass of NonOsModuleInstantiation and a PersistencyDeployment.

*Aggregated by* ARPackage.element

version [StrongRevisionLabel](#page-243-1) [String](#page-243-1)

RootSwComponent Prototype

Enum

ImplementationProps

*Attribute Type Mult. Kind Note*

4

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-224-1)*,

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*, *UploadableDeployment*

0..1 attr This attribute represents the contract version that is used

0..1 ref This reference identifies the client functional cluster that

0..1 attr This attribute represents the definition of the persistency

<span id="page-225-6"></span>PersistencyDeploymentMapping.

check for data type compatibility.

wants to use persistency.

DeploymentMapping.

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

[PersistencyDeployment](#page-229-1) 0..1 ref This reference identifies the applicable Persistency Deployment.

process [Process](#page-239-0) 0..1 ref "This reference identifies the applicable process.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by* [FunctionalClusterInteractsWithPersistencyDeploymentMapping](#page-224-0)[.persistencyAccess](#page-225-0)

<span id="page-225-2"></span>readWrite Functional Cluster wants to access persistency with a read and write semantics.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

<span id="page-225-1"></span>read Functional Cluster wants to access persistency with a read semantics.

<span id="page-225-3"></span>write Functional Cluster wants to access persistency with a write semantics.

**Table A.12: FunctionalClusterInteractsWithPersistencyDeploymentMapping**

*Note* This meta-class provides possible values about how functional clusters may use persistency with

<span id="page-225-5"></span>**Table A.13: FunctionalClusterPersistencyAccessEnum**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

226 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

to determine whether the Persistency configuration experienced structural changes and is also used for the

for the handling of files at run-time in the context of the enclosing FunctionalClusterInteractsWithPersistency

access of all kinds of persisted data at run-time in the context of the enclosing FunctionalClusterInteractsWith

*Class* **FunctionalClusterInteractsWithPersistencyDeploymentMapping**

<span id="page-225-4"></span>*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

contractVersion [StrongRevisionLabel](#page-243-1) [String](#page-243-1)

> [NonOsModule](#page-227-0) [Instantiation](#page-227-0)

[FunctionalCluster](#page-225-6) [PersistencyAccess](#page-225-6)

*Enumeration* **FunctionalClusterPersistencyAccessEnum**

respect to the direction of access.

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=1

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-240-3)*

[Enum](#page-225-6)

*Literal Description*

*Class Identifiable* (abstract)

functional Cluster

maxNumberOf Files

<span id="page-225-0"></span>persistency Access

persistency Deployment

4

*AbstractImplementationDataTypeElement*, *AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstance Filter*, *AbstractServiceInstance*, *AbstractSignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternal Behavior, ApApplicationEndpoint, *ApmcAbstractDefinition*, *ApmcConfigurationElementDef*, *Apmc ContainerElementValue*, ApmcContainerValue, ApmcEnumerationLiteralDef, ApplicationEndpoint, ApplicationError, AppliedStandard, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoKeySlotDesign, CryptoKeySlotUsageDesign, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataPrototypeTransformationPropsIdent, Data Transformation, DdsCpDomain, DdsCpPartition, DdsCpQosProfile, DdsCpTopic, DdsDomainRange, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmitCertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, Diagnostic FunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DiagnosticSovd MethodPrimitive, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIp LogicalAddress, DoIpNetworkConfigurationDesign, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, Ethernet WakeupSleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget MethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, Global Supervision, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722TpAcfBus*, *IEEE1722TpAcfBus Part*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, Method Mapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *[PersistencyDeploymentElement](#page-229-2)*, *[PersistencyInterfaceElement](#page-233-0)*, *Phm*

*Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, [ProcessToMachineMapping,](#page-240-1) Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwitchAsynchronous TrafficShaperGroupEntry, SystemMapping, *TimeBaseResource*, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, UcmStep, VariableAccess,

VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

227 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

*Attribute Type Mult. Kind Note*

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractFunctionalClusterDesign*,

*Class Identifiable* (abstract)

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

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

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-227-1"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-227-0"></span>**Table A.14: Identifiable**

*Note* This meta-class defines the abstract attributes for the configuration of an adaptive autosar module other

*Base ARObject*, *AdaptiveModuleInstantiation*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-225-5)*,

5

228 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::AdaptiveModule

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class NonOsModuleInstantiation* (abstract)

than the OS module.

*MultilanguageReferrable*, *[Referrable](#page-240-3)*

Implementation

4

<span id="page-228-0"></span>**Table A.15: NonOsModuleInstantiation**

<span id="page-228-5"></span>**Table A.16: PersistencyAccessEnum**

Instantiation, GenericDiagnosticTransportInstantiation, GenericModuleInstantiation, *IdsPlatform Instantiation*, LogAndTraceInstantiation, NmInstantiation, *SovdModuleInstantiation*, StateManagement

*Subclasses* AdaptiveFirewallModuleInstantiation, CmModuleInstantiation, CryptoModuleInstantiation, DoIp

ModuleInstantiation, TimeSyncModuleInstantiation, *UcmModuleInstantiation*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

*Note* This enumeration provides standardized ways of how persistent data can be accessed.

*Class NonOsModuleInstantiation* (abstract)

*Enumeration* **PersistencyAccessEnum**

*Literal Description*

*Literal Description*

*Class* **PersistencyDataElement**

and provides an initial value.

*Attribute Type Mult. Kind Note* – – – – –

*Aggregated by AtpClassifier*.atpFeature, Machine.moduleInstantiation *Attribute Type Mult. Kind Note* – – – – –

*Aggregated by [AbstractPersistencyRequireComSpec](#page-220-5)*[.accessMode](#page-220-3)

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=3

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=1

<span id="page-228-4"></span>**Tags:** atp.EnumerationLiteralIndex=0

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

*Aggregated by [PersistencyDeployment](#page-229-1)*[.updateStrategy,](#page-229-7) *[PersistencyInterface](#page-232-2)*[.updateStrategy](#page-233-4)

<span id="page-228-7"></span>delete The update strategy is to delete all values on the level of the respective collection.

*Note* This enumeration provides possible values for the update strategy on interface/storage level.

keepExisting The update strategy is to keep the existing values on the level of the respective collection.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

the context of the enclosing PersistencyKeyValueStorageInterface.

*Referrable*, *[PersistencyInterfaceElement](#page-233-0)*, *[Referrable](#page-240-3) Aggregated by AtpClassifier*.atpFeature, [PersistencyKeyValueStorageInterface](#page-234-0)[.dataElement](#page-234-2)

<span id="page-228-6"></span>**Table A.17: PersistencyCollectionLevelUpdateStrategyEnum**

*Note* This meta-class represents the ability to formally specify a piece of data that is subject to persistency in

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-225-5)*, *Multilanguage*

**Table A.18: PersistencyDataElement**

229 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

PersistencyDataElement represents also a key-value pair of the deployed PersistencyKeyValueStorage

*Enumeration* **PersistencyCollectionLevelUpdateStrategyEnum**

<span id="page-228-1"></span>read Access to persistent data is read-only.

<span id="page-228-3"></span>write Access to persistent data is write-only

<span id="page-228-2"></span>readWrite Persistent data can both be written and read.

<span id="page-229-8"></span>0..1 ref This refrence represents the PersistencyDataElement for

\* aggr This aggregation represents the collection of URIs

enclosing PersistencyDeployment.

enclosing PersistencyDeployment.

\* aggr This aggregation represents the chosen approaches to

0..1 attr This attribute shall be used to specify the update strategy

relevant for the enclosing PersistencyDeployment.

(unit: bytes) guaranteed at deployment time for the

of the respective PersistencyDeployment as a whole.

(unit: bytes) allowed at target-configuration time for the

which the PersistencyDataRequiredComSpec applies.

value for the PersistencyDataElement referenced by the

enclosing PersistencyDataRequiredComSpec

*Class* **PersistencyDataRequiredComSpec**

dataElement [PersistencyData](#page-228-4)

[Element](#page-228-4)

*Class PersistencyDeployment* (abstract)

persistency.

*Aggregated by* ARPackage.element

Uri

<span id="page-229-7"></span>[Handling](#page-237-0)

updateStrategy [PersistencyCollection](#page-228-5)

<span id="page-229-6"></span>version [StrongRevisionLabel](#page-243-1) [String](#page-243-1)

[Enum](#page-228-5)

deploymentUri (ordered)

maximum AllowedSize

minimum SustainedSize

<span id="page-229-4"></span>redundancy Handling

*UploadablePackageElement Subclasses* [PersistencyFileStorage,](#page-232-1) [PersistencyKeyValueStorage](#page-234-1)

*Attribute Type Mult. Kind Note*

<span id="page-229-5"></span>PersistencyDeployment

[PersistencyRedundancy](#page-237-0)

[LevelUpdateStrategy](#page-228-5)

*Class PersistencyDeploymentElement* (abstract)

*Subclasses* [PersistencyFile,](#page-231-1) [PersistencyKeyValuePair](#page-233-1)

*Attribute Type Mult. Kind Note*

elements of a [PersistencyDeployment](#page-229-1). *Base ARObject*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[Referrable](#page-240-3)*

persistency on the required side.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

*Base ARObject*, *[AbstractPersistencyRequireComSpec](#page-220-5)*, *RPortComSpec*

*Note* This meta-class represents the ability to define port-specific attributes for supporting use cases of data

<span id="page-229-9"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the definition of an initial

<span id="page-229-1"></span>**Table A.19: PersistencyDataRequiredComSpec**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

*Element*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *UploadableExclusivePackageElement*,

<span id="page-229-3"></span>PositiveUnlimitedInteger 0..1 attr The value of this attribute represents the maximum size

<span id="page-229-0"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

**Table A.20: PersistencyDeployment**

*Note* This abstract meta-class serves as a base class for concrete classes representing different aspects of

5

230 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

handle redundancy.

<span id="page-229-2"></span>0..1 attr The attribute represents the version of the [PersistencyFileStorage](#page-232-1) or [PersistencyKeyValueStorage](#page-234-1).

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

*Aggregated by [AbstractRequiredPortPrototype](#page-220-4)*[.requiredComSpec,](#page-220-2) PortPrototypeBlueprint.requiredComSpec

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

0..1 attr This attribute can be used to specify the update strategy

<span id="page-230-3"></span>of the respective PersistencyDeploymentElement.

hashing, encryption, decryption, signature/MAC

hashing, encryption, decryption, signature/MAC

verification, or MAC generation.

0..1 attr This attribute defines the role of the keySlot assignment.

verification, or MAC generation.

0..1 ref This reference represents the mapped Persistency

0..1 attr This attribute defines the role of the keySlot assignment.

4

**Table A.21: PersistencyDeploymentElement**

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeploymentElement

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-224-1)*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Note* This meta-class represents the ability to define a mapping between the PersistencyDeployment and a

*Base ARElement*, *ARObject*, *CollectableElement*, *[FunctionalClusterInteractsWithFunctionalClusterMapping](#page-224-1)*,

cryptoKeySlot CryptoKeySlot 0..1 ref This reference represents the mapped CryptoKeySlot.

verificationHash String 0..1 attr This attribute defines the hash of the storage used in

**Table A.23: PersistencyDeploymentToCryptoKeySlotMapping**

231 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*, *UploadableDeployment*

String 0..1 attr This attribute defines the cryptographic algorithm used for

<span id="page-230-6"></span><span id="page-230-1"></span>[PersistencyDeployment](#page-229-1) 0..1 ref This reference represents the mapped Persistency Deployment.

case of verification.

**Table A.22: PersistencyDeploymentElementToCryptoKeySlotMapping**

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*, *UploadableDeployment*

String 0..1 attr This attribute defines the cryptographic algorithm used for

Deployment.

<span id="page-230-0"></span>case of verification.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::CryptoDeployment

*Class PersistencyDeploymentElement* (abstract)

*Class* **PersistencyDeploymentElementToCryptoKeySlotMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

<span id="page-230-4"></span>[PersistencyDeployment](#page-229-2)

*Class* **PersistencyDeploymentToCryptoKeySlotMapping**

*Element*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

**Tags:** atp.recommendedPackage=FCInteractions

**Tags:** atp.recommendedPackage=FCInteractions

<span id="page-230-8"></span>[LevelUpdateStrategy](#page-231-5)

and a CryptoKeySlot.

updateStrategy [PersistencyElement](#page-231-5)

*Aggregated by* ARPackage.element

keySlotUsage [CryptoKeySlotUsage](#page-223-4) [Enum](#page-223-4)

<span id="page-230-7"></span>[Element](#page-229-2)

CryptoKeySlot.

*Aggregated by* ARPackage.element

keySlotUsage [CryptoKeySlotUsage](#page-223-4) [Enum](#page-223-4)

<span id="page-230-2"></span>cryptoAlgorithm String

persistency Deployment

<span id="page-230-5"></span>cryptoAlgorithm String

persistency Deployment Element

[Enum](#page-231-5)

*Enumeration* **PersistencyElementLevelUpdateStrategyEnum**

<span id="page-231-4"></span>delete The update strategy is to delete the value of the respective data item.

keepExisting The update strategy is to keep the existing value of the respective data item.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the model of a file as part of the persistency on deployment level.

*Base ARObject*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-229-2)*, *[Referrable](#page-240-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Base ARObject*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[PersistencyInterfaceElement](#page-233-0)*, *[Referrable](#page-240-3)*

behavior for accessing the represented file at run-time.

<span id="page-231-8"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

<span id="page-231-7"></span>fileName String 0..1 attr This attribute holds filename part of the storage location

<span id="page-231-0"></span>**Table A.25: PersistencyFile**

*Note* This meta-class has the ability to represent a file at design time such that it is possible to configure the

<span id="page-231-9"></span>contentUri UriString 0..1 attr This attribute represents the URI that identifies the initial

**Table A.26: PersistencyFileElement**

232 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-231-6"></span>fileName String 0..1 attr This attribute holds the filename part of the storage

content of the PersistencyFile.

content of the PersistencyFile.

location, e.g. file on the file system.

for the PersistencyFile, e.g. file on the file system.

**Tags:** atp.recommendedPackage=PersistencyFiles

*Attribute Type Mult. Kind Note*

<span id="page-231-5"></span><span id="page-231-2"></span>**Tags:** atp.EnumerationLiteralIndex=2

<span id="page-231-3"></span>**Tags:** atp.EnumerationLiteralIndex=1 overwrite The update strategy is to overwrite the respective data item. **Tags:** atp.EnumerationLiteralIndex=0

*Literal Description*

*Class* **PersistencyFile**

*Aggregated by* [PersistencyFileStorage](#page-232-1)[.file](#page-232-7)

*Class* **PersistencyFileElement**

*Aggregated by* [PersistencyFileStorageInterface](#page-232-0)[.fileElement](#page-232-6)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency *Note* This enumeration provides possible values for the update strategy on element level.

*Aggregated by [PersistencyDeploymentElement](#page-229-2)*[.updateStrategy,](#page-230-8) *[PersistencyInterfaceElement](#page-233-0)*[.updateStrategy](#page-233-3)

<span id="page-231-1"></span>**Table A.24: PersistencyElementLevelUpdateStrategyEnum**

*Class* **PersistencyFileStorage**

*Aggregated by* ARPackage.element

*Class* **PersistencyFileStorageInterface**

files.

*Aggregated by* ARPackage.element

<span id="page-232-3"></span>maxNumberOf Files

minimum SustainedSize *[Referrable](#page-240-3)*

*Class PersistencyInterface* (abstract)

cases.

*Aggregated by* ARPackage.element

contractVersion [StrongRevisionLabel](#page-243-1) [String](#page-243-1)

<span id="page-232-4"></span>redundancy [PersistencyRedundancy](#page-236-5) [Enum](#page-236-5)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

<span id="page-232-1"></span>deployment-side counterpart to a [PortPrototype](#page-238-3) typed by a

**Tags:** atp.recommendedPackage=PersistencyFileStorages

[PersistencyFileStorageInterface](#page-232-0).

*PackageElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

*Note* This meta-class comes with the ability to define a collection of single files (directory) that creates the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

<span id="page-232-7"></span>file [PersistencyFile](#page-231-1) \* aggr This aggregation represents the collection of files

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:** atp.recommendedPackage=PersistencyFileStorageInterfaces

**Table A.27: PersistencyFileStorage**

*Note* This meta-class provides the ability to implement a PortInterface for supporting persistency use cases for

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-232-2)*, *[PortInterface](#page-238-5)*,

FileStorageInterface.

PositiveInteger 0..1 attr This attribute represents the definition of an upper bound

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

<span id="page-232-6"></span>fileElement [PersistencyFileElement](#page-231-0) \* aggr This aggregation represents the collection of Persistency

<span id="page-232-2"></span>**Table A.28: PersistencyFileStorageInterface**

*Note* This meta-class provides the abstract ability to define a PortInterface for the support of persistency use

5

233 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-238-5)*, *[Referrable](#page-240-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Subclasses* [PersistencyFileStorageInterface,](#page-232-0) [PersistencyKeyValueStorageInterface](#page-234-0)

*Attribute Type Mult. Kind Note*

*Element*, *[PersistencyDeployment](#page-229-1)*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *UploadableExclusive*

<span id="page-232-0"></span>aggregated by the PersistencyFileStorage.

FileStorages in the context of the enclosing Persistency

for the handling of files at run-time in the context of the

enclosing PersistencyFileStorageInterface.

0..1 attr This attribute represents the contract version that is used

check for data type compatibility.

0..1 attr This attribute represents a requirement towards the

PersistencyInterface.

redundancy of storage.

<span id="page-232-8"></span><span id="page-232-5"></span>PositiveInteger 0..1 attr The value of this attribute represents the minimum size

to determine whether the Persistency configuration experienced structural changes and is also used for the

(unit: bytes) required at design time for the enclosing

\* aggr This aggregation represents the chosen approaches to handle redundancy for the various use cases

0..1 attr This attribute can be used to specify the update strategy

<span id="page-233-6"></span>0..1 attr This attribute can be used to specify the update strategy of the respective PersistencyInterfaceElement.

existing key-value-pair in the context of the enclosing

key-value-pair existing in the context of the enclosing

PersistencyKeyValueStorageInterface.

0..1 attr This attribute identifies the contract version in which the previousDataType was used.

PersistencyKeyValueStorageInterface.

of the respective PersistencyInterface as a whole.

implemented by subclasses

4

<span id="page-233-0"></span>**Table A.29: PersistencyInterface**

*Note* This meta-class provides the abstract ability to define an element of a PortInterface for the support of

**Table A.30: PersistencyInterfaceElement**

key-value-storage stored by a previous version to a new data type used on application software level in

[AutosarDataType](#page-221-2) 0..1 ref This reference identifies the current data type for an

[AutosarDataType](#page-221-2) 0..1 ref This reference identifies the previous data type in a

<span id="page-233-1"></span>**Table A.31: PersistencyKeyValueDataTypeMapping**

5

234 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class represents the ability to formally model a key-value pair in the context of the

*Base ARObject*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[PersistencyDeploymentElement](#page-229-2)*, *[Referrable](#page-240-3)*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency *Note* This meta-class represents the ability to define a mapping between an existing data type in a

*Class PersistencyInterface* (abstract)

[Handling](#page-237-0)

updateStrategy [PersistencyCollection](#page-228-5)

updateStrategy [PersistencyElement](#page-231-5)

[Enum](#page-231-5)

*Base ARObject*, *Describable*

<span id="page-233-8"></span>[String](#page-243-1)

*Class* **PersistencyKeyValuePair**

<span id="page-233-7"></span>currentData Type

previous ContractVersion

<span id="page-233-5"></span>previousData Type

[Enum](#page-228-5)

[PersistencyRedundancy](#page-237-0)

<span id="page-233-4"></span>[LevelUpdateStrategy](#page-228-5)

*Class PersistencyInterfaceElement* (abstract)

persistency use cases.

<span id="page-233-3"></span>[LevelUpdateStrategy](#page-231-5)

*Class* **PersistencyKeyValueDataTypeMapping**

the current version.

[StrongRevisionLabel](#page-243-1)

*Aggregated by* [PersistencyKeyValueStorageInterface.](#page-234-0)[dataTypeMapping](#page-234-7) *Attribute Type Mult. Kind Note*

target-configuration of persistency.

*Attribute Type Mult. Kind Note*

*Aggregated by* [PersistencyKeyValueStorage.](#page-234-1)[keyValuePair](#page-234-3)

*Subclasses* [PersistencyDataElement,](#page-228-4) [PersistencyFileElement](#page-231-0) *Attribute Type Mult. Kind Note*

*Base ARObject*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[Referrable](#page-240-3)*

<span id="page-233-2"></span>redundancy Handling

value for the value side of the key-value pair. Please note that it does not make sense to configure an initial value if

the [PersistencyDeploymentElement](#page-229-2)[.](#page-230-8) [updateStrategy](#page-230-8) is set to the value [delete](#page-231-4).

<span id="page-234-1"></span>0..1 ref This reference represents the data type applicable for the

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

<span id="page-234-0"></span>by the enclosing [PersistencyKeyValueStorage](#page-234-1).

value of the key-value pair.

4

<span id="page-234-5"></span>initValue ValueSpecification 0..1 aggr This aggregation represents the ability to define an initial

**Table A.32: PersistencyKeyValuePair**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

**Tags:** atp.recommendedPackage=PersistencyKeyValueStorages

*PackageElement*, *UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

AbstractImplementation

[PersistencyKeyValue](#page-233-6) [DataTypeMapping](#page-233-6)

*Class* **PersistencyKeyValueStorageInterface**

cases for data.

*[Referrable](#page-240-3)*

<span id="page-234-2"></span>[Element](#page-228-4)

<span id="page-234-6"></span>DataType

*Aggregated by* ARPackage.element

dataElement [PersistencyData](#page-228-4)

dataTypeFor Serialization

<span id="page-234-7"></span>dataType Mapping

*Note* This meta-class represents the ability to model a key-value storage on target-configuration level.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

**Table A.33: PersistencyKeyValueStorage**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface::Persistency

**Tags:** atp.recommendedPackage=PersistencyKeyValueStorageInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

*Note* This meta-class provides the ability to implement a [PortInterface](#page-238-5) for supporting persistency use

**Table A.34: PersistencyKeyValueStorageInterface**

235 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[PersistencyInterface](#page-232-2)*, *[PortInterface](#page-238-5)*,

*Element*, *[PersistencyDeployment](#page-229-1)*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *UploadableExclusive*

*Class* **PersistencyKeyValuePair**

<span id="page-234-4"></span>valueDataType AbstractImplementation DataType

*Class* **PersistencyKeyValueStorage**

*Aggregated by* ARPackage.element

<span id="page-234-3"></span>keyValuePair [PersistencyKeyValue](#page-233-1) [Pair](#page-233-1)

<span id="page-235-0"></span>**InstanceRef implemented by:** PortPrototypeIn

ExecutableInstanceRef

<span id="page-235-2"></span>for the mapping.

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-235-0)*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*,

*Class PersistencyPortPrototypeToDeploymentMapping* (abstract)

*UploadablePackageElement*

*Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToFileStorageMapping**

level to a given [PortPrototype](#page-238-3).

*Attribute Type Mult. Kind Note*

*Class* **PersistencyPortPrototypeToKeyValueStorageMapping**

*Attribute Type Mult. Kind Note*

[PersistencyKeyValue](#page-234-1)

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

storage.

[Storage](#page-234-1)

*Aggregated by* ARPackage.element

keyValue Storage

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

a [Process](#page-239-0), and a specific subclass of [PersistencyDeployment](#page-229-1). *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

*Note* This abstract bas class implements the shared functionality of all mapping between a [PortPrototype](#page-238-3),

*Subclasses* [PersistencyPortPrototypeToFileStorageMapping,](#page-235-2) [PersistencyPortPrototypeToKeyValueStorageMapping](#page-235-1)

portPrototype [PortPrototype](#page-238-3) 0..1 iref This reference represents the mapped PortPrototype.

process [Process](#page-239-0) 0..1 ref This reference represents the process required as context

**Table A.35: PersistencyPortPrototypeToDeploymentMapping**

*Note* This meta-class represents the ability to define a mapping between a collection of files on deployment

**Tags:** atp.recommendedPackage=PersistencyPortPrototypeToFileStorageMappings *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

fileStorage [PersistencyFileStorage](#page-232-1) 0..1 ref This reference represents the mapped file storage.

*Note* This meta-class represents the ability to define a mapping between a PortPrototype and a key-value

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable*

**Tags:** atp.recommendedPackage=PersistencyPortPrototypeToKeyValueStorageMappings

**Table A.37: PersistencyPortPrototypeToKeyValueStorageMapping**

236 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

*Element*, *[PersistencyPortPrototypeToDeploymentMapping](#page-235-0)*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*,

<span id="page-235-1"></span>0..1 ref This reference represents the mapped key-value storage.

**Table A.36: PersistencyPortPrototypeToFileStorageMapping**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*UploadableExclusivePackageElement*, *UploadablePackageElement*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*UploadableExclusivePackageElement*, *UploadablePackageElement*

*Element*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *UploadableExclusivePackageElement*,

*Class PersistencyRedundancyChecksum* (abstract)

*Base ARObject*, *[PersistencyRedundancyHandling](#page-237-0)*

*Class* **PersistencyRedundancyCrc**

*Enumeration* **PersistencyRedundancyEnum**

level. *Aggregated by [PersistencyInterface](#page-232-2)*[.redundancy](#page-232-4)

level.

decisions.

integrator decisions.

storage level.

*Literal Description*

<span id="page-236-1"></span>redundantPer Element

*Subclasses* [PersistencyRedundancyCrc,](#page-236-2) [PersistencyRedundancyHash](#page-237-5)

*Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note* – – – – –

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* Abstract class that defines the common attributes for implementations of redundancy.

*Aggregated by [PersistencyDeployment](#page-229-1)*[.redundancyHandling,](#page-229-4) *[PersistencyInterface](#page-232-2)*[.redundancyHandling](#page-233-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency *Note* This meta-class formally describes the usage of a CRC for the implementation of redundancy.

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-236-6)*, *[PersistencyRedundancyHandling](#page-237-0) Aggregated by [PersistencyDeployment](#page-229-1)*[.redundancyHandling,](#page-229-4) *[PersistencyInterface](#page-232-2)*[.redundancyHandling](#page-233-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::ComSpec

**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=2

key-value storage or on file level of a file storage.

<span id="page-236-3"></span>algorithmFamily String 0..1 attr This attribute identifies the algorithm family that is used to

<span id="page-236-4"></span>length PositiveInteger 0..1 attr This attribute describes the length of the CRC/Hash in the

**Table A.38: PersistencyRedundancyChecksum**

<span id="page-236-5"></span>**Table A.39: PersistencyRedundancyCrc**

*Note* This meta-class provides a way to specify in which way redundancy shall be applied on collection

none This value represents the requirement that redundancy measures are not applied on persistency

<span id="page-236-0"></span>redundant This value represents the requirement that redundancy measures are applied on persistency storage

**Table A.40: PersistencyRedundancyEnum**

237 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The nature of the redundant persistent storage is not further qualified and subject to integrator

This value represents the requirement that redundancy measures are applied on key-value level of a

The nature of the redundancy used on the persistent storage is not further qualified and subject to

<span id="page-236-6"></span>execute the CRC/Hash.

<span id="page-236-2"></span>unit bits.

<span id="page-237-0"></span>0..1 attr This attribute controls the scope in which the redundancy

<span id="page-237-1"></span>handling is applied.

*Class PersistencyRedundancyHandling* (abstract)

*Attribute Type Mult. Kind Note*

*Enumeration* **PersistencyRedundancyHandlingScopeEnum**

**Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

target-configuration. *Aggregated by [PersistencyRedundancyHandling](#page-237-0)*[.scope](#page-237-4)

[HandlingScopeEnum](#page-237-1)

*Base ARObject*

<span id="page-237-4"></span>scope [PersistencyRedundancy](#page-237-1)

*Literal Description*

*Class* **PersistencyRedundancyHash**

*Attribute Type Mult. Kind Note*

persistency Redundancy HandlingScope Element

<span id="page-237-3"></span><span id="page-237-2"></span>persistency Redundancy HandlingScope Storage

initialization VectorLength

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by [PersistencyDeployment](#page-229-1)*[.redundancyHandling,](#page-229-4) *[PersistencyInterface](#page-232-2)*[.redundancyHandling](#page-233-2)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Note* This meta-class provides values to control the scope of redundancy measures in the persistency

The redundancy handling shall be applied on element level (key-value pair and file).

<span id="page-237-5"></span>**Table A.42: PersistencyRedundancyHandlingScopeEnum**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Base ARObject*, *[PersistencyRedundancyChecksum](#page-236-6)*, *[PersistencyRedundancyHandling](#page-237-0) Aggregated by [PersistencyDeployment](#page-229-1)*[.redundancyHandling,](#page-229-4) *[PersistencyInterface](#page-232-2)*[.redundancyHandling](#page-233-2)

*Note* This meta-class formally describes the usage of a Hash for the implementation of redundancy.

<span id="page-237-6"></span>PositiveInteger 0..1 attr Length of the initialization vector.

**Table A.43: PersistencyRedundancyHash**

238 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

The redundancy handling shall be applied on storage (key-value storage and file storage) level.

**Table A.41: PersistencyRedundancyHandling**

*Note* This abstract base class represents a formal description of redundancy.

*Subclasses [PersistencyRedundancyChecksum](#page-236-6)*, [PersistencyRedundancyMOutOfN](#page-238-0)

*Class* **PersistencyRedundancyMOutOfN**

access to the data. *Base ARObject*, *[PersistencyRedundancyHandling](#page-237-0)*

*Class PortInterface* (abstract)

TriggerInterface

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components *Note* Base class for the ports of an AUTOSAR software component.

*Subclasses AbstractProvidedPortPrototype*, *[AbstractRequiredPortPrototype](#page-220-4)*

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Class PortPrototype* (abstract)

existence of ports.

DelegatedPort Annotation

Annotation

IoHwAbstractionServer

namespace (ordered)

clientServer Annotation

delegatedPort Annotation

ioHwAbstraction Server Annotation

modePort Annotation

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::PortInterface

*Package* M2::AUTOSARTemplates::AdaptivePlatform::PlatformModuleDeployment::Persistency

*Aggregated by [PersistencyDeployment](#page-229-1)*[.redundancyHandling,](#page-229-4) *[PersistencyInterface](#page-232-2)*[.redundancyHandling](#page-233-2)

*Note* This meta-class provides the ability to describe redundancy via an "M out of N" approach. In this case N

<span id="page-238-2"></span>m PositiveInteger 0..1 attr This attribute represents the "M" coordinate in the "M out

<span id="page-238-1"></span>n PositiveInteger 0..1 attr This attribute represents the "N" coordinate in the "M out

<span id="page-238-5"></span>**Table A.44: PersistencyRedundancyMOutOfN**

*Note* Abstract base class for an interface that is either provided or required by a port of a software component. *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3) Subclasses AbstractRawDataStreamInterface*, *AbstractSynchronizedTimeBaseInterface*, ClientServerInterface,

<span id="page-238-3"></span>**Table A.45: PortInterface**

*Base ARObject*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[Referrable](#page-240-3)*

ModePortAnnotation \* aggr Annotations on this mode port.

5

239 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

is the number of copies created and M is the minimum number of identical copies to justify a reliable read

<span id="page-238-0"></span>of N" scheme.

of N" scheme.

*CryptoInterface*, *DataInterface*, *DiagnosticPortInterface*, FirewallStateSwitchInterface, *IdsmAbstractPort Interface*, LogAndTraceInterface, ModeSwitchInterface, NetworkManagementPortInterface, *[Persistency](#page-232-2) [Interface](#page-232-2)*, *PlatformHealthManagementInterface*, [ServiceInterface,](#page-241-1) *StateManagementPortInterface*,

<span id="page-238-4"></span>SymbolProps \* aggr This represents the SymbolProps used for the definition

The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional

ClientServerAnnotation \* aggr Annotation of this PortPrototype with respect to client/

server communication.

\* aggr Annotations on this IO Hardware Abstraction port.

0..1 aggr Annotations on this delegated port.

**Stereotypes:** atpSplitable

**Tags:** atp.Splitkey=namespace.shortName

of a hierarchical namespace applicable for the generation of code artifacts out of the definition of a ServiceInterface.

4

TriggerPortAnnotation \* aggr Annotations on this trigger port.

*Base ARElement*, *ARObject*, *AbstractExecutionContext*, *AtpClassifier*, *CollectableElement*, *[Identifiable](#page-225-5)*,

design ProcessDesign 0..1 ref This reference represents the identification of the

preMapping Boolean 0..1 attr This attribute describes whether the executable is

**Table A.47: Process**

240 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

executable [Executable](#page-223-0) \* ref Reference to executable that is executed in the process.

*Note* This meta-class provides information required to execute the referenced [Executable](#page-223-0).

**Table A.46: PortPrototype**

NvDataPortAnnotation \* aggr Annotations on this non voilatile data port.

PortPrototypeProps 0..1 aggr This attribute allows for the definition of further

\* aggr Annotations on this parameter port.

communication.

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *Uploadable*

reference.

String 0..1 attr This attribute specifies which functional cluster the

PositiveInteger 0..1 attr This attribute defines how often a process shall be

start once

**Stereotypes:** atpUriDef

Process is affiliated with.

restarted if the start fails.

preloaded into the memory.

\* aggr Applicable startup configurations.

0..1 aggr Set of Process States that are defined for the process.

qualification of the semantics of a PortPrototype.

design-time representation for the Process that owns the

numberOfRestartAttempts = "0" OR Attribute not existing,

This attribute is used to support the modeling of execution dependencies that utilize the condition of process state. Please note that the process states may not be modeled arbitrarily at any stage of the AUTOSAR workflow because the supported states are standardized in the context of the SWS Execution Management [\[4\]](#page-13-6).

numberOfRestartAttempts = "1", start a second time

\* aggr Collection of annotations of this ports sender/receiver

*Class PortPrototype* (abstract)

ParameterPort Annotation

SenderReceiver Annotation

*PackageElement*

*Attribute Type Mult. Kind Note*

ModeDeclarationGroup

StateDependentStartup

Prototype

Config

*Aggregated by* ARPackage.element

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ExecutionManifest

<span id="page-239-0"></span>**Tags:** atp.recommendedPackage=Processes

nvDataPort Annotation

parameterPort Annotation

portPrototype Props

senderReceiver Annotation

functionCluster Affiliation

numberOf RestartAttempts

processState Machine

stateDependent StartupConfig

*Class* **Process**

triggerPort Annotation

*Class* **ProcessToMachineMapping**

design ProcessDesignTo

*Class* **RPortPrototype**

*Class Referrable* (abstract)

*Base ARObject*

nonOsModule Instantiation

persistency CentralStorage

<span id="page-240-2"></span>URI

required Interface

of further properties, e.g. timeouts. *Base ARObject*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *[Referrable](#page-240-3) Aggregated by* ProcessToMachineMappingSet.processToMachineMapping *Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*MultilanguageReferrable*, *[PortPrototype](#page-238-3)*, *[Referrable](#page-240-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Component port requiring a certain port interface.

*Aggregated by AtpClassifier*.atpFeature, *SwComponentType*.port *Attribute Type Mult. Kind Note*

*Attribute Type Mult. Kind Note*

MachineDesignMapping

[NonOsModule](#page-227-0) [Instantiation](#page-227-0)

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SubSystemDesign::MachineManifest

*Note* This meta-class has the ability to associate a Process with a Machine. This relation involves the definition

machine Machine 0..1 ref This reference identifies the Machine in the context of the

process [Process](#page-239-0) 0..1 ref This reference identifies the Process in the context of the

shallNotRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

shallRunOn ProcessorCore \* ref This reference indicates a collection of cores onto which

<span id="page-240-0"></span>**Table A.48: ProcessToMachineMapping**

*Base ARObject*, *[AbstractRequiredPortPrototype](#page-220-4)*, *AtpBlueprintable*, *AtpFeature*, *AtpPrototype*, *[Identifiable](#page-225-5)*,

[PortInterface](#page-238-5) 0..1 tref The interface that this port requires.

<span id="page-240-3"></span>**Table A.49: RPortPrototype**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

5

241 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

UriString 0..1 attr This attribute identifies a central place for the mapped

information.

<span id="page-240-1"></span>0..1 ref This reference represents the identification of the

ProcessToMachineMapping.

ProcessToMachineMapping.

**Stereotypes:** isOfType

the mapped process shall not be executing.

the mapped process shall be executing.

0..1 ref This supports the optional case that the process represents a platform module.

Mapping that owns the reference.

design-time representation for the ProcessToMachine

Process to store the list of available storages and version

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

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

4

<span id="page-241-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-241-1"></span>**Table A.50: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *PackageableElement*, *[PortInterface](#page-238-5)*, *[Referrable](#page-240-3)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

5

242 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

Point.shortLabel

xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=20

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

**Tags:** atp.recommendedPackage=ServiceInterfaces

methods, events and fields.

*Attribute Type Mult. Kind Note*

*Class Referrable* (abstract)

*Class* **ServiceInterface**

*Aggregated by* ARPackage.element

shortName Fragment

4

<span id="page-242-0"></span>**Table A.51: ServiceInterface**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

*Attribute Type Mult. Kind Note*

ActivationActionEnum

[StrongRevisionLabel](#page-243-1)

CryptoService Certificate

**Tags:** atp.recommendedPackage=SoftwarePackages

*Note* This meta-class represents the ability to formalize the content of a software package.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-225-5)*, *MultilanguageReferrable*, *Packageable Element*, *[Referrable](#page-240-3)*, *UploadableDeploymentElement*, *UploadablePackageElement*

artifactLocator ArtifactLocator 0..1 aggr This attribute identifies the software package at

model.

PositiveInteger 0..1 attr This size represents the size of the compressed Software Package.

TimeValue 0..1 attr This attribute provides an estimation about how long the

RevisionLabelString 0..1 attr This attribute identifies the minimum supported version of

Documentation 0..1 ref The referenced Documentation is supposed to provide a

PositiveInteger 0..1 attr This attribute gives an indication about the storage that

packager's signature.

packagerId PositiveInteger 0..1 attr This attribute identifies Id of the organization that provides

softwareCluster SoftwareCluster 0..1 ref This reference identifies the SoftwareCluster that belongs

**Table A.52: SoftwarePackage**

243 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**Tags:**

Point.shortLabel

xml.sequenceOffset=60

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

0..1 attr This attribute defines the action to be taken in the step of processing the enclosing SoftwarePackage.

installation of the SoftwareCluster completed.

configuration time, out of the context of an AUTOSAR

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

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

trigger Trigger \* aggr This represents the collection of triggers defined in the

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

uncompressed SoftwareCluster

Size

<span id="page-242-1"></span>actionType [SoftwarePackageAction](#page-243-3) [TypeEnum](#page-243-3)

[String](#page-243-1)

*Enumeration* **SoftwarePackageActionTypeEnum**

install Do a clean installation of a SoftwareCluster.

update Update a previously installed SoftwareCluster.

*Aggregated by* [SoftwarePackage](#page-242-0)[.actionType](#page-242-1)

remove Remove a SoftwareCluster.

*Primitive* **StrongRevisionLabelString**

**Tags:**

xml.xsd.type=string

*Class* «atpVariation» **SwDataDefProps**

*Package* M2::MSR::DataDictionary::DataDefProperties

implementing limitations.

and swCalprmAxisSet

Value

SwDataDefProps covers various aspects:

*Literal Description*

update Configuration

*Package* M2::AUTOSARTemplates::AdaptivePlatform::SoftwareDistribution

<span id="page-243-3"></span>**Tags:** atp.EnumerationLiteralIndex=1

**Tags:** atp.EnumerationLiteralIndex=2

**Tags:** atp.EnumerationLiteralIndex=0

<span id="page-243-0"></span>Execute a configuration update. **Tags:** atp.EnumerationLiteralIndex=3

*Note* This enumeration provides a choice of possible actions for the handling of a software package.

<span id="page-243-1"></span>**Table A.53: SoftwarePackageActionTypeEnum**

*Note* This primitive represents a revision label which identifies an object under version control. It represents a

xml.xsd.pattern=(0|[1-9]\d\*)\.(0|[1-9]\d\*)\.(0|[1-9]\d\*)(-((0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-z A-Z-]\*)(\.(0|[1-9]\d\*|\d\*[a-zA-Z-][0-9a-zA-Z-]\*))\*))?(\+([0-9a-zA-Z-]+(\.[0-9a-zA-Z-]+)\*))?

<span id="page-243-2"></span>**Table A.54: StrongRevisionLabelString**

*Note* This class is a collection of properties relevant for data objects under various aspects. One could

• Access policy for the MCD system, mainly expressed by swCalibrationAccess

5

244 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

objects of all classes in which SwDataDefProps is aggregated.

• Code generation policy provided by swRecordLayout **Tags:** vh.latestBindingTime=codeGenerationTime

pattern which requires three integer numbers separated by a dot, representing from left to right Major Version, MinorVersion, PatchVersion and additional labels for pre-release version and build metadata. Legal patterns are for example: 1.0.0-alpha+001 1.0.0+20130313144700 1.0.0-beta+exp.sha.5114f85

consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control Instance MSR-DCI) has the task of

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout

• Implementation aspects, mainly expressed by swImplPolicy, swVariableAccessImplPolicy, swAddr Method, swPointerTagetProps, baseType, implementationDataType and additionalNativeTypeQualifier

• Semantics of the data element, mainly expressed by compuMethod and/or unit, dataConstr, invalid

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::PrimitiveTypes

xml.xsd.customType=STRONG-REVISION-LABEL-STRING

4

ImplementationDataTypeElement.swDataDefProps, *DataPrototype*.swDataDefProps, DataPrototype TransformationProps.networkRepresentationProps, DiagnosticDataElement.swDataDefProps, Diagnostic EnvDataElementCondition.swDataDefProps, DltArgument.networkRepresentation, FlatInstance Descriptor.swDataDefProps, ImplementationDataTypeElement.swDataDefProps, InstantiationDataDef Props.swDataDefProps, ISignal.networkRepresentationProps, McDataInstance.resultingProperties, ParameterAccess.swDataDefProps, PerInstanceMemory.swDataDefProps, *ReceiverComSpec*.network Representation, SecurityEventContextDataElement.networkRepresentation, *SenderComSpec*.network Representation, SomeipDataPrototypeTransformationProps.networkRepresentation, SwPointerTarget Props.swDataDefProps, SwServiceArg.swDataDefProps, SwSystemconst.swDataDefProps, System

NativeDeclarationString 0..1 attr This attribute is used to declare native qualifiers of the

**Tags:**

be put into one string.

xml.roleElement=true xml.roleWrapperElement=true xml.sequenceOffset=20 xml.typeElement=false xml.typeWrapperElement=false

this data object.

system.

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

**Tags:** xml.sequenceOffset=210

0..1 attr This attribute controls the presentation of the related data for measurement and calibration tools.

e.g. in documents or in a measurement and calibration

...) related to the current data object.

programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to

*Aggregated by [AutosarDataType](#page-221-2)*[.swDataDefProps,](#page-221-1) CompositeNetworkRepresentation.networkRepresentation, Cpp

annotation Annotation \* aggr This aggregation allows to add annotations (yellow pads

baseType SwBaseType 0..1 ref Base type associated with the containing data object.

compuMethod CompuMethod 0..1 ref Computation method associated with the semantics of

displayFormat DisplayFormatString 0..1 attr This property describes how a number is to be rendered

5

245 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

dataConstr DataConstr 0..1 ref Data constraint for this data object.

*Class* «atpVariation» **SwDataDefProps**

Signal.physicalProps

DisplayPresentation

Enum

*Attribute Type Mult. Kind Note*

*Base ARObject*

additionalNative TypeQualifier

display Presentation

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

SwDataDependency 0..1 aggr Describes how the value of the data object has to be

5

246 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

MCD system).

a base type directly **Tags:** xml.sequenceOffset=215

**Tags:** xml.sequenceOffset=255

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=200

xml.sequenceOffset=170 xml.typeElement=false

0..1 attr Specifies the read or write access by MCD tools for this

a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly

• the data type of an SwServiceArg, if it does not refer to

added to or subtracted from the value of a DataPrototype

when using up/down keys while calibrating.

association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already specifying the memory

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of the referenced Sw

curve or map etc. This is mainly applicable to calibration

calculated from the value of another data object (by the

• redefinition of an ImplementationDataType via a "typedef" to another ImplementationDatatype • the target type of a pointer (see SwPointerTarget Props), if it does not refer to a base type directly • the data type of an array or record element within an ImplementationDataType, if it does not refer to a base

4

invalidValue ValueSpecification 0..1 aggr Optional value to express invalidity of the actual data

stepSize Float 0..1 attr This attribute can be used to define a value which is

swAddrMethod SwAddrMethod 0..1 ref Addressing method related to this data object. Via an

swAlignment AlignmentType 0..1 attr The attribute describes the intended typical alignment of

*Class* «atpVariation» **SwDataDefProps**

DataType

AbstractImplementation

implementation DataType

swBit

Set

Representation

swCalibration Access

swCalprmAxis

swComparison Variable

swData Dependency SwCalibrationAccess

Enum

host-variable for a bit variable. Only applicable to bit

quantization of data objects early on in the design

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present

In the case of a development phase without a fixed conversion formula, a pre-specification can occur through

The resolution is specified in the physical domain

be applied for interpolation. The keyword needs to be related to the interpolation routine which needs to be

do not appear in the memory, their derivation is much more dependent on other objects and hence they shall

involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by

So this attribute can be used in an early phase to express the desired refresh timing and later on to specify the real

4

objects. **Tags:**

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

<span id="page-246-0"></span>swTextProps [SwTextProps](#page-247-1) 0..1 aggr the specific properties if the data object is a text object.

5

247 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

xml.sequenceOffset=220 xml.typeElement=false

**Tags:** xml.sequenceOffset=230

implicitly in the conversion formula).

according to the property "unit". **Tags:** xml.sequenceOffset=240

**Tags:** xml.sequenceOffset=250

have a swDataDependency . **Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

another data object.

swIntendedResolution.

swHostVariable SwVariableRefProxy 0..1 aggr Contains a reference to a variable which serves as a

swImplPolicy SwImplPolicyEnum 0..1 attr Implementation policy for this data object.

*Class* «atpVariation» **SwDataDefProps**

swIntended Resolution

swInterpolation Method

swPointerTarget

Props

swRecord Layout

swRefresh Timing

4

Numerical 0..1 attr This represents the size of a Value Block

**Tags:**

on.

unit Unit 0..1 ref Physical unit associated with the semantics of this data

<span id="page-247-1"></span>**Table A.55: SwDataDefProps**

*Note* This meta-class expresses particular properties applicable to strings in variables or calibration

<span id="page-247-0"></span>baseType SwBaseType 0..1 ref This is the base type of one character in the string. In

5

248 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

Numerical \* attr This attribute is used to specify the dimensions of a value

**Stereotypes:** atpVariation

xml.sequenceOffset=80

more than one dimension.

**Stereotypes:** atpVariation

vh.latestBindingTime=preCompileTime

block (VAL\_BLK) for the case that that value block has

The dimensions given in this attribute are ordered such that the first entry represents the first dimension, the second entry represents the second dimension, and so

For one-dimensional value blocks the attribute swValue BlockSize shall be used and this attribute shall not exist.

**Tags:** vh.latestBindingTime=preCompileTime

are specified the units shall be compatible.

0..1 ref The referenced ApplicationPrimitiveDataType represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes

> CompuMethod, Unit, and BaseType. **Tags:** xml.sequenceOffset=355

0..1 attr This attribute controls the semantics of the arraysize for

**Tags:** xml.sequenceOffset=30

DataType.

SAE J1939.

Type.

the array representing the string in an Implementation

particular this baseType denotes the intended encoding of the characters in the string on level of ApplicationData

It is there to support a safe conversion between ApplicationDatatype and ImplementationDatatype, even for variable length strings as required e.g. for Support of

**Tags:** xml.sequenceOffset=350

object. This attribute applies if no compuMethod is specified. If both units (this as well as via compuMethod)

*Class* «atpVariation» **SwDataDefProps**

ApplicationPrimitive

*Package* M2::MSR::DataDictionary::DataDefProperties

*Attribute Type Mult. Kind Note*

parameters.

*Aggregated by* [SwDataDefProps.](#page-243-2)[swTextProps](#page-246-0)

Enum

ArraySizeSemantics

DataType

*Class* **SwTextProps**

*Base ARObject*

arraySize Semantics

swValueBlock Size

swValueBlock SizeMult (ordered)

valueAxisData Type

4

swMaxTextSize Integer 0..1 attr Specifies the maximum text size in characters. Note the

**Table A.56: SwTextProps**

249 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

maximum length swMaxTextSize.

**Tags:** xml.sequenceOffset=40

corresponding baseType. **Stereotypes:** atpVariation

xml.sequenceOffset=20

size in bytes depends on the encoding in the

vh.latestBindingTime=preCompileTime

filler character.

Semantics.

**Tags:**

The value will be interpreted according to the encoding specified in the associated base type of the data object, e.g. 0x30 (hex) represents the ASCII character zero as filler character and 0 (dec) represents an end of string as

The usage of the fill character depends on the arraySize

swFillCharacter Integer 0..1 attr Filler character for text parameter to pad up to the

*Class* **SwTextProps**

<span id="page-249-0"></span>**B Demands and Constraints on Base Software**

This chapter lists the demands or constraints of this functional cluster for the Base Software on which the AUTOSAR Adaptive Platform is running on (usually a POSIX-

In many cases, [Persistency](#page-11-2) uses advanced hardware and software facilities like caching and buffering, that may lead to data loss in case the ECU is switched off immediately after data was written. Using [redundancy](#page-12-1), data consistency can still be established, but to minimize the time in which a change of stored data can be lost, an integrator has to configure the system appropriately. A final guidance on how to configure the system has to be provided by a software supplier together with an implementation of [Persistency](#page-11-2), because it is highly dependent on the actual implementation. Still, this chapter gives some guidance on what is probably needed based on the

In this scenario, [Persistency](#page-11-2) will probably use the POSIX fsync() function. Unfortunately, fsync() just ensures that the POSIX subsystem flushes all buffers, but does not in all cases ensure that the file system also clears its caches, and in addition not all file systems are able to ensure that hardware device caches are flushed as well. Therefore, in some cases the actual transmission of the changed information to the hardware will happen asynchronously, i.e. after the methods [ara::](#page-166-0) [per::KeyValueStorage::SyncToStorage](#page-166-0) or [ara::per::ReadWriteAcces-](#page-213-0)

**Description:** To achieve synchronous behavior of [ara::per::KeyValueStor](#page-166-0)[age::SyncToStorage](#page-166-0) or [ara::per::ReadWriteAccessor::SyncToFile](#page-213-0), an integrator of an adaptive application that uses [Persistency](#page-11-2) has to ensure that a suitable file system is used and configured in a way that either all changes result in immediate changes to the hardware storage, or that fsync() has completely syn-

**Rationale:** [Persistency](#page-11-2) implementations that use a file system will usually rely on fsync() for ensuring synchronous behavior of [ara::per::KeyValueStorage::](#page-166-0)

250 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[SyncToStorage](#page-166-0) or [ara::per::ReadWriteAccessor::SyncToFile](#page-213-0).

**(normative)**

compatible operating system).

implementation variants described in [Section](#page-14-2) [4.2.](#page-14-2)

[sor::SyncToFile](#page-213-0) return to the application.

chronous behavior.

<span id="page-249-2"></span>**[SWS\_PER\_00575] Synchronous Sync** d**Type:** Demand

**Supporting Material:** Documentation of POSIX fsync().c

<span id="page-249-1"></span>**B.1 Based on a File System**

<span id="page-250-0"></span>**B.2 Direct Access to Storage Hardware**

In this scenario, [Persistency](#page-11-2) has very tight control of the operations of the hardware, and can take care of synchronous behavior of the methods [ara::](#page-166-0) [per::KeyValueStorage::SyncToStorage](#page-166-0) or [ara::per::ReadWriteAcces](#page-213-0)[sor::SyncToFile](#page-213-0). Any additional necessities for the integration in the system are

251 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

expected to be provided with the documentation of the specific implementation.

<span id="page-251-0"></span>**C Platform Extension Interfaces (normative)**

This functional cluster does not specify any Platform Extension Interfaces.

252 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

<span id="page-252-0"></span>**D Not Implemented Requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* RS\_AP\_00170, RS\_AP\_00171, RS\_AP\_00172

vides a rationale.

**Specification**

**Specification**

SharedHandle.c

*Upstream requirements:* RS\_AP\_00173

This chapter lists all functional requirements specified in the corresponding requirement specifications that are not implemented or violated by this specification and pro-

*Upstream requirements:* RS\_AP\_00111, RS\_AP\_00114, RS\_AP\_00116, RS\_AP\_00124, RS\_-

**[SWS\_PER\_NA\_00002] Invalid Specifier Requirements Not Applicable to this**

dHaving Persistency return an error allows for flexible handling of not configured stor-

**[SWS\_PER\_NA\_00003] Access Sharing Requirements Not Applicable to this**

dPersistency allows opening the same storage twice, the access is handled through a

253 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

ages, and reduces the dependency of the code on a specific configuration.c

AP\_00130, RS\_AP\_00138, RS\_AP\_00142, RS\_AP\_00148, RS\_AP\_- 00150, RS\_AP\_00151, RS\_AP\_00154, RS\_AP\_00155, RS\_AP\_00156

**[SWS\_PER\_NA\_00001] Requirements Not Applicable to this Specification**

<span id="page-253-0"></span>**E Change History of AUTOSAR Traceable Items**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R24-11**

<span id="page-253-2"></span>**E.1.1 Added Specification Items in R24-11**

<span id="page-253-3"></span>**E.1.2 Changed Specification Items in R24-11**

[\[SWS\\_PER\\_20072\]](#page-115-2)

This chapter provides an overview of the history of constraints and specification items. Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-253-1"></span>**E.1 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00574\]](#page-87-3) [\[SWS\\_PER\\_00575\]](#page-249-2) [\[SWS\\_PER\\_00576\]](#page-125-3) [\[SWS\\_PER\\_00577\]](#page-126-1) [\[SWS\\_PER\\_00578\]](#page-121-2) [\[SWS\\_PER\\_00579\]](#page-62-1) [\[SWS\\_PER\\_00580\]](#page-54-3) [\[SWS\\_PER\\_00581\]](#page-54-4) [\[SWS\\_PER\\_00582\]](#page-131-3) [\[SWS\\_PER\\_10001\]](#page-117-3) [\[SWS\\_PER\\_10002\]](#page-117-4) [\[SWS\\_PER\\_10003\]](#page-118-1) [\[SWS\\_PER\\_20001\]](#page-89-4) [\[SWS\\_PER\\_20002\]](#page-89-5) [\[SWS\\_PER\\_20003\]](#page-90-0) [\[SWS\\_PER\\_20004\]](#page-90-1) [\[SWS\\_PER\\_20005\]](#page-90-2) [\[SWS\\_PER\\_20006\]](#page-91-0) [\[SWS\\_PER\\_20007\]](#page-91-1) [\[SWS\\_PER\\_20008\]](#page-91-2) [\[SWS\\_PER\\_20009\]](#page-92-0) [\[SWS\\_PER\\_20010\]](#page-92-1) [\[SWS\\_PER\\_20011\]](#page-93-0) [\[SWS\\_PER\\_20012\]](#page-93-1) [\[SWS\\_PER\\_20013\]](#page-93-2) [\[SWS\\_PER\\_20014\]](#page-94-0) [\[SWS\\_PER\\_20015\]](#page-94-1) [\[SWS\\_PER\\_20016\]](#page-94-2) [\[SWS\\_PER\\_20017\]](#page-95-0) [\[SWS\\_PER\\_20018\]](#page-95-1) [\[SWS\\_PER\\_20019\]](#page-95-2) [\[SWS\\_PER\\_20020\]](#page-96-1) [\[SWS\\_PER\\_20021\]](#page-96-2) [\[SWS\\_PER\\_20022\]](#page-97-0) [\[SWS\\_PER\\_20023\]](#page-97-1) [\[SWS\\_PER\\_20024\]](#page-98-0) [\[SWS\\_PER\\_20025\]](#page-98-1) [\[SWS\\_PER\\_20026\]](#page-98-2) [\[SWS\\_PER\\_20027\]](#page-99-1) [\[SWS\\_PER\\_20031\]](#page-99-2) [\[SWS\\_PER\\_20032\]](#page-100-0) [\[SWS\\_PER\\_20033\]](#page-100-1) [\[SWS\\_PER\\_20034\]](#page-100-2) [\[SWS\\_PER\\_20035\]](#page-101-1) [\[SWS\\_PER\\_20036\]](#page-101-2) [\[SWS\\_PER\\_20037\]](#page-102-1) [\[SWS\\_PER\\_20038\]](#page-102-2) [\[SWS\\_PER\\_20039\]](#page-103-1) [\[SWS\\_PER\\_20040\]](#page-103-2) [\[SWS\\_PER\\_20041\]](#page-104-1) [\[SWS\\_PER\\_20042\]](#page-104-2) [\[SWS\\_PER\\_20043\]](#page-104-3) [\[SWS\\_PER\\_20044\]](#page-105-3) [\[SWS\\_PER\\_20045\]](#page-105-4) [\[SWS\\_PER\\_20046\]](#page-105-5) [\[SWS\\_PER\\_20047\]](#page-106-1) [\[SWS\\_PER\\_20048\]](#page-106-2) [\[SWS\\_PER\\_20049\]](#page-106-3) [\[SWS\\_PER\\_20050\]](#page-107-1) [\[SWS\\_PER\\_20051\]](#page-107-2) [\[SWS\\_PER\\_20052\]](#page-107-3) [\[SWS\\_PER\\_20053\]](#page-108-1) [\[SWS\\_PER\\_20054\]](#page-108-2) [\[SWS\\_PER\\_20055\]](#page-108-3) [\[SWS\\_PER\\_20056\]](#page-109-1) [\[SWS\\_PER\\_20057\]](#page-109-2) [\[SWS\\_PER\\_20058\]](#page-110-1) [\[SWS\\_PER\\_20059\]](#page-110-2) [\[SWS\\_PER\\_20060\]](#page-110-3) [\[SWS\\_PER\\_20061\]](#page-111-1) [\[SWS\\_PER\\_20062\]](#page-111-2) [\[SWS\\_PER\\_20063\]](#page-112-0) [\[SWS\\_PER\\_20064\]](#page-112-1) [\[SWS\\_PER\\_20065\]](#page-112-2) [\[SWS\\_PER\\_20066\]](#page-113-0) [\[SWS\\_PER\\_20067\]](#page-113-1) [\[SWS\\_PER\\_20068\]](#page-113-2) [\[SWS\\_PER\\_20069\]](#page-114-0) [\[SWS\\_PER\\_20070\]](#page-114-1) [\[SWS\\_PER\\_20071\]](#page-114-2)

[\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00313\]](#page-147-2) [\[SWS\\_PER\\_00315\]](#page-148-2) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00343\]](#page-212-4) [\[SWS\\_PER\\_00350\]](#page-148-3) [\[SWS\\_PER\\_00355\]](#page-145-2) [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00383\]](#page-59-4) [\[SWS\\_PER\\_00385\]](#page-60-4) [\[SWS\\_PER\\_00388\]](#page-63-5) [\[SWS\\_PER\\_00389\]](#page-64-1)

254 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00392\]](#page-65-2) [\[SWS\\_PER\\_00393\]](#page-66-1) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00537\]](#page-37-0) [\[SWS\\_PER\\_00541\]](#page-38-0)

<span id="page-254-4"></span>**E.2 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00567\]](#page-124-1) [\[SWS\\_PER\\_00568\]](#page-134-3) [\[SWS\\_PER\\_00569\]](#page-139-3) [\[SWS\\_PER\\_00570\]](#page-86-2)

[\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00339\]](#page-154-4) [\[SWS\\_PER\\_00340\]](#page-178-3) [\[SWS\\_PER\\_00342\]](#page-199-3) [\[SWS\\_PER\\_00343\]](#page-212-4) [\[SWS\\_PER\\_00354\]](#page-144-3) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00359\]](#page-137-3) [\[SWS\\_PER\\_00362\]](#page-131-2) [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00386\]](#page-61-4) [\[SWS\\_PER\\_00387\]](#page-62-0) [\[SWS\\_PER\\_00396\]](#page-67-3) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00409\]](#page-88-1)

255 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00568\]](#page-134-3) [\[SWS\\_PER\\_00569\]](#page-139-3)

<span id="page-254-1"></span>**E.1.4 Added Constraints in R24-11**

<span id="page-254-2"></span>**E.1.5 Changed Constraints in R24-11**

<span id="page-254-3"></span>**E.1.6 Deleted Constraints in R24-11**

**AUTOSAR Release R23-11**

<span id="page-254-5"></span>**E.2.1 Added Specification Items in R23-11**

<span id="page-254-6"></span>**E.2.2 Changed Specification Items in R23-11**

[\[SWS\\_PER\\_00571\]](#page-36-5) [\[SWS\\_PER\\_00572\]](#page-57-2) [\[SWS\\_PER\\_00573\]](#page-58-4)

[\[SWS\\_PER\\_CONSTR\\_00007\]](#page-219-3)

[SWS\_PER\_00410]

none

none

<span id="page-254-0"></span>**E.1.3 Deleted Specification Items in R24-11**

[\[SWS\\_PER\\_00411\]](#page-146-2) [\[SWS\\_PER\\_00412\]](#page-146-3) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00435\]](#page-174-3) [\[SWS\\_PER\\_00436\]](#page-175-2) [\[SWS\\_PER\\_00437\]](#page-175-3) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00440\]](#page-86-0) [\[SWS\\_PER\\_00441\]](#page-176-2) [\[SWS\\_PER\\_00442\]](#page-176-3) [\[SWS\\_PER\\_00443\]](#page-177-2) [\[SWS\\_PER\\_00444\]](#page-177-3) [\[SWS\\_PER\\_00445\]](#page-178-4) [\[SWS\\_PER\\_00446\]](#page-67-4) [\[SWS\\_PER\\_00447\]](#page-51-2) [\[SWS\\_PER\\_00448\]](#page-52-0) [\[SWS\\_PER\\_00463\]](#page-53-1) [\[SWS\\_PER\\_00477\]](#page-58-1)

[\[SWS\\_PER\\_CONSTR\\_00001\]](#page-55-1) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-55-2) [\[SWS\\_PER\\_CON-](#page-65-3)

<span id="page-255-4"></span>**E.3 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00536\]](#page-36-4) [\[SWS\\_PER\\_00537\]](#page-37-0) [\[SWS\\_PER\\_00538\]](#page-37-1) [\[SWS\\_PER\\_00539\]](#page-37-2) [\[SWS\\_PER\\_00540\]](#page-37-3) [\[SWS\\_PER\\_00541\]](#page-38-0) [\[SWS\\_PER\\_00542\]](#page-38-1) [\[SWS\\_PER\\_00543\]](#page-38-2) [\[SWS\\_PER\\_00544\]](#page-39-0) [\[SWS\\_PER\\_00545\]](#page-40-1) [\[SWS\\_PER\\_00546\]](#page-41-0) [\[SWS\\_PER\\_00547\]](#page-46-0) [\[SWS\\_PER\\_00548\]](#page-46-1) [\[SWS\\_PER\\_00549\]](#page-85-1) [\[SWS\\_PER\\_00550\]](#page-85-2) [\[SWS\\_PER\\_00551\]](#page-78-0) [\[SWS\\_PER\\_00552\]](#page-78-1) [\[SWS\\_PER\\_00553\]](#page-79-0) [\[SWS\\_PER\\_00554\]](#page-158-1) [\[SWS\\_PER\\_00555\]](#page-51-3) [\[SWS\\_PER\\_00556\]](#page-57-1) [\[SWS\\_PER\\_00557\]](#page-83-3) [\[SWS\\_PER\\_00558\]](#page-59-2) [\[SWS\\_PER\\_00559\]](#page-59-1) [\[SWS\\_PER\\_00560\]](#page-63-3) [\[SWS\\_PER\\_00561\]](#page-63-4) [\[SWS\\_PER\\_00562\]](#page-63-1) [\[SWS\\_PER\\_00563\]](#page-63-2) [\[SWS\\_PER\\_00564\]](#page-38-3) [\[SWS\\_PER\\_00565\]](#page-74-4) [\[SWS\\_PER\\_00566\]](#page-74-5)

256 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00479\]](#page-58-3) [\[SWS\\_PER\\_00518\]](#page-80-4) [\[SWS\\_PER\\_00533\]](#page-84-1)

<span id="page-255-0"></span>**E.2.3 Deleted Specification Items in R23-11**

<span id="page-255-1"></span>**E.2.4 Added Constraints in R23-11**

<span id="page-255-2"></span>**E.2.5 Changed Constraints in R23-11**

<span id="page-255-3"></span>**E.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R22-11**

<span id="page-255-5"></span>**E.3.1 Added Specification Items in R22-11**

[\[SWS\\_PER\\_CONSTR\\_00005\]](#page-65-3) [\[SWS\\_PER\\_CONSTR\\_00006\]](#page-82-4)

[SWS\_PER\_00320]

none

none

[STR\\_00005\]](#page-65-3)

<span id="page-256-0"></span>**E.3.2 Changed Specification Items in R22-11**

<span id="page-256-1"></span>**E.3.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R21-11**

<span id="page-256-3"></span>**E.4.1 Added Specification Items in R21-11**

none

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0) [\[SWS\\_PER\\_00303\]](#page-75-2) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00390\]](#page-64-2) [\[SWS\\_PER\\_00394\]](#page-66-2) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00440\]](#page-86-0) [\[SWS\\_PER\\_00449\]](#page-43-2) [\[SWS\\_PER\\_00450\]](#page-43-3) [\[SWS\\_PER\\_00451\]](#page-44-0) [\[SWS\\_PER\\_00453\]](#page-46-3) [\[SWS\\_PER\\_00455\]](#page-47-1) [\[SWS\\_PER\\_00464\]](#page-42-2) [\[SWS\\_PER\\_00465\]](#page-43-1) [\[SWS\\_PER\\_00466\]](#page-43-4) [\[SWS\\_PER\\_00467\]](#page-44-1) [\[SWS\\_PER\\_00468\]](#page-44-2) [\[SWS\\_PER\\_00491\]](#page-69-2) [\[SWS\\_PER\\_00492\]](#page-70-0) [\[SWS\\_PER\\_00493\]](#page-85-3) [\[SWS\\_PER\\_00512\]](#page-78-4) [\[SWS\\_PER\\_00513\]](#page-79-2)

[\[SWS\\_PER\\_00529\]](#page-83-0) [\[SWS\\_PER\\_00530\]](#page-83-1) [\[SWS\\_PER\\_00531\]](#page-83-2) [SWS\_PER\_NA]

<span id="page-256-2"></span>**E.4 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00452\]](#page-46-2) [\[SWS\\_PER\\_00453\]](#page-46-3) [\[SWS\\_PER\\_00454\]](#page-46-4) [\[SWS\\_PER\\_00455\]](#page-47-1) [\[SWS\\_PER\\_00456\]](#page-57-0) [\[SWS\\_PER\\_00457\]](#page-79-1) [\[SWS\\_PER\\_00458\]](#page-86-1) [\[SWS\\_PER\\_00459\]](#page-154-3) [\[SWS\\_PER\\_00460\]](#page-179-3) [\[SWS\\_PER\\_00461\]](#page-199-2) [\[SWS\\_PER\\_00462\]](#page-212-3) [\[SWS\\_PER\\_00463\]](#page-53-1) [\[SWS\\_PER\\_00464\]](#page-42-2) [\[SWS\\_PER\\_00465\]](#page-43-1) [\[SWS\\_PER\\_00466\]](#page-43-4) [\[SWS\\_PER\\_00467\]](#page-44-1) [\[SWS\\_PER\\_00468\]](#page-44-2) [\[SWS\\_PER\\_00469\]](#page-54-0) [\[SWS\\_PER\\_00470\]](#page-54-1) [\[SWS\\_PER\\_00471\]](#page-54-2) [\[SWS\\_PER\\_00472\]](#page-35-3) [\[SWS\\_PER\\_00473\]](#page-35-4) [\[SWS\\_PER\\_00474\]](#page-35-5) [\[SWS\\_PER\\_00475\]](#page-36-2) [\[SWS\\_PER\\_00476\]](#page-36-3) [\[SWS\\_PER\\_00477\]](#page-58-1) [\[SWS\\_PER\\_00478\]](#page-58-2) [\[SWS\\_PER\\_00479\]](#page-58-3) [\[SWS\\_PER\\_00480\]](#page-47-0) [\[SWS\\_PER\\_00481\]](#page-48-0) [\[SWS\\_PER\\_00482\]](#page-48-1) [\[SWS\\_PER\\_00483\]](#page-48-2) [\[SWS\\_PER\\_00484\]](#page-48-3) [\[SWS\\_PER\\_00485\]](#page-49-0) [\[SWS\\_PER\\_00486\]](#page-49-1) [\[SWS\\_PER\\_00487\]](#page-49-2) [\[SWS\\_PER\\_00488\]](#page-49-3) [\[SWS\\_PER\\_00489\]](#page-50-2) [\[SWS\\_PER\\_00490\]](#page-50-3) [\[SWS\\_PER\\_00491\]](#page-69-2) [\[SWS\\_PER\\_00492\]](#page-70-0) [\[SWS\\_PER\\_00493\]](#page-85-3) [\[SWS\\_PER\\_00494\]](#page-72-0) [\[SWS\\_PER\\_00495\]](#page-72-1) [\[SWS\\_PER\\_00496\]](#page-72-2) [\[SWS\\_PER\\_00497\]](#page-73-3) [\[SWS\\_PER\\_00498\]](#page-73-4) [\[SWS\\_PER\\_00499\]](#page-73-0)

257 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00501\]](#page-73-1) [\[SWS\\_PER\\_00502\]](#page-74-0) [\[SWS\\_PER\\_00503\]](#page-74-1) [\[SWS\\_PER\\_00504\]](#page-74-3) [\[SWS\\_PER\\_00505\]](#page-75-4) [\[SWS\\_PER\\_00506\]](#page-71-1) [\[SWS\\_PER\\_00507\]](#page-77-1) [\[SWS\\_PER\\_00508\]](#page-77-2) [\[SWS\\_PER\\_00509\]](#page-77-3) [\[SWS\\_PER\\_00510\]](#page-78-2) [\[SWS\\_PER\\_00511\]](#page-78-3) [\[SWS\\_PER\\_00512\]](#page-78-4) [\[SWS\\_PER\\_00513\]](#page-79-2) [\[SWS\\_PER\\_00514\]](#page-80-0) [\[SWS\\_PER\\_00515\]](#page-80-1) [\[SWS\\_PER\\_00516\]](#page-80-2) [\[SWS\\_PER\\_00517\]](#page-80-3) [\[SWS\\_PER\\_00518\]](#page-80-4) [\[SWS\\_PER\\_00519\]](#page-81-1) [\[SWS\\_PER\\_00520\]](#page-81-2) [\[SWS\\_PER\\_00521\]](#page-81-3) [\[SWS\\_PER\\_00522\]](#page-81-4) [\[SWS\\_PER\\_00523\]](#page-81-5) [\[SWS\\_PER\\_00524\]](#page-81-0) [\[SWS\\_PER\\_00525\]](#page-82-0) [\[SWS\\_PER\\_00526\]](#page-82-1) [\[SWS\\_PER\\_00527\]](#page-82-2) [\[SWS\\_PER\\_00528\]](#page-82-3) [\[SWS\\_PER\\_00529\]](#page-83-0) [\[SWS\\_PER\\_00530\]](#page-83-1) [\[SWS\\_PER\\_00531\]](#page-83-2) [\[SWS\\_PER\\_00532\]](#page-84-0) [\[SWS\\_PER\\_00533\]](#page-84-1) [\[SWS\\_PER\\_00534\]](#page-73-2) [\[SWS\\_PER\\_00535\]](#page-74-2) [\[SWS\\_PER\\_CONSTR\\_-](#page-55-1)

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0) [\[SWS\\_PER\\_00221\]](#page-45-1) [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00252\]](#page-59-3) [\[SWS\\_PER\\_00265\]](#page-61-1) [\[SWS\\_PER\\_00275\]](#page-64-0) [\[SWS\\_PER\\_00277\]](#page-65-1) [\[SWS\\_PER\\_00281\]](#page-66-0) [\[SWS\\_PER\\_00283\]](#page-67-2) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00317\]](#page-45-2) [\[SWS\\_PER\\_00318\]](#page-50-1) [\[SWS\\_PER\\_00319\]](#page-51-0) [SWS\_PER\_00320] [\[SWS\\_PER\\_00321\]](#page-69-1) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00331\]](#page-71-2) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00379\]](#page-56-1) [\[SWS\\_PER\\_00380\]](#page-57-3) [\[SWS\\_PER\\_00382\]](#page-58-5) [\[SWS\\_PER\\_00383\]](#page-59-4) [\[SWS\\_PER\\_00385\]](#page-60-4) [\[SWS\\_PER\\_00386\]](#page-61-4) [\[SWS\\_PER\\_00387\]](#page-62-0) [\[SWS\\_PER\\_00391\]](#page-64-3) [\[SWS\\_PER\\_00395\]](#page-66-3) [\[SWS\\_PER\\_00396\]](#page-67-3) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [SWS\_PER\_00410] [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00446\]](#page-67-4) [\[SWS\\_PER\\_00447\]](#page-51-2) [\[SWS\\_PER\\_00449\]](#page-43-2) [\[SWS\\_PER\\_00450\]](#page-43-3)

258 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[00001\]](#page-55-1) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-55-2)

[\[SWS\\_PER\\_00451\]](#page-44-0)

<span id="page-257-1"></span>**E.4.3 Deleted Specification Items in R21-11**

[SWS\_PER\_00222] [SWS\_PER\_00397]

<span id="page-257-0"></span>**E.4.2 Changed Specification Items in R21-11**

<span id="page-258-0"></span>**E.5 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00411\]](#page-146-2) [\[SWS\\_PER\\_00412\]](#page-146-3) [\[SWS\\_PER\\_00413\]](#page-200-2) [\[SWS\\_PER\\_00414\]](#page-200-1) [\[SWS\\_PER\\_00415\]](#page-200-3) [\[SWS\\_PER\\_00416\]](#page-201-1) [\[SWS\\_PER\\_00417\]](#page-201-2) [\[SWS\\_PER\\_00418\]](#page-202-3) [\[SWS\\_PER\\_00419\]](#page-204-1) [\[SWS\\_PER\\_00420\]](#page-205-2) [\[SWS\\_PER\\_00421\]](#page-206-1) [\[SWS\\_PER\\_00422\]](#page-207-0) [\[SWS\\_PER\\_00423\]](#page-216-1) [\[SWS\\_PER\\_00424\]](#page-209-1) [\[SWS\\_PER\\_00425\]](#page-41-1) [\[SWS\\_PER\\_00426\]](#page-164-1) [\[SWS\\_PER\\_00427\]](#page-163-1) [\[SWS\\_PER\\_00428\]](#page-214-1) [\[SWS\\_PER\\_00429\]](#page-190-0) [\[SWS\\_PER\\_00430\]](#page-193-0) [\[SWS\\_PER\\_00431\]](#page-197-0) [\[SWS\\_PER\\_00432\]](#page-128-2) [\[SWS\\_PER\\_00433\]](#page-129-1) [\[SWS\\_PER\\_00434\]](#page-174-2) [\[SWS\\_PER\\_00435\]](#page-174-3) [\[SWS\\_PER\\_00436\]](#page-175-2) [\[SWS\\_PER\\_00437\]](#page-175-3) [\[SWS\\_PER\\_00438\]](#page-187-1) [\[SWS\\_PER\\_00439\]](#page-51-1) [\[SWS\\_PER\\_00440\]](#page-86-0) [\[SWS\\_PER\\_00441\]](#page-176-2) [\[SWS\\_PER\\_00442\]](#page-176-3) [\[SWS\\_PER\\_00443\]](#page-177-2) [\[SWS\\_PER\\_00444\]](#page-177-3) [\[SWS\\_PER\\_00445\]](#page-178-4) [\[SWS\\_PER\\_00446\]](#page-67-4) [\[SWS\\_PER\\_00447\]](#page-51-2) [\[SWS\\_PER\\_00448\]](#page-52-0) [\[SWS\\_PER\\_00449\]](#page-43-2) [\[SWS\\_PER\\_00450\]](#page-43-3)

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00107\]](#page-211-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [\[SWS\\_PER\\_00125\]](#page-217-1) [\[SWS\\_PER\\_00144\]](#page-173-1) [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3) [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0) [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00252\]](#page-59-3) [\[SWS\\_PER\\_00265\]](#page-61-1) [\[SWS\\_PER\\_00266\]](#page-61-2) [\[SWS\\_PER\\_00267\]](#page-61-3) [\[SWS\\_PER\\_00275\]](#page-64-0) [\[SWS\\_PER\\_00277\]](#page-65-1) [\[SWS\\_PER\\_00281\]](#page-66-0) [\[SWS\\_PER\\_00283\]](#page-67-2) [\[SWS\\_PER\\_00304\]](#page-75-3) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00317\]](#page-45-2) [\[SWS\\_PER\\_00318\]](#page-50-1) [\[SWS\\_PER\\_00319\]](#page-51-0) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00339\]](#page-154-4) [\[SWS\\_PER\\_00340\]](#page-178-3) [\[SWS\\_PER\\_00342\]](#page-199-3) [\[SWS\\_PER\\_00343\]](#page-212-4) [\[SWS\\_PER\\_00356\]](#page-122-1) [\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00379\]](#page-56-1) [\[SWS\\_PER\\_00380\]](#page-57-3) [\[SWS\\_PER\\_00383\]](#page-59-4) [\[SWS\\_PER\\_00385\]](#page-60-4) [\[SWS\\_PER\\_00388\]](#page-63-5) [\[SWS\\_PER\\_00389\]](#page-64-1) [\[SWS\\_PER\\_00390\]](#page-64-2) [\[SWS\\_PER\\_00391\]](#page-64-3) [\[SWS\\_PER\\_00392\]](#page-65-2) [\[SWS\\_PER\\_00393\]](#page-66-1) [\[SWS\\_PER\\_00394\]](#page-66-2) [\[SWS\\_PER\\_00395\]](#page-66-3) [\[SWS\\_PER\\_00396\]](#page-67-3) [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1)

259 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**AUTOSAR Release R20-11**

<span id="page-258-1"></span>**E.5.1 Added Specification Items in R20-11**

<span id="page-258-2"></span>**E.5.2 Changed Specification Items in R20-11**

[\[SWS\\_PER\\_00409\]](#page-88-1) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-61-5)

[\[SWS\\_PER\\_00451\]](#page-44-0)

<span id="page-259-0"></span>**E.5.3 Deleted Specification Items in R20-11**

**AUTOSAR Release R19-11**

<span id="page-259-2"></span>**E.6.1 Added Specification Items in R19-11**

<span id="page-259-3"></span>**E.6.2 Changed Specification Items in R19-11**

[\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00372\]](#page-138-1)

<span id="page-259-4"></span>**E.6.3 Deleted Specification Items in R19-11**

**AUTOSAR Release 19-03**

<span id="page-259-6"></span>**E.7.1 Added Specification Items in 19-03**

[\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-55-1)

[\[SWS\\_PER\\_CONSTR\\_00002\]](#page-55-2)

[SWS\_PER\_00410]

[SWS\_PER\_00106] [SWS\_PER\_00108] [SWS\_PER\_00124] [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [SWS\_PER\_00145] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00341] [SWS\_PER\_00344] [SWS\_PER\_00345] [SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [SWS\_PER\_00349] [SWS\_PER\_00366] [SWS\_PER\_00381] [SWS\_PER\_00404]

<span id="page-259-1"></span>**E.6 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00398\]](#page-134-2) [\[SWS\\_PER\\_00399\]](#page-139-2) [\[SWS\\_PER\\_00400\]](#page-141-1) [\[SWS\\_PER\\_00401\]](#page-141-2) [\[SWS\\_PER\\_00402\]](#page-136-1) [\[SWS\\_PER\\_00403\]](#page-136-2) [SWS\_PER\_00404] [\[SWS\\_PER\\_00405\]](#page-153-2) [\[SWS\\_PER\\_00406\]](#page-172-2) [\[SWS\\_PER\\_00407\]](#page-186-1) [\[SWS\\_PER\\_00408\]](#page-87-2) [\[SWS\\_PER\\_00409\]](#page-88-1)

[\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00144\]](#page-173-1) [SWS\_PER\_00145] [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00303\]](#page-75-2) [\[SWS\\_PER\\_00317\]](#page-45-2) [\[SWS\\_PER\\_00318\]](#page-50-1) [\[SWS\\_PER\\_00319\]](#page-51-0) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [SWS\_PER\_00345] [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [\[SWS\\_PER\\_00368\]](#page-133-1)

<span id="page-259-5"></span>**E.7 Traceable Item History of this Document According to**

[SWS\_PER\_00349] [\[SWS\\_PER\\_00350\]](#page-148-3) [\[SWS\\_PER\\_00351\]](#page-144-2) [\[SWS\\_PER\\_00352\]](#page-143-2) [\[SWS\\_PER\\_00353\]](#page-36-1) [\[SWS\\_PER\\_00354\]](#page-144-3) [\[SWS\\_PER\\_00355\]](#page-145-2) [\[SWS\\_PER\\_00356\]](#page-122-1)

260 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_00357\]](#page-123-1) [\[SWS\\_PER\\_00358\]](#page-125-2) [\[SWS\\_PER\\_00359\]](#page-137-3) [\[SWS\\_PER\\_00360\]](#page-140-1) [\[SWS\\_PER\\_00361\]](#page-140-2) [\[SWS\\_PER\\_00362\]](#page-131-2) [\[SWS\\_PER\\_00363\]](#page-135-1) [\[SWS\\_PER\\_00364\]](#page-135-2) [\[SWS\\_PER\\_00365\]](#page-167-1) [SWS\_PER\_00366] [\[SWS\\_PER\\_00367\]](#page-132-1) [\[SWS\\_PER\\_00368\]](#page-133-1) [\[SWS\\_PER\\_00369\]](#page-132-2) [\[SWS\\_PER\\_00370\]](#page-133-2) [\[SWS\\_PER\\_00371\]](#page-137-2) [\[SWS\\_PER\\_00372\]](#page-138-1) [\[SWS\\_PER\\_00373\]](#page-138-2) [\[SWS\\_PER\\_00374\]](#page-138-3) [\[SWS\\_PER\\_00375\]](#page-188-1) [\[SWS\\_PER\\_00376\]](#page-191-1) [\[SWS\\_PER\\_00377\]](#page-195-2) [\[SWS\\_PER\\_00378\]](#page-55-0) [\[SWS\\_PER\\_00379\]](#page-56-1) [\[SWS\\_PER\\_00380\]](#page-57-3) [SWS\_PER\_00381] [\[SWS\\_PER\\_00382\]](#page-58-5) [\[SWS\\_PER\\_00383\]](#page-59-4) [\[SWS\\_PER\\_00384\]](#page-60-3) [\[SWS\\_PER\\_00385\]](#page-60-4) [\[SWS\\_PER\\_00386\]](#page-61-4) [\[SWS\\_PER\\_00387\]](#page-62-0) [\[SWS\\_PER\\_00388\]](#page-63-5) [\[SWS\\_PER\\_00389\]](#page-64-1) [\[SWS\\_PER\\_00390\]](#page-64-2) [\[SWS\\_PER\\_00391\]](#page-64-3) [\[SWS\\_PER\\_00392\]](#page-65-2) [\[SWS\\_PER\\_00393\]](#page-66-1) [\[SWS\\_PER\\_00394\]](#page-66-2) [\[SWS\\_PER\\_00395\]](#page-66-3) [\[SWS\\_PER\\_00396\]](#page-67-3) [SWS\_PER\_00397] [\[SWS\\_PER\\_CONSTR\\_00001\]](#page-55-1) [\[SWS\\_PER\\_CONSTR\\_00002\]](#page-55-2)

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00052\]](#page-149-2) [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [SWS\_PER\_00127] [SWS\_PER\_00128] [\[SWS\\_PER\\_00144\]](#page-173-1) [SWS\_PER\_00145] [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00252\]](#page-59-3) [\[SWS\\_PER\\_00253\]](#page-60-1) [\[SWS\\_PER\\_00254\]](#page-60-2) [\[SWS\\_PER\\_00265\]](#page-61-1) [\[SWS\\_PER\\_00266\]](#page-61-2) [\[SWS\\_PER\\_00267\]](#page-61-3) [\[SWS\\_PER\\_00275\]](#page-64-0) [\[SWS\\_PER\\_00277\]](#page-65-1) [\[SWS\\_PER\\_00281\]](#page-66-0) [\[SWS\\_PER\\_00283\]](#page-67-2) [\[SWS\\_PER\\_00304\]](#page-75-3) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00313\]](#page-147-2) [\[SWS\\_PER\\_00314\]](#page-147-3) [\[SWS\\_PER\\_00315\]](#page-148-2) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00328\]](#page-179-2) [\[SWS\\_PER\\_00329\]](#page-180-3) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00340\]](#page-178-3)

[SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [SWS\_PER\_00276] [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [SWS\_PER\_00282] [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [SWS\_PER\_00316]

261 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

[\[SWS\\_PER\\_CONSTR\\_00003\]](#page-60-5) [\[SWS\\_PER\\_CONSTR\\_00004\]](#page-61-5)

<span id="page-260-0"></span>**E.7.2 Changed Specification Items in 19-03**

<span id="page-260-1"></span>**E.7.3 Deleted Specification Items in 19-03**

<span id="page-261-0"></span>**E.8 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00309\]](#page-40-2) [\[SWS\\_PER\\_00311\]](#page-142-3) [\[SWS\\_PER\\_00312\]](#page-145-3) [\[SWS\\_PER\\_00313\]](#page-147-2) [\[SWS\\_PER\\_00314\]](#page-147-3) [\[SWS\\_PER\\_00315\]](#page-148-2) [SWS\_PER\_00316] [\[SWS\\_PER\\_00317\]](#page-45-2) [\[SWS\\_PER\\_00318\]](#page-50-1) [\[SWS\\_PER\\_00319\]](#page-51-0) [SWS\_PER\_00320] [\[SWS\\_PER\\_00321\]](#page-69-1) [\[SWS\\_PER\\_00322\]](#page-154-2) [\[SWS\\_PER\\_00323\]](#page-155-1) [\[SWS\\_PER\\_00324\]](#page-155-3) [\[SWS\\_PER\\_00325\]](#page-155-2) [\[SWS\\_PER\\_00326\]](#page-179-1) [\[SWS\\_PER\\_00327\]](#page-180-2) [\[SWS\\_PER\\_00328\]](#page-179-2) [\[SWS\\_PER\\_00329\]](#page-180-3) [\[SWS\\_PER\\_00330\]](#page-180-4) [\[SWS\\_PER\\_00331\]](#page-71-2) [\[SWS\\_PER\\_00332\]](#page-159-1) [\[SWS\\_PER\\_00333\]](#page-150-1) [\[SWS\\_PER\\_00334\]](#page-151-1) [\[SWS\\_PER\\_00335\]](#page-169-1) [\[SWS\\_PER\\_00336\]](#page-171-1) [\[SWS\\_PER\\_00337\]](#page-184-1) [\[SWS\\_PER\\_00338\]](#page-185-1) [\[SWS\\_PER\\_00339\]](#page-154-4) [\[SWS\\_PER\\_00340\]](#page-178-3) [SWS\_PER\_00341] [\[SWS\\_PER\\_00342\]](#page-199-3) [\[SWS\\_PER\\_00343\]](#page-212-4) [SWS\_PER\_00344] [SWS\_PER\_00345]

[SWS\_PER\_00346] [SWS\_PER\_00347] [SWS\_PER\_00348] [SWS\_PER\_NA]

[\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [\[SWS\\_PER\\_00052\]](#page-149-2) [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-211-2) [SWS\_PER\_00108] [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [\[SWS\\_PER\\_00119\]](#page-208-1) [\[SWS\\_PER\\_00122\]](#page-213-2) [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-217-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-173-1) [SWS\_PER\_00145] [\[SWS\\_PER\\_00147\]](#page-172-3) [SWS\_PER\_00160] [SWS\_PER\_00161] [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0)

[SWS\_PER\_00004] [SWS\_PER\_00041] [SWS\_PER\_00080] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00148] [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00200] [SWS\_PER\_00201] [SWS\_PER\_00220] [SWS\_PER\_00250] [SWS\_PER\_00500] [SWS\_PER\_UNUSED]

262 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**AUTOSAR Release 18-10**

<span id="page-261-1"></span>**E.8.1 Added Specification Items in 18-10**

<span id="page-261-2"></span>**E.8.2 Changed Specification Items in 18-10**

<span id="page-261-3"></span>**E.8.3 Deleted Specification Items in 18-10**

<span id="page-262-0"></span>**E.9 Traceable Item History of this Document According to**

[SWS\_PER\_00080] [\[SWS\\_PER\\_00146\]](#page-198-1) [\[SWS\\_PER\\_00147\]](#page-172-3) [SWS\_PER\_00148] [\[SWS\\_PER\\_00162\]](#page-210-2) [\[SWS\\_PER\\_00163\]](#page-210-3) [\[SWS\\_PER\\_00164\]](#page-211-3) [\[SWS\\_PER\\_00165\]](#page-205-1) [\[SWS\\_PER\\_00166\]](#page-215-1) [\[SWS\\_PER\\_00167\]](#page-202-2) [\[SWS\\_PER\\_00168\]](#page-203-1) [SWS\_PER\_00169] [SWS\_PER\_00170] [SWS\_PER\_00171] [SWS\_PER\_00172] [SWS\_PER\_00173] [SWS\_PER\_00174] [SWS\_PER\_00175] [SWS\_PER\_00176] [SWS\_PER\_00180] [SWS\_PER\_00181] [SWS\_PER\_00182] [SWS\_PER\_00250] [\[SWS\\_PER\\_00251\]](#page-56-0) [\[SWS\\_PER\\_00252\]](#page-59-3) [\[SWS\\_PER\\_00253\]](#page-60-1) [\[SWS\\_PER\\_00254\]](#page-60-2) [SWS\_PER\_00255] [SWS\_PER\_00256] [SWS\_PER\_00257] [SWS\_PER\_00258] [SWS\_PER\_00259] [SWS\_PER\_00260] [SWS\_PER\_00261] [SWS\_PER\_00262] [SWS\_PER\_00264] [\[SWS\\_PER\\_00265\]](#page-61-1) [\[SWS\\_PER\\_00266\]](#page-61-2) [\[SWS\\_PER\\_00267\]](#page-61-3) [SWS\_PER\_00268] [SWS\_PER\_00269] [SWS\_PER\_00270] [SWS\_PER\_00271] [SWS\_PER\_00272] [SWS\_PER\_00273] [SWS\_PER\_00274] [\[SWS\\_PER\\_00275\]](#page-64-0) [SWS\_PER\_00276] [\[SWS\\_PER\\_00277\]](#page-65-1) [SWS\_PER\_00278] [SWS\_PER\_00279] [SWS\_PER\_00280] [\[SWS\\_PER\\_00281\]](#page-66-0) [SWS\_PER\_00282] [\[SWS\\_PER\\_00283\]](#page-67-2) [SWS\_PER\_00284] [SWS\_PER\_00285] [SWS\_PER\_00300] [SWS\_PER\_00301] [\[SWS\\_PER\\_00302\]](#page-75-1)

[SWS\_PER\_00004] [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00201]

[SWS\_PER\_00003] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00008] [SWS\_PER\_00010] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00109] [SWS\_PER\_00117] [SWS\_PER\_00118] [SWS\_PER\_00120] [SWS\_PER\_00121] [SWS\_PER\_00123] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154]

263 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**AUTOSAR Release 18-03**

<span id="page-262-1"></span>**E.9.1 Added Specification Items in 18-03**

[\[SWS\\_PER\\_00303\]](#page-75-2) [\[SWS\\_PER\\_00304\]](#page-75-3) [SWS\_PER\_UNUSED]

[SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157]

<span id="page-262-2"></span>**E.9.2 Changed Specification Items in 18-03**

[SWS\_PER\_00220] [SWS\_PER\_00500]

<span id="page-262-3"></span>**E.9.3 Deleted Specification Items in 18-03**

<span id="page-263-0"></span>**E.10 Traceable Item History of this Document According to**

[SWS\_PER\_00008] [SWS\_PER\_00100] [SWS\_PER\_00101] [SWS\_PER\_00102] [SWS\_PER\_00103] [SWS\_PER\_00104] [SWS\_PER\_00105] [SWS\_PER\_00106] [\[SWS\\_PER\\_00107\]](#page-211-2) [SWS\_PER\_00108] [SWS\_PER\_00109] [\[SWS\\_PER\\_00110\]](#page-181-1) [\[SWS\\_PER\\_00111\]](#page-182-1) [\[SWS\\_PER\\_00112\]](#page-183-1) [\[SWS\\_PER\\_00113\]](#page-189-0) [\[SWS\\_PER\\_00114\]](#page-192-0) [\[SWS\\_PER\\_00115\]](#page-196-0) [\[SWS\\_PER\\_00116\]](#page-168-2) [SWS\_PER\_00117] [SWS\_PER\_00118] [\[SWS\\_PER\\_00119\]](#page-208-1) [SWS\_PER\_00120] [SWS\_PER\_00121] [\[SWS\\_PER\\_00122\]](#page-213-2) [SWS\_PER\_00123] [SWS\_PER\_00124] [\[SWS\\_PER\\_00125\]](#page-217-1) [SWS\_PER\_00126] [SWS\_PER\_00127] [SWS\_PER\_00128] [SWS\_PER\_00129] [SWS\_PER\_00130] [SWS\_PER\_00131] [SWS\_PER\_00132] [SWS\_PER\_00133] [SWS\_PER\_00134] [SWS\_PER\_00140] [SWS\_PER\_00141] [SWS\_PER\_00142] [SWS\_PER\_00143] [\[SWS\\_PER\\_00144\]](#page-173-1) [SWS\_PER\_00145] [SWS\_PER\_00150] [SWS\_PER\_00151] [SWS\_PER\_00152] [SWS\_PER\_00153] [SWS\_PER\_00154] [SWS\_PER\_00155] [SWS\_PER\_00156] [SWS\_PER\_00157] [SWS\_PER\_00160] [SWS\_PER\_00161] [SWS\_PER\_00200] [SWS\_PER\_00201] [\[SWS\\_PER\\_00210\]](#page-42-1) [\[SWS\\_PER\\_00211\]](#page-43-0) [SWS\_PER\_00220] [\[SWS\\_PER\\_00221\]](#page-45-1) [SWS\_PER\_00222] [SWS\_PER\_00500]

[SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00010] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00044\]](#page-160-0) [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [SWS\_PER\_00051] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00076]

[SWS\_PER\_00011] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00045] [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075]

264 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**AUTOSAR Release 17-10**

<span id="page-263-2"></span>**E.10.2 Changed Specification Items in 17-10**

<span id="page-263-3"></span>**E.10.3 Deleted Specification Items in 17-10**

[SWS\_PER\_00077] [SWS\_PER\_00078]

<span id="page-263-1"></span>**E.10.1 Added Specification Items in 17-10**

<span id="page-264-0"></span>**E.11 Traceable Item History of this Document According to**

[\[SWS\\_PER\\_00002\]](#page-35-2) [SWS\_PER\_00003] [SWS\_PER\_00004] [SWS\_PER\_00005] [SWS\_PER\_00006] [SWS\_PER\_00007] [SWS\_PER\_00010] [SWS\_PER\_00011] [SWS\_PER\_00012] [SWS\_PER\_00013] [SWS\_PER\_00014] [SWS\_PER\_00015] [SWS\_PER\_00016] [SWS\_PER\_00017] [SWS\_PER\_00018] [SWS\_PER\_00019] [SWS\_PER\_00020] [SWS\_PER\_00021] [SWS\_PER\_00022] [SWS\_PER\_00023] [SWS\_PER\_00024] [SWS\_PER\_00025] [SWS\_PER\_00026] [SWS\_PER\_00027] [SWS\_PER\_00028] [SWS\_PER\_00029] [SWS\_PER\_00040] [SWS\_PER\_00041] [\[SWS\\_PER\\_00042\]](#page-156-2) [\[SWS\\_PER\\_00043\]](#page-157-1) [\[SWS\\_PER\\_00044\]](#page-160-0) [SWS\_PER\_00045] [\[SWS\\_PER\\_00046\]](#page-161-1) [\[SWS\\_PER\\_00047\]](#page-162-1) [\[SWS\\_PER\\_00048\]](#page-165-1) [\[SWS\\_PER\\_00049\]](#page-166-2) [\[SWS\\_PER\\_00050\]](#page-156-3) [SWS\_PER\_00051] [\[SWS\\_PER\\_00052\]](#page-149-2) [SWS\_PER\_00053] [SWS\_PER\_00054] [SWS\_PER\_00055] [SWS\_PER\_00056] [SWS\_PER\_00057] [SWS\_PER\_00058] [SWS\_PER\_00059] [SWS\_PER\_00060] [SWS\_PER\_00061] [SWS\_PER\_00062] [SWS\_PER\_00066] [SWS\_PER\_00069] [SWS\_PER\_00070] [SWS\_PER\_00071] [SWS\_PER\_00072] [SWS\_PER\_00073] [SWS\_PER\_00074] [SWS\_PER\_00075] [SWS\_PER\_00076] [SWS\_PER\_00077] [SWS\_PER\_00078]

265 of 265 Document ID 858: AUTOSAR\_AP\_SWS\_Persistency

**AUTOSAR Release 17-03**

<span id="page-264-2"></span>**E.11.2 Changed Specification Items in 17-03**

<span id="page-264-3"></span>**E.11.3 Deleted Specification Items in 17-03**

none

none

<span id="page-264-1"></span>**E.11.1 Added Specification Items in 17-03**