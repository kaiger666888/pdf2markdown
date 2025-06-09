• Obsolete requirements related to Mode Switch are removed

• Immediate block with CRC condition was transitioned to recommendation

• Changes related to the concept 691

• Clarification regarding validation in

• InitBlockCallback and ROM block are

• Changes related to NVM\_E\_WRITE\_

• Port Prototypes are generated for

• Changed Document Status from

• Removal for DET error NVM\_E\_

MemoryStackRework

• Migration from doc to latex

PARAM\_BLOCK\_TYPE • NvM partitioning for multi-core

NvM\_WriteBlock

mutually exclusive

PROTECTED

block only if needed

Final to published

1 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Document Title** Specification of NVRAM

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 033

Manager

**Document Change History**

• Removed NvM\_GetActiveService

• Remove EcuMfixed completely • Changed single and multi block

• minor corrections / clarifications /

• Correction for write protection and

NvMWriteBlockOnce blocks • Clarification regarding implicit recovery of dataset blocks • minor corrections / clarifications /

erase requests for

BswM is clarified.

INVALID job result

updates.

obsolete

production errors

functionality

2 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

• Other small clarifications and

• Clarified behavior related to restoring default data for blocks and for handling of MEMIF\_BLOCK\_

• Added additional information related

to the block states in chapter 7.2.2.14 and related subchapters

• Updated NvM\_Init and NvM\_ ValidateAll function prototypes • Debugging support marked as

• Detailed pass/fail conditions for

• Updated return values for Init and

• Added the NvM\_ValidateAll

SingleBlock callbacks • Other small clarifications

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

• Added NvM\_FirstInitAll and NvM\_ GetActiveService functionalities • NvM\_SetRamBlockStatus works also for explicit synchronization blocks • The interaction between NvM and

API

callbacks

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Removed job postpone in case of explicit synchronization failed after

configured number of retries • Updated Service Interfaces tables • Renamed configuration parameter NvMRamBlockHeaderInclude to

NvMBlockHeaderInclude

• Added NvMRamBlockHeaderInclude

NvMWriteVerificationDataSize and

and NvMMainFunctionPeriod configuration parameters

NvMNvramBlockIdentifier

• Other small clarifications in

• Removed chapter(s) on change

• Added NvM\_ReadPRAMBlock,

• Clarifications for explicit

• Changes regarding NvM\_

CancelJobs API,

MemoryMapping

SWS\_BSWGeneral

interfaces

3 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

synchronization mechanism

NvM\_WritePRAMBlock and NvM\_ RestorePRAMBlockDefaults APIs • Production Errors and Extended Production Errors classification

• Modeling of Services: introduction of formal descriptions of service

NvmSetRamBlockStatus API, Init callback, handling of redundant blocks,queue sizes and usage of

• Reworked according to the new

• Editorial changes

• Corrected bugs for

parameters

requirement • Editorial changes

documentation

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Added NvM\_CancelJobs behaviour • Added NvM and BswM interaction • Added NvM\_SetBlockLockStatus

• Corrected inconsistency between C-interface and port interface

• Updated configuration parameters

• References to DEM for production errors, new config container NvmDemEventParameterRefs • NvMMaxNoOfWriteRetries renamed to NvMMaxNumOfWriteRetries • Note in chapter 7.1.4.5 completed • Null pointer handling changed • Chapter "Version check" updated • New DET error NVM\_E\_PARAM\_

NvMMainFunctionCycleTime moved, NvMSelectBlockForWriteAll added,

API functional description

• Updated Include structure

description and range

shutdown

POINTER

specified.

corrected

4 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

• Chapter 10 updated,

• Chapter 12 updated

some ranges corrected

block ID 1 shall be written

• Some minor changes, typos

• Behavior specified when NVRAM

• Handling of single-block callbacks during asynchronous multi-block

• Behavior specified to prevent possible loss of data during

2011-12-22 4.0.3

2010-09-30 3.1.5

AUTOSAR Release Management

AUTOSAR Release Management

• The following features had impact on

• The following major features were necessary to implement these

• buffered read/write-operations

• Technical Office SWS Improvements

• Requirement IDs for configuration parameters (chapter 10) added. • Management of the RAM block state

• Legal disclaimer revised

specified more precisely. • The NVRAM Manager doesn't support non-sequential NVRAM

• Small layout adaptations made

• AUTOSAR service description added

• Details regarding memory hardware abstraction addressing scheme

• Reentrancy of callback functions

block IDs any longer. • Document meta information

• Legal disclaimer revised

• Legal disclaimer revised • "Advice for users" revised • "Revision Information" added

extended

in chapter 11

specified

added

5 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

are incorporated.

this document: • Debugging concept • Error handler concept • Memory related concepts

concepts:

• Read Retry

• Static Block Id Check • Write Verification

2010-02-02 3.1.4

2008-08-13 3.1.1

2007-12-21 3.0.1

2007-01-24 2.1.15

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Document structure adapted to common Release 2.0 SWS

• Major changes in chapter 10 • Structure of document changed

Template.

• Initial release

partly

6 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

2006-05-16 2.0

2005-05-31 1.0

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

7 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-13-0) 14

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-26-0) 27

8 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

