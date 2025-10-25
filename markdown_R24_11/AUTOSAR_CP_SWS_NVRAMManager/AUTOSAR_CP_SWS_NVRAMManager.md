• NvMBlockEcucPartitionRef multiplicity

• Corresponding API mentioned for each

• NvM\_Externals.h provided conditionally

• Obsolete requirements related to Mode

• Immediate block with CRC condition was

transitioned to recommendation

• Changes related to the concept 691

• Clarification regarding validation in Nv

• InitBlockCallback and ROM block are

• Removal for DET error NVM\_E\_

• NvM partitioning for multi-core

• NvM\_SetBlockLockStatus removed

changed to 1

Client-Server operation

Switch are removed

MemoryStackRework

• Migration from doc to latex

PARAM\_BLOCK\_TYPE

M\_WriteBlock

mutually exclusive

**Document Title** Specification of NVRAM Manager

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Document Identification No** 33

• Changes related to NVM\_E\_WRITE\_

• Port Prototypes are generated for block

• Changed Document Status from Final to

• Removed NvM\_GetActiveService API

• Remove EcuMfixed completely

• Changed single and multi block

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Correction for write protection and erase requests for NvMWriteBlockOnce blocks

• Clarification regarding implicit recovery

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added NvM\_FirstInitAll and NvM\_ GetActiveService functionalities

explicit synchronization blocks

• NvM\_SetRamBlockStatus works also for

• The interaction between NvM and BswM

• Other small clarifications and updates.

• Clarified behavior related to restoring default data for blocks and for handling of MEMIF\_BLOCK\_INVALID job result

• Added additional information related to the block states in chapter 7.2.2.14 and

• Updated NvM\_Init and NvM\_ValidateAll

• Debugging support marked as obsolete

PROTECTED

only if needed

published

callbacks

of dataset blocks

is clarified.

related subchapters

function prototypes

5

2 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• Detailed pass/fail conditions for

• Updated return values for Init and

• Updated Service Interfaces tables

• Renamed configuration parameter NvMRamBlockHeaderInclude to

• Added NvMRamBlockHeaderInclude and NvMMainFunctionPeriod configuration parameters

NvMWriteVerificationDataSize and NvMNvramBlockIdentifier parameters

• Removed chapter(s) on change

WritePRAMBlock and NvM\_ RestorePRAMBlockDefaults APIs

• Production Errors and Extended Production Errors classification

• Other small clarifications in requirement

• Added NvM\_ReadPRAMBlock, NvM\_

• Clarifications for explicit synchronization

• Modeling of Services: introduction of formal descriptions of service interfaces

• Changes regarding NvM\_CancelJobs API, NvmSetRamBlockStatus API, Init

5

callback, handling of redundant

NvMBlockHeaderInclude

• Added the NvM\_ValidateAll functionality

• Removed job postpone in case of explicit synchronization failed after configured

production errors

SingleBlock callbacks

• Other small clarifications

number of retries

• Editorial changes

• Corrected bugs for

• Editorial changes

documentation

mechanism

5

3 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

4 blocks,queue sizes and usage of

• Reworked according to the new SWS\_

• Added NvM\_CancelJobs behaviour

• Added NvM and BswM interaction

• Corrected inconsistency between C-interface and port interface

• Updated configuration parameters

loss of data during shutdown

NvMMaxNumOfWriteRetries

• Null pointer handling changed

POINTER

• Chapter 10 updated,

some ranges corrected

ID 1 shall be written

• Chapter 12 updated

5

4 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• Note in chapter 7.1.4.5 completed

• Chapter "Version check" updated

• New DET error NVM\_E\_PARAM\_

NvMMainFunctionCycleTime moved, NvMSelectBlockForWriteAll added,

• Behavior specified when NVRAM block

5

• References to DEM for production errors, new config container NvmDemEventParameterRefs

• Behavior specified to prevent possible

• NvMMaxNoOfWriteRetries renamed to

• Added NvM\_SetBlockLockStatus API

MemoryMapping

functional description

• Updated Include structure

description and range

BSWGeneral

4

AUTOSAR Release Management

AUTOSAR Release Management

2011-12-22 4.0.3

2010-09-30 3.1.5

4 • Handling of single-block callbacks during asynchronous multi-block specified.

• Some minor changes, typos corrected

• The following features had impact on

this document:

• Debugging concept

• Error handler concept

• Static Block Id Check

• Write Verification

• Read Retry

incorporated.

longer.

5

5 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• Memory related concepts

• The following major features were

• buffered read/write-operations

• Legal disclaimer revised

specified more precisely.

necessary to implement these concepts:

• Technical Office SWS Improvements are

• Requirement IDs for configuration parameters (chapter 10) added.

• Management of the RAM block state

• The NVRAM Manager doesn't support non-sequential NVRAM block IDs any

• Document meta information extended

• Small layout adaptations made

• Legal disclaimer revised

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2010-02-02 3.1.4

2008-08-13 3.1.1

2007-12-21 3.0.1

• AUTOSAR service description added in

• Reentrancy of callback functions

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template.

• Major changes in chapter 10

• Initial release

6 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• Details regarding memory hardware abstraction addressing scheme added

• Document structure adapted to common

• Structure of document changed partly

4

chapter 11

specified

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2007-01-24 2.1.15

2006-05-16 2.0

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

7 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-12-0) 13

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related documentation](#page-15-0) 16

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-18-0) 19

