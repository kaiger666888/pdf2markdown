**Document Title** Specification of Flash Test

**Document Change History**

• No content changes

• Editorial changes

• "DRAFT" status of

parameter added

• Numeric value definition

published

• Changed [SWS\_FlsTst\_00166] to

[\[SWS\\_FlsTst\\_NA\\_00166\]](#page-64-0)

• [SWS\_FlsTst\_00019] removed

• Included Development Errors as artifact

• Changed Document Status from Final to

FlsTstBlockFgndConfigSet removed

• FlsTstEcucPartitionRef configuration

• minor corrections / clarifications /

to the ChangeDocumentation

editorial changes; for details please refer

[\[ECUC\\_FlsTst\\_00175\]](#page-53-0) removed

• FlsTstBlockBgndConfigSet and

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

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

5

1 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Document Identification No** 261

4

• [\[ECUC\\_FlsTst\\_00172\]](#page-51-0):

[SRS\_BSW\_00435],

(precompile only)

modified

criteria

5

2 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

• [SWS\_FlsTst\_00023], [SWS\_FlsTst\_00026],

FlsTstMainFunctionPeriod added

• Unresolved references BSW00431, BSW00434, [SRS\_BSW\_00326],

• Debugging support marked as obsolete

• [ECUC\_FlsTst\_00119] set to obsolete

• [SWS\_FlsTst\_00081] removed

[SRS\_BSW\_00436] deleted

• [\[ECUC\\_FlsTst\\_00161\]](#page-51-1) created

• [\[ECUC\\_FlsTst\\_00151\]](#page-62-0) modified

[SWS\_FlsTst\_00133] removed

• [\[SWS\\_FlsTst\\_00161\]](#page-38-0) modified

• [\[SWS\\_FlsTst\\_00167\]](#page-38-1) created

in abbreviations, chapter 3.1,

[\[SWS\\_FlsTst\\_00011\]](#page-19-0)

• Renaming from Development Error Tracer to Default Error Tracer; changes

• Template changes; chapters runtime errors and transient faults added

• [\[SWS\\_FlsTst\\_00007\]](#page-18-0): Error code 0x05

• [\[SWS\\_FlsTst\\_00168\]](#page-18-1) created: Extended production error table with pass/fail

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

• Formal text modifications in: [\[SWS\\_FlsTst\\_00138\]](#page-15-0), [\[SWS\\_FlsTst\\_00140\]](#page-15-1), [\[SWS\\_FlsTst\\_00142\]](#page-16-0), [\[SWS\\_FlsTst\\_00143\]](#page-17-0), [\[SWS\\_FlsTst\\_00071\]](#page-39-0), [\[SWS\\_FlsTst\\_00115\]](#page-35-0), [\[SWS\\_FlsTst\\_00116\]](#page-36-0), [\[SWS\\_FlsTst\\_00117\]](#page-39-1),

[\[ECUC\\_FlsTst\\_00160\]](#page-53-1), Figure 7/8/9/10

• [\[ECUC\\_FlsTst\\_00086\]](#page-57-0): configuration FlsTstConfigurationOfOptApiServices

• [\[SWS\\_FlsTst\\_00066\]](#page-38-2): VARIABLE\_ CYCLIC\_OR\_ON\_PRECONDITION in

• Removed chapter(s) on change

• Added Subchapter 3.x due to SWS

• Chapter 10: scope of configuration parameters are changed to "local"

• [\[SWS\\_FlsTst\\_00007\]](#page-18-0): production errors

• [SWS\_FlsTst\_00026]: minor text change

• [\[SWS\\_FlsTst\\_00052\]](#page-21-0): parameter range

• [\[SWS\\_FlsTst\\_00053\]](#page-21-1): minor text

• New chapters Production Errors and Extended Production Errors created

• Figure1: IRQ files removed

• [SWS\_FlsTst\_00003]: Rename MemMap.h to FlsTst\_MemMap.h

• Rework according to the new SWS\_BSWGeneral document

added

table removed

• Editorial changes

documentation

General Rollout

removed

modified

correction

5

3 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• FlsTst\_BlockIdFgndType: type change

• Limit range of the following parameters

to max. value "0xFFFFFFFF"

• FlsTstBlockNumberBgnd:

• FlsTstBlockNumberFgnd:

• FlsTstNumberOfTestedCells:

• FlsTstTestIntervalIdEndValue:

• FlsTstNumberOfTestedCellsAtomic:

• [ECUC\_FlsTst\_00119]: configuration for

• [\[ECUC\\_FlsTst\\_00158\]](#page-53-2): multiplicity

• FlsTstDemEventParameterRefs table

• FlsTstBlockIndex:

• FlsTstBlockSize:

• FlsTst015 removed

each block

included

Administration • Initial release

4 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

changed to "1".

4

to uint8-32

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-2) 16

[8 API specification](#page-20-0) 21

6 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[8.1 Imported types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2 Type definitions](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.1 FlsTst\\_ConfigType](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.2 FlsTst\\_StateType](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.3 FlsTst\\_TestResultFgndType](#page-21-3) . . . . . . . . . . . . . . . . . . . 22 [8.2.4 FlsTst\\_TestResultBgndType](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [8.2.5 FlsTst\\_BlockIdFgndType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . 23 [8.2.6 FlsTst\\_ErrorDetailsType](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.7 FlsTst\\_TestSignatureFgndType](#page-23-1) . . . . . . . . . . . . . . . . . . 24 [8.2.8 FlsTst\\_TestSignatureBgndType](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [8.2.9 FlsTst\\_TestResultType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.1 FlsTst\\_Init](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.2 FlsTst\\_DeInit](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[7.1 General behavior](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 State Diagram](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Error Classification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Development Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.2 Runtime Errors](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.3 Production Errors](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Extended Production Errors](#page-18-5) . . . . . . . . . . . . . . . . . . . . 19 [7.3 Initialization Sequence](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Version Check](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Debugging Support](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.3.3 FlsTst\\_StartFgnd](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 FlsTst\\_Abort](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.5 FlsTst\\_Suspend](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.6 FlsTst\\_Resume](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.7 FlsTst\\_GetCurrentState](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.8 FlsTst\\_GetTestResultBgnd](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [8.3.9 FlsTst\\_GetTestResultFgnd](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [8.3.10 FlsTst\\_GetVersionInfo](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.11 FlsTst\\_GetTestSignatureBgnd](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [8.3.12 FlsTst\\_GetTestSignatureFgnd](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [8.3.13 FlsTst\\_GetErrorDetails](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.14 FlsTst\\_TestEcc](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4 Callback notifications](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5 Scheduled functions](#page-38-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.5.1 FlsTst\\_MainFunction](#page-38-4) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.6 Expected interfaces](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.1 Mandatory Interfaces](#page-39-3) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.2 Optional Interfaces](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.3 Configurable interfaces](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.3.1 FlsTst\\_TestCompleted Notification](#page-41-0) . . . . . . . . . . . 42

[9 Sequence diagrams](#page-42-0) 43

[10 Configuration specification](#page-47-0) 48

[A Not applicable requirements](#page-64-1) 65

[B Change history of AUTOSAR traceable items](#page-65-0) 66

7 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[10.1 Specification template for configuration parameters](#page-47-1) . . . . . . . . . . . . 48 [10.2 Containers and configuration parameters](#page-47-2) . . . . . . . . . . . . . . . . . . 48 [10.2.1 Variants](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.2 FlsTst](#page-47-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.3 FlsTstConfigSet](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.4 FlsTstGeneral](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.5 FlsTstConfigurationOfOptApiServices](#page-54-0) . . . . . . . . . . . . . . 55 [10.2.6 FlsTstDemEventParameterRefs](#page-58-0) . . . . . . . . . . . . . . . . . 59 [10.2.7 FlsTstBlockBgnd](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.8 FlsTstBlockFgnd](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.3 Published Information](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[9.1 Initialization](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.2 De-initialization](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.3 Background Test](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.3.1 Test Result Calculation within Flash test driver](#page-43-1) . . . . . . . . . 44 [9.3.2 Test signature provided to caller](#page-44-0) . . . . . . . . . . . . . . . . . 45 [9.4 Suspend and Resume Background Testing](#page-45-0) . . . . . . . . . . . . . . . . . 46 [9.5 Foreground Task interrupts Background Task](#page-46-0) . . . . . . . . . . . . . . . 47

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-65-1)

8 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[lease R24-11](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [B.1.1 Added Specification Items in R24-11](#page-65-2) . . . . . . . . . . . . . . . 66 [B.1.2 Changed Specification Items in R24-11](#page-65-3) . . . . . . . . . . . . . 66 [B.1.3 Deleted Specification Items in R24-11](#page-65-4) . . . . . . . . . . . . . . 66

<span id="page-8-0"></span>**1 Introduction and functional overview**

Basic Software module Flash Test driver.

test algorithms is configurable.

fication the SW module is called Flash Test driver.

not provide the required diagnostic coverage on its own.

This specification specifies the functionality, API and the configuration of the AUTOSAR

This Flash test module provides algorithm to test invariable memory. Invariable memory can be data/program flash, program SRAM, locked cache and is either embedded in the microcontroller or memory mapped connected to the microcontroller. For simpli-

The test service can be executed at any time after MCU initialization and it is up to the user of the Flash Test Driver to choose the suitable test algorithm and the right execution place to fulfill the safety requirements of the system. The test service itself is dependant on the storage concept of the system. Therefore, the availability of different

The Flash Test driver is intended to be integrated in the overall safety concept and will

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

glossary. These appear in a local glossary below.

**Acronym: Description:** BSW BasicSoftWare PC PreCompile PB PostBuild

**Abbreviation: Description:**

**Term: Description:**

Memory block Defined memory area

ument.

DEM Diagnostic Event Manager. DET Default Error Tracer. MCU Micro Controller Unit. PLL Phase Locked Loop. ISR Interrupt Service Routine.

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

**Table 2.1: acronyms used in the scope of this Document**

**Table 2.2: abbreviations used in the scope of this Document**

The following table lists important Term and Definition, which are used within this doc-

Background test Background test is called periodically by a scheduler, and is interruptible. The test is split

Test Interval Id Identifier of a test interval, which shall be incremented by each start of a new test interval **Table 2.3: Terms and definitions used in the scope of this Document**

10 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

Invariable memory Invariable memory can be program flash, program SRAM, locked cache and ROM

up over many scheduled tasks.

Flash cell Smallest entity to be addressed, in this case bytes shall be used

Signature Unique calculation result of the content of a specific memory block

Test interval Interval of a complete Flash test in background mode Test time Time for partial test defined within one scheduled task.

Partial test Test to be executed in one scheduler interval

Test block Defined memory area to be tested in foreground and background mode.

Foreground test Foreground test is called via users call.

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[1,](#page-10-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-10-3"></span>[1] General Specification of Basic Software Modules

<span id="page-10-4"></span>[2] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-10-5"></span>[3] General Requirements on SPAL

AUTOSAR\_CP\_RS\_FlashTest

General], which is also valid for Flash Test.

<span id="page-10-6"></span>[4] Requirements on Flash Test

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for Flash Test.

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

During Flash Test operation, the Flash area under test shall not be modified.

12 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-12-0"></span>**5 Dependencies to other modules**

Note: Refer to SWS\_BSWGeneral document [\[1\]](#page-10-3).

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Code file structure**

The Flash Test module depends on the following modules:

• BSW scheduler is required to trigger main function in background mode

<span id="page-13-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[2\]](#page-10-4), [\[3\]](#page-10-5), and [\[4\]](#page-10-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_FlsTst\\_00017\]](#page-25-1)

[\[SWS\\_FlsTst\\_00016\]](#page-20-4)

[\[SWS\\_FlsTst\\_00033\]](#page-27-0)

[\[SWS\\_FlsTst\\_00027\]](#page-26-2)

[\[SWS\\_FlsTst\\_00112\]](#page-33-1)

[\[SWS\\_FlsTst\\_00063\]](#page-37-2)

[\[SWS\\_FlsTst\\_00048\]](#page-21-4)

[\[SWS\\_FlsTst\\_00018\]](#page-20-5)

[\[SWS\\_FlsTst\\_00044\]](#page-34-2)

[\[SWS\\_FlsTst\\_00007\]](#page-18-0)

[\[SWS\\_FlsTst\\_00044\]](#page-34-2)

[\[SWS\\_FlsTst\\_00018\]](#page-20-5)

[\[SWS\\_FlsTst\\_00139\]](#page-15-4)

[\[SWS\\_FlsTst\\_00066\]](#page-38-2) [\[SWS\\_FlsTst\\_00071\]](#page-39-0)

[\[SWS\\_FlsTst\\_00066\]](#page-38-2) [\[SWS\\_FlsTst\\_00071\]](#page-39-0)

[\[SWS\\_FlsTst\\_00042\]](#page-32-1) [\[SWS\\_FlsTst\\_00060\]](#page-36-2)

[\[SWS\\_FlsTst\\_00025\]](#page-25-2) [\[SWS\\_FlsTst\\_00033\]](#page-27-0) [\[SWS\\_FlsTst\\_00056\]](#page-35-2) [\[SWS\\_FlsTst\\_00059\]](#page-36-3) [\[SWS\\_FlsTst\\_00062\]](#page-36-4) [\[SWS\\_FlsTst\\_00065\]](#page-37-3) [\[SWS\\_FlsTst\\_00089\]](#page-30-1) [\[SWS\\_FlsTst\\_00091\]](#page-31-1) [\[SWS\\_FlsTst\\_00093\]](#page-32-2) [\[SWS\\_FlsTst\\_00114\]](#page-33-2)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall use only AUTOSAR data types instead of native C data

Modules shall check passed API

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_FlsTst\\_00007\]](#page-18-0)

standard return type shall be defined

<span id="page-13-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FlsTst\\_00007\]](#page-18-0)

<span id="page-13-5"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_FlsTst\\_00011\]](#page-19-0)

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

Modules shall apply a naming rule for enabling/disabling the existence of

split into individual smaller pieces

5

14 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

function to read out the version information of a dedicated module

configuration and conditions for

parameters for validity

a module specific types

detecting an error

<span id="page-13-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

types

<span id="page-13-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-13-14"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-13-17"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-13-9"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-13-7"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-13-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-13-3"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

the API

<span id="page-13-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-13-16"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-13-18"></span>**[SRS\_FlsTst\_14208]** Background Flash test shall be interruptible

<span id="page-13-1"></span>**[SRS\_FlsTst\_14209]** The memory to be tested shall be

implementation

<span id="page-13-11"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-13-6"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-13-13"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

[\[SWS\\_FlsTst\\_00040\]](#page-31-2) [\[SWS\\_FlsTst\\_00041\]](#page-31-3)

[\[SWS\\_FlsTst\\_00077\]](#page-41-1) [\[SWS\\_FlsTst\\_00078\]](#page-41-2)

[\[SWS\\_FlsTst\\_00054\]](#page-34-3) [\[SWS\\_FlsTst\\_00055\]](#page-35-3) [\[SWS\\_FlsTst\\_00056\]](#page-35-2) [\[SWS\\_FlsTst\\_00057\]](#page-35-4) [\[SWS\\_FlsTst\\_00058\]](#page-35-5) [\[SWS\\_FlsTst\\_00059\]](#page-36-3) [\[SWS\\_FlsTst\\_00115\]](#page-35-0) [\[SWS\\_FlsTst\\_00116\]](#page-36-0)

[\[SWS\\_FlsTst\\_00042\]](#page-32-1) [\[SWS\\_FlsTst\\_00043\]](#page-32-3) [\[SWS\\_FlsTst\\_00093\]](#page-32-2) [\[SWS\\_FlsTst\\_00112\]](#page-33-1) [\[SWS\\_FlsTst\\_00113\]](#page-33-3) [\[SWS\\_FlsTst\\_00114\]](#page-33-2)

[\[SWS\\_FlsTst\\_00034\]](#page-29-1) [\[SWS\\_FlsTst\\_00036\]](#page-29-2) [\[SWS\\_FlsTst\\_00037\]](#page-29-3) [\[SWS\\_FlsTst\\_00088\]](#page-29-4)

[\[SWS\\_FlsTst\\_00035\]](#page-30-2) [\[SWS\\_FlsTst\\_00038\]](#page-30-3) [\[SWS\\_FlsTst\\_00039\]](#page-30-4) [\[SWS\\_FlsTst\\_00089\]](#page-30-1)

[\[SWS\\_FlsTst\\_00030\]](#page-28-1) [\[SWS\\_FlsTst\\_00031\]](#page-28-2)

[\[SWS\\_FlsTst\\_00033\]](#page-27-0) [\[SWS\\_FlsTst\\_00050\]](#page-27-1) [\[SWS\\_FlsTst\\_00051\]](#page-27-2) [\[SWS\\_FlsTst\\_00137\]](#page-15-5) [\[SWS\\_FlsTst\\_00143\]](#page-17-0) [\[SWS\\_FlsTst\\_00149\]](#page-26-3)

[\[SWS\\_FlsTst\\_00060\]](#page-36-2) [\[SWS\\_FlsTst\\_00061\]](#page-36-5)

[\[SWS\\_FlsTst\\_00153\]](#page-22-2) [\[SWS\\_FlsTst\\_00154\]](#page-22-3)

[\[SWS\\_FlsTst\\_00040\]](#page-31-2) [\[SWS\\_FlsTst\\_00042\]](#page-32-1) [\[SWS\\_FlsTst\\_00054\]](#page-34-3) [\[SWS\\_FlsTst\\_00057\]](#page-35-4) [\[SWS\\_FlsTst\\_00060\]](#page-36-2) [\[SWS\\_FlsTst\\_00072\]](#page-39-4) [\[SWS\\_FlsTst\\_00073\]](#page-40-2) [\[SWS\\_FlsTst\\_00077\]](#page-41-1)

[\[SWS\\_FlsTst\\_00017\]](#page-25-1) [\[SWS\\_FlsTst\\_00020\]](#page-25-3)

[\[SWS\\_FlsTst\\_00027\]](#page-26-2) [\[SWS\\_FlsTst\\_00028\]](#page-26-4)

[\[SWS\\_FlsTst\\_00025\]](#page-25-2) [\[SWS\\_FlsTst\\_00033\]](#page-27-0)

[\[SWS\\_FlsTst\\_00091\]](#page-31-1)

[\[SWS\\_FlsTst\\_00032\]](#page-28-3)

[\[SWS\\_FlsTst\\_00062\]](#page-36-4)

[\[SWS\\_FlsTst\\_00065\]](#page-37-3)

[\[SWS\\_FlsTst\\_00155\]](#page-23-3)

[\[SWS\\_FlsTst\\_00112\]](#page-33-1)

[\[SWS\\_FlsTst\\_00022\]](#page-25-4)

[\[SWS\\_FlsTst\\_00039\]](#page-30-4)

4

<span id="page-14-14"></span>**[SRS\_FlsTst\_14224]** ECC Circuitry shall be tested [\[SWS\\_FlsTst\\_00063\]](#page-37-2) [\[SWS\\_FlsTst\\_00064\]](#page-37-4)

**Requirement Description Satisfied by**

be provided by a notification

finalized test shall be provided

<span id="page-14-10"></span>**[SRS\_FlsTst\_14211]** Flash test execution status shall be available

<span id="page-14-15"></span>**[SRS\_FlsTst\_14212]** Flash test execution completion shall

<span id="page-14-12"></span>**[SRS\_FlsTst\_14213]** Calculation signature/checksum of a

<span id="page-14-11"></span>**[SRS\_FlsTst\_14214]** Service for Flash test execution result shall be provided.

<span id="page-14-7"></span>**[SRS\_FlsTst\_14215]** Suspend Flash test execution shall be possible

<span id="page-14-8"></span>**[SRS\_FlsTst\_14216]** Flash test execution shall be resumed when suspended

<span id="page-14-6"></span>**[SRS\_FlsTst\_14217]** Flash test execution shall be stopped when wanted

<span id="page-14-0"></span>**[SRS\_FlsTst\_14219]** Foreground Flash test shall be available

<span id="page-14-13"></span>**[SRS\_FlsTst\_14223]** Flash Test Error details shall be reported

<span id="page-14-9"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-14-1"></span>**[SRS\_FlsTst\_14225]** Each Flash test Interval shall have an Identifier

<span id="page-14-2"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-14-3"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-14-5"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

error detection

<span id="page-14-4"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

AUTOSAR Basic Software shall implement notification mechanisms of

drivers and handlers

interface for initialization

the configured resources

interface for de-initialization

specific behavior after a development

**Table 6.1: Requirements Tracing**

15 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

mechanism

<span id="page-15-2"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_FlsTst\\_14219](#page-14-0)

ground and foreground mode separately.c

*Upstream requirements:* [SRS\\_FlsTst\\_14209](#page-13-1)

tion (see [\[SWS\\_FlsTst\\_00066\]](#page-38-2)).c

dThe Flash test module provides test execution services in background and foreground

<span id="page-15-0"></span>**[SWS\_FlsTst\_00138]** dThe memory blocks to be tested shall be configurable for back-

dIn background mode the test blocks shall be tested in the same order they are configured in configuration structure. When all blocks are tested, one test interval is completed. In background testing the partial tests shall be triggered via FlsTst\_MainFunc-

**Figure 7.1: Background Test: Test Interval**

<span id="page-15-1"></span>**[SWS\_FlsTst\_00140]** dThe length of a partial test is defined by the number of tested cells, which shall be tested in one scheduled task. (see [\[ECUC\\_FlsTst\\_00161\]](#page-51-1)). The

Note: The partial test can be interrupted by a higher priority task at any time, because the Flash test does not require atomic sequences. It is the responsibility of the user to ensure that the interruptible partial test is finished before the scheduler interval is

16 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

required time for a partial test without interruption is defined as "Test time".c

<span id="page-15-3"></span>**7.1 General behavior**

<span id="page-15-5"></span>**[SWS\_FlsTst\_00137]**

<span id="page-15-4"></span>**[SWS\_FlsTst\_00139]**

started(See Figure [7.2\)](#page-16-2).

mode.c

<span id="page-16-0"></span>**[SWS\_FlsTst\_00142]** dA background test shall be aborted or suspended via the API services FlsTst\_Abort() or FlsTst\_Suspended(). The maximum latency time until the API call request is processed, shall be configurable (see [\[ECUC\\_FlsTst\\_00120\]](#page-52-0)).c

**[SWS\_FlsTst\_00156]** dEach Flash test Interval shall have an Identifier, which shall be

<span id="page-16-2"></span>**Figure 7.2: Background Test: Test Process**

The Flash test driver states in background mode are described in Figure [7.3.](#page-17-2) The

17 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

described states are driver states in background operation mode.

incremented by each start of a new test interval in background mode.c

<span id="page-16-1"></span>**7.1.1 State Diagram**

<span id="page-17-2"></span>**Figure 7.3: State Diagram - Background mode**

dForeground tests are defined as synchronous tests which shall not be interrupted. The execution of Foreground tests is configurable (see [\[ECUC\\_FlsTst\\_00086\]](#page-57-0)) and can be

Section "Error Handling" of the document [\[1\]](#page-10-3) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

18 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-17-0"></span>**[SWS\_FlsTst\_00143]**

*Upstream requirements:* [SRS\\_FlsTst\\_14219](#page-14-0)

called after module initialization at any time.c

<span id="page-17-1"></span>**7.2 Error Classification**

the respective subsections below.

BSW modules.

<span id="page-18-2"></span>**7.2.1 Development Errors**

For Variant PB: Configuration pointer is a NULL pointer. For Variant PC: Configuration pointer is

NOT a NULL pointer.

<span id="page-18-3"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-18-4"></span>**7.2.3 Production Errors**

<span id="page-18-1"></span>**[SWS\_FlsTst\_00168]** d

Detection Criteria:

There are no production errors.

<span id="page-18-5"></span>**7.2.4 Extended Production Errors**

Secondary Parameters: N/A

Error Name: FLSTST\_E\_FLSTST\_FAILURE Short Description: Failure detection in background mode

d

c

<span id="page-18-0"></span>**[SWS\_FlsTst\_00007] Definiton of development errors in module FlsTst** *Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-2) [SRS\\_BSW\\_00409,](#page-13-3) [SRS\\_BSW\\_00385](#page-13-4)

*Type of error Related error code Error value* Failure within Flash Test execution state FLSTST\_E\_STATE\_FAILURE 0x01 API parameter out of specified range FLSTST\_E\_PARAM\_INVALID 0x02 API service used without module initialization FLSTST\_E\_UNINIT 0x03 Flash Test module is already initialized FLSTST\_E\_ALREADY\_INITIALIZED 0x04

Pointer is a NULL pointer FLSTST\_E\_PARAM\_POINTER 0x06

Long Description: This Extended Production Error shall be issued in case a failure is detected in background mode within a test interval.

5

19 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

FLSTST\_E\_INIT\_FAILED 0x05

Fail At least one block within a test interval

Pass All blocks within a test interval in

in background mode is NOT OK (see

background mode are tested with the result OK.(see SWS\_FlsTst\_00161)

SWS\_FlsTst\_00167)

4

dThe function FlsTst\_Init shall be called first before calling any other Flash Test functions except the function FlsTst\_GetCurrentState. If this sequence is not respected, the error code FLSTST\_E\_UNINIT shall be reported to the Default Error Tracer (if de-

20 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

Time Required: N/A Monitor Frequency continuous

<span id="page-19-1"></span>**7.3 Initialization Sequence**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-5)

velopment error detection is enabled).c

Note: Refer to SWS\_BSWGeneral document [\[1\]](#page-10-3).

<span id="page-19-0"></span>**[SWS\_FlsTst\_00011]**

<span id="page-19-2"></span>**7.4 Version Check**

No requirement defined.

<span id="page-19-3"></span>**7.5 Debugging Support**

c

<span id="page-20-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00304](#page-13-6)

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

This chapter lists data type definitions for the included variables and constants.

<span id="page-20-4"></span>**[SWS\_FlsTst\_00016] Definition of imported datatypes of module FlsTst**

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-20-5"></span>**[SWS\_FlsTst\_00018] Definition of datatype FlsTst\_ConfigType**

*Comment* implementation specific

*Description* This type of external data structure shall contain the initialization data for the Flash Test.

21 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-13-7) [SRS\\_BSW\\_00438](#page-13-8)

<span id="page-20-6"></span>implementation specific *Type* –

<span id="page-20-1"></span>**8.1 Imported types**

<span id="page-20-2"></span>**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 FlsTst\_ConfigType**

*Name* FlsTst\_ConfigType

*Kind* Structure

*Available via* FlsTst.h

d

c

d

c

*Elements*

<span id="page-21-2"></span>**8.2.2 FlsTst\_StateType**

d

c

*Range*

c

*Range*

*Upstream requirements:* [SRS\\_BSW\\_00377](#page-13-9)

*Name* FlsTst\_StateType *Kind* Enumeration

*Available via* FlsTst.h

<span id="page-21-3"></span>**8.2.3 FlsTst\_TestResultFgndType**

*Name* FlsTst\_TestResultFgndType

*Kind* Enumeration

*Available via* FlsTst.h

<span id="page-21-4"></span>**[SWS\_FlsTst\_00048] Definition of datatype FlsTst\_StateType**

*Description* This is a state value returned by the API service FlsTst\_GetCurrentState().

FLSTST\_UNINIT shall be the default value after a reset.c

*Description* Return type of API service FlsTst\_GetResultFgnd().

<span id="page-21-7"></span><span id="page-21-6"></span><span id="page-21-5"></span>FLSTST\_UNINIT 0x00 The Flash Test is not initialized or not usable. FLSTST\_INIT 0x01 The Flash Test is initialized and ready to be

<span id="page-21-10"></span>FLSTST\_SUSPENDED 0x04 The Flash Test is waiting to be resumed or is

<span id="page-21-8"></span>FLSTST\_RUNNING 0x02 The Flash Test is currently running.

<span id="page-21-9"></span>FLSTST\_ABORTED 0x03 The Flash Test is aborted.

**[SWS\_FlsTst\_00049]** dFor the type FlsTst\_StateType, the enumeration value

<span id="page-21-0"></span>**[SWS\_FlsTst\_00052] Definition of datatype FlsTst\_TestResultFgndType** d

<span id="page-21-11"></span>FLSTST\_NOT\_TESTED 0x00 There is no result available.

<span id="page-21-1"></span>**[SWS\_FlsTst\_00053]** dFor the type FlsTst\_TestResultFgndType, the enumeration

22 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

value FLSTST\_NOT\_TESTED shall be the default value after a reset.c

FLSTST\_OK 0x01 The last Flash Test has been tested with OK

FLSTST\_NOT\_OK 0x02 The last Flash Test has been tested with

result.

NOT\_OK result.

started.

waiting to start foreground mode test

<span id="page-22-0"></span>**8.2.4 FlsTst\_TestResultBgndType**

*Upstream requirements:* [SRS\\_FlsTst\\_14225](#page-14-1)

*Name* FlsTst\_TestResultBgndType

result

*Upstream requirements:* [SRS\\_FlsTst\\_14225](#page-14-1)

<span id="page-22-1"></span>**8.2.5 FlsTst\_BlockIdFgndType**

*Name* FlsTst\_BlockIdFgndType

*Range* 0..<FlsTstBlock Number

Fgnd > -1

*Kind* Type

*Available via* FlsTst.h

*Derived from*

c

*Kind* Structure

*Available via* FlsTst.h

<span id="page-22-3"></span>**[SWS\_FlsTst\_00154]**

d

c

*Elements*

<span id="page-22-2"></span>**[SWS\_FlsTst\_00153] Definition of datatype FlsTst\_TestResultBgndType**

0..<FlsTstTestIntervalIdEndValue>

*Comment* – *Description* Return type of API service FlsTst\_GetTestResultBgnd().

NOT\_TESTED shall be the default value after a reset.c

*Type* uint8, uint16, uint32

*Type* [FlsTst\\_TestResultType](#page-24-2)

*Comment* current value of FlsTstTestIntervalId, which is incremented by each

<span id="page-22-4"></span>– The range is dependent on the

number of Foreground Flash blocks defined in the configuration structure. The type shall be chosen depending on the MCU platform for best performance.

<span id="page-22-5"></span>new start of an test interval.

dFor the type FlsTst\_TestResultBgndType, the enumeration value FLSTST\_RESULT\_

**[SWS\_FlsTst\_00100] Definition of datatype FlsTst\_BlockIdFgndType** d

*Description* This type specifies the identification (ID) for a Flash block to be tested in foreground mode, which

23 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Basetype Variation*

is configured in the configuration structure.

uint16 – uint32 –

uint8 –

<span id="page-23-0"></span>**8.2.6 FlsTst\_ErrorDetailsType**

*Name* FlsTst\_ErrorDetailsType

module.

<span id="page-23-1"></span>**8.2.7 FlsTst\_TestSignatureFgndType**

*Name* FlsTst\_TestSignatureFgndType

<span id="page-23-2"></span>**8.2.8 FlsTst\_TestSignatureBgndType**

*Upstream requirements:* [SRS\\_FlsTst\\_14225](#page-14-1)

*Name* FlsTst\_TestSignatureBgndType

*Elements* 0..<FlsTstTestIntervalIdEndValue>

*Kind* Structure

<span id="page-23-5"></span>implementation specific *Type* –

*Description* Type for test signature in foreground mode

<span id="page-23-6"></span>implementation specific *Type* –

*Kind* Structure

*Available via* FlsTst.h

*Kind* Structure

*Available via* FlsTst.h

*Elements*

*Elements*

c

d

c

**[SWS\_FlsTst\_00108] Definition of datatype FlsTst\_ErrorDetailsType** d

*Comment* implementation specific

*Description* This type shall specify implementation specific error information monitored in the Flash test

**[SWS\_FlsTst\_00109] Definition of datatype FlsTst\_TestSignatureFgndType** d

*Comment* Implementation specific type

<span id="page-23-3"></span>**[SWS\_FlsTst\_00155] Definition of datatype FlsTst\_TestSignatureBgndType**

<span id="page-23-4"></span>5

24 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Type* uint8, uint16, uint32

4

Implementation specific

FLSTST\_RESULT\_NOT\_

FLSTST\_RESULT\_NOT\_

This is a list of functions provided for upper layer modules.

25 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Description* Type for test signature in background mode.

*Available via* FlsTst.h

<span id="page-24-0"></span>**8.2.9 FlsTst\_TestResultType**

*Name* FlsTst\_TestResultType

TESTED

OK

<span id="page-24-1"></span>**8.3 Function definitions**

*Kind* Enumeration

*Description* – *Available via* FlsTst.h

c

*Range*

c

*Type* uint8, uint16, uint32

**[SWS\_FlsTst\_00164] Definition of datatype FlsTst\_TestResultType** d

*Comment* current value of FlsTstTestIntervalId, which is incremented by each

*Comment* It represents the signature value of the last completed test interval.

Value might be generated from several block signatures.

<span id="page-24-2"></span>0x00 There is no test result available.

with OK result

0x02 The last Flash Test interval has been tested with NOT-OK result.

FLSTST\_RESULT\_OK 0x01 The last Flash Test interval has been tested

new start of an test interval.

<span id="page-25-0"></span>**8.3.1 FlsTst\_Init**

*Service Name* FlsTst\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

<span id="page-25-3"></span>**[SWS\_FlsTst\_00020]**

<span id="page-25-4"></span>**[SWS\_FlsTst\_00022]**

<span id="page-25-2"></span>**[SWS\_FlsTst\_00025]**

*Syntax* void FlsTst\_Init (

)

*Description* Service for Flash Test initialization.

*Upstream requirements:* [SRS\\_SPAL\\_12057](#page-14-2)

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-14-3)

d

c

<span id="page-25-1"></span>**[SWS\_FlsTst\_00017] Definition of API function FlsTst\_Init**

[const FlsTst\\_ConfigType\\*](#page-20-6) ConfigPtr

dThe function FlsTst\_Init shall initialize all Flash Test relevant registers and global vari-

dThe function FlsTst\_Init shall only initialize the configured resources and shall not

dIf development error detection is enabled, calling the routine FlsTst\_Init while the Flash Test driver is already initialized shall cause development error FLSTST\_E\_AL-

Note: The FlsTst\_Init function shall be called only once after a reset, unless an FlsTst\_

26 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-13-10) [SRS\\_SPAL\\_12057](#page-14-2)

*Parameters (in)* ConfigPtr Pointer to configuration set

ables and change the execution state to FLSTST\_INIT.c

touch resources that are not configured in the configuration file.c

READY\_INITIALIZED. The function shall be left without any action.c

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_SPAL\\_12448](#page-14-4)

DeInit call is made before calling FlsTst\_Init again.

<span id="page-26-0"></span>**8.3.2 FlsTst\_DeInit**

*Service Name* FlsTst\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

<span id="page-26-4"></span>**[SWS\_FlsTst\_00028]**

state to FLSTST\_UNINIT.c

<span id="page-26-1"></span>**8.3.3 FlsTst\_StartFgnd**

*Service ID [hex]* 0x02

*Syntax* void FlsTst\_DeInit (

void )

*Description* Service for Flash Test De-Initialization.

global variables that were initialized by FlsTst\_Init.c

*Upstream requirements:* [SRS\\_SPAL\\_12163](#page-14-5)

*Upstream requirements:* [SRS\\_FlsTst\\_14219](#page-14-0)

)

*Syntax* Std\_ReturnType FlsTst\_StartFgnd (

*Service Name* FlsTst\_StartFgnd

d

c

d

<span id="page-26-2"></span>**[SWS\_FlsTst\_00027] Definition of API function FlsTst\_DeInit**

dThe function FlsTst\_DeInit shall de-initialize all Flash Test relevant registers and

**[SWS\_FlsTst\_00029]** dThe function FlsTst\_DeInit shall set the Flash Test module

<span id="page-26-3"></span>**[SWS\_FlsTst\_00149] Definition of API function FlsTst\_StartFgnd**

[FlsTst\\_BlockIdFgndType](#page-22-4) FgndBlockId

5

27 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-13-12) [SRS\\_SPAL\\_12163](#page-14-5)

4

*Parameters (in)* FgndBlockId Number of the foreground test to be executed. This is dependent

dThe function FlsTst\_StartFgnd is only applicable for Foreground mode Flash Test

dThe function FlsTst\_StartFgnd shall be pre compile time configurable On/Off by the

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-13-13) [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_SPAL\\_12448,](#page-14-4) [SRS\\_-](#page-14-0)

dIf development error detection is enabled and the parameter FgndBlockId is out of range, the DET error value FLSTST\_E\_PARAM\_INVALID shall be raised and the func-

28 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Return value* Std\_ReturnType E\_OK: Foreground test processed

*Description* Service for executing foreground Flash Test.

*Upstream requirements:* [SRS\\_FlsTst\\_14219](#page-14-0)

*Upstream requirements:* [SRS\\_FlsTst\\_14219](#page-14-0)

configuration parameter: FlsTst\_StartFgndApi.c

[FlsTst\\_14219](#page-14-0)

tion shall return without any action with return value E\_NOT\_OK.c

on configuration.

E\_NOT\_OK: Foreground test not accepted

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

<span id="page-27-1"></span>**[SWS\_FlsTst\_00050]**

<span id="page-27-2"></span>**[SWS\_FlsTst\_00051]**

<span id="page-27-0"></span>**[SWS\_FlsTst\_00033]**

operation.c

c

<span id="page-28-0"></span>**8.3.4 FlsTst\_Abort**

d

c

*Upstream requirements:* [SRS\\_FlsTst\\_14217](#page-14-6)

*Syntax* void FlsTst\_Abort (

void )

*Description* Service for aborting the Flash Test.

*Upstream requirements:* [SRS\\_FlsTst\\_14217](#page-14-6)

*Upstream requirements:* [SRS\\_FlsTst\\_14217](#page-14-6)

shall finish the current atomic sequence it is running.c

*Service Name* FlsTst\_Abort

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

<span id="page-28-2"></span>**[SWS\_FlsTst\_00031]**

<span id="page-28-3"></span>**[SWS\_FlsTst\_00032]**

<span id="page-28-1"></span>**[SWS\_FlsTst\_00030] Definition of API function FlsTst\_Abort**

dThis function shall abort Flash test background operation and set the state to FLSTST\_ABORTED. When the FlsTst\_Abort function is called, FlsTst\_MainFunction

dAfter an FlsTst\_Abort call, FlsTst\_MainFunction shall not begin testing again when called by the scheduler until after a complete re-initialization of the Flash test module.c

<span id="page-29-0"></span>**8.3.5 FlsTst\_Suspend**

d

c

eration.c

*Upstream requirements:* [SRS\\_FlsTst\\_14215](#page-14-7)

*Syntax* void FlsTst\_Suspend (

*Upstream requirements:* [SRS\\_FlsTst\\_14215](#page-14-7)

*Upstream requirements:* [SRS\\_FlsTst\\_14215](#page-14-7)

*Upstream requirements:* [SRS\\_FlsTst\\_14215](#page-14-7)

configuration parameter: FlsTst\_SuspendResumeApi.c

void )

*Service Name* FlsTst\_Suspend

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

<span id="page-29-2"></span>**[SWS\_FlsTst\_00036]**

<span id="page-29-3"></span>**[SWS\_FlsTst\_00037]**

<span id="page-29-4"></span>**[SWS\_FlsTst\_00088]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-29-1"></span>**[SWS\_FlsTst\_00034] Definition of API function FlsTst\_Suspend**

*Description* Service for suspending current operation of the Flash Test, until FlsTst\_Resume is called.

dThe function FlsTst\_Suspend is only applicable for Background mode Flash Test op-

dThe function FlsTst\_Suspend shall set the Flash Test execution state to FLSTST\_ SUSPENDED in case the execution state was FLSTST\_RUNNING or FLSTST\_INIT.c

dThe function FlsTst\_Suspend shall be pre compile time configurable On/Off by the

<span id="page-30-0"></span>**8.3.6 FlsTst\_Resume**

d

c

*Upstream requirements:* [SRS\\_FlsTst\\_14216](#page-14-8)

*Syntax* void FlsTst\_Resume (

*Upstream requirements:* [SRS\\_FlsTst\\_14216](#page-14-8)

void )

*Service Name* FlsTst\_Resume

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

<span id="page-30-3"></span>**[SWS\_FlsTst\_00038]**

<span id="page-30-4"></span>**[SWS\_FlsTst\_00039]**

mode Flash Test operation.c

<span id="page-30-1"></span>**[SWS\_FlsTst\_00089]**

PENDED.c

function.c

<span id="page-30-2"></span>**[SWS\_FlsTst\_00035] Definition of API function FlsTst\_Resume**

*Description* Service for continuing the Flash Test at the point it was suspended.

*Upstream requirements:* [SRS\\_SPAL\\_12448,](#page-14-4) [SRS\\_FlsTst\\_14216](#page-14-8)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14216](#page-14-8)

configuration parameter: FlsTst\_SuspendResumeApi.c

dThe function FlsTst\_Resume shall change the execution state to FLSTST\_RUN-NING when commanded to continue and the current execution state is FLSTST\_SUS-

dIf development error detection is enabled and the execution state of the Flash Test module is not FLSTST\_SUSPENDED, the Flash Test module shall report the error value FLSTST\_E\_STATE\_FAILURE to the DET, and then immediately return from the

**[SWS\_FlsTst\_00162]** dThe function FlsTst\_Resume is only applicable for Background

dThe function FlsTst\_Resume shall be pre compile time configurable On/Off by the

<span id="page-31-0"></span>**8.3.7 FlsTst\_GetCurrentState**

*Service Name* FlsTst\_GetCurrentState

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

*Upstream requirements:* [SRS\\_FlsTst\\_14211](#page-14-10)

<span id="page-31-3"></span>**[SWS\_FlsTst\_00041]**

<span id="page-31-1"></span>**[SWS\_FlsTst\_00091]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

state.c

<span id="page-31-2"></span>**[SWS\_FlsTst\_00040] Definition of API function FlsTst\_GetCurrentState**

*Return value* [FlsTst\\_StateType](#page-21-5) [FLSTST\\_UNINIT](#page-21-6) The Flash Test is not initialized or not usable.

started.

dThe function FlsTst\_GetCurrentState shall return the current Flash Test execution

dThe function FlsTst\_GetCurrentState shall be pre compile time configurable On/Off

32 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[FLSTST\\_INIT](#page-21-7) The Flash Test is initialized and ready to be

[FLSTST\\_SUSPENDED](#page-21-10) The Flash Test is waiting to be resumed or

[FLSTST\\_RUNNING](#page-21-8) The Flash Test is currently running. [FLSTST\\_ABORTED](#page-21-9) The Flash Test is aborted.

is waiting to start forground mode test

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-14-9) [SRS\\_FlsTst\\_14211](#page-14-10)

*Syntax* [FlsTst\\_StateType](#page-21-5) FlsTst\_GetCurrentState (

*Description* Service returns the current Flash Test exection state.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14211](#page-14-10)

by the configuration parameter: FlsTst\_GetCurrentStateApi.c

void )

<span id="page-32-0"></span>**8.3.8 FlsTst\_GetTestResultBgnd**

*Service Name* FlsTst\_GetTestResultBgnd

*Service ID [hex]* 0x07

*Available via* FlsTst.h

<span id="page-32-3"></span>**[SWS\_FlsTst\_00043]**

<span id="page-32-2"></span>**[SWS\_FlsTst\_00093]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Return value* [FlsTst\\_TestResultBgnd](#page-22-5)

[Type](#page-22-5)

*Upstream requirements:* [SRS\\_FlsTst\\_14214](#page-14-11)

Interval Id of the last background test.c

*Description* Service returns the Background Flash Test result.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14214](#page-14-11)

Off by the configuration parameter: FlsTst\_GetTestResultBgndApi.c

void )

d

c

<span id="page-32-1"></span>**[SWS\_FlsTst\_00042] Definition of API function FlsTst\_GetTestResultBgnd**

See type definition

dThe function FlsTst\_GetTestResultBgnd shall return the Flash test result and Test

dThe function FlsTst\_GetTestResultBgnd shall be pre compile time configurable On/

33 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-14) [SRS\\_SPAL\\_00157,](#page-14-9) [SRS\\_FlsTst\\_14214](#page-14-11)

*Syntax* [FlsTst\\_TestResultBgndType](#page-22-5) FlsTst\_GetTestResultBgnd (

<span id="page-33-0"></span>**8.3.9 FlsTst\_GetTestResultFgnd**

*Service Name* FlsTst\_GetTestResultFgnd

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

<span id="page-33-3"></span>**[SWS\_FlsTst\_00113]**

<span id="page-33-2"></span>**[SWS\_FlsTst\_00114]**

foreground test.c

*Return value* [FlsTst\\_TestResultFgnd](#page-21-11)

[Type](#page-21-11)

*Upstream requirements:* [SRS\\_FlsTst\\_14214](#page-14-11)

*Description* Service returns the Foreground Flash Test result.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14214](#page-14-11)

Off by the configuration parameter: FlsTst\_GetTestResultFgndApi.c

void )

d

c

<span id="page-33-1"></span>**[SWS\_FlsTst\_00112] Definition of API function FlsTst\_GetTestResultFgnd**

See type definition

dThe function FlsTst\_GetTestResultFgnd shall return the Flash test result of the last

dThe function FlsTst\_GetTestResultFgnd shall be pre compile time configurable On/

34 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-14) [SRS\\_SPAL\\_00157,](#page-14-9) [SRS\\_FlsTst\\_14214](#page-14-11)

*Syntax* [FlsTst\\_TestResultFgndType](#page-21-11) FlsTst\_GetTestResultFgnd (

<span id="page-34-0"></span>**8.3.10 FlsTst\_GetVersionInfo**

*Service Name* FlsTst\_GetVersionInfo

*Service ID [hex]* 0x08

*Return value* None

*Available via* FlsTst.h

*Service ID [hex]* 0x09

*Available via* FlsTst.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Return value* [FlsTst\\_TestSignature](#page-23-4)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void FlsTst\_GetVersionInfo (

)

<span id="page-34-1"></span>**8.3.11 FlsTst\_GetTestSignatureBgnd**

*Service Name* FlsTst\_GetTestSignatureBgnd

void )

[BgndType](#page-23-4)

*Description* Service returns the Flash Test result in background mode.

d

c

d

c

<span id="page-34-2"></span>**[SWS\_FlsTst\_00044] Definition of API function FlsTst\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-34-3"></span>**[SWS\_FlsTst\_00054] Definition of API function FlsTst\_GetTestSignatureBgnd**

See type definition

35 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Syntax* [FlsTst\\_TestSignatureBgndType](#page-23-4) FlsTst\_GetTestSignatureBgnd (

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-13-15) [SRS\\_BSW\\_00411](#page-13-16)

*Description* Service returns the version information of this module.

*Upstream requirements:* [SRS\\_FlsTst\\_14213,](#page-14-12) [SRS\\_SPAL\\_00157](#page-14-9)

<span id="page-35-3"></span>**[SWS\_FlsTst\_00055]**

<span id="page-35-2"></span>**[SWS\_FlsTst\_00056]**

<span id="page-35-0"></span>**[SWS\_FlsTst\_00115]**

d

c

default signature value "0x0".c

*Upstream requirements:* [SRS\\_FlsTst\\_14213](#page-14-12)

*Upstream requirements:* [SRS\\_FlsTst\\_14213](#page-14-12)

<span id="page-35-1"></span>**8.3.12 FlsTst\_GetTestSignatureFgnd**

*Service Name* FlsTst\_GetTestSignatureFgnd

*Service ID [hex]* 0x0a

*Available via* FlsTst.h

<span id="page-35-5"></span>**[SWS\_FlsTst\_00058]**

ground test.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Return value* [FlsTst\\_TestSignature](#page-23-5)

*Upstream requirements:* [SRS\\_FlsTst\\_14213](#page-14-12)

void )

[FgndType](#page-23-5)

*Description* Service returns the Flash Test result in foreground mode.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14213](#page-14-12)

*Upstream requirements:* [SRS\\_FlsTst\\_14213,](#page-14-12) [SRS\\_SPAL\\_00157](#page-14-9)

val Id of the last background test.c

dThe function FlsTst\_GetTestSignatureBgnd shall return the signature and Test Inter-

dThe function FlsTst\_GetTestSignatureBgnd shall be pre compile time configurable

dIf no signature is available, the function FlsTst\_GetTestSignatureBgnd shall return the

<span id="page-35-4"></span>**[SWS\_FlsTst\_00057] Definition of API function FlsTst\_GetTestSignatureFgnd**

See type definition

dThe function FlsTst\_GetTestSignatureFgnd shall return the signature of the last fore-

36 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Syntax* [FlsTst\\_TestSignatureFgndType](#page-23-5) FlsTst\_GetTestSignatureFgnd (

On/Off by the configuration parameter: FlsTst\_GetTestSignatureBgndApi.c

<span id="page-36-3"></span>**[SWS\_FlsTst\_00059]**

<span id="page-36-0"></span>**[SWS\_FlsTst\_00116]**

d

c

default signature value "0x0".c

<span id="page-36-1"></span>**8.3.13 FlsTst\_GetErrorDetails**

*Service Name* FlsTst\_GetErrorDetails

*Service ID [hex]* 0x0b

*Available via* FlsTst.h

*Upstream requirements:* [SRS\\_FlsTst\\_14223](#page-14-13)

<span id="page-36-5"></span>**[SWS\_FlsTst\_00061]**

<span id="page-36-4"></span>**[SWS\_FlsTst\_00062]**

Flash Test driver.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

void )

*Return value* [FlsTst\\_ErrorDetailsType](#page-23-6) See type definition

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14223](#page-14-13)

the configuration parameter: FlsTst\_GetErrorDetailsApi.c

*Description* Service returns error detais monitored from the Flash module.

dThe function FlsTst\_GetErrorDetails shall return the error details monitored from the

dThe function FlsTst\_GetErrorDetails shall be pre compile time configurable On/Off by

37 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Upstream requirements:* [SRS\\_FlsTst\\_14213](#page-14-12)

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14213](#page-14-12)

Off by the configuration parameter: FlsTst\_GetTestSignatureFgndApi.c

<span id="page-36-2"></span>**[SWS\_FlsTst\_00060] Definition of API function FlsTst\_GetErrorDetails** *Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-14) [SRS\\_SPAL\\_00157,](#page-14-9) [SRS\\_FlsTst\\_14223](#page-14-13)

*Syntax* [FlsTst\\_ErrorDetailsType](#page-23-6) FlsTst\_GetErrorDetails (

dThe function FlsTst\_GetTestSignatureFgnd shall be pre compile time configurable On/

dIf no signature is available, the function FlsTst\_GetTestSignatureFgnd shall return the

<span id="page-37-0"></span>**8.3.14 FlsTst\_TestEcc**

*Service Name* FlsTst\_TestEcc

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

*Upstream requirements:* [SRS\\_FlsTst\\_14224](#page-14-14)

configuration parameter: FlsTst\_TestEccApi.c

<span id="page-37-1"></span>**8.4 Callback notifications**

<span id="page-37-4"></span>**[SWS\_FlsTst\_00064]**

<span id="page-37-3"></span>**[SWS\_FlsTst\_00065]**

lower layer modules.

d

c

<span id="page-37-2"></span>**[SWS\_FlsTst\_00063] Definition of API function FlsTst\_TestEcc**

*Upstream requirements:* [SRS\\_BSW\\_00357,](#page-13-17) [SRS\\_FlsTst\\_14224](#page-14-14)

*Syntax* Std\_ReturnType FlsTst\_TestEcc ( void )

*Return value* Std\_ReturnType see type definition

such functionality.

*Upstream requirements:* [SRS\\_BSW\\_00386,](#page-13-11) [SRS\\_FlsTst\\_14224](#page-14-14)

*Description* Service executes a test of ECC hardware. This is only applicable in case the hardware provices

dThe function FlsTst\_TestEcc shall be pre compile time configurable On/Off by the

Since the Flash Test is a driver module, it does not provide any callback functions for

38 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

dThe function FlsTst\_TestEcc shall execute a test of the ECC circuitry.c

<span id="page-38-3"></span>**8.5 Scheduled functions**

*Service Name* FlsTst\_MainFunction

*Service ID [hex]* 0x0d

*Available via* SchM\_FlsTst.h

*Syntax* void FlsTst\_MainFunction ( void )

<span id="page-38-2"></span>**[SWS\_FlsTst\_00066] Definition of scheduled function FlsTst\_MainFunction**

**[SWS\_FlsTst\_00067]** dThe function FlsTst\_MainFunction shall test the defined flash blocks in background mode, starting with the first flash block in the FlsTstConfig

**[SWS\_FlsTst\_00068]** dThe function FlsTst\_MainFunction shall set the Flash Test execution state from FLSTST\_INIT to FLSTST\_RUNNING when calling the function the

**[SWS\_FlsTst\_00069]** dWhen FlsTstTestResultSignature is true, the function FlsTst\_ MainFunction shall provide the test signatures of all blocks within a test interval.c

<span id="page-38-0"></span>**[SWS\_FlsTst\_00161]** dWhen FlsTstTestResultSignature is disabled, the function Fls Tst\_MainFunction shall set the overall result status for a test interval to FLSTST\_RE-SULT\_OK if all blocks are tested with result status OK. Additionally the DEM FLSTST\_

<span id="page-38-1"></span>**[SWS\_FlsTst\_00167]** dWhen FlsTstTestResultSignature is disabled, the function Fls Tst\_MainFunction shall set the overall result status for a test interval to FLSTST\_RE-SULT\_NOT\_OK if at least one block test result is not ok regardless whether all blocks are already tested or not. Additionally the DEM FLSTST\_E\_FLSTST\_FAILURE shall

**[SWS\_FlsTst\_00070]** dAfter the function FlsTst\_MainFunction has completed testing all flash blocks, the next call of the function FlsTst\_MainFunction shall restart the test

39 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

E\_FLSTST\_FAILURE shall be triggered with the detection criteria "Pass".c

*Upstream requirements:* [SRS\\_FlsTst\\_14208,](#page-13-18) [SRS\\_FlsTst\\_14209](#page-13-1)

*Description* Service for executing the Flash Test in background mode.

first time after initialization or after a complete test interval.c

be triggered with the detection criteria "Fail".c

from the beginning.c

<span id="page-38-4"></span>**8.5.1 FlsTst\_MainFunction**

d

c

Params.c

<span id="page-39-0"></span>**[SWS\_FlsTst\_00071]**

<span id="page-39-2"></span>**8.6 Expected interfaces**

<span id="page-39-3"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-14-9)

*API Function Header File Description*

module.

**Tst**

d

c

*Upstream requirements:* [SRS\\_FlsTst\\_14208,](#page-13-18) [SRS\\_FlsTst\\_14209](#page-13-1)

is specified by configuration (see [\[ECUC\\_FlsTst\\_00120\]](#page-52-0)).c

dThe function FlsTst\_MainFunction shall test a defined number of flash cells within one call. The defined number is specified by configuration (see [\[ECUC\\_FlsTst\\_00161\]](#page-51-1)).c

<span id="page-39-1"></span>**[SWS\_FlsTst\_00117]** dThe function FlsTst\_MainFunction shall test a defined number of flash cells without checking user request for Abort or Suspend. The defined number

**[SWS\_FlsTst\_00121]** dThe function FlsTst\_MainFunction shall increment the Test Interval Id by 1 before start of a new test interval. The first test interval shall have the Test Interval Id = "0". If the end value = FlsTstIntervalIdEndValue is reached, Test Interval Id shall start with value "0" again. The value shall be provided as part of the return

This chapter defines all interfaces that are required to fulfill the core functionality of the

<span id="page-39-4"></span>**[SWS\_FlsTst\_00072] Definition of mandatory interfaces required by module Fls**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

40 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

values of FlsTst\_GetTestResultBgnd and FlsTst\_GetTestSignatureBgnd.c

In this chapter, all interfaces required from other modules are listed.

<span id="page-40-0"></span>**8.6.2 Optional Interfaces**

*Upstream requirements:* [SRS\\_SPAL\\_00157](#page-14-9)

<span id="page-40-1"></span>**8.6.3 Configurable interfaces**

*API Function Header File Description*

faces are not fixed because they are configurable.

Test module shall not execute the callback.c

the module.

**Tst**

d

c

return value.c

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-40-2"></span>**[SWS\_FlsTst\_00073] Definition of optional interfaces requested by module Fls**

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of these kinds of inter-

**[SWS\_FlsTst\_00074]** dThe callback notifications shall be configurable as function

**[SWS\_FlsTst\_00075]** dThe callback notifications shall have no parameters and no

**[SWS\_FlsTst\_00076]** dIf a callback notification is configured as null pointer, the Flash

41 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

pointers within the initialization data structure (FlsTst\_ConfigType).c

Det\_ReportError Det.h Service to report development errors.

<span id="page-41-0"></span>**8.6.3.1 FlsTst\_TestCompleted Notification**

*Service Name* FlsTst\_TestCompletedNotification

*Service ID [hex]* 0x0e

*Available via* FlsTst.h

<span id="page-41-2"></span>**[SWS\_FlsTst\_00078]**

tionSupported.c

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

void )

been tested.

*Upstream requirements:* [SRS\\_FlsTst\\_14212](#page-14-15)

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-14-9) [SRS\\_FlsTst\\_14212](#page-14-15)

*Syntax* void FlsTst\_TestCompletedNotification (

**tion**

d

c

<span id="page-41-1"></span>**[SWS\_FlsTst\_00077] Definition of API function FlsTst\_TestCompletedNotifica-**

*Description* The function FlsTst\_TestCompleted shall be called every time when a complete test cycle had

dThe Flash Test module shall call the callback notification FlsTst\_TestCompleted every time when it has tested a complete test cycle of a flash test in background mode.c

**[SWS\_FlsTst\_00159]** dThe call of function FlsTst\_TestCompleted shall be pre compile time configurable On/Off by the configuration parameter FlsTstTestCompletedNotifica-

FlsTst

«module» FlsTst

<span id="page-42-0"></span>**9 Sequence diagrams**

- 

 - 

 - --

FlsTst User «module»

FlsTst\_Init(ConfigPtr) FlsTst\_Init()

**Figure 9.1: Flash test driver initialization**

FlsTst\_DeInit() FlsTst\_DeInit()

**Figure 9.2: Flash test driver de-initialization**

43 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

 - 

 - - 

<span id="page-42-1"></span>**9.1 Initialization**

<span id="page-42-2"></span>**9.2 De-initialization**

FlsTst User

- 

 - 

 - - --

BSW Scheduler

<span id="page-43-0"></span>**9.3 Background Test**

<span id="page-43-1"></span>**9.3.1 Test Result Calculation within Flash test driver**

FlsTst User «module»

FlsTst\_Init()

FlsTst\_Init()

FlsTest\_GetResource()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_GetTestResultBgnd(FlsTst\_TestResultBgndType) FlsTst\_GetTestResultBgnd()

FlsTst\_GetResource()

loop(background test)

-- 

**Figure 9.3: Background Test – Test result calculation in Flash test driver**

44 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

 

 

 

 

[running]:FlsTst\_MainFunction()

[running]:FlsTst\_MainFunction()

FlsTst

-- 

-- 

-- 

BSW Scheduler

<span id="page-44-0"></span>**9.3.2 Test signature provided to caller**

FlsTst User

loop (background test)

**Figure 9.4: Background Test – Test signature provided to caller**

45 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

FlsTst\_TestCompleted()

FlsTst\_GetTestSignature() FlsTst\_GetTestSignature()

FlsTst\_TestCompleted()

FlsTst\_GetResource()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetResource()

FlsTst\_Init()

FlsTst\_Init()

«module» FlsTst

> --

--

-- 

--

 

FlsTst\_MainFunction()

 

 

 

[running]:FlsTst\_MainFunction()

BSW Scheduler

<span id="page-45-0"></span>**9.4 Suspend and Resume Background Testing**

FlsTst User «module»

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_Suspend()

FlsTst\_Suspend()

FlsTst\_Resume()

FlsTst\_Resume()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetResource() FlsTst\_GetResource() loop (background test)

FlsTst

-- 

--

-- 

--

> --

-- 

**Figure 9.5: Suspend and Resume Background Testing**

46 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

 

FlsTst\_MainFunction()

 

 

 

 

[running]:FlsTst\_MainFunction()

BSW Scheduler

<span id="page-46-0"></span>**9.5 Foreground Task interrupts Background Task**

Higher priority interruption()

Higher priority interruption()

FlsTst\_GetResource() FlsTst\_GetResource()

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_GetCurrentState(): FLSTST\_RUNNING

FlsTst\_GetCurrentState(FlsTst\_StateType)

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_Start()

FlsTst\_Start()

«module» FlsTst

**Figure 9.6: Foreground task interrupts Background Task**

47 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

-- 

--

> --

 

 

 

FlsTst\_MainFunction()

FlsTst\_MainFunction()

FlsTst User

<span id="page-47-0"></span>**10 Configuration specification**

Label Description

Label Description

class Post Build or not

specification.

<span id="page-47-3"></span>**10.2.1 Variants**

<span id="page-47-4"></span>**10.2.2 FlsTst**

See [\[1\]](#page-10-3) for definition of variants.

Label Description

is required.

Link time or not

<span id="page-47-1"></span>**10.1 Specification template for configuration parameters**

Link time - specifies whether the configuration parameter shall be of configuration class

Post Build - specifies whether the configuration parameter shall be of configuration

x The configuration parameter shall be of configuration class Post Build and no specific implementation

M Multiple - the configuration parameter shall be of configuration class Post Build and is selected out of

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapters Functional specification and Chapter API

48 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

a set of multiple parameters by passing a dedicated pointer to the init function of the module.

L Loadable - the configuration parameter shall be of configuration class Post Build and only one

x The configuration parameter shall be of configuration class Pre-compile time. – The configuration parameter shall never be of configuration class Pre-compile time.

x The configuration parameter shall be of configuration class Link time. – The configuration parameter shall never be of configuration class Link time.

configuration parameter set resides in the ECU.

<span id="page-47-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_FlsTst\_00135] Definition of EcucModuleDef FlsTst** d

– The configuration parameter shall never be of configuration class Post Build.

**Module Name** FlsTst

**Post-Build Variant Support** true

[FlsTstGeneral](#page-50-1) 1 –

**Container Name** FlsTstConfigSet

**Parent Container** [FlsTst](#page-48-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Included Containers**

[Services](#page-54-1)

c

**Set** d

[FlsTstConfigurationOfOptApi](#page-54-1)

<span id="page-48-0"></span>**10.2.3 FlsTstConfigSet**

**Description** Configuration of the FlsTst module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

1 –

[FlsTstConfigSet](#page-48-1) 1 This container contains the configuration parameters and sub

[FlsTstDemEventParameterRefs](#page-58-1) 0..1 Container for the references to DemEventParameter elements

**[ECUC\_FlsTst\_00152] Definition of EcucParamConfContainerDef FlsTstConfig**

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-48-1"></span>AUTOSAR FlsTst module.

[FlsTstBlockNumberBgnd](#page-49-0) 1 [\[ECUC\\_FlsTst\\_00122\]](#page-49-1) [FlsTstBlockNumberFgnd](#page-49-2) 1 [\[ECUC\\_FlsTst\\_00124\]](#page-49-3) [FlsTstTestCompletedNotification](#page-50-2) 1 [\[ECUC\\_FlsTst\\_00102\]](#page-50-3)

[FlsTstBlockBgnd](#page-59-1) 0..\* This container specifies configuration parameters for an

[FlsTstBlockFgnd](#page-62-2) 0..\* This container specifies configuration parameters for an

49 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

individual background test block.

individual foreground test block.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-48-2"></span>containers of the AUTOSAR FlsTst module.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

<span id="page-49-1"></span>**[ECUC\_FlsTst\_00122] Definition of EcucIntegerParamDef FlsTstBlockNumber**

**Description** This parameter shall represent the number of test blocks available for the background

Set (or 0 if no FlsTstBlocks are configured).

**Link time** –

<span id="page-49-3"></span>**[ECUC\_FlsTst\_00124] Definition of EcucIntegerParamDef FlsTstBlockNumber**

**Description** This parameter shall represent the number of test blocks available for the foreground

Set (or 0 if no FlsTstBlocks are configured).

**Link time** –

50 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

calculationFormula = Number of configured FlsTstBlocks in the FlsTstBlockBgndConfig

calculationFormula = Number of configured FlsTstBlocks in the FlsTstBlockFgndConfig

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Bgnd** d

c

c

**Fgnd** d

**Parameter Name** FlsTstBlockNumberBgnd

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-49-0"></span>test.

**Parent Container** [FlsTstConfigSet](#page-48-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsTstBlockNumberFgnd

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-49-2"></span>test.

**Parent Container** [FlsTstConfigSet](#page-48-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

<span id="page-50-3"></span>**[ECUC\_FlsTst\_00102] Definition of EcucFunctionNameDef FlsTstTestCompleted**

**Description** Pointer to function, which shall be called after finishing the background Flash test

**Link time** –

**[ECUC\_FlsTst\_00082] Definition of EcucParamConfContainerDef FlsTstGeneral**

51 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Parameter Name Multiplicity ECUC ID**

[FlsTstDevErrorDetect](#page-51-2) 1 [\[ECUC\\_FlsTst\\_00083\]](#page-51-3) [FlsTstMainFunctionPeriod](#page-51-4) 1 [\[ECUC\\_FlsTst\\_00172\]](#page-51-0) [FlsTstNumberOfTestedCells](#page-51-5) 0..1 [\[ECUC\\_FlsTst\\_00161\]](#page-51-1) [FlsTstNumberOfTestedCellsAtomic](#page-52-1) 1 [\[ECUC\\_FlsTst\\_00120\]](#page-52-0) [FlsTstTestCompletedNotificationSupported](#page-52-2) 1 [\[ECUC\\_FlsTst\\_00084\]](#page-52-3) [FlsTstTestIntervalIdEndValue](#page-53-3) 1 [\[ECUC\\_FlsTst\\_00158\]](#page-53-2) [FlsTstTestResultSignature](#page-53-4) 1 [\[ECUC\\_FlsTst\\_00160\]](#page-53-1) [FlsTstEcucPartitionRef](#page-53-5) 0..1 [\[ECUC\\_FlsTst\\_00175\]](#page-53-0)

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-50-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Notification** d

**Parameter Name** FlsTstTestCompletedNotification

<span id="page-50-2"></span>interval.

**Parent Container** [FlsTstConfigSet](#page-48-1)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** FlsTstGeneral **Parent Container** [FlsTst](#page-48-2) **Description** –

**Value Configuration Class**

<span id="page-50-0"></span>**10.2.4 FlsTstGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

<span id="page-51-3"></span>**[ECUC\_FlsTst\_00083] Definition of EcucBooleanParamDef FlsTstDevErrorDetect**

<span id="page-51-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-51-4"></span>**Post-build time** –

**Description** Determines the frequency at which the FlsTstMainFunction is called in [s].

**Link time** –

**Post-build time** –

<span id="page-51-1"></span>**[ECUC\_FlsTst\_00161] Definition of EcucIntegerParamDef FlsTstNumberOf**

**Description** Configures the Number of cells to be tested in background mode during one scheduled

<span id="page-51-5"></span>5

52 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

task (FlsTst\_MainFunction() call).

<span id="page-51-0"></span>**[ECUC\_FlsTst\_00172] Definition of EcucFloatParamDef FlsTstMainFunctionPe-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

d

c

c

**riod** d

**Parameter Name** FlsTstDevErrorDetect **Parent Container** [FlsTstGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstMainFunctionPeriod

**Parent Container** [FlsTstGeneral](#page-50-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**TestedCells** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [FlsTstGeneral](#page-50-1)

**Multiplicity** 0..1

**Parameter Name** FlsTstNumberOfTestedCells

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

<span id="page-52-0"></span>**[ECUC\_FlsTst\_00120] Definition of EcucIntegerParamDef FlsTstNumberOf**

**Description** Configures the Number of cells to be tested in background mode without checking user

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_FlsTst\_00084] Definition of EcucBooleanParamDef FlsTstTestCompleted**

<span id="page-52-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

53 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-52-1"></span>requests (Abort, Suspend).

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-50-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**NotificationSupported** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FlsTstNumberOfTestedCellsAtomic

**Parameter Name** FlsTstTestCompletedNotificationSupported

**Description** Switch to indicate that the notification is supported.

**Value Configuration Class**

**TestedCellsAtomic** d

c

c

c

<span id="page-53-2"></span>**[ECUC\_FlsTst\_00158] Definition of EcucIntegerParamDef FlsTstTestIntervalId**

<span id="page-53-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-53-1"></span>**[ECUC\_FlsTst\_00160] Definition of EcucBooleanParamDef FlsTstTestResultSig-**

**Description** Configures the result of the test in background mode: True: Test Result is a signature

**Pre-compile time** X All Variants

SWS\_FlsTst\_00153, SWS\_FlsTst\_00042)

**Link time** –

**Post-build time** –

<span id="page-53-0"></span>**[ECUC\_FlsTst\_00175] Definition of EcucReferenceDef FlsTstEcucPartitionRef** d

5

54 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Description** Maps the Flash test driver to zero or one ECUC partition to make the driver API

<span id="page-53-5"></span>available in this partition.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-53-4"></span>(see SWS\_FlsTst\_00155, SWS\_FlsTst\_00054) False: Test Result is ok/not ok (see

**EndValue** d

**Parameter Name** FlsTstTestIntervalIdEndValue

**Description** Defines the end value of the Test Interval Id.

**Parent Container** [FlsTstGeneral](#page-50-1)

**Scope / Dependency** scope: local

**Parameter Name** FlsTstTestResultSignature

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstEcucPartitionRef **Parent Container** [FlsTstGeneral](#page-50-1)

**Type** Reference to EcucPartition

**Parent Container** [FlsTstGeneral](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**nature** d

4

**[ECUC\_FlsTst\_00085] Definition of EcucParamConfContainerDef FlsTstConfigu-**

<span id="page-54-3"></span>**[ECUC\_FlsTst\_00092] Definition of EcucBooleanParamDef FlsTstGetCurrent**

<span id="page-54-2"></span>5

55 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Description** Adds / removes the service FlsTst\_GetCurrentState() from the code.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

<span id="page-54-1"></span>**Post-build time** –

**Value Configuration Class**

c

**Scope / Dependency** scope: ECU

**rationOfOptApiServices** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FlsTstGetCurrentStateApi

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

c

**StateApi** d

**Parent Container** [FlsTst](#page-48-2) **Description** –

<span id="page-54-0"></span>**10.2.5 FlsTstConfigurationOfOptApiServices**

**Container Name** FlsTstConfigurationOfOptApiServices

**Parameter Name Multiplicity ECUC ID**

[FlsTstGetCurrentStateApi](#page-54-2) 1 [\[ECUC\\_FlsTst\\_00092\]](#page-54-3) [FlsTstGetErrorDetailsApi](#page-55-0) 1 [\[ECUC\\_FlsTst\\_00098\]](#page-55-1) [FlsTstGetTestResultBgndApi](#page-55-2) 1 [\[ECUC\\_FlsTst\\_00094\]](#page-55-3) [FlsTstGetTestResultFgndApi](#page-56-0) 1 [\[ECUC\\_FlsTst\\_00150\]](#page-56-1) [FlsTstGetTestSignatureBgndApi](#page-56-2) 1 [\[ECUC\\_FlsTst\\_00096\]](#page-56-3) [FlsTstGetTestSignatureFgndApi](#page-56-4) 1 [\[ECUC\\_FlsTst\\_00097\]](#page-56-5) [FlsTstStartFgndApi](#page-57-1) 1 [\[ECUC\\_FlsTst\\_00086\]](#page-57-0) [FlsTstSuspendResumeApi](#page-57-2) 1 [\[ECUC\\_FlsTst\\_00087\]](#page-57-3) [FlsTstTestEccApi](#page-57-4) 1 [\[ECUC\\_FlsTst\\_00099\]](#page-57-5) [FlsTstVersionInfoApi](#page-58-2) 1 [\[ECUC\\_FlsTst\\_00095\]](#page-58-3)

4

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetErrorDetails() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestResultBgnd() from the code.

**Link time** –

**Post-build time** –

56 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-55-3"></span>**[ECUC\_FlsTst\_00094] Definition of EcucBooleanParamDef FlsTstGetTestResult**

<span id="page-55-2"></span>**Pre-compile time** X All Variants

<span id="page-55-1"></span>**[ECUC\_FlsTst\_00098] Definition of EcucBooleanParamDef FlsTstGetErrorDe-**

<span id="page-55-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**BgndApi** d

**tailsApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstGetErrorDetailsApi

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstGetTestResultBgndApi

**Type** EcucBooleanParamDef

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

<span id="page-56-1"></span>**[ECUC\_FlsTst\_00150] Definition of EcucBooleanParamDef FlsTstGetTestResult**

<span id="page-56-0"></span>**Pre-compile time** X All Variants

**Description** Adds / removes the service FlsTst\_GetTestResultFgnd() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestSignatureBgnd() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestSignatureFgnd() from the code.

**Link time** –

**Post-build time** –

<span id="page-56-4"></span>5

57 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-56-5"></span>**[ECUC\_FlsTst\_00097] Definition of EcucBooleanParamDef FlsTstGetTestSigna-**

**Pre-compile time** X All Variants

<span id="page-56-3"></span>**[ECUC\_FlsTst\_00096] Definition of EcucBooleanParamDef FlsTstGetTestSigna-**

<span id="page-56-2"></span>**Pre-compile time** X All Variants

**FgndApi** d

c

c

**Parameter Name** FlsTstGetTestResultFgndApi

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstGetTestSignatureBgndApi **Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Parameter Name** FlsTstGetTestSignatureFgndApi **Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**tureFgndApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**tureBgndApi** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

<span id="page-57-1"></span>4

<span id="page-57-0"></span>**[ECUC\_FlsTst\_00086] Definition of EcucBooleanParamDef FlsTstStartFgndApi** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-57-3"></span>**[ECUC\_FlsTst\_00087] Definition of EcucBooleanParamDef FlsTstSuspendRe-**

**Description** Adds / removes the services FlsTst\_Suspend() and FlsTst\_Resume() from the code.

**Link time** –

**Post-build time** –

<span id="page-57-5"></span>**[ECUC\_FlsTst\_00099] Definition of EcucBooleanParamDef FlsTstTestEccApi** d

<span id="page-57-4"></span>5

58 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-57-2"></span>**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** FlsTstStartFgndApi

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstSuspendResumeApi

**Type** EcucBooleanParamDef

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsTstTestEccApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Description** Adds / removes the service FlsTst\_TestEcc() from the code.

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Description** Adds / removes the service FlsTst\_StartFgnd() from the code.

c

c

c

**sumeApi** d

4

<span id="page-58-3"></span>**[ECUC\_FlsTst\_00095] Definition of EcucBooleanParamDef FlsTstVersionInfoApi**

<span id="page-58-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetVersionInfo() from the code.

**Link time** –

**Post-build time** –

**[ECUC\_FlsTst\_00170] Definition of EcucParamConfContainerDef FlsTstDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

59 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

vendor-specific error references.

[FLSTST\\_E\\_FLSTST\\_FAILURE](#page-59-2) 0..1 [\[ECUC\\_FlsTst\\_00171\]](#page-59-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-58-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsTstVersionInfoApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**EventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parent Container** [FlsTst](#page-48-2)

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-58-0"></span>**10.2.6 FlsTstDemEventParameterRefs**

**Container Name** FlsTstDemEventParameterRefs

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-54-1)

**Value Configuration Class**

c

d

c

<span id="page-59-3"></span>**[ECUC\_FlsTst\_00171] Definition of EcucReferenceDef FLSTST\_E\_FLSTST\_FAIL-**

**Description** Reference to the DemEventParameter which shall be issued when the error "Flash

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_FlsTst\_00173] Definition of EcucParamConfContainerDef FlsTstBlock**

**Description** This container specifies configuration parameters for an individual background test

60 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-59-2"></span>Failure" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** FLSTST\_E\_FLSTST\_FAILURE **Parent Container** [FlsTstDemEventParameterRefs](#page-58-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** FlsTstBlockBgnd **Parent Container** [FlsTstConfigSet](#page-48-1)

<span id="page-59-1"></span>block.

**Parameter Name Multiplicity ECUC ID**

[FlsTstBgndBlockIndex](#page-60-0) 1 [\[ECUC\\_FlsTst\\_00174\]](#page-60-1) [FlsTstBlockBaseAddress](#page-60-2) 1 [\[ECUC\\_FlsTst\\_00106\]](#page-60-3) [FlsTstBlockSize](#page-60-4) 1 [\[ECUC\\_FlsTst\\_00107\]](#page-60-5) [FlsTstSignatureAddress](#page-61-0) 1 [\[ECUC\\_FlsTst\\_00123\]](#page-61-1) [FlsTstTestAlgorithm](#page-61-2) 1 [\[ECUC\\_FlsTst\\_00101\]](#page-61-3)

**Multiplicity Configuration Class**

<span id="page-59-0"></span>**10.2.7 FlsTstBlockBgnd**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

**URE** d

c

**Bgnd** d

<span id="page-60-1"></span>**[ECUC\_FlsTst\_00174] Definition of EcucIntegerParamDef FlsTstBgndBlockIndex**

**Description** The scheduling for background test shall follow an order defined by this index. '0'

**Pre-compile time** X All Variants

<span id="page-60-0"></span>means highest priority.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-60-2"></span>**Post-build time** –

**Link time** –

<span id="page-60-5"></span>**[ECUC\_FlsTst\_00107] Definition of EcucIntegerParamDef FlsTstBlockSize** d

5

61 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-60-3"></span>**[ECUC\_FlsTst\_00106] Definition of EcucIntegerParamDef FlsTstBlockBaseAd-**

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-60-4"></span>**Post-build time** X VARIANT-POST-BUILD

d

c

c

**dress** d

**Parameter Name** FlsTstBgndBlockIndex **Parent Container** [FlsTstBlockBgnd](#page-59-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**Parameter Name** FlsTstBlockBaseAddress

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [FlsTstBlockBgnd,](#page-59-1) [FlsTstBlockFgnd](#page-62-2) **Description** Start Address of the Flash block.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsTstBlockSize

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parent Container** [FlsTstBlockBgnd,](#page-59-1) [FlsTstBlockFgnd](#page-62-2)

**Description** This parameter shall represent the Flash Test block size.

**Value Configuration Class**

**Value Configuration Class**

4

<span id="page-61-1"></span>**[ECUC\_FlsTst\_00123] Definition of EcucIntegerParamDef FlsTstSignatureAd-**

**Link time** –

**Value Configuration Class**

c

c

**rithm** d

**Range**

**dress** d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsTstTestAlgorithm

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Parent Container** [FlsTstBlockBgnd,](#page-59-1) [FlsTstBlockFgnd](#page-62-2)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Parameter Name** FlsTstSignatureAddress

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parent Container** [FlsTstBlockBgnd,](#page-59-1) [FlsTstBlockFgnd](#page-62-2)

**Description** Address of the signature reference value of the Flash test block.

**Link time** –

**Description** This is the configuration of the test algorithm. The availability of algorithm is

FLSTST\_16BIT\_CRC – FLSTST\_32BIT\_CRC – FLSTST\_8BIT\_CRC – FLSTST\_CHECKSUM –

FLSTST\_ECC –

**Link time** –

5

62 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-61-2"></span>implementation specific.

FLSTST\_DUPLICATED\_

MEMORY

<span id="page-61-3"></span>**[ECUC\_FlsTst\_00101] Definition of EcucEnumerationParamDef FlsTstTestAlgo-**

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-61-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

–

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**[ECUC\_FlsTst\_00105] Definition of EcucParamConfContainerDef FlsTstBlock**

**Description** This container specifies configuration parameters for an individual foreground test

<span id="page-62-3"></span>For parameter table [\[ECUC\\_FlsTst\\_00106\]](#page-60-3) [FlsTstBlockBaseAddress,](#page-60-2) see definition

<span id="page-62-4"></span>For parameter table [\[ECUC\\_FlsTst\\_00107\]](#page-60-5) [FlsTstBlockSize,](#page-60-4) see definition below con-

<span id="page-62-0"></span>**[ECUC\_FlsTst\_00151] Definition of EcucIntegerParamDef FlsTstFgndBlockIndex**

<span id="page-62-5"></span>5

63 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Scope / Dependency** scope: local

**Container Name** FlsTstBlockFgnd **Parent Container** [FlsTstConfigSet](#page-48-1)

<span id="page-62-2"></span>block.

**Parameter Name Multiplicity ECUC ID**

**Description** Index identifies block to be tested by FlsTst\_StartFgnd();

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

[FlsTstBlockBaseAddress](#page-62-3) 1 [\[ECUC\\_FlsTst\\_00106\]](#page-60-3) [FlsTstBlockSize](#page-62-4) 1 [\[ECUC\\_FlsTst\\_00107\]](#page-60-5) [FlsTstFgndBlockIndex](#page-62-5) 1 [\[ECUC\\_FlsTst\\_00151\]](#page-62-0) [FlsTstSignatureAddress](#page-63-1) 1 [\[ECUC\\_FlsTst\\_00123\]](#page-61-1) [FlsTstTestAlgorithm](#page-63-2) 1 [\[ECUC\\_FlsTst\\_00101\]](#page-61-3)

<span id="page-62-1"></span>**10.2.8 FlsTstBlockFgnd**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

below container [FlsTstBlockBgnd.](#page-59-1)

**Parameter Name** FlsTstFgndBlockIndex **Parent Container** [FlsTstBlockFgnd](#page-62-2)

**Range** 0 .. 4294967295

tainer [FlsTstBlockBgnd.](#page-59-1)

**Multiplicity** 1

c

d

c

**Fgnd** d

4

<span id="page-63-1"></span>For parameter table [\[ECUC\\_FlsTst\\_00123\]](#page-61-1) [FlsTstSignatureAddress,](#page-61-0) see definition be-

<span id="page-63-2"></span>For parameter table [\[ECUC\\_FlsTst\\_00101\]](#page-61-3) [FlsTstTestAlgorithm,](#page-61-2) see definition below

64 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

For details refer to the chapter 10.3 "Published Information" in [\[1\]](#page-10-3).

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

low container [FlsTstBlockBgnd.](#page-59-1)

<span id="page-63-0"></span>**10.3 Published Information**

container [FlsTstBlockBgnd.](#page-59-1)

**Value Configuration Class**

c

<span id="page-64-1"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_-

SPAL\_12092, SRS\_SPAL\_12265, SRS\_FlsTst\_14221

65 of 66 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

00170, SRS\_BSW\_00419, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_- 00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_- 00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00437, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_- SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_- 12169, SRS\_SPAL\_12075, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_-

<span id="page-64-0"></span>**[SWS\_FlsTst\_NA\_00166]**

<span id="page-65-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-65-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-65-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-65-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-65-1"></span>**B.1 Traceable item history of this document according to AU-**