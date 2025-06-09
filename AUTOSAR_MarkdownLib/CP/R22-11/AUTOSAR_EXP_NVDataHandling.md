1 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

**Document Title** NV Data Handling Guideline

**Document Change History**

No content changes

No content changes

Fragmentation

No content changes

Final to published

Editorial changes

Editorial changes

Initial Release

Effective utilization of Block

Changed Document Status from

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 810

2 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

3 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

1 [Introduction and functional overview....................................................................5](#page-4-0)

2 Acronyms and abbreviations [................................................................................6](#page-5-0)

3 [Related documentation.........................................................................................7](#page-6-0)

4 Overall mechanisms and concepts [......................................................................8](#page-7-0)

5 [Use Case Summary............................................................................................21](#page-20-0)

Permanent RAM block [..................................................................................21](#page-20-1) 5.1.1 [Case 1a: Application providing reference to its RAM data area...............21](#page-20-2) 5.1.2 [Case 1b: NvM fetches application RAM data via callback \(NvM Explicit](#page-25-0) 

[Synchronization\)........................................................................................26](#page-25-0)

Permanent RAM blocks [................................................................................30](#page-29-0)

NvBlockSwComponentType [.........................................................................34](#page-33-0) 5.3.1 [Case 3a: Using Rte Explicit S/R Communication](#page-37-0) .....................................38 5.3.2 [Case 3b: Using Rte Implicit S/R Communication](#page-44-0) .....................................45

6 Appendix [.............................................................................................................52](#page-51-0)

5.1 [Case 1: Application SW-C accessing NVRAM Blocks having no](#page-20-1) 

5.2 [Case 2: Application SW-C accessing NVRAM blocks which have](#page-29-0) 

5.3 [Case 3: Application SW-C accessing NVRAM block using an](#page-33-0) 

4.1 NvM and its features [.......................................................................................8](#page-7-1) 4.1.1 Basic storage objects [..................................................................................8](#page-7-2) 4.1.2 [Block Management types............................................................................9](#page-8-0) 4.1.3 [Synchronization Mechanism supported....................................................10](#page-9-0) 4.1.4 Other features [...........................................................................................13](#page-12-0) 4.2 Accessing NvM using RTE [...........................................................................17](#page-16-0) 4.2.1 [Interfaces...................................................................................................17](#page-16-1) 4.2.2 [Accessing NV Data using ServiceSwComponent](#page-17-0) ....................................18 4.2.3 [Accessing NV Data using NvBlockSwComponent](#page-17-1) ...................................18 4.3 [Initialization of RAM Blocks from NVRAM....................................................19](#page-18-0)

3.1 [Input documents..............................................................................................7](#page-6-1) 3.2 [Related standards and norms.........................................................................7](#page-6-2) 3.3 [Related specification.......................................................................................7](#page-6-3)

**Table of Contents**

4 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

[Figure 1: Overview of memory stack in AUTOSAR......................................................8](#page-7-3) [Figure 2: Overview of Implicit synchronization](#page-9-1) ...........................................................10 [Figure 3: Overview of Explicit synchronization](#page-11-0) ...........................................................12 [Figure 4: Sequence diagram for Initialization of RAM block.......................................20](#page-19-0) [Figure 5: Overview of memory allocation for use case 1a..........................................22](#page-21-0) Figure 6: Port configuration diagram for [use case 1a.................................................23](#page-22-0) [Figure 7: Sequence diagram for NvM access for use case 1a...................................24](#page-23-0) [Figure 8: Overview of memory allocation for use case 1b..........................................27](#page-26-0) [Figure 9: Port configuration for use case 1b...............................................................28](#page-27-0) [Figure 10: Sequence diagram of NvM access for use case 1b..................................29](#page-28-0) [Figure 11: Overview of memory allocation for use case 2..........................................31](#page-30-0) [Figure 12: Port configuration for use case 2...............................................................32](#page-31-0) [Figure 13: Sequence diagram of NvM access for use case](#page-32-0) 2....................................33 [Figure 14: Overview of memory allocation for use case 3..........................................35](#page-34-0) [Figure 15: Port configuration for use case 3...............................................................36](#page-35-0)

[Figure 16: Sequence diagram of NvM access for use case 3a –](#page-38-0) No dirty flag

[Figure 20: Sequence diagram of NvM access for use case 3b –](#page-45-0) No dirty flag

support [.................................................................................................................39](#page-38-0) [Figure 17: Sequence diagram of NvM access for use case 3a –](#page-39-0) Store Cyclic ..........40 [Figure 18: Sequence diagram of NvM access for use case 3a –](#page-41-0) Store at shutdown 42 [Figure 19: Sequence diagram of NvM access for use case 3a –](#page-43-0) Store Immediate...44

support [.................................................................................................................46](#page-45-0) [Figure 21: Sequence diagram of NvM access for use case 3b –](#page-46-0) Store cyclic ...........47 [Figure 22: Sequence diagram of NvM access for use case 3b –](#page-48-0) Store at shutdown 49 [Figure 23: Sequence diagram of NvM access for use case 3b –](#page-50-0) Store Immediately 51

**Table of Figures**

5 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-4-0"></span>**1 Introduction and functional overview**

software components.

application (end user).

This document gives an introduction to the basic AUTOSAR concepts on Non-volatile Memory as well as the various access mechanisms available for the application

A brief outline of the Non-volatile memory concepts is provided in chapter 4 while chapter 5 provides the various use cases on accessing Non-volatile memory from an

6 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

NvM NVRAM Manager NV Non-volatile

ROM Read-Only Memory RTE Runtime Environment SW-C Software Component

*Description:*

NVRAM Non-volatile Random Access Memory

NVRAM Block The NVRAM Block is the entire structure, which is needed to administrate and to store a block of NV data. NV Block The NV Block is a Basic Storage Object. It represents the part of a "NVRAM Block" which resides in the NV memory RAM Block The RAM Block is a Basic Storage Object. It represents the part of a

"NVRAM Block" which resides in the RAM.

write the RAM block of NVRAM blocks with NvMBlockUseSyncMechanism set TRUE.

"NVRAM Block" which resides in the ROM.

RAM Mirror RAM mirrors are NvM internal buffer used for operations that read and

ROM Block The ROM Block is a Basic Storage Object. It represents the part of a

*Abbreviation /* 

*Acronym:*

7 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_RTE.pdf

<span id="page-6-5"></span>[1] AUTOSAR Specification for Runtime Environment

<span id="page-6-4"></span>[3] AUTOSAR Specification for NVRAM Manager AUTOSAR\_SWS\_NVRAMManager.pdf

AUTOSAR\_EXP\_ModeManagementGuide.pdf

<span id="page-6-7"></span>[4] AUTOSAR Guide on Mode Management

<span id="page-6-2"></span>**3.2 Related standards and norms**

**3.3 Related specification**

<span id="page-6-3"></span>None

None

<span id="page-6-6"></span>[2] AUTOSAR Template Specification of Software Component AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<span id="page-6-1"></span>**3.1 Input documents** 

8 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

The "RAM Block" is a "Basic Storage Object". It represents the part of a "NVRAM Block"

It is composed of user data and (optionally) a CRC value and (optionally) a NV block

header. It is used to hold the live data. This is an optional part of NVRAM block.

<span id="page-7-0"></span>**4 Overall mechanisms and concepts**

<span id="page-7-2"></span>provided by NvM module, for more details refer [\[3\].](#page-6-4)

These basic storage objects are described below -

reside in different memory locations (RAM/ROM/NV memory).

**4.1.1 Basic storage objects** 

**4.1.1.1 RAM Block**

which resides in the RAM.

asynchronous) for the management and maintenance of the data.

Changeability and durability are attributes associated with data inside an ECU. Data whose values are changeable but available across the power cycles needs to be stored in the Non-volatile memory. NV Data is that data inside the Non-volatile memory. In AUTOSAR, application can access this Non-volatile memory only via the NVRAM Manager (NvM). This module provides the required services (synchronous /

Figure 1 shows the interaction between applications and memory stack along with the

Figure 1: Overview of memory stack in AUTOSAR

<span id="page-7-3"></span>Following sub sections will provide overview of different concepts and features

A "Basic Storage Object" is the smallest entity of a "NVRAM block". Several "Basic Storage Objects" can be used to build a NVRAM Block. A "Basic Storage Object" can

<span id="page-7-1"></span>**4.1 NvM and its features**

modules involved.

9 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

In addition to the Native NVRAM block, the Redundant NVRAM block provides enhanced fault tolerance, reliability and availability. It increases resistance against data corruption. The Redundant NVRAM block consists of two NV blocks, a RAM block and

The "ROM Block" is a "Basic Storage Object". It represents the part of a "NVRAM Block" which resides in the ROM. The "ROM Block" is an optional part of a "NVRAM

Contents of ROM Block are of persistent nature, which can't be modified during program execution and resides in ROM/Flash. It is used to provide default data in case

The "NV Block" is a "Basic Storage Object". It represents the part of a "NVRAM Block" which resides in the NV memory. The "NV Block" is a mandatory part of a "NVRAM

Contents of NV Block are of persistent nature that can be modified during program execution and resides in the Flash. It is composed of NV user data and (optionally) a CRC value and (optionally) a NV block header. It is used to hold the live data that are

The "Administrative Block" is a "Basic Storage Object". It resides in RAM. The

Contents of Administrative Block are of non-persistent nature and resides in the RAM. It is used to hold attribute/error/status information of the corresponding NVRAM blocks well as the block indices specifically for NVRAM blocks of type 'Dataset'. This is a

The Native NVRAM block is the simplest block management type. It allows storage

*NVM\_BLOCK\_NATIVE* type of NVRAM storage consists of the following basic storage

The following NVRAM Block Management types are supported by the NvM:

"Administrative Block" is a mandatory part of a "NVRAM Block".

to/retrieval from NV memory with a minimal overhead.

**4.1.1.2 ROM Block**

**4.1.1.3 NV Block**

of an empty or damaged NV block.

stored periodically/on request.

**4.1.1.4 Administrative Block**

<span id="page-8-0"></span>mandatory part of NVRAM block.

**4.1.2 Block Management types**

**4.1.2.1 Native NVRAM block**

Administrative Blocks:1

**4.1.2.2 Redundant NVRAM block**

 NV Blocks: 1 RAM Blocks: 1 ROM Blocks: 0..1

an Administrative block.

Block".

Block".

objects:

<span id="page-9-1"></span>10 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 2: Overview of Implicit synchronization

In case NV Block associated with a Redundant NVRAM block is deemed invalid (e.g. during read), an attempt is made to recover the NV Block using data from the incorrupt

*NVM\_BLOCK\_REDUNDANT* type of NVRAM storage consists of the following basic

The Dataset NVRAM block is an array of equally sized data blocks. The application

NVM\_BLOCK\_DATASET type of NVRAM storage consists of the following basic

The total number of configured datasets (NV+ROM blocks) must be in the range of

A specific dataset element is accessed by setting the corresponding index using the API NvM\_SetDataIndex. Elements with an index from 0 up to NvMNvBlockNum - 1 represent the NV Blocks, while the ones with an index from NvMNvBlockNum up to NvMNvBlockNum + NvMRomBlockNum - 1 represent the ROM blocks. The NVRAM Block user has to ensure that a valid dataset index is selected before accessing data

Two types of synchronization mechanisms are supported while accessing data to

In the Implicit synchronization, Application and NvM have concurrent access to a common RAM Block. Application writes/reads the data to/from RAM by invoking NvM

NV Block.

storage objects:

storage objects:

1..255.

<span id="page-9-0"></span>elements.

API's.

RAM Blocks: 1

Administrative Blocks: 1

 NV Blocks: 2 RAM Blocks: 1 ROM Blocks: 0..1

Administrative Blocks:1

**4.1.2.3 Dataset NVRAM block**

can at one-time access exactly one of this data block.

NV Blocks: 1..NvMNvBlockNum

ROM Blocks: 0..NvMRomBlockNum

**4.1.3 Synchronization Mechanism supported**

and from NvM module's RAM mirror.

**4.1.3.1 Implicit synchronization**

11 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

In this case, RAM Block is mapped to one SW-C and sharing of RAM block is not recommendable. Whenever SW-C accesses NVRAM using RAM block (temporary / permanent), it has to ensure the data consistency of the RAM block until ongoing

1. The application fills a RAM block with the data that has to be written by the NvM

2. The application issues the *NvM\_WriteBlock* or *NvM\_WritePRAMBlock* request

3. From now on the application must not modify the RAM block until success or failure of the request is signaled or derived via polling. In the meantime, the

4. An application can use polling to get the status of the request or can be informed

5. After completion of the NvM module operation, the RAM block is reusable for

1. The ECU state manager issues the *NvM\_WriteAll* request which transfers

2. The ECU state manager can use polling to get the status of the request or can

In Explicit synchronization, NvM defines a RAM mirror which is used to exchange data with the RAM block of Application. Application writes the data in RAM block and invokes NvM write API. NvM invokes API to read the RAM mirror and data is copied from RAM mirror to RAM block and finally to NV block. The data is transferred by the

application in both directions via callback routines, called by the NvM module.

Following steps need to be considered while using Implicit synchronization.

which transfers control to the NvM module.

contents of the RAM block may be read.

via a callback function asynchronously.

**Multi block write request (NvM\_WriteAll):**

be informed via a callback function.

control to the NvM module.

<span id="page-10-0"></span>**4.1.3.2 Explicit synchronization**

operation is completed by the NvM.

**Write request:**

module

modifications.

12 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

7. An application can use polling to get the status of the request or can be informed

6. From now on the application can read and write the RAM block again.

Figure 3: Overview of Explicit synchronization

<span id="page-11-0"></span>The advantage is that applications can control their RAM block in an efficient way. They are responsible for copying consistent data to and from the NvM module's RAM mirror using *ReadRamBlockFromNvM* / *WriteRamBlockToNvM*. Application has to

The drawbacks are the additional RAM that needs to have the same size as the largest NVRAM block that uses this mechanism and the necessity of an additional copy

This mechanism especially enables the sharing of NVRAM blocks by different applications, if there is a module (e.g. NvBlockSwComponentType) that synchronizes these applications and is the owner of the NVRAM block from the NvM module's

1. The application fills a RAM block with the data that has to be written by the NvM

2. The application issues the *NvM\_WriteBlock* or *NvM\_WritePRAMBlock* request. 3. The application might modify the RAM block until the routine

4. If the routine *NvMWriteRamBlockToNvM* is called by the NvM module, then the application has to provide a consistent copy of the RAM block to the destination requested by the NvM module. The application can use the return value E\_NOT\_OK in order to signal that data was not consistent. The NvM module will accept this *NvMRepeatMirrorOperations* times and then postpones the

ensure data integrity of RAM block while copying data to/from RAM mirror.

Following steps need to considered while using Explicit synchronization

*NvMWriteRamBlockToNvM* is called by the NvM module.

request and continues with its next request.

via a callback routine asynchronously.

5. Continuation only if data was copied to the NvM module:

between two RAM locations for every operation.

perspective.

**Write request:**

module.

13 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

**Multi block write request (NvM\_WriteAll):**

and then report the write operation as failed.

to generate CRC for NVRAM blocks as a configurable option.

be informed via a callback function.

(pointing at a ROM block) prior to calling this API.

regardless of the NVRAM block management type.

<span id="page-12-0"></span>**4.1.4 Other features**

tolerated.

values.

**4.1.4.2 Error recovery**

*NvMInitBlockCallback*).

**4.1.4.1 CRC based comparison**

3. Now the application can read and write the RAM block again.

by setting configuration parameter *NvMBlockUseCRCCompMechanism*.

control to the NvM module.

1. The ECU state manager issues the *NvM\_WriteAll* request which transfers

2. During *NvM\_WriteAll* job, if a synchronization callback (*NvM\_WriteRamBlockToNvM*) is configured for a block it will be called by the NvM module. In this callback the application has to provide a consistent copy of the RAM block to the destination requested by the NvM module. The application can use the return value E\_NOT\_OK in order to signal that data was not consistent. The NvM module will accept this *NvMRepeatMirrorOperations* times

4. The ECU state manager can use polling to get the status of the request or can

The NvM module internally uses CRC generation routines (8/16/32 bit) to check and

The NvM module provides an option to skip writing of unchanged data by implementing a CRC based compare mechanism. CRC based compare mechanism can be enabled

Note - In general, there is a risk that some changed content of an RAM Block leads to the same CRC as the initial content so that an update might be lost if this option is used. Therefore, this option should be used only for blocks where this risk can be

The NvM module provides implicit error recovery on read for NVRAM block management types NATIVE and REDUNDANT by loading default values (if configured via either the parameter *NvMRomBlockDataAddress* or the parameter

The explicit retrieval of ROM data is available for all block management types by calling the API NvM\_RestoreBlockDefaults. For DATASET, the related index must be set

The NvM module provides error recovery on read for NVRAM blocks of block management type *NVM\_BLOCK\_REDUNDANT* by loading the RAM block with default

The NvM module provides error recovery on write by performing write retries

14 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

In order to minimize the number of write cycles to the NV memory it is useful to only copy the content of those RAM Blocks to the corresponding NV Blocks, for which the data content has been changed by the NVRAM Block user. In order to enable this feature during the *NvM\_WriteAll* process the configuration parameter *NvMSetRamBlockStatusApi* has to be set to the value TRUE. In this case the NVRAM

In case of write verification, when a RAM Block is written to NV memory, the NV block

If the original content in RAM Block is not the same as read back, then write retries are performed. And if enabled, the production code error *NVM\_E\_VERIFY\_FAILED* is

For some NVRAM Blocks it might be required to preserve the data contents of the respective RAM Block from being overwritten during *NvM\_ReadAll*, in case the data stored in the respective NV Block is older than the one in the RAM Block (e.g. in case of a warm reset when the data in RAM was not yet written to NV memory). In such a case the RAM Block has to be allocated in a reset-safe (non-initialized) RAM area and the configuration parameter *CalcRamBlockCrc* has to be set to TRUE (this implies that the corresponding NV block(s) also has/have a CRC configured) and the parameter

After every change of the RAM Block data content the API *NvM\_SetRamBlockStatus* has to be called for the corresponding NVRAM Block, with the parameter BlockChanged set to TRUE. The NVRAM Manager will then recalculate the CRC of this RAM Block and store the result in an internal variable allocated in the reset-safe (non-initialized) RAM area. As a prerequisite for this NVRAM block either a valid permanent RAM Block (*NvMRamBlockDataAddress*) or an explicit synchronization

During every startup (*NvM\_ReadAll*) the NvM module calculates the CRC over such a RAM Block and if it matches with the stored CRC value the RAM Block will not be overwritten. In case the calculated CRC does not match with the stored one, the RAM Block will be overwritten with data read from the NV Block or, if this read attempt fails, with default data (if configured via either the parameter *NvMRomBlockDataAddress* or

In case the configuration parameter *NvMSetRamBlockStatusApi* is set to the value FALSE, the NVRAM Manager copies during the *NvM\_WriteAll* process the data content of the RAM Block to the corresponding NV Block for all NVRAM Blocks configured for WriteAll (configuration parameter *NvMSelectBlockForWriteAll* is set to the value TRUE) and having a permanent RAM Block (*NvMRamBlockDataAddress*) or an explicit synchronization callback function (*NvMReadRamBlockFromNvM*)

is immediately read back and compared with the original content in RAM Block.

If the read back operation fails, then read retries are not performed.

*NvMSetRamBlockStatusApi* has to be set to the value TRUE.

callback function (*NvMReadRamBlockFromNvM*) has to be configured.

**4.1.4.4.1 During startup phase (NvM\_ReadAll)**

the parameter *NvMInitBlockCallback*).

configured.

**4.1.4.4.2 During shutdown phase (NvM\_WriteAll)**

**4.1.4.4 RAM Block handling using the NvM\_SetRamBlockStatus API**

**4.1.4.3 Write Verification**

reported to DEM.

15 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Block user has to inform the NVRAM Manager after every change made in the RAM Block data the has to be informed by calling the API *NvM\_SetRamBlockStatus* for the corresponding NVRAM Block, with the parameter BlockChanged set to TRUE. This way this NVRAM Block will be marked as to be processed during the *NvM\_WriteAll*

The behavior of the NvM module during start-up (i.e. while processing the request NvM\_ReadAll) will be influenced by the two configuration parameters

In ECU projects, in which it is not important to react on configuration changes of the NVRAM Blocks, the parameter *NvMDynamicConfiguration* has to be set to FALSE. For NVRAM Blocks with the configuration parameter *NvMCalcRamBlockCrc* set to TRUE, the assigned RAM block is then checked for its validity. If the RAM block content is detected to be invalid, or if the parameter *NvMCalcRamBlockCrc* set to FALSE, the NV block is checked for its validity. A NV block, which is detected to be valid, is copied to its assigned RAM block. If an invalid NV Block is detected default data will be loaded (if configured via either the parameter *NvMRomBlockDataAddress* or the parameter

In case the configuration of NVRAM Blocks was changed, while the NV Blocks already stored in NV Memory still correspond to the old configuration, critical problems may arise during the *NvM\_ReadAll* process. An example for this is when a new NVRAM Block was added, the identifier of many other blocks might implicitly be changed, which

For such situations, it is possible to configure the NvM module so that it will not try to initialize RAM Blocks with data from NV memory. This has to be done by setting the value of the configuration parameter *NvMDynamicConfiguration* to TRUE. A change of the NVRAM configuration has to be indicated to the NvM module by modifying the configuration parameter *NvmCompiledConfigID* by the integrator. The NvM module stores this value in NV memory, using a separate NVRAM Block. With every execution of the start-up process (*NvM\_ReadAll*) the NvM module compares the value stored in NV memory with the value of the configuration parameter *NvmCompiledConfigID*. In case both values are different the value in the NV memory will be overwritten by the

In such a situation, there are two different possibilities how the NvM module will initialize the NVRAM Blocks during the processing of *NvM\_ReadAll*, based on the value of the corresponding configuration parameter *NvMResistantToChangedSw*.

 If the data of the respective NV block shall be ignored and instead default data (if configured via either the parameter *NvMRomBlockDataAddress* or the parameter *NvMInitBlockCallback*) shall be loaded, independent of the validity of an assigned RAM block, the value of the configuration parameter

 For the NVRAM Blocks, that need to have the RAM Block to be initialized with the data from NV memory, even in case of a configuration change, the

one from the configuration with the next shutdown process (*NvM\_WriteAll*).

*NvMResistantToChangedSw* has to be set to FALSE.

process.

*NvMInitBlockCallback*).

**4.1.4.5 Resistant to changed software**

NvMDynamicConfiguration and NvMResistantToChangedSw.

could lead to wrong data read from the NV memory.

configuration parameter *NvMResistantToChangedSw* has to be set to TRUE.

The behavior will be the same as when no configuration change occurs.

NvMResistantToChangedSw (must not be changed from TRUE to FALSE)

Note: Additional constraints may apply depending on the implementation of the used

Currently, there is an increasing demand for huge data blocks that have to be stored in NvRAM. These data are typically organized in huge arrays, but the update per driving cycle is usually local. Such an array is usually organized only in a single NvBlock. A more frequent update, e.g. after each driving cycle, shortens the lifetime

This feature offers the possibility of fragmenting a large block into smaller units. These fragments shall only be written if the content has been changed. The

The following picture shows the concept and the evolution of the NvRAM dataset mapping in case of local / spare updated data inside an array data element object.

modules NvM, Fee and Ea. Please refer to the respective user manuals.

of the ECU or requires the use of a larger DataFlash.

unchanged fragments shall be kept unchanged.

For blocks having *NvMResistantToChangedSw* set to TRUE the integrator has to ensure that the following configuration parameters must not be changed for the rest

of the ECU's lifetime, because otherwise it will not be possible to successfully

NvmBlockCrcType (if NvMBlockUseCrc is set to TRUE)

retrieve the data from NV memory:

 NvMStaticBlockIDCheck NvmNvramDeviceId

NvmBlockManagementType

NvmNvBlockBaseNumber

ShortName

NvMBlockUseCrc

NvmNvBlockLength

**4.1.4.6 Block Fragmentation**

16 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

17 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Note: The fragmentation can be implemented efficiently only when the NVM

<span id="page-16-0"></span>frequency.

**4.2.1 Interfaces**

**4.2 Accessing NvM using RTE**

**Client-server interface**

**NvDataInterface**

components.

elements are grouped according to the write frequency. The NVM elements shall be arranged in such a way that they are in either increasing or decreasing order of write

Details of possible Interfaces, Software component types to access NV data using

A client/server interface provides a number of operations that can be invoked on a server by a client. In case of services provided by NvM to the Application, NvM acts as server and Application acts as client. Also notifications to be provided to the Applications from NvM can be implemented using same; role of

A non-volatile data interface defines a number of *VariableDataPrototypes* to be exchanged between non-volatile block components and atomic software components. These *VariableDataPrototypes* can be mapped to complete RAM block or elements of RAM block implemented inside non-volatile block

<span id="page-16-1"></span>RTE are listed in this section, for more details refer [\[1\]](#page-6-5) and [\[2\].](#page-6-6)

client and server is exchanged in this case.

18 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-17-0"></span>**4.2.2 Accessing NV Data using ServiceSwComponent**

callbacks using the SW-C template.

Dedicated set of ports available for each block.

RAM block and by NvM to restore the NV block.

<span id="page-17-1"></span>**4.2.3 Accessing NV Data using NvBlockSwComponent**

single or multiple SW-C's using a NV-Data Interface.

user of the NvBlock acts as the server.

Interface.

ServiceSwComponent.

NvM.

**Restoring Default Value**

**Handling Notifications**

**Benefits:**

notifications.

**Benefits:**

RTE.

the RAM block.

NvM is configured as ServiceSwComponent. Here SW-C(s) which wants to read/write data to NVRAM needs to utilize the standard NvM services using a Client-Server

Refer *[Use case 1](#page-20-1)* and *[Use case 2](#page-29-0)* for more details on using NvM as

Enables basic generic configuration to accommodate NvM services and

Application is abstracted from Block Identifier of NVRAM Block allocated by

If Application is maintaining the RAM Blocks, it can define ParameterDataPrototypes local to a SW-C using PerInstanceParameter or ConstantMemory configuration which can be used by the SW-C to restore the

Notifications from NvM to the Application are implemented by the RTE using a Client-Server Interface in the scenario of which NvM acts as the client and the

In case of NvM being used via a ServiceSwComponent, the NvM uses generic Client-Server API mapped to a r-port of the NvM ServiceSwComponent i.e. Rte\_Call() which is connected to the p-port of the user of the NvBlock (SW-C).

Here NvM is configured as NvBlockSwComponent in RTE and can be utilized to create RAM Blocks (mirrors) of its own which can be written/read partially or completely by a

Along with this, the Client-Server Interfaces are used for the NvM services and

Each block is identified and has a dedicated RAM block allocated by the

Application SW-C implementation are independent of the name and type of

 RAM block can be shared between multiple SW-C's via partial data mapping mechanisms provided by RTE (PortInterfaceMapping, NvDataMapping).

Refer *[Use case 3](#page-33-0)* for more details on using NvM as NvBlockSwComponent.

Less memory is used to implement RAM blocks.

Application always access RAM blocks via port interfaces resulting into a

 User can utilize the dirtyFlag mechanism to enable a writing strategy in the NvBlockSwComponent instead of implementing a writing strategy in the

NvBlockDescriptor inside a NvBlockSwComponent allows configuration of optional ROM blocks using *ParameterDataPrototype*. This ROM block constant is used as an *initValue* to which the RAM block can be restored to after

Notifications from NvM to the Application are implemented by the RTE using a Client-Server Interface in the scenario of which NvM acts as the client and the

In case of NvM being used via a NvBlockSwComponent, the NvM uses standard callback API's provided by RTE for each *NvBlockDescriptor* having *RoleBasedPortAssignment* for a ClientServerPort (r-port) with a *NvMNotifyJobFinished* or *NvMNotifyInitBlock* role i.e. *Rte\_NvMNotifyInitBlock*()

There are different strategies in AUTOSAR to restore RAM blocks to their previous

Individual blocks can be explicitly read one-by-one using *NvM\_ReadBlock/NvM\_ReadPRAMBlock* from the Initialization runnables called using

A more optimized approach is to read all such blocks where data persistence is required using a single NvM request *NvM\_ReadAll.* All such NvM blocks are configured to be applicable for NvM\_ReadAll. Any block to be read during *NvM\_ReadAll* has to either have explicit synchronization or have a permanent RAM block. Figure 4 shows the process of restoration of RAM block using *NvM\_ReadAll*. Further information about

more modular approach.

initialization of the RTE or a partition.

user of the NvBlock acts as the server.

and *Rte\_NvMNotifyJobFinished*().

<span id="page-18-0"></span>**4.3 Initialization of RAM Blocks from NVRAM**

values i.e. the values held before going into last shutdown.

the AUTOSAR startup process is mentioned in [\[4\].](#page-6-7)

Application software.

**Restoring Default Value**

**Handling Notifications**

InitEvent during *Rte\_Init().*

19 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

BswM NvM

NvM\_ReadAll()

BswM\_NvM\_CurrentJobMode(SID\_NvM\_ReadAll,NVM\_REQ\_OK)

Rte\_SetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

20 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-19-0"></span>Figure 4: Sequence diagram for Initialization of RAM block

AppVar = Rte\_RamBlock

[if NvM\_ReadAll Finished]: Rte\_Start()

**sd Initialization**

**BSW Cyclic Task**

SWC1 RTE

BswM\_MainFunction()

Rte\_RamBlock = NvMBuffer

Rte and SWC Initialized

Rte\_Read\_PR\_NvD\_Data0(&AppVar)

First Call after Init

BswM\_MainFunction()

\*NvM\_MainFunction()

AUTOSAR CP R22-11

Multi Block Request Received

In this use case, SW-C is responsible for allocating RAM blocks that are used to access NVRAM block via Client-

In this use case, the RAM block is

PerInstanceMemory and is used to access NVRAM block via Client-Server

C's using a NV-Data Interface.

In this scenario, the RTE allocates the RAM Blocks according to the definition in the NvBlockSwComponent and those are then partially/completely written/read by a single or multiple SW-

allocated in the RTE using

21 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Implicit Synchronization is configured for the particular NvMBlockDescriptor for this use case (*NvMBlockUseSyncMechanism* parameter set to false). This mechanism is

The use-cases are segregated with respect to allocation of RAM blocks by Application or the RTE. In the majority of use-cases, all of the services are implemented by the

It is assumed that the RAM blocks have been initialized from the NVRAM on startup

This use cases are applicable to all types of NVRAM blocks specified in section 4.1.2.

Following table provides overview of all use cases described in the below sub-sections:

<span id="page-20-1"></span>**5.1 Case 1: Application SW-C accessing NVRAM Blocks having no** 

In all the scenarios covered by the use-case, NvM is configured in the form of a ServiceSwComponent. Any Application SW-C which wants to read/write data to NVRAM needs to utilize the standard NvM services using a Client-Server Interface.

Set of ports can be uniquely mapped to a NvMBlockDescriptor using the Port Defined

The above use case is categorized further into two scenarios depending on the type

**5.1.1 Case 1a: Application providing reference to its RAM data area**

server ports.

ports.

using one of the possible strategies within AUTOSAR elaborated in section [4.3.](#page-18-0)

*Section Title Description*

NVRAM Blocks having no

NVRAM blocks which have

NVRAM block using an

Argument Value to determine the Identifier of the NvBlock.

also known as "Using Temporary RAM Block by NvM".

NvBlockSwComponentType

[5.1](#page-20-1) Application SW-C accessing

Permanent RAM block

[5.2](#page-29-0) Application SW-C accessing

Permanent RAM blocks

[5.3](#page-33-0) Application SW-C accessing

**Permanent RAM block**

<span id="page-20-2"></span>NvM Block Synchronization used:

<span id="page-20-0"></span>**5 Use Case Summary**

RTE and used by the Application.

22 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

In this scenario, the Application provides the reference of RAM data area as an argument as part of the *NvM\_ReadBlock* / *NvM\_WriteBlock* API's. Thus, it is the responsibility of the User (SW-C) to ensure data consistency for the RAM data (e.g.

Figure 5 provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer sequence

Figure 5: Overview of memory allocation for use case 1a

<span id="page-21-0"></span>Figure 6 shows port configuration used to access NvM interfaces by user (SWC1 /

SWC2), here NvM is configured as ServiceSwComponentType.

*NvMRamBlockDataAddress* parameter is not configured for this use case.

writing into the RAM data area while NvM is using it).

diagram in figure 7.

23 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 6: Port configuration diagram for use case 1a

NvM\_WriteBlock / NvM\_ReadBlock/...

**Nv M**

NvMService interface is used to send commands to the NvM. Some of the

NvM\_PS\_NvMBlock0

**Nv MSWC** «ServiceSwComponentType»

NvM\_PAdmin\_NvMBlock0

NvM\_PNIB\_NvMBlock0

NvM\_PNJF\_NvMBlock0

NvM\_PS\_NvMBlock1

NvM\_PAdmin\_NvMBlock1

NvM\_PNIB\_NvMBlock1

NvM\_PNJF\_NvMBlock1

**Request2**

**...**

**Request1**

Rte\_Call\_<P>\_NvMNotifyJobFinished / Rte\_Call\_<P>\_NvMNotifyInitBlock

<span id="page-22-0"></span>Following ports are required to be configured –

*RestoreBlockDefaults*

*SetRamBlockStatus*

 *EraseBlock GetDataIndex GetErrorStatus InvalidateNvBlock*

**AUTOSAR UseCase1a**

NvMService

**SWC1**

NvMAdmin

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

**SWC2**

NvMServices

NvM Admin

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

*ReadBlock*

*WriteBlock*

*SetDataIndex*

basic operations supported are:

NvM\_JobEndNotification()

Ram Block Provided -> SWC1\_RamBlk Fee\_Write/Ea\_Write()

Note: - Services provided by NvM are configurable as per the "NVRAM

NvMAdmin interface is used to order some administrative operations to the

NvM\_NotifyInitBlock interface is used by the NVM to request users to

NvM\_NotifyJobFinished interface is used by the NVM to notify the end of

SWC1 Rte NvM Ea/Fee

void \* Rte\_SrcPtr = &SWC1\_RamBlk;

:E\_OK

Rte\_Call\_NvM\_PNJF\_NvMBlock0\_JobFinished (SID\_WriteBlock,NVM\_REQ\_OK)

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

provide the default values. Following operation is supported.

Manager API configuration classes" specified in [\[3\].](#page-6-4)

NVM. Following operation is supported.

job. Following operation is supported.

Rte\_Call\_NvM\_Service\_WriteBlock(&SWC1\_RamBlk)

Figure 7 shows how application can access NvM in this scenario:

NvM\_MainFunction()

*SetBlockProtection*

*InitBlock*

**sd Scenario1A**

**Scheduler/OS**

*JobFinished*

SWC1\_RamBlk protection ends

SWC1\_NvMJobFinishedNotification (SID\_WriteBlock.NVM\_REQ\_OK)

Operation Invoked Event()

Set Event (SWC1\_EvTask,OpInvokedEv\_NJF)

SWC1\_RamBlk shall be protected from this point

<span id="page-23-0"></span>24 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 7: Sequence diagram for NvM access for use case 1a

In this use case, RAM Blocks are not present and thus user (SW-C) have to be synchronized to guarantee that no unsuitable accesses to the RAM data take

This use case is applicable to scenarios where NvData mapped to NvMBlock are not shared between different SW-C's. Application has to ensure data

For Data consistency, application should not access application RAM data provided to the NvBlock after call to *NvM\_ReadBlock* / *NvM\_WriteBlock* until it has been notified - via the JobFinished callback - that the job was successful.

ConfigurationFiles/NvDataHandling*\_ServiceSwComponent\_ImplicitSynchroniz*

Operation Invoked Events

Invoked Events SetBlockProtection

Invoked Events NotifyInitBlock

consistency while accessing application RAM data area concurrently.

Refer below complete configuration prepared for this use case.

Details of configuration applicable to this use case is as shown below:

Client SWC1 Server NvM

WriteBlock, ReadBlock, RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

Client SWC1 Server NvM

Interface NvMNotifyInitBlock

Client NvM Server SWC1

Interface NvMNotifyJobFinished Client NvM Server SWC1

R-Port NvM\_Service P-Port NvM\_PS\_NvMBlock0

R-Port NvM\_Admin P-Port NvM\_PAdmin\_NvMBlock0

R-Port NvM\_PNIB\_NvMBlock0 P-Port NvM\_NotifyInitBlock

Interface NvMService

Interface NvMAdmin

CallPoints SetBlockProtection Operation

CallPoints NotifyInitBlock Operation

25 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

R-Port NvM\_PNJF\_NvMBlock0 P-Port NvM\_NotifyJobFinished

**Applicability:**

**Configuration:**

*ation/\*.arxml*

**Configuration for SWC1:**

Synchronous Server

Synchronous Server

Synchronous Server

CallPoints

Configuration files –

place during NVRAM operations.

AUTOSAR CP R22-11

WriteBlock, ReadBlock, RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

WriteBlock, ReadBlock, RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

SetBlockProtection

NotifyInitBlock

NotifyJobFinished

Invoked Events NotifyJobFinished

26 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Synchronous Server

**Configuration for SWC2:**

Synchronous Server

Synchronous Server

Synchronous Server

Synchronous Server

**Synchronization)**

CallPoints SetBlockProtection

CallPoints NotifyInitBlock

<span id="page-25-0"></span>CallPoints NotifyJobFinished

CallPoints

CallPoints NotifyJobFinished Operation

Interface NvMService

Interface NvMAdmin

Client SWC2 Server NvM

Interface NvMNotifyInitBlock Client NvM Server SWC2

Interface NvMNotifyJobFinished Client NvM Server SWC2

this use case (*NvMBlockUseSyncMechanism* parameter set to true).

using *NvMReadRamBlockFromNvCallback* parameter.

Client SWC2 Server NvM

WriteBlock, ReadBlock, RestoreBlockDefaults, GetErrorStatus, SetRamBlockStatus, Get/SetDataIndex etc.

R-Port NvM\_Service P-Port NvM\_PS\_NvMBlock1

R-Port NvM\_Admin P-Port NvM\_PAdmin\_NvMBlock1

R-Port NvM\_PNIB\_NvMBlock1 P-Port NvM\_NotifyInitBlock

R-Port NvM\_PNJF\_NvMBlock1 P-Port NvM\_NotifyJobFinished

**5.1.2 Case 1b: NvM fetches application RAM data via callback (NvM Explicit** 

NvM Block Descriptor is required to be configured to have explicit synchronization for

In this scenario, data is maintained locally by the application SW-C. A call to *NvM\_WriteBlock* will start the process but the data can be modified till that point in time when a callback referred by configuration parameter *NvMWriteRamBlockToNvCallback* occurs. The data is copied from the application data area to the NvM Ram Mirror as part of this callback. Similarly, during read operation, application data area is updated from NvM module's mirror via callback configured

Operation Invoked Events

Operation Invoked Events

Operation Invoked Events

Operation Invoked Events

27 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 8: Overview of memory allocation for use case 1b

<span id="page-26-0"></span>Figure 9 shows port configuration used to access NvM interfaces by user (SWC1 /

SWC2), here NvM is configured as ServiceSwComponentType.

This is similar to a deferred operation where unlike earlier scenarios, an SW-C can modify its data after a call to *NvM\_WriteBlock* even when it is not yet written to an NV Block, as data area is accessed only during callback (protection needs to be ensured

Figure 8 provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer sequence

The callbacks are implemented using a Client Server Interface specified in [4.2.](#page-16-0)

during the callback).

diagram in figure 10.

NvM\_PS\_NvMBlock0

NvM\_PAdmin\_NvMBlock0

**Nv MSWC** «ServiceSwComponentType»

NvM\_PNIB\_NvMBlock0

NvM\_PNJF\_NvMBlock0

NvM\_PM\_NvMBlock0

NvM\_PS\_NvMBlock1 NvM\_PAdmin\_NvMBlock1

NvM\_PNIB\_NvMBlock1

NvM\_PNJF\_NvMBlock1

NvM\_PM\_NvMBlock1

**Request1**

Rte\_Call\_<P>\_ReadRamBlockFromNvM / Rte\_Call\_<P>\_WriteRamBlockToNvM / Rte\_Call\_<P>\_NvMNotifyJobFinished/ Rte\_Call\_<P>\_NvMNotifyInitBlock

**Request2 ...**

28 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 9: Port configuration for use case 1b

**Nv M**

NvM\_WriteBlock/ NvM\_ReadBlock/ NvM\_SetRamBlockStatus/...

Refer section [5.1.1](#page-20-2) for details of operation for ports NvMService, NvMAdmin,

 NvM\_Mirror interface used to update data from NvM Mirror to application RAM data or from application RAM data to NvM Mirrors. Following

NvM\_NotifyInitBlock and NvM\_NotifyJobFinished.

**NVMBuffer[size = biggest block]**

operations are supported. *ReadRamBlockFromNvM WriteRamBlockToNvM*

Figure 10 shows how application can access NvM in this scenario:

Following ports are required –

<span id="page-27-0"></span>NVM Mirror

**AUTOSAR UseCase1b**

NvMService

**SWC1**

NvMAdmin

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

NvM\_Mirror

NvMServices

**SWC2**

NvMAdmin

NvM\_Mirror

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

NvM\_JobEndNotification()

Fee\_Write/Ea\_Write()

Ram Block Provided -> NvMBuffer

29 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 10: Sequence diagram of NvM access for use case 1b

In this use case, NvM users (SW-C) can control their data in a more efficient way as they are responsible for copying consistent data to and from the NvM module's RAM mirror. It is possible to modify application data just before writing

SWC1 Rte NvM Ea/Fee

Rte\_Call\_NvM\_Service\_WritePRAMBlock()

NvM\_MainFunction()

SWC1\_RamBlk protection ends

SWC1\_RamBlk protection starts SWC1\_NvMGetMirror(&DstPtr)

SWC1\_NvMJobFinishedNotification (SID\_WriteBlock.NVM\_REQ\_OK)

Operation Invoked Event()

Set Event (SWC1\_EvTask,OpInvokedEv\_NJF) NvM\_WritePRAMBlock(NvMBlock0): Std\_ReturnType

:E\_OK

Rte\_Call\_NvM\_PM\_NvMBlock0\_WriteRamBlockToNvM (&NvMBuffer)

Rte\_Call\_NvM\_PNJF\_NvMBlock0\_JobFinished (SID\_WriteBlock,NVM\_REQ\_OK)

The drawback is need of an additional RAM in NvM module that needs to have the same size as the NVRAM block and the necessity of an additional copy for

<span id="page-28-0"></span>**Applicability:**

**sd Scenario1B**

**Scheduler/OS**

Copy SWC1\_RamBlk to NvMBuffer

into RAM mirror.

read / write operation.

30 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

The (ArTyped)PerInstanceMemory is allocated as RAM block in the RTE and can be accessed by the Application SW-C using *Rte\_Pim* API. In this scenario, it is invalid for

**Configuration:**

**For SWC1:**

Synchronous Server

**For SWC2:**

Synchronous Server

Configuration file – *ConfigurationFiles/*

CallPoints SetMirror, GetMirror

<span id="page-29-0"></span>CallPoints SetMirror, GetMirror

Refer below configuration for NvM\_Mirror:

Interface NvMMirror

Interface NvMMirror

**have Permanent RAM blocks**

*NvM\_ReadPRAMBlock/NvM\_WritePRAMBlock*.

two SW-C's to use the RAM block for their purpose.

Refer below complete configuration prepared for this use case

NvM\_NotifyJobFinished is the same as provided in section [5.1.1.](#page-20-2)

Client NvM Server SWC1 R-Port NvM\_PM\_NvMBlock0 P-Port NvM\_Mirror

Client NvM Server SWC2 R-Port NvM\_PM\_NvMBlock1 P-Port NvM\_Mirror

*NvDataHandling\_ServiceSwComponent\_ExplicitSynchronization /\*.arxml*

Configuration for service ports NvMService, NvMAdmin, NvM\_NotifyInitBlock and

Operation

Operation

**5.2 Case 2: Application SW-C accessing NVRAM blocks which** 

In this scenario, RAM blocks are configured in the form of Per Instance Memory in RTE. The reference to the created Per Instance Memory is given in the NvMBlockDescriptor configuration using the *NvMRamBlockDataAddress* parameter.

NvM Block Descriptor is configured to have implicit synchronization for this use case (*NvMBlockUseSyncMechanism* parameter set to false). In case of permanent RAM blocks configured in NvM, NvM provides dedicated API's to request services regarding

Additionally, if the User has a need to provide temporary RAM blocks even though a permanent one is configured in the system, *NvM\_ReadBlock/NvM\_WriteBlock* API is used to provide the temporary RAM block address. Such API's have precedence over

the Permanent RAM blocks i.e. *NvM\_ReadPRAMBlock/NvM\_WritePRAMBlock.*

Invoked Events SetMirror, GetMirror

Invoked Events SetMirror, GetMirror

31 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 11: Overview of memory allocation for use case 2

<span id="page-30-0"></span>Figure 12 shows port configuration used to access NvM interfaces by user (SWC1 /

SWC2), here NvM is configured as ServiceSwComponentType.

In general, there are two different kinds of Per Instance Memory available which are varying in the typing mechanisms. 'C' typed PerInstanceMemory is typed by the description of a 'C' typedef whereas arTypedPerInstanceMemory (AUTOSAR Typed Per Instance Memory) is typed by the means of an AutosarDataType. Nevertheless,

Figure 11 provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer sequence

both kinds of Per Instance Memory are accessed via the Rte\_Pim API.

diagram in figure 13.

NvM\_PS\_NvMBlock0

NvM\_PAdmin\_NvMBlock0

**Nv MSWC** «ServiceSwComponentType»

NvM\_PNIB\_NvMBlock0

NvM\_PNJF\_NvMBlock0

NvM\_PS\_NvMBlock1

NvM\_PAdmin\_NvMBlock1

NvM\_PNIB\_NvMBlock1

NvM\_PNJF\_NvMBlock1

NvM\_WriteBlock / NvM\_ReadBlock/...

**Request1**

Rte\_Call\_<P>\_NvMNotifyJobFinished / Rte\_Call\_<P>\_NvMNotifyInitBlock

**Request2 ...**

32 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 12: Port configuration for use case 2

**Nv M**

**Nv Block1.Nv MRamBlock DataAddress**

<span id="page-31-0"></span>Refer section [5.1.1](#page-20-2) for details of opertation for ports NvMService, NvMAdmin,

NvM\_NotifyInitBlock and NvM\_NotifyJobFinished.

**AUTOSAR UseCase2**

NvMService

**SWC1**

NvMAdmin

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

NvMServices

**SWC2**

**SWC1:: Rte\_Pim\_PIMem0\_SWC1 : uint8**

NvMAdmin

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

**SWC2:: Rte\_Pim\_PIMem0\_SWC2 : (struct {uint16 v al1; uint8 v al2;})**

> **Nv Block0.Nv MRamBlock DataAddress**

Figure 13 shows how application can access NvM in this scenario:

Ram Block Provided -> Rte\_Pim\_PIMem0\_SWC1 Fee\_Write/Ea\_Write()

33 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

*NvDataHandling\_ServiceSwComponent\_PerInstanceMemory/\*.arxml*

Refer below complete configuration prepared for this use case

Figure 13: Sequence diagram of NvM access for use case 2

JobFinished callback - that the job was successful.

NvM\_MainFunction()

environments in this use case.

Set Event (SWC1\_EvTask,OpInvokedEv\_NJF)

Rte\_Pim\_PIMem0\_SWC1 shall be protected from this point

Rte\_Call\_NvM\_Service\_WritePRAMBlock()

\*Rte\_Pim\_PIMem0\_SWC1 = AppData()

Operation Invoked Event()

SWC1\_NvMJobFinishedNotification (SID\_WriteBlock.NVM\_REQ\_OK)

> Rte\_Pim\_PIMem0\_SWC1 protection ends

RTE does not ensure data consistency for the access to Per Instance Memory. An application is responsible for consistency of accessed data. For Data consistency, application should not access NV Data after call to *NvM\_ReadBlock* / *NvM\_WriteBlock* until it has been notified - via the

SWC1 Rte NvM Ea/Fee

:E\_OK

(SID\_WriteBlock,NVM\_REQ\_OK)

NvM\_WritePRAMBlock(NvMBlock0): Std\_ReturnType

NvM\_JobEndNotification() Rte\_Call\_NvM\_PNJF\_NvMBlock0\_JobFinished

The PerInstanceMemory is allocated as RAM block in the RTE and can only be accessed by that SW-C. Thus, same data cannot be shared between two or more SW-C's. The "Access to NVRAM blocks" should not be used in multi core

<span id="page-32-0"></span>**Applicability:**

**sd Scenario2**

**BSW Cyclic Task**

**Configuration:**

Configuration file – *ConfigurationFiles/*

34 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Additionally, if the User has a need to provide temporary RAM blocks even though mirrors are configured in the system, *NvM\_ReadBlock/NvM\_WriteBlock* API are used

Configuration for service ports NvMService, NvMAdmin, NvM\_NotifyInitBlock and

**5.3 Case 3: Application SW-C accessing NVRAM block using an** 

In this scenario, an NvBlockSwComponent in RTE is used to create RAM Blocks as part of its NvBlockDescriptor which can be written/read partially or completely by a single or multiple SW-C's using a NV-Data Interface. These RAM blocks are accessed using mirrors in the NvM. Optionally ROM Blocks can be created as part of

Along with this, the Client-Server Interfaces are used for the NvM services and

NvM Block Descriptor is configured to have explicit synchronization for this use case

Moreover, optionally if configured, Rte can trigger data writing internally to NvM using the NvBlockSwComponent so that the Application does not have to explicitly utilize the

Note: - In case of *dirtyFlag*=TRUE, NvM\_WriteBlock/NvM\_SetRamBlockStatus are not requested via Client Server Interfaces. In case of *dirtyFlag*=FALSE, all services are

As explained above in section [4.1.3.2,](#page-10-0) whenever NvM is triggered to write or read data from the NVRAM, it fetches/updates the RAM block via callbacks

NvM\_NotifyJobFinished is the same as provided in section [5.1.1.](#page-20-2)

Refer below table for configuration for Per Instance Memory:

struct {uint16 val1;

(*NvMBlockUseSyncMechanism* parameter set to true).

(*Rte\_GetMirror/Rte\_SetMirror*) which are implemented in RTE.

uint8 val2;}

**NvBlockSwComponentType**

**For SWC1:**

**For SWC2:**

Per Instance

Per Instance

NvBlockDescriptor.

notifications.

Type-Definition

Type-Definition uint8 Owner SWC1

<span id="page-33-0"></span>Owner SWC2

Memory PIMem0\_SWC1

Memory PIMem0\_SWC2

Client Server Interface for writing.

requested via Client Server Interfaces

35 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 14: Overview of memory allocation for use case 3

<span id="page-34-0"></span>Figure 15 shows port configuration used to access NvM interfaces by user (SWC1 /

SWC2 /SWC3), here NvM is configured as NvBlockSwComponent.

to provide the temporary RAM block address and in that case NvM uses the RAM block argument instead of the mirror. Such API's have precedence over

Note: - Implicit synchronization is not recommendable while using

Figure 14 provides an overview of memory allocation in Application and NvM as per this use case. For details about interaction between these modules refer figure 16 to

*NvM\_ReadPRAMBlock/NvM\_WritePRAMBlock*.

NvBlockSwComponentType.

23.

**Nv M-Nv Block** «NvBlockSwComponentType»

**Nv BlockDescriptor0**

**Nv BlockDescriptor1**

NvM\_NvData0

NvM\_NvData1

NvM\_NvData3 NvM\_PS\_NvMBlock1 NvM\_PAdmin\_NvMBlock1 NvM\_PNIB\_NvMBlock1

NvM\_PNJF\_NvMBlock1

**Request2**

**...**

**Request1**

NvM\_NvData2

NvM\_PS\_NvMBlock0 NvM\_PAdmin\_NvMBlock0 NvM\_PNIB\_NvMBlock0 NvM\_PNJF\_NvMBlock0

36 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Figure 15: Port configuration for use case 3

**Nv M**

NvM\_WriteBlock/ NvM\_ReadBlock/ NvM\_SetRamBlockStatus/...

d <-> rb1.x(0)

c <-> rb1.y

a <-> rb1.x(0)

b <-> rb1.x(4:1)

nvData0 <-> rb0

<span id="page-35-0"></span>Refer section [5.1.1](#page-20-2) for details with respect to operations provided by the Client Server Interfaces for ports NvMService, NvMAdmin, NvM\_NotifyInitBlock and

Note:- Mapping between NVRAM BlockId of NvM and NvBlockDescriptor is done using configuration parameters *RteNvmBlockRef* and *RteSwNvBlockDescriptorRef* of

NvM\_NotifyJobFinished.

**AUTOSAR UseCase3**

nvData0: struct0 { uint32 a; uint8 b; } nvData0;

> nvData1: boolean a;

nvData2: uint8 b;

nvData3: uint16 c;

NVM Mirror

nvData4: boolean d; NvMService NvMAdmin

NvData0

NvMServices

NvData3 NvData4

**NVMBuffer[size = biggest block]**

nvData1

NvData2

NvMAdmin NvM\_NotifyInitBlock

**SWC3**

NvM\_NotifyJobFinished

NvM\_NotifyInitBlock

NvM\_NotifyJobFinished

**SWC2**

**SWC1**

*RteNvRamAllocation* container in RTE.

AUTOSAR CP R22-11

ramblock0: struct0 { uint32 a; uint8 b; } rb0;

ramblock1: struct1 { uint16 y; uint8 x; } rb1;

Rte\_Call\_<P>\_ReadRamBlockFromNvM / Rte\_Call\_<P>\_WriteRamBlockToNvM / Rte\_Call\_<P>\_NvMNotifyJobFinished/ Rte\_Call\_<P>\_NvMNotifyInitBlock

nvData0 is completely

Bits 0 to 3 of variable b are mapped to Bits 4 to 1 of

Boolean variable a is mapped to Bit 0 of element

Boolean variable d is mapped to Bit 0 of element

Variable c is completely mapped element y of rb1.

mapped to rb0

element x of rb1.

x of rb1.

x of rb1.

This use case gives advantage over other use cases as one RAM block can be shared between multiple SW-C's or BSW, completely or partially and thus reduce resource overhead. Also Data mapping allows accessing NV data

Different writing strategies which define the frequency of writing NV data to NV memory are possible and RTE is responsible to handle this writing operations.

It is the responsibility of the RTE to ensure data consistency while NV Data is

NvBlockD escriptor

Intermedi ate mapped NvData

NvD\_str0 \_0

NvD\_8bit \_0.b(0)

NvD\_8bit \_0.b(4:1)

NvD\_16bi t\_0

NvD\_8bit \_0.b(0)

Mapping to Ram

NVBD\_0.RAMBlock = NvD\_str0\_0

NVBD\_1.RAMBlock .x = NvD\_8bit\_0

NVBD\_1.RAMBlock .x = NvD\_8bit\_0

NVBD\_1.RAMBlock .y = NvD\_16bit\_0

NVBD\_1.RAMBlock .x = NvD\_8bit\_0

Block

37 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

**Table 1**

NV Data mapping considered in the above example is described in below table.

**Element User NvBlockDescriptor Description**

**nvData Element** **RAM Block** 

**Applicability:**

accessed.

**Configuration:**

SWC1 NvD\_str0\_0

0

SWC2 NvD\_4bit\_0

0

0

NvD\_flag0\_

NvD\_16bit\_

NvD\_flag0\_

SWC2

SWC3

<span id="page-36-0"></span>SWC3

nvData0 rb0 SWC1 NvBlockDescriptor0

nvData2.b rb1.x(4:1) SWC2 NvBlockDescriptor1

nvData1.a rb1.x(0) SWC2 NvBlockDescriptor1

nvData4.d rb1.x(0) SWC3 NvBlockDescriptor1

nvData3.c rb1.y SWC3 NvBlockDescriptor1

without need of additional buffers.

Configuration for NvData ports is shown below:

User User Data User Port AccessType

PR\_NvIf\_st

R\_NvIf\_flag

PR\_NvIf\_4

PR\_NvIf\_1

P\_NvIf\_flag

rSig Write/Read NvBD\_0

Sig Read NvBD\_1

bitSig Write/Read NvBD\_1

6bitSig Write/Read NvBD\_1

Sig Write NvBD\_1

38 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

RTE does not implicitly trigger NvM for the writing operation. The user SW-C has to

Data Type

NvD\_flag0\_0 boolean NvD\_4bit\_0 uint8 NvD\_16bit\_0 uin16 NvD\_8bit\_0 uint8

struct {uint32 a;

struct {uint32 a;

struct {uint16 x;

RteNvmBlockRef RteSwNvBlockDescriptorRef

/NvM0/NvMBlockDescriptor0 /NvM\_Service/Component/NvM/NVBD\_0

/NvM0/NvMBlockDescriptor1 /NvM\_Service/Component/NvM/NVBD\_1

**5.3.1 Case 3a: Using Rte Explicit S/R Communication**

NvBlockDescriptor the RAM block of which is being updated.

initiate the request using the Client-Server port Interface.

Mapping between NvBlockDescriptor and NvM block Id is done using

This scenario is further categorized depending on the type of sender-receiver communication used by the Application software to access the RAM block and the

In this scenario, Rte Explicit API's i.e. *Rte\_Write/Rte\_Read/Rte\_DRead* are used to update or read the RAM block or an element of a RAM block. Rte Explicit API's

The Rte Explicit API simply modify the RAM block in the most basic use-case. The scope of the Rte Explicit request can be extended using the configuration of the

*NvDataHandling\_NvBlockSwComponent\_RteExplicitCommunication/\*.arxml*

There are four types of scenarios possible with respect to the writing strategy between

normally perform the writing or reading operation before the Rte request returns.

Refer below complete configuration prepared for this use case

uint8 b;}

uint8 b;}

uint8 y;}

*RteNvRamAllocation* container in RTE.

NvD\_str0\_0

NVBD\_0.RAMBlock

NVBD\_1.RAMBlock

<span id="page-37-0"></span>respective writing strategy.

**Configuration:**

RTE and NvM:

Configuration file – *ConfigurationFiles/*

**5.3.1.1 No Dirty Flag Support**

Ram Block Provided -> NvMBuffer

Fee\_Write/Ea\_Write()

NvM\_JobEndNotification()

39 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

As DirtyFlag support is disabled, *NvBlockNeeds* configuration is not applicable.

<span id="page-38-0"></span>Figure 16: Sequence diagram of NvM access for use case 3a – No dirty flag support

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, *supportDirtyFlag* parameter for NvBD\_0 NvBlockDescriptor is configured as False.

Rte\_NvMNotifyJobFinished\_NvMB\_BlkDesc0 (SID\_WriteBlock,NVM\_REQ\_OK)

This use-case is applicable when the data-writing behavior needs to be controlled by

SWC1 Rte NvM Ea/Fee

Rte\_RamBlock0.Elm0 = SWC1\_VDP0

> void \* Rte\_SrcPtr = NULL\_PTR;

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

:E\_OK

Figure 16 shows how application can access NvM in this scenario:

Rte\_Write\_NvData\_VDP0 (SWC1\_VDP0)

Rte\_Call\_NvM\_Service\_WriteBlock(NULL\_PTR)

NvM\_MainFunction()

NvMBuffer = Rte\_RamBlock0

Set Event (SWC1\_EvTask,OpInvokedEv\_NJF)

Operation Invoked Event()

SWC1\_NvMJobFinishedNotification (SID\_WriteBlock,NVM\_REQ\_OK)

the Application SW-C itself.

**sd Scenario3a\_NoDirtyFlag**

**Scheduler/OS**

**Configuration:**

Data consistency is ensured by RTE.

return value is ignored

NvM\_JobEndNotification()

Ram Block Provided -> NvMBuffer Fee\_Write/Ea\_Write()

40 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-39-0"></span>Figure 17: Sequence diagram of NvM access for use case 3a – Store Cyclic

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, *supportDirtyFlag* parameter for NvBD\_1 NvBlockDescriptor is configured as True. And following *NvBlockNeeds* configuration is provided for store cyclic

Rte\_NvMNotifyJobFinished\_NvMB\_BlkDesc0 (SID\_WriteBlock,NVM\_REQ\_OK)

For a RAM block for which *dirtyFlagSupport* is set to true and *NvBlockNeeds*.*storeCyclic* is set to true, a timing event handled by the RTE periodically triggers writing of the RAM block into NVRAM by the NvM. The periodicity

SWC1 Rte NvM Ea/Fee

Rte\_RamBlock0.Elm0 = SWC1\_VDP0

> void \* Rte\_SrcPtr = NULL\_PTR;

> > :E\_OK

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

of the timing event is configured as part of NvBlockDescriptor.

[Timing Event At Every 100ms]:Rte\_NvMB\_BlkDesc0\_Run()

Figure 17 shows how application can access NvM in this scenario:

Rte\_Write\_NvData\_VDP0 (SWC1\_VDP0)

NvMBuffer = Rte\_RamBlock0

NvM\_MainFunction()

**5.3.1.2 With Dirty Flag Support**

**BSW Cyclic Task**

**5.3.1.2.1 Storing Cyclically**

**sd Scenario3a\_StoreCyclic**

**App Cyclic Task**

**Configuration:**

case.

41 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

On the update of a RAM block for which *dirtyFlagSupport* is set to true and *NvBlockNeeds.storeAtShutdown* is set to true, the RTE invokes the *NvM\_SetRamBlockStatus* function of the NvM module with the BlockChanged parameter set to true. BswM is responsible for writing this changed blocks during

A DataReceivedEvent needs to be configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE

calls the *NvM\_SetRamBlockStatus* API from inside the *Rte\_Write* API context.

Figure 18 shows how application can access NvM in this scenario:

NvBlockNeeds Parameter Value

storeAtShutdown FALSE storeCyclic TRUE storeImmediate FALSE writingFrequency 0.1

**5.3.1.2.2 Storing at Shutdown**

shutdown.

42 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-41-0"></span>Figure 18: Sequence diagram of NvM access for use case 3a – Store at shutdown

True. And following NvBlockNeeds configuration is provided.

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, *supportDirtyFlag* parameter for NvBD\_1 NvBlockDescriptor is configured as

SWC1 Rte NvM Ea/Fee

Rte\_RamBlock0.Elm0 = SWC1\_VDP0

BswM

:E\_OK

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

NvM\_SetRamBlockStatus (NvMBlock0,TRUE): Std\_ReturnType

NvM\_WriteAll()

**Configuration:**

**sd Scenario3a\_StoreAtShutdown**

**BSW Cyclic Task**

NvBlockNeeds Parameter Value

NvMBuffer = Rte\_RamBlock0

NvM\_MainFunction()

Rte\_Write\_NvData\_VDP0 (SWC1\_VDP0)

[Request for Shutdown]:BswM\_MainFunction()

storeAtShutdown TRUE storeCyclic FALSE storeImmediate FALSE

writingFrequency -

AUTOSAR CP R22-11

Ram Block Provided -> NvMBuffer Fee\_Write/Ea\_Write()

NvM\_JobEndNotification()

43 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

On the update of a RAM block for which *dirtyFlagSupport* is set to true and *NvBlockNeeds.storeImmediate* is set to true, the RTE invokes the NvM\_WriteBlock function of the NvM module with the BlockId mapped using RteNvRamAllocation.

1. Using Task Activation, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is mapped to a task, then RTE activates the task from inside the Rte\_Write API context. The runnable mapped to the DataReceivedEvent is implemented by RTE to call

2. From Request context, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the *NvM\_WriteBlock* API from inside the

There are two options through which this can be achieved:

Figure 19 shows how application can access NvM in this scenario:

**5.3.1.2.3 Storing Immediately**

the *NvM\_WriteBlock* API.

Rte\_Write API context.

Ram Block Provided -> NvMBuffer

Fee\_Write/Ea\_Write()

NvM\_JobEndNotification()

44 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, supportDirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as

SWC1 Rte NvM Ea/Fee

void \* Rte\_SrcPtr = NULL\_PTR;

Rte\_RamBlock0.Elm0 = SWC1\_VDP0

:E\_OK

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

<span id="page-43-0"></span>Figure 19: Sequence diagram of NvM access for use case 3a – Store Immediate

Rte\_NvMNotifyJobFinished\_NvMB\_BlkDesc0 (SID\_WriteBlock,NVM\_REQ\_OK)

True. And following NvBlockNeeds configuration is provided.

NvMBuffer = Rte\_RamBlock0

Rte\_Write\_NvData\_VDP0 (SWC1\_VDP0)

NvM\_MainFunction()

**Configuration:**

**sd Scenario3a\_StoreImmediate**

**BSW Cyclic Task**

45 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

NvBlockNeeds Parameter Value

storeAtShutdown FALSE storeCyclic FALSE storeImmediate TRUE writingFrequency -

<span id="page-44-0"></span>**5.3.2 Case 3b: Using Rte Implicit S/R Communication**

runnable entity which has read access to the data is activated.

NvBlockDescriptor the RAM block of which is being updated.

**Configuration:**

Configuration file – *ConfigurationFiles/*

**5.3.2.1 No Dirty Flag Support**

the Application SW-C itself.

RTE can trigger the writing operation of NvM:

initiate the request using the Client-Server port Interface.

Figure 20 shows how application can access NvM in this scenario:

In this scenario, Rte Implicit API's i.e. *Rte\_IWrite/Rte\_IWriteRef/Rte\_IRead* are used to update or read the RAM block or an element of a RAM block. Rte Implicit API's normally buffer the data to be written intermediately until the runnable from which the Rte implicit write request is called, terminates. After the termination of the runnable, the global RAM block maintained by the RTE is updated with the last written value. In case of implicit read request, the data is fetched from the RAM block before the

The Rte Implicit API simply modify the RAM block in the most basic use-case. The scope of the Rte Implicit access can be extended using the configuration of the

*NvDataHandling\_NvBlockSwComponent\_RteImplicitCommunication/\*.arxml*

There are four types of scenarios possible with respect to the writing strategy which

RTE does not implicitly trigger NvM for the writing operation. The user SW-C has to

This use-case is applicable when the data-writing behavior needs to be controlled by

Refer below complete configuration prepared for this use case

Ram Block Provided -> NvMBuffer Fee\_Write/Ea\_Write()

NvM\_JobEndNotification()

SWC1 Rte NvM Ea/Fee

Rte\_RamBlock0.Elm0 = SWC1\_VDP0()

> void \* Rte\_SrcPtr = NULL\_PTR;

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

:E\_OK

46 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

For a RAM block for which *dirtyFlagSupport* is set to true and *NvBlockNeeds.storeCyclic* is set to true, a timing event handled by the RTE

<span id="page-45-0"></span>Figure 20: Sequence diagram of NvM access for use case 3b – No dirty flag support

NvMBuffer = Rte\_RamBlock0

Rte\_Call\_NvM\_Service\_WriteBlock(NULL\_PTR)

NvM\_MainFunction()

SWC1\_NvMJobFinishedNotification (SID\_WriteBlock.NVM\_REQ\_OK)

Operation Invoked Event()

Set Event (SWC1\_EvTask,OpInvokedEv\_NJF)

Rte\_IWrite\_NvData\_VDP0 (SWC1\_VDP0)

Runnable()

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, supportDirtyFlag parameter for NvBD\_0 NvBlockDescriptor is configured as False. As DirtyFlag support is disabled, NvBlockNeeds configuration is not applicable.

Rte\_NvMNotifyJobFinished\_NvMB\_BlkDesc0 (SID\_WriteBlock.NVM\_REQ\_OK)

**Configuration:**

**sd Scenario3b\_NoDirtyFlag**

**App Scheduler**

**BSW Cyclic Task**

Timing Event()

**5.3.2.2.1 Storing Cyclically**

**5.3.2.2 With Dirty Flag Support**

47 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-46-0"></span>Figure 21: Sequence diagram of NvM access for use case 3b – Store cyclic

NvMBuffer = Rte\_RamBlock0

[Timing Event At Every 100ms]:Rte\_NvMB\_BlkDesc0\_Run()

Timing Event()

NvM\_MainFunction()

periodically triggers writing of the RAM block into NVRAM by the NvM. The periodicity

SWC1 Rte NvM Ea/Fee

void \* Rte\_SrcPtr = NULL\_PTR;

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

Rte\_NvMNotifyJobFinished\_NvMB\_BlkDesc0 (SID\_WriteBlock.NVM\_REQ\_OK)

:E\_OK

Rte\_RamBlock0.Elm0 = SWC1\_VDP0()

of the timing event is configured as part of NvBlockDescriptor.

**sd Scenario3b\_StoreCyclic**

**App Cyclic Task**

**BSW Cyclic Task**

Figure 21 shows how application can access NvM in this scenario:

Rte\_IWrite\_NvData\_VDP0 (SWC1\_VDP0)

Runnable()

AUTOSAR CP R22-11

return value is ignored

Ram Block Provided -> NvMBuffer Fee\_Write/Ea\_Write()

NvM\_JobEndNotification()

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, supportDirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as True. And following NvBlockNeeds configuration is provided for store cyclic

On the update of a RAM block for which *dirtyFlagSupport* is set to true and *NvBlockNeeds.storeAtShutdown* is set to true, the RTE invokes the *NvM\_SetRamBlockStatus* function of the NvM module with the BlockChanged parameter set to true. A DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the *NvM\_SetRamBlockStatus* API from inside the context of the task mapped to the runnable with the write access. This is done after the runnable with the write access

Figure 22 shows how application can access NvM in this scenario:

48 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

**Configuration:**

**5.3.2.2.2 Storing at Shutdown**

NvBlockNeeds Parameter Value

storeAtShutdown FALSE storeCyclic TRUE storeImmediate FALSE writingFrequency 0.1

case.

terminates.

SWC1 Rte NvM Ea/Fee

BswM

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

:E\_OK

NvM\_SetRamBlockStatus (NvMBlock0,TRUE): Std\_ReturnType

Rte\_RamBlock0.Elm0 = SWC1\_VDP0()

NvM\_WriteAll()

49 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-48-0"></span>Figure 22: Sequence diagram of NvM access for use case 3b – Store at shutdown

NvM\_MainFunction()

True. And following NvBlockNeeds configuration is provided.

NvMBuffer = Rte\_RamBlock0

Runnable()

Rte\_IWrite\_NvData\_VDP0 (SWC1\_VDP0)

[Request for Shutdown]:BswM\_MainFunction()

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, supportDirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as

**Configuration:**

**sd Scenario3b\_StoreAtShutdown**

**AppCyclic Task**

**BSW Cyclic Task**

Timing Event()

NvBlockNeeds Parameter Value

storeAtShutdown TRUE storeCyclic FALSE storeImmediate FALSE

writingFrequency -

AUTOSAR CP R22-11

NvM\_JobEndNotification()

Ram Block Provided -> NvMBuffer Fee\_Write/Ea\_Write()

50 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

On the update of a RAM block for which *dirtyFlagSupport* is set to true and *NvBlockNeeds.storeImmediate* is set to true, the RTE invokes the *NvM\_WriteBlock* function of the NvM module with the BlockId mapped using RteNvRamAllocation.

1. Using Task Activation, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is mapped to a task, then RTE activates the task from the context of the task mapped to the runnable with the write access. This is done after the runnable with the write access terminates. The runnable mapped to the DataReceivedEvent is

2. From Request context, a DataReceivedEvent is configured for the NvBlockNeeds of this NvBlockDescriptor. If this DataReceivedEvent is not mapped to any task, then RTE calls the *NvM\_WriteBlock* API from inside the context of the task mapped to the runnable with the write access. This is done

There are two options through which this can be achieved:

implemented by RTE to call the *NvM\_WriteBlock* API.

after the runnable with the write access terminates.

Figure 23 shows how application can access NvM in this scenario:

**5.3.2.2.3 Storing Immediately**

NvM\_JobEndNotification()

Ram Block Provided -> NvMBuffer Fee\_Write/Ea\_Write()

SWC1 Rte NvM Ea/Fee

NvM\_WriteBlock(NvMBlock0,Rte\_SrcPtr): Std\_ReturnType

:E\_OK

Rte\_RamBlock0.Elm0 = SWC1\_VDP0()

Rte\_GetMirror\_NvMB\_BlkDesc0 (&NvMBuffer)

51 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

<span id="page-50-0"></span>Figure 23: Sequence diagram of NvM access for use case 3b – Store Immediately

True. And following NvBlockNeeds configuration is provided.

void \* Rte\_SrcPtr = NULL\_PTR;

NvM\_MainFunction()

Rte\_IWrite\_NvData\_VDP0 (SWC1\_VDP0)

Runnable()

NvMBuffer = Rte\_RamBlock0

Port configuration is the same as mentioned in [Table 1.](#page-36-0) In this use case, supportDirtyFlag parameter for NvBD\_1 NvBlockDescriptor is configured as

Rte\_NvMNotifyJobFinished\_NvMB\_BlkDesc0 (SID\_WriteBlock.NVM\_REQ\_OK)

**Configuration:**

**sd Scenario3b\_StoreImmediate**

**AppCyclic Task**

**BSW Cyclic Task**

Timing Event()

NvBlockNeeds Parameter Value

storeAtShutdown FALSE storeCyclic FALSE storeImmediate TRUE

52 of 52 Document ID 810: AUTOSAR\_EXP\_NVDataHandling

Following table provides an overview of usage of RAM / ROM / NVM Mirror blocks for

**RAM Block ROM Block NVM Mirror**

Mapped to RTE ROM data NA

ROM data NA

ROM data Present in NVM

ROM data Present in NVM

<span id="page-51-0"></span>**6 Appendix**

different use cases described above.

**Use case 2** Mapped to RTE PIM

**Use case 1a** NA Mapped to RTE

**Use case 1b** NA Mapped to RTE

**Use case 3** Present in RTE Mapped to RTE