[6 Requirements Tracing](#page-20-0) 21

[7 Functional specification](#page-24-0) 25

8 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

[7.1 Basic architecture guidelines](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Layer structure](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Addressing scheme for the memory hardware abstraction](#page-24-3) . . 25 [7.1.2.1 Examples](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.1.3 Basic storage objects](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.3.1 NV block](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.3.2 RAM block](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.3.3 ROM block](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.1.3.4 Administrative block](#page-29-1) . . . . . . . . . . . . . . . . . . 30 [7.1.3.5 NV Block Header](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [7.1.4 Block management types](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [7.1.4.1 Block management types overview](#page-30-2) . . . . . . . . . . 31 [7.1.4.2 NVRAM block structure](#page-31-0) . . . . . . . . . . . . . . . . 32 [7.1.4.3 NVRAM block descriptor table](#page-32-0) . . . . . . . . . . . . . 33 [7.1.4.4 Native NVRAM block](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [7.1.4.5 Redundant NVRAM block](#page-32-2) . . . . . . . . . . . . . . . 33 [7.1.4.6 Dataset NVRAM block](#page-34-0) . . . . . . . . . . . . . . . . . 35 [7.1.4.7 NVRAM Manager API configuration classes](#page-35-0) . . . . . 36 [7.1.5 Scan order / priority scheme](#page-38-0) . . . . . . . . . . . . . . . . . . 39 [7.2 General behavior](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.2.1 Functional requirements](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [7.2.2 Design notes](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[5.1 File structure](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.1 Header file structure](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2 Memory abstraction modules](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . 19 [5.3 CRC module](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.4 Capability of the underlying drivers](#page-18-5) . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input documents & related standards and norms](#page-15-1) . . . . . . . . . . . . 16 [3.2 Related specification](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2 Applicability to car domains](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.3 Conflicts](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[7.2.2.1 NVRAM manager startup](#page-42-1) . . . . . . . . . . . . . . . 43 [7.2.2.2 NVRAM manager shutdown](#page-43-0) . . . . . . . . . . . . . . 44 [7.2.2.3 \(Quasi\) parallel write access to the NvM module](#page-43-1) . . 44 [7.2.2.4 NVRAM block consistency check](#page-43-2) . . . . . . . . . . . 44 [7.2.2.5 Error recovery](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [7.2.2.6 Recovery of a RAM block with ROM data](#page-45-0) . . . . . . 46 [7.2.2.7 Implicit recovery of a RAM block with ROM default data](#page-45-1) 46 [7.2.2.8 Explicit recovery of a RAM block with ROM default data](#page-46-0) 47

[7.2.2.9 Detection of an incomplete write operation to a NV](#page-47-0)

[7.2.2.12 General handling of asynchronous requests/ job pro-](#page-48-0)

[7.2.2.15 Communication and implicit synchronization be-](#page-54-0)

[7.2.2.16 Normal and extended runtime preparation of](#page-57-0)

[7.2.2.17 Communication and explicit synchronization be-](#page-58-0)

[7.3 Error Classification](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.3.1 Development Errors](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.3.2 Runtime Errors](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.3.3 Production Errors](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.3.3.1 NVM\\_E\\_HARDWARE](#page-77-2) . . . . . . . . . . . . . . . . . 78 [7.3.4 Extended Production Errors](#page-78-0) . . . . . . . . . . . . . . . . . . . 79 [7.3.4.1 NVM\\_E\\_INTEGRITY\\_FAILED](#page-79-0) . . . . . . . . . . . . . 80 [7.3.4.2 NVM\\_E\\_REQ\\_FAILED](#page-79-1) . . . . . . . . . . . . . . . . . 80 [7.3.4.3 NVM\\_E\\_WRONG\\_BLOCK\\_ID](#page-80-0) . . . . . . . . . . . . 81 [7.3.4.4 NVM\\_E\\_VERIFY\\_FAILED](#page-80-1) . . . . . . . . . . . . . . . 81 [7.3.4.5 NVM\\_E\\_LOSS\\_OF\\_REDUNDANCY](#page-81-0) . . . . . . . . . 82

[8 API specification](#page-82-0) 83

9 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

[8.1 Imported types](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.2 Type definitions](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.2.1 NvM\\_ConfigType](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.2.2 NvM\\_MultiBlockRequestType](#page-83-0) . . . . . . . . . . . . . . . . . . 84

[7.2.2.18 Static Block ID Check](#page-63-0) . . . . . . . . . . . . . . . . . 64 [7.2.2.19 Read Retry](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . 64 [7.2.2.20 Write Verification](#page-64-0) . . . . . . . . . . . . . . . . . . . . 65 [7.2.2.21 Comparing NV data in NvM](#page-65-0) . . . . . . . . . . . . . . 66 [7.2.2.22 NvM and BswM interaction](#page-65-1) . . . . . . . . . . . . . . 66 [7.2.2.23 Block Compression](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [7.2.2.24 Block Ciphering](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68

[7.2.2.10 Termination of a single block request](#page-47-1) . . . . . . . . . 48 [7.2.2.11 Termination of a multi block request](#page-47-2) . . . . . . . . . . 48

[7.2.2.13 NVRAM block write protection](#page-49-0) . . . . . . . . . . . . . 50 [7.2.2.14 Validation and modification of RAM block data](#page-50-0) . . . . 51

[block](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[cessing](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49

[tween application and NVRAM manager](#page-54-0) . . . . . . . 55

[NVRAM blocks](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58

[tween application and NVRAM manager](#page-58-0) . . . . . . . 59

[8.3 Function definitions](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.1 Synchronous requests](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.1.1 NvM\\_Init](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.3.1.2 NvM\\_SetDataIndex](#page-84-0) . . . . . . . . . . . . . . . . . . . 85 [8.3.1.3 NvM\\_GetDataIndex](#page-85-0) . . . . . . . . . . . . . . . . . . 86 [8.3.1.4 NvM\\_SetBlockProtection](#page-86-0) . . . . . . . . . . . . . . . . 87 [8.3.1.5 NvM\\_GetErrorStatus](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.3.1.6 NvM\\_GetVersionInfo](#page-88-0) . . . . . . . . . . . . . . . . . . 89 [8.3.1.7 NvM\\_SetRamBlockStatus](#page-88-1) . . . . . . . . . . . . . . . 89 [8.3.1.8 NvM\\_CancelJobs](#page-91-0) . . . . . . . . . . . . . . . . . . . . 92 [8.3.2 Asynchronous single block requests](#page-93-0) . . . . . . . . . . . . . . 94 [8.3.2.1 NvM\\_ReadBlock](#page-93-1) . . . . . . . . . . . . . . . . . . . . 94 [8.3.2.2 NvM\\_WriteBlock](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 [8.3.2.3 NvM\\_RestoreBlockDefaults](#page-101-0) . . . . . . . . . . . . . . 102 [8.3.2.4 NvM\\_EraseNvBlock](#page-104-0) . . . . . . . . . . . . . . . . . . 105 [8.3.2.5 NvM\\_InvalidateNvBlock](#page-105-0) . . . . . . . . . . . . . . . . 106 [8.3.2.6 NvM\\_ReadPRAMBlock](#page-107-0) . . . . . . . . . . . . . . . . 108 [8.3.2.7 NvM\\_WritePRAMBlock](#page-110-0) . . . . . . . . . . . . . . . . 111 [8.3.2.8 NvM\\_RestorePRAMBlockDefaults](#page-114-0) . . . . . . . . . . 115 [8.3.3 Asynchronous multi block requests](#page-116-0) . . . . . . . . . . . . . . . 117 [8.3.3.1 NvM\\_ReadAll](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . 117 [8.3.3.2 NvM\\_WriteAll](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . 125 [8.3.3.3 NvM\\_CancelWriteAll](#page-127-0) . . . . . . . . . . . . . . . . . . 128 [8.3.3.4 NvM\\_ValidateAll](#page-129-0) . . . . . . . . . . . . . . . . . . . . 130 [8.3.3.5 NvM\\_FirstInitAll](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [8.3.3.6 Callback notifications](#page-135-0) . . . . . . . . . . . . . . . . . . 136

[8.4 Scheduled functions](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [8.5 Expected interfaces](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [8.5.1 Mandatory Interfaces](#page-138-1) . . . . . . . . . . . . . . . . . . . . . . 139 [8.5.2 Optional Interfaces](#page-139-0) . . . . . . . . . . . . . . . . . . . . . . . . 140 [8.5.3 Configurable interfaces](#page-140-0) . . . . . . . . . . . . . . . . . . . . . 141 [8.5.3.1 Single block job end notification](#page-141-0) . . . . . . . . . . . . 142 [8.5.3.2 Multi block job end notification](#page-142-0) . . . . . . . . . . . . . 143 [8.5.3.3 Callback function for block initialization](#page-142-1) . . . . . . . . 143 [8.5.3.4 Callback function for RAM to NvM copy](#page-144-0) . . . . . . . 145 [8.5.3.5 Callback function for NvM to RAM copy](#page-144-1) . . . . . . . 145

[8.6 API Overview](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [8.7 Service Interfaces](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [8.7.1 Client-Server-Interfaces](#page-146-1) . . . . . . . . . . . . . . . . . . . . . 147 [8.7.1.1 NvM\\_Admin](#page-146-2) . . . . . . . . . . . . . . . . . . . . . . . 147 [8.7.1.2 NvM\\_Mirror](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . 148 [8.7.1.3 NvM\\_NotifyInitBlock](#page-147-1) . . . . . . . . . . . . . . . . . . 148 [8.7.1.4 NvM\\_NotifyJobFinished](#page-148-0) . . . . . . . . . . . . . . . . 149 [8.7.1.5 NvM\\_Service](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . 150 [8.7.2 Implementation Data Types](#page-153-0) . . . . . . . . . . . . . . . . . . . 154 [8.7.2.1 ImplementationDataType NvM\\_RequestResultType](#page-153-1) . 154

10 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

[8.7.2.2 ImplementationDataType NvM\\_BlockIdType](#page-155-0) . . . . . 156 [8.7.2.3 ImplementationDataType NvM\\_InitBlockRequestType](#page-155-1) 156 [8.7.2.4 ImplementationDataType NvM\\_BlockRequestType](#page-156-0) . 157 [8.7.3 Ports](#page-156-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [8.7.3.1 NvM\\_PAdmin\\_{Block}](#page-156-2) . . . . . . . . . . . . . . . . . 157 [8.7.3.2 NvM\\_PM\\_{Block}](#page-157-0) . . . . . . . . . . . . . . . . . . . . 158 [8.7.3.3 NvM\\_PNIB\\_{Block}](#page-157-1) . . . . . . . . . . . . . . . . . . . 158 [8.7.3.4 NvM\\_PNJF\\_{Block}](#page-158-0) . . . . . . . . . . . . . . . . . . 159 [8.7.3.5 NvM\\_PS\\_{Block}](#page-158-1) . . . . . . . . . . . . . . . . . . . . 159

[9 Sequence diagrams](#page-160-0) 161

[10 Configuration specification](#page-170-0) 171

[A Not applicable requirements](#page-212-0) 213

[B Change history of AUTOSAR traceable items](#page-213-0) 214

11 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

[lease R24-11](#page-213-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 214 [B.1.1 Added Specification Items in R24-11](#page-213-2) . . . . . . . . . . . . . . 214 [B.1.2 Changed Specification Items in R24-11](#page-213-3) . . . . . . . . . . . . 214 [B.1.3 Deleted Specification Items in R24-11](#page-213-4) . . . . . . . . . . . . . 214

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-213-1)

[10.1 How to read this chapter](#page-170-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.2 Containers and configuration parameters](#page-170-2) . . . . . . . . . . . . . . . . . 171 [10.2.1 NvM](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.2 NvMCommon](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.3 NvMBlockDescriptor](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . 182 [10.2.4 NvMInitBlockCallback](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . 201 [10.2.5 NvMSingleBlockCallback](#page-202-0) . . . . . . . . . . . . . . . . . . . . 203 [10.2.6 NvMTargetBlockReference](#page-203-0) . . . . . . . . . . . . . . . . . . . 204 [10.2.7 NvMEaRef](#page-203-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 204 [10.2.8 NvMFeeRef](#page-204-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 205 [10.2.9 NvmDemEventParameterRefs](#page-205-0) . . . . . . . . . . . . . . . . . 206 [10.2.10 NvMBlockCiphering](#page-208-0) . . . . . . . . . . . . . . . . . . . . . . . 209 [10.3 Published Information](#page-211-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 212

[9.1 Synchronous calls](#page-160-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [9.1.1 NvM\\_Init](#page-160-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [9.1.2 NvM\\_SetDataIndex](#page-160-3) . . . . . . . . . . . . . . . . . . . . . . . 161 [9.1.3 NvM\\_GetDataIndex](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . 162 [9.1.4 NvM\\_SetBlockProtection](#page-161-1) . . . . . . . . . . . . . . . . . . . . 162 [9.1.5 NvM\\_GetErrorStatus](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . 163 [9.1.6 NvM\\_GetVersionInfo](#page-162-1) . . . . . . . . . . . . . . . . . . . . . . 163 [9.2 Asynchronous calls](#page-162-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 163 [9.2.1 Asynchronous call with polling](#page-162-3) . . . . . . . . . . . . . . . . . 163 [9.2.2 Asynchronous call with callback](#page-163-0) . . . . . . . . . . . . . . . . 164 [9.2.3 Cancellation of a Multi Block Request](#page-164-0) . . . . . . . . . . . . . 165 [9.2.4 BswM Interraction](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . 166

[B.1.4 Added Constraints in R24-11](#page-213-5) . . . . . . . . . . . . . . . . . . 214 [B.1.5 Changed Constraints in R24-11](#page-213-6) . . . . . . . . . . . . . . . . 214 [B.1.6 Deleted Constraints in R24-11](#page-213-7) . . . . . . . . . . . . . . . . . 214

[lease R23-11](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 215 [B.2.1 Added Specification Items in R23-11](#page-214-1) . . . . . . . . . . . . . . 215 [B.2.2 Changed Specification Items in R23-11](#page-214-2) . . . . . . . . . . . . 215 [B.2.3 Deleted Specification Items in R23-11](#page-214-3) . . . . . . . . . . . . . 215 [B.2.4 Added Constraints in R23-11](#page-215-0) . . . . . . . . . . . . . . . . . . 216 [B.2.5 Changed Constraints in R23-11](#page-215-1) . . . . . . . . . . . . . . . . 216 [B.2.6 Deleted Constraints in R23-11](#page-215-2) . . . . . . . . . . . . . . . . . 216

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-214-0)

12 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-12-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module NVRAM Manager (NvM).

and/or a FLASH EEPROM emulation device.

-

This specification describes the functionality, API and the configuration of the

The NvM module shall provide services to ensure the data storage and maintenance of NV (non volatile) data according to their individual requirements in an automotive environment. The NvM module shall be able to administrate the NV data of an EEPROM

The NvM module shall provide the required synchronous/asynchronous services for

The relationship between the different blocks can be visualized in the following picture:

**Figure 1.1: Memory Structure of Different Block Types**

13 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the management and the maintenance of NV data (init/read/write/control).

**Figure 1.2: Logical Structure of Different Block Types**

14 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

"NVRAM block". Several "Basic Storage Objects" can be used to build a NVRAM Block. A "Basic Storage Object" can reside in different memory locations (RAM/ROM/NV

needed to administrate and to store a block of NV data.

(configurable) individual composition of a NVRAM Block in chunks of different mandatory/optional Basic Storage Objects and the subsequent handling of this NVRAM

represents the part of a "NVRAM Block" which resides in

represents the part of a "NVRAM Block" which resides in the ROM. The "ROM Block" is an optional part of a

the part of a "NVRAM Block" which resides in the NV memory. The "NV Block" is a mandatory part of a

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-15-3) AUTOSAR glossary].

Abbreviation / Acronym: Description:

• NV • Non volatile

• FEE • Flash EEPROM Emulation • EA • EEPROM Abstraction • FCFS • First come first served

The glossary below includes acronyms and abbreviations relevant to the NvM module

memory).

block.

the RAM.

• See [\[SWS\\_NvM\\_00126\]](#page-27-3)

"NVRAM Block". [\[SWS\\_NvM\\_00020\]](#page-29-2)

"NVRAM Block". [\[SWS\\_NvM\\_00125\]](#page-27-4)

mechanism "Static Block ID" is enabled.

resides in RAM. The "Administrative Block" is a

mandatory part of a "NVRAM Block". [\[SWS\\_NvM\\_00135\]](#page-29-3)

• Basic Storage Object • A "Basic Storage Object" is the smallest entity of a

• NVRAM Block • The "NVRAM Block" is the entire structure, which is

• NV data • The data to be stored in Non-Volatile memory. • Block Management Type • Type of the NVRAM Block. It depends on the

• RAM Block • The "RAM Block" is a "Basic Storage Object". It

• ROM Block • The "ROM Block" is a "Basic Storage Object". It

• NV Block • The "NV Block" is a "Basic Storage Object". It represents

• NV Block Header • Additional information included in the NV Block if the

• Administrative Block • The "Administrative Block" is a "Basic Storage Object". It

• DET • Default Error Tracer - module to which development errors

• DEM • Diagnostic Event Manager - module to which production

15 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

are reported.

relevant errors are reported

<span id="page-15-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-5"></span>[3] Layered Software Architecture

<span id="page-15-9"></span>[7] Specification of CRC Routines

<span id="page-15-10"></span>[8] Specification of EEPROM Driver

<span id="page-15-11"></span>[9] Specification of Flash Driver

AUTOSAR\_CP\_SWS\_CRCLibrary

AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-15-13"></span>[11] Requirements on Memory Services

AUTOSAR\_CP\_SWS\_EEPROMDriver

<span id="page-15-12"></span>[10] Requirements on I/O Hardware Abstraction AUTOSAR\_CP\_RS\_IOHWAbstraction

AUTOSAR\_CP\_RS\_MemoryServices

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-15-16"></span>[14] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-15-2"></span>**3.2 Related specification**

<span id="page-15-14"></span>[12] General Requirements on Basic Software Modules

<span id="page-15-15"></span>[13] Requirements on Software Component Template

General], which is also valid for NVRAMManager.

AUTOSAR\_CP\_RS\_SoftwareComponentTemplate

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-15-4) SWS BSW

16 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-15-6"></span>[4] Specification of EEPROM Abstraction

<span id="page-15-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_EEPROMAbstraction

AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

<span id="page-15-7"></span>[5] Specification of Flash EEPROM Emulation

<span id="page-15-8"></span>[6] Specification of Memory Abstraction Interface

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-15-3"></span>[1] Glossary

<span id="page-15-1"></span>**3.1 Input documents & related standards and norms**

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

quired specification for NVRAMManager.

<span id="page-17-0"></span>**4 Constraints and assumptions**

interpreted and handled by the application at least.

<span id="page-17-2"></span>**4.2 Applicability to car domains**

called modules are executed; ...)

for blocks which need an en/decryption)

Limitations are given mainly by the finite number of "Block Management Types" and their individual treatment of NV data. These limits can be reduced by an enhanced user defined management information, which can be stored as a structured part of the real NV data. In this case the user defined management information has to be

The NvM can be configured to use functionality from other modules or integrator code. Examples include the en/decryption of block data using Csm or the compression of

• the required **functionality is available** at the time NvM uses it (e.g. the called Csm is already initialized [or not yet de-initialized]; needed main functions in

• the required **time is available** (e.g. cryptographic algorithms may need some time and therefore the read/write functionality of the NvM may take much longer

18 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

block data. It is the responsibility of the integrator to ensure that:

<span id="page-17-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-17-3"></span>**4.3 Conflicts**

<span id="page-18-0"></span>**5 Dependencies to other modules**

<span id="page-18-1"></span>**5.1 File structure**

<span id="page-18-2"></span>**5.1.1 Header file structure**

If. [ref. to doc. [\[4\]](#page-15-6), [\[5\]](#page-15-7), [\[6\]](#page-15-8)]

<span id="page-18-4"></span>**5.3 CRC module**

The include file structure shall be as follows:

<span id="page-18-3"></span>**5.2 Memory abstraction modules**

provided externally [ref. to ch. [8.5.2\]](#page-139-0).[ref. to doc. [\[7\]](#page-15-9)]

<span id="page-18-5"></span>**5.4 Capability of the underlying drivers**

This section describes the relations to other modules within the basic software.

**[SWS\_NvM\_00554]** dNvM module shall include NvM.h, Dem.h, MemIf.h.c

**[SWS\_NvM\_00691]** dOnly NvM.h shall be included by the upper layer.c

The memory abstraction modules abstract the NvM module from the subordinated drivers which are hardware dependent [ref. to doc. [\[3\]](#page-15-5)]. The memory abstraction modules provide a runtime translation of each block access initiated by the NvM module to select the corresponding driver functions which are unique for all configured EEPROM or FLASH storage devices. The memory abstraction module is chosen via the NVRAM block device ID which is configured for each NVRAM block. NvM access the memory abstraction modules through memory abstraction interface module, Mem

The NvM module uses CRC generation routines (8/16/32 bit) to check and to generate CRC for NVRAM blocks as a configurable option. The CRC routines have to be

A set of underlying driver functions has to be provided for every configured NVRAM device as, for example, internal or external EEPROM or FLASH devices. The unique driver functions inside each set of driver functions are selected during runtime via a memory hardware abstraction module (see chapter [5.2\)](#page-18-3). A set of driver functions has

19 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

to include all the needed functions to write to, to read from or to maintain (e.g. erase)

20 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

a configured NVRAM device.[ref. to doc. [\[8\]](#page-15-10), [\[9\]](#page-15-11)]

[\[SWS\\_NvM\\_00399\]](#page-84-1) [\[SWS\\_NvM\\_00400\]](#page-84-2)

[\[SWS\\_NvM\\_00027\]](#page-70-0) [\[SWS\\_NvM\\_91004\]](#page-69-2)

[\[SWS\\_NvM\\_00467\]](#page-141-1) [\[SWS\\_NvM\\_00468\]](#page-142-2)

[\[SWS\\_NvM\\_00467\]](#page-141-1) [\[SWS\\_NvM\\_00468\]](#page-142-2)

[\[SWS\\_NvM\\_00465\]](#page-139-1) [\[SWS\\_NvM\\_00466\]](#page-139-2)

[\[SWS\\_NvM\\_00465\]](#page-139-1) [\[SWS\\_NvM\\_00466\]](#page-139-2)

[\[SWS\\_NvM\\_00027\]](#page-70-0) [\[SWS\\_NvM\\_91004\]](#page-69-2)

[\[SWS\\_NvM\\_00400\]](#page-84-2) [\[SWS\\_NvM\\_91004\]](#page-69-2)

[\[SWS\\_NvM\\_00447\]](#page-83-4)

[\[SWS\\_NvM\\_00464\]](#page-137-1)

[\[SWS\\_NvM\\_00464\]](#page-137-1)

[\[SWS\\_NvM\\_00027\]](#page-70-0)

[\[SWS\\_NvM\\_00469\]](#page-142-3)

[\[SWS\\_NvM\\_00469\]](#page-142-3)

[\[SWS\\_NvM\\_00464\]](#page-137-1)

<span id="page-20-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[10\]](#page-15-12), [\[11\]](#page-15-13), [\[12\]](#page-15-14) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

<span id="page-20-6"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_NvM\\_00027\]](#page-70-0) [\[SWS\\_NvM\\_91004\]](#page-69-2)

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

inside the Basic Software Modules shall be compatible with the strategy

Modules shall check passed API

strictly separate error and status

specified if it is called from interrupt

<span id="page-20-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_NvM\\_91004\]](#page-69-2)

callback functions are allowed to

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other modules

configuration and conditions for

configuration structure as single

template shall provide means to model the defined trigger conditions

<span id="page-20-1"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_NvM\\_00332\]](#page-41-0)

of schedulable objects

<span id="page-20-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_NvM\\_00027\]](#page-70-0) [\[SWS\\_NvM\\_91004\]](#page-69-2)

<span id="page-20-4"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_NvM\\_00027\]](#page-70-0) [\[SWS\\_NvM\\_00399\]](#page-84-1)

5

21 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-20-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-20-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built

<span id="page-20-8"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-20-7"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

context or not

have parameters

<span id="page-20-17"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-20-16"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-20-12"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

description

they require

<span id="page-20-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-20-11"></span>**[SRS\_BSW\_00425]** The BSW module description

detecting an error

<span id="page-20-14"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-20-15"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-20-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

used in the system

parameters for validity

[\[SWS\\_NvM\\_00467\]](#page-141-1) [\[SWS\\_NvM\\_00468\]](#page-142-2) [\[SWS\\_NvM\\_00469\]](#page-142-3) [\[SWS\\_NvM\\_00539\]](#page-144-2)

[\[SWS\\_NvM\\_00162\]](#page-43-3) [\[SWS\\_NvM\\_00698\]](#page-54-1)

[\[SWS\\_NvM\\_00010\]](#page-93-2) [\[SWS\\_NvM\\_00051\]](#page-24-4) [\[SWS\\_NvM\\_00122\]](#page-25-1) [\[SWS\\_NvM\\_00195\]](#page-93-3) [\[SWS\\_NvM\\_00196\]](#page-93-4) [\[SWS\\_NvM\\_00454\]](#page-93-5) [\[SWS\\_NvM\\_00629\]](#page-73-0) [\[SWS\\_NvM\\_00764\]](#page-107-1) [\[SWS\\_NvM\\_00765\]](#page-107-2) [\[SWS\\_NvM\\_00766\]](#page-107-3) [\[SWS\\_NvM\\_00825\]](#page-72-0) [\[SWS\\_NvM\\_00898\]](#page-94-0)

[\[SWS\\_NvM\\_00051\]](#page-24-4) [\[SWS\\_NvM\\_00122\]](#page-25-1) [\[SWS\\_NvM\\_00210\]](#page-98-0) [\[SWS\\_NvM\\_00410\]](#page-98-1) [\[SWS\\_NvM\\_00455\]](#page-97-1) [\[SWS\\_NvM\\_00622\]](#page-72-1) [\[SWS\\_NvM\\_00793\]](#page-110-1) [\[SWS\\_NvM\\_00794\]](#page-111-0) [\[SWS\\_NvM\\_00897\]](#page-65-2) [\[SWS\\_NvM\\_00900\]](#page-98-2)

[\[SWS\\_NvM\\_00012\]](#page-101-1) [\[SWS\\_NvM\\_00051\]](#page-24-4) [\[SWS\\_NvM\\_00122\]](#page-25-1) [\[SWS\\_NvM\\_00266\]](#page-102-0) [\[SWS\\_NvM\\_00267\]](#page-102-1) [\[SWS\\_NvM\\_00435\]](#page-102-2) [\[SWS\\_NvM\\_00456\]](#page-101-2) [\[SWS\\_NvM\\_00813\]](#page-114-1) [\[SWS\\_NvM\\_00814\]](#page-114-2) [\[SWS\\_NvM\\_00816\]](#page-114-3) [\[SWS\\_NvM\\_00817\]](#page-115-0) [\[SWS\\_NvM\\_00893\]](#page-73-1) [\[SWS\\_NvM\\_00894\]](#page-73-2) [\[SWS\\_NvM\\_00902\]](#page-102-3) [\[SWS\\_NvM\\_00903\]](#page-102-4) [\[SWS\\_NvM\\_00951\]](#page-46-1)

[\[SWS\\_NvM\\_00015\]](#page-88-2) [\[SWS\\_NvM\\_00451\]](#page-87-1) [\[SWS\\_NvM\\_00895\]](#page-117-0) [\[SWS\\_NvM\\_00896\]](#page-124-1)

[\[SWS\\_NvM\\_00164\]](#page-43-4) [\[SWS\\_NvM\\_00897\]](#page-65-2)

[\[SWS\\_NvM\\_00825\]](#page-72-0) [\[SWS\\_NvM\\_00910\]](#page-91-1) [\[SWS\\_NvM\\_00911\]](#page-91-2) [\[SWS\\_NvM\\_00948\]](#page-77-3)

[\[SWS\\_NvM\\_00051\]](#page-24-4) [\[SWS\\_NvM\\_00122\]](#page-25-1)

[\[SWS\\_NvM\\_00016\]](#page-87-2) [\[SWS\\_NvM\\_00450\]](#page-86-1)

[\[SWS\\_NvM\\_00540\]](#page-144-3)

[\[SWS\\_NvM\\_00157\]](#page-42-2)

[\[SWS\\_NvM\\_00699\]](#page-55-0)

[\[SWS\\_NvM\\_00899\]](#page-94-1)

[\[SWS\\_NvM\\_00901\]](#page-99-0)

[\[SWS\\_NvM\\_00442\]](#page-25-2)

[\[SWS\\_NvM\\_00162\]](#page-43-3)

[\[SWS\\_NvM\\_00463\]](#page-136-0)

4

**Requirement Description Satisfied by**

software components shall be invoked by the Basis SW

independent from its underlying

mechanism to handle multiple, concurrent read / write requests

functionality to read out data associated with an NVRAM block from the non-volatile memory

functionality to store data associated with an NVRAM block in the non-volatile memory

functionality to restore an NVRAM block's associated data from ROM

functionality to read out the status of

an implicit way of accessing blocks in the NVRAM and in the shared

manager to persistent memory shall be executed quasi-parallel to normal

declare the memory requirements at

enabling/disabling a write protection for each NVRAM block individually

5

22 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

memory hardware.

<span id="page-21-13"></span>**[SRS\_BSW\_00457]** Callback functions of Application

<span id="page-21-5"></span>**[SRS\_Mem\_00011]** The NVRAM manager shall be

<span id="page-21-6"></span>**[SRS\_Mem\_00013]** The NVRAM manager shall provide a

<span id="page-21-1"></span>**[SRS\_Mem\_00016]** The NVRAM manager shall provide

<span id="page-21-2"></span>**[SRS\_Mem\_00017]** The NVRAM manager shall provide

<span id="page-21-3"></span>**[SRS\_Mem\_00018]** The NVRAM manager shall provide

defaults

<span id="page-21-11"></span>**[SRS\_Mem\_00020]** The NVRAM manager shall provide

<span id="page-21-4"></span>**[SRS\_Mem\_00027]** The NVRAM manager shall provide

<span id="page-21-8"></span>**[SRS\_Mem\_00030]** The NVRAM manager shall

<span id="page-21-7"></span>**[SRS\_Mem\_00034]** Write accesses of the NVRAM

<span id="page-21-9"></span>**[SRS\_Mem\_00038]** Treatable errors shall not affect other

<span id="page-21-0"></span>**[SRS\_Mem\_00041]** Each application shall be enabled to

<span id="page-21-12"></span>**[SRS\_Mem\_00125]** For each block a notification shall be configurable

<span id="page-21-10"></span>**[SRS\_Mem\_00127]** The NVRAM manager shall allow

read/write operations

implement mechanisms for consistency/integrity checks of data

memory (RAM).

saved in NVRAM

operation of the ECU

software components

configuration time

[\[SWS\\_NvM\\_00165\]](#page-44-1) [\[SWS\\_NvM\\_00582\]](#page-64-1)

[\[SWS\\_NvM\\_00849\]](#page-65-3) [\[SWS\\_NvM\\_00850\]](#page-65-4) [\[SWS\\_NvM\\_00852\]](#page-99-1) [\[SWS\\_NvM\\_00853\]](#page-111-1) [\[SWS\\_NvM\\_00854\]](#page-125-0) [\[SWS\\_NvM\\_00906\]](#page-90-0)

[\[SWS\\_NvM\\_00855\]](#page-129-1) [\[SWS\\_NvM\\_00856\]](#page-129-2) [\[SWS\\_NvM\\_00857\]](#page-129-3) [\[SWS\\_NvM\\_00858\]](#page-129-4) [\[SWS\\_NvM\\_00859\]](#page-130-1) [\[SWS\\_NvM\\_00860\]](#page-130-2) [\[SWS\\_NvM\\_00861\]](#page-130-3) [\[SWS\\_NvM\\_00862\]](#page-130-4)

[\[SWS\\_NvM\\_00051\]](#page-24-4) [\[SWS\\_NvM\\_00123\]](#page-25-3)

[\[SWS\\_NvM\\_00325\]](#page-49-1) [\[SWS\\_NvM\\_00326\]](#page-49-2)

[\[SWS\\_NvM\\_00171\]](#page-45-2) [\[SWS\\_NvM\\_00172\]](#page-45-3)

[\[SWS\\_NvM\\_00421\]](#page-106-0) [\[SWS\\_NvM\\_00459\]](#page-105-1)

[\[SWS\\_NvM\\_00051\]](#page-24-4) [\[SWS\\_NvM\\_00122\]](#page-25-1)

[\[SWS\\_NvM\\_00454\]](#page-93-5) [\[SWS\\_NvM\\_00460\]](#page-116-2) [\[SWS\\_NvM\\_00540\]](#page-144-3) [\[SWS\\_NvM\\_00764\]](#page-107-1)

[\[SWS\\_NvM\\_00019\]](#page-128-0) [\[SWS\\_NvM\\_00458\]](#page-127-1)

[\[SWS\\_NvM\\_00208\]](#page-98-3) [\[SWS\\_NvM\\_00384\]](#page-40-2) [\[SWS\\_NvM\\_00472\]](#page-51-0) [\[SWS\\_NvM\\_00622\]](#page-72-1)

[\[SWS\\_NvM\\_00032\]](#page-38-1) [\[SWS\\_NvM\\_00378\]](#page-39-0)

[\[SWS\\_NvM\\_00034\]](#page-211-1)

[\[SWS\\_NvM\\_00909\]](#page-91-3)

[\[SWS\\_NvM\\_00863\]](#page-75-0)

[\[SWS\\_NvM\\_00442\]](#page-25-2)

[\[SWS\\_NvM\\_00448\]](#page-84-3)

[\[SWS\\_NvM\\_00577\]](#page-49-3)

[\[SWS\\_NvM\\_00442\]](#page-25-2)

[\[SWS\\_NvM\\_00397\]](#page-49-4)

[\[SWS\\_NvM\\_00904\]](#page-60-0)

[\[SWS\\_NvM\\_00461\]](#page-124-2)

[\[SWS\\_NvM\\_00798\]](#page-111-2)

[\[SWS\\_NvM\\_00564\]](#page-38-2)

4

**Requirement Description Satisfied by**

'NVRAM redundant'

Block during runtime

data in blocks of management type

functionality for determining updates of data associated with an NVRAM

service for auto-validating NVRAM

to access multiple non-volatile

service for the selection of valid

static configuration of a default write protection (on/off) for each NVRAM

ROM default data to the data area of the corresponding RAM block if it can not read data from NV into RAM

service to invalidate a block of data in

non-continuous RAM block allocation

NVRAM shall never be erased nor be replaced with the default ROM data

service to check and load those NVRAM blocks, configured to have a permanent RAM data block to RAM

two classes of RAM data blocks

function, which triggers update of integrity information and saving of RAM data blocks to NV memory

function for aborting the shutdown

guarantee that an accepted write request will be processed

prioritization for job processing order

5

23 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the non-volatile memory

in the global RAM area

after first initialization

unique configuration identifier

<span id="page-22-4"></span>**[SRS\_Mem\_00129]** The NVRAM manager shall repair

<span id="page-22-16"></span>**[SRS\_Mem\_00135]** The NVRAM manager shall have an

<span id="page-22-9"></span>**[SRS\_Mem\_00136]** The NVRAM manager shall provide

<span id="page-22-10"></span>**[SRS\_Mem\_00137]** The NVRAM manager shall provide a

blocks

<span id="page-22-0"></span>**[SRS\_Mem\_08000]** The NVRAM manager shall be able

<span id="page-22-11"></span>**[SRS\_Mem\_08007]** The NVRAM manager shall provide a

<span id="page-22-6"></span>**[SRS\_Mem\_08009]** The NVRAM Manager shall allow a

block

<span id="page-22-5"></span>**[SRS\_Mem\_08010]** The NVRAM manager shall copy the

<span id="page-22-13"></span>**[SRS\_Mem\_08011]** The NVRAM manager shall provide a

<span id="page-22-1"></span>**[SRS\_Mem\_08014]** The NVRAM manager shall allow a

<span id="page-22-12"></span>**[SRS\_Mem\_08533]** The NVRAM manager shall provide a

<span id="page-22-8"></span>**[SRS\_Mem\_08534]** The NVRAM manager shall support

<span id="page-22-14"></span>**[SRS\_Mem\_08535]** The NVRAM manager shall provide a

<span id="page-22-15"></span>**[SRS\_Mem\_08540]** The NVRAM manager shall provide a

process

<span id="page-22-2"></span>**[SRS\_Mem\_08542]** The NVRAM manager shall provide a

<span id="page-22-3"></span>**[SRS\_Mem\_08541]** The NVRAM manager shall

<span id="page-22-7"></span>**[SRS\_Mem\_08015]** Some of the NV Blocks in the

memory devices

dataset NV blocks

[\[SWS\\_NvM\\_00415\]](#page-104-1) [\[SWS\\_NvM\\_00457\]](#page-104-2)

[\[SWS\\_NvM\\_00241\]](#page-89-0) [\[SWS\\_NvM\\_00405\]](#page-89-1) [\[SWS\\_NvM\\_00453\]](#page-88-3) [\[SWS\\_NvM\\_00906\]](#page-90-0)

[\[SWS\\_NvM\\_00132\]](#page-29-4) [\[SWS\\_NvM\\_00164\]](#page-43-4) [\[SWS\\_NvM\\_00165\]](#page-44-1) [\[SWS\\_NvM\\_00174\]](#page-47-3)

[\[SWS\\_NvM\\_00629\]](#page-73-0) [\[SWS\\_NvM\\_00700\]](#page-55-1) [\[SWS\\_NvM\\_00893\]](#page-73-1) [\[SWS\\_NvM\\_00894\]](#page-73-2)

[\[SWS\\_NvM\\_00344\]](#page-51-1) [\[SWS\\_NvM\\_00345\]](#page-51-2) [\[SWS\\_NvM\\_00696\]](#page-51-3) [\[SWS\\_NvM\\_00906\]](#page-90-0)

[\[SWS\\_NvM\\_00213\]](#page-100-0) [\[SWS\\_NvM\\_00526\]](#page-63-2) [\[SWS\\_NvM\\_00527\]](#page-64-2) [\[SWS\\_NvM\\_00529\]](#page-64-3) [\[SWS\\_NvM\\_00581\]](#page-63-3) [\[SWS\\_NvM\\_00804\]](#page-112-0) [\[SWS\\_NvM\\_00897\]](#page-65-2) [\[SWS\\_NvM\\_00907\]](#page-90-1)

[\[SWS\\_NvM\\_00523\]](#page-63-4) [\[SWS\\_NvM\\_00524\]](#page-63-5)

[\[SWS\\_NvM\\_00527\]](#page-64-2) [\[SWS\\_NvM\\_00528\]](#page-64-4) [\[SWS\\_NvM\\_00529\]](#page-64-3) [\[SWS\\_NvM\\_00897\]](#page-65-2)

[\[SWS\\_NvM\\_00535\]](#page-91-4) [\[SWS\\_NvM\\_00536\]](#page-92-0)

[\[SWS\\_NvM\\_00909\]](#page-91-3)

[\[SWS\\_NvM\\_00240\]](#page-89-2)

[\[SWS\\_NvM\\_00571\]](#page-44-2)

[\[SWS\\_NvM\\_00171\]](#page-45-2)

[\[SWS\\_NvM\\_00909\]](#page-91-3)

[\[SWS\\_NvM\\_00908\]](#page-90-2)

[\[SWS\\_NvM\\_00593\]](#page-78-1)

[\[SWS\\_NvM\\_00458\]](#page-127-1)

4

**Requirement Description Satisfied by**

data loss due to reset

service to erase the NV block(s) associated with an NVRAM block

service for marking the permanent RAM data block of an NVRAM block

permanent RAM data blocks against

to distinguish between explicitly invalidated and inconsistent data

default data from the application

functionality to automatically initialize RAM data blocks after a software

service for marking permanent RAM data blocks as modified/unmodified

read and write operations on NVRAM blocks if they have not succeeded up to a configurable number of times

mechanisms for static verification of the block identifier when reading an

mechanism for verification of the written block data by again reading

<span id="page-23-10"></span>**[SRS\_Mem\_08544]** The NVRAM manager shall provide a

<span id="page-23-7"></span>**[SRS\_Mem\_08545]** The NVRAM Manager shall provide a

valid

<span id="page-23-0"></span>**[SRS\_Mem\_08547]** The NVRAM Manager shall be able

<span id="page-23-3"></span>**[SRS\_Mem\_08548]** The NVRAM Manager shall request

<span id="page-23-1"></span>**[SRS\_Mem\_08549]** The NVRAM manager shall provide

update

<span id="page-23-5"></span>**[SRS\_Mem\_08554]** The NVRAM manager shall retry

<span id="page-23-4"></span>**[SRS\_Mem\_08555]** The NVRAM manager shall provide

NVRAM block

and comparing it

mechanism to remove all unprocessed requests associated

configurable for shared access

**Table 6.1: Requirements Tracing**

24 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

with a NVRAM block

<span id="page-23-6"></span>**[SRS\_Mem\_08556]** The NVRAM manager shall provide a

<span id="page-23-11"></span>**[SRS\_Mem\_08558]** The NVRAM manager shall provide a

<span id="page-23-9"></span>**[SRS\_Mem\_08560]** Each NVRAM block shall be

<span id="page-23-2"></span>**[SRS\_Mem\_08550]** The NVRAM Manager shall provide a

<span id="page-23-8"></span>**[SRS\_Mem\_08546]** It shall be possible to protect

<span id="page-24-0"></span>**7 Functional specification**

<span id="page-24-1"></span>**7.1 Basic architecture guidelines**

The figure below shows the communication interaction of module NvM.

**Figure 7.1: NVRAM Manager interactions overview**

*Upstream requirements:* [SRS\\_Mem\\_00041,](#page-21-0) [SRS\\_Mem\\_08000,](#page-22-0) [SRS\\_Mem\\_08014,](#page-22-1) [SRS\\_Mem\\_-](#page-21-1) [00016,](#page-21-1) [SRS\\_Mem\\_00017,](#page-21-2) [SRS\\_Mem\\_00018](#page-21-3) dThe Memory Abstraction Interface, the underlying Flash EEPROM Emulation and EEPROM Abstraction Layer provide the NvM module with a virtual linear 32bit address space which is composed of a 16bit block number and a 16bit block address offset.c

25 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-24-3"></span>**7.1.2 Addressing scheme for the memory hardware abstraction**

<span id="page-24-2"></span>**7.1.1 Layer structure**

<span id="page-24-4"></span>**[SWS\_NvM\_00051]**

Hint: According to [\[SWS\\_NvM\\_00051\]](#page-24-4), the NvM module allows for a (theoretical) maximum of 65536 logical blocks, each logical block having a (theoretical) maximum size

*Upstream requirements:* [SRS\\_Mem\\_00041,](#page-21-0) [SRS\\_Mem\\_08014,](#page-22-1) [SRS\\_Mem\\_00016,](#page-21-1) [SRS\\_Mem\\_-](#page-21-2)

dThe NvM module shall further subdivide the 16bit Fee/Ea block number into the fol-

**[SWS\_NvM\_00343]** dHandling/addressing of redundant NVRAM blocks shall be done towards the memory hardware abstraction in the same way like for dataset NVRAM blocks, i.e. the redundant NV blocks shall be managed by usage of the configuration

dThe NV block base number (NVM\_NV\_BLOCK\_BASE\_NUMBER) shall be located in

**[SWS\_NvM\_00443]** dThe NvM module shall not modify the configured block identi-

To clarify the previously described addressing scheme which is used for NVRAM manager ↔ memory hardware abstraction interaction, the following examples shall help to understand the correlations between the configuration parameters NvMNvBlockBase Number, NvMDatasetSelectionBits on NVRAM manager side and EA\_BLOCK\_NUM-BER / FEE\_BLOCK\_NUMBER on memory hardware abstraction side (see [10.2.3\)](#page-181-0).

26 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Upstream requirements:* [SRS\\_Mem\\_08000,](#page-22-0) [SRS\\_Mem\\_00027,](#page-21-4) [SRS\\_Mem\\_08014](#page-22-1)

• Data index with a bit width of (NVM\_DATASET\_SELECTION\_BITS)

• NV block base number (NVM\_NV\_BLOCK\_BASE\_NUMBER) with a bit width of

[00017,](#page-21-2) [SRS\\_Mem\\_00018](#page-21-3)

(16 -NVM\_DATASET\_SELECTION\_BITS)

parameter NvMDatasetSelectionBits.c

*Upstream requirements:* [SRS\\_Mem\\_08000](#page-22-0)

the most significant bits of the Fee/Ea block number.c

dThe configuration tool shall configure the block identifiers.c

For the given examples A and B a simple formula is used:

of 64 Kbytes.

lowing parts:

c

<span id="page-25-1"></span>**[SWS\_NvM\_00122]**

<span id="page-25-3"></span>**[SWS\_NvM\_00123]**

<span id="page-25-2"></span>**[SWS\_NvM\_00442]**

<span id="page-25-0"></span>**7.1.2.1 Examples**

fiers.c

FEE/EA\_BLOCK\_NUMBER = (NvMNvBlockBaseNumber << NvMDatasetSelection

• The configuration parameter NvMDatasetSelectionBits is configured to be 2. This leads to the result that 14 bits are available as range for the configuration param-

Bits) + DataIndex.

eter NvMNvBlockBaseNumber.

eter NvMNvBlockBaseNumber.

• Range of NvMNvBlockBaseNumber: 0x1..0xFFE

• Range of FEE/EA Block Number: 0x10..0xFFEF

• Range of data index: 0x0..0xF(=2ˆNvMDatasetSelectionBits-1)

• Range of NvMNvBlockBaseNumber: 0x1..0x3FFE

mentioned before should look like in the examples below:

For a native NVRAM block with NvMNvBlockBaseNumber = 2:

• NV block is accessed with FEE/EA\_BLOCK\_NUMBER = 8

For a redundant NVRAM block with NvMNvBlockBaseNumber = 3:

• Range of data index: 0x0..0x3(=2ˆNvMDatasetSelectionBits-1)

• Range of FEE\_BLOCK\_NUMBER/EA\_BLOCK\_NUMBER: 0x4..0xFFFB

With this configuration the FEE/EA\_BLOCK\_NUMBER computes using the formula

• 1st NV block with data index 0 is accessed with FEE/EA\_BLOCK\_NUMBER = 12

• 2nd NV block with data index 1 is accessed with FEE/EA\_BLOCK\_NUMBER =

• NV block #0 with data index 0 is accessed with FEE/EA\_BLOCK\_NUMBER = 16

• NV block #1 with data index 1 is accessed with FEE/EA\_BLOCK\_NUMBER = 17

• NV block #2 with data index 2 is accessed with FEE/EA\_BLOCK\_NUMBER = 18

• The configuration parameter NvMDatasetSelectionBits is configured to be 4. This leads to the result that 12 bits are available as range for the configuration param-

27 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

For a dataset NVRAM block with NvMNvBlockBaseNumber = 4, NvMNvBlockNum = 3:

Example A:

13

Example B:

<span id="page-27-0"></span>**7.1.3 Basic storage objects**

logical clustering is shown.

type as that of the corresponding NV block(s).c

<span id="page-27-2"></span>**7.1.3.2 RAM block**

block header.c

<span id="page-27-4"></span>**[SWS\_NvM\_00125]** dThe NV block is a basic storage object and represents a memory area consisting of NV user data and (optionally) a CRC value and (optionally) a NV

**Figure 7.2: NV Block layout**

Note: This figure does not show the physical memory layout of an NV block. Only the

<span id="page-27-3"></span>**[SWS\_NvM\_00126]** dThe RAM block is a basic storage object and represents an area in RAM consisting of user data and (optionally) a CRC value and (optionally) a NV

**[SWS\_NvM\_00127]** dRestrictions on CRC usage on RAM blocks. CRC is only available if the corresponding NV block(s) also have a CRC. CRC has to be of the same

**[SWS\_NvM\_00129]** dThe user data area of a RAM block can reside in a different RAM

28 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Note: For more information on Crc configuration, see chapter [10.2.3.](#page-181-0)

address location (global data section) than the state of the RAM block.c

<span id="page-27-1"></span>**7.1.3.1 NV block**

block header.c

**[SWS\_NvM\_00130]** dThe data area of a RAM block shall be accessible from NVRAM Manager and from the application side (data passing from/to the corresponding NV

**Figure 7.3: RAM Block layout**

Note: This figure does not show the physical memory layout of a RAM block. Only the

As the NvM module doesn't support alignment, this could be managed by configuration, i.e. the block length could be enlarged by adding padding to meet alignment

**[SWS\_NvM\_00373]** dThe RAM block data shall contain the permanently or temporarily

**[SWS\_NvM\_00370]** dIn case of permanently assigned user data, the address of the

**[SWS\_NvM\_00372]** dIn case of temporarily assigned user data, the address of the RAM block data is not known during configuration time and will be passed to the NvM

**[SWS\_NvM\_00088]** dIt shall be possible to allocate each RAM block without address constraints in the global RAM area. The whole number of configured RAM blocks

29 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

RAM block data is known during configuration time.c

needs not be located in a continuous address space.c

block).c

logical clustering is shown.

requirements.

assigned user data.c

module during runtime.c

<span id="page-29-2"></span>**[SWS\_NvM\_00020]** dThe ROM block is a basic storage object, resides in the ROM (FLASH) and is used to provide default data in case of an empty or damaged NV

**Figure 7.4: ROM block layout**

**[SWS\_NvM\_00134]** dThe Administrative block shall be located in RAM and shall contain a block index which is used in association with Dataset NV blocks. Additionally, attribute/error/status information of the corresponding NVRAM block shall be contained.c

**[SWS\_NvM\_00128]** dThe NvM module shall use state information of the permanent RAM block or of the RAM mirror in the NvM module in case of explicit syncronization

dThe RAM block state "invalid" indicates that the data area of the respective RAM block is invalid. The RAM block state "valid" indicates that the data area of the respective

**[SWS\_NvM\_00133]** dThe value of "invalid" shall be represented by all other values

<span id="page-29-3"></span>**[SWS\_NvM\_00135]** dThe Administrative block shall be invisible for the application and is used exclusively by the NvM module for security and administrative purposes of the

30 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

(invalid/valid) to determine the validity of the permanent RAM block user data.c

<span id="page-29-0"></span>**7.1.3.3 ROM block**

<span id="page-29-1"></span>**7.1.3.4 Administrative block**

<span id="page-29-4"></span>**[SWS\_NvM\_00132]**

RAM block is valid.c

except "valid".c

*Upstream requirements:* [SRS\\_Mem\\_08547](#page-23-0)

RAM block and the NVRAM block itself.c

block.c

**[SWS\_NvM\_00054]** dThe NvM module shall use an attribute field to manage the NV

**[SWS\_NvM\_00136]** dThe NvM module shall use an error/status field to manage the

**[SWS\_NvM\_00522]** dThe NV Block header shall be included first in the NV Block, if

**Figure 7.5: NV block layout with Static Block ID enabled**

<span id="page-30-3"></span>**[SWS\_NvM\_00137]** dThe following types of NVRAM storage shall be supported by the

31 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

block write protection in order to protect/unprotect a NV block data field.c

error/status value of the last request.c

the mechanism Static Block ID is enabled.c

<span id="page-30-1"></span>**7.1.4 Block management types**

NvM module implementation:

• NVM\_BLOCK\_NATIVE

• NVM\_BLOCK\_DATASET

• NVM\_BLOCK\_REDUNDANT

<span id="page-30-2"></span>**7.1.4.1 Block management types overview**

<span id="page-30-0"></span>**7.1.3.5 NV Block Header**

**[SWS\_NvM\_00557]** dNVM\_BLOCK\_NATIVE type of NVRAM storage shall consist of

**[SWS\_NvM\_00558]** dNVM\_BLOCK\_REDUNDANT type of NVRAM storage shall con-

**[SWS\_NvM\_00559]** dNVM\_BLOCK\_DATASET type of NVRAM storage shall consist

• \* The number of possible datasets depends on the configuration parameter Nv

**[SWS\_NvM\_00138]** dThe NVRAM block shall consist of the mandatory basic storage

32 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

c

c

c

c

the following basic storage objects:

• NV Blocks: 1

• NV Blocks: 2

• RAM Blocks: 1

• ROM Blocks: 0..1

• Administrative Blocks:1

of the following basic storage objects:

• NV Blocks: 1..(m<256)\*

• Administrative Blocks:1

MDatasetSelectionBits.

<span id="page-31-0"></span>**7.1.4.2 NVRAM block structure**

objects NV block, RAM block and Administrative block.c

• RAM Blocks: 1

• ROM Blocks: 0..n

• RAM Blocks: 1

• ROM Blocks: 0..1

• Administrative Blocks:1

sist of the following basic storage objects:

**[SWS\_NvM\_00139]** dThe basic storage object ROM block is optional.c

tion by the corresponding NVRAM block descriptor.c

<span id="page-32-0"></span>**7.1.4.3 NVRAM block descriptor table**

<span id="page-32-1"></span>**7.1.4.4 Native NVRAM block**

block and Administrative block.c

<span id="page-32-2"></span>**7.1.4.5 Redundant NVRAM block**

For details of the NVRAM block descriptor see chapter [7.1.4.3.](#page-32-0)

module API by providing a subsequently assigned Block ID.c

retrieval from NV memory with a minimum of overhead.

zero.c

driver if needed.

M module.c

corruption.

**[SWS\_NvM\_00140]** dThe composition of any NVRAM block is fixed during configura-

**[SWS\_NvM\_00141]** dAll address offsets are given relatively to the start addresses of RAM or ROM in the NVRAM block descriptor. The start address is assumed to be

Hint: A device specific base address or offset will be added by the respective device

**[SWS\_NvM\_00069]** dA single NVRAM block to deal with will be selected via the NvM

**[SWS\_NvM\_00143]** dAll structures related to the NVRAM block descriptor table and their addresses in ROM (FLASH) have to be generated during configuration of the Nv

The Native NVRAM block is the simplest block management type. It allows storage to/

<span id="page-32-3"></span>**[SWS\_NvM\_00000]** dThe Native NVRAM block consists of a single NV block, RAM

In addition to the Native NVRAM block, the Redundant NVRAM block provides enhanced fault tolerance, reliability and availability. It increases resistance against data

33 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-33-0"></span>**[SWS\_NvM\_00001]** dThe Redundant NVRAM block consists of two NV blocks, a RAM

**Figure 7.6: Redundant NVRAM block layout**

Note: This figure does not show the physical NV memory layout of a redundant NVRAM

**[SWS\_NvM\_00531]** dIn case one NV Block associated with a Redundant NVRAM block is deemed invalid (e.g. during read), an attempt shall be made to recover the NV

34 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

block. Only the logical clustering is shown.

Block using data from the incorrupt NV Block.c

The following figure reflects the internal structure of a redundant NV block:

block and an Administrative block.c

**[SWS\_NvM\_00546]** dIn case the recovery fails then this shall be reported to the DEM

Note: "Recovery" denotes the re-establishment of redundancy. This usually means

The Dataset NVRAM block is an array of equally sized data blocks (NV/ROM). The

<span id="page-34-1"></span>**[SWS\_NvM\_00006]** dThe Dataset NVRAM block consists of multiple NV user data, (optionally) CRC areas, (optional) NV block headers, a RAM block and an Administra-

**[SWS\_NvM\_00144]** dThe index position of the dataset is noticed via a separated field

**[SWS\_NvM\_00374]** dThe NvM module shall be able to read all assigned NV blocks.c

**[SWS\_NvM\_00375]** dThe NvM module shall only be able to write to all assigned NV

**[SWS\_NvM\_00146]** dIf the basic storage object ROM block is selected as optional part, the index range which normally selects a dataset is extended to the ROM to make it possible to select a ROM block instead of a NV block. The index covers all NV/ROM

**[SWS\_NvM\_00376]** dThe NvM module shall be able to only read optional ROM blocks

**[SWS\_NvM\_00377]** dThe NvM module shall treat a write to a ROM block like a write

<span id="page-34-2"></span>**[SWS\_NvM\_00444]** dThe total number of configured datasets (NV+ROM blocks) shall

<span id="page-34-3"></span>**[SWS\_NvM\_00445]** dIn case of optional ROM blocks, data areas with an index from 0 up to NvMNvBlockNum - 1 represent the NV blocks with their CRC in the NV memory. Data areas with an index from NvMNvBlockNum up to NvMNvBlockNum + NvMRom

35 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

application can at one time access exactly one of these elements.

using the code NVM\_E\_LOSS\_OF\_REDUNDANCY.c

writing the recovered data back to the NV Block.

in the corresponding Administrative block.c

blocks if (and only if) write protection is disabled.c

blocks which may build up the NVRAM Dataset block.c

<span id="page-34-0"></span>**7.1.4.6 Dataset NVRAM block**

tive block.c

(default datasets).c

to a protected NV block.c

be in the range of 1..255.c

BlockNum - 1 represent the ROM blocks.c

**Figure 7.7: Dataset NVRAM block layout**

Note: This figure does not show the physical NV memory layout of a Dataset NVRAM

**[SWS\_NvM\_00149]** dTo have the possibility to adapt the NvM module to limited hard-

36 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• API configuration class 3: All specified API calls are available. A maximum of

ware resources, three different API configuration classes shall be defined:

block. Only the logical clustering is shown.

functionality is supported.

<span id="page-35-0"></span>**7.1.4.7 NVRAM Manager API configuration classes**

• API configuration class 2: An intermediate set of API calls is available.

<span id="page-36-0"></span>**[SWS\_NvM\_00560]** dAPI configuration class 3 shall consist of the following API:

37 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

which are required in any case.

c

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

• NvM\_SetDataIndex(...)

• NvM\_GetDataIndex(...)

• NvM\_GetErrorStatus(...)

• NvM\_ReadBlock(...)

• NvM\_WriteBlock(...)

• NvM\_EraseNvBlock(...)

• NvM\_CancelJobs(...)

• NvM\_InvalidateNvBlock(...)

• NvM\_ReadPRAMBlock(...)

• NvM\_WritePRAMBlock(...)

• NvM\_RestorePRAMBlockDefaults(...)

• NvM\_SetBlockProtection(...)

• NvM\_SetRamBlockStatus(...)

• NvM\_RestoreBlockDefaults(...)

• API configuration class 1: Especially for matching systems with very limited hardware resources this API configuration class offers only a minimum set of API calls

<span id="page-37-0"></span>**[SWS\_NvM\_00561]** dAPI configuration class 2 shall consist of the following API:

<span id="page-37-1"></span>**[SWS\_NvM\_00562]** dAPI configuration class 1 shall consist of the following API:

38 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

c

• Type 1:

• Type 2:

• Type 3:

• Type 4:

• Type 1:

• Type 2:

• –

c

• NvM\_Init(...)

• NvM\_ReadAll(...)

• NvM\_WriteAll(...)

• NvM\_CancelWriteAll(...)

• NvM\_GetErrorStatus(...)

• NvM\_SetRamBlockStatus(...)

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

• NvM\_RestoreBlockDefaults(...)

• Type 3:

• Type 4:

c

• NvM\_Init(...)

• NvM\_ReadAll(...)

• NvM\_WriteAll(...)

• NvM\_CancelWriteAll(...)

• Note: For API configuration class 1 no queues are needed, no immediate data can be written. Furthermore the API call NvM\_SetRamBlockStatus is only avail-

**[SWS\_NvM\_00365]** dWithin API configuration class 1, the block management type

**[SWS\_NvM\_00150]** dThe NvM module shall only contain that code that is needed to

dBy configuration parameter NvMJobPrioritization priority based job processing shall

Note: For more information on parameter NvMJobPrioritization, see chapter [10.2.2.](#page-171-1)

39 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

For information regarding the definition of Type 1. . . 4 refer to chapter [8.6.](#page-145-0)

dThe NvM module shall support a priority based job processing.c

able if configured by NvMSetRamBlockStatusApi.

NVM\_BLOCK\_DATASET is not supported.c

handle the configured block types.c

<span id="page-38-0"></span>**7.1.5 Scan order / priority scheme**

*Upstream requirements:* [SRS\\_Mem\\_08542](#page-22-2)

*Upstream requirements:* [SRS\\_Mem\\_08542](#page-22-2)

<span id="page-38-1"></span>**[SWS\_NvM\_00032]**

<span id="page-38-2"></span>**[SWS\_NvM\_00564]**

be enabled/disabled.c

<span id="page-39-0"></span>**[SWS\_NvM\_00378]**

read/erase jobs).c

the NvM module.

[\[SWS\\_NvM\\_00238\]](#page-126-0).

*Upstream requirements:* [SRS\\_Mem\\_08542](#page-22-2)

processes all jobs in FCFS order.c

M\_ReadAll request by other requests.c

M\_WriteAll request by other requests.c

shall be one (only one multi block job is queued).c

dIn case of priority based job processing order, the NvM module shall use two queues, one for immediate write jobs (crash data) another for all other jobs (including immediate

**[SWS\_NvM\_00379]** dIf priority based job processing is disabled via configuration, the NvM module shall not support immediate write jobs. In this case, the NvM module

**[SWS\_NvM\_00380]** dThe job queue length for multi block requests originating from any of the NvM\_ReadAll, NvM\_ValidateAll, NvM\_FirstInitAll and NvM\_WriteAll APIs

<span id="page-39-1"></span>**[SWS\_NvM\_00381]** dThe NvM module shall not interrupt jobs originating from the Nv

Note: The only exception to the rule given in [\[SWS\\_NvM\\_00381\]](#page-39-1), [\[SWS\\_NvM\\_00567\]](#page-39-2) is a write job with immediate priority which shall preempt the running read / write job [\[SWS\\_NvM\\_00182\]](#page-48-1). The preempted job shall subsequently be resumed / restarted by

<span id="page-39-2"></span>**[SWS\_NvM\_00567]** dThe NvM module shall not interrupt jobs originating from the Nv

**[SWS\_NvM\_00568]** dThe NvM module shall rather queue read jobs that are requested

**[SWS\_NvM\_00569]** dThe NvM module shall rather queue write jobs that are requested

**[SWS\_NvM\_00725]** dThe NvM module shall rather queue write jobs that are requested

**[SWS\_NvM\_00726]** dThe NvM module shall rather queue read jobs that are requested

Note: The NvM\_WriteAll request can be aborted by calling NvM\_CancelWriteAll. In this case, the current block is processed completely but no further blocks are written

40 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

during an ongoing NvM\_ReadAll request and executed them subsequently.c

during an ongoing NvM\_WriteAll request and executed them subsequently.c

during an ongoing NvM\_ReadAll request and executed them subsequently.c

during an ongoing NvM\_WriteAll request and executed them subsequently.c

Hint: It shall be allowed to dequeue requests, if they became obsolete by completion

**[SWS\_NvM\_00570]** dThe preempted job shall subsequently be resumed / restarted by the NvM module. This behavior shall apply for single block requests as well as for

**[SWS\_NvM\_00383]** dFor each asynchronous request, a notification of the caller after

Hint: The NvM module's environment shall access the non-volatile memory via the Nv M module only. It shall not be allowed for any module (except for the NvM module) to

**[SWS\_NvM\_00038]** dThe NvM module only provides an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM). This means, the NvM module

**[SWS\_NvM\_00692]** dThe application accesses the RAM data directly, with respect to

**[SWS\_NvM\_00385]** dThe NvM module shall queue all asynchronous "single block" read/write/control requests if the block with its specific ID is not already queued or

**[SWS\_NvM\_00386]** dThe NvM module shall accept multiple asynchronous "single

**[SWS\_NvM\_00155]** dThe highest priority request shall be fetched from the queues by

41 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

copies one or more blocks from NVRAM to the RAM and the other way round.c

dThe NvM module shall provide a callback interface [\[SWS\\_NvM\\_00113\]](#page-140-1).c

of the regarding NVRAM block.

multi block requests.c

<span id="page-40-2"></span>**[SWS\_NvM\_00384]**

<span id="page-40-0"></span>**7.2 General behavior**

<span id="page-40-1"></span>**7.2.1 Functional requirements**

*Upstream requirements:* [SRS\\_Mem\\_08541](#page-22-3)

access the non-volatile memory directly.

given restrictions (e.g. synchronization).c

currently in progress (multitasking restrictions).c

block" requests as long as no queue overflow occurs.c

the NvM module and processed in a serialized order.c

completion of the job shall be a configurable option.c

<span id="page-41-1"></span>**[SWS\_NvM\_00040]** dThe NvM module shall implement implicit mechanisms for con-

Depending on implementation of the memory stack, callback routines provided and/or

Hint: The NvM module providing routines called in interrupt context has therefore to

**[SWS\_NvM\_00085]** dIf there is no default ROM data available at configuration time or no callback defined by NvMInitBlockCallback then the application shall be responsible

Note: In this case, the application has to use NvM\_GetErrorStatus() to be able to

<span id="page-41-2"></span>**[SWS\_NvM\_00387]** dDuring processing of NvM\_ReadAll, the NvM module shall be able to detect corrupted RAM data by performing a checksum calculation. [ECUC\_Nv

<span id="page-41-3"></span>**[SWS\_NvM\_00226]** dDuring processing of NvM\_ReadAll, the NvM module shall be able to detect invalid RAM data by testing the validity of a data within the administrative

<span id="page-41-4"></span>**[SWS\_NvM\_00388]** dDuring startup phase and normal operation of NvM\_ReadAll and if the NvM module has detected an unrecoverable error within the NV block, the NvM

dTo make use of the OS services, the NvM module shall only use the BSW scheduler

**[SWS\_NvM\_00985]** dThe NvM module shall use the internal mirror as a buffer for all operations that read and write the RAM block of the NVRAM blocks with configured permanent RAM (or RAM passed by API parameter) for which the RAM (start) is not

42 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

module shall copy default data (if configured) to the corresponding RAM block.c

instead of directly making use of OS objects and/or related OS services.c

distinguish between first initialization and corrupted data (see [10.2.3\)](#page-181-0).

sistency / integrity checks of data saved in NV memory [\[SWS\\_NvM\\_00165\]](#page-44-1).c

invoked by the NvM module may be called in interrupt context.

make sure that their runtime is reasonably short.

for providing the default initialization data.c

M\_00476].c

block [ECUC\_NvM\_00476].c

*Upstream requirements:* [SRS\\_BSW\\_00429](#page-20-1)

aligned to the NvMBufferAlignmentValue.c

<span id="page-41-0"></span>**[SWS\_NvM\_00332]**

<span id="page-42-0"></span>**7.2.2 Design notes**

<span id="page-42-2"></span>**[SWS\_NvM\_00157]**

Mode Manager.c

[\[SWS\\_NvM\\_00281\]](#page-122-0).c

low ID to be processed first within NvM\_ReadAll.

time.

sively.c

<span id="page-42-1"></span>**7.2.2.1 NVRAM manager startup**

*Upstream requirements:* [SRS\\_Mem\\_00011](#page-21-5)

request, namely NvM\_ReadAll.c

**[SWS\_NvM\_00693]** dNvM\_Init shall be invoked by the BSW Mode Manager exclu-

**[SWS\_NvM\_00091]** dDue to strong constraints concerning the ECU startup time, the NvM\_Init request shall not contain the initialization of the configured NVRAM blocks.c

dThe NvM\_Init request shall not be responsible to trigger the initialization of underlying drivers and memory hardware abstraction. This shall also be handled by the BSW

**[SWS\_NvM\_00158]** dThe initialization of the RAM data blocks shall be done by another

**[SWS\_NvM\_00694]** dSoftware components which use the NvM module shall be responsible for checking global error/status information resulting from the NvM module startup. The BSW Mode Manager shall use polling by using NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-88-2) (reserved block ID 0) or callback notification (configurable option NvM\_MultiBlockCallback) to derive global error/status information resulting from startup. If polling is used, the end of the NVRAM startup procedure shall be detected by the global error/status NVM\_REQ\_OK or NVM\_REQ\_NOT\_OK (during startup NVM\_REQ\_PENDING). If callbacks are chosen for notification, software components shall be notified automatically if an assigned NVRAM block has been processed

Note 1: If callbacks are configured for each NVRAM block which is processed within NvM\_ReadAll, they can be used by the RTE to start e.g. SW-Cs at an early point of

Note 2: To ensure that the DEM is fully operational at an early point of time, i.e. its NV data is restored to RAM, DEM related NVRAM blocks should be configured to have a

43 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Note 3: For more information on NvM\_MultiBlockCallback, see chapter [10.2.2.](#page-171-1)

NvM\_ReadAll shall be called exclusively by BSW Mode Manager.

**[SWS\_NvM\_00160]** dThe NvM module shall not store the currently used Dataset index

Software components shall check the specific error/status of all blocks they are responsible for by using NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-88-2) with specific block IDs to

**[SWS\_NvM\_00695]** dFor all blocks of the block management type "NVRAM Dataset" [\[SWS\\_NvM\\_00006\]](#page-34-1) the software component shall be responsible to set the proper index position by NvM\_SetDataIndex [\[SWS\\_NvM\\_00014\]](#page-85-1). E.g. the current index position can be stored/maintained by the software component in a unique NVRAM block. To get the current index position of a "Dataset Block", the software component shall

**[SWS\_NvM\_00092]** dThe basic shutdown procedure shall be done by the request Nv

dThe NvM module shall receive the requests via an asynchronous interface using a queuing mechanism. The NvM module shall process all requests serially depending

dThe NvM module shall provide implicit techniques to check the data consistency of

44 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

automatically in a persistent way.

<span id="page-43-0"></span>**7.2.2.2 NVRAM manager shutdown**

M\_WriteAll [\[SWS\\_NvM\\_00018\]](#page-124-3).c

<span id="page-43-3"></span>**[SWS\_NvM\_00162]**

on their priority.c

<span id="page-43-4"></span>**[SWS\_NvM\_00164]**

determine the validity of the corresponding RAM blocks.c

use the NvM\_GetDataIndex [\[SWS\\_NvM\\_00021\]](#page-86-2) API call.c

Hint: NvM\_WriteAll shall be invoked by the BSW Mode Manager.

<span id="page-43-1"></span>**7.2.2.3 (Quasi) parallel write access to the NvM module**

*Upstream requirements:* [SRS\\_Mem\\_00013,](#page-21-6) [SRS\\_Mem\\_00034](#page-21-7)

*Upstream requirements:* [SRS\\_Mem\\_08547,](#page-23-0) [SRS\\_Mem\\_00030](#page-21-8)

NVRAM blocks [ECUC\_NvM\_00476], [\[SWS\\_NvM\\_00040\]](#page-41-1).c

<span id="page-43-2"></span>**7.2.2.4 NVRAM block consistency check**

<span id="page-44-2"></span>**[SWS\_NvM\_00571]**

<span id="page-44-1"></span>**[SWS\_NvM\_00165]**

MCalcRamBlockCrc.c

their data in a RAM block.

<span id="page-44-0"></span>**7.2.2.5 Error recovery**

the RAM block with default values.c

chapter [10.2.3.](#page-181-0)

used.c

*Upstream requirements:* [SRS\\_Mem\\_08547](#page-23-0)

*Upstream requirements:* [SRS\\_Mem\\_08547,](#page-23-0) [SRS\\_Mem\\_00129](#page-22-4)

NVRAM block in case of CRC check is failed.c

of its corresponding NV block(s).c

dThe data consistency check of a NVRAM block shall be done by CRC recalculations

dThe implicit way of a data consistency check shall be provided by configurable options of the internal functions. The implicit consistency check shall be configurable for each NVRAM block and depends on the configurable parameters NvMBlockUseCrc and Nv

Note: For more information on NvMBlockUseCrc and NvMCalcRamBlockCrc, see

**[SWS\_NvM\_00724]** dNvMBlockUseCrc should be enabled for NVRAM blocks where NvMWriteBlockOnce = TRUE. NvMBlockWriteProt should be disabled for NVRAM blocks where NvMWriteBlockOnce = TRUE, to enable the user to write data to the

**[SWS\_NvM\_00544]** dDepending on the configurable parameters NvMBlockUseCrc and NvMCalcRamBlockCrc, NvM module shall allocate memory for the largest CRC

Hint: NvM users should not know anything about CRC memory (e.g. size, location) for

**[SWS\_NvM\_00047]** dThe NvM module shall provide techniques for error recovery. The error recovery depends on the NVRAM block management type [\[SWS\\_NvM\\_00001\]](#page-33-0).c

**[SWS\_NvM\_00389]** dThe NvM module shall provide error recovery on read for every

**[SWS\_NvM\_00390]** dThe NvM module shall provide error recovery on read for NVRAM blocks of block management type NVM\_BLOCK\_REDUNDANT by loading

45 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

kind of NVRAM block management type by loading of default values.c

**[SWS\_NvM\_00168]** dThe NvM module shall provide error recovery on write by per-

**[SWS\_NvM\_00169]** dThe NvM module shall provide read error recovery on startup for all NVRAM blocks with configured RAM block CRC in case of RAM block revalidation

dThe NvM module shall provide implicit and explicit recovery techniques to restore ROM data to its corresponding RAM block in case of unrecoverable data inconsistency

dThe data content of the corresponding NV block shall remain unmodified during the

**[SWS\_NvM\_00572]** dThe implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for each NVRAM block when no default data is configured (by the parameter NvMRomBlock

**[SWS\_NvM\_00573]** dThe implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for each

• The default data is configured (by the parameter NvMRomBlockDataAddress or

• The permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) state is valid and CRC (data) is consistent.

46 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

of a NV block [\[SWS\\_NvM\\_00387\]](#page-41-2), [\[SWS\\_NvM\\_00226\]](#page-41-3), [\[SWS\\_NvM\\_00388\]](#page-41-4).c

<span id="page-45-1"></span>**7.2.2.7 Implicit recovery of a RAM block with ROM default data**

forming write retries regardless of the NVRAM block management type.c

<span id="page-45-0"></span>**7.2.2.6 Recovery of a RAM block with ROM data**

*Upstream requirements:* [SRS\\_Mem\\_08549,](#page-23-1) [SRS\\_Mem\\_08010](#page-22-5)

failure.c

<span id="page-45-2"></span>**[SWS\_NvM\_00171]**

<span id="page-45-3"></span>**[SWS\_NvM\_00172]**

implicit recovery.c

c

*Upstream requirements:* [SRS\\_Mem\\_08010](#page-22-5)

DataAddress or NvMInitBlockCallback).c

NVRAM block for the following conditions:

the parameter NvMInitBlockCallback).

**[SWS\_NvM\_00574]** dThe implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for each

• The default data is configured (by the parameter NvMRomBlockDataAddress or

• The permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) state is invalid and CRC (data) is inconsistent.

**[SWS\_NvM\_00575]** dThe implicit recovery shall be provided during startup (part of Nv M\_ReadAll) and by NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM block

• The default data is configured (by the parameter NvMRomBlockDataAddress or

• The permanent RAM block state or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is invalid and CRC (data) is incon-

dImplicit recovery shall be provided during NvM\_ReadBlock() or NvM\_ReadPRAM-Block() requests for NVRAM blocks of type NVM\_BLOCK\_NATIVE and NVM\_BLOCK\_

**[SWS\_NvM\_00391]** dFor explicit recovery with ROM block data the NvM module shall provide functions NvM\_RestoreBlockDefaults and NvM\_RestorePRAMBlockDefaults

**[SWS\_NvM\_00392]** dThe function NvM\_RestoreBlockDefaults and NvM\_Restore PRAMBlockDefaults shall remain unmodified the data content of the corresponding

47 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-46-0"></span>**7.2.2.8 Explicit recovery of a RAM block with ROM default data**

[\[SWS\\_NvM\\_00012\]](#page-101-1) to restore ROM data to its corresponding RAM block.c

NVRAM block for the following conditions:

• Read attempt from NV succeeds.

for the following conditions:

• Read attempt from NV fails.

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

sistent.

<span id="page-46-1"></span>**[SWS\_NvM\_00951]**

REDUNDANT.c

NV block.

c

c

the parameter NvMInitBlockCallback).

the parameter NvMInitBlockCallback).

Hint: The function NvM\_RestoreBlockDefaults or NvM\_RestorePRAMBlockDefaults shall be used by the application to restore ROM data to the corresponding RAM block

dThe detection of an incomplete write operation to a NV block is out of scope of the NvM module. This is handled and detected by the memory hardware abstraction. The NvM module expects to get information from the memory hardware abstraction if a referenced NV block is invalid or inconsistent and cannot be read when requested. SW-Cs may use NvM\_InvalidateNvBlock to prevent lower layers from delivering old

**[SWS\_NvM\_00175]** dAll asynchronous requests provided by the NvM module (except for NvM\_CancelWriteAll) shall indicate their result in the designated error/status field

**[SWS\_NvM\_00176]** dThe optional configuration parameter NvMSingleBlockCallback configures the notification via callback on the termination of an asynchronous block

Note 1: In communication with application SW-C, the ECUC configuration parameter NvMSingleBlockCallback (ECUC\_NvM\_00506) should be configured to the corre-

**[SWS\_NvM\_00393]** dThe NvM module shall use a separate variable to store the result of an asynchronous multi block request (NvM\_ReadAll, NvM\_WriteAll including NvM\_

48 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Note 2: For more information on NvMSingleBlockCallback, see chapter [10.2.3.](#page-181-0)

<span id="page-47-0"></span>**7.2.2.9 Detection of an incomplete write operation to a NV block**

every time it is needed.c

<span id="page-47-3"></span>**[SWS\_NvM\_00174]**

data.c

*Upstream requirements:* [SRS\\_Mem\\_08547](#page-23-0)

<span id="page-47-1"></span>**7.2.2.10 Termination of a single block request**

request (and for NvM\_ReadAll).c

sponding Rte\_call\_<p>\_<o> API.

CancelWriteAll, NvM\_ValidateAll).c

<span id="page-47-2"></span>**7.2.2.11 Termination of a multi block request**

of the corresponding Administrative block [\[SWS\\_NvM\\_00000\]](#page-32-3).c

**[SWS\_NvM\_00394]** dThe function NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-88-2) shall return the most recent error/status information of an asynchronous multi block request (including NvM\_CancelWriteAll) in conjunction with a reserved block ID value of 0.c

**[SWS\_NvM\_00395]** dThe result of a multi block request shall represent only a common

**[SWS\_NvM\_00396]** dThe multi block requests provided by the NvM module shall indicate their detailed error/status information in the designated error/status field of each

**[SWS\_NvM\_00179]** dThe optional configuration parameter NvMMultiBlockCallback configures the notification via callback on the termination of an asynchronous multi

**[SWS\_NvM\_00180]** dEvery time when CRC calculation is processed within a request, the NvM module shall calculate the CRC in multiple steps if the referenced NVRAM block length exceeds the number of bytes configured by the parameter NvMCrcNumOf

**[SWS\_NvM\_00351]** dFor CRC calculation, the NvM module shall use initial values

**[SWS\_NvM\_00181]** dMultiple concurrent single block requests shall be queueable.c

<span id="page-48-1"></span>**[SWS\_NvM\_00182]** dThe NvM module shall interrupt asynchronous request/job pro-

**[SWS\_NvM\_00184]** dIf the invocation of an asynchronous function on the NvM module

**[SWS\_NvM\_00185]** dOn successful enqueuing a request, the NvM module shall set the request result of the corresponding NVRAM block to NVM\_REQ\_PENDING.c

**[SWS\_NvM\_00270]** dIf the NvM module has successfully processed a job, it shall

49 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

leads to a job queue overflow, the function shall return with E\_NOT\_OK.c

Note: For more information on NvMMultiBlockCallback, see chapter [10.2.2.](#page-171-1)

<span id="page-48-0"></span>**7.2.2.12 General handling of asynchronous requests/ job processing**

error/status information.c

block request.c

Bytes.c

affected Administrative block.c

which are published by the CRC module.c

return NVM\_REQ\_OK as request result.c

cessing in favor of jobs with immediate priority (crash data).c

<span id="page-49-0"></span>**7.2.2.13 NVRAM block write protection**

*Upstream requirements:* [SRS\\_Mem\\_08009](#page-22-6)

*Upstream requirements:* [SRS\\_Mem\\_08009](#page-22-6)

False) configured for NvMBlockWriteProt.c

*Upstream requirements:* [SRS\\_Mem\\_08009](#page-22-6)

shall enable a default write protection.c

*Upstream requirements:* [SRS\\_Mem\\_08015](#page-22-7)

in case of a blank NV device.c

protection using the NvM\_SetBlockProtection function.c

the NvM\_SetBlockProtection function.[\[SWS\\_NvM\\_00450\]](#page-86-1)c

configured for NvMBlockWriteProt.c

<span id="page-49-1"></span>**[SWS\_NvM\_00325]**

<span id="page-49-3"></span>**[SWS\_NvM\_00577]**

<span id="page-49-2"></span>**[SWS\_NvM\_00326]**

<span id="page-49-4"></span>**[SWS\_NvM\_00397]**

read request.c

The NvM module shall offer different kinds of write protection which shall be configurable. Every kind of write protection is only related to the NV part of NVRAM block,

dEnabling/Disabling of the write protection is allowed using NvM\_SetBlockProtection function when the NvMWriteBlockOnce is FALSE regardless of the value (True/False)

dEnabling/Disabling of the write protection is not allowed using NvM\_SetBlockProtection function when the NvMWriteBlockOnce is TRUE regardless of the value (True/

dFor all NVRAM blocks configured with NvMBlockWriteProt = TRUE, the NvM module

**[SWS\_NvM\_00578]** dThe NvM module's environment can explicitly disable the write

dFor NVRAM blocks configured with NvMWriteBlockOnce == TRUE [ECUC\_Nv M\_00072], the NvM module shall only write once to the associated NV memory, i.e

**[SWS\_NvM\_00398]** dFor NVRAM blocks configured with NvMWriteBlockOnce == TRUE, the NvM module shall not allow disabling the write protection explicitly using

**[SWS\_NvM\_00952]** dFor a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE), NvM shall reject any Write/Erase/Invalidate request made prior to the first

50 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

i.e. the RAM block data can be modified but not be written to NV memory.

Note: In case of a reset, the write protection flag of a block configured with NVM\_ WRITE\_BLOCK\_ONCE (TRUE), from the NvM Administrative block, is cleared. In order to reactivate the protection, the block has to be read prior to a first Write/Erase/ Invalidate request being processed, in order to set the write proctection only for a block that is valid and consistent. The first read request can be done either as a single block

This chapter shall give summarized information regarding the internal handling of NVRAM Manager status bits. Depending on different API calls, the influence on the status of RAM blocks shall be described in addition to the specification items located

**Figure 7.8: RAM Block States**

51 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

in chapter [8.3.](#page-83-1) The following figures depict the state transitions of RAM blocks.

request or as part of NvM\_ReadAll.

<span id="page-50-0"></span>**7.2.2.14 Validation and modification of RAM block data**

Since entering and preserving a state can be done based on multiple conditions and placing them all in the above figure would make it difficult to understand, more detailed explanations are provided in the following subchapters. The INVALID / CHANGED state is not detailed as it can never be reached (as mentioned in the figure above).

After the Initialization the RAM Block is in state INVALID/UNCHANGED until it is updated via NvM\_ReadAll, which causes a transition to state VALID/UNCHANGED. In this state WriteAll is not allowed. This state is left, if the NvM\_SetRamBlockStatus is invoked. If there occurs a CRC error the RAM Block changes to state INVALID again, which than can be left via the implicit or explicit error recovery mechanisms. After error recovery the block is in state VALID/CHANGED as the content of the RAM differs from

dIf the API for modifying the RAM block status has been disabled in configuration (via NvMSetRamBlockStatusApi or NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block or the RAM mirror in the NvM module (in case of explicit synchronization) as valid and changed when writing data in the corresponding NV block, i.e. during NvM\_WriteAll, the NvM module shall write each permanent RAM block to

dIf the API for modifying the RAM block status has been disabled in configuration (via NvMSetRamBlockStatusApi or NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block as invalid when reading data from NV block, i.e. during NvM\_ReadAll, the NvM module shall copy each NVRAM block to RAM if configured

dIn case of an unsuccessful block read attempt, it is the responsibility of the application

dIn case a RAM block is successfully copied to NV memory the RAM block state shall

52 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the NVRAM content.

<span id="page-51-1"></span>**[SWS\_NvM\_00344]**

NV memory.c

accordingly.c

<span id="page-51-2"></span>**[SWS\_NvM\_00345]**

<span id="page-51-3"></span>**[SWS\_NvM\_00696]**

<span id="page-51-0"></span>**[SWS\_NvM\_00472]**

*Upstream requirements:* [SRS\\_Mem\\_08550](#page-23-2)

*Upstream requirements:* [SRS\\_Mem\\_08550](#page-23-2)

*Upstream requirements:* [SRS\\_Mem\\_08550](#page-23-2)

*Upstream requirements:* [SRS\\_Mem\\_08541](#page-22-3)

be set to "valid/unmodified" afterwards.c

to provide valid data before the next write attempt.c

**7.2.2.14.1 The VALID / UNCHANGED state**

was successful and the block was not invalidated by request.

2. NvM\_ReadBlock finished successfully for the block

3. NvM\_WriteBlock finished successfully for the block

1. NvM\_ReadAll() read successfully the block

4. NvM\_WriteAll() wrote successfully the block

The VALID / UNCHANGED state is preserved while:

**7.2.2.14.2 The VALID / CHANGED state**

2. NvM\_WriteBlock is called for the block

3. NvM\_WriteAll will also process the block

default data)

become VALID / CHANGED.

or write

AND

This state implies that the contents of the RAM Block are either identical to the contents of the corresponding NV Block or - if the application has accessed the RAM Block - a potential change was not yet indicated. For a DATASET block these conditions apply to he RAM contents of the instance that was last processed. Also, the last block operation

• the last read or write for a BlockID was successful (no error and no retrieval of

• the application has not indicated a potential change of RAM block since last read

This state implies that the contents of the RAM Block potentially differ from the contents of the corresponding NV Block. For a DATASET block this condition applies to the RAM contents of the instance that was last processed. Also, the last operation for the block was successsful and the block was not invalidated by request. The block owner can signal a potential RAM contents changed for the block causing the block state to

To enter the VALID / CHANGED state, at least one of the following has to occur:

5. NvM\_RestoreBlockDefaults called for the block finishes successfully

53 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

1. NvM\_SetRamBlockStatus called with TRUE for the block

4. NvM\_ReadBlock called for the block gives default data

7. NvM\_ValidateAll processed successfully the block

6. NvM\_ReadAll gives default data when processign the block

To enter the VALID / UNCHANGED state, at least of the following has to occur:

The VALID / CHANGED state is preserved while:

**7.2.2.14.3 The INVALID / UNCHANGED state**

OR

OR

OR

OR

OR

• a block owner has indicated a potential change of RAM block

• default data was retrieved (implicitly or explicitly) for the block upon last read

This state implies that the NV Block is invalid. For a DATASET block this means that

To enter the INVALID / UNCHANGED state, at least one of the following has to occur:

3. NvM\_ReadBlock indicates corrupted data (if CRC configured) for the block

• the block state is unknown at the time (early init, until ReadAll or first operation

54 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the NV Block contents are invalid for the last instance that was processed.

2. NvM\_ReadBlock indicates invalidation by user request for the block

4. NvM\_ReadBlock indicates wrong StaticID (if configured) for the block

1. NvM\_SetRamBlockStatus called with FALSE for the block

5. NvM\_WriteBlock finished non-successfully for the block

7. NvM\_InvalidateNvBlock finished successfully for the block

• the block was detected as corrupted or with wrong StaticID

• the last successful operation on the block was an invalidation

• the last successful operation on the block was an erase

8. NvM\_EraseNvBlock finished successfully for the block

6. NvM\_WriteAll non-successful write for the block

The INVALID / UNCHANGED state is preserved while:

• the current read failed and no default data

requested for a given block)

<span id="page-54-0"></span>**7.2.2.15 Communication and implicit synchronization between application and**

To minimize locking/unlocking overhead or the use of other synchronization methods, the communication between applications and the NvM module has to follow a strict sequence of steps which is described below. This ensures a reliable communication between applications and the NvM module and avoids data corruption in RAM blocks

This access model assumes that two parties are involved in communication with a RAM

**[SWS\_NvM\_00697]** dIf several applications are using the same RAM block it is not the job of the NvM module to ensure the data integrity of the RAM block. In this case, the applications have to synchronize their accesses to the RAM block and have to guarantee that no unsuitable accesses to the RAM block take place during NVRAM operations (details see below). Especially if several applications are sharing a NVRAM block by using (different) temporary RAM blocks, synchronization between applications becomes more complex and this is not handled by the NvM module, too. In case of using callbacks as notification method, it could happen that e.g. an application gets a

notification although the request has not been initiated by this application.

**7.2.2.15.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

dApplications have to adhere to the following rules during write request for implicit

1. The application fills a RAM block with the data that has to be written by the NvM

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock request

3. From now on the application should not modify the RAM block until success or failure of the request is signaled or derived via polling. In the meantime the

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is reusable for

55 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

All applications have to adhere to the following rules.c

synchronization between application and NVRAM manager:

which transfers control to the NvM module.

contents of the RAM block may be read.

via a callback function asynchronously.

<span id="page-54-1"></span>**[SWS\_NvM\_00698]**

module

modifications.

*Upstream requirements:* [SRS\\_Mem\\_00013](#page-21-6)

**NVRAM manager**

and a proper synchronization is guaranteed.

block: The application and the NvM module.

**7.2.2.15.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

dApplications have to adhere to the following rules during read request for implicit

1. The application provides a RAM block that has to be filled with NVRAM data from

2. The application issues the NvM\_ReadBlock request which transfers control to the

3. From now on the application should not read or write to the RAM block until

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is available with

**7.2.2.15.3 Restore default requests (NvM\_RestoreBlockDefaults and NvM\_Re-**

dApplications have to adhere to the following rules during restore default requests for

1. The application provides a RAM block, which has to be filled with ROM data from

2. The application issues the NvM\_RestoreBlockDefaults or NvM\_RestorePRAM-

3. From now on the application should not read or write to the RAM block until

56 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

BlockDefaults request which transfers control to the NvM module.

success or failure of the request is signaled or derived via polling.

implicit synchronization between application and NVRAM manager:

success or failure of the request is signaled or derived via polling.

c

c

<span id="page-55-0"></span>**[SWS\_NvM\_00699]**

*Upstream requirements:* [SRS\\_Mem\\_00013](#page-21-6)

the NvM module's side.

via a callback function.

new data for use by the application.

**storePRAMBlockDefaults)**

*Upstream requirements:* [SRS\\_Mem\\_08548](#page-23-3)

the NvM modules side.

NvM module.

<span id="page-55-1"></span>**[SWS\_NvM\_00700]**

synchronization between application and NVRAM manager:

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is available with

This request may be triggered only by the BSW Mode Manager at system startup.

and are handled in the specifications of DEM and BSW Mode Manager.

This request fills all configured permanent RAM blocks with necessary data for startup.

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the BSW Mode Manager. The DEM and the BSW Mode Manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module

**[SWS\_NvM\_00701]** dApplications have to adhere to the following rules during multi block read requests for implicit synchronization between application and NVRAM man-

1. The BSW Mode Manager can use polling to get the status of the request or can

2. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable the RTE

This request should only be triggered by the BSW Mode Manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the BSW Mode Manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

57 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

via a callback function.

c

ager:

c

the ROM data for use by the application.

**7.2.2.15.4 Multi block read requests (NvM\_ReadAll)**

The BSW Mode Manager issues the NvM\_ReadAll.

**7.2.2.15.5 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the BSW Mode Manager.

be informed via a callback function.

to start each SW-C individually.

**[SWS\_NvM\_00702]** dApplications have to adhere to the following rules during multi block write requests for implicit synchronization between application and NVRAM man-

1. The BSW Mode Manager issues the NvM\_WriteAll request which transfers con-

2. The BSW Mode Manager can use polling to get the status of the request or can

This request cancels a pending NvM\_WriteAll request. This is an asynchronous re-

**[SWS\_NvM\_00703]** dNvM\_CancelWriteAll request shall only be used by the BSW

For administrative purposes an administrative block is part of each configured NVRAM

**[SWS\_NvM\_00704]** dIf there is a pending single-block operation for a NVRAM block, the application is not allowed to call any operation that modifies the administrative block, like NvM\_SetDataIndex, NvM\_SetBlockProtection, NvM\_SetRamBlockStatus,

This subchapter is supposed to provide a short summary of normal and extended runtime preparation of NVRAM blocks. The detailed behavior regarding the handling

Depending on the two configuration parameters NvMDynamicConfiguration and Nv MResistantToChangedSw the NVRAM Manager shall behave in different ways during

If NvMDynamicConfiguration is set to FALSE, the NVRAM Manager shall ignore the stored configuration ID (see SWS\_NvM\_00034) and continue with the normal runtime

58 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-57-0"></span>**7.2.2.16 Normal and extended runtime preparation of NVRAM blocks**

of NVRAM blocks during start-up is specified in chapter [8.3.3.1.](#page-116-1)

start-up, i.e. while processing the request NvM\_ReadAll().

quest and can be called to terminate a pending NvM\_WriteAll request.

ager:

c

Mode Manager.c

block (ref. to ch. [7.1.3.4\)](#page-29-1).

until the pending job has finished.c

trol to the NvM module.

be informed via a callback function.

**7.2.2.15.6 Cancel Operation (NvM\_CancelWriteAll)**

**7.2.2.15.7 Modification of administrative blocks**

preparation of NVRAM blocks. In this case the RAM block shall be checked for its validity. If the RAM block content is detected to be invalid the NV block shall be checked for its validity. A NV block which is detected to be valid shall be copied to its assigned

If NvMDynamicConfiguration is set to TRUE and a configuration ID mismatch is detected, the extended runtime preparation shall be performed for those NVRAM blocks which are configured with NvMResistantToChangedSw(FALSE). In this case default data shall be loaded independent of the validity of an assigned RAM or NV block.

<span id="page-58-0"></span>**7.2.2.17 Communication and explicit synchronization between application and**

In contrast to the implicit synchronization between the application and the NvM module (see section [7.2.2.15\)](#page-54-0) an optional (i.e. configurable) explicit synchronization mechanism is available. It is realized by a RAM mirror in the NvM module. The data is transferred by the application in both directions via callback routines, called by the Nv

The advantage is that applications can control their data in a better way. They are responsible for copying consistent data to and from the NvM module's RAM mirror, so they know the point in time. The RAM block is never in an inconsistent state due to

The drawbacks are the additional RAM which needs to have the same size as the largest NVRAM block that uses this mechanism and the necessity of an additional

This mechanism especially enables the sharing of NVRAM blocks by different applications, if there is a module that synchronizes these applications and is the owner of the

**[SWS\_NvM\_00511]** dFor every NVRAM block there shall be the possibility to configure the usage of an explicit synchronization mechanism by the parameter NvMBlockUse

**[SWS\_NvM\_00512]** dThe NvM module shall not allocate a RAM mirror if no block is

**[SWS\_NvM\_00513]** dThe NvM module shall allocate only one RAM mirror if at least one block is configured to use the explicit synchronization mechanism. This RAM mirror should not exceed the size of the longest NVRAM block configured to use the explicit

59 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

RAM block. If an invalid NV Block is detected default data shall be loaded.

**NVRAM manager**

Here is a short analysis of this mechanism:

copy between two RAM locations for every operation.

NVRAM block from the NvM module's perspective.

configured to use the explicit synchronization mechanism.c

M module.

concurrent accesses.

SyncMechanism.c

synchronization mechanism.c

**[SWS\_NvM\_00514]** dThe NvM module shall use the internal mirror as buffer for all operations that read and write the RAM block of those NVRAM blocks with NvMBlock UseSyncMechanism == TRUE. The buffer should not be used for the other NVRAM

**[SWS\_NvM\_00515]** dThe NvM module shall call the routine NvMWriteRamBlockToNv Callback in order to copy the data from the RAM block to the mirror for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This routine shall not be used for

**[SWS\_NvM\_00516]** dThe NvM module shall call the routine NvMReadRamBlockFrom NvCallback in order to copy the data from the mirror to the RAM block for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This routine shall not be used for

**[SWS\_NvM\_00517]** dDuring a single block request if the routines NvMReadRamBlock FromNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the single block read job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00839]** dIn the case the NvMReadRamBlockFromNvCallback routine returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the Nv

**[SWS\_NvM\_00579]** dDuring a single block request if the routines NvMWriteRamBlock ToNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call Nv MRepeatMirrorOperations times. Thereafter the single block write job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00840]** dIn the case the NvMWriteRamBlockToNvCallback routine returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the NvM\_

**[SWS\_NvM\_00837]** dDuring a multi block request (NvM\_WriteAll) if the routines Nv MWriteRamBlockToNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK and

**[SWS\_NvM\_00838]** dDuring a multi block request (NvM\_ReadAll) if the routines Nv MReadRamBlockFromNvCallback return E\_NOT\_OK, then the NvM module shall retry

60 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

blocks.c

the other NVRAM blocks.c

the other NVRAM blocks.c

FAILED to the DEM.c

M\_MainFunction.c

FAILED to the DEM.c

shall report NVM\_E\_REQ\_FAILED to the DEM.c

MainFunction.c

the routine call NvMRepeatMirrorOperations times. Thereafter the job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NOT\_OK and

dIf a block has explicit synchronization configured for it then it shall not have a perma-

The following two sections clarify the differences when using the explicit synchroniza-

**[SWS\_NvM\_00705]** dApplications have to adhere to the following rules during write

1. The application fills a RAM block with the data that has to be written by the NvM

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock request.

3. The application might modify the RAM block until the routine NvMWriteRamBlock

4. If the routine NvMWriteRamBlockToNvCallback is called by the NvM module, then the application has to provide a consistent copy of the RAM block to the destina-

The application can use the return value E\_NOT\_OK in order to signal that data was not consistent. The NvM module will accept this NvMRepeatMirrorOperations times and then postpones the request and continues with its next request.

7. An application can use polling to get the status of the request or can be informed

Note: The application may combine several write requests to different positions in one RAM block, if NvM\_WriteBlock or NvM\_WritePRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback routine

61 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-60-1"></span>**7.2.2.17.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

request for explicit synchronization between application and NVRAM manager:

shall report NVM\_E\_REQ\_FAILED to the DEM.c

tion mechanism, compare to [7.2.2.17.1](#page-60-1) and [7.2.2.17.2.](#page-61-0)

ToNvCallback is called by the NvM module.

5. Continuation only if data was copied to the NvM module:

6. From now on the application can read and write the RAM block again.

tion requested by the NvM module.

via a callback routine asynchronously.

NvMWriteRamBlockToNvCallback was not called.c

*Upstream requirements:* [SRS\\_Mem\\_08534](#page-22-8)

nent RAM image configured.c

<span id="page-60-0"></span>**[SWS\_NvM\_00904]**

module.

<span id="page-61-0"></span>**7.2.2.17.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

request for explicit synchronization between application and NVRAM manager:

the NvM module's side.

next request.

via a callback routine.

larly to NvM\_ReadBlock.c

Normal operation:

FromNvCallback is called by the NvM module.

NvMReadRamBlockFromNvCallback was not called.

**7.2.2.17.3 Multi block read requests (NvM\_ReadAll)**

5. Continuation only if data was copied from the NvM module:

6. Now the application finds the NV block values in the RAM block.

**[SWS\_NvM\_00706]** dApplications have to adhere to the following rules during read

1. The application provides a RAM block that has to be filled with NVRAM data from

2. The application issues the NvM\_ReadBlock or NvM\_ReadPRAMBlock request.

3. The application might modify the RAM block until the routine NvMReadRamBlock

4. If the routine NvMReadRamBlockFromNvCallback is called by the NvM module, then the application copy the data from the destination given by the NvM module to the RAM block.The application can use the return value E\_NOT\_OK in order to signal that data was not copied. The NvM module will accept this NvMRepeat MirrorOperations times and then postpones the request and continues with its

7. The application can use polling to get the status of the request or can be informed

Note: The application may combine several read requests to different positions in one NV block, if NvM\_ReadBlock or NvM\_ReadPRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback routine

Note: NvM\_RestoreBlockDefaults and NvM\_RestorePRAMBlockDefaults works simi-

This request may be triggered only by the BSW Mode Manager at system startup. This request fills all configured permanent RAM blocks with necessary data for startup.

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the BSW Mode Manager. The DEM and the BSW Mode Manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module

62 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

and are handled in the specifications of DEM and BSW Mode Manager.

1. The BSW Mode Manager issues the NvM\_ReadAll.

2. The BSW Mode Manager can use polling to get the status of the request or can

3. During NvM\_ReadAll job, if a synchronization callback (NvM\_ReadRamBlock FromNvm) is configured for a block it will be called by the NvM module. In this callback the application shall copy the data from the destination given by the Nv M module to the RAM block.The application can use the return value E\_NOT\_OK in order to signal that data was not copied. The NvM module will accept this Nv MRepeatMirrorOperations times and then report the read operation as failed.

4. Now the application finds the NV block values in the RAM block if the read oper-

5. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable the RTE

6. After processing of the last block and calling its single block callback (if config-

This request should only be triggered by the BSW Mode Manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the BSW Mode Manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

1. The BSW Mode Manager issues the NvM\_WriteAll request which transfers con-

2. During NvM\_WriteAll job, if a synchronization callback (NvM\_WriteRamBlockTo NvM) is configured for a block it will be called by the NvM module. In this callback the application has to provide a consistent copy of the RAM block to the

The application can use the return value E\_NOT\_OK in order to signal that data was not consistent. The NvM module will accept this NvMRepeatMirrorOpera-

4. The BSW Mode Manager can use polling to get the status of the request or can

63 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

ured), the multi block callback (if configured) will be invoked.

**7.2.2.17.4 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the BSW Mode Manager.

destination requested by the NvM module.

be informed via a callback function.

tions times and then report the write operation as failed.

3. Now the application can read and write the RAM block again.

be informed via a callback function.

ation was successful.

Normal operation:

trol to the NvM module.

to start each SW-C individually.

<span id="page-63-0"></span>**7.2.2.18 Static Block ID Check**

<span id="page-63-4"></span>**[SWS\_NvM\_00523]**

<span id="page-63-5"></span>**[SWS\_NvM\_00524]**

Block IDs are unique.c

<span id="page-63-1"></span>**7.2.2.19 Read Retry**

<span id="page-63-2"></span>**[SWS\_NvM\_00526]**

<span id="page-63-3"></span>**[SWS\_NvM\_00581]**

Block.c

NV memory.c

failures which cause a wrong block to be read.

*Upstream requirements:* [SRS\\_Mem\\_08555](#page-23-4)

time the block is written to NV memory.c

*Upstream requirements:* [SRS\\_Mem\\_08555](#page-23-4)

WRONG\_BLOCK\_ID is reported to DEM.c

*Upstream requirements:* [SRS\\_Mem\\_08554](#page-23-5)

*Upstream requirements:* [SRS\\_Mem\\_08554](#page-23-5)

Note: NVRAM Manager stores the NV Block Header including the Static Block ID in the NV Block each time the block is written to NV memory. When a block is read, its Static Block ID is compared to the requested block ID. This permits to detect hardware

dThe NVRAM Manager shall store the Static Block ID field of the Block Header each

dThe NVRAM Manager shall check the Block Header each time the block is read from

**[SWS\_NvM\_00525]** dIf the Static Block ID check fails then the failure NVM\_E\_

**[SWS\_NvM\_00580]** dIf the Static Block ID check fails then the read error recovery is initiated. Hint: A check shall be made during configuration to ensure that all Static

dIf the NVRAM manager detects a failure during a read operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before continuing to read the redundant NV

dIf the NVRAM manager detects a failure during a read operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before continuing to read the ROM Block.c

64 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-64-1"></span>**[SWS\_NvM\_00582]**

redundant NV Block.c

tinuing to read the ROM Block.c

<span id="page-64-0"></span>**7.2.2.20 Write Verification**

<span id="page-64-2"></span>**[SWS\_NvM\_00527]**

<span id="page-64-4"></span>**[SWS\_NvM\_00528]**

<span id="page-64-3"></span>**[SWS\_NvM\_00529]**

SIZE.c

formed.c

by NVM\_WRITE\_VERIFICATION.

*Upstream requirements:* [SRS\\_Mem\\_08556](#page-23-6)

*Upstream requirements:* [SRS\\_Mem\\_08554,](#page-23-5) [SRS\\_Mem\\_08556](#page-23-6)

code error NVM\_E\_VERIFY\_FAILED shall be reported to DEM.c

*Upstream requirements:* [SRS\\_Mem\\_08554,](#page-23-5) [SRS\\_Mem\\_08556](#page-23-6)

shall be performed as specified in this document.c

*Upstream requirements:* [SRS\\_Mem\\_00129](#page-22-4)

dIf the NVRAM manager detects a failure during a read operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before continuing to read the

**[SWS\_NvM\_00583]** dIf the NVRAM manager detects a failure during a read operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before con-

When a RAM Block is written to NV memory the NV block shall be immediately read back and compared with the original content in RAM Block if the behaviour is enabled

dComparison between original content in RAM Block and the block read back shall be performed in steps so that the number of bytes read and compared is not greater than as specified by the configuration parameter NVM\_WRITE\_VERIFICATION\_DATA\_

dIf the original content in RAM Block is not the same as read back then the production

dIf the original content in RAM Block is not the same as read back then write retries

**[SWS\_NvM\_00530]** dIf the read back operation fails then no read retries shall be per-

65 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Upstream requirements:* [SRS\\_Mem\\_00017,](#page-21-2) [SRS\\_Mem\\_08554,](#page-23-5) [SRS\\_Mem\\_00030,](#page-21-8) [SRS\\_Mem\\_-](#page-23-6)

dIf the original content in RAM Block is not the same as read back, for the initial write attempt as well as for all the configured retries, then NvM shall set as request result

In order to avoid unnecessary write operations in NV memory, if the NV data of a specific RAM Block was not updated during runtime, the NvM module offers a CRC

dThe NvM module shall provide an option to skip writing of unchanged data by imple-

Note: In general, there is a risk that some changed content of an RAM Block leads to the same CRC as the initial content so that an update might be lost if this option is used. Therefore this option should be used only for blocks where this risk can be

dFor every NVRAM Block there shall be the possibility to configure the usage of the CRC based compare mechanism by the parameter NvMBlockUseCRCCompMecha-

**[SWS\_NvM\_00745]** dThe NvM shall use the BswM API BswM\_NvM\_CurrentJob Mode() when it needs to inform the BswM about a multiblock request state change.c

**[SWS\_NvM\_00950]** dIf NvMBswMMultiBlockJobStatusInformation is true, the NvM

66 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

based compare mechanism which can be applied while processing a write job.

<span id="page-65-2"></span>**[SWS\_NvM\_00897]**

NVM\_REQ\_NOT\_OK.c

<span id="page-65-3"></span>**[SWS\_NvM\_00849]**

<span id="page-65-4"></span>**[SWS\_NvM\_00850]**

tolerated.

[08556](#page-23-6)

<span id="page-65-0"></span>**7.2.2.21 Comparing NV data in NvM**

*Upstream requirements:* [SRS\\_Mem\\_00136](#page-22-9)

*Upstream requirements:* [SRS\\_Mem\\_00136](#page-22-9)

<span id="page-65-1"></span>**7.2.2.22 NvM and BswM interaction**

shall not call the configured multiblock callback.c

nism if the parameter NvMBlockUseCrc is set to true.c

menting a CRC based compare mechanism.c

**[SWS\_NvM\_00746]** dThe NvM shall use the BswM API BswM\_NvM\_CurrentBlock Mode() when it needs to inform the BswM about a single block request acceptance

**[SWS\_NvM\_00888]** dIf NvMBswMMultiBlockJobStatusInformation is true, when NvM accepts a multiblock operation the NvM shall inform the BswM about the accepted multiblock operation as being pending, by calling the BswM\_NvM\_CurrentJobMode

**[SWS\_NvM\_00889]** dIf NvMBswMMultiBlockJobStatusInformation is true, when a multiblock operation finishes or is canceled the NvM shall inform the BswM about the result of the multiblock operation, by calling the BswM\_NvM\_CurrentJobMode with the related multiblock request type and, as mode, the outcome of the multiblock operation.c

**[SWS\_NvM\_00890]** dIf NvMBswMBlockStatusInformation is true, when NvM accepts a single block operation the NvM shall inform the BswM about the accepted single block operation as being pending, by calling the BswM\_NvM\_CurrentBlockMode with

**[SWS\_NvM\_00891]** dIf NvMBswMBlockStatusInformation is true, when a single block operation finishes or is canceled the NvM shall inform the BswM about the result of the single block operation, by calling the BswM\_NvM\_CurrentBlockMode with the related

**[SWS\_NvM\_00892]** dIf NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock operation, Nv M shall inform the BswM when it starts to process the block, as being pending, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and, as mode, NVM\_

**[SWS\_NvM\_00949]** dIf NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock operation, Nv M shall inform the BswM about the result of the processing of the block when the block is finished processing, by calling the BswM\_NvM\_CurrentBlockMode with the related

The block data is compressed before it is written to NV memory. The type of compres-

67 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the related Block ID and, as mode, NVM\_REQ\_PENDING.c

Block ID and, as mode, the outcome of the singleblock operation.c

Block ID and, as mode, the outcome of the singleblock operation.c

sion (block split, compression, delta) is vendor-specific.

with the related multiblock request type and, as mode, NVM\_REQ\_PENDING.c

(as being pending) and result.c

REQ\_PENDING.c

<span id="page-66-0"></span>**7.2.2.23 Block Compression**

The use-case is for larger data blocks with changes of only smaller junks (like drivecycle logging). The goal is that not the whole block needs to be written to NV memory

The block split would divide the block in multiple sub-blocks and only the changed subblocks would be written. Alternatively, only the changed delta could be written. Anyway,

**Figure 7.9: NvM block compression**

**[SWS\_NvM\_00966]** dDRAFT In case the NvMBlockUseCompression is set to true, the

For security purposes NvM supports synchronous encryption and decryption via CSM

> Write data: NvM encrypts the plain user data and then forwards the ciphered data to

68 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

The user always works with plain data, the NV RAM stores the ciphered data:

module using symmetric 16 byte aligned algorithms, e.g. AES128.

NvM shall compress the stored data in NV memory.c

<span id="page-67-0"></span>**7.2.2.24 Block Ciphering**

the device.

The drawback is always a higher runtime for writing or reading the data.

to reduce the overall write-cycles.

any data compression algorithm could be used.

> Read data: NvM reads the ciphered data from device, decrypts the data and finally

To check the integrity of the ciphered data a CRC can be configured (as usual). NvM will then calculate the CRC over encrypted data and recalculate and check the CRC

**[SWS\_NvM\_00976]** dIn case NvMBlockCipheringRef is given, the NvM shall before forwarding the write request to MemIf encrypt the plain data using Csm\_Encrypt() with

**[SWS\_NvM\_00977]** dIn case Csm\_Encrypt() returns a CRYPTO\_E\_BUSY, the NvM shall retry to redo the job. After NvMCsmRetryCounter times of retry the NvM shall abort the write job and set the NvM result to NVM\_REQ\_NOT\_OK and signal an error

**[SWS\_NvM\_00978]** dIn case Csm\_Encrypt() returns any other error than CRYPTO\_ E\_BUSY or CRYPTO\_E\_OK, the NvM shall abort the write job and set the NvM result

**[SWS\_NvM\_00979]** dIn case Csm\_Encrypt() returns successfully with CRYPTO\_E\_ OK, the NvM shall continue the write job (e.g. with the CRC calculation) with the new

In case of the returned length in resultLengthPtr is different to the NvMNvBlock NVRAMDataLength the development error NVM\_E\_BLOCK\_CHIPHER\_LENGTH\_

**[SWS\_NvM\_00980]** dIn case NvMBlockCipheringRef is given, the NvM shall before forwarding the read request to application decrypt the stored data using Csm\_Decrypt() with the CSM job given in NvMCsmDecryptionJobReference. The CRC check (if configured) shall be done over the encrypted data. If the CRC does not match, NvM will

**[SWS\_NvM\_00981]** dIn case Csm\_Decrypt() returns a CRYPTO\_E\_BUSY, the NvM shall retry to redo the job. After NvMCsmRetryCounter times of retry the NvM shall abort the read job and set the NvM result to NVM\_REQ\_NOT\_OK and signal an error

**[SWS\_NvM\_00982]** dIn case Csm\_Decrypt() returns any other error than CRYPTO\_ E\_BUSY or CRYPTO\_E\_OK, the NvM shall abort the read job and set the NvM result

69 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

to NVM\_REQ\_NOT\_OK and signal an error via NvM\_JobErrorNotification().c

not decrypt the data but abort the job with NVM\_REQ\_INTEGRITY\_FAILED.c

to NVM\_REQ\_NOT\_OK and signal an error via NvM\_JobErrorNotification().c

The CRC calculation (if configured) shall be done over the encrypted data.c

before decryption: the CRC always matches the ciphered data.

the CSM job given in NvMCsmEncryptionJobReference.

length given in NvMNvBlockNVRAMDataLength.

provides the plain data to the user.

via NvM\_JobErrorNotification().c

MISSMATCH shall be triggerd.c

via NvM\_JobErrorNotification().c

**[SWS\_NvM\_00983]** dIn case Csm\_Decrypt() returns successfully with CRYPTO\_E\_ OK, the NvM shall continue the read job with the new length given in NvMNvBlock

In case of the returned length in resultLengthPtr is different to the NvMNvBlockLength the development error NVM\_E\_BLOCK\_CHIPHER\_LENGTH\_MISSMATCH shall be

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-20-2) [SRS\\_BSW\\_00386,](#page-20-3) [SRS\\_BSW\\_00406,](#page-20-4) [SRS\\_BSW\\_-](#page-20-5) [00337,](#page-20-5) [SRS\\_BSW\\_00327,](#page-20-6) [SRS\\_BSW\\_00331](#page-20-7)

*Type of error Related error code Error value* API is called with wrong parameter block ID NVM\_E\_PARAM\_BLOCK\_ID 0x0A API is called with wrong parameter block data NVM\_E\_PARAM\_BLOCK\_DATA\_IDX 0x0C API is called with wrong parameter address NVM\_E\_PARAM\_ADDRESS 0x0D API is called with wrong parameter data NVM\_E\_PARAM\_DATA 0x0E API is called with wrong parameter pointer NVM\_E\_PARAM\_POINTER 0x0F

Service is not possible with this block configuration NVM\_E\_BLOCK\_CONFIG 0x18

MISSMATCH

(SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00406, SRS\_BSW\_00337, SRS\_

**[SWS\_NvM\_00961]** dThe development error NVM\_E\_WRITE\_PROTECTED (0x1B) shall be detectable by the NvM module when a write attempt to a NVRAM block with

70 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS 0x11

NVM\_E\_UNINIT 0x14

NVM\_E\_BLOCK\_PENDING 0x15

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN 0x1A

0x1B

NVM\_E\_BLOCK\_CHIPHER\_LENGTH\_

<span id="page-69-2"></span>**[SWS\_NvM\_91004] Definiton of development errors in module NvM**

Length.

triggerd.c

d

<span id="page-69-0"></span>**7.3 Error Classification**

API is called for a block without defaults when either the NvM\_RestoreBlockDeafults or NvM\_ RestorePRAMBlockDefaults is called for a valid block ID that has no default data and no NvMInit

BlockCallback configured for the block

already listed or in progress

first read request for that block

initialized yet

configuration.

BSW\_00327)

c

API is called when NVRAM manager is not

read/write/control API is called for a block which is

write/erase/invalidate API is called for a block with MVM\_WRITE\_BLOCK\_ONCE (TRUE) prior to the

The length resulting from encryption or decription do not match with the given length in the

<span id="page-69-1"></span>**7.3.1 Development Errors**

write protection (which write protection can be either configured or set by explicit re-

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-20-8) [SRS\\_BSW\\_00385,](#page-20-2) [SRS\\_BSW\\_00386,](#page-20-3) [SRS\\_BSW\\_-](#page-20-4) [00406,](#page-20-4) [SRS\\_BSW\\_00327,](#page-20-6) [SRS\\_BSW\\_00331](#page-20-7) dIf development error detection is enabled for NvM module, the function NvM\_SetData Index shall report the DET error NVM\_E\_UNINIT when NVM is not yet initialized.c

**[SWS\_NvM\_00598]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_BLOCK\_PENDING

**[SWS\_NvM\_00599]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ DATA\_IDX when DataIndex parameter exceeds the total number of configured datasets

**[SWS\_NvM\_00601]** dIf development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00602]** dIf development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00604]** dIf development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00605]** dIf development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_DATA when

**[SWS\_NvM\_00606]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_UNINIT when

71 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

when NVRAM block identifier is already queued or currently in progress.c

(Check: [\[SWS\\_NvM\\_00444\]](#page-34-2), [\[SWS\\_NvM\\_00445\]](#page-34-3)).c

when the passed BlockID is out of range.c

when the passed BlockID is out of range.c

a NULL pointer is passed via the parameter DataIndexPtr.c

quest) occurs.c

•

•

not yet initialized.c

NVM is not yet initialized.c

<span id="page-70-0"></span>**[SWS\_NvM\_00027]**

**[SWS\_NvM\_00607]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00608]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_CON-

**[SWS\_NvM\_00609]** dIf development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_PARAM\_

**[SWS\_NvM\_00610]** dIf development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00611]** dIf development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00612]** dIf development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_PARAM\_DATA when

**[SWS\_NvM\_00613]** dIf development error detection is enabled for NvM module, the function NvM\_GetVersionInfo shall report the DET error NVM\_E\_PARAM\_POINTER

**[SWS\_NvM\_00614]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00615]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when

**[SWS\_NvM\_00616]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a

72 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

ING when NVRAM block identifier is already queued or currently in progress.c

FIG when the NVRAM block is configured with NvMWriteBlockOnce = TRUE.c

BLOCK\_ID when the passed BlockID is out of range.c

a NULL pointer is passed via the parameter RequestResultPtr.c

when a NULL pointer is passed via the parameter versioninfo.c

NVRAM block identifier is already queued or currently in progress.c

NULL pointer is passed via the parameter NvM\_DstPtr.c

when the passed BlockID is out of range.c

is not yet initialized.c

yet initialized.c

**[SWS\_NvM\_00618]** dIf development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00823]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00824]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_BLOCK\_PEND-

dIf development error detection is enabled for NvM module, the function NvM\_Read PRAMBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured, for the received block

**[SWS\_NvM\_00826]** dIf development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_

**[SWS\_NvM\_00619]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_UNINIT when NVM not

**[SWS\_NvM\_00620]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when

dIf development error detection is enabled for NvM module, the function NvM\_Write Block shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a NULL pointer is passed

**[SWS\_NvM\_00624]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

73 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

NVRAM block identifier is already queued or currently in progress.c

*Upstream requirements:* [SRS\\_Mem\\_00017,](#page-21-2) [SRS\\_Mem\\_08541](#page-22-3)

ING when NVRAM block identifier is already queued or currently in progress.c

*Upstream requirements:* [SRS\\_Mem\\_00016,](#page-21-1) [SRS\\_Mem\\_00038](#page-21-9)

ID when the passed BlockID is out of range.c

when the passed BlockID is out of range.c

is not yet initialized.c

<span id="page-72-0"></span>**[SWS\_NvM\_00825]**

ID.c

yet initialized.c

<span id="page-72-1"></span>**[SWS\_NvM\_00622]**

via the parameter NvM\_SrcPtr.c

when the passed BlockID is out of range.c

**[SWS\_NvM\_00827]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00828]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_BLOCK\_PEND-

dIf development error detection is enabled for NvM module, the function NvM\_Write PRAMBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no perma-

**[SWS\_NvM\_00829]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_

**[SWS\_NvM\_00625]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00626]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_BLOCK\_ PENDING when NVRAM block identifier is already queued or currently in progress.c

dIf development error detection is enabled for NvM module, the function NvM\_Restore PRAMBlockDefaults shall report the DET error NVM\_E\_PARAM\_ADDRESS when no

dIf development error detection is enabled for NvM module, the function NvM\_Restore BlockDefaults shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a NULL pointer is

74 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

permanent RAM block and no explicit synchronization are configured.c

ING when NVRAM block identifier is already queued or currently in progress.c

*Upstream requirements:* [SRS\\_Mem\\_00018,](#page-21-3) [SRS\\_Mem\\_08548](#page-23-3)

*Upstream requirements:* [SRS\\_Mem\\_00018,](#page-21-3) [SRS\\_Mem\\_08548](#page-23-3)

*Upstream requirements:* [SRS\\_Mem\\_00016,](#page-21-1) [SRS\\_Mem\\_08548](#page-23-3)

passed via the parameter NvM\_DstPtr.c

ID when the passed BlockID is out of range.c

nent RAM block and no explicit synchronization are configured.c

not yet initialized.c

<span id="page-73-1"></span>**[SWS\_NvM\_00893]**

NVM is not yet initialized.c

<span id="page-73-2"></span>**[SWS\_NvM\_00894]**

<span id="page-73-0"></span>**[SWS\_NvM\_00629]**

**[SWS\_NvM\_00630]** dIf development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_PARAM\_

**[SWS\_NvM\_00831]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_UNINIT

**[SWS\_NvM\_00832]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_ BLOCK\_PENDING when NVRAM block identifier is already queued or currently in

**[SWS\_NvM\_00834]** dIf development error detection is enabled for NvM module, the function NvM\_RestorePRAMBlockDefaults shall report the DET error NVM\_E\_

**[SWS\_NvM\_00631]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_UNINIT when the

**[SWS\_NvM\_00632]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_PENDING

**[SWS\_NvM\_00635]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00636]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_CONFIG

**[SWS\_NvM\_00637]** dIf development error detection is enabled for NvM module, the function NvM\_CancelWriteAll shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00638]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_UNINIT when

75 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

when the NVRAM block identifier is already queued or currently in progress.c

BLOCK\_ID when the passed BlockID is out of range.c

PARAM\_BLOCK\_ID when the passed BlockID is out of range.c

when NVM is not yet initialized.c

NVM is not yet initialized.c

is not yet initialized.c

NVM is not yet initialized.c

when the passed BlockID is out of range.c

when the NVRAM block has not immediate priority.c

progress.c

**[SWS\_NvM\_00639]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00642]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_

**[SWS\_NvM\_00643]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00644]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_BLOCK\_PEND-

**[SWS\_NvM\_00645]** dIf development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_PARAM\_

**[SWS\_NvM\_00646]** dIf development error detection is enabled for NvM module, the function NvM\_ReadAll shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00647]** dIf development error detection is enabled for NvM module, the function NvM\_WriteAll shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00648]** dIf development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_UNINIT when NVM is

**[SWS\_NvM\_00649]** dIf development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

dIf development error detection is enabled for NvM module, the function NvM\_Validate

76 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

All shall report the DET error NVM\_E\_UNINIT when NVM is not yet initialized.c

ING when NVRAM block identifier is already queued or currently in progress.c

ING when NVRAM block identifier is already queued or currently in progress.c

ID when the passed BlockID is out of range.c

BLOCK\_ID when the passed BlockID is out of range.c

NVM not yet initialized.c

yet initialized.c

yet initialized.c

not yet initialized.c

<span id="page-75-0"></span>**[SWS\_NvM\_00863]**

when the passed BlockID is out of range.c

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

**[SWS\_NvM\_00954]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_WRITE\_ONCE\_STA-TUS\_UNKNOWN when a write request is made for a block configured with NVM\_ WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to this.c

**[SWS\_NvM\_00955]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_WRITE\_ONCE\_ STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_ WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to this.c

**[SWS\_NvM\_00956]** dIf development error detection is enabled for NvM module, the job of the function NvM\_WriteAll shall report the DET error NVM\_E\_WRITE\_ONCE\_ STATUS\_UNKNOWN when the processing of a block configured with NVM\_WRITE\_

**[SWS\_NvM\_00957]** dIf development error detection is enabled for NvM module, the job of the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_WRITE\_ ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to

**[SWS\_NvM\_00958]** dIf development error detection is enabled for NvM module, the job of the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_WRITE\_ ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read request was made prior to

**[SWS\_NvM\_00962]** dIf development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_WRITE\_PROTECTED

**[SWS\_NvM\_00963]** dIf development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_WRITE\_PRO-

**[SWS\_NvM\_00964]** dIf development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_WRITE\_PRO-

**[SWS\_NvM\_00965]** dIf development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_WRITE\_PRO-

77 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

BLOCK\_ONCE (TRUE) for which no read request was made prior to this.c

this.c

this.c

when the block is write protected.c

TECTED when the block is write protected.c

TECTED when the block is write protected.c

TECTED when the block is write protected.c

<span id="page-77-0"></span>**7.3.2 Runtime Errors**

immediate.

<span id="page-77-3"></span>**[SWS\_NvM\_00948]**

<span id="page-77-1"></span>**7.3.3 Production Errors**

Detection Criteria:

c

<span id="page-77-2"></span>**7.3.3.1 NVM\_E\_HARDWARE**

Error Name: NVM\_E\_HARDWARE

Monitor Frequency continous

c

NvM queue is full so the request cannot be queued, be the request either standard or

*Upstream requirements:* [SRS\\_Mem\\_00038](#page-21-9)

**[SWS\_NvM\_00947] Definiton of runtime errors in module NvM** d

*Type of error Related error code Error value*

dThe run-time error NVM\_E\_QUEUE\_FULL shall be reported to Det, by the NvM mod-

ule, each time a request cannot be queued because the related queue is full.c

**[SWS\_NvM\_00835] Definition of Production Error NVM\_E\_HARDWARE** d

Secondary Parameters: The condition under which the FAIL and/or PASS detection is active:

Time Required: Not applicabale. (there is no timeout monitoring in the NvM)

report if the condition of the block changed.

78 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Long Description: If read job (multi job or single job read) fails either because the MemIf reports

Short Description: Reading from or writing to non volatile memory failed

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

<span id="page-78-0"></span>**7.3.4 Extended Production Errors**

the build version mode is in production mode.c

The processing of the read service

The Static Block ID check during read

There is a loss of redundancy for a

mode is in production mode.c

mode is in production mode.c

mode is in production mode.c

*Upstream requirements:* [SRS\\_Mem\\_08555](#page-23-4)

build version mode is in production mode.c

<span id="page-78-1"></span>**[SWS\_NvM\_00593]**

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

dThe extended production error NVM\_E\_WRONG\_BLOCK\_ID (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when Static Block ID check failed, depending on whether the build version

**[SWS\_NvM\_00594]** dThe extended production error NVM\_E\_VERIFY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when write Verification failed, depending on whether the build version

**[SWS\_NvM\_00595]** dThe extended production error NVM\_E\_LOSS\_OF\_REDUN-DANCY (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when loss of redundancy, depending on whether the

**[SWS\_NvM\_00871]** dEach time a request is made to the NvM, the job of that request, if encountering an error situation, shall report the corresponding production error.c

79 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-79-0"></span>**7.3.4.1 NVM\_E\_INTEGRITY\_FAILED**

Monitor Frequency continous

<span id="page-79-1"></span>**7.3.4.2 NVM\_E\_REQ\_FAILED**

Monitor Frequency continous

stack module.c

Error Name: NVM\_E\_REQ\_FAILED

Error Name: NVM\_E\_INTEGRITY\_FAILED

Short Description: Processin of the read service detects an inconsistency.

configured with CRC. Detection Criteria: Fail See SWS\_NvM\_00864

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00864]** dFail condition: NVM\_E\_INTEGRITY\_FAILED is reported by the NvM module if the processing of a read request will detect, via the CRC checking, corruption of the data and/or CRC of the block that was subject to the read operation.c

**[SWS\_NvM\_00872]** dPass condition: when requirement SWS\_NvM\_00864 does not

Short Description: Processin of the read service failed at a lower layer in the MemStack architecture,

Long Description: If the underlying layer reports JobErrorNotification, indicating that the request

including all retries.

Detection Criteria: Fail See SWS\_NvM\_00865

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

it finished successfully or not. Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00865]** dFail condition: NVM\_E\_REQ\_FAILED is reported by the NvM module if a user request is either rejected and the number of configured retries expired or if it was accepted and then failed, while being processed by the underlying memory

80 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

apply, meaning the data of the block is not corrupted in terms of CRC checking.c

Long Description: If the read for a block detects that the data and/or CRC are corrupted based on

the CRC check performed after the read was finished successfully (JobEnd Notification from underlyinh memory module). This only applies for blocks

CRC checking is performed each time a block with CRC is read successfully by

failed, either after it was accepted by the underlying memory module or because the module refused the request. This is done after all retries also failed.

check is performed to see if the job was accepted or not and, if accepted, to see if

Pass See: SWS\_NvM\_00873

Pass See SWS\_NvM\_00872

the underlying memory module and it will indicate failure or pass.

**[SWS\_NvM\_00873]** dPass condition: when requirement SWS\_NvM\_00865 does not apply, meaning that the user request was accepted by the undelying layer, either from the first attempt or from one of the retries, and that it finished successfully, from the

Long Description: If the read was successfully finished by the underlying memory module but the

Detection Criteria: Fail See SWS\_NvM\_00866

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

checking performed for it. Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

block ID for which the read was requested).

**[SWS\_NvM\_00866]** dFail condition: NVM\_E\_WRONG\_BLOCK\_ID is reported by the NvM module if, after the block data is successfully read from the non-volatile memory, the Static ID that was retrieved is not the same as the current one, for the block the

**[SWS\_NvM\_00874]** dPass condition: when requirement SWS\_NvM\_00866 does not apply, meaning that the block ID that was read from the non-volatile memory is the

Long Description: If, after a successfully finished write, the verification for the written data fails.

5

81 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Pass See SWS\_NvM\_00875

performed on it, has a write operation successfully finished.

a check is performed each time a block that is configured to have write verification

Detection Criteria: Fail See SWS\_NvM\_00867

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

Static ID check failed (meaning the block ID that was read is not the same as the

check is performed each time the reading of a block is finished successfully by the underlying memory module, if the block is configured to have the Static ID

Pass See SWS\_NvM\_00874

point of view of the underlying layer (request result is MEMIF\_JOB\_OK).c

<span id="page-80-0"></span>**7.3.4.3 NVM\_E\_WRONG\_BLOCK\_ID**

Monitor Frequency continous

<span id="page-80-1"></span>**7.3.4.4 NVM\_E\_VERIFY\_FAILED**

read was requested for.c

Error Name: NVM\_E\_WRONG\_BLOCK\_ID

same as the block ID for which the read was requested.c

Error Name: NVM\_E\_VERIFY\_FAILED Short Description: The write verification failed.

Short Description: Static block ID check, during read, indicates failure.

4

**[SWS\_NvM\_00867]** dFail condition: NVM\_E\_VERIFY\_FAILED is reported by the Nv M module if, after a successful write, the write verification indicates failure and the

**[SWS\_NvM\_00875]** dPass condition: when requirement SWS\_NvM\_00867 does not apply, meaning that the write verification indicates success, the latest for the last retry

Long Description: A redundant block has the same contents written in two different block instances -

**[SWS\_NvM\_00868]** dFail condition: NVM\_E\_LOSS\_OF\_REDUNDANCY is reported by the NvM module if the reading performed over a REDUNDANT block indicates the

Note: The loss of redundancy is detected if the reading of the first instance of the block

**[SWS\_NvM\_00876]** dPass condition: when requirement SWS\_NvM\_00868 does not apply, meaning that the NvM did not detect the loss of redundancy for a REDUNDANT

82 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

fails and the reading of the second instance of the block is finished successfully.

Detection Criteria: Fail See SWS\_NvM\_00868

Secondary Parameters: The condition under which the FAIL or PASS detection is active:

Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

hence the redundancy. If the contents are different, if the first instance becomes corrupted or if the first instance cannot be read then NvM will report this fault.

checks are performed whenever a reading is requested for a redundant block.

Pass See SWS\_NvM\_00876

Time Required: Not applicable. There is no timeout monitoring or constraint for NvM.

Monitor Frequency continous

configured number of retries has expired.c

<span id="page-81-0"></span>**7.3.4.5 NVM\_E\_LOSS\_OF\_REDUNDANCY**

Monitor Frequency continous

block has lost its redundancy.c

block.c

Error Name: NVM\_E\_LOSS\_OF\_REDUNDANCY Short Description: A redundant block has lost the redundancy.

attempt.c

<span id="page-82-0"></span>**8 API specification**

• In this chapter all types included from the following modules are listed:

**[SWS\_NvM\_00446] Definition of imported datatypes of module NvM** d

Rte\_Dem\_Type.h Dem\_EventStatusType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

MemIf MemIf.h MemIf\_JobResultType

**[SWS\_NvM\_00880] Definition of datatype NvM\_ConfigType** d

Since this type is used for compliance purposes only (meaning that NvM\_Init will now have a pointer to this type as parameter, based on SWS\_BSW\_00050) it will be left to the developer to chose how to implement it, considering it has no use for the NvM

83 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-82-4"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the NvM module.

<span id="page-82-1"></span>**8.1 Imported types**

<span id="page-82-2"></span>**8.2 Type definitions**

<span id="page-82-3"></span>**8.2.1 NvM\_ConfigType**

*Available via* NvM.h

module in any way.

*Name* NvM\_ConfigType *Kind* Structure

c

*Elements*

c

<span id="page-83-0"></span>**8.2.2 NvM\_MultiBlockRequestType**

*Name* NvM\_MultiBlockRequestType

ALL

NVM\_CANCEL\_WRITE\_

when reporting to BswM

<span id="page-83-4"></span>**[SWS\_NvM\_00447] Definition of API function NvM\_Init**

[const NvM\\_ConfigType\\*](#page-82-4) ConfigPtr

84 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Kind* Enumeration

*Available via* NvM.h

<span id="page-83-1"></span>**8.3 Function definitions**

<span id="page-83-2"></span>**8.3.1 Synchronous requests**

*Service Name* NvM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_Init (

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-20-9)

)

*Description* Service for resetting all internal variables.

<span id="page-83-3"></span>**8.3.1.1 NvM\_Init**

*Range*

c

d

c

**[SWS\_NvM\_91003] Definition of datatype NvM\_MultiBlockRequestType** d

NVM\_READ\_ALL 0x00 NvM\_ReadAll was performed NVM\_WRITE\_ALL 0x01 NvM\_WriteAll was performed NVM\_VALIDATE\_ALL 0x02 NvM\_ValidateAll was performed NVM\_FIRST\_INIT\_ALL 0x03 NvM\_FirstInitAll was performed

*Description* Identifies the type of request performed on multi block when signaled via the callback function or

<span id="page-83-5"></span>0x04 NvM\_CancelWriteAll was performed

**[SWS\_NvM\_00881]** dThe Configuration pointer ConfigPtr shall always have a NULL\_

The Configuration pointer ConfigPtr is currently not used and shall therefore be set to

dThe function NvM\_Init shall reset all internal variables, e.g. the queues, request flags, state machines, to their initial values. It shall signal "INIT DONE" internally, e.g. to

dThe function NvM\_Init shall not modify the permanent RAM block contents or call

**[SWS\_NvM\_00192]** dThe function NvM\_Init shall set the dataset index of all NVRAM

**[SWS\_NvM\_00193]** dThe function NvM\_Init shall not initialize other modules (it is as-

The function NvM\_Init is affected by the common [10.2.2](#page-171-1) and published configuration

Hint: The time consuming NVRAM block initialization and setup according to the block

5

85 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

explicit synchronization callback, as this shall be done on NvM\_ReadAll.c

a NULL\_PTR value when calling the NvM\_Init API.

enable job processing and queue management.c

blocks of type NVM\_BLOCK\_DATASET to zero.c

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-20-10) [SRS\\_BSW\\_00406](#page-20-4)

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-20-10) [SRS\\_BSW\\_00406](#page-20-4)

sumed that the underlying layers are already initialized).c

descriptor [10.2.3](#page-181-0) shall be done by the NvM\_ReadAll request.

<span id="page-84-3"></span>**[SWS\_NvM\_00448] Definition of API function NvM\_SetDataIndex**

<span id="page-84-4"></span>[NvM\\_BlockIdType](#page-155-2) BlockId,

PTR value.c

<span id="page-84-1"></span>**[SWS\_NvM\_00399]**

<span id="page-84-2"></span>**[SWS\_NvM\_00400]**

parameter.

d

<span id="page-84-0"></span>**8.3.1.2 NvM\_SetDataIndex**

*Upstream requirements:* [SRS\\_Mem\\_08007](#page-22-11)

)

*Syntax* Std\_ReturnType NvM\_SetDataIndex (

uint8 DataIndex

*Service Name* NvM\_SetDataIndex

4

<span id="page-85-1"></span>**[SWS\_NvM\_00014]** dThe function NvM\_SetDataIndex shall set the index to access a

**[SWS\_NvM\_00263]** dThe function NvM\_SetDataIndex shall leave the content of the

**[SWS\_NvM\_00264]** dFor blocks with block management different from NVM\_BLOCK\_ DATASET, NvM\_SetDataIndex shall return without any effect in production mode. Fur-

**[SWS\_NvM\_00707]** dThe NvM module's environment shall have initialized the NvM

5

86 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Return value* Std\_ReturnType E\_OK: The index position was set successfully.

*Description* Service for setting the DataIndex of a dataset NVRAM block.

certain dataset of a NVRAM block (with/without ROM blocks).c

module before it calls the function NvM\_SetDataIndex.c

*Syntax* Std\_ReturnType NvM\_GetDataIndex (

**[SWS\_NvM\_00449] Definition of API function NvM\_GetDataIndex** d

<span id="page-85-2"></span>[NvM\\_BlockIdType](#page-155-2) BlockId, uint8\* DataIndexPtr

BlockId The block identifier uniquely identifies one NVRAM block

E\_NOT\_OK: An error occurred.

DataIndex Index position (association) of a NV/ROM block.

information about a single NVRAM block.

descriptor. A NVRAM block descriptor contains all needed

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

corresponding RAM block unmodified.c

ther, E\_NOT\_OK shall be returned.c

<span id="page-85-0"></span>**8.3.1.3 NvM\_GetDataIndex**

*Service ID [hex]* 0x02

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* NvM\_GetDataIndex

)

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: An error occurred.

4

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Parameters (out)* DataIndexPtr Pointer to where to store the current dataset index (0..255) *Return value* Std\_ReturnType E\_OK: The index position has been retrieved successfully.

<span id="page-86-2"></span>**[SWS\_NvM\_00021]** dThe function NvM\_GetDataIndex shall get the current index (as-

**[SWS\_NvM\_00265]** dFor blocks with block management different from NVM\_BLOCK\_ DATASET, NvM\_GetDataIndex shall set the index pointed by DataIndexPtr to zero.

**[SWS\_NvM\_00708]** dThe NvM module's environment shall have initialized the NvM

BlockId The block identifier uniquely identifies one NVRAM block

shall be disabled

5

87 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

information about a single NVRAM block.

ProtectionEnabled TRUE: Write protection shall be enabled FALSE: Write protection

descriptor. A NVRAM block descriptor contains all needed

<span id="page-86-1"></span>**[SWS\_NvM\_00450] Definition of API function NvM\_SetBlockProtection**

*Description* Service for getting the currently set DataIndex of a dataset NVRAM block

sociation) of a dataset NVRAM block (with/without ROM blocks).c

module before it calls the function NvM\_GetDataIndex.c

*Syntax* Std\_ReturnType NvM\_SetBlockProtection (

<span id="page-86-3"></span>[NvM\\_BlockIdType](#page-155-2) BlockId, boolean ProtectionEnabled

*Parameters (inout)* None

*Available via* NvM.h

Further, E\_NOT\_OK shall be returned.c

<span id="page-86-0"></span>**8.3.1.4 NvM\_SetBlockProtection**

*Upstream requirements:* [SRS\\_Mem\\_00127](#page-21-10)

*Service Name* NvM\_SetBlockProtection

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

c

d

4

dThe function NvM\_SetBlockProtection shall set/reset the write protection for the corresponding NV block by setting the write protection attribute in the administrative part

**[SWS\_NvM\_00709]** dThe NvM module's environment shall have initialized the NvM

E\_NOT\_OK: An error occured.

*Return value* Std\_ReturnType E\_OK: The block was enabled/disabled as requested

*Description* Service for setting/resetting the write protection for a NV block.

module before it calls the function NvM\_SetBlockProtection.c

<span id="page-87-1"></span>**[SWS\_NvM\_00451] Definition of API function NvM\_GetErrorStatus**

<span id="page-87-3"></span>[NvM\\_BlockIdType](#page-155-2) BlockId,

*Description* Service to read the block dependent error/status information.

[NvM\\_RequestResultType\\*](#page-153-2) RequestResultPtr

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Parameters (out)* RequestResultPtr Pointer to where to store the request result. See NvM\_Request ResultType .

*Return value* Std\_ReturnType E\_OK: The block dependent error/status information was read

88 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

successfully.

E\_NOT\_OK: An error occured.

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

*Available via* NvM.h

*Upstream requirements:* [SRS\\_Mem\\_00127](#page-21-10)

of the corresponding NVRAM block.c

<span id="page-87-0"></span>**8.3.1.5 NvM\_GetErrorStatus**

*Upstream requirements:* [SRS\\_Mem\\_00020](#page-21-11)

)

*Syntax* Std\_ReturnType NvM\_GetErrorStatus (

*Service Name* NvM\_GetErrorStatus

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* NvM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-87-2"></span>**[SWS\_NvM\_00016]**

c

d

c

<span id="page-88-2"></span>**[SWS\_NvM\_00015]**

*Upstream requirements:* [SRS\\_Mem\\_00020](#page-21-11)

<span id="page-88-0"></span>**8.3.1.6 NvM\_GetVersionInfo**

*Service Name* NvM\_GetVersionInfo

*Service ID [hex]* 0x0f

*Return value* None

*Available via* NvM.h

<span id="page-88-1"></span>**8.3.1.7 NvM\_SetRamBlockStatus**

*Upstream requirements:* [SRS\\_Mem\\_08545](#page-23-7)

*Service Name* NvM\_SetRamBlockStatus

)

*Syntax* Std\_ReturnType NvM\_SetRamBlockStatus (

[NvM\\_BlockIdType](#page-155-2) BlockId, boolean BlockChanged

c

d

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void NvM\_GetVersionInfo (

)

dThe function NvM\_GetErrorStatus shall read the block dependent error/status information in the administrative part of a NVRAM block. The status/error information of a

**[SWS\_NvM\_00710]** dThe NvM module's environment shall have initialized the NvM

NVRAM block shall be set by a former or current asynchronous request.c

**[SWS\_NvM\_00452] Definition of API function NvM\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Description* Service to get the version information of the NvM module.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-88-3"></span>**[SWS\_NvM\_00453] Definition of API function NvM\_SetRamBlockStatus**

<span id="page-88-4"></span>5

89 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

module before it calls the function NvM\_GetErrorStatus.c

4

*Return value* Std\_ReturnType E\_OK: The status of the permanent RAM block or the explicit

synchronization of a NVRAM block.

*Description* Service for setting the RAM block status of a permanent RAM block or the status of the explicit

dThe function NvM\_SetRamBlockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks configured to support explicit synchronization, that have NvMBlockUseSetRamBlockStatus enabled and shall have

dThe function NvM\_SetRamBlockStatus shall assume that a changed permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchro-

dWhen the "BlockChanged" parameter passed to the function NvM\_SetRamBlockStatus is FALSE the corresponding RAM block is either invalid or unchanged (or both).c

**[SWS\_NvM\_00406]** dWhen the "BlockChanged" parameter passed to the function Nv M\_SetRamBlockStatus is TRUE, the corresponding permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is valid

90 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

BlockId The block identifier uniquely identifies one NVRAM block

BlockChanged TRUE: Validate the permanent RAM block or the explicit

mark block as unchanged.

E\_NOT\_OK: An error occurred.

information about a single NVRAM block.

synchronization was changed as requested.

descriptor. A NVRAM block descriptor contains all needed

synchronization and mark block as changed. FALSE: Invalidate the permanent RAM block or the explicit synchronization and

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

*Upstream requirements:* [SRS\\_Mem\\_08546](#page-23-8)

*Upstream requirements:* [SRS\\_Mem\\_08545](#page-23-7)

nization) is valid (basic assumption).c

*Upstream requirements:* [SRS\\_Mem\\_08545](#page-23-7)

no effect to other NVRAM blocks.c

<span id="page-89-2"></span>**[SWS\_NvM\_00240]**

<span id="page-89-0"></span>**[SWS\_NvM\_00241]**

<span id="page-89-1"></span>**[SWS\_NvM\_00405]**

and changed.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_NvM\_00121]** dFor blocks with a permanently configured RAM, the function Nv M\_SetRamBlockStatus shall request the recalculation of CRC in the background, i.e. the CRC recalculation shall be processed by the NvM\_MainFunction, if the given "Block Changed" parameter is TRUE and CRC calculation in RAM is configured (i.e. NvMCalc

Note: If a block processed by the job of the function NvM\_SetRamBlockStatus has explicit synchronization configured for it then the block owner should provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization

Hint: In some cases, a permanent RAM block cannot be validated neither by a reload of its NV data, nor by a load of its ROM data during the execution of a NvM\_ReadAll command (startup). The application is responsible to fill in proper data to the RAM block and to validate the block via the function NvM\_SetRamBlockStatus before this

It is expected that the function NvM\_SetRamBlockStatus will be called frequently for NVRAM blocks which are configured to be protected in RAM via CRC. Otherwise this function only needs to be called once to mark a block as "changed" and to be processed

dIf the function NvM\_SetRamBlockStatus is called for a block that does not have permanent RAM but it does have explicit synchronization and the "BlockChanged" parameter is TRUE then the job of the function NvM\_SetRamBlockStatus shall use the explicit synchronization callback for data storage (write) in order to obtain the data over

dIf the explicit synchronization callback that is called by the job of the function NvM\_ SetRamBlockStatus returns E\_NOT\_OK then NvM shall retry to call the callback for

dIf the explicit synchronization callback that is called by the job of the function NvM\_ SetRamBlockStatus returns E\_NOT\_OK then NvM shall perform the configured retries,

91 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

RAM block can be written to its corresponding NV block by NvM\_WriteAll.

*Upstream requirements:* [SRS\\_Mem\\_08550,](#page-23-2) [SRS\\_Mem\\_08545,](#page-23-7) [SRS\\_Mem\\_00136](#page-22-9)

the number of retries that are configured for the explicit synchronization.c

RamBlockCrc == TRUE).c

during NvM\_WriteAll.

<span id="page-90-0"></span>**[SWS\_NvM\_00906]**

<span id="page-90-1"></span>**[SWS\_NvM\_00907]**

<span id="page-90-2"></span>**[SWS\_NvM\_00908]**

'write' callback should be successful.

which to calculate the CRC for the block.c

*Upstream requirements:* [SRS\\_Mem\\_08554](#page-23-5)

*Upstream requirements:* [SRS\\_Mem\\_08554](#page-23-5)

one per NvM\_MainFunction call.c

<span id="page-91-3"></span>**[SWS\_NvM\_00909]**

<span id="page-91-1"></span>**[SWS\_NvM\_00910]**

<span id="page-91-2"></span>**[SWS\_NvM\_00911]**

continue as though it finished successfully.c

*Upstream requirements:* [SRS\\_Mem\\_00038](#page-21-9)

*Upstream requirements:* [SRS\\_Mem\\_00038](#page-21-9)

block ID received as parameter.c

<span id="page-91-0"></span>**8.3.1.8 NvM\_CancelJobs**

d

*Upstream requirements:* [SRS\\_Mem\\_08560](#page-23-9)

)

*Syntax* Std\_ReturnType NvM\_CancelJobs (

*Service Name* NvM\_CancelJobs

*Service ID [hex]* 0x10

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Upstream requirements:* [SRS\\_Mem\\_08550,](#page-23-2) [SRS\\_Mem\\_08545,](#page-23-7) [SRS\\_Mem\\_00136](#page-22-9)

dIf the explicit synchronization callback that is called by the job of the function NvM\_Set RamBlockStatus returns E\_NOT\_OK for the initial call and for all retry attempts then NvM will consider the job completed, keep the block marked as "BlockChanged" and

dThe function NvM\_SetRamBlockStatus shall not change the request result for the

dA queued background CRC calculation done by the function NvM\_SetRamBlockSta-

**[SWS\_NvM\_00711]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00408]** dThe NvM module shall provide the function NvM\_SetRamBlock

5

92 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Note: For more information on NvMSetRamBlockStatusApi, see chapter [10.2.2.](#page-171-1)

tus shall not change the request result for the received block ID.c

module before it calls the function NvM\_SetRamBlockStatus.c

Status only if it is configured via NvMSetRamBlockStatusApi.c

<span id="page-91-4"></span>**[SWS\_NvM\_00535] Definition of API function NvM\_CancelJobs**

[NvM\\_BlockIdType](#page-155-2) BlockId

descriptor. A NVRAM block descriptor contains all needed

E\_NOT\_OK: The job could not be found in the queue.

information about a single NVRAM block.

4

dThe function NvM\_CancelJobs shall cancel all jobs pending in the queue for the specified NV Block. If requested the result type for the canceled blocks is NVM\_REQ\_

**[SWS\_NvM\_00537]** dA currently processed job is not canceled, and shall continue

**[SWS\_NvM\_00225]** dThe function NvM\_CancelJobs shall set the block specific request result for the specified NVRAM block to NVM\_REQ\_CANCELED if the request

Hint: The intent is just to empty the queue during the cleanup phase in case of termi-

**[SWS\_NvM\_00984]** dThe function NvM\_CancelJobs shall set the canceled block's

93 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

nation or restart of a partition, to avoid later end of job notification.

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Return value* Std\_ReturnType E\_OK: The job was successfully removed from queue.

*Description* Service to cancel all jobs pending for a NV block.

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

*Upstream requirements:* [SRS\\_Mem\\_08560](#page-23-9)

even after the call of NvM\_CancelJobs.c

RAM block state to INVALID/UNCHANGED.c

<span id="page-92-0"></span>**[SWS\_NvM\_00536]**

CANCELED.c

is accepted.c

c

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-93-0"></span>**8.3.2 Asynchronous single block requests**

<span id="page-93-5"></span>**[SWS\_NvM\_00454] Definition of API function NvM\_ReadBlock**

<span id="page-93-6"></span>[NvM\\_BlockIdType](#page-155-2) BlockId,

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

dThe job of the function NvM\_ReadBlock shall copy the data of the NV block to the

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

dThe function NvM\_ReadBlock shall take over the given parameters, queue the read

dIf the function NvM\_ReadBlock is provided with a valid RAM block address then it is

94 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

void\* NvM\_DstPtr

*Parameters (out)* NvM\_DstPtr Pointer to the RAM data block. *Return value* Std\_ReturnType E\_OK: request has been accepted

*Description* Service to copy the data of the NV block to its corresponding RAM block.

*Upstream requirements:* [SRS\\_Mem\\_08533,](#page-22-12) [SRS\\_Mem\\_00016](#page-21-1)

*Syntax* Std\_ReturnType NvM\_ReadBlock (

)

<span id="page-93-1"></span>**8.3.2.1 NvM\_ReadBlock**

*Service Name* NvM\_ReadBlock

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Available via* NvM.h

corresponding RAM block.c

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

request in the job queue and return.c

<span id="page-93-2"></span>**[SWS\_NvM\_00010]**

<span id="page-93-3"></span>**[SWS\_NvM\_00195]**

<span id="page-93-4"></span>**[SWS\_NvM\_00196]**

M\_00270)

used.c

d

c

<span id="page-94-0"></span>**[SWS\_NvM\_00898]**

<span id="page-94-1"></span>**[SWS\_NvM\_00899]**

used.c

block.c

block.c

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

Parameter error (see Section 7.3) shall be emitted.c

dIf the function NvM\_ReadBlock is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured then the permanent RAM block is used.c

dIf the function NvM\_ReadBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit synchronization is

**[SWS\_NvM\_00278]** dThe job of the function NvM\_ReadBlock shall provide the possibility to copy NV data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_DstPtr has to be unequal to the NULL pointer. Otherwise a DET-

**[SWS\_NvM\_00198]** dThe function NvM\_ReadBlock shall set the RAM block state to

**[SWS\_NvM\_00199]** dThe job of the function NvM\_ReadBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type

**[SWS\_NvM\_00340]** dIn case of NVRAM block management type NVM\_BLOCK\_ DATASET, the job of the function NvM\_ReadBlock shall copy only that NV block to the corresponding RAM block which is selected via the data index in the administrative

**[SWS\_NvM\_00355]** dThe job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_

**[SWS\_NvM\_00651]** dThe job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_ BLOCK\_DATASET and the NV block selected by the dataset index is inconsistent.c

**[SWS\_NvM\_00354]** dThe job of the function NvM\_ReadBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block management type is NVM\_BLOCK\_DATASET and the dataset index points at a ROM

95 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

BLOCK\_DATASET and the NV block selected by the dataset index is invalidate.c

INVALID/UNCHANGED immediately when the block is successfully enqueued.c

NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV block fail.c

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

96 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by MemIf.

• NvMInitBlockCallback is not configured (no init callback) for the block.

the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID.c

• the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

result to NVM\_REQ\_INTEGRITY\_FAILED if:

available) for the block and

result to NVM\_REQ\_NOT\_OK if:

• the MemIf reports MEMIF\_JOB\_FAILED and

to RAM.c

successfully.c

RAM.c

c

TENT.c

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00654]** dThe job of the function NvM\_ReadBlock shall report NVM\_E\_

**[SWS\_NvM\_00279]** dThe job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00655]** dThe job of the function NvM\_ReadBlock shall report no error to the DEM if the block management type of the given NVRAM block is NVM\_BLOCK\_ REDUNDANT and one of the NV blocks was copied successfully from NV memory to

**[SWS\_NvM\_00316]** dThe job of the function NvM\_ReadBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection

**[SWS\_NvM\_00317]** dThe job of the function NvM\_ReadBlock shall invalidate a NVRAM block of management type redundant if both NV blocks have been invali-

**[SWS\_NvM\_00201]** dThe job of the function NvM\_ReadBlock shall request a CRC recalculation over the RAM block data after the copy process [SWS\_NvM\_00180] if the NV block is configured with CRC, i.e. if NvMCalRamBlockCrC == TRUE for the NV

**[SWS\_NvM\_00202]** dThe job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the recalculated CRC is not equal to

**[SWS\_NvM\_00658]** dNvM\_ReadBlock: If there are no default values available, the

**[SWS\_NvM\_00657]** dThe job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result

97 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• NvMInitBlockCallback is not configured (no init callback) for the block.

REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED.c

available) for the block and

cannot be cleared by NvM\_SetBlockProtection.c

NV memory to RAM.c

RAM.c

dated.c

block.c

the CRC stored in NV memory.c

RAM blocks shall remain invalid.c

c

to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_INCONSISTENT)

**[SWS\_NvM\_00203]** dThe job of the function NvM\_ReadBlock shall report NVM\_E\_

**[SWS\_NvM\_00204]** dThe job of the function NvM\_ReadBlock shall set the request

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00712]** dThe NvM module's environment shall have initialized the NvM

BlockId The block identifier uniquely identifies one NVRAM block

NvM\_SrcPtr Pointer to the RAM data block.

5

98 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

descriptor. A NVRAM block descriptor contains all needed

• NvMInitBlockCallback is not configured (no init callback) for the block.

INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs.c

and if the default values are available.c

result to NVM\_REQ\_INTEGRITY\_FAILED if:

module before it calls the function NvM\_ReadBlock.c

<span id="page-97-1"></span>**[SWS\_NvM\_00455] Definition of API function NvM\_WriteBlock**

<span id="page-97-2"></span>[NvM\\_BlockIdType](#page-155-2) BlockId, const void\* NvM\_SrcPtr

*Return value* Std\_ReturnType E\_OK: request has been accepted

• a CRC mismatch occurs and

available) for the block and

<span id="page-97-0"></span>**8.3.2.2 NvM\_WriteBlock**

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

)

*Syntax* Std\_ReturnType NvM\_WriteBlock (

*Service Name* NvM\_WriteBlock

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

c

d

4

dThe job of the function NvM\_WriteBlock shall copy the data of the RAM block to its

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

dThe function NvM\_WriteBlock shall take over the given parameters, queue the write

**[SWS\_NvM\_00209]** dThe function NvM\_WriteBlock shall check the NVRAM block protection when the request is enqueued but not again before the request is executed.c

**[SWS\_NvM\_00300]** dThe function NvM\_WriteBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block configured to have immediate priority. The immediate job shall be the next active job to be pro-

dIf the function NvM\_WriteBlock is provided with a valid RAM block address then it is

dIf the function NvM\_WriteBlock is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured then the permanent RAM block is used.c

99 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Description* Service to copy the data of the RAM block to its corresponding NV block.

*Available via* NvM.h

corresponding NV block.c

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

*Upstream requirements:* [SRS\\_Mem\\_08541](#page-22-3)

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

request in the job queue and return.c

<span id="page-98-1"></span>**[SWS\_NvM\_00410]**

<span id="page-98-3"></span>**[SWS\_NvM\_00208]**

M\_00270)

cessed.c

used.c

<span id="page-98-0"></span>**[SWS\_NvM\_00210]**

<span id="page-98-2"></span>**[SWS\_NvM\_00900]**

c

<span id="page-99-0"></span>**[SWS\_NvM\_00901]**

<span id="page-99-1"></span>**[SWS\_NvM\_00852]**

NVM\_BLOCK\_DATASET.c

successfully processed.

used.c

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

DET-Parameter error (see Section 7.3) shall be emittedc

configured with CRC [SWS\_NvM\_00180].c

*Upstream requirements:* [SRS\\_Mem\\_00136](#page-22-9)

set the RAM block state to VALID/CHANGED.c

tion to be valid when the request is passed to the NvM module.

dIf the function NvM\_WriteBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit synchronization is

**[SWS\_NvM\_00280]** dThe job of the function NvM\_WriteBlock shall provide the possibility to copy a temporary RAM block to a NV block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_SrcPtr has to be unequal to a NULL pointer. Otherwise a

**[SWS\_NvM\_00212]** dThe job of the function NvM\_WriteBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block is

dThe job of the function NvM\_WriteBlock shall skip writing and consider the job as successfully finished if the NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not

**[SWS\_NvM\_00338]** dThe job of the function NvM\_WriteBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM block is

**[SWS\_NvM\_00303]** dIf the block is successfully enqueued and if the RAM block state is VALID/UNCHANGED or INVALID/UNCHANGED, the function NvM\_WriteBlock shall

Note: If the block has an explicit synchronization callback (NvM\_WriteRamBlockTo Nvm) configured the validation will be done just after NvM\_WriteRamBlockToNvm is

Note/Hint: The job of the function NvM\_WriteBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit synchroniza-

100 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

be applied to blocks for which a loss of redundancy has been detected.c

<span id="page-100-0"></span>**[SWS\_NvM\_00213]**

NVM\_REQ\_NOT\_OK.c

responding NV block.c

fully.c

NV block.c

*Upstream requirements:* [SRS\\_Mem\\_08554](#page-23-5)

NVM\_E\_REQ\_FAILED to the DEM.c

dThe job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock shall set the request result to

**[SWS\_NvM\_00659]** dThe job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock shall report

**[SWS\_NvM\_00216]** dThe configuration parameter NVM\_MAX\_NUM\_OF\_WRITE\_ RETRIES shall prescribe the maximum number of write retries for the job of the function NvM\_WriteBlock when RAM block data cannot be written successfully to the cor-

Note: For more information on NvMMaxNumOfWriteRetries, see chapter [10.2.2.](#page-171-1)

ment type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.c

**[SWS\_NvM\_00760]** dThe job of the function NvM\_WriteBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block manage-

**[SWS\_NvM\_00761]** dIf the processed NVRAM block is of type NVM\_BLOCK\_REDUN-DANT the job of the function NvM\_WriteBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue to copy the other NV block.c

**[SWS\_NvM\_00284]** dThe job of the function NvM\_WriteBlock shall set NVM\_REQ\_ OK as request result if the passed BlockId references a NVRAM block of type NVM\_ BLOCK\_REDUNDANT and at least one of the NV blocks has been written success-

**[SWS\_NvM\_00328]** dThe job of the function NvM\_WriteBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written successfully to the

**[SWS\_NvM\_00713]** dThe NvM module's environment shall have initialized the NvM

101 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

module before it calls the function NvM\_WriteBlock.c

Hint: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

**[SWS\_NvM\_00547]** dThe job of the function NvM\_WriteBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration ID

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM and all

ROM defaultd would be used. A macro scan be used to indicate this usage.

<span id="page-101-2"></span>**[SWS\_NvM\_00456] Definition of API function NvM\_RestoreBlockDefaults**

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

dThe job of the function NvM\_RestoreBlockDefaults shall restore the default data to its

102 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

function NvM\_WriteBlock may call NvM\_InvalidateNvBlock in advance.

(block 1).c

d

c

<span id="page-101-0"></span>**8.3.2.3 NvM\_RestoreBlockDefaults**

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

*Service Name* NvM\_RestoreBlockDefaults

)

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Available via* NvM.h

corresponding RAM block.c

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

<span id="page-101-1"></span>**[SWS\_NvM\_00012]**

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType NvM\_RestoreBlockDefaults (

*Parameters (out)* NvM\_DestPtr Pointer to the RAM data block. *Return value* Std\_ReturnType E\_OK: request has been accepted

*Description* Service to restore the default data to its corresponding RAM block.

<span id="page-101-3"></span>[NvM\\_BlockIdType](#page-155-2) BlockId, void\* NvM\_DestPtr

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00224]** dThe function NvM\_RestoreBlockDefaults shall take over the

dThe job of the function NvM\_RestoreBlockDefaults shall load the default data from a

dThe NvM module's environment shall call the function NvM\_RestoreBlockDefaults to obtain the default data if no ROM block is configured for a NVRAM block and an appli-

**[SWS\_NvM\_00353]** dThe function NvM\_RestoreBlockDefaults shall return with E\_ NOT\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_ DATASET, at least one ROM block is configured and the data index points at a NV

dIf the function NvM\_RestoreBlockDefaults is provided with a valid RAM block address

dIf the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured then the permanent RAM

dIf the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit syn-

103 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

cation callback routine is configured via the parameter NvMInitBlockCallback.c

given parameters, queue the request in the job queue and return.c

M\_00270)

<span id="page-102-1"></span>**[SWS\_NvM\_00267]**

<span id="page-102-0"></span>**[SWS\_NvM\_00266]**

<span id="page-102-2"></span>**[SWS\_NvM\_00435]**

<span id="page-102-3"></span>**[SWS\_NvM\_00902]**

<span id="page-102-4"></span>**[SWS\_NvM\_00903]**

chronization is used.c

then it is used.c

block is used.c

block.c

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

ROM block if a ROM block is configured.c

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

**[SWS\_NvM\_00436]** dThe NvM module's environment shall pass a pointer unequal to NULL via the parameter NvM\_DstPtr to the function NvM\_RestoreBlockDefaults in order to copy ROM data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. Otherwise a

**[SWS\_NvM\_00227]** dThe function NvM\_RestoreBlockDefaults shall set the RAM block state to INVALID/UNCHANGED immediately when the block is successfully en-

**[SWS\_NvM\_00228]** dThe job of the function NvM\_RestoreBlockDefaults shall validate and assume a RAM block to be changed if the requested RAM block is permanent or after explicit synchronization callback (NvMReadRamBlockFromNvCallback) that is called returns E\_OK and the copy process of the default data to RAM was successful

**[SWS\_NvM\_00229]** dThe job of the function NvM\_RestoreBlockDefaults shall request a recalculation of CRC from a RAM block after the copy process/validation if a CRC is

**[SWS\_NvM\_00714]** dThe NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has to

**[SWS\_NvM\_00883]** dIf the block has no ROM default data and no NvMInitBlockCallback configured for it then the function NvM\_RestoreBlockDefaults shall leave the block

**[SWS\_NvM\_00885]** dIf the block has no default data, it has no InitBlockCallbackFunction configured and the development error detection is enabled then the NvM\_Restore BlockDefaults API shall report the error NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS error

104 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

module before it calls the function NvM\_RestoreBlockDefaults.c

status unchanged and return E\_NOT\_OK as result.c

ensure that a valid dataset index is selected (pointing to ROM data).

DET-Parameter error (see Section 7.3) shall be emittedc

queued.c

configured for this RAM block.c

to the Det module.c

.c

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-104-0"></span>**8.3.2.4 NvM\_EraseNvBlock**

d

c

*Upstream requirements:* [SRS\\_Mem\\_08544](#page-23-10)

)

*Description* Service to erase a NV block.

*Upstream requirements:* [SRS\\_Mem\\_08544](#page-23-10)

rameters, queue the request and return.c

erase in case of disabled write protection.c

tent of the RAM block unmodified.c

*Syntax* Std\_ReturnType NvM\_EraseNvBlock (

*Service Name* NvM\_EraseNvBlock

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

<span id="page-104-1"></span>**[SWS\_NvM\_00415]**

M\_00270)

(TRUE).c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-104-2"></span>**[SWS\_NvM\_00457] Definition of API function NvM\_EraseNvBlock**

<span id="page-104-3"></span>[NvM\\_BlockIdType](#page-155-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

dThe job of the function NvM\_EraseNvBlock shall erase a NV block.c

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00231]** dThe function NvM\_EraseNvBlock shall take over the given pa-

**[SWS\_NvM\_00418]** dThe function NvM\_EraseNvBlock shall queue the request to

**[SWS\_NvM\_00416]** dThe job of the function NvM\_EraseNvBlock shall leave the con-

**[SWS\_NvM\_00959]** dThe job of the function NvM\_EraseNvBlock shall leave the write protection unchanged for the blocks configured with NVM\_WRITE\_BLOCK\_ONCE

105 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

**[SWS\_NvM\_00661]** dThe function NvM\_EraseNvBlock shall return with E\_NOT\_OK if

**[SWS\_NvM\_00662]** dNvM\_EraseNvBlock: The NvM module shall not re-check the

**[SWS\_NvM\_00269]** dIf the referenced NVRAM block is of type NVM\_BLOCK\_RE-DUNDANT, the function NvM\_EraseNvBlock shall only succeed when both NV blocks

**[SWS\_NvM\_00271]** dThe job of the function NvM\_EraseNvBlock shall set the request

**[SWS\_NvM\_00663]** dThe job of the function NvM\_EraseNvBlock shall report NVM\_

**[SWS\_NvM\_00357]** dThe function NvM\_EraseNvBlock shall return with E\_NOT\_OK, when development error detection is enabled and the referenced NVRAM block is con-

**[SWS\_NvM\_00715]** dThe NvM module's environment shall have initialized the NvM

<span id="page-105-1"></span>**[SWS\_NvM\_00459] Definition of API function NvM\_InvalidateNvBlock**

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

5

106 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

a ROM block of a dataset NVRAM block is referenced.c

have been erased.c

figured with standard priority.c

<span id="page-105-0"></span>**8.3.2.5 NvM\_InvalidateNvBlock**

d

*Upstream requirements:* [SRS\\_Mem\\_08011](#page-22-13)

*Service Name* NvM\_InvalidateNvBlock

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

write protection before fetching the job from the job queue.c

result to NVM\_REQ\_NOT\_OK if the processing of the service fails.c

E\_REQ\_FAILED to the DEM if the processing of the service fails.c

module before it calls the function NvM\_EraseNvBlock.c

*Syntax* Std\_ReturnType NvM\_InvalidateNvBlock (

<span id="page-105-2"></span>[NvM\\_BlockIdType](#page-155-2) BlockId

4

dThe job of the function NvM\_InvalidateNvBlock shall invalidate a NV block.c

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00422]** dThe job of the function NvM\_InvalidateNvBlock shall leave the

**[SWS\_NvM\_00960]** dThe job of the function NvM\_InvalidateNvBlock shall leave the write protection unchanged for the blocks configured with NVM\_WRITE\_BLOCK\_

**[SWS\_NvM\_00424]** dThe function NvM\_InvalidateNvBlock shall queue the request if

**[SWS\_NvM\_00239]** dThe function NvM\_InvalidateNvBlock shall take over the given

**[SWS\_NvM\_00664]** dThe function NvM\_InvalidateNvBlock shall return with E\_NOT\_ OK if a ROM block of a dataset NVRAM block is referenced by the BlockId parameter.c

**[SWS\_NvM\_00665]** dThe NvM module shall not recheck write protection before fetch-

**[SWS\_NvM\_00274]** dIf the referenced NVRAM block is of type NVM\_BLOCK\_RE-DUNDANT, the function NvM\_InvalidateNvBlock shall only set the request result NvM\_ RequestResultType to NVM\_REQ\_OK when both NV blocks have been invalidated.c

**[SWS\_NvM\_00275]** dThe function NvM\_InvalidateNvBlock shall set the request result

107 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the write protection of the corresponding NV block is disabled.c

to NVM\_REQ\_NOT\_OK if the processing of this service fails.c

parameters, queue the request and return.c

ing the job from the job queue.c

E\_NOT\_OK: request has not been accepted

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Description* Service to invalidate a NV block.

*Upstream requirements:* [SRS\\_Mem\\_08011](#page-22-13)

*Available via* NvM.h

<span id="page-106-0"></span>**[SWS\_NvM\_00421]**

RAM block unmodified.c

ONCE (TRUE).c

M\_00270)

c

**[SWS\_NvM\_00666]** dThe function NvM\_InvalidateNvBlock shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00717]** dThe NvM module's environment shall have initialized the NvM

FAILED to the DEM if the processing of this service fails.c

*Upstream requirements:* [SRS\\_Mem\\_08533,](#page-22-12) [SRS\\_Mem\\_00016](#page-21-1)

*Syntax* Std\_ReturnType NvM\_ReadPRAMBlock (

<span id="page-107-0"></span>**8.3.2.6 NvM\_ReadPRAMBlock**

*Service Name* NvM\_ReadPRAMBlock

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

the permanent RAM block.c

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

*Upstream requirements:* [SRS\\_Mem\\_00016](#page-21-1)

read request in the job queue and return.c

<span id="page-107-2"></span>**[SWS\_NvM\_00765]**

<span id="page-107-3"></span>**[SWS\_NvM\_00766]**

M\_00270)

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

d

c

module before it calls the function function NvM\_InvalidateNvBlock.c

<span id="page-107-1"></span>**[SWS\_NvM\_00764] Definition of API function NvM\_ReadPRAMBlock**

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Description* Service to copy the data of the NV block to its corresponding permanent RAM block.

dThe job of the function NvM\_ReadPRAMBlock shall copy the data of the NV block to

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

dThe function NvM\_ReadPRAMBlock shall take over the given parameters, queue the

108 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-107-4"></span>[NvM\\_BlockIdType](#page-155-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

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

109 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

PRAMBlock shall set the RAM block state to INVALID/UNCHANGED.c

tive block.c

tent.c

block.c

NV block to RAM.c

successfully.c

ory to RAM.c

INVALID.c

**[SWS\_NvM\_00777]** dThe job of the function NvM\_ReadPRAMBlock shall report no

**[SWS\_NvM\_00778]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_INTEGRITY\_FAILED if the MemIf reports MEMIF\_BLOCK\_

**[SWS\_NvM\_00779]** dThe job of the function NvM\_ReadPRAMBlock shall report NVM\_E\_INTEGRITY\_FAILED to the DEM if the MemIf reports MEMIF\_BLOCK\_IN-

**[SWS\_NvM\_00780]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_NOT\_OK if the MemIf reports MEMIF\_JOB\_FAILED.c

**[SWS\_NvM\_00781]** dThe job of the function NvM\_ReadPRAMBlock shall report

**[SWS\_NvM\_00782]** dThe job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00783]** dThe job of the function NvM\_ReadPRAMBlock shall report no error to the DEM if the block management type of the given NVRAM block is NVM\_ BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from NV

**[SWS\_NvM\_00784]** dThe job of the function NvM\_ReadPRAMBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection

**[SWS\_NvM\_00785]** dThe job of the function NvM\_ReadPRAMBlock shall invalidate a NVRAM block of management type redundant if both NV blocks have been invali-

**[SWS\_NvM\_00786]** dThe job of the function NvM\_ReadPRAMBlock shall request a CRC recalculation over the RAM block data after the copy process [SWS\_NvM\_00180] if the NV block is configured with CRC, i.e. if NvMCalRamBlockCrC == TRUE for the

110 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

NVM\_E\_REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED.c

error to the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID.c

INCONSISTENT.c

CONSISTENT.c

NV memory to RAM.c

memory to RAM.c

dated.c

NV block.c

cannot be cleared by NvM\_SetBlockProtection.c

**[SWS\_NvM\_00787]** dThe job of the function NvM\_ ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the re-

**[SWS\_NvM\_00788]** dNvM\_ReadPRAMBlock: If there are no default values available,

**[SWS\_NvM\_00789]** dThe job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the read

**[SWS\_NvM\_00790]** dThe job of the function NvM\_ReadPRAMBlock shall report

**[SWS\_NvM\_00791]** dThe job of the function NvM\_ReadPRAMBlock shall set the re-

**[SWS\_NvM\_00792]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00882]** dThe job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_IN-

5

111 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs.c

module before it calls the function NvM\_ReadPRAMBlock.c

CONSISTENT) and if the default values are available.c

*Syntax* Std\_ReturnType NvM\_WritePRAMBlock (

<span id="page-110-0"></span>**8.3.2.7 NvM\_WritePRAMBlock**

d

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

*Service Name* NvM\_WritePRAMBlock

*Service ID [hex]* 0x17

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

quest result NVM\_REQ\_INTEGRITY\_FAILED if a CRC mismatch occurs.c

<span id="page-110-1"></span>**[SWS\_NvM\_00793] Definition of API function NvM\_WritePRAMBlock**

<span id="page-110-2"></span>[NvM\\_BlockIdType](#page-155-2) BlockId

calculated CRC is not equal to the CRC stored in NV memory.c

the RAM blocks shall remain invalid.c

request passed to the underlying layer fails.c

descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

4

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

*Description* Service to copy the data of the permanent RAM block to its corresponding NV block.

dThe job of the function NvM\_WritePRAMBlock shall copy the data of the permanent

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

dThe function NvM\_WritePRAMBlock shall take over the given parameters, queue the

**[SWS\_NvM\_00799]** dThe function NvM\_WritePRAMBlock shall check the NVRAM block protection when the request is enqueued but not again before the request is

**[SWS\_NvM\_00800]** dThe function NvM\_WritePRAMBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block configured to have immediate priority. The immediate job shall be the next active job

**[SWS\_NvM\_00801]** dThe job of the function NvM\_WritePRAMBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block

dThe job of the function NvM\_WritePRAMBlock shall skip writing and consider the job as successfully finished if the NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal

112 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

*Upstream requirements:* [SRS\\_Mem\\_00017](#page-21-2)

RAM block to its corresponding NV block.c

*Upstream requirements:* [SRS\\_Mem\\_08541](#page-22-3)

write request in the job queue and return.c

is configured with CRC [SWS\_NvM\_00180].c

*Upstream requirements:* [SRS\\_Mem\\_00136](#page-22-9)

<span id="page-111-0"></span>**[SWS\_NvM\_00794]**

<span id="page-111-2"></span>**[SWS\_NvM\_00798]**

M\_00270)

executed.c

to be processed.c

<span id="page-111-1"></span>**[SWS\_NvM\_00853]**

c

to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a loss of redundancy has been detected.c

**[SWS\_NvM\_00802]** dThe job of the function NvM\_WritePRAMBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM block

**[SWS\_NvM\_00803]** dIf the block is successfully enqueued and if the RAM block state is VALID/UNCHANGED or INVALID/UNCHANGED, the function NvM\_WritePRAM

Note: If the block has an explicit synchronization callback (NvM\_WriteRamBlockTo Nvm) configured the validation will be done just after NvM\_WriteRamBlockToNvm is

Note/Hint: The job of the function NvM\_WritePRAMBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit syn-

dThe job of the function NvM\_WritePRAMBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_WritePRAMBlock shall set the

**[SWS\_NvM\_00805]** dThe job of the function NvM\_WritePRAMBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_Write

**[SWS\_NvM\_00806]** dThe configuration parameter NVM\_MAX\_NUM\_OF\_WRITE\_ RETRIES shall prescribe the maximum number of write retries for the job of the function NvM\_WritePRAMBlock when RAM block data cannot be written successfully to

Note: For more information on NvMMaxNumOfWriteRetries, see chapter [10.2.2.](#page-171-1)

113 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

chronization to be valid when the request is passed to the NvM module.

PRAMBlock shall report NVM\_E\_REQ\_FAILED to the DEM.c

Block shall set the RAM block state to VALID/CHANGED.c

is NVM\_BLOCK\_DATASET.c

successfully processed.

<span id="page-112-0"></span>**[SWS\_NvM\_00804]**

*Upstream requirements:* [SRS\\_Mem\\_08554](#page-23-5)

request result to NVM\_REQ\_NOT\_OK.c

the corresponding NV block.c

**[SWS\_NvM\_00807]** dThe job of the function NvM\_WritePRAMBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.c

**[SWS\_NvM\_00808]** dIf the processed NVRAM block is of type NVM\_BLOCK\_REDUN-DANT the job of the function NvM\_WritePRAMBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_Read Block, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue to copy the other NV

**[SWS\_NvM\_00809]** dThe job of the function NvM\_WritePRAMBlock shall set NVM\_ REQ\_OK as request result if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks have been written suc-

**[SWS\_NvM\_00810]** dThe job of the function NvM\_WritePRAMBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written successfully to the

**[SWS\_NvM\_00811]** dThe NvM module's environment shall have initialized the NvM

Hint: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

**[SWS\_NvM\_00812]** dThe job of the function NvM\_WritePRAMBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM and all

114 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

function NvM\_WritePRAMBlock may call NvM\_InvalidateNvBlock in advance.

ROM defaultd would be used. A macro scan be used to indicate this usage.

module before it calls the function NvM\_WritePRAMBlock.c

block.c

cessfully.c

NV block.c

ID (block 1).c

<span id="page-114-4"></span>descriptor. A NVRAM block descriptor contains all needed

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

<span id="page-114-0"></span>**8.3.2.8 NvM\_RestorePRAMBlockDefaults**

*Service Name* NvM\_RestorePRAMBlockDefaults

)

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None

*Available via* NvM.h

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

from a ROM block if a ROM block is configured.c

data to its corresponding permanent RAM block.c

<span id="page-114-2"></span>**[SWS\_NvM\_00814]**

<span id="page-114-3"></span>**[SWS\_NvM\_00816]**

M\_00270)

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType NvM\_RestorePRAMBlockDefaults ( [NvM\\_BlockIdType](#page-155-2) BlockId

*Return value* Std\_ReturnType E\_OK: request has been accepted

*Description* Service to restore the default data to its corresponding permanent RAM block.

dThe job of the function NvM\_RestorePRAMBlockDefaults shall restore the default

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See SWS\_Nv

**[SWS\_NvM\_00815]** dThe function NvM\_RestorePRAMBlockDefaults shall take over

dThe job of the function NvM\_RestorePRAMBlockDefaults shall load the default data

115 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the given parameters, queue the request in the job queue and return.c

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

d

c

<span id="page-114-1"></span>**[SWS\_NvM\_00813] Definition of API function NvM\_RestorePRAMBlockDefaults**

*Parameters (in)* BlockId The block identifier uniquely identifies one NVRAM block

<span id="page-115-0"></span>**[SWS\_NvM\_00817]**

block.c

fully enqueued.c

cessful .c

*Upstream requirements:* [SRS\\_Mem\\_00018](#page-21-3)

CRC is configured for this RAM block.c

FAULTS error to the Det module.c

dThe NvM module's environment shall call the function NvM\_RestorePRAMBlockDefaults to obtain the default data if no ROM block is configured for a NVRAM block and an application callback routine is configured via the parameter NvMInitBlockCallback.c

**[SWS\_NvM\_00818]** dThe function NvM\_RestorePRAMBlockDefaults shall return with E\_NOT\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_ DATASET, at least one ROM block is configured and the data index points at a NV

**[SWS\_NvM\_00819]** dThe function NvM\_RestorePRAMBlockDefaults shall set the RAM block state to INVALID/UNCHANGED immediately when the block is success-

**[SWS\_NvM\_00820]** dThe job of the function NvM\_RestorePRAMBlockDefaults shall validate and assume a RAM block to be changed if the requested RAM block is permanent or after explicit synchronization callback (NvMReadRamBlockFromNvCallback) that is called returns E\_OK and the copy process of the default data to RAM was suc-

**[SWS\_NvM\_00821]** dThe job of the function NvM\_RestorePRAMBlockDefaults shall request a recalculation of CRC from a RAM block after the copy process/validation if a

**[SWS\_NvM\_00822]** dThe NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has to

**[SWS\_NvM\_00884]** dIf the block has no ROM default data and no NvMInitBlockCallback configured for it then the function NvM\_RestorePRAMBlockDefaults shall leave

**[SWS\_NvM\_00886]** dIf the block has no default data, it has no InitBlockCallbackFunction configured and the development error detection is enabled then the NvM\_RestorePRAMBlockDefaults API shall report the error NVM\_E\_BLOCK\_WITHOUT\_DE-

116 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

module before it calls the function NvM\_RestorePRAMBlockDefaults.c

ensure that a valid dataset index is selected (pointing to ROM data).

the block status unchanged and return E\_NOT\_OK as result.c

<span id="page-116-0"></span>**8.3.3 Asynchronous multi block requests**

*Upstream requirements:* [SRS\\_Mem\\_08533](#page-22-12)

*Syntax* void NvM\_ReadAll (

void )

*Description* Initiates a multi block read request.

*Service Name* NvM\_ReadAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

figured accordingly.

<span id="page-116-2"></span>**[SWS\_NvM\_00460] Definition of API function NvM\_ReadAll**

Note: The two functionalities can be implemented in one loop.c

block specific request result for NVRAM blocks in advance.c

ReadAll until all single block job queues are empty.c

request result to NVM\_REQ\_PENDING in advance.c

**[SWS\_NvM\_00356]** dThe multi block service NvM\_ReadAll shall provide two distinct

• Initialize the management data for all NVRAM blocks (see SWS\_NvM\_00304 ff)

• Copy data to the permanent RAM blocks or call explicit synchronization callback(NvM\_ReadRamBlockFromNvm) for those NVRAM blocks which are con-

**[SWS\_NvM\_00243]** dThe function NvM\_ReadAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

**[SWS\_NvM\_00304]** dThe job of the function NvM\_ReadAll shall set each proceeding

**[SWS\_NvM\_00667]** dThe job of the function NvM\_ReadAll shall set the multi block

117 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-116-1"></span>**8.3.3.1 NvM\_ReadAll**

d

c

functionalities.

<span id="page-117-0"></span>**[SWS\_NvM\_00895]**

failed.

NvM\_ReadAll.c

M\_ReadAll.c

should be successful.

configuration ID.c

specific request result to NVM\_REQ\_OK.c

still valid RAM data with outdated NV data.

Note:

*Upstream requirements:* [SRS\\_Mem\\_00020](#page-21-11)

REQ\_OK if no NVRAM block processing fails.c

(NV configuration ID), beginning with the lowest Block Id.c

dThe job of the function NvM\_ReadAll shall set the multi block request result to NVM\_

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

**[SWS\_NvM\_00244]** dThe job of the function NvM\_ReadAll shall iterate over all user NVRAM blocks, i.e. except for reserved Block Ids 0 (multi block request result) and 1

**[SWS\_NvM\_00245]** dBlocks of management type NVM\_BLOCK\_DATASET shall not be loaded automatically upon start-up. Thus the selection of blocks, which belong to block management type NVM\_BLOCK\_DATASET, shall not be possible for the service

**[SWS\_NvM\_00362]** dThe NvM module shall initiate the recalculation of the RAM CRC for every NVRAM block with a valid permanent RAM block or explicit synchronization callback configured and NvmCalcRamBlockCrc == TRUE during the processing of Nv

If a block processed by the job of the function NvM\_ReadAll has explicit synchronization configured for it then the block owner should provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization 'write' callback

**[SWS\_NvM\_00364]** dThe job of the function NvM\_ReadAll shall treat the data for every recalculated RAM CRC which matches the stored RAM CRC as valid and set the block

Note: This mechanism enables the NVRAM Manager to avoid overwriting of maybe

**[SWS\_NvM\_00246]** dThe job of the function NvM\_ReadAll shall validate the configuration ID by comparing the stored NVRAM configuration ID vs. the compiled NVRAM

**[SWS\_NvM\_00669]** dNvM\_ReadAll: The NVRAM block with the block ID 1 (redundant type with CRC) shall be reserved to contain the stored NVRAM configuration ID.c

118 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**[SWS\_NvM\_00247]** dThe job of the function NvM\_ReadAll shall process the normal runtime preparation for all configured NVRAM blocks in case of configuration ID

**[SWS\_NvM\_00670]** dThe job of the function NvM\_ReadAll shall set the error/status information field of the corresponding NVRAM block's administrative block to NVM\_

**[SWS\_NvM\_00305]** dThe job of the function NvM\_ReadAll shall report the extended production error NVM\_E\_REQ\_FAILED to the DEM if the configuration ID cannot be

**[SWS\_NvM\_00671]** dThe job of the function NvM\_ReadAll shall set the error status field of the reserved NVRAM block to NVM\_REQ\_INTEGRITY\_FAILED if the configuration ID cannot be read because of an error detected by one of the subsequent SW layers. The NvM module shall behave in the same way as if a configuration ID mis-

**[SWS\_NvM\_00307]** dThe job of the function NvM\_ReadAll shall set the error/status information field of the reserved NVRAM block with ID 1 to NVM\_REQ\_NOT\_OK in the

**[SWS\_NvM\_00306]** dIn case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the function Nv M\_ReadAll shall not report an extended production error or a production error to the

**[SWS\_NvM\_00672]** dIn case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the function Nv M\_ReadAll shall set the error/status information field in this NVRAM block's adminis-

**[SWS\_NvM\_00673]** dNvM\_ReadAll: In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, NVM module shall update the configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID. The NvM module shall

**[SWS\_NvM\_00248]** dThe job of the function NvM\_ReadAll shall ignore a configuration

119 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

ID mismatch and behave normal if NvMDynamicConfiguration == FALSE.c

Note: For more information on NvMDynamicConfiguration, see chapter [10.2.2.](#page-171-1)

read because of an error detected by one of the subsequent SW layers.c

match.c

match was detected.c

DEM.c

case of configuration ID mismatch.c

trative block to NVM\_REQ\_NV\_INVALIDATED.c

behave the same way as if the configuration ID matched.c

REQ\_OK in case of configuration ID match.c

**[SWS\_NvM\_00249]** dThe job of the function NvM\_ReadAll shall process an extended runtime preparation for all blocks which are configured with NvMResistantToChanged Sw == FALSE and NvMDynamicConfiguration == TRUE and configuration ID mismatch

**[SWS\_NvM\_00674]** dThe job of the function NvM\_ReadAll shall process the normal runtime preparation of all NVRAM blocks when they are configured with NvMResistant ToChangedSw == TRUE and NvMDynamicConfiguration == TRUE and if a configura-

**[SWS\_NvM\_00314]** dThe job of the function NvM\_ReadAll shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection cannot be

**[SWS\_NvM\_00315]** dThe job of the function NvM\_ReadAll shall only invalidate a NVRAM block of management type NVM\_BLOCK\_REDUNDANT if both NV blocks

**[SWS\_NvM\_00718]** dThe NvM module's environment shall use the multi block request NvM\_ReadAll to load and validate the content of configured permanent RAM or to do the explicit synchronization for configured blocks during start-up [SWS\_NvM\_00091].c

**[SWS\_NvM\_00118]** dThe job of the function NvM\_ReadAll shall process only the permanent RAM blocks or call explicit synchronization callback (NvM\_ReadRamBlock FromNvm) for blocks which are configured with NvmSelectBlockForReadall == TRUE.c

**[SWS\_NvM\_00287]** dThe job of the function NvM\_ReadAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_ReadAll (NvMSelectBlockForReadAll is checked) and

**[SWS\_NvM\_00308]** dThe job of the function NvM\_ReadAll shall restore the default data to the corresponding RAM blocks either if configured by the parameter NvMRom BlockDataAddress or by the parameter NvMInitBlockCallback, and set the error/status field in the administrative block to NVM\_REQ\_RESTORED\_DEFAULTS when process-

**[SWS\_NvM\_00309]** dWhen executing the extended runtime preparation, the job of the function NvM\_ReadAll shall treat the affected NVRAM blocks as invalid or blank in order to allow rewriting of blocks configured with NVM\_BLOCK\_WRITE\_ONCE ==

120 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

which has not been read during processing of the NvM\_ReadAll job.c

occurs.c

tion ID mismatch occurs.c

have been invalidated.c

cleared by NvM\_SetBlockProtection.c

ing the extended runtime preparation.c

TRUE.c

**[SWS\_NvM\_00310]** dThe job of the function NvM\_ReadAll shall update the configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID, mark the NVRAM block to be written during Nv M\_WriteAll and request a CRC recalculation if a configuration ID mismatch occurs and

**[SWS\_NvM\_00311]** dThe NvM module shall allow applications to send any request for the reserved NVRAM Block ID 1 if (and only if) NvMDynamicConfiguration is set to

**[SWS\_NvM\_00312]** dThe NvM module shall not send a request for invalidation of the reserved configuration ID NVRAM block to the underlying layer, unless requested so by the application. This shall ensure that the NvM module's environment can rely on this block to be only invalidated at the first start-up of the ECU or if desired by the

**[SWS\_NvM\_00313]** dIn case of a Configuration ID match, the job of the function Nv M\_ReadAll shall not automatically write to the Configuration ID block stored in the

**[SWS\_NvM\_00288]** dThe job of the function NvM\_ReadAll shall initiate a read attempt on the second NV block for each NVRAM block of type NVM\_BLOCK\_REDUNDANT [SWS\_NvM\_00118], where the read attempt of the first block fails (see also SWS\_Nv

**[SWS\_NvM\_00290]** dThe job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the job has successfully copied the corresponding

**[SWS\_NvM\_00342]** dThe job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports MEMIF\_BLOCK\_

**[SWS\_NvM\_00676]** dThe job of the function NvM\_ReadAll shall report no error to the

**[SWS\_NvM\_00360]** dThe job of the function NvM\_ReadAll shall set the block specific

• - NvMRomBlockDataAddress is not configured (no ROM block with default data

121 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

if the NVRAM block is configured with NvMDynamicConfiguration == TRUE.c

TRUE, including NvM\_WriteBlock and NvM\_WritePRAMBlock.c

application.c

M\_00531).c

INVALID.c

reserved NVRAM block 1.c

NV block from NV memory to RAM.c

DEM if the MemIf reports MEMIF\_BLOCK\_INVALID.c

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

is available) for the block and

• - the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

• - NvMInitBlockCallback is not configured (no init callback) for the block.

**[SWS\_NvM\_00677]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_ INTEGRITY\_FAILED to the DEM if the MemIf reports MEMIF\_BLOCK\_INCONSIS-

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that

**[SWS\_NvM\_00361]** dThe job of the function NvM\_ReadAll shall set the block specific

• - NvMRomBlockDataAddress is not configured (no ROM block with default data

**[SWS\_NvM\_00678]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_REQ\_

**[SWS\_NvM\_00291]** dThe job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the corresponding block management type is NVM\_ BLOCK\_REDUNDANT and the function has successfully copied one of the NV blocks

**[SWS\_NvM\_00292]** dThe job of the function NvM\_ReadAll shall request a CRC recalculation over the RAM block data after the copy process SWS\_NvM\_00180 if the NV block is configured with CRC, , i.e. if NvMCalRamBlockCrC == TRUE for the NV

**[SWS\_NvM\_00293]** dThe job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set

• - if the recalculated CRC is not equal to the CRC stored in NV memory and if the

122 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

the corresponding request result to NVM\_REQ\_RESTORED\_DEFAULTS):

were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by MemIf.

• - NvMInitBlockCallback is not configured (no init callback) for the block.

request result to NVM\_REQ\_NOT\_OK if:

is available) for the block and

from NV memory to RAM.c

• default values are available, or

• - the MemIf reports MEMIF\_JOB\_FAILED and

FAILED to the DEM, if the MemIf reports MEMIF\_JOB\_FAILED.c

c

c

block.c

TENT.c

• - if the blocks are marked as invalid (MemIf reports MEMIF\_BLOCK\_INVALID)

**[SWS\_NvM\_00679]** dThe job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_

**[SWS\_NvM\_00680]** dNvM\_ReadAll: If the read request passed to the underlying layer fails and there are no default values available, the job shall leave the RAM blocks

**[SWS\_NvM\_00294]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_IN-

**[SWS\_NvM\_00295]** dThe job of the function NvM\_ReadAll shall set a block specific

• - NvMRomBlockDataAddress is not configured (no ROM block with default data

**[SWS\_NvM\_00302]** dThe job of the function NvM\_ReadAll shall report NVM\_E\_REQ\_ FAILED to the DEM if the referenced NVRAM Block is not configured with CRC and

**[SWS\_NvM\_00301]** dThe job of the function NvM\_ReadAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing (or individual job)

<span id="page-122-0"></span>**[SWS\_NvM\_00281]** dIf configured by NvMSingleBlockCallback, the job of the function NvM\_ReadAll shall call the single block callback after having completely processed

123 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• - NvMInitBlockCallback is not configured (no init callback) for the block.

and the default values are available.

INCONSISTENT) and if the default values are available.c

TEGRITY\_FAILED to the DEM if a CRC mismatch occurs.c

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

• - a CRC mismatch occurs and

is available) for the block and

the corresponding job process has failed.c

•

invalid.c

c

fails.c

is considered as failed.

c

a NVRAM block. For the last block, NvMSingleBlockCallback (if configured) is called

Note: The idea behind using the single block callbacks also for NvM\_ReadAll is to

If the RTE is initialized after or during the asynchronous NvM\_ReadAll, all or some of these RTE events will get lost because they are overwritten during the RTE initialization

After its initialization, the RTE can use the "surviving" RTE events to start software

For those RTE events that got lost during the initialization: the RTE will start those software components and the software components either query the status of the NV block they want to access or request that NV block to be read. This is exactly the same

**[SWS\_NvM\_00251]** dThe job of the function NvM\_ReadAll shall mark a NVRAM block as "valid/unmodified" if NV data has been successfully loaded to the RAM Block.c

**[SWS\_NvM\_00367]** dThe job of the function NvM\_ReadAll shall set a RAM block to valid and assume it to be changed if the job has successfully copied default values to

**[SWS\_NvM\_00719]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00968]** dThe job of the function NvM\_ReadAll shall set the block specific

• NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00970]** dThe multi block service NvM\_ReadAll shall only be provided by

124 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

• NvMInitBlockCallback is not configured (no init callback) for the block.

A single-block callback issued from an NvM\_ReadAll will result in an RTE event.

components even before the complete NvM\_ReadAll has been finished.

behavior if the single-block callbacks would not be used in NvM\_ReadAll.

before MultiBlockCallback.c

(see SWS\_Rte\_2536).

the corresponding RAM.c

module before it calls the function NvM\_ReadAll.c

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

available) for the block and

•

the NvM master.c

c

The DEM shall already be able to accept error notifications.

• the extended runtime preparation is executed for the block

speed up the software initialization process:

<span id="page-124-0"></span>**8.3.3.2 NvM\_WriteAll**

d

c

*Upstream requirements:* [SRS\\_Mem\\_08535](#page-22-14)

*Syntax* void NvM\_WriteAll (

void )

*Description* Initiates a multi block write request.

WriteAll until all single block job queues are empty.c

NVM\_REQ\_PENDING in advance.c

*Upstream requirements:* [SRS\\_Mem\\_00020](#page-21-11)

REQ\_OK if no NVRAM block processing fails.c

<span id="page-124-1"></span>**[SWS\_NvM\_00896]**

*Service Name* NvM\_WriteAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

<span id="page-124-2"></span>**[SWS\_NvM\_00461] Definition of API function NvM\_WriteAll**

<span id="page-124-3"></span>**[SWS\_NvM\_00018]** dThe job of the function NvM\_WriteAll shall synchronize the contents of permanent RAM blocks to their corresponding NV blocks or call explicit syn-

**[SWS\_NvM\_00733]** dIf NVRAM block ID 1 (which holds the configuration ID of the memory layout) is marked as "to be written during NvM\_WriteAll", the job of the function NvM\_WriteAll shall write this block in a final step (last write operation) to prevent

**[SWS\_NvM\_00254]** dThe function NvM\_WriteAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

**[SWS\_NvM\_00549]** dThe job of the function NvM\_ WriteAll shall set each proceeding block specific request result for NVRAM blocks and the multi block request result to

dThe job of the function NvM\_WriteAll shall set the multi block request result to NVM\_

125 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

memory layout mismatch in case of a power loss failure during write operation.c

chronization callback (NvM\_WriteRamBlockToNvm) on shutdown.c

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

**[SWS\_NvM\_00252]** dThe job of the function NvM\_WriteAll shall process only the permanent RAM blocks or call explicit synchronization callback (NvM\_WriteRamBlockTo Nvm) for all blocks for which the corresponding NVRAM block parameter NvMSelect

**[SWS\_NvM\_00432]** dThe job of the function NvM\_WriteAll shall check the write-

**[SWS\_NvM\_00682]** dThe job of the function NvM\_WriteAll shall check the "valid/mod-

**[SWS\_NvM\_00433]** dThe job of the function NvM\_WriteAll shall only write the content of a RAM block to its corresponding NV block for non write-protected NVRAM blocks.c

**[SWS\_NvM\_00474]** dThe job of the function NvM\_WriteAll shall correct the redundant data (if configured) if the redundancy has been lost. In this case the job of the function NvM\_WriteAll shall ignore write protection for this block in order to be able to repair it.c

Note: If NvM implementation detects loss of redundancy during read operation the user (application) should ensure that redundant block is read (e.g. during NvM\_ReadAll by configuring the block to be read during NvM\_ReadAll). If the block is not read then the

**[SWS\_NvM\_00434]** dThe job of the function NvM\_WriteAll shall skip every write-

dThe job of the function NvM\_WriteAll shall skip an NVRAM block if the NvMBlockUse CRCCompMechanism attribute is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a loss of redundancy has

**[SWS\_NvM\_00298]** dThe job of the function NvM\_WriteAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_WriteAll (NvMSelectBlockForWriteAll is checked) and

126 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

which has not been written during processing of the NvM\_WriteAll job.c

failed.

BlockForWriteAll is configured to true.c

protection for each RAM block in advance.c

ified" state for each RAM block in advance.c

NVM will not be able to correct the redundant block's data.

protected NVRAM block without error notification.c

*Upstream requirements:* [SRS\\_Mem\\_00136](#page-22-9)

<span id="page-125-0"></span>**[SWS\_NvM\_00854]**

been detected.c

**[SWS\_NvM\_00339]** dIn case of NVRAM block management type NVM\_BLOCK\_ DATASET, the job of the function NvM\_WriteAll shall copy only the RAM block to the corresponding NV block which is selected via the data index in the administrative

**[SWS\_NvM\_00253]** dThe job of the function NvM\_WriteAll shall request a CRC recalculation and renew the CRC from a NVRAM block before writing the data if a CRC is

**[SWS\_NvM\_00296]** dThe job of the function NvM\_WriteAll shall check the number of write retries by a write retry counter to avoid infinite loops. Each unsuccessful result reported by the MemIf module shall be followed by an increment of the retry counter.c

**[SWS\_NvM\_00683]** dThe job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK if the write retry counter becomes greater than

**[SWS\_NvM\_00684]** dThe job of the function NvM\_WriteAll shall report NVM\_E\_REQ\_ FAILED to the DEM if the write retry counter becomes greater than the configured

**[SWS\_NvM\_00762]** dThe job of the function NvM\_WriteAll shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block management

**[SWS\_NvM\_00763]** dIf the processed NVRAM block is of type NVM\_BLOCK\_REDUN-DANT the job of the function NvM\_WriteAll shall start to copy the data of the RAM block to NV block which has \_not\_ been read during the jobs started by NvM\_ReadBlock, Nv M\_ReadPRAMBlock or NvM\_ReadAll then continue to copy the other NV block.c

**[SWS\_NvM\_00337]** dThe job of the function NvM\_WriteAll shall set the single block request result to NVM\_REQ\_OK if the processed NVRAM block is of type NVM\_BLOCK\_

<span id="page-126-0"></span>**[SWS\_NvM\_00238]** dThe job of the function NvM\_WriteAll shall complete the job in a non-destructive way for the NVRAM block currently being processed if a cancellation

**[SWS\_NvM\_00237]** dThe NvM module shall set the multi block request result to NVM\_

127 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

REDUNDANT and at least one of the NV blocks has been written successfully.c

of NvM\_WriteAll is signaled by a call of NvM\_CancelWriteAll.c

REQ\_CANCELED in case of cancellation of NvM\_WriteAll.c

type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.c

the configured NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES.c

NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES.c

block.c

configured for this NVRAM block.c

**[SWS\_NvM\_00685]** dNvM\_WriteAll: The NvM module shall anyway report the error

**[SWS\_NvM\_00318]** dThe job of the function NvM\_WriteAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

**[SWS\_NvM\_00329]** dIf the job of the function NvM\_WriteAll has successfully written data to NV memory for a NVRAM block configured with NvMWriteBlockOnce == TRUE, the job shall immediately set the corresponding write protection flag in the administra-

**[SWS\_NvM\_00720]** dThe NvM module's environment shall have initialized the NvM

No other multiblock request shall be pending when the NvM module's environment calls

Note: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the NvM\_

**[SWS\_NvM\_00971]** dThe multi block service NvM\_WriteAll shall only be provided by

5

128 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

code condition, due to a failed NVRAM block write, to the DEM.c

module before it calls the function NvM\_WriteAll.c

WriteAll service may call NvM\_InvalidateNvBlock in advance.

<span id="page-127-1"></span>**[SWS\_NvM\_00458] Definition of API function NvM\_CancelWriteAll**

*Upstream requirements:* [SRS\\_Mem\\_08558,](#page-23-11) [SRS\\_Mem\\_08540](#page-22-15)

fails.c

failed.

tive block.c

the function NvM\_WriteAll.

<span id="page-127-0"></span>**8.3.3.3 NvM\_CancelWriteAll**

*Service Name* NvM\_CancelWriteAll

*Service ID [hex]* 0x0a

*Syntax* void NvM\_CancelWriteAll ( void )

the NvM master.c

d

4

dThe function NvM\_CancelWriteAll shall cancel a running NvM\_WriteAll request. It shall terminate the NvM\_WriteAll request in a way that the data consistency during

**[SWS\_NvM\_00232]** dThe function NvM\_CancelWriteAll shall signal the request to the

**[SWS\_NvM\_00233]** dThe function NvM\_CancelWriteAll shall be without any effect if

**[SWS\_NvM\_00234]** dThe function NvM\_CancelWriteAll shall treat multiple requests to cancel a running NvM\_WriteAll request as one request, i.e. subsequent requests will

**[SWS\_NvM\_00235]** dThe request result of the function NvM\_CancelWriteAll shall be

**[SWS\_NvM\_00236]** dThe function NvM\_CancelWriteAll shall only modify the error/status attribute field of the pending blocks to NVM\_REQ\_CANCELED and for the currently written block after the processing of a single NVRAM block is finished to NVM\_REQ\_

**[SWS\_NvM\_00716]** dThe NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00420]** dThe function NvM\_CancelWriteAll shall signal the NvM module and shall not be queued, i.e. there can be only one pending request of this type.c

129 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

OK or NVM\_REQ\_NOT\_OK depending on the success of the write operation.c

module before it calls the function function NvM\_CancelWriteAll.c

implicitly given by the result of the NvM\_WriteAll request to be canceled.c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Description* Service to cancel a running NvM\_WriteAll request.

processing of a single NVRAM block is not compromisedc

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

*Upstream requirements:* [SRS\\_Mem\\_08540](#page-22-15)

no NvM\_WriteAll request is pending.c

<span id="page-128-0"></span>**[SWS\_NvM\_00019]**

NvM module and return.c

be ignored.c

c

<span id="page-129-0"></span>**8.3.3.4 NvM\_ValidateAll**

d

c

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

*Syntax* void NvM\_ValidateAll (

void )

*Description* Initiates a multi block validation request.

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

function until all single block job queues are empty.c

*Service Name* NvM\_ValidateAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x19

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* NvM.h

<span id="page-129-2"></span>**[SWS\_NvM\_00856]**

<span id="page-129-3"></span>**[SWS\_NvM\_00857]**

NvM\_MainFunction.c

<span id="page-129-4"></span>**[SWS\_NvM\_00858]**

CHANGED".c

<span id="page-129-1"></span>**[SWS\_NvM\_00855] Definition of API function NvM\_ValidateAll**

dIf auto validation is configured for an NVRAM Block (NvMBlockUseAutoValidation == TRUE), the function NvM\_ValidateAll shall set the RAM Block status to "VALID /

dFor blocks which meet the conditions of SWS\_NvM\_00856 and in addition have CRC calculation in RAM configured the function NvM\_ValidateAll shall request the recalculation of CRC in the background, i.e. the CRC recalculation shall be processed by the

dThe function NvM\_ValidateAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested NvM\_ValidateAll

130 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-130-1"></span>**[SWS\_NvM\_00859]**

<span id="page-130-2"></span>**[SWS\_NvM\_00860]**

figured to true.c

<span id="page-130-3"></span>**[SWS\_NvM\_00861]**

ING in advance.c

<span id="page-130-4"></span>**[SWS\_NvM\_00862]**

<span id="page-130-0"></span>**8.3.3.5 NvM\_FirstInitAll**

*Service ID [hex]* 0x14

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service Name* NvM\_FirstInitAll

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void NvM\_FirstInitAll ( void )

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

*Upstream requirements:* [SRS\\_Mem\\_00137](#page-22-10)

NVM\_REQ\_OK if the RAM block was successfully validated.c

**[SWS\_NvM\_91001] Definition of API function NvM\_FirstInitAll** d

the function NvM\_ValidateAll.c

dThe NvM module's environment shall have initialized the NvM module before it calls

dThe job of the function NvM\_ValidateAll shall process only the permanent RAM blocks or call explicit synchronization callback (NvM\_WriteRamBlockToNvm) for all blocks for which the corresponding NVRAM Block parameter NvMBlockUseAutoValidation is con-

dThe job of the function NvM\_ValidateAll shall set each proceeding block specific request result for NVRAM blocks and the multi block request result to NVM\_REQ\_PEND-

dThe job of the function NvM\_ValidateAll shall set the block specific request result to

5

131 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4 *Description* The function initiates a multi block first initialization request. The job of the function does not

For each processed block, the job of the function will either write it with default data (if it is not of type DATASET and it has default data) or invalidate the block (if it is of type

The term "default data" means the data from the ROM block (if any) or the one provided

If NvM\_FirstInitAll is called after NvM\_ReadAll, then an inconsistency between the Nv M user's expectation of RAM block contents and the actual RAM block contents can occur. Even worse, also concurrent writes to the RAM block content from NvM user side and NvM\_FirstInitAll could occur. Hence, calling NvM\_FirstInitAll after NvM\_Read

**[SWS\_NvM\_00912]** dThe job of the function NvM\_FirstInitAll shall also process the block with ID 1 (which holds the configuration ID of the NvM module), if this block has

**[SWS\_NvM\_00913]** dIf a block of type NATIVE that is processed by the NvM\_FirstInit

**[SWS\_NvM\_00914]** dIf a NATIVE block that is processed by the NvM\_FirstInitAll has neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon processing, its RAM block state

**[SWS\_NvM\_00915]** dIf a NATIVE block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and the block has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data, just

**[SWS\_NvM\_00916]** dIf a block of type REDUNDANT that is processed by the NvM\_ FirstInitAll has default data, both block instances shall be written with that default data.c

**[SWS\_NvM\_00917]** dIf a REDUNDANT block that is processed by the NvM\_FirstInit All has neither permanent RAM nor explicit synchronization then that block shall be

132 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

been configured to be processed by it and dynamic configuration is enabled.c

All has default data, the NV block shall be written with its default data.c

like for the processing of a NvM\_RestoreBlockDefaults request.c

when processing it.

inside the InitBlockCallback (if any) by the related block owner.

In light of the above, the following requirements apply:

*Available via* NvM.h

DATASET or without default data).

All should generally be avoided.

shall be left untouched.c

c

care if a block exists in the non-volatile memory or not OR if it is valid (i.e. not corrupted) or not,

processed by using the internal NvM buffer as its RAM and, upon processing, its RAM

**[SWS\_NvM\_00918]** dIf a REDUNDANT block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and the block has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data,

**[SWS\_NvM\_00919]** dIf a block of type NATIVE that is processed by the NvM\_FirstInit All does not have default data, the block shall be invalidated using the same mechanism

**[SWS\_NvM\_00920]** dIf a block of type REDUNDANT that is processed by the NvM\_ FirstInitAll does not have default data, both block instances shall be invalidated using

**[SWS\_NvM\_00921]** dIf a NATIVE block that is processed by the NvM\_FirstInitAll has only the Init Callback configured and the return value of the callback is not E\_OK then

**[SWS\_NvM\_00922]** dIf a REDUNDANT block that is processed by the NvM\_FirstInit All has only the Init Callback configured and the return value of the callback is not E\_ OK then the job of the function NvM\_FirstInitAll shall invalidate both instances of the

Note: An Init Callback returning something else than E\_OK is interpreted as a runtime decision of the block owner not to provide default data via this callback. In this case, in

**[SWS\_NvM\_00923]** dThe job of the function NvM\_FirstInitAll shall invalidate all blocks

**[SWS\_NvM\_00924]** dThe job of the function NvM\_FirstInitAll shall invalidate all NV block instances of a block of type DATASET, if the block was configured to be processed

**[SWS\_NvM\_00925]** dIf the writing of a block of type NATIVE with its default data fails, the job of the function NvM\_FirstInitAll shall set the request result to NVM\_REQ\_NOT\_

133 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

that are of type DATASET and that have been configured to be processed by it.c

order for the state of the block not to remain ambiguous, it is invalidated.

just like for the processing of a NvM\_RestoreBlockDefaults request.c

the same mechanism as for NvM\_InvalidateNvBlock.c

the job of the function NvM\_FirstInitAll shall invalidate the block.c

block state shall be left untouched.c

as for NvM\_InvalidateNvBlock.c

block.c

by it.c

OK.c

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

134 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

chronization can be configured to be processed by the NvM\_FirstInitAll.c

function NvM\_FirstInitAll shall set the request result to NVM\_REQ\_NOT\_OK.c

result to NVM\_REQ\_NOT\_OK.c

the request result to NVM\_REQ\_NOT\_OK.c

SWS\_NvM\_00274 for more details).

request result to NVM\_REQ\_NOT\_OK.c

by the NvM\_FirstInitAll functionality.c

blocks of type DATASET.

defined state.

FirstInitAll.c

Note: The reason behind this is to allow the blocks that are Write Once Only to be written via the NvM\_WriteBlock API with valid values, after being initialized by the job

**[SWS\_NvM\_00934]** dIf a block that has either permanent RAM or explicit synchronization has been successfully written into the non-volatile memory by the job of the function NvM\_FirstInitAll then its RAM block state shall be set to VALID / UNCHANGED.c

**[SWS\_NvM\_00935]** dIf a block that has either permanent RAM or explicit synchronization has been successfully invalidated by the job of the function NvM\_FirstInitAll then

**[SWS\_NvM\_00936]** dThe job of the function NvM\_FirstInitAll shall not be started while

**[SWS\_NvM\_00937]** dThe job of the function NvM\_FirstInitAll, once started, shall not be interrupted by any single block requests except write requests for immediate

**[SWS\_NvM\_00938]** dIf the NvM module is not initialized and the function NvM\_FirstInit All is called, it shall report the Det error NVM\_E\_UNINIT and return without performing

**[SWS\_NvM\_00939]** dIf a multi block operation is PENDING and the function NvM\_ FirstInitAll is called, it shall report the Det error NVM\_E\_BLOCK\_PENDING and return

Note: The error NVM\_E\_BLOCK\_PENDING is used to indicate that another multiblock operation is accepted but not completed by NvM. This is due to the fact that the NvM

**[SWS\_NvM\_00940]** dThe job of the function NvM\_FirstInitAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multi-block job) is different than NVM\_REQ\_OK, the individual block processing is considered as

135 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

module can only accept and process one multiblock operation at a time.

there are single block requests that need to be processed by the NvM module.c

of the function NvM\_FirstInitAll.

blocks.c

fails.c

failed.

any other activities.c

its RAM block state shall be left untouched.c

without performing any other activities.c

<span id="page-135-0"></span>**8.3.3.6 Callback notifications**

*Service Name* NvM\_JobEndNotification

*Service ID [hex]* 0x11

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c

polling).c

uration parameters.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

• Read finished & OK

• Write finished & OK

• Erase finished & OK

*Syntax* void NvM\_JobEndNotification ( void )

tion) to signal end of job state with or without error.c

**8.3.3.6.1 NVRAM Manager job end notification without error**

**[SWS\_NvM\_00438]** dThe NvM module shall provide callback functions to be used by the underlying memory abstraction (EEPROM abstraction / FLASH EEPROM Emula-

**[SWS\_NvM\_00462] Definition of callback function NvM\_JobEndNotification** d

*Description* Function to be used by the underlying memory abstraction to signal end of job without error.

**[SWS\_NvM\_00111]** dThe callback function NvM\_JobEndNotification is used by the

This routine might be called in interrupt context, depending on the calling function. All memory abstraction modules should be configured to use the same mode (callback/

**[SWS\_NvM\_00440]** dThe NvM module shall only provide the callback function NvM\_

Note: The function NvM\_JobEndNotification is affected by the common [10.2.2](#page-171-1) config-

136 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

underlying memory abstraction to signal end of job without error.

Note: Successful job end notification of the memory abstraction:

JobEndNotification if polling mode is disabled via NvMPollingMode.c

**8.3.3.6.2 NVRAM Manager job end notification with error**

*Upstream requirements:* [SRS\\_Mem\\_00125](#page-21-12)

*Service Name* NvM\_JobErrorNotification

*Service ID [hex]* 0x12

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

• Read aborted or failed

• Write aborted or failed

• Erase aborted or failed

figuration parameters.

*Syntax* void NvM\_JobErrorNotification ( void )

d

c

polling).

c

<span id="page-136-0"></span>**[SWS\_NvM\_00463] Definition of callback function NvM\_JobErrorNotification**

*Description* Function to be used by the underlying memory abstraction to signal end of job with error.

**[SWS\_NvM\_00112]** dThe callback function NvM\_JobErrorNotification is to be used by

This routine might be called in interrupt context, depending on the calling function. All memory abstraction modules should be configured to use the same mode (callback/

**[SWS\_NvM\_00441]** dThe NvM module shall only provide the callback function NvM\_

Note: The function NvM\_Job ErrorNotification is affected by the common [10.2.2](#page-171-1) con-

137 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

JobErrorNotification if polling mode is disabled via NvMPollingMode.c

the underlying memory abstraction to signal end of job with error.

• Note: Unsuccessful job end notification of the memory abstraction:

<span id="page-137-0"></span>**8.4 Scheduled functions**

*Service Name* NvM\_MainFunction

*Service ID [hex]* 0x0e

the NvM module jobs.c

DONE" signal.c

*Available via* SchM\_NvM.h

*Syntax* void NvM\_MainFunction ( void )

*Description* Service for performing the processing of the NvM jobs.

d

c

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

**[SWS\_NvM\_00256]** dThe function NvM\_MainFunction shall perform the processing of

**[SWS\_NvM\_00333]** dThe function NvM\_MainFunction shall perform the CRC recalcu-

**[SWS\_NvM\_00334]** dThe NvM module shall only start writing of a block (i.e. hand over the job to the lower layers) after CRC calculation for this block has been finished.c

**[SWS\_NvM\_00257]** dThe NvM module shall only do/start job processing, queue management and CRC recalculation if the NvM\_Init function has internally set an "INIT

**[SWS\_NvM\_00258]** dThe function NvM\_MainFunction shall restart a destructively canceled request caused by an immediate priority request after the NvM module has

**[SWS\_NvM\_00259]** dThe function NvM\_MainFunction shall supervise the immediate priority queue (if configured) regarding the existence of immediate priority requests.c

**[SWS\_NvM\_00346]** dIf polling mode is enabled, the function NvM\_MainFunction shall

138 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

lation if requested for a NVRAM block in addition to SWS\_NvM\_00256.c

processed the immediate priority request [SWS\_NvM\_00182].c

check the status of the requested job sent to the lower layer.c

<span id="page-137-1"></span>**[SWS\_NvM\_00464] Definition of scheduled function NvM\_MainFunction** *Upstream requirements:* [SRS\\_BSW\\_00425,](#page-20-11) [SRS\\_BSW\\_00373,](#page-20-12) [SRS\\_BSW\\_00172](#page-20-13)

**[SWS\_NvM\_00347]** dIf callback routines are configured, the function NvM\_MainFunction shall call callback routines to the upper layer after completion of an asynchronous

**[SWS\_NvM\_00350]** dIn case of processing an NvM\_WriteAll multi block request, the function NvM\_MainFunction shall not call callback routines to the upper layer as long as the service MemIf\_GetStatus returns MEMIF\_BUSY\_INTERNAL for the reserved device ID MEMIF\_BROADCAST\_ID [\[6\]](#page-15-8). For this purpose (status is MEMIF\_BUSY\_IN-TERNAL), the function NvM\_MainFunction shall cyclically poll the status of the Memory Hardware Abstraction independent of being configured for polling or callback mode.c

**[SWS\_NvM\_00349]** dThe function NvM\_MainFunction shall return immediately if no

**[SWS\_NvM\_00969]** dThe NvM shall call the expected interface in the same partition

• The master partition for all general functionality, not directly related to an individ-

• The corresponding satellite partition for all functionality directly related to an indi-

The following table defines all interfaces which are required to fulfill the core function-

139 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

In this chapter all interfaces required from other modules are listed.

service.c

further job processing is possible.c

<span id="page-138-0"></span>**8.5 Expected interfaces**

ual NV block

c

vidual NV block

<span id="page-138-1"></span>**8.5.1 Mandatory Interfaces**

ality of the module.

context to which its functionality is mapped:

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

Length data bytes.

Length data bytes.

Length data bytes, with SAE J1850 parameters

<span id="page-139-1"></span>**[SWS\_NvM\_00465] Definition of mandatory interfaces required by module NvM**

MemIf\_Cancel MemIf.h Invokes the "Cancel" function of the underlying

MemIf\_GetJobResult MemIf.h Invokes the "GetJobResult" function of the

MemIf\_InvalidateBlock MemIf.h Invokes the "InvalidateBlock" function of the

MemIf\_Read MemIf.h Invokes the "Read" function of the underlying

MemIf\_Write MemIf.h Invokes the "Write" function of the underlying

The following table defines all interfaces which are required to fulfill an optional func-

<span id="page-139-2"></span>**[SWS\_NvM\_00466] Definition of optional interfaces requested by module NvM**

Crc\_CalculateCRC16 Crc.h This service makes a CRC16 calculation on Crc\_

Crc\_CalculateCRC32 Crc.h This service makes a CRC32 calculation on Crc\_

Crc\_CalculateCRC8 Crc.h This service makes a CRC8 calculation on Crc\_

5

140 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Upstream requirements:* [SRS\\_BSW\\_00383,](#page-20-14) [SRS\\_BSW\\_00384](#page-20-15)

*API Function Header File Description*

MemIf\_EraseImmediateBlock MemIf.h Invokes the "EraseImmediateBlock" function of the

MemIf\_GetStatus MemIf.h Invokes the "GetStatus" function of the underlying

*Upstream requirements:* [SRS\\_BSW\\_00383,](#page-20-14) [SRS\\_BSW\\_00384](#page-20-15)

*API Function Header File Description*

d

c

d

<span id="page-139-0"></span>**8.5.2 Optional Interfaces**

tionality of the module.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

4

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

In this chapter, all interfaces are listed for which the target function can be configured. The target function is usually a callback function. The names of these interfaces are

<span id="page-140-1"></span>**[SWS\_NvM\_00113]** dThe notification of a caller via an asynchronous callback routine

**[SWS\_NvM\_00740]** dIf a callback is configured for a NVRAM block, every asynchronous block request to the block itself shall be terminated with an invocation of

**[SWS\_NvM\_00742]** dIf no callback is configured for a NVRAM block, there shall be no asynchronous notification of the caller in case of an asynchronous block request.c

**[SWS\_NvM\_00260]** dA common callback entry (NvMMultiBlockCallback) which is not bound to any NVRAM block shall be optionally configurable for all asynchronous multi

141 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

(NvMSingleBlockCallback) shall be optionally configurable for all NV blocks.c

Note: For more information on NvMSingleBlockCallback, see chapter [10.2.3.](#page-181-0)

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

c

<span id="page-140-0"></span>**8.5.3 Configurable interfaces**

the callback routine.c

not fixed because they are configurable.

block requests (including NvM\_CancelWriteAll).c

<span id="page-141-0"></span>**8.5.3.1 Single block job end notification**

*Service Name* NvM\_SingleBlockCallbackFunction

)

has been finished.

M provides NvM\_Externals.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

NvM that belongs to a SW-C.

**backFunction**

*Parameters (in)*

d

c

<span id="page-141-1"></span>**[SWS\_NvM\_00467] Definition of configurable interface NvM\_SingleBlockCall-**

block job

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

*Description* Per block callback routine to notify the upper layer that an asynchronous single block request

*Available via* If NvMBlockHeaderInclude is configured NvM will include this to get the prototype, otherwise Nv

Note: The following requirements are related to the above mentioned callback SWS\_

Note: Please refer to NvMSingleBlockCallback in chapter 10. The Single block job end notification might be called in interrupt context only if there is no callback configured in

142 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

NVM\_00176, SWS\_NVM\_00281, SWS\_NvM\_00113 and ECUC\_NvM\_00506.

BlockRequest The request type (read, write, ... etc.) of the previous processed

any other: callback function has been processed unsuccessfully

JobResult The request result of the previous processed block job.

*Upstream requirements:* [SRS\\_BSW\\_00457,](#page-21-13) [SRS\\_BSW\\_00360,](#page-20-16) [SRS\\_BSW\\_00333](#page-20-17)

[NvM\\_BlockRequestType](#page-156-3) BlockRequest, [NvM\\_RequestResultType](#page-153-2) JobResult

*Syntax* Std\_ReturnType NvM\_SingleBlockCallbackFunction (

<span id="page-142-0"></span>**8.5.3.2 Multi block job end notification**

*Service Name* NvM\_MultiBlockCallbackFunction

)

been finished.

NVM\_00179, SWS\_NVM\_00260 and ECUC\_NvM\_00500.

<span id="page-142-1"></span>**8.5.3.3 Callback function for block initialization**

*Service Name* NvM\_InitBlockCallbackFunction

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_Externals.h

*Parameters (inout)* None *Parameters (out)* None

**Function**

*Parameters (in)*

d

c

**Function**

d

<span id="page-142-2"></span>**[SWS\_NvM\_00468] Definition of configurable interface NvM\_MultiBlockCallback**

[NvM\\_MultiBlockRequestType](#page-83-5) MultiBlockRequest,

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

*Description* Common callback routine to notify the upper layer that an asynchronous multi block request has

Note: The following requirements are related to the above mentioned callback SWS\_

Note: Please refer to NvMMultiBlockCallback in chapter 10. The Multi block job end notification might be called in interrupt context, depending on the calling function.

<span id="page-142-3"></span>**[SWS\_NvM\_00469] Definition of configurable interface NvM\_InitBlockCallback**

[NvM\\_InitBlockRequestType](#page-155-3) InitBlockRequest

5

143 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Upstream requirements:* [SRS\\_BSW\\_00457,](#page-21-13) [SRS\\_BSW\\_00360,](#page-20-16) [SRS\\_BSW\\_00333](#page-20-17)

*Syntax* Std\_ReturnType NvM\_InitBlockCallbackFunction (

multi block job

MultiBlockRequest The request type (read, write, ... etc.) of the previous processed

any other: callback function has been processed unsuccessfully

JobResult The request result of the previous processed multi block job.

*Upstream requirements:* [SRS\\_BSW\\_00457,](#page-21-13) [SRS\\_BSW\\_00360,](#page-20-16) [SRS\\_BSW\\_00333](#page-20-17)

[NvM\\_RequestResultType](#page-153-2) JobResult

*Syntax* Std\_ReturnType NvM\_MultiBlockCallbackFunction (

any other: callback function has been processed unsuccessfully

4

processed block

*Parameters (in)* InitBlockRequest The request type (read, restore, ... etc.) of the currently

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

M provides NvM\_Externals.h

then the request result shall be set to NVM\_REQ\_NOT\_OK.

*Description* Per block callback routine which shall be called by the NvM module when default data needs to be restored in RAM, and a ROM block is not configured.

*Available via* If NvMBlockHeaderInclude is configured NvM will include this to get the prototype, otherwise Nv

Note: The following requirements are related to the above mentioned callback: SWS\_

NVM\_00085, SWS\_NVM\_00266, SWS\_NvM\_00817 and ECUC\_NvM\_00116.

**[SWS\_NvM\_00369]** dIf the Init block callback returns a value different than E\_OK

Note: The Init block callback is called either if a read request for a block failed in

requested. Either way, if the Init block callback does not indicate E\_OK,

retrieving the data from the non-volatile memory or if explicit default data recovery is

the read/restore default operation has failed completely and the request result needs

Note: Please refer to NvMInitBlockCallback in chapter 10. The init block callback function might be called in interrupt context only if there is no callback configured in NvM

**[SWS\_NvM\_00967]** dIf the block is configured with CalcRamBlockCrc and if the return value for NvMInitBlockCallback is E\_OK then NvM shall synchronize the data with the NvM mirror before calculating the CRC over it. (SRS\_Mem\_08538, SRS\_LIBS\_08533,

144 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

c

to reflect this.c

that belongs to a SW-C.

SRS\_Mem\_00016, SRS\_Mem\_00018)c

any other: callback function has been processed unsuccessfully

<span id="page-144-0"></span>**8.5.3.4 Callback function for RAM to NvM copy**

*Syntax* Std\_ReturnType NvM\_WriteRamBlockToNvm ( void\* NvMBuffer

*Upstream requirements:* [SRS\\_BSW\\_00457](#page-21-13)

*Service Name* NvM\_WriteRamBlockToNvm

<span id="page-144-5"></span>)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None

**Nvm**

d

c

**FromNvm**

d

<span id="page-144-2"></span>**[SWS\_NvM\_00539] Definition of configurable interface NvM\_WriteRamBlockTo**

*Parameters (out)* NvMBuffer the address of the buffer where the data shall be written to *Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

*Description* Block specific callback routine which shall be called in order to let the application copy data

**[SWS\_NvM\_00541]** dThe RAM to NvM copy callback shall be a function pointer.c

<span id="page-144-3"></span>**[SWS\_NvM\_00540] Definition of configurable interface NvM\_ReadRamBlock**

*Parameters (in)* NvMBuffer the address of the buffer where the data can be read from 5

145 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Available via* If NvMBlockHeaderInclude is configured NvM will include this to get the prototype, otherwise Nv

from RAM block to NvM module's mirror.

Note: Please refer to NvMWriteRamBlockToNvCallback in chapter 10.

M provides NvM\_Externals.h

<span id="page-144-1"></span>**8.5.3.5 Callback function for NvM to RAM copy**

*Service Name* NvM\_ReadRamBlockFromNvm

<span id="page-144-4"></span>)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Mem\\_08533,](#page-22-12) [SRS\\_BSW\\_00457](#page-21-13)

*Syntax* Std\_ReturnType NvM\_ReadRamBlockFromNvm ( const void\* NvMBuffer

any other: callback function has been processed unsuccessfully

- asynchronous request (result via callback or polling)

- handled by NVRAM manager task via request list

- asynchronous request (result via callback or polling) - affects all NVRAM blocks with permanent RAM data

- success signaled to the task via command interface

4

*Return value* Std\_ReturnType E\_OK: callback function has been processed successfully

from NvM module's mirror to RAM block.

M provides NvM\_Externals.h

*Description* Block specific callback routine which shall be called in order to let the application copy data

**[SWS\_NvM\_00542]** dThe NvM to RAM copy callback shall be a function pointer.c

- synchronous request - affects one RAM block - available for all SW-Cs

- affects one NVRAM block

- available for all SW-Cs

- synchronous request - basic initialization

inside the function itself

146 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

Note: Please refer to NvMReadRamBlockFromNvCallback in chapter 10.

Request Types Characteristics of Request Types

*Available via* If NvMBlockHeaderInclude is configured NvM will include this to get the prototype, otherwise Nv

*Parameters (inout)* None *Parameters (out)* None

<span id="page-145-0"></span>**8.6 API Overview**

- NvM\_SetDataIndex (...) - NvM\_GetDataIndex (...) - NvM\_SetBlockProtection (...) - NvM\_GetErrorStatus(...) - NvM\_SetRamBlockStatus(...)

- NvM\_ReadBlock(...) - NvM\_WriteBlock(...)

- NvM\_RestoreBlockDefaults(...) - NvM\_EraseNvBlock(...) - NvM\_InvalidateNvBlock(...) - NvM\_CancelJobs(...) - NvM\_ReadPRAMBlock(...) - NvM\_WritePRAMBlock(...)

- NvM\_RestorePRAMBlockDefaults(...)

c

Type 1:

Type 2:

Type 3:

Type 4: - NvM\_Init(...)

- NvM\_ReadAll(...) - NvM\_WriteAll(...) - NvM\_CancelWriteAll(...) - NvM\_ValidateAll(...)

•

<span id="page-146-0"></span>**8.7 Service Interfaces**

module. [ref. to doc. [\[13\]](#page-15-15), [\[14\]](#page-15-16)]

<span id="page-146-1"></span>**8.7.1 Client-Server-Interfaces**

*Name* NvMAdmin

*Operation* SetBlockProtection

*Mapped to API* [NvM\\_SetBlockProtection](#page-86-3)

**LET**

**WHERE**

<span id="page-146-2"></span>**8.7.1.1 NvM\_Admin**

*Comment* – *IsService* true *Variation* –

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-146-3)

*Parameters*

c

This chapter is an addition to the specification of the NvM module. Whereas the other parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between application software and the NvM

**[SWS\_NvM\_00737] Definition of ClientServerInterface NvMAdmin** d

<span id="page-146-5"></span><span id="page-146-4"></span><span id="page-146-3"></span>1 E\_NOT\_OK Operation failed

147 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Possible Errors* 0 E\_OK Operation successful

*Comment* Service for setting/resetting the write protection for a NV block.

isConfigClass3**;**

ProtectionEnabled *Type* boolean *Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-146-4)

<span id="page-147-0"></span>**8.7.1.2 NvM\_Mirror**

*Name* NvMMirror

*Operation* ReadRamBlockFromNvM

*Mapped to API* [NvM\\_ReadRamBlockFromNvm](#page-144-4)

SrcPtr

*Comment* – *IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-147-2)

*Variation* –

*Possible Errors* [E\\_OK](#page-147-2)

<span id="page-147-1"></span>**8.7.1.3 NvM\_NotifyInitBlock**

*Parameters*

c

*Operation* WriteRamBlockToNvM

*Mapped to API* [NvM\\_WriteRamBlockToNvm](#page-144-5)

DstPtr

*Type* VoidPtr *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-147-3)

*Parameters*

**[SWS\_NvM\_00738] Definition of ClientServerInterface NvMMirror** d

<span id="page-147-4"></span><span id="page-147-3"></span><span id="page-147-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Block specific callback routine which shall be called in order to let the application copy data

(pointer) to the RAM Block.

*Comment* Block specific callback routine which shall be called in order to let the application copy data

(pointer) to the RAM Block.

**[SWS\_NvM\_00736] Definition of ClientServerInterface NvMNotifyInitBlock** d

148 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Comment* The parameter "SrcPtr" shall be typed by an ImplementationDataType of

*Comment* The parameter "DstPtr" shall be typed by an ImplementationDataType of

category DATA\_REFERENCE with the pointer target void to pass an address

category DATA\_REFERENCE with the pointer target void to pass an address

*Possible Errors* 0 E\_OK Operation successful

from NvM module's mirror to RAM block.

from RAM block to NvM module's mirror.

*Type* ConstVoidPtr

*Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-147-3)

RAM block content was not changed

*Name* NvMNotifyInitBlock

*IsService* true *Variation* –

*Operation* InitBlock

*Mapped to API* – *Variation* –

*Possible Errors* –

<span id="page-148-0"></span>**8.7.1.4 NvM\_NotifyJobFinished**

*Name* NvMNotifyJobFinished

*IsService* true *Variation* –

*Mapped to API* – *Variation* –

*Parameters*

*Operation* JobFinished

*Parameters*

c

<span id="page-148-2"></span>image

*Comment* Callback that is called by the NvM module when default data needs to be restored to the RAM

*Possible Errors* 0 E\_OK RAM block content was updated

*Type* [NvM\\_InitBlockRequestType](#page-155-3)

**[SWS\_NvM\_00735] Definition of ClientServerInterface NvMNotifyJobFinished** d

UNCHANGED

*Comment* This callback is called if the initialization of a block has completed.

1 RTE\_E\_RAM\_

InitBlockRequest

*Direction* IN *Comment* --

*Variation* –

*Comment* Callback that is called when a job has finished

*Comment* Callback that gets called if a job has finished

<span id="page-148-3"></span><span id="page-148-1"></span>BlockRequest

*Direction* IN *Comment* – *Variation* – JobResult

*Direction* IN

*Possible Errors* 0 E\_OK Operation successful

*Type* [NvM\\_BlockRequestType](#page-156-3)

*Type* [NvM\\_RequestResultType](#page-153-2)

5

149 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4

<span id="page-149-4"></span>**[SWS\_NvM\_00734] Definition of ClientServerInterface NvMService** d

<span id="page-149-3"></span><span id="page-149-2"></span><span id="page-149-1"></span>1 E\_NOT\_OK Operation failed

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;**

150 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Possible Errors* 0 E\_OK Operation successful

*Comment* – *Variation* –

*Possible Errors* [E\\_OK](#page-148-1)

<span id="page-149-0"></span>**8.7.1.5 NvM\_Service**

*Comment* – *IsService* true *Variation* –

*Name* NvMService

*Operation* EraseBlock

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Parameters*

*Operation* GetDataIndex

*Mapped to API* [NvM\\_GetDataIndex](#page-85-2)

*Comment* Service to erase a NV block. *Mapped to API* [NvM\\_EraseNvBlock](#page-104-3)

**LET**

**LET**

**WHERE**

DataIndex

**WHERE**

[E\\_NOT\\_OK](#page-149-2)

isConfigClass3**;**

isConfigClass2**;**

*Type* uint8 *Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-149-2)

*Comment* Service for getting the currently set DataIndex of a dataset NVRAM block

c

*Operation* GetErrorStatus

*Variation* –

*Possible Errors* [E\\_OK](#page-149-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Comment* –

*Operation* ReadPRAMBlock

*Mapped to API* [NvM\\_ReadPRAMBlock](#page-107-4)

*Parameters*

*Operation* ReadBlock

*Mapped to API* [NvM\\_ReadBlock](#page-93-6)

*Operation* InvalidateNvBlock

*Parameters*

*Mapped to API* [NvM\\_GetErrorStatus](#page-87-3)

*Comment* Service to read the block dependent error/status information.

*Type* [NvM\\_RequestResultType](#page-153-2)

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Comment* The parameter "DstPtr" shall be typed by an ImplementationDataType of

category DATA\_REFERENCE with the pointer target void to pass an address

isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

RequestResult

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-149-2)

*Comment* Service to invalidate a NV block. *Mapped to API* [NvM\\_InvalidateNvBlock](#page-105-2)

**LET**

**LET**

**WHERE**

DstPtr

*Type* VoidPtr *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-149-2)

**WHERE**

[E\\_NOT\\_OK](#page-149-2)

isConfigClass3**;**

*Comment* Service to copy the data of the NV block to its corresponding RAM block.

isConfigClass2 **OR** isConfigClass3**;**

(pointer) to the RAM Block.

5

151 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4

isConfigClass2 **OR** isConfigClass3**;**

isConfigClass2 **OR** isConfigClass3**;**

isConfigClass2 **OR** isConfigClass3**;**

5

152 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

(pointer) to the RAM Block.

*Comment* Service to restore the default data to its corresponding RAM block.

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Comment* The parameter "DstPtr" shall be typed by an ImplementationDataType of

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

category DATA\_REFERENCE with the pointer target void to pass an address

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Comment* –

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Operation* SetDataIndex

*Mapped to API* [NvM\\_SetDataIndex](#page-84-4)

*Parameters*

*Operation* RestoreBlockDefaults

*Mapped to API* [NvM\\_RestoreBlockDefaults](#page-101-3)

**LET**

**WHERE**

DstPtr

*Type* VoidPtr *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-149-2)

*Operation* RestorePRAMBlockDefaults

*Mapped to API* [NvM\\_RestorePRAMBlockDefaults](#page-114-4)

**LET**

**WHERE**

[E\\_NOT\\_OK](#page-149-2)

*Comment* Service for setting the DataIndex of a dataset NVRAM block.

**LET**

**WHERE**

[E\\_NOT\\_OK](#page-149-2)

4

NvMBlockManagementType"**);**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

blockMgmTypes **=** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor**/**

isMgd**(**mgmtType**) =** mgmtType**.**value**() ==** "NVM\_BLOCK\_DATASET"**;** datasetMgdCount **=** blockMgmTypes**.**filter**(**isMgd**).**count**();**

nvmBlockUseSetRamBlockStatus **=** ECV**.**subEltList**(**"NvM**/** NvMBlockDescriptor**/**NvMBlockUseSetRamBlockStatus"**);** useSetRamBlockStatus**(**useApi**) =** useApi**.**value**() ==** true**;**

useSetRamBlockStatus**).**count**();**

**(**useSetRamBlockStatusCount **GT** 0**);**

*Comment* Service to copy the data of the RAM block to its corresponding NV block.

isConfigClass2 **OR** isConfigClass3**;**

5

153 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Type* ConstVoidPtr

*Direction* IN

useSetRamBlockStatusCount **=** nvmBlockUseSetRamBlockStatus**.**filter**(**

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

**(**isConfigClass2 **OR** isConfigClass3**) AND (**datasetMgdCount **GT** 0**);**

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

*Variation* **LET**

*Possible Errors* [E\\_OK](#page-149-1)

*Variation* **FOR**

*Operation* WriteBlock

*Mapped to API* [NvM\\_WriteBlock](#page-97-2)

*Operation* SetRamBlockStatus

*Mapped to API* [NvM\\_SetRamBlockStatus](#page-88-4)

**WHERE**

BlockChanged

*Variation* –

[E\\_NOT\\_OK](#page-149-2)

**LET**

**WHERE**

SrcPtr

*Type* boolean *Direction* IN *Comment* –

*Parameters*

*Parameters*

*Parameters*

**LET**

**WHERE**

DataIndex

*Type* uint8 *Direction* IN *Comment* –

*Variation* –

*Comment* Service for setting the RAM block status of an NVRAM block.

[E\\_NOT\\_OK](#page-149-2)

4

(pointer) to the RAM Block.

isConfigClass2 **OR** isConfigClass3**;**

Note: The header Rte\_NvM\_Type.h is only available in case there is a SwComponent Type with ShortName or component type symbol 'NvM' (see [SWS\_Rte\_07122]). This SwComponent has to use the needed types (see [SWS\_Rte\_08802]). This means that especially in systems where only NvBlockSwComponents are present, there needs to be an additional, minimalistic SwComponentType named NvM referencing the required

**[SWS\_NvM\_00470] Definition of ImplementationDataType NvM\_RequestResult**

*Range* NVM\_REQ\_OK 0x00 The last asynchronous request

<span id="page-153-2"></span>5

154 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

*Variation* –

[E\\_NOT\\_OK](#page-149-2)

*Possible Errors* [E\\_OK](#page-149-1)

*Comment* –

*Variation* **FOR**

*Possible Errors* [E\\_OK](#page-149-1)

c

**Type** d

*Operation* WritePRAMBlock

*Mapped to API* [NvM\\_WritePRAMBlock](#page-110-2)

<span id="page-153-0"></span>**8.7.2 Implementation Data Types**

data types by an IncludedDataTypeSet.

*Name* NvM\_RequestResultType

*Kind* Type *Derived from* uint8

<span id="page-153-1"></span>**8.7.2.1 ImplementationDataType NvM\_RequestResultType**

**LET**

**WHERE**

[E\\_NOT\\_OK](#page-149-2)

*Comment* The parameter "SrcPtr" shall be typed by an ImplementationDataType of

configClass **:** ECV**.**subEltList**(**"NvM**/**NvMCommon**/**NvMApiConfigClass"**);**

isConfigClass2 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_2"**;** isConfigClass3 **=** configClass**.**value**() ==** "NVM\_API\_CONFIG\_CLASS\_3"**;**

category DATA\_REFERENCE with the pointer target void to pass an address

AUTOSAR CP R24-11

has been finished successfully. This shall be the default value after reset. This status shall have

the value 0.

unsuccessfully.

pending.

0x03 The result of the last

4

NVM\_REQ\_INTEGRITY\_

NVM\_REQ\_BLOCK\_

NVM\_REQ\_NV\_ INVALIDATED

NVM\_REQ\_RESTORED\_

DEFAULTS

*Variation* –

c

*Available via* Rte\_NvM\_Type.h

SKIPPED

FAILED

NVM\_REQ\_NOT\_OK 0x01 The last asynchronous read/write/

NVM\_REQ\_PENDING 0x02 An asynchronous read/write/

NVM\_REQ\_CANCELED 0x06 The multi block request NvM\_

availability of an asynchronous request result can be additionally signaled via a callback function.

*Description* This is an asynchronous request result returned by the API service NvM\_GetErrorStatus. The

155 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR CP R24-11

control request has been finished

NvM\_ReadBlock or NvM\_ReadAll

the content of the RAM block has changed but has become invalid. The application is responsible to renew and validate the RAM block

during execution of NvM\_ReadAll or NvM\_WriteAll, e.g. Dataset NVRAM blocks (NvM\_ReadAll) or NVRAM blocks without a permanently configured RAM

WriteAll was canceled by calling NvM\_CancelWriteAll. Or Any single block job request (NvM\_ ReadBlock, NvM\_WriteBlock, Nv M\_EraseNvBlock, NvM\_Invalidate NvBlock and NvM\_RestoreBlock Defaults) was canceled by calling

default values copied to the RAM

control request is currently

asynchronous request

is a data integrity failure.

Note: In case of NvM\_ReadBlock

content.

block.

invalidated.

NvM\_CancelJobs.

0x05 The referenced NV block is

0x08 The referenced NV block had the

image.

0x04 The referenced block was skipped

<span id="page-155-0"></span>**8.7.2.2 ImplementationDataType NvM\_BlockIdType**

*Name* NvM\_BlockIdType

*Range* 0..2ˆ(16- NvMDataset

*Available via* Rte\_NvM\_Type.h

*Name* NvM\_InitBlockRequestType

NVM\_INIT\_RESTORE\_ BLOCK\_DEFAULTS

NVM\_INIT\_READ\_ALL\_

NVM\_INIT\_FIRST\_INIT\_

BLOCK

ALL

*Kind* Type *Derived from* uint8

*Variation* –

*Available via* Rte\_NvM\_Type.h

SelectionBits)-1

*Description* Identification of a NVRAM block via a unique block identifier.

<span id="page-155-1"></span>**8.7.2.3 ImplementationDataType NvM\_InitBlockRequestType**

*Kind* Type *Derived from* uint16

*Variation* –

c

**Type** d

*Range*

c

**[SWS\_NvM\_00471] Definition of ImplementationDataType NvM\_BlockIdType** d

-> redundant NVRAM block which holds the configuration ID

**[SWS\_NvM\_91123] Definition of ImplementationDataType NvM\_InitBlockRequest**

*Description* Identifies the type of request performed on a block when signaled via the callback function

156 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-155-2"></span>– --

Reserved NVRAM block IDs: 0 -> to derive multi block request results via NvM\_GetErrorStatus 1

NVM\_INIT\_READ\_BLOCK 0x00 NvM\_ReadBlock/ NvM\_Read

AUTOSAR CP R24-11

PRAMBlock is requested on the

M\_RestorePRAMBlockDefaults is

requested on the block

block

<span id="page-155-3"></span>0x01 NvM\_RestoreBlockDefaults/ Nv

0x02 NvM\_ReadAll is processing this block

0x03 NvM\_FirstInitAll is processing this block

<span id="page-156-0"></span>**8.7.2.4 ImplementationDataType NvM\_BlockRequestType**

NVM\_RESTORE\_BLOCK\_

NVM\_INVALIDATE\_NV\_

DEFAULTS

BLOCK

**Type** d

*Range*

c

*Name* NvM\_BlockRequestType

*Kind* Type *Derived from* uint8

*Variation* –

<span id="page-156-1"></span>**8.7.3 Ports**

*Available via* Rte\_NvM\_Type.h

separate literals/values are specified.

<span id="page-156-2"></span>**8.7.3.1 NvM\_PAdmin\_{Block}**

*Name* PAdmin\_{Block}

*Description* –

*Port Defined Argument Value(s)*

*Kind* ProvidedPort *Interface* [NvMAdmin](#page-146-5)

*Type* [NvM\\_BlockIdType](#page-155-2)

**[SWS\_NvM\_91002] Definition of ImplementationDataType NvM\_BlockRequest**

<span id="page-156-3"></span>NVM\_READ\_BLOCK 0x00 NvM\_ReadBlock/ NvM\_Read

NVM\_WRITE\_BLOCK 0x01 NvM\_WriteBlock/ NvM\_Write

NVM\_ERASE\_NV\_BLOCK 0x03 NvM\_EraseNvBlock was

NVM\_READ\_ALL\_BLOCK 0x05 NvM\_ReadAll has finished

*Description* Identifies the type of request performed on a block when signaled via the callback function

Note: Calling the single block callback with NVM\_READ\_ALL\_BLOCK can be used to trigger an RTE Event that initializes a SW-C (see note below SWS\_NvM\_00281) as opposed to calling the single block callback with NVM\_READ\_BLOCK which is used to notify an already initialized SW-C of the result of a pending read block job. Therefore

**[SWS\_NvM\_00843] Definition of Port PAdmin\_{Block} provided by module NvM** d

5

157 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR CP R24-11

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

4

NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**value**()**

UsePortSyncMech **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUseSyncMechanism"**)**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**

Block **=** nvBlockDescriptor**.**shortname**();** BlockId **=** nvBlockDescriptor**.**subElt**(**" NvMNvramBlockIdentifier"**).**value**();**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**value**() ==** true**;**

*Value* **FOR**

*Kind* RequiredPort *Interface* [NvMMirror](#page-147-4)

**==** true**;**

**.**value**() ==** true**;**

*Kind* RequiredPort *Interface* [NvMNotifyInitBlock](#page-148-2)

UsePort **AND** UsePortSyncMech**;**

*Variation* **FOR**

<span id="page-157-0"></span>**8.7.3.2 NvM\_PM\_{Block}**

*Name* PM\_{Block}

<span id="page-157-1"></span>**8.7.3.3 NvM\_PNIB\_{Block}**

*Name* PNIB\_{Block}

*Description* –

**LET**

**WHERE**

*Description* – *Variation* **FOR**

c

c

**LET**

**WHERE** UsePort**;** **LET**

Block **=** nvBlockDescriptor**.**shortname**();**

**[SWS\_NvM\_00844] Definition of Port PM\_{Block} required by module NvM** d

Block **=** nvBlockDescriptor**.**shortname**();**

**[SWS\_NvM\_00845] Definition of Port PNIB\_{Block} required by module NvM** d

5

158 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

NvMInitBlockCallback**/**NvMInitBlockCallbackFnc"**).**isDefined**();**

UsePort **AND** InitBlockCallbackDef **AND NOT** InitBlockCallbackFncDef**;**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**

Block **=** nvBlockDescriptor**.**shortname**();**

InitBlockCallbackDef **=** nvBlockDescriptor**.**subElt**(**"

InitBlockCallbackFncDef **=** nvBlockDescriptor**.**subElt**(**"

**[SWS\_NvM\_00846] Definition of Port PNJF\_{Block} required by module NvM** d

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**

NvMSingleBlockCallback**/**NvMSingleBlockCallbackFnc"**).**isDefined**();**

UsePort **AND** SingleBlockCallbackDef **AND NOT** SingleBlockCallbackFncDef**;**

Block **=** nvBlockDescriptor**.**shortname**();**

SingleBlockCallbackDef **=** nvBlockDescriptor**.**subElt**(**"

SingleBlockCallbackFncDef **=** nvBlockDescriptor**.**subElt**(**"

NvMSingleBlockCallback"**).**isDefined**();**

**[SWS\_NvM\_00847] Definition of Port PS\_{Block} provided by module NvM** d

5

159 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

NvMInitBlockCallback"**).**isDefined**();**

*Variation* **FOR**

c

c

**LET**

**WHERE**

<span id="page-158-0"></span>**8.7.3.4 NvM\_PNJF\_{Block}**

*Name* PNJF\_{Block}

<span id="page-158-1"></span>**8.7.3.5 NvM\_PS\_{Block}**

*Name* PS\_{Block}

*Description* –

*Port Defined Argument Value(s)* **LET**

**WHERE**

*Description* – *Variation* **FOR** value**() ==** true**;**

*Kind* RequiredPort *Interface* [NvMNotifyJobFinished](#page-148-3)

value**() ==** true**;**

*Kind* ProvidedPort *Interface* [NvMService](#page-149-3)

*Type* [NvM\\_BlockIdType](#page-155-2)

4

NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**NvMBlockDescriptor"**);**

nvBlockDescriptor **:** ECV**.**subEltList**(**"NvM**/**

Block **=** nvBlockDescriptor**.**shortname**();** BlockId **=** nvBlockDescriptor**.**subElt**(**" NvMNvramBlockIdentifier"**).**value**();**

UsePort **=** nvBlockDescriptor**.**subElt**(**"NvMBlockUsePort"**).**value**() ==** true**;**

*Value* **FOR**

*Variation* **FOR**

c

**LET**

**WHERE** UsePort**;** **LET**

Block **=** nvBlockDescriptor**.**shortname**();**

160 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-160-0"></span>**9 Sequence diagrams**

**Figure 9.1: UML sequence diagram NvM\_Init**

**Figure 9.2: UML sequence diagram NvM\_SetDataIndex**

161 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-160-1"></span>**9.1 Synchronous calls**

<span id="page-160-3"></span>**9.1.2 NvM\_SetDataIndex**

<span id="page-160-2"></span>**9.1.1 NvM\_Init**

**Figure 9.3: UML sequence diagram NvM\_GetDataIndex**

**Figure 9.4: UML sequence diagram NvM\_SetBlockProtection**

162 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-161-0"></span>**9.1.3 NvM\_GetDataIndex**

<span id="page-161-1"></span>**9.1.4 NvM\_SetBlockProtection**

**Figure 9.5: UML sequence diagram NvM\_GetErrorStatus**

**Figure 9.6: UML sequence diagram NvM\_GetVersionInfo**

The following sequence diagrams concentrate on the interaction between the NvM module and SW-C's or the BSW Mode Manager. For interaction regarding the Memory

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions

163 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-162-0"></span>**9.1.5 NvM\_GetErrorStatus**

<span id="page-162-1"></span>**9.1.6 NvM\_GetVersionInfo**

<span id="page-162-2"></span>**9.2 Asynchronous calls**

Interface please ref. to [\[4\]](#page-15-6) or [\[5\]](#page-15-7).

<span id="page-162-3"></span>**9.2.1 Asynchronous call with polling**

is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained by polling requests to the error/status

**Figure 9.7: UML sequence diagram for asynchronous call with polling**

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained after an asynchronous notification (call-

164 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-163-0"></span>**9.2.2 Asynchronous call with callback**

back) by requesting the error/status information.

information.

**Figure 9.8: UML sequence diagram for asynchronous call with callback**

The following diagram shows the effect of a cancel operation applied to a running NvM\_ WriteAll multi block request. The running NvM\_WriteAll function completes the actual

165 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-164-0"></span>**9.2.3 Cancellation of a Multi Block Request**

NVRAM block and stops further writes.

**Figure 9.9: UML sequence diagram for cancellation of asynchronous call**

The following diagrams show the interractions between NvM and BswM in terms of

166 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-165-0"></span>**9.2.4 BswM Interraction**

single block operation and multiblock operation.

**Figure 9.10: NvM interraction with BswM in case of a single block operation**

167 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Figure 9.11: NvM interraction with BswM for a multiblock operation**

168 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Figure 9.12: NvM interraction with BswM in case of a WriteAll cancellation**

169 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Figure 9.13: NvM interraction with BswM in case of a single block cancellation**

170 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-170-0"></span>**10 Configuration specification**

<span id="page-170-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral. [ref. to doc. [\[2\]](#page-15-4)]

NvM.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-170-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-170-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Figure 10.1: Containers and configuration parameters**

171 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

intend to leave Chapter [10.1](#page-170-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-211-0) specifies published information of the module NvM.

<span id="page-170-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-24-0) and Chapter [8.](#page-82-0)

<span id="page-171-0"></span>**10.2.1 NvM**

**Included Containers**

<span id="page-171-1"></span>**10.2.2 NvMCommon**

**Configuration Parameters**

**Included Parameters**

**Container Name** NvMCommon

**Description** Container for common configuration options.

**Parameter Name Multiplicity ECUC ID**

[NvMApiConfigClass](#page-172-0) 1 [\[ECUC\\_NvM\\_00491\]](#page-172-1) [NvMBswMMultiBlockJobStatusInformation](#page-173-0) 1 [\[ECUC\\_NvM\\_00550\]](#page-173-1) [NvMCompiledConfigId](#page-173-2) 1 [\[ECUC\\_NvM\\_00492\]](#page-173-3) [NvMCrcNumOfBytes](#page-173-4) 1 [\[ECUC\\_NvM\\_00493\]](#page-173-5) [NvMCsmRetryCounter](#page-174-0) 0..1 [\[ECUC\\_NvM\\_00572\]](#page-174-1) [NvMDatasetSelectionBits](#page-174-2) 1 [\[ECUC\\_NvM\\_00494\]](#page-174-3)

**Parent Container** [NvM](#page-171-3)

c

**Module Name** NvM

**Post-Build Variant Support** false

**[ECUC\_NvM\_00539] Definition of EcucModuleDef NvM** d

**Description** Configuration of the NvM (NvRam Manager) module.

[NvMBlockCiphering](#page-208-1) 0..65535 Container for a chiphering of the Block.

[NvMCommon](#page-171-2) 1 Container for common configuration options.

[NvMBlockDescriptor](#page-181-1) 1..65536 Container for a management structure to configure the

[NvmDemEventParameterRefs](#page-205-1) 0..1 Container for the references to DemEventParameter elements

**[ECUC\_NvM\_00028] Definition of EcucParamConfContainerDef NvMCommon** d

5

172 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-171-3"></span>**Tags:** atp.Status=draft

composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are condensed in the NVRAM block descriptor table.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-171-2"></span>can be extended by vendor-specific error references.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

4

<span id="page-172-1"></span>**[ECUC\_NvM\_00491] Definition of EcucEnumerationParamDef NvMApiConfig**

NVM\_API\_CONFIG\_CLASS\_1 All API calls belonging to configuration class 1 are available. NVM\_API\_CONFIG\_CLASS\_2 All API calls belonging to configuration class 2 are available.

NVM\_API\_CONFIG\_CLASS\_3 All API calls belonging to configuration class 3 are available.

**Pre-compile time** X All Variants

**Description** Preprocessor switch to enable some API calls which are related to NVM API

**Link time** –

**Post-build time** –

173 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-172-0"></span>configuration classes.

**Parameter Name Multiplicity ECUC ID**

[NvMDevErrorDetect](#page-175-0) 1 [\[ECUC\\_NvM\\_00495\]](#page-175-1) [NvMDynamicConfiguration](#page-175-2) 1 [\[ECUC\\_NvM\\_00497\]](#page-175-3) [NvMJobPrioritization](#page-176-0) 1 [\[ECUC\\_NvM\\_00498\]](#page-176-1) [NvMMainFunctionPeriod](#page-176-2) 1 [\[ECUC\\_NvM\\_00555\]](#page-176-3) [NvMMultiBlockCallback](#page-177-0) 0..1 [\[ECUC\\_NvM\\_00500\]](#page-177-1) [NvMPollingMode](#page-177-2) 1 [\[ECUC\\_NvM\\_00501\]](#page-177-3) [NvMRepeatMirrorOperations](#page-178-0) 1 [\[ECUC\\_NvM\\_00518\]](#page-178-1) [NvMSetRamBlockStatusApi](#page-178-2) 1 [\[ECUC\\_NvM\\_00502\]](#page-178-3) [NvMSizeImmediateJobQueue](#page-178-4) 0..1 [\[ECUC\\_NvM\\_00503\]](#page-178-5) [NvMSizeStandardJobQueue](#page-179-0) 1 [\[ECUC\\_NvM\\_00504\]](#page-179-1) [NvMVersionInfoApi](#page-179-2) 1 [\[ECUC\\_NvM\\_00505\]](#page-179-3) [NvMBufferAlignmentValue](#page-180-0) 1 [\[ECUC\\_NvM\\_00573\]](#page-180-1) [NvMEcucPartitionRef](#page-180-2) 1..\* [\[ECUC\\_NvM\\_00565\]](#page-180-3) [NvMMasterEcucPartitionRef](#page-181-2) 0..1 [\[ECUC\\_NvM\\_00566\]](#page-181-3)

**Included Parameters**

**No Included Containers**

**Parameter Name** NvMApiConfigClass **Parent Container** [NvMCommon](#page-171-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Class** d

**Range**

c

<span id="page-173-1"></span>**[ECUC\_NvM\_00550] Definition of EcucBooleanParamDef NvMBswMMultiBlock**

**Description** This parameter specifies whether BswM is informed about the current status of the

canceled False: do not inform BswM at all

**Post-build time** –

<span id="page-173-3"></span>**[ECUC\_NvM\_00492] Definition of EcucIntegerParamDef NvMCompiledConfigId** d

**Pre-compile time** X All Variants

**Description** Configuration ID regarding the NV memory layout. This configuration ID shall be

**Link time** –

**Post-build time** –

<span id="page-173-5"></span>**[ECUC\_NvM\_00493] Definition of EcucIntegerParamDef NvMCrcNumOfBytes** d

5

174 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Description** If CRC is configured for at least one NVRAM block, this parameter defines the

True: call BswM\_NvM\_CurrentJobMode if ReadAll and WriteAll are started, finished,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-173-2"></span>published as e.g. a SW-C shall have the possibility to write it to NV memory.

<span id="page-173-4"></span>maximum number of bytes which shall be processed within one cycle of job processing.

**JobStatusInformation** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Parent Container** [NvMCommon](#page-171-2)

**Type** EcucBooleanParamDef

**Parameter Name** NvMCompiledConfigId

**Type** EcucIntegerParamDef

**Parent Container** [NvMCommon](#page-171-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** NvMCrcNumOfBytes **Parent Container** [NvMCommon](#page-171-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** –

**Range** 1 .. 65535

**Value Configuration Class**

**Parameter Name** NvMBswMMultiBlockJobStatusInformation

<span id="page-173-0"></span>multiblock job.

4

**Post-build time** –

<span id="page-174-1"></span>**[ECUC\_NvM\_00572] Definition of EcucIntegerParamDef NvMCsmRetryCounter**

**Description** This value specifies the number of CSM encryption/decryption job retry attempts.

the configured NvMCsmRetryCounter times.

**Link time** –

**Post-build time** –

<span id="page-174-3"></span>**[ECUC\_NvM\_00494] Definition of EcucIntegerParamDef NvMDatasetSelection**

**Description** Defines the number of least significant bits which shall be used to address a certain

5

175 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-174-0"></span>CSM jobs for block reading and writing may fail (e.g. module busy, queue full, ...). To not directly abort the read/write with an error status, the NvM will retry the CSM job for

<span id="page-174-2"></span>dataset of a NVRAM block within the interface to the memory hardware abstraction. 0..8: Number of bits which are used for dataset or redundant block addressing. 0: No dataset or redundant NVRAM blocks are configured at all, no selection bits

1: In case of redundant NVRAM blocks are configured, but no dataset NVRAM blocks.

Configuring 0 means: no retry behavior; job will be aborted directly.

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMCsmRetryCounter

**Type** EcucIntegerParamDef

**Parameter Name** NvMDatasetSelectionBits

**Type** EcucIntegerParamDef

required.

**Parent Container** [NvMCommon](#page-171-2)

**Multiplicity** 1

**Range** 0 .. 8

**Parent Container** [NvMCommon](#page-171-2)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

c

d

c

**Bits** d

4

**Post-build time** –

<span id="page-175-1"></span>**[ECUC\_NvM\_00495] Definition of EcucBooleanParamDef NvMDevErrorDetect** d

<span id="page-175-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-175-3"></span>**[ECUC\_NvM\_00497] Definition of EcucBooleanParamDef NvMDynamicConfigu-**

**Description** Preprocessor switch to enable the dynamic configuration management handling by the

configuration management handling disabled.

true: Dynamic configuration management handling enabled. false: Dynamic

**Link time** X VARIANT-LINK-TIME

This parameter affects all NvM processing related to Block with ID 1 and all processing related to Resistant to Changed Software. If the Dynamic Configuration is disabled,

<span id="page-175-2"></span>NvM\_ReadAll request.

Block 1 cannot be used by NvM.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

176 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

MANAGEMENT\_TYPE

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: MemHwA, NVM\_NVRAM\_BLOCK\_IDENTIFIER, NVM\_BLOCK\_

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMDevErrorDetect **Parent Container** [NvMCommon](#page-171-2)

**Type** EcucBooleanParamDef

**Parameter Name** NvMDynamicConfiguration

**Type** EcucBooleanParamDef

**Parent Container** [NvMCommon](#page-171-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**ration** d

4

<span id="page-176-1"></span>**[ECUC\_NvM\_00498] Definition of EcucBooleanParamDef NvMJobPrioritization** d

<span id="page-176-0"></span>true: Job prioritization handling enabled. false: Job prioritization handling disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** –

<span id="page-176-2"></span>**Post-build time** –

**Description** The period between successive calls to the main function in seconds.

**Link time** –

**Post-build time** –

177 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-176-3"></span>**[ECUC\_NvM\_00555] Definition of EcucFloatParamDef NvMMainFunctionPeriod** d

**Pre-compile time** X All Variants

**Description** Preprocessor switch to enable job prioritization handling

**Scope / Dependency** scope: local

**Parameter Name** NvMJobPrioritization **Parent Container** [NvMCommon](#page-171-2)

**Type** EcucBooleanParamDef

**Parameter Name** NvMMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [NvMCommon](#page-171-2)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

<span id="page-177-1"></span>**[ECUC\_NvM\_00500] Definition of EcucFunctionNameDef NvMMultiBlockCall-**

**Description** Entry address of the common callback routine which shall be invoked on termination of each asynchronous multi block request

**Post-build time** –

**Post-build time** –

<span id="page-177-3"></span>**[ECUC\_NvM\_00501] Definition of EcucBooleanParamDef NvMPollingMode** d

disabled, callback function usage enabled.

**Post-build time** –

178 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Description** Preprocessor switch to enable/disable the polling mode in the NVRAM Manager and at

<span id="page-177-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-177-2"></span>the same time disable/enable the callback functions useable by lower layers true: Polling mode enabled, callback function usage disabled. false: Polling mode

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**back** d

**Parameter Name** NvMMultiBlockCallback

**Type** EcucFunctionNameDef

**Parent Container** [NvMCommon](#page-171-2)

**Scope / Dependency** scope: local

**Parameter Name** NvMPollingMode **Parent Container** [NvMCommon](#page-171-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-178-1"></span>**[ECUC\_NvM\_00518] Definition of EcucIntegerParamDef NvMRepeatMirrorOpera-**

<span id="page-178-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-178-2"></span>true: API NvM\_SetRamBlockStatus enabled. false: API NvM\_SetRamBlockStatus

JOB\_PRIORITIZATION is switched OFF this parameter shall be out of scope.

**Description** Defines the number of retries to let the application copy data to or from the NvM module's mirror before postponing the current job.

**Post-build time** –

**Description** Preprocessor switch to enable the API NvM\_SetRamBlockStatus.

disabled.

<span id="page-178-3"></span>**[ECUC\_NvM\_00502] Definition of EcucBooleanParamDef NvMSetRamBlockSta-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-178-5"></span>**[ECUC\_NvM\_00503] Definition of EcucIntegerParamDef NvMSizeImmediateJob**

**Description** Defines the number of queue entries for the immediate priority job queue. If NVM\_

<span id="page-178-4"></span>5

179 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**tions** d

c

c

**Queue** d

**tusApi** d

**Parameter Name** NvMRepeatMirrorOperations

**Parent Container** [NvMCommon](#page-171-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-171-2)

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-171-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** NvMSetRamBlockStatusApi

**Type** EcucBooleanParamDef

**Parameter Name** NvMSizeImmediateJobQueue

4

**Post-build time** –

**Post-build time** –

**Description** Defines the number of queue entries for the standard job queue.

**Post-build time** –

<span id="page-179-3"></span>**[ECUC\_NvM\_00505] Definition of EcucBooleanParamDef NvMVersionInfoApi** d

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

5

180 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

true: Version info API enabled. false: Version info API disabled.

<span id="page-179-2"></span>information].

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-179-0"></span>dependency: NVM\_JOB\_PRIORITIZATION

<span id="page-179-1"></span>**[ECUC\_NvM\_00504] Definition of EcucIntegerParamDef NvMSizeStandardJob**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [NvMCommon](#page-171-2)

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** NvMVersionInfoApi **Parent Container** [NvMCommon](#page-171-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** NvMSizeStandardJobQueue

**Type** EcucIntegerParamDef

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Queue** d

4

<span id="page-180-1"></span>**[ECUC\_NvM\_00573] Definition of EcucChoiceReferenceDef NvMBufferAlignment**

**Description** Parameter determines the alignment of the start address that NvM buffers need to

**Link time** –

**Post-build time** –

<span id="page-180-3"></span>**[ECUC\_NvM\_00565] Definition of EcucReferenceDef NvMEcucPartitionRef** d

**Description** Maps the NvM to one or multiple ECUC partitions to make its C-APIs available in the

**Link time** –

**Post-build time** –

181 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Value shall be inherited from EaBufferAlignmentValue or FeeBufferAlignmentValue.

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** NvMBufferAlignmentValue

<span id="page-180-0"></span>have.

**Type** Choice reference to [ EaGeneral, FeeGeneral ]

**Tags:** atp.Status=draft

<span id="page-180-2"></span>according partition.

**Parent Container** [NvMCommon](#page-171-2)

**Scope / Dependency** scope: ECU

**Parameter Name** NvMEcucPartitionRef **Parent Container** [NvMCommon](#page-171-2)

**Type** Reference to EcucPartition

**Multiplicity** 1..\*

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

c

d

c

c

**Value**

*Status:* DRAFT

<span id="page-181-3"></span>**[ECUC\_NvM\_00566] Definition of EcucReferenceDef NvMMasterEcucPartition**

**Description** Maps the NvM master to zero or one ECUC partition to assign the master functionality

**Pre-compile time** X All Variants

where the NvM is mapped to.

**Link time** –

**Post-build time** –

**[SWS\_NvM\_CONSTR\_00974]** dThe ECUC partition referenced by NvMMasterEcuc PartitionRef shall be within the subset of the ECUC partitions referenced by NvMEcuc

**[SWS\_NvM\_CONSTR\_00975]** dIf NvMEcucPartitionRef references one or more ECUC partitions, NvMMasterEcucPartitionRef shall have a multiplicity of one and ref-

<span id="page-181-4"></span>**[ECUC\_NvM\_00061] Definition of EcucParamConfContainerDef NvMBlockDe-**

**Description** Container for a management structure to configure the composition of a given NVRAM

condensed in the NVRAM block descriptor table.

5

182 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Parameter Name Multiplicity ECUC ID**

[NvMBlockCrcType](#page-183-0) 0..1 [\[ECUC\\_NvM\\_00476\]](#page-183-1) [NvMBlockHeaderInclude](#page-184-0) 0..1 [\[ECUC\\_NvM\\_00554\]](#page-184-1) [NvMBlockJobPriority](#page-184-2) 1 [\[ECUC\\_NvM\\_00477\]](#page-184-3) [NvMBlockManagementType](#page-185-0) 1 [\[ECUC\\_NvM\\_00062\]](#page-185-1)

<span id="page-181-1"></span>Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are

<span id="page-181-2"></span>to a certain core. The ECUC partition referenced is a subset of the ECUC partitions

**Parameter Name** NvMMasterEcucPartitionRef

**Type** Reference to EcucPartition

erence one of these ECUC partitions as well.c

**Container Name** NvMBlockDescriptor

<span id="page-181-0"></span>**10.2.3 NvMBlockDescriptor**

**Parent Container** [NvM](#page-171-3)

**Configuration Parameters**

**Included Parameters**

**Parent Container** [NvMCommon](#page-171-2)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Value Configuration Class**

**Ref** d

c

PartitionRef.c

**scriptor** d

4

**Parameter Name Multiplicity ECUC ID**

[NvMBlockUseAutoValidation](#page-185-2) 1 [\[ECUC\\_NvM\\_00557\]](#page-185-3) [NvMBlockUseCompression](#page-186-0) 1 [\[ECUC\\_NvM\\_00563\]](#page-186-1) [NvMBlockUseCrc](#page-186-2) 1 [\[ECUC\\_NvM\\_00036\]](#page-186-3) [NvMBlockUseCRCCompMechanism](#page-187-0) 1 [\[ECUC\\_NvM\\_00556\]](#page-187-1) [NvMBlockUsePort](#page-187-2) 1 [\[ECUC\\_NvM\\_00559\]](#page-187-3) [NvMBlockUseSetRamBlockStatus](#page-188-0) 1 [\[ECUC\\_NvM\\_00552\]](#page-188-1) [NvMBlockUseSyncMechanism](#page-188-2) 1 [\[ECUC\\_NvM\\_00519\]](#page-188-3) [NvMBlockWriteProt](#page-188-4) 1 [\[ECUC\\_NvM\\_00033\]](#page-188-5) [NvMBswMBlockStatusInformation](#page-189-0) 1 [\[ECUC\\_NvM\\_00551\]](#page-189-1) [NvMCalcRamBlockCrc](#page-189-2) 0..1 [\[ECUC\\_NvM\\_00119\]](#page-189-3) [NvMMaxNumOfReadRetries](#page-190-0) 1 [\[ECUC\\_NvM\\_00533\]](#page-190-1) [NvMMaxNumOfWriteRetries](#page-190-2) 1 [\[ECUC\\_NvM\\_00499\]](#page-190-3) [NvMNvBlockBaseNumber](#page-191-0) 1 [\[ECUC\\_NvM\\_00478\]](#page-191-1) [NvMNvBlockLength](#page-191-2) 1 [\[ECUC\\_NvM\\_00479\]](#page-191-3) [NvMNvBlockNum](#page-192-0) 1 [\[ECUC\\_NvM\\_00480\]](#page-192-1) [NvMNvramBlockIdentifier](#page-192-2) 1 [\[ECUC\\_NvM\\_00481\]](#page-192-3) [NvMNvramDeviceId](#page-193-0) 1 [\[ECUC\\_NvM\\_00035\]](#page-193-1) [NvMRamBlockDataAddress](#page-193-2) 0..1 [\[ECUC\\_NvM\\_00482\]](#page-193-3) [NvMReadRamBlockFromNvCallback](#page-194-0) 0..1 [\[ECUC\\_NvM\\_00521\]](#page-194-1) [NvMResistantToChangedSw](#page-194-2) 1 [\[ECUC\\_NvM\\_00483\]](#page-194-3) [NvMRomBlockDataAddress](#page-195-0) 0..1 [\[ECUC\\_NvM\\_00484\]](#page-195-1) [NvMRomBlockNum](#page-195-2) 1 [\[ECUC\\_NvM\\_00485\]](#page-195-3) [NvMSelectBlockForFirstInitAll](#page-196-0) 0..1 [\[ECUC\\_NvM\\_00558\]](#page-196-1) [NvMSelectBlockForReadAll](#page-196-2) 0..1 [\[ECUC\\_NvM\\_00117\]](#page-196-3) [NvMSelectBlockForWriteAll](#page-197-0) 0..1 [\[ECUC\\_NvM\\_00549\]](#page-197-1) [NvMStaticBlockIDCheck](#page-197-2) 1 [\[ECUC\\_NvM\\_00532\]](#page-197-3) [NvMWriteBlockOnce](#page-198-0) 1 [\[ECUC\\_NvM\\_00072\]](#page-198-1) [NvMWriteRamBlockToNvCallback](#page-198-2) 0..1 [\[ECUC\\_NvM\\_00520\]](#page-198-3) [NvMWriteVerification](#page-199-0) 1 [\[ECUC\\_NvM\\_00534\]](#page-199-1) [NvMWriteVerificationDataSize](#page-199-2) 1 [\[ECUC\\_NvM\\_00538\]](#page-199-3) [NvMBlockCipheringRef](#page-199-4) 0..1 [\[ECUC\\_NvM\\_00567\]](#page-199-5) [NvMBlockEcucPartitionRef](#page-200-1) 1 [\[ECUC\\_NvM\\_00564\]](#page-200-2)

**Included Parameters**

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[NvMInitBlockCallback](#page-201-0) 0..1 The presence of this container indicates, that a block specific

5

183 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

with default data.

will call this function.

an port PNIB\_{Block}.

callback routine is called if no ROM data is available for initialization of the NVRAM block. If the container is not present, no callback routine is called for initialization of the NVRAM block

In case the container has a NvMInitBlockCallbackFnc, the NvM

In case there is no NvMInitBlockCallbackFnc, the NvM will have

callback routine which shall be invoked on termination of each asynchronous single block request [\[SWS\\_NvM\\_00113\]](#page-140-1) If the container is not present, no callback routine is called..

In case the container has a NvMSingleBlockCallbackFnc, the Nv

In case there is no NvMSingleBlockCallbackFnc, the NvM will

4

[NvMSingleBlockCallback](#page-202-1) 0..1 The presence of this container indicates, that the block specific

[NvMTargetBlockReference](#page-203-2) 1 This parameter is just a container for the parameters for EA and FEE

<span id="page-183-1"></span>**[ECUC\_NvM\_00476] Definition of EcucEnumerationParamDef NvMBlockCrcType**

**Description** Defines CRC data width for the NVRAM block. Default: NVM\_CRC16, i.e. CRC16 will be used if NVM\_BLOCK\_USE\_CRC==true

**Post-build time** –

**Post-build time** –

184 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

M will call this function.

have an port PNJF\_{Block}.

<span id="page-183-0"></span>NVM\_CRC16 (Default) CRC16 will be used if NVM\_BLOCK\_ USE\_CRC==true. NVM\_CRC32 CRC32 is selected for this NVRAM block if NVM\_

NVM\_CRC8 CRC8 is selected for this NVRAM block if NVM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_USE\_CRC, NVM\_CALC\_RAM\_BLOCK\_CRC

BLOCK\_USE\_CRC==true.

BLOCK\_USE\_CRC==true.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** NvMBlockCrcType **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

c

d

**Range**

c

<span id="page-184-1"></span>**[ECUC\_NvM\_00554] Definition of EcucStringParamDef NvMBlockHeaderInclude**

**Description** Defines the header file where the owner of the NVRAM block has the declarations of

**Post-build time** –

<span id="page-184-2"></span>**Post-build time** –

**Description** Defines the job priority for a NVRAM block (0 = Immediate priority).

**Post-build time** –

185 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-184-3"></span>**[ECUC\_NvM\_00477] Definition of EcucIntegerParamDef NvMBlockJobPriority** d

<span id="page-184-0"></span>the permanent RAM data block, ROM data block (if configured) and the callback function prototype for each configured callback. If no permanent RAM block, ROM block or callback functions are configured then this configuration parameter shall be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name** NvMBlockHeaderInclude **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** NvMBlockJobPriority **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

ignored.

d

c

c

<span id="page-185-1"></span>**[ECUC\_NvM\_00062] Definition of EcucEnumerationParamDef NvMBlockManage-**

<span id="page-185-0"></span>NVM\_BLOCK\_DATASET NVRAM block is configured to be of dataset type. NVM\_BLOCK\_NATIVE NVRAM block is configured to be of native type.

NVM\_BLOCK\_REDUNDANT NVRAM block is configured to be of redundant type.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Defines the block management type for the NVRAM block.[\[SWS\\_NvM\\_00137\]](#page-30-3)

**Post-build time** –

<span id="page-185-3"></span>**[ECUC\_NvM\_00557] Definition of EcucBooleanParamDef NvMBlockUseAutoVal-**

<span id="page-185-2"></span>true: if auto validation mechanism is used, false: otherwise

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Defines whether the RAM Block shall be auto validated during shutdown phase.

**Post-build time** –

186 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**mentType** d

**Range**

c

c

**idation** d

**Parameter Name** NvMBlockManagementType **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucEnumerationParamDef

**Parameter Name** NvMBlockUseAutoValidation **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-186-1"></span>**[ECUC\_NvM\_00563] Definition of EcucBooleanParamDef NvMBlockUseCom-**

**Description** Defines whether the data is compressed before written. true: data compression

**Post-build time** –

<span id="page-186-3"></span>**[ECUC\_NvM\_00036] Definition of EcucBooleanParamDef NvMBlockUseCrc** d

**Description** Defines CRC usage for the NVRAM block, i.e. memory space for CRC is reserved in

**Post-build time** –

187 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-186-2"></span>RAM and NV memory.

of immediate priority.

NVRAM block.

**Tags:** atp.Status=draft

<span id="page-186-0"></span>activated (takes more time to read and write) false: no compression

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: CRC will be used for this NVRAM block. false: CRC will not be used for this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

Note: Configuring CRC for a block with immediate priority is not recommended, since the CRC calculation may extend over more than one NvM main function and this could increase the time of writing the immediate data significantly, thus defeating the purpose

**pression**

d

c

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMBlockUseCrc **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** NvMBlockUseCompression **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

<span id="page-187-1"></span>**[ECUC\_NvM\_00556] Definition of EcucBooleanParamDef NvMBlockUseCRC-**

**Description** Defines whether the CRC of the RAM Block shall be compared during a write job with

**Post-build time** –

dependency: False if NvMBlockUseCrc = False

<span id="page-187-3"></span>**[ECUC\_NvM\_00559] Definition of EcucBooleanParamDef NvMBlockUsePort** d

**Post-build time** –

**Post-build time** –

188 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

true: if compare mechanism is used, false: otherwise

<span id="page-187-0"></span>the CRC which was calculated during the last successful read or write job.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-187-2"></span>• the port with interface 'NvMMirror' for synchronization mechanism callbacks are generated if the parameter NvMBlockUseSyncMechanism is configured TRUE; • the port with interface 'NvMNotifyInitBlock' for initialization block callback is generated if NvMInitBlockCallback parameter is configured (independent of the

• the port with interface 'NvMNotifyJobFinished' for single block callback is generated if NvMSingleBlockCallback parameter is configured (independent of the content); • the port with interface 'NvMAdmin' for SetBlockProtection operation is generated.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**CompMechanism** d

**Multiplicity** 1

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMBlockUsePort **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Description** If this parameter is true it defines whether:

content);

**Parameter Name** NvMBlockUseCRCCompMechanism

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

<span id="page-188-1"></span>**[ECUC\_NvM\_00552] Definition of EcucBooleanParamDef NvMBlockUseSetRam**

<span id="page-188-0"></span>Note: If NvMSetRamBlockStatusApi is disabled this configuration parameter shall be

true: calling of NvMSetRamBlockStatus for this RAM block shall set the status of the

false: calling of NvMSetRamBlockStatus for this RAM block shall be ignored.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-188-2"></span>routines for transferring data to and from NvM module's RAM mirror is used for NV

block. true if synchronization mechanism is used, false otherwise.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: Initial block write protection is enabled. false: Initial block write protection is

**Description** Defines if NvMSetRamBlockStatusApi shall be used for this block or not.

**Post-build time** –

<span id="page-188-3"></span>**[ECUC\_NvM\_00519] Definition of EcucBooleanParamDef NvMBlockUseSync**

**Description** Defines whether an explicit synchronization mechanism with a RAM mirror and callback

**Post-build time** –

<span id="page-188-5"></span>**[ECUC\_NvM\_00033] Definition of EcucBooleanParamDef NvMBlockWriteProt** d

<span id="page-188-4"></span>5

189 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**BlockStatus** d

**Parameter Name** NvMBlockUseSetRamBlockStatus

ignored.

RAM block.

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMBlockUseSyncMechanism

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMBlockWriteProt **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Description** Defines an initial write protection of the NV block

disabled.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Mechanism** d

c

c

4

**Post-build time** –

<span id="page-189-1"></span>**[ECUC\_NvM\_00551] Definition of EcucBooleanParamDef NvMBswMBlockStatus**

**Description** This parameter specifies whether BswM is informed about the current status of the

**Post-build time** –

<span id="page-189-3"></span>**[ECUC\_NvM\_00119] Definition of EcucBooleanParamDef NvMCalcRamBlockCrc**

**Description** Defines CRC (re)calculation for the permanent RAM block or NVRAM blocks which are configured to use explicit synchronization mechanism.

(re)calculated for this permanent RAM block.

**Post-build time** –

5

190 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

True: Call BswM\_NvM\_CurrentBlockMode on changes False: Don't inform BswM at all

<span id="page-189-2"></span>true: CRC will be (re)calculated for this permanent RAM block. false: CRC will not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Information** d

c

c

d

**Type** EcucBooleanParamDef

**Parameter Name** NvMBswMBlockStatusInformation

<span id="page-189-0"></span>specified block.

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMCalcRamBlockCrc **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

<span id="page-190-1"></span>**[ECUC\_NvM\_00533] Definition of EcucIntegerParamDef NvMMaxNumOfReadRe-**

**Post-build time** –

<span id="page-190-0"></span>dependency: NVM\_BLOCK\_USE\_CRC

**Post-build time** –

**Description** Defines the maximum number of write retries for a NVRAM block with

WriteAll and NvM\_WriteBlock.

**Post-build time** –

191 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-190-3"></span>**[ECUC\_NvM\_00499] Definition of EcucIntegerParamDef NvMMaxNumOfWriteRe-**

**Value Configuration Class**

c

c

c

**tries** d

**tries** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMMaxNumOfWriteRetries **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Parameter Name** NvMMaxNumOfReadRetries **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Description** Defines the maximum number of read retries.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-190-2"></span>[\[ECUC\\_NvM\\_00061\]](#page-181-4). Regardless of configuration a consistency check (and maybe write retries) are always forced for each block which is processed by the request NvM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-191-1"></span>**[ECUC\_NvM\_00478] Definition of EcucIntegerParamDef NvMNvBlockBaseNum-**

**Description** Configuration parameter to perform the link between the NVM\_NVRAM\_BLOCK\_

Fee]BlockNumber >> NvMDatasetSelectionBits

**Post-build time** –

<span id="page-191-3"></span>**[ECUC\_NvM\_00479] Definition of EcucIntegerParamDef NvMNvBlockLength** d

in the value attribute afterwards.

**Post-build time** –

192 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

bits. (ref. to chapter 7.1.2.1).

<span id="page-191-0"></span>IDENTIFIER used by the SW-Cs and the FEE\_BLOCK\_NUMBER expected by the memory abstraction modules. The parameter value equals the FEE\_BLOCK\_ NUMBER or EA\_BLOCK\_NUMBER shifted to the right by NvMDatasetSelectionBits

Calculation Formula: value = TargetBlockReference.[Ea/Fee]BlockConfiguration.[Ea/

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-191-2"></span>Note: The implementer can add the attribute 'withAuto' to the parameter definition which indicates that the length can be calculated by the generator automatically (e.g. by using a parser that searches and analyzes the data structure corresponding to the block). When 'withAuto' is set to 'true' for this parameter definition the 'isAutoValue' can be set to 'true'. If 'isAutoValue' is set to 'true' the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and stored

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: FEE\_BLOCK\_NUMBER, EA\_BLOCK\_NUMBER

**ber** d

c

c

**Parameter Name** NvMNvBlockBaseNumber **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65534

**Scope / Dependency** scope: local

**Parameter Name** NvMNvBlockLength **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Description** Defines the NV block data length in bytes.

<span id="page-192-1"></span>**[ECUC\_NvM\_00480] Definition of EcucIntegerParamDef NvMNvBlockNum** d

**Description** Defines the number of multiple NV blocks in a contiguous area according to the given

**Post-build time** –

**Description** Identification of a NVRAM block via a unique block identifier.

view)

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE

<span id="page-192-3"></span>**[ECUC\_NvM\_00481] Definition of EcucIntegerParamDef NvMNvramBlockIdenti-**

<span id="page-192-2"></span>Implementation Type: NvM\_BlockIdType.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

dependency: NVM\_DATASET\_SELECTION\_BITS

193 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

min = 2 max = 2ˆ(16- NVM\_DATASET\_SELECTION\_BITS)-1

**Pre-compile time** X All Variants

Reserved NVRAM block IDs: 0 -> to derive multi block request results via NvM\_Get ErrorStatus 1 -> redundant NVRAM block which holds the configuration ID (generation tool should check that this block is correctly configured from type,CRC and size point of

1-255 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

2 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

DATASET. The actual range is limited according to SWS\_NvM\_00444.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-192-0"></span>block management type.

NATIVE

REDUNDANT

**Parameter Name** NvMNvBlockNum **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**fier** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 2 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** NvMNvramBlockIdentifier **Parent Container** [NvMBlockDescriptor](#page-181-1)

<span id="page-193-1"></span>**[ECUC\_NvM\_00035] Definition of EcucIntegerParamDef NvMNvramDeviceId** d

<span id="page-193-0"></span>Calculation Formula: value = TargetBlockReference.[Ea/Fee]DeviceIndex

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-193-2"></span>If this is not configured, no permanent RAM data block is available for the selected

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: EA\_DEVICE\_INDEX, FEE\_DEVICE\_INDEX

<span id="page-193-3"></span>**[ECUC\_NvM\_00482] Definition of EcucStringParamDef NvMRamBlockDataAd-**

**Description** Defines the NVRAM device ID where the NVRAM block is located.

**Post-build time** –

**Parameter Name** NvMNvramDeviceId **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**dress** d

**Range** 0 .. 1 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** NvMRamBlockDataAddress **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucStringParamDef

**Description** Defines the start address of the RAM block data.

block management type.

**Post-build time** –

**Post-build time** –

194 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-194-1"></span>**[ECUC\_NvM\_00521] Definition of EcucFunctionNameDef NvMReadRamBlock**

**Description** Entry address of a block specific callback routine which shall be called in order to let

**Post-build time** –

**Post-build time** –

<span id="page-194-3"></span>**[ECUC\_NvM\_00483] Definition of EcucBooleanParamDef NvMResistantTo**

**Description** Defines whether a NVRAM block shall be treated resistant to configuration changes or

and corrupted data.

resistant to changed software.

**Post-build time** –

195 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

type: Std\_ReturnType

be called again

<span id="page-194-0"></span>the application copy data from the NvM module's mirror to RAM block. Implementation

E\_OK: copy was successful E\_NOT\_OK: copy was not successful, callback routine to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-194-2"></span>not. If there is no default data available at configuration time then the application shall be responsible for providing the default initialization data. In this case the application has to use NvM\_GetErrorStatus()to be able to distinguish between first initialization

true: NVRAM block is resistant to changed software. false: NVRAM block is not

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**FromNvCallback** d

**Parameter Name** NvMReadRamBlockFromNvCallback

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** NvMResistantToChangedSw

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**ChangedSw** d

c

c

<span id="page-195-1"></span>**[ECUC\_NvM\_00484] Definition of EcucStringParamDef NvMRomBlockDataAd-**

**Post-build time** –

**Post-build time** –

<span id="page-195-3"></span>**[ECUC\_NvM\_00485] Definition of EcucIntegerParamDef NvMRomBlockNum** d

**Description** Defines the number of multiple ROM blocks in a contiguous area according to the given

**Post-build time** –

196 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-195-2"></span>block management type.

NATIVE

REDUNDANT

<span id="page-195-0"></span>If not configured, no ROM block is available for the selected block management type.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

0-254 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

0-1 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_

DATASET. The actual range is limited according to SWS\_NvM\_00444.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE, NVM\_NV\_BLOCK\_NUM

**dress** d

**Parameter Name** NvMRomBlockDataAddress **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** NvMRomBlockNum **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Description** Defines the start address of the ROM block data.

<span id="page-196-1"></span>**[ECUC\_NvM\_00558] Definition of EcucBooleanParamDef NvMSelectBlockFor**

**Description** Defines whether a block will be processed or not by NvM\_FirstInitAll. A block can be

TRUE: block will be processed by NvM\_FirstInitAll FALSE: block will not be processed by NvM\_FirstInitAll

**Post-build time** –

**Post-build time** –

<span id="page-196-3"></span>**[ECUC\_NvM\_00117] Definition of EcucBooleanParamDef NvMSelectBlockFor**

**Description** Defines whether a NVRAM block shall be processed during NvM\_ReadAll or not. This

synchronization mechanism.

be processed by NvM\_ReadAll

**Post-build time** –

**Post-build time** –

5

197 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-196-0"></span>configured to be processed even if it doesn't have permanent RAM and/or explicit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-196-2"></span>configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are configured to use explicit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: NVRAM block shall be processed by NvM\_ReadAll false: NVRAM block shall not

**FirstInitAll** d

**Parameter Name** NvMSelectBlockForFirstInitAll

synchronization.

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** NvMSelectBlockForReadAll **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**ReadAll** d

4

dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

<span id="page-197-1"></span>**[ECUC\_NvM\_00549] Definition of EcucBooleanParamDef NvMSelectBlockFor**

**Description** Defines whether a NVRAM block shall be processed during NvM\_WriteAll or not. This

synchronization mechanism.

be processed by NvM\_WriteAll

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

198 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

<span id="page-197-3"></span>**[ECUC\_NvM\_00532] Definition of EcucBooleanParamDef NvMStaticBlockID-**

<span id="page-197-0"></span>configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are configured to use explicit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-197-2"></span>false: Static Block ID check is disabled. true: Static Block ID check is enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

true: NVRAM block shall be processed by NvM\_WriteAll false: NVRAM block shall not

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** NvMStaticBlockIDCheck **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Description** Defines if the Static Block ID check is enabled.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Check** d

**Parameter Name** NvMSelectBlockForWriteAll **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

c

**WriteAll** d

4

<span id="page-198-1"></span>**[ECUC\_NvM\_00072] Definition of EcucBooleanParamDef NvMWriteBlockOnce** d

**Description** Defines write protection after first write. The NVRAM manager sets the write protection

**Post-build time** –

<span id="page-198-3"></span>**[ECUC\_NvM\_00520] Definition of EcucFunctionNameDef NvMWriteRamBlockTo**

**Description** Entry address of a block specific callback routine which shall be called in order to let

**Post-build time** –

**Post-build time** –

199 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

type: Std\_ReturnType

be called again

and it is detected as valid and consistent during a read for it. true: Defines write protection after first write is enabled. false: Defines write protection after first write is disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-198-2"></span>the application copy data from RAM block to NvM module's mirror. Implementation

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

E\_OK: copy was successful E\_NOT\_OK: copy was not successful, callback routine to

<span id="page-198-0"></span>bit either after the NV block was written the first time or if the block was already written

**Scope / Dependency** scope: local

**Parameter Name** NvMWriteBlockOnce **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMWriteRamBlockToNvCallback

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**NvCallback** d

c

c

<span id="page-199-1"></span>**[ECUC\_NvM\_00534] Definition of EcucBooleanParamDef NvMWriteVerification** d

**Post-build time** –

<span id="page-199-3"></span>**[ECUC\_NvM\_00538] Definition of EcucIntegerParamDef NvMWriteVerification**

**Description** Defines the number of bytes to compare in each step when comparing the content of a

<span id="page-199-2"></span>RAM Block and a block read back.

**Post-build time** –

<span id="page-199-5"></span>**[ECUC\_NvM\_00567] Definition of EcucReferenceDef NvMBlockCipheringRef**

If empty, the NvM stores and restore the original user data.

<span id="page-199-4"></span>5

200 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-199-0"></span>false: Write verification is disabled. true: Write Verification is enabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

If configured, NvM encrypt the data before storage and decrypt the data after restoring.

**Parameter Name** NvMWriteVerification **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucBooleanParamDef

**Parameter Name** NvMWriteVerificationDataSize

**Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** NvMBlockCipheringRef **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Description** Reference to ciphering container.

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

c

c

d

**DataSize** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Defines if Write Verification is enabled.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-200-2"></span>**[ECUC\_NvM\_00564] Definition of EcucReferenceDef NvMBlockEcucPartitionRef**

**Description** Maps the NV block to zero or one ECUC partition to limit the access to this NV block.

**Link time** –

**Post-build time** –

**[SWS\_NvM\_CONSTR\_00972]** dThe ECUC partition referenced by NvMBlockEcuc PartitionRef shall be within the subset of the ECUC partitions referenced by NvMEcuc

**[SWS\_NvM\_CONSTR\_00973]** dIf NvMEcucPartitionRef references two or more ECUC partitions, NvMBlockEcucPartitionRef shall have a multiplicity one and refer-

**[ECUC\_NvM\_00561] Definition of EcucParamConfContainerDef NvMInitBlock**

201 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

NvM is mapped to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Key will be located in RAM if this configuration item is not present.

<span id="page-200-1"></span>The ECUC partition referenced is within the subset of the ECUC partitions where the

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Value Configuration Class**

PartitionRef.c

**Callback** d

**Parameter Name** NvMBlockEcucPartitionRef **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Type** Reference to EcucPartition

ence one of these ECUC partitions as well.c

<span id="page-200-0"></span>**10.2.4 NvMInitBlockCallback**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Type** Reference to [NvMBlockCiphering](#page-208-1)

**Container Name** NvMInitBlockCallback **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Parameter Name** NvMInitBlockCallbackFnc **Parent Container** [NvMInitBlockCallback](#page-201-0)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Fnc** d

data.

**Description** The presence of this container indicates, that a block specific callback routine is called

**Post-build time** –

<span id="page-201-2"></span>**[ECUC\_NvM\_00116] Definition of EcucFunctionNameDef NvMInitBlockCallback**

**Description** Entry address of a block specific callback routine which shall be called if no ROM data is available for initialization of the NVRAM block.

NVRAM block with default data.

**Post-build time** –

**Post-build time** –

202 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-201-1"></span>If not configured, no specific callback routine shall be called for initialization of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Parameter Name Multiplicity ECUC ID**

[NvMInitBlockCallbackFnc](#page-201-1) 0..1 [\[ECUC\\_NvM\\_00116\]](#page-201-2)

<span id="page-201-0"></span>if no ROM data is available for initialization of the NVRAM block. If the container is not present, no callback routine is called for initialization of the NVRAM block with default

In case the container has a NvMInitBlockCallbackFnc, the NvM will call this function. In case there is no NvMInitBlockCallbackFnc, the NvM will have an port PNIB\_{Block}.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-202-0"></span>**10.2.5 NvMSingleBlockCallback**

**Container Name** NvMSingleBlockCallback **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Parameter Name** NvMSingleBlockCallbackFnc **Parent Container** [NvMSingleBlockCallback](#page-202-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

PNJF\_{Block}.

**Parameter Name Multiplicity ECUC ID**

[NvMSingleBlockCallbackFnc](#page-202-2) 0..1 [\[ECUC\\_NvM\\_00506\]](#page-202-3)

**Callback** d

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**backFnc** d

**[ECUC\_NvM\_00562] Definition of EcucParamConfContainerDef NvMSingleBlock**

**Description** The presence of this container indicates, that the block specific callback routine which

**Post-build time** –

<span id="page-202-3"></span>**[ECUC\_NvM\_00506] Definition of EcucFunctionNameDef NvMSingleBlockCall-**

**Description** Entry address of the block specific callback routine which shall be invoked on

**Post-build time** –

**Post-build time** –

203 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-202-1"></span>shall be invoked on termination of each asynchronous single block request [\[SWS\\_NvM\\_00113\]](#page-140-1) If the container is not present, no callback routine is called.. In case the container has a NvMSingleBlockCallbackFnc, the NvM will call this function.

In case there is no NvMSingleBlockCallbackFnc, the NvM will have an port

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-202-2"></span>termination of each asynchronous single block request [\[SWS\\_NvM\\_00113\]](#page-140-1).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-203-0"></span>**10.2.6 NvMTargetBlockReference**

<span id="page-203-2"></span>**Choice Container Name** NvMTargetBlockReference **Parent Container** [NvMBlockDescriptor](#page-181-1)

**Container Name Multiplicity Scope / Dependency** [NvMEaRef](#page-203-3) 0..1 EEPROM Abstraction [NvMFeeRef](#page-204-1) 0..1 Flash EEPROM Emulation

**erence** d

**No Included Parameters**

<span id="page-203-1"></span>**10.2.7 NvMEaRef**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-203-3"></span>**Container Name** NvMEaRef

**Parent Container** [NvMTargetBlockReference](#page-203-2) **Description** EEPROM Abstraction

**Parameter Name** NvMNameOfEaBlock

**Description** reference to EaBlock

**Parent Container** [NvMEaRef](#page-203-3)

**Multiplicity** 1

**Post-Build Variant Value** false

**Container Choices**

c

**[ECUC\_NvM\_00486] Definition of EcucChoiceContainerDef NvMTargetBlockRef-**

**Description** This parameter is just a container for the parameters for EA and FEE

**[ECUC\_NvM\_00487] Definition of EcucParamConfContainerDef NvMEaRef** d

**Parameter Name Multiplicity ECUC ID**

**Type** Symbolic name reference to EaBlockConfiguration

[NvMNameOfEaBlock](#page-203-4) 1 [\[ECUC\\_NvM\\_00488\]](#page-203-5)

<span id="page-203-5"></span>**[ECUC\_NvM\_00488] Definition of EcucReferenceDef NvMNameOfEaBlock** d

<span id="page-203-4"></span>5

204 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

4

<span id="page-204-1"></span>**Post-build time** –

**[ECUC\_NvM\_00489] Definition of EcucParamConfContainerDef NvMFeeRef** d

**Parameter Name Multiplicity ECUC ID**

**Type** Symbolic name reference to FeeBlockConfiguration

[NvMNameOfFeeBlock](#page-204-2) 1 [\[ECUC\\_NvM\\_00490\]](#page-204-3)

<span id="page-204-3"></span>**[ECUC\_NvM\_00490] Definition of EcucReferenceDef NvMNameOfFeeBlock** d

**Post-build time** –

205 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-204-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Value Configuration Class**

<span id="page-204-0"></span>**10.2.8 NvMFeeRef**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Scope / Dependency** scope: local

**Container Name** NvMFeeRef

**Parent Container** [NvMTargetBlockReference](#page-203-2) **Description** Flash EEPROM Emulation

**Parameter Name** NvMNameOfFeeBlock

**Description** reference to FeeBlock

**Parent Container** [NvMFeeRef](#page-204-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-205-0"></span>**10.2.9 NvmDemEventParameterRefs**

**Container Name** NvmDemEventParameterRefs

**ParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** NVM\_E\_HARDWARE **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-205-2"></span>has occured.

**Type** Symbolic name reference to DemEventParameter

c

c

**Parent Container** [NvM](#page-171-3)

**[ECUC\_NvM\_00541] Definition of EcucParamConfContainerDef NvmDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

[NVM\\_E\\_HARDWARE](#page-205-2) 0..1 [\[ECUC\\_NvM\\_00553\]](#page-205-3) [NVM\\_E\\_INTEGRITY\\_FAILED](#page-206-0) 0..1 [\[ECUC\\_NvM\\_00542\]](#page-206-1) [NVM\\_E\\_LOSS\\_OF\\_REDUNDANCY](#page-206-2) 0..1 [\[ECUC\\_NvM\\_00546\]](#page-206-3) [NVM\\_E\\_REQ\\_FAILED](#page-206-4) 0..1 [\[ECUC\\_NvM\\_00543\]](#page-206-5) [NVM\\_E\\_VERIFY\\_FAILED](#page-207-0) 0..1 [\[ECUC\\_NvM\\_00545\]](#page-207-1) [NVM\\_E\\_WRITE\\_PROTECTED](#page-207-2) 0..1 [\[ECUC\\_NvM\\_00548\]](#page-207-3) [NVM\\_E\\_WRONG\\_BLOCK\\_ID](#page-208-2) 0..1 [\[ECUC\\_NvM\\_00544\]](#page-208-3)

<span id="page-205-3"></span>**[ECUC\_NvM\_00553] Definition of EcucReferenceDef NVM\_E\_HARDWARE** d

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

206 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Description** Reference to the DemEventParameter which shall be issued when the hardware error

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

<span id="page-205-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

<span id="page-206-1"></span>**[ECUC\_NvM\_00542] Definition of EcucReferenceDef NVM\_E\_INTEGRITY\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "API request integrity failed" has occurred.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-206-3"></span>**[ECUC\_NvM\_00546] Definition of EcucReferenceDef NVM\_E\_LOSS\_OF\_REDUN-**

**Description** Reference to the DemEventParameter which shall be issued when the error "loss of

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-206-5"></span>**[ECUC\_NvM\_00543] Definition of EcucReferenceDef NVM\_E\_REQ\_FAILED** d

**Description** Reference to the DemEventParameter which shall be issued when the error "API

<span id="page-206-4"></span>5

207 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

request failed" has occurred.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-206-2"></span>redundancy" has occurred.

**Type** Symbolic name reference to DemEventParameter

<span id="page-206-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**FAILED** d

**Parameter Name** NVM\_E\_INTEGRITY\_FAILED **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** NVM\_E\_REQ\_FAILED **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** NVM\_E\_LOSS\_OF\_REDUNDANCY **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**DANCY** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-207-1"></span>**[ECUC\_NvM\_00545] Definition of EcucReferenceDef NVM\_E\_VERIFY\_FAILED** d

**Description** Reference to the DemEventParameter which shall be issued when the error "Write

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-207-3"></span>**[ECUC\_NvM\_00548] Definition of EcucReferenceDef NVM\_E\_WRITE\_PRO-**

**Description** Reference to the DemEventParameter which shall be issued when the error "write

5

208 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-207-2"></span>attempt to NVRAM block with write protection" has occurred.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-207-0"></span>Verification failed" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** NVM\_E\_WRITE\_PROTECTED **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** NVM\_E\_VERIFY\_FAILED **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**TECTED** d

4

<span id="page-208-3"></span>**[ECUC\_NvM\_00544] Definition of EcucReferenceDef NVM\_E\_WRONG\_BLOCK\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "Static Block ID check failed" has occurred.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_NvM\_00568] Definition of EcucParamConfContainerDef NvMBlockCi-**

<span id="page-208-1"></span>5

209 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-208-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**ID** d

c

**phering**

d

*Status:* DRAFT

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-208-0"></span>**10.2.10 NvMBlockCiphering**

**Parent Container** [NvM](#page-171-3)

**Post-Build Variant Multiplicity** false

**Container Name** NvMBlockCiphering

**Description** Container for a chiphering of the Block.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** NVM\_E\_WRONG\_BLOCK\_ID **Parent Container** [NvmDemEventParameterRefs](#page-205-1)

**Type** Symbolic name reference to DemEventParameter

4

<span id="page-209-1"></span>**[ECUC\_NvM\_00569] Definition of EcucIntegerParamDef NvMNvBlockNVRAM-**

**Description** This value specified the block length in case ciphered data is stored in NV RAM - in that

CSM job adds padding information).

**Link time** –

**Post-build time** –

210 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Tags:** atp.Status=draft

<span id="page-209-0"></span>case the plain data length may not match the ciphered data length.

**Pre-compile time** X All Variants

This value needs be filled out, if the ciphering, encryption and decryption, of the data is enabled for this block. It will be used instead of the NvMNvBlockLength to access the

Hint: This value can be equal or bigger than 'NvMNvBlockLength' depending on the characteristics of the referenced CSM Job inside 'NvMNameOfEncryptionJob' (e.g.

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** NvMNvBlockNVRAMDataLength

NV RAM.

**Parent Container** [NvMBlockCiphering](#page-208-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 65535 **Default value** 16 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[NvMNvBlockNVRAMDataLength](#page-209-0) 1 [\[ECUC\\_NvM\\_00569\]](#page-209-1) [NvMCsmDecryptionJobReference](#page-210-0) 1 [\[ECUC\\_NvM\\_00571\]](#page-210-1) [NvMCsmEncryptionJobReference](#page-210-2) 1 [\[ECUC\\_NvM\\_00570\]](#page-210-3)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**DataLength**

*Status:* DRAFT

c

d

c

**Pre-compile time** X All Variants

<span id="page-210-1"></span>**[ECUC\_NvM\_00571] Definition of EcucReferenceDef NvMCsmDecryptionJobRef-**

**Description** This parameter references a CSM decrypt job used to decrypt ciphered data after

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-210-3"></span>**[ECUC\_NvM\_00570] Definition of EcucReferenceDef NvMCsmEncryptionJobRef-**

**Description** This parameter references a CSM encrypt job used to encrypt plain data before writing

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

211 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-210-0"></span>reading it from NV RAM. **Tags:** atp.Status=draft

**erence**

d

c

d

c

**erence**

*Status:* DRAFT

*Status:* DRAFT

**Parameter Name** NvMCsmDecryptionJobReference

**Type** Symbolic name reference to CsmJob

**Parameter Name** NvMCsmEncryptionJobReference

**Type** Symbolic name reference to CsmJob

<span id="page-210-2"></span>it to the NV RAM. **Tags:** atp.Status=draft

**Parent Container** [NvMBlockCiphering](#page-208-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [NvMBlockCiphering](#page-208-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**[SWS\_NvM\_00030]** dBy use of configuration techniques, each application shall be enabled to declare the memory requirements at configuration time. This information shall be useable to assign memory areas and to generate the appropriate interfaces. Wrong memory assignments and conflicts in requirements (sufficient memory not available)

dThe NVRAM memory layout configuration shall have a unique ID. The NvM module shall have a configuration identifier that is a unique property of the memory layout configuration. The ID can be either statically assigned to the configuration or it can be calculated from the configuration properties. This should be supported by a configuration tool. The ID should be changed if the block configuration changes, i.e. if a block is added or removed, or if its size or type is changed. The ID shall be stored together with the data and shall be used in addition to the data checksum to determine

**[SWS\_NvM\_00073]** dThe comparison between the stored configuration ID and the compiled configuration ID shall be done as the first step within the function NvM\_Read

**[SWS\_NvM\_00688]** dIn case of a detected configuration ID mismatch, the behavior of

**[SWS\_NvM\_00052]** dProvide information about used memory resources. The NvM module configuration shall provide information on how many resources of RAM, ROM and NVRAM are used. The configuration tool shall be responsible to provide detailed information about all reserved resources. The format of this information shall be com-

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

212 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

shall be detected at configuration time.c

*Upstream requirements:* [SRS\\_Mem\\_00135](#page-22-16)

the consistency of the NVRAM contents.c

monly used (e.g. MAP file format).c

<span id="page-211-0"></span>**10.3 Published Information**

the NvM module shall be defined by a configurable option.c

<span id="page-211-1"></span>**[SWS\_NvM\_00034]**

All during startup.c

[ref. to doc. [\[2\]](#page-15-4)]

<span id="page-212-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_-

213 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

00321, SRS\_BSW\_00341

dThese requirements are not applicable to this specification.c

00170, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_- 00426, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00375, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00336, SRS\_BSW\_- 00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_- 00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00314, SRS\_BSW\_- 00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_- 00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_-

**[SWS\_NvM\_NA\_00744]**

<span id="page-213-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-213-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-213-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-213-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-213-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-213-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-213-7"></span>**B.1.6 Deleted Constraints in R24-11**

[\[SWS\\_NvM\\_00734\]](#page-149-4) Definition of ClientServerInterface NvMService

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-213-1"></span>**B.1 Traceable item history of this document according to**

**Table B.1: Changed Specification Items in R24-11**

214 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

AUTOSAR CP R24-11

=======================================================================================================================

<span id="page-214-0"></span>**B.2 Traceable item history of this document according to**

[\[SWS\\_NvM\\_00467\]](#page-141-1) Definition of configurable interface NvM\_SingleBlockCallbackFunction [\[SWS\\_NvM\\_00469\]](#page-142-3) Definition of configurable interface NvM\_InitBlockCallbackFunction [\[SWS\\_NvM\\_00539\]](#page-144-2) Definition of configurable interface NvM\_WriteRamBlockToNvm [\[SWS\\_NvM\\_00540\]](#page-144-3) Definition of configurable interface NvM\_ReadRamBlockFromNvm

**Table B.2: Changed Specification Items in R23-11**

5

215 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**AUTOSAR Release R23-11**

<span id="page-214-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-214-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-214-3"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_NvM\\_91004\]](#page-69-2) Definiton of development errors in module NvM

**Number Heading**

**Number Heading**

[SWS\_NvM\_00548] [SWS\_NvM\_00728] [SWS\_NvM\_00729] [SWS\_NvM\_00730] [SWS\_NvM\_00731] [SWS\_NvM\_00732] [SWS\_NvM\_00748] [SWS\_NvM\_00749] [SWS\_NvM\_00750] [SWS\_NvM\_00751] [SWS\_NvM\_00752] [SWS\_NvM\_00753] [SWS\_NvM\_00754] [SWS\_NvM\_00756]

[\[SWS\\_NvM\\_00560\]](#page-36-0) [\[SWS\\_NvM\\_00561\]](#page-37-0) [\[SWS\\_NvM\\_00562\]](#page-37-1)

none

4

**Table B.3: Deleted Specification Items in R23-11**

216 of 216 Document ID 33: AUTOSAR\_CP\_SWS\_NVRAMManager

**Number Heading**

<span id="page-215-0"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-215-1"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-215-2"></span>**B.2.6 Deleted Constraints in R23-11**

[SWS\_NvM\_00757] [SWS\_NvM\_00758] [SWS\_NvM\_00759] [SWS\_NvM\_00797] [SWS\_NvM\_00830] [SWS\_NvM\_00933]

none

none

none