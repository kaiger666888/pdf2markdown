**Document Title** Specification of Bulk NvData

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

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

AUTOSAR Release Management

**Document Identification No** 949

Manager

**Document Change History**

• No content changes

• editorial changes

• No content changes

• limitation added

• editorial changes

• Initial release

1 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

• callback functions renamed

• specification item prefix adapted

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-10-0) 11

[8 API specification](#page-13-0) 14

3 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

[8.1 Imported types](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.2 Type definitions](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.2.1 BndM\\_ConfigType](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.2.2 BndM\\_BlockIdType](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.2.3 BndM\\_Block<BlockId.Shortname>Type](#page-14-0) . . . . . . . . . . . . . 15 [8.2.4 BndM\\_Result](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.3 Function definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.3.1 BndM\\_Init](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.3.2 BndM\\_GetVersionInfo](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3.3 BndM\\_GetBlockPtr](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3.4 BndM\\_WriteStart](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.5 BndM\\_WriteBlock](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.6 BndM\\_WriteFinalize](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.7 BndM\\_WriteCancel](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.4 Callback notifications](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.4.1 BndM\\_JobEndNotification](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [8.4.2 BndM\\_JobErrorNotification](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19 [8.5 Scheduled functions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.5.1 BndM\\_MainFunction](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6 Expected interfaces](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[7.1 Error Classification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 Development Errors](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2 Runtime Errors](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.3 Transient Faults](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.4 Production Errors](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.5 Extended Production Errors](#page-12-5) . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[8.6.1 Mandatory interfaces](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6.2 Optional interfaces](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.6.3 Configurable interfaces](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [8.6.3.1 xxx\\_BndMWriteStartFinish](#page-20-1) . . . . . . . . . . . . . . . 21 [8.6.3.2 xxx\\_BndMWriteBlockFinish](#page-21-0) . . . . . . . . . . . . . . . 22 [8.6.3.3 xxx\\_BndMWriteFinalizeFinish](#page-21-1) . . . . . . . . . . . . . . 22

[8.7 Service Interfaces](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[9 Sequence diagrams](#page-22-0) 23

[10 Configuration specification](#page-23-0) 24

[A Change history of AUTOSAR traceable items](#page-29-0) 30

4 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

[lease R23-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [A.1.1 Added Specification Items in R23-11](#page-29-2) . . . . . . . . . . . . . . . 30 [A.1.2 Changed Specification Items in R23-11](#page-29-3) . . . . . . . . . . . . . 30 [A.1.3 Deleted Specification Items in R23-11](#page-29-4) . . . . . . . . . . . . . . 30

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-29-1)

[10.1 How to read this chapter](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [10.2 Containers and configuration parameters](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [10.2.1 BndM](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [10.2.2 BndMGeneral](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [10.2.3 BndMBlockDescriptor](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [10.2.4 BndMCallbackBlock](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [10.2.5 BndMCallbackGeneral](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [10.3 Published Information](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

<span id="page-4-0"></span>**1 Introduction and functional overview**

a RAM mirror is avoided, but the writing of the data is more complex.

architecture like the integration of the BndM functionality into NvM.

AUTOSAR Basic Software module BulkNvDataManager.

[1](#page-4-1)

This specification describes the functionality, API and the configuration for the

The demand of non-volatile bulk data is increasing for use-case like variant-coding

. Such data is used frequently, but rarely updated. The BulkNvDataManager offers in contrast to the NvM an API to read the data directly from flash memory. In consequence

**Remark:** The whole memory stack in AUTOSAR Classic Platform will have a systematic review within the upcoming release 20/11. This could result in a changed

<span id="page-4-1"></span><sup>1</sup>Variant coding is a vehicle specific dataset which is calculated in the production for each vehicle

5 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

(and of course stored in the production).

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

Manager that are not included in the [\[1,](#page-6-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the BulkNvData-

6 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-6-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

quired specification for BulkNvDataManager.

<span id="page-6-4"></span>[2] General Specification of Basic Software Modules

General], which is also valid for BulkNvDataManager.

<span id="page-6-3"></span>[1] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-6-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

7 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

the underlying flash driver is not part of this AUTOSAR release.

The synchronization of a potential parallel access (e.g. FlashEEPROMEmulation) to

Currently only PFlash writing with A/B Sector switch, present in high end microcontrollers, is supported. This limits the applicability of BndM to architectures supporting

8 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-7-1"></span>**4.1 Limitations**

this feature.

<span id="page-8-0"></span>**5 Dependencies to other modules**

This module depends on the capabilities of the underlying flash driver.

9 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

[\[SWS\\_BndM\\_00001\]](#page-10-1) [\[SWS\\_BndM\\_00002\]](#page-10-2) [\[SWS\\_BndM\\_00003\]](#page-10-3) [\[SWS\\_BndM\\_00004\]](#page-10-4) [\[SWS\\_BndM\\_00005\]](#page-11-0) [\[SWS\\_BndM\\_00007\]](#page-10-5) [\[SWS\\_BndM\\_00008\]](#page-10-6) [\[SWS\\_BndM\\_00009\]](#page-11-1) [\[SWS\\_BndM\\_00010\]](#page-11-2) [\[SWS\\_BndM\\_00011\]](#page-10-7) [\[SWS\\_BndM\\_00012\]](#page-11-3) [\[SWS\\_BndM\\_00013\]](#page-11-4)

[\[SWS\\_BndM\\_00014\]](#page-10-8)

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-1"></span>**[RS\_Diag\_04243]** Update of constant parameters

that this requirement is not fulfilled by this document.

through diagnostics

**Requirement Description Satisfied by**

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

**Table 6.1: RequirementsTracing**

10 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-10-0"></span>**7 Functional specification**

solutions like an update through a FlashBootloader.

access to flash the flash-page needs to be erased.

to allow a pointer access.c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

Bootloader context or all other tasks are interrupted/stopped).

vendor-specific.

partition.c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

2nd (free) partition.c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

In general the concept how the BulkNvDataManager will manage its flash memory is

The base idea is to have an A/B switching of the data blocks. This means the complete Bulk NvData will be stored in partition A. When the writing is started ([BndM\\_WriteS](#page-16-2)[tart](#page-16-2)) the B partition needs to be erased. The updated blocks ([BndM\\_WriteBlock](#page-16-3)) will be written to partition B. The finalization ([BndM\\_WriteFinalize](#page-17-2)) will finally make partition B consistent (e.g. by coping the not updated blocks over to partition B) and switch the active partition to B (further calls to [BndM\\_GetBlockPtr](#page-15-2) will point to the data in the partition B). Nevertheless the vendor solution could consider alternative

<span id="page-10-1"></span>**[SWS\_BndM\_00001]** dThe BndM shall manage its BndM blocks ([BndMBlockDe-](#page-25-1)

<span id="page-10-2"></span>**[SWS\_BndM\_00002]** dA call of [BndM\\_GetBlockPtr](#page-15-2) shall deliver the base pointer to the corresponding BndM block ([BndMBlockDescriptor](#page-25-1)) in the currently active

<span id="page-10-3"></span>**[SWS\_BndM\_00003]** dA call of [BndM\\_WriteStart](#page-16-2) shall trigger the preparation of the

Note: Depending on the implemented strategy the preparation takes more time. This could be coordinated within the [BndM\\_MainFunction](#page-19-5). Note: In case of direct writing

Caveat: Depending on the hardware a parallel read and write access to code flash is not possible. In this case the overall ECU needs to be in a writing mode (e.g. Flash-

<span id="page-10-5"></span>**[SWS\_BndM\_00007]** dAfter preparation of the 2nd (free) partition [\[SWS\\_BndM\\_00003\]](#page-10-3) is successfully finished (writing to the 2nd partition is possible) the callback [Xxx\\_BndMWriteStartFinish](#page-20-2) with the result set to [E\\_OK](#page-14-4) shall

<span id="page-10-8"></span>**[SWS\_BndM\_00014]** dA call of [BndM\\_WriteStart](#page-16-2) shall be rejected with the error-Code E\_NOT\_OK, if the call is done within an active writing phase (phase between

<span id="page-10-4"></span>**[SWS\_BndM\_00004]** dA call of [BndM\\_WriteBlock](#page-16-3) shall trigger the writing of the data to the 2nd (unused) partition. The data (ImplementationDataType) shall be not modified

<span id="page-10-6"></span>**[SWS\_BndM\_00008]** dAfter writing of [\[SWS\\_BndM\\_00004\]](#page-10-4) the 2nd (free) partition is finished the callback [Xxx\\_BndMWriteBlockFinish](#page-21-3) with the result set to [E\\_OK](#page-14-4) shall

<span id="page-10-7"></span>**[SWS\_BndM\_00011]** dA call of [BndM\\_WriteBlock](#page-16-3) shall be rejected with the error-Code E\_NOT\_OK, if the call is done without a previous call of [BndM\\_WriteStart](#page-16-2). or

11 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

be triggered in the context of the [BndM\\_MainFunction](#page-19-5).c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

be triggered in the context of the [BndM\\_MainFunction](#page-19-5).c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

[BndM\\_WriteStart](#page-16-2) and [BndM\\_WriteFinalize](#page-17-2)).c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

[scriptor](#page-25-1)) in the direct accessible memory (i.e. via pointer).c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

while another writing of the same or another block is ongoing or the call is done within

<span id="page-11-3"></span>**[SWS\_BndM\_00012]** dA call of [BndM\\_WriteBlock](#page-16-3) shall be rejected with the error-Code E\_NOT\_OK, if the call is done while another writing of the same or another block

<span id="page-11-4"></span>**[SWS\_BndM\_00013]** dA call of [BndM\\_WriteBlock](#page-16-3) shall be rejected with the error-Code E\_NOT\_OK, if the call is done within or after the finalization mode of the BndM.c

<span id="page-11-0"></span>**[SWS\_BndM\_00005]** dA call of [BndM\\_WriteFinalize](#page-17-2) shall trigger the finalization of the 2nd (unused) partition. In background the BndM shall make the 2nd (unused) partition consistent by coping all unchanged [BndMBlockDescriptor](#page-25-1) to the 2nd (unused) partition. If the finalization is successful the BndM shall make the 2nd (unused) partition to the active partition and trigger the callback [Xxx\\_BndMWriteFinalizeFinish](#page-21-4) with the result set to [E\\_OK](#page-14-4).c*[\(RS\\_Diag\\_04243\)](#page-9-1)* Note: Further calls to [BndM\\_GetBlockPtr](#page-15-2) will point to the data in the 2nd (now active) partition after the finalization is successful.

<span id="page-11-1"></span>**[SWS\_BndM\_00009]** dIf the finalization is NOT successful (the 2nd partition is not consistent and could therefore not be used) the BndM shall keep the current active partition as the active partition and trigger the callback [Xxx\\_BndMWriteFinalizeFinish](#page-21-4)

<span id="page-11-2"></span>**[SWS\_BndM\_00010]** dA call of [BndM\\_WriteFinalize](#page-17-2) without a previously called [BndM\\_WriteStart](#page-16-2) or within the finalization mode of the BndM the DET BndM\_E\_-

**Figure 7.1: Figure BndMStateMachine**

12 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

the finalization mode of the BndM.c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

with the result set to [E\\_NOT\\_OK](#page-14-5).c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

WRONG\_SEQUENCE error shall be thrown.c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

is ongoing.c*[\(RS\\_Diag\\_04243\)](#page-9-1)*

*[\(RS\\_Diag\\_04243\)](#page-9-1)*

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_BndM\_00006] Definiton of development errors in module BndM** d

*Type of error Related error code Error value* API service called with wrong parameter BNDM\_E\_PARAM 0x01 API called in wrong sequence BNDM\_E\_WRONG\_SEQUENCE 0x02

13 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-12-0"></span>**7.1 Error Classification**

the respective subsections below.

<span id="page-12-1"></span>**7.1.1 Development Errors**

<span id="page-12-2"></span>**7.1.2 Runtime Errors**

<span id="page-12-3"></span>**7.1.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-12-4"></span>**7.1.4 Production Errors**

There are no production errors.

<span id="page-12-5"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

BSW modules.

c*()*

<span id="page-13-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Fls Fls.h Fls\_AddressType

Std Std\_Types.h Std\_ReturnType

<span id="page-13-5"></span>implementation specific *Type* –

*Comment* –

MemIf MemIf.h MemIf\_JobResultType

<span id="page-13-7"></span>**[SWS\_BndM\_01018] Definition of imported datatypes of module BndM** d

Fls.h Fls\_LengthType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-13-8"></span>**[SWS\_BndM\_01001] Definition of datatype BndM\_ConfigType** d

<span id="page-13-9"></span>**[SWS\_BndM\_01002] Definition of datatype BndM\_BlockIdType** d

*Range* 0..65535 – –

*Description* Unique identification of an bulk nv block. The BndM\_BlockId is assigned by the BndM.

14 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

*Description* This type of the external data structure shall contain the post build initialization data for the BndM.

<span id="page-13-1"></span>**8.1 Imported types**

<span id="page-13-2"></span>**8.2 Type definitions**

<span id="page-13-3"></span>**8.2.1 BndM\_ConfigType**

*Kind* Structure

*Available via* bndm.h

<span id="page-13-4"></span>**8.2.2 BndM\_BlockIdType**

*Kind* Type *Derived from* uint16

*Available via* bndm.h

<span id="page-13-6"></span>*Name* BndM\_BlockIdType

*Elements*

c*()*

c*()*

*Name* BndM\_ConfigType

c*()*

finish notifications

<span id="page-14-0"></span>**8.2.3 BndM\_Block<BlockId.Shortname>Type**

*Name* BndM\_Block{BlockId.Shortname}Type

<span id="page-14-6"></span>ImplementationDataPrototype.

<span id="page-14-8"></span>**[SWS\_BndM\_01017] Definition of datatype BndM\_ResultType** d

*Description* Result of the asynchronous job finish notifications

**[SWS\_BndM\_01004] Definition of API function BndM\_Init** d

[const BndM\\_ConfigType\\*](#page-13-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set in VARIANT-POST-BUILD.

5

15 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Id.Shortname}Type** d

<span id="page-14-1"></span>**8.2.4 BndM\_Result**

*Kind* Type *Derived from* uint8

*Available via* bndm.h

<span id="page-14-3"></span>**8.3.1 BndM\_Init**

c*()*

*Range*

c*()*

*Kind* Structure

*Available via* bndm\_externals.h

*Name* BndM\_ResultType

<span id="page-14-2"></span>**8.3 Function definitions**

*Service Name* BndM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void BndM\_Init (

)

**[SWS\_BndM\_01003] Definition of datatype BndM\_Block{Block**

*Description* The elements of this structure data type is the C-structured representation of the configured

<span id="page-14-5"></span>E\_NOT\_OK 0x01 –

<span id="page-14-7"></span><span id="page-14-4"></span>E\_OK 0x00 Result of the asynchronous job

4

**[SWS\_BndM\_01005] Definition of API function BndM\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Description* Returns the version information of this module. API Availability: This API will be available only if (ecuc BndM/BndMGeneral.BndMVersionInfoApi) == true)

<span id="page-15-3"></span>**[SWS\_BndM\_01006] Definition of API function BndM\_GetBlockPtr\_<Block**

<span id="page-15-2"></span>[BndM\\_Block{BlockId.Shortname}Type\\*\\*](#page-14-6) BndM\_BlockPtr

16 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

*Syntax* Std\_ReturnType BndM\_GetBlockPtr\_<BlockId.Shortname> ( [BndM\\_BlockIdType](#page-13-6) BlockId,

*Description* Initializes or reinitializes this module.

*Available via* BndM.h

<span id="page-15-0"></span>**8.3.2 BndM\_GetVersionInfo**

*Service ID [hex]* 0x2

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* BndM.h

<span id="page-15-1"></span>**8.3.3 BndM\_GetBlockPtr**

*Service ID [hex]* 0x3

*Parameters (inout)* None

*Description* –

*Sync/Async* Synchronous

**Id.Shortname>** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* BndM\_GetVersionInfo

*Syntax* void BndM\_GetVersionInfo (

*Service Name* BndM\_GetBlockPtr\_<BlockId.Shortname>

*Reentrancy* Reentrant Returns an pointer to the structure in flash

*Parameters (out)* BndM\_BlockPtr • BndM\_BlockPtr

)

*Parameters (in)* BlockId BlockId

*Return value* Std\_ReturnType –

*Available via* BndM\_Externals.h

)

c*()*

c*()*

c*()*

<span id="page-16-2"></span>E\_NOT\_OK The preparation request is rejected.

<span id="page-16-0"></span>**8.3.4 BndM\_WriteStart**

*Service ID [hex]* 0x4

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* BndM.h

<span id="page-16-1"></span>**8.3.5 BndM\_WriteBlock**

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

**Id.Shortname>** d

c*()*

c*()*

*Service Name* BndM\_WriteStart

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType BndM\_WriteStart ( void )

possible or not (e.g. FEE might not work anymore).

*Service Name* BndM\_WriteBlock\_<BlockId.Shortname>

)

*Parameters (in)* BlockId –

<span id="page-16-4"></span>**[SWS\_BndM\_01007] Definition of API function BndM\_WriteStart** d

*Return value* Std\_ReturnType E\_OK The preparation request is accepted.

*Syntax* Std\_ReturnType BndM\_WriteBlock\_<BlockId.Shortname> ( [BndM\\_BlockIdType](#page-13-6) BlockId,

BndM\_SrcPtr –

*Return value* Std\_ReturnType E\_OK The write request is accepted.

*Description* Will trigger the start of writing phase. The finish of asynchronous processing will trigger the

Note: It is up to the stack-vendor what can run in parallel while the writing to BndM is

<span id="page-16-5"></span>**[SWS\_BndM\_01008] Definition of API function BndM\_WriteBlock\_<Block**

*Description* Will persist the data in flash, that it can later directly accessed via BndM\_GetBlockPtr API. The

17 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-16-3"></span>[const BndM\\_Block{BlockId.Shortname}Type\\*](#page-14-6) BndM\_SrcPtr

E\_NOT\_OK The write request is rejected.

writing take a while and is finished after the successful callback xxx\_BndMWriteBlockFinish

callback xxx\_BndMWriteStartFinish including the result of this operation

Note: BndM\_WriteStart needs to be called in advance

*Syntax* Std\_ReturnType BndM\_WriteFinalize ( void )

<span id="page-17-3"></span>**[SWS\_BndM\_01009] Definition of API function BndM\_WriteFinalize** d

*Return value* Std\_ReturnType E\_OK The finalization request is accepted.

**[SWS\_BndM\_01010] Definition of API function BndM\_WriteCancel** d

*Reentrancy* Reentrant Finalize the writing. After the successful callback xxx\_BndMWriteFinalizeFinish the finalization is finished (i.e. the new stored data is available).

*Description* Will trigger the finalization of writing phase. The finish of asynchronous processing will trigger

18 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

the callback xxx\_BndMWriteFinalizeFinish including the result of this operation.

<span id="page-17-2"></span>E\_NOT\_OK The finalization request is rejected.

<span id="page-17-0"></span>**8.3.6 BndM\_WriteFinalize**

*Service ID [hex]* 0x6

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* BndM.h

<span id="page-17-1"></span>**8.3.7 BndM\_WriteCancel**

*Service ID [hex]* 0x7

*Service Name* BndM\_WriteCancel

*Sync/Async* Asynchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Description* Cancels the writing

*Available via* BndM.h

*Syntax* void BndM\_WriteCancel ( void )

c*()*

c*()*

*Sync/Async* Asynchronous

*Service Name* BndM\_WriteFinalize

<span id="page-18-0"></span>**8.4 Callback notifications**

<span id="page-18-1"></span>**8.4.1 BndM\_JobEndNotification**

*Service ID [hex]* 0x8

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

*Service ID [hex]* 0x9

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-18-2"></span>**8.4.2 BndM\_JobErrorNotification**

*Service Name* BndM\_JobErrorNotification

*Syntax* void BndM\_JobErrorNotification ( void )

result.

c*()*

d

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* BndM\_JobEndNotification

This is a list of functions provided for FLS module.

*Syntax* void BndM\_JobEndNotification ( void )

**[SWS\_BndM\_01011] Definition of callback function BndM\_JobEndNotification** d

*Description* This callback function is called when a FLS job has been finished with positive result.

**[SWS\_BndM\_01012] Definition of callback function BndM\_JobErrorNotification**

*Description* This callback function is called when a FLS job has been canceled or finished with negative

19 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-entrant.

**[SWS\_BndM\_01013] Definition of scheduled function BndM\_MainFunction** d

<span id="page-19-0"></span>**8.5 Scheduled functions**

<span id="page-19-1"></span>**8.5.1 BndM\_MainFunction**

*Service ID [hex]* 0x55

c*()*

c*()*

*Available via* SchM\_BndM.h

<span id="page-19-2"></span>**8.6 Expected interfaces**

<span id="page-19-3"></span>**8.6.1 Mandatory interfaces**

There are no mandatory interfaces.

<span id="page-19-4"></span>**8.6.2 Optional interfaces**

ality of the module.

of the module.

<span id="page-19-5"></span>*Service Name* BndM\_MainFunction

*Syntax* void BndM\_MainFunction ( void )

*Description* Schedule function for the background processing.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_BndM\_01019] Definition of mandatory interfaces in module BndM** d

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

20 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

been configured then this callout shall be called.

with that of an application data buffer.

<span id="page-20-3"></span>**[SWS\_BndM\_01020] Definition of optional interfaces in module BndM** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Fls\_Compare Fls\_Com.h Compares the contents of an area of flash memory

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**[SWS\_BndM\_01016] Definition of callout function Xxx\_BndMWriteStartFinish** d

21 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

*API Function Header File Description*

Fls\_Cancel Fls.h Cancels an ongoing job.

Fls\_Erase Fls.h Erases flash sector(s).

Fls\_GetStatus Fls.h Returns the driver state. Fls\_Read Fls.h Reads from flash memory.

c*()*

<span id="page-20-0"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-20-1"></span>**8.6.3.1 xxx\_BndMWriteStartFinish**

*Service Name* Xxx\_BndMWriteStartFinish

)

*Parameters (in)* BlockId –

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

*Syntax* void Xxx\_BndMWriteStartFinish (

<span id="page-20-2"></span>[BndM\\_BlockIdType](#page-13-6) BlockId, [BndM\\_ResultType](#page-14-7) result

result –

*Description* This callback function is called when BndM\_WriteStart is finished.

Fls\_GetJobResult Fls.h Returns the result of the last job.

Fls\_SetMode Fls.h Sets the flash driver's operation mode. Fls\_Write Fls.h Writes one or more complete flash pages.

<span id="page-21-0"></span>**8.6.3.2 xxx\_BndMWriteBlockFinish**

*Service Name* Xxx\_BndMWriteBlockFinish

)

*Parameters (in)* BlockId –

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

d

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-21-1"></span>**8.6.3.3 xxx\_BndMWriteFinalizeFinish**

*Service Name* Xxx\_BndMWriteFinalizeFinish

)

*Parameters (in)* BlockId –

The BndM does not have service interfaces.

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-21-2"></span>**8.7 Service Interfaces**

*Syntax* void Xxx\_BndMWriteFinalizeFinish (

*Syntax* void Xxx\_BndMWriteBlockFinish (

<span id="page-21-3"></span>[BndM\\_BlockIdType](#page-13-6) BlockId, [BndM\\_ResultType](#page-14-7) result

result –

*Description* This callback function is called when BndM\_WriteBlock is finished.

<span id="page-21-4"></span>[BndM\\_BlockIdType](#page-13-6) BlockId, [BndM\\_ResultType](#page-14-7) result

result –

*Description* This callback function is called when BndM\_WriteFinalize is finished.

**[SWS\_BndM\_01014] Definition of callout function Xxx\_BndMWriteBlockFinish** d

**[SWS\_BndM\_01015] Definition of callout function Xxx\_BndMWriteFinalizeFinish**

22 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-22-0"></span>**9 Sequence diagrams**

23 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

No content.

<span id="page-23-0"></span>**10 Configuration specification**

<span id="page-23-1"></span>**10.1 How to read this chapter**

BndM.

SWS\_BSWGeneral.

<span id="page-23-3"></span>**10.2.1 BndM**

**Included Containers**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-23-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-23-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-23-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-28-0) specifies published information of the module BndM.

<span id="page-23-2"></span>**10.2 Containers and configuration parameters**

**Description** Configuration of the BulkNvDataManager module.

[BndMBlockDescriptor](#page-25-1) 0..\* Each container defines a Bulk NV Block which can be

[BndMCallbackBlock](#page-26-1) 0..\* This container contains the block-specific callbacks. [BndMCallbackGeneral](#page-27-1) 0..1 This container contains the general callbacks [BndMGeneral](#page-24-1) 1 Container for common configuration options.

24 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-23-4"></span>individually accessed.

of the parameters describe Chapter [7](#page-10-0) and Chapter [8.](#page-13-0)

**SWS Item [ECUC\_BndM\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** BndM

**Post-Build Variant Support** false

<span id="page-24-0"></span>**10.2.2 BndMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BndMGeneral](#page-24-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_BndM\_00005] Parameter Name** BndMVersionInfoApi **Parent Container** [BndMGeneral](#page-24-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BndM\_00002]**

**SWS Item [ECUC\_BndM\_00003] Parameter Name** BndMDevErrorDetect **Parent Container** [BndMGeneral](#page-24-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BndM\_00004] Parameter Name** BndMMainFunctionPeriod

**Type** EcucFloatParamDef

**Description** Container for common configuration options.

**Description** Switches the development error detection and notification on or off.

<span id="page-24-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** The period between successive calls to the main function in seconds.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable / disable the API to read out the modules version

5

25 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

information.

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true: Version info API enabled. false: Version info API disabled.

**Container Name** BndMGeneral **Parent Container** [BndM](#page-23-4)

4

<span id="page-25-1"></span>**Link time** – **Post-build time** –

**Description** Each container defines a Bulk NV Block which can be individually accessed.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

26 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Description** This parameter defines the data structure of the block.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

**Description** Reference to the block-specific callback function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

<span id="page-25-0"></span>**10.2.3 BndMBlockDescriptor**

**Parent Container** [BndM](#page-23-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BndM\_00013] Parameter Name** BndMCallbackRef **Parent Container** [BndMBlockDescriptor](#page-25-1)

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BndM\_00006] Parameter Name** BndMBlockDescriptor **Parent Container** [BndMBlockDescriptor](#page-25-1)

**SWS Item [ECUC\_BndM\_00014] Container Name** BndMBlockDescriptor

**SWS Item [ECUC\_BndM\_00007] Parameter Name** BndMBlockIdentifier **Parent Container** [BndMBlockDescriptor](#page-25-1)

**Description** Unique identification of the block.

**No Included Containers**

**Configuration Parameters**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-26-0"></span>**10.2.4 BndMCallbackBlock**

**Parent Container** [BndM](#page-23-4)

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Configuration Parameters**

**SWS Item [ECUC\_BndM\_00011] Container Name** BndMCallbackBlock

**SWS Item [ECUC\_BndM\_00012] Parameter Name** BndMWriteBlockFinishFnc **Parent Container** [BndMCallbackBlock](#page-26-1)

**Description** This container contains the block-specific callbacks.

**Description** Callback function for the WriteBlockFinish callback.

<span id="page-26-1"></span>5

27 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**SWS Item [ECUC\_BndM\_00008] Parameter Name** BndMDeviceIndex **Parent Container** [BndMBlockDescriptor](#page-25-1)

**Description** Reference to the FLS device this block is stored in.

**Type** Symbolic name reference to FlsGeneral

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to [BndMCallbackBlock](#page-26-1)

4

**Link time** –

<span id="page-27-1"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

28 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Type** EcucFunctionNameDef

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-27-0"></span>**10.2.5 BndMCallbackGeneral**

**Parent Container** [BndM](#page-23-4)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_BndM\_00015] Container Name** BndMCallbackGeneral

**SWS Item [ECUC\_BndM\_00010] Parameter Name** BndMWriteFinalizeFinishFnc **Parent Container** [BndMCallbackGeneral](#page-27-1)

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_BndM\_00009] Parameter Name** BndMWriteStartFinishFnc **Parent Container** [BndMCallbackGeneral](#page-27-1)

**Type** EcucFunctionNameDef

**Description** This container contains the general callbacks

**Description** Callback function for the WriteFinalizeFinish callback.

**Description** Callback function for the WriteStartFinish callback.

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

4

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

29 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Scope / Dependency** scope: local

<span id="page-28-0"></span>**10.3 Published Information**

**No Included Containers**

<span id="page-29-0"></span>**A Change history of AUTOSAR traceable items**

[\[SWS\\_BndM\\_01018\]](#page-13-7) Definition of imported datatypes of module BndM

**AUTOSAR Release R23-11**

<span id="page-29-2"></span>**A.1.1 Added Specification Items in R23-11**

<span id="page-29-3"></span>**A.1.2 Changed Specification Items in R23-11**

<span id="page-29-4"></span>**A.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_BndM\\_01001\]](#page-13-8) Definition of datatype BndM\_ConfigType [\[SWS\\_BndM\\_01002\]](#page-13-9) Definition of datatype BndM\_BlockIdType

[\[SWS\\_BndM\\_01007\]](#page-16-4) Definition of API function BndM\_WriteStart

[\[SWS\\_BndM\\_01009\]](#page-17-3) Definition of API function BndM\_WriteFinalize [\[SWS\\_BndM\\_01017\]](#page-14-8) Definition of datatype BndM\_ResultType

[\[SWS\\_BndM\\_01020\]](#page-20-3) Definition of optional interfaces in module BndM

**Number Heading**

**Number Heading**

none

<span id="page-29-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Added Specification Items in R23-11**

[\[SWS\\_BndM\\_01006\]](#page-15-3) Definition of API function BndM\_GetBlockPtr\_<BlockId.Shortname>

[\[SWS\\_BndM\\_01008\]](#page-16-5) Definition of API function BndM\_WriteBlock\_<BlockId.Shortname>

**Table A.2: Changed Specification Items in R23-11**

30 of 30 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager