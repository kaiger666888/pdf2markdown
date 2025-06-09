**Document Title** Specification of Flash Test

**Document Change History**

• Editorial changes

• "DRAFT" status of

parameter added

• Numeric value definition

published

• Changed [SWS\_FlsTst\_00166] to

[\[SWS\\_FlsTst\\_NA\\_00166\]](#page-54-0)

• [SWS\_FlsTst\_00019] removed

• Included Development Errors as artifact

• Changed Document Status from Final to

FlsTstBlockFgndConfigSet removed

• FlsTstEcucPartitionRef configuration

• minor corrections / clarifications /

to the ChangeDocumentation

editorial changes; for details please refer

[\[ECUC\\_FlsTst\\_00175\]](#page-45-0) removed

• FlsTstBlockBgndConfigSet and

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

5

1 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Document Identification No** 261

4

• [\[ECUC\\_FlsTst\\_00172\]](#page-43-0):

[SRS\_BSW\_00435],

(precompile only)

modified

criteria

5

2 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

• [SWS\_FlsTst\_00023], [SWS\_FlsTst\_00026],

FlsTstMainFunctionPeriod added

• Unresolved references BSW00431, BSW00434, [SRS\_BSW\_00326],

• Debugging support marked as obsolete

• [ECUC\_FlsTst\_00119] set to obsolete

• [SWS\_FlsTst\_00081] removed

[SRS\_BSW\_00436] deleted

• [\[ECUC\\_FlsTst\\_00161\]](#page-43-1) created

• [\[ECUC\\_FlsTst\\_00151\]](#page-52-0) modified

[SWS\_FlsTst\_00133] removed

• [\[SWS\\_FlsTst\\_00161\]](#page-31-0) modified

• [\[SWS\\_FlsTst\\_00167\]](#page-31-1) created

in abbreviations, chapter 3.1,

[\[SWS\\_FlsTst\\_00011\]](#page-17-1)

• Renaming from Development Error Tracer to Default Error Tracer; changes

• Template changes; chapters runtime errors and transient faults added

• [\[SWS\\_FlsTst\\_00007\]](#page-16-0): Error code 0x05

• [\[SWS\\_FlsTst\\_00168\]](#page-17-0) created: Extended production error table with pass/fail

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

• Formal text modifications in: [\[SWS\\_FlsTst\\_00138\]](#page-14-0), [\[SWS\\_FlsTst\\_00140\]](#page-14-1), [\[SWS\\_FlsTst\\_00142\]](#page-14-2), [\[SWS\\_FlsTst\\_00143\]](#page-15-0), [\[SWS\\_FlsTst\\_00071\]](#page-32-0), [\[SWS\\_FlsTst\\_00115\]](#page-29-0), [\[SWS\\_FlsTst\\_00116\]](#page-29-1), [\[SWS\\_FlsTst\\_00117\]](#page-32-1),

[\[ECUC\\_FlsTst\\_00160\]](#page-44-0), Figure 7/8/9/10

• [\[ECUC\\_FlsTst\\_00086\]](#page-47-0): configuration FlsTstConfigurationOfOptApiServices

• [\[SWS\\_FlsTst\\_00066\]](#page-31-2): VARIABLE\_ CYCLIC\_OR\_ON\_PRECONDITION in

• Removed chapter(s) on change

• Added Subchapter 3.x due to SWS

• Chapter 10: scope of configuration parameters are changed to "local"

• [\[SWS\\_FlsTst\\_00007\]](#page-16-0): production errors

• [SWS\_FlsTst\_00026]: minor text change

• [\[SWS\\_FlsTst\\_00052\]](#page-19-0): parameter range

• [\[SWS\\_FlsTst\\_00053\]](#page-19-1): minor text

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

3 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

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

• [\[ECUC\\_FlsTst\\_00158\]](#page-44-1): multiplicity

• FlsTstDemEventParameterRefs table

• FlsTstBlockIndex:

• FlsTstBlockSize:

• FlsTst015 removed

each block

included

Administration • Initial release

4 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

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

5 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-3) 15

[8 API specification](#page-18-0) 19

6 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[8.1 Imported types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2 Type definitions](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.1 FlsTst\\_ConfigType](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.2 FlsTst\\_StateType](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.3 FlsTst\\_TestResultFgndType](#page-19-2) . . . . . . . . . . . . . . . . . . . 20 [8.2.4 FlsTst\\_TestResultBgndType](#page-19-3) . . . . . . . . . . . . . . . . . . . 20 [8.2.5 FlsTst\\_BlockIdFgndType](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [8.2.6 FlsTst\\_ErrorDetailsType](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.7 FlsTst\\_TestSignatureFgndType](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [8.2.8 FlsTst\\_TestSignatureBgndType](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [8.2.9 FlsTst\\_TestResultType](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 FlsTst\\_Init](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 General behavior](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 State Diagram](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Error Classification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Development Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.2 Runtime Errors](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.3 Transient Faults](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.4 Production Errors](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.5 Extended Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18 [7.3 Initialization Sequence](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4 Version Check](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5 Debugging Support](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.3.2 FlsTst\\_DeInit](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 FlsTst\\_StartFgnd](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.4 FlsTst\\_Abort](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.5 FlsTst\\_Suspend](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.6 FlsTst\\_Resume](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.7 FlsTst\\_GetCurrentState](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.8 FlsTst\\_GetTestResultBgnd](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [8.3.9 FlsTst\\_GetTestResultFgnd](#page-27-1) . . . . . . . . . . . . . . . . . . . . 28 [8.3.10 FlsTst\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.11 FlsTst\\_GetTestSignatureBgnd](#page-28-1) . . . . . . . . . . . . . . . . . . 29 [8.3.12 FlsTst\\_GetTestSignatureFgnd](#page-29-2) . . . . . . . . . . . . . . . . . . 30 [8.3.13 FlsTst\\_GetErrorDetails](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.14 FlsTst\\_TestEcc](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4 Callback notifications](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5 Scheduled functions](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.1 FlsTst\\_MainFunction](#page-31-5) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6 Expected interfaces](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.1 Mandatory Interfaces](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.2 Optional Interfaces](#page-32-4) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.3 Configurable interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.3.1 FlsTst\\_TestCompleted Notification](#page-33-1) . . . . . . . . . . . 34

[9 Sequence diagrams](#page-35-0) 36

[10 Configuration specification](#page-40-0) 41

[A Not applicable requirements](#page-54-1) 55

7 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[10.1 Specification template for configuration parameters](#page-40-1) . . . . . . . . . . . . 41 [10.2 Containers and configuration parameters](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [10.2.1 Variants](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.2 FlsTst](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.3 FlsTstConfigSet](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.4 FlsTstGeneral](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.2.5 FlsTstConfigurationOfOptApiServices](#page-45-1) . . . . . . . . . . . . . . 46 [10.2.6 FlsTstDemEventParameterRefs](#page-48-0) . . . . . . . . . . . . . . . . . 49 [10.2.7 FlsTstBlockBgnd](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.2.8 FlsTstBlockFgnd](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.3 Published Information](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[9.1 Initialization](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.2 De-initialization](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [9.3 Background Test](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3.1 Test Result Calculation within Flash test driver](#page-36-1) . . . . . . . . . 37 [9.3.2 Test signature provided to caller](#page-37-0) . . . . . . . . . . . . . . . . . 38 [9.4 Suspend and Resume Background Testing](#page-38-0) . . . . . . . . . . . . . . . . . 39 [9.5 Foreground Task interrupts Background Task](#page-39-0) . . . . . . . . . . . . . . . 40

<span id="page-7-0"></span>**1 Introduction and functional overview**

Basic Software module Flash Test driver.

test algorithms is configurable.

fication the SW module is called Flash Test driver.

not provide the required diagnostic coverage on its own.

This specification specifies the functionality, API and the configuration of the AUTOSAR

This Flash test module provides algorithm to test invariable memory. Invariable memory can be data/program flash, program SRAM, locked cache and is either embedded in the microcontroller or memory mapped connected to the microcontroller. For simpli-

The test service can be executed at any time after MCU initialization and it is up to the user of the Flash Test Driver to choose the suitable test algorithm and the right execution place to fulfill the safety requirements of the system. The test service itself is dependant on the storage concept of the system. Therefore, the availability of different

The Flash Test driver is intended to be integrated in the overall safety concept and will

8 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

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

9 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

Invariable memory Invariable memory can be program flash, program SRAM, locked cache and ROM

up over many scheduled tasks.

Flash cell Smallest entity to be addressed, in this case bytes shall be used

Signature Unique calculation result of the content of a specific memory block

Test interval Interval of a complete Flash test in background mode Test time Time for partial test defined within one scheduled task.

Partial test Test to be executed in one scheduler interval

Test block Defined memory area to be tested in foreground and background mode.

Foreground test Foreground test is called via users call.

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[1,](#page-9-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-9-3"></span>[1] General Specification of Basic Software Modules

<span id="page-9-4"></span>[2] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_SPALGeneral

AUTOSAR\_CP\_SRS\_FlashTest

General], which is also valid for Flash Test.

<span id="page-9-5"></span>[3] General Requirements on SPAL

<span id="page-9-6"></span>[4] Requirements on Flash Test

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for Flash Test.

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

During Flash Test operation, the Flash area under test shall not be modified.

11 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

Note: Refer to SWS\_BSWGeneral document [\[1\]](#page-9-3).

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

The Flash Test module depends on the following modules:

• BSW scheduler is required to trigger main function in background mode

12 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-12-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[2\]](#page-9-4), [\[3\]](#page-9-5), and [\[4\]](#page-9-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_FlsTst\\_00017\]](#page-22-2)

[\[SWS\\_FlsTst\\_00016\]](#page-18-5)

[\[SWS\\_FlsTst\\_00033\]](#page-24-1)

[\[SWS\\_FlsTst\\_00027\]](#page-23-2)

[\[SWS\\_FlsTst\\_00112\]](#page-27-3)

[\[SWS\\_FlsTst\\_00063\]](#page-30-3)

[\[SWS\\_FlsTst\\_00048\]](#page-18-6)

[\[SWS\\_FlsTst\\_00018\]](#page-18-7)

[\[SWS\\_FlsTst\\_00011\]](#page-17-1)

[\[SWS\\_FlsTst\\_00044\]](#page-28-3)

[\[SWS\\_FlsTst\\_00007\]](#page-16-0)

[\[SWS\\_FlsTst\\_00044\]](#page-28-3)

[\[SWS\\_FlsTst\\_00018\]](#page-18-7)

[\[SWS\\_FlsTst\\_00139\]](#page-14-5)

[\[SWS\\_FlsTst\\_00066\]](#page-31-2) [\[SWS\\_FlsTst\\_00071\]](#page-32-0)

[\[SWS\\_FlsTst\\_00066\]](#page-31-2) [\[SWS\\_FlsTst\\_00071\]](#page-32-0)

[\[SWS\\_FlsTst\\_00042\]](#page-27-2) [\[SWS\\_FlsTst\\_00060\]](#page-30-2)

[\[SWS\\_FlsTst\\_00025\]](#page-22-3) [\[SWS\\_FlsTst\\_00033\]](#page-24-1) [\[SWS\\_FlsTst\\_00056\]](#page-29-3) [\[SWS\\_FlsTst\\_00059\]](#page-29-4) [\[SWS\\_FlsTst\\_00062\]](#page-30-4) [\[SWS\\_FlsTst\\_00065\]](#page-31-6) [\[SWS\\_FlsTst\\_00089\]](#page-26-1) [\[SWS\\_FlsTst\\_00091\]](#page-26-2) [\[SWS\\_FlsTst\\_00093\]](#page-27-4) [\[SWS\\_FlsTst\\_00114\]](#page-28-2)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall use only AUTOSAR data types instead of native C data

Modules shall check passed API

<span id="page-12-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_FlsTst\\_00007\]](#page-16-0)

standard return type shall be defined

<span id="page-12-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FlsTst\\_00007\]](#page-16-0)

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

Modules shall apply a naming rule for enabling/disabling the existence of

split into individual smaller pieces

5

13 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

parameters for validity

a module specific types

detecting an error

<span id="page-12-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

types

<span id="page-12-12"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-12-14"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-12-17"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-12-9"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-12-7"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-12-5"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-12-15"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-3"></span>**[SRS\_BSW\_00409]** All production code error ID symbols

the API

<span id="page-12-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-12-16"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-12-18"></span>**[SRS\_FlsTst\_14208]** Background Flash test shall be interruptible

<span id="page-12-1"></span>**[SRS\_FlsTst\_14209]** The memory to be tested shall be

implementation

<span id="page-12-11"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-12-6"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-12-13"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

[\[SWS\\_FlsTst\\_00040\]](#page-26-3) [\[SWS\\_FlsTst\\_00041\]](#page-26-4)

[\[SWS\\_FlsTst\\_00077\]](#page-33-2) [\[SWS\\_FlsTst\\_00078\]](#page-33-3)

[\[SWS\\_FlsTst\\_00054\]](#page-28-4) [\[SWS\\_FlsTst\\_00055\]](#page-29-5) [\[SWS\\_FlsTst\\_00056\]](#page-29-3) [\[SWS\\_FlsTst\\_00057\]](#page-29-6) [\[SWS\\_FlsTst\\_00058\]](#page-29-7) [\[SWS\\_FlsTst\\_00059\]](#page-29-4) [\[SWS\\_FlsTst\\_00115\]](#page-29-0) [\[SWS\\_FlsTst\\_00116\]](#page-29-1)

[\[SWS\\_FlsTst\\_00042\]](#page-27-2) [\[SWS\\_FlsTst\\_00043\]](#page-27-5) [\[SWS\\_FlsTst\\_00093\]](#page-27-4) [\[SWS\\_FlsTst\\_00112\]](#page-27-3) [\[SWS\\_FlsTst\\_00113\]](#page-28-5) [\[SWS\\_FlsTst\\_00114\]](#page-28-2)

[\[SWS\\_FlsTst\\_00034\]](#page-25-2) [\[SWS\\_FlsTst\\_00036\]](#page-25-3) [\[SWS\\_FlsTst\\_00037\]](#page-25-4) [\[SWS\\_FlsTst\\_00088\]](#page-25-5)

[\[SWS\\_FlsTst\\_00035\]](#page-25-6) [\[SWS\\_FlsTst\\_00038\]](#page-26-5) [\[SWS\\_FlsTst\\_00039\]](#page-26-6) [\[SWS\\_FlsTst\\_00089\]](#page-26-1)

[\[SWS\\_FlsTst\\_00030\]](#page-24-2) [\[SWS\\_FlsTst\\_00031\]](#page-24-3)

[\[SWS\\_FlsTst\\_00033\]](#page-24-1) [\[SWS\\_FlsTst\\_00050\]](#page-23-3) [\[SWS\\_FlsTst\\_00051\]](#page-24-5) [\[SWS\\_FlsTst\\_00137\]](#page-14-6) [\[SWS\\_FlsTst\\_00143\]](#page-15-0) [\[SWS\\_FlsTst\\_00149\]](#page-23-4)

[\[SWS\\_FlsTst\\_00060\]](#page-30-2) [\[SWS\\_FlsTst\\_00061\]](#page-30-5)

[\[SWS\\_FlsTst\\_00153\]](#page-19-4) [\[SWS\\_FlsTst\\_00154\]](#page-20-2)

[\[SWS\\_FlsTst\\_00040\]](#page-26-3) [\[SWS\\_FlsTst\\_00042\]](#page-27-2) [\[SWS\\_FlsTst\\_00054\]](#page-28-4) [\[SWS\\_FlsTst\\_00057\]](#page-29-6) [\[SWS\\_FlsTst\\_00060\]](#page-30-2) [\[SWS\\_FlsTst\\_00072\]](#page-32-5) [\[SWS\\_FlsTst\\_00073\]](#page-33-4) [\[SWS\\_FlsTst\\_00077\]](#page-33-2)

[\[SWS\\_FlsTst\\_00017\]](#page-22-2) [\[SWS\\_FlsTst\\_00020\]](#page-22-4)

[\[SWS\\_FlsTst\\_00027\]](#page-23-2) [\[SWS\\_FlsTst\\_00028\]](#page-23-5)

[\[SWS\\_FlsTst\\_00025\]](#page-22-3) [\[SWS\\_FlsTst\\_00033\]](#page-24-1)

[\[SWS\\_FlsTst\\_00091\]](#page-26-2)

[\[SWS\\_FlsTst\\_00032\]](#page-24-4)

[\[SWS\\_FlsTst\\_00062\]](#page-30-4)

[\[SWS\\_FlsTst\\_00065\]](#page-31-6)

[\[SWS\\_FlsTst\\_00155\]](#page-21-3)

[\[SWS\\_FlsTst\\_00112\]](#page-27-3)

[\[SWS\\_FlsTst\\_00022\]](#page-22-5)

[\[SWS\\_FlsTst\\_00039\]](#page-26-6)

4

<span id="page-13-14"></span>**[SRS\_FlsTst\_14224]** ECC Circuitry shall be tested [\[SWS\\_FlsTst\\_00063\]](#page-30-3) [\[SWS\\_FlsTst\\_00064\]](#page-30-6)

**Requirement Description Satisfied by**

be provided by a notification

finalized test shall be provided

<span id="page-13-10"></span>**[SRS\_FlsTst\_14211]** Flash test execution status shall be available

<span id="page-13-15"></span>**[SRS\_FlsTst\_14212]** Flash test execution completion shall

<span id="page-13-12"></span>**[SRS\_FlsTst\_14213]** Calculation signature/checksum of a

<span id="page-13-11"></span>**[SRS\_FlsTst\_14214]** Service for Flash test execution result shall be provided.

<span id="page-13-7"></span>**[SRS\_FlsTst\_14215]** Suspend Flash test execution shall be possible

<span id="page-13-8"></span>**[SRS\_FlsTst\_14216]** Flash test execution shall be resumed when suspended

<span id="page-13-6"></span>**[SRS\_FlsTst\_14217]** Flash test execution shall be stopped when wanted

<span id="page-13-0"></span>**[SRS\_FlsTst\_14219]** Foreground Flash test shall be available

<span id="page-13-13"></span>**[SRS\_FlsTst\_14223]** Flash Test Error details shall be reported

<span id="page-13-9"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-13-1"></span>**[SRS\_FlsTst\_14225]** Each Flash test Interval shall have an Identifier

<span id="page-13-2"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-13-3"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

<span id="page-13-5"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

error detection

<span id="page-13-4"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

AUTOSAR Basic Software shall implement notification mechanisms of

drivers and handlers

interface for initialization

the configured resources

interface for de-initialization

specific behavior after a development

**Table 6.1: RequirementsTracing**

14 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

mechanism

<span id="page-14-3"></span>**7 Functional specification**

ground and foreground mode separately.c*()*

ground and foreground mode.c*[\(SRS\\_FlsTst\\_14219\)](#page-13-0)*

<span id="page-14-6"></span>**[SWS\_FlsTst\_00137]** dThe Flash test module provides test execution services in back-

<span id="page-14-0"></span>**[SWS\_FlsTst\_00138]** dThe memory blocks to be tested shall be configurable for back-

<span id="page-14-5"></span>**[SWS\_FlsTst\_00139]** dIn background mode the test blocks shall be tested in the same order they are configured in configuration structure. When all blocks are tested, one test interval is completed. In background testing the partial tests shall be triggered via

**Figure 7.1: Background Test: Test Interval**

<span id="page-14-1"></span>**[SWS\_FlsTst\_00140]** dThe length of a partial test is defined by the number of tested cells, which shall be tested in one scheduled task. (see [\[ECUC\\_FlsTst\\_00161\]](#page-43-1)). The

Note: The partial test can be interrupted by a higher priority task at any time, because the Flash test does not require atomic sequences. It is the responsibility of the user to ensure that the interruptible partial test is finished before the scheduler interval is

<span id="page-14-2"></span>**[SWS\_FlsTst\_00142]** dA background test shall be aborted or suspended via the API services FlsTst\_Abort() or FlsTst\_Suspended(). The maximum latency time until the API call request is processed, shall be configurable (see [\[ECUC\\_FlsTst\\_00120\]](#page-43-2)).c*()*

**[SWS\_FlsTst\_00156]** dEach Flash test Interval shall have an Identifier, which shall be

15 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

incremented by each start of a new test interval in background mode.c*()*

required time for a partial test without interruption is defined as "Test time".c*()*

FlsTst\_MainFunction (see [\[SWS\\_FlsTst\\_00066\]](#page-31-2)).c*[\(SRS\\_FlsTst\\_14209\)](#page-12-1)*

<span id="page-14-4"></span>**7.1 General behavior**

started(See Figure [7.2\)](#page-15-2).

<span id="page-15-2"></span>**Figure 7.2: Background Test: Test Process**

The Flash test driver states in background mode are described in Figure [7.3.](#page-15-3) The

<span id="page-15-3"></span>**Figure 7.3: State Diagram - Background mode**

<span id="page-15-0"></span>**[SWS\_FlsTst\_00143]** dForeground tests are defined as synchronous tests which shall not be interrupted. The execution of Foreground tests is configurable (see

16 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

described states are driver states in background operation mode.

<span id="page-15-1"></span>**7.1.1 State Diagram**

[\[ECUC\\_FlsTst\\_00086\]](#page-47-0)) and can be called after module initialization at any time.c

Section "Error Handling" of the document [\[1\]](#page-9-3) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-16-0"></span>**[SWS\_FlsTst\_00007] Definiton of development errors in module FlsTst** d

Pointer is a NULL pointer FLSTST\_E\_PARAM\_POINTER 0x06

17 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

c*[\(SRS\\_BSW\\_00337,](#page-12-2) [SRS\\_BSW\\_00409,](#page-12-3) [SRS\\_BSW\\_00385\)](#page-12-4)*

*Type of error Related error code Error value* Failure within Flash Test execution state FLSTST\_E\_STATE\_FAILURE 0x01 API parameter out of specified range FLSTST\_E\_PARAM\_INVALID 0x02 API service used without module initialization FLSTST\_E\_UNINIT 0x03 Flash Test module is already initialized FLSTST\_E\_ALREADY\_INITIALIZED 0x04

FLSTST\_E\_INIT\_FAILED 0x05

*[\(SRS\\_FlsTst\\_14219\)](#page-13-0)*

BSW modules.

NOT a NULL pointer.

<span id="page-16-3"></span>**7.2.2 Runtime Errors**

<span id="page-16-4"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-16-5"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-16-1"></span>**7.2 Error Classification**

the respective subsections below.

For Variant PB: Configuration pointer is a NULL pointer. For Variant PC: Configuration pointer is

<span id="page-16-2"></span>**7.2.1 Development Errors**

in background mode is NOT OK (see

background mode are tested with the result OK.(see SWS\_FlsTst\_00161)

SWS\_FlsTst\_00167)

<span id="page-17-2"></span>**7.2.5 Extended Production Errors**

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous

<span id="page-17-3"></span>**7.3 Initialization Sequence**

Note: Refer to SWS\_BSWGeneral document [\[1\]](#page-9-3).

<span id="page-17-4"></span>**7.4 Version Check**

No requirement defined.

<span id="page-17-5"></span>**7.5 Debugging Support**

Error Name: FLSTST\_E\_FLSTST\_FAILURE Short Description: Failure detection in background mode

Long Description: This Extended Production Error shall be issued in case a failure is detected in background mode within a test interval.

<span id="page-17-1"></span>**[SWS\_FlsTst\_00011]** dThe function FlsTst\_Init shall be called first before calling any other Flash Test functions except the function FlsTst\_GetCurrentState. If this sequence is not respected, the error code FLSTST\_E\_UNINIT shall be reported to the Default

18 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

Error Tracer (if development error detection is enabled).c*[\(SRS\\_BSW\\_00406\)](#page-12-5)*

Fail At least one block within a test interval

Pass All blocks within a test interval in

<span id="page-17-0"></span>**[SWS\_FlsTst\_00168]** d

Detection Criteria:

c*()*

<span id="page-18-0"></span>**8 API specification**

This chapter lists data type definitions for the included variables and constants.

<span id="page-18-5"></span>**[SWS\_FlsTst\_00016] Definition of imported datatypes of module FlsTst** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-18-7"></span>**[SWS\_FlsTst\_00018] Definition of datatype FlsTst\_ConfigType** d

*Comment* implementation specific

<span id="page-18-6"></span>**[SWS\_FlsTst\_00048] Definition of datatype FlsTst\_StateType** d

*Description* This type of external data structure shall contain the initialization data for the Flash Test.

<span id="page-18-11"></span><span id="page-18-10"></span><span id="page-18-9"></span>FLSTST\_UNINIT 0x00 The Flash Test is not initialized or not usable. FLSTST\_INIT 0x01 The Flash Test is initialized and ready to be

<span id="page-18-12"></span>FLSTST\_RUNNING 0x02 The Flash Test is currently running.

<span id="page-18-13"></span>FLSTST\_ABORTED 0x03 The Flash Test is aborted. 5

19 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

started.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-18-8"></span>implementation specific *Type* –

<span id="page-18-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00304\)](#page-12-6)*

<span id="page-18-2"></span>**8.2 Type definitions**

<span id="page-18-3"></span>**8.2.1 FlsTst\_ConfigType**

*Kind* Structure

*Available via* FlsTst.h

<span id="page-18-4"></span>**8.2.2 FlsTst\_StateType**

*Name* FlsTst\_StateType *Kind* Enumeration

*Elements*

*Range*

*Name* FlsTst\_ConfigType

c*[\(SRS\\_BSW\\_00405,](#page-12-7) [SRS\\_BSW\\_00438\)](#page-12-8)*

waiting to start foreground mode test

<span id="page-19-5"></span>4

**[SWS\_FlsTst\_00049]** dFor the type FlsTst\_StateType, the enumeration value

<span id="page-19-7"></span>FLSTST\_NOT\_TESTED 0x00 There is no result available.

<span id="page-19-1"></span>**[SWS\_FlsTst\_00053]** dFor the type FlsTst\_TestResultFgndType, the enumeration

value FLSTST\_NOT\_TESTED shall be the default value after a reset.c*()*

0..<FlsTstTestIntervalIdEndValue>

*Comment* – *Description* Return type of API service FlsTst\_GetTestResultBgnd().

*Type* uint8, uint16, uint32

*Type* [FlsTst\\_TestResultType](#page-21-4)

<span id="page-19-4"></span>**[SWS\_FlsTst\_00153] Definition of datatype FlsTst\_TestResultBgndType** d

FLSTST\_OK 0x01 The last Flash Test has been tested with OK

FLSTST\_NOT\_OK 0x02 The last Flash Test has been tested with

*Comment* current value of FlsTstTestIntervalId, which is incremented by each

<span id="page-19-6"></span>new start of an test interval.

20 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

result.

NOT\_OK result.

<span id="page-19-0"></span>**[SWS\_FlsTst\_00052] Definition of datatype FlsTst\_TestResultFgndType** d

*Description* This is a state value returned by the API service FlsTst\_GetCurrentState().

FLSTST\_UNINIT shall be the default value after a reset.c*()*

*Description* Return type of API service FlsTst\_GetResultFgnd().

*Available via* FlsTst.h

<span id="page-19-2"></span>**8.2.3 FlsTst\_TestResultFgndType**

*Name* FlsTst\_TestResultFgndType

<span id="page-19-3"></span>**8.2.4 FlsTst\_TestResultBgndType**

*Name* FlsTst\_TestResultBgndType

result

*Kind* Structure

*Available via* FlsTst.h

c*[\(SRS\\_FlsTst\\_14225\)](#page-13-1)*

*Elements*

*Kind* Enumeration

*Available via* FlsTst.h

*Range*

c*()*

c*[\(SRS\\_BSW\\_00377\)](#page-12-9)*

FLSTST\_SUSPENDED 0x04 The Flash Test is waiting to be resumed or is

<span id="page-20-3"></span>– The range is dependent on the

number of Foreground Flash blocks defined in the configuration structure. The type shall be chosen depending on the MCU platform for best performance.

<span id="page-20-2"></span>**[SWS\_FlsTst\_00154]** dFor the type FlsTst\_TestResultBgndType, the enumeration value FLSTST\_RESULT\_NOT\_TESTED shall be the default value after a reset.c

*Description* This type specifies the identification (ID) for a Flash block to be tested in foreground mode, which

**[SWS\_FlsTst\_00100] Definition of datatype FlsTst\_BlockIdFgndType** d

*Basetype Variation*

is configured in the configuration structure.

**[SWS\_FlsTst\_00108] Definition of datatype FlsTst\_ErrorDetailsType** d

*Comment* implementation specific

*Description* This type shall specify implementation specific error information monitored in the Flash test

21 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

uint16 – uint32 –

uint8 –

*[\(SRS\\_FlsTst\\_14225\)](#page-13-1)*

*Kind* Type

*Available via* FlsTst.h

<span id="page-20-1"></span>**8.2.6 FlsTst\_ErrorDetailsType**

*Name* FlsTst\_ErrorDetailsType

module.

<span id="page-20-4"></span>implementation specific *Type* –

*Kind* Structure

*Available via* FlsTst.h

*Derived from*

c*()*

*Elements*

c*()*

<span id="page-20-0"></span>**8.2.5 FlsTst\_BlockIdFgndType**

*Name* FlsTst\_BlockIdFgndType

*Range* 0..<FlsTstBlock Number

Fgnd > -1

<span id="page-21-0"></span>**8.2.7 FlsTst\_TestSignatureFgndType**

*Name* FlsTst\_TestSignatureFgndType

<span id="page-21-1"></span>**8.2.8 FlsTst\_TestSignatureBgndType**

*Name* FlsTst\_TestSignatureBgndType

0..<FlsTstTestIntervalIdEndValue>

Implementation specific

FLSTST\_RESULT\_NOT\_

FLSTST\_RESULT\_NOT\_

*Description* Type for test signature in background mode.

*Type* uint8, uint16, uint32

*Type* uint8, uint16, uint32

**[SWS\_FlsTst\_00164] Definition of datatype FlsTst\_TestResultType** d

<span id="page-21-6"></span>implementation specific *Type* –

*Description* Type for test signature in foreground mode

*Kind* Structure

*Available via* FlsTst.h

*Kind* Structure

*Available via* FlsTst.h

<span id="page-21-2"></span>**8.2.9 FlsTst\_TestResultType**

*Name* FlsTst\_TestResultType

TESTED

OK

*Kind* Enumeration

*Description* – *Available via* FlsTst.h

c*[\(SRS\\_FlsTst\\_14225\)](#page-13-1)*

*Elements*

*Elements*

*Range*

c*()*

c*()*

**[SWS\_FlsTst\_00109] Definition of datatype FlsTst\_TestSignatureFgndType** d

*Comment* Implementation specific type

<span id="page-21-3"></span>**[SWS\_FlsTst\_00155] Definition of datatype FlsTst\_TestSignatureBgndType** d

*Comment* current value of FlsTstTestIntervalId, which is incremented by each

*Comment* It represents the signature value of the last completed test interval.

Value might be generated from several block signatures.

<span id="page-21-4"></span>0x00 There is no test result available.

with OK result

0x02 The last Flash Test interval has been tested with NOT-OK result.

FLSTST\_RESULT\_OK 0x01 The last Flash Test interval has been tested

22 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-21-5"></span>new start of an test interval.

<span id="page-22-0"></span>**8.3 Function definitions**

*Service Name* FlsTst\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

*[SPAL\\_12057\)](#page-13-2)*

*[\(SRS\\_SPAL\\_12125\)](#page-13-3)*

*Syntax* void FlsTst\_Init (

)

*Description* Service for Flash Test initialization.

c*[\(SRS\\_BSW\\_00101,](#page-12-10) [SRS\\_SPAL\\_12057\)](#page-13-2)*

*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_SPAL\\_12448\)](#page-13-4)*

DeInit call is made before calling FlsTst\_Init again.

<span id="page-22-1"></span>**8.3.1 FlsTst\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-22-2"></span>**[SWS\_FlsTst\_00017] Definition of API function FlsTst\_Init** d

*Parameters (in)* ConfigPtr Pointer to configuration set

[const FlsTst\\_ConfigType\\*](#page-18-8) ConfigPtr

<span id="page-22-4"></span>**[SWS\_FlsTst\_00020]** dThe function FlsTst\_Init shall initialize all Flash Test relevant registers and global variables and change the execution state to FLSTST\_INIT.c*[\(SRS\\_-](#page-13-2)*

<span id="page-22-5"></span>**[SWS\_FlsTst\_00022]** dThe function FlsTst\_Init shall only initialize the configured resources and shall not touch resources that are not configured in the configuration file.c

<span id="page-22-3"></span>**[SWS\_FlsTst\_00025]** dIf development error detection is enabled, calling the routine Fls Tst\_Init while the Flash Test driver is already initialized shall cause development error FLSTST\_E\_ALREADY\_INITIALIZED. The function shall be left without any action.c

Note: The FlsTst\_Init function shall be called only once after a reset, unless an FlsTst\_

23 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-23-0"></span>**8.3.2 FlsTst\_DeInit**

*Service Name* FlsTst\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

state to FLSTST\_UNINIT.c*()*

<span id="page-23-1"></span>**8.3.3 FlsTst\_StartFgnd**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

c*[\(SRS\\_FlsTst\\_14219\)](#page-13-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* FlsTst\_StartFgnd

*Syntax* Std\_ReturnType FlsTst\_StartFgnd (

*Description* Service for executing foreground Flash Test.

ground mode Flash Test operation.c*[\(SRS\\_FlsTst\\_14219\)](#page-13-0)*

)

*[12163\)](#page-13-5)*

*Syntax* void FlsTst\_DeInit (

void )

*Description* Service for Flash Test De-Initialization.

c*[\(SRS\\_BSW\\_00336,](#page-12-12) [SRS\\_SPAL\\_12163\)](#page-13-5)*

<span id="page-23-2"></span>**[SWS\_FlsTst\_00027] Definition of API function FlsTst\_DeInit** d

<span id="page-23-5"></span>**[SWS\_FlsTst\_00028]** dThe function FlsTst\_DeInit shall de-initialize all Flash Test relevant registers and global variables that were initialized by FlsTst\_Init.c*[\(SRS\\_SPAL\\_-](#page-13-5)*

**[SWS\_FlsTst\_00029]** dThe function FlsTst\_DeInit shall set the Flash Test module

<span id="page-23-4"></span>**[SWS\_FlsTst\_00149] Definition of API function FlsTst\_StartFgnd** d

*Return value* Std\_ReturnType E\_OK: Foreground test processed

[FlsTst\\_BlockIdFgndType](#page-20-3) FgndBlockId

*Parameters (in)* FgndBlockId Number of the foreground test to be executed. This is dependent

<span id="page-23-3"></span>**[SWS\_FlsTst\_00050]** dThe function FlsTst\_StartFgnd is only applicable for Fore-

24 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

on configuration.

E\_NOT\_OK: Foreground test not accepted

<span id="page-24-5"></span>**[SWS\_FlsTst\_00051]** dThe function FlsTst\_StartFgnd shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_StartFgndApi.c*[\(SRS\\_FlsTst\\_-](#page-13-0)*

<span id="page-24-1"></span>**[SWS\_FlsTst\_00033]** dIf development error detection is enabled and the parameter FgndBlockId is out of range, the DET error value FLSTST\_E\_PARAM\_INVALID shall be raised and the function shall return without any action with return value E\_NOT\_ OK.c*[\(SRS\\_BSW\\_00323,](#page-12-13) [SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_SPAL\\_12448,](#page-13-4) [SRS\\_FlsTst\\_14219\)](#page-13-0)*

<span id="page-24-3"></span>**[SWS\_FlsTst\_00031]** dThis function shall abort Flash test background operation and set the state to FLSTST\_ABORTED. When the FlsTst\_Abort function is called, FlsTst\_ MainFunction shall finish the current atomic sequence it is running.c*[\(SRS\\_FlsTst\\_-](#page-13-6)*

<span id="page-24-4"></span>**[SWS\_FlsTst\_00032]** dAfter an FlsTst\_Abort call, FlsTst\_MainFunction shall not begin testing again when called by the scheduler until after a complete re-initialization of the

25 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-24-2"></span>**[SWS\_FlsTst\_00030] Definition of API function FlsTst\_Abort** d

*[14219\)](#page-13-0)*

<span id="page-24-0"></span>**8.3.4 FlsTst\_Abort**

*Service Name* FlsTst\_Abort

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

c*[\(SRS\\_FlsTst\\_14217\)](#page-13-6)*

*[14217\)](#page-13-6)*

*Syntax* void FlsTst\_Abort (

void )

*Description* Service for aborting the Flash Test.

Flash test module.c*[\(SRS\\_FlsTst\\_14217\)](#page-13-6)*

<span id="page-25-0"></span>**8.3.5 FlsTst\_Suspend**

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

c*[\(SRS\\_FlsTst\\_14215\)](#page-13-7)*

*[FlsTst\\_14215\)](#page-13-7)*

<span id="page-25-1"></span>**8.3.6 FlsTst\_Resume**

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FlsTst.h

c*[\(SRS\\_FlsTst\\_14216\)](#page-13-8)*

*Service Name* FlsTst\_Resume

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FlsTst\_Resume (

void )

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* FlsTst\_Suspend

*Syntax* void FlsTst\_Suspend (

void )

mode Flash Test operation.c*[\(SRS\\_FlsTst\\_14215\)](#page-13-7)*

or FLSTST\_INIT.c*[\(SRS\\_FlsTst\\_14215\)](#page-13-7)*

<span id="page-25-2"></span>**[SWS\_FlsTst\_00034] Definition of API function FlsTst\_Suspend** d

*Description* Service for suspending current operation of the Flash Test, until FlsTst\_Resume is called.

<span id="page-25-3"></span>**[SWS\_FlsTst\_00036]** dThe function FlsTst\_Suspend is only applicable for Background

<span id="page-25-4"></span>**[SWS\_FlsTst\_00037]** dThe function FlsTst\_Suspend shall set the Flash Test execution state to FLSTST\_SUSPENDED in case the execution state was FLSTST\_RUNNING

<span id="page-25-5"></span>**[SWS\_FlsTst\_00088]** dThe function FlsTst\_Suspend shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_SuspendResumeApi.c*[\(SRS\\_-](#page-13-7)*

<span id="page-25-6"></span>**[SWS\_FlsTst\_00035] Definition of API function FlsTst\_Resume** d

*Description* Service for continuing the Flash Test at the point it was suspended.

26 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-26-5"></span>**[SWS\_FlsTst\_00038]** dThe function FlsTst\_Resume shall change the execution state to FLSTST\_RUNNING when commanded to continue and the current execution state

<span id="page-26-6"></span>**[SWS\_FlsTst\_00039]** dIf development error detection is enabled and the execution state of the Flash Test module is not FLSTST\_SUSPENDED, the Flash Test module shall report the error value FLSTST\_E\_STATE\_FAILURE to the DET, and then imme-

**[SWS\_FlsTst\_00162]** dThe function FlsTst\_Resume is only applicable for Background

<span id="page-26-1"></span>**[SWS\_FlsTst\_00089]** dThe function FlsTst\_Resume shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_SuspendResumeApi.c*[\(SRS\\_-](#page-12-11)*

<span id="page-26-3"></span>**[SWS\_FlsTst\_00040] Definition of API function FlsTst\_GetCurrentState** d

*Return value* [FlsTst\\_StateType](#page-18-9) [FLSTST\\_UNINIT](#page-18-10) The Flash Test is not initialized or not usable.

started.

<span id="page-26-4"></span>**[SWS\_FlsTst\_00041]** dThe function FlsTst\_GetCurrentState shall return the current

<span id="page-26-2"></span>**[SWS\_FlsTst\_00091]** dThe function FlsTst\_GetCurrentState shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_GetCurrentStateApi.c

27 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

[FLSTST\\_INIT](#page-18-11) The Flash Test is initialized and ready to be

[FLSTST\\_SUSPENDED](#page-19-5) The Flash Test is waiting to be resumed or

[FLSTST\\_RUNNING](#page-18-12) The Flash Test is currently running. [FLSTST\\_ABORTED](#page-18-13) The Flash Test is aborted.

is waiting to start forground mode test

*Syntax* [FlsTst\\_StateType](#page-18-9) FlsTst\_GetCurrentState (

*Description* Service returns the current Flash Test exection state.

void )

diately return from the function.c*[\(SRS\\_SPAL\\_12448,](#page-13-4) [SRS\\_FlsTst\\_14216\)](#page-13-8)*

is FLSTST\_SUSPENDED.c*[\(SRS\\_FlsTst\\_14216\)](#page-13-8)*

mode Flash Test operation.c*()*

*[BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14216\)](#page-13-8)*

<span id="page-26-0"></span>**8.3.7 FlsTst\_GetCurrentState**

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

c*[\(SRS\\_SPAL\\_00157,](#page-13-9) [SRS\\_FlsTst\\_14211\)](#page-13-10)*

*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14211\)](#page-13-10)*

Flash Test execution state.c*[\(SRS\\_FlsTst\\_14211\)](#page-13-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* FlsTst\_GetCurrentState

<span id="page-27-0"></span>**8.3.8 FlsTst\_GetTestResultBgnd**

*Service Name* FlsTst\_GetTestResultBgnd

*Service ID [hex]* 0x07

*Available via* FlsTst.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Return value* [FlsTst\\_TestResultBgnd](#page-19-6)

[Type](#page-19-6)

Api.c*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14214\)](#page-13-11)*

<span id="page-27-1"></span>**8.3.9 FlsTst\_GetTestResultFgnd**

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

*Return value* [FlsTst\\_TestResultFgnd](#page-19-7)

[Type](#page-19-7)

*Description* Service returns the Foreground Flash Test result.

c*[\(SRS\\_BSW\\_00339,](#page-12-14) [SRS\\_SPAL\\_00157,](#page-13-9) [SRS\\_FlsTst\\_14214\)](#page-13-11)*

*Service Name* FlsTst\_GetTestResultFgnd

void )

*Description* Service returns the Background Flash Test result.

c*[\(SRS\\_BSW\\_00339,](#page-12-14) [SRS\\_SPAL\\_00157,](#page-13-9) [SRS\\_FlsTst\\_14214\)](#page-13-11)*

void )

<span id="page-27-2"></span>**[SWS\_FlsTst\_00042] Definition of API function FlsTst\_GetTestResultBgnd** d

See type definition

<span id="page-27-5"></span>**[SWS\_FlsTst\_00043]** dThe function FlsTst\_GetTestResultBgnd shall return the Flash

<span id="page-27-4"></span>**[SWS\_FlsTst\_00093]** dThe function FlsTst\_GetTestResultBgnd shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_GetTestResultBgnd

test result and Test Interval Id of the last background test.c*[\(SRS\\_FlsTst\\_14214\)](#page-13-11)*

<span id="page-27-3"></span>**[SWS\_FlsTst\_00112] Definition of API function FlsTst\_GetTestResultFgnd** d

See type definition

28 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Syntax* [FlsTst\\_TestResultFgndType](#page-19-7) FlsTst\_GetTestResultFgnd (

*Syntax* [FlsTst\\_TestResultBgndType](#page-19-6) FlsTst\_GetTestResultBgnd (

<span id="page-28-5"></span>**[SWS\_FlsTst\_00113]** dThe function FlsTst\_GetTestResultFgnd shall return the Flash

<span id="page-28-2"></span>**[SWS\_FlsTst\_00114]** dThe function FlsTst\_GetTestResultFgnd shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_GetTestResultFgnd

<span id="page-28-3"></span>**[SWS\_FlsTst\_00044] Definition of API function FlsTst\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-28-4"></span>**[SWS\_FlsTst\_00054] Definition of API function FlsTst\_GetTestSignatureBgnd** d

See type definition

29 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

*Syntax* [FlsTst\\_TestSignatureBgndType](#page-21-5) FlsTst\_GetTestSignatureBgnd (

test result of the last foreground test.c*[\(SRS\\_FlsTst\\_14214\)](#page-13-11)*

Api.c*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14214\)](#page-13-11)*

*Syntax* void FlsTst\_GetVersionInfo (

*Description* Service returns the version information of this module.

)

c*[\(SRS\\_BSW\\_00407,](#page-12-15) [SRS\\_BSW\\_00411\)](#page-12-16)*

<span id="page-28-1"></span>**8.3.11 FlsTst\_GetTestSignatureBgnd**

*Service Name* FlsTst\_GetTestSignatureBgnd

void )

[BgndType](#page-21-5)

c*[\(SRS\\_FlsTst\\_14213,](#page-13-12) [SRS\\_SPAL\\_00157\)](#page-13-9)*

*Description* Service returns the Flash Test result in background mode.

<span id="page-28-0"></span>**8.3.10 FlsTst\_GetVersionInfo**

*Service ID [hex]* 0x08

*Return value* None

*Available via* FlsTst.h

*Service ID [hex]* 0x09

*Available via* FlsTst.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Return value* [FlsTst\\_TestSignature](#page-21-5)

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* FlsTst\_GetVersionInfo

<span id="page-29-5"></span>**[SWS\_FlsTst\_00055]** dThe function FlsTst\_GetTestSignatureBgnd shall return the

<span id="page-29-3"></span>**[SWS\_FlsTst\_00056]** dThe function FlsTst\_GetTestSignatureBgnd shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_GetTestSignature

<span id="page-29-0"></span>**[SWS\_FlsTst\_00115]** dIf no signature is available, the function FlsTst\_GetTestSigna-

<span id="page-29-6"></span>**[SWS\_FlsTst\_00057] Definition of API function FlsTst\_GetTestSignatureFgnd** d

See type definition

<span id="page-29-7"></span>**[SWS\_FlsTst\_00058]** dThe function FlsTst\_GetTestSignatureFgnd shall return the sig-

<span id="page-29-4"></span>**[SWS\_FlsTst\_00059]** dThe function FlsTst\_GetTestSignatureFgnd shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_GetTestSignature

<span id="page-29-1"></span>**[SWS\_FlsTst\_00116]** dIf no signature is available, the function FlsTst\_GetTestSigna-

30 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

tureFgnd shall return the default signature value "0x0".c*[\(SRS\\_FlsTst\\_14213\)](#page-13-12)*

signature and Test Interval Id of the last background test.c*[\(SRS\\_FlsTst\\_14213\)](#page-13-12)*

tureBgnd shall return the default signature value "0x0".c*[\(SRS\\_FlsTst\\_14213\)](#page-13-12)*

*Syntax* [FlsTst\\_TestSignatureFgndType](#page-21-6) FlsTst\_GetTestSignatureFgnd (

BgndApi.c*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14213\)](#page-13-12)*

<span id="page-29-2"></span>**8.3.12 FlsTst\_GetTestSignatureFgnd**

*Service Name* FlsTst\_GetTestSignatureFgnd

*Service ID [hex]* 0x0a

*Available via* FlsTst.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Return value* [FlsTst\\_TestSignature](#page-21-6)

void )

[FgndType](#page-21-6)

c*[\(SRS\\_FlsTst\\_14213,](#page-13-12) [SRS\\_SPAL\\_00157\)](#page-13-9)*

*Description* Service returns the Flash Test result in foreground mode.

nature of the last foreground test.c*[\(SRS\\_FlsTst\\_14213\)](#page-13-12)*

FgndApi.c*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14213\)](#page-13-12)*

<span id="page-30-0"></span>**8.3.13 FlsTst\_GetErrorDetails**

*Service ID [hex]* 0x0b

*Available via* FlsTst.h

<span id="page-30-1"></span>**8.3.14 FlsTst\_TestEcc**

*Service ID [hex]* 0x0c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* FlsTst.h

circuitry.c*[\(SRS\\_FlsTst\\_14224\)](#page-13-14)*

*Service Name* FlsTst\_TestEcc

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*[\(SRS\\_BSW\\_00386,](#page-12-11) [SRS\\_FlsTst\\_14223\)](#page-13-13)*

*Syntax* Std\_ReturnType FlsTst\_TestEcc ( void )

*Return value* Std\_ReturnType see type definition

such functionality.

c*[\(SRS\\_BSW\\_00357,](#page-12-17) [SRS\\_FlsTst\\_14224\)](#page-13-14)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service Name* FlsTst\_GetErrorDetails

void )

*Return value* [FlsTst\\_ErrorDetailsType](#page-20-4) See type definition

*Description* Service returns error detais monitored from the Flash module.

c*[\(SRS\\_BSW\\_00339,](#page-12-14) [SRS\\_SPAL\\_00157,](#page-13-9) [SRS\\_FlsTst\\_14223\)](#page-13-13)*

tails monitored from the Flash Test driver.c*[\(SRS\\_FlsTst\\_14223\)](#page-13-13)*

<span id="page-30-3"></span>**[SWS\_FlsTst\_00063] Definition of API function FlsTst\_TestEcc** d

<span id="page-30-5"></span>**[SWS\_FlsTst\_00061]** dThe function FlsTst\_GetErrorDetails shall return the error de-

<span id="page-30-4"></span>**[SWS\_FlsTst\_00062]** dThe function FlsTst\_GetErrorDetails shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_GetErrorDetailsApi.c

*Description* Service executes a test of ECC hardware. This is only applicable in case the hardware provices

<span id="page-30-6"></span>**[SWS\_FlsTst\_00064]** dThe function FlsTst\_TestEcc shall execute a test of the ECC

31 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-30-2"></span>**[SWS\_FlsTst\_00060] Definition of API function FlsTst\_GetErrorDetails** d

*Syntax* [FlsTst\\_ErrorDetailsType](#page-20-4) FlsTst\_GetErrorDetails (

<span id="page-31-6"></span>**[SWS\_FlsTst\_00065]** dThe function FlsTst\_TestEcc shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_TestEccApi.c*[\(SRS\\_BSW\\_00386,](#page-12-11)*

Since the Flash Test is a driver module, it does not provide any callback functions for

<span id="page-31-2"></span>**[SWS\_FlsTst\_00066] Definition of scheduled function FlsTst\_MainFunction** d

**[SWS\_FlsTst\_00067]** dThe function FlsTst\_MainFunction shall test the defined flash blocks in background mode, starting with the first flash block in the FlsTstConfig

**[SWS\_FlsTst\_00068]** dThe function FlsTst\_MainFunction shall set the Flash Test execution state from FLSTST\_INIT to FLSTST\_RUNNING when calling the function the

**[SWS\_FlsTst\_00069]** dWhen FlsTstTestResultSignature is true, the function FlsTst\_ MainFunction shall provide the test signatures of all blocks within a test interval.c*()*

<span id="page-31-0"></span>**[SWS\_FlsTst\_00161]** dWhen FlsTstTestResultSignature is disabled, the function Fls Tst\_MainFunction shall set the overall result status for a test interval to FLSTST\_RE-SULT\_OK if all blocks are tested with result status OK. Additionally the DEM FLSTST\_

<span id="page-31-1"></span>**[SWS\_FlsTst\_00167]** dWhen FlsTstTestResultSignature is disabled, the function Fls Tst\_MainFunction shall set the overall result status for a test interval to FLSTST\_RE-SULT\_NOT\_OK if at least one block test result is not ok regardless whether all blocks are already tested or not. Additionally the DEM FLSTST\_E\_FLSTST\_FAILURE shall

32 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

E\_FLSTST\_FAILURE shall be triggered with the detection criteria "Pass".c*()*

*[SRS\\_FlsTst\\_14224\)](#page-13-14)*

lower layer modules.

<span id="page-31-3"></span>**8.4 Callback notifications**

<span id="page-31-4"></span>**8.5 Scheduled functions**

*Service Name* FlsTst\_MainFunction

*Syntax* void FlsTst\_MainFunction ( void )

c*[\(SRS\\_FlsTst\\_14208,](#page-12-18) [SRS\\_FlsTst\\_14209\)](#page-12-1)*

be triggered with the detection criteria "Fail".c*()*

*Description* Service for executing the Flash Test in background mode.

first time after initialization or after a complete test interval.c*()*

<span id="page-31-5"></span>**8.5.1 FlsTst\_MainFunction**

*Service ID [hex]* 0x0d

Params.c*()*

*Available via* SchM\_FlsTst.h

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

**[SWS\_FlsTst\_00070]** dAfter the function FlsTst\_MainFunction has completed testing all flash blocks, the next call of the function FlsTst\_MainFunction shall restart the test

<span id="page-32-0"></span>**[SWS\_FlsTst\_00071]** dThe function FlsTst\_MainFunction shall test a defined number of flash cells within one call. The defined number is specified by configuration (see

<span id="page-32-1"></span>**[SWS\_FlsTst\_00117]** dThe function FlsTst\_MainFunction shall test a defined number of flash cells without checking user request for Abort or Suspend. The defined number

**[SWS\_FlsTst\_00121]** dThe function FlsTst\_MainFunction shall increment the Test Interval Id by 1 before start of a new test interval. The first test interval shall have the Test Interval Id = "0". If the end value = FlsTstIntervalIdEndValue is reached, Test Interval Id shall start with value "0" again. The value shall be provided as part of the return

This chapter defines all interfaces that are required to fulfill the core functionality of the

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

This chapter defines all interfaces that are required to fulfill an optional functionality of

33 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-32-5"></span>**[SWS\_FlsTst\_00072] Definition of mandatory interfaces in module FlsTst** d

values of FlsTst\_GetTestResultBgnd and FlsTst\_GetTestSignatureBgnd.c*()*

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

[\[ECUC\\_FlsTst\\_00161\]](#page-43-1)).c*[\(SRS\\_FlsTst\\_14208,](#page-12-18) [SRS\\_FlsTst\\_14209\)](#page-12-1)*

is specified by configuration (see [\[ECUC\\_FlsTst\\_00120\]](#page-43-2)).c*()*

from the beginning.c*()*

<span id="page-32-2"></span>**8.6 Expected interfaces**

<span id="page-32-3"></span>**8.6.1 Mandatory Interfaces**

c*[\(SRS\\_SPAL\\_00157\)](#page-13-9)*

the module.

<span id="page-32-4"></span>**8.6.2 Optional Interfaces**

module.

<span id="page-33-4"></span>**[SWS\_FlsTst\_00073] Definition of optional interfaces in module FlsTst** d

Det\_ReportError Det.h Service to report development errors.

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of these kinds of inter-

**[SWS\_FlsTst\_00074]** dThe callback notifications shall be configurable as function

**[SWS\_FlsTst\_00075]** dThe callback notifications shall have no parameters and no

**[SWS\_FlsTst\_00076]** dIf a callback notification is configured as null pointer, the Flash

<span id="page-33-2"></span>**[SWS\_FlsTst\_00077] Definition of API function FlsTst\_TestCompletedNotifica-**

*Description* The function FlsTst\_TestCompleted shall be called every time when a complete test cycle had

<span id="page-33-3"></span>**[SWS\_FlsTst\_00078]** dThe Flash Test module shall call the callback notification Fls Tst\_TestCompleted every time when it has tested a complete test cycle of a flash test

34 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

pointers within the initialization data structure (FlsTst\_ConfigType).c*()*

*API Function Header File Description*

faces are not fixed because they are configurable.

Test module shall not execute the callback.c*()*

<span id="page-33-1"></span>**8.6.3.1 FlsTst\_TestCompleted Notification**

*Service Name* FlsTst\_TestCompletedNotification

*Service ID [hex]* 0x0e

*Available via* FlsTst.h

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

void )

been tested.

c*[\(SRS\\_SPAL\\_00157,](#page-13-9) [SRS\\_FlsTst\\_14212\)](#page-13-15)*

in background mode.c*[\(SRS\\_FlsTst\\_14212\)](#page-13-15)*

*Syntax* void FlsTst\_TestCompletedNotification (

c*[\(SRS\\_SPAL\\_00157\)](#page-13-9)*

return value.c*()*

**tion** d

<span id="page-33-0"></span>**8.6.3 Configurable interfaces**

**[SWS\_FlsTst\_00159]** dThe call of function FlsTst\_TestCompleted shall be pre compile time configurable On/Off by the configuration parameter FlsTstTestCompletedNotifica-

35 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

tionSupported.c*()*

FlsTst

«module» FlsTst

<span id="page-35-0"></span>**9 Sequence diagrams**

- 

 - 

 - --

FlsTst User «module»

FlsTst\_Init(ConfigPtr) FlsTst\_Init()

**Figure 9.1: Flash test driver initialization**

FlsTst\_DeInit() FlsTst\_DeInit()

**Figure 9.2: Flash test driver de-initialization**

36 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

 - 

 - - 

<span id="page-35-1"></span>**9.1 Initialization**

<span id="page-35-2"></span>**9.2 De-initialization**

FlsTst User

- 

 - 

 - - --

BSW Scheduler

<span id="page-36-0"></span>**9.3 Background Test**

<span id="page-36-1"></span>**9.3.1 Test Result Calculation within Flash test driver**

FlsTst User «module»

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_GetTestResultBgnd(FlsTst\_TestResultBgndType)

FlsTst\_GetTestResultBgnd()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_GetResource()

FlsTest\_GetResource()

FlsTst\_FreeResource() FlsTst\_FreeResource() loop(background test)

-- 

**Figure 9.3: Background Test – Test result calculation in Flash test driver**

37 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

 

 

 

 

[running]:FlsTst\_MainFunction()

[running]:FlsTst\_MainFunction()

FlsTst

-- 

-- 

-- 

BSW Scheduler

<span id="page-37-0"></span>**9.3.2 Test signature provided to caller**

FlsTst\_GetTestSignature()

FlsTst\_GetTestSignature()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_GetResource()

FlsTst\_FreeResource() FlsTst\_FreeResource()

FlsTst\_GetResource()

FlsTst\_Init()

FlsTst\_Init()

FlsTst User

loop (background test)

**Figure 9.4: Background Test – Test signature provided to caller**

38 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

«module» FlsTst

> --

--

-- 

--

 

FlsTst\_MainFunction()

 

 

 

[running]:FlsTst\_MainFunction()

BSW Scheduler

<span id="page-38-0"></span>**9.4 Suspend and Resume Background Testing**

FlsTst User «module»

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_Suspend() FlsTst\_Suspend()

FlsTst\_Resume()

FlsTst\_Resume()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetResource()

FlsTst\_GetResource()

loop (background test)

FlsTst

-- 

--

-- 

--

> --

-- 

**Figure 9.5: Suspend and Resume Background Testing**

39 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

 

FlsTst\_MainFunction()

 

 

 

 

[running]:FlsTst\_MainFunction()

BSW Scheduler

<span id="page-39-0"></span>**9.5 Foreground Task interrupts Background Task**

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_Start() FlsTst\_Start()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetCurrentState(FlsTst\_StateType) FlsTst\_GetCurrentState(): FLSTST\_RUNNING

FlsTst\_GetResource()

FlsTst\_GetResource()

Higher priority interruption()

Higher priority interruption()

«module» FlsTst

**Figure 9.6: Foreground task interrupts Background Task**

40 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

-- 

--

> --

 

 

 

FlsTst\_MainFunction()

FlsTst\_MainFunction()

FlsTst User

<span id="page-40-0"></span>**10 Configuration specification**

Label Description

Label Description

class Post Build or not

specification.

<span id="page-40-3"></span>**10.2.1 Variants**

See [\[1\]](#page-9-3) for definition of variants.

Label Description

is required.

Link time or not

<span id="page-40-1"></span>**10.1 Specification template for configuration parameters**

Link time - specifies whether the configuration parameter shall be of configuration class

Post Build - specifies whether the configuration parameter shall be of configuration

x The configuration parameter shall be of configuration class Post Build and no specific implementation

M Multiple - the configuration parameter shall be of configuration class Post Build and is selected out of

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapters Functional specification and Chapter API

41 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

a set of multiple parameters by passing a dedicated pointer to the init function of the module.

L Loadable - the configuration parameter shall be of configuration class Post Build and only one

x The configuration parameter shall be of configuration class Pre-compile time. – The configuration parameter shall never be of configuration class Pre-compile time.

x The configuration parameter shall be of configuration class Link time. – The configuration parameter shall never be of configuration class Link time.

configuration parameter set resides in the ECU.

<span id="page-40-2"></span>**10.2 Containers and configuration parameters**

– The configuration parameter shall never be of configuration class Post Build.

<span id="page-41-0"></span>**10.2.2 FlsTst**

**Included Containers**

[Services](#page-45-2)

[FlsTstConfigurationOfOptApi](#page-45-2)

<span id="page-41-1"></span>**10.2.3 FlsTstConfigSet**

**Configuration Parameters**

**Parent Container** [FlsTst](#page-41-3)

**SWS Item [ECUC\_FlsTst\_00135]**

[FlsTstGeneral](#page-42-1) 1 –

**SWS Item [ECUC\_FlsTst\_00152] Container Name** FlsTstConfigSet

**SWS Item [ECUC\_FlsTst\_00122] Parameter Name** FlsTstBlockNumberBgnd

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

test.

**Parent Container** [FlsTstConfigSet](#page-41-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Configuration of the FlsTst module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

1 –

[FlsTstConfigSet](#page-41-2) 1 This container contains the configuration parameters and sub

[FlsTstDemEventParameterRefs](#page-48-1) 0..1 Container for the references to DemEventParameter elements

**Description** This container contains the configuration parameters and sub containers of the

**Description** This parameter shall represent the number of test blocks available for the background

Set (or 0 if no FlsTstBlocks are configured).

**Link time** –

42 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

<span id="page-41-2"></span>AUTOSAR FlsTst module.

<span id="page-41-3"></span>containers of the AUTOSAR FlsTst module.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

calculationFormula = Number of configured FlsTstBlocks in the FlsTstBlockBgndConfig

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Module Name** FlsTst

**Post-Build Variant Support** true

**SWS Item [ECUC\_FlsTst\_00124] Parameter Name** FlsTstBlockNumberFgnd

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

test.

**Description** This parameter shall represent the number of test blocks available for the foreground

Set (or 0 if no FlsTstBlocks are configured).

**Link time** –

**Description** Pointer to function, which shall be called after finishing the background Flash test

**Link time** –

[FlsTstBlockBgnd](#page-49-1) 0..\* This container specifies configuration parameters for an

[FlsTstBlockFgnd](#page-51-1) 0..\* This container specifies configuration parameters for an

43 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

calculationFormula = Number of configured FlsTstBlocks in the FlsTstBlockFgndConfig

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

individual background test block.

<span id="page-42-1"></span>individual foreground test block.

**Parent Container** [FlsTstConfigSet](#page-41-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

<span id="page-42-0"></span>**10.2.4 FlsTstGeneral**

**Configuration Parameters**

**Scope / Dependency** scope: local

**Parent Container** [FlsTstConfigSet](#page-41-2)

**SWS Item [ECUC\_FlsTst\_00102]**

**Type** EcucFunctionNameDef

**SWS Item [ECUC\_FlsTst\_00082]**

**Container Name** FlsTstGeneral **Parent Container** [FlsTst](#page-41-3) **Description** –

**Parameter Name** FlsTstTestCompletedNotification

interval.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**SWS Item [ECUC\_FlsTst\_00083] Parameter Name** FlsTstDevErrorDetect **Parent Container** [FlsTstGeneral](#page-42-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00172] Parameter Name** FlsTstMainFunctionPeriod

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-42-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [FlsTstGeneral](#page-42-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-42-1)

**SWS Item [ECUC\_FlsTst\_00120]**

**Parameter Name** FlsTstNumberOfTestedCellsAtomic

**Value Configuration Class**

**SWS Item [ECUC\_FlsTst\_00161] Parameter Name** FlsTstNumberOfTestedCells

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-43-0"></span>**Post-build time** –

**Description** Determines the frequency at which the FlsTstMainFunction is called in [s].

**Link time** –

<span id="page-43-1"></span>**Post-build time** –

task (FlsTst\_MainFunction() call).

**Link time** –

<span id="page-43-2"></span>**Post-build time** –

5

44 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Description** Configures the Number of cells to be tested in background mode during one scheduled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4 **Description** Configures the Number of cells to be tested in background mode without checking user

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-44-1"></span>**Post-build time** –

**Link time** –

<span id="page-44-0"></span>**Post-build time** –

**Description** Configures the result of the test in background mode: True: Test Result is a signature

5

45 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

SWS\_FlsTst\_00153, SWS\_FlsTst\_00042)

(see SWS\_FlsTst\_00155, SWS\_FlsTst\_00054) False: Test Result is ok/not ok (see

requests (Abort, Suspend).

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-42-1)

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-42-1)

**Scope / Dependency** scope: local

**Parent Container** [FlsTstGeneral](#page-42-1)

**Multiplicity** 1

**SWS Item [ECUC\_FlsTst\_00160] Parameter Name** FlsTstTestResultSignature

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FlsTst\_00084]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00158] Parameter Name** FlsTstTestIntervalIdEndValue

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** FlsTstTestCompletedNotificationSupported

**Description** Defines the end value of the Test Interval Id.

**Description** Switch to indicate that the notification is supported.

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

4

**Link time** –

<span id="page-45-0"></span>**Post-build time** –

**Description** Maps the Flash test driver to zero or one ECUC partition to make the driver API

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-45-2"></span>**Post-build time** –

available in this partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_FlsTst\_00175] Parameter Name** FlsTstEcucPartitionRef **Parent Container** [FlsTstGeneral](#page-42-1)

**Type** Reference to EcucPartition

<span id="page-45-1"></span>**10.2.5 FlsTstConfigurationOfOptApiServices**

**Container Name** FlsTstConfigurationOfOptApiServices

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Description** Adds / removes the service FlsTst\_GetCurrentState() from the code.

**Link time** –

**Post-build time** –

5

46 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Pre-compile time** X All Variants

**SWS Item [ECUC\_FlsTst\_00085]**

**SWS Item [ECUC\_FlsTst\_00092] Parameter Name** FlsTstGetCurrentStateApi

**Type** EcucBooleanParamDef

**Parent Container** [FlsTst](#page-41-3) **Description** –

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Adds / removes the service FlsTst\_GetErrorDetails() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestResultBgnd() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestResultFgnd() from the code.

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestSignatureBgnd() from the code.

5

47 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Scope / Dependency** scope: local

**Multiplicity** 1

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

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00098] Parameter Name** FlsTstGetErrorDetailsApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00094] Parameter Name** FlsTstGetTestResultBgndApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00150] Parameter Name** FlsTstGetTestResultFgndApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00096]**

**Parameter Name** FlsTstGetTestSignatureBgndApi **Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

4

**Link time** –

**Post-build time** –

**Description** Adds / removes the service FlsTst\_GetTestSignatureFgnd() from the code.

**Link time** –

<span id="page-47-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Adds / removes the services FlsTst\_Suspend() and FlsTst\_Resume() from the code.

**Link time** –

**Post-build time** –

48 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Pre-compile time** X All Variants

**Description** Adds / removes the service FlsTst\_StartFgnd() from the code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00097]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00086] Parameter Name** FlsTstStartFgndApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00087] Parameter Name** FlsTstSuspendResumeApi

**Type** EcucBooleanParamDef

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Parameter Name** FlsTstGetTestSignatureFgndApi **Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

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

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_FlsTst\_00099] Parameter Name** FlsTstTestEccApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FlsTst\_00095] Parameter Name** FlsTstVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-48-0"></span>**10.2.6 FlsTstDemEventParameterRefs**

**SWS Item [ECUC\_FlsTst\_00170]**

**SWS Item [ECUC\_FlsTst\_00171] Parameter Name** FLSTST\_E\_FLSTST\_FAILURE **Parent Container** [FlsTstDemEventParameterRefs](#page-48-1)

**Parent Container** [FlsTst](#page-41-3)

**Multiplicity** 0..1

**Container Name** FlsTstDemEventParameterRefs

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsTstConfigurationOfOptApiServices](#page-45-2)

**Description** Adds / removes the service FlsTst\_TestEcc() from the code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Description** Reference to the DemEventParameter which shall be issued when the error "Flash

5

49 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

vendor-specific error references.

Failure" has occurred.

<span id="page-48-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Description** Adds / removes the service FlsTst\_GetVersionInfo() from the code.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This container specifies configuration parameters for an individual background test

**Description** The scheduling for background test shall follow an order defined by this index. '0'

**Pre-compile time** X All Variants

means highest priority.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

50 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to DemEventParameter

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00173] Container Name** FlsTstBlockBgnd **Parent Container** [FlsTstConfigSet](#page-41-2)

**SWS Item [ECUC\_FlsTst\_00174] Parameter Name** FlsTstBgndBlockIndex **Parent Container** [FlsTstBlockBgnd](#page-49-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00106] Parameter Name** FlsTstBlockBaseAddress **Parent Container** [FlsTstBlockBgnd](#page-49-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Start Address of the Flash block.

<span id="page-49-1"></span>block.

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

<span id="page-49-0"></span>**10.2.7 FlsTstBlockBgnd**

4

**Link time** –

**Link time** –

**Link time** –

**Description** This is the configuration of the test algorithm. The availability of algorithm is

FLSTST\_16BIT\_CRC – FLSTST\_32BIT\_CRC – FLSTST\_8BIT\_CRC –

FLSTST\_CHECKSUM –

5

51 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

implementation specific.

**Description** Address of the signature reference value of the Flash test block.

**Description** This parameter shall represent the Flash Test block size.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00101] Parameter Name** FlsTstTestAlgorithm **Parent Container** [FlsTstBlockBgnd](#page-49-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00123] Parameter Name** FlsTstSignatureAddress **Parent Container** [FlsTstBlockBgnd](#page-49-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00107] Parameter Name** FlsTstBlockSize **Parent Container** [FlsTstBlockBgnd](#page-49-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

4

FLSTST\_ECC –

**Link time** –

**Description** This container specifies configuration parameters for an individual foreground test

**Link time** –

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

52 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Description** This parameter shall represent the Flash Test block size.

–

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

FLSTST\_DUPLICATED\_

MEMORY

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00105] Container Name** FlsTstBlockFgnd **Parent Container** [FlsTstConfigSet](#page-41-2)

**SWS Item [ECUC\_FlsTst\_00106] Parameter Name** FlsTstBlockBaseAddress **Parent Container** [FlsTstBlockFgnd](#page-51-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Start Address of the Flash block.

<span id="page-51-1"></span>block.

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00107] Parameter Name** FlsTstBlockSize **Parent Container** [FlsTstBlockFgnd](#page-51-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

<span id="page-51-0"></span>**10.2.8 FlsTstBlockFgnd**

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

–

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00101] Parameter Name** FlsTstTestAlgorithm **Parent Container** [FlsTstBlockFgnd](#page-51-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FlsTst\_00151] Parameter Name** FlsTstFgndBlockIndex **Parent Container** [FlsTstBlockFgnd](#page-51-1)

**Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FlsTst\_00123] Parameter Name** FlsTstSignatureAddress **Parent Container** [FlsTstBlockFgnd](#page-51-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Index identifies block to be tested by FlsTst\_StartFgnd();

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Description** This is the configuration of the test algorithm. The availability of algorithm is

FLSTST\_16BIT\_CRC – FLSTST\_32BIT\_CRC – FLSTST\_8BIT\_CRC – FLSTST\_CHECKSUM –

FLSTST\_ECC –

5

53 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

implementation specific.

FLSTST\_DUPLICATED\_

MEMORY

**Description** Address of the signature reference value of the Flash test block.

<span id="page-52-0"></span>**Post-build time** X VARIANT-POST-BUILD

4

54 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

For details refer to the chapter 10.3 "Published Information" in [\[1\]](#page-9-3).

**Scope / Dependency** scope: local

<span id="page-53-0"></span>**10.3 Published Information**

**No Included Containers**

<span id="page-54-1"></span>**A Not applicable requirements**

*SPAL\_12265, SRS\_FlsTst\_14221)*

<span id="page-54-0"></span>**[SWS\_FlsTst\_NA\_00166]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_- BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_- BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_- BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_- BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_- BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_- BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_- BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_- BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_- BSW\_00410, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_- BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_- BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_- BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_- BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_- BSW\_00003, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_BSW\_00437, SRS\_- BSW\_00439, SRS\_BSW\_00440, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_- SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_- SPAL\_12169, SRS\_SPAL\_12075, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_- SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_-*

55 of 55 Document ID 261: AUTOSAR\_CP\_SWS\_FlashTest