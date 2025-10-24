**Document Title** Specification of Bulk NvData

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 949

Manager

**Document Change History**

• No content changes

• No content changes

• editorial changes

• No content changes

• limitation added

• editorial changes

• Initial release

1 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

• callback functions renamed

• specification item prefix adapted

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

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

[8 API specification](#page-14-0) 15

3 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

[8.1 Imported types](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2 Type definitions](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.1 BndM\\_ConfigType](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.2.2 BndM\\_BlockIdType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.2.3 BndM\\_Block<BlockId.Shortname>Type](#page-15-1) . . . . . . . . . . . . . 16 [8.2.4 BndM\\_Result](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.3 Function definitions](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.1 BndM\\_Init](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.2 BndM\\_GetVersionInfo](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . 17 [8.3.3 BndM\\_GetBlockPtr](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.4 BndM\\_WriteStart](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.3.5 BndM\\_WriteBlock](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.3.6 BndM\\_WriteFinalize](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.3.7 BndM\\_WriteCancel](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.4 Callback notifications](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.4.1 BndM\\_JobEndNotification](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20 [8.4.2 BndM\\_JobErrorNotification](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [8.5 Scheduled functions](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.5.1 BndM\\_MainFunction](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6 Expected interfaces](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.1 Mandatory interfaces](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . 22

[7.1 Error Classification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Development Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.2 Runtime Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Production Errors](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.4 Extended Production Errors](#page-13-4) . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[8.6.2 Optional interfaces](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.6.3 Configurable interfaces](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [8.6.3.1 xxx\\_BndMWriteStartFinish](#page-22-1) . . . . . . . . . . . . . . . 23 [8.6.3.2 xxx\\_BndMWriteBlockFinish](#page-23-0) . . . . . . . . . . . . . . . 24 [8.6.3.3 xxx\\_BndMWriteFinalizeFinish](#page-23-1) . . . . . . . . . . . . . . 24

[8.7 Service Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[9 Sequence diagrams](#page-25-0) 26

[10 Configuration specification](#page-26-0) 27

[A Change history of AUTOSAR traceable items](#page-33-0) 34

4 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

[lease R24-11](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.1.1 Added Specification Items in R24-11](#page-33-2) . . . . . . . . . . . . . . . 34 [A.1.2 Changed Specification Items in R24-11](#page-33-3) . . . . . . . . . . . . . 34 [A.1.3 Deleted Specification Items in R24-11](#page-33-4) . . . . . . . . . . . . . . 34

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-33-1)

[10.1 How to read this chapter](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [10.2 Containers and configuration parameters](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [10.2.1 BndM](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [10.2.2 BndMGeneral](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [10.2.3 BndMBlockDescriptor](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [10.2.4 BndMCallbackBlock](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [10.2.5 BndMCallbackGeneral](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [10.3 Published Information](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

<span id="page-4-0"></span>**1 Introduction and functional overview**

a RAM mirror is avoided, but the writing of the data is more complex.

AUTOSAR Basic Software module BulkNvDataManager.

[1](#page-4-1)

This specification describes the functionality, API and the configuration for the

The demand of non-volatile bulk data is increasing for use-case like variant-coding

. Such data is used frequently, but rarely updated. The BulkNvDataManager offers in contrast to the NvM an API to read the data directly from flash memory. In consequence

<span id="page-4-1"></span><sup>1</sup>Variant coding is a vehicle specific dataset which is calculated in the production for each vehicle

5 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

(and of course stored in the production).

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

Manager that are not included in the [\[1,](#page-6-3) AUTOSAR Glossary].

The glossary below includes acronyms and abbreviations relevant to the BulkNvData-

6 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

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

7 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

the underlying flash driver is not part of this AUTOSAR release.

The synchronization of a potential parallel access (e.g. FlashEEPROMEmulation) to

Currently only PFlash writing with A/B Sector switch, present in high end microcontrollers, is supported. This limits the applicability of BndM to architectures supporting

8 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-7-1"></span>**4.1 Limitations**

this feature.

No content.

<span id="page-8-0"></span>**5 Dependencies to other modules**

This module depends on the capabilities of the underlying flash driver.

9 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

[\[SWS\\_BndM\\_00001\]](#page-10-1) [\[SWS\\_BndM\\_00002\]](#page-10-2) [\[SWS\\_BndM\\_00003\]](#page-10-3) [\[SWS\\_BndM\\_00004\]](#page-11-0) [\[SWS\\_BndM\\_00005\]](#page-11-1) [\[SWS\\_BndM\\_00007\]](#page-10-4) [\[SWS\\_BndM\\_00008\]](#page-11-2) [\[SWS\\_BndM\\_00009\]](#page-12-0) [\[SWS\\_BndM\\_00010\]](#page-12-1) [\[SWS\\_BndM\\_00011\]](#page-11-3) [\[SWS\\_BndM\\_00012\]](#page-11-4) [\[SWS\\_BndM\\_00013\]](#page-11-5)

[\[SWS\\_BndM\\_00014\]](#page-11-6)

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-1"></span>**[RS\_Diag\_04243]** Update of constant parameters

that this requirement is not fulfilled by this document.

through diagnostics

**Requirement Description Satisfied by**

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

**Table 6.1: Requirements Tracing**

10 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-10-0"></span>**7 Functional specification**

solutions like an update through a FlashBootloader.

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

accessible memory (i.e. via pointer).c

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

access to flash the flash-page needs to be erased.

Bootloader context or all other tasks are interrupted/stopped).

vendor-specific.

<span id="page-10-1"></span>**[SWS\_BndM\_00001]**

<span id="page-10-2"></span>**[SWS\_BndM\_00002]**

<span id="page-10-3"></span>**[SWS\_BndM\_00003]**

<span id="page-10-4"></span>**[SWS\_BndM\_00007]**

[MainFunction](#page-21-4).c

In general the concept how the BulkNvDataManager will manage its flash memory is

The base idea is to have an A/B switching of the data blocks. This means the complete Bulk NvData will be stored in partition A. When the writing is started ([BndM\\_WriteS](#page-17-2)[tart](#page-17-2)) the B partition needs to be erased. The updated blocks ([BndM\\_WriteBlock](#page-18-2)) will be written to partition B. The finalization ([BndM\\_WriteFinalize](#page-18-3)) will finally make partition B consistent (e.g. by coping the not updated blocks over to partition B) and switch the active partition to B (further calls to [BndM\\_GetBlockPtr](#page-17-3) will point to the data in the partition B). Nevertheless the vendor solution could consider alternative

dThe BndM shall manage its BndM blocks ([BndMBlockDescriptor](#page-28-1)) in the direct

dA call of [BndM\\_GetBlockPtr](#page-17-3) shall deliver the base pointer to the corresponding

dA call of [BndM\\_WriteStart](#page-17-2) shall trigger the preparation of the 2nd (free) partition.c

Note: Depending on the implemented strategy the preparation takes more time. This could be coordinated within the [BndM\\_MainFunction](#page-21-4). Note: In case of direct writing

Caveat: Depending on the hardware a parallel read and write access to code flash is not possible. In this case the overall ECU needs to be in a writing mode (e.g. Flash-

dAfter preparation of the 2nd (free) partition [\[SWS\\_BndM\\_00003\]](#page-10-3) is successfully finished (writing to the 2nd partition is possible) the callback [Xxx\\_BndMWriteS](#page-22-2)[tartFinish](#page-22-2) with the result set to [E\\_OK](#page-15-3) shall be triggered in the context of the [BndM\\_-](#page-21-4)

11 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

BndM block ([BndMBlockDescriptor](#page-28-1)) in the currently active partition.c

<span id="page-11-6"></span>**[SWS\_BndM\_00014]**

<span id="page-11-0"></span>**[SWS\_BndM\_00004]**

<span id="page-11-2"></span>**[SWS\_BndM\_00008]**

<span id="page-11-3"></span>**[SWS\_BndM\_00011]**

<span id="page-11-4"></span>**[SWS\_BndM\_00012]**

<span id="page-11-5"></span>**[SWS\_BndM\_00013]**

<span id="page-11-1"></span>**[SWS\_BndM\_00005]**

the BndM.c

access.c

[BndM\\_WriteFinalize](#page-18-3)).c

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

context of the [BndM\\_MainFunction](#page-21-4).c

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

dA call of [BndM\\_WriteStart](#page-17-2) shall be rejected with the errorCode E\_NOT\_OK, if the call is done within an active writing phase (phase between [BndM\\_WriteStart](#page-17-2) and

dA call of [BndM\\_WriteBlock](#page-18-2) shall trigger the writing of the data to the 2nd (unused) partition. The data (ImplementationDataType) shall be not modified to allow a pointer

dAfter writing of [\[SWS\\_BndM\\_00004\]](#page-11-0) the 2nd (free) partition is finished the callback [Xxx\\_BndMWriteBlockFinish](#page-23-2) with the result set to [E\\_OK](#page-15-3) shall be triggered in the

dA call of [BndM\\_WriteBlock](#page-18-2) shall be rejected with the errorCode E\_NOT\_OK, if the call is done without a previous call of [BndM\\_WriteStart](#page-17-2). or while another writing of the same or another block is ongoing or the call is done within the finalization mode of

dA call of [BndM\\_WriteBlock](#page-18-2) shall be rejected with the errorCode E\_NOT\_OK, if the

dA call of [BndM\\_WriteBlock](#page-18-2) shall be rejected with the errorCode E\_NOT\_OK, if the

dA call of [BndM\\_WriteFinalize](#page-18-3) shall trigger the finalization of the 2nd (unused) partition. In background the BndM shall make the 2nd (unused) partition consistent by coping all unchanged [BndMBlockDescriptor](#page-28-1) to the 2nd (unused) partition. If the

12 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

call is done while another writing of the same or another block is ongoing.c

call is done within or after the finalization mode of the BndM.c

finalization is successful the BndM shall make the 2nd (unused) partition to the active partition and trigger the callback [Xxx\\_BndMWriteFinalizeFinish](#page-23-3) with the result

Note: Further calls to [BndM\\_GetBlockPtr](#page-17-3) will point to the data in the 2nd (now active)

dIf the finalization is NOT successful (the 2nd partition is not consistent and could therefore not be used) the BndM shall keep the current active partition as the active partition and trigger the callback [Xxx\\_BndMWriteFinalizeFinish](#page-23-3) with the result

dA call of [BndM\\_WriteFinalize](#page-18-3) without a previously called [BndM\\_WriteStart](#page-17-2) or within the finalization mode of the BndM the DET [BNDM\\_E\\_WRONG\\_SEQUENCE](#page-13-5) error

**Figure 7.1: Figure BndMStateMachine**

13 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

set to [E\\_OK](#page-15-3).c

<span id="page-12-0"></span>**[SWS\_BndM\_00009]**

set to [E\\_NOT\\_OK](#page-15-4).c

shall be thrown.c

<span id="page-12-1"></span>**[SWS\_BndM\_00010]**

partition after the finalization is successful.

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

*Upstream requirements:* [RS\\_Diag\\_04243](#page-9-1)

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_BndM\_00006] Definiton of development errors in module BndM** d

<span id="page-13-5"></span>*Type of error Related error code Error value* API service called with wrong parameter BNDM\_E\_PARAM 0x01 API called in wrong sequence BNDM\_E\_WRONG\_SEQUENCE 0x02

14 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-13-0"></span>**7.1 Error Classification**

the respective subsections below.

<span id="page-13-1"></span>**7.1.1 Development Errors**

<span id="page-13-2"></span>**7.1.2 Runtime Errors**

There are no runtime errors.

<span id="page-13-3"></span>**7.1.3 Production Errors**

There are no production errors.

<span id="page-13-4"></span>**7.1.4 Extended Production Errors**

There are no extended production errors.

BSW modules.

c

<span id="page-14-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Fls Fls.h Fls\_AddressType

Std Std\_Types.h Std\_ReturnType

MemIf MemIf.h MemIf\_JobResultType

**[SWS\_BndM\_01018] Definition of imported datatypes of module BndM** d

Fls.h Fls\_LengthType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

**[SWS\_BndM\_01001] Definition of datatype BndM\_ConfigType** d

*Description* This type of the external data structure shall contain the post build initialization data for the BndM.

15 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-14-4"></span>implementation specific *Type* –

*Comment* –

<span id="page-14-1"></span>**8.1 Imported types**

<span id="page-14-2"></span>**8.2 Type definitions**

<span id="page-14-3"></span>**8.2.1 BndM\_ConfigType**

*Kind* Structure

*Available via* bndm.h

*Elements*

c

*Name* BndM\_ConfigType

c

<span id="page-15-0"></span>**8.2.2 BndM\_BlockIdType**

<span id="page-15-5"></span>*Name* BndM\_BlockIdType

*Kind* Type *Derived from* uint16

*Available via* bndm.h

**Id.Shortname}Type** d

<span id="page-15-2"></span>**8.2.4 BndM\_Result**

*Kind* Type *Derived from* uint8

*Available via* bndm.h

*Range*

c

*Kind* Structure

*Available via* bndm\_externals.h

*Name* BndM\_ResultType

c

c

**[SWS\_BndM\_01002] Definition of datatype BndM\_BlockIdType** d

*Description* Unique identification of an bulk nv block. The BndM\_BlockId is assigned by the BndM.

**[SWS\_BndM\_01003] Definition of datatype BndM\_Block{Block**

*Description* The elements of this structure data type is the C-structured representation of the configured

<span id="page-15-4"></span>E\_NOT\_OK 0x01 –

16 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-15-7"></span><span id="page-15-3"></span>E\_OK 0x00 Result of the asynchronous job

finish notifications

*Range* 0..65535 – –

<span id="page-15-1"></span>**8.2.3 BndM\_Block<BlockId.Shortname>Type**

*Name* BndM\_Block{BlockId.Shortname}Type

<span id="page-15-6"></span>ImplementationDataPrototype.

**[SWS\_BndM\_01017] Definition of datatype BndM\_ResultType** d

*Description* Result of the asynchronous job finish notifications

<span id="page-16-0"></span>**8.3 Function definitions**

*Service Name* BndM\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

<span id="page-16-2"></span>**8.3.2 BndM\_GetVersionInfo**

*Service ID [hex]* 0x2

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* BndM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* BndM\_GetVersionInfo

*Syntax* void BndM\_GetVersionInfo (

)

c

c

*Syntax* void BndM\_Init (

)

*Description* Initializes or reinitializes this module.

**[SWS\_BndM\_01004] Definition of API function BndM\_Init** d

[const BndM\\_ConfigType\\*](#page-14-4) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the configuration set in VARIANT-POST-BUILD.

**[SWS\_BndM\_01005] Definition of API function BndM\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Description* Returns the version information of this module. API Availability: This API will be available only if (ecuc BndM/BndMGeneral.BndMVersionInfoApi) == true)

17 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-16-1"></span>**8.3.1 BndM\_Init**

**[SWS\_BndM\_01006] Definition of API function BndM\_GetBlockPtr\_<Block**

<span id="page-17-3"></span>[BndM\\_Block{BlockId.Shortname}Type\\*\\*](#page-15-6) BndM\_BlockPtr

*Syntax* Std\_ReturnType BndM\_GetBlockPtr\_<BlockId.Shortname> ( [BndM\\_BlockIdType](#page-15-5) BlockId,

**[SWS\_BndM\_01007] Definition of API function BndM\_WriteStart** d

*Return value* Std\_ReturnType E\_OK The preparation request is accepted.

*Description* Will trigger the start of writing phase. The finish of asynchronous processing will trigger the

Note: It is up to the stack-vendor what can run in parallel while the writing to BndM is

18 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

callback xxx\_BndMWriteStartFinish including the result of this operation

<span id="page-17-2"></span>E\_NOT\_OK The preparation request is rejected.

<span id="page-17-0"></span>**8.3.3 BndM\_GetBlockPtr**

*Service Name* BndM\_GetBlockPtr\_<BlockId.Shortname>

*Reentrancy* Reentrant Returns an pointer to the structure in flash

*Parameters (out)* BndM\_BlockPtr • BndM\_BlockPtr

*Syntax* Std\_ReturnType BndM\_WriteStart ( void )

possible or not (e.g. FEE might not work anymore).

)

*Parameters (in)* BlockId BlockId

*Return value* Std\_ReturnType –

*Available via* BndM\_Externals.h

*Service Name* BndM\_WriteStart

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

**Id.Shortname>** d

*Service ID [hex]* 0x3

*Parameters (inout)* None

*Description* –

<span id="page-17-1"></span>**8.3.4 BndM\_WriteStart**

*Service ID [hex]* 0x4

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* BndM.h

c

c

*Sync/Async* Synchronous

**[SWS\_BndM\_01008] Definition of API function BndM\_WriteBlock\_<Block**

*Description* Will persist the data in flash, that it can later directly accessed via BndM\_GetBlockPtr API. The

<span id="page-18-2"></span>[const BndM\\_Block{BlockId.Shortname}Type\\*](#page-15-6) BndM\_SrcPtr

E\_NOT\_OK The write request is rejected.

<span id="page-18-3"></span>E\_NOT\_OK The finalization request is rejected.

writing take a while and is finished after the successful callback xxx\_BndMWriteBlockFinish

*Syntax* Std\_ReturnType BndM\_WriteBlock\_<BlockId.Shortname> ( [BndM\\_BlockIdType](#page-15-5) BlockId,

BndM\_SrcPtr –

Note: BndM\_WriteStart needs to be called in advance

*Syntax* Std\_ReturnType BndM\_WriteFinalize ( void )

*Return value* Std\_ReturnType E\_OK The write request is accepted.

**[SWS\_BndM\_01009] Definition of API function BndM\_WriteFinalize** d

*Return value* Std\_ReturnType E\_OK The finalization request is accepted.

*Reentrancy* Reentrant Finalize the writing. After the successful callback xxx\_BndMWriteFinalizeFinish the finalization is finished (i.e. the new stored data is available).

*Description* Will trigger the finalization of writing phase. The finish of asynchronous processing will trigger

5

19 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

the callback xxx\_BndMWriteFinalizeFinish including the result of this operation.

<span id="page-18-0"></span>**8.3.5 BndM\_WriteBlock**

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-18-1"></span>**8.3.6 BndM\_WriteFinalize**

*Service ID [hex]* 0x6

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

*Service Name* BndM\_WriteFinalize

*Service Name* BndM\_WriteBlock\_<BlockId.Shortname>

)

*Parameters (in)* BlockId –

**Id.Shortname>** d

4

**[SWS\_BndM\_01011] Definition of callback function BndM\_JobEndNotification** d

5

20 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**[SWS\_BndM\_01010] Definition of API function BndM\_WriteCancel** d

*Available via* BndM.h

<span id="page-19-0"></span>**8.3.7 BndM\_WriteCancel**

*Service ID [hex]* 0x7

*Service Name* BndM\_WriteCancel

*Sync/Async* Asynchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Description* Cancels the writing

<span id="page-19-1"></span>**8.4 Callback notifications**

<span id="page-19-2"></span>**8.4.1 BndM\_JobEndNotification**

*Service Name* BndM\_JobEndNotification

*Service ID [hex]* 0x8

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

This is a list of functions provided for FLS module.

*Syntax* void BndM\_JobEndNotification ( void )

*Available via* BndM.h

*Syntax* void BndM\_WriteCancel ( void )

c

c

4

**[SWS\_BndM\_01012] Definition of callback function BndM\_JobErrorNotification**

*Description* This callback function is called when a FLS job has been canceled or finished with negative

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-entrant.

21 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

*Description* This callback function is called when a FLS job has been finished with positive result.

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

*Service ID [hex]* 0x9

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BndM.h

<span id="page-20-1"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-20-0"></span>**8.4.2 BndM\_JobErrorNotification**

*Service Name* BndM\_JobErrorNotification

*Syntax* void BndM\_JobErrorNotification ( void )

result.

c

d

c

<span id="page-21-0"></span>**8.5.1 BndM\_MainFunction**

*Service ID [hex]* 0x55

c

**M** d

c

*Available via* SchM\_BndM.h

<span id="page-21-1"></span>**8.6 Expected interfaces**

<span id="page-21-2"></span>**8.6.1 Mandatory interfaces**

There are no mandatory interfaces.

<span id="page-21-3"></span>**8.6.2 Optional interfaces**

ality of the module.

of the module.

<span id="page-21-4"></span>*Service Name* BndM\_MainFunction

*Syntax* void BndM\_MainFunction ( void )

*Description* Schedule function for the background processing.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

**[SWS\_BndM\_01019] Definition of mandatory interfaces required by module Bnd**

Note: This section defines all interfaces, which are required to fulfill the core function-

This section defines all interfaces, which are required to fulfill an optional functionality

22 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**[SWS\_BndM\_01013] Definition of scheduled function BndM\_MainFunction** d

been configured then this callout shall be called.

with that of an application data buffer.

**[SWS\_BndM\_01020] Definition of optional interfaces requested by module Bnd**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Fls\_Compare Fls\_Com.h Compares the contents of an area of flash memory

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**[SWS\_BndM\_01016] Definition of callout function Xxx\_BndMWriteStartFinish** d

23 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

*API Function Header File Description*

Fls\_Cancel Fls.h Cancels an ongoing job.

Fls\_Erase Fls.h Erases flash sector(s).

Fls\_GetStatus Fls.h Returns the driver state. Fls\_Read Fls.h Reads from flash memory.

Fls\_GetJobResult Fls.h Returns the result of the last job.

Fls\_SetMode Fls.h Sets the flash driver's operation mode. Fls\_Write Fls.h Writes one or more complete flash pages.

**M** d

c

<span id="page-22-0"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-22-1"></span>**8.6.3.1 xxx\_BndMWriteStartFinish**

*Service Name* Xxx\_BndMWriteStartFinish

)

*Parameters (in)* BlockId –

*Service ID [hex]* 0x56

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

*Syntax* void Xxx\_BndMWriteStartFinish (

<span id="page-22-2"></span>[BndM\\_BlockIdType](#page-15-5) BlockId, [BndM\\_ResultType](#page-15-7) result

result –

*Description* This callback function is called when BndM\_WriteStart is finished.

<span id="page-23-0"></span>**8.6.3.2 xxx\_BndMWriteBlockFinish**

*Service Name* Xxx\_BndMWriteBlockFinish

)

*Parameters (in)* BlockId –

*Service ID [hex]* 0x57

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

d

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

<span id="page-23-1"></span>**8.6.3.3 xxx\_BndMWriteFinalizeFinish**

*Service Name* Xxx\_BndMWriteFinalizeFinish

)

*Parameters (in)* BlockId –

*Service ID [hex]* 0x58

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BndM\_Externals.h

*Syntax* void Xxx\_BndMWriteFinalizeFinish (

<span id="page-23-3"></span>[BndM\\_BlockIdType](#page-15-5) BlockId, [BndM\\_ResultType](#page-15-7) result

result –

*Description* This callback function is called when BndM\_WriteFinalize is finished.

*Syntax* void Xxx\_BndMWriteBlockFinish (

<span id="page-23-2"></span>[BndM\\_BlockIdType](#page-15-5) BlockId, [BndM\\_ResultType](#page-15-7) result

result –

*Description* This callback function is called when BndM\_WriteBlock is finished.

**[SWS\_BndM\_01014] Definition of callout function Xxx\_BndMWriteBlockFinish** d

**[SWS\_BndM\_01015] Definition of callout function Xxx\_BndMWriteFinalizeFinish**

24 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-24-0"></span>**8.7 Service Interfaces**

The BndM does not have service interfaces.

25 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-25-0"></span>**9 Sequence diagrams**

26 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

No content.

<span id="page-26-0"></span>**10 Configuration specification**

<span id="page-26-1"></span>**10.1 How to read this chapter**

**Module Name** BndM

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

BndM.

SWS\_BSWGeneral.

<span id="page-26-3"></span>**10.2.1 BndM**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-26-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-26-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

intend to leave Chapter [10.1](#page-26-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-32-0) specifies published information of the module BndM.

<span id="page-26-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_BndM\_00001] Definition of EcucModuleDef BndM** d

**Description** Configuration of the BulkNvDataManager module.

[BndMBlockDescriptor](#page-28-1) 0..\* Each container defines a Bulk NV Block which can be

[BndMCallbackBlock](#page-30-1) 0..\* This container contains the block-specific callbacks. [BndMCallbackGeneral](#page-31-1) 0..1 This container contains the general callbacks [BndMGeneral](#page-27-1) 1 Container for common configuration options.

27 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-26-4"></span>individually accessed.

of the parameters describe Chapter [7](#page-10-0) and Chapter [8.](#page-14-0)

**[ECUC\_BndM\_00002] Definition of EcucParamConfContainerDef BndMGeneral** d

<span id="page-27-3"></span>**[ECUC\_BndM\_00003] Definition of EcucBooleanParamDef BndMDevErrorDetect**

<span id="page-27-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** The period between successive calls to the main function in seconds.

<span id="page-27-5"></span>**[ECUC\_BndM\_00004] Definition of EcucFloatParamDef BndMMainFunctionPe-**

<span id="page-27-4"></span>5

28 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Pre-compile time** X All Variants

<span id="page-27-0"></span>**10.2.2 BndMGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**riod** d

<span id="page-27-1"></span>**Container Name** BndMGeneral **Parent Container** [BndM](#page-26-4)

**Parameter Name** BndMDevErrorDetect **Parent Container** [BndMGeneral](#page-27-1)

**Type** EcucBooleanParamDef

**Parameter Name** BndMMainFunctionPeriod

**Parent Container** [BndMGeneral](#page-27-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Container for common configuration options.

**Parameter Name Multiplicity ECUC ID**

[BndMDevErrorDetect](#page-27-2) 1 [\[ECUC\\_BndM\\_00003\]](#page-27-3) [BndMMainFunctionPeriod](#page-27-4) 1 [\[ECUC\\_BndM\\_00004\]](#page-27-5) [BndMVersionInfoApi](#page-28-2) 1 [\[ECUC\\_BndM\\_00005\]](#page-28-3)

**Description** Switches the development error detection and notification on or off.

4

<span id="page-28-3"></span>**[ECUC\_BndM\_00005] Definition of EcucBooleanParamDef BndMVersionInfoApi**

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

<span id="page-28-1"></span>**Post-build time** –

**[ECUC\_BndM\_00014] Definition of EcucParamConfContainerDef BndMBlockDe-**

29 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Description** Each container defines a Bulk NV Block which can be individually accessed.

[BndMBlockIdentifier](#page-29-0) 1 [\[ECUC\\_BndM\\_00007\]](#page-29-1) [BndMBlockDescriptor](#page-29-2) 1 [\[ECUC\\_BndM\\_00006\]](#page-29-3) [BndMCallbackRef](#page-29-4) 0..1 [\[ECUC\\_BndM\\_00013\]](#page-29-5) [BndMDeviceIndex](#page-30-2) 0..1 [\[ECUC\\_BndM\\_00008\]](#page-30-3)

**Parameter Name Multiplicity ECUC ID**

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

<span id="page-28-2"></span>information.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** BndMVersionInfoApi **Parent Container** [BndMGeneral](#page-27-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-28-0"></span>**10.2.3 BndMBlockDescriptor**

**Parent Container** [BndM](#page-26-4)

**Configuration Parameters**

**Included Parameters**

**Container Name** BndMBlockDescriptor

**Value Configuration Class**

c

d

c

**scriptor** d

<span id="page-29-1"></span>**[ECUC\_BndM\_00007] Definition of EcucIntegerParamDef BndMBlockIdentifier** d

<span id="page-29-0"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-29-3"></span>**[ECUC\_BndM\_00006] Definition of EcucForeignReferenceDef BndMBlockDe-**

<span id="page-29-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-29-5"></span>**[ECUC\_BndM\_00013] Definition of EcucReferenceDef BndMCallbackRef** d

<span id="page-29-4"></span>5

30 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**No Included Containers**

**Parameter Name** BndMBlockIdentifier **Parent Container** [BndMBlockDescriptor](#page-28-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BndMCallbackRef **Parent Container** [BndMBlockDescriptor](#page-28-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** BndMBlockDescriptor **Parent Container** [BndMBlockDescriptor](#page-28-1)

**Description** This parameter defines the data structure of the block.

**Type** Foreign reference to IMPLEMENTATION-DATA-TYPE

**Description** Reference to the block-specific callback function.

**Type** Reference to [BndMCallbackBlock](#page-30-1)

**Description** Unique identification of the block.

c

c

c

**scriptor** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-30-3"></span>**[ECUC\_BndM\_00008] Definition of EcucReferenceDef BndMDeviceIndex**

**Description** Reference to the FLS device this block is stored in.

**Type** Symbolic name reference to FlsGeneral

<span id="page-30-2"></span>**Tags:** atp.Status=obsolete

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-30-1"></span>**Post-build time** –

**[ECUC\_BndM\_00011] Definition of EcucParamConfContainerDef BndMCallback**

31 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BndMDeviceIndex **Parent Container** [BndMBlockDescriptor](#page-28-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

<span id="page-30-0"></span>**10.2.4 BndMCallbackBlock**

**Parent Container** [BndM](#page-26-4)

**Post-Build Variant Multiplicity** false

**Configuration Parameters**

**Container Name** BndMCallbackBlock

**Description** This container contains the block-specific callbacks.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**Block** d

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

c

d

**Included Parameters**

**No Included Containers**

c

c

**General** d

**ishFnc** d

**Parameter Name Multiplicity ECUC ID**

**Description** Callback function for the WriteBlockFinish callback.

**Parameter Name** BndMWriteBlockFinishFnc **Parent Container** [BndMCallbackBlock](#page-30-1)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-31-0"></span>**10.2.5 BndMCallbackGeneral**

**Parent Container** [BndM](#page-26-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** BndMCallbackGeneral

**Description** This container contains the general callbacks

**Parameter Name Multiplicity ECUC ID**

[BndMWriteFinalizeFinishFnc](#page-32-1) 1 [\[ECUC\\_BndM\\_00010\]](#page-32-2) [BndMWriteStartFinishFnc](#page-32-3) 1 [\[ECUC\\_BndM\\_00009\]](#page-32-4)

**Value Configuration Class**

[BndMWriteBlockFinishFnc](#page-31-2) 1 [\[ECUC\\_BndM\\_00012\]](#page-31-3)

<span id="page-31-3"></span>**[ECUC\_BndM\_00012] Definition of EcucFunctionNameDef BndMWriteBlockFin-**

<span id="page-31-2"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-31-1"></span>**Post-build time** –

**[ECUC\_BndM\_00015] Definition of EcucParamConfContainerDef BndMCallback**

32 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

<span id="page-32-2"></span>**[ECUC\_BndM\_00010] Definition of EcucFunctionNameDef BndMWriteFinalize**

<span id="page-32-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-32-3"></span>**Post-build time** –

<span id="page-32-4"></span>**[ECUC\_BndM\_00009] Definition of EcucFunctionNameDef BndMWriteStartFin-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

33 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager

**FinishFnc** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-32-0"></span>**10.3 Published Information**

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**ishFnc** d

**Parameter Name** BndMWriteFinalizeFinishFnc **Parent Container** [BndMCallbackGeneral](#page-31-1)

**Type** EcucFunctionNameDef

**Parameter Name** BndMWriteStartFinishFnc **Parent Container** [BndMCallbackGeneral](#page-31-1)

**Type** EcucFunctionNameDef

**Description** Callback function for the WriteStartFinish callback.

**Description** Callback function for the WriteFinalizeFinish callback.

<span id="page-33-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-33-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-33-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-33-4"></span>**A.1.3 Deleted Specification Items in R24-11**

none

none

none

<span id="page-33-1"></span>**A.1 Traceable item history of this document according to**

34 of 34 Document ID 949: AUTOSAR\_CP\_SWS\_BulkNvDataManager