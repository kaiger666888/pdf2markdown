**Document Title** NV Data Handling Guideline

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

Fragmentation

published

• No content changes

• Editorial changes

• Editorial changes

• Initial Release

1 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• Effective utilization of Block

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-11-28 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 810

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Definition of terms and acronyms](#page-5-0) 6

[3 Related Documentation](#page-6-0) 7

[4 Overall mechanisms and concepts](#page-7-0) 8

[4.1 NvM and its features](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1 Basic storage objects](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.1.1 RAM Block](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1.2 ROM Block](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1.3 NV Block](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.1.1.4 Administrative Block](#page-8-3) . . . . . . . . . . . . . . . . . . . 9 [4.1.2 Block Management types](#page-8-4) . . . . . . . . . . . . . . . . . . . . . 9

[4.1.2.1 Native NVRAM block](#page-9-0) . . . . . . . . . . . . . . . . . . . 10 [4.1.2.2 Redundant NVRAM block](#page-9-1) . . . . . . . . . . . . . . . . 10 [4.1.2.3 Dataset NVRAM block](#page-9-2) . . . . . . . . . . . . . . . . . . 10 [4.1.3 Synchronization Mechanism supported](#page-10-0) . . . . . . . . . . . . . 11 [4.1.3.1 Implicit synchronization](#page-10-1) . . . . . . . . . . . . . . . . . 11 [4.1.3.2 Explicit synchronization](#page-11-0) . . . . . . . . . . . . . . . . . 12 [4.1.4 Other features](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.1.4.1 CRC based comparison](#page-13-1) . . . . . . . . . . . . . . . . . 14 [4.1.4.2 Error recovery](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . 15 [4.1.4.3 Write Verification](#page-14-1) . . . . . . . . . . . . . . . . . . . . . 15

[4.1.4.4 RAM Block handling using the](#page-14-2)

[4.2 Accessing NvM using RTE](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2.1 Interfaces](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2.2 Accessing NV Data using ServiceSwComponent](#page-18-2) . . . . . . . . 19 [4.2.3 Accessing NV Data using NvBlockSwComponent](#page-19-0) . . . . . . . 20 [4.3 Initialization of RAM Blocks from NVRAM](#page-20-0) . . . . . . . . . . . . . . . . . 21

[5 Use Case Summary](#page-22-0) 23

[5.1.2 Case 1b: NvM fetches application RAM data via callback](#page-28-0)

3 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

[manent RAM block](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.1.1 Case 1a: Application providing reference to its RAM data area](#page-22-2) 23

[\(NvM Explicit Synchronization\)](#page-28-0) . . . . . . . . . . . . . . . . . . 29

[5.1 Case 1: Application SW-C accessing NVRAM Blocks having no Per-](#page-22-1)

[4.1.4.5 Resistant to changed software](#page-15-0) . . . . . . . . . . . . . 16 [4.1.4.6 Block Fragmentation](#page-17-0) . . . . . . . . . . . . . . . . . . . 18

[NvM\\_SetRamBlockStatus API](#page-14-2) . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related standards and norms](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . 7 [3.3 Related specification](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[5.2 Case 2: Application SW-C accessing NVRAM blocks which have Per-](#page-32-0)

[5.3 Case 3: Application SW-C accessing NVRAM block using an NvBlock-](#page-36-0)

[A Appendix](#page-56-0) 57

4 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

[manent RAM blocks](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[SwComponentType](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [5.3.1 Case 3a: Using Rte Explicit S/R Communication](#page-40-0) . . . . . . . . 41 [5.3.1.1 No Dirty Flag Support](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [5.3.1.2 With Dirty Flag Support](#page-42-0) . . . . . . . . . . . . . . . . . 43 [5.3.2 Case 3b: Using Rte Implicit S/R Communication](#page-47-0) . . . . . . . . 48 [5.3.2.1 No Dirty Flag Support](#page-47-1) . . . . . . . . . . . . . . . . . . 48 [5.3.2.2 With Dirty Flag Support](#page-49-0) . . . . . . . . . . . . . . . . . 50

<span id="page-4-0"></span>**1 Introduction and functional overview**

ware components.

application (end user).

This document gives an introduction to the basic AUTOSAR concepts on Non-volatile Memory as well as the various access mechanisms available for the application soft-

A brief outline of the Non-volatile memory concepts is provided in chapter [4](#page-7-0) while chapter [5](#page-22-0) provides the various use cases on accessing Non-volatile memory from an

5 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

<span id="page-5-0"></span>**2 Definition of terms and acronyms**

NVRAM Non-volatile Random Access Memory

NVRAM Block The NVRAM Block is the entire structure, which is needed to administrate and to

ROM Block The ROM Block is a Basic Storage Object. It represents the part of a "NVRAM Block" which resides in the ROM.

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

6 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

RAM block of NVRAM blocks with NvMBlockUseSyncMechanism set TRUE.

store a block of NV data. NV Block The NV Block is a Basic Storage Object. It represents the part of a "NVRAM Block" which resides in the NV memory RAM Block The RAM Block is a Basic Storage Object. It represents the part of a "NVRAM Block" which resides in the RAM. RAM Mirror RAM mirrors are NvM internal buffer used for operations that read and write the

**Abbreviation / Acronym: Description:** NvM NVRAM Manager NV Non-volatile

ROM Read-Only Memory RTE Runtime Environment SW-C Software Component

<span id="page-6-0"></span>**3 Related Documentation**

<span id="page-6-4"></span>[1] Specification of NVRAM Manager

<span id="page-6-5"></span>[2] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-6-6"></span>[3] Software Component Template

<span id="page-6-7"></span>[4] Guide to Mode Management

<span id="page-6-3"></span>**3.3 Related specification**

None

None

<span id="page-6-2"></span>**3.2 Related standards and norms**

AUTOSAR\_CP\_SWS\_NVRAMManager

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

7 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-7-0"></span>**4 Overall mechanisms and concepts**

for the management and maintenance of the data.

by NvM module, for more details refer [\[1\]](#page-6-4).

<span id="page-7-2"></span>**4.1.1 Basic storage objects**

Changeability and durability are attributes associated with data inside an ECU. Data whose values are changeable but available across the power cycles needs to be stored in the Non-volatile memory. NV Data is that data inside the Non-volatile memory. In AUTOSAR, application can access this Non-volatile memory only via the NVRAM Manager (NvM). This module provides the required services (synchronous / asynchronous)

Figure [4.1](#page-7-3) shows the interaction between applications and memory stack along with

<span id="page-7-3"></span>**Figure 4.1: Overview of memory stack in AUTOSAR**

Following sub sections will provide overview of different concepts and features provided

A "Basic Storage Object" is the smallest entity of a "NVRAM block". Several "Basic Storage Objects" can be used to build a NVRAM Block. A "Basic Storage Object" can

8 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

reside in different memory locations (RAM/ROM/NV memory).

These basic storage objects are described below -

<span id="page-7-1"></span>**4.1 NvM and its features**

the modules involved.

The "RAM Block" is a "Basic Storage Object". It represents the part of a "NVRAM

It is composed of user data and (optionally) a CRC value and (optionally) a NV block

The "ROM Block" is a "Basic Storage Object". It represents the part of a "NVRAM Block" which resides in the ROM. The "ROM Block" is an optional part of a "NVRAM

Contents of ROM Block are of persistent nature, which can't be modified during program execution and resides in ROM/Flash. It is used to provide default data in case of

The "NV Block" is a "Basic Storage Object". It represents the part of a "NVRAM Block" which resides in the NV memory. The "NV Block" is a mandatory part of a "NVRAM

Contents of NV Block are of persistent nature that can be modified during program execution and resides in the Flash. It is composed of NV user data and (optionally) a CRC value and (optionally) a NV block header. It is used to hold the live data that are

The "Administrative Block" is a "Basic Storage Object". It resides in RAM. The "Admin-

Contents of Administrative Block are of non-persistent nature and resides in the RAM.

It is used to hold attribute/error/status information of the corresponding NVRAM blocks well as the block indices specifically for NVRAM blocks of type 'Dataset'. This is a

9 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

The following NVRAM Block Management types are supported by the NvM:

header. It is used to hold the live data. This is an optional part of NVRAM block.

<span id="page-8-0"></span>**4.1.1.1 RAM Block**

<span id="page-8-1"></span>**4.1.1.2 ROM Block**

<span id="page-8-2"></span>**4.1.1.3 NV Block**

Block".

Block".

Block" which resides in the RAM.

an empty or damaged NV block.

stored periodically/on request.

<span id="page-8-3"></span>**4.1.1.4 Administrative Block**

mandatory part of NVRAM block.

<span id="page-8-4"></span>**4.1.2 Block Management types**

istrative Block" is a mandatory part of a "NVRAM Block".

<span id="page-9-0"></span>**4.1.2.1 Native NVRAM block**

objects:

• NV Blocks: 1

• RAM Blocks: 1

an Administrative block.

NV Block.

storage objects:

age objects:

• RAM Blocks: 1

• NV Blocks: 2

• RAM Blocks: 1

• ROM Blocks: 0..1

• Administrative Blocks:1

<span id="page-9-2"></span>**4.1.2.3 Dataset NVRAM block**

• NV Blocks: 1..NvMNvBlockNum

• ROM Blocks: 0..NvMRomBlockNum

can at one-time access exactly one of this data block.

• ROM Blocks: 0..1

• Administrative Blocks:1

<span id="page-9-1"></span>**4.1.2.2 Redundant NVRAM block**

to/retrieval from NV memory with a minimal overhead.

The Native NVRAM block is the simplest block management type. It allows storage

*NVM\_BLOCK\_NATIVE* type of NVRAM storage consists of the following basic storage

In addition to the Native NVRAM block, the Redundant NVRAM block provides enhanced fault tolerance, reliability and availability. It increases resistance against data corruption. The Redundant NVRAM block consists of two NV blocks, a RAM block and

In case NV Block associated with a Redundant NVRAM block is deemed invalid (e.g. during read), an attempt is made to recover the NV Block using data from the incorrupt

*NVM\_BLOCK\_REDUNDANT* type of NVRAM storage consists of the following basic

The Dataset NVRAM block is an array of equally sized data blocks. The application

*NVM\_BLOCK\_DATASET* type of NVRAM storage consists of the following basic stor-

10 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• Administrative Blocks: 1

from NvM module's RAM mirror.

<span id="page-10-1"></span>**4.1.3.1 Implicit synchronization**

operation is completed by the NvM.

NvM module

• **Write request:**

<span id="page-10-0"></span>**4.1.3 Synchronization Mechanism supported**

1..255.

elements.

The total number of configured datasets (NV+ROM blocks) must be in the range of

A specific dataset element is accessed by setting the corresponding index using the API *NvM\_SetDataIndex*. Elements with an index from 0 up to NvMNvBlockNum - 1 represent the NV Blocks, while the ones with an index from NvMNvBlockNum up to NvMNvBlockNum + NvMRomBlockNum - 1 represent the ROM blocks. The NVRAM Block user has to ensure that a valid dataset index is selected before accessing data

Two types of synchronization mechanisms are supported while accessing data to and

In the Implicit synchronization, Application and NvM have concurrent access to a common RAM Block. Application writes/reads the data to/from RAM by invoking NvM API's.

**Figure 4.2: Overview of Implicit synchronization**

In this case, RAM Block is mapped to one SW-C and sharing of RAM block is not recommendable. Whenever SW-C accesses NVRAM using RAM block (temporary / permanent), it has to ensure the data consistency of the RAM block until ongoing

1. The application fills a RAM block with the data that has to be written by the

11 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Following steps need to be considered while using Implicit synchronization.

2. The application issues the *NvM\_WriteBlock* or *NvM\_WritePRAMBlock* re-

3. From now on the application must not modify the RAM block until success or failure of the request is signaled or derived via polling. In the meantime,

4. An application can use polling to get the status of the request or can be

5. After completion of the NvM module operation, the RAM block is reusable

1. The ECU state manager issues the *NvM\_WriteAll* request which transfers

2. The ECU state manager can use polling to get the status of the request or

In Explicit synchronization, NvM defines a RAM mirror which is used to exchange data with the RAM block of Application. Application writes the data in RAM block and invokes NvM write API. NvM invokes API to read the RAM mirror and data is copied from RAM mirror to RAM block and finally to NV block. The data is transferred by the application

12 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

quest which transfers control to the NvM module.

the contents of the RAM block may be read.

for modifications.

<span id="page-11-0"></span>**4.1.3.2 Explicit synchronization**

• **Multi block write request (NvM\_WriteAll):**

can be informed via a callback function.

in both directions via callback routines, called by the NvM module.

control to the NvM module.

informed via a callback function asynchronously.

**Figure 4.3: Overview of Explicit synchronization**

The advantage is that applications can control their RAM block in an efficient way. They are responsible for copying consistent data to and from the NvM module's RAM mirror using *ReadRamBlockFromNvM* / *WriteRamBlockToNvM*. Application has to ensure

The drawbacks are the additional RAM that needs to have the same size as the largest NVRAM block that uses this mechanism and the necessity of an additional copy be-

This mechanism especially enables the sharing of NVRAM blocks by different applications, if there is a module (e.g. NvBlockSwComponentType) that synchronizes these applications and is the owner of the NVRAM block from the NvM module's perspective.

1. The application fills a RAM block with the data that has to be written by the

2. The application issues the *NvM\_WriteBlock* or *NvM\_WritePRAMBlock* re-

3. The application might modify the RAM block until the routine NvMWriteRam-

13 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

data integrity of RAM block while copying data to/from RAM mirror.

Following steps need to considered while using Explicit synchronization

BlockToNvM is called by the NvM module.

tween two RAM locations for every operation.

• **Write request:**

quest.

NvM module.

4. If the routine NvMWriteRamBlockToNvM is called by the NvM module, then the application has to provide a consistent copy of the RAM block to the destination requested by the NvM module. The application can use the return value *E\_NOT\_OK* in order to signal that data was not consistent. The NvM module will accept this NvMRepeatMirrorOperations times and then

postpones the request and continues with its next request.

3. Now the application can read and write the RAM block again.

can be informed via a callback function.

generate CRC for NVRAM blocks as a configurable option.

6. From now on the application can read and write the RAM block again.

7. An application can use polling to get the status of the request or can be

1. The ECU state manager issues the *NvM\_WriteAll* request which transfers

2. During *NvM\_WriteAll* job, if a synchronization callback (NvM\_WriteRamBlockToNvM) is configured for a block it will be called by the NvM module. In this callback the application has to provide a consistent copy of the RAM block to the destination requested by the NvM module. The application can use the return value *E\_NOT\_OK* in order to signal that data was not consistent. The NvM module will accept this NvMRepeatMirrorOperations times and then report the write operation as

4. The ECU state manager can use polling to get the status of the request or

The NvM module internally uses CRC generation routines (8/16/32 bit) to check and to

The NvM module provides an option to skip writing of unchanged data by implementing a CRC based compare mechanism. CRC based compare mechanism can be enabled

Note - In general, there is a risk that some changed content of an RAM Block leads to the same CRC as the initial content so that an update might be lost if this option is used. Therefore, this option should be used only for blocks where this risk can be

14 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

by setting configuration parameter NvMBlockUseCRCCompMechanism.

5. Continuation only if data was copied to the NvM module:

informed via a callback routine asynchronously.

• **Multi block write request (NvM\_WriteAll):**

control to the NvM module.

failed.

<span id="page-13-0"></span>**4.1.4 Other features**

tolerated.

<span id="page-13-1"></span>**4.1.4.1 CRC based comparison**

<span id="page-14-0"></span>**4.1.4.2 Error recovery**

(pointing at a ROM block) prior to calling this API.

less of the NVRAM block management type.

<span id="page-14-1"></span>**4.1.4.3 Write Verification**

reported to DEM.

back).

The NvM module provides implicit error recovery on read for NVRAM block management types NATIVE and REDUNDANT by loading default values (if configured via either the parameter NvMRomBlockDataAddress or the parameter NvMInitBlockCall-

The explicit retrieval of ROM data is available for all block management types by calling the API *NvM\_RestoreBlockDefaults*. For DATASET, the related index must be set

The NvM module provides error recovery on read for NVRAM blocks of block management type *NVM\_BLOCK\_REDUNDANT* by loading the RAM block with default values.

The NvM module provides error recovery on write by performing write retries regard-

In case of write verification, when a RAM Block is written to NV memory, the NV block

If the original content in RAM Block is not the same as read back, then write retries are performed. And if enabled, the production code error *NVM\_E\_VERIFY\_FAILED* is

For some NVRAM Blocks it might be required to preserve the data contents of the respective RAM Block from being overwritten during *NvM\_ReadAll*, in case the data stored in the respective NV Block is older than the one in the RAM Block (e.g. in case of a warm reset when the data in RAM was not yet written to NV memory). In such a case the RAM Block has to be allocated in a reset-safe (non-initialized) RAM area and the configuration parameter CalcRamBlockCrc has to be set to TRUE (this implies that the corresponding NV block(s) also has/have a CRC configured) and the parameter

After every change of the RAM Block data content the API *NvM\_SetRamBlockStatus* has to be called for the corresponding NVRAM Block, with the parameter BlockChanged set to TRUE. The NVRAM Manager will then recalculate the CRC of this RAM Block and store the result in an internal variable allocated in the reset-safe (non-initialized) RAM area. As a prerequisite for this NVRAM block either a valid per-

15 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

is immediately read back and compared with the original content in RAM Block.

If the read back operation fails, then read retries are not performed.

**4.1.4.4.1 During startup phase (NvM\_ReadAll)**

NvMSetRamBlockStatusApi has to be set to the value TRUE.

<span id="page-14-2"></span>**4.1.4.4 RAM Block handling using the NvM\_SetRamBlockStatus API**

manent RAM Block (NvMRamBlockDataAddress) or an explicit synchronization call-

During every startup (*NvM\_ReadAll*) the NvM module calculates the CRC over such a RAM Block and if it matches with the stored CRC value the RAM Block will not be overwritten. In case the calculated CRC does not match with the stored one, the RAM Block will be overwritten with data read from the NV Block or, if this read attempt fails, with default data (if configured via either the parameter NvMRomBlockDataAddress or

In case the configuration parameter NvMSetRamBlockStatusApi is set to the value FALSE, the NVRAM Manager copies during the *NvM\_WriteAll* process the data content of the RAM Block to the corresponding NV Block for all NVRAM Blocks configured for WriteAll (configuration parameter NvMSelectBlockForWriteAll is set to the value TRUE) and having a permanent RAM Block (NvMRamBlockDataAddress) or an explicit synchronization callback function (NvMReadRamBlockFromNvM) configured.

In order to minimize the number of write cycles to the NV memory it is useful to only copy the content of those RAM Blocks to the corresponding NV Blocks, for which the data content has been changed by the NVRAM Block user. In order to enable this feature during the *NvM\_WriteAll* process the configuration parameter NvMSetRam-BlockStatusApi has to be set to the value TRUE. In this case the NVRAM Block user has to inform the NVRAM Manager after every change made in the RAM Block data the has to be informed by calling the API *NvM\_SetRamBlockStatus* for the corresponding NVRAM Block, with the parameter BlockChanged set to TRUE. This way this NVRAM

The behavior of the NvM module during start-up (i.e. while processing the request *NvM\_ReadAll*) will be influenced by the two configuration parameters NvMDynamic-

In ECU projects, in which it is not important to react on configuration changes of the NVRAM Blocks, the parameter NvMDynamicConfiguration has to be set to FALSE. For NVRAM Blocks with the configuration parameter NvMCalcRamBlockCrc set to TRUE, the assigned RAM block is then checked for its validity. If the RAM block content is detected to be invalid, or if the parameter NvMCalcRamBlockCrc set to FALSE, the NV block is checked for its validity. A NV block, which is detected to be valid, is copied to its assigned RAM block. If an invalid NV Block is detected default data will be loaded (if configured via either the parameter NvMRomBlockDataAddress or the parameter

16 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Block will be marked as to be processed during the *NvM\_WriteAll* process.

back function (NvMReadRamBlockFromNvM) has to be configured.

the parameter NvMInitBlockCallback).

<span id="page-15-0"></span>**4.1.4.5 Resistant to changed software**

NvMInitBlockCallback).

Configuration and NvMResistantToChangedSw.

**4.1.4.4.2 During shutdown phase (NvM\_WriteAll)**

In case the configuration of NVRAM Blocks was changed, while the NV Blocks already stored in NV Memory still correspond to the old configuration, critical problems may arise during the *NvM\_ReadAll* process. An example for this is when a new NVRAM Block was added, the identifier of many other blocks might implicitly be changed, which

For such situations, it is possible to configure the NvM module so that it will not try to initialize RAM Blocks with data from NV memory. This has to be done by setting the value of the configuration parameter NvMDynamicConfiguration to TRUE. A change of the NVRAM configuration has to be indicated to the NvM module by modifying the configuration parameter NvmCompiledConfigID by the integrator. The NvM module stores this value in NV memory, using a separate NVRAM Block. With every execution of the start-up process (*NvM\_ReadAll*) the NvM module compares the value stored in NV memory with the value of the configuration parameter NvmCompiledConfigID. In case both values are different the value in the NV memory will be overwritten by the

In such a situation, there are two different possibilities how the NvM module will initialize the NVRAM Blocks during the processing of *NvM\_ReadAll*, based on the value of

• If the data of the respective NV block shall be ignored and instead default data (if configured via either the parameter NvMRomBlockDataAddress or the parameter NvMInitBlockCallback) shall be loaded, independent of the validity of an assigned RAM block, the value of the configuration parameter NvMResistantToChangedSw

• For the NVRAM Blocks, that need to have the RAM Block to be initialized with the data from NV memory, even in case of a configuration change, the configuration parameter NvMResistantToChangedSw has to be set to TRUE. The behavior will

For blocks having NvMResistantToChangedSw set to TRUE the integrator has to ensure that the following configuration parameters must not be changed for the rest of the ECU's lifetime, because otherwise it will not be possible to successfully retrieve the

• NvMResistantToChangedSw (must not be changed from TRUE to FALSE)

17 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

one from the configuration with the next shutdown process (*NvM\_WriteAll*).

the corresponding configuration parameter NvMResistantToChangedSw.

be the same as when no configuration change occurs.

• NvmBlockCrcType (if NvMBlockUseCrc is set to TRUE)

could lead to wrong data read from the NV memory.

has to be set to FALSE.

data from NV memory:

• ShortName

• NvMBlockUseCrc

• NvMStaticBlockIDCheck

• NvmBlockManagementType

• NvmNvramDeviceId

• NvmNvBlockLength

• NvmNvBlockBaseNumber

<span id="page-17-0"></span>**4.1.4.6 Block Fragmentation**

requires the use of a larger DataFlash.

ments shall be kept unchanged.

Note: Additional constraints may apply depending on the implementation of the used

Currently, there is an increasing demand for huge data blocks that have to be stored in NvRAM. These data are typically organized in huge arrays, but the update per driving cycle is usually local. Such an array is usually organized only in a single NvBlock. A more frequent update, e.g. after each driving cycle, shortens the lifetime of the ECU or

This feature offers the possibility of fragmenting a large block into smaller units. These fragments shall only be written if the content has been changed. The unchanged frag-

The following picture shows the concept and the evolution of the NvRAM dataset map-

**Figure 4.4**

Note: The fragmentation can be implemented efficiently only when the NVM elements are grouped according to the write frequency. The NVM elements shall be arranged in such a way that they are in either increasing or decreasing order of write frequency.

18 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

ping in case of local / spare updated data inside an array data element object.

modules NvM, Fee and Ea. Please refer to the respective user manuals.

<span id="page-18-0"></span>**4.2 Accessing NvM using RTE**

• **Client-server interface**

• **NvDataInterface**

face.

ponent.

• **Benefits:**

NvM.

• **Restoring Default Value**

restore the NV block.

• **Handling Notifications**

server is exchanged in this case.

<span id="page-18-1"></span>**4.2.1 Interfaces**

are listed in this section, for more details refer [\[2\]](#page-6-5) and [\[3\]](#page-6-6).

<span id="page-18-2"></span>**4.2.2 Accessing NV Data using ServiceSwComponent**

backs using the SW-C template.

**–** Dedicated set of ports available for each block.

Details of possible Interfaces, Software component types to access NV data using RTE

A client/server interface provides a number of operations that can be invoked on a server by a client. In case of services provided by NvM to the Application, NvM acts as server and Application acts as client. Also notifications to be provided to the Applications from NvM can be implemented using same; role of client and

A non-volatile data interface defines a number of VariableDataPrototypes to be exchanged between non-volatile block components and atomic software components. These VariableDataPrototypes can be mapped to complete RAM block or

elements of RAM block implemented inside non-volatile block components.

NvM is configured as ServiceSwComponent. Here SW-C(s) which wants to read/write data to NVRAM needs to utilize the standard NvM services using a Client-Server Inter-

Refer section [5.1.1](#page-22-2) and section [5.1.2](#page-28-0) for more details on using NvM as ServiceSwCom-

**–** Enables basic generic configuration to accommodate NvM services and call-

**–** Application is abstracted from Block Identifier of NVRAM Block allocated by

If Application is maintaining the RAM Blocks, it can define ParameterDataPrototypes local to a SW-C using PerInstanceParameter or ConstantMemory configuration which can be used by the SW-C to restore the RAM block and by NvM to

19 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Notifications from NvM to the Application are implemented by the RTE using a Client-Server Interface in the scenario of which NvM acts as the client and the

In case of NvM being used via a ServiceSwComponent, the NvM uses generic Client-Server API mapped to a r-port of the NvM ServiceSwComponent i.e. *Rte\_Call()* which is connected to the p-port of the user of the NvBlock (SW-C).

Here NvM is configured as NvBlockSwComponent in RTE and can be utilized to create RAM Blocks (mirrors) of its own which can be written/read partially or completely by a

Along with this, the Client-Server Interfaces are used for the NvM services and notifi-

**–** Each block is identified and has a dedicated RAM block allocated by the

**–** Application SW-C implementation are independent of the name and type of

**–** RAM block can be shared between multiple SW-C's via partial data mapping mechanisms provided by RTE (PortInterfaceMapping, NvDataMapping).

**–** Application always access RAM blocks via port interfaces resulting into a

**–** User can utilize the dirtyFlag mechanism to enable a writing strategy in the NvBlockSwComponent instead of implementing a writing strategy in the Ap-

NvBlockDescriptor inside a NvBlockSwComponent allows configuration of optional ROM blocks using ParameterDataPrototype. This ROM block constant is used as an initValue to which the RAM block can be restored to after initialization

Notifications from NvM to the Application are implemented by the RTE using a Client-Server Interface in the scenario of which NvM acts as the client and the

20 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Refer section [5.3](#page-36-0) for more details on using NvM as NvBlockSwComponent.

**–** Less memory is used to implement RAM blocks.

user of the NvBlock acts as the server.

<span id="page-19-0"></span>**4.2.3 Accessing NV Data using NvBlockSwComponent**

single or multiple SW-C's using a NV-Data Interface.

cations.

• **Benefits:**

RTE.

the RAM block.

more modular approach.

plication software.

• **Restoring Default Value**

of the RTE or a partition.

user of the NvBlock acts as the server.

• **Handling Notifications**

In case of NvM being used via a NvBlockSwComponent, the NvM uses standard callback API's provided by RTE for each NvBlockDescriptor having RoleBasedPortAssignment for a ClientServerPort (r-port) with a NvMNotifyJobFinished or NvMNotifyInitBlock role i.e. *Rte\_NvMNotifyInitBlock()* and

There are different strategies in AUTOSAR to restore RAM blocks to their previous

Individual blocks can be explicitly read one-by-one using *NvM\_ReadBlock*/*NvM\_ReadPRAMBlock* from the Initialization runnables called

A more optimized approach is to read all such blocks where data persistence is required using a single NvM request *NvM\_ReadAll*. All such NvM blocks are configured to be applicable for *NvM\_ReadAll*. Any block to be read during *NvM\_ReadAll* has to either have explicit synchronization or have a permanent RAM block. Figure [4.5](#page-21-0) shows the process of restoration of RAM block using *NvM\_ReadAll*. Further information about

21 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

*Rte\_NvMNotifyJobFinished()*.

using InitEvent during *Rte\_Init()*.

<span id="page-20-0"></span>**4.3 Initialization of RAM Blocks from NVRAM**

values i.e. the values held before going into last shutdown.

the AUTOSAR startup process is mentioned in [\[4\]](#page-6-7).

<span id="page-21-0"></span>**Figure 4.5: Sequence diagram for Initialization of RAM block**

22 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

In this use case, SW-C is responsible for allocating RAM blocks that are used

In this use case, the RAM block is allocated in the RTE using PerInstanceMemory and is used to access NVRAM block via Client-Server

In this scenario, the RTE allocates the RAM Blocks according to the definition in the NvBlockSwComponent and those are then partially/completely written/read by a single or multiple SW-C's using a NV-Data Interface.

to access NVRAM block via Client-server ports.

ports.

<span id="page-22-0"></span>**5 Use Case Summary**

RTE and used by the Application.

The use-cases are segregated with respect to allocation of RAM blocks by Application or the RTE. In the majority of use-cases, all of the services are implemented by the

It is assumed that the RAM blocks have been initialized from the NVRAM on startup

This use cases are applicable to all types of NVRAM blocks specified in section [4.1.2.](#page-8-4)

Following table provides overview of all use cases described in the below sub-sections:

Blocks having no Permanent RAM

blocks which have Permanent RAM

<span id="page-22-1"></span>**5.1 Case 1: Application SW-C accessing NVRAM Blocks having**

In all the scenarios covered by the use-case, NvM is configured in the form of a ServiceSwComponent. Any Application SW-C which wants to read/write data to NVRAM

Set of ports can be uniquely mapped to a NvMBlockDescriptor using the Port Defined

The above use case is categorized further into two scenarios depending on the type

Implicit Synchronization is configured for the particular NvMBlockDescriptor for this use case (NvMBlockUseSyncMechanism parameter set to false). This mechanism is also

23 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

needs to utilize the standard NvM services using a Client-Server Interface.

<span id="page-22-2"></span>**5.1.1 Case 1a: Application providing reference to its RAM data area**

Argument Value to determine the Identifier of the NvBlock.

known as "Using Temporary RAM Block by NvM".

using one of the possible strategies within AUTOSAR elaborated in section [4.3\)](#page-20-0).

**Section Title Description**

block

blocks

block using an

NvBlockSwComponentType

[5.1](#page-22-1) Application SW-C accessing NVRAM

[5.2](#page-32-0) Application SW-C accessing NVRAM

[5.3](#page-36-0) Application SW-C accessing NVRAM

**no Permanent RAM block**

NvM Block Synchronization used:

In this scenario, the Application provides the reference of RAM data area as an argument as part of the *NvM\_ReadBlock* / *NvM\_WriteBlock* API's. Thus, it is the responsibility of the User (SW-C) to ensure data consistency for the RAM data (e.g. writing into

Figure [5.1](#page-23-0) provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer sequence

<span id="page-23-0"></span>**Figure 5.1: Overview of memory allocation for use case 1a**

Figure [5.2](#page-24-0) shows port configuration used to access NvM interfaces by user (SWC1 /

24 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

SWC2), here NvM is configured as ServiceSwComponentType.

NvMRamBlockDataAddress parameter is not configured for this use case.

the RAM data area while NvM is using it).

diagram in figure [5.1.](#page-23-0)

<span id="page-24-0"></span>**Figure 5.2: Port configuration diagram for use case 1a**

• NvMService interface is used to send commands to the NvM. Some of the basic

25 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Following ports are required to be configured -

operations supported are:

• EraseBlock

• GetDataIndex

• GetErrorStatus

• InvalidateNvBlock

• RestoreBlockDefaults

• SetRamBlockStatus

configuration classes" specified in [\[1\]](#page-6-4).

**–** SetBlockProtection

**–** InitBlock

**–** JobFinished

Following operation is supported.

Following operation is supported.

default values. Following operation is supported.

Figure [5.3](#page-26-0) shows how application can access NvM in this scenario:

Note: Services provided by NvM are configurable as per the "NVRAM Manager API

• NvMAdmin interface is used to order some administrative operations to the NVM.

• NvM\_NotifyInitBlock interface is used by the NVM to request users to provide the

• NvM\_NotifyJobFinished interface is used by the NVM to notify the end of job.

26 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• ReadBlock

• SetDataIndex

• WriteBlock

<span id="page-26-0"></span>**Figure 5.3: Sequence diagram for NvM access for use case 1a**

In this use case, RAM Blocks are not present and thus user (SW-C) have to be synchronized to guarantee that no unsuitable accesses to the RAM data take

This use case is applicable to scenarios where NvData mapped to NvMBlock are not shared between different SW-C's. Application has to ensure data consistency

For Data consistency, application should not access application RAM data provided to the NvBlock after call to *NvM\_ReadBlock* / *NvM\_WriteBlock* until it has

been notified - via the JobFinished callback - that the job was successful.

27 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

while accessing application RAM data area concurrently.

• **Applicability:**

place during NVRAM operations.

Operation Invoked Events WriteBlock, ReadBlock,

Refer below complete configuration prepared for this use case. Configuration files - ConfigurationFiles/NvDataHan-

dling\_ServiceSwComponent\_ImplicitSynchronization/\*.arxml

Details of configuration applicable to this use case is as shown below:

Client SWC1 Server NvM

Client SWC1 Server NvM

Client NvM Server SWC1

Client NvM Server SWC1

Client SWC2 Server NvM

R-Port NvM\_Service P-Port NvM\_PS\_NvMBlock1 5

28 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

R-Port NvM\_PNIB\_NvMBlock0 P-Port NvM\_NotifyInitBlock

R-Port NvM\_PNJF\_NvMBlock0 P-Port NvM\_NotifyJobFinished

R-Port NvM\_Service P-Port NvM\_PS\_NvMBlock0

R-Port NvM\_Admin P-Port NvM\_PAdmin\_NvMBlock0

SetBlockProtection Operation Invoked Events SetBlockProtection

NotifyInitBlock Operation Invoked Events NotifyInitBlock

NotifyJobFinished Operation Invoked Events NotifyJobFinished

Interface NvMService

Interface NvMAdmin

Interface NvMNotifyInitBlock

Interface NvMNotifyJobFinished

Interface NvMService

WriteBlock, ReadBlock, RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

• **Configuration:**

**Configuration for SWC1:**

Synchronous Server

Synchronous Server

Synchronous Server

Synchronous Server

**Configuration for SWC2:**

CallPoints

CallPoints

CallPoints

CallPoints

AUTOSAR CP R24-11

RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

Operation Invoked Events WriteBlock, ReadBlock,

4

R-Port NvM\_Admin P-Port NvM\_PAdmin\_NvMBlock1

SetBlockProtection Operation Invoked Events SetBlockProtection

NotifyInitBlock Operation Invoked Events NotifyInitBlock

NotifyJobFinished Operation Invoked Events NotifyJobFinished

WriteBlock, ReadBlock, RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

Client SWC2 Server NvM

Client NvM Server SWC2

Client NvM Server SWC2

this use case (NvMBlockUseSyncMechanism parameter set to true).

R-Port NvM\_PNIB\_NvMBlock1 P-Port NvM\_NotifyInitBlock

R-Port NvM\_PNJF\_NvMBlock1 P-Port NvM\_NotifyJobFinished

<span id="page-28-0"></span>**5.1.2 Case 1b: NvM fetches application RAM data via callback (NvM Explicit**

NvM Block Descriptor is required to be configured to have explicit synchronization for

In this scenario, data is maintained locally by the application SW-C. A call to *NvM\_WriteBlock* will start the process but the data can be modified till that point in time when a callback referred by configuration parameter NvMWriteRamBlockToNvCallback occurs. The data is copied from the application data area to the NvM Ram Mirror as part of this callback. Similarly, during read operation, application data area is updated from NvM module's mirror via callback configured using NvMReadRamBlockFromN-

This is similar to a deferred operation where unlike earlier scenarios, an SW-C can modify its data after a call to *NvM\_WriteBlock* even when it is not yet written to an NV Block, as data area is accessed only during callback (protection needs to be ensured

The callbacks are implemented using a Client Server Interface specified in section [4.2.](#page-18-0)

29 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Interface NvMAdmin

Interface NvMNotifyInitBlock

Interface NvMNotifyJobFinished

Synchronous Server

Synchronous Server

Synchronous Server

Synchronous Server

vCallback parameter.

during the callback).

**Synchronization)**

CallPoints

CallPoints

CallPoints

CallPoints

AUTOSAR CP R24-11

RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

Figure [5.4](#page-29-0) provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer sequence

<span id="page-29-0"></span>**Figure 5.4: Overview of memory allocation for use case 1b**

Figure [5.5](#page-30-0) shows port configuration used to access NvM interfaces by user (SWC1 /

30 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

SWC2), here NvM is configured as ServiceSwComponentType.

diagram in figure [5.6.](#page-31-0)

<span id="page-30-0"></span>**Figure 5.5: Port configuration for use case 1b**

Refer section [5.1.1](#page-22-2) for details of operation for ports NvMService, NvMAdmin,

• NvM\_Mirror interface used to update data from NvM Mirror to application RAM data or from application RAM data to NvM Mirrors. Following operations are

31 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

NvM\_NotifyInitBlock and NvM\_NotifyJobFinished.

Figure [5.6](#page-31-0) shows how application can access NvM in this scenario:

Following ports are required -

• ReadRamBlockFromNvM

• WriteRamBlockToNvM

supported.

<span id="page-31-0"></span>**Figure 5.6: Sequence diagram of NvM access for use case 1b**

In this use case, NvM users (SW-C) can control their data in a more efficient way as they are responsible for copying consistent data to and from the NvM module's RAM mirror. It is possible to modify application data just before writing into RAM

The drawback is need of an additional RAM in NvM module that needs to have the same size as the NVRAM block and the necessity of an additional copy for

32 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• **Applicability:**

read / write operation.

mirror.

Refer below complete configuration prepared for this use case Configuration file - ConfigurationFiles/ NvDataHan-

SetMirror, GetMirror Operation Invoked Events SetMirror, GetMirror

SetMirror, GetMirror Operation Invoked Events SetMirror, GetMirror

<span id="page-32-0"></span>**5.2 Case 2: Application SW-C accessing NVRAM blocks which**

In this scenario, RAM blocks are configured in the form of Per Instance Memory in RTE. The reference to the created Per Instance Memory is given in the NvMBlockDescriptor

NvM Block Descriptor is configured to have implicit synchronization for this use case (NvMBlockUseSyncMechanism parameter set to false). In case of permanent RAM blocks configured in NvM, NvM provides dedicated API's to request services regarding

Additionally, if the User has a need to provide temporary RAM blocks even though a permanent one is configured in the system, *NvM\_ReadBlock*/*NvM\_WriteBlock* API is used to provide the temporary RAM block address. Such API's have precedence over

33 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

the Permanent RAM blocks i.e. *NvM\_ReadPRAMBlock*/*NvM\_WritePRAMBlock*.

Configuration for service ports NvMService, NvMAdmin, NvM\_NotifyInitBlock and

dling\_ServiceSwComponent\_ExplicitSynchronization /\*.arxml

NvM\_NotifyJobFinished is the same as provided in section section [5.1.1.](#page-22-2)

Client NvM Server SWC1 R-Port NvM\_PM\_NvMBlock0 P-Port NvM\_Mirror

Client NvM Server SWC2 R-Port NvM\_PM\_NvMBlock1 P-Port NvM\_Mirror

• **Configuration:**

**For SWC1:**

Synchronous Server

CallPoints

**For SWC2:**

Synchronous Server

CallPoints

Refer below configuration for NvM\_Mirror:

Interface NvMMirror

Interface NvMMirror

**have Permanent RAM blocks**

*NvM\_ReadPRAMBlock*/*NvM\_WritePRAMBlock*.

configuration using the NvMRamBlockDataAddress parameter.

The (ArTyped)PerInstanceMemory is allocated as RAM block in the RTE and can be accessed by the Application SW-C using *Rte\_Pim* API. In this scenario, it is invalid for

In general, there are two different kinds of Per Instance Memory available which are varying in the typing mechanisms. 'C' typed PerInstanceMemory is typed by the description of a 'C' typedef whereas arTypedPerInstanceMemory (AUTOSAR Typed Per Instance Memory) is typed by the means of an AutosarDataType. Nevertheless, both

Figure [5.7](#page-33-0) provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer sequence

<span id="page-33-0"></span>**Figure 5.7: Overview of memory allocation for use case 2**

Figure [5.8](#page-34-0) shows port configuration used to access NvM interfaces by user (SWC1 /

34 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

SWC2), here NvM is configured as ServiceSwComponentType.

two SW-C's to use the RAM block for their purpose.

diagram in figure [5.9.](#page-35-0)

kinds of Per Instance Memory are accessed via the *Rte\_Pim* API.

<span id="page-34-0"></span>**Figure 5.8: Port configuration for use case 2**

Refer section [5.1.1](#page-22-2) for details of operations for ports NvMService, NvMAdmin,

35 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

NvM\_NotifyInitBlock and NvM\_NotifyJobFinished.

Figure [5.9](#page-35-0) shows how application can access NvM in this scenario:

<span id="page-35-0"></span>**Figure 5.9: Sequence diagram of NvM access for use case 2**

RTE does not ensure data consistency for the access to Per Instance Memory. An application is responsible for consistency of accessed data. For Data consistency, application should not access NV Data after call to *NvM\_ReadBlock* / *NvM\_WriteBlock* until it has been notified - via the JobFinished callback - that the

The PerInstanceMemory is allocated as RAM block in the RTE and can only be accessed by that SW-C. Thus, same data cannot be shared between two or more SW-C's. The "Access to NVRAM blocks" should not be used in multi core

36 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• **Applicability:**

job was successful.

• **Configuration:**

environments in this use case.

Refer below complete configuration prepared for this use case Configuration file - ConfigurationFiles/ NvDataHan-

Configuration for service ports NvMService, NvMAdmin, NvM\_NotifyInitBlock and

<span id="page-36-0"></span>**5.3 Case 3: Application SW-C accessing NVRAM block using an**

In this scenario, an NvBlockSwComponent in RTE is used to create RAM Blocks as part of its NvBlockDescriptor which can be written/read partially or completely by a single or multiple SW-C's using a NV-Data Interface. These RAM blocks are accessed using mirrors in the NvM. Optionally ROM Blocks can be created as part of NvBlock-

Along with this, the Client-Server Interfaces are used for the NvM services and notifi-

NvM Block Descriptor is configured to have explicit synchronization for this use case

Moreover, optionally if configured, Rte can trigger data writing internally to NvM using the NvBlockSwComponent so that the Application does not have to explicitly utilize the

Note: In case of dirtyFlag=TRUE, *NvM\_WriteBlock*/*NvM\_SetRamBlockStatus* are not requested via Client Server Interfaces. In case of dirtyFlag=FALSE, all services are

37 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

dling\_ServiceSwComponent\_PerInstanceMemory/\*.arxml

NvM\_NotifyJobFinished is the same as provided in section [5.1.1.](#page-22-2)

Refer below table for configuration for Per Instance Memory:

Per Instance Memory PIMem0\_SWC1

Per Instance Memory PIMem0\_SWC2

Owner SWC2

**NvBlockSwComponentType**

(NvMBlockUseSyncMechanism parameter set to true).

Client Server Interface for writing.

requested via Client Server Interfaces

Type-Definition struct {uint16 val1; uint8 val2;}

Type-Definition uint8 Owner SWC1

**For SWC1:**

**For SWC2:**

Descriptor.

cations.

As explained above in section [4.1.3.2,](#page-11-0) whenever NvM is triggered to write or read data from the NVRAM, it fetches/updates the RAM block via callbacks

Additionally, if the User has a need to provide temporary RAM blocks even though mirrors are configured in the system, *NvM\_ReadBlock*/*NvM\_WriteBlock* API are used to provide the temporary RAM block address and in that case NvM uses the RAM block argument instead of the mirror. Such API's have precedence over

Note: Implicit synchronization is not recommendable while using NvBlockSwCompo-

Figure [5.10](#page-37-0) provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer figure 16 to

<span id="page-37-0"></span>**Figure 5.10: Overview of memory allocation for use case 3**

Figure [5.11](#page-38-0) shows port configuration used to access NvM interfaces by user (SWC1 /

38 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

SWC2 / SWC3), here NvM is configured as NvBlockSwComponent.

(*Rte\_GetMirror*/*Rte\_SetMirror*) which are implemented in RTE.

*NvM\_ReadPRAMBlock*/*NvM\_WritePRAMBlock*.

nentType.

23.

<span id="page-38-0"></span>**Figure 5.11: Port configuration for use case 3**

Refer section [5.1.1](#page-22-2) for details with respect to operations provided by the Client Server Interfaces for ports NvMService, NvMAdmin, NvM\_NotifyInitBlock and

Note: Mapping between NVRAM BlockId of NvM and NvBlockDescriptor is done using configuration parameters RteNvmBlockRef and RteSwNvBlockDescriptorRef of RteN-

39 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

NV Data mapping considered in the above example is described in below table.

NvM\_NotifyJobFinished.

vRamAllocation container in RTE.

nvData0 is completely mapped to

Bits 0 to 3 of variable b are mapped to Bits 4 to 1 of element x of rb1.

Boolean variable a is mapped to Bit

Boolean variable d is mapped to Bit

**Mapping to Ram**

**Block**

NvD\_str0\_0

= NvD\_8bit\_0

= NvD\_8bit\_0

= NvD\_16bit\_0

= NvD\_8bit\_0

Variable c is completely mapped

0 of element x of rb1.

0 of element x of rb1.

element y of rb1.

**Description**

rb0

**nvData Element RAM Block**

• **Applicability:**

accessed.

• **Configuration:**

**Data Type**

NvD\_flag0\_0 boolean NvD\_4bit\_0 uint8 NvD\_16bit\_0 uin16 NvD\_8bit\_0 uint8

NvD\_str0\_0 struct {uint32 a; uint8 b;}

NVBD\_0.RAMBlock struct {uint32 a; uint8 b;} NVBD\_1.RAMBlock struct {uint16 x; uint8 y;}

of additional buffers.

**Element**

nvData0 rb0 SWC1 NvBlockDescrip-

nvData2.b rb1.x(4:1) SWC2 NvBlockDescrip-

nvData1.a rb1.x(0) SWC2 NvBlockDescrip-

nvData4.d rb1.x(0) SWC3 NvBlockDescrip-

nvData3.c rb1.y SWC3 NvBlockDescrip-

Configuration for NvData ports is shown below:

**User User Data User Port AccessType NvBlock-**

**User NvBlockDescriptor**

tor0

tor1

tor1

tor1

tor1

This use case gives advantage over other use cases as one RAM block can be shared between multiple SW-C's or BSW, completely or partially and thus reduce resource overhead. Also Data mapping allows accessing NV data without need

Different writing strategies which define the frequency of writing NV data to NV memory are possible and RTE is responsible to handle this writing operations.

It is the responsibility of the RTE to ensure data consistency while NV Data is

**Descriptor**

SWC1 NvD\_str0\_0 PR\_NvIf\_strSig Write/Read NvBD\_0 NvD\_str0\_0 NVBD\_0.RAMBlock =

SWC2 NvD\_flag0\_0 R\_NvIf\_flagSig Read NvBD\_1 NvD\_8bit\_0.b(0) NVBD\_1.RAMBlock.x

SWC2 NvD\_4bit\_0 PR\_NvIf\_4bitSig Write/Read NvBD\_1 NvD\_8bit\_0.b(4:1) NVBD\_1.RAMBlock.x

SWC3 NvD\_16bit\_0 PR\_NvIf\_16bitSig Write/Read NvBD\_1 NvD\_16bit\_0 NVBD\_1.RAMBlock.y

SWC3 NvD\_flag0\_0 P\_NvIf\_flagSig Write NvBD\_1 NvD\_8bit\_0.b(0) NVBD\_1.RAMBlock.x

40 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

**Intermediate mapped NvData**

Mapping between NvBlockDescriptor and NvM block Id is done using RteNvRamAllo-

This scenario is further categorized depending on the type of sender-receiver communication used by the Application software to access the RAM block and the respective

In this scenario, Rte Explicit API's i.e. *Rte\_Write*/*Rte\_Read*/*Rte\_DRead* are used to update or read the RAM block or an element of a RAM block. Rte Explicit API's normally

The Rte Explicit API simply modify the RAM block in the most basic use-case. The scope of the Rte Explicit request can be extended using the configuration of the

Refer below complete configuration prepared for this use case Configuration file - ConfigurationFiles/ NvDataHan-

There are four types of scenarios possible with respect to the writing strategy between

RTE does not implicitly trigger NvM for the writing operation. The user SW-C has to

This use-case is applicable when the data-writing behavior needs to be controlled by

41 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

**RteNvmBlockRef RteSwNvBlockDescriptorRef**

<span id="page-40-0"></span>**5.3.1 Case 3a: Using Rte Explicit S/R Communication**

NvBlockDescriptor the RAM block of which is being updated.

initiate the request using the Client-Server port Interface.

Figure [5.12](#page-41-0) shows how application can access NvM in this scenario:

/NvM0/NvMBlockDescriptor0 /NvM\_Service/Component/NvM/NVBD\_0 /NvM0/NvMBlockDescriptor1 /NvM\_Service/Component/NvM/NVBD\_1

perform the writing or reading operation before the Rte request returns.

dling\_NvBlockSwComponent\_RteExplicitCommunication/\*.arxml

cation container in RTE.

writing strategy.

• **Configuration:**

<span id="page-40-1"></span>**5.3.1.1 No Dirty Flag Support**

the Application SW-C itself.

Data consistency is ensured by RTE.

RTE and NvM:

<span id="page-41-0"></span>**Figure 5.12: Sequence diagram of NvM access for use case 3a - No dirty flag support**

DirtyFlag parameter for NvBD\_0 NvBlockDescriptor is configured as False.

42 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Port configuration is the same as mentioned in Table 1. In this use case, support-

As DirtyFlag support is disabled, NvBlockNeeds configuration is not applicable.

• **Configuration:**

<span id="page-42-0"></span>**5.3.1.2 With Dirty Flag Support**

is configured as part of NvBlockDescriptor.

For a RAM block for which dirtyFlagSupport is set to true and NvBlock-Needs.storeCyclic is set to true, a timing event handled by the RTE periodically triggers writing of the RAM block into NVRAM by the NvM. The periodicity of the timing event

<span id="page-42-1"></span>**Figure 5.13: Sequence diagram of NvM access for use case 3a - Store Cyclic**

43 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Figure [5.13](#page-42-1) shows how application can access NvM in this scenario:

**5.3.1.2.1 Storing Cyclically**

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And

following NvBlockNeeds configuration is provided for store cyclic case.

On the update of a RAM block for which dirtyFlagSupport is set to true and NvBlock-Needs.storeAtShutdown is set to true, the RTE invokes the *NvM\_SetRamBlockStatus* function of the NvM module with the BlockChanged parameter set to true. BswM is

A DataReceivedEvent needs to be configured for the NvBlockNeeds of this NvBlock-Descriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the

44 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

**NvBlockNeeds Parameter Value** storeAtShutdown FALSE storeCyclic TRUE storeImmediate FALSE writingFrequency 0.1

responsible for writing this changed blocks during shutdown.

*NvM\_SetRamBlockStatus* API from inside the *Rte\_Write* API context.

Figure [5.14](#page-44-0) shows how application can access NvM in this scenario:

• **Configuration:**

**5.3.1.2.2 Storing at Shutdown**

<span id="page-44-0"></span>**Figure 5.14: Sequence diagram of NvM access for use case 3a - Store at shutdown**

45 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

following NvBlockNeeds configuration is provided.

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And

• **Configuration:**

**NvBlockNeeds Parameter Value** storeAtShutdown TRUE storeCyclic FALSE storeImmediate FALSE writingFrequency -

On the update of a RAM block for which dirtyFlagSupport is set to true and NvBlock-Needs.storeImmediate is set to true, the RTE invokes the *NvM\_WriteBlock* function of

1. Using Task Activation, a DataReceivedEvent is configured for the NvBlock-Needs of this NvBlockDescriptor. If this DataReceivedEvent is mapped to a task, then RTE activates the task from inside the *Rte\_Write* API context. The runnable mapped to the DataReceivedEvent is implemented by RTE to call the

2. From Request context, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the *NvM\_WriteBlock* API from inside the *Rte\_Write* API context.

46 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

the NvM module with the BlockId mapped using RteNvRamAllocation.

Figure [5.15](#page-46-0) shows how application can access NvM in this scenario:

There are two options through which this can be achieved:

**5.3.1.2.3 Storing Immediately**

*NvM\_WriteBlock* API.

<span id="page-46-0"></span>**Figure 5.15: Sequence diagram of NvM access for use case 3a - Store Immediate**

47 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• **Configuration:**

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And

In this scenario, Rte Implicit API's i.e. *Rte\_IWrite*/*Rte\_IWriteRef*/*Rte\_IRead* are used to update or read the RAM block or an element of a RAM block. Rte Implicit API's normally buffer the data to be written intermediately until the runnable from which the Rte implicit write request is called, terminates. After the termination of the runnable, the global RAM block maintained by the RTE is updated with the last written value. In case of implicit read request, the data is fetched from the RAM block before the runnable

The Rte Implicit API simply modify the RAM block in the most basic use-case. The scope of the Rte Implicit access can be extended using the configuration of the

Refer below complete configuration prepared for this use case Configuration file - ConfigurationFiles/ NvDataHan-

There are four types of scenarios possible with respect to the writing strategy which

RTE does not implicitly trigger NvM for the writing operation. The user SW-C has to

This use-case is applicable when the data-writing behavior needs to be controlled by

48 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

dling\_NvBlockSwComponent\_RteImplicitCommunication/\*.arxml

following NvBlockNeeds configuration is provided.

**NvBlockNeeds Parameter Value** storeAtShutdown FALSE storeCyclic FALSE storeImmediate TRUE writingFrequency -

<span id="page-47-0"></span>**5.3.2 Case 3b: Using Rte Implicit S/R Communication**

entity which has read access to the data is activated.

RTE can trigger the writing operation of NvM:

initiate the request using the Client-Server port Interface.

Figure [5.16](#page-48-0) shows how application can access NvM in this scenario:

<span id="page-47-1"></span>**5.3.2.1 No Dirty Flag Support**

the Application SW-C itself.

• **Configuration:**

NvBlockDescriptor the RAM block of which is being updated.

<span id="page-48-0"></span>**Figure 5.16: Sequence diagram of NvM access for use case 3b - No dirty flag support**

49 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_0 NvBlockDescriptor is configured as False. As DirtyFlag support is disabled, NvBlockNeeds configuration is not applicable.

• **Configuration:**

<span id="page-49-0"></span>**5.3.2.2 With Dirty Flag Support**

is configured as part of NvBlockDescriptor.

For a RAM block for which dirtyFlagSupport is set to true and NvBlock-Needs.storeCyclic is set to true, a timing event handled by the RTE periodically triggers writing of the RAM block into NVRAM by the NvM. The periodicity of the timing event

50 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Figure [5.17](#page-50-0) shows how application can access NvM in this scenario:

**5.3.2.2.1 Storing Cyclically**

<span id="page-50-0"></span>**Figure 5.17: Sequence diagram of NvM access for use case 3b - Store cyclic**

51 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

• **Configuration:**

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And

following NvBlockNeeds configuration is provided for store cyclic case.

On the update of a RAM block for which dirtyFlagSupport is set to true and NvBlock-Needs.storeAtShutdown is set to true, the RTE invokes the *NvM\_SetRamBlockStatus* function of the NvM module with the BlockChanged parameter set to true. A DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the *NvM\_SetRamBlockStatus* API from inside the context of the task mapped to the runnable with the write access. This is done after the runnable with the write access

52 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Figure [5.18](#page-52-0) shows how application can access NvM in this scenario:

**NvBlockNeeds Parameter Value** storeAtShutdown FALSE storeCyclic TRUE storeImmediate FALSE writingFrequency 0.1

**5.3.2.2.2 Storing at Shutdown**

terminates.

<span id="page-52-0"></span>**Figure 5.18: Sequence diagram of NvM access for use case 3b - Store at shutdown**

53 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

following NvBlockNeeds configuration is provided.

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And

• **Configuration:**

**NvBlockNeeds Parameter Value** storeAtShutdown TRUE storeCyclic FALSE storeImmediate FALSE writingFrequency -

On the update of a RAM block for which dirtyFlagSupport is set to true and NvBlock-Needs.storeImmediate is set to true, the RTE invokes the *NvM\_WriteBlock* function of the NvM module with the BlockId mapped using RteNvRamAllocation. There are two

• Using Task Activation, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is mapped to a task, then RTE activates the task from the context of the task mapped to the runnable with the write access. This is done after the runnable with the write access terminates. The runnable mapped to the DataReceivedEvent is implemented by RTE to call

• From Request context, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the *NvM\_WriteBlock* API from inside the context of the task mapped to the runnable with the write access. This is done after the runnable

54 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

**5.3.2.2.3 Storing Immediately**

options through which this can be achieved:

the *NvM\_WriteBlock* API.

with the write access terminates.

Figure [5.19](#page-54-0) shows how application can access NvM in this scenario:

<span id="page-54-0"></span>**Figure 5.19: Sequence diagram of NvM access for use case 3b - Store Immediately**

55 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

following NvBlockNeeds configuration is provided.

Port configuration is the same as mentioned in Table 1. In this use case, support-DirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And

• **Configuration:**

**NvBlockNeeds Parameter Value** storeAtShutdown FALSE storeCyclic FALSE storeImmediate TRUE

56 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

Following table provides an overview of usage of RAM / ROM / NVM Mirror blocks for

57 of 57 Document ID 810: AUTOSAR\_CP\_EXP\_NVDataHandling

**Use case 1a** NA Mapped to RTE ROM data NA

**Use case 2** Mapped to RTE PIM Mapped to RTE ROM data NA

**Use case 1b** NA Mapped to RTE ROM data Present in NVM

**Use case 3** Present in RTE Mapped to RTE ROM data Present in NVM

**RAM Block ROM Block NVM Mirror**

<span id="page-56-0"></span>**A Appendix**

different use cases described above.