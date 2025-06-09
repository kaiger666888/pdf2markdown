**Document Title** Specification of RAM Test

**Document Change History**

• Editorial changes

• Editorial changes

• Changed [SWS\_RamTst\_00999] to

chronous(RamTst\_ErrorNotification, RamTst\_TestCompletedNotification)

• Updated the structure and tables of the

• MCALMulticoreDistribution(CONC\_639)

• Changed Document Status from Final to

[\[SWS\\_RamTst\\_NA\\_00999\]](#page-95-0)

• Clarificaton on APIs defined as

Synchronous / Asyn-

error sections

• Editorial changes

• Editorial changes

published

5

1 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

• Production errors updated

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

**Document Identification No** 76

• MCALMulticoreDistribution(CONC\_639)

• Minor corrections; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Removed subsection 7.5 Debugging

"RamTstVersionInfoApi"

[SWS\_RamTst\_00168]

10.2.1

Transient Faults

"[\[SRS\\_SPAL\\_12448\]](#page-23-0)"

[SRS\_BSW\_00435], [SRS\_BSW\_00436]

Production Errors

• Diverse corrections

Production Errors

• Editorial changes

5

2 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

• Updated traceability

• Editorial changes

• Renamed "RamTstGetVersionInfoApi to

• Removed [SWS\_RamTst\_00167] and

• Added line "Supported Config Variants" to the table of the module definition in

• Added sections Runtime Errors and

• Renamed "[RS\_SPAL\_12448]" to

• Removed BSW00434, BSW00443, BSW00444, [SRS\_BSW\_00370],

• Updated Pass/Fail Criterias for Extended

• Debugging support marked as obsolete

• Added Pass/Fail Criterias for Extended

4

as DRAFT

• Header File Cleanup

• Updated traceability

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Removed timing attribute of requirement

[\[SWS\\_RamTst\\_00110\]](#page-53-0)

• Removed chapter(s) on change

SWS\_BSWGeneral document

• Updated the document for Extended

• Alignment to official naming in other

• Adjustment to ISO 26262: major

• Clarification of some requirements

• Clarification of some requirements.

• Clarification on some configuration

• Improvement of error reporting

• Further maintenance for R4.0

• Foreground tests added

• Legal disclaimer revised

• Legal disclaimer revised

• Added a new requirement for DET error

• Clarification of some types used in API

• Allow more than one configuration per

• Correction of figures in Chapter [1](#page-7-0) and

• Editorial changes

documentation

• Alignment to the new

Production Errors

Autosar documents

• Typos correction.

reporting

parameters

test algorithm

Chapter [9.](#page-58-0)

4

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

2009-02-04 3.1.2 AUTOSAR CM • Updated document to new SWS macros

5

3 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

• RAM test concept documented and

• Requirements tables updated;

• Wording/grammar changes;

• Sequence diagram changes;

• Small layout adaptations made

• Fixed bug 18934 (changes only in

• Tables generated from UML-models, UML-diagrams linked to UML-model, general improvements of requirements in preparation of CT-development. No changes in the technical contents of the

• Generated content corrected/modified.

• Document meta information extended

chapter [8,](#page-32-0) no changes in chapter [9](#page-58-0) and

4

included;

chapter [10\)](#page-64-0)

specification.

• "Advice for users" revised

• "Revision Information" added

• File include structure updated

changed to "asynchronous"

• Configuration description corrected

• Dem API updated

• descriptions optimized

• Legal disclaimer revised

• "Modified Hamming code" test removed

• RamTst\_Stop() and RamTst\_Continue()

Administration

Technical Office

Technical Office

Administration

Administration

Administration • Initial release

4 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

2007-12-21 3.0.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-16-0) 17

[3 Related documentation](#page-17-0) 18

[4 Constraints and assumptions](#page-18-0) 19

[5 Dependencies to other modules](#page-20-0) 21

[6 Requirements Tracing](#page-21-0) 22

[7 Functional specification](#page-24-0) 25

[8 API specification](#page-32-0) 33

6 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[8.1 Imported types](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2 Type definitions](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.1 RamTst\\_ConfigType](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.2 RamTst\\_ExecutionStatusType](#page-33-0) . . . . . . . . . . . . . . . . . . 34 [8.2.3 RamTst\\_TestResultType](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.2.4 RamTst\\_AlgParamsIdType](#page-34-0) . . . . . . . . . . . . . . . . . . . . 35 [8.2.5 RamTst\\_AlgorithmType](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . 35 [8.2.6 RamTst\\_NumberOfTestedCellsType](#page-35-0) . . . . . . . . . . . . . . . 36 [8.2.7 RamTst\\_NumberOfBlocksType](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [8.3 Function definitions](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.1 RamTst\\_Init](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.3.2 RamTst\\_DeInit](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.3 RamTst\\_Stop](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.3.4 RamTst\\_Allow](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.3.5 RamTst\\_Suspend](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.6 RamTst\\_Resume](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.7 RamTst\\_GetExecutionStatus](#page-41-0) . . . . . . . . . . . . . . . . . . . 42

[7.1 Requirements](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2 Error Classification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 Development Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.2 Runtime Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.3 Production Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.4 Extended Production Errors](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [7.3 General Test Behavior](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[3.1 Input documents & related standards and norms](#page-17-1) . . . . . . . . . . . . . 18 [3.2 Related specification](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Full RAM Test](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.3 Partial RAM Test](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.4 Applicability to car domains](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[8.3.8 RamTst\\_GetTestResult](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.3.9 RamTst\\_GetTestResultPerBlock](#page-42-1) . . . . . . . . . . . . . . . . . 43 [8.3.10 RamTst\\_GetVersionInfo](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.11 RamTst\\_GetAlgParams](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . 45 [8.3.12 RamTst\\_GetTestAlgorithm](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [8.3.13 RamTst\\_GetNumberOfTestedCells](#page-46-0) . . . . . . . . . . . . . . . 47 [8.3.14 RamTst \\_SelectAlgParams](#page-46-1) . . . . . . . . . . . . . . . . . . . . 47 [8.3.15 RamTst\\_ChangeNumberOfTestedCells](#page-48-0) . . . . . . . . . . . . . 49 [8.3.16 RamTst\\_RunFullTest](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.17 RamTst\\_RunPartialTest](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [8.4 Callback notifications](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.5 Scheduled functions](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.5.1 RamTst\\_MainFunction](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . 54 [8.6 Expected interfaces](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.6.1 Mandatory interfaces](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.6.2 Optional interfaces](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.6.3 Configurable interfaces](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . 56 [8.6.3.1 RamTst\\_TestCompletedNotification](#page-56-0) . . . . . . . . . . . 57 [8.6.3.2 RamTst\\_ErrorNotification](#page-57-0) . . . . . . . . . . . . . . . . 58

[9 Sequence diagrams](#page-58-0) 59

[10 Configuration specification](#page-64-0) 65

[A Not applicable requirements](#page-95-1) 96

7 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[10.1 How to read this chapter](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2 Containers and configuration parameters](#page-64-2) . . . . . . . . . . . . . . . . . . 65 [10.2.1 Variants](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2.2 RamTst](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2.3 RamTstDemEventParameterRefs](#page-66-0) . . . . . . . . . . . . . . . . 67 [10.2.4 RamTstCommon](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.5 RamTstAlgorithms](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.2.6 RamTstConfigParams](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [10.2.7 RamTstAlgParams](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.8 RamTstBlockParams](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . 90 [10.3 Published Information](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.3.1 RamTstPublishedInformation](#page-93-1) . . . . . . . . . . . . . . . . . . . 94 [10.4 Implementation Specific Information and Parameters](#page-94-0) . . . . . . . . . . . 95

[9.1 RamTst\\_MainFunction \(Examples\)](#page-58-1) . . . . . . . . . . . . . . . . . . . . . 59 [9.2 RamTst\\_ChangeNumberOfTestedCells](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [9.3 RamTst\\_SelectAlgParams](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.4 RamTst\\_GetAlgParams](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.5 RamTst\\_GetExecutionStatus](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.6 RamTst\\_GetTestResult](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.7 RamTst\\_GetTestResultPerBlock](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64 [9.8 RamTst\\_GetTestAlgorithm](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.9 RamTst\\_GetNumberOfTestedCells](#page-63-2) . . . . . . . . . . . . . . . . . . . . . 64

<span id="page-7-0"></span>**1 Introduction and functional overview**

the contents of the RAM. RAM used for registers is also tested.

Software module "RAM Test".

the AUTOSAR specification.

the Diagnostic Event Manager (DEM).

gramming Interface), and several configuration containers.

*TEST FUNCTION APIs DEFINITION*

[RamTst\\_DeInit](#page-37-2) Reset all used registers to reset values, and release all used resources.

status and test parameters are retained.

[RamTst\\_Allow](#page-38-1) Permit the [RamTst\\_MainFunction](#page-53-3) to perform testing at its next scheduled call.

further parameters).

a 16-bit processor.

This document specifies the functionality, API and configuration of the AUTOSAR Basic

The RAM Test is a test of the physical health of the RAM cells. It is not intended to test

Within this document, a RAM cell is understood as the unit of memory, which can be individually addressed by the processor. Thus the cell size in bits is for example 16 for

Different algorithms exist to test RAM. They target different sets of fault models, achieve different coverages, result in different runtimes and are either destructive or non-destructive. Coverage also depends on the underlying physical RAM architecture. ISO 26262 only establishes a distinction between three basic coverage levels Low (60%), Medium (90%) and High (99%) [\[1\]](#page-17-3). This basic distinction is also used in

An ECU safety analysis must be performed to determine which RAM Test diagnostic coverage rate (Low, Medium or High) is required. Appropriate RAM Test algorithms and further configuration parameters are then selected at compile time. At run time, the application software may choose between the compiled algorithms (and between

A RAM Test may be called synchronously by the test environment (hereafter called "foreground test") or may be called in a cyclic manner by an OS task or other cyclic calling method (hereafter called "background test"). The test environment may select test parameters, start and stop the test, and get status reports. Development errors are reported to the Default Error Tracer (DET) and production errors are reported to

The RamTst module consists of a [RamTst\\_MainFunction](#page-53-3) for background testing, the APIs for foreground testing, several configuration and status APIs (Application Pro-

[RamTst\\_Init](#page-36-1) Prepare resources for testing as necessary. Initialize the test execution state as necessary. Proceed to "test stopped" state after initialization is complete.

[RamTst\\_Stop](#page-37-3) Prohibit the [RamTst\\_MainFunction](#page-53-3) from performing tests at its next scheduled call. When

but test parameters (block number, loop count, etc.) are discarded. [RamTst\\_Suspend](#page-39-1) Temporarily prohibit the [RamTst\\_MainFunction](#page-53-3) from performing tests at its next scheduled

[RamTst\\_Resume](#page-40-1) Permits the [RamTst\\_MainFunction](#page-53-3) to continue testing at the point where it was suspended, at

5

8 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

its next scheduled call. Testing continues according to the saved test parameters.

[RamTst\\_Stop](#page-37-3) is called, testing stops after the current atomic sequence. Test status is retained,

call. When [RamTst\\_Suspend](#page-39-1) is called, testing stops after the current atomic sequence. Test

4

*TEST PARAMETER AND FEEDBACK APIs*

[RamTst\\_MainFunction](#page-53-3) is the scheduled function for background testing.

This complete test is split up over many scheduled calls.

The state chart below shows the various states of the test execution.

• For background testing, [RamTst\\_MainFunction](#page-53-3) is called periodically by a scheduler, and is interruptible. One complete test consists of testing with one algorithm over the memory space defined by the currently selected configuration.

• For foreground testing, [RamTst\\_RunFullTest](#page-49-1)() or [RamTst\\_RunPartial-](#page-51-1)[Test](#page-51-1)() is called once, and is not interruptible by routines which access the tested memory area (this has to be controlled by the test environment). It tests with one algorithm over the memory space (or a subset in case of partial test) defined by

9 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

Test the entire RAM space without interruption. [RamTst\\_Stop](#page-37-3) must be called prior to calling this

Test the portion of the RAM defined by the API. [RamTst\\_Stop](#page-37-3) or [RamTst\\_Suspend](#page-39-1) must be

*TEST FUNCTION APIs DEFINITION*

called prior to calling this API.

API.

[RamTst\\_-](#page-49-1) [RunFullTest](#page-49-1)

[RamTst\\_-](#page-51-1) [RunPartialTest](#page-51-1)

[RamTst\\_GetVersionInfo](#page-44-2) [RamTst\\_GetExecutionStatus](#page-41-1) [RamTst\\_GetTestResult](#page-42-2)

[RamTst\\_GetAlgParams](#page-44-3) [RamTst\\_GetTestAlgorithm](#page-45-1) [RamTst\\_GetNumberOfTestedCells](#page-46-2)

[RamTst\\_SelectAlgParams](#page-46-3)

[RamTst\\_GetTestResultPerBlock](#page-42-3)

[RamTst\\_ChangeNumberOfTestedCells](#page-48-1)

the selected configuration.

**Figure 1.1: Phases of RAM Test module**

Note: The state "test running" does not necessarily mean that testing is continuously being performed. For foreground testing, it does mean that the test is directly performed by an API call and [RamTst\\_MainFunction](#page-53-3) is not scheduled. For background

10 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

Event Event Trigger T1 API: [RamTst\\_Init](#page-36-1)

T2 API: [RamTst\\_RunFullTest](#page-49-1)

T3 API: [RamTst\\_Stop](#page-37-3)

T4 API: [RamTst\\_Suspend](#page-39-1)

T5 API: [RamTst\\_Resume](#page-40-1)

T6 API: [RamTst\\_DeInit](#page-37-2) T7 API: [RamTst\\_Stop](#page-37-3) T8 API: [RamTst\\_DeInit](#page-37-2) T9 API: [RamTst\\_DeInit](#page-37-2) T10 API: [RamTst\\_Init](#page-36-1)

API: [RamTst\\_RunPartialTest](#page-51-1)

(or end of [RamTst\\_RunFullTest](#page-49-1)) (or end of [RamTst\\_RunPartialTest](#page-51-1))

(or end of [RamTst\\_RunPartialTest](#page-51-1))

API: [RamTst\\_RunPartialTest](#page-51-1)

API: [RamTst\\_Allow](#page-38-1)

testing, it only means that [RamTst\\_MainFunction](#page-53-3) is permitted to test a small portion

In the actual specification, this state is further divided into "test allowed" and "test running". The state "test allowed" is only used in the initial phase of a background test;

All APIs and configuration variables are fully defined elsewhere within this document.

The following table shows, which APIs are allowed to be called in each state. For any cell in the table where there is an "N", there should be a corresponding DET error

[RamTst\\_Init](#page-36-1) N N N Y [RamTst\\_RunFullTest](#page-49-1) Y N N N [RamTst\\_RunPartialTest](#page-51-1) Y N Y N [RamTst\\_Suspend](#page-39-1) [1](#page-10-0) N Y N N [RamTst\\_Resume](#page-40-1) N N Y N [RamTst\\_Stop](#page-37-3) N Y Y N [RamTst\\_Allow](#page-38-1) [2](#page-10-1) Y N N N [RamTst\\_DeInit](#page-37-2) Y Y Y N [RamTst\\_GetVersionInfo](#page-44-2) Y Y Y Y [RamTst\\_GetExecutionStatus](#page-41-1) Y Y Y N [RamTst\\_GetTestResult](#page-42-2) Y Y Y N [RamTst\\_GetTestResultPerBlock](#page-42-3) Y Y Y N [RamTst\\_GetAlgParams](#page-44-3) Y Y Y N [RamTst\\_GetTestAlgorithm](#page-45-1) Y Y Y N [RamTst\\_GetNumberOfTestedCells](#page-46-2) Y Y Y N [RamTst\\_SelectAlgParams](#page-46-3) [3](#page-10-2) Y N N N [RamTst\\_ChangeNumberOfTestedCells](#page-48-1) [4](#page-10-3) Y N N N

The following figure shows how blocks are configured for an algorithm, and how [RamTst\\_MainFunction](#page-53-3) then tests the memory cells for each block in a background

<span id="page-10-0"></span><sup>1</sup>[RamTst\\_Suspend](#page-39-1) causes a state change to "test suspended" at the end of the current [RamTst\\_-](#page-53-3)

<span id="page-10-1"></span><sup>2</sup>[RamTst\\_Allow](#page-38-1) is called to permit the [RamTst\\_MainFunction](#page-53-3) to test when called, it does not

<span id="page-10-2"></span><sup>3</sup>[RamTst\\_Stop](#page-37-3) must first be called before selecting another configuration parameter set by

<span id="page-10-3"></span><sup>4</sup>[RamTst\\_ChangeNumberOfTestedCells](#page-48-1)operates at the end of the current [RamTst\\_MainFunc](#page-53-3)[tion](#page-53-3) atomic sequence if [RamTst\\_MainFunction](#page-53-3) is actively testing. For a foreground test, [RamTst\\_-](#page-48-1)

11 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[MainFunction](#page-53-3) atomic sequence if [RamTst\\_MainFunction](#page-53-3) is actively testing.

**API allowable in this State?**

**Test Running**

**(or Allowed)**

**Test**

**Suspended**

**Test**

**De-initialized**

**Test Stopped**

for the big picture given in this overview this difference has been neglected.

of the RAM when it is called periodically by the scheduler.

API: Application Programming Interface

**APIs which cause a change of state in the state chart**

assigned.

test.

initiate any test itself.

[RamTst\\_SelectAlgParams](#page-46-3).

[ChangeNumberOfTestedCells](#page-48-1) is not relevant.

**Figure 1.2: Configured memory blocks for background memory test**

The following figure shows how [RamTst\\_MainFunction](#page-53-3) is called by the scheduler,

**Figure 1.3: Main Function Schedule**

The [RamTstNumberOfTestedCells](#page-88-0) default is set by configuration (pre-compile or link) in the [RamTstAlgParams](#page-85-0) container and applies to every block defined within an algorithm, but can be different for each [RamTstAlgParams](#page-85-0), thus can be different for

12 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**[RamTstNumberOfTestedCells](#page-88-0)**

and how it can be interrupted between atomic pieces by higher priority tasks.

different algorithms or for different parameter sets for the same algorithm. [RamTst-](#page-88-0)[NumberOfTestedCells](#page-88-0) can be changed during runtime using the API [RamTst\\_-](#page-48-1) [ChangeNumberOfTestedCells](#page-48-1). This capability, for example, could be used to reduce the duration of the RAM test task before running some other high-bandwidth task in order to prevent task overruns. Such a situation could occur when unusual conditions

[RamTstNumberOfTestedCells](#page-88-0) may not exceed [RamTstMaxNumberOfTested-](#page-87-0)

The absolute maximum size of [RamTstNumberOfTestedCells](#page-88-0) for a given [RamT](#page-85-0)[stAlgParams](#page-85-0) container is defined and documented by the implementer. This maximum should be equal to the sum of the block sizes as defined by the block descriptions. The integrator sets [RamTstExtNumberOfTestedCells](#page-86-0) to this absolute maximum value (pre-compile or link) in the [RamTstAlgParams](#page-85-0) container. [RamTstExtNum-](#page-86-0)

The integrator also configures (pre-compile or link) the [RamTstMaxNumberOfTest](#page-87-0)[edCells](#page-87-0) for each [RamTstAlgParams](#page-85-0) container. The integrator must carefully select [RamTstMaxNumberOfTestedCells](#page-87-0) such that it puts an upper limit on the run time of [RamTst\\_MainFunction](#page-53-3) in a background task according to the system needs for throughput. In no case should [RamTstMaxNumberOfTestedCells](#page-87-0) be set to a value greater than [RamTstExtNumberOfTestedCells](#page-86-0). [RamTstMaxNumberOfTested-](#page-87-0)

The minimum value of [RamTstNumberOfTestedCells](#page-88-0) is defined and documented by the implementer. The minimum should be defined as one cell unless there is some physical reason for a larger minimum. The integrator configures (pre-compile or link) the [RamTstMinNumberOfTestedCells](#page-82-0) to be greater than or equal to the minimum defined by the implementer. [RamTstMinNumberOfTestedCells](#page-82-0) applies to the entire RAM test module, and not to individual algorithms or parameter sets. It is configured in the [RamTstConfigParams](#page-81-1) container. [RamTstMinNumberOfTestedCells](#page-82-0) is not

The cell size (in terms of bits) is also defined by the implementer and cannot be changed at integration time, as it should be a fixed value for a given processor. Therefore the corresponding parameter is specified as a published parameter (see chapter

No matter how many blocks or partial blocks are tested in one [RamTst\\_MainFunc](#page-53-3)[tion](#page-53-3) scheduled call, test status information must be maintained for each block sepa-

13 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

in a vehicle cause a normally dormant special algorithm to become active.

[RamTstNumberOfTestedCells](#page-88-0) is only applicable to background testing.

[berOfTestedCells](#page-86-0) is not changeable during run time.

[Cells](#page-87-0) is not changeable during run time.

changeable during run time.

[10.3\)](#page-93-0).

rately.

[Cells](#page-87-0).

**[RamTst\\_MainFunction](#page-53-3)**

[RamTst\\_MainFunction](#page-53-3):

APIs.

• Knows inherently:

• Remembers:

**–** which block it is in;

**–** status of the test;

**–** overall test results;

at the next (saved) address.

**–** test results for each block.

**–** which algorithm it is using;

**–** start and end addresses of each block;

**–** which address to start at in the next call;

**–** further parameters for the test (see chapter [7.3\)](#page-29-0)

**–** number of cells to test at each call

call.

A **background** test is performed by the scheduler periodically calling the [RamTst\\_-](#page-53-3) [MainFunction](#page-53-3) to test a [RamTstNumberOfTestedCells](#page-88-0) of memory using the selected algorithm, until the entire defined area of RAM is tested. This [RamTst\\_Main-](#page-53-3)[Function](#page-53-3) can be interrupted at the end of each atomic sequence during a scheduled

• Is made up of one or more atomic (i.e. uninterruptable) pieces of code. The number of cells that can be tested in one atomic sequence is considered as implementation specific, thus it is not determined by any (standardized) configuration parameter. However, it is expected that at least [RamTstMinNumberOfTested-](#page-82-0)[Cells](#page-82-0) are completely tested during one atomic sequence. It should be noted, that in general the detection of coupling faults between cells is limited to those

• At the end of each atomic piece, internal flags are checked to see if an OS task has changed any parameter of the state chart, and to respond to question-type

• When [RamTstNumberOfTestedCells](#page-88-0) is reached, [RamTst\\_MainFunction](#page-53-3) ends testing for that scheduled call, and starts testing in the next scheduled call

• When the end of a block is reached during a scheduled call, [RamTst\\_Main-](#page-53-3)[Function](#page-53-3) continues testing at the beginning of the next block, and continues

14 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

cells which are tested together in the same atomic sequence.

**–** which memory blocks must be tested for this algorithm,

until [RamTstNumberOfTestedCells](#page-88-0) is reached. (Note: The atomic test sequence should be careful to take into account any issues regarding crossing into

• When all blocks are fully tested, [RamTst\\_MainFunction](#page-53-3) issues a notification

• If there is an error during testing, [RamTst\\_MainFunction](#page-53-3) issues a notification

"Full" and "Partial" refers to full or partial memory, and **not** the full or partial set of algorithms over the memory space. The test is performed over the specified memory area using only one algorithm. The desired parameter set (which includes the algorithm) is selected by calling the API [RamTst\\_SelectAlgParams](#page-46-3) before calling the foreground

Note that due to the possibility of testing larger memory areas without interruption the fault coverage of foreground tests is in general better than of background test for the

The user calls [RamTst\\_RunFullTest](#page-49-1) with no arguments (the test parameter set is selected before). This test is normally used for a full RAM check at system startup or

The user calls [RamTst\\_RunPartialTest](#page-51-1) with one argument specifying the desired block to be tested. This test is used for example to check a specified memory section immediately before using that memory. This capability is to enable a system safety

15 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

• [RamTst\\_SelectAlgParams](#page-46-3) to chose the desired parameter set

the next block.)

test API.

shutdown.

Sequence:

concept.

Sequence:

• [RamTst\\_Stop](#page-37-3)

same algorithm.

**[RamTst\\_RunFullTest](#page-49-1) API:**

• [RamTst\\_Stop](#page-37-3)

• [RamTst\\_RunFullTest](#page-49-1)

**[RamTst\\_RunPartialTest](#page-51-1) API:**

and repeats testing at the first block.

(if configured) and continues testing.

**[RamTst\\_RunFullTest](#page-49-1), [RamTst\\_RunPartialTest](#page-51-1)**

• [RamTst\\_SelectAlgParams](#page-46-3) to chose the desired parameter set

16 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

• [RamTst\\_RunPartialTest](#page-51-1) (ChosenBlock)

• [RamTst\\_RunPartialTest](#page-51-1) (ChosenBlock)

or if background test shall continue afterwards:

• [RamTst\\_Suspend](#page-39-1)

<span id="page-16-0"></span>**2 Acronyms and Abbreviations**

CRC Cyclic Redundancy Check DEM Diagnostic Event Manager DET Default Error Tracer DMA Direct Memory Access ECC Error Correction Code NMI Non Maskable Interrupt RAM Random Access Memory

API Application Programming Interface

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

Note: These definition are copied from the AUTOSAR\_FO\_TR\_Glossary.pdf [\[2\]](#page-17-4)

functional units has to be implemented as remote procedure call.

**Synchronous**: A communication is synchronous when the calling software entity is blocked until the called operation is evaluated. The calling software entity continues its operation by getting the result. Synchronous communication between distributed

**Asynchronous**: Asynchronous communication does not block the sending software entity. The sending software entity continues its operation without getting a response from the communication partner(s). There could be an acknowledgement by the communication system about the sending of the information. A later response to the send-

17 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Abbreviation / Acronym: Description:**

**Definitions**

ing software entity is possible.

<span id="page-17-0"></span>**3 Related documentation**

opment at the hardware level

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_RAMTest

<span id="page-17-8"></span>[6] General Requirements on SPAL

<span id="page-17-2"></span>**3.2 Related specification**

quired specification for RAM Test.

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

General], which is also valid for RAM Test.

<span id="page-17-6"></span>[4] Requirements on RAM Test

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-17-5"></span>[3] General Specification of Basic Software Modules

<span id="page-17-7"></span>[5] General Requirements on Basic Software Modules

<https://www.iso.org>

<span id="page-17-4"></span>[2] Glossary

<span id="page-17-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-17-3"></span>[1] ISO 26262-5:2018 – Road vehicles – Functional Safety – Part 5: Product devel-

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-17-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

18 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-18-0"></span>**4 Constraints and assumptions**

<span id="page-18-1"></span>**4.1 Limitations**

pieces in order to accomplish this.

A, ASIL B, ASIL C or ASIL D) of the safety goals of the system.

ware shall be allowed to modify the RAM area under test.c

tions for exclusive access to the tested RAM area.

gorithm, e.g. "do not use in parallel with a DMA".c

[\[SWS\\_RamTst\\_00203\]](#page-31-0) for additional information.

<span id="page-18-2"></span>**4.2 Full RAM Test**

core.

Note: To achieve ISO 26262 compliance, the software implementation must be according to the requirements of ISO 26262 for the required safety integrity level (ASIL

<span id="page-18-3"></span>**[SWS\_RamTst\_00002]** dDuring the execution of a RAM test algorithm, no other soft-

In case of background test, the testing code shall be implemented in small atomic

In case of foreground test, it is assumed that the test environment provides the condi-

The rationale behind this requirement is the incapability of the RAM test module to

**[SWS\_RamTst\_00082]** dThe implementer shall provide integration hints for each al-

When testing shared memory in a multi-core system it might not be possible to get exclusive access to more than one memory cell via interrupt locking. In this case, the usage of a test configuration for shared memory blocks must be restricted to foreground tests and to specific ECU states, see [3](#page-17-0) Related Documentation and

In a multi-core system, disabling the interrupts does not guarantee atomicity for more than a single memory access. Since a RAM test operation consists of more than a single memory access, a more sophisticated mechanism is needed to realize atomicity.

A full test shall be executed when only a single core is running. In a Master-Slave system, this is possible during the initial boot phase while only the master core is active. Additionally full tests can be performed during ECU sleep mode. This allows the EcuM to delay the sleep state of one of the cores to perform a RAM tests on that

19 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

Therefore, different solutions for shared and non-shared RAM are required.

ensure data consistency (e.g. during an NMI, or during a DMA transfer).

Full RAM tests shall be allowed whenever atomicity across cores can be guaranteed,

During normal operation, the memory is split into non-shared and shared parts. The integrator has to specify for each ALGORITHM\_ID the memory areas on which the algorithm works. A non-shared area is owned by a specific core and can be tested by the code running on that core as in the single core case. Lack of atomicity in MC

20 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

1. Before the master core has activated any other core.

2. When all cores except one have entered sleep mode.

known moments are,

<span id="page-19-0"></span>**4.3 Partial RAM Test**

No restrictions.

causes problems for shared memory.

<span id="page-19-1"></span>**4.4 Applicability to car domains**

<span id="page-20-0"></span>**5 Dependencies to other modules**

bocks and a test algorithm.

accessed by other modules.

states.

An actual selected parameter set for a RAM test basically consists of a set of RAM

The available parameter sets for the RAM blocks and test algorithms must be configured at pre-compile time. The software responsible for monitoring the RAM state of health must then select an appropriate parameter set, (it can also switch between

Within each parameter set, the detailed definition of the blocks to be tested, e.g. their start/end address, must be configured at pre-compile or link time. Further parameters

If the test environment calls a RAM Test API to test all or part of the RAM immediately (in the foreground), then the test environment is responsible to mask interrupts as desired or to call the test in a particular situation, where the tested blocks are not

For background testing, the ECU State Manager or the BSW Scheduler must schedule the RAM Test main function. The number of cells tested in one cycle is set as a default at pre-compile or link time based upon the needs of the scheduler. This size may be changed during runtime to accommodate a change in the schedule. In addition, the parameter set used for the background test may be switched during runtime, so that e.g. certain critical blocks can be tested in certain ECU states with higher coverage than in other ECU states or uncritical blocks can be excluded from tests in certain ECU

21 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

several ones at runtime), according to the results of the ECU safety analysis.

controlling the details of the test are explained later in the document (see [7.3\)](#page-29-0).

In development mode the error-hook function of module DET will be called.

[\[SWS\\_RamTst\\_00007\]](#page-36-2) [\[SWS\\_RamTst\\_00099\]](#page-36-3)

[\[SWS\\_RamTst\\_00033\]](#page-38-2) [\[SWS\\_RamTst\\_00037\]](#page-41-2) [\[SWS\\_RamTst\\_00039\]](#page-43-0) [\[SWS\\_RamTst\\_00040\]](#page-49-2) [\[SWS\\_RamTst\\_00095\]](#page-49-3) [\[SWS\\_RamTst\\_00097\]](#page-47-0) [\[SWS\\_RamTst\\_00170\]](#page-39-2) [\[SWS\\_RamTst\\_00172\]](#page-40-2) [\[SWS\\_RamTst\\_00210\]](#page-50-0) [\[SWS\\_RamTst\\_00214\]](#page-51-2)

[\[SWS\\_RamTst\\_00102\]](#page-41-3) [\[SWS\\_RamTst\\_00103\]](#page-42-4)

[\[SWS\\_RamTst\\_00011\]](#page-54-0) [\[SWS\\_RamTst\\_00067\]](#page-26-3) [\[SWS\\_RamTst\\_00071\]](#page-27-1) [\[SWS\\_RamTst\\_00111\]](#page-55-4) [\[SWS\\_RamTst\\_00213\]](#page-50-1) [\[SWS\\_RamTst\\_00216\]](#page-52-1) [\[SWS\\_RamTst\\_01002\]](#page-27-2) [\[SWS\\_RamTst\\_01005\]](#page-28-0)

[\[SWS\\_RamTst\\_00026\]](#page-64-3) [\[SWS\\_RamTst\\_00027\]](#page-64-4)

[\[SWS\\_RamTst\\_01005\]](#page-28-0) [\[SWS\\_RamTst\\_01008\]](#page-28-1)

[\[SWS\\_RamTst\\_00093\]](#page-65-2) [\[SWS\\_RamTst\\_01011\]](#page-32-4)

[\[SWS\\_RamTst\\_00221\]](#page-25-1)

[\[SWS\\_RamTst\\_00221\]](#page-25-1)

[\[SWS\\_RamTst\\_01008\]](#page-28-1)

[\[SWS\\_RamTst\\_00058\]](#page-35-3)

[\[SWS\\_RamTst\\_00099\]](#page-36-3)

[\[SWS\\_RamTst\\_00110\]](#page-53-0)

[\[SWS\\_RamTst\\_00081\]](#page-94-1)

[\[SWS\\_RamTst\\_00109\]](#page-44-4)

[\[SWS\\_RamTst\\_01012\]](#page-36-4)

[\[SWS\\_RamTst\\_00221\]](#page-25-1)

<span id="page-21-0"></span>**6 Requirements Tracing**

<span id="page-21-10"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-21-2"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

<span id="page-21-12"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-21-3"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-21-13"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

kept short

information

<span id="page-21-5"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-21-16"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

pre-compile configuration

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-21-8"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_RamTst\\_00006\]](#page-33-2)

function to read out the version information of a dedicated module

configuration structure as single

documented in the BSW module

<span id="page-21-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_RamTst\\_00067\]](#page-26-3) [\[SWS\\_RamTst\\_01002\]](#page-27-2)

5

22 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-21-9"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-21-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-21-15"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-21-17"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-21-14"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-21-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-21-1"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

implementation

description template

**Requirement Description Satisfied by**

from the service routine

parameters for validity

able to initialize variables and hardware in a separate initialization

separate the interrupt frame definition

Modules shall check passed API

routines and functions that are running in interrupt context shall be

strictly separate error and status

<span id="page-21-4"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_RamTst\\_00067\]](#page-26-3)

fulfillment of these.

The following tables reference the requirements specified in [\[4\]](#page-17-6), [\[5\]](#page-17-7), [\[6\]](#page-17-8) and links to the

4

[\[SWS\\_RamTst\\_00221\]](#page-25-1)

[\[SWS\\_RamTst\\_00175\]](#page-53-4)

[\[SWS\\_RamTst\\_00026\]](#page-64-3)

[\[SWS\\_RamTst\\_00108\]](#page-46-5)

[\[SWS\\_RamTst\\_00200\]](#page-29-1)

[\[SWS\\_RamTst\\_00062\]](#page-24-5)

[\[SWS\\_RamTst\\_00224\]](#page-25-2)

[\[SWS\\_RamTst\\_00225\]](#page-25-3)

[\[SWS\\_RamTst\\_00226\]](#page-25-4)

[\[SWS\\_RamTst\\_00027\]](#page-64-4)

[\[SWS\\_RamTst\\_00221\]](#page-25-1)

[\[SWS\\_RamTst\\_00146\]](#page-37-4)

[\[SWS\\_RamTst\\_00036\]](#page-48-2) [\[SWS\\_RamTst\\_00107\]](#page-48-3)

[\[SWS\\_RamTst\\_00026\]](#page-64-3) [\[SWS\\_RamTst\\_00027\]](#page-64-4) [\[SWS\\_RamTst\\_00063\]](#page-24-2) [\[SWS\\_RamTst\\_00224\]](#page-25-2) [\[SWS\\_RamTst\\_00225\]](#page-25-3) [\[SWS\\_RamTst\\_00226\]](#page-25-4)

[\[SWS\\_RamTst\\_00083\]](#page-47-1) [\[SWS\\_RamTst\\_00105\]](#page-46-4)

[\[SWS\\_RamTst\\_00008\]](#page-53-5) [\[SWS\\_RamTst\\_00026\]](#page-64-3) [\[SWS\\_RamTst\\_00059\]](#page-54-1) [\[SWS\\_RamTst\\_00107\]](#page-48-3)

[\[SWS\\_RamTst\\_00010\]](#page-53-6) [\[SWS\\_RamTst\\_00011\]](#page-54-0) [\[SWS\\_RamTst\\_00019\]](#page-41-4) [\[SWS\\_RamTst\\_00024\]](#page-42-5) [\[SWS\\_RamTst\\_00038\]](#page-43-1) [\[SWS\\_RamTst\\_00104\]](#page-42-6)

[\[SWS\\_RamTst\\_00060\]](#page-24-3) [\[SWS\\_RamTst\\_00061\]](#page-24-4)

[\[SWS\\_RamTst\\_00061\]](#page-24-4) [\[SWS\\_RamTst\\_00201\]](#page-30-0)

[\[SWS\\_RamTst\\_00043\]](#page-56-1) [\[SWS\\_RamTst\\_00044\]](#page-56-2) [\[SWS\\_RamTst\\_00045\]](#page-56-3) [\[SWS\\_RamTst\\_00046\]](#page-57-1) [\[SWS\\_RamTst\\_00113\]](#page-56-4) [\[SWS\\_RamTst\\_00114\]](#page-57-2)

[\[SWS\\_RamTst\\_00043\]](#page-56-1) [\[SWS\\_RamTst\\_00044\]](#page-56-2) [\[SWS\\_RamTst\\_00045\]](#page-56-3) [\[SWS\\_RamTst\\_00046\]](#page-57-1)

[\[SWS\\_RamTst\\_00043\]](#page-56-1) [\[SWS\\_RamTst\\_00044\]](#page-56-2)

[\[SWS\\_RamTst\\_00007\]](#page-36-2) [\[SWS\\_RamTst\\_00026\]](#page-64-3)

[\[SWS\\_RamTst\\_00026\]](#page-64-3) [\[SWS\\_RamTst\\_00027\]](#page-64-4)

**Requirement Description Satisfied by**

changeable at runtime

pre-compile time

module shall return immediately

configurable at post build/ link time

algorithms shall be selectable at

selected RAM Check test algorithms shall be selectable at runtime

test execution into smaller pieces

per block shall be available through a

perform its tests in a non-destructive

provided by a notification mechanism

perform its tests in a destructive

shall be taken into account

coverage shall be available

coverage shall be available

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

resetting the interrupt flags and calling the according notification

interface for de-initialization

modules shall allow the configuration of specific module parameter types at

5

23 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-22-7"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-22-15"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-22-14"></span>**[SRS\_RamTst\_13800]** The number of tested cells shall be

<span id="page-22-20"></span>**[SRS\_RamTst\_13802]** Multiple RAM areas shall be

<span id="page-22-0"></span>**[SRS\_RamTst\_13803]** A subset of available RAM Test

<span id="page-22-13"></span>**[SRS\_RamTst\_13804]** A subset of the pre-compile time

<span id="page-22-12"></span>**[SRS\_RamTst\_13809]** It shall be possible to divide the RAM

<span id="page-22-11"></span>**[SRS\_RamTst\_13810]** Current status of RAM test execution

<span id="page-22-1"></span>**[SRS\_RamTst\_13811]** The RAM test module shall be able to

manner

manner

<span id="page-22-3"></span>**[SRS\_RamTst\_13816]** Effects of Instruction / Data queue

<span id="page-22-18"></span>**[SRS\_RamTst\_13820]** RAM test execution status shall be

<span id="page-22-4"></span>**[SRS\_RamTst\_13822]** A safety mechanism with low

<span id="page-22-5"></span>**[SRS\_RamTst\_13823]** A Test algorithm with medium

<span id="page-22-16"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-22-17"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

<span id="page-22-8"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

function

<span id="page-22-10"></span>**[SRS\_SPAL\_12163]** All driver modules shall implement an

link time

<span id="page-22-19"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

mechanism

<span id="page-22-9"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-22-6"></span>**[SRS\_RamTst\_13824]** A Test algorithm with high coverage

shall be available

drivers and handlers

interface for initialization

<span id="page-22-2"></span>**[SRS\_RamTst\_13812]** The RAM test module shall be able to

get status interface

[\[SWS\\_RamTst\\_00033\]](#page-38-2) [\[SWS\\_RamTst\\_00037\]](#page-41-2) [\[SWS\\_RamTst\\_00039\]](#page-43-0) [\[SWS\\_RamTst\\_00040\]](#page-49-2) [\[SWS\\_RamTst\\_00084\]](#page-47-2) [\[SWS\\_RamTst\\_00095\]](#page-49-3)

4

**Table 6.1: Requirements Tracing**

24 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Requirement Description Satisfied by**

specific behavior after a development

<span id="page-23-0"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

error detection

<span id="page-24-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_RamTst\\_13803](#page-22-0)

*Upstream requirements:* [SRS\\_RamTst\\_13811](#page-22-1)

*Upstream requirements:* [SRS\\_RamTst\\_13816](#page-22-3)

the test without needing additional memory for saving.

*Upstream requirements:* [SRS\\_RamTst\\_13811,](#page-22-1) [SRS\\_RamTst\\_13812](#page-22-2)

**[SWS\_RamTst\_00005]** dThe RAM Test module shall provide the background RAM

**[SWS\_RamTst\_00206]** dThe RAM Test module shall provide the foreground RAM test

dThe configuration process for the RAM Test module shall allow the selection of a

This subset is to be chosen from the different RAM Test algorithms as specified in [\[SWS\\_RamTst\\_00224\]](#page-25-2), [\[SWS\\_RamTst\\_00225\]](#page-25-3), [\[SWS\\_RamTst\\_00226\]](#page-25-4),

dIf non-destructive RAM Test is chosen, the RAM Test module shall save the RAM area to be tested before the module modifies it. The RAM Test module shall execute

Note: "Saving" and "restoring" does not necessarily mean explicit copying actions. If the test algorithm is "transparent" it restores the original content in the tested cells after

dFor both the destructive and non-destructive options, the RAM Test module shall en-

dAfter writing to a cell and before reading back, the RAM Test module shall provide the possibility to inject instruction(s) forcing the controller to clear its CPU internal cache.c

25 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

sure that the test algorithm does not overwrite the RAM Test internal variables.c

the complete procedure (saving, changing, restoring) without interruption.c

subset of different RAM Test algorithms during pre-compile time.c

<span id="page-24-1"></span>**7.1 Requirements**

test as an asynchronous service.c

as an synchronous service.c

<span id="page-24-2"></span>**[SWS\_RamTst\_00063]**

[\[SWS\\_RamTst\\_00204\]](#page-25-5).

<span id="page-24-3"></span>**[SWS\_RamTst\_00060]**

<span id="page-24-4"></span>**[SWS\_RamTst\_00061]**

<span id="page-24-5"></span>**[SWS\_RamTst\_00062]**

<span id="page-25-2"></span>**[SWS\_RamTst\_00224]**

<span id="page-25-3"></span>**[SWS\_RamTst\_00225]**

<span id="page-25-4"></span>**[SWS\_RamTst\_00226]**

see [\[SWS\\_RamTst\\_00205\]](#page-94-2).c

<span id="page-25-0"></span>**7.2 Error Classification**

the respective subsections below.

BSW modules.

<span id="page-25-1"></span>**[SWS\_RamTst\_00221]**

*Upstream requirements:* [SRS\\_RamTst\\_13803,](#page-22-0) [SRS\\_RamTst\\_13822](#page-22-4)

test algorithm with low coverage as stated in [\[1\]](#page-17-3), Table D.1.c

*Upstream requirements:* [SRS\\_RamTst\\_13803,](#page-22-0) [SRS\\_RamTst\\_13823](#page-22-5)

*Upstream requirements:* [SRS\\_RamTst\\_13803,](#page-22-0) [SRS\\_RamTst\\_13824](#page-22-6)

test algorithm with high coverage as stated in [\[1\]](#page-17-3), Table D.1.c

test algorithm with medium coverage as stated in [\[1\]](#page-17-3), Table D.1.c

dUnless covered by some hardware mechanism the RAM Test module shall provide a

dUnless covered by some hardware mechanism the RAM Test module shall provide a

dUnless covered by some hardware mechanism the RAM Test module shall provide a

<span id="page-25-5"></span>**[SWS\_RamTst\_00204]** dUnless covered by some hardware mechanism the RAM Test module shall provide a test algorithm, the RAM Test module may provide additional vendor or hardware specific test algorithms or different variants of the algorithms listed above. These algorithms must be clearly documented by the implementer, especially their fault coverage (for vendor specific configuration parameters

*Upstream requirements:* [SRS\\_BSW\\_00427,](#page-21-1) [SRS\\_BSW\\_00314,](#page-21-2) [SRS\\_BSW\\_00325,](#page-21-3) [SRS\\_BSW\\_-](#page-22-7)

dA processor specific test algorithm is allowed to make use of hardware macros and/or interrupts supporting the detection of data loss (like CRC, ECC) if appropriate. The implementer must describe any interrupt routine in the Basic Software Module Description and the implementation must follow the general requirements for interrupt handling.c

Section "Error Handling" of the document [\[3\]](#page-17-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

26 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[00439,](#page-22-7) [SRS\\_SPAL\\_12129](#page-22-8)

<span id="page-26-0"></span>**7.2.1 Development Errors**

A particular API is called in an unexpected state (see also: SWS\_RAMTST\_00033, SWS\_ RAMTST\_00037, SWS\_RAMTST\_00095, SWS\_ RAMTST\_00097, SWS\_RamTst\_00170, SWS\_ RamTst\_00172, SWS\_RamTst\_00210, SWS\_

API parameter out of specified range (see also: SWS\_RAMTST\_00039, SWS\_RAMTST\_00040, SWS\_RAMTST\_00084, SWS\_RamTst\_00223)

API service used without module initialization (see

API service called with a NULL pointer (see also:

d

c

RamTst\_00214)

also: SWS\_RAMTST\_00089)

detection is enabled).c

<span id="page-26-1"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-26-2"></span>**7.2.3 Production Errors**

There are no production errors.

SWS\_RamTst\_00222)

<span id="page-26-3"></span>**[SWS\_RamTst\_00067] Definiton of development errors in module RamTst**

*Type of error Related error code Error value*

**[SWS\_RamTst\_00089]** dThe function [RamTst\\_Init](#page-36-1) shall be called first before calling any other RAM test functions. If this sequence is not respected, the error code [RAMTST\\_E\\_UNINIT](#page-26-4) shall be reported to the Default Error Tracer (if development error

**[SWS\_RamTst\_00069]** dAdditional errors that are detected because of specific implementation and/or specific hardware properties shall be added in the RAM Test device specific implementation specification. The classification and enumeration shall be

27 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

compatible to the errors listed above in [\[SWS\\_RamTst\\_00067\]](#page-26-3).c

<span id="page-26-5"></span>RAMTST\_E\_STATUS\_FAILURE 0x01

<span id="page-26-6"></span>RAMTST\_E\_OUT\_OF\_RANGE 0x02

<span id="page-26-4"></span>RAMTST\_E\_UNINIT 0x03

<span id="page-26-7"></span>RAMTST\_E\_PARAM\_POINTER 0x04

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-21-4) [SRS\\_BSW\\_00339,](#page-21-5) [SRS\\_BSW\\_00385](#page-21-6)

<span id="page-27-0"></span>**7.2.4 Extended Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-21-5)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-5) [SRS\\_BSW\\_00385](#page-21-6)

error.

test result of all the blocks is [RAMTST\\_RESULT\\_OK](#page-33-4).c

test result of at least one block is [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3).c

Error Name: RAMTST\_MAIN\_RAM\_FAILURE

Short Description: RAM failure during test.

Monitor Frequency continuous

dProduction errors shall be reported to Diagnostic Event Manager (DEM) via the Dem\_-

Long Description: The function [RamTst\\_MainFunction](#page-53-3) shall update the overall test result status and

Time Required: If any block test results [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3), it shall be immediately reported as

<span id="page-27-3"></span>**[SWS\_RamTst\_01003]** dRAM test for [RamTst\\_MainFunction](#page-53-3) function shall Fail if

<span id="page-27-4"></span>**[SWS\_RamTst\_01004]** dRAM test for [RamTst\\_MainFunction](#page-53-3) function shall Pass if

28 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

See: [\[SWS\\_RamTst\\_00011\]](#page-54-0)

Secondary Parameters: [RamTst\\_MainFunction](#page-53-3)() tests memory blocks at its next scheduled call. In case of successful test result report Pass. In case of an error always report Fail.

error is updated based on the current status of [RamTstAlgParams](#page-85-0).

<span id="page-27-5"></span>[\[SWS\\_RamTst\\_01003\]](#page-27-3)

[\[SWS\\_RamTst\\_01004\]](#page-27-4)

Fail If test result of at least one block is [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3). See

Pass If test result of all the blocks is [RAMTST\\_RESULT\\_OK](#page-33-4). See

<span id="page-27-1"></span>**[SWS\_RamTst\_00071]**

SetEventStatus API.c

<span id="page-27-2"></span>**[SWS\_RamTst\_01002]**

Detection Criteria:

d

c

<span id="page-28-4"></span>[RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3). See [\[SWS\\_RamTst\\_01006\]](#page-28-2)

[RAMTST\\_RESULT\\_OK](#page-33-4). See [\[SWS\\_RamTst\\_01007\]](#page-28-3)

<span id="page-28-0"></span>**[SWS\_RamTst\_01005]**

Detection Criteria:

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-5) [SRS\\_BSW\\_00385](#page-21-6)

Error Name: RAMTST\_RUNFL\_RAM\_FAILURE

Long Description: The function [RamTst\\_RunFullTest](#page-49-1) shall update the overall test result status

See: [\[SWS\\_RamTst\\_00213\]](#page-50-1)

Secondary Parameters: [RamTst\\_RunFullTest](#page-49-1)() tests entire RAM space without any interruption.

reported as error.

test result of at least one block is [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3).c

test result of all the blocks is [RAMTST\\_RESULT\\_OK](#page-33-4).c

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-5) [SRS\\_BSW\\_00385](#page-21-6)

Error Name: RAMTST\_PART\_RAM\_FAILURE

Short Description: RAM failure during test.

In case of successful test result report Pass. In case of an error always report Fail. Time Required: If any block test results [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3), it shall be immediately

<span id="page-28-2"></span>**[SWS\_RamTst\_01006]** dRAM Test for [RamTst\\_RunFullTest](#page-49-1) function shall Fail if

<span id="page-28-3"></span>**[SWS\_RamTst\_01007]** dRAM Test for [RamTst\\_RunFullTest](#page-49-1) function shall Pass If

Long Description: The function [RamTst\\_RunPartialTest](#page-51-1) shall update the test result status of the

5

29 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[RamTstAlgParams](#page-85-0). See: [\[SWS\\_RamTst\\_00216\]](#page-52-1)

tested block and error is updated based on the current status of

Fail If test result of at least one block is

Pass If test result of all the blocks is

<span id="page-28-5"></span>[RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3). See [\[SWS\\_RamTst\\_01009\]](#page-29-2)

[RAMTST\\_RESULT\\_OK](#page-33-4). See [\[SWS\\_RamTst\\_01010\]](#page-29-3)

and error is updated based on the current status of [RamTstAlgParams](#page-85-0).

Pass If test result of all the blocks is

Fail If test result of at least one block is

Short Description: RAM failure during test.

Monitor Frequency once-per-trip

<span id="page-28-1"></span>**[SWS\_RamTst\_01008]**

Detection Criteria:

4

<span id="page-29-2"></span>**[SWS\_RamTst\_01009]** dRAM Test for [RamTst\\_RunPartialTest](#page-51-1) function function

<span id="page-29-3"></span>**[SWS\_RamTst\_01010]** dRAM Test for [RamTst\\_RunPartialTest](#page-51-1) function function

This sections contains detailed specifications items which hold for the foreground test

Both foreground of background tests are controlled by the currently selected parameter set [RamTstAlgParams](#page-85-0) which defines the test algorithm, the set of memory blocks to

Note that the same test algorithm can be used as part of several different [RamTstAl](#page-85-0)[gParams](#page-85-0), that none of the [RamTstAlgParams](#page-85-0) must necessarily contain all memory blocks and that (in general) for foreground and background tests different [RamTstAl](#page-85-0)[gParams](#page-85-0) can be selected. This allows for a flexible approach of usings the tests dif-

dIf the configuration parameter [RamTstTestPolicy](#page-92-0) for a block is set to [RAMTEST\\_-](#page-92-1) [NON\\_DESTRUCTIVE](#page-92-1), the test algorithm shall restore the original memory content of the

Hint: For a transparent test algorithm, this behavior is automatically fulfilled without additional overhead. For a non-transparent test algorithm, this option means overhead

30 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

In case of successful test result report Pass. In case of an error always report Fail. Time Required: If any block test results [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3), it shall be immediately

Secondary Parameters: [RamTst\\_RunPartialTest](#page-51-1)() tests portion of the RAM.

reported as error.

shall Fail if test result of at least one block is [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3).c

shall Pass If test result of all the blocks is [RAMTST\\_RESULT\\_OK](#page-33-4).c

be tested and several attributes controlling the behavior of the test.

ferently in specific ECU modes or for different types of memory.

tested cells of this block after the test (given that no error is detected).c

in runtime/memory in order to save and restore the content.

Monitor Frequency once-per-trip

<span id="page-29-0"></span>**7.3 General Test Behavior**

and the background test as well.

<span id="page-29-1"></span>**[SWS\_RamTst\_00200]**

*Upstream requirements:* [SRS\\_RamTst\\_13811](#page-22-1)

c

<span id="page-30-0"></span>**[SWS\_RamTst\_00201]**

[RamTstAlgParams](#page-85-0) - shall be

[RESULT\\_OK](#page-33-4).

[RamTstAlgParams](#page-85-0)) - shall be

cell in this block.

fully.

c

c

example:

is detected).c

*Upstream requirements:* [SRS\\_RamTst\\_13812](#page-22-2)

This requirement shall ensure reproducible behavior.

dIf the configuration parameter [RamTstTestPolicy](#page-92-0) for a block is set to [RAMTEST\\_-](#page-92-2) [DESTRUCTIVE](#page-92-2), the test algorithm shall fill the tested cells after the test with the bit pattern defined for this block by parameter [RamTstFillPattern](#page-91-0) (given that no error

Hint: For a transparent test algorithm, specifying this option would mean runtime overhead. For a non-transparent algorithm, the runtime overhead can be minimized, if the

<span id="page-30-1"></span>**[SWS\_RamTst\_00202]** dThe overall test result - for the set of blocks in the current

• [RAMTST\\_RESULT\\_NOT\\_TESTED](#page-33-5) if no test was started yet (after reset or de-init).

• [RAMTST\\_RESULT\\_UNDEFINED](#page-33-6) if a test was started, not all blocks have yet been

• [RAMTST\\_RESULT\\_OK](#page-33-4) if all blocks have been tested with result status [RAMTST\\_-](#page-33-4)

• [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3) if at least one block test result is [RAMTST\\_RESULT\\_-](#page-33-3)

[NOT\\_OK](#page-33-3) regardless whether all blocks have been already tested or not.

<span id="page-30-2"></span>**[SWS\_RamTst\_00207]** dThe test result for a specific block (identified in the given

• [RAMTST\\_RESULT\\_NOT\\_TESTED](#page-33-5) if this block is considered as not yet tested.

• [RAMTST\\_RESULT\\_OK](#page-33-4) if all memory cells in this block have been tested sucess-

• [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3) if a failure has been detected for at least one memory

For a given processor type, memory layout and fault model, not all possible combinations of test algorithms, block configurations and their attributes make sense. For

31 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

• [RAMTST\\_RESULT\\_UNDEFINED](#page-33-6) if a test on this block is running.

fill pattern corresponds to a constant value left behind by the algorithm anyhow.

tested and no block result is [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3).

• The implementer might want to exclude a certain combination of test algorithm

• A certain test algorithm might have to be excluded from background tests due to

• Some memory blocks might have to be excluded from background tests due to performance reasons or because an exclusive access cannot be guaranteed un-

<span id="page-31-0"></span>**[SWS\_RamTst\_00203]** dThe implementer shall document possible restrictions for the combination of configuration parameters and for their usage in background/foreground tests. Where applicable, he shall support this by the definition of predefined or recommended configuration parameter values attached to the BSW Module Description.c

32 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

and [RamTstTestPolicy](#page-92-0).

This leads to the following requirement:

der normal operation (e.g. for shared memory).

performance reason.

<span id="page-32-0"></span>**8 API specification**

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std Std\_Types.h Std\_ReturnType

This chapter lists data type definitions for the included variables and constants.

**[SWS\_RamTst\_00098] Definition of imported datatypes of module RamTst** d

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-32-4"></span>**[SWS\_RamTst\_01011] Definition of datatype RamTst\_ConfigType**

33 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-32-1"></span>**8.1 Imported types**

<span id="page-32-2"></span>**8.2 Type definitions**

<span id="page-32-3"></span>**8.2.1 RamTst\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-21-7)

<span id="page-32-5"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the RamTst module.

*Name* RamTst\_ConfigType

*Kind* Structure

*Available via* RamTst.h

c

d

c

*Elements*

<span id="page-33-7"></span>0x00 The RAM Test is not initialized or not usable.

started in foreground or to be allowed in

0x01 The RAM Test is stopped and ready to be

0x03 The background RAM Test is waiting to be

background.

resumed.

<span id="page-33-9"></span>0x00 The RAM Test is not executed.

result.

0x03 The RAM Test is currently running.

<span id="page-33-4"></span>0x02 The RAM Test has been tested with NOT-OK

RAMTST\_RESULT\_OK 0x01 The RAM Test has been tested with OK result

0x02 The RAM Test is currently running.

<span id="page-33-0"></span>**8.2.2 RamTst\_ExecutionStatusType**

*Name* RamTst\_ExecutionStatusType

<span id="page-33-8"></span>UNINIT

<span id="page-33-10"></span>STOPPED

<span id="page-33-11"></span>RUNNING

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-8)

<span id="page-33-1"></span>**8.2.3 RamTst\_TestResultType**

*Name* RamTst\_TestResultType

<span id="page-33-5"></span>TESTED

<span id="page-33-3"></span>OK

*Kind* Enumeration

*Available via* RamTst.h

value after a reset.c

*Range*

c

<span id="page-33-12"></span>SUSPENDED

RAMTST\_EXECUTION\_

RAMTST\_EXECUTION\_

RAMTST\_EXECUTION\_

RAMTST\_EXECUTION\_

[EXECUTION\\_UNINIT](#page-33-8) shall be the default value after a reset.c

RAMTST\_RESULT\_NOT\_

RAMTST\_RESULT\_NOT\_

<span id="page-33-6"></span>RAMTST\_RESULT\_ UNDEFINED

*Kind* Enumeration

*Available via* RamTst.h

<span id="page-33-2"></span>**[SWS\_RamTst\_00006]**

*Range*

c

**[SWS\_RamTst\_00189] Definition of datatype RamTst\_ExecutionStatusType** d

*Description* This is a status value returned by the API service RamTst\_GetExecutionStatus().

dFor the type [RamTst\\_ExecutionStatusType](#page-33-7), the enumeration value [RAMTST\\_-](#page-33-8)

**[SWS\_RamTst\_00190] Definition of datatype RamTst\_TestResultType** d

*Description* This is a status value returned by the API service RamTst\_GetTestResult().

**[SWS\_RamTst\_00012]** dFor the type [RamTst\\_TestResultType](#page-33-9) (of the overall test result), the enumeration value [RAMTST\\_RESULT\\_NOT\\_TESTED](#page-33-5) shall be the default

34 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

For more details on the usage of this status see chapter [7.3.](#page-29-0)

*Range* 0...255 – –

the default value of the corresponding variable after reset.c

<span id="page-34-4"></span>RAMTST\_ALGORITHM\_

CHECKERBOARD\_TEST

RAMTST\_WALK\_PATH\_

RAMTST\_TRANSP\_ GALPAT\_TEST

RAMTST\_ABRAHAM\_

*Description* This is a value returned by the API service RamTst\_GetTestAlgorithm().

UNDEFINED

RAMTST\_

TEST

TEST

*Description* Data type used to identify a set of configuration parameters for a test algorithm.

**[SWS\_RamTst\_00227] Definition of datatype RamTst\_AlgorithmType** d

**[SWS\_RamTst\_00188]** dFor the type [RamTst\\_AlgParamsIdType](#page-34-2), the value 0 shall indicate, that no test parameters (and thus no test algorithm) is selected. This shall be

RAMTST\_MARCH\_TEST 0x02 March test algorithm

RAMTST\_GALPAT\_TEST 0x04 Galpat test algorithm

**[SWS\_RamTst\_00013]** dFor the type [RamTst\\_AlgorithmType](#page-34-3), the enumeration

35 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

value [RAMTST\\_ALGORITHM\\_UNDEFINED](#page-34-4) shall be the default value after reset.c

<span id="page-34-3"></span>0x00 Undefined algorithm (uninitialized value)

0x01 Checkerboard test algorithm

0x03 Walk path test algorithm

0x06 Abraham test algorithm

0x05 Transparent Galpat test algorithm

**[SWS\_RamTst\_00191] Definition of datatype RamTst\_AlgParamsIdType** d

<span id="page-34-0"></span>**8.2.4 RamTst\_AlgParamsIdType**

<span id="page-34-2"></span>*Name* RamTst\_AlgParamsIdType

*Kind* Type *Derived from* uint8

*Available via* RamTst.h

<span id="page-34-1"></span>**8.2.5 RamTst\_AlgorithmType**

*Name* RamTst\_AlgorithmType

*Kind* Enumeration

*Available via* RamTst.h

c

*Range*

c

<span id="page-35-3"></span>**[SWS\_RamTst\_00058]**

*Kind* Type *Derived from* uint32

*Available via* RamTst.h

*Kind* Type *Derived from* uint16

*Available via* RamTst.h

<span id="page-35-2"></span>**8.3 Function definitions**

d

c

c

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-21-9)

the implementer (or by a code generator).

<span id="page-35-0"></span>**8.2.6 RamTst\_NumberOfTestedCellsType**

<span id="page-35-5"></span>*Name* RamTst\_NumberOfTestedCellsType

*Description* Data type of number of tested RAM cells

<span id="page-35-1"></span>**8.2.7 RamTst\_NumberOfBlocksType**

<span id="page-35-4"></span>*Name* RamTst\_NumberOfBlocksType

*Range* 1...(2ˆ32-1) – –

*Range* 1...65535 – –

This is a list of functions provided for upper layer modules.

rithms selected at pre-compile time.c

dThe type [RamTst\\_AlgorithmType](#page-34-3) shall contain only the enumerations of the algo-

Note that if vendor specific algorithms were defined (see [\[SWS\\_RamTst\\_00205\]](#page-94-2)), the enumeration fields of [RamTst\\_AlgorithmType](#page-34-3) should be extended accordingly by

**[SWS\_RamTst\_00173] Definition of datatype RamTst\_NumberOfTestedCellsType**

**[SWS\_RamTst\_00174] Definition of datatype RamTst\_NumberOfBlocksType** d

*Description* Data type used to identify or count RAM blocks given in the test configuration parameters.

36 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-36-0"></span>**8.3.1 RamTst\_Init**

*Service Name* RamTst\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

<span id="page-36-4"></span>**[SWS\_RamTst\_01012]**

NULL\_PTR value.

<span id="page-36-2"></span>**[SWS\_RamTst\_00007]**

*Syntax* void RamTst\_Init (

<span id="page-36-5"></span>)

*Description* Service for RAM Test initialization.

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-21-7)

Note: See also [\[SWS\\_RamTst\\_00093\]](#page-65-2) in [10.2.1.](#page-65-0)

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-21-10) [SRS\\_SPAL\\_12057](#page-22-9)

[sId](#page-82-1)) as configured by its [RamTstAlgParams](#page-85-0) container.c

d

c

<span id="page-36-3"></span>**[SWS\_RamTst\_00099] Definition of API function RamTst\_Init**

<span id="page-36-1"></span>[const RamTst\\_ConfigType\\*](#page-32-5) ConfigPtr

dThe Configuration pointer [ConfigPtr](#page-36-5) shall always have a NULL\_PTR value.c

The Configuration pointer [ConfigPtr](#page-36-5) is currently not used and shall therefore be set

dThe function [RamTst\\_Init](#page-36-1) shall initialize all RAM Test relevant registers and global variables and change the execution status to [RAMTST\\_EXECUTION\\_STOPPED](#page-33-10). The test is initialized to use the default test parameter set ([RamTstDefaultAlgParam-](#page-82-1)

**[SWS\_RamTst\_00096]** dIf the DET is enabled and the execution status of the RAM Test is not [RAMTST\\_EXECUTION\\_UNINIT](#page-33-8), the function [RamTst\\_Init](#page-36-1) shall report the error value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET, and then immediately return.c

37 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-21-10) [SRS\\_BSW\\_00358](#page-21-11)

<span id="page-37-0"></span>**8.3.2 RamTst\_DeInit**

d

c

*Upstream requirements:* [SRS\\_SPAL\\_12163](#page-22-10)

*Syntax* void RamTst\_DeInit (

<span id="page-37-2"></span>void )

*Description* Service for RAM Test deinitialization.

*Service Name* RamTst\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

known software behavior.

*Service Name* RamTst\_Stop

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Syntax* void RamTst\_Stop (

<span id="page-37-3"></span>void )

<span id="page-37-1"></span>**8.3.3 RamTst\_Stop**

<span id="page-37-4"></span>**[SWS\_RamTst\_00146] Definition of API function RamTst\_DeInit**

**[SWS\_RamTst\_00147]** dThe function [RamTst\\_DeInit](#page-37-2) shall deinitialize all RAM Test relevant registers and global variables that were initialized by [RamTst\\_Init](#page-36-1) and

If the RAM Test is in the [RAMTST\\_EXECUTION\\_UNINIT](#page-33-8) state after a [RamTst\\_DeInit](#page-37-2) call, a call to any RamTst Module function (except [RamTst\\_Init](#page-36-1)) may result in un-

5

38 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

change the execution status to [RAMTST\\_EXECUTION\\_UNINIT](#page-33-8).c

**[SWS\_RamTst\_00100] Definition of API function RamTst\_Stop** d

4

**[SWS\_RamTst\_00014]** dWhen the [RamTst\\_Stop](#page-37-3) function is called, [RamTst\\_Main-](#page-53-3)[Function](#page-53-3) shall still finish the current atomic sequence (if it is executing), and afterward the status shall be set to [RAMTST\\_EXECUTION\\_STOPPED](#page-33-10). The test result is retained,

**[SWS\_RamTst\_00148]** dAfter a [RamTst\\_Stop](#page-37-3) call, [RamTst\\_MainFunction](#page-53-3) shall not begin testing again when called by the scheduler until after a [RamTst\\_Allow](#page-38-1) call.c

dIf the DET is enabled and the execution status of the RAM Test is not [RAMTST\\_-](#page-33-11) [EXECUTION\\_RUNNING](#page-33-11) or [RAMTST\\_EXECUTION\\_SUSPENDED](#page-33-12), the function [RamTst\\_-](#page-37-3) [Stop](#page-37-3) shall report the error value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET, and then

The [RamTst\\_Stop](#page-37-3) API can be enabled or disabled by the configuration parameter

5

39 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

*Parameters (out)* None *Return value* None

*Available via* RamTst.h

<span id="page-38-2"></span>**[SWS\_RamTst\_00033]**

immediately return.c

<span id="page-38-0"></span>**8.3.4 RamTst\_Allow**

*Service Name* RamTst\_Allow

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void RamTst\_Allow (

<span id="page-38-1"></span>void )

c

*Description* Service for stopping the RAM Test.

but test parameters and loop data are not.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-12) [SRS\\_SPAL\\_12448](#page-23-0)

[RamTstStopApi](#page-74-0) within the container [RamTstCommon](#page-68-1).

**[SWS\_RamTst\_00149] Definition of API function RamTst\_Allow** d

*Description* Service for continuing the RAM Test after calling 'RamTst\_Stop.

4

**[SWS\_RamTst\_00169]** dThe function [RamTst\\_Allow](#page-38-1) shall permit the [RamTst\\_-](#page-53-3) [MainFunction](#page-53-3) to perform testing at its next scheduled call, if it had been stopped. Therefore, it shall change the execution status to [RAMTST\\_EXECUTION\\_RUNNING](#page-33-11), if it has been [RAMTST\\_EXECUTION\\_STOPPED](#page-33-10). The test shall be continued with the default test parameter set ([RamTstDefaultAlgParamsId](#page-82-1)) as configured by its [RamTstAl-](#page-85-0)

dIf DET is enabled and the execution status is not [RAMTST\\_EXECUTION\\_STOPPED](#page-33-10), the function [RamTst\\_Allow](#page-38-1) shall report the error value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to

The [RamTst\\_Allow](#page-38-1) API can be enabled or disabled by the configuration parameter

*Description* Service for suspending current operation of background RAM Test, until RESUME is called.

**[SWS\_RamTst\_00171]** dThe function [RamTst\\_Suspend](#page-39-1) shall temporarily prohibit the [RamTst\\_MainFunction](#page-53-3) from performing tests at its next scheduled call. When

40 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**[SWS\_RamTst\_00150] Definition of API function RamTst\_Suspend** d

*Available via* RamTst.h

[gParams](#page-85-0) container.c

<span id="page-39-2"></span>**[SWS\_RamTst\_00170]**

<span id="page-39-0"></span>**8.3.5 RamTst\_Suspend**

*Service ID [hex]* 0x0d

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

c

*Service Name* RamTst\_Suspend

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void RamTst\_Suspend (

<span id="page-39-1"></span>void )

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-21-12)

the DET, and then immediately return.c

[RamTstAllowApi](#page-69-0) within the container [RamTstCommon](#page-68-1).

c

[RamTst\\_Suspend](#page-39-1) is called and the execution status is [RAMTST\\_EXECUTION\\_RUN-](#page-33-11)[NING](#page-33-11), testing stops after the current atomic sequence, test result and current test states are retained and the execution status is changed to [RAMTST\\_EXECUTION\\_-](#page-33-12)

dIf DET is enabled and the execution status is not [RAMTST\\_EXECUTION\\_RUNNING](#page-33-11), the function [RamTst\\_Suspend](#page-39-1) shall report the error value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5)

The [RamTst\\_Suspend](#page-39-1) API can be enabled or disabled by the configuration parameter

[SUSPENDED](#page-33-12).c

<span id="page-40-2"></span>**[SWS\_RamTst\_00172]**

<span id="page-40-0"></span>**8.3.6 RamTst\_Resume**

*Service ID [hex]* 0x0e

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

c

*Service Name* RamTst\_Resume

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void RamTst\_Resume (

<span id="page-40-1"></span>void )

[NING](#page-33-11) if it has been [RAMTST\\_EXECUTION\\_SUSPENDED](#page-33-12).c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-21-12)

to the DET, and then immediately return.c

[RamTstSuspendApi](#page-75-0) within the container [RamTstCommon](#page-68-1).

**[SWS\_RamTst\_00101] Definition of API function RamTst\_Resume** d

*Description* Service for allowing to continue the background RAM Test at the point is was suspended.

**[SWS\_RamTst\_00018]** dThe function [RamTst\\_Resume](#page-40-1) shall permit the [RamTst\\_-](#page-53-3) [MainFunction](#page-53-3) to continue testing at the point where it was suspended, at its next scheduled call. Testing continues according to the saved test states. The function [RamTst\\_Resume](#page-40-1) shall change the execution status to [RAMTST\\_EXECUTION\\_RUN-](#page-33-11)

41 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-41-2"></span>**[SWS\_RamTst\_00037]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-12) [SRS\\_SPAL\\_12448](#page-23-0)

[RamTstResumeApi](#page-73-0) within the container [RamTstCommon](#page-68-1).

<span id="page-41-0"></span>**8.3.7 RamTst\_GetExecutionStatus**

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-21-13)

*Service Name* RamTst\_GetExecutionStatus

*Return value* [RamTst\\_ExecutionStatus](#page-33-7) [Type](#page-33-7)

*Upstream requirements:* [SRS\\_RamTst\\_13810](#page-22-11)

*Service ID [hex]* 0x04

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* RamTst.h

<span id="page-41-4"></span>**[SWS\_RamTst\_00019]**

ecution status.c

[Common](#page-68-1).

<span id="page-41-1"></span>void )

*Description* Service returns the current RAM Test execution status.

dIf DET is enabled and the execution status of the RAM Test module is not [RAMTST\\_-](#page-33-12) [EXECUTION\\_SUSPENDED](#page-33-12), the function [RamTst\\_Resume](#page-40-1) shall report the error value

The [RamTst\\_Resume](#page-40-1) API can be enabled or disabled by the configuration parameter

<span id="page-41-3"></span>**[SWS\_RamTst\_00102] Definition of API function RamTst\_GetExecutionStatus**

See type definition

dThe function [RamTst\\_GetExecutionStatus](#page-41-1) shall return the current RAM Test ex-

The [RamTst\\_GetExecutionStatus](#page-41-1) API can be enabled or disabled by the configuration parameter [RamTstGetExecutionStatusApi](#page-71-0) within the container [RamTst-](#page-68-1)

42 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

*Syntax* [RamTst\\_ExecutionStatusType](#page-33-7) RamTst\_GetExecutionStatus (

[RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET, and then immediately return.c

<span id="page-42-0"></span>**8.3.8 RamTst\_GetTestResult**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-21-13)

*Service Name* RamTst\_GetTestResult

*Service ID [hex]* 0x05

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* RamTst.h

<span id="page-42-5"></span>**[SWS\_RamTst\_00024]**

<span id="page-42-2"></span>void )

*Return value* [RamTst\\_TestResultType](#page-33-9) See type definition *Description* Service returns the current RAM Test result.

*Upstream requirements:* [SRS\\_RamTst\\_13810](#page-22-11)

<span id="page-42-1"></span>**8.3.9 RamTst\_GetTestResultPerBlock**

*Upstream requirements:* [SRS\\_RamTst\\_13810](#page-22-11)

*Service Name* RamTst\_GetTestResultPerBlock

)

*Service ID [hex]* 0x06

<span id="page-42-4"></span>**[SWS\_RamTst\_00103] Definition of API function RamTst\_GetTestResult**

dThe function [RamTst\\_GetTestResult](#page-42-2) shall return the current RAM test result.c

The [RamTst\\_GetTestResult](#page-42-2) API can be enabled or disabled by the configuration

<span id="page-42-6"></span>**[SWS\_RamTst\_00104] Definition of API function RamTst\_GetTestResultPerBlock**

<span id="page-42-3"></span>5

43 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

parameter [RamTstGetTestResultApi](#page-72-0) within the container [RamTstCommon](#page-68-1).

The test result is determined according to [\[SWS\\_RamTst\\_00202\]](#page-30-1).

*Syntax* [RamTst\\_TestResultType](#page-33-9) RamTst\_GetTestResultPerBlock ( [RamTst\\_NumberOfBlocksType](#page-35-4) BlockID

*Syntax* [RamTst\\_TestResultType](#page-33-9) RamTst\_GetTestResult (

<span id="page-43-2"></span>4

dThe function [RamTst\\_GetTestResultPerBlock](#page-42-3) shall return the current RAM test

dIf DET is enabled and the [BlockID](#page-43-2) is out of range, the function [RamTst\\_-](#page-42-3) [GetTestResultPerBlock](#page-42-3) shall report the error value [RAMTST\\_E\\_OUT\\_OF\\_RANGE](#page-26-6)

Hint: "Out of range" means here, that the [BlockID](#page-43-2) does not match to one of the values configured for the currently selected [RamTstAlgParams](#page-85-0)/ [RamTstBlockParams](#page-90-0)/

The [RamTst\\_GetTestResultPerBlock](#page-42-3) API can be enabled or disabled by the configuration parameter [RamTstGetTestResultPerBlockApi](#page-72-1) within the container

44 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

The test result per block is determined according to [\[SWS\\_RamTst\\_00207\]](#page-30-2).

to the DET and return the test result value [RAMTST\\_RESULT\\_UNDEFINED](#page-33-6).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* RamTst.h

result for the specified block.c

<span id="page-43-1"></span>**[SWS\_RamTst\_00038]**

<span id="page-43-0"></span>**[SWS\_RamTst\_00039]**

[RamTstCommon](#page-68-1).

c

*Parameters (in)* BlockID Identifies the block

*Return value* [RamTst\\_TestResultType](#page-33-9) See type definition

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-12) [SRS\\_SPAL\\_12448](#page-23-0)

[RamTstBlockId](#page-90-1), see [\[ECUC\\_RamTst\\_00143\]](#page-90-2).

*Upstream requirements:* [SRS\\_RamTst\\_13810](#page-22-11)

*Description* Service returns the current RAM Test result for the specified block.

<span id="page-44-0"></span>**8.3.10 RamTst\_GetVersionInfo**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-21-14)

*Service Name* RamTst\_GetVersionInfo

*Service ID [hex]* 0x0a

*Return value* None

to the DET module.c

*Available via* RamTst.h

<span id="page-44-1"></span>**8.3.11 RamTst\_GetAlgParams**

*Service Name* RamTst\_GetAlgParams

*Service ID [hex]* 0x12

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-44-3"></span>void )

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void RamTst\_GetVersionInfo (

*Description* Service returns the version information of this module.

)

<span id="page-44-4"></span>**[SWS\_RamTst\_00109] Definition of API function RamTst\_GetVersionInfo**

<span id="page-44-2"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to the location / address where to store the version

**[SWS\_RamTst\_00222]** dIf the function [RamTst\\_GetVersionInfo](#page-44-2) is called with a NULL pointer as parameter, it shall return immediately without any further action, and If DET is enabled, this function shall report the error value [RAMTST\\_E\\_PARAM\\_POINTER](#page-26-7)

The [RamTst\\_GetVersionInfo](#page-44-2) API can be enabled or disabled by the configuration

parameter [RamTstVersionInfoApi](#page-75-1) within the container [RamTstCommon](#page-68-1).

**[SWS\_RamTst\_00193] Definition of API function RamTst\_GetAlgParams** d

5

45 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

*Syntax* [RamTst\\_AlgParamsIdType](#page-34-2) RamTst\_GetAlgParams (

information of this module.

4

**[SWS\_RamTst\_00194]** dThe function [RamTst\\_GetAlgParams](#page-44-3) shall return the ID of the currently selected test algorithm parameter set (i.e. the ID of the currently selected

The [RamTst\\_GetAlgParams](#page-44-3) API can be enabled or disabled by the configuration

**[SWS\_RamTst\_00106] Definition of API function RamTst\_GetTestAlgorithm** d

**[SWS\_RamTst\_00021]** dThe function [RamTst\\_GetTestAlgorithm](#page-45-1) shall return the

The [RamTst\\_GetTestAlgorithm](#page-45-1) API can be enabled or disabled by the configuration parameter [RamTstGetTestAlgorithmApi](#page-72-2) within the container [RamTstCom-](#page-68-1)

46 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

parameter [RamTstGetAlgParamsApi](#page-70-0) within the container [RamTstCommon](#page-68-1).

*Description* Service returns the ID of the current RAM Test algorithm parameter set.

[RamTstAlgParams](#page-85-0) in the container [RamTstConfigParams](#page-81-1)).c

*Syntax* [RamTst\\_AlgorithmType](#page-34-3) RamTst\_GetTestAlgorithm (

See type definition.

*Parameters (out)* None

*Available via* RamTst.h

c

*Return value* [RamTst\\_AlgParamsId](#page-34-2)

<span id="page-45-0"></span>**8.3.12 RamTst\_GetTestAlgorithm**

*Service Name* RamTst\_GetTestAlgorithm

*Service ID [hex]* 0x07

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* RamTst.h

current RAM Test algorithm.c

c

[mon](#page-68-1).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-45-1"></span>void )

*Return value* [RamTst\\_AlgorithmType](#page-34-3) See type definition *Description* Service returns the current RAM Test algorithm.

[Type](#page-34-2)

<span id="page-46-0"></span>**8.3.13 RamTst\_GetNumberOfTestedCells**

*Upstream requirements:* [SRS\\_RamTst\\_13809](#page-22-12)

*Service Name* RamTst\_GetNumberOfTestedCells

*Service ID [hex]* 0x09

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* RamTst.h

tainer [RamTstCommon](#page-68-1).

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

<span id="page-46-1"></span>**8.3.14 RamTst \_SelectAlgParams**

*Upstream requirements:* [SRS\\_RamTst\\_13804](#page-22-13)

*Service Name* RamTst\_SelectAlgParams

)

*Syntax* void RamTst\_SelectAlgParams (

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Return value* [RamTst\\_NumberOf](#page-35-5)

<span id="page-46-2"></span>void )

[TestedCellsType](#page-35-5)

read the current number of tested cells per cycle.c

**Cells**

d

c

d

<span id="page-46-5"></span>**[SWS\_RamTst\_00108] Definition of API function RamTst\_GetNumberOfTested**

Number of currently tested cells per cycle.

*Syntax* [RamTst\\_NumberOfTestedCellsType](#page-35-5) RamTst\_GetNumberOfTestedCells (

*Description* Service returns the current number of tested cells per main-function cycle.

**[SWS\_RamTst\_00034]** dThe function [RamTst\\_GetNumberOfTestedCells](#page-46-2) shall

The [RamTst\\_GetNumberOfTestedCells](#page-46-2) API can be enabled or disabled by the configuration parameter [RamTstGetNumberOfTestedCellsApi](#page-71-1) within the con-

<span id="page-46-4"></span>**[SWS\_RamTst\_00105] Definition of API function RamTst\_SelectAlgParams**

[RamTst\\_AlgParamsIdType](#page-34-2) NewAlgParamsId

<span id="page-46-3"></span>5

47 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

4

dThe function [RamTst\\_SelectAlgParams](#page-46-3) shall select the test parameter set (i.e. one of the [RamTstAlgParams](#page-85-0) in the container [RamTstConfigParams](#page-81-1)) to be used

Note: Depending on the configured content of [RamTstAlgParams](#page-85-0), this function may be used to select a different test algorithm. But the function may also be used to select

**[SWS\_RamTst\_00085]** dThe function [RamTst\\_SelectAlgParams](#page-46-3) shall re-initialize all RAM Test relevant registers and global variables with the values for the "NewAlg

dIf DET is enabled and the parameter "NewAlgParamsId" is out of range, the function [RamTst\\_SelectAlgParams](#page-46-3) shall report the error value [RAMTST\\_E\\_OUT\\_OF\\_RANGE](#page-26-6)

Hint: "Out of range" means, that the "NewAlgParamsId" does not match to one of the configured values for [RamTstAlgParams](#page-85-0)/ [RamTstAlgParamsId](#page-86-1), see

dIf DET is enabled and the execution status of the RAM Test module is not [RAMTST\\_-](#page-33-10) [EXECUTION\\_STOPPED](#page-33-10), the function [RamTst\\_SelectAlgParams](#page-46-3) shall report the error value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET, then immediately return from the

48 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

to the DET, leaving the current [RamTstAlgParams](#page-85-0) unchanged.c

a different set of blocks (e.g. for foreground testing) for the same test algorithm.

*Parameters (in)* NewAlgParamsId Identifies the parameter set to be used.

*Description* Service used to set the test algorithm and its parameter set.

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

*Upstream requirements:* [SRS\\_RamTst\\_13804](#page-22-13)

<span id="page-47-1"></span>**[SWS\_RamTst\_00083]**

by the RAM Test module.c

ParamsId".c

<span id="page-47-2"></span>**[SWS\_RamTst\_00084]**

[\[ECUC\\_RamTst\\_00179\]](#page-86-2).

<span id="page-47-0"></span>**[SWS\_RamTst\_00097]**

function.c

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-23-0)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-21-12)

c

**[SWS\_RamTst\_00094]** dThe function [RamTst\\_SelectAlgParams](#page-46-3) shall initialize the test result status (according to [\[SWS\\_RamTst\\_00207\]](#page-30-2) and [\[SWS\\_RamTst\\_00202\]](#page-30-1)).c

Hint: It makes no sense to keep the previous test results at this point (as it was specified in former version of this document), since the block structure might change due to the selected parameter set, so the previous result could no longer be interpreted. If the test environment wants to save the previous results, it can easily retrieve them via [RamTst\\_GetTestResult](#page-42-2) or [RamTst\\_GetTestResultPerBlock](#page-42-3) before calling

The [RamTst\\_SelectAlgParams](#page-46-3) API can be enabled or disabled by the configuration parameter [RamTstSelectAlgParamsApi](#page-74-1) within the container [RamTstCommon](#page-68-1).

<span id="page-48-3"></span>**[SWS\_RamTst\_00107] Definition of API function RamTst\_ChangeNumberOf**

[RamTst\\_NumberOfTestedCellsType](#page-35-5) NewNumberOfTestedCells

<span id="page-48-1"></span>See type definition

dThe function [RamTst\\_ChangeNumberOfTestedCells](#page-48-1) shall change the current

49 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[RamTst\\_SelectAlgParams](#page-46-3).

**TestedCells**

d

c

<span id="page-48-0"></span>**8.3.15 RamTst\_ChangeNumberOfTestedCells**

*Service Name* RamTst\_ChangeNumberOfTestedCells

)

<span id="page-48-4"></span>Cells

*Upstream requirements:* [SRS\\_RamTst\\_13800](#page-22-14)

number of tested cells (for background tests).c

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

<span id="page-48-2"></span>**[SWS\_RamTst\_00036]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant *Parameters (in)* NewNumberOfTested

*Upstream requirements:* [SRS\\_RamTst\\_13800,](#page-22-14) [SRS\\_RamTst\\_13809](#page-22-12)

*Syntax* void RamTst\_ChangeNumberOfTestedCells (

*Description* Service changes the current number of tested cells.

<span id="page-49-2"></span>**[SWS\_RamTst\_00040]**

<span id="page-49-3"></span>**[SWS\_RamTst\_00095]**

tainer [RamTstCommon](#page-68-1).

<span id="page-49-0"></span>**8.3.16 RamTst\_RunFullTest**

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

selected [RamTstAlgParams](#page-85-0).c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-49-1"></span>*Service Name* RamTst\_RunFullTest

*Syntax* void RamTst\_RunFullTest ( void )

*Description* Service for executing the full RAM Test in the foreground.

changed.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-12) [SRS\\_SPAL\\_12448](#page-23-0)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-21-12) [SRS\\_SPAL\\_12448](#page-23-0)

value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET.c

dIf DET is enabled and the parameter [NewNumberOfTestedCells](#page-48-4) is out of range (min= MinNumberOfTestedCells / max = MaxNumberOfTestedCells), the function [RamTst\\_ChangeNumberOfTestedCells](#page-48-1) shall report the error value [RAMTST\\_E\\_-](#page-26-6) [OUT\\_OF\\_RANGE](#page-26-6) to the DET. The function shall leave the number of tested cells un-

dIf the execution status of the RAM Test module is not in the status [RAMTST\\_EXE-](#page-33-10)[CUTION\\_STOPPED](#page-33-10), the function [RamTst\\_ChangeNumberOfTestedCells](#page-48-1) shall not change the current number of tested cells and (if DET is enabled) shall report the error

The [RamTst\\_ChangeNumberOfTestedCells](#page-48-1) API can be enabled or disabled by the configuration parameter [RamTstChangeNumOfTestedCellsApi](#page-70-1) within the con-

**[SWS\_RamTst\_00196]** dIf the RAM Test execution status is [RAMTST\\_EXECUTION\\_-](#page-33-10) [STOPPED](#page-33-10), the function [RamTst\\_RunFullTest](#page-49-1) shall test all RAM blocks defined in the

50 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**[SWS\_RamTst\_00195] Definition of API function RamTst\_RunFullTest** d

<span id="page-50-0"></span>**[SWS\_RamTst\_00210]**

<span id="page-50-1"></span>**[SWS\_RamTst\_00213]**

[RAM\\_FAILURE](#page-28-4) to the DEM.c

[\[SWS\\_RamTst\\_00002\]](#page-18-3).

age especially for coupling faults.

Implementation Hints:

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-21-12)

[TION\\_STOPPED](#page-33-10) before returning.c

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-21-5)

dIf DET is enabled and the execution status of the RAM Test module is not [RAMTST\\_-](#page-33-10) [EXECUTION\\_STOPPED](#page-33-10), the function [RamTst\\_RunFullTest](#page-49-1) shall report the error

**[SWS\_RamTst\_00211]** dIf the RAM Test execution status is [RAMTST\\_EXECUTION\\_-](#page-33-10) [STOPPED](#page-33-10), the function [RamTst\\_RunFullTest](#page-49-1) shall set the execution status to [RAMTST\\_EXECUTION\\_RUNNING](#page-33-11) during the test and set it back to [RAMTST\\_EXECU-](#page-33-10)

**[SWS\_RamTst\_00212]** dThe function [RamTst\\_RunFullTest](#page-49-1) shall update the test

dThe function [RamTst\\_RunFullTest](#page-49-1) shall update the overall test result status according to [\[SWS\\_RamTst\\_00202\]](#page-30-1). If at least one block test result is [RAMTST\\_RE-](#page-33-3)[SULT\\_NOT\\_OK](#page-33-3), then the function shall report the production error [RAMTST\\_RUNFL\\_-](#page-28-4)

The [RamTst\\_RunFullTest](#page-49-1) API can be enabled or disabled by the configuration pa-

Destruction or restoration of the memory content are handled according to the require-

For pre-conditions on the function [RamTst\\_RunFullTest](#page-49-1), see requirement

For reasons of effiency and optimum fault coverage, the implementation of [RamTst\\_-](#page-49-1) [RunFullTest](#page-49-1) shall assume, that it has exclusive access to all memory blocks contained in its [RamTstAlgParams](#page-85-0) during the call. This allows to apply the test algorithm on a wider range of memory than in background test, which increases the fault cover-

Thus it is the responsibility of the test environment, to either provide appropriate resource locking, or to call the function in an ECU mode, where the memory blocks of the selected [RamTstAlgParams](#page-85-0) are not in use. The test environment must also en-

A test algorithm usually requires various write and read cycles over a given range of memory. Some algorithms also require multiple walks through this range. It is up to the implementation, whether such a tested range corresponds to one block (which means,

51 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

sure, that [RamTst\\_MainFunction](#page-53-3) is not scheduled during the foreground test.

rameter [RamTstRunFullTestApi](#page-73-1) within the container [RamTstCommon](#page-68-1).

ments [\[SWS\\_RamTst\\_00200\]](#page-29-1) and [\[SWS\\_RamTst\\_00201\]](#page-30-0).

result status of single blocks according to [\[SWS\\_RamTst\\_00207\]](#page-30-2).c

value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET, and then immediately return.c

that the full test is split into several ranges) or even includes several or all blocks. This depends on performance issues and the assumed fault model. In any case, the test

**[SWS\_RamTst\_00197] Definition of API function RamTst\_RunPartialTest** d

*Parameters (in)* BlockId Identifies the single RAM block to be tested in the selected set of

**[SWS\_RamTst\_00198]** dIf the RAM Test execution status is [RAMTST\\_EXECUTION\\_-](#page-33-10) [STOPPED](#page-33-10) or [RAMTST\\_EXECUTION\\_SUSPENDED](#page-33-12), the function [RamTst\\_RunPartial-](#page-51-1)

dIf DET is enabled and the RAM test execution status is neither [RAMTST\\_EXECU-](#page-33-10)[TION\\_STOPPED](#page-33-10) nor [RAMTST\\_EXECUTION\\_SUSPENDED](#page-33-12), the function [RamTst\\_Run-](#page-51-1)[PartialTest](#page-51-1) shall report the error value [RAMTST\\_E\\_STATUS\\_FAILURE](#page-26-5) to the DET,

**[SWS\_RamTst\_00215]** dIf the RAM Test execution status is [RAMTST\\_EXECUTION\\_-](#page-33-10) [STOPPED](#page-33-10) or [RAMTST\\_EXECUTION\\_SUSPENDED](#page-33-12), the function [RamTst\\_RunPartial-](#page-51-1)[Test](#page-51-1) shall set the execution status to [RAMTST\\_EXECUTION\\_RUNNING](#page-33-11) during the test, and after the test shall set it back to the previous state (the state when the function was

52 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

RamTstAlgParams.

<span id="page-51-1"></span>[RamTst\\_NumberOfBlocksType](#page-35-4) BlockId

behavior must be clearly documented.

*Service Name* RamTst\_RunPartialTest

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

<span id="page-51-2"></span>**[SWS\_RamTst\_00214]**

and then immediately return.c

c

called).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void RamTst\_RunPartialTest (

*Description* Service for testing one RAM block in the foreground.

<span id="page-51-3"></span>)

[Test](#page-51-1) shall test the specified RAM block.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-21-12)

<span id="page-51-0"></span>**8.3.17 RamTst\_RunPartialTest**

<span id="page-52-1"></span>**[SWS\_RamTst\_00216]**

[RAM\\_FAILURE](#page-28-5) to the DEM.c

to [RAMTST\\_RESULT\\_NOT\\_OK](#page-33-3).c

Notes:

background test.

[\[SWS\\_RamTst\\_00002\]](#page-18-3).

applicable to one single block.

from lower layer modules.

<span id="page-52-0"></span>**8.4 Callback notifications**

Implementation Hints:

[RANGE](#page-26-6) to the DET and then immediately return.c

[gParams](#page-85-0)/ [RamTstBlockParams](#page-90-0)/ [RamTstBlockId](#page-90-1)).

ments [\[SWS\\_RamTst\\_00200\]](#page-29-1) and [\[SWS\\_RamTst\\_00201\]](#page-30-0).

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-21-5)

dThe function [RamTst\\_RunPartialTest](#page-51-1) shall update the test result status of the tested block according to [\[SWS\\_RamTst\\_00207\]](#page-30-2). If this block test result is [RAMTST\\_-](#page-33-3) [RESULT\\_NOT\\_OK](#page-33-3), then the function shall report the production error [RAMTST\\_PART\\_-](#page-28-5)

**[SWS\_RamTst\_00217]** dA successful partial foreground test shall set the block specific result to [RAMTST\\_RESULT\\_OK](#page-33-4). It shall not modify the overall test result. A failing partial foreground test shall set both, the block specific as well as the overall test result

<span id="page-52-2"></span>**[SWS\_RamTst\_00223]** dIf DET is enabled and the [BlockId](#page-51-3) is out of range, the function [RamTst\\_RunPartialTest](#page-51-1) shall report the error value [RAMTST\\_E\\_OUT\\_OF\\_-](#page-26-6)

'Out of range' in [\[SWS\\_RamTst\\_00223\]](#page-52-2) means that the [BlockId](#page-51-3) does not match to one of the configured values for the currently selected Block Identifier ([RamTstAl-](#page-85-0)

Updating the test results will overwrite the result from a previous test of this block and the overall test result in case of failure, including the result from a suspended

The [RamTst\\_RunPartialTest](#page-51-1) API can be enabled or disabled by the configuration

Destruction or restoration of the memory content is handled according to the require-

For pre-conditions on the function [RamTst\\_RunPartialTest](#page-51-1), see requirement

The implementation hints given for [RamTst\\_RunFullTest](#page-49-1) also apply here, as far as

Since the RAM Test is a driver module, it does not implement any callback functions

53 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

parameter [RamTstRunPartialTestApi](#page-73-2) within the container [RamTstCommon](#page-68-1).

<span id="page-53-1"></span>**8.5 Scheduled functions**

<span id="page-53-2"></span>**8.5.1 RamTst\_MainFunction**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-21-15)

<span id="page-53-3"></span>*Service Name* RamTst\_MainFunction

*Available via* SchM\_RamTst.h

the selected [RamTstAlgParams](#page-85-0).c

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-22-15)

*Upstream requirements:* [SRS\\_RamTst\\_13810](#page-22-11)

blocks according to [\[SWS\\_RamTst\\_00207\]](#page-30-2).c

*Service ID [hex]* 0x01

<span id="page-53-5"></span>**[SWS\_RamTst\_00008]**

[RamTstAlgParams](#page-85-0).c

<span id="page-53-4"></span>**[SWS\_RamTst\_00175]**

<span id="page-53-6"></span>**[SWS\_RamTst\_00010]**

any actions.c

*Syntax* void RamTst\_MainFunction ( void )

*Upstream requirements:* [SRS\\_RamTst\\_13809](#page-22-12)

*Description* Scheduled function for executing the RAM Test in the background.

For details refer to the chapter 8.5 "Scheduled functions" in [\[3,](#page-17-5) CP SWS BSWGeneral].

<span id="page-53-0"></span>**[SWS\_RamTst\_00110] Definition of scheduled function RamTst\_MainFunction**

dIf the RAM Test execution status is [RAMTST\\_EXECUTION\\_RUNNING](#page-33-11), the function [RamTst\\_MainFunction](#page-53-3) shall continue to test the RAM blocks defined in the selected

**[SWS\_RamTst\_00009]** dIf the RAM Test execution status is [RAMTST\\_EXECUTION\\_-](#page-33-11) [RUNNING](#page-33-11) and if no blocks have yet been tested (first call of the function), then the function [RamTst\\_MainFunction](#page-53-3) shall start testing with the first configured RAM block in

dIf the RAM Test execution status is not [RAMTST\\_EXECUTION\\_RUNNING](#page-33-11) when this API is called, the function [RamTst\\_MainFunction](#page-53-3) shall return immediately without

dThe function [RamTst\\_MainFunction](#page-53-3) shall update the test result status of single

54 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-54-0"></span>**[SWS\_RamTst\_00011]**

[RAM\\_FAILURE](#page-27-5) to the DEM.c

<span id="page-54-1"></span>**[SWS\_RamTst\_00059]**

[\[SWS\\_RamTst\\_00002\]](#page-18-3).

module belongs to the MCAL layer.

Implementation Hints:

Notes:

*Upstream requirements:* [SRS\\_RamTst\\_13809](#page-22-12)

[berOfTestedCells](#page-48-1) or by initialization.c

after a partial foreground test of the current block.

ments [\[SWS\\_RamTst\\_00200\]](#page-29-1) and [\[SWS\\_RamTst\\_00201\]](#page-30-0).

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-21-5) [SRS\\_RamTst\\_13810](#page-22-11)

dThe function [RamTst\\_MainFunction](#page-53-3) shall update the overall test result status according to [\[SWS\\_RamTst\\_00202\]](#page-30-1). If at least one block test result is [RAMTST\\_RE-](#page-33-3)[SULT\\_NOT\\_OK](#page-33-3), then the function shall report the production error [RAMTST\\_MAIN\\_-](#page-27-5)

**[SWS\_RamTst\_00047]** dAfter the function [RamTst\\_MainFunction](#page-53-3) has completed testing all RAM blocks configured in the selected [RamTstAlgParams](#page-85-0), the next call of

dThe function [RamTst\\_MainFunction](#page-53-3) shall test the defined number of RAM cells within one call. The defined number is specified by the function [RamTst\\_ChangeNum-](#page-48-1)

Updating the test results will overwrite the result from a previous test of the current block and the overall test result, including the case that the background test was resumed

Destruction or restoration of the memory content are handled according to the require-

For pre-conditions on the function [RamTst\\_MainFunction](#page-53-3), see requirement

In general, the actual test algorithm within one call of [RamTst\\_MainFunction](#page-53-3) must be performed within one or more atomic sequences. Only within one atomic sequence, the memory written by the algorithm is allowed to be corrupted during the test. This means, that the algorithm can be applied only to those cells accessed within one atomic sequence, so that the detection of coupling faults between cells (by background test)

An atomic sequence can either be declared as exclusive area via the BSW module description (see [\[5,](#page-17-7) RS BSW General], [SRS\_BSW\_00426]), leaving the actual locking method to the BSW Scheduler, or be directly implemented via interrupt locking (see [\[5,](#page-17-7) RS BSW General], [SRS\_BSW\_00429]). The latter is allowed, because the RAM test

55 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

is restricted to those cells which are included in one atomic sequence.

the function [RamTst\\_MainFunction](#page-53-3) shall restart the test from the beginning.c

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

<span id="page-55-0"></span>**8.6 Expected interfaces**

<span id="page-55-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-55-2"></span>**8.6.2 Optional interfaces**

<span id="page-55-3"></span>**8.6.3 Configurable interfaces**

Terms and definitions:

The target function is usually a callback function.

of the module.

**Tst** d

c

*Upstream requirements:* [SRS\\_BSW\\_00339](#page-21-5)

*API Function Header File Description*

*API Function Header File Description*

the module.

**RamTst**

d

c

In this chapter all interfaces required from other modules are listed.

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-55-4"></span>**[SWS\_RamTst\_00111] Definition of mandatory interfaces required by module**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

This chapter defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_RamTst\_00112] Definition of optional interfaces requested by module Ram**

In this chapter, all interfaces are listed where the target function could be configured.

56 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

Det\_ReportError Det.h Service to report development errors.

**Reentrant:** interface is expected to be reentrant

<span id="page-56-0"></span>**8.6.3.1 RamTst\_TestCompletedNotification**

*Upstream requirements:* [SRS\\_RamTst\\_13820](#page-22-18)

*Service Name* RamTst\_TestCompletedNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

<span id="page-56-3"></span>**[SWS\_RamTst\_00045]**

background test.c

<span id="page-56-5"></span>void )

*Syntax* void RamTst\_TestCompletedNotification (

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-22-16) [SRS\\_RamTst\\_13820](#page-22-18)

case not reentrant).

<span id="page-56-1"></span>**[SWS\_RamTst\_00043]**

<span id="page-56-2"></span>**[SWS\_RamTst\_00044]**

execute the callback.c

**pletedNotification**

d

c

**Don't care:** reentrancy of interface not relevant for this module (in general, it is in this

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-22-16) [SRS\\_SPAL\\_12056,](#page-22-17) [SRS\\_RamTst\\_13820](#page-22-18)

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-22-16) [SRS\\_SPAL\\_12056,](#page-22-17) [SRS\\_RamTst\\_13820](#page-22-18)

dIf a callback notification is configured as null pointer, the RAM Test module shall not

<span id="page-56-4"></span>**[SWS\_RamTst\_00113] Definition of configurable interface RamTst\_TestCom-**

*Description* The function RamTst\_TestCompleted shall be called every time when all RAM blocks of the current test configuration have been tested in the background.

dThe RAM Test module shall call the callback [RamTst\\_TestCompletedNotifica](#page-56-5)[tion](#page-56-5) every time when it has tested all RAM blocks of the selected parameter set in a

57 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

dThe callback notifications shall have no parameters and no return value.c

The callback notification [RamTst\\_TestCompletedNotification](#page-56-5) requires configuration of the parameter [RamTstTestCompletedNotification](#page-83-0) within the container

<span id="page-57-2"></span>**[SWS\_RamTst\_00114] Definition of configurable interface RamTst\_ErrorNotifi-**

*Description* The function RamTst\_Error shall be called every time when a RAM failure has been detected

dThe RAM test module shall call the callback [RamTst\\_ErrorNotification](#page-57-3) every time when the test algorithm of the selected parameter set has detected a RAM failure

The callback notification [RamTst\\_ErrorNotification](#page-57-3) requires configuration of the parameter [RamTstTestErrorNotification](#page-83-1) within the container [RamTstConfig-](#page-81-1)

58 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-57-3"></span>by the selected test algorithm in the background.

*Upstream requirements:* [SRS\\_SPAL\\_00157,](#page-22-16) [SRS\\_RamTst\\_13820](#page-22-18)

[RamTstConfigParams](#page-81-1).

**cation**

d

c

<span id="page-57-0"></span>**8.6.3.2 RamTst\_ErrorNotification**

*Upstream requirements:* [SRS\\_RamTst\\_13820](#page-22-18)

*Syntax* void RamTst\_ErrorNotification ( void )

*Service Name* RamTst\_ErrorNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* RamTst.h

<span id="page-57-1"></span>**[SWS\_RamTst\_00046]**

in a background test.c

[Params](#page-81-1).

<span id="page-58-0"></span>**9 Sequence diagrams**

taken.

<span id="page-58-1"></span>**9.1 RamTst\_MainFunction (Examples)**

The first example sequence shows the initialization of the RAM Test module, a foreground Run Full Test request, error notification, and the cyclic call background testing.

A cyclic background task called by a scheduler consists of several small atomic sequences in succession. At the end of each atomic sequence, the command variables are checked to see if any command has been received, and corresponding actions are

The stop request is handled following the currently running atomic sequence of the main routine, or at the next cyclic call of the main routine if it is not currently running.

The second example shows the Suspend and Resume commands, a foreground Run

59 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

The allow request is handled at the next cyclic call of the main routine.

Partial Test request, a Test Completed notification, and the DeInit command.

«module» RamTst

> --

> --

> --

--

> --

--

> --

--

**Figure 9.1: Initialization and foreground Run Full Test of the RAM Test module**

60 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

RamTst\_ErrorNotification()

RamTst\_Allow()

RamTst\_Allow()

RamTst\_RunFullTest()

RamTst\_RunFullTest()

RamTst\_Stop()

[stop immediately after current atomic, save status only]()

RamTst\_Stop

RamTst\_Allow()

RamTst\_Allow()

RamTst\_Init()

RamTst\_Init()

RamTst\_ErrorNotification()

 

 

 

 

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]

RamTst\_MainFunction() [testing]

RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [testing]

 

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]

 

 

RamTst\_MainFunction() [testing]

RamTst\_MainFunction()

RamTst\_MainFunction() [testing]

RamTst\_MainFunction()

 

 

 

 

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]

 

 

RamTst User

BSW Task (OS task or cyclic call)

«module» RamTst

> --

--

RamTst\_Suspend() [stop immediately after current atomic, save status, parameters and results]

RamTst\_Suspend()

RamTst\_Resume()

RamTst\_Resume()

RamTst\_RunPartialTest()

RamTst\_RunPartialTest(RamTst\_NumberOfBlocksType)

RamTst\_DeInit()

RamTst\_TestCompletedNotification()

RamTst\_TestCompletedNotification()

RamTst\_Deinit()

--

--

--

 

RamTst\_MainFunction() [testing restarted where it was suspended]

RamTst\_MainFunction() [testing finishes]

RamTst\_MainFunction()

--

**Figure 9.2: Deinitialization and foreground Run Partial Test of the RAM Test module**

61 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

RamTst\_MainFunction() [testing restarted at beginning]

RamTst\_MainFunction()

RamTst\_MainFunction() [testing]

RamTst\_MainFunction()

RamTst\_MainFunction()

 

 

RamTst\_MainFunction() [testing]

 

RamTst\_MainFunction()

RamTst\_MainFunction() RamTst\_MainFunction() [testing]

RamTst\_MainFunction() [no testing] RamTst\_MainFunction()

RamTst\_MainFunction()

RamTst\_MainFunction() [no testing]

 

RamTst User

BSW Task (OS task or cyclic call)

> «module» RamTst

«module» RamTst

<span id="page-61-0"></span>**9.2 RamTst\_ChangeNumberOfTestedCells**

RamTst\_Allow()

**Figure 9.3: Change Number of Tested Cells**

RamTst\_Allow()

RamTst\_Allow()

**Figure 9.4: Set and Select Algorithm Parameters**

62 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

RamTst\_SelectAlgParams()

RamTst\_SelectAlgParams (RamTst\_AlgParamsIdType)

RamTst\_Stop() RamTst\_Stop()

RamTst\_Allow()

RamTst\_ChangeNumberOfTestedCells()

RamTst\_ChangeNumberOfTestedCells(RamTst\_NumberOfTestedCellsType)

RamTst\_Stop() RamTst\_Stop()

RamTst User

<span id="page-61-1"></span>**9.3 RamTst\_SelectAlgParams**

RamTst User

«module» RamTst

> «module» RamTst

«module» RamTst

<span id="page-62-0"></span>**9.4 RamTst\_GetAlgParams**

RamTst User

<span id="page-62-1"></span>**9.5 RamTst\_GetExecutionStatus**

<span id="page-62-2"></span>**9.6 RamTst\_GetTestResult**

RamTst User

RamTst User

RamTst\_GetAlgParams(return): RamTst\_AlgParamsIdType

RamTst\_GetAlgParams()

**Figure 9.5: Get Algorithm Parameters**

RamTst\_GetExecutionStatus

RamTst\_ExecutionStatusType

RamTst\_GetTestResult

RamTst\_GetTestResult()

**Figure 9.7: Get Test Result**

63 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

RamTst\_ResultType

(return):

RamTst\_GetExecutionStatus()

**Figure 9.6: Get test execution status**

(return):

«module» RamTst

«module» RamTst

> «module» RamTst

RamTst\_GetTestResultPerBlock()

**Figure 9.8: Get Test Result per Block**

RamTst\_GetTestAlgorithm(return): RamTst\_AlgorithmType

RamTst\_GetTestAlgorithm()

**Figure 9.9: Get Test Algorithm**

RamTst\_GetNumberOfTestedCells

RamTst\_NumberOfTestedCellsType

RamTst\_GetNumberOfTestedCells()

**Figure 9.10: Get Number of Tested Cells**

64 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

(return):

RamTst\_GetTestResultPerBlock(return, RamTst\_NumberOfBlocksType): RamTst\_TestResultType

<span id="page-63-0"></span>**9.7 RamTst\_GetTestResultPerBlock**

RamTst User

<span id="page-63-1"></span>**9.8 RamTst\_GetTestAlgorithm**

RamTst User

<span id="page-63-2"></span>**9.9 RamTst\_GetNumberOfTestedCells**

RamTst User

<span id="page-64-0"></span>**10 Configuration specification**

<span id="page-64-1"></span>**10.1 How to read this chapter**

RAM Test.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-64-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-64-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-17-5).

**[SWS\_RamTst\_01013]** dThe RAM Test module shall reject configurations with parti-

The following chapters summarize all configuration parameters. The detailed meanings

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-21-16) [SRS\\_SPAL\\_12057,](#page-22-9) [SRS\\_SPAL\\_12263,](#page-22-19) [SRS\\_-](#page-22-20)

dWithin the configuration data for the RAM Test module, there shall be a set of configuration containers named [RamTstAlgParams](#page-85-0). Each one defines a possible test parameter set to be selected at runtime, which includes an algorithm. The algorithms included in [RamTstAlgParams](#page-85-0) are restricted to those that were pre-compile selected

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-21-16) [SRS\\_SPAL\\_12057,](#page-22-9) [SRS\\_SPAL\\_12263,](#page-22-19) [SRS\\_-](#page-22-0)

dWithin the configuration data for the RAM Test module, each parameter set of type [RamTstAlgParams](#page-85-0) (as required in [\[SWS\\_RamTst\\_00026\]](#page-64-3)) shall also have memory block configuration containers. The memory block configuration container is defined

65 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

[RamTst\\_13802,](#page-22-20) [SRS\\_RamTst\\_13803,](#page-22-0) [SRS\\_RamTst\\_13809](#page-22-12)

intend to leave Chapter [10.1](#page-64-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-93-0) specifies published information of the module RAM Test.

Chapter [10.4](#page-94-0) contains additional information for the module RAM Test.

tion mappings which are not supported by the implementation.c

<span id="page-64-2"></span>**10.2 Containers and configuration parameters**

to be available to the user via the container [RamTstAlgorithms](#page-78-1).c

[RamTst\\_13803](#page-22-0)

of the parameters describe Chapter [7](#page-24-0) and Chapter [8.](#page-32-0)

<span id="page-64-3"></span>**[SWS\_RamTst\_00026]**

<span id="page-64-4"></span>**[SWS\_RamTst\_00027]**

in [RamTstBlockParams](#page-90-0). The number of memory block configuration containers is

dInit functions shall have a pointer to a configuration structure as single parameter. This means that, in accordance with [\[SRS\\_BSW\\_00414\]](#page-21-7) only one interface for initialization shall be implemented and it shall not depend on the modules configuration

[RamTstCommon](#page-68-1) 1 This container holds a list of all available functions in the RamTst

[RamTstDemEventParameterRefs](#page-67-0) 0..1 Container for the references to DemEventParameter elements

[RamTstPublishedInformation](#page-93-2) 1 Container holding all RamTst specific published information

parameter.

66 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

compiled code.

<span id="page-65-3"></span>module. Each function is turned ON or OFF before compiling so that only the desired functions and test algorithms are in the

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

defined by the integrator according to the RAM test strategy.c

<span id="page-65-0"></span>**10.2.1 Variants**

<span id="page-65-1"></span>**10.2.2 RamTst**

**Included Containers**

c

<span id="page-65-2"></span>**[SWS\_RamTst\_00093]**

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-21-7)

**Module Name** RamTst

**Post-Build Variant Support** false

which interface the calling software module shall use.c

**Description** Configuration of the RamTst module.

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_RamTst\_00150] Definition of EcucModuleDef RamTst** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

> RAMTST\_RUNFL\_RAM\_FAILURE: EcucReferenceDef

requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

RAMTST\_PART\_RAM\_FAILURE: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination +reference

+reference

+destination

+reference

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

RamTstAlgorithms: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+subContainer

RamTstBlockParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

RamTstPublishedInformation: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

RamTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

<span id="page-66-0"></span>**10.2.3 RamTstDemEventParameterRefs**

**EventParameterRefs** d

+container

RAMTST\_MAIN\_RAM\_FAILURE: EcucReferenceDef

requiresSymbolicNameValue = true

**Figure 10.1: RAM Test Configuration Overview**

**[ECUC\_RamTst\_00188] Definition of EcucParamConfContainerDef RamTstDem**

67 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

lowerMultiplicity = 0 upperMultiplicity = 1

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Container Name** RamTstDemEventParameterRefs

**Parameter Name** RAMTST\_MAIN\_RAM\_FAILURE **Parent Container** [RamTstDemEventParameterRefs](#page-67-0)

**Parameter Name** RAMTST\_PART\_RAM\_FAILURE **Parent Container** [RamTstDemEventParameterRefs](#page-67-0)

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-67-2"></span>**[ECUC\_RamTst\_00194] Definition of EcucReferenceDef RAMTST\_MAIN\_RAM\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "RAM

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-67-4"></span>**[ECUC\_RamTst\_00193] Definition of EcucReferenceDef RAMTST\_PART\_RAM\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "RAM

<span id="page-67-3"></span>5

68 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

partial test failure" has occurred.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-67-1"></span>main test failure" has occurred.

**Type** Symbolic name reference to DemEventParameter

vendor-specific error references.

[RAMTST\\_MAIN\\_RAM\\_FAILURE](#page-67-1) 0..1 [\[ECUC\\_RamTst\\_00194\]](#page-67-2) [RAMTST\\_PART\\_RAM\\_FAILURE](#page-67-3) 0..1 [\[ECUC\\_RamTst\\_00193\]](#page-67-4) [RAMTST\\_RUNFL\\_RAM\\_FAILURE](#page-68-2) 0..1 [\[ECUC\\_RamTst\\_00192\]](#page-68-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-67-0"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Parent Container** [RamTst](#page-65-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**FAILURE** d

c

c

**FAILURE** d

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-68-3"></span>**[ECUC\_RamTst\_00192] Definition of EcucReferenceDef RAMTST\_RUNFL\_RAM\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "RAM full

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_RamTst\_00070] Definition of EcucParamConfContainerDef RamTstCom-**

<span id="page-68-1"></span>function is turned ON or OFF before compiling so that only the desired functions and

**Description** This container holds a list of all available functions in the RamTst module. Each

test algorithms are in the compiled code.

69 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-68-2"></span>test failure" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** RamTstCommon

**Parent Container** [RamTst](#page-65-3)

**Configuration Parameters**

**Multiplicity Configuration Class**

<span id="page-68-0"></span>**10.2.4 RamTstCommon**

**Value Configuration Class**

**Parameter Name** RAMTST\_RUNFL\_RAM\_FAILURE **Parent Container** [RamTstDemEventParameterRefs](#page-67-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**mon** d

**FAILURE** d

**Included Parameters**

**Included Containers**

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** RamTstAllowApi **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

[RamTstAlgorithms](#page-78-1) 1 This container holds all of the available test algorithms for the

[RamTstConfigParams](#page-81-1) 1 This container specifies configuration parameters which are set

<span id="page-69-1"></span>**[ECUC\_RamTst\_00120] Definition of EcucBooleanParamDef RamTstAllowApi** d

**Pre-compile time** X All Variants

**Description** Preprocessor switch to disable / enable the function "RamTst\_Allow".

**Link time** –

**Post-build time** –

70 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

in the compiled code.

<span id="page-69-0"></span>at pre-compile or link time.

specific microcontroller. Each test algorithm is selected ON or OFF before compiling so that only the desired test algorithms are

[RamTstAllowApi](#page-69-0) 1 [\[ECUC\\_RamTst\\_00120\]](#page-69-1) [RamTstChangeNumOfTestedCellsApi](#page-70-1) 1 [\[ECUC\\_RamTst\\_00118\]](#page-70-2) [RamTstDevErrorDetect](#page-70-3) 1 [\[ECUC\\_RamTst\\_00121\]](#page-70-4) [RamTstGetAlgParamsApi](#page-70-0) 1 [\[ECUC\\_RamTst\\_00183\]](#page-70-5) [RamTstGetExecutionStatusApi](#page-71-0) 1 [\[ECUC\\_RamTst\\_00122\]](#page-71-2) [RamTstGetNumberOfTestedCellsApi](#page-71-1) 1 [\[ECUC\\_RamTst\\_00123\]](#page-71-3) [RamTstGetTestAlgorithmApi](#page-72-2) 1 [\[ECUC\\_RamTst\\_00124\]](#page-72-3) [RamTstGetTestResultApi](#page-72-0) 1 [\[ECUC\\_RamTst\\_00125\]](#page-72-4) [RamTstGetTestResultPerBlockApi](#page-72-1) 1 [\[ECUC\\_RamTst\\_00126\]](#page-72-5) [RamTstResumeApi](#page-73-0) 1 [\[ECUC\\_RamTst\\_00155\]](#page-73-3) [RamTstRunFullTestApi](#page-73-1) 1 [\[ECUC\\_RamTst\\_00184\]](#page-73-4) [RamTstRunPartialTestApi](#page-73-2) 1 [\[ECUC\\_RamTst\\_00185\]](#page-73-5) [RamTstSelectAlgParamsApi](#page-74-1) 1 [\[ECUC\\_RamTst\\_00182\]](#page-74-2) [RamTstStopApi](#page-74-0) 1 [\[ECUC\\_RamTst\\_00127\]](#page-74-3) [RamTstSuspendApi](#page-75-0) 1 [\[ECUC\\_RamTst\\_00156\]](#page-75-2) [RamTstVersionInfoApi](#page-75-1) 1 [\[ECUC\\_RamTst\\_00128\]](#page-75-3) [RamTstEcucPartitionRef](#page-75-4) 0..\* [\[ECUC\\_RamTst\\_00190\]](#page-75-5)

<span id="page-70-2"></span>**[ECUC\_RamTst\_00118] Definition of EcucBooleanParamDef RamTstChangeNum**

**Description** Preprocessor switch to disable / enable the function "RamTst\_ChangeNumberOfTested

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-70-4"></span>**[ECUC\_RamTst\_00121] Definition of EcucBooleanParamDef RamTstDevErrorDe-**

<span id="page-70-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-70-5"></span>**[ECUC\_RamTst\_00183] Definition of EcucBooleanParamDef RamTstGetAlg**

<span id="page-70-0"></span>5

71 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetAlgParams".

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**OfTestedCellsApi** d

**Parameter Name** RamTstChangeNumOfTestedCellsApi

<span id="page-70-1"></span>Cells".

**Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstDevErrorDetect **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstGetAlgParamsApi

**Type** EcucBooleanParamDef

**Parent Container** [RamTstCommon](#page-68-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**ParamsApi** d

**tect** d

4

<span id="page-71-2"></span>**[ECUC\_RamTst\_00122] Definition of EcucBooleanParamDef RamTstGetExecu-**

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetExecutionStatus"

**Link time** –

**Post-build time** –

<span id="page-71-3"></span>**[ECUC\_RamTst\_00123] Definition of EcucBooleanParamDef RamTstGetNumber**

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetNumberOfTested

**Link time** –

**Post-build time** –

72 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Pre-compile time** X All Variants

<span id="page-71-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**tionStatusApi** d

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** RamTstGetExecutionStatusApi

**Parameter Name** RamTstGetNumberOfTestedCellsApi

<span id="page-71-1"></span>Cells".

**Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**OfTestedCellsApi** d

**Pre-compile time** X All Variants

<span id="page-72-3"></span>**[ECUC\_RamTst\_00124] Definition of EcucBooleanParamDef RamTstGetTestAl-**

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetTestAlgorithm"

**Link time** –

**Post-build time** –

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetTestResult"

**Link time** –

**Post-build time** –

<span id="page-72-5"></span>**[ECUC\_RamTst\_00126] Definition of EcucBooleanParamDef RamTstGetTestRe-**

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetTestResultPerBlock"

**Link time** –

**Post-build time** –

<span id="page-72-1"></span>5

73 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Pre-compile time** X All Variants

<span id="page-72-4"></span>**[ECUC\_RamTst\_00125] Definition of EcucBooleanParamDef RamTstGetTestRe-**

<span id="page-72-0"></span>**Pre-compile time** X All Variants

<span id="page-72-2"></span>**Pre-compile time** X All Variants

**gorithmApi** d

**Parameter Name** RamTstGetTestAlgorithmApi

**Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstGetTestResultApi

**Type** EcucBooleanParamDef

**Parameter Name** RamTstGetTestResultPerBlockApi

**Parent Container** [RamTstCommon](#page-68-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**sultPerBlockApi** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**sultApi** d

<span id="page-73-0"></span>4

<span id="page-73-3"></span>**[ECUC\_RamTst\_00155] Definition of EcucBooleanParamDef RamTstResumeApi**

**Pre-compile time** X All Variants

**Description** Preprocessor switch to disable / enable the function "RamTst\_Resume".

**Link time** –

**Post-build time** –

**Description** Preprocessor switch to disable / enable the function "RamTst\_RunFullTest"

**Link time** –

**Post-build time** –

**Description** Preprocessor switch to disable / enable the function "RamTst\_RunPartialTest"

<span id="page-73-5"></span>**[ECUC\_RamTst\_00185] Definition of EcucBooleanParamDef RamTstRunPartial**

<span id="page-73-2"></span>5

74 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-73-4"></span>**[ECUC\_RamTst\_00184] Definition of EcucBooleanParamDef RamTstRunFullTest**

<span id="page-73-1"></span>**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** RamTstResumeApi **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstRunFullTestApi **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstRunPartialTestApi

**Parent Container** [RamTstCommon](#page-68-1)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

c

**TestApi** d

**Api** d

4

<span id="page-74-2"></span>**[ECUC\_RamTst\_00182] Definition of EcucBooleanParamDef RamTstSelectAlg**

**Description** Preprocessor switch to disable / enable the function "RamTst\_SelectAlgParams".

**Link time** –

<span id="page-74-0"></span>**Post-build time** –

<span id="page-74-3"></span>**[ECUC\_RamTst\_00127] Definition of EcucBooleanParamDef RamTstStopApi** d

**Description** Preprocessor switch to disable / enable the function "RamTst\_Stop"

**Link time** –

**Post-build time** –

75 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-74-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Parameter Name** RamTstSelectAlgParamsApi

**Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** RamTstStopApi **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**ParamsApi** d

<span id="page-75-2"></span>**[ECUC\_RamTst\_00156] Definition of EcucBooleanParamDef RamTstSuspendApi**

<span id="page-75-0"></span>**Pre-compile time** X All Variants

**Description** Preprocessor switch to disable / enable the function "RamTst\_Suspend".

**Link time** –

**Post-build time** –

**Description** Preprocessor switch to disable / enable the function "RamTst\_GetVersionInfo"

**Link time** –

**Post-build time** –

<span id="page-75-5"></span>**[ECUC\_RamTst\_00190] Definition of EcucReferenceDef RamTstEcucPartitionRef**

**Description** Maps the RAM test to zero or multiple ECUC partitions to make the modules API

**Link time** –

5

76 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

each of the partitions.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-75-4"></span>available in this partition. The RAM test will operate as an independent instance in

<span id="page-75-3"></span>**[ECUC\_RamTst\_00128] Definition of EcucBooleanParamDef RamTstVersionInfo**

<span id="page-75-1"></span>**Pre-compile time** X All Variants

d

c

c

d

**Api** d

**Parameter Name** RamTstSuspendApi **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstVersionInfoApi **Parent Container** [RamTstCommon](#page-68-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstEcucPartitionRef **Parent Container** [RamTstCommon](#page-68-1)

**Type** Reference to EcucPartition

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

4

77 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**Scope / Dependency** scope: ECU

> RamTstDevErrorDetect: EcucBooleanParamDef

> RamTstVersionInfoApi: EcucBooleanParamDef

RamTstStopApi: EcucBooleanParamDef

RamTstAllowApi: EcucBooleanParamDef

RamTstGetExecutionStatusApi: EcucBooleanParamDef

RamTstGetTestResultApi: EcucBooleanParamDef

RamTstGetTestResultPerBlockApi: EcucBooleanParamDef

RamTstSelectAlgParamsApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

**Figure 10.2: RamTstCommon**

78 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

RamTstGetNumberOfTestedCellsApi: EcucBooleanParamDef

> RamTstSuspendApi: EcucBooleanParamDef

RamTstChangeNumOfTestedCellsApi: EcucBooleanParamDef

RamTstResumeApi: EcucBooleanParamDef

RamTstRunFullTestApi: EcucBooleanParamDef

RamTstRunPartialTestApi: EcucBooleanParamDef

RamTstEcucPartitionRef: EcucReferenceDef

EcucPartition: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

RamTstGetTestAlgorithmApi: EcucBooleanParamDef

RamTstGetAlgParamsApi: EcucBooleanParamDef

defaultValue = false

defaultValue = false

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-78-0"></span>**10.2.5 RamTstAlgorithms**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**TestSelected** d

c

c

**Container Name** RamTstAlgorithms **Parent Container** [RamTstCommon](#page-68-1)

**Parameter Name** RamTstAbrahamTestSelected

**Parent Container** [RamTstAlgorithms](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**rithms** d

**[ECUC\_RamTst\_00065] Definition of EcucParamConfContainerDef RamTstAlgo-**

**Description** This container holds all of the available test algorithms for the specific microcontroller.

<span id="page-78-3"></span>**[ECUC\_RamTst\_00129] Definition of EcucBooleanParamDef RamTstAbraham**

<span id="page-78-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

79 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

test algorithms are in the compiled code.

[RamTstAbrahamTestSelected](#page-78-2) 1 [\[ECUC\\_RamTst\\_00129\]](#page-78-3) [RamTstCheckerboardTestSelected](#page-79-0) 1 [\[ECUC\\_RamTst\\_00130\]](#page-79-1) [RamTstGalpatTestSelected](#page-79-2) 1 [\[ECUC\\_RamTst\\_00132\]](#page-79-3) [RamTstMarchTestSelected](#page-79-4) 1 [\[ECUC\\_RamTst\\_00133\]](#page-79-5) [RamTstTranspGalpatTestSelected](#page-80-0) 1 [\[ECUC\\_RamTst\\_00134\]](#page-80-1) [RamTstWalkPathTestSelected](#page-80-2) 1 [\[ECUC\\_RamTst\\_00135\]](#page-80-3)

**Parameter Name Multiplicity ECUC ID**

**Description** Preprocessor switch to select the Abraham Test ON or OFF

<span id="page-78-1"></span>Each test algorithm is selected ON or OFF before compiling so that only the desired

<span id="page-79-1"></span>**[ECUC\_RamTst\_00130] Definition of EcucBooleanParamDef RamTstChecker-**

<span id="page-79-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-79-3"></span>**[ECUC\_RamTst\_00132] Definition of EcucBooleanParamDef RamTstGalpatTest**

<span id="page-79-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-79-5"></span>**[ECUC\_RamTst\_00133] Definition of EcucBooleanParamDef RamTstMarchTest**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-79-4"></span>5

80 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Description** Preprocessor switch to select the Checkerboard Test ON or OFF

**boardTestSelected** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Selected** d

**Selected** d

**Parameter Name** RamTstCheckerboardTestSelected

**Parent Container** [RamTstAlgorithms](#page-78-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstGalpatTestSelected

**Description** Preprocessor switch to select the Galpat Test ON or OFF

**Description** Preprocessor switch to select the March Test ON or OFF

**Parent Container** [RamTstAlgorithms](#page-78-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstMarchTestSelected **Parent Container** [RamTstAlgorithms](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-80-0"></span>4

<span id="page-80-1"></span>**[ECUC\_RamTst\_00134] Definition of EcucBooleanParamDef RamTstTranspGal-**

**Pre-compile time** X All Variants

**Description** Preprocessor switch to select the Transparent Galpat Test ON or OFF

**Link time** –

**Post-build time** –

**Description** Preprocessor switch to select the Walking Path Test ON or OFF

<span id="page-80-3"></span>**[ECUC\_RamTst\_00135] Definition of EcucBooleanParamDef RamTstWalkPath**

<span id="page-80-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

81 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Scope / Dependency** scope: local

**Parameter Name** RamTstTranspGalpatTestSelected

**Parent Container** [RamTstAlgorithms](#page-78-1)

**Type** EcucBooleanParamDef

**Parameter Name** RamTstWalkPathTestSelected

**Parent Container** [RamTstAlgorithms](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TestSelected** d

c

c

c

**patTestSelected** d

RamTstCheckerboardTestSelected: EcucBooleanParamDef

+parameter

+parameter

+parameter

RamTstMarchTestSelected: EcucBooleanParamDef

RamTstWalkPathTestSelected: EcucBooleanParamDef

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTstAlgorithms: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

**Figure 10.3: RamTstAlgorithms**

**[ECUC\_RamTst\_00066] Definition of EcucParamConfContainerDef RamTstCon-**

**Description** This container specifies configuration parameters which are set at pre-compile or link

82 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

+parameter

+parameter

+container

RamTstGalpatTestSelected: EcucBooleanParamDef

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> RamTstTranspGalpatTestSelected: EcucBooleanParamDef

> > RamTstAbrahamTestSelected: EcucBooleanParamDef

<span id="page-81-0"></span>**10.2.6 RamTstConfigParams**

**Container Name** RamTstConfigParams **Parent Container** [RamTstCommon](#page-68-1)

<span id="page-81-1"></span>time.

**Parameter Name Multiplicity ECUC ID**

[RamTstDefaultAlgParamsId](#page-82-1) 1 [\[ECUC\\_RamTst\\_00181\]](#page-82-2) [RamTstMinNumberOfTestedCells](#page-82-0) 1 [\[ECUC\\_RamTst\\_00154\]](#page-82-3) [RamTstNumberOfAlgParamSets](#page-83-2) 1 [\[ECUC\\_RamTst\\_00180\]](#page-83-3) [RamTstTestCompletedNotification](#page-83-0) 1 [\[ECUC\\_RamTst\\_00138\]](#page-83-4) [RamTstTestErrorNotification](#page-83-1) 1 [\[ECUC\\_RamTst\\_00139\]](#page-83-5)

**figParams** d

**Configuration Parameters**

**Included Parameters**

For each algorithm selected in the RamTst\_Algorithms container there can be one or more RamTstAlgParams containers. The multiplicity of the included container RamTstBlockParams depends on the number of separate blocks of RAM which are

<span id="page-82-1"></span>defined for the particular test configuration.

function. It is the initial value for a RAM variable which could be changed by the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Included Containers**

c

c

c

**ParamsId** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** RamTstDefaultAlgParamsId **Parent Container** [RamTstConfigParams](#page-81-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**OfTestedCells** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** RamTstMinNumberOfTestedCells

<span id="page-82-0"></span>implementer.

**Parent Container** [RamTstConfigParams](#page-81-1)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

[RamTstAlgParams](#page-85-0) 1..255 This container holds parameters for configuring an algorithm.

<span id="page-82-2"></span>**[ECUC\_RamTst\_00181] Definition of EcucIntegerParamDef RamTstDefaultAlg**

**Description** This is the identifier for the default "RamTstAlgParams" valid after the "RamTst\_Init(..)"

function "RamTst\_SelectAlgParams".

**Post-build time** –

<span id="page-82-3"></span>**[ECUC\_RamTst\_00154] Definition of EcucIntegerParamDef RamTstMinNumber**

**Description** Minimum number of tested cells for one cycle of a background test, as defined by

**Post-build time** –

83 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-83-3"></span>**[ECUC\_RamTst\_00180] Definition of EcucIntegerParamDef RamTstNumberOfAlg**

**Description** Number of configured parameter sets for the available test algorithms. calculation Formula = count of the container RamTst\_AlgParams

**Post-build time** –

<span id="page-83-4"></span>**[ECUC\_RamTst\_00138] Definition of EcucFunctionNameDef RamTstTestCom-**

**Description** This function will be called from a background test after finishing the RAM test without

**Post-build time** –

<span id="page-83-5"></span>**[ECUC\_RamTst\_00139] Definition of EcucFunctionNameDef RamTstTestError**

**Description** This function will be called from a background test if an error occurs during the RAM

<span id="page-83-1"></span>5

84 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-83-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: "RamTstNumberOfAlgParamSets" is derived by the count of "RamTstAlg Params" which is part of the same subContainer and has a multiplicity of 1 to 255.

**ParamSets** d

**Parameter Name** RamTstNumberOfAlgParamSets

**Parameter Name** RamTstTestCompletedNotification

<span id="page-83-0"></span>an error.

**Parent Container** [RamTstConfigParams](#page-81-1)

**Type** EcucFunctionNameDef

**Parameter Name** RamTstTestErrorNotification **Parent Container** [RamTstConfigParams](#page-81-1)

test.

**Parent Container** [RamTstConfigParams](#page-81-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**pletedNotification** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Notification** d

c

c

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

RamTstNumberOfAlgParamSets: EcucIntegerParamDef

RamTstTestCompletedNotification: EcucFunctionNameDef

RamTstTestErrorNotification: EcucFunctionNameDef

RamTstMinNumberOfTestedCells: EcucIntegerParamDef

min = 1 max = 255

RamTstDefaultAlgParamsId: EcucIntegerParamDef

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255

**Figure 10.4: RamTstConfigParams**

**[ECUC\_RamTst\_00090] Definition of EcucParamConfContainerDef RamTstAlg**

85 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

min = 1 max = 4294967295

4

**Post-build time** –

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer +parameter

+subContainer

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Type** EcucFunctionNameDef

+container

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-84-0"></span>**10.2.7 RamTstAlgParams**

**Params** d

c

**Container Name** RamTstAlgParams **Parent Container** [RamTstConfigParams](#page-81-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**rithm** d

**Range**

**Description** This container holds parameters for configuring an algorithm. For each algorithm

test configuration.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

be used.

TEST

TEST

**Parameter Name** RamTstAlgorithm **Parent Container** [RamTstAlgParams](#page-85-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

[RamTstAlgorithm](#page-85-1) 1 [\[ECUC\\_RamTst\\_00178\]](#page-85-2) [RamTstAlgParamsId](#page-86-1) 1 [\[ECUC\\_RamTst\\_00179\]](#page-86-2) [RamTstExtNumberOfTestedCells](#page-86-0) 1 [\[ECUC\\_RamTst\\_00152\]](#page-86-3) [RamTstMaxNumberOfTestedCells](#page-87-0) 1 [\[ECUC\\_RamTst\\_00153\]](#page-87-1) [RamTstNumberOfBlocks](#page-87-2) 1 [\[ECUC\\_RamTst\\_00141\]](#page-87-3) [RamTstNumberOfTestedCells](#page-88-0) 1 [\[ECUC\\_RamTst\\_00142\]](#page-88-1) [RamTstBlockParamsEcucPartitionRef](#page-88-2) 0..1 [\[ECUC\\_RamTst\\_00191\]](#page-88-3)

[RamTstBlockParams](#page-90-0) 1..65535 This container holds the description for one block of RAM. For

<span id="page-85-2"></span>**[ECUC\_RamTst\_00178] Definition of EcucEnumerationParamDef RamTstAlgo-**

**Description** This is the algorithm for which this RamTstAlgParams set is defined. Note that the

RAMTST\_ABRAHAM\_TEST –

RAMTST\_GALPAT\_TEST – RAMTST\_MARCH\_TEST –

RAMTST\_WALK\_PATH\_TEST –

5

86 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

RAMTST\_CHECKERBOARD\_

RAMTST\_TRANSP\_GALPAT\_

<span id="page-85-1"></span>same algorithm can be used in more than one RamTstAlgParams.

Constraint: Only the algorithms selected by RamTstCommon/ RamTstAlgorithms can

–

–

<span id="page-85-0"></span>selected in the RamTst\_Algorithms container there can be one or more RamTstAlg Params containers. The multiplicity of the included container RamTstBlockParams depends on the number of separate blocks of RAM which are defined for the particular

> each RAM block to be tested by a given algorithm, there is one container which describes the block. Multiple instances of this container are included in each container RamTst\_AlgParams.

4

<span id="page-86-2"></span>**[ECUC\_RamTst\_00179] Definition of EcucIntegerParamDef RamTstAlgParamsId**

<span id="page-86-1"></span>**Post-build time** –

**Description** This is the identifier by which this RamTstAlgParams set can be selected.

**Post-build time** –

<span id="page-86-3"></span>**[ECUC\_RamTst\_00152] Definition of EcucIntegerParamDef RamTstExtNumberOf**

**Description** This is the absolute maximum value for the number of cells that NUMBER\_OF\_

**Post-build time** –

87 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Scope / Dependency** scope: local

**Parameter Name** RamTstAlgParamsId **Parent Container** [RamTstAlgParams](#page-85-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**TestedCells** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** RamTstExtNumberOfTestedCells

**Parent Container** [RamTstAlgParams](#page-85-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

c

**Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-86-0"></span>TESTED\_CELLS and MAX\_NUMBER\_OF\_TESTED\_CELLS can be.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-87-1"></span>**[ECUC\_RamTst\_00153] Definition of EcucIntegerParamDef RamTstMaxNumber**

**Description** This is the maximum value for the number of cells that can be tested in one cycle of a

**Post-build time** –

<span id="page-87-3"></span>**[ECUC\_RamTst\_00141] Definition of EcucIntegerParamDef RamTstNumberOf**

**Description** Number of RAM blocks configured using the container "RamTst\_BlockParams"

**Post-build time** –

88 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

multiplicity of 0..65535.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-87-2"></span>calculationFormula = Count of RamTstBlockParams contained in this RamTstAlg

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

dependency: "RamTstNumberOfBlocks" is derived by the count of the number of "Ram TstBlockParams" containers which are part of the same subcontainer and have a

**OfTestedCells** d

**Parameter Name** RamTstMaxNumberOfTestedCells

<span id="page-87-0"></span>background test.

**Parent Container** [RamTstAlgParams](#page-85-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** RamTstNumberOfBlocks **Parent Container** [RamTstAlgParams](#page-85-0)

**Type** EcucIntegerParamDef

Params.

**Value Configuration Class**

c

c

**Blocks** d

<span id="page-88-1"></span>**[ECUC\_RamTst\_00142] Definition of EcucIntegerParamDef RamTstNumberOf**

**Description** This is the initial value for a RAM variable, which can be changed by the function "Ram

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-88-2"></span>one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the RamTst driver is mapped to. The according test shall run in the

<span id="page-88-0"></span>Tst\_ChangeNumberOfTestedCells"

**Post-build time** –

<span id="page-88-3"></span>**[ECUC\_RamTst\_00191] Definition of EcucReferenceDef RamTstBlockParams**

**Description** Maps the RAM test block parameter configuration of an individual RAM block to zero or

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

89 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

referenced ECUC partition.

**TestedCells** d

**Parameter Name** RamTstNumberOfTestedCells

**Parameter Name** RamTstBlockParamsEcucPartitionRef

**Parent Container** [RamTstAlgParams](#page-85-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [RamTstAlgParams](#page-85-0)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**EcucPartitionRef** d

c

c

> RamTstNumberOfTestedCells: EcucIntegerParamDef

RamTstMaxNumberOfTestedCells: EcucIntegerParamDef

RamTstExtNumberOfTestedCells: EcucIntegerParamDef

> RamTstNumberOfBlocks: EcucIntegerParamDef

min = 1 max = 4294967295

min = 1 max = 4294967295

min = 1 max = 65535

min = 1 max = 4294967295

RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

+subContainer

+subContainer

RamTstAlgorithm: EcucEnumerationParamDef

+parameter

**Figure 10.5: RamTstAlgParams**

**[SWS\_RamTst\_CONSTR\_01016]** dThe ECUC partitions referenced by [RamTst-](#page-88-2)[BlockParamsEcucPartitionRef](#page-88-2) shall be a subset of the ECUC partitions refer-

**[ECUC\_RamTst\_00091] Definition of EcucParamConfContainerDef RamTstBlock**

90 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> RamTstAlgParamsId: EcucIntegerParamDef

+container

RamTstBlockParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

RAMTST\_MARCH\_TEST: EcucEnumerationLiteralDef

RAMTST\_TRANSP\_GALPAT\_TEST: EcucEnumerationLiteralDef

RAMTST\_WALK\_PATH\_TEST: EcucEnumerationLiteralDef

<span id="page-89-0"></span>**10.2.8 RamTstBlockParams**

**Params** d

enced by [RamTstEcucPartitionRef](#page-75-4).c

RAMTST\_GALPAT\_TEST: EcucEnumerationLiteralDef +literal

+literal

+literal

+literal

+literal

+literal

+parameter

+subContainer

RAMTST\_ABRAHAM\_TEST: EcucEnumerationLiteralDef

RAMTST\_CHECKERBOARD\_TEST: EcucEnumerationLiteralDef

min = 1 max = 255

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Container Name** RamTstBlockParams **Parent Container** [RamTstAlgParams](#page-85-0)

**Parameter Name** RamTstBlockId **Parent Container** [RamTstBlockParams](#page-90-0) **Description** ID of the RAM block

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** RamTstEndAddress **Parent Container** [RamTstBlockParams](#page-90-0)

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** End Address of the RAM block.

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

**Description** This container holds the description for one block of RAM. For each RAM block to be

**Parameter Name Multiplicity ECUC ID**

[RamTstBlockId](#page-90-1) 1 [\[ECUC\\_RamTst\\_00143\]](#page-90-2) [RamTstEndAddress](#page-90-3) 1 [\[ECUC\\_RamTst\\_00144\]](#page-90-4) [RamTstFillPattern](#page-91-0) 1 [\[ECUC\\_RamTst\\_00176\]](#page-91-1) [RamTstStartAddress](#page-91-2) 1 [\[ECUC\\_RamTst\\_00145\]](#page-91-3) [RamTstTestPolicy](#page-92-0) 1 [\[ECUC\\_RamTst\\_00177\]](#page-92-3)

<span id="page-90-2"></span>**[ECUC\_RamTst\_00143] Definition of EcucIntegerParamDef RamTstBlockId** d

**Post-build time** –

<span id="page-90-4"></span>**[ECUC\_RamTst\_00144] Definition of EcucIntegerParamDef RamTstEndAddress**

5

91 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-90-3"></span>Constraint: It must be larger than the RamTstStartAddress.

<span id="page-90-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-90-0"></span>tested by a given algorithm, there is one container which describes the block. Multiple instances of this container are included in each container RamTst\_AlgParams.

4

<span id="page-91-0"></span>**Post-build time** –

**Description** Pattern to be filled into each memory cell after destructive test of this block.

**Post-build time** –

**Post-build time** –

92 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

<span id="page-91-3"></span>**[ECUC\_RamTst\_00145] Definition of EcucIntegerParamDef RamTstStartAddress**

<span id="page-91-2"></span>Constraint: It must be smaller than the RamTstEndAddress.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-91-1"></span>**[ECUC\_RamTst\_00176] Definition of EcucIntegerParamDef RamTstFillPattern** d

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** RamTstFillPattern **Parent Container** [RamTstBlockParams](#page-90-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** RamTstStartAddress **Parent Container** [RamTstBlockParams](#page-90-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Start Address of the RAM block.

**Value Configuration Class**

**Value Configuration Class**

c

c

d

c

> RamTstStartAddress: EcucIntegerParamDef min = 0 max = 4294967295 RamTstEndAddress: EcucIntegerParamDef min = 1 max = 4294967295

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

RamTstBlockId: EcucIntegerParamDef min = 1 max = 65535

RamTstFillPattern: EcucIntegerParamDef max = 4294967295

+parameter

+parameter

+parameter

+parameter

<span id="page-92-3"></span>**[ECUC\_RamTst\_00177] Definition of EcucEnumerationParamDef RamTstTest**

**Range** RAMTEST\_DESTRUCTIVE RAM test does not restore memory content.

**Post-build time** –

RamTstBlockParams: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

**Figure 10.6: RamTstBlockParams**

93 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

+subContainer

RamTstAlgParams: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 1

RamTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

RamTstBlockParamsEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+reference

+parameter

<span id="page-92-2"></span><span id="page-92-1"></span><span id="page-92-0"></span>RAMTEST\_NON\_DESTRUCTIVE RAM test restores memory content.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Description** Policy regarding destruction or non-destruction of memory content.

**Policy** d

c

**Parameter Name** RamTstTestPolicy **Parent Container** [RamTstBlockParams](#page-90-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

RAMTEST\_DESTRUCTIVE: EcucEnumerationLiteralDef

RamTstConfigParams: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+container

RamTstCommon: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

RamTstTestPolicy: EcucEnumerationParamDef

+literal

+literal

RAMTEST\_NON\_DESTRUCTIVE: EcucEnumerationLiteralDef

**[SWS\_RamTst\_CONSTR\_01017]** dIf [RamTstEcucPartitionRef](#page-75-4) references one or more ECUC partitions, [RamTstBlockParamsEcucPartitionRef](#page-88-2) shall have a mul-

**[ECUC\_RamTst\_00186] Definition of EcucParamConfContainerDef RamTstPub-**

**Description** Container holding all RamTst specific published information parameter.

[RamTstCellSize](#page-93-3) 1 [\[ECUC\\_RamTst\\_00187\]](#page-93-4)

<span id="page-93-4"></span>**[ECUC\_RamTst\_00187] Definition of EcucIntegerParamDef RamTstCellSize** d

**Description** Size of RAM cells (in bits) which can be tested individually by the given implementation.

94 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

**Parameter Name Multiplicity ECUC ID**

**Value Configuration Class Published Information** X All Variants

tiplicity of one and reference one of these ECUC partitions as well.c

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-17-5).

<span id="page-93-0"></span>**10.3 Published Information**

<span id="page-93-1"></span>**10.3.1 RamTstPublishedInformation**

**Parent Container** [RamTst](#page-65-3)

<span id="page-93-3"></span>**Parameter Name** RamTstCellSize

**Multiplicity** 1

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [RamTstPublishedInformation](#page-93-2)

**Type** EcucIntegerParamDef

<span id="page-93-2"></span>**Container Name** RamTstPublishedInformation

**lishedInformation** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

RamTstPublishedInformation: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

RamTstCellSize: EcucIntegerParamDef

+parameter

Average Runtime Interrupt lock time

Internal used RAM

min = 1 max = 64

+container

**Figure 10.7: RamTstPublishedInformation**

dThe implementer shall provide measured or calculated runtime information in the documentation of the module for each algorithm implementation. The information is to be presented as shown in the following table, specifying whether the parameters are mea-

> No of cells/ cycle

<span id="page-94-2"></span>**[SWS\_RamTst\_00205]** dIf an implementation of the RAM Test module supports vendor specific test algorithms or other additional configuration parameters, the implementer shall provide a formal vendor-specific definition of these parameters including

95 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

– – – – – – –

<span id="page-94-0"></span>**10.4 Implementation Specific Information and Parameters**

RamTst: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-94-1"></span>**[SWS\_RamTst\_00081]**

sured or calculated.c

*Upstream requirements:* [SRS\\_BSW\\_00402](#page-21-17)

Microcontroller Frequency RamCellSize

[bit]:

their documentation (as part of the BSW Module Description).c

<span id="page-95-1"></span>**A Not applicable requirements**

<span id="page-95-0"></span>**[SWS\_RamTst\_NA\_00999] Requirements non-applicable to this Specification** *Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00336, SRS\_BSW\_-

SPAL\_12092, SRS\_SPAL\_12265

96 of 96 Document ID 76: AUTOSAR\_CP\_SWS\_RAMTest

dThese requirements are not applicable to this specification.c

00375, SRS\_BSW\_00383, SRS\_BSW\_00386, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_- 00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_- SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_- 12075, SRS\_SPAL\_12125, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12078, SRS\_-