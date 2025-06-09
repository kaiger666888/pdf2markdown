**Document Title** Specification of Bulk NvData

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 949

Manager

**Document Change History**

1 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

• No content changes

• limitation added

• editorial changes

• Initial release

• callback functions renamed

• specification item prefix adapted

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-4-1) 5

[3 Related documentation](#page-4-2) 5

[4 Constraints and assumptions](#page-5-0) 6

[5 Dependencies to other modules](#page-5-3) 6

[6 Requirements Tracing](#page-5-4) 6

[7 Functional specification](#page-5-5) 6

[8 API specification](#page-9-0) 10

3 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

[8.1 Imported types](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [8.2 Type definitions](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [8.2.1 BndM\\_ConfigType](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . 10 [8.2.2 BndM\\_BlockIdType](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . 10 [8.2.3 BndM\\_Block<BlockId.Shortname>Type](#page-9-5) . . . . . . . . . . . . 10 [8.2.4 BndM\\_Result](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.3 Function definitions](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.3.1 BndM\\_Init](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [8.3.2 BndM\\_GetVersionInfo](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . 12 [8.3.3 BndM\\_GetBlockPtr](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12 [8.3.4 BndM\\_WriteStart](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [8.3.5 BndM\\_WriteBlock](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13 [8.3.6 BndM\\_WriteFinalize](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.7 BndM\\_WriteCancel](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14 [8.4 Callback notifications](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.4.1 BndM\\_JobEndNotification](#page-14-0) . . . . . . . . . . . . . . . . . . . . 15 [8.4.2 BndM\\_JobErrorNotification](#page-14-1) . . . . . . . . . . . . . . . . . . . 15 [8.5 Scheduled functions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.5.1 BndM\\_MainFunction](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [8.6 Expected interfaces](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[7.1 Error Classification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.1 Development Errors](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.2 Runtime Errors](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.3 Transient Faults](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.4 Production Errors](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.5 Extended Production Errors](#page-8-5) . . . . . . . . . . . . . . . . . . . 9

[3.1 Input documents & related standards and norms](#page-4-3) . . . . . . . . . . . . 5 [3.2 Related specification](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

[4.1 Limitations](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Applicability to car domains](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

[8.6.1 Mandatory interfaces](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . 16 [8.6.2 Optional interfaces](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.6.3 Configurable interfaces](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [8.6.3.1 xxx\\_BndMWriteStartFinish](#page-16-1) . . . . . . . . . . . . . . 17 [8.6.3.2 xxx\\_BndMWriteBlockFinish](#page-16-2) . . . . . . . . . . . . . . 17 [8.6.3.3 xxx\\_BndMWriteFinalizeFinish](#page-17-0) . . . . . . . . . . . . . 18

[8.7 Service Interfaces](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[9 Sequence diagrams](#page-18-0) 19

[10 Configuration specification](#page-18-1) 19

[A Not applicable requirements](#page-23-1) 24

4 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

[10.1 How to read this chapter](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [10.2 Containers and configuration parameters](#page-18-3) . . . . . . . . . . . . . . . . . 19 [10.2.1 BndM](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [10.2.2 BndMGeneral](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [10.2.3 BndMBlockDescriptor](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [10.2.4 BndMCallbackBlock](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [10.2.5 BndMCallbackGeneral](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [10.3 Published Information](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

<span id="page-4-0"></span>**1 Introduction and functional overview**

a RAM mirror is avoided, but the writing of the data is more complex.

architecture like the integration of the BndM functionality into NvM.

Manager that are not included in the [\[1,](#page-4-6) AUTOSAR glossary].

<span id="page-4-7"></span>[2] General Specification of Basic Software Modules

General], which is also valid for BulkNvDataManager.

quired specification for BulkNvDataManager.

<span id="page-4-3"></span>**3.1 Input documents & related standards and norms**

AUTOSAR Basic Software module BulkNvDataManager.

<span id="page-4-1"></span>**2 Acronyms and Abbreviations**

<span id="page-4-2"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-4-4"></span>**3.2 Related specification**

(and of course stored in the production).

AUTOSAR\_SWS\_BSWGeneral

<span id="page-4-6"></span>[1] Glossary

[1](#page-4-5)

This specification describes the functionality, API and the configuration for the

The demand of non-volatile bulk data is increasing for use-case like variant-coding

. Such data is used frequently, but rarely updated. The BulkNvDataManager offers in contrast to the NvM an API to read the data directly from flash memory. In consequence

**Remark:** The whole memory stack in AUTOSAR Classic Platform will have a systematic review within the upcoming release 20/11. This could result in a changed

The glossary below includes acronyms and abbreviations relevant to the BulkNvData-

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-4-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

<span id="page-4-5"></span><sup>1</sup>Variant coding is a vehicle specific dataset which is calculated in the production for each vehicle

5 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

<span id="page-5-0"></span>**4 Constraints and assumptions**

<span id="page-5-2"></span>**4.2 Applicability to car domains**

<span id="page-5-4"></span>**6 Requirements Tracing**

<span id="page-5-3"></span>**5 Dependencies to other modules**

that this requirement is not fulfilled by this document.

<span id="page-5-6"></span>**[RS\_Diag\_04243]** Update of constant parameters

<span id="page-5-5"></span>**7 Functional specification**

vendor-specific.

**Requirement Description Satisfied by**

through diagnostics

This module depends on the capabilities of the underlying flash driver.

the underlying flash driver is not part of this AUTOSAR release.

The synchronization of a potential parallel access (e.g. FlashEEPROMEmulation) to

Currently only PFlash writing with A/B Sector switch, present in high end microcontrollers, is supported. This limits the applicability of BndM to architectures supporting

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

In general the concept how the BulkNvDataManager will manage its flash memory is

6 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

[\[SWS\\_BndM\\_00001\]](#page-6-0) [\[SWS\\_BndM\\_00002\]](#page-6-1) [\[SWS\\_BndM\\_00003\]](#page-6-2) [\[SWS\\_BndM\\_00004\]](#page-6-3) [\[SWS\\_BndM\\_00005\]](#page-7-0) [\[SWS\\_BndM\\_00007\]](#page-6-4) [\[SWS\\_BndM\\_00008\]](#page-6-5) [\[SWS\\_BndM\\_00009\]](#page-7-1) [\[SWS\\_BndM\\_00010\]](#page-7-2) [\[SWS\\_BndM\\_00011\]](#page-6-6) [\[SWS\\_BndM\\_00012\]](#page-7-3) [\[SWS\\_BndM\\_00013\]](#page-7-4) [\[SWS\\_BndM\\_00014\]](#page-6-7)

<span id="page-5-1"></span>**4.1 Limitations**

this feature.

The base idea is to have an A/B switching of the data blocks. This means the complete Bulk NvData will be stored in partition A. When the writing is started ([BndM\\_WriteS](#page-12-1)[tart](#page-12-1)) the B partition needs to be erased. The updated blocks ([BndM\\_WriteBlock](#page-12-2)) will be written to partition B. The finalization ([BndM\\_WriteFinalize](#page-13-3)) will finally make partition B consistent (e.g. by coping the not updated blocks over to partition B) and switch the active partition to B (further calls to [BndM\\_GetBlockPtr](#page-11-3) will point to the data in the partition B). Nevertheless the vendor solution could consider alternative

<span id="page-6-0"></span>**[SWS\_BndM\_00001]** dThe BndM shall manage its BndM blocks ([BndMBlockDe-](#page-20-1)

<span id="page-6-1"></span>**[SWS\_BndM\_00002]** dA call of [BndM\\_GetBlockPtr](#page-11-3) shall deliver the base pointer to the corresponding BndM block ([BndMBlockDescriptor](#page-20-1)) in the currently active

<span id="page-6-2"></span>**[SWS\_BndM\_00003]** dA call of [BndM\\_WriteStart](#page-12-1) shall trigger the preparation of the

Note: Depending on the implemented strategy the preparation takes more time. This could be coordinated within the [BndM\\_MainFunction](#page-15-4). Note: In case of direct writing

Caveat: Depending on the hardware a parallel read and write access to code flash is not possible. In this case the overall ECU needs to be in a writing mode (e.g. Flash-

<span id="page-6-4"></span>**[SWS\_BndM\_00007]** dAfter preparation of the 2nd (free) partition [\[SWS\\_BndM\\_00003\]](#page-6-2) is successfully finished (writing to the 2nd partition is possible) the callback [Xxx\\_BndMWriteStartFinish](#page-16-3) with the result set to E\_OK shall

<span id="page-6-7"></span>**[SWS\_BndM\_00014]** dA call of [BndM\\_WriteStart](#page-12-1) shall be rejected with the error-Code E\_NOT\_OK, if the call is done within an active writing phase (phase between

<span id="page-6-3"></span>**[SWS\_BndM\_00004]** dA call of [BndM\\_WriteBlock](#page-12-2) shall trigger the writing of the data to the 2nd (unused) partition. The data (ImplementationDataType) shall be not modified

<span id="page-6-5"></span>**[SWS\_BndM\_00008]** dAfter writing of [\[SWS\\_BndM\\_00004\]](#page-6-3) the 2nd (free) partition is finished the callback [Xxx\\_BndMWriteBlockFinish](#page-17-2) with the result set to E\_OK shall

<span id="page-6-6"></span>**[SWS\_BndM\_00011]** dA call of [BndM\\_WriteBlock](#page-12-2) shall be rejected with the error-Code E\_NOT\_OK, if the call is done without a previous call of [BndM\\_WriteStart](#page-12-1). or while another writing of the same or another block is ongoing or the call is done within

7 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

be triggered in the context of the [BndM\\_MainFunction](#page-15-4).c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

be triggered in the context of the [BndM\\_MainFunction](#page-15-4).c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

[BndM\\_WriteStart](#page-12-1) and [BndM\\_WriteFinalize](#page-13-3)).c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

[scriptor](#page-20-1)) in the direct accessible memory (i.e. via pointer).c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

solutions like an update through a FlashBootloader.

access to flash the flash-page needs to be erased.

to allow a pointer access.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

the finalization mode of the BndM.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

Bootloader context or all other tasks are interrupted/stopped).

partition.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

2nd (free) partition.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

<span id="page-7-3"></span>**[SWS\_BndM\_00012]** dA call of [BndM\\_WriteBlock](#page-12-2) shall be rejected with the error-Code E\_NOT\_OK, if the call is done while another writing of the same or another block

<span id="page-7-4"></span>**[SWS\_BndM\_00013]** dA call of [BndM\\_WriteBlock](#page-12-2) shall be rejected with the error-Code E\_NOT\_OK, if the call is done within or after the finalization mode of the BndM.c

<span id="page-7-0"></span>**[SWS\_BndM\_00005]** dA call of [BndM\\_WriteFinalize](#page-13-3) shall trigger the finalization of the 2nd (unused) partition. In background the BndM shall make the 2nd (unused) partition consistent by coping all unchanged [BndMBlockDescriptor](#page-20-1) to the 2nd (unused) partition. If the finalization is successful the BndM shall make the 2nd (unused) partition to the active partition and trigger the callback [Xxx\\_BndMWriteFinalizeFinish](#page-17-3) with the result set to E\_OK.c*[\(RS\\_Diag\\_04243\)](#page-5-6)* Note: Further calls to [BndM\\_GetBlockPtr](#page-11-3) will point to the data in the 2nd (now active) partition after the finalization is successful.

<span id="page-7-1"></span>**[SWS\_BndM\_00009]** dIf the finalization is NOT successful (the 2nd partition is not consistent and could therefore not be used) the BndM shall keep the current active partition as the active partition and trigger the callback [Xxx\\_BndMWriteFinalizeFinish](#page-17-3)

<span id="page-7-2"></span>**[SWS\_BndM\_00010]** dA call of [BndM\\_WriteFinalize](#page-13-3) without a previously called [BndM\\_WriteStart](#page-12-1) or within the finalization mode of the BndM the DET BndM\_E\_-

**Figure 7.1: Figure BndMStateMachine**

8 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

with the result set to E\_NOT\_OK.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

WRONG\_SEQUENCE error shall be thrown.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

is ongoing.c*[\(RS\\_Diag\\_04243\)](#page-5-6)*

*[\(RS\\_Diag\\_04243\)](#page-5-6)*

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API service called with wrong parameter BNDM\_E\_PARAM 0x01 API called in wrong sequence BNDM\_E\_WRONG\_SEQUENCE 0x02

9 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

<span id="page-8-0"></span>**7.1 Error Classification**

the respective subsections below.

<span id="page-8-1"></span>**7.1.1 Development Errors**

**[SWS\_BndM\_00006]** d

<span id="page-8-2"></span>**7.1.2 Runtime Errors**

<span id="page-8-3"></span>**7.1.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-8-4"></span>**7.1.4 Production Errors**

There are no production errors.

<span id="page-8-5"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

BSW modules.

c*()*

<span id="page-9-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

<span id="page-9-1"></span>**8.1 Imported types**

<span id="page-9-2"></span>**8.2 Type definitions**

<span id="page-9-3"></span>**8.2.1 BndM\_ConfigType**

*Kind* Structure

*Available via* bndm.h

<span id="page-9-4"></span>**8.2.2 BndM\_BlockIdType**

*Name* BndM\_BlockIdType

**[SWS\_BndM\_01002]** d

*Kind* Type *Derived from* uint16

*Available via* bndm.h

**[SWS\_BndM\_01003]** d

*Name* BndM\_ConfigType

implementation specific *Type* –

*Comment* –

*Range* 0..65535 – –

<span id="page-9-5"></span>**8.2.3 BndM\_Block<BlockId.Shortname>Type**

*Description* Unique identification of an bulk nv block. The BndM\_BlockId is assigned by the BndM.

10 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

*Description* This type of the external data structure shall contain the post build initialization data for the BndM.

**[SWS\_BndM\_01001]** d

*Elements*

c*()*

c*()*

finish notifications

*Name* BndM\_Block{BlockId.Shortname}Type

ImplementationDataPrototype.

*Description* Result of the asynchronous job finish notifications

*Description* The elements of this structure data type is the C-structured representation of the configured

E\_NOT\_OK 0x01 –

const BndM\_ConfigType**\*** ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set in VARIANT-POST-BUILD.

11 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

E\_OK 0x00 Result of the asynchronous job

*Kind* Structure

<span id="page-10-0"></span>**8.2.4 BndM\_Result**

**[SWS\_BndM\_01017]** d

*Kind* Type *Derived from* uint8

*Available via* bndm.h

<span id="page-10-2"></span>**8.3.1 BndM\_Init**

**[SWS\_BndM\_01004]** d

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

*Service Name* BndM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void BndM\_Init **(**

**)**

*Description* Initializes or reinitializes this module.

c*()*

*Range*

c*()*

c*()*

*Available via* bndm\_externals.h

*Name* BndM\_ResultType

<span id="page-10-1"></span>**8.3 Function definitions**

<span id="page-11-0"></span>**8.3.2 BndM\_GetVersionInfo**

*Service Name* BndM\_GetVersionInfo

*Syntax* void BndM\_GetVersionInfo **(**

**)**

Std\_VersionInfoType**\*** versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Description* Returns the version information of this module. API Availability: This API will be available only if (ecuc BndM/BndMGeneral.BndMVersionInfoApi) == true)

<span id="page-11-3"></span>BndM\_Block{BlockId**.**Shortname}Type**\*\*** BndM\_BlockPtr

12 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**[SWS\_BndM\_01005]** d

*Service ID [hex]* 0x2

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* BndM.h

<span id="page-11-1"></span>**8.3.3 BndM\_GetBlockPtr**

*Service Name* BndM\_GetBlockPtr\_<BlockId.Shortname>

*Reentrancy* Reentrant Returns an pointer to the structure in flash

*Parameters (out)* BndM\_BlockPtr • BndM\_BlockPtr

**)**

*Parameters (in)* BlockId BlockId

*Return value* Std\_ReturnType –

*Available via* BndM\_Externals.h

*Syntax* Std\_ReturnType BndM\_GetBlockPtr\_<BlockId**.**Shortname<sup>&</sup>gt; **(** BndM\_BlockIdType BlockId,

**[SWS\_BndM\_01006]** d

*Service ID [hex]* 0x3

*Parameters (inout)* None

*Description* –

<span id="page-11-2"></span>**8.3.4 BndM\_WriteStart**

**[SWS\_BndM\_01007]** d

*Sync/Async* Synchronous

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-12-1"></span>E\_NOT\_OK The preparation request is rejected.

*Service Name* BndM\_WriteStart

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x4

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* BndM.h

<span id="page-12-0"></span>**8.3.5 BndM\_WriteBlock**

**[SWS\_BndM\_01008]** d

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

c*()*

c*()*

*Syntax* Std\_ReturnType BndM\_WriteStart **(** void **)**

possible or not (e.g. FEE might not work anymore).

*Service Name* BndM\_WriteBlock\_<BlockId.Shortname>

**)**

*Parameters (in)* BlockId –

*Return value* Std\_ReturnType E\_OK The preparation request is accepted.

*Syntax* Std\_ReturnType BndM\_WriteBlock\_<BlockId**.**Shortname<sup>&</sup>gt; **(** BndM\_BlockIdType BlockId,

BndM\_SrcPtr –

Note: BndM\_WriteStart needs to be called in advance

*Return value* Std\_ReturnType E\_OK The write request is accepted.

*Description* Will trigger the start of writing phase. The finish of asynchronous processing will trigger the

Note: It is up to the stack-vendor what can run in parallel while the writing to BndM is

<span id="page-12-2"></span>const BndM\_Block{BlockId**.**Shortname}Type**\*** BndM\_SrcPtr

*Description* Will persist the data in flash, that it can later directly accessed via BndM\_GetBlockPtr API. The

13 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

E\_NOT\_OK The write request is rejected.

writing take a while and is finished after the successful callback xxx\_BndMWriteBlockFinish

callback xxx\_BndMWriteStartFinish including the result of this operation

<span id="page-13-0"></span>**8.3.6 BndM\_WriteFinalize**

*Service Name* BndM\_WriteFinalize

*Syntax* Std\_ReturnType BndM\_WriteFinalize **(** void **)**

*Reentrancy* Reentrant Finalize the writing. After the successful callback xxx\_BndMWriteFinalizeFinish the finalization is finished (i.e. the new stored data is available).

*Description* Will trigger the finalization of writing phase. The finish of asynchronous processing will trigger

14 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

the callback xxx\_BndMWriteFinalizeFinish including the result of this operation.

<span id="page-13-3"></span>E\_NOT\_OK The finalization request is rejected.

*Return value* Std\_ReturnType E\_OK The finalization request is accepted.

**[SWS\_BndM\_01009]** d

*Service ID [hex]* 0x6

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* BndM.h

<span id="page-13-1"></span>**8.3.7 BndM\_WriteCancel**

*Service Name* BndM\_WriteCancel

*Syntax* void BndM\_WriteCancel **(** void **)**

**[SWS\_BndM\_01010]** d

*Service ID [hex]* 0x7

*Sync/Async* Asynchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Description* Cancels the writing

<span id="page-13-2"></span>**8.4 Callback notifications**

This is a list of functions provided for FLS module.

*Available via* BndM.h

c*()*

c*()*

*Sync/Async* Asynchronous

<span id="page-14-0"></span>**8.4.1 BndM\_JobEndNotification**

*Service Name* BndM\_JobEndNotification

*Syntax* void BndM\_JobEndNotification **(** void **)**

*Description* This callback function is called when a FLS job has been finished with positive result.

*Description* This callback function is called when a FLS job has been canceled or finished with negative

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-entrant.

15 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**[SWS\_BndM\_01011]** d

*Service ID [hex]* 0x8

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

**[SWS\_BndM\_01012]** d

*Service ID [hex]* 0x9

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

<span id="page-14-2"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-14-1"></span>**8.4.2 BndM\_JobErrorNotification**

*Service Name* BndM\_JobErrorNotification

*Syntax* void BndM\_JobErrorNotification **(** void **)**

result.

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-15-0"></span>**8.5.1 BndM\_MainFunction**

<span id="page-15-4"></span>*Service Name* BndM\_MainFunction

*Syntax* void BndM\_MainFunction **(** void **)**

*Description* Schedule function for the background processing.

In this chapter all interfaces required from other modules are listed.

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

5

16 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

been configured then this callout shall be called.

*API Function Header File Description*

*API Function Header File Description*

Fls\_Cancel Fls.h Cancels an ongoing job.

**[SWS\_BndM\_01013]** d

*Service ID [hex]* 0x55

c*()*

c*()*

*Available via* SchM\_BndM.h

<span id="page-15-1"></span>**8.6 Expected interfaces**

<span id="page-15-2"></span>**8.6.1 Mandatory interfaces**

**[SWS\_BndM\_01019]** d

There are no mandatory interfaces.

<span id="page-15-3"></span>**8.6.2 Optional interfaces**

**[SWS\_BndM\_01020]** d

ality of the module.

of the module.

with that of an application data buffer.

4

Fls\_Compare Fls\_Com.h Compares the contents of an area of flash memory

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

*API Function Header File Description*

c*()*

<span id="page-16-0"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-16-1"></span>**8.6.3.1 xxx\_BndMWriteStartFinish**

*Service Name* Xxx\_BndMWriteStartFinish

**)**

*Parameters (in)* BlockId –

*Syntax* void Xxx\_BndMWriteStartFinish **(**

<span id="page-16-3"></span>BndM\_BlockIdType BlockId, BndM\_ResultType result

result –

*Description* This callback function is called when BndM\_WriteStart is finished.

17 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**[SWS\_BndM\_01016]** d

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**[SWS\_BndM\_01014]** d

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-16-2"></span>**8.6.3.2 xxx\_BndMWriteBlockFinish**

Fls\_Erase Fls.h Erases flash sector(s).

Fls\_GetStatus Fls.h Returns the driver state. Fls\_Read Fls.h Reads from flash memory.

Fls\_GetJobResult Fls.h Returns the result of the last job.

Fls\_SetMode Fls.h Sets the flash driver's operation mode. Fls\_Write Fls.h Writes one or more complete flash pages.

*Service Name* Xxx\_BndMWriteBlockFinish

**)**

*Parameters (in)* BlockId –

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**[SWS\_BndM\_01015]** d

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-17-1"></span>**8.7 Service Interfaces**

c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-17-0"></span>**8.6.3.3 xxx\_BndMWriteFinalizeFinish**

*Service Name* Xxx\_BndMWriteFinalizeFinish

**)**

*Parameters (in)* BlockId –

The BndM does not have service interfaces.

*Syntax* void Xxx\_BndMWriteFinalizeFinish **(**

*Syntax* void Xxx\_BndMWriteBlockFinish **(**

<span id="page-17-2"></span>BndM\_BlockIdType BlockId, BndM\_ResultType result

result –

*Description* This callback function is called when BndM\_WriteBlock is finished.

<span id="page-17-3"></span>BndM\_BlockIdType BlockId, BndM\_ResultType result

result –

*Description* This callback function is called when BndM\_WriteFinalize is finished.

18 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

<span id="page-18-0"></span>**9 Sequence diagrams**

<span id="page-18-2"></span>**10.1 How to read this chapter**

BndM.

SWS\_BSWGeneral.

<span id="page-18-4"></span>**10.2.1 BndM**

**Post-Build Variant**

**Supported Config**

**Included Containers**

<span id="page-18-5"></span>**10.2.2 BndMGeneral**

**Support**

**Variants**

<span id="page-18-1"></span>**10 Configuration specification**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-18-2) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-18-3) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-18-2) in the specification to guarantee comprehension.

Chapter [10.3](#page-23-0) specifies published information of the module BndM.

<span id="page-18-3"></span>**10.2 Containers and configuration parameters**

**Module Description** Configuration of the BulkNvDataManager module.

VARIANT-PRE-COMPILE

[BndMBlockDescriptor](#page-20-1) 0..\* Each container defines a Bulk NV Block which can be

[BndMCallbackBlock](#page-21-1) 0..\* This container contains the block-specific callbacks. [BndMCallbackGeneral](#page-22-1) 0..1 This container contains the general callbacks [BndMGeneral](#page-19-0) 1 Container for common configuration options.

19 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

individually accessed.

<span id="page-18-6"></span>false

**Container Name Multiplicity Scope / Dependency**

of the parameters describe Chapter [7](#page-5-5) and Chapter [8.](#page-9-0)

**Module SWS Item** ECUC\_BndM\_00001

**Module Name** BndM

**SWS Item** [ECUC\_BndM\_00002]

**Description** Container for common configuration options.

**Name** BndMDevErrorDetect [ECUC\_BndM\_00003]

**Description** Switches the development error detection and notification on or off.

<span id="page-19-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Description** The period between successive calls to the main function in seconds.

**Pre-compile time** X All Variants

true: Version info API enabled. false: Version info API disabled.

**Link time** – **Post-build time** –

**Description** Pre-processor switch to enable / disable the API to read out the modules version information.

20 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**Link time** – **Post-build time** –

**Name** BndMMainFunctionPeriod [ECUC\_BndM\_00004]

**Container Name** BndMGeneral

**Parent Container** [BndMGeneral](#page-19-0)

**Type** EcucBooleanParamDef

false

**Parent Container** [BndM](#page-18-6)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [BndMGeneral](#page-19-0)

**Type** EcucFloatParamDef

false

**Name** BndMVersionInfoApi [ECUC\_BndM\_00005]

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: ECU

**Parent Container** [BndMGeneral](#page-19-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value** false

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

<span id="page-20-0"></span>**10.2.3 BndMBlockDescriptor**

**Parent Container** [BndM](#page-18-6)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [BndMBlockDescriptor](#page-20-1)

**SWS Item** [ECUC\_BndM\_00014] **Container Name** BndMBlockDescriptor

**Parent Container** [BndMBlockDescriptor](#page-20-1)

<span id="page-20-1"></span>accessed.

**Name** BndMBlockIdentifier [ECUC\_BndM\_00007]

**Name** BndMBlockDescriptor [ECUC\_BndM\_00006]

**Description** This parameter defines the data structure of the block.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

**Link time** – **Post-build time** –

**Description** Unique identification of the block.

false

false

false

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Each container defines a Bulk NV Block which can be individually

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

21 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**Link time** – **Post-build time** –

**Value**

**Class**

**Name** BndMCallbackRef [ECUC\_BndM\_00013]

**Type** Reference to BndMCallbackBlock

false

false

**Name** BndMDeviceIndex [ECUC\_BndM\_00008]

**Type** Symbolic name reference to FlsGeneral

false

false

**Description** Reference to the FLS device this block is stored in.

**Description** Reference to the block-specific callback function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This container contains the block-specific callbacks.

22 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Parent Container** [BndMBlockDescriptor](#page-20-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Multiplicity**

**No Included Containers**

<span id="page-21-0"></span>**10.2.4 BndMCallbackBlock**

**Parent Container** [BndM](#page-18-6)

**SWS Item** [ECUC\_BndM\_00011] **Container Name** BndMCallbackBlock

<span id="page-21-1"></span>false

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [BndMBlockDescriptor](#page-20-1)

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Parent Container** [BndMCallbackBlock](#page-21-1)

**Type** EcucFunctionNameDef

**Scope / Dependency** scope: local

<span id="page-22-0"></span>**10.2.5 BndMCallbackGeneral**

**Parent Container** [BndM](#page-18-6)

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**SWS Item** [ECUC\_BndM\_00015] **Container Name** BndMCallbackGeneral

**Parent Container** [BndMCallbackGeneral](#page-22-1)

**Type** EcucFunctionNameDef

**Scope / Dependency** scope: local

false

**Description** This container contains the general callbacks

**Name** BndMWriteFinalizeFinishFnc [ECUC\_BndM\_00010]

**Description** Callback function for the WriteFinalizeFinish callback.

**Pre-compile time** X All Variants

23 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**Link time** – **Post-build time** –

false

**Name** BndMWriteBlockFinishFnc [ECUC\_BndM\_00012]

**Description** Callback function for the WriteBlockFinish callback.

**Pre-compile time** X All Variants

<span id="page-22-1"></span>**Link time** – **Post-build time** –

**Name** BndMWriteStartFinishFnc [ECUC\_BndM\_00009]

**Description** Callback function for the WriteStartFinish callback.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

**[SWS\_BndM\_00999]** dThese requirements are not applicable to this specification.c*()*

24 of 24 Document ID 949: AUTOSAR\_SWS\_BulkNvDataManager

**Parent Container** [BndMCallbackGeneral](#page-22-1)

**Type** EcucFunctionNameDef

**Scope / Dependency** scope: local

<span id="page-23-0"></span>**10.3 Published Information**

<span id="page-23-1"></span>**A Not applicable requirements**

false

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**