[7.1 Basic architecture guidelines](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.1 Layer structure](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.2 Addressing scheme for the memory hardware abstraction](#page-26-3) . . 27 [7.1.2.1 Examples](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.3 Basic storage objects](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.3.1 NV block](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.3.2 RAM block](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.1.3.3 ROM block](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.3.4 Administrative block](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [7.1.3.5 NV Block Header](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32 [7.1.4 Block management types](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [7.1.4.1 Block management types overview](#page-32-1) . . . . . . . . . . 33 [7.1.4.2 NVRAM block structure](#page-33-0) . . . . . . . . . . . . . . . . 34 [7.1.4.3 NVRAM block descriptor table](#page-33-1) . . . . . . . . . . . . . 34 [7.1.4.4 Native NVRAM block](#page-34-0) . . . . . . . . . . . . . . . . . . 35 [7.1.4.5 Redundant NVRAM block](#page-34-1) . . . . . . . . . . . . . . . 35 [7.1.4.6 Dataset NVRAM block](#page-36-0) . . . . . . . . . . . . . . . . . 37 [7.1.4.7 NVRAM Manager API configuration classes](#page-37-0) . . . . . 38 [7.1.5 Scan order / priority scheme](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [7.2 General behavior](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.2.1 Functional requirements](#page-41-1) . . . . . . . . . . . . . . . . . . . . . 42 [7.2.2 Design notes](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[5.1 File structure](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.1 Header file structure](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2 Memory abstraction modules](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . 18 [5.3 CRC module](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.4 Capability of the underlying drivers](#page-17-5) . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Applicability to car domains](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Conflicts](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Contents**

[7.2.2.1 NVRAM manager startup](#page-43-1) . . . . . . . . . . . . . . . 44 [7.2.2.2 NVRAM manager shutdown](#page-44-0) . . . . . . . . . . . . . . 45 [7.2.2.3 \(Quasi\) parallel write access to the NvM module](#page-44-1) . . 45 [7.2.2.4 NVRAM block consistency check](#page-44-2) . . . . . . . . . . . 45 [7.2.2.5 Error recovery](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [7.2.2.6 Recovery of a RAM block with ROM data](#page-45-1) . . . . . . 46 [7.2.2.7 Implicit recovery of a RAM block with ROM default data](#page-45-2) 46 [7.2.2.8 Explicit recovery of a RAM block with ROM default data](#page-46-0) 47

[7.2.2.9 Detection of an incomplete write operation to a NV](#page-47-0)

[7.2.2.12 General handling of asynchronous requests/ job pro-](#page-48-0)

[7.2.2.15 Communication and implicit synchronization be-](#page-53-0)

[7.2.2.16 Normal and extended runtime preparation of](#page-56-0)

[7.2.2.17 Communication and explicit synchronization be-](#page-57-0)

[7.3 Error Classification](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.3.1 Development Errors](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . 69 [7.3.2 Runtime Errors](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.3.3 Transient Faults](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.3.4 Production Errors](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.3.4.1 NVM\\_E\\_HARDWARE](#page-75-3) . . . . . . . . . . . . . . . . . 76 [7.3.5 Extended Production Errors](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [7.3.5.1 NVM\\_E\\_INTEGRITY\\_FAILED](#page-77-0) . . . . . . . . . . . . . 78 [7.3.5.2 NVM\\_E\\_REQ\\_FAILED](#page-77-1) . . . . . . . . . . . . . . . . . 78 [7.3.5.3 NVM\\_E\\_WRONG\\_BLOCK\\_ID](#page-78-0) . . . . . . . . . . . . 79 [7.3.5.4 NVM\\_E\\_VERIFY\\_FAILED](#page-78-1) . . . . . . . . . . . . . . . 79 [7.3.5.5 NVM\\_E\\_LOSS\\_OF\\_REDUNDANCY](#page-79-0) . . . . . . . . . 80

[8 API specification](#page-80-0) 81

9 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

[8.1 Imported types](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.2 Type definitions](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81

[7.2.2.18 Static Block ID Check](#page-61-0) . . . . . . . . . . . . . . . . . 62 [7.2.2.19 Read Retry](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.2.2.20 Write Verification](#page-62-1) . . . . . . . . . . . . . . . . . . . . 63 [7.2.2.21 Comparing NV data in NvM](#page-63-0) . . . . . . . . . . . . . . 64 [7.2.2.22 NvM and BswM interaction](#page-63-1) . . . . . . . . . . . . . . 64 [7.2.2.23 NvM behaviour in case of Block locked](#page-64-0) . . . . . . . . 65 [7.2.2.24 Block Compression](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [7.2.2.25 Block Ciphering](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67

[7.2.2.10 Termination of a single block request](#page-47-1) . . . . . . . . . 48 [7.2.2.11 Termination of a multi block request](#page-47-2) . . . . . . . . . . 48

[7.2.2.13 NVRAM block write protection](#page-48-1) . . . . . . . . . . . . . 49 [7.2.2.14 Validation and modification of RAM block data](#page-49-0) . . . . 50

[block](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[cessing](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49

[tween application and NVRAM manager](#page-53-0) . . . . . . . 54

[NVRAM blocks](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57

[tween application and NVRAM manager](#page-57-0) . . . . . . . 58

[8.2.1 NvM\\_ConfigType](#page-80-3) . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.2.2 NvM\\_MultiBlockRequestType](#page-81-0) . . . . . . . . . . . . . . . . . . 82 [8.3 Function definitions](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.1 Synchronous requests](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.1.1 NvM\\_Init](#page-81-3) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.1.2 NvM\\_SetDataIndex](#page-82-0) . . . . . . . . . . . . . . . . . . . 83 [8.3.1.3 NvM\\_GetDataIndex](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [8.3.1.4 NvM\\_SetBlockProtection](#page-84-0) . . . . . . . . . . . . . . . . 85 [8.3.1.5 NvM\\_GetErrorStatus](#page-84-1) . . . . . . . . . . . . . . . . . . 85 [8.3.1.6 NvM\\_GetVersionInfo](#page-85-0) . . . . . . . . . . . . . . . . . . 86 [8.3.1.7 NvM\\_SetRamBlockStatus](#page-86-0) . . . . . . . . . . . . . . . 87 [8.3.1.8 NvM\\_SetBlockLockStatus](#page-88-0) . . . . . . . . . . . . . . . 89 [8.3.1.9 NvM\\_CancelJobs](#page-88-1) . . . . . . . . . . . . . . . . . . . . 89 [8.3.2 Asynchronous single block requests](#page-89-0) . . . . . . . . . . . . . . 90 [8.3.2.1 NvM\\_ReadBlock](#page-89-1) . . . . . . . . . . . . . . . . . . . . 90 [8.3.2.2 NvM\\_WriteBlock](#page-93-0) . . . . . . . . . . . . . . . . . . . . 94 [8.3.2.3 NvM\\_RestoreBlockDefaults](#page-96-0) . . . . . . . . . . . . . . 97 [8.3.2.4 NvM\\_EraseNvBlock](#page-98-0) . . . . . . . . . . . . . . . . . . 99 [8.3.2.5 NvM\\_InvalidateNvBlock](#page-99-0) . . . . . . . . . . . . . . . . 100 [8.3.2.6 NvM\\_ReadPRAMBlock](#page-100-0) . . . . . . . . . . . . . . . . 101 [8.3.2.7 NvM\\_WritePRAMBlock](#page-103-0) . . . . . . . . . . . . . . . . 104 [8.3.2.8 NvM\\_RestorePRAMBlockDefaults](#page-105-0) . . . . . . . . . . 106 [8.3.3 Asynchronous multi block requests](#page-107-0) . . . . . . . . . . . . . . . 108 [8.3.3.1 NvM\\_ReadAll](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . 108 [8.3.3.2 NvM\\_WriteAll](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . 115 [8.3.3.3 NvM\\_CancelWriteAll](#page-117-0) . . . . . . . . . . . . . . . . . . 118 [8.3.3.4 NvM\\_ValidateAll](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119 [8.3.3.5 NvM\\_FirstInitAll](#page-119-0) . . . . . . . . . . . . . . . . . . . . . 120 [8.3.3.6 Callback notifications](#page-123-0) . . . . . . . . . . . . . . . . . . 124

[8.4 Scheduled functions](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [8.5 Expected interfaces](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.5.1 Mandatory Interfaces](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . 127 [8.5.2 Optional Interfaces](#page-126-2) . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.5.3 Configurable interfaces](#page-127-0) . . . . . . . . . . . . . . . . . . . . . 128 [8.6 API Overview](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [8.7 Service Interfaces](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.7.1 Client-Server-Interfaces](#page-132-1) . . . . . . . . . . . . . . . . . . . . . 133 [8.7.1.1 NvM\\_Admin](#page-132-2) . . . . . . . . . . . . . . . . . . . . . . . 133 [8.7.1.2 NvM\\_Mirror](#page-132-3) . . . . . . . . . . . . . . . . . . . . . . . 133 [8.7.1.3 NvM\\_NotifyInitBlock](#page-133-0) . . . . . . . . . . . . . . . . . . 134 [8.7.1.4 NvM\\_NotifyJobFinished](#page-134-0) . . . . . . . . . . . . . . . . 135 [8.7.1.5 NvM\\_Service](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . 136 [8.7.2 Implementation Data Types](#page-139-0) . . . . . . . . . . . . . . . . . . . 140 [8.7.2.1 ImplementationDataType NvM\\_RequestResultType](#page-139-1) . 140 [8.7.2.2 ImplementationDataType NvM\\_BlockIdType](#page-140-0) . . . . . 141 [8.7.2.3 ImplementationDataType NvM\\_InitBlockRequestType](#page-140-1) 141

10 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

[8.7.2.4 ImplementationDataType NvM\\_BlockRequestType](#page-141-0) . 142 [8.7.3 Ports](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.7.3.1 NvM\\_PAdmin\\_{Block}](#page-142-1) . . . . . . . . . . . . . . . . . 143 [8.7.3.2 NvM\\_PM\\_{Block}](#page-142-2) . . . . . . . . . . . . . . . . . . . . 143 [8.7.3.3 NvM\\_PNIB\\_{Block}](#page-143-0) . . . . . . . . . . . . . . . . . . . 144 [8.7.3.4 NvM\\_PNJF\\_{Block}](#page-143-1) . . . . . . . . . . . . . . . . . . 144 [8.7.3.5 NvM\\_PS\\_{Block}](#page-144-0) . . . . . . . . . . . . . . . . . . . . 145

[9 Sequence diagrams](#page-145-0) 146

[10 Configuration specification](#page-155-0) 156

[A Not applicable requirements](#page-187-0) 188

11 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

[10.1 How to read this chapter](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 156 [10.2 Containers and configuration parameters](#page-155-2) . . . . . . . . . . . . . . . . . 156 [10.2.1 NvM](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [10.2.2 NvMCommon](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [10.2.3 NvMBlockDescriptor](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2.4 NvMInitBlockCallback](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . 179 [10.2.5 NvMSingleBlockCallback](#page-179-0) . . . . . . . . . . . . . . . . . . . . 180 [10.2.6 NvMTargetBlockReference](#page-180-0) . . . . . . . . . . . . . . . . . . . 181 [10.2.7 NvMEaRef](#page-180-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 181 [10.2.8 NvMFeeRef](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 182 [10.2.9 NvmDemEventParameterRefs](#page-181-1) . . . . . . . . . . . . . . . . . 182 [10.2.10 NvMBlockCiphering](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . 185 [10.3 Published Information](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 187

[9.1 Synchronous calls](#page-145-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [9.1.1 NvM\\_Init](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [9.1.2 NvM\\_SetDataIndex](#page-145-3) . . . . . . . . . . . . . . . . . . . . . . . 146 [9.1.3 NvM\\_GetDataIndex](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . 147 [9.1.4 NvM\\_SetBlockProtection](#page-146-1) . . . . . . . . . . . . . . . . . . . . 147 [9.1.5 NvM\\_GetErrorStatus](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . 148 [9.1.6 NvM\\_GetVersionInfo](#page-147-1) . . . . . . . . . . . . . . . . . . . . . . 148 [9.2 Asynchronous calls](#page-147-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [9.2.1 Asynchronous call with polling](#page-147-3) . . . . . . . . . . . . . . . . . 148 [9.2.2 Asynchronous call with callback](#page-148-0) . . . . . . . . . . . . . . . . 149 [9.2.3 Cancellation of a Multi Block Request](#page-149-0) . . . . . . . . . . . . . 150 [9.2.4 BswM Interraction](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . 151

<span id="page-11-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module NVRAM Manager (NvM).

and/or a FLASH EEPROM emulation device.

-

This specification describes the functionality, API and the configuration of the

The NvM module shall provide services to ensure the data storage and maintenance of NV (non volatile) data according to their individual requirements in an automotive environment. The NvM module shall be able to administrate the NV data of an EEPROM

The NvM module shall provide the required synchronous/asynchronous services for

The relationship between the different blocks can be visualized in the following picture:

**Figure 1.1: Memory Structure of Different Block Types**

12 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the management and the maintenance of NV data (init/read/write/control).

**Figure 1.2: Logical Structure of Different Block Types**

13 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

"NVRAM block". Several "Basic Storage Objects" can be used to build a NVRAM Block. A "Basic Storage Object" can reside in different memory

needed to administrate and to store a block of NV

(configurable) individual composition of a NVRAM Block in chunks of different mandatory/optional Basic Storage Objects and the subsequent handling

represents the part of a "NVRAM Block" which

represents the part of a "NVRAM Block" which resides in the ROM. The "ROM Block" is an optional part of a "NVRAM Block". [\[SWS\\_NvM\\_00020\]](#page-30-1)

represents the part of a "NVRAM Block" which resides in the NV memory. The "NV Block" is a mandatory part of a "NVRAM Block".

Object". It resides in RAM. The "Administrative Block" is a mandatory part of a "NVRAM Block".

mechanism "Static Block ID" is enabled.

production relevant errors are reported

locations (RAM/ROM/NV memory).

<span id="page-13-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-14-3) AUTOSAR glossary].

Abbreviation / Acronym: Description:

The glossary below includes acronyms and abbreviations relevant to the NvM module

• Basic Storage Object • A "Basic Storage Object" is the smallest entity of a

• NVRAM Block • The "NVRAM Block" is the entire structure, which is

• NV data • The data to be stored in Non-Volatile memory. • Block Management Type • Type of the NVRAM Block. It depends on the

• RAM Block • The "RAM Block" is a "Basic Storage Object". It

• ROM Block • The "ROM Block" is a "Basic Storage Object". It

• NV Block • The "NV Block" is a "Basic Storage Object". It

• Administrative Block • The "Administrative Block" is a "Basic Storage

• DEM • Diagnostic Event Manager - module to which

14 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

• NV • Non volatile

• FEE • Flash EEPROM Emulation • EA • EEPROM Abstraction • FCFS • First come first served

• NV Block Header • Additional information included in the NV Block if the

• DET • Default Error Tracer - module to which development

data.

of this NVRAM block.

resides in the RAM. • See [\[SWS\\_NvM\\_00126\]](#page-29-1)

[\[SWS\\_NvM\\_00125\]](#page-28-2)

[\[SWS\\_NvM\\_00135\]](#page-31-2)

errors are reported.

<span id="page-14-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-14-5"></span>[3] Layered Software Architecture

<span id="page-14-9"></span>[7] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-14-10"></span>[8] Specification of EEPROM Driver

AUTOSAR\_SWS\_FlashDriver

<span id="page-14-13"></span>[11] Requirements on Memory Services AUTOSAR\_SRS\_MemoryServices

AUTOSAR\_SRS\_BSWGeneral

<span id="page-14-16"></span>[14] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-14-2"></span>**3.2 Related specification**

<span id="page-14-11"></span>[9] Specification of Flash Driver

AUTOSAR\_SWS\_EEPROMDriver

<span id="page-14-12"></span>[10] Requirements on I/O Hardware Abstraction AUTOSAR\_SRS\_IOHWAbstraction

<span id="page-14-14"></span>[12] General Requirements on Basic Software Modules

<span id="page-14-15"></span>[13] Requirements on Software Component Template AUTOSAR\_RS\_SoftwareComponentTemplate

General], which is also valid for NVRAMManager.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-14-4) SWS BSW

15 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

AUTOSAR\_SWS\_BSWGeneral

<span id="page-14-6"></span>[4] Specification of EEPROM Abstraction

AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-14-7"></span>[5] Specification of Flash EEPROM Emulation AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-14-8"></span>[6] Specification of Memory Abstraction Interface AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-14-3"></span>[1] Glossary

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

Thus, the specification SWS BSW General shall be considered as additional and re-

16 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

quired specification for NVRAMManager.

<span id="page-16-0"></span>**4 Constraints and assumptions**

interpreted and handled by the application at least.

<span id="page-16-2"></span>**4.2 Applicability to car domains**

called modules are executed; ...)

for blocks which need an en/decryption)

Limitations are given mainly by the finite number of "Block Management Types" and their individual treatment of NV data. These limits can be reduced by an enhanced user defined management information, which can be stored as a structured part of the real NV data. In this case the user defined management information has to be

The NvM can be configured to use functionality from other modules or integrator code. Examples include the en/decryption of block data using Csm or the compression of

• the required **functionality is available** at the time NvM uses it (e.g. the called Csm is already initialized [or not yet de-initialized]; needed main functions in

• the required **time is available** (e.g. cryptographic algorithms may need some time and therefore the read/write functionality of the NvM may take much longer

17 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

block data. It is the responsibility of the integrator to ensure that:

<span id="page-16-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-16-3"></span>**4.3 Conflicts**

<span id="page-17-0"></span>**5 Dependencies to other modules**

<span id="page-17-1"></span>**5.1 File structure**

<span id="page-17-2"></span>**5.1.1 Header file structure**

If. [ref. to doc. [\[4\]](#page-14-6), [\[5\]](#page-14-7), [\[6\]](#page-14-8)]

<span id="page-17-4"></span>**5.3 CRC module**

The include file structure shall be as follows:

<span id="page-17-3"></span>**5.2 Memory abstraction modules**

provided externally [ref. to ch. [8.5.2\]](#page-126-2).[ref. to doc. [\[7\]](#page-14-9)]

<span id="page-17-5"></span>**5.4 Capability of the underlying drivers**

a configured NVRAM device.[ref. to doc. [\[8\]](#page-14-10), [\[9\]](#page-14-11)]

This section describes the relations to other modules within the basic software.

**[SWS\_NvM\_00554]** dNvM module shall include NvM.h, Dem.h, MemIf.h.c*()*

The memory abstraction modules abstract the NvM module from the subordinated drivers which are hardware dependent [ref. to doc. [\[3\]](#page-14-5)]. The memory abstraction modules provide a runtime translation of each block access initiated by the NvM module to select the corresponding driver functions which are unique for all configured EEPROM or FLASH storage devices. The memory abstraction module is chosen via the NVRAM block device ID which is configured for each NVRAM block. NvM access the memory abstraction modules through memory abstraction interface module, Mem

The NvM module uses CRC generation routines (8/16/32 bit) to check and to generate CRC for NVRAM blocks as a configurable option. The CRC routines have to be

A set of underlying driver functions has to be provided for every configured NVRAM device as, for example, internal or external EEPROM or FLASH devices. The unique driver functions inside each set of driver functions are selected during runtime via a memory hardware abstraction module (see chapter [5.2\)](#page-17-3). A set of driver functions has to include all the needed functions to write to, to read from or to maintain (e.g. erase)

18 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00691]** dOnly NvM.h shall be included by the upper layer.c*()*

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00399\]](#page-81-4) [\[SWS\\_NvM\\_00400\]](#page-82-1)

<span id="page-18-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[10\]](#page-14-12), [\[11\]](#page-14-13), [\[12\]](#page-14-14) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

modules above the µC

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

hardware in a separate initialization function

Basic SW module shall be readable for human beings

shall provide a hardware

by a function defined in a common API in the Basis-SW

service routines shall be done by the Operating System, complex drivers or modules

shall provide information about their dependency from faults, signal qualities, driver demands

19 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

common standard.

<span id="page-18-6"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-18-10"></span>**[SRS\_BSW\_00006]** The source code of software

dependent.

<span id="page-18-9"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-18-11"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-18-12"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-18-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-18-8"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-18-4"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-18-5"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-18-7"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-18-3"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-18-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

[\[SWS\\_NvM\\_00464\]](#page-125-0)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00027\]](#page-68-2) [\[SWS\\_NvM\\_91004\]](#page-68-3)

[\[SWS\\_NvM\\_00027\]](#page-68-2)

**Requirement Description Satisfied by**

Modules shall only export information needed by other

Modules shall use only

native C data types

platform independent

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

strictly separate error and status

Modules shall check passed API

routines and functions that are running in interrupt context shall

<span id="page-19-0"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_NvM\\_00027\]](#page-68-2) [\[SWS\\_NvM\\_91004\]](#page-68-3)

20 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-19-9"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

built inside the Basic Software Modules shall be compatible with the strategy used in the

<span id="page-19-3"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-19-7"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

modules

<span id="page-19-10"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-19-11"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-19-5"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-19-12"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

convention

the C file

keyword

<span id="page-19-6"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-19-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-19-4"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-19-8"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-19-14"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-19-1"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

be kept short

<span id="page-19-15"></span>**[SRS\_BSW\_00321]** The version numbers of

<span id="page-19-13"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

[\[SWS\\_NvM\\_00467\]](#page-128-0) [\[SWS\\_NvM\\_00468\]](#page-128-1)

[\[SWS\\_NvM\\_00469\]](#page-129-0)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00469\]](#page-129-0)

[\[SWS\\_NvM\\_00464\]](#page-125-0)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00467\]](#page-128-0) [\[SWS\\_NvM\\_00468\]](#page-128-1)

[\[SWS\\_NvM\\_00465\]](#page-126-3) [\[SWS\\_NvM\\_00466\]](#page-127-1)

[\[SWS\\_NvM\\_91004\]](#page-68-3)

**Requirement Description Satisfied by**

shall be specified if it is called from interrupt context or not

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

target and compiler specific scope shall be placed and organized in a single type

Modules callback functions are allowed to have parameters

each AUTOSAR Basic Software

Module shall be named according the defined

report wake-up reasons

specifications shall specify which other configuration files from other modules they use at

21 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

least in the description

<span id="page-20-4"></span>**[SRS\_BSW\_00333]** For each callback function it

<span id="page-20-11"></span>**[SRS\_BSW\_00335]** Status values naming

<span id="page-20-16"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

the meta data

convention

<span id="page-20-7"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-20-0"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-20-15"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-20-8"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-20-9"></span>**[SRS\_BSW\_00343]** The unit of time for specification

<span id="page-20-5"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-20-10"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

header file

<span id="page-20-12"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-20-13"></span>**[SRS\_BSW\_00353]** All integer type definitions of

header

<span id="page-20-1"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

boolean type

<span id="page-20-6"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-20-14"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-20-2"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-20-3"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software

code, even mixed

physical time unit

link-time configuration

[\[SWS\\_NvM\\_00465\]](#page-126-3) [\[SWS\\_NvM\\_00466\]](#page-127-1)

[\[SWS\\_NvM\\_00027\]](#page-68-2) [\[SWS\\_NvM\\_91004\]](#page-68-3)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00447\]](#page-81-5)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00464\]](#page-125-0)

[\[SWS\\_NvM\\_00027\]](#page-68-2) [\[SWS\\_NvM\\_00399\]](#page-81-4) [\[SWS\\_NvM\\_00400\]](#page-82-1) [\[SWS\\_NvM\\_91004\]](#page-68-3)

**Requirement Description Satisfied by**

specifications shall specify at least in the description which other modules they require

configuration and conditions for

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

be loaded after the code

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

information is done within the

interfaces shall be describable with the means of the SW-C

template shall provide means to model the defined trigger conditions of schedulable

22 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

detecting an error

before linking

<span id="page-21-9"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-21-10"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

<span id="page-21-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-21-7"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-21-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-21-3"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-21-11"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-21-14"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-21-13"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-21-12"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

<span id="page-21-4"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-21-15"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

module is called

single parameter

<span id="page-21-0"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_NvM\\_00027\]](#page-68-2) [\[SWS\\_NvM\\_91004\]](#page-68-3)

<span id="page-21-5"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-21-1"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-21-8"></span>**[SRS\_BSW\_00398]** The link-time configuration is

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_NA\\_00744\]](#page-187-1)

[\[SWS\\_NvM\\_00540\]](#page-130-1)

[\[SWS\\_NvM\\_00157\]](#page-43-2)

[\[SWS\\_NvM\\_00699\]](#page-54-1)

[\[SWS\\_NvM\\_00899\]](#page-90-4)

[\[SWS\\_NvM\\_00901\]](#page-94-2)

[\[SWS\\_NvM\\_00442\]](#page-27-2)

[\[SWS\\_NvM\\_00467\]](#page-128-0) [\[SWS\\_NvM\\_00468\]](#page-128-1) [\[SWS\\_NvM\\_00469\]](#page-129-0) [\[SWS\\_NvM\\_00539\]](#page-130-0)

[\[SWS\\_NvM\\_00540\]](#page-130-1) [\[SWS\\_NvM\\_00764\]](#page-100-1)

[\[SWS\\_NvM\\_00162\]](#page-44-3) [\[SWS\\_NvM\\_00698\]](#page-54-0)

[\[SWS\\_NvM\\_00010\]](#page-90-0) [\[SWS\\_NvM\\_00051\]](#page-26-4) [\[SWS\\_NvM\\_00122\]](#page-27-1) [\[SWS\\_NvM\\_00195\]](#page-90-1) [\[SWS\\_NvM\\_00196\]](#page-90-2) [\[SWS\\_NvM\\_00454\]](#page-89-2) [\[SWS\\_NvM\\_00629\]](#page-71-0) [\[SWS\\_NvM\\_00764\]](#page-100-1) [\[SWS\\_NvM\\_00765\]](#page-100-2) [\[SWS\\_NvM\\_00766\]](#page-100-3) [\[SWS\\_NvM\\_00825\]](#page-70-0) [\[SWS\\_NvM\\_00898\]](#page-90-3)

[\[SWS\\_NvM\\_00051\]](#page-26-4) [\[SWS\\_NvM\\_00122\]](#page-27-1) [\[SWS\\_NvM\\_00210\]](#page-94-0) [\[SWS\\_NvM\\_00410\]](#page-93-1) [\[SWS\\_NvM\\_00455\]](#page-93-2) [\[SWS\\_NvM\\_00622\]](#page-70-1) [\[SWS\\_NvM\\_00793\]](#page-103-1) [\[SWS\\_NvM\\_00794\]](#page-103-2) [\[SWS\\_NvM\\_00897\]](#page-63-2) [\[SWS\\_NvM\\_00900\]](#page-94-1)

[\[SWS\\_NvM\\_00012\]](#page-96-1) [\[SWS\\_NvM\\_00051\]](#page-26-4) [\[SWS\\_NvM\\_00122\]](#page-27-1) [\[SWS\\_NvM\\_00266\]](#page-96-2) [\[SWS\\_NvM\\_00267\]](#page-96-3) [\[SWS\\_NvM\\_00435\]](#page-97-0) [\[SWS\\_NvM\\_00456\]](#page-96-4) [\[SWS\\_NvM\\_00813\]](#page-105-1) [\[SWS\\_NvM\\_00814\]](#page-106-0) [\[SWS\\_NvM\\_00816\]](#page-106-1) [\[SWS\\_NvM\\_00817\]](#page-106-2) [\[SWS\\_NvM\\_00893\]](#page-71-1) [\[SWS\\_NvM\\_00894\]](#page-71-2) [\[SWS\\_NvM\\_00902\]](#page-97-1) [\[SWS\\_NvM\\_00903\]](#page-97-2) [\[SWS\\_NvM\\_00951\]](#page-46-1)

[\[SWS\\_NvM\\_00015\]](#page-85-1) [\[SWS\\_NvM\\_00451\]](#page-84-2) [\[SWS\\_NvM\\_00895\]](#page-108-0) [\[SWS\\_NvM\\_00896\]](#page-114-2)

**Requirement Description Satisfied by**

consistency of data which is shared between BSW modules

and documented in the BSW module description template

<span id="page-22-4"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_NvM\\_00332\]](#page-42-0)

main processing functions for read/receive and write/transmit

software components shall be invoked by the Basis SW

<span id="page-22-9"></span>**[SRS\_LIBS\_08535]** No description [\[SWS\\_NvM\\_00461\]](#page-114-1)

independent from its underlying

provide a mechanism to handle multiple, concurrent read / write

provide functionality to read out data associated with an NVRAM block from the non-volatile

provide functionality to store data associated with an NVRAM block in the non-volatile memory

provide functionality to restore an NVRAM block's associated data from ROM defaults

provide functionality to read out

23 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the status of read/write

provide an implicit way of accessing blocks in the NVRAM and in the shared memory

<span id="page-22-8"></span>**[SRS\_LIBS\_08533]** No description [\[SWS\\_NvM\\_00454\]](#page-89-2) [\[SWS\\_NvM\\_00460\]](#page-107-2)

<span id="page-22-11"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-22-12"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-22-13"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

<span id="page-22-10"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-22-5"></span>**[SRS\_Mem\_00011]** The NVRAM manager shall be

<span id="page-22-6"></span>**[SRS\_Mem\_00013]** The NVRAM manager shall

<span id="page-22-0"></span>**[SRS\_Mem\_00016]** The NVRAM manager shall

requests

memory

<span id="page-22-1"></span>**[SRS\_Mem\_00017]** The NVRAM manager shall

<span id="page-22-2"></span>**[SRS\_Mem\_00018]** The NVRAM manager shall

<span id="page-22-7"></span>**[SRS\_Mem\_00020]** The NVRAM manager shall

<span id="page-22-3"></span>**[SRS\_Mem\_00027]** The NVRAM manager shall

(RAM).

operations

memory hardware.

[\[SWS\\_NvM\\_00164\]](#page-44-4) [\[SWS\\_NvM\\_00897\]](#page-63-2)

[\[SWS\\_NvM\\_00748\]](#page-71-3) [\[SWS\\_NvM\\_00825\]](#page-70-0) [\[SWS\\_NvM\\_00910\]](#page-87-0) [\[SWS\\_NvM\\_00911\]](#page-87-1)

[\[SWS\\_NvM\\_00051\]](#page-26-4) [\[SWS\\_NvM\\_00122\]](#page-27-1)

[\[SWS\\_NvM\\_00016\]](#page-84-3) [\[SWS\\_NvM\\_00450\]](#page-84-4)

[\[SWS\\_NvM\\_00165\]](#page-44-5) [\[SWS\\_NvM\\_00582\]](#page-62-2)

[\[SWS\\_NvM\\_00849\]](#page-63-3) [\[SWS\\_NvM\\_00850\]](#page-63-4) [\[SWS\\_NvM\\_00852\]](#page-94-3) [\[SWS\\_NvM\\_00853\]](#page-104-0) [\[SWS\\_NvM\\_00854\]](#page-115-0) [\[SWS\\_NvM\\_00906\]](#page-87-2)

[\[SWS\\_NvM\\_00855\]](#page-118-1) [\[SWS\\_NvM\\_00856\]](#page-118-2) [\[SWS\\_NvM\\_00857\]](#page-118-3) [\[SWS\\_NvM\\_00858\]](#page-118-4) [\[SWS\\_NvM\\_00859\]](#page-118-5) [\[SWS\\_NvM\\_00860\]](#page-118-6) [\[SWS\\_NvM\\_00861\]](#page-119-1) [\[SWS\\_NvM\\_00862\]](#page-119-2)

[\[SWS\\_NvM\\_00051\]](#page-26-4) [\[SWS\\_NvM\\_00123\]](#page-27-3)

[\[SWS\\_NvM\\_00325\]](#page-48-2) [\[SWS\\_NvM\\_00326\]](#page-48-3)

[\[SWS\\_NvM\\_00171\]](#page-45-3) [\[SWS\\_NvM\\_00172\]](#page-45-4)

[\[SWS\\_NvM\\_00162\]](#page-44-3)

[\[SWS\\_NvM\\_00948\]](#page-75-4)

[\[SWS\\_NvM\\_00463\]](#page-124-1)

[\[SWS\\_NvM\\_00748\]](#page-71-3)

[\[SWS\\_NvM\\_00034\]](#page-186-1)

[\[SWS\\_NvM\\_00909\]](#page-87-3)

[\[SWS\\_NvM\\_00863\]](#page-73-0)

[\[SWS\\_NvM\\_00442\]](#page-27-2)

[\[SWS\\_NvM\\_00448\]](#page-82-2)

[\[SWS\\_NvM\\_00577\]](#page-48-4)

**Requirement Description Satisfied by**

implement mechanisms for consistency/integrity checks of

manager to persistent memory shall be executed quasi-parallel to normal operation of the ECU

other software components

shall be configurable

block individually

repair data in blocks of management type 'NVRAM

provide functionality for determining updates of data associated with an NVRAM Block during runtime

provide a service for

able to access multiple non-volatile memory devices

provide a service for the selection of valid dataset NV

for each NVRAM block

allow a static configuration of a default write protection (on/off)

the ROM default data to the data area of the corresponding RAM block if it can not read data from

24 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

enabled to declare the memory requirements at configuration

allow enabling/disabling a write protection for each NVRAM

an unique configuration identifier

auto-validating NVRAM blocks

data saved in NVRAM

<span id="page-23-3"></span>**[SRS\_Mem\_00030]** The NVRAM manager shall

<span id="page-23-2"></span>**[SRS\_Mem\_00034]** Write accesses of the NVRAM

<span id="page-23-8"></span>**[SRS\_Mem\_00038]** Treatable errors shall not affect

<span id="page-23-0"></span>**[SRS\_Mem\_00041]** Each application shall be

time

<span id="page-23-12"></span>**[SRS\_Mem\_00125]** For each block a notification

<span id="page-23-9"></span>**[SRS\_Mem\_00127]** The NVRAM manager shall

<span id="page-23-4"></span>**[SRS\_Mem\_00129]** The NVRAM manager shall

<span id="page-23-7"></span>**[SRS\_Mem\_00136]** The NVRAM manager shall

<span id="page-23-10"></span>**[SRS\_Mem\_00137]** The NVRAM manager shall

<span id="page-23-1"></span>**[SRS\_Mem\_08000]** The NVRAM manager shall be

<span id="page-23-11"></span>**[SRS\_Mem\_08007]** The NVRAM manager shall

blocks

<span id="page-23-5"></span>**[SRS\_Mem\_08010]** The NVRAM manager shall copy

NV into RAM

<span id="page-23-6"></span>**[SRS\_Mem\_08009]** The NVRAM Manager shall

redundant'

<span id="page-23-13"></span>**[SRS\_Mem\_00135]** The NVRAM manager shall have

[\[SWS\\_NvM\\_00421\]](#page-99-1) [\[SWS\\_NvM\\_00459\]](#page-99-2)

[\[SWS\\_NvM\\_00051\]](#page-26-4) [\[SWS\\_NvM\\_00122\]](#page-27-1)

[\[SWS\\_NvM\\_00019\]](#page-117-1) [\[SWS\\_NvM\\_00458\]](#page-117-2)

[\[SWS\\_NvM\\_00208\]](#page-93-3) [\[SWS\\_NvM\\_00384\]](#page-41-2) [\[SWS\\_NvM\\_00472\]](#page-51-0) [\[SWS\\_NvM\\_00622\]](#page-70-1) [\[SWS\\_NvM\\_00748\]](#page-71-3) [\[SWS\\_NvM\\_00798\]](#page-103-3)

[\[SWS\\_NvM\\_00032\]](#page-40-1) [\[SWS\\_NvM\\_00378\]](#page-40-2)

[\[SWS\\_NvM\\_00415\]](#page-98-1) [\[SWS\\_NvM\\_00457\]](#page-98-2)

[\[SWS\\_NvM\\_00241\]](#page-86-1) [\[SWS\\_NvM\\_00405\]](#page-86-2) [\[SWS\\_NvM\\_00453\]](#page-86-3) [\[SWS\\_NvM\\_00906\]](#page-87-2)

[\[SWS\\_NvM\\_00240\]](#page-86-4) [\[SWS\\_NvM\\_00548\]](#page-88-2)

[\[SWS\\_NvM\\_00132\]](#page-31-3) [\[SWS\\_NvM\\_00164\]](#page-44-4) [\[SWS\\_NvM\\_00165\]](#page-44-5) [\[SWS\\_NvM\\_00174\]](#page-47-3)

[\[SWS\\_NvM\\_00629\]](#page-71-0) [\[SWS\\_NvM\\_00700\]](#page-55-0) [\[SWS\\_NvM\\_00893\]](#page-71-1) [\[SWS\\_NvM\\_00894\]](#page-71-2)

[\[SWS\\_NvM\\_00344\]](#page-51-1) [\[SWS\\_NvM\\_00345\]](#page-51-2) [\[SWS\\_NvM\\_00696\]](#page-51-3) [\[SWS\\_NvM\\_00906\]](#page-87-2)

[\[SWS\\_NvM\\_00442\]](#page-27-2)

[\[SWS\\_NvM\\_00397\]](#page-48-5)

[\[SWS\\_NvM\\_00904\]](#page-59-0)

[\[SWS\\_NvM\\_00564\]](#page-40-3)

[\[SWS\\_NvM\\_00909\]](#page-87-3)

[\[SWS\\_NvM\\_00571\]](#page-44-6)

[\[SWS\\_NvM\\_00171\]](#page-45-3)

[\[SWS\\_NvM\\_00909\]](#page-87-3)

**Requirement Description Satisfied by**

provide a service to invalidate a block of data in the non-volatile

allow a non-continuous RAM block allocation in the global

NVRAM shall never be erased nor be replaced with the default ROM data after first initialization

support two classes of RAM

provide a function for aborting

guarantee that an accepted write request will be processed

provide a prioritization for job

provide a service to erase the NV block(s) associated with an

provide a service for marking the permanent RAM data block of

an NVRAM block valid

permanent RAM data blocks against data loss due to reset

able to distinguish between explicitly invalidated and inconsistent data

request default data from the

automatically initialize RAM data blocks after a software update

25 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

provide a service for marking permanent RAM data blocks as

provide functionality to

modified/unmodified

the shutdown process

processing order

NVRAM block

<span id="page-24-12"></span>**[SRS\_Mem\_08011]** The NVRAM manager shall

<span id="page-24-0"></span>**[SRS\_Mem\_08014]** The NVRAM manager shall

memory

RAM area

data blocks

<span id="page-24-5"></span>**[SRS\_Mem\_08015]** Some of the NV Blocks in the

<span id="page-24-8"></span>**[SRS\_Mem\_08534]** The NVRAM manager shall

<span id="page-24-13"></span>**[SRS\_Mem\_08540]** The NVRAM manager shall

<span id="page-24-3"></span>**[SRS\_Mem\_08541]** The NVRAM manager shall

<span id="page-24-2"></span>**[SRS\_Mem\_08542]** The NVRAM manager shall

<span id="page-24-11"></span>**[SRS\_Mem\_08544]** The NVRAM manager shall

<span id="page-24-9"></span>**[SRS\_Mem\_08545]** The NVRAM Manager shall

<span id="page-24-10"></span>**[SRS\_Mem\_08546]** It shall be possible to protect

<span id="page-24-1"></span>**[SRS\_Mem\_08547]** The NVRAM Manager shall be

<span id="page-24-7"></span>**[SRS\_Mem\_08548]** The NVRAM Manager shall

<span id="page-24-4"></span>**[SRS\_Mem\_08549]** The NVRAM manager shall

<span id="page-24-6"></span>**[SRS\_Mem\_08550]** The NVRAM Manager shall

application

[\[SWS\\_NvM\\_00213\]](#page-95-0) [\[SWS\\_NvM\\_00526\]](#page-62-3) [\[SWS\\_NvM\\_00527\]](#page-62-4) [\[SWS\\_NvM\\_00529\]](#page-63-5) [\[SWS\\_NvM\\_00581\]](#page-62-5) [\[SWS\\_NvM\\_00804\]](#page-104-1) [\[SWS\\_NvM\\_00897\]](#page-63-2) [\[SWS\\_NvM\\_00907\]](#page-87-4)

[\[SWS\\_NvM\\_00523\]](#page-61-1) [\[SWS\\_NvM\\_00524\]](#page-62-6)

[\[SWS\\_NvM\\_00527\]](#page-62-4) [\[SWS\\_NvM\\_00528\]](#page-62-7) [\[SWS\\_NvM\\_00529\]](#page-63-5) [\[SWS\\_NvM\\_00897\]](#page-63-2)

[\[SWS\\_NvM\\_00535\]](#page-88-3) [\[SWS\\_NvM\\_00536\]](#page-89-3)

[\[SWS\\_NvM\\_00908\]](#page-87-5)

[\[SWS\\_NvM\\_00593\]](#page-76-1)

[\[SWS\\_NvM\\_00458\]](#page-117-2)

**Requirement Description Satisfied by**

read and write operations on NVRAM blocks if they have not succeeded up to a configurable

provide mechanisms for static verification of the block identifier when reading an NVRAM block

provide a mechanism to remove all unprocessed requests associated with a NVRAM block

configurable for shared access

<span id="page-25-3"></span>**[SWS\_NvM\_08541]** No description [\[SWS\\_NvM\\_00897\]](#page-63-2)

No description [\[SWS\\_NvM\\_00447\]](#page-81-5)

26 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

provide a mechanism for verification of the written block data by again reading and

<span id="page-25-1"></span>**[SRS\_Mem\_08554]** The NVRAM manager shall retry

<span id="page-25-0"></span>**[SRS\_Mem\_08555]** The NVRAM manager shall

<span id="page-25-2"></span>**[SRS\_Mem\_08556]** The NVRAM manager shall

<span id="page-25-6"></span>**[SRS\_Mem\_08558]** The NVRAM manager shall

<span id="page-25-5"></span>**[SRS\_Mem\_08560]** Each NVRAM block shall be

<span id="page-25-4"></span>**[SWS\_BSW\_-**

**00047]**

comparing it

number of times

<span id="page-26-0"></span>**7 Functional specification**

<span id="page-26-1"></span>**7.1 Basic architecture guidelines**

The figure below shows the communication interaction of module NvM.

**Figure 7.1: NVRAM Manager interactions overview**

<span id="page-26-4"></span>**[SWS\_NvM\_00051]** dThe Memory Abstraction Interface, the underlying Flash EEP-ROM Emulation and EEPROM Abstraction Layer provide the NvM module with a virtual linear 32bit address space which is composed of a 16bit block number and a 16bit block address offset.c*[\(SRS\\_Mem\\_00041,](#page-23-0) [SRS\\_Mem\\_08000,](#page-23-1) [SRS\\_Mem\\_-](#page-24-0)*

27 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-26-3"></span>**7.1.2 Addressing scheme for the memory hardware abstraction**

*[08014,](#page-24-0) [SRS\\_Mem\\_00016,](#page-22-0) [SRS\\_Mem\\_00017,](#page-22-1) [SRS\\_Mem\\_00018\)](#page-22-2)*

<span id="page-26-2"></span>**7.1.1 Layer structure**

Hint: According to [\[SWS\\_NvM\\_00051\]](#page-26-4), the NvM module allows for a (theoretical) maximum of 65536 logical blocks, each logical block having a (theoretical) maximum size

<span id="page-27-1"></span>**[SWS\_NvM\_00122]** dThe NvM module shall further subdivide the 16bit Fee/Ea block

c*[\(SRS\\_Mem\\_00041,](#page-23-0) [SRS\\_Mem\\_08014,](#page-24-0) [SRS\\_Mem\\_00016,](#page-22-0) [SRS\\_Mem\\_00017,](#page-22-1)*

**[SWS\_NvM\_00343]** dHandling/addressing of redundant NVRAM blocks shall be done towards the memory hardware abstraction in the same way like for dataset NVRAM blocks, i.e. the redundant NV blocks shall be managed by usage of the configuration

<span id="page-27-3"></span>**[SWS\_NvM\_00123]** dThe NV block base number (NVM\_NV\_BLOCK\_BASE\_NUM-BER) shall be located in the most significant bits of the Fee/Ea block number.c*[\(SRS\\_-](#page-23-1)*

<span id="page-27-2"></span>**[SWS\_NvM\_00442]** dThe configuration tool shall configure the block identifiers.c

**[SWS\_NvM\_00443]** dThe NvM module shall not modify the configured block identi-

To clarify the previously described addressing scheme which is used for NVRAM manager ↔ memory hardware abstraction interaction, the following examples shall help to understand the correlations between the configuration parameters NvMNvBlockBase Number, NvMDatasetSelectionBits on NVRAM manager side and EA\_BLOCK\_NUM-BER / FEE\_BLOCK\_NUMBER on memory hardware abstraction side (see [10.2.3\)](#page-163-0).

FEE/EA\_BLOCK\_NUMBER = (NvMNvBlockBaseNumber << NvMDatasetSelection

• The configuration parameter NvMDatasetSelectionBits is configured to be 2. This leads to the result that 14 bits are available as range for the configuration param-

28 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

• Data index with a bit width of (NVM\_DATASET\_SELECTION\_BITS)

• NV block base number (NVM\_NV\_BLOCK\_BASE\_NUMBER) with a bit width of

of 64 Kbytes.

*[SRS\\_Mem\\_00018\)](#page-22-2)*

*[Mem\\_08000\)](#page-23-1)*

<span id="page-27-0"></span>**7.1.2.1 Examples**

Bits) + DataIndex.

Example A:

fiers.c*()*

number into the following parts:

parameter NvMDatasetSelectionBits.c*()*

(16 -NVM\_DATASET\_SELECTION\_BITS)

*[\(SRS\\_Mem\\_08000,](#page-23-1) [SRS\\_Mem\\_00027,](#page-22-3) [SRS\\_Mem\\_08014\)](#page-24-0)*

For the given examples A and B a simple formula is used:

• Range of NvMNvBlockBaseNumber: 0x1..0x3FFE

eter NvMNvBlockBaseNumber.

• Range of data index: 0x0..0x3(=2ˆNvMDatasetSelectionBits-1)

mentioned before should look like in the examples below:

13

Example B:

eter NvMNvBlockBaseNumber.

<span id="page-28-0"></span>**7.1.3 Basic storage objects**

<span id="page-28-1"></span>**7.1.3.1 NV block**

block header.c*()*

• Range of NvMNvBlockBaseNumber: 0x1..0xFFE

• Range of FEE/EA Block Number: 0x10..0xFFEF

• Range of data index: 0x0..0xF(=2ˆNvMDatasetSelectionBits-1)

For a native NVRAM block with NvMNvBlockBaseNumber = 2:

• NV block is accessed with FEE/EA\_BLOCK\_NUMBER = 8

For a redundant NVRAM block with NvMNvBlockBaseNumber = 3:

• Range of FEE\_BLOCK\_NUMBER/EA\_BLOCK\_NUMBER: 0x4..0xFFFB

With this configuration the FEE/EA\_BLOCK\_NUMBER computes using the formula

• 1st NV block with data index 0 is accessed with FEE/EA\_BLOCK\_NUMBER = 12

• 2nd NV block with data index 1 is accessed with FEE/EA\_BLOCK\_NUMBER =

• NV block #0 with data index 0 is accessed with FEE/EA\_BLOCK\_NUMBER = 16

• NV block #1 with data index 1 is accessed with FEE/EA\_BLOCK\_NUMBER = 17

• NV block #2 with data index 2 is accessed with FEE/EA\_BLOCK\_NUMBER = 18

• The configuration parameter NvMDatasetSelectionBits is configured to be 4. This leads to the result that 12 bits are available as range for the configuration param-

<span id="page-28-2"></span>**[SWS\_NvM\_00125]** dThe NV block is a basic storage object and represents a memory area consisting of NV user data and (optionally) a CRC value and (optionally) a NV

29 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

For a dataset NVRAM block with NvMNvBlockBaseNumber = 4, NvMNvBlockNum = 3:

**Figure 7.2: NV Block layout**

Note: This figure does not show the physical memory layout of an NV block. Only the

<span id="page-29-1"></span>**[SWS\_NvM\_00126]** dThe RAM block is a basic storage object and represents an area in RAM consisting of user data and (optionally) a CRC value and (optionally) a NV

**[SWS\_NvM\_00127]** dRestrictions on CRC usage on RAM blocks. CRC is only available if the corresponding NV block(s) also have a CRC. CRC has to be of the same

**[SWS\_NvM\_00129]** dThe user data area of a RAM block can reside in a different RAM

**[SWS\_NvM\_00130]** dThe data area of a RAM block shall be accessible from NVRAM Manager and from the application side (data passing from/to the corresponding NV

30 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Note: For more information on Crc configuration, see chapter [10.2.3.](#page-163-0)

address location (global data section) than the state of the RAM block.c*()*

logical clustering is shown.

type as that of the corresponding NV block(s).c*()*

<span id="page-29-0"></span>**7.1.3.2 RAM block**

block header.c*()*

block).c*()*

**Figure 7.3: RAM Block layout**

Note: This figure does not show the physical memory layout of a RAM block. Only the

As the NvM module doesn't support alignment, this could be managed by configuration, i.e. the block length could be enlarged by adding padding to meet alignment

**[SWS\_NvM\_00373]** dThe RAM block data shall contain the permanently or temporarily

**[SWS\_NvM\_00370]** dIn case of permanently assigned user data, the address of the

**[SWS\_NvM\_00372]** dIn case of temporarily assigned user data, the address of the RAM block data is not known during configuration time and will be passed to the NvM

**[SWS\_NvM\_00088]** dIt shall be possible to allocate each RAM block without address constraints in the global RAM area. The whole number of configured RAM blocks

<span id="page-30-1"></span>**[SWS\_NvM\_00020]** dThe ROM block is a basic storage object, resides in the ROM (FLASH) and is used to provide default data in case of an empty or damaged NV

31 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

RAM block data is known during configuration time.c*()*

needs not be located in a continuous address space.c*()*

logical clustering is shown.

assigned user data.c*()*

module during runtime.c*()*

<span id="page-30-0"></span>**7.1.3.3 ROM block**

block.c*()*

requirements.

**Figure 7.4: ROM block layout**

**[SWS\_NvM\_00134]** dThe Administrative block shall be located in RAM and shall contain a block index which is used in association with Dataset NV blocks. Additionally, attribute/error/status information of the corresponding NVRAM block shall be contained.c

**[SWS\_NvM\_00128]** dThe NvM module shall use state information of the permanent RAM block or of the RAM mirror in the NvM module in case of explicit syncronization

<span id="page-31-3"></span>**[SWS\_NvM\_00132]** dThe RAM block state "invalid" indicates that the data area of the respective RAM block is invalid. The RAM block state "valid" indicates that the data

**[SWS\_NvM\_00133]** dThe value of "invalid" shall be represented by all other values

<span id="page-31-2"></span>**[SWS\_NvM\_00135]** dThe Administrative block shall be invisible for the application and is used exclusively by the NvM module for security and administrative purposes of the

**[SWS\_NvM\_00054]** dThe NvM module shall use an attribute field to manage the NV

**[SWS\_NvM\_00136]** dThe NvM module shall use an error/status field to manage the

**[SWS\_NvM\_00522]** dThe NV Block header shall be included first in the NV Block, if

32 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

block write protection in order to protect/unprotect a NV block data field.c*()*

(invalid/valid) to determine the validity of the permanent RAM block user data.c*()*

area of the respective RAM block is valid.c*[\(SRS\\_Mem\\_08547\)](#page-24-1)*

RAM block and the NVRAM block itself.c*()*

error/status value of the last request.c*()*

the mechanism Static Block ID is enabled.c*()*

<span id="page-31-1"></span>**7.1.3.5 NV Block Header**

<span id="page-31-0"></span>**7.1.3.4 Administrative block**

*()*

except "valid".c*()*

**Figure 7.5: NV block layout with Static Block ID enabled**

<span id="page-32-2"></span>**[SWS\_NvM\_00137]** dThe following types of NVRAM storage shall be supported by the

**[SWS\_NvM\_00557]** dNVM\_BLOCK\_NATIVE type of NVRAM storage shall consist of

**[SWS\_NvM\_00558]** dNVM\_BLOCK\_REDUNDANT type of NVRAM storage shall con-

33 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-32-0"></span>**7.1.4 Block management types**

NvM module implementation:

• NVM\_BLOCK\_NATIVE

• NVM\_BLOCK\_DATASET

the following basic storage objects:

• NV Blocks: 1

• NV Blocks: 2

• RAM Blocks: 1

• ROM Blocks: 0..1

• Administrative Blocks:1

sist of the following basic storage objects:

c*()*

c*()*

• NVM\_BLOCK\_REDUNDANT

<span id="page-32-1"></span>**7.1.4.1 Block management types overview**

• RAM Blocks: 1

c*()*

c*()*

zero.c*()*

driver if needed.

M module.c*()*

• ROM Blocks: 0..1

• Administrative Blocks:1

• NV Blocks: 1..(m<256)\*

• Administrative Blocks:1

MDatasetSelectionBits.

<span id="page-33-0"></span>**7.1.4.2 NVRAM block structure**

objects NV block, RAM block and Administrative block.c*()*

tion by the corresponding NVRAM block descriptor.c*()*

<span id="page-33-1"></span>**7.1.4.3 NVRAM block descriptor table**

For details of the NVRAM block descriptor see chapter [7.1.4.3.](#page-33-1)

module API by providing a subsequently assigned Block ID.c*()*

• RAM Blocks: 1

• ROM Blocks: 0..n

of the following basic storage objects:

**[SWS\_NvM\_00559]** dNVM\_BLOCK\_DATASET type of NVRAM storage shall consist

• \* The number of possible datasets depends on the configuration parameter Nv

**[SWS\_NvM\_00138]** dThe NVRAM block shall consist of the mandatory basic storage

**[SWS\_NvM\_00140]** dThe composition of any NVRAM block is fixed during configura-

**[SWS\_NvM\_00141]** dAll address offsets are given relatively to the start addresses of RAM or ROM in the NVRAM block descriptor. The start address is assumed to be

Hint: A device specific base address or offset will be added by the respective device

**[SWS\_NvM\_00069]** dA single NVRAM block to deal with will be selected via the NvM

**[SWS\_NvM\_00143]** dAll structures related to the NVRAM block descriptor table and their addresses in ROM (FLASH) have to be generated during configuration of the Nv

34 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00139]** dThe basic storage object ROM block is optional.c*()*

<span id="page-34-0"></span>**7.1.4.4 Native NVRAM block**

block and Administrative block.c*()*

<span id="page-34-1"></span>**7.1.4.5 Redundant NVRAM block**

block and an Administrative block.c*()*

corruption.

retrieval from NV memory with a minimum of overhead.

The Native NVRAM block is the simplest block management type. It allows storage to/

<span id="page-34-3"></span>**[SWS\_NvM\_00000]** dThe Native NVRAM block consists of a single NV block, RAM

In addition to the Native NVRAM block, the Redundant NVRAM block provides enhanced fault tolerance, reliability and availability. It increases resistance against data

<span id="page-34-2"></span>**[SWS\_NvM\_00001]** dThe Redundant NVRAM block consists of two NV blocks, a RAM

35 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

The following figure reflects the internal structure of a redundant NV block:

**Figure 7.6: Redundant NVRAM block layout**

Note: This figure does not show the physical NV memory layout of a redundant NVRAM

**[SWS\_NvM\_00531]** dIn case one NV Block associated with a Redundant NVRAM block is deemed invalid (e.g. during read), an attempt shall be made to recover the

**[SWS\_NvM\_00546]** dIn case the recovery fails then this shall be reported to the DEM

Note: "Recovery" denotes the re-establishment of redundancy. This usually means

36 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

block. Only the logical clustering is shown.

NV Block using data from the incorrupt NV Block.c*()*

writing the recovered data back to the NV Block.

using the code NVM\_E\_LOSS\_OF\_REDUNDANCY.c*()*

<span id="page-36-0"></span>**7.1.4.6 Dataset NVRAM block**

in the corresponding Administrative block.c*()*

blocks if (and only if) write protection is disabled.c*()*

blocks which may build up the NVRAM Dataset block.c*()*

tive block.c*()*

(default datasets).c*()*

to a protected NV block.c*()*

be in the range of 1..255.c*()*

BlockNum - 1 represent the ROM blocks.c*()*

The Dataset NVRAM block is an array of equally sized data blocks (NV/ROM). The

<span id="page-36-1"></span>**[SWS\_NvM\_00006]** dThe Dataset NVRAM block consists of multiple NV user data, (optionally) CRC areas, (optional) NV block headers, a RAM block and an Administra-

**[SWS\_NvM\_00144]** dThe index position of the dataset is noticed via a separated field

**[SWS\_NvM\_00374]** dThe NvM module shall be able to read all assigned NV blocks.c*()*

**[SWS\_NvM\_00375]** dThe NvM module shall only be able to write to all assigned NV

**[SWS\_NvM\_00146]** dIf the basic storage object ROM block is selected as optional part, the index range which normally selects a dataset is extended to the ROM to make it possible to select a ROM block instead of a NV block. The index covers all NV/ROM

**[SWS\_NvM\_00376]** dThe NvM module shall be able to only read optional ROM blocks

**[SWS\_NvM\_00377]** dThe NvM module shall treat a write to a ROM block like a write

<span id="page-36-2"></span>**[SWS\_NvM\_00444]** dThe total number of configured datasets (NV+ROM blocks) shall

<span id="page-36-3"></span>**[SWS\_NvM\_00445]** dIn case of optional ROM blocks, data areas with an index from 0 up to NvMNvBlockNum - 1 represent the NV blocks with their CRC in the NV memory. Data areas with an index from NvMNvBlockNum up to NvMNvBlockNum + NvMRom

37 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

application can at one time access exactly one of these elements.

**Figure 7.7: Dataset NVRAM block layout**

Note: This figure does not show the physical NV memory layout of a Dataset NVRAM

**[SWS\_NvM\_00149]** dTo have the possibility to adapt the NvM module to limited hard-

38 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

• API configuration class 3: All specified API calls are available. A maximum of

ware resources, three different API configuration classes shall be defined:

block. Only the logical clustering is shown.

functionality is supported.

<span id="page-37-0"></span>**7.1.4.7 NVRAM Manager API configuration classes**

• API configuration class 2: An intermediate set of API calls is available.

**[SWS\_NvM\_00560]** dAPI configuration class 3 shall consist of the following API:

39 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

which are required in any case.

• NvM\_SetDataIndex(...)

• NvM\_GetDataIndex(...)

• NvM\_GetErrorStatus(...)

• NvM\_SetBlockProtection(...)

• NvM\_SetRamBlockStatus(...)

• NvM\_RestoreBlockDefaults(...)

• NvM\_SetBlockLockStatus()

• NvM\_ReadBlock(...)

• NvM\_WriteBlock(...)

• NvM\_EraseNvBlock(...)

• NvM\_CancelJobs(...)

• NvM\_InvalidateNvBlock(...)

• NvM\_ReadPRAMBlock(...)

• NvM\_WritePRAMBlock(...)

• NvM\_RestorePRAMBlockDefaults(...)

c*()*

• Type 1:

• Type 2:

• Type 3:

• Type 4:

• NvM\_Init(...)

• NvM\_ReadAll(...)

• NvM\_WriteAll(...)

• NvM\_CancelWriteAll(...)

• NvM\_ValidateAll(...)

• NvM\_FirstInitAll(...)

• API configuration class 1: Especially for matching systems with very limited hardware resources this API configuration class offers only a minimum set of API calls

**[SWS\_NvM\_00561]** dAPI configuration class 2 shall consist of the following API:

**[SWS\_NvM\_00562]** dAPI configuration class 1 shall consist of the following API:

40 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

c*()*

• Type 1:

• Type 2:

• Type 3:

• Type 4:

• Type 1:

• Type 2:

c*()*

• NvM\_Init(...)

• NvM\_ReadAll(...)

• NvM\_WriteAll(...)

• NvM\_CancelWriteAll(...)

• NvM\_GetErrorStatus(...)

• NvM\_SetRamBlockStatus(...)

• NvM\_SetBlockLockStatus(...)

• NvM\_ValidatedAll(...)

• NvM\_SetDataIndex(...)

• NvM\_GetDataIndex(...)

• NvM\_GetErrorStatus(...)

• NvM\_ReadBlock(...)

• NvM\_WriteBlock(...)

• NvM\_CancelJobs(...)

• NvM\_ReadPRAMBlock(...)

• NvM\_WritePRAMBlock(...)

• NvM\_RestorePRAMBlockDefaults(...)

• NvM\_SetRamBlockStatus(...)

• NvM\_SetBlockLockStatus(...)

• NvM\_RestoreBlockDefaults(...)

• –

• Type 3:

• Type 4:

c*()*

• NvM\_Init(...)

*[\(SRS\\_Mem\\_08542\)](#page-24-2)*

• NvM\_ReadAll(...)

• NvM\_WriteAll(...)

• NvM\_CancelWriteAll(...)

• Note: For API configuration class 1 no queues are needed, no immediate data can be written. Furthermore the API call NvM\_SetRamBlockStatus is only avail-

**[SWS\_NvM\_00365]** dWithin API configuration class 1, the block management type

**[SWS\_NvM\_00150]** dThe NvM module shall only contain that code that is needed to

<span id="page-40-1"></span>**[SWS\_NvM\_00032]** dThe NvM module shall support a priority based job processing.c

<span id="page-40-3"></span>**[SWS\_NvM\_00564]** dBy configuration parameter NvMJobPrioritization priority based

Note: For more information on parameter NvMJobPrioritization, see chapter [10.2.2.](#page-156-1)

<span id="page-40-2"></span>**[SWS\_NvM\_00378]** dIn case of priority based job processing order, the NvM module shall use two queues, one for immediate write jobs (crash data) another for all other

**[SWS\_NvM\_00379]** dIf priority based job processing is disabled via configuration, the NvM module shall not support immediate write jobs. In this case, the NvM module

**[SWS\_NvM\_00380]** dThe job queue length for multi block requests originating from any of the NvM\_ReadAll, NvM\_ValidateAll, NvM\_FirstInitAll and NvM\_WriteAll APIs

<span id="page-40-4"></span>**[SWS\_NvM\_00381]** dThe NvM module shall not interrupt jobs originating from the Nv

41 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

For information regarding the definition of Type 1. . . 4 refer to chapter [8.6.](#page-131-0)

able if configured by NvMSetRamBlockStatusApi.

job processing shall be enabled/disabled.c*[\(SRS\\_Mem\\_08542\)](#page-24-2)*

jobs (including immediate read/erase jobs).c*[\(SRS\\_Mem\\_08542\)](#page-24-2)*

NVM\_BLOCK\_DATASET is not supported.c*()*

handle the configured block types.c*()*

<span id="page-40-0"></span>**7.1.5 Scan order / priority scheme**

processes all jobs in FCFS order.c*()*

M\_ReadAll request by other requests.c*()*

shall be one (only one multi block job is queued).c*()*

Note: The only exception to the rule given in [\[SWS\\_NvM\\_00381\]](#page-40-4), [\[SWS\\_NvM\\_00567\]](#page-41-3) is a write job with immediate priority which shall preempt the running read / write job [\[SWS\\_NvM\\_00182\]](#page-48-6). The preempted job shall subsequently be resumed / restarted by

<span id="page-41-3"></span>**[SWS\_NvM\_00567]** dThe NvM module shall not interrupt jobs originating from the Nv

**[SWS\_NvM\_00568]** dThe NvM module shall rather queue read jobs that are requested

**[SWS\_NvM\_00569]** dThe NvM module shall rather queue write jobs that are requested

**[SWS\_NvM\_00725]** dThe NvM module shall rather queue write jobs that are requested

**[SWS\_NvM\_00726]** dThe NvM module shall rather queue read jobs that are requested

Note: The NvM\_WriteAll request can be aborted by calling NvM\_CancelWriteAll. In this case, the current block is processed completely but no further blocks are written

Hint: It shall be allowed to dequeue requests, if they became obsolete by completion

**[SWS\_NvM\_00570]** dThe preempted job shall subsequently be resumed / restarted by the NvM module. This behavior shall apply for single block requests as well as for multi

**[SWS\_NvM\_00383]** dFor each asynchronous request, a notification of the caller after

<span id="page-41-2"></span>**[SWS\_NvM\_00384]** dThe NvM module shall provide a callback interface

Hint: The NvM module's environment shall access the non-volatile memory via the Nv M module only. It shall not be allowed for any module (except for the NvM module) to

**[SWS\_NvM\_00038]** dThe NvM module only provides an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM). This means, the NvM module

42 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

copies one or more blocks from NVRAM to the RAM and the other way round.c*()*

during an ongoing NvM\_ReadAll request and executed them subsequently.c*()*

during an ongoing NvM\_WriteAll request and executed them subsequently.c*()*

during an ongoing NvM\_ReadAll request and executed them subsequently.c*()*

during an ongoing NvM\_WriteAll request and executed them subsequently.c*()*

the NvM module.

[\[SWS\\_NvM\\_00238\]](#page-116-0).

block requests.c*()*

of the regarding NVRAM block.

<span id="page-41-0"></span>**7.2 General behavior**

<span id="page-41-1"></span>**7.2.1 Functional requirements**

[\[SWS\\_NvM\\_00113\]](#page-127-2).c*[\(SRS\\_Mem\\_08541\)](#page-24-3)*

access the non-volatile memory directly.

completion of the job shall be a configurable option.c*()*

M\_WriteAll request by other requests.c*()*

**[SWS\_NvM\_00692]** dThe application accesses the RAM data directly, with respect to

**[SWS\_NvM\_00385]** dThe NvM module shall queue all asynchronous "single block" read/write/control requests if the block with its specific ID is not already queued or

**[SWS\_NvM\_00386]** dThe NvM module shall accept multiple asynchronous "single

**[SWS\_NvM\_00155]** dThe highest priority request shall be fetched from the queues by

<span id="page-42-1"></span>**[SWS\_NvM\_00040]** dThe NvM module shall implement implicit mechanisms for con-

Depending on implementation of the memory stack, callback routines provided and/or

Hint: The NvM module providing routines called in interrupt context has therefore to

**[SWS\_NvM\_00085]** dIf there is no default ROM data available at configuration time or no callback defined by NvMInitBlockCallback then the application shall be responsible

Note: In this case, the application has to use NvM\_GetErrorStatus() to be able to

<span id="page-42-2"></span>**[SWS\_NvM\_00387]** dDuring processing of NvM\_ReadAll, the NvM module shall be able to detect corrupted RAM data by performing a checksum calculation. [ECUC\_Nv

<span id="page-42-3"></span>**[SWS\_NvM\_00226]** dDuring processing of NvM\_ReadAll, the NvM module shall be able to detect invalid RAM data by testing the validity of a data within the administrative

<span id="page-42-4"></span>**[SWS\_NvM\_00388]** dDuring startup phase and normal operation of NvM\_ReadAll and if the NvM module has detected an unrecoverable error within the NV block, the NvM module shall copy default data (if configured) to the corresponding RAM block.c*()*

<span id="page-42-0"></span>**[SWS\_NvM\_00332]** dTo make use of the OS services, the NvM module shall only use the BSW scheduler instead of directly making use of OS objects and/or related OS

**[SWS\_NvM\_00985]** dThe NvM module shall use the internal mirror as a buffer for all operations that read and write the RAM block of the NVRAM blocks with configured permanent RAM (or RAM passed by API parameter) for which the RAM (start) is not

43 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

sistency / integrity checks of data saved in NV memory [\[SWS\\_NvM\\_00165\]](#page-44-5).c*()*

given restrictions (e.g. synchronization).c*()*

currently in progress (multitasking restrictions).c*()*

make sure that their runtime is reasonably short.

for providing the default initialization data.c*()*

M\_00476].c*()*

block [ECUC\_NvM\_00476].c*()*

services.c*[\(SRS\\_BSW\\_00429\)](#page-22-4)*

aligned to the NvMBufferAlignmentValue.c*()*

block" requests as long as no queue overflow occurs.c*()*

the NvM module and processed in a serialized order.c*()*

invoked by the NvM module may be called in interrupt context.

distinguish between first initialization and corrupted data (see [10.2.3\)](#page-163-0).

<span id="page-43-0"></span>**7.2.2 Design notes**

sively.c*()*

*()*

<span id="page-43-1"></span>**7.2.2.1 NVRAM manager startup**

request, namely NvM\_ReadAll.c*()*

[\[SWS\\_NvM\\_00281\]](#page-113-0).c*()*

time.

**[SWS\_NvM\_00693]** dNvM\_Init shall be invoked by the BSW Mode Manager exclu-

**[SWS\_NvM\_00091]** dDue to strong constraints concerning the ECU startup time, the NvM\_Init request shall not contain the initialization of the configured NVRAM blocks.c

<span id="page-43-2"></span>**[SWS\_NvM\_00157]** dThe NvM\_Init request shall not be responsible to trigger the initialization of underlying drivers and memory hardware abstraction. This shall also be

**[SWS\_NvM\_00158]** dThe initialization of the RAM data blocks shall be done by another

**[SWS\_NvM\_00694]** dSoftware components which use the NvM module shall be responsible for checking global error/status information resulting from the NvM module startup. The BSW Mode Manager shall use polling by using NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-85-1) (reserved block ID 0) or callback notification (configurable option NvM\_MultiBlockCallback) to derive global error/status information resulting from startup. If polling is used, the end of the NVRAM startup procedure shall be detected by the global error/status NVM\_REQ\_OK or NVM\_REQ\_NOT\_OK (during startup NVM\_REQ\_PENDING). If callbacks are chosen for notification, software components shall be notified automatically if an assigned NVRAM block has been processed

Note 1: If callbacks are configured for each NVRAM block which is processed within NvM\_ReadAll, they can be used by the RTE to start e.g. SW-Cs at an early point of

Note 2: To ensure that the DEM is fully operational at an early point of time, i.e. its NV data is restored to RAM, DEM related NVRAM blocks should be configured to have a

**[SWS\_NvM\_00160]** dThe NvM module shall not store the currently used Dataset index

Software components shall check the specific error/status of all blocks they are responsible for by using NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-85-1) with specific block IDs to

**[SWS\_NvM\_00695]** dFor all blocks of the block management type "NVRAM Dataset" [\[SWS\\_NvM\\_00006\]](#page-36-1) the software component shall be responsible to set the proper index position by NvM\_SetDataIndex [\[SWS\\_NvM\\_00014\]](#page-82-3). E.g. the current index po-

44 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Note 3: For more information on NvM\_MultiBlockCallback, see chapter [10.2.2.](#page-156-1)

handled by the BSW Mode Manager.c*[\(SRS\\_Mem\\_00011\)](#page-22-5)*

low ID to be processed first within NvM\_ReadAll.

determine the validity of the corresponding RAM blocks.c*()*

automatically in a persistent way.

NvM\_ReadAll shall be called exclusively by BSW Mode Manager.

sition can be stored/maintained by the software component in a unique NVRAM block. To get the current index position of a "Dataset Block", the software component shall

**[SWS\_NvM\_00092]** dThe basic shutdown procedure shall be done by the request Nv

<span id="page-44-3"></span>**[SWS\_NvM\_00162]** dThe NvM module shall receive the requests via an asynchronous interface using a queuing mechanism. The NvM module shall process all requests

<span id="page-44-4"></span>**[SWS\_NvM\_00164]** dThe NvM module shall provide implicit techniques to check the data consistency of NVRAM blocks [ECUC\_NvM\_00476], [\[SWS\\_NvM\\_00040\]](#page-42-1).c

<span id="page-44-6"></span>**[SWS\_NvM\_00571]** dThe data consistency check of a NVRAM block shall be done by

<span id="page-44-5"></span>**[SWS\_NvM\_00165]** dThe implicit way of a data consistency check shall be provided by configurable options of the internal functions. The implicit consistency check shall be configurable for each NVRAM block and depends on the configurable parameters Nv MBlockUseCrc and NvMCalcRamBlockCrc.c*[\(SRS\\_Mem\\_08547,](#page-24-1) [SRS\\_Mem\\_00129\)](#page-23-4)*

Note: For more information on NvMBlockUseCrc and NvMCalcRamBlockCrc, see

**[SWS\_NvM\_00724]** dNvMBlockUseCrc should be enabled for NVRAM blocks where NvMWriteBlockOnce = TRUE. NvMBlockWriteProt should be disabled for NVRAM blocks where NvMWriteBlockOnce = TRUE, to enable the user to write data to the

**[SWS\_NvM\_00544]** dDepending on the configurable parameters NvMBlockUseCrc and NvMCalcRamBlockCrc, NvM module shall allocate memory for the largest CRC

Hint: NvM users should not know anything about CRC memory (e.g. size, location) for

45 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

serially depending on their priority.c*[\(SRS\\_Mem\\_00013,](#page-22-6) [SRS\\_Mem\\_00034\)](#page-23-2)*

CRC recalculations of its corresponding NV block(s).c*[\(SRS\\_Mem\\_08547\)](#page-24-1)*

use the NvM\_GetDataIndex [\[SWS\\_NvM\\_00021\]](#page-83-1) API call.c*()*

Hint: NvM\_WriteAll shall be invoked by the BSW Mode Manager.

<span id="page-44-1"></span>**7.2.2.3 (Quasi) parallel write access to the NvM module**

<span id="page-44-0"></span>**7.2.2.2 NVRAM manager shutdown**

<span id="page-44-2"></span>**7.2.2.4 NVRAM block consistency check**

NVRAM block in case of CRC check is failed.c*()*

*[\(SRS\\_Mem\\_08547,](#page-24-1) [SRS\\_Mem\\_00030\)](#page-23-3)*

chapter [10.2.3.](#page-163-0)

used.c*()*

their data in a RAM block.

M\_WriteAll [\[SWS\\_NvM\\_00018\]](#page-114-3).c*()*

**[SWS\_NvM\_00047]** dThe NvM module shall provide techniques for error recovery. The error recovery depends on the NVRAM block management type [\[SWS\\_NvM\\_00001\]](#page-34-2).c

**[SWS\_NvM\_00389]** dThe NvM module shall provide error recovery on read for every

**[SWS\_NvM\_00390]** dThe NvM module shall provide error recovery on read for NVRAM blocks of block management type NVM\_BLOCK\_REDUNDANT by loading the RAM

**[SWS\_NvM\_00168]** dThe NvM module shall provide error recovery on write by per-

**[SWS\_NvM\_00169]** dThe NvM module shall provide read error recovery on startup for all NVRAM blocks with configured RAM block CRC in case of RAM block revalidation

<span id="page-45-3"></span>**[SWS\_NvM\_00171]** dThe NvM module shall provide implicit and explicit recovery techniques to restore ROM data to its corresponding RAM block in case of unrecoverable data inconsistency of a NV block [\[SWS\\_NvM\\_00387\]](#page-42-2), [\[SWS\\_NvM\\_00226\]](#page-42-3),

<span id="page-45-4"></span>**[SWS\_NvM\_00172]** dThe data content of the corresponding NV block shall remain

**[SWS\_NvM\_00572]** dThe implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for each NVRAM block when no default data is configured (by the parameter NvMRomBlock

**[SWS\_NvM\_00573]** dThe implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for each

• The default data is configured (by the parameter NvMRomBlockDataAddress or

• The permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) state is valid and CRC (data) is consistent.

46 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

kind of NVRAM block management type by loading of default values.c*()*

forming write retries regardless of the NVRAM block management type.c*()*

<span id="page-45-1"></span>**7.2.2.6 Recovery of a RAM block with ROM data**

[\[SWS\\_NvM\\_00388\]](#page-42-4).c*[\(SRS\\_Mem\\_08549,](#page-24-4) [SRS\\_Mem\\_08010\)](#page-23-5)*

unmodified during the implicit recovery.c*[\(SRS\\_Mem\\_08010\)](#page-23-5)*

DataAddress or NvMInitBlockCallback).c*()*

NVRAM block for the following conditions:

the parameter NvMInitBlockCallback).

<span id="page-45-2"></span>**7.2.2.7 Implicit recovery of a RAM block with ROM default data**

<span id="page-45-0"></span>**7.2.2.5 Error recovery**

block with default values.c*()*

*()*

failure.c*()*

c*()*

**[SWS\_NvM\_00574]** dThe implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for each

• The default data is configured (by the parameter NvMRomBlockDataAddress or

• The permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) state is invalid and CRC (data) is inconsistent.

**[SWS\_NvM\_00575]** dThe implicit recovery shall be provided during startup (part of Nv M\_ReadAll) and by NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM block

• The default data is configured (by the parameter NvMRomBlockDataAddress or

• The permanent RAM block state or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is invalid and CRC (data) is incon-

<span id="page-46-1"></span>**[SWS\_NvM\_00951]** dImplicit recovery shall be provided during NvM\_ReadBlock() or NvM\_ReadPRAMBlock() requests for NVRAM blocks of type NVM\_BLOCK\_NATIVE

**[SWS\_NvM\_00391]** dFor explicit recovery with ROM block data the NvM module shall provide functions NvM\_RestoreBlockDefaults and NvM\_RestorePRAMBlockDefaults

**[SWS\_NvM\_00392]** dThe function NvM\_RestoreBlockDefaults and NvM\_Restore PRAMBlockDefaults shall remain unmodified the data content of the corresponding

Hint: The function NvM\_RestoreBlockDefaults or NvM\_RestorePRAMBlockDefaults shall be used by the application to restore ROM data to the corresponding RAM block

47 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

NVRAM block for the following conditions:

• Read attempt from NV succeeds.

for the following conditions:

• Read attempt from NV fails.

sistent.

c*()*

c*()*

NV block.

every time it is needed.c*()*

the parameter NvMInitBlockCallback).

the parameter NvMInitBlockCallback).

and NVM\_BLOCK\_REDUNDANT.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

<span id="page-46-0"></span>**7.2.2.8 Explicit recovery of a RAM block with ROM default data**

[\[SWS\\_NvM\\_00012\]](#page-96-1) to restore ROM data to its corresponding RAM block.c*()*

<span id="page-47-0"></span>**7.2.2.9 Detection of an incomplete write operation to a NV block**

from delivering old data.c*[\(SRS\\_Mem\\_08547\)](#page-24-1)*

request (and for NvM\_ReadAll).c*()*

sponding Rte\_call\_<p>\_<o> API.

CancelWriteAll, NvM\_ValidateAll).c*()*

error/status information.c*()*

block request.c*()*

affected Administrative block.c*()*

<span id="page-47-1"></span>**7.2.2.10 Termination of a single block request**

<span id="page-47-2"></span>**7.2.2.11 Termination of a multi block request**

of the corresponding Administrative block [\[SWS\\_NvM\\_00000\]](#page-34-3).c*()*

<span id="page-47-3"></span>**[SWS\_NvM\_00174]** dThe detection of an incomplete write operation to a NV block is out of scope of the NvM module. This is handled and detected by the memory hardware abstraction. The NvM module expects to get information from the memory hardware abstraction if a referenced NV block is invalid or inconsistent and cannot be read when requested. SW-Cs may use NvM\_InvalidateNvBlock to prevent lower layers

**[SWS\_NvM\_00175]** dAll asynchronous requests provided by the NvM module (except for NvM\_CancelWriteAll) shall indicate their result in the designated error/status field

**[SWS\_NvM\_00176]** dThe optional configuration parameter NvMSingleBlockCallback configures the notification via callback on the termination of an asynchronous block

Note 1: In communication with application SW-C, the ECUC configuration parameter NvMSingleBlockCallback (ECUC\_NvM\_00506) should be configured to the corre-

**[SWS\_NvM\_00393]** dThe NvM module shall use a separate variable to store the result of an asynchronous multi block request (NvM\_ReadAll, NvM\_WriteAll including NvM\_

**[SWS\_NvM\_00394]** dThe function NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-85-1) shall return the most recent error/status information of an asynchronous multi block request (including NvM\_CancelWriteAll) in conjunction with a reserved block ID value of 0.c*()*

**[SWS\_NvM\_00395]** dThe result of a multi block request shall represent only a common

**[SWS\_NvM\_00396]** dThe multi block requests provided by the NvM module shall indicate their detailed error/status information in the designated error/status field of each

**[SWS\_NvM\_00179]** dThe optional configuration parameter NvMMultiBlockCallback configures the notification via callback on the termination of an asynchronous multi

48 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Note: For more information on NvMMultiBlockCallback, see chapter [10.2.2.](#page-156-1)

Note 2: For more information on NvMSingleBlockCallback, see chapter [10.2.3.](#page-163-0)

<span id="page-48-0"></span>**7.2.2.12 General handling of asynchronous requests/ job processing**

Bytes.c*()*

which are published by the CRC module.c*()*

turn NVM\_REQ\_OK as request result.c*()*

<span id="page-48-1"></span>**7.2.2.13 NVRAM block write protection**

cessing in favor of jobs with immediate priority (crash data).c*()*

**[SWS\_NvM\_00180]** dEvery time when CRC calculation is processed within a request, the NvM module shall calculate the CRC in multiple steps if the referenced NVRAM block length exceeds the number of bytes configured by the parameter NvMCrcNumOf

**[SWS\_NvM\_00351]** dFor CRC calculation, the NvM module shall use initial values

**[SWS\_NvM\_00181]** dMultiple concurrent single block requests shall be queueable.c*()*

<span id="page-48-6"></span>**[SWS\_NvM\_00182]** dThe NvM module shall interrupt asynchronous request/job pro-

**[SWS\_NvM\_00184]** dIf the invocation of an asynchronous function on the NvM module

**[SWS\_NvM\_00185]** dOn successful enqueuing a request, the NvM module shall set the request result of the corresponding NVRAM block to NVM\_REQ\_PENDING.c*()*

**[SWS\_NvM\_00270]** dIf the NvM module has successfully processed a job, it shall re-

The NvM module shall offer different kinds of write protection which shall be configurable. Every kind of write protection is only related to the NV part of NVRAM block,

<span id="page-48-2"></span>**[SWS\_NvM\_00325]** dEnabling/Disabling of the write protection is allowed using NvM\_ SetBlockProtection function when the NvMWriteBlockOnce is FALSE regardless of the

<span id="page-48-4"></span>**[SWS\_NvM\_00577]** dEnabling/Disabling of the write protection is not allowed using Nv M\_SetBlockProtection function when the NvMWriteBlockOnce is TRUE regardless of

<span id="page-48-3"></span>**[SWS\_NvM\_00326]** dFor all NVRAM blocks configured with NvMBlockWriteProt = TRUE, the NvM module shall enable a default write protection.c*[\(SRS\\_Mem\\_08009\)](#page-23-6)*

**[SWS\_NvM\_00578]** dThe NvM module's environment can explicitly disable the write

<span id="page-48-5"></span>**[SWS\_NvM\_00397]** dFor NVRAM blocks configured with NvMWriteBlockOnce == TRUE [ECUC\_NvM\_00072], the NvM module shall only write once to the associated

49 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

leads to a job queue overflow, the function shall return with E\_NOT\_OK.c*()*

i.e. the RAM block data can be modified but not be written to NV memory.

value (True/False) configured for NvMBlockWriteProt.c*[\(SRS\\_Mem\\_08009\)](#page-23-6)*

the value (True/False) configured for NvMBlockWriteProt.c*[\(SRS\\_Mem\\_08009\)](#page-23-6)*

protection using the NvM\_SetBlockProtection function.c*()*

NV memory, i.e in case of a blank NV device.c*[\(SRS\\_Mem\\_08015\)](#page-24-5)*

**[SWS\_NvM\_00398]** dFor NVRAM blocks configured with NvMWriteBlockOnce == TRUE, the NvM module shall not allow disabling the write protection explicitly using

**[SWS\_NvM\_00952]** dFor a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE), NvM shall reject any Write/Erase/Invalidate request made prior to the first

Note: In case of a reset, the write protection flag of a block configured with NVM\_ WRITE\_BLOCK\_ONCE (TRUE), from the NvM Administrative block, is cleared. In order to reactivate the protection, the block has to be read prior to a first Write/Erase/ Invalidate request being processed, in order to set the write proctection only for a block that is valid and consistent. The first read request can be done either as a single block

This chapter shall give summarized information regarding the internal handling of NVRAM Manager status bits. Depending on different API calls, the influence on the status of RAM blocks shall be described in addition to the specification items located

50 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

in chapter [8.3.](#page-81-1) The following figures depict the state transitions of RAM blocks.

the NvM\_SetBlockProtection function.[\[SWS\\_NvM\\_00450\]](#page-84-4)c*()*

<span id="page-49-0"></span>**7.2.2.14 Validation and modification of RAM block data**

read request.c*()*

request or as part of NvM\_ReadAll.

**Figure 7.8: RAM Block States**

Since entering and preserving a state can be done based on multiple conditions and placing them all in the above figure would make it difficult to understand, more detailed explanations are provided in the following subchapters. The INVALID / CHANGED state is not detailed as it can never be reached (as mentioned in the figure above).

After the Initialization the RAM Block is in state INVALID/UNCHANGED until it is updated via NvM\_ReadAll, which causes a transition to state VALID/UNCHANGED. In this state WriteAll is not allowed. This state is left, if the NvM\_SetRamBlockStatus is invoked. If there occurs a CRC error the RAM Block changes to state INVALID again, which than can be left via the implicit or explicit error recovery mechanisms. After error recovery the block is in state VALID/CHANGED as the content of the RAM differs from

51 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the NVRAM content.

<span id="page-51-1"></span>**[SWS\_NvM\_00344]** dIf the API for modifying the RAM block status has been disabled in configuration (via NvMSetRamBlockStatusApi or NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block or the RAM mirror in the NvM module (in case of explicit synchronization) as valid and changed when writing data in the corresponding NV block, i.e. during NvM\_WriteAll, the NvM module shall write each permanent

<span id="page-51-2"></span>**[SWS\_NvM\_00345]** dIf the API for modifying the RAM block status has been disabled in configuration (via NvMSetRamBlockStatusApi or NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block as invalid when reading data from NV block, i.e. during NvM\_ReadAll, the NvM module shall copy each NVRAM block to RAM if

<span id="page-51-3"></span>**[SWS\_NvM\_00696]** dIn case of an unsuccessful block read attempt, it is the responsibility of the application to provide valid data before the next write attempt.c*[\(SRS\\_-](#page-24-6)*

<span id="page-51-0"></span>**[SWS\_NvM\_00472]** dIn case a RAM block is successfully copied to NV memory the RAM block state shall be set to "valid/unmodified" afterwards.c*[\(SRS\\_Mem\\_08541\)](#page-24-3)*

This state implies that the contents of the RAM Block are either identical to the contents of the corresponding NV Block or - if the application has accessed the RAM Block - a potential change was not yet indicated. For a DATASET block these conditions apply to he RAM contents of the instance that was last processed. Also, the last block operation

• the last read or write for a BlockID was successful (no error and no retrieval of

• the application has not indicated a potential change of RAM block since last read

52 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

To enter the VALID / UNCHANGED state, at least of the following has to occur:

RAM block to NV memory.c*[\(SRS\\_Mem\\_08550\)](#page-24-6)*

configured accordingly.c*[\(SRS\\_Mem\\_08550\)](#page-24-6)*

**7.2.2.14.1 The VALID / UNCHANGED state**

was successful and the block was not invalidated by request.

2. NvM\_ReadBlock finished successfully for the block

3. NvM\_WriteBlock finished successfully for the block

1. NvM\_ReadAll() read successfully the block

4. NvM\_WriteAll() wrote successfully the block

The VALID / UNCHANGED state is preserved while:

default data)

or write

AND

*[Mem\\_08550\)](#page-24-6)*

**7.2.2.14.2 The VALID / CHANGED state**

2. NvM\_WriteBlock is called for the block

3. NvM\_WriteAll will also process the block

The VALID / CHANGED state is preserved while:

**7.2.2.14.3 The INVALID / UNCHANGED state**

become VALID / CHANGED.

OR

This state implies that the contents of the RAM Block potentially differ from the contents of the corresponding NV Block. For a DATASET block this condition applies to the RAM contents of the instance that was last processed. Also, the last operation for the block was successsful and the block was not invalidated by request. The block owner can signal a potential RAM contents changed for the block causing the block state to

To enter the VALID / CHANGED state, at least one of the following has to occur:

5. NvM\_RestoreBlockDefaults called for the block finishes successfully

1. NvM\_SetRamBlockStatus called with TRUE for the block

4. NvM\_ReadBlock called for the block gives default data

7. NvM\_ValidateAll processed successfully the block

6. NvM\_ReadAll gives default data when processign the block

• a block owner has indicated a potential change of RAM block

• default data was retrieved (implicitly or explicitly) for the block upon last read

This state implies that the NV Block is invalid. For a DATASET block this means that

To enter the INVALID / UNCHANGED state, at least one of the following has to occur:

3. NvM\_ReadBlock indicates corrupted data (if CRC configured) for the block

53 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the NV Block contents are invalid for the last instance that was processed.

2. NvM\_ReadBlock indicates invalidation by user request for the block

4. NvM\_ReadBlock indicates wrong StaticID (if configured) for the block

1. NvM\_SetRamBlockStatus called with FALSE for the block

5. NvM\_WriteBlock finished non-successfully for the block

7. NvM\_InvalidateNvBlock finished successfully for the block

6. NvM\_WriteAll non-successful write for the block

8. NvM\_EraseNvBlock finished successfully for the block

• the block was detected as corrupted or with wrong StaticID

• the last successful operation on the block was an invalidation

• the last successful operation on the block was an erase

• the block state is unknown at the time (early init, until ReadAll or first operation

<span id="page-53-0"></span>**7.2.2.15 Communication and implicit synchronization between application and**

To minimize locking/unlocking overhead or the use of other synchronization methods, the communication between applications and the NvM module has to follow a strict sequence of steps which is described below. This ensures a reliable communication between applications and the NvM module and avoids data corruption in RAM blocks

This access model assumes that two parties are involved in communication with a RAM

**[SWS\_NvM\_00697]** dIf several applications are using the same RAM block it is not the job of the NvM module to ensure the data integrity of the RAM block. In this case, the applications have to synchronize their accesses to the RAM block and have to guarantee that no unsuitable accesses to the RAM block take place during NVRAM operations (details see below). Especially if several applications are sharing a NVRAM block by using (different) temporary RAM blocks, synchronization between applications becomes more complex and this is not handled by the NvM module, too. In case of using callbacks as notification method, it could happen that e.g. an application gets a

54 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

notification although the request has not been initiated by this application.

All applications have to adhere to the following rules.c*()*

The INVALID / UNCHANGED state is preserved while:

• the current read failed and no default data

requested for a given block)

**NVRAM manager**

and a proper synchronization is guaranteed.

block: The application and the NvM module.

OR

OR

OR

OR

**7.2.2.15.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

request for implicit synchronization between application and NVRAM manager:

which transfers control to the NvM module.

contents of the RAM block may be read.

via a callback function asynchronously.

module

modifications.

the NvM module's side.

via a callback function.

new data for use by the application.

NvM module.

c*[\(SRS\\_Mem\\_00013\)](#page-22-6)*

c*[\(SRS\\_Mem\\_00013\)](#page-22-6)*

<span id="page-54-0"></span>**[SWS\_NvM\_00698]** dApplications have to adhere to the following rules during write

1. The application fills a RAM block with the data that has to be written by the NvM

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock request

3. From now on the application should not modify the RAM block until success or failure of the request is signaled or derived via polling. In the meantime the

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is reusable for

<span id="page-54-1"></span>**[SWS\_NvM\_00699]** dApplications have to adhere to the following rules during read

1. The application provides a RAM block that has to be filled with NVRAM data from

2. The application issues the NvM\_ReadBlock request which transfers control to the

3. From now on the application should not read or write to the RAM block until

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is available with

55 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**7.2.2.15.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

request for implicit synchronization between application and NVRAM manager:

success or failure of the request is signaled or derived via polling.

**7.2.2.15.3 Restore default requests (NvM\_RestoreBlockDefaults and NvM\_Re-**

<span id="page-55-0"></span>**[SWS\_NvM\_00700]** dApplications have to adhere to the following rules during restore default requests for implicit synchronization between application and NVRAM man-

1. The application provides a RAM block, which has to be filled with ROM data from

2. The application issues the NvM\_RestoreBlockDefaults or NvM\_RestorePRAM-

3. From now on the application should not read or write to the RAM block until

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is available with

This request may be triggered only by the BSW Mode Manager at system startup.

and are handled in the specifications of DEM and BSW Mode Manager.

This request fills all configured permanent RAM blocks with necessary data for startup.

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the BSW Mode Manager. The DEM and the BSW Mode Manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module

**[SWS\_NvM\_00701]** dApplications have to adhere to the following rules during multi block read requests for implicit synchronization between application and NVRAM man-

1. The BSW Mode Manager can use polling to get the status of the request or can

2. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable the RTE

56 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

BlockDefaults request which transfers control to the NvM module.

success or failure of the request is signaled or derived via polling.

**storePRAMBlockDefaults)**

the ROM data for use by the application.

**7.2.2.15.4 Multi block read requests (NvM\_ReadAll)**

The BSW Mode Manager issues the NvM\_ReadAll.

be informed via a callback function.

to start each SW-C individually.

the NvM modules side.

via a callback function.

c*[\(SRS\\_Mem\\_08548\)](#page-24-7)*

ager:

ager:

c*()*

**7.2.2.15.5 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the BSW Mode Manager.

ager:

c*()*

Mode Manager.c*()*

block (ref. to ch. [7.1.3.4\)](#page-31-0).

until the pending job has finished.c*()*

trol to the NvM module.

be informed via a callback function.

**7.2.2.15.6 Cancel Operation (NvM\_CancelWriteAll)**

**7.2.2.15.7 Modification of administrative blocks**

This request should only be triggered by the BSW Mode Manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the BSW Mode Manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

**[SWS\_NvM\_00702]** dApplications have to adhere to the following rules during multi block write requests for implicit synchronization between application and NVRAM man-

1. The BSW Mode Manager issues the NvM\_WriteAll request which transfers con-

2. The BSW Mode Manager can use polling to get the status of the request or can

This request cancels a pending NvM\_WriteAll request. This is an asynchronous re-

**[SWS\_NvM\_00703]** dNvM\_CancelWriteAll request shall only be used by the BSW

For administrative purposes an administrative block is part of each configured NVRAM

**[SWS\_NvM\_00704]** dIf there is a pending single-block operation for a NVRAM block, the application is not allowed to call any operation that modifies the administrative block, like NvM\_SetDataIndex, NvM\_SetBlockProtection, NvM\_SetRamBlockStatus,

This subchapter is supposed to provide a short summary of normal and extended runtime preparation of NVRAM blocks. The detailed behavior regarding the handling

57 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-56-0"></span>**7.2.2.16 Normal and extended runtime preparation of NVRAM blocks**

of NVRAM blocks during start-up is specified in chapter [8.3.3.1.](#page-107-1)

quest and can be called to terminate a pending NvM\_WriteAll request.

Depending on the two configuration parameters NvMDynamicConfiguration and Nv MResistantToChangedSw the NVRAM Manager shall behave in different ways during

If NvMDynamicConfiguration is set to FALSE, the NVRAM Manager shall ignore the stored configuration ID (see SWS\_NvM\_00034) and continue with the normal runtime preparation of NVRAM blocks. In this case the RAM block shall be checked for its validity. If the RAM block content is detected to be invalid the NV block shall be checked for its validity. A NV block which is detected to be valid shall be copied to its assigned

If NvMDynamicConfiguration is set to TRUE and a configuration ID mismatch is detected, the extended runtime preparation shall be performed for those NVRAM blocks which are configured with NvMResistantToChangedSw(FALSE). In this case default data shall be loaded independent of the validity of an assigned RAM or NV block.

<span id="page-57-0"></span>**7.2.2.17 Communication and explicit synchronization between application and**

In contrast to the implicit synchronization between the application and the NvM module (see section [7.2.2.15\)](#page-53-0) an optional (i.e. configurable) explicit synchronization mechanism is available. It is realized by a RAM mirror in the NvM module. The data is transferred by the application in both directions via callback routines, called by the Nv

The advantage is that applications can control their data in a better way. They are responsible for copying consistent data to and from the NvM module's RAM mirror, so they know the point in time. The RAM block is never in an inconsistent state due to

The drawbacks are the additional RAM which needs to have the same size as the largest NVRAM block that uses this mechanism and the necessity of an additional

This mechanism especially enables the sharing of NVRAM blocks by different applications, if there is a module that synchronizes these applications and is the owner of the

**[SWS\_NvM\_00511]** dFor every NVRAM block there shall be the possibility to configure the usage of an explicit synchronization mechanism by the parameter NvMBlockUse

**[SWS\_NvM\_00512]** dThe NvM module shall not allocate a RAM mirror if no block is

**[SWS\_NvM\_00513]** dThe NvM module shall allocate only one RAM mirror if at least one block is configured to use the explicit synchronization mechanism. This RAM mirror

58 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

RAM block. If an invalid NV Block is detected default data shall be loaded.

start-up, i.e. while processing the request NvM\_ReadAll().

**NVRAM manager**

Here is a short analysis of this mechanism:

copy between two RAM locations for every operation.

NVRAM block from the NvM module's perspective.

configured to use the explicit synchronization mechanism.c*()*

M module.

concurrent accesses.

SyncMechanism.c*()*

should not exceed the size of the longest NVRAM block configured to use the explicit

**[SWS\_NvM\_00514]** dThe NvM module shall use the internal mirror as buffer for all operations that read and write the RAM block of those NVRAM blocks with NvMBlock UseSyncMechanism == TRUE. The buffer should not be used for the other NVRAM

**[SWS\_NvM\_00515]** dThe NvM module shall call the routine NvMWriteRamBlockToNv Callback in order to copy the data from the RAM block to the mirror for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This routine shall not be used for

**[SWS\_NvM\_00516]** dThe NvM module shall call the routine NvMReadRamBlockFrom NvCallback in order to copy the data from the mirror to the RAM block for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This routine shall not be used for

**[SWS\_NvM\_00517]** dDuring a single block request if the routines NvMReadRamBlock FromNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the single block read job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00839]** dIn the case the NvMReadRamBlockFromNvCallback routine returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the Nv

**[SWS\_NvM\_00579]** dDuring a single block request if the routines NvMWriteRamBlock ToNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call Nv MRepeatMirrorOperations times. Thereafter the single block write job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00840]** dIn the case the NvMWriteRamBlockToNvCallback routine returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the NvM\_

**[SWS\_NvM\_00837]** dDuring a multi block request (NvM\_WriteAll) if the routines Nv MWriteRamBlockToNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK and

**[SWS\_NvM\_00838]** dDuring a multi block request (NvM\_ReadAll) if the routines Nv MReadRamBlockFromNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NOT\_OK and

59 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

synchronization mechanism.c*()*

the other NVRAM blocks.c*()*

the other NVRAM blocks.c*()*

FAILED to the DEM.c*()*

M\_MainFunction.c*()*

FAILED to the DEM.c*()*

shall report NVM\_E\_REQ\_FAILED to the DEM.c*()*

shall report NVM\_E\_REQ\_FAILED to the DEM.c*()*

MainFunction.c*()*

blocks.c*()*

<span id="page-59-0"></span>**[SWS\_NvM\_00904]** dIf a block has explicit synchronization configured for it then it shall

The following two sections clarify the differences when using the explicit synchroniza-

**[SWS\_NvM\_00705]** dApplications have to adhere to the following rules during write

1. The application fills a RAM block with the data that has to be written by the NvM

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock request.

3. The application might modify the RAM block until the routine NvMWriteRamBlock

4. If the routine NvMWriteRamBlockToNvCallback is called by the NvM module, then the application has to provide a consistent copy of the RAM block to the destina-

The application can use the return value E\_NOT\_OK in order to signal that data was not consistent. The NvM module will accept this NvMRepeatMirrorOperations times and then postpones the request and continues with its next request.

7. An application can use polling to get the status of the request or can be informed

Note: The application may combine several write requests to different positions in one RAM block, if NvM\_WriteBlock or NvM\_WritePRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback routine

**[SWS\_NvM\_00706]** dApplications have to adhere to the following rules during read

1. The application provides a RAM block that has to be filled with NVRAM data from

2. The application issues the NvM\_ReadBlock or NvM\_ReadPRAMBlock request.

60 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-59-1"></span>**7.2.2.17.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

request for explicit synchronization between application and NVRAM manager:

not have a permanent RAM image configured.c*[\(SRS\\_Mem\\_08534\)](#page-24-8)*

tion mechanism, compare to [7.2.2.17.1](#page-59-1) and [7.2.2.17.2.](#page-59-2)

ToNvCallback is called by the NvM module.

5. Continuation only if data was copied to the NvM module:

6. From now on the application can read and write the RAM block again.

<span id="page-59-2"></span>**7.2.2.17.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

request for explicit synchronization between application and NVRAM manager:

tion requested by the NvM module.

via a callback routine asynchronously.

NvMWriteRamBlockToNvCallback was not called.c*()*

the NvM module's side.

module.

3. The application might modify the RAM block until the routine NvMReadRamBlock

4. If the routine NvMReadRamBlockFromNvCallback is called by the NvM module, then the application copy the data from the destination given by the NvM module to the RAM block.The application can use the return value E\_NOT\_OK in order to signal that data was not copied. The NvM module will accept this NvMRepeat MirrorOperations times and then postpones the request and continues with its

7. The application can use polling to get the status of the request or can be informed

Note: The application may combine several read requests to different positions in one NV block, if NvM\_ReadBlock or NvM\_ReadPRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback routine

Note: NvM\_RestoreBlockDefaults and NvM\_RestorePRAMBlockDefaults works simi-

This request may be triggered only by the BSW Mode Manager at system startup. This request fills all configured permanent RAM blocks with necessary data for startup.

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the BSW Mode Manager. The DEM and the BSW Mode Manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module

2. The BSW Mode Manager can use polling to get the status of the request or can

3. During NvM\_ReadAll job, if a synchronization callback (NvM\_ReadRamBlock FromNvm) is configured for a block it will be called by the NvM module. In this callback the application shall copy the data from the destination given by the Nv M module to the RAM block.The application can use the return value E\_NOT\_OK in order to signal that data was not copied. The NvM module will accept this Nv MRepeatMirrorOperations times and then report the read operation as failed.

61 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

and are handled in the specifications of DEM and BSW Mode Manager.

1. The BSW Mode Manager issues the NvM\_ReadAll.

be informed via a callback function.

FromNvCallback is called by the NvM module.

NvMReadRamBlockFromNvCallback was not called.

**7.2.2.17.3 Multi block read requests (NvM\_ReadAll)**

5. Continuation only if data was copied from the NvM module:

6. Now the application finds the NV block values in the RAM block.

next request.

via a callback routine.

larly to NvM\_ReadBlock.c*()*

Normal operation:

4. Now the application finds the NV block values in the RAM block if the read oper-

5. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable the RTE

6. After processing of the last block and calling its single block callback (if config-

This request should only be triggered by the BSW Mode Manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the BSW Mode Manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

1. The BSW Mode Manager issues the NvM\_WriteAll request which transfers con-

2. During NvM\_WriteAll job, if a synchronization callback (NvM\_WriteRamBlockTo NvM) is configured for a block it will be called by the NvM module. In this callback the application has to provide a consistent copy of the RAM block to the

The application can use the return value E\_NOT\_OK in order to signal that data was not consistent. The NvM module will accept this NvMRepeatMirrorOpera-

4. The BSW Mode Manager can use polling to get the status of the request or can

Note: NVRAM Manager stores the NV Block Header including the Static Block ID in the NV Block each time the block is written to NV memory. When a block is read, its Static Block ID is compared to the requested block ID. This permits to detect hardware

<span id="page-61-1"></span>**[SWS\_NvM\_00523]** dThe NVRAM Manager shall store the Static Block ID field of the

62 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Block Header each time the block is written to NV memory.c*[\(SRS\\_Mem\\_08555\)](#page-25-0)*

ured), the multi block callback (if configured) will be invoked.

**7.2.2.17.4 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the BSW Mode Manager.

destination requested by the NvM module.

be informed via a callback function.

failures which cause a wrong block to be read.

<span id="page-61-0"></span>**7.2.2.18 Static Block ID Check**

tions times and then report the write operation as failed.

3. Now the application can read and write the RAM block again.

ation was successful.

Normal operation:

trol to the NvM module.

to start each SW-C individually.

<span id="page-62-6"></span>**[SWS\_NvM\_00524]** dThe NVRAM Manager shall check the Block Header each time

**[SWS\_NvM\_00525]** dIf the Static Block ID check fails then the failure NVM\_E\_

**[SWS\_NvM\_00580]** dIf the Static Block ID check fails then the read error recovery is initiated. Hint: A check shall be made during configuration to ensure that all Static

<span id="page-62-3"></span>**[SWS\_NvM\_00526]** dIf the NVRAM manager detects a failure during a read operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before continuing to

<span id="page-62-5"></span>**[SWS\_NvM\_00581]** dIf the NVRAM manager detects a failure during a read operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before continuing to

<span id="page-62-2"></span>**[SWS\_NvM\_00582]** dIf the NVRAM manager detects a failure during a read operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before con-

**[SWS\_NvM\_00583]** dIf the NVRAM manager detects a failure during a read operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before con-

When a RAM Block is written to NV memory the NV block shall be immediately read back and compared with the original content in RAM Block if the behaviour is enabled

<span id="page-62-4"></span>**[SWS\_NvM\_00527]** dComparison between original content in RAM Block and the block read back shall be performed in steps so that the number of bytes read and compared is not greater than as specified by the configuration parameter NVM\_WRITE\_

<span id="page-62-7"></span>**[SWS\_NvM\_00528]** dIf the original content in RAM Block is not the same as read back then the production code error NVM\_E\_VERIFY\_FAILED shall be reported to DEM.c

63 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

VERIFICATION\_DATA\_SIZE.c*[\(SRS\\_Mem\\_08554,](#page-25-1) [SRS\\_Mem\\_08556\)](#page-25-2)*

the block is read from NV memory.c*[\(SRS\\_Mem\\_08555\)](#page-25-0)*

WRONG\_BLOCK\_ID is reported to DEM.c*()*

read the redundant NV Block.c*[\(SRS\\_Mem\\_08554\)](#page-25-1)*

tinuing to read the redundant NV Block.c*[\(SRS\\_Mem\\_00129\)](#page-23-4)*

read the ROM Block.c*[\(SRS\\_Mem\\_08554\)](#page-25-1)*

tinuing to read the ROM Block.c*()*

by NVM\_WRITE\_VERIFICATION.

<span id="page-62-1"></span>**7.2.2.20 Write Verification**

*[\(SRS\\_Mem\\_08556\)](#page-25-2)*

Block IDs are unique.c*()*

<span id="page-62-0"></span>**7.2.2.19 Read Retry**

<span id="page-63-5"></span>**[SWS\_NvM\_00529]** dIf the original content in RAM Block is not the same as read back then write retries shall be performed as specified in this document.c*[\(SRS\\_Mem\\_-](#page-25-1)*

**[SWS\_NvM\_00530]** dIf the read back operation fails then no read retries shall be per-

<span id="page-63-2"></span>**[SWS\_NvM\_00897]** dIf the original content in RAM Block is not the same as read back, for the initial write attempt as well as for all the configured retries, then NvM shall set as request result NVM\_REQ\_NOT\_OK.c*[\(SRS\\_Mem\\_00017,](#page-22-1) [SRS\\_Mem\\_08554,](#page-25-1)*

In order to avoid unnecessary write operations in NV memory, if the NV data of a specific RAM Block was not updated during runtime, the NvM module offers a CRC

<span id="page-63-3"></span>**[SWS\_NvM\_00849]** dThe NvM module shall provide an option to skip writing of unchanged data by implementing a CRC based compare mechanism.c*[\(SRS\\_Mem\\_-](#page-23-7)*

Note: In general, there is a risk that some changed content of an RAM Block leads to the same CRC as the initial content so that an update might be lost if this option is used. Therefore this option should be used only for blocks where this risk can be

<span id="page-63-4"></span>**[SWS\_NvM\_00850]** dFor every NVRAM Block there shall be the possibility to configure the usage of the CRC based compare mechanism by the parameter NvMBlockUse CRCCompMechanism if the parameter NvMBlockUseCrc is set to true.c*[\(SRS\\_Mem\\_-](#page-23-7)*

**[SWS\_NvM\_00745]** dThe NvM shall use the BswM API BswM\_NvM\_CurrentJob Mode() when it needs to inform the BswM about a multiblock request state change.c*()*

**[SWS\_NvM\_00950]** dIf NvMBswMMultiBlockJobStatusInformation is true, the NvM

**[SWS\_NvM\_00746]** dThe NvM shall use the BswM API BswM\_NvM\_CurrentBlock Mode() when it needs to inform the BswM about a single block request acceptance

**[SWS\_NvM\_00888]** dIf NvMBswMMultiBlockJobStatusInformation is true, when NvM accepts a multiblock operation the NvM shall inform the BswM about the accepted

64 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

based compare mechanism which can be applied while processing a write job.

*[SWS\\_NvM\\_08541,](#page-25-3) [SRS\\_Mem\\_00030,](#page-23-3) [SRS\\_Mem\\_08556\)](#page-25-2)*

<span id="page-63-0"></span>**7.2.2.21 Comparing NV data in NvM**

<span id="page-63-1"></span>**7.2.2.22 NvM and BswM interaction**

(as being pending) and result.c*()*

shall not call the configured multiblock callback.c*()*

*[08554,](#page-25-1) [SRS\\_Mem\\_08556\)](#page-25-2)*

formed.c*()*

*[00136\)](#page-23-7)*

tolerated.

*[00136\)](#page-23-7)*

multiblock operation as being pending, by calling the BswM\_NvM\_CurrentJobMode

**[SWS\_NvM\_00889]** dIf NvMBswMMultiBlockJobStatusInformation is true, when a multiblock operation finishes or is canceled the NvM shall inform the BswM about the result of the multiblock operation, by calling the BswM\_NvM\_CurrentJobMode with the related multiblock request type and, as mode, the outcome of the multiblock operation.c

**[SWS\_NvM\_00890]** dIf NvMBswMBlockStatusInformation is true, when NvM accepts a single block operation the NvM shall inform the BswM about the accepted single block operation as being pending, by calling the BswM\_NvM\_CurrentBlockMode with

**[SWS\_NvM\_00891]** dIf NvMBswMBlockStatusInformation is true, when a single block operation finishes or is canceled the NvM shall inform the BswM about the result of the single block operation, by calling the BswM\_NvM\_CurrentBlockMode with the related

**[SWS\_NvM\_00892]** dIf NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock operation, Nv M shall inform the BswM when it starts to process the block, as being pending, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and, as mode, NVM\_

**[SWS\_NvM\_00949]** dIf NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock operation, Nv M shall inform the BswM about the result of the processing of the block when the block is finished processing, by calling the BswM\_NvM\_CurrentBlockMode with the related

The NvM\_SetBlockLockStatus API service shall only be usable by BSW Components, it is not published as Service in the SWC-Description. Thus it will not be accessible via

**[SWS\_NvM\_00751]** dIf the function NvM\_SetBlockLockStatus was called with the parameter BlockLocked as TRUE, the NvM shall guarantee that the NV contents associated to the NVRAM block identified by BlockId, will not be modified by any request. The Block shall be skipped during NvM\_WriteAll, other requests, that are NvM\_Write Block, NvM\_WritePRAMBlock, NvM\_InvalidateNvBlock, NvM\_EraseNvBlock, shall be

**[SWS\_NvM\_00752]** dIf the function NvM\_SetBlockLockStatus was called with the parameter BlockLocked as TRUE, the NvM shall guarantee that at next start-up, during processing of NvM\_ReadBlock or NvM\_ReadPRAMBlock, this NVRAM block shall be

65 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the related Block ID and, as mode, NVM\_REQ\_PENDING.c*()*

Block ID and, as mode, the outcome of the singleblock operation.c*()*

Block ID and, as mode, the outcome of the singleblock operation.c*()*

<span id="page-64-0"></span>**7.2.2.23 NvM behaviour in case of Block locked**

with the related multiblock request type and, as mode, NVM\_REQ\_PENDING.c*()*

*()*

REQ\_PENDING.c*()*

RTE.

rejected.c*()*

loaded from NV memory.c*()*

**[SWS\_NvM\_00753]** dIf the function NvM\_SetBlockLockStatus was called with the parameter BlockLocked as FALSE, the NvM shall guarantee normal processing of this

**[SWS\_NvM\_00754]** dThe BlockLocked setting made using the function NvM\_SetBlock LockStatus shall not be changeable by NvM\_SetRamBlockStatus, nor by NvM\_Set

Save new Data for an NVRAM block via diagnostic services into NV memory. These data shall be made available to the SW-C(s) with next ECU start-up, i.e. they shall neither be overwritten by a request originating from an SW-C, nor be overwritten with

1. DCM requests NvM\_SetBlockLockStatus(<BlockId>, FALSE), in order to reenable writing to this block. (It might be locked by executing this procedure be-

4. On success (NVM\_REQ\_OK), the DCM issues NvM\_SetBlockLockStatus(<Block

The block data is compressed before it is written to NV memory. The type of compres-

The use-case is for larger data blocks with changes of only smaller junks (like drivecycle logging). The goal is that not the whole block needs to be written to NV memory

The block split would divide the block in multiple sub-blocks and only the changed subblocks would be written. Alternatively, only the changed delta could be written. Anyway,

66 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

The drawback is always a higher runtime for writing or reading the data.

3. DCM polls for completion of write request (using NvM\_GetErrorStatus())

permanent RAM block's data during shut-down (NvM\_WriteAll).

2. DCM requests NvM\_WriteBlock(<blockId>, <DataBuffer>)

sion (block split, compression, delta) is vendor-specific.

any data compression algorithm could be used.

NVRAM block as specified by AUTOSAR.c*()*

BlockProtection.c*()*

**7.2.2.23.1 Use Case**

**7.2.2.23.2 Usage (by DCM):**

fore).

Id>, TRUE).

<span id="page-65-0"></span>**7.2.2.24 Block Compression**

to reduce the overall write-cycles.

**Figure 7.9: NvM block compression**

**[SWS\_NvM\_00966]** dDRAFT In case the NvMBlockUseCompression is set to true, the

For security purposes NvM supports synchronous encryption and decryption via CSM

> Write data: NvM encrypts the plain user data and then forwards the ciphered data to

> Read data: NvM reads the ciphered data from device, decrypts the data and finally

To check the integrity of the ciphered data a CRC can be configured (as usual). NvM will then calculate the CRC over encrypted data and recalculate and check the CRC

**[SWS\_NvM\_00976]** dIn case NvMBlockCipheringRef is given, the NvM shall before forwarding the write request to MemIf encrypt the plain data using Csm\_Encrypt() with

67 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

The user always works with plain data, the NV RAM stores the ciphered data:

NvM shall compress the stored data in NV memory.c*()*

module using symmetric 16 byte aligned algorithms, e.g. AES128.

before decryption: the CRC always matches the ciphered data.

the CSM job given in NvMCsmEncryptionJobReference.

<span id="page-66-0"></span>**7.2.2.25 Block Ciphering**

provides the plain data to the user.

the device.

The CRC calculation (if configured) shall be done over the encrypted data.c*()*

via NvM\_JobErrorNotification().c*()*

MISSMATCH shall be triggerd.c*()*

via NvM\_JobErrorNotification().c*()*

Length.

triggerd.c*()*

length given in NvMNvBlockNVRAMDataLength.

**[SWS\_NvM\_00977]** dIn case Csm\_Encrypt() returns a CRYPTO\_E\_BUSY, the NvM shall retry to redo the job. After NvMCsmRetryCounter times of retry the NvM shall abort the write job and set the NvM result to NVM\_REQ\_NOT\_OK and signal an error

**[SWS\_NvM\_00978]** dIn case Csm\_Encrypt() returns any other error than CRYPTO\_ E\_BUSY or CRYPTO\_E\_OK, the NvM shall abort the write job and set the NvM result

**[SWS\_NvM\_00979]** dIn case Csm\_Encrypt() returns successfully with CRYPTO\_E\_ OK, the NvM shall continue the write job (e.g. with the CRC calculation) with the new

In case of the returned length in resultLengthPtr is different to the NvMNvBlock NVRAMDataLength the development error NVM\_E\_BLOCK\_CHIPHER\_LENGTH\_

**[SWS\_NvM\_00980]** dIn case NvMBlockCipheringRef is given, the NvM shall before forwarding the read request to application decrypt the stored data using Csm\_Decrypt() with the CSM job given in NvMCsmDecryptionJobReference. The CRC check (if configured) shall be done over the encrypted data. If the CRC does not match, NvM will

**[SWS\_NvM\_00981]** dIn case Csm\_Decrypt() returns a CRYPTO\_E\_BUSY, the NvM shall retry to redo the job. After NvMCsmRetryCounter times of retry the NvM shall abort the read job and set the NvM result to NVM\_REQ\_NOT\_OK and signal an error

**[SWS\_NvM\_00982]** dIn case Csm\_Decrypt() returns any other error than CRYPTO\_ E\_BUSY or CRYPTO\_E\_OK, the NvM shall abort the read job and set the NvM result

**[SWS\_NvM\_00983]** dIn case Csm\_Decrypt() returns successfully with CRYPTO\_E\_ OK, the NvM shall continue the read job with the new length given in NvMNvBlock

In case of the returned length in resultLengthPtr is different to the NvMNvBlockLength the development error NVM\_E\_BLOCK\_CHIPHER\_LENGTH\_MISSMATCH shall be

68 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

not decrypt the data but abort the job with NVM\_REQ\_INTEGRITY\_FAILED.c*()*

to NVM\_REQ\_NOT\_OK and signal an error via NvM\_JobErrorNotification().c*()*

to NVM\_REQ\_NOT\_OK and signal an error via NvM\_JobErrorNotification().c*()*

<span id="page-68-0"></span>**7.3 Error Classification**

API is called for a block without defaults when either the NvM\_RestoreBlockDeafults or NvM\_ RestorePRAMBlockDefaults is called for a valid block ID that has no default data and no NvMInit

BlockCallback configured for the block

already listed or in progress

first read request for that block

initialized yet

locked

configuration.

quest) occurs.c*()*

•

•

API is called when NVRAM manager is not

read/write/control API is called for a block which is

write API is called for a block which RAM block is

write/erase/invalidate API is called for a block with MVM\_WRITE\_BLOCK\_ONCE (TRUE) prior to the

The length resulting from encryption or decription do not match with the given length in the

*Type of error Related error code Error value* API is called with wrong parameter block ID NVM\_E\_PARAM\_BLOCK\_ID 0x0A API is called with wrong parameter block data NVM\_E\_PARAM\_BLOCK\_DATA\_IDX 0x0C API is called with wrong parameter address NVM\_E\_PARAM\_ADDRESS 0x0D API is called with wrong parameter data NVM\_E\_PARAM\_DATA 0x0E API is called with wrong parameter pointer NVM\_E\_PARAM\_POINTER 0x0F

Service is not possible with this block configuration NVM\_E\_BLOCK\_CONFIG 0x18

MISSMATCH

c*[\(SRS\\_BSW\\_00385,](#page-21-0) [SRS\\_BSW\\_00386,](#page-21-1) [SRS\\_BSW\\_00406,](#page-21-2) [SRS\\_BSW\\_00337,](#page-20-0) [SRS\\_BSW\\_00327,](#page-19-0) [SRS\\_BSW\\_00331\)](#page-19-1)* (SRS\_BSW\_00385, SRS\_BSW\_00386,

**[SWS\_NvM\_00961]** dThe development error NVM\_E\_WRITE\_PROTECTED (0x1B) shall be detectable by the NvM module when a write attempt to a NVRAM block with write protection (which write protection can be either configured or set by explicit re-

<span id="page-68-2"></span>**[SWS\_NvM\_00027]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_UNINIT when NVM is not yet initialized.c*[\(SRS\\_BSW\\_00323,](#page-19-2) [SRS\\_BSW\\_00385,](#page-21-0) [SRS\\_BSW\\_00386,](#page-21-1) [SRS\\_-](#page-21-2)*

**[SWS\_NvM\_00598]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_BLOCK\_PENDING

69 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

when NVRAM block identifier is already queued or currently in progress.c*()*

SRS\_BSW\_00406, SRS\_BSW\_00337, SRS\_BSW\_00327)

*[BSW\\_00406,](#page-21-2) [SRS\\_BSW\\_00327,](#page-19-0) [SRS\\_BSW\\_00331\)](#page-19-1)*

NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS 0x11

NVM\_E\_UNINIT 0x14

NVM\_E\_BLOCK\_PENDING 0x15

NVM\_E\_BLOCK\_LOCKED 0x19

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN 0x1A

NVM\_E\_BLOCK\_CHIPHER\_LENGTH\_

<span id="page-68-1"></span>**7.3.1 Development Errors**

<span id="page-68-3"></span>**[SWS\_NvM\_91004]** d

AUTOSAR CP R22-11

0x1B

**[SWS\_NvM\_00599]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ DATA\_IDX when DataIndex parameter exceeds the total number of configured datasets

**[SWS\_NvM\_00601]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00602]** dIf development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00604]** dIf development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00605]** dIf development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_DATA when

**[SWS\_NvM\_00606]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00607]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00608]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_CON-

**[SWS\_NvM\_00609]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_PARAM\_

**[SWS\_NvM\_00759]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_

**[SWS\_NvM\_00610]** dIf development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00611]** dIf development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00612]** dIf development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_PARAM\_DATA when

70 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

a NULL pointer is passed via the parameter RequestResultPtr.c*()*

ING when NVRAM block identifier is already queued or currently in progress.c*()*

FIG when the NVRAM block is configured with NvMWriteBlockOnce = TRUE.c*()*

(Check: [\[SWS\\_NvM\\_00444\]](#page-36-2), [\[SWS\\_NvM\\_00445\]](#page-36-3)).c*()*

when the passed BlockID is out of range.c*()*

when the passed BlockID is out of range.c*()*

a NULL pointer is passed via the parameter DataIndexPtr.c*()*

BLOCK\_ID when the passed BlockID is out of range.c*()*

LOCKED when the block is locked.c*()*

when the passed BlockID is out of range.c*()*

is not yet initialized.c*()*

not yet initialized.c*()*

NVM is not yet initialized.c*()*

**[SWS\_NvM\_00613]** dIf development error detection is enabled for NvM module, the function NvM\_GetVersionInfo shall report the DET error NVM\_E\_PARAM\_POINTER

**[SWS\_NvM\_00614]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00615]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when

**[SWS\_NvM\_00616]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and

**[SWS\_NvM\_00618]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00823]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00824]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_BLOCK\_PEND-

<span id="page-70-0"></span>**[SWS\_NvM\_00825]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_PARAM\_AD-DRESS when no permanent RAM block and no explicit synchronization are configured,

**[SWS\_NvM\_00826]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_

**[SWS\_NvM\_00619]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_UNINIT when NVM not

**[SWS\_NvM\_00620]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when

<span id="page-70-1"></span>**[SWS\_NvM\_00622]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a NULL pointer is passed via the parameter NvM\_SrcPtr.c*[\(SRS\\_Mem\\_00017,](#page-22-1) [SRS\\_-](#page-24-3)*

71 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

ING when NVRAM block identifier is already queued or currently in progress.c*()*

for the received block ID.c*[\(SRS\\_Mem\\_00016,](#page-22-0) [SRS\\_Mem\\_00038\)](#page-23-8)*

NVRAM block identifier is already queued or currently in progress.c*()*

when a NULL pointer is passed via the parameter versioninfo.c*()*

NVRAM block identifier is already queued or currently in progress.c*()*

a NULL pointer is passed via the parameter NvM\_DstPtr.c*()*

when the passed BlockID is out of range.c*()*

ID when the passed BlockID is out of range.c*()*

yet initialized.c*()*

is not yet initialized.c*()*

yet initialized.c*()*

*[Mem\\_08541\)](#page-24-3)*

**[SWS\_NvM\_00624]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

<span id="page-71-3"></span>**[SWS\_NvM\_00748]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when

**[SWS\_NvM\_00827]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00828]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_BLOCK\_PEND-

<span id="page-71-1"></span>**[SWS\_NvM\_00893]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_PARAM\_AD-DRESS when no permanent RAM block and no explicit synchronization are config-

**[SWS\_NvM\_00829]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_

**[SWS\_NvM\_00830]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED

**[SWS\_NvM\_00625]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00626]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_BLOCK\_ PENDING when NVRAM block identifier is already queued or currently in progress.c*()*

<span id="page-71-2"></span>**[SWS\_NvM\_00894]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_ PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization

<span id="page-71-0"></span>**[SWS\_NvM\_00629]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_PARAM\_AD-DRESS when no permanent RAM block and no explicit synchronization are configured and a NULL pointer is passed via the parameter NvM\_DstPtr.c*[\(SRS\\_Mem\\_00016,](#page-22-0)*

**[SWS\_NvM\_00630]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_PARAM\_

72 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the block is locked.c*[\(SRS\\_Mem\\_08541,](#page-24-3) [SRS\\_Mem\\_00127,](#page-23-9) [SRS\\_Mem\\_00038\)](#page-23-8)*

ING when NVRAM block identifier is already queued or currently in progress.c*()*

when the passed BlockID is out of range.c*()*

ured.c*[\(SRS\\_Mem\\_00018,](#page-22-2) [SRS\\_Mem\\_08548\)](#page-24-7)*

ID when the passed BlockID is out of range.c*()*

are configured.c*[\(SRS\\_Mem\\_00018,](#page-22-2) [SRS\\_Mem\\_08548\)](#page-24-7)*

BLOCK\_ID when the passed BlockID is out of range.c*()*

when the block is locked.c*()*

NVM is not yet initialized.c*()*

*[SRS\\_Mem\\_08548\)](#page-24-7)*

not yet initialized.c*()*

**[SWS\_NvM\_00831]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_UNINIT

**[SWS\_NvM\_00832]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_ BLOCK\_PENDING when NVRAM block identifier is already queued or currently in

**[SWS\_NvM\_00834]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_

**[SWS\_NvM\_00631]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_UNINIT when the

**[SWS\_NvM\_00632]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_PENDING

**[SWS\_NvM\_00635]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00636]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_CONFIG

**[SWS\_NvM\_00757]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED

**[SWS\_NvM\_00637]** dIf development error detection is enabled for NvM module, the function NvM\_CancelWriteAll shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00638]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00639]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00642]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_

**[SWS\_NvM\_00756]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED

73 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

ING when NVRAM block identifier is already queued or currently in progress.c*()*

when the NVRAM block identifier is already queued or currently in progress.c*()*

PARAM\_BLOCK\_ID when the passed BlockID is out of range.c*()*

when NVM is not yet initialized.c*()*

NVM is not yet initialized.c*()*

when the block is locked.c*()*

NVM is not yet initialized.c*()*

when the block is locked.c*()*

is not yet initialized.c*()*

when the passed BlockID is out of range.c*()*

ID when the passed BlockID is out of range.c*()*

when the NVRAM block has not immediate priority.c*()*

progress.c*()*

**[SWS\_NvM\_00643]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00644]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00645]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_PARAM\_

**[SWS\_NvM\_00758]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_BLOCK\_

**[SWS\_NvM\_00646]** dIf development error detection is enabled for NvM module, the function NvM\_ReadAll shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00647]** dIf development error detection is enabled for NvM module, the function NvM\_WriteAll shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00648]** dIf development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_UNINIT when NVM is

**[SWS\_NvM\_00649]** dIf development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00728]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockLockStatus shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00729]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockLockStatus shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00730]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockLockStatus shall report the DET error NVM\_E\_BLOCK\_CON-

**[SWS\_NvM\_00731]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockLockStatus shall report the DET error NVM\_E\_PARAM\_

<span id="page-73-0"></span>**[SWS\_NvM\_00863]** dIf development error detection is enabled for NvM module, the function NvM\_ValidateAll shall report the DET error NVM\_E\_UNINIT when NVM is not

74 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

ING when NVRAM block identifier is already queued or currently in progress.c*()*

FIG when the NVRAM block is configured with NvMWriteBlockOnce = TRUE.c*()*

ING when NVRAM block identifier is already queued or currently in progress.c*()*

BLOCK\_ID when the passed BlockID is out of range.c*()*

LOCKED when the block is locked.c*()*

when the passed BlockID is out of range.c*()*

BLOCK\_ID when the passed BlockID is out of range.c*()*

NVM not yet initialized.c*()*

yet initialized.c*()*

yet initialized.c*()*

not yet initialized.c*()*

NVM is not yet initialized.c*()*

yet initialized.c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

**[SWS\_NvM\_00954]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_WRITE\_ONCE\_STA-TUS\_UNKNOWN when a write request is made for a block configured with NVM\_ WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to this.c*()*

**[SWS\_NvM\_00955]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_WRITE\_ONCE\_ STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_ WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to this.c*()*

**[SWS\_NvM\_00956]** dIf development error detection is enabled for NvM module, the job of the function NvM\_WriteAll shall report the DET error NVM\_E\_WRITE\_ONCE\_ STATUS\_UNKNOWN when the processing of a block configured with NVM\_WRITE\_

**[SWS\_NvM\_00957]** dIf development error detection is enabled for NvM module, the job of the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_WRITE\_ ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to

**[SWS\_NvM\_00958]** dIf development error detection is enabled for NvM module, the job of the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_WRITE\_ ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to

**[SWS\_NvM\_00962]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_WRITE\_PROTECTED

**[SWS\_NvM\_00963]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_WRITE\_PRO-

**[SWS\_NvM\_00964]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_WRITE\_PRO-

**[SWS\_NvM\_00965]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_WRITE\_PRO-

75 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

BLOCK\_ONCE (TRUE) for which no read request was made prior to this.c*()*

this.c*()*

this.c*()*

when the block is write protected.c*()*

TECTED when the block is write protected.c*()*

TECTED when the block is write protected.c*()*

TECTED when the block is write protected.c*()*

<span id="page-75-0"></span>**7.3.2 Runtime Errors**

**[SWS\_NvM\_00947]** d

immediate.

c*()*

NvM queue is full so the request cannot be queued, be the request either standard or

queue is full.c*[\(SRS\\_Mem\\_00038\)](#page-23-8)*

<span id="page-75-1"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-75-2"></span>**7.3.4 Production Errors**

**[SWS\_NvM\_00835]** d

Detection Criteria:

c*()*

<span id="page-75-3"></span>**7.3.4.1 NVM\_E\_HARDWARE**

Error Name: NVM\_E\_HARDWARE

Monitor Frequency continous

Short Description: Reading from or writing to non volatile memory failed

Long Description: If read job (multi job or single job read) fails either because the MemIf reports

Secondary Parameters: The condition under which the FAIL and/or PASS detection is active:

Time Required: Not applicabale. (there is no timeout monitoring in the NvM)

report if the condition of the block changed.

76 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Type of error Related error code Error value*

<span id="page-75-4"></span>**[SWS\_NvM\_00948]** dThe run-time error NVM\_E\_QUEUE\_FULL shall be reported to Det, by the NvM module, each time a request cannot be queued because the related

NVM\_E\_QUEUE\_FULL 0xA0

MEMIF\_JOB\_FAILED, MEMIF\_BLOCK\_INCONSISTENT or a CRC mismatch occurs or if a write/invalidate/erase job fails because the MemIf reports MEMIF\_

Fail MemIf reports MEMIF\_JOB\_FAILED,

Pass Read / write / invalidate / erase is

Every time a read / write / invalidate / erase is requested for the block NvM shall

successfull.

mismatch occurs)

MEMIF\_BLOCK\_INCONSISTENT or a CRC mismatch occurs during read / write / invalidate / erase operation.

(MemIf does not report MEMIF\_JOB\_

FAILED , MEMIF\_BLOCK\_ INCONSISTENT and no CRC

JOB\_FAILED, NvM shall report NVM\_E\_HARDWARE to the DEM.

<span id="page-76-0"></span>**7.3.5 Extended Production Errors**

the build version mode is in production mode.c*()*

The processing of the read service

The Static Block ID check during read

There is a loss of redundancy for a

mode is in production mode.c*()*

mode is in production mode.c*()*

build version mode is in production mode.c*()*

detects an inconsistency

block of redundant type

failed

Type or error Related error code Value [hex]

The processing of the service fails NVM\_E\_REQ\_FAILED Assigned by DEM

The write verification failed NVM\_E\_VERIFY\_FAILED Assigned by DEM

NVM\_E\_INTEGRITY\_FAILED Assigned by DEM

NVM\_E\_WRONG\_BLOCK\_ID Assigned by DEM

NVM\_E\_LOSS\_OF\_REDUNDANCY Assigned by DEM

**[SWS\_NvM\_00591]** dThe extended production error NVM\_E\_INTEGRITY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when API request integrity failed, depending on whether

**[SWS\_NvM\_00592]** dThe extended production error NVM\_E\_REQ\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when API request failed, depending on whether the build version

<span id="page-76-1"></span>**[SWS\_NvM\_00593]** dThe extended production error NVM\_E\_WRONG\_BLOCK\_ID (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when Static Block ID check failed, depending on whether

**[SWS\_NvM\_00594]** dThe extended production error NVM\_E\_VERIFY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when write Verification failed, depending on whether the build version

**[SWS\_NvM\_00595]** dThe extended production error NVM\_E\_LOSS\_OF\_REDUN-DANCY (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when loss of redundancy, depending on whether the

**[SWS\_NvM\_00871]** dEach time a request is made to the NvM, the job of that request, if encountering an error situation, shall report the corresponding production error.c*()*

77 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

the build version mode is in production mode.c*[\(SRS\\_Mem\\_08555\)](#page-25-0)*

<span id="page-77-0"></span>**7.3.5.1 NVM\_E\_INTEGRITY\_FAILED**

Monitor Frequency continous

<span id="page-77-1"></span>**7.3.5.2 NVM\_E\_REQ\_FAILED**

Monitor Frequency continous

stack module.c*()*

Error Name: NVM\_E\_REQ\_FAILED

*()*

Error Name: NVM\_E\_INTEGRITY\_FAILED

Short Description: Processin of the read service detects an inconsistency.

configured with CRC. Detection Criteria: Fail See SWS\_NvM\_00864

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00864]** dFail condition: NVM\_E\_INTEGRITY\_FAILED is reported by the NvM module if the processing of a read request will detect, via the CRC checking, corruption of the data and/or CRC of the block that was subject to the read operation.c

**[SWS\_NvM\_00872]** dPass condition: when requirement SWS\_NvM\_00864 does not apply, meaning the data of the block is not corrupted in terms of CRC checking.c*()*

Short Description: Processin of the read service failed at a lower layer in the MemStack architecture,

Long Description: If the underlying layer reports JobErrorNotification, indicating that the request

including all retries.

Detection Criteria: Fail See SWS\_NvM\_00865

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

it finished successfully or not. Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00865]** dFail condition: NVM\_E\_REQ\_FAILED is reported by the NvM module if a user request is either rejected and the number of configured retries expired or if it was accepted and then failed, while being processed by the underlying memory

**[SWS\_NvM\_00873]** dPass condition: when requirement SWS\_NvM\_00865 does not apply, meaning that the user request was accepted by the undelying layer, either from

78 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Long Description: If the read for a block detects that the data and/or CRC are corrupted based on

the CRC check performed after the read was finished successfully (JobEnd Notification from underlyinh memory module). This only applies for blocks

CRC checking is performed each time a block with CRC is read successfully by

failed, either after it was accepted by the underlying memory module or because the module refused the request. This is done after all retries also failed.

check is performed to see if the job was accepted or not and, if accepted, to see if

Pass See: SWS\_NvM\_00873

Pass See SWS\_NvM\_00872

the underlying memory module and it will indicate failure or pass.

the first attempt or from one of the retries, and that it finished successfully, from the

Long Description: If the read was successfully finished by the underlying memory module but the

Detection Criteria: Fail See SWS\_NvM\_00866

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

checking performed for it. Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

block ID for which the read was requested).

**[SWS\_NvM\_00866]** dFail condition: NVM\_E\_WRONG\_BLOCK\_ID is reported by the NvM module if, after the block data is successfully read from the non-volatile memory, the Static ID that was retrieved is not the same as the current one, for the block the

**[SWS\_NvM\_00874]** dPass condition: when requirement SWS\_NvM\_00866 does not apply, meaning that the block ID that was read from the non-volatile memory is the

Long Description: If, after a successfully finished write, the verification for the written data fails.

Pass See SWS\_NvM\_00875

performed on it, has a write operation successfully finished.

a check is performed each time a block that is configured to have write verification

Detection Criteria: Fail See SWS\_NvM\_00867

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00867]** dFail condition: NVM\_E\_VERIFY\_FAILED is reported by the Nv M module if, after a successful write, the write verification indicates failure and the

79 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Static ID check failed (meaning the block ID that was read is not the same as the

check is performed each time the reading of a block is finished successfully by the underlying memory module, if the block is configured to have the Static ID

Pass See SWS\_NvM\_00874

point of view of the underlying layer (request result is MEMIF\_JOB\_OK).c*()*

<span id="page-78-0"></span>**7.3.5.3 NVM\_E\_WRONG\_BLOCK\_ID**

Monitor Frequency continous

<span id="page-78-1"></span>**7.3.5.4 NVM\_E\_VERIFY\_FAILED**

Monitor Frequency continous

configured number of retries has expired.c*()*

Error Name: NVM\_E\_VERIFY\_FAILED Short Description: The write verification failed.

read was requested for.c*()*

Error Name: NVM\_E\_WRONG\_BLOCK\_ID

Short Description: Static block ID check, during read, indicates failure.

same as the block ID for which the read was requested.c*()*

**[SWS\_NvM\_00875]** dPass condition: when requirement SWS\_NvM\_00867 does not apply, meaning that the write verification indicates success, the latest for the last retry

Long Description: A redundant block has the same contents written in two different block instances -

**[SWS\_NvM\_00868]** dFail condition: NVM\_E\_LOSS\_OF\_REDUNDANCY is reported by the NvM module if the reading performed over a REDUNDANT block indicates the

Note: The loss of redundancy is detected if the reading of the first instance of the block

**[SWS\_NvM\_00876]** dPass condition: when requirement SWS\_NvM\_00868 does not apply, meaning that the NvM did not detect the loss of redundancy for a REDUNDANT

80 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

fails and the reading of the second instance of the block is finished successfully.

Detection Criteria: Fail See SWS\_NvM\_00868

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

hence the redundancy. If the contents are different, if the first instance becomes corrupted or if the first instance cannot be read then NvM will report this fault.

checks are performed whenever a reading is requested for a redundant block.

Pass See SWS\_NvM\_00876

attempt.c*()*

block.c*()*

<span id="page-79-0"></span>**7.3.5.5 NVM\_E\_LOSS\_OF\_REDUNDANCY**

Monitor Frequency continous

block has lost its redundancy.c*()*

Error Name: NVM\_E\_LOSS\_OF\_REDUNDANCY Short Description: A redundant block has lost the redundancy.

<span id="page-80-0"></span>**8 API specification**

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-80-4"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the NvM module.

• In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventStatusType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

c*()* Since this type is used for compliance purposes only (meaning that NvM\_Init will now have a pointer to this type as parameter, based on SWS\_BSW\_00047) it will be left to the developer to chose how to implement it, considering it has no use for the Nv

81 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

MemIf MemIf.h MemIf\_JobResultType (obsolete)

<span id="page-80-1"></span>**8.1 Imported types**

<span id="page-80-2"></span>**8.2 Type definitions**

<span id="page-80-3"></span>**8.2.1 NvM\_ConfigType**

*Available via* NvM.h

M module in any way.

*Name* NvM\_ConfigType *Kind* Structure

**[SWS\_NvM\_00880]** d

*Elements*

**[SWS\_NvM\_00446]** d

c*()*

<span id="page-81-0"></span>**8.2.2 NvM\_MultiBlockRequestType**

*Name* NvM\_MultiBlockRequestType

ALL

NVM\_CANCEL\_WRITE\_

when reporting to BswM

NVM\_READ\_ALL 0x00 NvM\_ReadAll was performed NVM\_WRITE\_ALL 0x01 NvM\_WriteAll was performed NVM\_VALIDATE\_ALL 0x02 NvM\_ValidateAll was performed NVM\_FIRST\_INIT\_ALL 0x03 NvM\_FirstInitAll was performed

*Description* Identifies the type of request performed on multi block when signaled via the callback function or

[const NvM\\_ConfigType\\*](#page-80-4) ConfigPtr

**[SWS\_NvM\_00881]** dThe Configuration pointer ConfigPtr shall always have a NULL\_

The Configuration pointer ConfigPtr is currently not used and shall therefore be set to

<span id="page-81-4"></span>**[SWS\_NvM\_00399]** dThe function NvM\_Init shall reset all internal variables, e.g. the queues, request flags, state machines, to their initial values. It shall signal "INIT DONE"

82 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-81-6"></span>0x04 NvM\_CancelWriteAll was performed

**[SWS\_NvM\_91003]** d

*Range*

c*()*

*Kind* Enumeration

*Available via* NvM.h

<span id="page-81-1"></span>**8.3 Function definitions**

<span id="page-81-2"></span>**8.3.1 Synchronous requests**

<span id="page-81-3"></span>**8.3.1.1 NvM\_Init**

<span id="page-81-5"></span>**[SWS\_NvM\_00447]** d

*Service Name* NvM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

PTR value.c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_Init (

)

*Description* Service for resetting all internal variables.

a NULL\_PTR value when calling the NvM\_Init API.

c*[\(SRS\\_BSW\\_00414,](#page-21-3) [SWS\\_BSW\\_00047\)](#page-25-4)*

internally, e.g. to enable job processing and queue management.c*[\(SRS\\_BSW\\_00101,](#page-18-1)*

<span id="page-82-1"></span>**[SWS\_NvM\_00400]** dThe function NvM\_Init shall not modify the permanent RAM block contents or call explicit synchronization callback, as this shall be done on NvM\_Read

**[SWS\_NvM\_00192]** dThe function NvM\_Init shall set the dataset index of all NVRAM

**[SWS\_NvM\_00193]** dThe function NvM\_Init shall not initialize other modules (it is as-

The function NvM\_Init is affected by the common [10.2.2](#page-156-1) and published configuration

Hint: The time consuming NVRAM block initialization and setup according to the block

BlockId The block identifier uniquely identifies one NVRAM block

E\_NOT\_OK: An error occurred.

DataIndex Index position (association) of a NV/ROM block.

<span id="page-82-3"></span>**[SWS\_NvM\_00014]** dThe function NvM\_SetDataIndex shall set the index to access a

**[SWS\_NvM\_00263]** dThe function NvM\_SetDataIndex shall leave the content of the

83 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

information about a single NVRAM block.

descriptor. A NVRAM block descriptor contains all needed

*[SRS\\_BSW\\_00406\)](#page-21-2)*

parameter.

<span id="page-82-0"></span>**8.3.1.2 NvM\_SetDataIndex**

*Service Name* NvM\_SetDataIndex

)

<span id="page-82-2"></span>**[SWS\_NvM\_00448]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

corresponding RAM block unmodified.c*()*

c*[\(SRS\\_Mem\\_08007\)](#page-23-11)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

All.c*[\(SRS\\_BSW\\_00101,](#page-18-1) [SRS\\_BSW\\_00406\)](#page-21-2)*

blocks of type NVM\_BLOCK\_DATASET to zero.c*()*

sumed that the underlying layers are already initialized).c*()*

descriptor [10.2.3](#page-163-0) shall be done by the NvM\_ReadAll request.

<span id="page-82-4"></span>[NvM\\_BlockIdType](#page-140-2) BlockId,

*Return value* Std\_ReturnType E\_OK: The index position was set successfully.

*Description* Service for setting the DataIndex of a dataset NVRAM block.

certain dataset of a NVRAM block (with/without ROM blocks).c*()*

*Syntax* Std\_ReturnType NvM\_SetDataIndex (

uint8 DataIndex

**[SWS\_NvM\_00264]** dFor blocks with block management different from NVM\_BLOCK\_ DATASET, NvM\_SetDataIndex shall return without any effect in production mode. Fur-

**[SWS\_NvM\_00707]** dThe NvM module's environment shall have initialized the NvM

ther, E\_NOT\_OK shall be returned.c*()*

<span id="page-83-0"></span>**8.3.1.3 NvM\_GetDataIndex**

*Service Name* NvM\_GetDataIndex

)

Further, E\_NOT\_OK shall be returned.c*()*

**[SWS\_NvM\_00449]** d

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* NvM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

module before it calls the function NvM\_SetDataIndex.c*()*

*Syntax* Std\_ReturnType NvM\_GetDataIndex (

<span id="page-83-2"></span>[NvM\\_BlockIdType](#page-140-2) BlockId, uint8\* DataIndexPtr

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Parameters (out)* DataIndexPtr Pointer to where to store the current dataset index (0..255) *Return value* Std\_ReturnType E\_OK: The index position has been retrieved successfully.

<span id="page-83-1"></span>**[SWS\_NvM\_00021]** dThe function NvM\_GetDataIndex shall get the current index (as-

**[SWS\_NvM\_00265]** dFor blocks with block management different from NVM\_BLOCK\_ DATASET, NvM\_GetDataIndex shall set the index pointed by DataIndexPtr to zero.

**[SWS\_NvM\_00708]** dThe NvM module's environment shall have initialized the NvM

84 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Description* Service for getting the currently set DataIndex of a dataset NVRAM block

sociation) of a dataset NVRAM block (with/without ROM blocks).c*()*

module before it calls the function NvM\_GetDataIndex.c*()*

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: An error occurred.

<span id="page-84-0"></span>**8.3.1.4 NvM\_SetBlockProtection**

*Service Name* NvM\_SetBlockProtection

)

*Syntax* Std\_ReturnType NvM\_SetBlockProtection (

<span id="page-84-5"></span>[NvM\\_BlockIdType](#page-140-2) BlockId, boolean ProtectionEnabled

BlockId The block identifier uniquely identifies one NVRAM block

shall be disabled

*Return value* Std\_ReturnType E\_OK: The block was enabled/disabled as requested

administrative part of the corresponding NVRAM block.c*[\(SRS\\_Mem\\_00127\)](#page-23-9)*

<span id="page-84-3"></span>**[SWS\_NvM\_00016]** dThe function NvM\_SetBlockProtection shall set/reset the write protection for the corresponding NV block by setting the write protection attribute in the

**[SWS\_NvM\_00709]** dThe NvM module's environment shall have initialized the NvM

*Description* Service for setting/resetting the write protection for a NV block.

module before it calls the function NvM\_SetBlockProtection.c*()*

*Syntax* Std\_ReturnType NvM\_GetErrorStatus (

<span id="page-84-6"></span>[NvM\\_BlockIdType](#page-140-2) BlockId,

[NvM\\_RequestResultType\\*](#page-139-2) RequestResultPtr

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

5

85 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

information about a single NVRAM block.

ProtectionEnabled TRUE: Write protection shall be enabled FALSE: Write protection

E\_NOT\_OK: An error occured.

descriptor. A NVRAM block descriptor contains all needed

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

<span id="page-84-4"></span>**[SWS\_NvM\_00450]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

<span id="page-84-1"></span>**8.3.1.5 NvM\_GetErrorStatus**

*Service Name* NvM\_GetErrorStatus

)

<span id="page-84-2"></span>**[SWS\_NvM\_00451]** d

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(SRS\\_Mem\\_00127\)](#page-23-9)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4 *Parameters (out)* RequestResultPtr Pointer to where to store the request result. See NvM\_Request ResultType .

*Return value* Std\_ReturnType E\_OK: The block dependent error/status information was read

<span id="page-85-1"></span>**[SWS\_NvM\_00015]** dThe function NvM\_GetErrorStatus shall read the block dependent error/status information in the administrative part of a NVRAM block. The status/ error information of a NVRAM block shall be set by a former or current asynchronous

**[SWS\_NvM\_00710]** dThe NvM module's environment shall have initialized the NvM

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

86 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Description* Service to read the block dependent error/status information.

module before it calls the function NvM\_GetErrorStatus.c*()*

*Description* Service to get the version information of the NvM module.

*Available via* NvM.h

request.c*[\(SRS\\_Mem\\_00020\)](#page-22-7)*

<span id="page-85-0"></span>**8.3.1.6 NvM\_GetVersionInfo**

*Service Name* NvM\_GetVersionInfo

*Syntax* void NvM\_GetVersionInfo (

)

**[SWS\_NvM\_00452]** d

*Service ID [hex]* 0x0f

*Return value* None

*Available via* NvM.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(SRS\\_Mem\\_00020\)](#page-22-7)*

successfully.

E\_NOT\_OK: An error occured.

<span id="page-86-0"></span>**8.3.1.7 NvM\_SetRamBlockStatus**

*Service Name* NvM\_SetRamBlockStatus

)

*Syntax* Std\_ReturnType NvM\_SetRamBlockStatus (

<span id="page-86-5"></span>[NvM\\_BlockIdType](#page-140-2) BlockId, boolean BlockChanged

synchronization of a NVRAM block.

BlockId The block identifier uniquely identifies one NVRAM block

BlockChanged TRUE: Validate the permanent RAM block or the explicit

mark block as unchanged.

E\_NOT\_OK: An error occurred.

*Return value* Std\_ReturnType E\_OK: The status of the permanent RAM block or the explicit

*Description* Service for setting the RAM block status of a permanent RAM block or the status of the explicit

<span id="page-86-4"></span>**[SWS\_NvM\_00240]** dThe function NvM\_SetRamBlockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks configured to support explicit synchronization, that have NvMBlockUseSetRamBlockStatus

<span id="page-86-1"></span>**[SWS\_NvM\_00241]** dThe function NvM\_SetRamBlockStatus shall assume that a changed permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is valid (basic assumption).c*[\(SRS\\_Mem\\_08545\)](#page-24-9)*

<span id="page-86-2"></span>**[SWS\_NvM\_00405]** dWhen the "BlockChanged" parameter passed to the function Nv M\_SetRamBlockStatus is FALSE the corresponding RAM block is either invalid or un-

**[SWS\_NvM\_00406]** dWhen the "BlockChanged" parameter passed to the function Nv M\_SetRamBlockStatus is TRUE, the corresponding permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is valid

**[SWS\_NvM\_00121]** dFor blocks with a permanently configured RAM, the function Nv M\_SetRamBlockStatus shall request the recalculation of CRC in the background, i.e. the CRC recalculation shall be processed by the NvM\_MainFunction, if the given "Block Changed" parameter is TRUE and CRC calculation in RAM is configured (i.e. NvMCalc

87 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

enabled and shall have no effect to other NVRAM blocks.c*[\(SRS\\_Mem\\_08546\)](#page-24-10)*

information about a single NVRAM block.

synchronization was changed as requested.

descriptor. A NVRAM block descriptor contains all needed

synchronization and mark block as changed. FALSE: Invalidate the permanent RAM block or the explicit synchronization and

<span id="page-86-3"></span>**[SWS\_NvM\_00453]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

changed (or both).c*[\(SRS\\_Mem\\_08545\)](#page-24-9)*

c*[\(SRS\\_Mem\\_08545\)](#page-24-9)*

and changed.c*()*

RamBlockCrc == TRUE).c*()*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

Note: If a block processed by the job of the function NvM\_SetRamBlockStatus has explicit synchronization configured for it then the block owner should provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization

Hint: In some cases, a permanent RAM block cannot be validated neither by a reload of its NV data, nor by a load of its ROM data during the execution of a NvM\_ReadAll command (startup). The application is responsible to fill in proper data to the RAM block and to validate the block via the function NvM\_SetRamBlockStatus before this

It is expected that the function NvM\_SetRamBlockStatus will be called frequently for NVRAM blocks which are configured to be protected in RAM via CRC. Otherwise this function only needs to be called once to mark a block as "changed" and to be processed

<span id="page-87-2"></span>**[SWS\_NvM\_00906]** dIf the function NvM\_SetRamBlockStatus is called for a block that does not have permanent RAM but it does have explicit synchronization and the "Block Changed" parameter is TRUE then the job of the function NvM\_SetRamBlockStatus shall use the explicit synchronization callback for data storage (write) in order to obtain the data over which to calculate the CRC for the block.c*[\(SRS\\_Mem\\_08550,](#page-24-6) [SRS\\_-](#page-24-9)*

<span id="page-87-4"></span>**[SWS\_NvM\_00907]** dIf the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK then NvM shall retry to call the callback for the number of retries that are configured for the explicit synchroniza-

<span id="page-87-5"></span>**[SWS\_NvM\_00908]** dIf the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK then NvM shall perform the

<span id="page-87-3"></span>**[SWS\_NvM\_00909]** dIf the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK for the initial call and for all retry attempts then NvM will consider the job completed, keep the block marked as "BlockChanged" and continue as though it finished successfully.c*[\(SRS\\_Mem\\_08550,](#page-24-6)*

<span id="page-87-0"></span>**[SWS\_NvM\_00910]** dThe function NvM\_SetRamBlockStatus shall not change the re-

<span id="page-87-1"></span>**[SWS\_NvM\_00911]** dA queued background CRC calculation done by the function Nv M\_SetRamBlockStatus shall not change the request result for the received block ID.c

**[SWS\_NvM\_00711]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00408]** dThe NvM module shall provide the function NvM\_SetRamBlock

88 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

configured retries, one per NvM\_MainFunction call.c*[\(SRS\\_Mem\\_08554\)](#page-25-1)*

quest result for the block ID received as parameter.c*[\(SRS\\_Mem\\_00038\)](#page-23-8)*

module before it calls the function NvM\_SetRamBlockStatus.c*()*

Status only if it is configured via NvMSetRamBlockStatusApi.c*()*

RAM block can be written to its corresponding NV block by NvM\_WriteAll.

'write' callback should be successful.

during NvM\_WriteAll.

*[Mem\\_08545,](#page-24-9) [SRS\\_Mem\\_00136\)](#page-23-7)*

*[SRS\\_Mem\\_08545,](#page-24-9) [SRS\\_Mem\\_00136\)](#page-23-7)*

tion.c*[\(SRS\\_Mem\\_08554\)](#page-25-1)*

*[\(SRS\\_Mem\\_00038\)](#page-23-8)*

Note: For more information on NvMSetRamBlockStatusApi, see chapter [10.2.2.](#page-156-1)

BlockId The block identifier uniquely identifies one NVRAM block

BlockLocked TRUE: Mark the RAM.block as locked FALSE: Mark the RAM.block as unlocked

*Description* Service for setting the lock status of a permanent RAM block or of the explicit synchronization

**[SWS\_NvM\_00732]** dThe function NvM\_SetBlockLockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks configured to support explicit synchronization and shall have no effect to other NVRAM

Hint: This function is to be used mainly by DCM, but it can also be used by complex

5

89 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

device drivers. The function is not included in the ServicePort interface.c*()*

[NvM\\_BlockIdType](#page-140-2) BlockId

information about a single NVRAM block.

descriptor. A NVRAM block descriptor contains all needed

<span id="page-88-0"></span>**8.3.1.8 NvM\_SetBlockLockStatus**

*Service Name* NvM\_SetBlockLockStatus

)

*Syntax* void NvM\_SetBlockLockStatus (

of a NVRAM block.

[NvM\\_BlockIdType](#page-140-2) BlockId, boolean BlockLocked

<span id="page-88-2"></span>**[SWS\_NvM\_00548]** d

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

<span id="page-88-1"></span>**8.3.1.9 NvM\_CancelJobs**

*Service Name* NvM\_CancelJobs

*Syntax* Std\_ReturnType NvM\_CancelJobs (

)

<span id="page-88-3"></span>**[SWS\_NvM\_00535]** d

*Service ID [hex]* 0x10

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*[\(SRS\\_Mem\\_08546\)](#page-24-10)*

blocks.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

descriptor. A NVRAM block descriptor contains all needed

E\_NOT\_OK: The job could not be found in the queue.

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

information about a single NVRAM block.

4

<span id="page-89-3"></span>**[SWS\_NvM\_00536]** dThe function NvM\_CancelJobs shall cancel all jobs pending in the queue for the specified NV Block. If requested the result type for the canceled

**[SWS\_NvM\_00537]** dA currently processed job is not canceled, and shall continue

**[SWS\_NvM\_00225]** dThe function NvM\_CancelJobs shall set the block specific request result for the specified NVRAM block to NVM\_REQ\_CANCELED if the request

Hint: The intent is just to empty the queue during the cleanup phase in case of termi-

**[SWS\_NvM\_00984]** dThe function NvM\_CancelJobs shall set the canceled block's

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Return value* Std\_ReturnType E\_OK: The job was successfully removed from queue.

*Description* Service to cancel all jobs pending for a NV block.

blocks is NVM\_REQ\_CANCELED.c*[\(SRS\\_Mem\\_08560\)](#page-25-5)*

nation or restart of a partition, to avoid later end of job notification.

<span id="page-89-4"></span>[NvM\\_BlockIdType](#page-140-2) BlockId,

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

5

90 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

void\* NvM\_DstPtr

*Parameters (out)* NvM\_DstPtr Pointer to the RAM data block.

even after the call of NvM\_CancelJobs.c*()*

RAM block state to INVALID/UNCHANGED.c*()*

<span id="page-89-0"></span>**8.3.2 Asynchronous single block requests**

*Syntax* Std\_ReturnType NvM\_ReadBlock (

)

<span id="page-89-1"></span>**8.3.2.1 NvM\_ReadBlock**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Service Name* NvM\_ReadBlock

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-89-2"></span>**[SWS\_NvM\_00454]** d

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

c*[\(SRS\\_Mem\\_08560\)](#page-25-5)*

is accepted.c*()*

4

<span id="page-90-0"></span>**[SWS\_NvM\_00010]** dThe job of the function NvM\_ReadBlock shall copy the data of

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

<span id="page-90-1"></span>**[SWS\_NvM\_00195]** dThe function NvM\_ReadBlock shall take over the given parame-

<span id="page-90-2"></span>**[SWS\_NvM\_00196]** dIf the function NvM\_ReadBlock is provided with a valid RAM

<span id="page-90-3"></span>**[SWS\_NvM\_00898]** dIf the function NvM\_ReadBlock is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured then the permanent

<span id="page-90-4"></span>**[SWS\_NvM\_00899]** dIf the function NvM\_ReadBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit

**[SWS\_NvM\_00278]** dThe job of the function NvM\_ReadBlock shall provide the possibility to copy NV data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_DstPtr has to be unequal to the NULL pointer. Otherwise a DET-

**[SWS\_NvM\_00198]** dThe function NvM\_ReadBlock shall set the RAM block state to INVALID/UNCHANGED immediately when the block is successfully enqueued.c*()*

**[SWS\_NvM\_00199]** dThe job of the function NvM\_ReadBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type

**[SWS\_NvM\_00340]** dIn case of NVRAM block management type NVM\_BLOCK\_ DATASET, the job of the function NvM\_ReadBlock shall copy only that NV block to the corresponding RAM block which is selected via the data index in the administrative

**[SWS\_NvM\_00355]** dThe job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_ BLOCK\_DATASET and the NV block selected by the dataset index is invalidate.c*()*

91 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV block fail.c*()*

ters, queue the read request in the job queue and return.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

E\_NOT\_OK: request has not been accepted

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Available via* NvM.h

M\_00270)

block.c*()*

c*[\(SRS\\_LIBS\\_08533,](#page-22-8) [SRS\\_Mem\\_00016\)](#page-22-0)*

block address then it is used.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

RAM block is used.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

synchronization is used.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

Parameter error (see Section 7.3) shall be emitted.c*()*

*Description* Service to copy the data of the NV block to its corresponding RAM block.

the NV block to the corresponding RAM block.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

**[SWS\_NvM\_00651]** dThe job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_ BLOCK\_DATASET and the NV block selected by the dataset index is inconsistent.c*()*

**[SWS\_NvM\_00354]** dThe job of the function NvM\_ReadBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block management type is NVM\_BLOCK\_DATASET and the dataset index points at a ROM

**[SWS\_NvM\_00200]** dThe job of the function NvM\_ReadBlock shall set the RAM block to valid and assume it to be unchanged after a successful copy process of the NV block

**[SWS\_NvM\_00366]** dThe job of the function NvM\_ReadBlock shall set the RAM block to valid and assume it to be changed if the default values are copied to the RAM

**[SWS\_NvM\_00206]** dThe job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the NV block was copied successfully from NV memory to

**[SWS\_NvM\_00341]** dThe job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports MEMIF\_BLOCK\_INVALID.c

**[SWS\_NvM\_00652]** dThe job of the function NvM\_ReadBlock shall report no error to

**[SWS\_NvM\_00358]** dThe job of the function NvM\_ReadBlock shall set the request

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00653]** dThe job of the function NvM\_ReadBlock shall report NVM\_E\_ INTEGRITY\_FAILED to the DEM if the MemIf reports MEMIF\_BLOCK\_INCONSIS-

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that

**[SWS\_NvM\_00359]** dThe job of the function NvM\_ReadBlock shall set the request

92 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by MemIf.

• NvMInitBlockCallback is not configured (no init callback) for the block.

the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID.c*()*

• the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

result to NVM\_REQ\_INTEGRITY\_FAILED if:

available) for the block and

result to NVM\_REQ\_NOT\_OK if:

block.c*()*

to RAM.c*()*

RAM.c*()*

*()*

c*()*

TENT.c*()*

successfully.c*()*

• the MemIf reports MEMIF\_JOB\_FAILED and

cannot be cleared by NvM\_SetBlockProtection.c*()*

the CRC stored in NV memory.c*()*

RAM blocks shall remain invalid.c*()*

and if the default values are available.c*()*

available) for the block and

NV memory to RAM.c*()*

c*()*

RAM.c*()*

dated.c*()*

block.c*()*

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00654]** dThe job of the function NvM\_ReadBlock shall report NVM\_E\_

**[SWS\_NvM\_00279]** dThe job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00655]** dThe job of the function NvM\_ReadBlock shall report no error to the DEM if the block management type of the given NVRAM block is NVM\_BLOCK\_ REDUNDANT and one of the NV blocks was copied successfully from NV memory to

**[SWS\_NvM\_00316]** dThe job of the function NvM\_ReadBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection

**[SWS\_NvM\_00317]** dThe job of the function NvM\_ReadBlock shall invalidate a NVRAM block of management type redundant if both NV blocks have been invali-

**[SWS\_NvM\_00201]** dThe job of the function NvM\_ReadBlock shall request a CRC recalculation over the RAM block data after the copy process [SWS\_NvM\_00180] if the NV block is configured with CRC, i.e. if NvMCalRamBlockCrC == TRUE for the NV

**[SWS\_NvM\_00202]** dThe job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the recalculated CRC is not equal to

**[SWS\_NvM\_00658]** dNvM\_ReadBlock: If there are no default values available, the

**[SWS\_NvM\_00657]** dThe job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_INCONSISTENT)

**[SWS\_NvM\_00203]** dThe job of the function NvM\_ReadBlock shall report NVM\_E\_

93 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs.c*()*

• NvMInitBlockCallback is not configured (no init callback) for the block.

REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED.c*()*

**[SWS\_NvM\_00204]** dThe job of the function NvM\_ReadBlock shall set the request

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00712]** dThe NvM module's environment shall have initialized the NvM

BlockId The block identifier uniquely identifies one NVRAM block

NvM\_SrcPtr Pointer to the RAM data block.

<span id="page-93-1"></span>**[SWS\_NvM\_00410]** dThe job of the function NvM\_WriteBlock shall copy the data of

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00749]** dThe function NvM\_WriteBlock shall return with E\_NOT\_OK, if a locked NVRAM block is referenced by the passed BlockId parameter. and a DET error

<span id="page-93-3"></span>**[SWS\_NvM\_00208]** dThe function NvM\_WriteBlock shall take over the given parame-

94 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

ters, queue the write request in the job queue and return.c*[\(SRS\\_Mem\\_08541\)](#page-24-3)*

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

descriptor. A NVRAM block descriptor contains all needed

• NvMInitBlockCallback is not configured (no init callback) for the block.

result to NVM\_REQ\_INTEGRITY\_FAILED if:

module before it calls the function NvM\_ReadBlock.c*()*

*Syntax* Std\_ReturnType NvM\_WriteBlock (

)

<span id="page-93-4"></span>[NvM\\_BlockIdType](#page-140-2) BlockId, const void\* NvM\_SrcPtr

*Return value* Std\_ReturnType E\_OK: request has been accepted

the RAM block to its corresponding NV block.c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

*Description* Service to copy the data of the RAM block to its corresponding NV block.

• a CRC mismatch occurs and

available) for the block and

<span id="page-93-0"></span>**8.3.2.2 NvM\_WriteBlock**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

(see Section 7.3) shall be emitted.c*()*

c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

M\_00270)

*Parameters (in)*

*Service Name* NvM\_WriteBlock

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-93-2"></span>**[SWS\_NvM\_00455]** d

c*()*

**[SWS\_NvM\_00209]** dThe function NvM\_WriteBlock shall check the NVRAM block protection when the request is enqueued but not again before the request is executed.c

**[SWS\_NvM\_00300]** dThe function NvM\_WriteBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block configured to have immediate priority. The immediate job shall be the next active job to be pro-

<span id="page-94-0"></span>**[SWS\_NvM\_00210]** dIf the function NvM\_WriteBlock is provided with a valid RAM

<span id="page-94-1"></span>**[SWS\_NvM\_00900]** dIf the function NvM\_WriteBlock is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured then the permanent

<span id="page-94-2"></span>**[SWS\_NvM\_00901]** dIf the function NvM\_WriteBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit

**[SWS\_NvM\_00280]** dThe job of the function NvM\_WriteBlock shall provide the possibility to copy a temporary RAM block to a NV block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_SrcPtr has to be unequal to a NULL pointer. Otherwise a

**[SWS\_NvM\_00212]** dThe job of the function NvM\_WriteBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block is

<span id="page-94-3"></span>**[SWS\_NvM\_00852]** dThe job of the function NvM\_WriteBlock shall skip writing and consider the job as successfully finished if the NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a loss of redundancy has

**[SWS\_NvM\_00338]** dThe job of the function NvM\_WriteBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM block is NVM\_

**[SWS\_NvM\_00303]** dIf the block is successfully enqueued and if the RAM block state is VALID/UNCHANGED or INVALID/UNCHANGED, the function NvM\_WriteBlock shall

Note: If the block has an explicit synchronization callback (NvM\_WriteRamBlockTo Nvm) configured the validation will be done just after NvM\_WriteRamBlockToNvm is

95 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

block address then it is used.c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

RAM block is used.c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

synchronization is used.c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

configured with CRC [SWS\_NvM\_00180].c*()*

set the RAM block state to VALID/CHANGED.c*()*

been detected.c*[\(SRS\\_Mem\\_00136\)](#page-23-7)*

BLOCK\_DATASET.c*()*

successfully processed.

DET-Parameter error (see Section 7.3) shall be emittedc*()*

*()*

cessed.c*()*

Note/Hint: The job of the function NvM\_WriteBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit synchroniza-

<span id="page-95-0"></span>**[SWS\_NvM\_00213]** dThe job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock shall set the

**[SWS\_NvM\_00659]** dThe job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock shall report

**[SWS\_NvM\_00216]** dThe configuration parameter NVM\_MAX\_NUM\_OF\_WRITE\_ RETRIES shall prescribe the maximum number of write retries for the job of the function NvM\_WriteBlock when RAM block data cannot be written successfully to the cor-

**[SWS\_NvM\_00760]** dThe job of the function NvM\_WriteBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block manage-

**[SWS\_NvM\_00761]** dIf the processed NVRAM block is of type NVM\_BLOCK\_REDUN-DANT the job of the function NvM\_WriteBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue to copy the other NV block.c*()*

**[SWS\_NvM\_00284]** dThe job of the function NvM\_WriteBlock shall set NVM\_REQ\_ OK as request result if the passed BlockId references a NVRAM block of type NVM\_ BLOCK\_REDUNDANT and at least one of the NV blocks has been written success-

**[SWS\_NvM\_00328]** dThe job of the function NvM\_WriteBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written successfully to the

**[SWS\_NvM\_00713]** dThe NvM module's environment shall have initialized the NvM

Hint: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

96 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

function NvM\_WriteBlock may call NvM\_InvalidateNvBlock in advance.

module before it calls the function NvM\_WriteBlock.c*()*

Note: For more information on NvMMaxNumOfWriteRetries, see chapter [10.2.2.](#page-156-1)

ment type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.c*()*

tion to be valid when the request is passed to the NvM module.

request result to NVM\_REQ\_NOT\_OK.c*[\(SRS\\_Mem\\_08554\)](#page-25-1)*

NVM\_E\_REQ\_FAILED to the DEM.c*()*

responding NV block.c*()*

fully.c*()*

NV block.c*()*

**[SWS\_NvM\_00547]** dThe job of the function NvM\_WriteBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration ID

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM and all

ROM defaultd would be used. A macro scan be used to indicate this usage.

(block 1).c*()*

<span id="page-96-0"></span>**8.3.2.3 NvM\_RestoreBlockDefaults**

*Service Name* NvM\_RestoreBlockDefaults

)

*Syntax* Std\_ReturnType NvM\_RestoreBlockDefaults (

*Parameters (out)* NvM\_DestPtr Pointer to the RAM data block. *Return value* Std\_ReturnType E\_OK: request has been accepted

*Description* Service to restore the default data to its corresponding RAM block.

the default data to its corresponding RAM block.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

given parameters, queue the request in the job queue and return.c*()*

<span id="page-96-5"></span>[NvM\\_BlockIdType](#page-140-2) BlockId, void\* NvM\_DestPtr

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

<span id="page-96-1"></span>**[SWS\_NvM\_00012]** dThe job of the function NvM\_RestoreBlockDefaults shall restore

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00224]** dThe function NvM\_RestoreBlockDefaults shall take over the

<span id="page-96-3"></span>**[SWS\_NvM\_00267]** dThe job of the function NvM\_RestoreBlockDefaults shall load the default data from a ROM block if a ROM block is configured.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

<span id="page-96-2"></span>**[SWS\_NvM\_00266]** dThe NvM module's environment shall call the function NvM\_ RestoreBlockDefaults to obtain the default data if no ROM block is configured for a NVRAM block and an application callback routine is configured via the parameter Nv

97 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-96-4"></span>**[SWS\_NvM\_00456]** d

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* NvM.h

MInitBlockCallback.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

M\_00270)

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**[SWS\_NvM\_00353]** dThe function NvM\_RestoreBlockDefaults shall return with E\_ NOT\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_ DATASET, at least one ROM block is configured and the data index points at a NV

<span id="page-97-0"></span>**[SWS\_NvM\_00435]** dIf the function NvM\_RestoreBlockDefaults is provided with a valid

<span id="page-97-1"></span>**[SWS\_NvM\_00902]** dIf the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured

<span id="page-97-2"></span>**[SWS\_NvM\_00903]** dIf the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured

**[SWS\_NvM\_00436]** dThe NvM module's environment shall pass a pointer unequal to NULL via the parameter NvM\_DstPtr to the function NvM\_RestoreBlockDefaults in order to copy ROM data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. Otherwise a

**[SWS\_NvM\_00227]** dThe function NvM\_RestoreBlockDefaults shall set the RAM block state to INVALID/UNCHANGED immediately when the block is successfully en-

**[SWS\_NvM\_00228]** dThe job of the function NvM\_RestoreBlockDefaults shall validate and assume a RAM block to be changed if the requested RAM block is permanent or after explicit synchronization callback (NvMReadRamBlockFromNvCallback) that is called returns E\_OK and the copy process of the default data to RAM was successful

**[SWS\_NvM\_00229]** dThe job of the function NvM\_RestoreBlockDefaults shall request a recalculation of CRC from a RAM block after the copy process/validation if a CRC is

**[SWS\_NvM\_00714]** dThe NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has to

**[SWS\_NvM\_00883]** dIf the block has no ROM default data and no NvMInitBlockCallback configured for it then the function NvM\_RestoreBlockDefaults shall leave the block

**[SWS\_NvM\_00885]** dIf the block has no default data, it has no InitBlockCallbackFunction configured and the development error detection is enabled then the NvM\_Restore BlockDefaults API shall report the error NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS error

98 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

module before it calls the function NvM\_RestoreBlockDefaults.c*()*

status unchanged and return E\_NOT\_OK as result.c*()*

ensure that a valid dataset index is selected (pointing to ROM data).

RAM block address then it is used.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

then the permanent RAM block is used.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

then the explicit synchronization is used.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

DET-Parameter error (see Section 7.3) shall be emittedc*()*

block.c*()*

queued.c*()*

configured for this RAM block.c*()*

to the Det module.c*()*

.c*()*

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-98-0"></span>**8.3.2.4 NvM\_EraseNvBlock**

*Service Name* NvM\_EraseNvBlock

)

*Description* Service to erase a NV block.

rameters, queue the request and return.c*()*

erase in case of disabled write protection.c*()*

a ROM block of a dataset NVRAM block is referenced.c*()*

write protection before fetching the job from the job queue.c*()*

result to NVM\_REQ\_NOT\_OK if the processing of the service fails.c*()*

tent of the RAM block unmodified.c*()*

*Syntax* Std\_ReturnType NvM\_EraseNvBlock (

<span id="page-98-3"></span>[NvM\\_BlockIdType](#page-140-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

<span id="page-98-1"></span>**[SWS\_NvM\_00415]** dThe job of the function NvM\_EraseNvBlock shall erase a NV

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00231]** dThe function NvM\_EraseNvBlock shall take over the given pa-

**[SWS\_NvM\_00418]** dThe function NvM\_EraseNvBlock shall queue the request to

**[SWS\_NvM\_00416]** dThe job of the function NvM\_EraseNvBlock shall leave the con-

**[SWS\_NvM\_00959]** dThe job of the function NvM\_EraseNvBlock shall leave the write protection unchanged for the blocks configured with NVM\_WRITE\_BLOCK\_ONCE

**[SWS\_NvM\_00661]** dThe function NvM\_EraseNvBlock shall return with E\_NOT\_OK if

**[SWS\_NvM\_00662]** dNvM\_EraseNvBlock: The NvM module shall not re-check the

**[SWS\_NvM\_00269]** dIf the referenced NVRAM block is of type NVM\_BLOCK\_RE-DUNDANT, the function NvM\_EraseNvBlock shall only succeed when both NV blocks

**[SWS\_NvM\_00271]** dThe job of the function NvM\_EraseNvBlock shall set the request

99 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-98-2"></span>**[SWS\_NvM\_00457]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

block.c*[\(SRS\\_Mem\\_08544\)](#page-24-11)*

c*[\(SRS\\_Mem\\_08544\)](#page-24-11)*

M\_00270)

(TRUE).c*()*

have been erased.c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**[SWS\_NvM\_00663]** dThe job of the function NvM\_EraseNvBlock shall report NVM\_E\_

**[SWS\_NvM\_00357]** dThe function NvM\_EraseNvBlock shall return with E\_NOT\_OK, when development error detection is enabled and the referenced NVRAM block is con-

**[SWS\_NvM\_00715]** dThe NvM module's environment shall have initialized the NvM

REQ\_FAILED to the DEM if the processing of the service fails.c*()*

module before it calls the function NvM\_EraseNvBlock.c*()*

*Syntax* Std\_ReturnType NvM\_InvalidateNvBlock (

<span id="page-99-3"></span>[NvM\\_BlockIdType](#page-140-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

the write protection of the corresponding NV block is disabled.c*()*

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

<span id="page-99-1"></span>**[SWS\_NvM\_00421]** dThe job of the function NvM\_InvalidateNvBlock shall invalidate a

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00422]** dThe job of the function NvM\_InvalidateNvBlock shall leave the

**[SWS\_NvM\_00960]** dThe job of the function NvM\_InvalidateNvBlock shall leave the write protection unchanged for the blocks configured with NVM\_WRITE\_BLOCK\_

**[SWS\_NvM\_00424]** dThe function NvM\_InvalidateNvBlock shall queue the request if

**[SWS\_NvM\_00239]** dThe function NvM\_InvalidateNvBlock shall take over the given

100 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

figured with standard priority.c*()*

<span id="page-99-0"></span>**8.3.2.5 NvM\_InvalidateNvBlock**

*Service Name* NvM\_InvalidateNvBlock

)

*Description* Service to invalidate a NV block.

parameters, queue the request and return.c*()*

<span id="page-99-2"></span>**[SWS\_NvM\_00459]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

NV block.c*[\(SRS\\_Mem\\_08011\)](#page-24-12)*

RAM block unmodified.c*()*

ONCE (TRUE).c*()*

c*[\(SRS\\_Mem\\_08011\)](#page-24-12)*

M\_00270)

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**[SWS\_NvM\_00664]** dThe function NvM\_InvalidateNvBlock shall return with E\_NOT\_ OK if a ROM block of a dataset NVRAM block is referenced by the BlockId parameter.c

**[SWS\_NvM\_00665]** dThe NvM module shall not recheck write protection before fetch-

**[SWS\_NvM\_00274]** dIf the referenced NVRAM block is of type NVM\_BLOCK\_RE-DUNDANT, the function NvM\_InvalidateNvBlock shall only set the request result NvM\_ RequestResultType to NVM\_REQ\_OK when both NV blocks have been invalidated.c*()*

**[SWS\_NvM\_00275]** dThe function NvM\_InvalidateNvBlock shall set the request result

**[SWS\_NvM\_00666]** dThe function NvM\_InvalidateNvBlock shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00717]** dThe NvM module's environment shall have initialized the NvM

to NVM\_REQ\_NOT\_OK if the processing of this service fails.c*()*

module before it calls the function function NvM\_InvalidateNvBlock.c*()*

[NvM\\_BlockIdType](#page-140-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Description* Service to copy the data of the NV block to its corresponding permanent RAM block.

data of the NV block to the permanent RAM block.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

<span id="page-100-2"></span>**[SWS\_NvM\_00765]** dThe job of the function NvM\_ReadPRAMBlock shall copy the

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

<span id="page-100-3"></span>**[SWS\_NvM\_00766]** dThe function NvM\_ReadPRAMBlock shall take over the given parameters, queue the read request in the job queue and return.c*[\(SRS\\_Mem\\_00016\)](#page-22-0)*

101 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

FAILED to the DEM if the processing of this service fails.c*()*

*()*

ing the job from the job queue.c*()*

<span id="page-100-0"></span>**8.3.2.6 NvM\_ReadPRAMBlock**

*Service Name* NvM\_ReadPRAMBlock

)

*Syntax* Std\_ReturnType NvM\_ReadPRAMBlock (

<span id="page-100-1"></span>**[SWS\_NvM\_00764]** d

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

M\_00270)

c*[\(SRS\\_LIBS\\_08533,](#page-22-8) [SRS\\_Mem\\_00016\)](#page-22-0)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**[SWS\_NvM\_00767]** dIf the block is successfully enqueued, the function NvM\_Read

**[SWS\_NvM\_00768]** dThe job of the function NvM\_ReadPRAMBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV block fail.c

**[SWS\_NvM\_00769]** dIn case of NVRAM block management type NVM\_BLOCK\_ DATASET, the job of the function NvM\_ReadPRAMBlock shall copy only that NV block to the corresponding RAM block which is selected via the data index in the administra-

**[SWS\_NvM\_00770]** dThe job of the function NvM\_ReadPRAMBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is invalidate.c

**[SWS\_NvM\_00771]** dThe job of the function NvM\_ReadPRAMBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is inconsis-

**[SWS\_NvM\_00772]** dThe job of the function NvM\_ReadPRAMBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block management type is NVM\_BLOCK\_DATASET and the dataset index points at a ROM

**[SWS\_NvM\_00773]** dThe job of the function NvM\_ReadPRAMBlock shall set the RAM block to valid and assume it to be unchanged after a successful copy process of the

**[SWS\_NvM\_00774]** dThe job of the function NvM\_ReadPRAMBlock shall set the RAM block to valid and assume it to be changed if the default values are copied to the RAM

**[SWS\_NvM\_00775]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_OK if the NV block was copied successfully from NV mem-

**[SWS\_NvM\_00776]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports MEMIF\_BLOCK\_

**[SWS\_NvM\_00777]** dThe job of the function NvM\_ReadPRAMBlock shall report no

**[SWS\_NvM\_00778]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_INTEGRITY\_FAILED if the MemIf reports MEMIF\_BLOCK\_

102 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

error to the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID.c*()*

PRAMBlock shall set the RAM block state to INVALID/UNCHANGED.c*()*

*()*

*()*

tent.c*()*

block.c*()*

NV block to RAM.c*()*

successfully.c*()*

ory to RAM.c*()*

INVALID.c*()*

INCONSISTENT.c*()*

tive block.c*()*

**[SWS\_NvM\_00779]** dThe job of the function NvM\_ReadPRAMBlock shall report NVM\_ E\_INTEGRITY\_FAILED to the DEM if the MemIf reports MEMIF\_BLOCK\_INCONSIS-

**[SWS\_NvM\_00780]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_NOT\_OK if the MemIf reports MEMIF\_JOB\_FAILED.c*()*

**[SWS\_NvM\_00781]** dThe job of the function NvM\_ReadPRAMBlock shall report NVM\_

**[SWS\_NvM\_00782]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00783]** dThe job of the function NvM\_ReadPRAMBlock shall report no error to the DEM if the block management type of the given NVRAM block is NVM\_ BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from NV

**[SWS\_NvM\_00784]** dThe job of the function NvM\_ReadPRAMBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection

**[SWS\_NvM\_00785]** dThe job of the function NvM\_ReadPRAMBlock shall invalidate a NVRAM block of management type redundant if both NV blocks have been invali-

**[SWS\_NvM\_00786]** dThe job of the function NvM\_ReadPRAMBlock shall request a CRC recalculation over the RAM block data after the copy process [SWS\_NvM\_00180] if the NV block is configured with CRC, i.e. if NvMCalRamBlockCrC == TRUE for the

**[SWS\_NvM\_00787]** dThe job of the function NvM\_ ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the re-

**[SWS\_NvM\_00788]** dNvM\_ReadPRAMBlock: If there are no default values available,

**[SWS\_NvM\_00789]** dThe job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the read

**[SWS\_NvM\_00790]** dThe job of the function NvM\_ReadPRAMBlock shall report NVM\_

**[SWS\_NvM\_00791]** dThe job of the function NvM\_ReadPRAMBlock shall set the re-

103 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

quest result NVM\_REQ\_INTEGRITY\_FAILED if a CRC mismatch occurs.c*()*

calculated CRC is not equal to the CRC stored in NV memory.c*()*

E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs.c*()*

E\_REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED.c*()*

TENT.c*()*

NV memory to RAM.c*()*

memory to RAM.c*()*

dated.c*()*

NV block.c*()*

cannot be cleared by NvM\_SetBlockProtection.c*()*

the RAM blocks shall remain invalid.c*()*

request passed to the underlying layer fails.c*()*

**[SWS\_NvM\_00792]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00882]** dThe job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_IN-

module before it calls the function NvM\_ReadPRAMBlock.c*()*

CONSISTENT) and if the default values are available.c*()*

*Syntax* Std\_ReturnType NvM\_WritePRAMBlock (

[NvM\\_BlockIdType](#page-140-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Description* Service to copy the data of the permanent RAM block to its corresponding NV block.

<span id="page-103-2"></span>**[SWS\_NvM\_00794]** dThe job of the function NvM\_WritePRAMBlock shall copy the data of the permanent RAM block to its corresponding NV block.c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00797]** dThe function NvM\_WritePRAMBlock shall return with E\_NOT\_ OK, if a locked NVRAM block is referenced by the passed BlockId parameter. and a

<span id="page-103-3"></span>**[SWS\_NvM\_00798]** dThe function NvM\_WritePRAMBlock shall take over the given parameters, queue the write request in the job queue and return.c*[\(SRS\\_Mem\\_08541\)](#page-24-3)*

**[SWS\_NvM\_00799]** dThe function NvM\_WritePRAMBlock shall check the NVRAM block protection when the request is enqueued but not again before the request is

**[SWS\_NvM\_00800]** dThe function NvM\_WritePRAMBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block

104 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-103-0"></span>**8.3.2.7 NvM\_WritePRAMBlock**

*Service Name* NvM\_WritePRAMBlock

)

DET error (see Section 7.3) shall be emitted.c*()*

<span id="page-103-1"></span>**[SWS\_NvM\_00793]** d

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

c*[\(SRS\\_Mem\\_00017\)](#page-22-1)*

M\_00270)

executed.c*()*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

configured to have immediate priority. The immediate job shall be the next active job

**[SWS\_NvM\_00801]** dThe job of the function NvM\_WritePRAMBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block

<span id="page-104-0"></span>**[SWS\_NvM\_00853]** dThe job of the function NvM\_WritePRAMBlock shall skip writing and consider the job as successfully finished if the NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a loss of redundancy has

**[SWS\_NvM\_00802]** dThe job of the function NvM\_WritePRAMBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM block

**[SWS\_NvM\_00803]** dIf the block is successfully enqueued and if the RAM block state is VALID/UNCHANGED or INVALID/UNCHANGED, the function NvM\_WritePRAMBlock

Note: If the block has an explicit synchronization callback (NvM\_WriteRamBlockTo Nvm) configured the validation will be done just after NvM\_WriteRamBlockToNvm is

Note/Hint: The job of the function NvM\_WritePRAMBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit syn-

<span id="page-104-1"></span>**[SWS\_NvM\_00804]** dThe job of the function NvM\_WritePRAMBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_Write PRAMBlock shall set the request result to NVM\_REQ\_NOT\_OK.c*[\(SRS\\_Mem\\_08554\)](#page-25-1)*

**[SWS\_NvM\_00805]** dThe job of the function NvM\_WritePRAMBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_Write

**[SWS\_NvM\_00806]** dThe configuration parameter NVM\_MAX\_NUM\_OF\_WRITE\_ RETRIES shall prescribe the maximum number of write retries for the job of the function NvM\_WritePRAMBlock when RAM block data cannot be written successfully to

105 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Note: For more information on NvMMaxNumOfWriteRetries, see chapter [10.2.2.](#page-156-1)

chronization to be valid when the request is passed to the NvM module.

PRAMBlock shall report NVM\_E\_REQ\_FAILED to the DEM.c*()*

to be processed.c*()*

is configured with CRC [SWS\_NvM\_00180].c*()*

shall set the RAM block state to VALID/CHANGED.c*()*

been detected.c*[\(SRS\\_Mem\\_00136\)](#page-23-7)*

is NVM\_BLOCK\_DATASET.c*()*

successfully processed.

the corresponding NV block.c*()*

**[SWS\_NvM\_00807]** dThe job of the function NvM\_WritePRAMBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.c*()*

**[SWS\_NvM\_00808]** dIf the processed NVRAM block is of type NVM\_BLOCK\_REDUN-DANT the job of the function NvM\_WritePRAMBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_Read Block, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue to copy the other NV

**[SWS\_NvM\_00809]** dThe job of the function NvM\_WritePRAMBlock shall set NVM\_ REQ\_OK as request result if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks have been written suc-

**[SWS\_NvM\_00810]** dThe job of the function NvM\_WritePRAMBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written successfully to the

**[SWS\_NvM\_00811]** dThe NvM module's environment shall have initialized the NvM

Hint: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

**[SWS\_NvM\_00812]** dThe job of the function NvM\_WritePRAMBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM and all

5

106 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

function NvM\_WritePRAMBlock may call NvM\_InvalidateNvBlock in advance.

ROM defaultd would be used. A macro scan be used to indicate this usage.

module before it calls the function NvM\_WritePRAMBlock.c*()*

<span id="page-105-0"></span>**8.3.2.8 NvM\_RestorePRAMBlockDefaults**

*Service Name* NvM\_RestorePRAMBlockDefaults

)

*Syntax* Std\_ReturnType NvM\_RestorePRAMBlockDefaults ( [NvM\\_BlockIdType](#page-140-2) BlockId

block.c*()*

cessfully.c*()*

NV block.c*()*

ID (block 1).c*()*

<span id="page-105-1"></span>**[SWS\_NvM\_00813]** d

*Service ID [hex]* 0x18

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

4

<span id="page-106-0"></span>**[SWS\_NvM\_00814]** dThe job of the function NvM\_RestorePRAMBlockDefaults shall restore the default data to its corresponding permanent RAM block.c*[\(SRS\\_Mem\\_-](#page-22-2)*

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00815]** dThe function NvM\_RestorePRAMBlockDefaults shall take over

<span id="page-106-1"></span>**[SWS\_NvM\_00816]** dThe job of the function NvM\_RestorePRAMBlockDefaults shall load the default data from a ROM block if a ROM block is configured.c*[\(SRS\\_Mem\\_-](#page-22-2)*

<span id="page-106-2"></span>**[SWS\_NvM\_00817]** dThe NvM module's environment shall call the function NvM\_RestorePRAMBlockDefaults to obtain the default data if no ROM block is configured for a NVRAM block and an application callback routine is configured via the parameter Nv

**[SWS\_NvM\_00818]** dThe function NvM\_RestorePRAMBlockDefaults shall return with E\_NOT\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_ DATASET, at least one ROM block is configured and the data index points at a NV

**[SWS\_NvM\_00819]** dThe function NvM\_RestorePRAMBlockDefaults shall set the RAM block state to INVALID/UNCHANGED immediately when the block is success-

**[SWS\_NvM\_00820]** dThe job of the function NvM\_RestorePRAMBlockDefaults shall validate and assume a RAM block to be changed if the requested RAM block is permanent or after explicit synchronization callback (NvMReadRamBlockFromNvCallback) that is called returns E\_OK and the copy process of the default data to RAM was suc-

**[SWS\_NvM\_00821]** dThe job of the function NvM\_RestorePRAMBlockDefaults shall request a recalculation of CRC from a RAM block after the copy process/validation if a

107 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Description* Service to restore the default data to its corresponding permanent RAM block.

the given parameters, queue the request in the job queue and return.c*()*

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

MInitBlockCallback.c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

CRC is configured for this RAM block.c*()*

c*[\(SRS\\_Mem\\_00018\)](#page-22-2)*

*[00018\)](#page-22-2)*

*[00018\)](#page-22-2)*

block.c*()*

cessful .c*()*

fully enqueued.c*()*

M\_00270)

**[SWS\_NvM\_00822]** dThe NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has to

**[SWS\_NvM\_00884]** dIf the block has no ROM default data and no NvMInitBlockCallback configured for it then the function NvM\_RestorePRAMBlockDefaults shall leave

**[SWS\_NvM\_00886]** dIf the block has no default data, it has no InitBlockCallbackFunction configured and the development error detection is enabled then the NvM\_RestorePRAMBlockDefaults API shall report the error NVM\_E\_BLOCK\_WITHOUT\_DE-

**[SWS\_NvM\_00356]** dThe multi block service NvM\_ReadAll shall provide two distinct

• Initialize the management data for all NVRAM blocks (see SWS\_NvM\_00304 ff)

• Copy data to the permanent RAM blocks or call explicit synchronization callback(NvM\_ReadRamBlockFromNvm) for those NVRAM blocks which are con-

**[SWS\_NvM\_00243]** dThe function NvM\_ReadAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

108 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Note: The two functionalities can be implemented in one loop.c*()*

ReadAll until all single block job queues are empty.c*()*

module before it calls the function NvM\_RestorePRAMBlockDefaults.c*()*

ensure that a valid dataset index is selected (pointing to ROM data).

the block status unchanged and return E\_NOT\_OK as result.c*()*

FAULTS error to the Det module.c*()*

<span id="page-107-1"></span>**8.3.3.1 NvM\_ReadAll**

<span id="page-107-2"></span>**[SWS\_NvM\_00460]** d

*Service ID [hex]* 0x0c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

figured accordingly.

c*[\(SRS\\_LIBS\\_08533\)](#page-22-8)*

functionalities.

*Service Name* NvM\_ReadAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_ReadAll (

void )

*Description* Initiates a multi block read request.

<span id="page-107-0"></span>**8.3.3 Asynchronous multi block requests**

**[SWS\_NvM\_00304]** dThe job of the function NvM\_ReadAll shall set each proceeding

**[SWS\_NvM\_00667]** dThe job of the function NvM\_ReadAll shall set the multi block

<span id="page-108-0"></span>**[SWS\_NvM\_00895]** dThe job of the function NvM\_ReadAll shall set the multi block request result to NVM\_REQ\_OK if no NVRAM block processing fails.c*[\(SRS\\_Mem\\_-](#page-22-7)*

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

**[SWS\_NvM\_00244]** dThe job of the function NvM\_ReadAll shall iterate over all user NVRAM blocks, i.e. except for reserved Block Ids 0 (multi block request result) and 1

**[SWS\_NvM\_00245]** dBlocks of management type NVM\_BLOCK\_DATASET shall not be loaded automatically upon start-up. Thus the selection of blocks, which belong to block management type NVM\_BLOCK\_DATASET, shall not be possible for the service

**[SWS\_NvM\_00362]** dThe NvM module shall initiate the recalculation of the RAM CRC for every NVRAM block with a valid permanent RAM block or explicit synchronization callback configured and NvmCalcRamBlockCrc == TRUE during the processing of Nv

If a block processed by the job of the function NvM\_ReadAll has explicit synchronization configured for it then the block owner should provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization 'write' callback

**[SWS\_NvM\_00364]** dThe job of the function NvM\_ReadAll shall treat the data for every recalculated RAM CRC which matches the stored RAM CRC as valid and set the block

Note: This mechanism enables the NVRAM Manager to avoid overwriting of maybe

**[SWS\_NvM\_00246]** dThe job of the function NvM\_ReadAll shall validate the configuration ID by comparing the stored NVRAM configuration ID vs. the compiled NVRAM

**[SWS\_NvM\_00669]** dNvM\_ReadAll: The NVRAM block with the block ID 1 (redundant type with CRC) shall be reserved to contain the stored NVRAM configuration ID.c*()*

**[SWS\_NvM\_00247]** dThe job of the function NvM\_ReadAll shall process the normal runtime preparation for all configured NVRAM blocks in case of configuration ID

109 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

block specific request result for NVRAM blocks in advance.c*()*

(NV configuration ID), beginning with the lowest Block Id.c*()*

request result to NVM\_REQ\_PENDING in advance.c*()*

*[00020\)](#page-22-7)*

failed.

NvM\_ReadAll.c*()*

M\_ReadAll.c*()*

should be successful.

configuration ID.c*()*

match.c*()*

specific request result to NVM\_REQ\_OK.c*()*

still valid RAM data with outdated NV data.

Note:

**[SWS\_NvM\_00670]** dThe job of the function NvM\_ReadAll shall set the error/status information field of the corresponding NVRAM block's administrative block to NVM\_

**[SWS\_NvM\_00305]** dThe job of the function NvM\_ReadAll shall report the extended production error NVM\_E\_REQ\_FAILED to the DEM if the configuration ID cannot be

**[SWS\_NvM\_00671]** dThe job of the function NvM\_ReadAll shall set the error status field of the reserved NVRAM block to NVM\_REQ\_INTEGRITY\_FAILED if the configuration ID cannot be read because of an error detected by one of the subsequent SW layers. The NvM module shall behave in the same way as if a configuration ID mis-

**[SWS\_NvM\_00307]** dThe job of the function NvM\_ReadAll shall set the error/status information field of the reserved NVRAM block with ID 1 to NVM\_REQ\_NOT\_OK in the

**[SWS\_NvM\_00306]** dIn case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the function Nv M\_ReadAll shall not report an extended production error or a production error to the

**[SWS\_NvM\_00672]** dIn case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the function Nv M\_ReadAll shall set the error/status information field in this NVRAM block's adminis-

**[SWS\_NvM\_00673]** dNvM\_ReadAll: In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, NVM module shall update the configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID. The NvM module shall

**[SWS\_NvM\_00248]** dThe job of the function NvM\_ReadAll shall ignore a configuration

**[SWS\_NvM\_00249]** dThe job of the function NvM\_ReadAll shall process an extended runtime preparation for all blocks which are configured with NvMResistantToChanged Sw == FALSE and NvMDynamicConfiguration == TRUE and configuration ID mismatch

**[SWS\_NvM\_00674]** dThe job of the function NvM\_ReadAll shall process the normal runtime preparation of all NVRAM blocks when they are configured with NvMResistant ToChangedSw == TRUE and NvMDynamicConfiguration == TRUE and if a configura-

**[SWS\_NvM\_00314]** dThe job of the function NvM\_ReadAll shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write

110 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

ID mismatch and behave normal if NvMDynamicConfiguration == FALSE.c*()*

Note: For more information on NvMDynamicConfiguration, see chapter [10.2.2.](#page-156-1)

read because of an error detected by one of the subsequent SW layers.c*()*

REQ\_OK in case of configuration ID match.c*()*

match was detected.c*()*

DEM.c*()*

occurs.c*()*

tion ID mismatch occurs.c*()*

case of configuration ID mismatch.c*()*

trative block to NVM\_REQ\_NV\_INVALIDATED.c*()*

behave the same way as if the configuration ID matched.c*()*

protected if that block is valid and with consistent data. This write protection cannot be

**[SWS\_NvM\_00315]** dThe job of the function NvM\_ReadAll shall only invalidate a NVRAM block of management type NVM\_BLOCK\_REDUNDANT if both NV blocks

**[SWS\_NvM\_00718]** dThe NvM module's environment shall use the multi block request NvM\_ReadAll to load and validate the content of configured permanent RAM or to do the explicit synchronization for configured blocks during start-up [SWS\_NvM\_00091].c

**[SWS\_NvM\_00118]** dThe job of the function NvM\_ReadAll shall process only the permanent RAM blocks or call explicit synchronization callback (NvM\_ReadRamBlock FromNvm) for blocks which are configured with NvmSelectBlockForReadall == TRUE.c

**[SWS\_NvM\_00287]** dThe job of the function NvM\_ReadAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_ReadAll (NvMSelectBlockForReadAll is checked) and

**[SWS\_NvM\_00308]** dThe job of the function NvM\_ReadAll shall restore the default data to the corresponding RAM blocks either if configured by the parameter NvMRom BlockDataAddress or by the parameter NvMInitBlockCallback, and set the error/status field in the administrative block to NVM\_REQ\_RESTORED\_DEFAULTS when process-

**[SWS\_NvM\_00309]** dWhen executing the extended runtime preparation, the job of the function NvM\_ReadAll shall treat the affected NVRAM blocks as invalid or blank in order to allow rewriting of blocks configured with NVM\_BLOCK\_WRITE\_ONCE ==

**[SWS\_NvM\_00310]** dThe job of the function NvM\_ReadAll shall update the configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID, mark the NVRAM block to be written during Nv M\_WriteAll and request a CRC recalculation if a configuration ID mismatch occurs and

**[SWS\_NvM\_00311]** dThe NvM module shall allow applications to send any request for the reserved NVRAM Block ID 1 if (and only if) NvMDynamicConfiguration is set to

**[SWS\_NvM\_00312]** dThe NvM module shall not send a request for invalidation of the reserved configuration ID NVRAM block to the underlying layer, unless requested so by the application. This shall ensure that the NvM module's environment can rely on this block to be only invalidated at the first start-up of the ECU or if desired by the

111 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

if the NVRAM block is configured with NvMDynamicConfiguration == TRUE.c*()*

TRUE, including NvM\_WriteBlock and NvM\_WritePRAMBlock.c*()*

which has not been read during processing of the NvM\_ReadAll job.c*()*

cleared by NvM\_SetBlockProtection.c*()*

ing the extended runtime preparation.c*()*

have been invalidated.c*()*

*()*

*()*

TRUE.c*()*

application.c*()*

**[SWS\_NvM\_00313]** dIn case of a Configuration ID match, the job of the function Nv M\_ReadAll shall not automatically write to the Configuration ID block stored in the

**[SWS\_NvM\_00288]** dThe job of the function NvM\_ReadAll shall initiate a read attempt on the second NV block for each NVRAM block of type NVM\_BLOCK\_REDUNDANT [SWS\_NvM\_00118], where the read attempt of the first block fails (see also SWS\_Nv

**[SWS\_NvM\_00290]** dThe job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the job has successfully copied the corresponding

**[SWS\_NvM\_00342]** dThe job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports MEMIF\_BLOCK\_

**[SWS\_NvM\_00676]** dThe job of the function NvM\_ReadAll shall report no error to the

**[SWS\_NvM\_00360]** dThe job of the function NvM\_ReadAll shall set the block specific

• - NvMRomBlockDataAddress is not configured (no ROM block with default data

**[SWS\_NvM\_00677]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_ INTEGRITY\_FAILED to the DEM if the MemIf reports MEMIF\_BLOCK\_INCONSIS-

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that

**[SWS\_NvM\_00361]** dThe job of the function NvM\_ReadAll shall set the block specific

• - NvMRomBlockDataAddress is not configured (no ROM block with default data

112 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by MemIf.

• - NvMInitBlockCallback is not configured (no init callback) for the block.

• - NvMInitBlockCallback is not configured (no init callback) for the block.

reserved NVRAM block 1.c*()*

NV block from NV memory to RAM.c*()*

is available) for the block and

request result to NVM\_REQ\_NOT\_OK if:

is available) for the block and

• - the MemIf reports MEMIF\_JOB\_FAILED and

DEM if the MemIf reports MEMIF\_BLOCK\_INVALID.c*()*

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

• - the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

M\_00531).c*()*

INVALID.c*()*

c*()*

c*()*

TENT.c*()*

**[SWS\_NvM\_00678]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00291]** dThe job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the corresponding block management type is NVM\_ BLOCK\_REDUNDANT and the function has successfully copied one of the NV blocks

**[SWS\_NvM\_00292]** dThe job of the function NvM\_ReadAll shall request a CRC recalculation over the RAM block data after the copy process SWS\_NvM\_00180 if the NV block is configured with CRC, , i.e. if NvMCalRamBlockCrC == TRUE for the NV

**[SWS\_NvM\_00293]** dThe job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set

• - if the recalculated CRC is not equal to the CRC stored in NV memory and if the

• - if the blocks are marked as invalid (MemIf reports MEMIF\_BLOCK\_INVALID)

**[SWS\_NvM\_00679]** dThe job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_

**[SWS\_NvM\_00680]** dNvM\_ReadAll: If the read request passed to the underlying layer fails and there are no default values available, the job shall leave the RAM blocks

**[SWS\_NvM\_00294]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_IN-

**[SWS\_NvM\_00295]** dThe job of the function NvM\_ReadAll shall set a block specific

• - NvMRomBlockDataAddress is not configured (no ROM block with default data

113 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

• - NvMInitBlockCallback is not configured (no init callback) for the block.

the corresponding request result to NVM\_REQ\_RESTORED\_DEFAULTS):

FAILED to the DEM, if the MemIf reports MEMIF\_JOB\_FAILED.c*()*

from NV memory to RAM.c*()*

• default values are available, or

and the default values are available.

INCONSISTENT) and if the default values are available.c*()*

TEGRITY\_FAILED to the DEM if a CRC mismatch occurs.c*()*

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

• - a CRC mismatch occurs and

is available) for the block and

block.c*()*

•

invalid.c*()*

c*()*

c*()*

**[SWS\_NvM\_00302]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_REQ\_ FAILED to the DEM if the referenced NVRAM Block is not configured with CRC and

**[SWS\_NvM\_00301]** dThe job of the function NvM\_ReadAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing (or individual job)

<span id="page-113-0"></span>**[SWS\_NvM\_00281]** dIf configured by NvMSingleBlockCallback, the job of the function NvM\_ReadAll shall call the single block callback after having completely processed a NVRAM block. For the last block, NvMSingleBlockCallback (if configured) is called

Note: The idea behind using the single block callbacks also for NvM\_ReadAll is to

If the RTE is initialized after or during the asynchronous NvM\_ReadAll, all or some of these RTE events will get lost because they are overwritten during the RTE initialization

After its initialization, the RTE can use the "surviving" RTE events to start software

For those RTE events that got lost during the initialization: the RTE will start those software components and the software components either query the status of the NV block they want to access or request that NV block to be read. This is exactly the same

**[SWS\_NvM\_00251]** dThe job of the function NvM\_ReadAll shall mark a NVRAM block as "valid/unmodified" if NV data has been successfully loaded to the RAM Block.c*()*

**[SWS\_NvM\_00367]** dThe job of the function NvM\_ReadAll shall set a RAM block to valid and assume it to be changed if the job has successfully copied default values to

**[SWS\_NvM\_00719]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00968]** dThe job of the function NvM\_ReadAll shall set the block specific

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

114 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

A single-block callback issued from an NvM\_ReadAll will result in an RTE event.

components even before the complete NvM\_ReadAll has been finished.

behavior if the single-block callbacks would not be used in NvM\_ReadAll.

the corresponding job process has failed.c*()*

speed up the software initialization process:

fails.c*()*

is considered as failed.

(see SWS\_Rte\_2536).

the corresponding RAM.c*()*

module before it calls the function NvM\_ReadAll.c*()*

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

available) for the block and

The DEM shall already be able to accept error notifications.

• the extended runtime preparation is executed for the block

before MultiBlockCallback.c*()*

• NvMInitBlockCallback is not configured (no init callback) for the block.

**[SWS\_NvM\_00970]** dThe multi block service NvM\_ReadAll shall only be provided by

<span id="page-114-3"></span>**[SWS\_NvM\_00018]** dThe job of the function NvM\_WriteAll shall synchronize the contents of permanent RAM blocks to their corresponding NV blocks or call explicit syn-

**[SWS\_NvM\_00733]** dIf NVRAM block ID 1 (which holds the configuration ID of the memory layout) is marked as "to be written during NvM\_WriteAll", the job of the function NvM\_WriteAll shall write this block in a final step (last write operation) to prevent memory layout mismatch in case of a power loss failure during write operation.c*()*

**[SWS\_NvM\_00254]** dThe function NvM\_WriteAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

**[SWS\_NvM\_00549]** dThe job of the function NvM\_ WriteAll shall set each proceeding block specific request result for NVRAM blocks and the multi block request result to

<span id="page-114-2"></span>**[SWS\_NvM\_00896]** dThe job of the function NvM\_WriteAll shall set the multi block request result to NVM\_REQ\_OK if no NVRAM block processing fails.c*[\(SRS\\_Mem\\_-](#page-22-7)*

115 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

chronization callback (NvM\_WriteRamBlockToNvm) on shutdown.c*()*

•

the NvM master.c*()*

<span id="page-114-0"></span>**8.3.3.2 NvM\_WriteAll**

<span id="page-114-1"></span>**[SWS\_NvM\_00461]** d

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

c*[\(SRS\\_LIBS\\_08535\)](#page-22-9)*

*Service Name* NvM\_WriteAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_WriteAll (

void )

*Description* Initiates a multi block write request.

WriteAll until all single block job queues are empty.c*()*

NVM\_REQ\_PENDING in advance.c*()*

*[00020\)](#page-22-7)*

c*()*

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

**[SWS\_NvM\_00252]** dThe job of the function NvM\_WriteAll shall process only the permanent RAM blocks or call explicit synchronization callback (NvM\_WriteRamBlockTo Nvm) for all blocks for which the corresponding NVRAM block parameter NvMSelect

**[SWS\_NvM\_00432]** dThe job of the function NvM\_WriteAll shall check the write-

**[SWS\_NvM\_00682]** dThe job of the function NvM\_WriteAll shall check the "valid/mod-

**[SWS\_NvM\_00433]** dThe job of the function NvM\_WriteAll shall only write the content of a RAM block to its corresponding NV block for non write-protected NVRAM blocks.c

**[SWS\_NvM\_00474]** dThe job of the function NvM\_WriteAll shall correct the redundant data (if configured) if the redundancy has been lost. In this case the job of the function NvM\_WriteAll shall ignore write protection for this block in order to be able to repair it.c

Note: If NvM implementation detects loss of redundancy during read operation the user (application) should ensure that redundant block is read (e.g. during NvM\_ReadAll by configuring the block to be read during NvM\_ReadAll). If the block is not read then the

**[SWS\_NvM\_00434]** dThe job of the function NvM\_WriteAll shall skip every write-

**[SWS\_NvM\_00750]** dThe job of the function NvM\_WriteAll shall skip every locked

<span id="page-115-0"></span>**[SWS\_NvM\_00854]** dThe job of the function NvM\_WriteAll shall skip an NVRAM block if the NvMBlockUseCRCCompMechanism attribute is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a

**[SWS\_NvM\_00298]** dThe job of the function NvM\_WriteAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_WriteAll (NvMSelectBlockForWriteAll is checked) and

**[SWS\_NvM\_00339]** dIn case of NVRAM block management type NVM\_BLOCK\_ DATASET, the job of the function NvM\_WriteAll shall copy only the RAM block to the corresponding NV block which is selected via the data index in the administrative

116 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

which has not been written during processing of the NvM\_WriteAll job.c*()*

failed.

*()*

*()*

block.c*()*

BlockForWriteAll is configured to true.c*()*

protection for each RAM block in advance.c*()*

ified" state for each RAM block in advance.c*()*

NVM will not be able to correct the redundant block's data.

loss of redundancy has been detected.c*[\(SRS\\_Mem\\_00136\)](#page-23-7)*

protected NVRAM block without error notification.c*()*

NVRAM block without error notification.c*()*

**[SWS\_NvM\_00253]** dThe job of the function NvM\_WriteAll shall request a CRC recalculation and renew the CRC from a NVRAM block before writing the data if a CRC is

**[SWS\_NvM\_00296]** dThe job of the function NvM\_WriteAll shall check the number of write retries by a write retry counter to avoid infinite loops. Each unsuccessful result reported by the MemIf module shall be followed by an increment of the retry counter.c

**[SWS\_NvM\_00683]** dThe job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK if the write retry counter becomes greater than

**[SWS\_NvM\_00684]** dThe job of the function NvM\_WriteAll shall report NVM\_E\_REQ\_ FAILED to the DEM if the write retry counter becomes greater than the configured

**[SWS\_NvM\_00762]** dThe job of the function NvM\_WriteAll shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block management

**[SWS\_NvM\_00763]** dIf the processed NVRAM block is of type NVM\_BLOCK\_REDUN-DANT the job of the function NvM\_WriteAll shall start to copy the data of the RAM block to NV block which has \_not\_ been read during the jobs started by NvM\_ReadBlock, Nv M\_ReadPRAMBlock or NvM\_ReadAll then continue to copy the other NV block.c*()*

**[SWS\_NvM\_00337]** dThe job of the function NvM\_WriteAll shall set the single block request result to NVM\_REQ\_OK if the processed NVRAM block is of type NVM\_BLOCK\_ REDUNDANT and at least one of the NV blocks has been written successfully.c*()*

<span id="page-116-0"></span>**[SWS\_NvM\_00238]** dThe job of the function NvM\_WriteAll shall complete the job in a non-destructive way for the NVRAM block currently being processed if a cancellation

**[SWS\_NvM\_00237]** dThe NvM module shall set the multi block request result to NVM\_

**[SWS\_NvM\_00685]** dNvM\_WriteAll: The NvM module shall anyway report the error

**[SWS\_NvM\_00318]** dThe job of the function NvM\_WriteAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

**[SWS\_NvM\_00329]** dIf the job of the function NvM\_WriteAll has successfully written data to NV memory for a NVRAM block configured with NvMWriteBlockOnce == TRUE, the job shall immediately set the corresponding write protection flag in the administra-

117 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.c*()*

of NvM\_WriteAll is signaled by a call of NvM\_CancelWriteAll.c*()*

REQ\_CANCELED in case of cancellation of NvM\_WriteAll.c*()*

code condition, due to a failed NVRAM block write, to the DEM.c*()*

the configured NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES.c*()*

NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES.c*()*

configured for this NVRAM block.c*()*

*()*

fails.c*()*

failed.

tive block.c*()*

**[SWS\_NvM\_00720]** dThe NvM module's environment shall have initialized the NvM

No other multiblock request shall be pending when the NvM module's environment calls

Note: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the NvM\_

**[SWS\_NvM\_00971]** dThe multi block service NvM\_WriteAll shall only be provided by

<span id="page-117-1"></span>**[SWS\_NvM\_00019]** dThe function NvM\_CancelWriteAll shall cancel a running NvM\_ WriteAll request. It shall terminate the NvM\_WriteAll request in a way that the data consistency during processing of a single NVRAM block is not compromisedc*[\(SRS\\_-](#page-24-13)*

**[SWS\_NvM\_00232]** dThe function NvM\_CancelWriteAll shall signal the request to the

**[SWS\_NvM\_00233]** dThe function NvM\_CancelWriteAll shall be without any effect if

**[SWS\_NvM\_00234]** dThe function NvM\_CancelWriteAll shall treat multiple requests to cancel a running NvM\_WriteAll request as one request, i.e. subsequent requests will

**[SWS\_NvM\_00235]** dThe request result of the function NvM\_CancelWriteAll shall be

118 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

implicitly given by the result of the NvM\_WriteAll request to be canceled.c*()*

module before it calls the function NvM\_WriteAll.c*()*

WriteAll service may call NvM\_InvalidateNvBlock in advance.

the function NvM\_WriteAll.

<span id="page-117-0"></span>**8.3.3.3 NvM\_CancelWriteAll**

*Service Name* NvM\_CancelWriteAll

*Syntax* void NvM\_CancelWriteAll ( void )

*Description* Service to cancel a running NvM\_WriteAll request.

the NvM master.c*()*

<span id="page-117-2"></span>**[SWS\_NvM\_00458]** d

*Service ID [hex]* 0x0a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

NvM module and return.c*()*

*[Mem\\_08540\)](#page-24-13)*

be ignored.c*()*

c*[\(SRS\\_Mem\\_08558,](#page-25-6) [SRS\\_Mem\\_08540\)](#page-24-13)*

no NvM\_WriteAll request is pending.c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**[SWS\_NvM\_00236]** dThe function NvM\_CancelWriteAll shall only modify the error/status attribute field of the pending blocks to NVM\_REQ\_CANCELED and for the currently written block after the processing of a single NVRAM block is finished to NVM\_REQ\_

**[SWS\_NvM\_00716]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00420]** dThe function NvM\_CancelWriteAll shall signal the NvM module and shall not be queued, i.e. there can be only one pending request of this type.c*()*

<span id="page-118-2"></span>**[SWS\_NvM\_00856]** dIf auto validation is configured for an NVRAM Block (NvMBlock UseAutoValidation == TRUE), the function NvM\_ValidateAll shall set the RAM Block

<span id="page-118-3"></span>**[SWS\_NvM\_00857]** dFor blocks which meet the conditions of SWS\_NvM\_00856 and in addition have CRC calculation in RAM configured the function NvM\_ValidateAll shall request the recalculation of CRC in the background, i.e. the CRC recalculation shall

<span id="page-118-4"></span>**[SWS\_NvM\_00858]** dThe function NvM\_ValidateAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested NvM\_ValidateAll function until all single block job queues are empty.c*[\(SRS\\_Mem\\_-](#page-23-10)*

<span id="page-118-5"></span>**[SWS\_NvM\_00859]** dThe NvM module's environment shall have initialized the NvM

<span id="page-118-6"></span>**[SWS\_NvM\_00860]** dThe job of the function NvM\_ValidateAll shall process only the permanent RAM blocks or call explicit synchronization callback (NvM\_WriteRamBlock

119 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

module before it calls the function NvM\_ValidateAll.c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

OK or NVM\_REQ\_NOT\_OK depending on the success of the write operation.c*()*

module before it calls the function function NvM\_CancelWriteAll.c*()*

<span id="page-118-0"></span>**8.3.3.4 NvM\_ValidateAll**

*Service ID [hex]* 0x19

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

*[00137\)](#page-23-10)*

*Service Name* NvM\_ValidateAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_ValidateAll (

void )

*Description* Initiates a multi block validation request.

status to "VALID / CHANGED".c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

be processed by the NvM\_MainFunction.c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

<span id="page-118-1"></span>**[SWS\_NvM\_00855]** d

ToNvm) for all blocks for which the corresponding NVRAM Block parameter NvMBlock

<span id="page-119-1"></span>**[SWS\_NvM\_00861]** dThe job of the function NvM\_ValidateAll shall set each proceeding block specific request result for NVRAM blocks and the multi block request result to

<span id="page-119-2"></span>**[SWS\_NvM\_00862]** dThe job of the function NvM\_ValidateAll shall set the block specific request result to NVM\_REQ\_OK if the RAM block was successfully validated.c

*Description* The function initiates a multi block first initialization request. The job of the function does not

For each processed block, the job of the function will either write it with default data (if it is not of type DATASET and it has default data) or invalidate the block (if it is of type

The term "default data" means the data from the ROM block (if any) or the one provided

If NvM\_FirstInitAll is called after NvM\_ReadAll, then an inconsistency between the Nv M user's expectation of RAM block contents and the actual RAM block contents can occur. Even worse, also concurrent writes to the RAM block content from NvM user side and NvM\_FirstInitAll could occur. Hence, calling NvM\_FirstInitAll after NvM\_Read

**[SWS\_NvM\_00912]** dThe job of the function NvM\_FirstInitAll shall also process the block with ID 1 (which holds the configuration ID of the NvM module), if this block has

120 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

been configured to be processed by it and dynamic configuration is enabled.c*()*

care if a block exists in the non-volatile memory or not OR if it is valid (i.e. not corrupted) or not,

UseAutoValidation is configured to true.c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

NVM\_REQ\_PENDING in advance.c*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

*[\(SRS\\_Mem\\_00137\)](#page-23-10)*

<span id="page-119-0"></span>**8.3.3.5 NvM\_FirstInitAll**

*Service ID [hex]* 0x14

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

DATASET or without default data).

All should generally be avoided.

c*()*

*Service Name* NvM\_FirstInitAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_FirstInitAll ( void )

when processing it.

inside the InitBlockCallback (if any) by the related block owner.

In light of the above, the following requirements apply:

**[SWS\_NvM\_91001]** d

**[SWS\_NvM\_00913]** dIf a block of type NATIVE that is processed by the NvM\_FirstInit

**[SWS\_NvM\_00914]** dIf a NATIVE block that is processed by the NvM\_FirstInitAll has neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon processing, its RAM block state

**[SWS\_NvM\_00915]** dIf a NATIVE block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and the block has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data, just like for

**[SWS\_NvM\_00916]** dIf a block of type REDUNDANT that is processed by the NvM\_ FirstInitAll has default data, both block instances shall be written with that default data.c

**[SWS\_NvM\_00917]** dIf a REDUNDANT block that is processed by the NvM\_FirstInit All has neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon processing, its RAM

**[SWS\_NvM\_00918]** dIf a REDUNDANT block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and the block has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data,

**[SWS\_NvM\_00919]** dIf a block of type NATIVE that is processed by the NvM\_FirstInit All does not have default data, the block shall be invalidated using the same mechanism

**[SWS\_NvM\_00920]** dIf a block of type REDUNDANT that is processed by the NvM\_ FirstInitAll does not have default data, both block instances shall be invalidated using

**[SWS\_NvM\_00921]** dIf a NATIVE block that is processed by the NvM\_FirstInitAll has only the Init Callback configured and the return value of the callback is not E\_OK then

**[SWS\_NvM\_00922]** dIf a REDUNDANT block that is processed by the NvM\_FirstInit All has only the Init Callback configured and the return value of the callback is not E\_ OK then the job of the function NvM\_FirstInitAll shall invalidate both instances of the

Note: An Init Callback returning something else than E\_OK is interpreted as a runtime decision of the block owner not to provide default data via this callback. In this case, in

**[SWS\_NvM\_00923]** dThe job of the function NvM\_FirstInitAll shall invalidate all blocks that are of type DATASET and that have been configured to be processed by it.c*()*

121 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

just like for the processing of a NvM\_RestoreBlockDefaults request.c*()*

the same mechanism as for NvM\_InvalidateNvBlock.c*()*

the job of the function NvM\_FirstInitAll shall invalidate the block.c*()*

order for the state of the block not to remain ambiguous, it is invalidated.

All has default data, the NV block shall be written with its default data.c*()*

the processing of a NvM\_RestoreBlockDefaults request.c*()*

shall be left untouched.c*()*

block state shall be left untouched.c*()*

as for NvM\_InvalidateNvBlock.c*()*

*()*

block.c*()*

**[SWS\_NvM\_00924]** dThe job of the function NvM\_FirstInitAll shall invalidate all NV block instances of a block of type DATASET, if the block was configured to be processed

**[SWS\_NvM\_00925]** dIf the writing of a block of type NATIVE with its default data fails, the job of the function NvM\_FirstInitAll shall set the request result to NVM\_REQ\_NOT\_

**[SWS\_NvM\_00926]** dIf the writing of a block of type REDUNDANT with its default data fails for both instances, the job of the function NvM\_FirstInitAll shall set the request

**[SWS\_NvM\_00927]** dIf the invalidation of a block of type NATIVE fails, the job of the

**[SWS\_NvM\_00928]** dIf the invalidation of a block of type REDUNDANT fails for at least one of the two block instances, the job of the function NvM\_FirstInitAll shall set

Note: Since the purpose of the FirstInitAll is to have all selected NvM blocks in a well defined state (either written successfully with the default data or invalidated), if one of the two duplicates of the REDUNDANT block was not invalidated successfully, this has to be known. This is not like the "write" case (see requirements SWS\_NvM\_00284 and

**[SWS\_NvM\_00929]** dIf the invalidation of a block of type DATASET fails for at least one of its NV block instances then the job of the function NvM\_FirstInitAll shall set the

Note: Since the purpose of the FirstInitAll is to have all selected NvM blocks in a well defined state if at least one of the NV block instances of the DATASET block was not invalidated successfully, this has to be known. The NvM\_FirstInitAll processing of blocks of type DATASET implies invalidating all NV block instances of all processed

**[SWS\_NvM\_00930]** dBlocks without permanent RAM block and without explicit syn-

**[SWS\_NvM\_00931]** dThe write protection status of a block shall be completely ignored

Note: The block write protection needs to be handled by the caller of the NvM\_FirstInit All or by the block owner (which should know about the execution of the NvM\_FirstInit All function and related job). This is due to the fact that, upon successful completion of the job of the NvM\_FirstInitAll, all selected blocks should have a well known and well

**[SWS\_NvM\_00932]** dThe write block once functionality shall not be triggered by NvM\_

122 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

chronization can be configured to be processed by the NvM\_FirstInitAll.c*()*

function NvM\_FirstInitAll shall set the request result to NVM\_REQ\_NOT\_OK.c*()*

by it.c*()*

OK.c*()*

result to NVM\_REQ\_NOT\_OK.c*()*

the request result to NVM\_REQ\_NOT\_OK.c*()*

SWS\_NvM\_00274 for more details).

blocks of type DATASET.

defined state.

FirstInitAll.c*()*

request result to NVM\_REQ\_NOT\_OK.c*()*

by the NvM\_FirstInitAll functionality.c*()*

Note: The reason behind this is to allow the blocks that are Write Once Only to be written via the NvM\_WriteBlock API with valid values, after being initialized by the job

**[SWS\_NvM\_00933]** dThe locked status of a block shall be completely ignored by the

Note: The block locking needs to be handled by the caller of the NvM\_FirstInitAll or by the block owner (which should know about the execution of the NvM\_FirstInitAll function and related job). This is due to the fact that, upon successful completion of the job of the NvM\_FirstInitAll, all selected blocks should have a well known and well

**[SWS\_NvM\_00934]** dIf a block that has either permanent RAM or explicit synchronization has been successfully written into the non-volatile memory by the job of the function NvM\_FirstInitAll then its RAM block state shall be set to VALID / UNCHANGED.c

**[SWS\_NvM\_00935]** dIf a block that has either permanent RAM or explicit synchronization has been successfully invalidated by the job of the function NvM\_FirstInitAll then

**[SWS\_NvM\_00936]** dThe job of the function NvM\_FirstInitAll shall not be started while there are single block requests that need to be processed by the NvM module.c*()*

**[SWS\_NvM\_00937]** dThe job of the function NvM\_FirstInitAll, once started, shall not be interrupted by any single block requests except write requests for immediate blocks.c*()*

**[SWS\_NvM\_00938]** dIf the NvM module is not initialized and the function NvM\_FirstInit All is called, it shall report the Det error NVM\_E\_UNINIT and return without performing

**[SWS\_NvM\_00939]** dIf a multi block operation is PENDING and the function NvM\_ FirstInitAll is called, it shall report the Det error NVM\_E\_BLOCK\_PENDING and return

Note: The error NVM\_E\_BLOCK\_PENDING is used to indicate that another multiblock operation is accepted but not completed by NvM. This is due to the fact that the NvM

**[SWS\_NvM\_00940]** dThe job of the function NvM\_FirstInitAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

123 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

module can only accept and process one multiblock operation at a time.

of the function NvM\_FirstInitAll.

NvM\_FirstInitAll functionality.c*()*

its RAM block state shall be left untouched.c*()*

without performing any other activities.c*()*

defined state.

any other activities.c*()*

fails.c*()*

failed.

*()*

<span id="page-123-0"></span>**8.3.3.6 Callback notifications**

*Service Name* NvM\_JobEndNotification

*Syntax* void NvM\_JobEndNotification ( void )

**[SWS\_NvM\_00462]** d

*Service ID [hex]* 0x11

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

polling).c*()*

uration parameters.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

• Read finished & OK

• Write finished & OK

• Erase finished & OK

tion) to signal end of job state with or without error.c*()*

**8.3.3.6.1 NVRAM Manager job end notification without error**

underlying memory abstraction to signal end of job without error.

Note: Successful job end notification of the memory abstraction:

JobEndNotification if polling mode is disabled via NvMPollingMode.c*()*

**[SWS\_NvM\_00438]** dThe NvM module shall provide callback functions to be used by the underlying memory abstraction (EEPROM abstraction / FLASH EEPROM Emula-

*Description* Function to be used by the underlying memory abstraction to signal end of job without error.

**[SWS\_NvM\_00111]** dThe callback function NvM\_JobEndNotification is used by the

This routine might be called in interrupt context, depending on the calling function. All memory abstraction modules should be configured to use the same mode (callback/

**[SWS\_NvM\_00440]** dThe NvM module shall only provide the callback function NvM\_

Note: The function NvM\_JobEndNotification is affected by the common [10.2.2](#page-156-1) config-

124 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**8.3.3.6.2 NVRAM Manager job end notification with error**

*Description* Function to be used by the underlying memory abstraction to signal end of job with error.

**[SWS\_NvM\_00112]** dThe callback function NvM\_JobErrorNotification is to be used by

This routine might be called in interrupt context, depending on the calling function. All memory abstraction modules should be configured to use the same mode (callback/

**[SWS\_NvM\_00441]** dThe NvM module shall only provide the callback function NvM\_

Note: The function NvM\_Job ErrorNotification is affected by the common [10.2.2](#page-156-1) con-

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

125 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

JobErrorNotification if polling mode is disabled via NvMPollingMode.c*()*

the underlying memory abstraction to signal end of job with error.

• Note: Unsuccessful job end notification of the memory abstraction:

<span id="page-124-1"></span>**[SWS\_NvM\_00463]** d

*Service ID [hex]* 0x12

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_Mem\\_00125\)](#page-23-12)*

polling).

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

• Read aborted or failed

• Write aborted or failed

• Erase aborted or failed

figuration parameters.

<span id="page-124-0"></span>**8.4 Scheduled functions**

*Service Name* NvM\_JobErrorNotification

*Syntax* void NvM\_JobErrorNotification ( void )

<span id="page-125-0"></span>**[SWS\_NvM\_00464]** d

*Service ID [hex]* 0x0e

the NvM module jobs.c*()*

DONE" signal.c*()*

service.c*()*

further job processing is possible.c*()*

*Available via* SchM\_NvM.h

*Service Name* NvM\_MainFunction

*Syntax* void NvM\_MainFunction ( void )

*Description* Service for performing the processing of the NvM jobs.

c*[\(SRS\\_BSW\\_00425,](#page-21-4) [SRS\\_BSW\\_00373,](#page-20-1) [SRS\\_BSW\\_00172\)](#page-19-3)*

cessed the immediate priority request [SWS\_NvM\_00182].c*()*

check the status of the requested job sent to the lower layer.c*()*

**[SWS\_NvM\_00256]** dThe function NvM\_MainFunction shall perform the processing of

**[SWS\_NvM\_00333]** dThe function NvM\_MainFunction shall perform the CRC recalcu-

**[SWS\_NvM\_00334]** dThe NvM module shall only start writing of a block (i.e. hand over the job to the lower layers) after CRC calculation for this block has been finished.c*()*

**[SWS\_NvM\_00257]** dThe NvM module shall only do/start job processing, queue management and CRC recalculation if the NvM\_Init function has internally set an "INIT

**[SWS\_NvM\_00258]** dThe function NvM\_MainFunction shall restart a destructively canceled request caused by an immediate priority request after the NvM module has pro-

**[SWS\_NvM\_00259]** dThe function NvM\_MainFunction shall supervise the immediate priority queue (if configured) regarding the existence of immediate priority requests.c*()*

**[SWS\_NvM\_00346]** dIf polling mode is enabled, the function NvM\_MainFunction shall

**[SWS\_NvM\_00347]** dIf callback routines are configured, the function NvM\_MainFunction shall call callback routines to the upper layer after completion of an asynchronous

**[SWS\_NvM\_00350]** dIn case of processing an NvM\_WriteAll multi block request, the function NvM\_MainFunction shall not call callback routines to the upper layer as long as the service MemIf\_GetStatus returns MEMIF\_BUSY\_INTERNAL for the reserved device ID MEMIF\_BROADCAST\_ID [\[6\]](#page-14-8). For this purpose (status is MEMIF\_BUSY\_IN-TERNAL), the function NvM\_MainFunction shall cyclically poll the status of the Memory Hardware Abstraction independent of being configured for polling or callback mode.c*()*

**[SWS\_NvM\_00349]** dThe function NvM\_MainFunction shall return immediately if no

126 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

lation if requested for a NVRAM block in addition to SWS\_NvM\_00256.c*()*

memory abstraction module selected by the

underlying memory abstraction module selected by

underlying memory abstraction module selected by

underlying memory abstraction module selected by

memory abstraction module selected by the

memory abstraction module selected by the

memory abstraction module selected by the

parameter DeviceIndex.

the parameter DeviceIndex.

the parameter DeviceIndex.

the parameter DeviceIndex.

parameter DeviceIndex.

parameter DeviceIndex.

parameter DeviceIndex.

<span id="page-126-0"></span>**8.5 Expected interfaces**

ual NV block

c*()*

vidual NV block

<span id="page-126-1"></span>**8.5.1 Mandatory Interfaces**

c*[\(SRS\\_BSW\\_00383,](#page-20-2) [SRS\\_BSW\\_00384\)](#page-21-5)*

<span id="page-126-2"></span>**8.5.2 Optional Interfaces**

tionality of the module.

ality of the module.

<span id="page-126-3"></span>**[SWS\_NvM\_00465]** d

context to which its functionality is mapped:

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_NvM\_00969]** dThe NvM shall call the expected interface in the same partition

• The master partition for all general functionality, not directly related to an individ-

• The corresponding satellite partition for all functionality directly related to an indi-

The following table defines all interfaces which are required to fulfill the core function-

MemIf\_Cancel MemIf.h Invokes the "Cancel" function of the underlying

MemIf\_GetJobResult MemIf.h Invokes the "GetJobResult" function of the

MemIf\_InvalidateBlock MemIf.h Invokes the "InvalidateBlock" function of the

MemIf\_Read MemIf.h Invokes the "Read" function of the underlying

MemIf\_Write MemIf.h Invokes the "Write" function of the underlying

The following table defines all interfaces which are required to fulfill an optional func-

127 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

MemIf\_EraseImmediateBlock MemIf.h Invokes the "EraseImmediateBlock" function of the

MemIf\_GetStatus MemIf.h Invokes the "GetStatus" function of the underlying

Length data bytes, with SAE J1850 parameters

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

<span id="page-127-1"></span>**[SWS\_NvM\_00466]** d

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00383,](#page-20-2) [SRS\\_BSW\\_00384\)](#page-21-5)*

not fixed because they are configurable.

block requests (including NvM\_CancelWriteAll).c*()*

<span id="page-127-0"></span>**8.5.3 Configurable interfaces**

the callback routine.c*()*

Crc\_CalculateCRC16 Crc.h This service makes a CRC16 calculation on Crc\_

Crc\_CalculateCRC32 Crc.h This service makes a CRC32 calculation on Crc\_

Crc\_CalculateCRC8 Crc.h This service makes a CRC8 calculation on Crc\_

Det\_ReportError Det.h Service to report development errors.

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

In this chapter, all interfaces are listed for which the target function can be configured. The target function is usually a callback function. The names of these interfaces are

<span id="page-127-2"></span>**[SWS\_NvM\_00113]** dThe notification of a caller via an asynchronous callback routine

**[SWS\_NvM\_00740]** dIf a callback is configured for a NVRAM block, every asynchronous block request to the block itself shall be terminated with an invocation of

**[SWS\_NvM\_00742]** dIf no callback is configured for a NVRAM block, there shall be no asynchronous notification of the caller in case of an asynchronous block request.c*()*

**[SWS\_NvM\_00260]** dA common callback entry (NvMMultiBlockCallback) which is not bound to any NVRAM block shall be optionally configurable for all asynchronous multi

128 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

(NvMSingleBlockCallback) shall be optionally configurable for all NV blocks.c*()*

Note: For more information on NvMSingleBlockCallback, see chapter [10.2.3.](#page-163-0)

Length data bytes.

Length data bytes.

**8.5.3.0.1 Single block job end notification**

*Service Name* NvM\_SingleBlockCallbackFunction

)

has been finished.

c*[\(SRS\\_BSW\\_00457,](#page-22-10) [SRS\\_BSW\\_00360,](#page-20-3) [SRS\\_BSW\\_00333\)](#page-20-4)*

*Syntax* Std\_ReturnType NvM\_MultiBlockCallbackFunction (

[NvM\\_RequestResultType](#page-139-2) JobResult

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_Externals.h

NvM that belongs to a SW-C.

<span id="page-128-1"></span>**[SWS\_NvM\_00468]** d

*Parameters (in)*

**8.5.3.0.2 Multi block job end notification**

*Service Name* NvM\_MultiBlockCallbackFunction

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Parameters (inout)* None *Parameters (out)* None

*Syntax* Std\_ReturnType NvM\_SingleBlockCallbackFunction (

[NvM\\_BlockRequestType](#page-141-1) BlockRequest, [NvM\\_RequestResultType](#page-139-2) JobResult

block job

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

*Description* Per block callback routine to notify the upper layer that an asynchronous single block request

Note: The following requirements are related to the above mentioned callback SWS\_

Note: Please refer to NvMSingleBlockCallback in chapter 10. The Single block job end notification might be called in interrupt context only if there is no callback configured in

[NvM\\_MultiBlockRequestType](#page-81-6) MultiBlockRequest,

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

5

129 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

multi block job

MultiBlockRequest The request type (read, write, ... etc.) of the previous processed

any other: callback function has been processed unsuccessfully

JobResult The request result of the previous processed multi block job.

NVM\_00176, SWS\_NVM\_00281, SWS\_NvM\_00113 and ECUC\_NvM\_00506.

BlockRequest The request type (read, write, ... etc.) of the previous processed

any other: callback function has been processed unsuccessfully

JobResult The request result of the previous processed block job.

<span id="page-128-0"></span>**[SWS\_NvM\_00467]** d

*Parameters (in)*

4 *Description* Common callback routine to notify the upper layer that an asynchronous multi block request has

Note: The following requirements are related to the above mentioned callback SWS\_

Note: Please refer to NvMMultiBlockCallback in chapter 10. The Multi block job end notification might be called in interrupt context, depending on the calling function.

[NvM\\_InitBlockRequestType](#page-140-3) InitBlockRequest

processed block

any other: callback function has been processed unsuccessfully

*Parameters (in)* InitBlockRequest The request type (read, restore, ... etc.) of the currently

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

*Description* Per block callback routine which shall be called by the NvM module when default data needs to be restored in RAM, and a ROM block is not configured.

Note: The following requirements are related to the above mentioned callback: SWS\_

NVM\_00085, SWS\_NVM\_00266, SWS\_NvM\_00817 and ECUC\_NvM\_00116.

**[SWS\_NvM\_00369]** dIf the Init block callback returns a value different than E\_OK

Note: The Init block callback is called either if a read request for a block failed in

requested. Either way, if the Init block callback does not indicate E\_OK,

retrieving the data from the non-volatile memory or if explicit default data recovery is

the read/restore default operation has failed completely and the request result needs

130 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

been finished.

c*[\(SRS\\_BSW\\_00457,](#page-22-10) [SRS\\_BSW\\_00360,](#page-20-3) [SRS\\_BSW\\_00333\)](#page-20-4)*

NVM\_00179, SWS\_NVM\_00260 and ECUC\_NvM\_00500.

**8.5.3.0.3 Callback function for block initialization**

*Syntax* Std\_ReturnType NvM\_InitBlockCallbackFunction (

c*[\(SRS\\_BSW\\_00457,](#page-22-10) [SRS\\_BSW\\_00360,](#page-20-3) [SRS\\_BSW\\_00333\)](#page-20-4)*

then the request result shall be set to NVM\_REQ\_NOT\_OK.

*Service Name* NvM\_InitBlockCallbackFunction

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None

to reflect this.c*()*

*Available via* NvM\_Externals.h

<span id="page-129-0"></span>**[SWS\_NvM\_00469]** d

any other: callback function has been processed unsuccessfully

Note: Please refer to NvMInitBlockCallback in chapter 10. The init block callback function might be called in interrupt context only if there is no callback configured in NvM

**[SWS\_NvM\_00967]** dIf the block is configured with CalcRamBlockCrc and if the return value for NvMInitBlockCallback is E\_OK then NvM shall synchronize the data with the NvM mirror before calculating the CRC over it. (SRS\_Mem\_08538, SRS\_LIBS\_08533,

*Parameters (out)* NvMBuffer the address of the buffer where the data shall be written to *Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

*Description* Block specific callback routine which shall be called in order to let the application copy data

**[SWS\_NvM\_00541]** dThe RAM to NvM copy callback shall be a function pointer.c*()*

*Parameters (in)* NvMBuffer the address of the buffer where the data can be read from

<span id="page-130-2"></span>5

131 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

from RAM block to NvM module's mirror.

Note: Please refer to NvMWriteRamBlockToNvCallback in chapter 10.

**8.5.3.0.5 Callback function for NvM to RAM copy**

*Syntax* Std\_ReturnType NvM\_ReadRamBlockFromNvm ( const void\* NvMBuffer

*Service Name* NvM\_ReadRamBlockFromNvm

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

that belongs to a SW-C.

<span id="page-130-0"></span>**[SWS\_NvM\_00539]** d

SRS\_Mem\_00016, SRS\_Mem\_00018)c*()*

*Service Name* NvM\_WriteRamBlockToNvm

<span id="page-130-3"></span>)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_Externals.h

*Parameters (in)* None *Parameters (inout)* None

c*[\(SRS\\_BSW\\_00457\)](#page-22-10)*

<span id="page-130-1"></span>**[SWS\_NvM\_00540]** d

**8.5.3.0.4 Callback function for RAM to NvM copy**

*Syntax* Std\_ReturnType NvM\_WriteRamBlockToNvm ( void\* NvMBuffer

any other: callback function has been processed unsuccessfully

- asynchronous request (result via callback or polling)

- handled by NVRAM manager task via request list

- asynchronous request (result via callback or polling) - affects all NVRAM blocks with permanent RAM data

- success signaled to the task via command interface

4

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

from NvM module's mirror to RAM block.

Note: Please refer to NvMReadRamBlockFromNvCallback in chapter 10.

Request Types Characteristics of Request Types

*Available via* NvM\_Externals.h

<span id="page-131-0"></span>**8.6 API Overview**

- NvM\_SetDataIndex (...) - NvM\_GetDataIndex (...) - NvM\_SetBlockProtection (...) - NvM\_GetErrorStatus(...) - NvM\_SetRamBlockStatus(...)

- NvM\_ReadBlock(...) - NvM\_WriteBlock(...)

- NvM\_RestoreBlockDefaults(...) - NvM\_EraseNvBlock(...) - NvM\_InvalidateNvBlock(...) - NvM\_CancelJobs(...) - NvM\_ReadPRAMBlock(...) - NvM\_WritePRAMBlock(...)

- NvM\_RestorePRAMBlockDefaults(...)

Type 1:

Type 2:

Type 3:

Type 4: - NvM\_Init(...)

•

- NvM\_ReadAll(...) - NvM\_WriteAll(...) - NvM\_CancelWriteAll(...) - NvM\_ValidateAll(...)

c*[\(SRS\\_LIBS\\_08533,](#page-22-8) [SRS\\_BSW\\_00457\)](#page-22-10)*

*Description* Block specific callback routine which shall be called in order to let the application copy data

**[SWS\_NvM\_00542]** dThe NvM to RAM copy callback shall be a function pointer.c*()*

- synchronous request - affects one RAM block - available for all SW-Cs

- affects one NVRAM block

- available for all SW-Cs

- synchronous request - basic initialization

inside the function itself

132 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

This chapter is an addition to the specification of the NvM module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between application software and the NvM

<span id="page-132-0"></span>**8.7 Service Interfaces**

module. [ref. to doc. [\[13\]](#page-14-15), [\[14\]](#page-14-16)]

<span id="page-132-1"></span>**8.7.1 Client-Server-Interfaces**

*Name* NvMAdmin

*Operation* SetBlockProtection

*Mapped to API* [NvM\\_SetBlockProtection](#page-84-5)

**LET**

**WHERE**

*Possible Errors* 0 E\_OK Operation successful

*Comment* Service for setting/resetting the write protection for a NV block.

isConfigClass3**;**

ProtectionEnabled *Type* boolean *Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-132-5)

<span id="page-132-6"></span><span id="page-132-5"></span><span id="page-132-4"></span>1 E\_NOT\_OK Operation failed

133 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

<span id="page-132-2"></span>**8.7.1.1 NvM\_Admin**

**[SWS\_NvM\_00737]** d

*Comment* – *IsService* true *Variation* –

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-132-4)

<span id="page-132-3"></span>**8.7.1.2 NvM\_Mirror**

**[SWS\_NvM\_00738]** d

*Parameters*

c*()*

*Name* NvMMirror

*Operation* ReadRamBlockFromNvM

*Mapped to API* [NvM\\_ReadRamBlockFromNvm](#page-130-2)

SrcPtr

*Possible Errors* 0 E\_OK Operation successful

from NvM module's mirror to RAM block.

from RAM block to NvM module's mirror.

*Type* ConstVoidPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-133-2)

<span id="page-133-3"></span><span id="page-133-2"></span><span id="page-133-1"></span>1 E\_NOT\_OK Operation failed

*Comment* Block specific callback routine which shall be called in order to let the application copy data

(pointer) to the RAM Block.

*Comment* Block specific callback routine which shall be called in order to let the application copy data

(pointer) to the RAM Block.

*Comment* Callback that is called by the NvM module when default data needs to be restored to the RAM

5

134 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Comment* The parameter "SrcPtr" shall be typed by an ImplementationDataType of

*Comment* The parameter "DstPtr" shall be typed by an ImplementationDataType of

category DATA\_REFERENCE with the pointer target void to pass an address

category DATA\_REFERENCE with the pointer target void to pass an address

*Comment* – *IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-133-1)

*Variation* –

*Possible Errors* [E\\_OK](#page-133-1)

<span id="page-133-0"></span>**8.7.1.3 NvM\_NotifyInitBlock**

*Name* NvMNotifyInitBlock

<span id="page-133-4"></span>image

**[SWS\_NvM\_00736]** d

*IsService* true *Variation* –

*Parameters*

c*()*

*Operation* WriteRamBlockToNvM

*Mapped to API* [NvM\\_WriteRamBlockToNvm](#page-130-3)

DstPtr

*Type* VoidPtr *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-133-2)

*Parameters*

RAM block content was not changed

4

*Possible Errors* 0 E\_OK RAM block content was updated

*Type* [NvM\\_InitBlockRequestType](#page-140-3)

UNCHANGED

*Comment* This callback is called if the initialization of a block has completed.

1 RTE\_E\_RAM\_

InitBlockRequest

*Direction* IN *Comment* –

*Variation* –

*Comment* Callback that is called when a job has finished

*Comment* Callback that gets called if a job has finished

<span id="page-134-2"></span><span id="page-134-1"></span>BlockRequest

*Direction* IN *Comment* – *Variation* – JobResult

*Direction* IN *Comment* –

*Variation* –

*Possible Errors* 0 E\_OK Operation successful

*Type* [NvM\\_BlockRequestType](#page-141-1)

*Type* [NvM\\_RequestResultType](#page-139-2)

135 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Operation* InitBlock

*Mapped to API* – *Variation* –

*Possible Errors* –

**[SWS\_NvM\_00735]** d

*IsService* true *Variation* –

*Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-134-1)

*Parameters*

c*()*

*Operation* JobFinished

<span id="page-134-0"></span>**8.7.1.4 NvM\_NotifyJobFinished**

*Name* NvMNotifyJobFinished

*Parameters*

c*()*

<span id="page-135-0"></span>**8.7.1.5 NvM\_Service**

**[SWS\_NvM\_00734]** d

*Comment* – *IsService* true *Variation* –

*Name* NvMService

*Operation* EraseBlock

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Variation* –

*Operation* GetErrorStatus

*Mapped to API* [NvM\\_GetErrorStatus](#page-84-6)

*Parameters*

*Parameters*

*Operation* GetDataIndex

*Mapped to API* [NvM\\_GetDataIndex](#page-83-2)

*Comment* Service to erase a NV block. *Mapped to API* [NvM\\_EraseNvBlock](#page-98-3)

**LET**

**LET**

**WHERE**

DataIndex

**WHERE**

[E\\_NOT\\_OK](#page-135-2)

isConfigClass3**;**

isConfigClass2**;**

*Comment* Service to read the block dependent error/status information.

*Type* [NvM\\_RequestResultType](#page-139-2)

5

136 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Type* uint8 *Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-135-2)

RequestResult

*Direction* OUT *Comment* –

*Variation* –

*Comment* Service for getting the currently set DataIndex of a dataset NVRAM block

*Possible Errors* 0 E\_OK Operation successful

<span id="page-135-3"></span><span id="page-135-2"></span><span id="page-135-1"></span>1 E\_NOT\_OK Operation failed

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;**

isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

4

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Comment* The parameter "DstPtr" shall be typed by an ImplementationDataType of

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

category DATA\_REFERENCE with the pointer target void to pass an address

isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Possible Errors* [E\\_OK](#page-135-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Comment* – *Mapped to API* – *Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Operation* RestoreBlockDefaults

*Mapped to API* [NvM\\_RestoreBlockDefaults](#page-96-5)

*Operation* ReadPRAMBlock

*Parameters*

*Operation* ReadBlock

*Mapped to API* [NvM\\_ReadBlock](#page-89-4)

*Operation* InvalidateNvBlock

[E\\_NOT\\_OK](#page-135-2)

*Comment* Service to invalidate a NV block. *Mapped to API* [NvM\\_InvalidateNvBlock](#page-99-3)

**LET**

**LET**

**WHERE**

DstPtr

*Type* VoidPtr *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-135-2)

**LET**

**WHERE**

[E\\_NOT\\_OK](#page-135-2)

**WHERE**

[E\\_NOT\\_OK](#page-135-2)

isConfigClass3**;**

*Comment* Service to copy the data of the NV block to its corresponding RAM block.

isConfigClass2 **OR** isConfigClass3**;**

isConfigClass2 **OR** isConfigClass3**;**

5

137 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Comment* Service to restore the default data to its corresponding RAM block.

(pointer) to the RAM Block.

4

isConfigClass2 **OR** isConfigClass3**;**

isConfigClass2 **OR** isConfigClass3**;**

NvMBlockManagementType"**);**

(pointer) to the RAM Block.

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Comment* The parameter "DstPtr" shall be typed by an ImplementationDataType of

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

blockMgmTypes **=** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor**/**

isMgd**(**mgmtType**) =** mgmtType**.**value**() ==** "NVM\_BLOCK\_DATASET"**;** datasetMgdCount **=** blockMgmTypes**.**filter**(**isMgd**).**count**();**

138 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**(**isConfigClass2 **OR** isConfigClass3**) AND (**datasetMgdCount **GT** 0**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

category DATA\_REFERENCE with the pointer target void to pass an address

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Comment* – *Mapped to API* – *Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Parameters*

*Operation* SetDataIndex

*Mapped to API* [NvM\\_SetDataIndex](#page-82-4)

*Parameters*

**LET**

**WHERE**

DstPtr

*Type* VoidPtr *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-135-2)

*Operation* RestorePRAMBlockDefaults

**LET**

**WHERE**

**LET**

**WHERE**

DataIndex

*Type* uint8 *Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-135-2)

[E\\_NOT\\_OK](#page-135-2)

*Comment* Service for setting the DataIndex of a dataset NVRAM block.

*Operation* SetRamBlockStatus

*Variation* **LET**

*Possible Errors* [E\\_OK](#page-135-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

*Comment* – *Mapped to API* – *Variation* **FOR**

*Possible Errors* [E\\_OK](#page-135-1)

c*()*

*Operation* WritePRAMBlock

*Operation* WriteBlock

*Mapped to API* [NvM\\_WriteBlock](#page-93-4)

*Parameters*

*Parameters*

*Mapped to API* [NvM\\_SetRamBlockStatus](#page-86-5)

**WHERE**

BlockChanged

*Variation* –

[E\\_NOT\\_OK](#page-135-2)

**LET**

**WHERE**

SrcPtr

*Type* boolean *Direction* IN *Comment* –

*Comment* Service for setting the RAM block status of an NVRAM block.

nvmBlockUseSetRamBlockStatus **=** ECV**.**subEltList**(**"NvM**/** NvMBlockDescriptor**/**NvMBlockUseSetRamBlockStatus"**);** useSetRamBlockStatus**(**useApi**) =** useApi**.**value**() ==** true**;**

useSetRamBlockStatus**).**count**();**

**(**useSetRamBlockStatusCount **GT** 0**);**

*Comment* Service to copy the data of the RAM block to its corresponding NV block.

isConfigClass2 **OR** isConfigClass3**;**

isConfigClass2 **OR** isConfigClass3**;**

139 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

(pointer) to the RAM Block.

*Type* ConstVoidPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-135-2)

**LET**

**WHERE**

[E\\_NOT\\_OK](#page-135-2)

useSetRamBlockStatusCount **=** nvmBlockUseSetRamBlockStatus**.**filter**(**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Comment* The parameter "SrcPtr" shall be typed by an ImplementationDataType of

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

category DATA\_REFERENCE with the pointer target void to pass an address

<span id="page-139-0"></span>**8.7.2 Implementation Data Types**

data types by an IncludedDataTypeSet.

*Name* NvM\_RequestResultType

**[SWS\_NvM\_00470]** d

*Kind* Type *Derived from* uint8

*Range*

<span id="page-139-1"></span>**8.7.2.1 ImplementationDataType NvM\_RequestResultType**

NVM\_REQ\_INTEGRITY\_

NVM\_REQ\_BLOCK\_

NVM\_REQ\_NV\_ INVALIDATED

SKIPPED

FAILED

Note: The header Rte\_NvM\_Type.h is only available in case there is a SwComponent Type with ShortName or component type symbol 'NvM' (see [SWS\_Rte\_07122]). This SwComponent has to use the needed types (see [SWS\_Rte\_08802]). This means that especially in systems where only NvBlockSwComponents are present, there needs to be an additional, minimalistic SwComponentType named NvM referencing the required

<span id="page-139-2"></span>NVM\_REQ\_OK 0x00 The last asynchronous request

NVM\_REQ\_NOT\_OK 0x01 The last asynchronous read/write/

NVM\_REQ\_PENDING 0x02 An asynchronous read/write/

5

140 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

AUTOSAR CP R22-11

has been finished successfully. This shall be the default value after reset. This status shall have

control request has been finished

NvM\_ReadBlock or NvM\_ReadAll

the content of the RAM block has changed but has become invalid. The application is responsible to renew and validate the RAM block

during execution of NvM\_ReadAll or NvM\_WriteAll, e.g. Dataset NVRAM blocks (NvM\_ReadAll) or NVRAM blocks without a permanently configured RAM

control request is currently

asynchronous request

is a data integrity failure.

Note: In case of NvM\_ReadBlock

content.

block.

invalidated.

0x05 The referenced NV block is

0x04 The referenced block was skipped

the value 0.

unsuccessfully.

pending.

0x03 The result of the last

NvM\_CancelJobs.

0x08 The referenced NV block had the

image.

4

*Description* This is an asynchronous request result returned by the API service NvM\_GetErrorStatus. The

NVM\_REQ\_RESTORED\_

<span id="page-140-0"></span>**8.7.2.2 ImplementationDataType NvM\_BlockIdType**

DEFAULTS

*Variation* –

**[SWS\_NvM\_00471]** d

*Kind* Type *Derived from* uint16

*Variation* –

**[SWS\_NvM\_91123]** d

*Kind* Type *Derived from* uint8

c*()*

c*()*

*Available via* Rte\_NvM\_Type.h

*Name* NvM\_BlockIdType

*Range* 0..2ˆ(16- NvMDataset

*Available via* Rte\_NvM\_Type.h

*Name* NvM\_InitBlockRequestType

SelectionBits)-1

*Description* Identification of a NVRAM block via a unique block identifier.

<span id="page-140-1"></span>**8.7.2.3 ImplementationDataType NvM\_InitBlockRequestType**

-> redundant NVRAM block which holds the configuration ID

*Range* NVM\_INIT\_READ\_BLOCK 0x00 NvM\_ReadBlock/ NvM\_Read

<span id="page-140-3"></span>5

141 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

NVM\_REQ\_CANCELED 0x06 The multi block request NvM\_

availability of an asynchronous request result can be additionally signaled via a callback function.

<span id="page-140-2"></span>– –

Reserved NVRAM block IDs: 0 -> to derive multi block request results via NvM\_GetErrorStatus 1

AUTOSAR CP R22-11

WriteAll was canceled by calling NvM\_CancelWriteAll. Or Any single block job request (NvM\_ ReadBlock, NvM\_WriteBlock, Nv M\_EraseNvBlock, NvM\_Invalidate NvBlock and NvM\_RestoreBlock Defaults) was canceled by calling

default values copied to the RAM

PRAMBlock is requested on the

block

requested on the block

0x01 NvM\_RestoreBlockDefaults/ Nv

0x02 NvM\_ReadAll is processing this block

0x03 NvM\_FirstInitAll is processing this block

4

*Description* Identifies the type of request performed on a block when signaled via the callback function

<span id="page-141-1"></span>NVM\_READ\_BLOCK 0x00 NvM\_ReadBlock/ NvM\_Read

NVM\_WRITE\_BLOCK 0x01 NvM\_WriteBlock/ NvM\_Write

NVM\_ERASE\_NV\_BLOCK 0x03 NvM\_EraseNvBlock was

NVM\_READ\_ALL\_BLOCK 0x05 NvM\_ReadAll has finished

*Description* Identifies the type of request performed on a block when signaled via the callback function

c*()* Note: Calling the single block callback with NVM\_READ\_ALL\_BLOCK can be used to trigger an RTE Event that initializes a SW-C (see note below SWS\_NvM\_00281) as opposed to calling the single block callback with NVM\_READ\_BLOCK which is used to notify an already initialized SW-C of the result of a pending read block job. Therefore

142 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

NVM\_INIT\_RESTORE\_ BLOCK\_DEFAULTS

NVM\_INIT\_READ\_ALL\_

NVM\_INIT\_FIRST\_INIT\_

<span id="page-141-0"></span>**8.7.2.4 ImplementationDataType NvM\_BlockRequestType**

NVM\_RESTORE\_BLOCK\_

NVM\_INVALIDATE\_NV\_

DEFAULTS

BLOCK

BLOCK

ALL

*Variation* –

**[SWS\_NvM\_91002]** d

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_NvM\_Type.h

separate literals/values are specified.

c*()*

*Range*

*Available via* Rte\_NvM\_Type.h

*Name* NvM\_BlockRequestType

AUTOSAR CP R22-11

M\_RestorePRAMBlockDefaults is

PRAMBlock was performed on

PRAMBlock was performed on

M\_RestorePRAMBlockDefaults was performed on the block

performed on the block

performed on the block

processing this block

the block

the block

0x02 NvM\_RestoreBlockDefaults/ Nv

0x04 NvM\_InvalidateNvBlock was

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**

Block **=** nvBlockDescriptor**.**shortname**();** BlockId **=** nvBlockDescriptor**.**subElt**(**" NvMNvramBlockIdentifier"**).**value**();**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**value**() ==** true**;**

NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**value**()**

UsePortSyncMech **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUseSyncMechanism"**)**

Block **=** nvBlockDescriptor**.**shortname**();**

143 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-142-0"></span>**8.7.3 Ports**

<span id="page-142-1"></span>**8.7.3.1 NvM\_PAdmin\_{Block}**

*Name* PAdmin\_{Block}

*Argument Value(s) Value* **FOR**

**LET**

**WHERE** UsePort**;**

**LET**

**WHERE**

*Kind* RequiredPort *Interface* [NvMMirror](#page-133-3)

**==** true**;**

**.**value**() ==** true**;**

UsePort **AND** UsePortSyncMech**;**

*Kind* ProvidedPort *Interface* [NvMAdmin](#page-132-6)

**LET**

Block **=** nvBlockDescriptor**.**shortname**();**

*Port Defined Type* [NvM\\_BlockIdType](#page-140-2)

**[SWS\_NvM\_00843]** d

*Description* –

*Variation* **FOR**

<span id="page-142-2"></span>**8.7.3.2 NvM\_PM\_{Block}**

*Name* PM\_{Block}

**[SWS\_NvM\_00844]** d

*Description* – *Variation* **FOR**

c*()*

c*()*

<span id="page-143-0"></span>**8.7.3.3 NvM\_PNIB\_{Block}**

*Name* PNIB\_{Block}

<span id="page-143-1"></span>**8.7.3.4 NvM\_PNJF\_{Block}**

*Name* PNJF\_{Block}

**LET**

**WHERE**

**[SWS\_NvM\_00846]** d

*Description* – *Variation* **FOR**

**LET**

**WHERE**

*Kind* RequiredPort *Interface* [NvMNotifyInitBlock](#page-133-4)

value**() ==** true**;**

*Kind* RequiredPort *Interface* [NvMNotifyJobFinished](#page-134-2)

value**() ==** true**;**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

NvMInitBlockCallback**/**NvMInitBlockCallbackFnc"**).**isDefined**();**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**

NvMSingleBlockCallback**/**NvMSingleBlockCallbackFnc"**).**isDefined**();**

UsePort **AND** SingleBlockCallbackDef **AND NOT** SingleBlockCallbackFncDef**;**

Block **=** nvBlockDescriptor**.**shortname**();**

SingleBlockCallbackDef **=** nvBlockDescriptor**.**subElt**(**"

SingleBlockCallbackFncDef **=** nvBlockDescriptor**.**subElt**(**"

144 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

NvMSingleBlockCallback"**).**isDefined**();**

UsePort **AND** InitBlockCallbackDef **AND NOT** InitBlockCallbackFncDef**;**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**

Block **=** nvBlockDescriptor**.**shortname**();**

InitBlockCallbackDef **=** nvBlockDescriptor**.**subElt**(**"

InitBlockCallbackFncDef **=** nvBlockDescriptor**.**subElt**(**"

NvMInitBlockCallback"**).**isDefined**();**

**[SWS\_NvM\_00845]** d

*Description* – *Variation* **FOR**

c*()*

c*()*

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**

Block **=** nvBlockDescriptor**.**shortname**();** BlockId **=** nvBlockDescriptor**.**subElt**(**" NvMNvramBlockIdentifier"**).**value**();**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**value**() ==** true**;**

NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

<span id="page-144-0"></span>**8.7.3.5 NvM\_PS\_{Block}**

*Name* PS\_{Block}

*Kind* ProvidedPort *Interface* [NvMService](#page-135-3)

**LET**

Block **=** nvBlockDescriptor**.**shortname**();**

145 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

*Port Defined Type* [NvM\\_BlockIdType](#page-140-2)

*Argument Value(s) Value* **FOR**

**LET**

**WHERE** UsePort**;**

**[SWS\_NvM\_00847]** d

*Description* –

*Variation* **FOR**

c*()*

<span id="page-145-0"></span>**9 Sequence diagrams**

**Figure 9.1: UML sequence diagram NvM\_Init**

**Figure 9.2: UML sequence diagram NvM\_SetDataIndex**

146 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-145-1"></span>**9.1 Synchronous calls**

<span id="page-145-3"></span>**9.1.2 NvM\_SetDataIndex**

<span id="page-145-2"></span>**9.1.1 NvM\_Init**

**Figure 9.3: UML sequence diagram NvM\_GetDataIndex**

**Figure 9.4: UML sequence diagram NvM\_SetBlockProtection**

147 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-146-0"></span>**9.1.3 NvM\_GetDataIndex**

<span id="page-146-1"></span>**9.1.4 NvM\_SetBlockProtection**

**Figure 9.5: UML sequence diagram NvM\_GetErrorStatus**

**Figure 9.6: UML sequence diagram NvM\_GetVersionInfo**

The following sequence diagrams concentrate on the interaction between the NvM module and SW-C's or the BSW Mode Manager. For interaction regarding the Memory

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions

148 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-147-0"></span>**9.1.5 NvM\_GetErrorStatus**

<span id="page-147-1"></span>**9.1.6 NvM\_GetVersionInfo**

<span id="page-147-2"></span>**9.2 Asynchronous calls**

Interface please ref. to [\[4\]](#page-14-6) or [\[5\]](#page-14-7).

<span id="page-147-3"></span>**9.2.1 Asynchronous call with polling**

is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained by polling requests to the error/status

**Figure 9.7: UML sequence diagram for asynchronous call with polling**

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained after an asynchronous notification (call-

149 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-148-0"></span>**9.2.2 Asynchronous call with callback**

back) by requesting the error/status information.

information.

**Figure 9.8: UML sequence diagram for asynchronous call with callback**

The following diagram shows the effect of a cancel operation applied to a running NvM\_ WriteAll multi block request. The running NvM\_WriteAll function completes the actual

150 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-149-0"></span>**9.2.3 Cancellation of a Multi Block Request**

NVRAM block and stops further writes.

**Figure 9.9: UML sequence diagram for cancellation of asynchronous call**

The following diagrams show the interractions between NvM and BswM in terms of

151 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-150-0"></span>**9.2.4 BswM Interraction**

single block operation and multiblock operation.

**Figure 9.10: NvM interraction with BswM in case of a single block operation**

152 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Figure 9.11: NvM interraction with BswM for a multiblock operation**

153 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Figure 9.12: NvM interraction with BswM in case of a WriteAll cancellation**

154 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Figure 9.13: NvM interraction with BswM in case of a single block cancellation**

155 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-155-0"></span>**10 Configuration specification**

<span id="page-155-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral. [ref. to doc. [\[2\]](#page-14-4)]

NvM.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-155-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-155-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Figure 10.1: Containers and configuration parameters**

156 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

intend to leave Chapter [10.1](#page-155-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-186-0) specifies published information of the module NvM.

<span id="page-155-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-26-0) and Chapter [8.](#page-80-0)

<span id="page-156-0"></span>**10.2.1 NvM**

**Included Containers**

<span id="page-156-1"></span>**10.2.2 NvMCommon**

**Configuration Parameters**

**Range**

**Parent Container** [NvM](#page-156-3)

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_NvM\_00028] Container Name** NvMCommon

**SWS Item [ECUC\_NvM\_00491] Parameter Name** NvMApiConfigClass **Parent Container** [NvMCommon](#page-156-2)

**Type** EcucEnumerationParamDef

**Description** Container for common configuration options.

**SWS Item [ECUC\_NvM\_00539]**

**Description** Configuration of the NvM (NvRam Manager) module.

[NvMBlockCiphering](#page-184-1) 0..65535 Container for a chiphering of the Block.

[NvMCommon](#page-156-2) 1 Container for common configuration options.

[NvMBlockDescriptor](#page-163-1) 1..65536 Container for a management structure to configure the

**Description** Preprocessor switch to enable some API calls which are related to NVM API

5

157 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

configuration classes.

**Value Configuration Class Pre-compile time** X All Variants

[NvmDemEventParameterRefs](#page-181-2) 0..1 Container for the references to DemEventParameter elements

<span id="page-156-3"></span>**Tags:** atp.Status=draft

composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are condensed in the NVRAM block descriptor table.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-156-2"></span>can be extended by vendor-specific error references.

NVM\_API\_CONFIG\_CLASS\_1 All API calls belonging to configuration class 1 are available. NVM\_API\_CONFIG\_CLASS\_2 All API calls belonging to configuration class 2 are available.

NVM\_API\_CONFIG\_CLASS\_3 All API calls belonging to configuration class 3 are available.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** NvM

**Post-Build Variant Support** false

4

**Link time** – **Post-build time** –

**Description** This parameter specifies whether BswM is informed about the current status of the

canceled False: do not inform BswM at all

**Post-build time** –

**Description** Configuration ID regarding the NV memory layout. This configuration ID shall be

**Link time** –

**Post-build time** –

**Description** If CRC is configured for at least one NVRAM block, this parameter defines the

**Post-build time** –

5

158 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

True: call BswM\_NvM\_CurrentJobMode if ReadAll and WriteAll are started, finished,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

published as e.g. a SW-C shall have the possibility to write it to NV memory.

maximum number of bytes which shall be processed within one cycle of job processing.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00493] Parameter Name** NvMCrcNumOfBytes **Parent Container** [NvMCommon](#page-156-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00492] Parameter Name** NvMCompiledConfigId

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00550]**

**Type** EcucBooleanParamDef

**Parameter Name** NvMBswMMultiBlockJobStatusInformation

multiblock job.

4

**Description** This value specifies the number of CSM encryption/decryption job retry attempts.

the configured NvMCsmRetryCounter times.

**Link time** –

**Post-build time** –

**Description** Defines the number of least significant bits which shall be used to address a certain

**Post-build time** –

MANAGEMENT\_TYPE

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

5

159 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Tags:** atp.Status=draft

CSM jobs for block reading and writing may fail (e.g. module busy, queue full, ...). To not directly abort the read/write with an error status, the NvM will retry the CSM job for

dataset of a NVRAM block within the interface to the memory hardware abstraction. 0..8: Number of bits which are used for dataset or redundant block addressing. 0: No dataset or redundant NVRAM blocks are configured at all, no selection bits

1: In case of redundant NVRAM blocks are configured, but no dataset NVRAM blocks.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: MemHwA, NVM\_NVRAM\_BLOCK\_IDENTIFIER, NVM\_BLOCK\_

Configuring 0 means: no retry behavior; job will be aborted directly.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 8 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_NvM\_00495] Parameter Name** NvMDevErrorDetect **Parent Container** [NvMCommon](#page-156-2)

**SWS Item [ECUC\_NvM\_00494] Parameter Name** NvMDatasetSelectionBits

**Type** EcucIntegerParamDef

required.

**SWS Item [ECUC\_NvM\_00572] Parameter Name** NvMCsmRetryCounter

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

NvM\_ReadAll request.

Block 1 cannot be used by NvM.

**Post-build time** –

**Post-build time** –

**Description** The period between successive calls to the main function in seconds.

5

160 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Description** Preprocessor switch to enable job prioritization handling

**Description** Preprocessor switch to enable the dynamic configuration management handling by the

configuration management handling disabled.

true: Dynamic configuration management handling enabled. false: Dynamic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: Job prioritization handling enabled. false: Job prioritization handling disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

This parameter affects all NvM processing related to Block with ID 1 and all processing related to Resistant to Changed Software. If the Dynamic Configuration is disabled,

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 1

**Range** ]0 .. INF[

**SWS Item [ECUC\_NvM\_00555] Parameter Name** NvMMainFunctionPeriod

**Type** EcucFloatParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00498] Parameter Name** NvMJobPrioritization **Parent Container** [NvMCommon](#page-156-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00497] Parameter Name** NvMDynamicConfiguration

**Type** EcucBooleanParamDef

**Value Configuration Class**

4

**Description** Entry address of the common callback routine which shall be invoked on termination of each asynchronous multi block request

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

the same time disable/enable the callback functions useable by lower layers true: Polling mode enabled, callback function usage disabled. false: Polling mode

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Link time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Preprocessor switch to enable/disable the polling mode in the NVRAM Manager and at

disabled, callback function usage enabled.

**Post-build time** –

**Description** Defines the number of retries to let the application copy data to or from the NvM module's mirror before postponing the current job.

5

161 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [NvMCommon](#page-156-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 1

**SWS Item [ECUC\_NvM\_00518] Parameter Name** NvMRepeatMirrorOperations

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00501] Parameter Name** NvMPollingMode **Parent Container** [NvMCommon](#page-156-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00500] Parameter Name** NvMMultiBlockCallback

**Type** EcucFunctionNameDef

**Value Configuration Class**

4

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the number of queue entries for the immediate priority job queue. If NVM\_

**Post-build time** –

**Post-build time** –

dependency: NVM\_JOB\_PRIORITIZATION

5

162 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Description** Preprocessor switch to enable the API NvM\_SetRamBlockStatus.

disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: API NvM\_SetRamBlockStatus enabled. false: API NvM\_SetRamBlockStatus

JOB\_PRIORITIZATION is switched OFF this parameter shall be out of scope.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**SWS Item [ECUC\_NvM\_00504] Parameter Name** NvMSizeStandardJobQueue

**SWS Item [ECUC\_NvM\_00503]**

**Type** EcucIntegerParamDef

**Parameter Name** NvMSizeImmediateJobQueue

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00502] Parameter Name** NvMSetRamBlockStatusApi

**Type** EcucBooleanParamDef

**Value Configuration Class**

4

**Post-build time** –

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

**Description** Parameter determines the alignment of the start address that NvM buffers need to

**Link time** –

**Post-build time** –

**Description** Maps the NvM to one or multiple ECUC partitions to make its C-APIs available in the

5

163 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Value shall be inherited from EaBufferAlignmentValue or FeeBufferAlignmentValue.

information].

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Defines the number of queue entries for the standard job queue.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-156-2)

**Scope / Dependency** scope: ECU

**Multiplicity** 1..\*

**SWS Item [ECUC\_NvM\_00565] Parameter Name** NvMEcucPartitionRef **Parent Container** [NvMCommon](#page-156-2)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00573] Parameter Name** NvMBufferAlignmentValue

have.

**Type** Choice reference to [ EaGeneral, FeeGeneral ]

**Tags:** atp.Status=draft

according partition.

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00505] Parameter Name** NvMVersionInfoApi **Parent Container** [NvMCommon](#page-156-2)

**Type** EcucBooleanParamDef

**Type** EcucIntegerParamDef

4

**Description** Maps the NvM master to zero or one ECUC partition to assign the master functionality

**Pre-compile time** X All Variants

to a certain core. The ECUC partition referenced is a subset of the ECUC partitions

**Link time** –

**Post-build time** –

where the NvM is mapped to.

**Link time** –

**Post-build time** –

**[SWS\_NvM\_CONSTR\_00974]** dThe ECUC partition referenced by NvMMasterEcuc PartitionRef shall be within the subset of the ECUC partitions referenced by NvMEcuc

**[SWS\_NvM\_CONSTR\_00975]** dIf NvMEcucPartitionRef references one or more ECUC partitions, NvMMasterEcucPartitionRef shall have a multiplicity of one and ref-

**Description** Container for a management structure to configure the composition of a given NVRAM

condensed in the NVRAM block descriptor table.

**Description** Defines CRC data width for the NVRAM block. Default: NVM\_CRC16, i.e. CRC16 will be used if NVM\_BLOCK\_USE\_CRC==true

5

164 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-163-2"></span><span id="page-163-1"></span>Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [NvMCommon](#page-156-2)

**Scope / Dependency** scope: ECU

<span id="page-163-0"></span>**10.2.3 NvMBlockDescriptor**

**Parent Container** [NvM](#page-156-3)

**Multiplicity** 0..1

**Configuration Parameters**

**Multiplicity** 0..1

**Value Configuration Class**

**No Included Containers**

PartitionRef.c*()*

**SWS Item [ECUC\_NvM\_00566] Parameter Name** NvMMasterEcucPartitionRef

**Type** Reference to EcucPartition

erence one of these ECUC partitions as well.c*()*

**SWS Item [ECUC\_NvM\_00061] Container Name** NvMBlockDescriptor

**SWS Item [ECUC\_NvM\_00476] Parameter Name** NvMBlockCrcType **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucEnumerationParamDef

**Pre-compile time** X All Variants

4

**Post-build time** –

**Post-build time** –

**Description** Defines the header file where the owner of the NVRAM block has the declarations of

**Post-build time** –

**Post-build time** –

5

165 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Description** Defines the job priority for a NVRAM block (0 = Immediate priority).

**Range**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_NvM\_00477] Parameter Name** NvMBlockJobPriority **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00554] Parameter Name** NvMBlockHeaderInclude **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucStringParamDef

ignored.

**Multiplicity Configuration Class**

**Value Configuration Class**

NVM\_CRC16 (Default) CRC16 will be used if NVM\_BLOCK\_ USE\_CRC==true. NVM\_CRC32 CRC32 is selected for this NVRAM block if NVM\_

NVM\_CRC8 CRC8 is selected for this NVRAM block if NVM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_USE\_CRC, NVM\_CALC\_RAM\_BLOCK\_CRC

the permanent RAM data block, ROM data block (if configured) and the callback function prototype for each configured callback. If no permanent RAM block, ROM block or callback functions are configured then this configuration parameter shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

BLOCK\_USE\_CRC==true.

BLOCK\_USE\_CRC==true.

4

**Post-build time** –

**Description** Defines the block management type for the NVRAM block.[\[SWS\\_NvM\\_00137\]](#page-32-2)

**Post-build time** –

**Description** Defines whether the RAM Block shall be auto validated during shutdown phase.

**Post-build time** –

**Description** Defines whether the data is compressed before written. true: data compression

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

166 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Tags:** atp.Status=draft

true: if auto validation mechanism is used, false: otherwise

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00563] Parameter Name** NvMBlockUseCompression **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00557] Parameter Name** NvMBlockUseAutoValidation **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_NvM\_00062] Parameter Name** NvMBlockManagementType **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucEnumerationParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

NVM\_BLOCK\_DATASET NVRAM block is configured to be of dataset type. NVM\_BLOCK\_NATIVE NVRAM block is configured to be of native type.

NVM\_BLOCK\_REDUNDANT NVRAM block is configured to be of redundant type.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

activated (takes more time to read and write) false: no compression

**Link time** X VARIANT-LINK-TIME

4

**Description** Defines CRC usage for the NVRAM block, i.e. memory space for CRC is reserved in

**Post-build time** –

**Description** Defines whether the CRC of the RAM Block shall be compared during a write job with

**Post-build time** –

dependency: False if NvMBlockUseCrc = False

5

167 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

true: if compare mechanism is used, false: otherwise

true: CRC will be used for this NVRAM block. false: CRC will not be used for this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

the CRC which was calculated during the last successful read or write job.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Note: Configuring CRC for a block with immediate priority is not recommended, since the CRC calculation may extend over more than one NvM main function and this could increase the time of writing the immediate data significantly, thus defeating the purpose

RAM and NV memory.

of immediate priority.

NVRAM block.

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00559] Parameter Name** NvMBlockUsePort **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00556]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMBlockUseCRCCompMechanism

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00036] Parameter Name** NvMBlockUseCrc **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

4

• the port with interface 'NvMMirror' for synchronization mechanism callbacks are generated if the parameter NvMBlockUseSyncMechanism is configured

• the port with interface 'NvMNotifyInitBlock' for initialization block callback is generated if NvMInitBlockCallback parameter is configured (independent of the

• the port with interface 'NvMNotifyJobFinished' for single block callback is generated if NvMSingleBlockCallback parameter is configured (independent of

• the port with interface 'NvMAdmin' for SetBlockProtection operation is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Note: If NvMSetRamBlockStatusApi is disabled this configuration parameter shall be

true: calling of NvMSetRamBlockStatus for this RAM block shall set the status of the

false: calling of NvMSetRamBlockStatus for this RAM block shall be ignored.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

routines for transferring data to and from NvM module's RAM mirror is used for NV

block. true if synchronization mechanism is used, false otherwise.

**Description** If this parameter is true it defines whether:

**Multiplicity** 1

**Default value** –

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00519]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMBlockUseSyncMechanism

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00552]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMBlockUseSetRamBlockStatus

ignored.

RAM block.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

TRUE;

content);

the content);

generated.

**Post-build time** –

**Post-build time** –

**Description** Defines if NvMSetRamBlockStatusApi shall be used for this block or not.

**Post-build time** –

**Description** Defines whether an explicit synchronization mechanism with a RAM mirror and callback

5

168 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

4

**Post-build time** –

**Post-build time** –

**Description** This parameter specifies whether BswM is informed about the current status of the

**Post-build time** –

**Description** Defines CRC (re)calculation for the permanent RAM block or NVRAM blocks which are configured to use explicit synchronization mechanism.

5

169 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

(re)calculated for this permanent RAM block.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: Initial block write protection is enabled. false: Initial block write protection is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

True: Call BswM\_NvM\_CurrentBlockMode on changes False: Don't inform BswM at all

true: CRC will be (re)calculated for this permanent RAM block. false: CRC will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_NvM\_00119] Parameter Name** NvMCalcRamBlockCrc **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00551]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMBswMBlockStatusInformation

specified block.

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00033] Parameter Name** NvMBlockWriteProt **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Description** Defines an initial write protection of the NV block

disabled.

**Value Configuration Class**

4

**Post-build time** –

**Post-build time** –

dependency: NVM\_BLOCK\_USE\_CRC

**Post-build time** –

**Description** Defines the maximum number of write retries for a NVRAM block with

WriteAll and NvM\_WriteBlock.

**Post-build time** –

5

170 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

[\[ECUC\\_NvM\\_00061\]](#page-163-2). Regardless of configuration a consistency check (and maybe write retries) are always forced for each block which is processed by the request NvM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00478] Parameter Name** NvMNvBlockBaseNumber **Parent Container** [NvMBlockDescriptor](#page-163-1)

**SWS Item [ECUC\_NvM\_00499] Parameter Name** NvMMaxNumOfWriteRetries **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_NvM\_00533] Parameter Name** NvMMaxNumOfReadRetries **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**Description** Defines the maximum number of read retries.

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Configuration parameter to perform the link between the NVM\_NVRAM\_BLOCK\_

Fee]BlockNumber >> NvMDatasetSelectionBits

**Post-build time** –

in the value attribute afterwards.

**Post-build time** –

**Description** Defines the number of multiple NV blocks in a contiguous area according to the given

5

171 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

block management type.

NATIVE

REDUNDANT

bits. (ref. to chapter 7.1.2.1).

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00480] Parameter Name** NvMNvBlockNum **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Value Configuration Class**

**Range** 1 .. 65534

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00479] Parameter Name** NvMNvBlockLength **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**Description** Defines the NV block data length in bytes.

**Type** EcucIntegerParamDef

IDENTIFIER used by the SW-Cs and the FEE\_BLOCK\_NUMBER expected by the memory abstraction modules. The parameter value equals the FEE\_BLOCK\_ NUMBER or EA\_BLOCK\_NUMBER shifted to the right by NvMDatasetSelectionBits

Calculation Formula: value = TargetBlockReference.[Ea/Fee]BlockConfiguration.[Ea/

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Note: The implementer can add the attribute 'withAuto' to the parameter definition which indicates that the length can be calculated by the generator automatically (e.g. by using a parser that searches and analyzes the data structure corresponding to the block). When 'withAuto' is set to 'true' for this parameter definition the 'isAutoValue' can be set to 'true'. If 'isAutoValue' is set to 'true' the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

1-255 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

2 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

DATASET. The actual range is limited according to SWS\_NvM\_00444.

dependency: FEE\_BLOCK\_NUMBER, EA\_BLOCK\_NUMBER

4

**Post-build time** –

Implementation Type: NvM\_BlockIdType.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

**Description** Defines the NVRAM device ID where the NVRAM block is located.

dependency: NVM\_DATASET\_SELECTION\_BITS

**Description** Identification of a NVRAM block via a unique block identifier.

view)

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE

min = 2 max = 2ˆ(16- NVM\_DATASET\_SELECTION\_BITS)-1

**Pre-compile time** X All Variants

Calculation Formula: value = TargetBlockReference.[Ea/Fee]DeviceIndex

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: EA\_DEVICE\_INDEX, FEE\_DEVICE\_INDEX

172 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Reserved NVRAM block IDs: 0 -> to derive multi block request results via NvM\_Get ErrorStatus 1 -> redundant NVRAM block which holds the configuration ID (generation tool should check that this block is correctly configured from type,CRC and size point of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00035] Parameter Name** NvMNvramDeviceId **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_NvM\_00481] Parameter Name** NvMNvramBlockIdentifier **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

If this is not configured, no permanent RAM data block is available for the selected

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

the application copy data from the NvM module's mirror to RAM block. Implementation

E\_OK: copy was successful E\_NOT\_OK: copy was not successful, callback routine to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_NvM\_00482] Parameter Name** NvMRamBlockDataAddress **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00483] Parameter Name** NvMResistantToChangedSw

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00521]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucFunctionNameDef

**Parameter Name** NvMReadRamBlockFromNvCallback

**Value Configuration Class**

**Description** Defines the start address of the RAM block data.

block management type.

**Post-build time** –

**Post-build time** –

**Description** Entry address of a block specific callback routine which shall be called in order to let

**Post-build time** –

**Post-build time** –

5

173 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

type: Std\_ReturnType

be called again

4 **Description** Defines whether a NVRAM block shall be treated resistant to configuration changes or

and corrupted data.

**Description** Defines the start address of the ROM block data.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 254

**SWS Item [ECUC\_NvM\_00485] Parameter Name** NvMRomBlockNum **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00484] Parameter Name** NvMRomBlockDataAddress **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucStringParamDef

**Value Configuration Class**

**Type** EcucBooleanParamDef

resistant to changed software.

**Post-build time** –

**Post-build time** –

**Post-build time** –

block management type.

NATIVE

REDUNDANT

**Description** Defines the number of multiple ROM blocks in a contiguous area according to the given

5

174 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

not. If there is no default data available at configuration time then the application shall be responsible for providing the default initialization data. In this case the application has to use NvM\_GetErrorStatus()to be able to distinguish between first initialization

true: NVRAM block is resistant to changed software. false: NVRAM block is not

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

If not configured, no ROM block is available for the selected block management type.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

0-254 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

DATASET. The actual range is limited according to SWS\_NvM\_00444.

4

**Post-build time** –

**Description** Defines whether a block will be processed or not by NvM\_FirstInitAll. A block can be

TRUE: block will be processed by NvM\_FirstInitAll FALSE: block will not be processed by NvM\_FirstInitAll

**Post-build time** –

**Post-build time** –

**Description** Defines whether a NVRAM block shall be processed during NvM\_ReadAll or not. This

synchronization mechanism.

be processed by NvM\_ReadAll

**Post-build time** –

**Post-build time** –

5

175 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

synchronization.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE, NVM\_NV\_BLOCK\_NUM

configured to be processed even if it doesn't have permanent RAM and/or explicit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are configured to use explicit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: NVRAM block shall be processed by NvM\_ReadAll false: NVRAM block shall not

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00117] Parameter Name** NvMSelectBlockForReadAll **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00558] Parameter Name** NvMSelectBlockForFirstInitAll

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

4

**Description** Defines whether a NVRAM block shall be processed during NvM\_WriteAll or not. This

synchronization mechanism.

be processed by NvM\_WriteAll

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Description** Defines write protection after first write. The NVRAM manager sets the write protection

176 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

and it is detected as valid and consistent during a read for it. true: Defines write protection after first write is enabled. false: Defines write protection after first write is disabled. 5

dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are configured to use explicit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

false: Static Block ID check is disabled. true: Static Block ID check is enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

bit either after the NV block was written the first time or if the block was already written

true: NVRAM block shall be processed by NvM\_WriteAll false: NVRAM block shall not

dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00072] Parameter Name** NvMWriteBlockOnce **Parent Container** [NvMBlockDescriptor](#page-163-1)

**SWS Item [ECUC\_NvM\_00532] Parameter Name** NvMStaticBlockIDCheck **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Description** Defines if the Static Block ID check is enabled.

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00549] Parameter Name** NvMSelectBlockForWriteAll **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

4

**Post-build time** –

**Description** Entry address of a block specific callback routine which shall be called in order to let

**Post-build time** –

**Post-build time** –

**Post-build time** –

177 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

type: Std\_ReturnType

be called again

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

the application copy data from RAM block to NvM module's mirror. Implementation

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

false: Write verification is disabled. true: Write Verification is enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

E\_OK: copy was successful E\_NOT\_OK: copy was not successful, callback routine to

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00534] Parameter Name** NvMWriteVerification **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucBooleanParamDef

**Description** Defines if Write Verification is enabled.

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00520]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucFunctionNameDef

**Parameter Name** NvMWriteRamBlockToNvCallback

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_NvM\_00538]**

**Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00564] Parameter Name** NvMBlockEcucPartitionRef **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Type** Reference to EcucPartition

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00567] Parameter Name** NvMBlockCipheringRef **Parent Container** [NvMBlockDescriptor](#page-163-1)

**Description** Reference to ciphering container.

**Type** Reference to [NvMBlockCiphering](#page-184-1)

**Parameter Name** NvMWriteVerificationDataSize

**Description** Defines the number of bytes to compare in each step when comparing the content of a

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

If empty, the NvM stores and restore the original user data.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Key will be located in RAM if this configuration item is not present.

The ECUC partition referenced is within the subset of the ECUC partitions where the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maps the NV block to zero or one ECUC partition to limit the access to this NV block.

**Link time** –

**Post-build time** –

178 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

NvM is mapped to.

If configured, NvM encrypt the data before storage and decrypt the data after restoring.

RAM Block and a block read back.

**Post-build time** –

**Tags:** atp.Status=draft

callback routine is called if no ROM data is available for initialization of the NVRAM block. If the container is not present, no callback routine is called for initialization of the NVRAM block

In case the container has a NvMInitBlockCallbackFnc, the NvM

In case there is no NvMInitBlockCallbackFnc, the NvM will have

callback routine which shall be invoked on termination of each asynchronous single block request [\[SWS\\_NvM\\_00113\]](#page-127-2) If the container is not present, no callback routine is called..

In case the container has a NvMSingleBlockCallbackFnc, the Nv

In case there is no NvMSingleBlockCallbackFnc, the NvM will

**Included Containers**

PartitionRef.c*()*

ence one of these ECUC partitions as well.c*()*

**SWS Item [ECUC\_NvM\_00561] Container Name** NvMInitBlockCallback **Parent Container** [NvMBlockDescriptor](#page-163-1)

**SWS Item [ECUC\_NvM\_00116] Parameter Name** NvMInitBlockCallbackFnc **Parent Container** [NvMInitBlockCallback](#page-178-1)

data.

<span id="page-178-0"></span>**10.2.4 NvMInitBlockCallback**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

[NvMInitBlockCallback](#page-178-1) 0..1 The presence of this container indicates, that a block specific

[NvMSingleBlockCallback](#page-179-1) 0..1 The presence of this container indicates, that the block specific

[NvMTargetBlockReference](#page-180-2) 1 This parameter is just a container for the parameters for EA and FEE

**[SWS\_NvM\_CONSTR\_00972]** dThe ECUC partition referenced by NvMBlockEcuc PartitionRef shall be within the subset of the ECUC partitions referenced by NvMEcuc

**[SWS\_NvM\_CONSTR\_00973]** dIf NvMEcucPartitionRef references two or more ECUC partitions, NvMBlockEcucPartitionRef shall have a multiplicity one and refer-

**Description** The presence of this container indicates, that a block specific callback routine is called

**Post-build time** –

5

179 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

<span id="page-178-1"></span>if no ROM data is available for initialization of the NVRAM block. If the container is not present, no callback routine is called for initialization of the NVRAM block with default

In case the container has a NvMInitBlockCallbackFnc, the NvM will call this function. In case there is no NvMInitBlockCallbackFnc, the NvM will have an port PNIB\_{Block}.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

with default data.

will call this function.

an port PNIB\_{Block}.

M will call this function.

have an port PNJF\_{Block}.

4 **Description** Entry address of a block specific callback routine which shall be called if no ROM data is available for initialization of the NVRAM block.

NVRAM block with default data.

**Post-build time** –

**Post-build time** –

**Description** The presence of this container indicates, that the block specific callback routine which

**Post-build time** –

**Description** Entry address of the block specific callback routine which shall be invoked on

5

180 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

PNJF\_{Block}.

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-179-0"></span>**10.2.5 NvMSingleBlockCallback**

**SWS Item [ECUC\_NvM\_00562] Container Name** NvMSingleBlockCallback **Parent Container** [NvMBlockDescriptor](#page-163-1)

**SWS Item [ECUC\_NvM\_00506] Parameter Name** NvMSingleBlockCallbackFnc **Parent Container** [NvMSingleBlockCallback](#page-179-1)

**Type** EcucFunctionNameDef

**Value Configuration Class**

**No Included Containers**

**Multiplicity Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** –

**Configuration Parameters**

**Type** EcucFunctionNameDef

If not configured, no specific callback routine shall be called for initialization of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-179-1"></span>shall be invoked on termination of each asynchronous single block request [\[SWS\\_NvM\\_00113\]](#page-127-2) If the container is not present, no callback routine is called.. In case the container has a NvMSingleBlockCallbackFnc, the NvM will call this function.

In case there is no NvMSingleBlockCallbackFnc, the NvM will have an port

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

termination of each asynchronous single block request [\[SWS\\_NvM\\_00113\]](#page-127-2).

4

**Post-build time** –

<span id="page-180-2"></span>**Post-build time** –

**Description** This parameter is just a container for the parameters for EA and FEE

**Container Name Multiplicity Scope / Dependency** [NvMEaRef](#page-180-3) 0..1 EEPROM Abstraction [NvMFeeRef](#page-181-3) 0..1 Flash EEPROM Emulation

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-180-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-180-0"></span>**10.2.6 NvMTargetBlockReference**

**SWS Item [ECUC\_NvM\_00486] Choice Container Name** NvMTargetBlockReference **Parent Container** [NvMBlockDescriptor](#page-163-1)

**SWS Item [ECUC\_NvM\_00487]**

**SWS Item [ECUC\_NvM\_00488] Parameter Name** NvMNameOfEaBlock

**Description** reference to EaBlock

**Type** Symbolic name reference to EaBlockConfiguration

**Post-build time** –

5

181 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Parent Container** [NvMTargetBlockReference](#page-180-2) **Description** EEPROM Abstraction

**Container Name** NvMEaRef

**Parent Container** [NvMEaRef](#page-180-3)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Container Choices**

<span id="page-180-1"></span>**10.2.7 NvMEaRef**

**Configuration Parameters**

**Value Configuration Class**

<span id="page-181-3"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-181-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Scope / Dependency** scope: local

**SWS Item [ECUC\_NvM\_00489]**

**SWS Item [ECUC\_NvM\_00490] Parameter Name** NvMNameOfFeeBlock

**Description** reference to FeeBlock

**Type** Symbolic name reference to FeeBlockConfiguration

**Post-build time** –

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to the DemEventParameter which shall be issued when the hardware error

5

182 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

vendor-specific error references.

has occured.

**Parent Container** [NvMTargetBlockReference](#page-180-2) **Description** Flash EEPROM Emulation

**Container Name** NvMFeeRef

**Parent Container** [NvMFeeRef](#page-181-3)

**Scope / Dependency** scope: local

<span id="page-181-1"></span>**10.2.9 NvmDemEventParameterRefs**

**SWS Item [ECUC\_NvM\_00541]**

**SWS Item [ECUC\_NvM\_00553] Parameter Name** NVM\_E\_HARDWARE **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Parent Container** [NvM](#page-156-3)

**Configuration Parameters**

**Container Name** NvmDemEventParameterRefs

**Multiplicity** 1

**Post-Build Variant Value** false

**No Included Containers**

<span id="page-181-0"></span>**10.2.8 NvMFeeRef**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "API request integrity failed" has occurred.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "loss of

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

183 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

redundancy" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00546]**

**Parameter Name** NVM\_E\_LOSS\_OF\_REDUNDANCY **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00542]**

**Parameter Name** NVM\_E\_INTEGRITY\_FAILED **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00543] Parameter Name** NVM\_E\_REQ\_FAILED **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_NvM\_00548]**

**Parameter Name** NVM\_E\_WRITE\_PROTECTED **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_NvM\_00545] Parameter Name** NVM\_E\_VERIFY\_FAILED **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Reference to the DemEventParameter which shall be issued when the error "API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "Write

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "write

**Link time** –

**Post-build time** –

**Link time** –

5

184 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

Verification failed" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Type** Symbolic name reference to DemEventParameter

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

attempt to NVRAM block with write protection" has occurred.

**Pre-compile time** X All Variants

request failed" has occurred.

**Type** Symbolic name reference to DemEventParameter

4

**Post-build time** –

**Description** Reference to the DemEventParameter which shall be issued when the error "Static Block ID check failed" has occurred.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

185 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-184-0"></span>**10.2.10 NvMBlockCiphering**

**Parent Container** [NvM](#page-156-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_NvM\_00568] Container Name** NvMBlockCiphering

**SWS Item [ECUC\_NvM\_00569]**

**Parent Container** [NvMBlockCiphering](#page-184-1)

**Parameter Name** NvMNvBlockNVRAMDataLength

**Description** Container for a chiphering of the Block.

<span id="page-184-1"></span>**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_NvM\_00544]**

**Parameter Name** NVM\_E\_WRONG\_BLOCK\_ID **Parent Container** [NvmDemEventParameterRefs](#page-181-2)

**Type** Symbolic name reference to DemEventParameter

4 **Description** This value specified the block length in case ciphered data is stored in NV RAM - in that

CSM job adds padding information).

**Link time** –

**Post-build time** –

**Description** This parameter references a CSM decrypt job used to decrypt ciphered data after

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter references a CSM encrypt job used to encrypt plain data before writing

5

186 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

reading it from NV RAM. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

NV RAM.

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 65535 **Default value** 16 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_NvM\_00570]**

**Parent Container** [NvMBlockCiphering](#page-184-1)

**Parameter Name** NvMCsmEncryptionJobReference

**Type** Symbolic name reference to CsmJob

it to the NV RAM. **Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**SWS Item [ECUC\_NvM\_00571]**

**Parent Container** [NvMBlockCiphering](#page-184-1)

**Parameter Name** NvMCsmDecryptionJobReference

**Type** Symbolic name reference to CsmJob

**Type** EcucIntegerParamDef

case the plain data length may not match the ciphered data length.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This value needs be filled out, if the ciphering, encryption and decryption, of the data is enabled for this block. It will be used instead of the NvMNvBlockLength to access the

Hint: This value can be equal or bigger than 'NvMNvBlockLength' depending on the characteristics of the referenced CSM Job inside 'NvMNameOfEncryptionJob' (e.g.

4

**[SWS\_NvM\_00030]** dBy use of configuration techniques, each application shall be enabled to declare the memory requirements at configuration time. This information shall be useable to assign memory areas and to generate the appropriate interfaces. Wrong memory assignments and conflicts in requirements (sufficient memory not available)

<span id="page-186-1"></span>**[SWS\_NvM\_00034]** dThe NVRAM memory layout configuration shall have a unique ID. The NvM module shall have a configuration identifier that is a unique property of the memory layout configuration. The ID can be either statically assigned to the configuration or it can be calculated from the configuration properties. This should be supported by a configuration tool. The ID should be changed if the block configuration changes, i.e. if a block is added or removed, or if its size or type is changed. The ID shall be stored together with the data and shall be used in addition to the data checksum to

**[SWS\_NvM\_00073]** dThe comparison between the stored configuration ID and the compiled configuration ID shall be done as the first step within the function NvM\_Read

**[SWS\_NvM\_00688]** dIn case of a detected configuration ID mismatch, the behavior of

**[SWS\_NvM\_00052]** dProvide information about used memory resources. The NvM module configuration shall provide information on how many resources of RAM, ROM and NVRAM are used. The configuration tool shall be responsible to provide detailed information about all reserved resources. The format of this information shall be com-

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

187 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager

determine the consistency of the NVRAM contents.c*[\(SRS\\_Mem\\_00135\)](#page-23-13)*

the NvM module shall be defined by a configurable option.c*()*

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

All during startup.c*()*

[ref. to doc. [\[2\]](#page-14-4)]

monly used (e.g. MAP file format).c*()*

<span id="page-186-0"></span>**10.3 Published Information**

**Scope / Dependency** scope: ECU

shall be detected at configuration time.c*()*

<span id="page-187-0"></span>**A Not applicable requirements**

<span id="page-187-1"></span>**[SWS\_NvM\_NA\_00744]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-20-5) [SRS\\_BSW\\_00404,](#page-21-6) [SRS\\_BSW\\_00405,](#page-21-7) [SRS\\_BSW\\_00170,](#page-18-2) [SRS\\_BSW\\_00398,](#page-21-8) [SRS\\_BSW\\_00399,](#page-21-9) [SRS\\_BSW\\_00400,](#page-21-10) [SRS\\_BSW\\_00416,](#page-21-11) [SRS\\_-](#page-18-3) [BSW\\_00168,](#page-18-3) [SRS\\_BSW\\_00423,](#page-21-12) [SRS\\_BSW\\_00426,](#page-22-11) [SRS\\_BSW\\_00427,](#page-22-12) [SRS\\_-](#page-22-13) [BSW\\_00432,](#page-22-13) [SRS\\_BSW\\_00375,](#page-20-6) [SRS\\_BSW\\_00422,](#page-21-13) [SRS\\_BSW\\_00417,](#page-21-14) [SRS\\_-](#page-20-7) [BSW\\_00336,](#page-20-7) [SRS\\_BSW\\_00161,](#page-18-4) [SRS\\_BSW\\_00162,](#page-18-5) [SRS\\_BSW\\_00005,](#page-18-6) [SRS\\_-](#page-21-15) [BSW\\_00415,](#page-21-15) [SRS\\_BSW\\_00164,](#page-18-7) [SRS\\_BSW\\_00325,](#page-19-4) [SRS\\_BSW\\_00342,](#page-20-8) [SRS\\_-](#page-20-9) [BSW\\_00343,](#page-20-9) [SRS\\_BSW\\_00160,](#page-18-8) [SRS\\_BSW\\_00007,](#page-18-9) [SRS\\_BSW\\_00347,](#page-20-10) [SRS\\_-](#page-19-5) [BSW\\_00307,](#page-19-5) [SRS\\_BSW\\_00335,](#page-20-11) [SRS\\_BSW\\_00314,](#page-19-6) [SRS\\_BSW\\_00348,](#page-20-12) [SRS\\_-](#page-20-13) [BSW\\_00353,](#page-20-13) [SRS\\_BSW\\_00302,](#page-19-7) [SRS\\_BSW\\_00328,](#page-19-8) [SRS\\_BSW\\_00312,](#page-19-9) [SRS\\_-](#page-18-10) [BSW\\_00006,](#page-18-10) [SRS\\_BSW\\_00304,](#page-19-10) [SRS\\_BSW\\_00378,](#page-20-14) [SRS\\_BSW\\_00306,](#page-19-11) [SRS\\_-](#page-19-12) [BSW\\_00308,](#page-19-12) [SRS\\_BSW\\_00309,](#page-19-13) [SRS\\_BSW\\_00330,](#page-19-14) [SRS\\_BSW\\_00009,](#page-18-11) [SRS\\_-](#page-18-12)*

*[BSW\\_00010,](#page-18-12) [SRS\\_BSW\\_00321,](#page-19-15) [SRS\\_BSW\\_00341,](#page-20-15) [SRS\\_BSW\\_00334\)](#page-20-16)*

188 of 188 Document ID 033: AUTOSAR\_SWS\_NVRAMManager